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

    wire [11:0] _1545;
    wire _1542;
    wire _1543;
    wire [11:0] _1544;
    wire _1546;
    wire [11:0] _1547;
    wire [11:0] _1548;
    wire [11:0] _1534;
    wire [11:0] _1317;
    wire [11:0] _1314;
    wire [12:0] _1311;
    wire [9:0] _1308;
    wire [12:0] _1309;
    wire [12:0] _1310;
    wire [2:0] _1304;
    reg [2:0] _1284;
    wire [2:0] _1;
    reg [2:0] _1305;
    wire [12:0] _1306;
    wire [12:0] _1291;
    wire [12:0] _1290;
    wire [15:0] _1285;
    wire _1289;
    wire [12:0] _1292;
    wire [12:0] _2;
    reg [12:0] _1301;
    wire _1307;
    wire [12:0] _1312;
    wire [12:0] _1298;
    wire _1313;
    wire [11:0] _1316;
    wire _1296;
    wire [15:0] _1293;
    wire _1294;
    wire _3;
    reg _1297;
    wire [11:0] _1318;
    wire [11:0] _4;
    reg [11:0] _1535;
    wire [11:0] _1321;
    reg [1:0] _1287;
    reg [15:0] _1288;
    wire [15:0] _1319;
    wire _1320;
    wire [11:0] _1323;
    wire [11:0] _5;
    reg [11:0] _1532;
    wire _1536;
    wire _1537;
    wire [11:0] _1538;
    wire [11:0] _1529;
    wire _1539;
    wire [11:0] _1540;
    wire [7:0] _1527;
    wire _1528;
    wire [11:0] _1541;
    wire [7:0] _1525;
    wire [7:0] _1524;
    wire [1:0] _1519;
    wire [1:0] _1518;
    wire _1452;
    wire _1444;
    wire _1453;
    wire _6;
    reg _1517;
    wire [1:0] _1520;
    wire [6:0] _1514;
    wire [8:0] _1521;
    wire [7:0] _1512;
    wire [8:0] _1513;
    wire [8:0] _1522;
    wire _1523;
    wire [7:0] _1526;
    wire [31:0] _1549;
    wire [31:0] _1494;
    wire [23:0] _1506;
    wire [31:0] _1507;
    wire [31:0] _1508;
    wire [31:0] _7;
    reg [31:0] _1495;
    wire [31:0] _1550;
    wire _1566;
    wire _1564;
    wire _1559;
    wire _1557;
    wire _1556;
    wire _1558;
    wire _1560;
    wire f_host_cov_we;
    wire _1568;
    wire _1567;
    wire _1569;
    wire [7:0] _11;
    reg [7:0] _1587;
    wire [7:0] _1579;
    wire [7:0] _1580;
    wire [7:0] _1581;
    wire [7:0] _12;
    reg [7:0] _1572;
    wire [7:0] _1582;
    wire [7:0] _1583;
    wire [7:0] _1584;
    wire [7:0] _1588;
    wire [127:0] _1593;
    wire [119:0] _1595;
    wire [127:0] _1596;
    wire [127:0] _1597;
    wire [127:0] _14;
    reg [127:0] _1594;
    wire [7:0] _2439;
    wire [3:0] _2437;
    wire [3:0] _2436;
    wire _2438;
    wire [7:0] _2440;
    wire [7:0] _2434;
    wire [3:0] _2432;
    wire [3:0] _2431;
    wire _2433;
    wire [7:0] _2435;
    wire [7:0] _2429;
    wire [3:0] _2427;
    wire [3:0] _2426;
    wire _2428;
    wire [7:0] _2430;
    wire [7:0] _2424;
    wire [3:0] _2422;
    wire [3:0] _2421;
    wire _2423;
    wire [7:0] _2425;
    wire [7:0] _2419;
    wire [3:0] _2417;
    wire [3:0] _2416;
    wire _2418;
    wire [7:0] _2420;
    wire [7:0] _2414;
    wire [3:0] _2412;
    wire [3:0] _2411;
    wire _2413;
    wire [7:0] _2415;
    wire [7:0] _2409;
    wire [3:0] _2407;
    wire [3:0] _2406;
    wire _2408;
    wire [7:0] _2410;
    wire [7:0] _2404;
    wire [3:0] _2402;
    wire [3:0] _2401;
    wire _2403;
    wire [7:0] _2405;
    wire [7:0] _2399;
    wire [3:0] _2397;
    wire [3:0] _2396;
    wire _2398;
    wire [7:0] _2400;
    wire [7:0] _2394;
    wire [3:0] _2392;
    wire [3:0] _2391;
    wire _2393;
    wire [7:0] _2395;
    wire [7:0] _2389;
    wire [3:0] _2387;
    wire [3:0] _2386;
    wire _2388;
    wire [7:0] _2390;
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
    wire [7:0] _1604;
    wire [7:0] _15;
    reg [7:0] _1603;
    wire [7:0] _1631;
    wire [7:0] _16;
    reg [7:0] _1630;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2001;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2349;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2364;
    wire [7:0] _2363;
    wire [3:0] _2361;
    wire [3:0] _2360;
    wire _2362;
    wire [7:0] _2365;
    wire [127:0] _2441;
    wire [127:0] _2442;
    wire _2443;
    wire _2497;
    wire _2508;
    wire _2444;
    wire _2509;
    wire [1:0] _2533;
    wire [7:0] _2534;
    wire [7:0] _2531;
    wire [7:0] _2516;
    wire [7:0] _2517;
    wire [7:0] _2518;
    wire [7:0] _24;
    reg [7:0] _2512;
    wire [7:0] _2526;
    wire [7:0] _2527;
    wire [7:0] _2532;
    wire [7:0] _2535;
    wire [7:0] _2735;
    wire [7:0] _2736;
    wire [7:0] _2583;
    wire [7:0] _2581;
    wire [7:0] _2580;
    wire [7:0] _2579;
    wire [7:0] _2578;
    reg [7:0] _2582;
    wire [7:0] _2584;
    wire [7:0] _2585;
    wire [7:0] _2576;
    wire [7:0] _2577;
    wire [7:0] _2586;
    wire [7:0] _2636;
    wire [7:0] _2637;
    wire [7:0] _2639;
    wire [7:0] _2641;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2737;
    wire [7:0] _2771;
    wire _2732;
    wire _2731;
    wire _2729;
    wire _2730;
    wire _2728;
    wire _2727;
    wire _2726;
    wire [2:0] _2725;
    reg _2733;
    wire _2723;
    wire _2722;
    wire _2720;
    wire _2721;
    wire _2719;
    wire _2718;
    wire _2717;
    wire [2:0] _2716;
    reg _2724;
    wire _2714;
    wire _2713;
    wire _2711;
    wire _2712;
    wire _2710;
    wire _2709;
    wire _2708;
    wire [2:0] _2707;
    reg _2715;
    wire _2705;
    wire _2704;
    wire _2702;
    wire _2703;
    wire _2701;
    wire _2700;
    wire _2699;
    wire [2:0] _2698;
    reg _2706;
    wire _2696;
    wire _2695;
    wire _2693;
    wire _2694;
    wire _2692;
    wire _2691;
    wire _2690;
    wire [2:0] _2689;
    reg _2697;
    wire _2687;
    wire _2686;
    wire _2684;
    wire _2685;
    wire _2683;
    wire _2682;
    wire _2681;
    wire [2:0] _2680;
    reg _2688;
    wire _2678;
    wire _2677;
    wire _2675;
    wire _2676;
    wire _2674;
    wire _2673;
    wire _2672;
    wire [2:0] _2671;
    reg _2679;
    wire _2669;
    wire _2668;
    wire _2664;
    wire _2665;
    wire _2663;
    wire _2662;
    wire [3:0] _2762;
    wire [7:0] _2764;
    wire [1:0] _2759;
    wire [5:0] _2758;
    wire [7:0] _2760;
    wire [6:0] _2754;
    wire [7:0] _2756;
    wire _2753;
    wire [7:0] _2757;
    wire _2752;
    wire [7:0] _2761;
    wire _2751;
    wire [7:0] _2765;
    wire [7:0] _2766;
    wire [3:0] _2631;
    wire [7:0] _2633;
    wire [5:0] _2627;
    wire [7:0] _2629;
    wire [6:0] _2623;
    wire [7:0] _2625;
    wire [7:0] _2620;
    wire [7:0] _2619;
    wire [7:0] _2618;
    reg [7:0] _2622;
    wire _2602;
    wire [7:0] _2626;
    wire _2601;
    wire [7:0] _2630;
    wire _2600;
    wire [7:0] _2634;
    wire _2587;
    wire f_a_tx_en;
    wire [7:0] _2635;
    wire [7:0] _2749;
    wire [7:0] _2745;
    wire [7:0] _2743;
    wire [7:0] _2742;
    wire [7:0] _2741;
    wire [7:0] _2740;
    reg [7:0] _2744;
    wire [7:0] _2746;
    wire [7:0] _2747;
    wire [7:0] _2574;
    wire [7:0] _2572;
    wire [7:0] _2571;
    wire [7:0] _2570;
    wire [7:0] _2569;
    reg [7:0] _2573;
    wire [7:0] f_a_mask;
    wire [7:0] _2738;
    wire [7:0] _2739;
    wire [7:0] _2748;
    wire [7:0] _2750;
    wire [7:0] _2767;
    wire _2563;
    wire f_drive;
    wire _2565;
    wire [7:0] _2768;
    wire [7:0] _2770;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2659;
    wire [23:0] _2654;
    wire [2:0] _2655;
    reg _2670;
    wire [7:0] _2734;
    wire [7:0] _2772;
    reg [1:0] _2816;
    wire [3:0] _2823;
    reg _2782;
    wire [3:0] _2789;
    reg [1:0] _2778;
    wire [1:0] _2775;
    wire [3:0] _2779;
    wire [3:0] _2774;
    wire [1:0] _2773;
    reg [3:0] _2824;
    reg _2829;
    wire _7790;
    wire _7789;
    wire [7:0] _7791;
    wire [7:0] _2885;
    wire [7:0] _34;
    reg [7:0] _2864;
    wire [7:0] _35;
    wire [7:0] _7784;
    wire [4:0] _3100;
    wire _3101;
    wire _3102;
    reg [7:0] _3103;
    wire [4:0] _3094;
    wire _3095;
    wire _3096;
    reg [7:0] _3097;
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
    wire [4:0] _2896;
    wire [4:0] _2897;
    wire [4:0] _2891;
    wire [4:0] _2892;
    wire [4:0] _2898;
    reg [4:0] _2901;
    wire [4:0] _36;
    wire _2915;
    wire _2916;
    reg [7:0] _2917;
    wire [4:0] _2910;
    wire [4:0] _2911;
    wire [4:0] _37;
    reg [4:0] _2895;
    reg [7:0] _3104;
    wire [7:0] _38;
    wire [7:0] _7781;
    wire [7:0] _7775;
    wire [7:0] _7774;
    wire [7:0] _7773;
    wire [7:0] _7772;
    wire [7:0] _7771;
    wire [2:0] _3644;
    wire _3645;
    wire _3646;
    wire [47:0] _3643;
    reg [47:0] _3647;
    wire [2:0] _3638;
    wire _3639;
    wire _3640;
    reg [47:0] _3641;
    wire [2:0] _3632;
    wire _3633;
    wire _3634;
    reg [47:0] _3635;
    wire [2:0] _3626;
    wire _3627;
    wire _3628;
    reg [47:0] _3629;
    wire [2:0] _3620;
    wire _3621;
    wire _3622;
    reg [47:0] _3623;
    wire [2:0] _3614;
    wire _3615;
    wire _3616;
    reg [47:0] _3617;
    wire [2:0] _3608;
    wire _3609;
    wire _3610;
    reg [47:0] _3611;
    wire [2:0] _3113;
    wire [2:0] _3114;
    wire [2:0] _39;
    reg [2:0] _3111;
    wire _3603;
    wire _3604;
    wire [1:0] _2811;
    wire [1:0] _2813;
    wire [2:0] _3583;
    wire [28:0] _3122;
    wire [28:0] _3124;
    wire [28:0] _3125;
    wire [2:0] _3118;
    wire _3120;
    wire [28:0] _3126;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3580;
    wire [2:0] _3144;
    wire _3140;
    wire _3141;
    wire _3138;
    wire _3142;
    wire [2:0] _3145;
    wire _3135;
    wire _3136;
    wire _3133;
    wire _3132;
    wire _3134;
    wire _3137;
    wire [2:0] _3147;
    wire _3128;
    wire [2:0] _3148;
    wire [2:0] _41;
    reg [2:0] _3131;
    wire _3571;
    wire [2:0] _3573;
    wire [2:0] _3165;
    wire _3161;
    wire _3162;
    wire _3159;
    wire _3163;
    wire [2:0] _3166;
    wire _3156;
    wire _3157;
    wire _3154;
    wire _3153;
    wire _3155;
    wire _3158;
    wire [2:0] _3168;
    wire _3149;
    wire [2:0] _3169;
    wire [2:0] _42;
    reg [2:0] _3152;
    wire _3568;
    wire [2:0] _3570;
    wire [2:0] _3574;
    wire [2:0] _3186;
    wire _3182;
    wire _3183;
    wire _3180;
    wire _3184;
    wire [2:0] _3187;
    wire _3177;
    wire _3178;
    wire _3175;
    wire _3174;
    wire _3176;
    wire _3179;
    wire [2:0] _3189;
    wire _3170;
    wire [2:0] _3190;
    wire [2:0] _43;
    reg [2:0] _3173;
    wire _3564;
    wire [2:0] _3566;
    wire [2:0] _3207;
    wire _3203;
    wire _3204;
    wire _3201;
    wire _3205;
    wire [2:0] _3208;
    wire _3198;
    wire _3199;
    wire _3196;
    wire _3195;
    wire _3197;
    wire _3200;
    wire [2:0] _3210;
    wire _3191;
    wire [2:0] _3211;
    wire [2:0] _44;
    reg [2:0] _3194;
    wire _3561;
    wire [2:0] _3563;
    wire [2:0] _3567;
    wire [2:0] _3575;
    wire [2:0] _3228;
    wire _3224;
    wire _3225;
    wire _3222;
    wire _3226;
    wire [2:0] _3229;
    wire _3219;
    wire _3220;
    wire _3217;
    wire _3216;
    wire _3218;
    wire _3221;
    wire [2:0] _3231;
    wire _3212;
    wire [2:0] _3232;
    wire [2:0] _45;
    reg [2:0] _3215;
    wire _3556;
    wire [2:0] _3558;
    wire [2:0] _3249;
    wire _3245;
    wire _3246;
    wire _3243;
    wire _3247;
    wire [2:0] _3250;
    wire _3240;
    wire _3241;
    wire _3238;
    wire _3237;
    wire _3239;
    wire _3242;
    wire [2:0] _3252;
    wire _3233;
    wire [2:0] _3253;
    wire [2:0] _46;
    reg [2:0] _3236;
    wire _3553;
    wire [2:0] _3555;
    wire [2:0] _3559;
    wire [2:0] _3270;
    wire _3266;
    wire _3267;
    wire _3264;
    wire _3268;
    wire [2:0] _3271;
    wire _3261;
    wire _3262;
    wire _3259;
    wire _3258;
    wire _3260;
    wire _3263;
    wire [2:0] _3273;
    wire _3254;
    wire [2:0] _3274;
    wire [2:0] _47;
    reg [2:0] _3257;
    wire _3549;
    wire [2:0] _3551;
    wire [2:0] _3291;
    wire _3287;
    wire _3288;
    wire _3285;
    wire _3289;
    wire [2:0] _3292;
    wire _3282;
    wire _3283;
    wire _3280;
    wire _3279;
    wire _3281;
    wire _3284;
    wire [2:0] _3294;
    wire _3275;
    wire [2:0] _3295;
    wire [2:0] _48;
    reg [2:0] _3278;
    wire _3546;
    wire [2:0] _3548;
    wire [2:0] _3552;
    wire [2:0] _3560;
    wire [2:0] _3576;
    wire _3541;
    wire _3540;
    wire _3542;
    wire _3538;
    wire _3537;
    wire _3539;
    wire _3543;
    wire _3534;
    wire _3533;
    wire _3535;
    wire _3531;
    wire _3530;
    wire _3532;
    wire _3536;
    wire _3544;
    wire [2:0] _3577;
    wire [2:0] _3314;
    wire _3310;
    wire _3311;
    wire _3308;
    wire _3312;
    wire [2:0] _3315;
    wire _3305;
    wire _3306;
    wire _3304;
    wire _3307;
    wire [2:0] _3317;
    wire _3298;
    wire [2:0] _3303;
    wire _3296;
    wire [2:0] _3318;
    wire [2:0] _49;
    reg [2:0] _3301;
    wire _3519;
    wire _3518;
    wire _3520;
    wire [2:0] _3522;
    wire [2:0] _3336;
    wire _3332;
    wire _3333;
    wire _3330;
    wire _3334;
    wire [2:0] _3337;
    wire _3327;
    wire _3328;
    wire _3326;
    wire _3329;
    wire [2:0] _3339;
    wire _3320;
    wire [2:0] _3325;
    wire _3319;
    wire [2:0] _3340;
    wire [2:0] _50;
    reg [2:0] _3323;
    wire _3514;
    wire _3513;
    wire _3515;
    wire [2:0] _3517;
    wire _3523;
    wire [2:0] _3524;
    wire [2:0] _3358;
    wire _3354;
    wire _3355;
    wire _3352;
    wire _3356;
    wire [2:0] _3359;
    wire _3349;
    wire _3350;
    wire _3348;
    wire _3351;
    wire [2:0] _3361;
    wire _3342;
    wire [2:0] _3347;
    wire _3341;
    wire [2:0] _3362;
    wire [2:0] _51;
    reg [2:0] _3345;
    wire _3507;
    wire _3506;
    wire _3508;
    wire [2:0] _3510;
    wire [2:0] _3380;
    wire _3376;
    wire _3377;
    wire _3374;
    wire _3378;
    wire [2:0] _3381;
    wire _3371;
    wire _3372;
    wire _3370;
    wire _3373;
    wire [2:0] _3383;
    wire _3364;
    wire [2:0] _3369;
    wire _3363;
    wire [2:0] _3384;
    wire [2:0] _52;
    reg [2:0] _3367;
    wire _3502;
    wire _3501;
    wire _3503;
    wire [2:0] _3505;
    wire _3511;
    wire [2:0] _3512;
    wire _3525;
    wire [2:0] _3526;
    wire [2:0] _3402;
    wire _3398;
    wire _3399;
    wire _3396;
    wire _3400;
    wire [2:0] _3403;
    wire _3393;
    wire _3394;
    wire _3392;
    wire _3395;
    wire [2:0] _3405;
    wire _3386;
    wire [2:0] _3391;
    wire _3385;
    wire [2:0] _3406;
    wire [2:0] _53;
    reg [2:0] _3389;
    wire _3493;
    wire _3492;
    wire _3494;
    wire [2:0] _3496;
    wire [2:0] _3424;
    wire _3420;
    wire _3421;
    wire _3418;
    wire _3422;
    wire [2:0] _3425;
    wire _3415;
    wire _3416;
    wire _3414;
    wire _3417;
    wire [2:0] _3427;
    wire _3408;
    wire [2:0] _3413;
    wire _3407;
    wire [2:0] _3428;
    wire [2:0] _54;
    reg [2:0] _3411;
    wire _3488;
    wire _3487;
    wire _3489;
    wire [2:0] _3491;
    wire _3497;
    wire [2:0] _3498;
    wire [2:0] _3446;
    wire _3442;
    wire _3443;
    wire _3440;
    wire _3444;
    wire [2:0] _3447;
    wire _3437;
    wire _3438;
    wire _3436;
    wire _3439;
    wire [2:0] _3449;
    wire _3430;
    wire [2:0] _3435;
    wire _3429;
    wire [2:0] _3450;
    wire [2:0] _55;
    reg [2:0] _3433;
    wire _3481;
    wire _3480;
    wire _3482;
    wire [2:0] _3484;
    wire [2:0] _3468;
    wire _3464;
    wire _3465;
    wire _3462;
    wire _3466;
    wire [2:0] _3469;
    wire _3459;
    wire _3460;
    wire _3458;
    wire _3461;
    wire [2:0] _3471;
    wire _3452;
    wire [2:0] _3457;
    wire _3451;
    wire [2:0] _3472;
    wire [2:0] _56;
    reg [2:0] _3455;
    wire _3476;
    wire _3475;
    wire _3477;
    wire [2:0] _3479;
    wire _3485;
    wire [2:0] _3486;
    wire _3499;
    wire [2:0] _3500;
    wire _3527;
    wire [2:0] _3528;
    wire [2:0] _3529;
    wire [2:0] _3578;
    wire [2:0] _3473;
    wire _3579;
    wire [28:0] _3582;
    wire [31:0] _3584;
    wire [47:0] _3585;
    reg [47:0] _3588;
    wire [47:0] _57;
    reg [47:0] _3605;
    wire [2:0] _3598;
    wire [2:0] _3599;
    wire [2:0] _58;
    reg [2:0] _3596;
    reg [47:0] _3648;
    wire [47:0] _59;
    wire [7:0] _7770;
    wire [2:0] _7769;
    reg [7:0] _7776;
    wire [7:0] _7778;
    wire [7:0] _7767;
    wire [7:0] _7766;
    wire [7:0] _7765;
    wire [31:0] _61;
    wire _3649;
    wire _3650;
    wire [31:0] _3652;
    wire [31:0] _62;
    wire [7:0] _7764;
    wire [1:0] _7763;
    reg [7:0] _7768;
    wire [7:0] _7757;
    wire [7:0] _7755;
    wire [7:0] _7753;
    wire [7:0] _7751;
    wire [7:0] _7749;
    wire [7:0] _7747;
    wire [7:0] _7745;
    wire [7:0] _7743;
    wire [2:0] _7741;
    reg [7:0] _7758;
    wire _7740;
    wire [7:0] _7760;
    wire [7:0] _7736;
    wire [7:0] _7734;
    wire [7:0] _7732;
    wire [15:0] _63;
    wire [7:0] _7731;
    wire [7:0] _64;
    wire [3:0] _7729;
    wire [7:0] _7730;
    wire [7:0] _7727;
    wire [3:0] _7725;
    wire [7:0] _7726;
    wire [23:0] _3656;
    wire [23:0] _65;
    wire [7:0] _7723;
    wire [7:0] _7722;
    wire [7:0] _7721;
    wire [7:0] _7720;
    wire [7:0] _7719;
    wire [7:0] _3692;
    wire _3688;
    wire _3689;
    wire _3680;
    wire _3677;
    wire _3678;
    wire _3674;
    wire _3671;
    wire _3672;
    wire _3673;
    wire _3675;
    wire _3679;
    wire _3681;
    wire _3667;
    wire _3682;
    wire _3683;
    wire _3690;
    wire [7:0] _3693;
    wire [7:0] _3695;
    wire [7:0] _66;
    reg [7:0] _3686;
    wire [7:0] _3734;
    wire _3730;
    wire _3731;
    wire _3722;
    wire _3719;
    wire _3720;
    wire _3716;
    wire _3713;
    wire _3714;
    wire _3715;
    wire _3717;
    wire _3721;
    wire _3723;
    wire _3666;
    wire _3708;
    wire _3709;
    wire _3724;
    wire _3725;
    wire _3732;
    wire [7:0] _3735;
    wire [7:0] _3737;
    wire [7:0] _67;
    reg [7:0] _3728;
    wire [7:0] _3780;
    wire _3776;
    wire _3777;
    wire _3770;
    wire _3771;
    wire _3778;
    wire [7:0] _3781;
    wire [7:0] _3783;
    wire [7:0] _68;
    reg [7:0] _3774;
    wire [7:0] _3793;
    wire _3789;
    wire _3790;
    wire _3791;
    wire [7:0] _3794;
    wire [7:0] _3796;
    wire [7:0] _69;
    reg [7:0] _3787;
    wire [7:0] _3825;
    wire _3821;
    wire _3822;
    wire _3823;
    wire [7:0] _3826;
    wire _3810;
    wire _3809;
    wire _3811;
    wire _3812;
    wire _70;
    reg _3659;
    wire [7:0] _3828;
    wire [7:0] _71;
    reg [7:0] _3819;
    wire [39:0] _3829;
    wire [39:0] _72;
    wire [7:0] _7718;
    wire [3:0] _7717;
    reg [7:0] _7738;
    wire [7:0] _7714;
    wire [6:0] _73;
    wire [7:0] _7712;
    wire [7:0] _7711;
    wire [4:0] _7708;
    wire _7706;
    wire [7:0] _7709;
    wire [7:0] _7705;
    wire [7:0] _7704;
    wire [7:0] _7703;
    wire [7:0] _7702;
    wire _3883;
    wire _3845;
    wire _3879;
    wire _3884;
    wire _3886;
    wire _74;
    reg _3882;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7701;
    wire [3:0] _3895;
    wire _3897;
    wire [7:0] _3898;
    wire [7:0] _3899;
    wire [7:0] _78;
    reg [7:0] _2647;
    wire [3:0] _3900;
    wire _3902;
    wire [7:0] _3903;
    wire [7:0] _3904;
    wire [7:0] _79;
    reg [7:0] _2650;
    wire [3:0] _3905;
    wire _3907;
    wire [7:0] _3908;
    wire [7:0] _3909;
    wire [7:0] _80;
    reg [7:0] _2653;
    wire [3:0] _7699;
    reg [7:0] _7715;
    wire [7:0] _7697;
    wire [2:0] _3961;
    wire [2:0] _3931;
    wire [2:0] _3932;
    wire [2:0] _3962;
    wire [2:0] _3964;
    wire [2:0] _3966;
    wire [2:0] _81;
    reg [2:0] _3928;
    wire [7:0] _4025;
    wire [2:0] _4018;
    wire [2:0] _3988;
    wire [2:0] _3989;
    wire [2:0] _4019;
    wire [2:0] _4021;
    wire [2:0] _4023;
    wire [2:0] _82;
    reg [2:0] _3985;
    wire [7:0] _4024;
    wire [15:0] _4026;
    wire [15:0] _83;
    wire [7:0] _7696;
    wire [7:0] _7695;
    wire [7:0] _7694;
    wire [23:0] _4031;
    wire [23:0] _4043;
    wire [3:0] _4039;
    wire _4041;
    wire _4037;
    wire _4035;
    wire _4038;
    wire _4042;
    wire [23:0] _4044;
    wire [23:0] _4045;
    wire [23:0] _4046;
    wire [23:0] _84;
    reg [23:0] _4032;
    wire [7:0] _7693;
    wire [31:0] _4047;
    wire [31:0] _4048;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7692;
    wire [5:0] _87;
    wire [7:0] _7691;
    wire [2:0] _4121;
    wire [2:0] _4123;
    wire [2:0] _88;
    reg [2:0] _4120;
    wire [2:0] _89;
    wire _4116;
    wire [2:0] _4106;
    wire [2:0] _4103;
    wire [2:0] _4107;
    wire [2:0] _4099;
    wire [2:0] _4100;
    wire [2:0] _4108;
    wire _4091;
    wire _4084;
    wire _4085;
    wire _4086;
    wire _4087;
    wire _4092;
    wire _4093;
    wire _4079;
    wire _4080;
    wire _4081;
    wire _4076;
    wire _4077;
    wire _4131;
    wire _4133;
    wire [1:0] _4135;
    wire _4128;
    wire _4130;
    wire [1:0] _4137;
    wire [1:0] _4138;
    wire [1:0] _90;
    reg [1:0] _4073;
    wire _4074;
    wire _4075;
    wire _4078;
    wire _4082;
    wire _91;
    reg _1511;
    wire _4067;
    wire _4066;
    wire _4068;
    wire _4064;
    wire _4061;
    wire _4056;
    wire _4057;
    wire _4058;
    wire _4059;
    wire _4062;
    wire [1:0] _1577;
    wire [1:0] _1576;
    wire _1578;
    wire _4141;
    wire _1491;
    wire _1492;
    wire _4142;
    wire _92;
    reg _1553;
    wire _4063;
    wire _4065;
    wire _4069;
    wire _4053;
    wire _4052;
    wire _4054;
    wire _4070;
    wire _4083;
    wire _4094;
    wire [2:0] _4109;
    wire _4111;
    wire _4112;
    wire _4117;
    wire _4149;
    wire _4145;
    wire _4144;
    wire _4146;
    wire _4147;
    wire _93;
    reg _3832;
    wire _4151;
    wire _94;
    reg _4115;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1451;
    wire [7:0] _1448;
    wire _3814;
    wire _3815;
    wire _4152;
    wire _4153;
    wire _98;
    reg _1443;
    wire _1439;
    wire _1440;
    wire _3813;
    wire _3816;
    wire _4155;
    wire _4157;
    wire _99;
    reg _2822;
    wire _100;
    wire _3784;
    wire _4162;
    wire _4164;
    wire _101;
    reg _4160;
    wire _102;
    wire _4165;
    wire f_pkt_drop1;
    wire _103;
    wire _4167;
    wire f_pkt_drop0;
    wire _104;
    wire _4174;
    wire _4172;
    wire _3768;
    wire _3761;
    wire _3769;
    wire _3706;
    wire _3702;
    wire _3707;
    wire _4169;
    wire _105;
    wire _4170;
    wire _4171;
    wire _4173;
    wire _4175;
    wire _4177;
    wire _4179;
    wire _106;
    reg _2819;
    wire _107;
    wire [7:0] _7689;
    wire _4181;
    wire [7:0] _4182;
    wire [7:0] _4183;
    wire [7:0] _108;
    reg [7:0] _2644;
    wire [7:0] _7688;
    wire [7:0] _7686;
    wire _109;
    wire _110;
    wire _111;
    wire _7683;
    wire _112;
    wire _7682;
    wire _2783;
    wire _2784;
    wire _113;
    wire _4192;
    wire _4193;
    wire _4195;
    wire _4186;
    wire _4185;
    wire _4187;
    wire _4188;
    wire _114;
    reg _4191;
    wire _4197;
    wire _4199;
    wire _115;
    reg _2857;
    wire [3:0] _4216;
    wire [3:0] _4214;
    wire [3:0] _4217;
    wire _3592;
    wire [2:0] _4205;
    wire _4207;
    wire _4203;
    wire _4204;
    wire _4208;
    wire _4211;
    wire _116;
    reg _3591;
    wire _3593;
    wire _3106;
    wire _3107;
    wire _3108;
    wire _4212;
    wire [3:0] _4218;
    reg [3:0] _4221;
    wire [3:0] _117;
    wire _2851;
    wire _2852;
    wire [4:0] _4225;
    wire [3:0] _4222;
    wire _4224;
    wire [4:0] _4226;
    wire [4:0] _4227;
    wire [4:0] _118;
    reg [4:0] _2844;
    wire [5:0] _2845;
    wire _2846;
    wire _2847;
    wire _2841;
    wire _2848;
    wire [5:0] _2831;
    wire [4:0] _4232;
    wire _4231;
    wire [5:0] _4233;
    wire [3:0] _4228;
    wire _4230;
    wire [5:0] _4234;
    wire [5:0] _4235;
    wire [5:0] _119;
    reg [5:0] _2832;
    wire [4:0] _2833;
    wire _2835;
    wire [4:0] _2837;
    wire [5:0] _2838;
    wire _2839;
    wire _2840;
    wire _2849;
    wire _2853;
    wire _2854;
    wire _2858;
    wire _120;
    wire _4240;
    wire _4242;
    wire _4238;
    wire _4244;
    wire _4245;
    wire _4246;
    wire _4236;
    wire _4247;
    wire _4249;
    wire _121;
    reg _2788;
    wire _122;
    wire [1:0] _7612;
    wire [1:0] _7608;
    wire _7599;
    wire [1:0] _7601;
    wire _7598;
    wire [1:0] _7603;
    wire _7597;
    wire [1:0] _7605;
    wire [1:0] _7606;
    wire [7:0] _1430;
    wire _1432;
    wire _1423;
    wire [15:0] _1418;
    wire _1419;
    wire _1420;
    wire _1417;
    wire _1421;
    wire _1424;
    wire [3:0] _1414;
    wire _1416;
    wire _1425;
    wire _1412;
    wire _1408;
    wire _1409;
    wire _1406;
    wire _1410;
    wire _1413;
    wire _1404;
    wire [15:0] _1399;
    wire _1400;
    wire _1397;
    wire _1401;
    wire _1395;
    wire _1402;
    wire _1405;
    wire [1:0] _1394;
    reg _1426;
    wire _1393;
    wire _1427;
    wire _1386;
    wire _1385;
    wire _1387;
    wire _1388;
    wire _1389;
    wire [3:0] _1383;
    reg _1390;
    wire _1391;
    wire [15:0] _1378;
    wire _1380;
    wire [16:0] _1373;
    wire [15:0] _1368;
    wire [15:0] _1367;
    wire _1365;
    wire _1366;
    wire [15:0] _1369;
    wire [16:0] _1370;
    wire [16:0] _1371;
    reg [16:0] _1374;
    wire _1375;
    wire _1376;
    wire [15:0] _1360;
    wire _1362;
    wire [13:0] _1352;
    wire [16:0] _1353;
    wire [15:0] _1349;
    wire [15:0] _1348;
    wire _1346;
    wire _1347;
    wire [15:0] _1350;
    wire [16:0] _1351;
    wire [16:0] _1354;
    reg [16:0] _1357;
    wire [16:0] _1344;
    wire _1358;
    wire _1359;
    wire _1363;
    wire _1377;
    wire [1:0] _1286;
    reg [15:0] _1341;
    wire _1343;
    wire _1381;
    wire [7:0] _1335;
    wire _1337;
    wire _1338;
    wire _1334;
    wire _1339;
    wire [7:0] _1328;
    wire [7:0] _1326;
    wire [7:0] _1327;
    wire [7:0] _1329;
    wire _1331;
    wire _1332;
    wire _1340;
    wire _1382;
    wire _1392;
    wire _1428;
    wire _1429;
    wire _1433;
    wire f_fire3;
    wire [7:0] _879;
    wire _881;
    wire _867;
    wire _863;
    wire _864;
    wire _861;
    wire _865;
    wire _868;
    wire [3:0] _858;
    wire _860;
    wire _869;
    wire _853;
    wire _849;
    wire _850;
    wire _847;
    wire _851;
    wire _854;
    wire _845;
    wire [15:0] _840;
    wire _841;
    wire _835;
    wire _842;
    wire _833;
    wire _843;
    wire _846;
    wire [1:0] _832;
    reg _870;
    wire _831;
    wire _871;
    wire _739;
    wire _738;
    wire _740;
    wire _744;
    wire _745;
    wire [3:0] _736;
    reg _823;
    wire _824;
    wire [15:0] _731;
    wire _733;
    wire [15:0] _721;
    wire [15:0] _720;
    wire _718;
    wire _719;
    wire [15:0] _722;
    wire [16:0] _723;
    wire [16:0] _724;
    reg [16:0] _727;
    wire _728;
    wire _729;
    wire [15:0] _713;
    wire _715;
    wire [16:0] _706;
    wire [15:0] _460;
    wire [15:0] _459;
    wire _457;
    wire _458;
    wire [15:0] _461;
    wire [16:0] _462;
    wire [16:0] _707;
    reg [16:0] _710;
    wire [16:0] _450;
    wire _711;
    wire _712;
    wire _716;
    wire _730;
    wire [1:0] _436;
    reg [15:0] _446;
    wire _448;
    wire _734;
    wire [7:0] _430;
    wire _432;
    wire _433;
    wire _416;
    wire _434;
    wire [7:0] _409;
    wire [7:0] _407;
    wire [7:0] _408;
    wire [7:0] _410;
    wire _412;
    wire [2:0] _7337;
    wire [5:0] _4266;
    wire [5:0] _4253;
    wire [5:0] _123;
    reg [5:0] _4252;
    wire _4256;
    wire [5:0] _4257;
    wire [5:0] _4258;
    wire [5:0] _4267;
    wire _4254;
    wire [5:0] _4268;
    wire [5:0] _4269;
    wire [5:0] _124;
    reg [5:0] _1447;
    wire [5:0] _4262;
    wire [5:0] _4261;
    wire [5:0] _4260;
    wire [5:0] _4259;
    reg [5:0] _4263;
    wire _4264;
    wire _4265;
    wire [2:0] _7333;
    wire _7328;
    wire [2:0] _7330;
    wire [7:0] _2806;
    wire _2808;
    wire _2809;
    wire _2804;
    wire _2805;
    wire f_unexp_now;
    wire _4273;
    wire _4274;
    wire _4276;
    wire _4277;
    wire _4272;
    wire _4270;
    wire _4278;
    wire _125;
    reg _2801;
    wire _2802;
    wire [15:0] _7322;
    wire [15:0] _7318;
    wire [15:0] _7319;
    wire _7315;
    wire _7316;
    wire _7317;
    wire [15:0] _7320;
    wire [2:0] _7183;
    wire [2:0] _7181;
    wire [2:0] _7180;
    wire [2:0] _7179;
    wire [2:0] _7178;
    wire [7:0] _1225;
    wire _1227;
    wire _1218;
    wire _1214;
    wire _1215;
    wire _1212;
    wire _1216;
    wire _1219;
    wire [3:0] _1209;
    wire _1211;
    wire _1220;
    wire _1207;
    wire _1203;
    wire _1204;
    wire _1201;
    wire _1205;
    wire _1208;
    wire _1199;
    wire [15:0] _1194;
    wire _1195;
    wire _1189;
    wire _1196;
    wire _1187;
    wire _1197;
    wire _1200;
    wire [1:0] _1186;
    reg _1221;
    wire _1185;
    wire _1222;
    wire _1178;
    wire _1177;
    wire _1179;
    wire _1180;
    wire _1181;
    wire [3:0] _1175;
    reg _1182;
    wire _1183;
    wire [15:0] _1170;
    wire _1172;
    wire [15:0] _1160;
    wire [15:0] _1159;
    wire _1157;
    wire _1158;
    wire [15:0] _1161;
    wire [16:0] _1162;
    wire [16:0] _1163;
    reg [16:0] _1166;
    wire _1167;
    wire _1168;
    wire [15:0] _1152;
    wire _1154;
    wire [16:0] _1145;
    wire [15:0] _1097;
    wire [15:0] _1096;
    wire _1094;
    wire _1095;
    wire [15:0] _1098;
    wire [16:0] _1099;
    wire [16:0] _1146;
    reg [16:0] _1149;
    wire [16:0] _1092;
    wire _1150;
    wire _1151;
    wire _1155;
    wire _1169;
    wire [1:0] _1088;
    reg [15:0] _1089;
    wire _1091;
    wire _1173;
    wire [7:0] _1082;
    wire _1084;
    wire _1085;
    wire _1081;
    wire _1086;
    wire [7:0] _1075;
    wire [7:0] _1073;
    wire [7:0] _1074;
    wire [7:0] _1076;
    wire _1078;
    wire _1079;
    wire _1087;
    wire _1174;
    wire _1184;
    wire _1223;
    wire _1224;
    wire _1228;
    wire f_fire2;
    wire [1:0] _1232;
    wire [1:0] f_policy;
    wire _913;
    wire f_valid3;
    wire [7:0] _903;
    wire f_valid2;
    wire [7:0] _897;
    wire [7:0] _891;
    wire [7:0] _885;
    wire [7:0] _886;
    wire [7:0] _892;
    wire [7:0] _898;
    wire [7:0] f_relevant;
    wire [7:0] _905;
    wire _907;
    wire _908;
    wire f_amb_now;
    wire _910;
    wire _914;
    wire [7:0] _877;
    wire [7:0] _4283;
    wire [7:0] _4284;
    wire _4280;
    wire [7:0] _4282;
    wire _4279;
    wire [7:0] _4285;
    wire [7:0] _4287;
    wire [7:0] _126;
    reg [7:0] _876;
    wire [7:0] f_multi_eff;
    wire [7:0] _1068;
    wire _1070;
    wire _1061;
    wire _1057;
    wire _1058;
    wire _1055;
    wire _1059;
    wire _1062;
    wire [15:0] _856;
    wire _4292;
    wire _4291;
    wire _4293;
    wire _4290;
    wire _4294;
    wire _4289;
    wire _4295;
    wire [14:0] _4288;
    wire [15:0] _4296;
    wire [15:0] _127;
    reg [15:0] _857;
    wire [3:0] _1052;
    wire _1054;
    wire _1063;
    wire _1050;
    wire _1046;
    wire _1047;
    wire _1044;
    wire _1048;
    wire _1051;
    wire _1042;
    wire [15:0] _1037;
    wire _1038;
    wire _1032;
    wire _1039;
    wire _1030;
    wire _1040;
    wire _1043;
    wire [1:0] _1029;
    reg _1064;
    wire [1:0] _4297;
    wire [1:0] _4298;
    wire [1:0] _128;
    reg [1:0] _828;
    wire _830;
    wire _1028;
    wire _1065;
    wire _4302;
    wire _4300;
    wire _4303;
    wire _4305;
    wire _4307;
    wire _129;
    reg _822;
    wire [7:0] _4811;
    wire _4812;
    wire [7:0] _4777;
    wire [7:0] _4778;
    wire [15:0] _4779;
    wire [15:0] _4773;
    wire [14:0] _4771;
    wire [15:0] _4772;
    wire [15:0] _4774;
    wire [14:0] _4768;
    wire [15:0] _4769;
    wire [14:0] _4761;
    wire [15:0] _4762;
    wire [15:0] _4764;
    wire [14:0] _4758;
    wire [15:0] _4759;
    wire [14:0] _4751;
    wire [15:0] _4752;
    wire [15:0] _4754;
    wire [14:0] _4748;
    wire [15:0] _4749;
    wire [14:0] _4741;
    wire [15:0] _4742;
    wire [15:0] _4744;
    wire [14:0] _4738;
    wire [15:0] _4739;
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
    wire [15:0] _4694;
    wire [15:0] _4695;
    wire _4696;
    wire [15:0] _4705;
    wire _4706;
    wire [15:0] _4715;
    wire _4716;
    wire [15:0] _4725;
    wire _4726;
    wire [15:0] _4735;
    wire _4736;
    wire [15:0] _4745;
    wire _4746;
    wire [15:0] _4755;
    wire _4756;
    wire [15:0] _4765;
    wire _4766;
    wire [15:0] _4775;
    wire [7:0] _4689;
    wire [6:0] _4686;
    wire [7:0] _4688;
    wire [7:0] _4690;
    wire [6:0] _4683;
    wire [7:0] _4685;
    wire [6:0] _4676;
    wire [7:0] _4678;
    wire [7:0] _4680;
    wire [6:0] _4673;
    wire [7:0] _4675;
    wire [6:0] _4666;
    wire [7:0] _4668;
    wire [7:0] _4670;
    wire [6:0] _4663;
    wire [7:0] _4665;
    wire [6:0] _4656;
    wire [7:0] _4658;
    wire [7:0] _4660;
    wire [6:0] _4653;
    wire [7:0] _4655;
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
    reg [7:0] _4609;
    wire _4329;
    wire [7:0] _4610;
    wire [7:0] _4328;
    wire [7:0] _4611;
    wire _4612;
    wire [7:0] _4621;
    wire _4622;
    wire [7:0] _4631;
    wire _4632;
    wire [7:0] _4641;
    wire _4642;
    wire [7:0] _4651;
    wire _4652;
    wire [7:0] _4661;
    wire _4662;
    wire [7:0] _4671;
    wire _4672;
    wire [7:0] _4681;
    wire _4682;
    wire [7:0] _4691;
    wire [15:0] _4692;
    wire _4322;
    wire [15:0] _4325;
    wire _4783;
    wire [15:0] _4785;
    wire [15:0] _4781;
    wire [15:0] _4786;
    wire [15:0] _130;
    reg [15:0] _3655;
    wire _4802;
    wire _4798;
    wire _4796;
    wire _4797;
    wire _4799;
    wire _4794;
    wire _4800;
    wire _4804;
    wire _4806;
    wire _131;
    reg _4320;
    wire [15:0] _4326;
    reg [15:0] _4780;
    wire _4810;
    wire _4808;
    wire _4813;
    wire _4313;
    reg _4316;
    wire _4312;
    wire _4317;
    wire _4814;
    wire [1:0] _4308;
    wire _4310;
    wire _4311;
    wire _4816;
    wire _132;
    reg _818;
    wire [15:0] _4831;
    wire [15:0] _4839;
    wire _4841;
    wire _4818;
    wire _4842;
    wire _4844;
    wire _4845;
    wire _4846;
    wire _4847;
    wire _4849;
    wire _4851;
    wire _133;
    reg _815;
    wire [2:0] _4855;
    wire [3:0] _4852;
    wire _4854;
    wire [2:0] _4856;
    wire [2:0] _4857;
    wire [2:0] _134;
    reg [2:0] _808;
    wire [1:0] _809;
    wire _811;
    wire _812;
    wire _819;
    wire _4865;
    wire _4866;
    wire [4:0] _4861;
    wire _4863;
    wire _4858;
    wire _4860;
    wire _4864;
    wire _4867;
    wire [7:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _135;
    reg [7:0] _4837;
    wire _4877;
    wire _4878;
    wire [4:0] _4873;
    wire _4875;
    wire _4870;
    wire _4872;
    wire _4876;
    wire _4879;
    wire [7:0] _4880;
    wire [7:0] _4881;
    wire [7:0] _136;
    reg [7:0] _4834;
    wire [15:0] _4838;
    wire _4889;
    wire _4890;
    wire [4:0] _4885;
    wire _4887;
    wire _4882;
    wire _4884;
    wire _4888;
    wire _4891;
    wire [7:0] _4892;
    wire [7:0] _4893;
    wire [7:0] _137;
    reg [7:0] _4829;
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
    wire [7:0] _138;
    reg [7:0] _4826;
    wire [15:0] _4830;
    wire [15:0] _4944;
    wire [15:0] _4945;
    wire [15:0] _4946;
    wire _4948;
    wire _4919;
    wire _4920;
    wire _4922;
    wire _4923;
    wire _4924;
    wire _4925;
    wire _4927;
    wire _139;
    reg g_crc_bad;
    wire _4921;
    wire _4938;
    wire [5:0] _4936;
    wire _4937;
    wire _4939;
    wire _4940;
    wire _4941;
    wire _4942;
    wire _4943;
    wire _4931;
    wire _4929;
    wire _4928;
    wire _4930;
    wire _4932;
    wire _140;
    reg g_resid_chk;
    wire _4949;
    wire _4951;
    wire _4953;
    wire _141;
    reg _805;
    wire _4957;
    wire _4955;
    wire _4958;
    wire _4960;
    wire _4962;
    wire _142;
    reg _797;
    wire [15:0] _4977;
    wire [15:0] _4985;
    wire _4987;
    wire _4964;
    wire _4988;
    wire _4990;
    wire _4991;
    wire _4992;
    wire _4993;
    wire _4995;
    wire _4997;
    wire _143;
    reg _794;
    wire _5005;
    wire _5006;
    wire [4:0] _5001;
    wire _5003;
    wire _4998;
    wire _5000;
    wire _5004;
    wire _5007;
    wire [7:0] _5008;
    wire [7:0] _5009;
    wire [7:0] _144;
    reg [7:0] _4983;
    wire _5017;
    wire _5018;
    wire [4:0] _5013;
    wire _5015;
    wire _5010;
    wire _5012;
    wire _5016;
    wire _5019;
    wire [7:0] _5020;
    wire [7:0] _5021;
    wire [7:0] _145;
    reg [7:0] _4980;
    wire [15:0] _4984;
    wire _5029;
    wire _5030;
    wire [4:0] _5025;
    wire _5027;
    wire _5022;
    wire _5024;
    wire _5028;
    wire _5031;
    wire [7:0] _5032;
    wire [7:0] _5033;
    wire [7:0] _146;
    reg [7:0] _4975;
    wire _5041;
    wire _5042;
    wire [4:0] _5037;
    wire _5039;
    wire _5034;
    wire _5036;
    wire _5040;
    wire _5043;
    wire [7:0] _5044;
    wire [7:0] _5045;
    wire [7:0] _147;
    reg [7:0] _4972;
    wire [15:0] _4976;
    wire [15:0] _5084;
    wire [15:0] _5085;
    wire [15:0] _5086;
    wire _5088;
    wire _5059;
    wire _5060;
    wire _5062;
    wire _5063;
    wire _5064;
    wire _5065;
    wire _5067;
    wire _148;
    reg g_crc_bad_0;
    wire _5061;
    wire _5078;
    wire _5077;
    wire _5079;
    wire _5080;
    wire _5081;
    wire _5082;
    wire _5083;
    wire _5071;
    wire _5069;
    wire _5068;
    wire _5070;
    wire _5072;
    wire _149;
    reg g_resid_chk_0;
    wire _5089;
    wire _5091;
    wire _5093;
    wire _150;
    reg _791;
    wire _5095;
    wire [7:0] _5096;
    wire [7:0] _5097;
    wire [7:0] _151;
    reg [7:0] _781;
    wire [6:0] _782;
    wire [6:0] _778;
    wire _783;
    wire _776;
    wire _774;
    wire _772;
    wire _770;
    wire _768;
    wire _766;
    wire _764;
    wire _763;
    wire _765;
    wire _767;
    wire _769;
    wire _771;
    wire _773;
    wire _775;
    wire f_flag6;
    wire [5:0] _761;
    wire [5:0] _5136;
    wire [5:0] _5134;
    wire [5:0] _5137;
    wire [5:0] _5130;
    wire [5:0] _5131;
    wire _5126;
    wire _5119;
    wire _5120;
    wire _5108;
    wire _5107;
    wire _5109;
    wire _5102;
    wire _5103;
    wire _5110;
    wire _5099;
    wire _5098;
    wire _5100;
    wire _5101;
    wire _5112;
    wire _152;
    reg _5106;
    wire _5121;
    wire _5118;
    wire _5122;
    wire _5115;
    wire _5116;
    wire _4789;
    wire _4787;
    wire _4788;
    wire _4790;
    reg _4793;
    wire _5113;
    wire _5114;
    wire _5117;
    wire _5123;
    wire _153;
    wire _5127;
    wire _5125;
    wire _5128;
    wire [5:0] _5139;
    reg [5:0] _5142;
    wire [5:0] f_rx_rc;
    wire _2906;
    wire _2907;
    wire _5144;
    wire _4200;
    wire _4201;
    wire _5145;
    wire _5148;
    wire _155;
    reg _2904;
    wire _2908;
    wire _2888;
    wire _2886;
    wire _5155;
    wire _5151;
    wire _5149;
    wire _5150;
    wire _5152;
    wire _5156;
    wire f_rx_push;
    wire _2887;
    wire _2889;
    wire _5132;
    wire [5:0] _5138;
    wire [5:0] _5157;
    reg [5:0] _5160;
    wire [5:0] f_rx_used;
    wire _762;
    wire _758;
    wire [6:0] _5180;
    wire [7:0] _5181;
    wire [3:0] _5176;
    wire [7:0] _5177;
    wire [5:0] _5173;
    wire [7:0] _5174;
    wire [6:0] _5170;
    wire [7:0] _5171;
    wire [1:0] _2616;
    wire _2609;
    wire [1:0] _2617;
    reg [7:0] _5179;
    wire [7:0] _5182;
    wire _5168;
    wire _5167;
    wire _5166;
    wire _5165;
    wire _5164;
    wire _5163;
    wire _5162;
    wire _5161;
    wire [7:0] _5169;
    wire [7:0] _4606;
    reg [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _754;
    wire [7:0] _5186;
    wire _5189;
    wire [7:0] _5190;
    wire [7:0] _5191;
    wire [7:0] _159;
    reg [7:0] _5187;
    wire [7:0] _5210;
    wire _5196;
    wire [7:0] _5197;
    wire [7:0] _5198;
    wire [7:0] _160;
    reg [7:0] _5194;
    wire _5208;
    wire [7:0] _5211;
    wire [7:0] _5207;
    wire [1:0] _5204;
    wire [1:0] _5202;
    wire [1:0] _5201;
    wire [1:0] _5200;
    wire [1:0] _5199;
    reg [1:0] _5203;
    wire [1:0] _5205;
    reg [7:0] _5212;
    wire [7:0] _5213;
    wire [7:0] _161;
    reg [7:0] _748;
    wire _750;
    wire f_tx_head_mark;
    wire [5:0] _7162;
    wire [5:0] _7160;
    wire [5:0] _7163;
    wire _3665;
    wire _4408;
    wire _4405;
    wire _5219;
    wire _162;
    reg _4090;
    wire _4406;
    wire _3660;
    wire _3661;
    wire _2302;
    wire [2:0] _2296;
    wire _2291;
    wire g_tx_bit;
    wire _2292;
    wire _2293;
    wire _2294;
    wire [2:0] _2297;
    wire _2299;
    wire _2300;
    wire _2261;
    wire _2301;
    wire _2303;
    reg _2306;
    wire _2254;
    wire [5:0] _2241;
    wire _2246;
    wire _2247;
    wire [9:0] _2237;
    wire _2239;
    wire _2240;
    wire _2248;
    wire _7145;
    wire _7146;
    wire _7147;
    wire [1:0] _7150;
    wire _7138;
    wire _7139;
    wire _7140;
    wire _7141;
    wire [1:0] _7143;
    wire [2:0] _7124;
    wire [2:0] _7121;
    wire _7117;
    wire _7115;
    wire _7116;
    wire _7118;
    wire [2:0] _7122;
    wire _7113;
    wire [2:0] _7125;
    wire _7126;
    wire [2:0] _7107;
    wire _7103;
    wire _7101;
    wire _7102;
    wire _7104;
    wire [2:0] _7108;
    wire _7099;
    wire [2:0] _7110;
    wire _7111;
    wire _7127;
    wire _7128;
    wire _7129;
    wire _7095;
    wire _7093;
    wire _7096;
    wire [15:0] _7088;
    wire _7089;
    wire _7086;
    wire _7090;
    wire _7084;
    wire _7085;
    wire _7091;
    wire _7097;
    wire _7130;
    wire [1:0] _7132;
    wire [1:0] _7134;
    wire [1:0] _7080;
    wire _7074;
    wire [1:0] _7076;
    wire [1:0] _7078;
    wire [1:0] _7081;
    wire _5251;
    wire _5252;
    wire _163;
    reg _5222;
    wire _5264;
    wire _5262;
    wire _5263;
    reg _5265;
    wire _5266;
    wire _5267;
    wire _5259;
    wire _5256;
    wire _5253;
    wire _5254;
    wire _5257;
    wire _5258;
    wire _5260;
    wire _5268;
    wire _5270;
    wire _5272;
    wire _5274;
    wire _5276;
    wire _164;
    reg f_lane0_out;
    wire _3923;
    wire _3924;
    wire _2175;
    wire _2172;
    wire [13:0] _2163;
    wire [15:0] _2164;
    wire [14:0] _2160;
    wire [15:0] _2161;
    wire [15:0] _2165;
    wire [14:0] _2157;
    wire [15:0] _2158;
    wire _2155;
    wire [15:0] _2166;
    reg [15:0] _2169;
    wire _2170;
    wire _2154;
    wire _2171;
    wire _2173;
    wire _2176;
    wire _2199;
    wire _3919;
    wire _3920;
    wire _3916;
    wire _3914;
    wire _7048;
    wire _7049;
    wire _7050;
    wire [1:0] _7053;
    wire _7041;
    wire _7042;
    wire _7043;
    wire _7044;
    wire [1:0] _7046;
    wire [2:0] _7027;
    wire [2:0] _7024;
    wire _7020;
    wire _7018;
    wire _7019;
    wire _7021;
    wire [2:0] _7025;
    wire _7016;
    wire [2:0] _7028;
    wire _7029;
    wire [2:0] _7010;
    wire _7006;
    wire _7004;
    wire _7005;
    wire _7007;
    wire [2:0] _7011;
    wire _7002;
    wire [2:0] _7013;
    wire _7014;
    wire _7030;
    wire _7031;
    wire _7032;
    wire _6998;
    wire _6996;
    wire _6999;
    wire [15:0] _6991;
    wire _6992;
    wire _6989;
    wire _6993;
    wire _6987;
    wire _6988;
    wire _6994;
    wire _7000;
    wire _7033;
    wire [1:0] _7035;
    wire [1:0] _7037;
    wire [1:0] _6983;
    wire _6977;
    wire [1:0] _6979;
    wire [1:0] _6981;
    wire [1:0] _6984;
    wire _5308;
    wire _5309;
    wire _165;
    reg _5279;
    wire _5321;
    wire _5319;
    wire _5320;
    reg _5322;
    wire _5323;
    wire _5324;
    wire _5316;
    wire _5313;
    wire _5310;
    wire _5311;
    wire _5314;
    wire _5315;
    wire _5317;
    wire _5325;
    wire _5327;
    wire _5329;
    wire _5331;
    wire _5333;
    wire _166;
    reg f_lane1_out;
    wire _3980;
    wire _3981;
    wire _3976;
    wire _3977;
    wire _3973;
    wire _3971;
    wire _3969;
    wire _3970;
    wire _3972;
    wire _3974;
    wire _3978;
    wire _3979;
    wire _3982;
    wire [1:0] _6986;
    wire _1808;
    wire _1805;
    wire [13:0] _1796;
    wire [15:0] _1797;
    wire [14:0] _1793;
    wire [15:0] _1794;
    wire [15:0] _1798;
    wire [14:0] _1790;
    wire [15:0] _1791;
    wire _1788;
    wire [15:0] _1799;
    reg [15:0] _1802;
    wire _1803;
    wire _1787;
    wire _1804;
    wire _1779;
    wire [17:0] _1756;
    wire [18:0] _1752;
    wire [18:0] _1750;
    reg [18:0] _1753;
    wire _1754;
    wire _1755;
    wire [18:0] _1757;
    wire [17:0] _1748;
    wire _1746;
    wire _1747;
    wire [18:0] _1749;
    wire _1758;
    wire [17:0] _1743;
    wire _1738;
    wire _1737;
    wire _1739;
    wire [16:0] _1733;
    wire _1726;
    wire [1:0] _1727;
    wire [3:0] _1728;
    wire [7:0] _1729;
    wire [15:0] _1730;
    wire [16:0] _1731;
    wire [16:0] _1724;
    wire [16:0] _1732;
    wire _1717;
    wire _6925;
    wire _6922;
    wire _6923;
    wire _6924;
    wire _1782;
    wire _1783;
    wire [15:0] _1723;
    wire [15:0] _6908;
    wire [15:0] _6909;
    wire [15:0] _6910;
    wire [15:0] _6912;
    wire [15:0] _6914;
    wire _5380;
    wire [16:0] _5372;
    reg [16:0] _5375;
    wire [16:0] _5367;
    wire [16:0] _5366;
    wire [16:0] _5368;
    reg [16:0] _5371;
    wire _5344;
    wire _5345;
    wire [4:0] _5340;
    wire _5342;
    wire _5337;
    wire _5339;
    wire _5343;
    wire _5346;
    wire [7:0] _5347;
    wire [7:0] _5348;
    wire [7:0] _167;
    reg [7:0] _5336;
    wire [8:0] _5384;
    wire [7:0] _5386;
    wire [7:0] _5387;
    wire [7:0] _5388;
    wire [7:0] _5390;
    wire [7:0] _168;
    reg [7:0] _5357;
    wire [8:0] _5383;
    wire [8:0] _5385;
    wire _5391;
    wire _5392;
    wire _5393;
    wire _5395;
    wire _169;
    reg g_extra;
    wire [16:0] _5376;
    wire [16:0] _5362;
    wire _5377;
    wire _5360;
    wire _5359;
    wire _5361;
    wire _5378;
    wire _5381;
    wire _5358;
    wire _5382;
    wire [15:0] _6916;
    wire _5353;
    wire _6893;
    wire _6886;
    wire _3872;
    wire _3865;
    wire [2:0] _1844;
    wire [2:0] _6863;
    wire [2:0] _6864;
    wire [2:0] _6859;
    wire _6855;
    wire _6853;
    wire _6854;
    wire _6856;
    wire [2:0] _6860;
    wire _6851;
    wire [2:0] _6865;
    wire [2:0] _6866;
    wire [2:0] _6845;
    wire [2:0] _6846;
    wire [2:0] _6841;
    wire _6837;
    wire _6835;
    wire _6836;
    wire _6838;
    wire [2:0] _6842;
    wire _6833;
    wire [2:0] _6847;
    wire [7:0] _5415;
    wire [7:0] _5416;
    wire [7:0] _170;
    reg [7:0] g_lim;
    wire [15:0] _1866;
    wire _5424;
    wire _5425;
    wire [4:0] _5420;
    wire _5422;
    wire _5417;
    wire _5419;
    wire _5423;
    wire _5426;
    wire [7:0] _5427;
    wire [7:0] _5428;
    wire [7:0] _171;
    reg [7:0] _1860;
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
    wire [7:0] _172;
    reg [7:0] _1857;
    wire [15:0] _1861;
    wire [14:0] _4822;
    wire [15:0] _4823;
    wire [15:0] _5441;
    wire [15:0] _5442;
    wire [15:0] _5443;
    wire [15:0] _5445;
    wire [15:0] _173;
    reg [15:0] g_sr;
    wire [3:0] _5407;
    wire _5453;
    wire _5454;
    wire [4:0] _5449;
    wire _5451;
    wire _5446;
    wire _5448;
    wire _5452;
    wire _5455;
    wire [7:0] _5456;
    wire [7:0] _5457;
    wire [7:0] _174;
    reg [7:0] _5405;
    wire [3:0] _5406;
    wire _5408;
    wire [3:0] _5409;
    wire [7:0] _5411;
    wire [7:0] _5401;
    wire [7:0] _5412;
    wire [15:0] _5413;
    wire _5414;
    wire _5483;
    wire [5:0] _5465;
    wire _5470;
    wire [9:0] _5461;
    wire _5463;
    wire _5459;
    wire _5458;
    wire _5460;
    wire _5464;
    wire _5471;
    wire _5473;
    wire _5474;
    wire _5475;
    wire _5476;
    wire _5477;
    wire _5479;
    wire _5481;
    wire _175;
    reg g_len_cap;
    wire _5484;
    wire _5486;
    wire _176;
    reg g_len_known;
    wire [15:0] _1867;
    wire [15:0] _6825;
    wire [15:0] _6826;
    wire [15:0] _6827;
    wire _6800;
    wire _5304;
    wire _5303;
    wire _5302;
    wire _5301;
    wire _5300;
    wire _5299;
    wire _5298;
    wire _5294;
    wire _5293;
    wire _5292;
    wire _5291;
    wire _5290;
    wire _5289;
    wire _5288;
    wire [7:0] _5490;
    wire [7:0] _177;
    reg [7:0] _5489;
    wire [7:0] _178;
    wire _4600;
    wire _4601;
    wire [8:0] _4598;
    reg [8:0] _4602;
    wire _4594;
    wire _4595;
    reg [8:0] _4596;
    wire _4588;
    wire _4589;
    reg [8:0] _4590;
    wire _4582;
    wire _4583;
    reg [8:0] _4584;
    wire _4576;
    wire _4577;
    reg [8:0] _4578;
    wire _4570;
    wire _4571;
    reg [8:0] _4572;
    wire _4564;
    wire _4565;
    reg [8:0] _4566;
    wire _4558;
    wire _4559;
    reg [8:0] _4560;
    wire _4552;
    wire _4553;
    reg [8:0] _4554;
    wire _4546;
    wire _4547;
    reg [8:0] _4548;
    wire _4540;
    wire _4541;
    reg [8:0] _4542;
    wire _4534;
    wire _4535;
    reg [8:0] _4536;
    wire _4528;
    wire _4529;
    reg [8:0] _4530;
    wire _4522;
    wire _4523;
    reg [8:0] _4524;
    wire _4516;
    wire _4517;
    reg [8:0] _4518;
    wire _4510;
    wire _4511;
    reg [8:0] _4512;
    wire _4504;
    wire _4505;
    reg [8:0] _4506;
    wire _4498;
    wire _4499;
    reg [8:0] _4500;
    wire _4492;
    wire _4493;
    reg [8:0] _4494;
    wire _4486;
    wire _4487;
    reg [8:0] _4488;
    wire _4480;
    wire _4481;
    reg [8:0] _4482;
    wire _4474;
    wire _4475;
    reg [8:0] _4476;
    wire _4468;
    wire _4469;
    reg [8:0] _4470;
    wire _4462;
    wire _4463;
    reg [8:0] _4464;
    wire _4456;
    wire _4457;
    reg [8:0] _4458;
    wire _4450;
    wire _4451;
    reg [8:0] _4452;
    wire _4444;
    wire _4445;
    reg [8:0] _4446;
    wire _4438;
    wire _4439;
    reg [8:0] _4440;
    wire _4432;
    wire _4433;
    reg [8:0] _4434;
    wire _4426;
    wire _4427;
    reg [8:0] _4428;
    wire _4420;
    wire _4421;
    reg [8:0] _4422;
    wire [4:0] _5492;
    wire [4:0] _5493;
    wire [4:0] _179;
    reg [4:0] _4412;
    wire _4414;
    wire _4415;
    wire [7:0] _5501;
    wire [7:0] _5499;
    wire [7:0] _5502;
    wire [7:0] _180;
    reg [7:0] _5498;
    wire [7:0] _5723;
    wire [7:0] _5510;
    wire [7:0] _5508;
    wire [7:0] _5511;
    wire [7:0] _5512;
    wire [7:0] _181;
    reg [7:0] _5507;
    wire _4382;
    wire [7:0] _4384;
    wire _4380;
    wire [7:0] _4381;
    wire [7:0] _4385;
    wire [1:0] _4375;
    wire [7:0] _4377;
    wire [1:0] _4373;
    wire [7:0] _4374;
    wire [7:0] _4378;
    wire [2:0] _4368;
    wire [7:0] _4370;
    wire [2:0] _4366;
    wire [7:0] _4367;
    wire [7:0] _4371;
    wire [3:0] _4361;
    wire [7:0] _4363;
    wire [3:0] _4359;
    wire [7:0] _4360;
    wire [7:0] _4364;
    wire [4:0] _4354;
    wire [7:0] _4356;
    wire [4:0] _4352;
    wire [7:0] _4353;
    wire [7:0] _4357;
    wire [5:0] _4347;
    wire [7:0] _4349;
    wire [5:0] _4345;
    wire [7:0] _4346;
    wire [7:0] _4350;
    wire [6:0] _4340;
    wire [7:0] _4342;
    wire [6:0] _4338;
    wire [7:0] _4339;
    wire [7:0] _4343;
    wire _5516;
    wire _5518;
    wire _5514;
    wire _5520;
    wire _5521;
    wire _182;
    reg f_rx_msb;
    wire [7:0] _4336;
    wire [2:0] _4331;
    wire [2:0] _4332;
    reg [7:0] _4386;
    wire [3:0] _5608;
    wire [3:0] _5607;
    wire [7:0] _5609;
    wire [1:0] _5605;
    wire [5:0] _5604;
    wire [7:0] _5606;
    wire _5602;
    wire [6:0] _5601;
    wire [7:0] _5603;
    reg [7:0] _5610;
    wire [3:0] _5598;
    wire [3:0] _5597;
    wire [7:0] _5599;
    wire [5:0] _5595;
    wire [1:0] _5594;
    wire [7:0] _5596;
    wire [6:0] _5592;
    reg [7:0] _5589;
    wire [3:0] _5582;
    wire [7:0] _5583;
    wire [5:0] _5578;
    wire [7:0] _5579;
    wire [6:0] _5574;
    wire [7:0] _5575;
    wire _5572;
    wire [7:0] _5576;
    wire _5571;
    wire [7:0] _5580;
    wire _5570;
    wire [7:0] _5584;
    wire [7:0] _5590;
    wire _5591;
    wire [7:0] _5593;
    reg [7:0] _5600;
    reg [7:0] _5611;
    wire [7:0] _5612;
    wire [7:0] _183;
    reg [7:0] f_rx_sr;
    wire [7:0] _4387;
    reg [7:0] f_eng_d;
    wire _5509;
    wire _5713;
    wire _5503;
    wire _5504;
    wire _5711;
    wire [3:0] _5700;
    wire [1:0] _5567;
    wire [4:0] _5625;
    wire [3:0] _5621;
    wire _5623;
    wire _5618;
    wire _5619;
    wire _5616;
    wire _5614;
    wire _5615;
    wire _5617;
    wire _5620;
    wire _5624;
    wire [4:0] _5626;
    wire [4:0] _184;
    reg [4:0] _5563;
    wire [2:0] _5564;
    wire [2:0] _5560;
    wire _5565;
    wire [1:0] _5568;
    wire [4:0] _5554;
    wire [4:0] _5553;
    wire [4:0] _5552;
    wire [4:0] _5551;
    wire [4:0] _5550;
    wire [4:0] _5549;
    wire [4:0] _5548;
    wire [4:0] _5640;
    wire [2:0] _5637;
    wire _5639;
    wire [4:0] _5641;
    wire [4:0] _5642;
    wire [4:0] _185;
    reg [4:0] _5545;
    wire [4:0] _5646;
    wire [2:0] _5643;
    wire _5645;
    wire [4:0] _5647;
    wire [4:0] _5648;
    wire [4:0] _186;
    reg [4:0] _5542;
    wire [4:0] _5652;
    wire [2:0] _5649;
    wire _5651;
    wire [4:0] _5653;
    wire [4:0] _5654;
    wire [4:0] _187;
    reg [4:0] _5539;
    wire [4:0] _5658;
    wire [2:0] _5655;
    wire _5657;
    wire [4:0] _5659;
    wire [4:0] _5660;
    wire [4:0] _188;
    reg [4:0] _5536;
    wire [4:0] _5664;
    wire [2:0] _5661;
    wire _5663;
    wire [4:0] _5665;
    wire [4:0] _5666;
    wire [4:0] _189;
    reg [4:0] _5533;
    wire [4:0] _5670;
    wire [2:0] _5667;
    wire _5669;
    wire [4:0] _5671;
    wire [4:0] _5672;
    wire [4:0] _190;
    reg [4:0] _5530;
    wire [4:0] _5676;
    wire [2:0] _5673;
    wire _5675;
    wire [4:0] _5677;
    wire [4:0] _5678;
    wire [4:0] _191;
    reg [4:0] _5527;
    wire [4:0] _5682;
    wire [2:0] _5679;
    wire _5681;
    wire [4:0] _5683;
    wire _5634;
    wire _5635;
    wire _5632;
    wire _5630;
    wire _5628;
    wire _5629;
    wire _5631;
    wire _5633;
    wire _5636;
    wire [4:0] _5684;
    wire [4:0] _192;
    reg [4:0] _5524;
    wire [39:0] _5546;
    wire [4:0] _5547;
    reg [4:0] _5555;
    wire [1:0] _5556;
    wire _5558;
    wire _5559;
    wire [1:0] _5569;
    reg [4:0] _5697;
    wire [4:0] _5692;
    wire [4:0] _5698;
    wire _5699;
    wire [3:0] _5702;
    wire _5688;
    wire [3:0] _5690;
    wire _5686;
    wire [3:0] _5703;
    wire _5685;
    wire [3:0] _5704;
    wire [3:0] _5705;
    wire [3:0] _193;
    reg [3:0] f_rx_n;
    wire _3754;
    wire _3755;
    wire [2:0] _2614;
    wire [2:0] _2613;
    wire [2:0] _2612;
    wire [2:0] _2611;
    reg [2:0] f_w_rx_pin;
    wire _3747;
    wire _3746;
    wire f_partial;
    wire _3749;
    wire _3756;
    wire [1:0] _2606;
    wire [1:0] _2605;
    wire [1:0] _2604;
    wire [1:0] _2603;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3744;
    wire _3745;
    wire _3757;
    reg f_eng_push;
    wire _3766;
    wire _3763;
    wire _3764;
    wire _3762;
    wire _3765;
    wire _3767;
    wire _5714;
    wire _5124;
    reg _5708;
    wire _194;
    wire _5709;
    wire _195;
    wire _5716;
    wire _196;
    reg f_eng_wait;
    wire [7:0] _5722;
    wire _5500;
    wire _5720;
    wire _3699;
    wire _3700;
    wire _3701;
    wire _5494;
    wire _5495;
    wire _5718;
    wire _5721;
    wire _197;
    reg _3698;
    wire _3704;
    wire _3703;
    wire _3705;
    wire [7:0] _5724;
    wire [7:0] _5725;
    wire [7:0] _198;
    wire [7:0] _199;
    wire [8:0] _4401;
    wire [7:0] _5726;
    wire [7:0] _200;
    reg [7:0] _4399;
    wire _5727;
    wire _5215;
    wire _5216;
    wire _5728;
    wire _201;
    reg _4396;
    wire [8:0] _4400;
    wire [8:0] _4402;
    reg [8:0] _4416;
    wire [4:0] _6543;
    wire _6540;
    wire _3874;
    wire _3875;
    wire _3876;
    wire _3877;
    wire _3858;
    wire _3859;
    wire _3860;
    wire _3856;
    wire _3849;
    wire [2:0] _2211;
    wire [2:0] _6148;
    wire [2:0] _6149;
    wire [2:0] _6144;
    wire _6140;
    wire _6138;
    wire _6139;
    wire _6141;
    wire [2:0] _6145;
    wire _6136;
    wire [2:0] _6150;
    wire [2:0] _6151;
    wire [2:0] _6130;
    wire [2:0] _6131;
    wire [2:0] _6126;
    wire _6122;
    wire _6120;
    wire _6121;
    wire _6123;
    wire [2:0] _6127;
    wire _6118;
    wire [2:0] _6132;
    wire [7:0] _5748;
    wire [7:0] _5749;
    wire [7:0] _202;
    reg [7:0] g_lim_0;
    wire [15:0] _2233;
    wire _5757;
    wire _5758;
    wire [4:0] _5753;
    wire _5755;
    wire _5750;
    wire _5752;
    wire _5756;
    wire _5759;
    wire [7:0] _5760;
    wire [7:0] _5761;
    wire [7:0] _203;
    reg [7:0] _2227;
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
    wire [7:0] _204;
    reg [7:0] _2224;
    wire [15:0] _2228;
    wire [14:0] _4968;
    wire [15:0] _4969;
    wire [15:0] _5774;
    wire [15:0] _5775;
    wire [15:0] _5776;
    wire [15:0] _5778;
    wire [15:0] _205;
    reg [15:0] g_sr_0;
    wire [3:0] _5740;
    wire _5786;
    wire _5787;
    wire [4:0] _5782;
    wire _5784;
    wire _5779;
    wire _5781;
    wire _5785;
    wire _5788;
    wire [7:0] _5789;
    wire [7:0] _5790;
    wire [7:0] _206;
    reg [7:0] _5738;
    wire [3:0] _5739;
    wire _5741;
    wire [3:0] _5742;
    wire [7:0] _5744;
    wire [5:0] _2245;
    wire [7:0] _5734;
    wire [7:0] _5745;
    wire [15:0] _5746;
    wire _5747;
    wire _5816;
    wire [5:0] _5798;
    wire _5803;
    wire [9:0] _5794;
    wire _5796;
    wire _5792;
    wire _5791;
    wire _5793;
    wire _5797;
    wire _5804;
    wire _5806;
    wire _5807;
    wire _5808;
    wire _5809;
    wire _5810;
    wire _5812;
    wire _5814;
    wire _207;
    reg g_len_cap_0;
    wire _5817;
    wire _5819;
    wire _208;
    reg g_len_known_0;
    wire [15:0] _2234;
    wire [15:0] _6110;
    wire [15:0] _6111;
    wire [15:0] _6112;
    wire _6085;
    wire _5247;
    wire _5246;
    wire _5245;
    wire _5244;
    wire _5243;
    wire _5242;
    wire _5241;
    wire _5237;
    wire _5236;
    wire _5235;
    wire _5234;
    wire _5233;
    wire _5232;
    wire _5231;
    wire [7:0] _2883;
    wire [7:0] _2882;
    wire [7:0] _2881;
    wire [7:0] _2880;
    wire [7:0] _2879;
    wire [7:0] _2878;
    wire [7:0] _2877;
    wire [7:0] _2876;
    wire [7:0] _2875;
    wire [7:0] _2874;
    wire [7:0] _2873;
    wire [7:0] _2872;
    wire [7:0] _2871;
    wire [7:0] _2870;
    wire [7:0] _2869;
    wire [7:0] _2868;
    reg [11:0] _2359;
    wire [11:0] _2522;
    wire [11:0] _5820;
    wire [11:0] _5821;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2523;
    wire [11:0] _2519;
    wire [11:0] _5822;
    wire [11:0] _5823;
    wire [11:0] _210;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2520;
    wire [11:0] _5824;
    wire [11:0] _211;
    reg [11:0] _2358;
    wire [11:0] _2521;
    wire [11:0] _2524;
    wire [11:0] _2525;
    wire [3:0] _5825;
    wire [3:0] _212;
    reg [3:0] _2867;
    reg [7:0] _2884;
    wire [7:0] _5829;
    wire [7:0] _213;
    reg [7:0] _5828;
    wire [7:0] _214;
    wire _5224;
    wire _5225;
    wire [7:0] _5226;
    wire _215;
    wire _3854;
    wire _3852;
    wire _3853;
    wire _3855;
    wire [7:0] _5228;
    wire [6:0] _5836;
    wire [7:0] _5837;
    wire [6:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5838;
    wire [7:0] _5839;
    wire [7:0] _5840;
    wire [7:0] _5841;
    wire [7:0] _5842;
    wire [7:0] _5830;
    wire [7:0] _5831;
    wire [7:0] _5832;
    wire [7:0] _5833;
    wire [7:0] _5843;
    wire [7:0] _216;
    reg [7:0] g_byte;
    wire [7:0] _5229;
    wire _5230;
    wire [7:0] _5238;
    wire _5223;
    wire [7:0] _5239;
    wire _5240;
    wire [2:0] _5851;
    wire [2:0] _5852;
    wire [2:0] _5853;
    wire [2:0] _5854;
    wire [2:0] _5855;
    wire [2:0] _5845;
    wire [2:0] _5846;
    wire [2:0] _5847;
    wire [2:0] _5848;
    wire [2:0] _5849;
    wire [2:0] _5856;
    wire [2:0] _5858;
    wire [2:0] _217;
    reg [2:0] g_bitpos;
    reg _5248;
    wire _5057;
    wire _5869;
    wire _5870;
    wire [4:0] _5865;
    wire _5867;
    wire _5862;
    wire _5864;
    wire _5868;
    wire _5871;
    wire [7:0] _5872;
    wire [7:0] _5873;
    wire [7:0] _218;
    reg [7:0] _5861;
    wire _5884;
    wire _5885;
    wire [4:0] _5880;
    wire _5882;
    wire _5877;
    wire _5879;
    wire _5883;
    wire _5886;
    wire [7:0] _5887;
    wire [7:0] _5888;
    wire [7:0] _219;
    reg [7:0] _5876;
    wire _5899;
    wire _5900;
    wire [4:0] _5895;
    wire _5897;
    wire _5892;
    wire _5894;
    wire _5898;
    wire _5901;
    wire [7:0] _5902;
    wire [7:0] _5903;
    wire [7:0] _220;
    reg [7:0] _5891;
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
    wire [7:0] _221;
    reg [7:0] _5906;
    wire [31:0] _6079;
    wire [30:0] _6072;
    wire [31:0] _6074;
    wire _6065;
    wire _6066;
    wire [31:0] _6068;
    wire [30:0] _6062;
    wire [31:0] _6064;
    wire [31:0] _6069;
    wire _5926;
    wire _5927;
    wire [4:0] _5922;
    wire _5924;
    wire _5919;
    wire _5921;
    wire _5925;
    wire _5928;
    wire [7:0] _5929;
    wire [7:0] _5930;
    wire [7:0] _222;
    reg [7:0] _5801;
    wire [5:0] _5802;
    wire [5:0] _6058;
    wire _6059;
    wire _6060;
    wire [9:0] _6053;
    wire _6055;
    wire _6056;
    wire _5938;
    wire _5939;
    wire [4:0] _5934;
    wire _5936;
    wire _5931;
    wire _5933;
    wire _5937;
    wire _5940;
    wire [7:0] _5941;
    wire [7:0] _5942;
    wire [7:0] _223;
    reg [7:0] _2244;
    wire _4963;
    wire _6052;
    wire _6057;
    wire _6061;
    wire [31:0] _6070;
    wire [31:0] _6071;
    wire _5953;
    wire _5954;
    wire [4:0] _5949;
    wire _5951;
    wire _5946;
    wire _5948;
    wire _5952;
    wire _5955;
    wire [7:0] _5956;
    wire [7:0] _5957;
    wire [7:0] _224;
    reg [7:0] _5945;
    wire [5:0] _5972;
    wire [5:0] _5967;
    wire [5:0] _5968;
    wire [5:0] _5969;
    wire [5:0] _5970;
    wire [5:0] _5961;
    wire [5:0] _5962;
    wire [5:0] _5963;
    wire [5:0] _5964;
    wire [5:0] _5965;
    wire [5:0] _5971;
    wire [5:0] _5973;
    wire [5:0] _5975;
    wire [5:0] _225;
    reg [5:0] g_left;
    wire _2287;
    wire _2288;
    wire _5050;
    wire _5049;
    wire _5051;
    wire _5052;
    wire [31:0] _6075;
    wire _2214;
    wire [31:0] _6076;
    wire [31:0] _6077;
    wire _5986;
    wire _5987;
    wire [4:0] _5982;
    wire _5984;
    wire _5979;
    wire _5981;
    wire _5985;
    wire _5988;
    wire [7:0] _5989;
    wire [7:0] _5990;
    wire [7:0] _226;
    reg [7:0] _5978;
    wire _6001;
    wire _6002;
    wire [4:0] _5997;
    wire _5999;
    wire _5994;
    wire _5996;
    wire _6000;
    wire _6003;
    wire [7:0] _6004;
    wire [7:0] _6005;
    wire [7:0] _227;
    reg [7:0] _5993;
    wire _6016;
    wire _6017;
    wire [4:0] _6012;
    wire _6014;
    wire _6009;
    wire _6011;
    wire _6015;
    wire _6018;
    wire [7:0] _6019;
    wire [7:0] _6020;
    wire [7:0] _228;
    reg [7:0] _6008;
    wire _6031;
    wire _6032;
    wire [4:0] _6027;
    wire _6029;
    wire _6024;
    wire _6026;
    wire _6030;
    wire _6033;
    wire [7:0] _6034;
    wire [7:0] _6035;
    wire [7:0] _229;
    reg [7:0] _6023;
    wire [31:0] _6045;
    wire _6042;
    wire _6043;
    wire [31:0] _6046;
    wire [30:0] _6039;
    wire [31:0] _6041;
    wire [31:0] _6047;
    wire [30:0] _6036;
    wire [31:0] _6038;
    wire [31:0] _6048;
    wire [31:0] _6049;
    wire [31:0] _6050;
    wire [31:0] _6051;
    wire [31:0] _6078;
    wire [31:0] _6080;
    wire [31:0] _6082;
    wire [31:0] _230;
    reg [31:0] g_crc;
    wire _5056;
    wire _5058;
    wire _5249;
    wire _5250;
    wire _6083;
    wire _6084;
    wire _6086;
    wire _6088;
    wire _231;
    reg g_last;
    wire _3955;
    wire _3952;
    wire _3956;
    wire _6090;
    wire _6091;
    wire _6092;
    wire _6094;
    wire _232;
    reg g_prev;
    wire _3949;
    wire _6095;
    wire _6096;
    wire _233;
    reg _3945;
    wire _3941;
    wire _6098;
    wire _6100;
    wire _6102;
    wire _234;
    reg _3939;
    wire _3935;
    wire _3936;
    wire _3940;
    wire _3942;
    wire _3946;
    wire _3934;
    wire _3950;
    wire _3957;
    wire _3958;
    wire _3959;
    wire [15:0] _6113;
    wire [15:0] _6104;
    wire [15:0] _6105;
    wire [15:0] _6106;
    wire [15:0] _6107;
    wire [15:0] _6108;
    wire [15:0] _6114;
    wire [15:0] _6116;
    wire [15:0] _235;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2282;
    wire _2289;
    wire [2:0] _6133;
    wire [2:0] _6134;
    wire [2:0] _6152;
    wire [2:0] _6154;
    wire [2:0] _236;
    reg [2:0] g_run;
    wire _2212;
    wire _6162;
    wire _6163;
    wire [4:0] _6158;
    wire _6160;
    wire _6155;
    wire _6157;
    wire _6161;
    wire _6164;
    wire [7:0] _6165;
    wire [7:0] _6166;
    wire [7:0] _237;
    reg [7:0] _2203;
    wire [1:0] _2204;
    wire _2206;
    wire _2207;
    wire _2213;
    wire _3846;
    wire _3847;
    wire _3850;
    wire _2196;
    wire _2197;
    reg _2193;
    wire _2194;
    wire _2186;
    wire _2185;
    wire _2184;
    wire _2183;
    wire _2182;
    wire _2181;
    wire _2180;
    wire _2179;
    wire [2:0] _2178;
    reg _2187;
    reg _2190;
    wire _2195;
    wire _2177;
    wire _2198;
    wire _2277;
    wire _2274;
    wire _2146;
    wire [17:0] _2123;
    wire [18:0] _2117;
    reg [18:0] _2120;
    wire _2121;
    wire _2122;
    wire [18:0] _2124;
    wire [17:0] _2115;
    wire _2113;
    wire _2114;
    wire [18:0] _2116;
    wire _2125;
    wire [17:0] _2110;
    wire _2105;
    wire _2104;
    wire _2106;
    wire [16:0] _2100;
    wire _2093;
    wire [1:0] _2094;
    wire [3:0] _2095;
    wire [7:0] _2096;
    wire [15:0] _2097;
    wire [16:0] _2098;
    wire [16:0] _2091;
    wire [16:0] _2099;
    wire _2084;
    wire _6247;
    wire _6244;
    wire _6245;
    wire _6246;
    wire _2149;
    wire _2150;
    wire [15:0] _2090;
    wire [15:0] _6230;
    wire [15:0] _6231;
    wire [15:0] _6232;
    wire [15:0] _6234;
    wire [15:0] _6236;
    wire _6213;
    wire [16:0] _6205;
    reg [16:0] _6208;
    wire [16:0] _6199;
    wire [16:0] _6201;
    reg [16:0] _6204;
    wire _6177;
    wire _6178;
    wire [4:0] _6173;
    wire _6175;
    wire _6170;
    wire _6172;
    wire _6176;
    wire _6179;
    wire [7:0] _6180;
    wire [7:0] _6181;
    wire [7:0] _238;
    reg [7:0] _6169;
    wire [8:0] _6217;
    wire [7:0] _6219;
    wire [7:0] _6220;
    wire [7:0] _6221;
    wire [7:0] _6223;
    wire [7:0] _239;
    reg [7:0] _6190;
    wire [8:0] _6216;
    wire [8:0] _6218;
    wire _6224;
    wire _6225;
    wire _6226;
    wire _6228;
    wire _240;
    reg g_extra_0;
    wire [16:0] _6209;
    wire [16:0] _6195;
    wire _6210;
    wire _2152;
    wire _2153;
    wire _6193;
    wire _6192;
    wire _6194;
    wire _6211;
    wire _6214;
    wire _6191;
    wire _6215;
    wire [15:0] _6238;
    wire _6186;
    wire _6183;
    wire _6182;
    wire _6184;
    wire _6185;
    wire _6187;
    wire [15:0] _6239;
    wire [15:0] _6241;
    wire [15:0] _241;
    reg [15:0] g_ph;
    wire _2148;
    wire _2078;
    wire _2077;
    wire _2076;
    wire _2075;
    wire _2074;
    wire _2073;
    wire _2072;
    wire _2071;
    reg _2079;
    reg _2082;
    wire _2083;
    wire _2102;
    wire _2103;
    wire _2151;
    wire [17:0] _2142;
    wire _2140;
    wire _2141;
    wire [18:0] _2143;
    wire [17:0] _2138;
    wire [14:0] _2129;
    wire [15:0] _2130;
    reg [15:0] _2133;
    wire [18:0] _2135;
    wire _2136;
    wire _2137;
    wire [18:0] _2139;
    wire _2144;
    wire _6242;
    wire _6243;
    wire _6248;
    wire _6250;
    wire _242;
    reg g_hoff;
    wire _2085;
    wire [16:0] _2101;
    wire [18:0] _2107;
    wire _2108;
    wire _2109;
    wire [18:0] _2111;
    wire [17:0] _2066;
    wire [18:0] _2059;
    wire _6258;
    wire _6259;
    wire [4:0] _6254;
    wire _6256;
    wire _6251;
    wire _6253;
    wire _6257;
    wire _6260;
    wire [7:0] _6261;
    wire [7:0] _6262;
    wire [7:0] _243;
    reg [7:0] _2053;
    wire _6270;
    wire _6271;
    wire [4:0] _6266;
    wire _6268;
    wire _6263;
    wire _6265;
    wire _6269;
    wire _6272;
    wire [7:0] _6273;
    wire [7:0] _6274;
    wire [7:0] _244;
    reg [7:0] _2050;
    wire [15:0] _2054;
    wire [14:0] _2055;
    wire [18:0] _2057;
    wire [18:0] _2060;
    reg [18:0] _2063;
    wire _2064;
    wire _2065;
    wire [18:0] _2067;
    wire _2112;
    wire _2126;
    wire _788;
    wire _2045;
    wire _2044;
    wire _2046;
    wire _2127;
    wire _2145;
    wire _2147;
    wire _2273;
    wire _2275;
    wire _2278;
    wire [1:0] _2038;
    wire _2040;
    wire _2041;
    wire _2042;
    wire _2034;
    reg _2031;
    wire _2024;
    wire _2023;
    wire _2022;
    wire _2021;
    wire _2020;
    wire _2019;
    wire _2018;
    wire _2017;
    wire _6282;
    wire _6283;
    wire [4:0] _6278;
    wire _6280;
    wire _6275;
    wire _6277;
    wire _6281;
    wire _6284;
    wire [7:0] _6285;
    wire [7:0] _6286;
    wire [7:0] _245;
    reg [7:0] _2015;
    wire [2:0] _2016;
    reg _2025;
    reg _2028;
    wire _2032;
    wire _2033;
    wire _2035;
    wire _2043;
    wire _2279;
    wire _2012;
    wire _2280;
    wire _2271;
    wire _6524;
    wire _2469;
    wire _6356;
    wire _6357;
    wire _6353;
    wire _6354;
    wire _6358;
    wire _6360;
    wire _1626;
    wire [11:0] _6311;
    wire [11:0] _6312;
    wire [11:0] _6313;
    wire [11:0] _6314;
    wire [11:0] _6300;
    wire [11:0] _6301;
    wire [11:0] _6315;
    wire [11:0] _246;
    reg [11:0] _6296;
    wire [11:0] _6319;
    wire [11:0] _6320;
    wire [3:0] _6297;
    wire [11:0] _6298;
    wire [11:0] _6316;
    wire [11:0] _6317;
    wire [11:0] _6318;
    wire [11:0] _6321;
    wire [11:0] _247;
    reg [11:0] _1613;
    wire [12:0] _1614;
    wire _1620;
    wire _1621;
    wire _6327;
    wire _6328;
    wire _6323;
    wire _6325;
    wire _6329;
    wire _248;
    reg _1610;
    wire _6333;
    wire _249;
    reg _6332;
    wire _6334;
    wire _6335;
    wire _250;
    reg _2861;
    wire _6336;
    wire _251;
    wire _1622;
    wire _1623;
    wire _1624;
    wire _6340;
    wire _6341;
    wire _6338;
    wire _6342;
    wire _252;
    reg _6308;
    wire _6309;
    wire _6304;
    wire _6302;
    wire _6305;
    wire _6310;
    wire _6349;
    wire _6350;
    wire _1599;
    wire _1600;
    wire _6345;
    wire _6292;
    wire _6288;
    wire _6289;
    wire _6290;
    wire _6293;
    wire _6347;
    wire _6351;
    wire _253;
    reg _1607;
    wire _1625;
    wire _1627;
    wire _6362;
    wire _6364;
    wire _254;
    reg _2506;
    wire _2501;
    wire _2502;
    wire _2498;
    wire _2499;
    wire _2500;
    wire _2503;
    wire f_pkt_gh;
    wire _6504;
    wire _6502;
    wire _6496;
    wire _2493;
    wire _2494;
    wire _1994;
    wire _1995;
    wire [12:0] _1989;
    wire _6372;
    wire _6373;
    wire [4:0] _6368;
    wire _6370;
    wire _6365;
    wire _6367;
    wire _6371;
    wire _6374;
    wire [7:0] _6375;
    wire [7:0] _6376;
    wire [7:0] _255;
    reg [7:0] _1986;
    wire _6384;
    wire _6385;
    wire [4:0] _6380;
    wire _6382;
    wire _6377;
    wire _6379;
    wire _6383;
    wire _6386;
    wire [7:0] _6387;
    wire [7:0] _6388;
    wire [7:0] _256;
    reg [7:0] _1982;
    wire [3:0] _1983;
    wire [11:0] _1987;
    wire [12:0] _1988;
    wire [12:0] f_pkt_addr1;
    wire _1991;
    wire _1992;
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
    wire [7:0] _257;
    reg [7:0] _1977;
    wire [3:0] _1974;
    wire [11:0] _1978;
    wire [11:0] _6414;
    wire [11:0] _6411;
    wire _6409;
    wire [11:0] _6412;
    wire _1967;
    wire f_pkt_wr1;
    wire _6402;
    wire _6404;
    wire _6406;
    wire _258;
    reg f_pkt_wv1;
    wire _1946;
    wire _1969;
    wire _1941;
    wire _1935;
    wire [2:0] _1929;
    wire _1924;
    wire g_tx_bit_0;
    wire _1925;
    wire _1926;
    wire _1927;
    wire [2:0] _1930;
    wire _1932;
    wire _1933;
    wire _1894;
    wire _1934;
    wire _1936;
    reg _1939;
    wire _1887;
    wire g_rx_push;
    reg g_push_r;
    wire _1940;
    wire f_pkt_push1;
    wire _1970;
    wire f_pkt_acc1;
    wire [11:0] _6415;
    wire [11:0] _6417;
    wire [11:0] _259;
    reg [11:0] _1973;
    wire _1979;
    wire _1993;
    wire _1996;
    wire _6424;
    wire _6426;
    wire _6428;
    wire _260;
    reg _2489;
    wire _2490;
    wire _2485;
    wire _6430;
    wire _6432;
    wire _261;
    reg _2478;
    wire _2474;
    wire _2475;
    wire _2479;
    wire _2481;
    wire _2486;
    wire _2491;
    wire f_pkt_tx_req1;
    wire _2495;
    wire _2342;
    wire _2343;
    wire [12:0] _2337;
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
    wire [7:0] _262;
    reg [7:0] _2334;
    wire _6452;
    wire _6453;
    wire [4:0] _6448;
    wire _6450;
    wire _6445;
    wire _6447;
    wire _6451;
    wire _6454;
    wire [7:0] _6455;
    wire [7:0] _6456;
    wire [7:0] _263;
    reg [7:0] _2330;
    wire [3:0] _2331;
    wire [11:0] _2335;
    wire [12:0] _2336;
    wire [12:0] f_pkt_addr0;
    wire _2339;
    wire _2340;
    wire _6464;
    wire _6465;
    wire [4:0] _6460;
    wire _6462;
    wire _6457;
    wire _6459;
    wire _6463;
    wire _6466;
    wire [7:0] _6467;
    wire [7:0] _6468;
    wire [7:0] _264;
    reg [7:0] _2325;
    wire [3:0] _2322;
    wire [11:0] _2326;
    wire [11:0] _6476;
    wire [11:0] _6473;
    wire _6471;
    wire [11:0] _6474;
    wire [11:0] _6477;
    wire [11:0] _6479;
    wire [11:0] _265;
    reg [11:0] _2321;
    wire _2327;
    wire _2341;
    wire _2344;
    wire _2464;
    wire _2459;
    wire _2454;
    wire _6487;
    wire _6489;
    wire _266;
    reg _2452;
    wire _2448;
    wire _2449;
    wire _2453;
    wire _2455;
    wire _2460;
    wire _2465;
    wire f_pkt_tx_req0;
    wire _2471;
    wire _2472;
    wire _2473;
    wire f_pkt_g1;
    wire [1:0] _6492;
    wire [1:0] _6494;
    wire [1:0] _267;
    reg [1:0] _1965;
    wire _2315;
    wire _1961;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2313;
    wire _2317;
    wire _2308;
    wire f_pkt_push0;
    wire _2318;
    wire f_pkt_acc0;
    wire _6498;
    wire _6500;
    wire _268;
    reg f_pkt_wv0;
    wire _2467;
    wire _2468;
    wire _6501;
    wire _6503;
    wire _6505;
    wire _6507;
    wire _269;
    reg _1949;
    wire _2446;
    wire _1951;
    wire f_fetch_rd;
    wire _1953;
    wire _1960;
    wire _2445;
    wire _2447;
    wire f_pkt_g0;
    wire _6508;
    wire _6510;
    wire _6512;
    wire _270;
    reg _2463;
    wire _6517;
    wire _6513;
    wire _6514;
    wire _6515;
    wire _6519;
    wire _6470;
    wire _6521;
    wire _6483;
    wire _6481;
    wire _6484;
    wire _6485;
    wire _6523;
    wire _271;
    reg _2458;
    wire _6525;
    wire _272;
    wire _2266;
    wire _6533;
    wire _6534;
    wire [4:0] _6529;
    wire _6531;
    wire _6526;
    wire _6528;
    wire _6532;
    wire _6535;
    wire [7:0] _6536;
    wire [7:0] _6537;
    wire [7:0] _273;
    reg [7:0] _2264;
    wire _2265;
    wire _2267;
    wire _2037;
    wire _2268;
    wire _2269;
    wire _2270;
    wire _2272;
    wire _2281;
    wire _3851;
    wire _3857;
    wire _3861;
    wire _3878;
    wire _3843;
    wire _3841;
    wire _3844;
    wire _6538;
    wire _6539;
    wire _274;
    wire _6541;
    wire [4:0] _6544;
    wire [4:0] _275;
    reg [4:0] _4393;
    reg [8:0] _4603;
    wire [7:0] _4604;
    wire _5281;
    wire _5282;
    wire [7:0] _5283;
    wire _276;
    wire _3870;
    wire _3868;
    wire _3869;
    wire _3871;
    wire [7:0] _5285;
    wire [6:0] _6551;
    wire [7:0] _6552;
    wire [6:0] _6549;
    wire [7:0] _6550;
    wire [7:0] _6553;
    wire [7:0] _6554;
    wire [7:0] _6555;
    wire [7:0] _6556;
    wire [7:0] _6557;
    wire [7:0] _6545;
    wire [7:0] _6546;
    wire [7:0] _6547;
    wire [7:0] _6548;
    wire [7:0] _6558;
    wire [7:0] _277;
    reg [7:0] g_byte_0;
    wire [7:0] _5286;
    wire _5287;
    wire [7:0] _5295;
    wire _5280;
    wire [7:0] _5296;
    wire _5297;
    wire [2:0] _6566;
    wire [5:0] _1878;
    wire [5:0] _1874;
    wire _1879;
    wire _1880;
    wire [9:0] _1870;
    wire _1872;
    wire _1873;
    wire _1881;
    wire _1882;
    wire [2:0] _6567;
    wire [2:0] _6568;
    wire [2:0] _6569;
    wire [2:0] _6570;
    wire [2:0] _6560;
    wire [2:0] _6561;
    wire [2:0] _6562;
    wire [2:0] _6563;
    wire [2:0] _6564;
    wire [2:0] _6571;
    wire [2:0] _6573;
    wire [2:0] _278;
    reg [2:0] g_bitpos_0;
    reg _5305;
    wire _4917;
    wire _6584;
    wire _6585;
    wire [4:0] _6580;
    wire _6582;
    wire _6577;
    wire _6579;
    wire _6583;
    wire _6586;
    wire [7:0] _6587;
    wire [7:0] _6588;
    wire [7:0] _279;
    reg [7:0] _6576;
    wire _6599;
    wire _6600;
    wire [4:0] _6595;
    wire _6597;
    wire _6592;
    wire _6594;
    wire _6598;
    wire _6601;
    wire [7:0] _6602;
    wire [7:0] _6603;
    wire [7:0] _280;
    reg [7:0] _6591;
    wire _6614;
    wire _6615;
    wire [4:0] _6610;
    wire _6612;
    wire _6607;
    wire _6609;
    wire _6613;
    wire _6616;
    wire [7:0] _6617;
    wire [7:0] _6618;
    wire [7:0] _281;
    reg [7:0] _6606;
    wire _6629;
    wire _6630;
    wire [4:0] _6625;
    wire _6627;
    wire _6622;
    wire _6624;
    wire _6628;
    wire _6631;
    wire [7:0] _6632;
    wire [7:0] _6633;
    wire [7:0] _282;
    reg [7:0] _6621;
    wire [31:0] _6794;
    wire [30:0] _6787;
    wire [31:0] _6789;
    wire _6780;
    wire _6781;
    wire [31:0] _6783;
    wire [30:0] _6777;
    wire [31:0] _6779;
    wire [31:0] _6784;
    wire _6641;
    wire _6642;
    wire [4:0] _6637;
    wire _6639;
    wire _6634;
    wire _6636;
    wire _6640;
    wire _6643;
    wire [7:0] _6644;
    wire [7:0] _6645;
    wire [7:0] _283;
    reg [7:0] _5468;
    wire [5:0] _5469;
    wire [5:0] _6773;
    wire _6774;
    wire _6775;
    wire [9:0] _6768;
    wire _6770;
    wire _6771;
    wire _6653;
    wire _6654;
    wire [4:0] _6649;
    wire _6651;
    wire _6646;
    wire _6648;
    wire _6652;
    wire _6655;
    wire [7:0] _6656;
    wire [7:0] _6657;
    wire [7:0] _284;
    reg [7:0] _1877;
    wire _4817;
    wire _6767;
    wire _6772;
    wire _6776;
    wire [31:0] _6785;
    wire _1848;
    wire _1869;
    wire [31:0] _6786;
    wire _6668;
    wire _6669;
    wire [4:0] _6664;
    wire _6666;
    wire _6661;
    wire _6663;
    wire _6667;
    wire _6670;
    wire [7:0] _6671;
    wire [7:0] _6672;
    wire [7:0] _285;
    reg [7:0] _6660;
    wire [5:0] _6687;
    wire [5:0] _6682;
    wire [5:0] _6683;
    wire [5:0] _6684;
    wire [5:0] _6685;
    wire [5:0] _6676;
    wire [5:0] _6677;
    wire [5:0] _6678;
    wire [5:0] _6679;
    wire [5:0] _6680;
    wire [5:0] _6686;
    wire [5:0] _6688;
    wire [5:0] _6690;
    wire [5:0] _286;
    reg [5:0] g_left_0;
    wire _1920;
    wire _1921;
    wire _4910;
    wire _4909;
    wire _4911;
    wire _4912;
    wire [31:0] _6790;
    wire _1847;
    wire [31:0] _6791;
    wire [31:0] _6792;
    wire _6701;
    wire _6702;
    wire [4:0] _6697;
    wire _6699;
    wire _6694;
    wire _6696;
    wire _6700;
    wire _6703;
    wire [7:0] _6704;
    wire [7:0] _6705;
    wire [7:0] _287;
    reg [7:0] _6693;
    wire _6716;
    wire _6717;
    wire [4:0] _6712;
    wire _6714;
    wire _6709;
    wire _6711;
    wire _6715;
    wire _6718;
    wire [7:0] _6719;
    wire [7:0] _6720;
    wire [7:0] _288;
    reg [7:0] _6708;
    wire _6731;
    wire _6732;
    wire [4:0] _6727;
    wire _6729;
    wire _6724;
    wire _6726;
    wire _6730;
    wire _6733;
    wire [7:0] _6734;
    wire [7:0] _6735;
    wire [7:0] _289;
    reg [7:0] _6723;
    wire _6746;
    wire _6747;
    wire [4:0] _6742;
    wire _6744;
    wire _6739;
    wire _6741;
    wire _6745;
    wire _6748;
    wire [7:0] _6749;
    wire [7:0] _6750;
    wire [7:0] _290;
    reg [7:0] _6738;
    wire [31:0] _6760;
    wire _6757;
    wire _6758;
    wire [31:0] _6761;
    wire [30:0] _6754;
    wire [31:0] _6756;
    wire [31:0] _6762;
    wire [30:0] _6751;
    wire [31:0] _6753;
    wire [31:0] _6763;
    wire [31:0] _6764;
    wire [31:0] _6765;
    wire [31:0] _6766;
    wire [31:0] _6793;
    wire [31:0] _6795;
    wire [31:0] _6797;
    wire [31:0] _291;
    reg [31:0] g_crc_0;
    wire _4916;
    wire _4918;
    wire _5306;
    wire _5307;
    wire _6798;
    wire _6799;
    wire _6801;
    wire _6803;
    wire _292;
    reg g_last_0;
    wire _4012;
    wire _4009;
    wire _4013;
    wire _6805;
    wire _6806;
    wire _6807;
    wire _6809;
    wire _293;
    reg g_prev_0;
    wire _4006;
    wire _6810;
    wire _6811;
    wire _294;
    reg _4002;
    wire _3998;
    wire _6813;
    wire _6815;
    wire _6817;
    wire _295;
    reg _3996;
    wire _3992;
    wire _3993;
    wire _3997;
    wire _3999;
    wire _4003;
    wire _3991;
    wire _4007;
    wire _4014;
    wire _4015;
    wire _4016;
    wire [15:0] _6828;
    wire [15:0] _6819;
    wire [15:0] _6820;
    wire [15:0] _6821;
    wire [15:0] _6822;
    wire [15:0] _6823;
    wire [15:0] _6829;
    wire [15:0] _6831;
    wire [15:0] _296;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1915;
    wire _1922;
    wire [2:0] _6848;
    wire [2:0] _6849;
    wire [2:0] _6867;
    wire [2:0] _6869;
    wire [2:0] _297;
    reg [2:0] g_run_0;
    wire _1845;
    wire _6877;
    wire _6878;
    wire [4:0] _6873;
    wire _6875;
    wire _6870;
    wire _6872;
    wire _6876;
    wire _6879;
    wire [7:0] _6880;
    wire [7:0] _6881;
    wire [7:0] _298;
    reg [7:0] _1836;
    wire [1:0] _1837;
    wire _1839;
    wire _1840;
    wire _1846;
    wire _3862;
    wire _3863;
    wire _3866;
    wire _1829;
    wire _1830;
    reg _1826;
    wire _1827;
    wire _1819;
    wire _1818;
    wire _1817;
    wire _1816;
    wire _1815;
    wire _1814;
    wire _1813;
    wire _1812;
    wire [2:0] _1811;
    reg _1820;
    reg _1823;
    wire _1828;
    wire _1810;
    wire _1831;
    wire _1910;
    wire _1785;
    wire _1786;
    wire _1907;
    wire _1906;
    wire _1908;
    wire _1911;
    wire _1912;
    wire _1913;
    wire _1904;
    wire _1903;
    wire _1905;
    wire _1914;
    wire _3867;
    wire _3873;
    wire _6882;
    wire _6883;
    wire _6884;
    wire _6888;
    wire _6408;
    wire _6890;
    wire _6421;
    wire _6419;
    wire _6422;
    wire _6423;
    wire _6892;
    wire _299;
    reg _2484;
    wire _6894;
    wire _300;
    wire _1899;
    wire _6902;
    wire _6903;
    wire [4:0] _6898;
    wire _6900;
    wire _6895;
    wire _6897;
    wire _6901;
    wire _6904;
    wire [7:0] _6905;
    wire [7:0] _6906;
    wire [7:0] _301;
    reg [7:0] _1897;
    wire _1898;
    wire _1900;
    wire _1901;
    wire _1902;
    wire _5350;
    wire _5349;
    wire _5351;
    wire _5352;
    wire _5354;
    wire [15:0] _6917;
    wire [15:0] _6919;
    wire [15:0] _302;
    reg [15:0] g_ph_0;
    wire _1781;
    wire _1711;
    wire _1710;
    wire _1709;
    wire _1708;
    wire _1707;
    wire _1706;
    wire _1705;
    wire [7:0] _304;
    reg [7:0] _1703;
    wire _1704;
    reg _1712;
    reg _1715;
    wire _1716;
    wire _1735;
    wire _1736;
    wire _1784;
    wire [17:0] _1775;
    wire _1773;
    wire _1774;
    wire [18:0] _1776;
    wire [17:0] _1771;
    wire [14:0] _1762;
    wire [15:0] _1763;
    reg [15:0] _1766;
    wire [18:0] _1768;
    wire _1769;
    wire _1770;
    wire [18:0] _1772;
    wire _1777;
    wire _6920;
    wire _6921;
    wire _6926;
    wire _6928;
    wire _305;
    reg g_hoff_0;
    wire _1718;
    wire [16:0] _1734;
    wire [18:0] _1740;
    wire _1741;
    wire _1742;
    wire [18:0] _1744;
    wire [17:0] _1696;
    wire [18:0] _1689;
    wire _6936;
    wire _6937;
    wire [4:0] _6932;
    wire _6934;
    wire _6929;
    wire _6931;
    wire _6935;
    wire _6938;
    wire [7:0] _6939;
    wire [7:0] _6940;
    wire [7:0] _306;
    reg [7:0] _1683;
    wire _6948;
    wire _6949;
    wire [4:0] _6944;
    wire _6946;
    wire _6941;
    wire _6943;
    wire _6947;
    wire _6950;
    wire [7:0] _6951;
    wire [7:0] _6952;
    wire [7:0] _307;
    reg [7:0] _1680;
    wire [15:0] _1684;
    wire [14:0] _1685;
    wire [18:0] _1687;
    wire [18:0] _1690;
    reg [18:0] _1693;
    wire _1694;
    wire _1695;
    wire [18:0] _1697;
    wire _1745;
    wire _1759;
    wire _802;
    wire _1675;
    wire _1674;
    wire _1676;
    wire _1760;
    wire _1778;
    wire _1780;
    wire _1806;
    wire [1:0] _1668;
    wire _1670;
    wire _1671;
    wire _1672;
    wire _1664;
    reg _1661;
    wire _1654;
    wire _1653;
    wire _1652;
    wire _1651;
    wire _1650;
    wire _1649;
    wire _1648;
    wire _1647;
    wire _6960;
    wire _6961;
    wire [4:0] _6956;
    wire _6958;
    wire _6953;
    wire _6955;
    wire _6959;
    wire _6962;
    wire [7:0] _6963;
    wire [7:0] _6964;
    wire [7:0] _308;
    reg [7:0] _1645;
    wire [2:0] _1646;
    reg _1655;
    reg _1658;
    wire _1662;
    wire _1663;
    wire _1665;
    wire _1673;
    wire _1809;
    wire _1642;
    wire _1832;
    wire _6972;
    wire _6973;
    wire [4:0] _6968;
    wire _6970;
    wire _6965;
    wire _6967;
    wire _6971;
    wire _6974;
    wire [7:0] _6975;
    wire [7:0] _6976;
    wire [7:0] _309;
    reg [7:0] _1639;
    wire _1640;
    wire _1636;
    wire _1641;
    wire _1833;
    wire [1:0] _7038;
    wire _1893;
    wire [1:0] _7040;
    wire _6674;
    wire [1:0] _7047;
    wire _3968;
    wire [1:0] _7054;
    wire _3711;
    wire _3712;
    wire [1:0] _7056;
    wire [1:0] _310;
    reg [1:0] g_mode;
    wire _1667;
    wire _2480;
    wire [1:0] _7057;
    wire [1:0] _311;
    wire _7065;
    wire _7066;
    wire [4:0] _7061;
    wire _7063;
    wire _7058;
    wire _7060;
    wire _7064;
    wire _7067;
    wire [7:0] _7068;
    wire _4125;
    wire _4126;
    wire [7:0] _7069;
    wire [7:0] _312;
    reg [7:0] _2009;
    wire _2010;
    wire _3912;
    wire _3913;
    wire _3915;
    wire _3917;
    wire _3921;
    wire _3922;
    wire _3925;
    wire [1:0] _7083;
    wire [1:0] _7135;
    wire _2260;
    wire [1:0] _7137;
    wire _5959;
    wire [1:0] _7144;
    wire _3911;
    wire [1:0] _7151;
    wire [2:0] _2598;
    wire [2:0] _2597;
    wire [2:0] _2596;
    wire [2:0] _2595;
    reg [2:0] f_w_tx_pin;
    wire _2591;
    wire _2590;
    wire _2589;
    wire _2588;
    reg _2592;
    wire _7070;
    wire _7071;
    wire [2:0] _7073;
    wire [2:0] _313;
    wire _3669;
    wire _3670;
    wire [1:0] _7153;
    wire [1:0] _314;
    reg [1:0] g_mode_0;
    wire _2006;
    wire _2011;
    wire _2200;
    wire _2215;
    wire _2236;
    wire _2249;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2307;
    wire _3662;
    wire _5153;
    wire _7155;
    wire [7:0] _7156;
    wire [7:0] _7157;
    wire [7:0] _315;
    reg [7:0] _1438;
    wire _3663;
    wire _5154;
    wire _316;
    wire _4407;
    wire _4409;
    wire _7158;
    wire [5:0] _7164;
    reg [5:0] _7167;
    wire [5:0] _317;
    wire f_tx_empty;
    wire _7174;
    wire _7176;
    wire _7171;
    wire [1:0] _3838;
    wire [1:0] _3836;
    wire [1:0] _3835;
    wire [1:0] _3834;
    wire [1:0] _3833;
    reg [1:0] _3837;
    wire [1:0] f_a_tx_op;
    wire _7169;
    wire _7172;
    wire _7173;
    wire _7177;
    wire _318;
    reg f_tx_last;
    wire _1021;
    wire _1020;
    wire _1022;
    wire _1023;
    wire _1024;
    wire [3:0] _1018;
    reg _1025;
    wire _1026;
    wire [15:0] _1013;
    wire _1015;
    wire [15:0] _1003;
    wire [15:0] _1002;
    wire _1000;
    wire _1001;
    wire [15:0] _1004;
    wire [16:0] _1005;
    wire [16:0] _1006;
    reg [16:0] _1009;
    wire _1010;
    wire _1011;
    wire [15:0] _995;
    wire _997;
    wire [16:0] _988;
    wire [15:0] _940;
    wire [15:0] _939;
    wire _937;
    wire _938;
    wire [15:0] _941;
    wire [16:0] _942;
    wire [16:0] _989;
    reg [16:0] _992;
    wire [16:0] _935;
    wire _993;
    wire _994;
    wire _998;
    wire _1012;
    wire [15:0] _7198;
    wire [15:0] _7192;
    wire _7188;
    wire _7189;
    wire _7190;
    wire [15:0] _7193;
    wire _7185;
    wire _7186;
    wire [15:0] _7199;
    wire [15:0] _7201;
    wire [15:0] _319;
    reg [15:0] _445;
    wire _1272;
    wire [2:0] _1274;
    wire _1269;
    wire [2:0] _1271;
    wire _1275;
    wire [2:0] _1276;
    wire _1264;
    wire [2:0] _1266;
    wire _1261;
    wire [2:0] _1263;
    wire _1267;
    wire [2:0] _1268;
    wire _1277;
    wire [2:0] _1278;
    wire _1254;
    wire [2:0] _1256;
    wire _1251;
    wire [2:0] _1253;
    wire _1257;
    wire [2:0] _1258;
    wire _1246;
    wire [2:0] _1248;
    wire [7:0] _1241;
    wire [7:0] _1240;
    wire _1238;
    wire _1239;
    wire [7:0] _1242;
    wire _1243;
    wire [2:0] _1245;
    wire _1249;
    wire [2:0] _1250;
    wire _1259;
    wire [2:0] _1260;
    wire _1279;
    wire [2:0] _1280;
    reg [2:0] f_adjage3;
    wire _1136;
    wire [2:0] _1138;
    wire _1133;
    wire [2:0] _1135;
    wire _1139;
    wire [2:0] _1140;
    wire _1128;
    wire [2:0] _1130;
    wire _1125;
    wire [2:0] _1127;
    wire _1131;
    wire [2:0] _1132;
    wire _1141;
    wire [2:0] _1142;
    wire _1118;
    wire [2:0] _1120;
    wire _1115;
    wire [2:0] _1117;
    wire _1121;
    wire [2:0] _1122;
    wire _1110;
    wire [2:0] _1112;
    wire [7:0] _1105;
    wire _7204;
    wire [127:0] _7205;
    wire _7202;
    wire [127:0] _7206;
    wire [127:0] _320;
    reg [127:0] _391;
    wire [7:0] _1104;
    wire _1102;
    wire _1103;
    wire [7:0] _1106;
    wire _1107;
    wire [2:0] _1109;
    wire _1113;
    wire [2:0] _1114;
    wire _1123;
    wire [2:0] _1124;
    wire _1143;
    wire [2:0] _1144;
    reg [2:0] f_adjage2;
    wire _979;
    wire [2:0] _981;
    wire _976;
    wire [2:0] _978;
    wire _982;
    wire [2:0] _983;
    wire _971;
    wire [2:0] _973;
    wire _968;
    wire [2:0] _970;
    wire _974;
    wire [2:0] _975;
    wire _984;
    wire [2:0] _985;
    wire _961;
    wire [2:0] _963;
    wire _958;
    wire [2:0] _960;
    wire _964;
    wire [2:0] _965;
    wire _953;
    wire [2:0] _955;
    wire [7:0] _948;
    wire _7209;
    wire [127:0] _7210;
    wire _7207;
    wire [127:0] _7211;
    wire [127:0] _321;
    reg [127:0] _394;
    wire [7:0] _947;
    wire _945;
    wire _946;
    wire [7:0] _949;
    wire _950;
    wire [2:0] _952;
    wire _956;
    wire [2:0] _957;
    wire _966;
    wire [2:0] _967;
    wire _986;
    wire [2:0] _987;
    reg [2:0] f_adjage1;
    wire [2:0] _696;
    wire [2:0] _693;
    wire _7213;
    wire [2:0] _7215;
    wire _7212;
    wire [2:0] _7216;
    wire [2:0] _322;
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
    wire _7218;
    wire [2:0] _7220;
    wire _7217;
    wire [2:0] _7221;
    wire [2:0] _323;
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
    wire _7223;
    wire [2:0] _7225;
    wire _7222;
    wire [2:0] _7226;
    wire [2:0] _324;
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
    wire _7228;
    wire [2:0] _7230;
    wire _7227;
    wire [2:0] _7231;
    wire [2:0] _325;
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
    wire _7233;
    wire [2:0] _7235;
    wire _7232;
    wire [2:0] _7236;
    wire [2:0] _326;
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
    wire _7238;
    wire [2:0] _7240;
    wire _7237;
    wire [2:0] _7241;
    wire [2:0] _327;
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
    wire _7243;
    wire [2:0] _7245;
    wire _7242;
    wire [2:0] _7246;
    wire [2:0] _328;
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
    wire _7248;
    wire [2:0] _7250;
    wire _7247;
    wire [2:0] _7251;
    wire [2:0] _329;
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
    wire [7:0] _468;
    wire _7254;
    wire [127:0] _7255;
    wire _7252;
    wire [127:0] _7256;
    wire [127:0] _330;
    reg [127:0] _397;
    wire [7:0] _467;
    wire _465;
    wire _466;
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
    reg [2:0] _7195;
    wire [2:0] _7197;
    wire [15:0] _7271;
    wire [15:0] _7268;
    wire _7264;
    wire _7265;
    wire [8:0] _498;
    wire _499;
    wire [5:0] _496;
    wire [5:0] _495;
    wire _497;
    wire [8:0] _7257;
    wire [8:0] _7258;
    wire [8:0] _7260;
    wire [8:0] _331;
    reg [8:0] _491;
    wire [2:0] _492;
    wire _494;
    wire [1:0] _488;
    reg f_tick;
    wire _7266;
    wire [15:0] _7269;
    wire _7261;
    wire _7262;
    wire [15:0] _7272;
    wire [15:0] _7274;
    wire [15:0] _332;
    reg [15:0] _442;
    wire [1:0] _931;
    reg [15:0] _932;
    wire _934;
    wire _1016;
    wire [1:0] _425;
    wire [3:0] _426;
    wire [7:0] _427;
    wire [111:0] _899;
    wire [7:0] f_chgmask3;
    wire [111:0] _893;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7297;
    wire [7:0] _7298;
    wire [7:0] _7299;
    wire [7:0] f_watch;
    wire [7:0] _7294;
    wire [7:0] _7295;
    wire [7:0] _7300;
    wire _7290;
    wire [3:0] _7283;
    wire _7285;
    wire _7280;
    wire _7281;
    wire _7278;
    wire _7276;
    wire _7277;
    wire _7279;
    wire _7282;
    wire _7286;
    wire _7291;
    wire _333;
    reg _7289;
    wire _7292;
    wire [7:0] _7301;
    reg [7:0] _7304;
    wire [7:0] f_kept;
    wire [7:0] _428;
    reg [7:0] _422;
    wire [7:0] f_chg_now;
    wire _7306;
    wire [7:0] _7308;
    wire _7305;
    wire [7:0] _7309;
    wire [7:0] _7311;
    wire [7:0] _335;
    reg [7:0] f_changed;
    wire [7:0] _424;
    wire [7:0] f_changed_all;
    wire [7:0] _925;
    wire _927;
    wire _928;
    wire [7:0] f_chgmask1;
    wire _924;
    wire _929;
    wire [7:0] _918;
    wire [7:0] _916;
    wire [7:0] _337;
    reg [7:0] _403;
    reg [7:0] f_pins_s;
    wire [7:0] _917;
    wire [7:0] _919;
    wire _921;
    wire [111:0] _887;
    wire f_valid1;
    wire _922;
    wire _930;
    wire _1017;
    wire _1027;
    wire _1066;
    wire _1067;
    wire _1071;
    wire f_fire1;
    wire [1:0] _1234;
    wire [1:0] f_winner;
    reg [2:0] _7182;
    wire [2:0] f_a_rst;
    wire _7312;
    wire _2559;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7313;
    wire [15:0] _7323;
    wire [15:0] _7325;
    wire [15:0] _338;
    reg [15:0] f_clk0;
    wire [1:0] _2795;
    reg [15:0] _2796;
    wire [15:0] _2794;
    wire _2797;
    wire [63:0] _487;
    wire _2792;
    wire _2790;
    wire _2791;
    wire _2793;
    wire _2798;
    wire _2803;
    wire _2825;
    wire f_viol_now;
    wire [2:0] _7331;
    wire [2:0] _7334;
    wire _7327;
    wire [2:0] _7335;
    wire _7326;
    wire [2:0] _7338;
    wire [2:0] _7340;
    wire [2:0] _339;
    reg [2:0] f_beat;
    wire _7343;
    wire [127:0] _7344;
    wire _7341;
    wire [127:0] _7345;
    wire [127:0] _340;
    reg [127:0] _388;
    wire [511:0] _398;
    wire [111:0] _399;
    wire f_valid0;
    wire _413;
    wire _435;
    wire _735;
    wire _825;
    wire _872;
    wire f_in_eval;
    wire _873;
    wire _882;
    wire f_fire0;
    wire _1324;
    wire _1325;
    wire _1435;
    wire [1:0] _7609;
    wire _7594;
    wire [1:0] _7596;
    wire _7592;
    wire [1:0] _7610;
    wire _7591;
    wire [1:0] _7613;
    wire _7348;
    wire _7347;
    wire _7349;
    wire _7350;
    wire _341;
    reg _2557;
    wire [1:0] _7615;
    wire [5:0] _7353;
    wire _7352;
    wire [5:0] _7354;
    wire [5:0] _7355;
    wire [5:0] _342;
    reg [5:0] _2550;
    wire [6:0] _2551;
    wire _2552;
    wire [5:0] _7358;
    wire _7357;
    wire [5:0] _7359;
    wire [5:0] _7360;
    wire [5:0] _343;
    reg [5:0] _2545;
    wire gnd;
    wire [6:0] _2546;
    wire _2547;
    wire _2553;
    wire [7:0] _7367;
    wire [7:0] _7368;
    wire [7:0] _344;
    reg [7:0] _7363;
    wire [7:0] _7375;
    wire [7:0] _7376;
    wire [7:0] _345;
    reg [7:0] _7371;
    wire [7:0] _7383;
    wire [7:0] _7384;
    wire [7:0] _346;
    reg [7:0] _7379;
    wire [7:0] _7391;
    wire [7:0] _7392;
    wire [7:0] _347;
    reg [7:0] _7387;
    wire [31:0] _7580;
    wire [31:0] _7578;
    wire [31:0] _7507;
    wire [30:0] _7505;
    wire [31:0] _7506;
    wire [31:0] _7508;
    wire [30:0] _7502;
    wire [31:0] _7503;
    wire [30:0] _7495;
    wire [31:0] _7496;
    wire [31:0] _7498;
    wire [30:0] _7492;
    wire [31:0] _7493;
    wire [30:0] _7485;
    wire [31:0] _7486;
    wire [31:0] _7488;
    wire [30:0] _7482;
    wire [31:0] _7483;
    wire [30:0] _7475;
    wire [31:0] _7476;
    wire [31:0] _7478;
    wire [30:0] _7472;
    wire [31:0] _7473;
    wire [30:0] _7465;
    wire [31:0] _7466;
    wire [31:0] _7468;
    wire [30:0] _7462;
    wire [31:0] _7463;
    wire [30:0] _7455;
    wire [31:0] _7456;
    wire [31:0] _7458;
    wire [30:0] _7452;
    wire [31:0] _7453;
    wire [30:0] _7445;
    wire [31:0] _7446;
    wire [31:0] _7448;
    wire [30:0] _7442;
    wire [31:0] _7443;
    wire [30:0] _7435;
    wire [31:0] _7436;
    wire [31:0] _7438;
    wire [30:0] _7432;
    wire [31:0] _7433;
    wire [7:0] _7426;
    wire [7:0] _7425;
    wire [7:0] _7424;
    wire [7:0] _7423;
    wire [7:0] _7422;
    wire [7:0] _7421;
    wire [7:0] _7420;
    wire [7:0] _7419;
    wire [7:0] _7418;
    wire [7:0] _7417;
    wire [7:0] _7416;
    wire [7:0] _7415;
    wire [7:0] _7414;
    wire [7:0] _7413;
    wire [7:0] _7412;
    wire [127:0] _349;
    wire [7:0] _7411;
    wire [3:0] _7408;
    wire [3:0] _7410;
    reg [7:0] _7427;
    wire [31:0] _7428;
    wire _7405;
    wire _7406;
    wire [31:0] _7510;
    wire [31:0] _7403;
    wire [31:0] _7511;
    wire [31:0] _350;
    reg [31:0] _7401;
    wire [31:0] _7429;
    wire _7430;
    wire [31:0] _7439;
    wire _7440;
    wire [31:0] _7449;
    wire _7450;
    wire [31:0] _7459;
    wire _7460;
    wire [31:0] _7469;
    wire _7470;
    wire [31:0] _7479;
    wire _7480;
    wire [31:0] _7489;
    wire _7490;
    wire [31:0] _7499;
    wire _7500;
    wire [31:0] _7509;
    wire [31:0] _7579;
    wire f_sw_match;
    wire _7582;
    wire _7584;
    wire _1958;
    wire _1957;
    wire f_store_we;
    wire _7572;
    wire _7573;
    wire _7575;
    wire _7577;
    wire [6:0] _1616;
    wire _7524;
    wire [6:0] _7518;
    wire [6:0] _7519;
    wire [6:0] _7520;
    wire [6:0] _351;
    reg [6:0] _7514;
    wire _7522;
    wire _7525;
    wire [6:0] _7527;
    wire [6:0] _7528;
    wire [6:0] _352;
    reg [6:0] _1617;
    wire [12:0] _1619;
    wire [12:0] _7531;
    wire [12:0] _7532;
    wire [12:0] _7530;
    wire [12:0] _7533;
    wire [12:0] _353;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7568;
    wire [3:0] _7515;
    wire _7517;
    wire _7536;
    wire _7537;
    wire _354;
    reg _4051;
    wire f_spec_we;
    wire [3:0] _7364;
    wire _7366;
    wire _7540;
    wire [3:0] _7372;
    wire _7374;
    wire _7542;
    wire [3:0] _7380;
    wire _7382;
    wire _7544;
    wire [3:0] _7388;
    wire _7390;
    wire _7546;
    wire _3893;
    wire _3890;
    wire _3891;
    wire _3888;
    wire _3889;
    wire _3892;
    wire _3894;
    wire _7547;
    wire _355;
    reg _7562;
    wire [3:0] _2513;
    wire _2515;
    wire _7550;
    wire _1590;
    wire _1591;
    wire _7551;
    wire _356;
    reg _1956;
    wire _7559;
    wire _7563;
    wire _7564;
    wire _7565;
    wire _7570;
    wire _7397;
    wire _7554;
    wire _7553;
    wire _7555;
    wire _7556;
    wire _357;
    reg _7395;
    wire _7396;
    wire _7398;
    wire _7558;
    wire _7571;
    wire _358;
    reg f_sweeping;
    wire _7585;
    wire _359;
    reg f_image_valid;
    wire _7588;
    wire [3:0] _3807;
    wire _7587;
    wire _7589;
    wire _3803;
    wire _3804;
    wire _3800;
    wire _3801;
    wire _3798;
    wire _1487;
    wire _1482;
    wire _1488;
    wire _3799;
    wire _3802;
    wire _3805;
    wire _7590;
    wire _360;
    reg _2538;
    wire _2542;
    wire _2554;
    wire [1:0] _7617;
    wire [1:0] _361;
    reg [1:0] _383;
    wire _1555;
    wire _2785;
    wire _362;
    wire [7:0] _7684;
    wire [3:0] _7681;
    reg [7:0] _7698;
    wire _7680;
    wire [7:0] _7716;
    wire _7679;
    wire [7:0] _7739;
    wire _7677;
    wire [12:0] _7636;
    wire [15:0] _7638;
    wire [15:0] _7635;
    wire [2:0] _7630;
    wire _7632;
    wire _7629;
    wire _7633;
    wire [15:0] _7639;
    wire [7:0] _7625;
    wire [15:0] _7626;
    wire [7:0] _7622;
    wire [15:0] _7623;
    wire _7621;
    wire [15:0] _7624;
    wire _7619;
    wire [15:0] _7627;
    wire [15:0] _7640;
    wire [15:0] _7641;
    wire [15:0] _363;
    reg [15:0] _1575;
    wire _7676;
    wire _7678;
    wire [7:0] _7761;
    wire [2:0] _1489;
    reg [7:0] _7785;
    wire _365;
    reg _1501;
    reg _1504;
    wire [6:0] _7642;
    wire [6:0] _7643;
    wire [6:0] _366;
    reg [6:0] _1498;
    wire [7:0] _1505;
    wire _7649;
    wire [7:0] _7650;
    wire [7:0] _7651;
    wire [7:0] _7653;
    wire [7:0] _367;
    reg [7:0] _1485;
    wire _1486;
    wire [1:0] _7658;
    wire _7655;
    wire _7656;
    wire [1:0] _7659;
    wire _1475;
    wire _1476;
    wire [1:0] _7660;
    wire [1:0] _7662;
    wire [1:0] _368;
    reg [1:0] _1479;
    wire _1481;
    wire _7674;
    wire [7:0] _7786;
    wire [6:0] _7671;
    wire [7:0] _7673;
    wire [2:0] _7664;
    wire _1469;
    wire _1465;
    wire _1470;
    wire [2:0] _7665;
    wire [2:0] _7667;
    wire [2:0] _369;
    reg [2:0] _1473;
    wire _4034;
    wire [7:0] _7787;
    reg _1468;
    wire _371;
    reg _1461;
    reg _1464;
    wire _4027;
    wire _4028;
    wire _4029;
    wire [7:0] _7788;
    wire _7646;
    reg _7645;
    wire _7647;
    wire [7:0] _7792;
    wire [7:0] _372;
    reg [7:0] _7670;
    wire _7793;
    wire vdd;
    wire _374;
    wire _376;
    wire _378;
    reg _1455;
    reg _1457;
    wire _1458;
    wire _7794;
    assign _1545 = _61[11:0];
    assign _1542 = _1535 < _1532;
    assign _1543 = _1517 & _1542;
    assign _1544 = _1543 ? _1532 : _1535;
    assign _1546 = _1544 < _1545;
    assign _1547 = _1546 ? _1545 : _1544;
    assign _1548 = _1528 ? _1544 : _1547;
    assign _1534 = 12'b000000000000;
    assign _1317 = 12'b111111111111;
    assign _1314 = _1312[11:0];
    assign _1311 = 13'b0000000000000;
    assign _1308 = 10'b0000000000;
    assign _1309 = { _1308,
                     _1305 };
    assign _1310 = _1301 - _1309;
    assign _1304 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1284 = f_adjage0;
        1:
            _1284 = f_adjage1;
        2:
            _1284 = f_adjage2;
        default:
            _1284 = f_adjage3;
        endcase
    end
    assign _1 = _1284;
    always @(posedge _376) begin
        if (_374)
            _1305 <= _1304;
        else
            _1305 <= _1;
    end
    assign _1306 = { _1308,
                     _1305 };
    assign _1291 = 13'b1111111111111;
    assign _1290 = _1288[12:0];
    assign _1285 = 16'b0001111111111111;
    assign _1289 = _1285 < _1288;
    assign _1292 = _1289 ? _1291 : _1290;
    assign _2 = _1292;
    always @(posedge _376) begin
        if (_374)
            _1301 <= _1311;
        else
            _1301 <= _2;
    end
    assign _1307 = _1301 < _1306;
    assign _1312 = _1307 ? _1311 : _1310;
    assign _1298 = 13'b0111111111111;
    assign _1313 = _1298 < _1312;
    assign _1316 = _1313 ? _1317 : _1314;
    assign _1296 = 1'b0;
    assign _1293 = 16'b1111111111111111;
    assign _1294 = _1288 == _1293;
    assign _3 = _1294;
    always @(posedge _376) begin
        if (_374)
            _1297 <= _1296;
        else
            _1297 <= _3;
    end
    assign _1318 = _1297 ? _1317 : _1316;
    assign _4 = _1318;
    always @(posedge _376) begin
        if (_374)
            _1535 <= _1534;
        else
            _1535 <= _4;
    end
    assign _1321 = _1288[11:0];
    always @* begin
        case (f_winner)
        0:
            _1287 = _436;
        1:
            _1287 = _931;
        2:
            _1287 = _1088;
        default:
            _1287 = _1286;
        endcase
    end
    always @* begin
        case (_1287)
        0:
            _1288 = f_clk0;
        1:
            _1288 = _442;
        2:
            _1288 = _445;
        default:
            _1288 = _445;
        endcase
    end
    assign _1319 = 16'b0000111111111111;
    assign _1320 = _1319 < _1288;
    assign _1323 = _1320 ? _1317 : _1321;
    assign _5 = _1323;
    always @(posedge _376) begin
        if (_374)
            _1532 <= _1534;
        else
            _1532 <= _5;
    end
    assign _1536 = _1532 < _1535;
    assign _1537 = _1517 & _1536;
    assign _1538 = _1537 ? _1532 : _1535;
    assign _1529 = _61[23:12];
    assign _1539 = _1529 < _1538;
    assign _1540 = _1539 ? _1529 : _1538;
    assign _1527 = 8'b00000000;
    assign _1528 = _1512 == _1527;
    assign _1541 = _1528 ? _1538 : _1540;
    assign _1525 = 8'b11111111;
    assign _1524 = _1522[7:0];
    assign _1519 = 2'b10;
    assign _1518 = 2'b01;
    assign _1452 = _1448 == _1451;
    assign _1444 = _1440 & _1443;
    assign _1453 = _1444 & _1452;
    assign _6 = _1453;
    always @(posedge _376) begin
        if (_374)
            _1517 <= _1296;
        else
            _1517 <= _6;
    end
    assign _1520 = _1517 ? _1519 : _1518;
    assign _1514 = 7'b0000000;
    assign _1521 = { _1514,
                     _1520 };
    assign _1512 = _61[31:24];
    assign _1513 = { gnd,
                     _1512 };
    assign _1522 = _1513 + _1521;
    assign _1523 = _1522[8:8];
    assign _1526 = _1523 ? _1525 : _1524;
    assign _1549 = { _1526,
                     _1541,
                     _1548 };
    assign _1494 = 32'b00000000000000000000000000000000;
    assign _1506 = _1495[31:8];
    assign _1507 = { _1505,
                     _1506 };
    assign _1508 = _1492 ? _1507 : _1495;
    assign _7 = _1508;
    always @(posedge _376) begin
        if (_374)
            _1495 <= _1494;
        else
            _1495 <= _7;
    end
    assign _1550 = _1511 ? _1549 : _1495;
    assign _1566 = _1511 | f_host_cov_we;
    assign _1564 = ~ f_sweeping;
    assign _1559 = ~ _1443;
    assign _1557 = ~ _1511;
    assign _1556 = _1553 & _1555;
    assign _1558 = _1556 & _1557;
    assign _1560 = _1558 & _1559;
    assign f_host_cov_we = _1560 & _1564;
    assign _1568 = ~ f_host_cov_we;
    assign _1567 = ~ _1511;
    assign _1569 = _1567 & _1568;
    assign _11 = _1451;
    always @(posedge _376) begin
        if (_374)
            _1587 <= _1527;
        else
            _1587 <= _11;
    end
    assign _1579 = _1575[9:2];
    assign _1580 = _1578 ? _1579 : _1572;
    assign _1581 = _1492 ? _1580 : _1572;
    assign _12 = _1581;
    always @(posedge _376) begin
        if (_374)
            _1572 <= _1527;
        else
            _1572 <= _12;
    end
    assign _1582 = _1575[9:2];
    assign _1583 = _1553 ? _1572 : _1582;
    assign _1584 = _1443 ? _1451 : _1583;
    assign _1588 = _1511 ? _1587 : _1584;
    assign _1593 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1595 = _1594[127:8];
    assign _1596 = { _1505,
                     _1595 };
    assign _1597 = _1591 ? _1596 : _1594;
    assign _14 = _1597;
    always @(posedge _376) begin
        if (_374)
            _1594 <= _1593;
        else
            _1594 <= _14;
    end
    assign _2439 = _349[7:0];
    assign _2437 = 4'b0000;
    assign _2436 = _2359[3:0];
    assign _2438 = _2436 == _2437;
    assign _2440 = _2438 ? _2364 : _2439;
    assign _2434 = _349[15:8];
    assign _2432 = 4'b0001;
    assign _2431 = _2359[3:0];
    assign _2433 = _2431 == _2432;
    assign _2435 = _2433 ? _2364 : _2434;
    assign _2429 = _349[23:16];
    assign _2427 = 4'b0010;
    assign _2426 = _2359[3:0];
    assign _2428 = _2426 == _2427;
    assign _2430 = _2428 ? _2364 : _2429;
    assign _2424 = _349[31:24];
    assign _2422 = 4'b0011;
    assign _2421 = _2359[3:0];
    assign _2423 = _2421 == _2422;
    assign _2425 = _2423 ? _2364 : _2424;
    assign _2419 = _349[39:32];
    assign _2417 = 4'b0100;
    assign _2416 = _2359[3:0];
    assign _2418 = _2416 == _2417;
    assign _2420 = _2418 ? _2364 : _2419;
    assign _2414 = _349[47:40];
    assign _2412 = 4'b0101;
    assign _2411 = _2359[3:0];
    assign _2413 = _2411 == _2412;
    assign _2415 = _2413 ? _2364 : _2414;
    assign _2409 = _349[55:48];
    assign _2407 = 4'b0110;
    assign _2406 = _2359[3:0];
    assign _2408 = _2406 == _2407;
    assign _2410 = _2408 ? _2364 : _2409;
    assign _2404 = _349[63:56];
    assign _2402 = 4'b0111;
    assign _2401 = _2359[3:0];
    assign _2403 = _2401 == _2402;
    assign _2405 = _2403 ? _2364 : _2404;
    assign _2399 = _349[71:64];
    assign _2397 = 4'b1000;
    assign _2396 = _2359[3:0];
    assign _2398 = _2396 == _2397;
    assign _2400 = _2398 ? _2364 : _2399;
    assign _2394 = _349[79:72];
    assign _2392 = 4'b1001;
    assign _2391 = _2359[3:0];
    assign _2393 = _2391 == _2392;
    assign _2395 = _2393 ? _2364 : _2394;
    assign _2389 = _349[87:80];
    assign _2387 = 4'b1010;
    assign _2386 = _2359[3:0];
    assign _2388 = _2386 == _2387;
    assign _2390 = _2388 ? _2364 : _2389;
    assign _2384 = _349[95:88];
    assign _2382 = 4'b1011;
    assign _2381 = _2359[3:0];
    assign _2383 = _2381 == _2382;
    assign _2385 = _2383 ? _2364 : _2384;
    assign _2379 = _349[103:96];
    assign _2377 = 4'b1100;
    assign _2376 = _2359[3:0];
    assign _2378 = _2376 == _2377;
    assign _2380 = _2378 ? _2364 : _2379;
    assign _2374 = _349[111:104];
    assign _2372 = 4'b1101;
    assign _2371 = _2359[3:0];
    assign _2373 = _2371 == _2372;
    assign _2375 = _2373 ? _2364 : _2374;
    assign _2369 = _349[119:112];
    assign _2367 = 4'b1110;
    assign _2366 = _2359[3:0];
    assign _2368 = _2366 == _2367;
    assign _2370 = _2368 ? _2364 : _2369;
    assign _1604 = _1600 ? _1505 : _1603;
    assign _15 = _1604;
    always @(posedge _376) begin
        if (_374)
            _1603 <= _1527;
        else
            _1603 <= _15;
    end
    assign _1631 = _1627 ? _1603 : _1630;
    assign _16 = _1631;
    always @(posedge _376) begin
        if (_374)
            _1630 <= _1527;
        else
            _1630 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2001 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2001;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wd1 <= _1527;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2349 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2349;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wd0 <= _1527;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1965)
        0:
            _2364 = f_pkt_wd0;
        1:
            _2364 = f_pkt_wd1;
        2:
            _2364 = _1630;
        default:
            _2364 = _1630;
        endcase
    end
    assign _2363 = _349[127:120];
    assign _2361 = 4'b1111;
    assign _2360 = _2359[3:0];
    assign _2362 = _2360 == _2361;
    assign _2365 = _2362 ? _2364 : _2363;
    assign _2441 = { _2365,
                     _2370,
                     _2375,
                     _2380,
                     _2385,
                     _2390,
                     _2395,
                     _2400,
                     _2405,
                     _2410,
                     _2415,
                     _2420,
                     _2425,
                     _2430,
                     _2435,
                     _2440 };
    assign _2442 = f_store_we ? _1594 : _2441;
    assign _2443 = f_store_we | f_rmw_go;
    assign _2497 = f_pkt_g0 | f_pkt_g1;
    assign _2508 = _2497 | f_pkt_gh;
    assign _2444 = f_fetch_rd | f_sweeping;
    assign _2509 = _2444 | _2508;
    assign _2533 = f_beat[1:0];
    assign _2534 = { _1447,
                     _2533 };
    assign _2531 = f_sw_cnt[11:4];
    assign _2516 = _1575[11:4];
    assign _2517 = _2515 ? _2516 : _2512;
    assign _2518 = _1591 ? _2517 : _2512;
    assign _24 = _2518;
    always @(posedge _376) begin
        if (_374)
            _2512 <= _1527;
        else
            _2512 <= _24;
    end
    assign _2526 = _2525[11:4];
    assign _2527 = f_store_we ? _2512 : _2526;
    assign _2532 = f_sweeping ? _2531 : _2527;
    assign _2535 = f_fetch_rd ? _2534 : _2532;
    assign _2735 = _2644 & _2734;
    assign _2736 = ~ _2735;
    assign _2583 = _487[23:16];
    assign _2581 = _899[86:79];
    assign _2580 = _893[86:79];
    assign _2579 = _887[86:79];
    assign _2578 = _399[86:79];
    always @* begin
        case (f_winner)
        0:
            _2582 = _2578;
        1:
            _2582 = _2579;
        2:
            _2582 = _2580;
        default:
            _2582 = _2581;
        endcase
    end
    assign _2584 = f_entry_now ? _2583 : _2582;
    assign _2585 = _2584 & f_a_mask;
    assign _2576 = ~ f_a_mask;
    assign _2577 = f_poe & _2576;
    assign _2586 = _2577 | _2585;
    assign _2636 = _2586 | _2635;
    assign _2637 = _2565 ? _2636 : f_poe;
    assign _2639 = _2557 ? _1527 : _2637;
    assign _2641 = _2554 ? _1527 : _2639;
    assign _26 = _2641;
    always @(posedge _376) begin
        if (_374)
            f_poe <= _1527;
        else
            f_poe <= _26;
    end
    assign _2737 = f_poe & _2736;
    assign _2771 = ~ _2644;
    assign _2732 = f_lane1_out & _2726;
    assign _2731 = ~ f_lane1_out;
    assign _2729 = ~ f_lane0_out;
    assign _2730 = _2729 & _2726;
    assign _2728 = f_lane0_out & _2726;
    assign _2727 = ~ f_lane0_out;
    assign _2726 = f_pout[0:0];
    assign _2725 = _2654[2:0];
    always @* begin
        case (_2725)
        0:
            _2733 = _2726;
        1:
            _2733 = f_lane0_out;
        2:
            _2733 = _2727;
        3:
            _2733 = _2728;
        4:
            _2733 = _2730;
        5:
            _2733 = f_lane1_out;
        6:
            _2733 = _2731;
        default:
            _2733 = _2732;
        endcase
    end
    assign _2723 = f_lane1_out & _2717;
    assign _2722 = ~ f_lane1_out;
    assign _2720 = ~ f_lane0_out;
    assign _2721 = _2720 & _2717;
    assign _2719 = f_lane0_out & _2717;
    assign _2718 = ~ f_lane0_out;
    assign _2717 = f_pout[1:1];
    assign _2716 = _2654[5:3];
    always @* begin
        case (_2716)
        0:
            _2724 = _2717;
        1:
            _2724 = f_lane0_out;
        2:
            _2724 = _2718;
        3:
            _2724 = _2719;
        4:
            _2724 = _2721;
        5:
            _2724 = f_lane1_out;
        6:
            _2724 = _2722;
        default:
            _2724 = _2723;
        endcase
    end
    assign _2714 = f_lane1_out & _2708;
    assign _2713 = ~ f_lane1_out;
    assign _2711 = ~ f_lane0_out;
    assign _2712 = _2711 & _2708;
    assign _2710 = f_lane0_out & _2708;
    assign _2709 = ~ f_lane0_out;
    assign _2708 = f_pout[2:2];
    assign _2707 = _2654[8:6];
    always @* begin
        case (_2707)
        0:
            _2715 = _2708;
        1:
            _2715 = f_lane0_out;
        2:
            _2715 = _2709;
        3:
            _2715 = _2710;
        4:
            _2715 = _2712;
        5:
            _2715 = f_lane1_out;
        6:
            _2715 = _2713;
        default:
            _2715 = _2714;
        endcase
    end
    assign _2705 = f_lane1_out & _2699;
    assign _2704 = ~ f_lane1_out;
    assign _2702 = ~ f_lane0_out;
    assign _2703 = _2702 & _2699;
    assign _2701 = f_lane0_out & _2699;
    assign _2700 = ~ f_lane0_out;
    assign _2699 = f_pout[3:3];
    assign _2698 = _2654[11:9];
    always @* begin
        case (_2698)
        0:
            _2706 = _2699;
        1:
            _2706 = f_lane0_out;
        2:
            _2706 = _2700;
        3:
            _2706 = _2701;
        4:
            _2706 = _2703;
        5:
            _2706 = f_lane1_out;
        6:
            _2706 = _2704;
        default:
            _2706 = _2705;
        endcase
    end
    assign _2696 = f_lane1_out & _2690;
    assign _2695 = ~ f_lane1_out;
    assign _2693 = ~ f_lane0_out;
    assign _2694 = _2693 & _2690;
    assign _2692 = f_lane0_out & _2690;
    assign _2691 = ~ f_lane0_out;
    assign _2690 = f_pout[4:4];
    assign _2689 = _2654[14:12];
    always @* begin
        case (_2689)
        0:
            _2697 = _2690;
        1:
            _2697 = f_lane0_out;
        2:
            _2697 = _2691;
        3:
            _2697 = _2692;
        4:
            _2697 = _2694;
        5:
            _2697 = f_lane1_out;
        6:
            _2697 = _2695;
        default:
            _2697 = _2696;
        endcase
    end
    assign _2687 = f_lane1_out & _2681;
    assign _2686 = ~ f_lane1_out;
    assign _2684 = ~ f_lane0_out;
    assign _2685 = _2684 & _2681;
    assign _2683 = f_lane0_out & _2681;
    assign _2682 = ~ f_lane0_out;
    assign _2681 = f_pout[5:5];
    assign _2680 = _2654[17:15];
    always @* begin
        case (_2680)
        0:
            _2688 = _2681;
        1:
            _2688 = f_lane0_out;
        2:
            _2688 = _2682;
        3:
            _2688 = _2683;
        4:
            _2688 = _2685;
        5:
            _2688 = f_lane1_out;
        6:
            _2688 = _2686;
        default:
            _2688 = _2687;
        endcase
    end
    assign _2678 = f_lane1_out & _2672;
    assign _2677 = ~ f_lane1_out;
    assign _2675 = ~ f_lane0_out;
    assign _2676 = _2675 & _2672;
    assign _2674 = f_lane0_out & _2672;
    assign _2673 = ~ f_lane0_out;
    assign _2672 = f_pout[6:6];
    assign _2671 = _2654[20:18];
    always @* begin
        case (_2671)
        0:
            _2679 = _2672;
        1:
            _2679 = f_lane0_out;
        2:
            _2679 = _2673;
        3:
            _2679 = _2674;
        4:
            _2679 = _2676;
        5:
            _2679 = f_lane1_out;
        6:
            _2679 = _2677;
        default:
            _2679 = _2678;
        endcase
    end
    assign _2669 = f_lane1_out & _2659;
    assign _2668 = ~ f_lane1_out;
    assign _2664 = ~ f_lane0_out;
    assign _2665 = _2664 & _2659;
    assign _2663 = f_lane0_out & _2659;
    assign _2662 = ~ f_lane0_out;
    assign _2762 = _2761[3:0];
    assign _2764 = { _2762,
                     _2437 };
    assign _2759 = 2'b00;
    assign _2758 = _2757[5:0];
    assign _2760 = { _2758,
                     _2759 };
    assign _2754 = f_tx_sr[6:0];
    assign _2756 = { _2754,
                     _1296 };
    assign _2753 = f_w_tx_pin[0:0];
    assign _2757 = _2753 ? _2756 : f_tx_sr;
    assign _2752 = f_w_tx_pin[1:1];
    assign _2761 = _2752 ? _2760 : _2757;
    assign _2751 = f_w_tx_pin[2:2];
    assign _2765 = _2751 ? _2764 : _2761;
    assign _2766 = _2765 & _2635;
    assign _2631 = _2630[3:0];
    assign _2633 = { _2631,
                     _2437 };
    assign _2627 = _2626[5:0];
    assign _2629 = { _2627,
                     _2759 };
    assign _2623 = _2622[6:0];
    assign _2625 = { _2623,
                     _1296 };
    assign _2620 = 8'b00001111;
    assign _2619 = 8'b00000011;
    assign _2618 = 8'b00000001;
    always @* begin
        case (_2617)
        0:
            _2622 = _2618;
        1:
            _2622 = _2619;
        2:
            _2622 = _2620;
        default:
            _2622 = _1525;
        endcase
    end
    assign _2602 = f_w_tx_pin[0:0];
    assign _2626 = _2602 ? _2625 : _2622;
    assign _2601 = f_w_tx_pin[1:1];
    assign _2630 = _2601 ? _2629 : _2626;
    assign _2600 = f_w_tx_pin[2:2];
    assign _2634 = _2600 ? _2633 : _2630;
    assign _2587 = ~ f_entry_now;
    assign f_a_tx_en = _2587 & _2592;
    assign _2635 = f_a_tx_en ? _2634 : _1527;
    assign _2749 = ~ _2635;
    assign _2745 = _487[15:8];
    assign _2743 = _899[78:71];
    assign _2742 = _893[78:71];
    assign _2741 = _887[78:71];
    assign _2740 = _399[78:71];
    always @* begin
        case (f_winner)
        0:
            _2744 = _2740;
        1:
            _2744 = _2741;
        2:
            _2744 = _2742;
        default:
            _2744 = _2743;
        endcase
    end
    assign _2746 = f_entry_now ? _2745 : _2744;
    assign _2747 = _2746 & f_a_mask;
    assign _2574 = _487[7:0];
    assign _2572 = _899[70:63];
    assign _2571 = _893[70:63];
    assign _2570 = _887[70:63];
    assign _2569 = _399[70:63];
    always @* begin
        case (f_winner)
        0:
            _2573 = _2569;
        1:
            _2573 = _2570;
        2:
            _2573 = _2571;
        default:
            _2573 = _2572;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2574 : _2573;
    assign _2738 = ~ f_a_mask;
    assign _2739 = f_pout & _2738;
    assign _2748 = _2739 | _2747;
    assign _2750 = _2748 & _2749;
    assign _2767 = _2750 | _2766;
    assign _2563 = _828 == _2759;
    assign f_drive = _2563 | _830;
    assign _2565 = f_act_en & f_drive;
    assign _2768 = _2565 ? _2767 : f_pout;
    assign _2770 = _2554 ? _1527 : _2768;
    assign _28 = _2770;
    always @(posedge _376) begin
        if (_374)
            f_pout <= _1527;
        else
            f_pout <= _28;
    end
    assign _2659 = f_pout[7:7];
    assign _2654 = { _2647,
                     _2650,
                     _2653 };
    assign _2655 = _2654[23:21];
    always @* begin
        case (_2655)
        0:
            _2670 = _2659;
        1:
            _2670 = f_lane0_out;
        2:
            _2670 = _2662;
        3:
            _2670 = _2663;
        4:
            _2670 = _2665;
        5:
            _2670 = f_lane1_out;
        6:
            _2670 = _2668;
        default:
            _2670 = _2669;
        endcase
    end
    assign _2734 = { _2670,
                     _2679,
                     _2688,
                     _2697,
                     _2706,
                     _2715,
                     _2724,
                     _2733 };
    assign _2772 = _2734 & _2771;
    always @(posedge _376) begin
        if (_374)
            _2816 <= _2759;
        else
            _2816 <= _2813;
    end
    assign _2823 = { _2816,
                     _2819,
                     _2822 };
    always @(posedge _376) begin
        if (_374)
            _2782 <= _1296;
        else
            _2782 <= _1435;
    end
    assign _2789 = { _2782,
                     _2784,
                     _2785,
                     _2788 };
    always @(posedge _376) begin
        if (_374)
            _2778 <= _2759;
        else
            _2778 <= f_winner;
    end
    assign _2775 = _1447[5:4];
    assign _2779 = { _2775,
                     _2778 };
    assign _2774 = _1447[3:0];
    assign _2773 = _1438[5:4];
    always @* begin
        case (_2773)
        0:
            _2824 = _2774;
        1:
            _2824 = _2779;
        2:
            _2824 = _2789;
        default:
            _2824 = _2823;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _2829 <= _1296;
        else
            _2829 <= f_viol_now;
    end
    assign _7790 = ~ _111;
    assign _7789 = ~ _112;
    assign _7791 = { _362,
                     _122,
                     _120,
                     _113,
                     _7789,
                     _7790,
                     _110,
                     _109 };
    assign _2885 = _2861 ? _2884 : _2864;
    assign _34 = _2885;
    always @(posedge _376) begin
        if (_374)
            _2864 <= _1527;
        else
            _2864 <= _34;
    end
    assign _35 = _2864;
    assign _7784 = _6308 ? _1527 : _35;
    assign _3100 = 5'b11111;
    assign _3101 = _36 == _3100;
    assign _3102 = _2889 & _3101;
    always @(posedge _376) begin
        if (_374)
            _3103 <= _1527;
        else
            if (_3102)
                _3103 <= _198;
    end
    assign _3094 = 5'b11110;
    assign _3095 = _36 == _3094;
    assign _3096 = _2889 & _3095;
    always @(posedge _376) begin
        if (_374)
            _3097 <= _1527;
        else
            if (_3096)
                _3097 <= _198;
    end
    assign _3088 = 5'b11101;
    assign _3089 = _36 == _3088;
    assign _3090 = _2889 & _3089;
    always @(posedge _376) begin
        if (_374)
            _3091 <= _1527;
        else
            if (_3090)
                _3091 <= _198;
    end
    assign _3082 = 5'b11100;
    assign _3083 = _36 == _3082;
    assign _3084 = _2889 & _3083;
    always @(posedge _376) begin
        if (_374)
            _3085 <= _1527;
        else
            if (_3084)
                _3085 <= _198;
    end
    assign _3076 = 5'b11011;
    assign _3077 = _36 == _3076;
    assign _3078 = _2889 & _3077;
    always @(posedge _376) begin
        if (_374)
            _3079 <= _1527;
        else
            if (_3078)
                _3079 <= _198;
    end
    assign _3070 = 5'b11010;
    assign _3071 = _36 == _3070;
    assign _3072 = _2889 & _3071;
    always @(posedge _376) begin
        if (_374)
            _3073 <= _1527;
        else
            if (_3072)
                _3073 <= _198;
    end
    assign _3064 = 5'b11001;
    assign _3065 = _36 == _3064;
    assign _3066 = _2889 & _3065;
    always @(posedge _376) begin
        if (_374)
            _3067 <= _1527;
        else
            if (_3066)
                _3067 <= _198;
    end
    assign _3058 = 5'b11000;
    assign _3059 = _36 == _3058;
    assign _3060 = _2889 & _3059;
    always @(posedge _376) begin
        if (_374)
            _3061 <= _1527;
        else
            if (_3060)
                _3061 <= _198;
    end
    assign _3052 = 5'b10111;
    assign _3053 = _36 == _3052;
    assign _3054 = _2889 & _3053;
    always @(posedge _376) begin
        if (_374)
            _3055 <= _1527;
        else
            if (_3054)
                _3055 <= _198;
    end
    assign _3046 = 5'b10110;
    assign _3047 = _36 == _3046;
    assign _3048 = _2889 & _3047;
    always @(posedge _376) begin
        if (_374)
            _3049 <= _1527;
        else
            if (_3048)
                _3049 <= _198;
    end
    assign _3040 = 5'b10101;
    assign _3041 = _36 == _3040;
    assign _3042 = _2889 & _3041;
    always @(posedge _376) begin
        if (_374)
            _3043 <= _1527;
        else
            if (_3042)
                _3043 <= _198;
    end
    assign _3034 = 5'b10100;
    assign _3035 = _36 == _3034;
    assign _3036 = _2889 & _3035;
    always @(posedge _376) begin
        if (_374)
            _3037 <= _1527;
        else
            if (_3036)
                _3037 <= _198;
    end
    assign _3028 = 5'b10011;
    assign _3029 = _36 == _3028;
    assign _3030 = _2889 & _3029;
    always @(posedge _376) begin
        if (_374)
            _3031 <= _1527;
        else
            if (_3030)
                _3031 <= _198;
    end
    assign _3022 = 5'b10010;
    assign _3023 = _36 == _3022;
    assign _3024 = _2889 & _3023;
    always @(posedge _376) begin
        if (_374)
            _3025 <= _1527;
        else
            if (_3024)
                _3025 <= _198;
    end
    assign _3016 = 5'b10001;
    assign _3017 = _36 == _3016;
    assign _3018 = _2889 & _3017;
    always @(posedge _376) begin
        if (_374)
            _3019 <= _1527;
        else
            if (_3018)
                _3019 <= _198;
    end
    assign _3010 = 5'b10000;
    assign _3011 = _36 == _3010;
    assign _3012 = _2889 & _3011;
    always @(posedge _376) begin
        if (_374)
            _3013 <= _1527;
        else
            if (_3012)
                _3013 <= _198;
    end
    assign _3004 = 5'b01111;
    assign _3005 = _36 == _3004;
    assign _3006 = _2889 & _3005;
    always @(posedge _376) begin
        if (_374)
            _3007 <= _1527;
        else
            if (_3006)
                _3007 <= _198;
    end
    assign _2998 = 5'b01110;
    assign _2999 = _36 == _2998;
    assign _3000 = _2889 & _2999;
    always @(posedge _376) begin
        if (_374)
            _3001 <= _1527;
        else
            if (_3000)
                _3001 <= _198;
    end
    assign _2992 = 5'b01101;
    assign _2993 = _36 == _2992;
    assign _2994 = _2889 & _2993;
    always @(posedge _376) begin
        if (_374)
            _2995 <= _1527;
        else
            if (_2994)
                _2995 <= _198;
    end
    assign _2986 = 5'b01100;
    assign _2987 = _36 == _2986;
    assign _2988 = _2889 & _2987;
    always @(posedge _376) begin
        if (_374)
            _2989 <= _1527;
        else
            if (_2988)
                _2989 <= _198;
    end
    assign _2980 = 5'b01011;
    assign _2981 = _36 == _2980;
    assign _2982 = _2889 & _2981;
    always @(posedge _376) begin
        if (_374)
            _2983 <= _1527;
        else
            if (_2982)
                _2983 <= _198;
    end
    assign _2974 = 5'b01010;
    assign _2975 = _36 == _2974;
    assign _2976 = _2889 & _2975;
    always @(posedge _376) begin
        if (_374)
            _2977 <= _1527;
        else
            if (_2976)
                _2977 <= _198;
    end
    assign _2968 = 5'b01001;
    assign _2969 = _36 == _2968;
    assign _2970 = _2889 & _2969;
    always @(posedge _376) begin
        if (_374)
            _2971 <= _1527;
        else
            if (_2970)
                _2971 <= _198;
    end
    assign _2962 = 5'b01000;
    assign _2963 = _36 == _2962;
    assign _2964 = _2889 & _2963;
    always @(posedge _376) begin
        if (_374)
            _2965 <= _1527;
        else
            if (_2964)
                _2965 <= _198;
    end
    assign _2956 = 5'b00111;
    assign _2957 = _36 == _2956;
    assign _2958 = _2889 & _2957;
    always @(posedge _376) begin
        if (_374)
            _2959 <= _1527;
        else
            if (_2958)
                _2959 <= _198;
    end
    assign _2950 = 5'b00110;
    assign _2951 = _36 == _2950;
    assign _2952 = _2889 & _2951;
    always @(posedge _376) begin
        if (_374)
            _2953 <= _1527;
        else
            if (_2952)
                _2953 <= _198;
    end
    assign _2944 = 5'b00101;
    assign _2945 = _36 == _2944;
    assign _2946 = _2889 & _2945;
    always @(posedge _376) begin
        if (_374)
            _2947 <= _1527;
        else
            if (_2946)
                _2947 <= _198;
    end
    assign _2938 = 5'b00100;
    assign _2939 = _36 == _2938;
    assign _2940 = _2889 & _2939;
    always @(posedge _376) begin
        if (_374)
            _2941 <= _1527;
        else
            if (_2940)
                _2941 <= _198;
    end
    assign _2932 = 5'b00011;
    assign _2933 = _36 == _2932;
    assign _2934 = _2889 & _2933;
    always @(posedge _376) begin
        if (_374)
            _2935 <= _1527;
        else
            if (_2934)
                _2935 <= _198;
    end
    assign _2926 = 5'b00010;
    assign _2927 = _36 == _2926;
    assign _2928 = _2889 & _2927;
    always @(posedge _376) begin
        if (_374)
            _2929 <= _1527;
        else
            if (_2928)
                _2929 <= _198;
    end
    assign _2920 = 5'b00001;
    assign _2921 = _36 == _2920;
    assign _2922 = _2889 & _2921;
    always @(posedge _376) begin
        if (_374)
            _2923 <= _1527;
        else
            if (_2922)
                _2923 <= _198;
    end
    assign _2914 = 5'b00000;
    assign _2896 = f_rx_rc[4:0];
    assign _2897 = _2895 + _2896;
    assign _2891 = _36 + _2920;
    assign _2892 = _2889 ? _2891 : _36;
    assign _2898 = _195 ? _2897 : _2892;
    always @(posedge _376) begin
        if (_374)
            _2901 <= _2914;
        else
            _2901 <= _2898;
    end
    assign _36 = _2901;
    assign _2915 = _36 == _2914;
    assign _2916 = _2889 & _2915;
    always @(posedge _376) begin
        if (_374)
            _2917 <= _1527;
        else
            if (_2916)
                _2917 <= _198;
    end
    assign _2910 = _2895 + _2920;
    assign _2911 = _2908 ? _2910 : _2895;
    assign _37 = _2911;
    always @(posedge _376) begin
        if (_374)
            _2895 <= _2914;
        else
            _2895 <= _37;
    end
    always @* begin
        case (_2895)
        0:
            _3104 = _2917;
        1:
            _3104 = _2923;
        2:
            _3104 = _2929;
        3:
            _3104 = _2935;
        4:
            _3104 = _2941;
        5:
            _3104 = _2947;
        6:
            _3104 = _2953;
        7:
            _3104 = _2959;
        8:
            _3104 = _2965;
        9:
            _3104 = _2971;
        10:
            _3104 = _2977;
        11:
            _3104 = _2983;
        12:
            _3104 = _2989;
        13:
            _3104 = _2995;
        14:
            _3104 = _3001;
        15:
            _3104 = _3007;
        16:
            _3104 = _3013;
        17:
            _3104 = _3019;
        18:
            _3104 = _3025;
        19:
            _3104 = _3031;
        20:
            _3104 = _3037;
        21:
            _3104 = _3043;
        22:
            _3104 = _3049;
        23:
            _3104 = _3055;
        24:
            _3104 = _3061;
        25:
            _3104 = _3067;
        26:
            _3104 = _3073;
        27:
            _3104 = _3079;
        28:
            _3104 = _3085;
        29:
            _3104 = _3091;
        30:
            _3104 = _3097;
        default:
            _3104 = _3103;
        endcase
    end
    assign _38 = _3104;
    assign _7781 = _112 ? _1527 : _38;
    assign _7775 = _59[47:40];
    assign _7774 = _59[39:32];
    assign _7773 = _59[31:24];
    assign _7772 = _59[23:16];
    assign _7771 = _59[15:8];
    assign _3644 = 3'b111;
    assign _3645 = _3111 == _3644;
    assign _3646 = _3108 & _3645;
    assign _3643 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _376) begin
        if (_374)
            _3647 <= _3643;
        else
            if (_3646)
                _3647 <= _57;
    end
    assign _3638 = 3'b110;
    assign _3639 = _3111 == _3638;
    assign _3640 = _3108 & _3639;
    always @(posedge _376) begin
        if (_374)
            _3641 <= _3643;
        else
            if (_3640)
                _3641 <= _57;
    end
    assign _3632 = 3'b101;
    assign _3633 = _3111 == _3632;
    assign _3634 = _3108 & _3633;
    always @(posedge _376) begin
        if (_374)
            _3635 <= _3643;
        else
            if (_3634)
                _3635 <= _57;
    end
    assign _3626 = 3'b100;
    assign _3627 = _3111 == _3626;
    assign _3628 = _3108 & _3627;
    always @(posedge _376) begin
        if (_374)
            _3629 <= _3643;
        else
            if (_3628)
                _3629 <= _57;
    end
    assign _3620 = 3'b011;
    assign _3621 = _3111 == _3620;
    assign _3622 = _3108 & _3621;
    always @(posedge _376) begin
        if (_374)
            _3623 <= _3643;
        else
            if (_3622)
                _3623 <= _57;
    end
    assign _3614 = 3'b010;
    assign _3615 = _3111 == _3614;
    assign _3616 = _3108 & _3615;
    always @(posedge _376) begin
        if (_374)
            _3617 <= _3643;
        else
            if (_3616)
                _3617 <= _57;
    end
    assign _3608 = 3'b001;
    assign _3609 = _3111 == _3608;
    assign _3610 = _3108 & _3609;
    always @(posedge _376) begin
        if (_374)
            _3611 <= _3643;
        else
            if (_3610)
                _3611 <= _57;
    end
    assign _3113 = _3111 + _3608;
    assign _3114 = _3108 ? _3113 : _3111;
    assign _39 = _3114;
    always @(posedge _376) begin
        if (_374)
            _3111 <= _1304;
        else
            _3111 <= _39;
    end
    assign _3603 = _3111 == _1304;
    assign _3604 = _3108 & _3603;
    assign _2811 = { _2803,
                     f_unexp_now };
    assign _2813 = f_amb_now ? _2759 : _2811;
    assign _3583 = _3473 - _3578;
    assign _3122 = 29'b00000000000000000000000000000;
    assign _3124 = 29'b00000000000000000000000000001;
    assign _3125 = ts_hi_m1_n - _3124;
    assign _3118 = ts_reg[2:0];
    assign _3120 = _3118 == _3644;
    assign _3126 = _3120 ? _3125 : ts_hi_m1_n;
    assign _40 = _3126;
    always @(posedge _376) begin
        if (_374)
            ts_hi_m1_n <= _3122;
        else
            ts_hi_m1_n <= _40;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3580 = ts_reg[31:3];
    assign _3144 = _3131 + _3608;
    assign _3140 = _3131 == _3644;
    assign _3141 = ~ _3140;
    assign _3138 = _876[0:0];
    assign _3142 = _3138 & _3141;
    assign _3145 = _3142 ? _3144 : _3131;
    assign _3135 = _876[0:0];
    assign _3136 = ~ _3135;
    assign _3133 = f_changed[0:0];
    assign _3132 = f_chg_now[0:0];
    assign _3134 = _3132 & _3133;
    assign _3137 = _3134 & _3136;
    assign _3147 = _3137 ? _3608 : _3145;
    assign _3128 = _383 == _1518;
    assign _3148 = _3128 ? _3147 : _3131;
    assign _41 = _3148;
    always @(posedge _376) begin
        if (_374)
            _3131 <= _1304;
        else
            _3131 <= _41;
    end
    assign _3571 = _876[0:0];
    assign _3573 = _3571 ? _3131 : _1304;
    assign _3165 = _3152 + _3608;
    assign _3161 = _3152 == _3644;
    assign _3162 = ~ _3161;
    assign _3159 = _876[1:1];
    assign _3163 = _3159 & _3162;
    assign _3166 = _3163 ? _3165 : _3152;
    assign _3156 = _876[1:1];
    assign _3157 = ~ _3156;
    assign _3154 = f_changed[1:1];
    assign _3153 = f_chg_now[1:1];
    assign _3155 = _3153 & _3154;
    assign _3158 = _3155 & _3157;
    assign _3168 = _3158 ? _3608 : _3166;
    assign _3149 = _383 == _1518;
    assign _3169 = _3149 ? _3168 : _3152;
    assign _42 = _3169;
    always @(posedge _376) begin
        if (_374)
            _3152 <= _1304;
        else
            _3152 <= _42;
    end
    assign _3568 = _876[1:1];
    assign _3570 = _3568 ? _3152 : _1304;
    assign _3574 = _3530 ? _3573 : _3570;
    assign _3186 = _3173 + _3608;
    assign _3182 = _3173 == _3644;
    assign _3183 = ~ _3182;
    assign _3180 = _876[2:2];
    assign _3184 = _3180 & _3183;
    assign _3187 = _3184 ? _3186 : _3173;
    assign _3177 = _876[2:2];
    assign _3178 = ~ _3177;
    assign _3175 = f_changed[2:2];
    assign _3174 = f_chg_now[2:2];
    assign _3176 = _3174 & _3175;
    assign _3179 = _3176 & _3178;
    assign _3189 = _3179 ? _3608 : _3187;
    assign _3170 = _383 == _1518;
    assign _3190 = _3170 ? _3189 : _3173;
    assign _43 = _3190;
    always @(posedge _376) begin
        if (_374)
            _3173 <= _1304;
        else
            _3173 <= _43;
    end
    assign _3564 = _876[2:2];
    assign _3566 = _3564 ? _3173 : _1304;
    assign _3207 = _3194 + _3608;
    assign _3203 = _3194 == _3644;
    assign _3204 = ~ _3203;
    assign _3201 = _876[3:3];
    assign _3205 = _3201 & _3204;
    assign _3208 = _3205 ? _3207 : _3194;
    assign _3198 = _876[3:3];
    assign _3199 = ~ _3198;
    assign _3196 = f_changed[3:3];
    assign _3195 = f_chg_now[3:3];
    assign _3197 = _3195 & _3196;
    assign _3200 = _3197 & _3199;
    assign _3210 = _3200 ? _3608 : _3208;
    assign _3191 = _383 == _1518;
    assign _3211 = _3191 ? _3210 : _3194;
    assign _44 = _3211;
    always @(posedge _376) begin
        if (_374)
            _3194 <= _1304;
        else
            _3194 <= _44;
    end
    assign _3561 = _876[3:3];
    assign _3563 = _3561 ? _3194 : _1304;
    assign _3567 = _3533 ? _3566 : _3563;
    assign _3575 = _3532 ? _3574 : _3567;
    assign _3228 = _3215 + _3608;
    assign _3224 = _3215 == _3644;
    assign _3225 = ~ _3224;
    assign _3222 = _876[4:4];
    assign _3226 = _3222 & _3225;
    assign _3229 = _3226 ? _3228 : _3215;
    assign _3219 = _876[4:4];
    assign _3220 = ~ _3219;
    assign _3217 = f_changed[4:4];
    assign _3216 = f_chg_now[4:4];
    assign _3218 = _3216 & _3217;
    assign _3221 = _3218 & _3220;
    assign _3231 = _3221 ? _3608 : _3229;
    assign _3212 = _383 == _1518;
    assign _3232 = _3212 ? _3231 : _3215;
    assign _45 = _3232;
    always @(posedge _376) begin
        if (_374)
            _3215 <= _1304;
        else
            _3215 <= _45;
    end
    assign _3556 = _876[4:4];
    assign _3558 = _3556 ? _3215 : _1304;
    assign _3249 = _3236 + _3608;
    assign _3245 = _3236 == _3644;
    assign _3246 = ~ _3245;
    assign _3243 = _876[5:5];
    assign _3247 = _3243 & _3246;
    assign _3250 = _3247 ? _3249 : _3236;
    assign _3240 = _876[5:5];
    assign _3241 = ~ _3240;
    assign _3238 = f_changed[5:5];
    assign _3237 = f_chg_now[5:5];
    assign _3239 = _3237 & _3238;
    assign _3242 = _3239 & _3241;
    assign _3252 = _3242 ? _3608 : _3250;
    assign _3233 = _383 == _1518;
    assign _3253 = _3233 ? _3252 : _3236;
    assign _46 = _3253;
    always @(posedge _376) begin
        if (_374)
            _3236 <= _1304;
        else
            _3236 <= _46;
    end
    assign _3553 = _876[5:5];
    assign _3555 = _3553 ? _3236 : _1304;
    assign _3559 = _3537 ? _3558 : _3555;
    assign _3270 = _3257 + _3608;
    assign _3266 = _3257 == _3644;
    assign _3267 = ~ _3266;
    assign _3264 = _876[6:6];
    assign _3268 = _3264 & _3267;
    assign _3271 = _3268 ? _3270 : _3257;
    assign _3261 = _876[6:6];
    assign _3262 = ~ _3261;
    assign _3259 = f_changed[6:6];
    assign _3258 = f_chg_now[6:6];
    assign _3260 = _3258 & _3259;
    assign _3263 = _3260 & _3262;
    assign _3273 = _3263 ? _3608 : _3271;
    assign _3254 = _383 == _1518;
    assign _3274 = _3254 ? _3273 : _3257;
    assign _47 = _3274;
    always @(posedge _376) begin
        if (_374)
            _3257 <= _1304;
        else
            _3257 <= _47;
    end
    assign _3549 = _876[6:6];
    assign _3551 = _3549 ? _3257 : _1304;
    assign _3291 = _3278 + _3608;
    assign _3287 = _3278 == _3644;
    assign _3288 = ~ _3287;
    assign _3285 = _876[7:7];
    assign _3289 = _3285 & _3288;
    assign _3292 = _3289 ? _3291 : _3278;
    assign _3282 = _876[7:7];
    assign _3283 = ~ _3282;
    assign _3280 = f_changed[7:7];
    assign _3279 = f_chg_now[7:7];
    assign _3281 = _3279 & _3280;
    assign _3284 = _3281 & _3283;
    assign _3294 = _3284 ? _3608 : _3292;
    assign _3275 = _383 == _1518;
    assign _3295 = _3275 ? _3294 : _3278;
    assign _48 = _3295;
    always @(posedge _376) begin
        if (_374)
            _3278 <= _1304;
        else
            _3278 <= _48;
    end
    assign _3546 = _876[7:7];
    assign _3548 = _3546 ? _3278 : _1304;
    assign _3552 = _3540 ? _3551 : _3548;
    assign _3560 = _3539 ? _3559 : _3552;
    assign _3576 = _3536 ? _3575 : _3560;
    assign _3541 = _905[7:7];
    assign _3540 = _905[6:6];
    assign _3542 = _3540 | _3541;
    assign _3538 = _905[5:5];
    assign _3537 = _905[4:4];
    assign _3539 = _3537 | _3538;
    assign _3543 = _3539 | _3542;
    assign _3534 = _905[3:3];
    assign _3533 = _905[2:2];
    assign _3535 = _3533 | _3534;
    assign _3531 = _905[1:1];
    assign _3530 = _905[0:0];
    assign _3532 = _3530 | _3531;
    assign _3536 = _3532 | _3535;
    assign _3544 = _3536 | _3543;
    assign _3577 = _3544 ? _3576 : _1304;
    assign _3314 = _3301 + _3608;
    assign _3310 = _3301 == _3644;
    assign _3311 = ~ _3310;
    assign _3308 = f_changed[0:0];
    assign _3312 = _3308 & _3311;
    assign _3315 = _3312 ? _3314 : _3301;
    assign _3305 = f_changed[0:0];
    assign _3306 = ~ _3305;
    assign _3304 = f_chg_now[0:0];
    assign _3307 = _3304 & _3306;
    assign _3317 = _3307 ? _3608 : _3315;
    assign _3298 = _383 == _1519;
    assign _3303 = _3298 ? _1304 : _3301;
    assign _3296 = _383 == _1518;
    assign _3318 = _3296 ? _3317 : _3303;
    assign _49 = _3318;
    always @(posedge _376) begin
        if (_374)
            _3301 <= _1304;
        else
            _3301 <= _49;
    end
    assign _3519 = f_watch[0:0];
    assign _3518 = f_changed[0:0];
    assign _3520 = _3518 & _3519;
    assign _3522 = _3520 ? _3301 : _1304;
    assign _3336 = _3323 + _3608;
    assign _3332 = _3323 == _3644;
    assign _3333 = ~ _3332;
    assign _3330 = f_changed[1:1];
    assign _3334 = _3330 & _3333;
    assign _3337 = _3334 ? _3336 : _3323;
    assign _3327 = f_changed[1:1];
    assign _3328 = ~ _3327;
    assign _3326 = f_chg_now[1:1];
    assign _3329 = _3326 & _3328;
    assign _3339 = _3329 ? _3608 : _3337;
    assign _3320 = _383 == _1519;
    assign _3325 = _3320 ? _1304 : _3323;
    assign _3319 = _383 == _1518;
    assign _3340 = _3319 ? _3339 : _3325;
    assign _50 = _3340;
    always @(posedge _376) begin
        if (_374)
            _3323 <= _1304;
        else
            _3323 <= _50;
    end
    assign _3514 = f_watch[1:1];
    assign _3513 = f_changed[1:1];
    assign _3515 = _3513 & _3514;
    assign _3517 = _3515 ? _3323 : _1304;
    assign _3523 = _3517 < _3522;
    assign _3524 = _3523 ? _3522 : _3517;
    assign _3358 = _3345 + _3608;
    assign _3354 = _3345 == _3644;
    assign _3355 = ~ _3354;
    assign _3352 = f_changed[2:2];
    assign _3356 = _3352 & _3355;
    assign _3359 = _3356 ? _3358 : _3345;
    assign _3349 = f_changed[2:2];
    assign _3350 = ~ _3349;
    assign _3348 = f_chg_now[2:2];
    assign _3351 = _3348 & _3350;
    assign _3361 = _3351 ? _3608 : _3359;
    assign _3342 = _383 == _1519;
    assign _3347 = _3342 ? _1304 : _3345;
    assign _3341 = _383 == _1518;
    assign _3362 = _3341 ? _3361 : _3347;
    assign _51 = _3362;
    always @(posedge _376) begin
        if (_374)
            _3345 <= _1304;
        else
            _3345 <= _51;
    end
    assign _3507 = f_watch[2:2];
    assign _3506 = f_changed[2:2];
    assign _3508 = _3506 & _3507;
    assign _3510 = _3508 ? _3345 : _1304;
    assign _3380 = _3367 + _3608;
    assign _3376 = _3367 == _3644;
    assign _3377 = ~ _3376;
    assign _3374 = f_changed[3:3];
    assign _3378 = _3374 & _3377;
    assign _3381 = _3378 ? _3380 : _3367;
    assign _3371 = f_changed[3:3];
    assign _3372 = ~ _3371;
    assign _3370 = f_chg_now[3:3];
    assign _3373 = _3370 & _3372;
    assign _3383 = _3373 ? _3608 : _3381;
    assign _3364 = _383 == _1519;
    assign _3369 = _3364 ? _1304 : _3367;
    assign _3363 = _383 == _1518;
    assign _3384 = _3363 ? _3383 : _3369;
    assign _52 = _3384;
    always @(posedge _376) begin
        if (_374)
            _3367 <= _1304;
        else
            _3367 <= _52;
    end
    assign _3502 = f_watch[3:3];
    assign _3501 = f_changed[3:3];
    assign _3503 = _3501 & _3502;
    assign _3505 = _3503 ? _3367 : _1304;
    assign _3511 = _3505 < _3510;
    assign _3512 = _3511 ? _3510 : _3505;
    assign _3525 = _3512 < _3524;
    assign _3526 = _3525 ? _3524 : _3512;
    assign _3402 = _3389 + _3608;
    assign _3398 = _3389 == _3644;
    assign _3399 = ~ _3398;
    assign _3396 = f_changed[4:4];
    assign _3400 = _3396 & _3399;
    assign _3403 = _3400 ? _3402 : _3389;
    assign _3393 = f_changed[4:4];
    assign _3394 = ~ _3393;
    assign _3392 = f_chg_now[4:4];
    assign _3395 = _3392 & _3394;
    assign _3405 = _3395 ? _3608 : _3403;
    assign _3386 = _383 == _1519;
    assign _3391 = _3386 ? _1304 : _3389;
    assign _3385 = _383 == _1518;
    assign _3406 = _3385 ? _3405 : _3391;
    assign _53 = _3406;
    always @(posedge _376) begin
        if (_374)
            _3389 <= _1304;
        else
            _3389 <= _53;
    end
    assign _3493 = f_watch[4:4];
    assign _3492 = f_changed[4:4];
    assign _3494 = _3492 & _3493;
    assign _3496 = _3494 ? _3389 : _1304;
    assign _3424 = _3411 + _3608;
    assign _3420 = _3411 == _3644;
    assign _3421 = ~ _3420;
    assign _3418 = f_changed[5:5];
    assign _3422 = _3418 & _3421;
    assign _3425 = _3422 ? _3424 : _3411;
    assign _3415 = f_changed[5:5];
    assign _3416 = ~ _3415;
    assign _3414 = f_chg_now[5:5];
    assign _3417 = _3414 & _3416;
    assign _3427 = _3417 ? _3608 : _3425;
    assign _3408 = _383 == _1519;
    assign _3413 = _3408 ? _1304 : _3411;
    assign _3407 = _383 == _1518;
    assign _3428 = _3407 ? _3427 : _3413;
    assign _54 = _3428;
    always @(posedge _376) begin
        if (_374)
            _3411 <= _1304;
        else
            _3411 <= _54;
    end
    assign _3488 = f_watch[5:5];
    assign _3487 = f_changed[5:5];
    assign _3489 = _3487 & _3488;
    assign _3491 = _3489 ? _3411 : _1304;
    assign _3497 = _3491 < _3496;
    assign _3498 = _3497 ? _3496 : _3491;
    assign _3446 = _3433 + _3608;
    assign _3442 = _3433 == _3644;
    assign _3443 = ~ _3442;
    assign _3440 = f_changed[6:6];
    assign _3444 = _3440 & _3443;
    assign _3447 = _3444 ? _3446 : _3433;
    assign _3437 = f_changed[6:6];
    assign _3438 = ~ _3437;
    assign _3436 = f_chg_now[6:6];
    assign _3439 = _3436 & _3438;
    assign _3449 = _3439 ? _3608 : _3447;
    assign _3430 = _383 == _1519;
    assign _3435 = _3430 ? _1304 : _3433;
    assign _3429 = _383 == _1518;
    assign _3450 = _3429 ? _3449 : _3435;
    assign _55 = _3450;
    always @(posedge _376) begin
        if (_374)
            _3433 <= _1304;
        else
            _3433 <= _55;
    end
    assign _3481 = f_watch[6:6];
    assign _3480 = f_changed[6:6];
    assign _3482 = _3480 & _3481;
    assign _3484 = _3482 ? _3433 : _1304;
    assign _3468 = _3455 + _3608;
    assign _3464 = _3455 == _3644;
    assign _3465 = ~ _3464;
    assign _3462 = f_changed[7:7];
    assign _3466 = _3462 & _3465;
    assign _3469 = _3466 ? _3468 : _3455;
    assign _3459 = f_changed[7:7];
    assign _3460 = ~ _3459;
    assign _3458 = f_chg_now[7:7];
    assign _3461 = _3458 & _3460;
    assign _3471 = _3461 ? _3608 : _3469;
    assign _3452 = _383 == _1519;
    assign _3457 = _3452 ? _1304 : _3455;
    assign _3451 = _383 == _1518;
    assign _3472 = _3451 ? _3471 : _3457;
    assign _56 = _3472;
    always @(posedge _376) begin
        if (_374)
            _3455 <= _1304;
        else
            _3455 <= _56;
    end
    assign _3476 = f_watch[7:7];
    assign _3475 = f_changed[7:7];
    assign _3477 = _3475 & _3476;
    assign _3479 = _3477 ? _3455 : _1304;
    assign _3485 = _3479 < _3484;
    assign _3486 = _3485 ? _3484 : _3479;
    assign _3499 = _3486 < _3498;
    assign _3500 = _3499 ? _3498 : _3486;
    assign _3527 = _3500 < _3526;
    assign _3528 = _3527 ? _3526 : _3500;
    assign _3529 = f_unexp_now ? _3528 : _1304;
    assign _3578 = f_amb_now ? _3577 : _3529;
    assign _3473 = ts_reg[2:0];
    assign _3579 = _3473 < _3578;
    assign _3582 = _3579 ? ts_hi_m1 : _3580;
    assign _3584 = { _3582,
                     _3583 };
    assign _3585 = { _3584,
                     _1447,
                     _2813,
                     f_pins_s };
    always @(posedge _376) begin
        if (_374)
            _3588 <= _3643;
        else
            _3588 <= _3585;
    end
    assign _57 = _3588;
    always @(posedge _376) begin
        if (_374)
            _3605 <= _3643;
        else
            if (_3604)
                _3605 <= _57;
    end
    assign _3598 = _3596 + _3608;
    assign _3599 = _3593 ? _3598 : _3596;
    assign _58 = _3599;
    always @(posedge _376) begin
        if (_374)
            _3596 <= _1304;
        else
            _3596 <= _58;
    end
    always @* begin
        case (_3596)
        0:
            _3648 = _3605;
        1:
            _3648 = _3611;
        2:
            _3648 = _3617;
        3:
            _3648 = _3623;
        4:
            _3648 = _3629;
        5:
            _3648 = _3635;
        6:
            _3648 = _3641;
        default:
            _3648 = _3647;
        endcase
    end
    assign _59 = _3648;
    assign _7770 = _59[7:0];
    assign _7769 = _1575[2:0];
    always @* begin
        case (_7769)
        0:
            _7776 = _7770;
        1:
            _7776 = _7771;
        2:
            _7776 = _7772;
        3:
            _7776 = _7773;
        4:
            _7776 = _7774;
        default:
            _7776 = _7775;
        endcase
    end
    assign _7778 = _111 ? _1527 : _7776;
    assign _7767 = _62[31:24];
    assign _7766 = _62[23:16];
    assign _7765 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3649 = ~ f_sweeping;
    assign _3650 = _1555 & _3649;
    assign _3652 = _3650 ? _61 : _1494;
    assign _62 = _3652;
    assign _7764 = _62[7:0];
    assign _7763 = _1575[1:0];
    always @* begin
        case (_7763)
        0:
            _7768 = _7764;
        1:
            _7768 = _7765;
        2:
            _7768 = _7766;
        default:
            _7768 = _7767;
        endcase
    end
    assign _7757 = { _1304,
                     _5524 };
    assign _7755 = { _1304,
                     _5527 };
    assign _7753 = { _1304,
                     _5530 };
    assign _7751 = { _1304,
                     _5533 };
    assign _7749 = { _1304,
                     _5536 };
    assign _7747 = { _1304,
                     _5539 };
    assign _7745 = { _1304,
                     _5542 };
    assign _7743 = { _1304,
                     _5545 };
    assign _7741 = _1575[2:0];
    always @* begin
        case (_7741)
        0:
            _7758 = _7743;
        1:
            _7758 = _7745;
        2:
            _7758 = _7747;
        3:
            _7758 = _7749;
        4:
            _7758 = _7751;
        5:
            _7758 = _7753;
        6:
            _7758 = _7755;
        default:
            _7758 = _7757;
        endcase
    end
    assign _7740 = _1575[3:3];
    assign _7760 = _7740 ? _1527 : _7758;
    assign _7736 = { _1514,
                     _7289 };
    assign _7734 = { _1304,
                     _5563 };
    assign _7732 = _63[15:8];
    assign _63 = _3655;
    assign _7731 = _63[7:0];
    assign _64 = _748;
    assign _7729 = _65[23:20];
    assign _7730 = { _2437,
                     _7729 };
    assign _7727 = _65[19:12];
    assign _7725 = _65[11:8];
    assign _7726 = { _2437,
                     _7725 };
    assign _3656 = { _1973,
                     _2321 };
    assign _65 = _3656;
    assign _7723 = _65[7:0];
    assign _7722 = _72[39:32];
    assign _7721 = _72[31:24];
    assign _7720 = _72[23:16];
    assign _7719 = _72[15:8];
    assign _3692 = _3686 + _2618;
    assign _3688 = _3686 == _1525;
    assign _3689 = ~ _3688;
    assign _3680 = ~ g_rx_push_0;
    assign _3677 = _2297 == _1304;
    assign _3678 = ~ _3677;
    assign _3674 = _2006 | _788;
    assign _3671 = ~ _2260;
    assign _3672 = _3670 & _3671;
    assign _3673 = _3672 & _2010;
    assign _3675 = _3673 & _3674;
    assign _3679 = _3675 & _3678;
    assign _3681 = _3679 & _3680;
    assign _3667 = _3662 & _3666;
    assign _3682 = _3667 | _3681;
    assign _3683 = _3682 | _104;
    assign _3690 = _3683 & _3689;
    assign _3693 = _3690 ? _3692 : _3686;
    assign _3695 = _3659 ? _1527 : _3693;
    assign _66 = _3695;
    always @(posedge _376) begin
        if (_374)
            _3686 <= _1527;
        else
            _3686 <= _66;
    end
    assign _3734 = _3728 + _2618;
    assign _3730 = _3728 == _1525;
    assign _3731 = ~ _3730;
    assign _3722 = ~ g_rx_push;
    assign _3719 = _1930 == _1304;
    assign _3720 = ~ _3719;
    assign _3716 = _1636 | _802;
    assign _3713 = ~ _1893;
    assign _3714 = _3712 & _3713;
    assign _3715 = _3714 & _1640;
    assign _3717 = _3715 & _3716;
    assign _3721 = _3717 & _3720;
    assign _3723 = _3721 & _3722;
    assign _3666 = _3663 ? _3665 : _762;
    assign _3708 = _3705 & _3666;
    assign _3709 = _3707 | _3708;
    assign _3724 = _3709 | _3723;
    assign _3725 = _3724 | _103;
    assign _3732 = _3725 & _3731;
    assign _3735 = _3732 ? _3734 : _3728;
    assign _3737 = _3659 ? _1527 : _3735;
    assign _67 = _3737;
    always @(posedge _376) begin
        if (_374)
            _3728 <= _1527;
        else
            _3728 <= _67;
    end
    assign _3780 = _3774 + _2618;
    assign _3776 = _3774 == _1525;
    assign _3777 = ~ _3776;
    assign _3770 = _3767 & _762;
    assign _3771 = _3769 | _3770;
    assign _3778 = _3771 & _3777;
    assign _3781 = _3778 ? _3780 : _3774;
    assign _3783 = _3659 ? _1527 : _3781;
    assign _68 = _3783;
    always @(posedge _376) begin
        if (_374)
            _3774 <= _1527;
        else
            _3774 <= _68;
    end
    assign _3793 = _3787 + _2618;
    assign _3789 = _3787 == _1525;
    assign _3790 = ~ _3789;
    assign _3791 = _3784 & _3790;
    assign _3794 = _3791 ? _3793 : _3787;
    assign _3796 = _3659 ? _1527 : _3794;
    assign _69 = _3796;
    always @(posedge _376) begin
        if (_374)
            _3787 <= _1527;
        else
            _3787 <= _69;
    end
    assign _3825 = _3819 + _2618;
    assign _3821 = _3819 == _1525;
    assign _3822 = ~ _3821;
    assign _3823 = _3816 & _3822;
    assign _3826 = _3823 ? _3825 : _3819;
    assign _3810 = _1505[5:5];
    assign _3809 = _3807 == _2437;
    assign _3811 = _3809 ? _3810 : _1296;
    assign _3812 = _3805 ? _3811 : _1296;
    assign _70 = _3812;
    always @(posedge _376) begin
        if (_374)
            _3659 <= _1296;
        else
            _3659 <= _70;
    end
    assign _3828 = _3659 ? _1527 : _3826;
    assign _71 = _3828;
    always @(posedge _376) begin
        if (_374)
            _3819 <= _1527;
        else
            _3819 <= _71;
    end
    assign _3829 = { _3819,
                     _3787,
                     _3774,
                     _3728,
                     _3686 };
    assign _72 = _3829;
    assign _7718 = _72[7:0];
    assign _7717 = _1575[3:0];
    always @* begin
        case (_7717)
        0:
            _7738 = _7718;
        1:
            _7738 = _7719;
        2:
            _7738 = _7720;
        3:
            _7738 = _7721;
        4:
            _7738 = _7722;
        5:
            _7738 = _7723;
        6:
            _7738 = _7726;
        7:
            _7738 = _7727;
        8:
            _7738 = _7730;
        9:
            _7738 = _64;
        10:
            _7738 = _7731;
        11:
            _7738 = _7732;
        12:
            _7738 = _7734;
        13:
            _7738 = _7736;
        default:
            _7738 = _1527;
        endcase
    end
    assign _7714 = { _2914,
                     _808 };
    assign _73 = _1617;
    assign _7712 = { gnd,
                     _73 };
    assign _7711 = { _1304,
                     _2844 };
    assign _7708 = _2832[4:0];
    assign _7706 = _2832[5:5];
    assign _7709 = { _7706,
                     _2759,
                     _7708 };
    assign _7705 = 8'b01000000;
    assign _7704 = 8'b00100000;
    assign _7703 = 8'b00100100;
    assign _7702 = 8'b00000010;
    assign _3883 = 1'b1;
    assign _3845 = f_act_en & _3844;
    assign _3879 = _3845 & _3878;
    assign _3884 = _3879 ? _3883 : _3882;
    assign _3886 = _3832 ? _1296 : _3884;
    assign _74 = _3886;
    always @(posedge _376) begin
        if (_374)
            _3882 <= _1296;
        else
            _3882 <= _74;
    end
    assign _75 = _3882;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7701 = { _77,
                     _76,
                     _75,
                     _2914 };
    assign _3895 = _1575[3:0];
    assign _3897 = _3895 == _2427;
    assign _3898 = _3897 ? _1505 : _2647;
    assign _3899 = _3894 ? _3898 : _2647;
    assign _78 = _3899;
    always @(posedge _376) begin
        if (_374)
            _2647 <= _1527;
        else
            _2647 <= _78;
    end
    assign _3900 = _1575[3:0];
    assign _3902 = _3900 == _2432;
    assign _3903 = _3902 ? _1505 : _2650;
    assign _3904 = _3894 ? _3903 : _2650;
    assign _79 = _3904;
    always @(posedge _376) begin
        if (_374)
            _2650 <= _1527;
        else
            _2650 <= _79;
    end
    assign _3905 = _1575[3:0];
    assign _3907 = _3905 == _2437;
    assign _3908 = _3907 ? _1505 : _2653;
    assign _3909 = _3894 ? _3908 : _2653;
    assign _80 = _3909;
    always @(posedge _376) begin
        if (_374)
            _2653 <= _1527;
        else
            _2653 <= _80;
    end
    assign _7699 = _1575[3:0];
    always @* begin
        case (_7699)
        0:
            _7715 = _2653;
        1:
            _7715 = _2650;
        2:
            _7715 = _2647;
        3:
            _7715 = _7701;
        4:
            _7715 = _7702;
        5:
            _7715 = _7703;
        6:
            _7715 = _7704;
        7:
            _7715 = _7705;
        8:
            _7715 = _7363;
        9:
            _7715 = _7371;
        10:
            _7715 = _7379;
        11:
            _7715 = _7387;
        12:
            _7715 = _7709;
        13:
            _7715 = _7711;
        14:
            _7715 = _7712;
        default:
            _7715 = _7714;
        endcase
    end
    assign _7697 = _83[15:8];
    assign _3961 = _3959 ? _3608 : _3932;
    assign _3931 = f_lane0_out ? _3626 : _3614;
    assign _3932 = _3925 ? _3931 : _3928;
    assign _3962 = _2200 ? _3961 : _3932;
    assign _3964 = _3911 ? _1304 : _3962;
    assign _3966 = _3670 ? _1304 : _3964;
    assign _81 = _3966;
    always @(posedge _376) begin
        if (_374)
            _3928 <= _1304;
        else
            _3928 <= _81;
    end
    assign _4025 = { _788,
                     _791,
                     _794,
                     _797,
                     gnd,
                     _3928 };
    assign _4018 = _4016 ? _3608 : _3989;
    assign _3988 = f_lane1_out ? _3626 : _3614;
    assign _3989 = _3982 ? _3988 : _3985;
    assign _4019 = _1833 ? _4018 : _3989;
    assign _4021 = _3968 ? _1304 : _4019;
    assign _4023 = _3712 ? _1304 : _4021;
    assign _82 = _4023;
    always @(posedge _376) begin
        if (_374)
            _3985 <= _1304;
        else
            _3985 <= _82;
    end
    assign _4024 = { _802,
                     _805,
                     _815,
                     _822,
                     gnd,
                     _3985 };
    assign _4026 = { _4024,
                     _4025 };
    assign _83 = _4026;
    assign _7696 = _83[7:0];
    assign _7695 = _4032[23:16];
    assign _7694 = _4032[15:8];
    assign _4031 = 24'b000000000000000000000000;
    assign _4043 = _86[31:8];
    assign _4039 = _1575[3:0];
    assign _4041 = _4039 == _2397;
    assign _4037 = _1489 == _1304;
    assign _4035 = _1481 & _1486;
    assign _4038 = _4035 & _4037;
    assign _4042 = _4038 & _4041;
    assign _4044 = _4042 ? _4043 : _4032;
    assign _4045 = _4034 ? _4044 : _4032;
    assign _4046 = _4029 ? _4045 : _4032;
    assign _84 = _4046;
    always @(posedge _376) begin
        if (_374)
            _4032 <= _4031;
        else
            _4032 <= _84;
    end
    assign _7693 = _4032[7:0];
    assign _4047 = 32'b00000000000000000000000000000001;
    assign _4048 = ts_reg + _4047;
    assign _85 = _4048;
    always @(posedge _376) begin
        if (_374)
            ts_reg <= _1494;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7692 = _86[7:0];
    assign _87 = _1447;
    assign _7691 = { _2759,
                     _87 };
    assign _4121 = _4117 ? _4109 : _4120;
    assign _4123 = _3832 ? _1304 : _4121;
    assign _88 = _4123;
    always @(posedge _376) begin
        if (_374)
            _4120 <= _1304;
        else
            _4120 <= _88;
    end
    assign _89 = _4120;
    assign _4116 = ~ _4115;
    assign _4106 = _4054 ? _3608 : _3614;
    assign _4103 = _4078 ? _3620 : _3626;
    assign _4107 = _4070 ? _4106 : _4103;
    assign _4099 = _4087 ? _3632 : _3638;
    assign _4100 = _4092 ? _4099 : _3644;
    assign _4108 = _4083 ? _4107 : _4100;
    assign _4091 = _4090 & _3663;
    assign _4084 = _1956 | _1553;
    assign _4085 = _4084 | _4062;
    assign _4086 = _4085 | _1607;
    assign _4087 = f_sweeping & _4086;
    assign _4092 = _4087 | _4091;
    assign _4093 = _4092 | _1623;
    assign _4079 = f_image_valid & _2553;
    assign _4080 = ~ _4079;
    assign _4081 = _2538 & _4080;
    assign _4076 = _4073[1:1];
    assign _4077 = _4076 & _2480;
    assign _4131 = _1575[5:5];
    assign _4133 = _4131 == _1296;
    assign _4135 = _4133 ? _1518 : _2759;
    assign _4128 = _1575[5:5];
    assign _4130 = _4128 == _3883;
    assign _4137 = _4130 ? _1519 : _4135;
    assign _4138 = _4126 ? _4137 : _2759;
    assign _90 = _4138;
    always @(posedge _376) begin
        if (_374)
            _4073 <= _2759;
        else
            _4073 <= _90;
    end
    assign _4074 = _4073[0:0];
    assign _4075 = _4074 & _2454;
    assign _4078 = _4075 | _4077;
    assign _4082 = _4078 | _4081;
    assign _91 = _1443;
    always @(posedge _376) begin
        if (_374)
            _1511 <= _1296;
        else
            _1511 <= _91;
    end
    assign _4067 = _1443 | _1511;
    assign _4066 = _1553 & _1555;
    assign _4068 = _4066 & _4067;
    assign _4064 = ~ _1555;
    assign _4061 = _1489 == _3614;
    assign _4056 = _1473 == _1304;
    assign _4057 = _4029 & _4056;
    assign _4058 = _4057 & _1481;
    assign _4059 = _4058 & _1486;
    assign _4062 = _4059 & _4061;
    assign _1577 = 2'b11;
    assign _1576 = _1575[1:0];
    assign _1578 = _1576 == _1577;
    assign _4141 = _1578 ? _3883 : _1296;
    assign _1491 = _1489 == _3614;
    assign _1492 = _1488 & _1491;
    assign _4142 = _1492 ? _4141 : _1296;
    assign _92 = _4142;
    always @(posedge _376) begin
        if (_374)
            _1553 <= _1296;
        else
            _1553 <= _92;
    end
    assign _4063 = _1553 | _4062;
    assign _4065 = _4063 & _4064;
    assign _4069 = _4065 | _4068;
    assign _4053 = ~ _1555;
    assign _4052 = _1956 | _4051;
    assign _4054 = _4052 & _4053;
    assign _4070 = _4054 | _4069;
    assign _4083 = _4070 | _4082;
    assign _4094 = _4083 | _4093;
    assign _4109 = _4094 ? _4108 : _1304;
    assign _4111 = _4109 == _1304;
    assign _4112 = ~ _4111;
    assign _4117 = _4112 & _4116;
    assign _4149 = _4117 ? _3883 : _4115;
    assign _4145 = _1505[3:3];
    assign _4144 = _3807 == _2437;
    assign _4146 = _4144 ? _4145 : _1296;
    assign _4147 = _3805 ? _4146 : _1296;
    assign _93 = _4147;
    always @(posedge _376) begin
        if (_374)
            _3832 <= _1296;
        else
            _3832 <= _93;
    end
    assign _4151 = _3832 ? _1296 : _4149;
    assign _94 = _4151;
    always @(posedge _376) begin
        if (_374)
            _4115 <= _1296;
        else
            _4115 <= _94;
    end
    assign _95 = _4115;
    assign _96 = f_tx_empty;
    assign _97 = _1448;
    always @(posedge _376) begin
        if (_374)
            _1451 <= _1527;
        else
            _1451 <= _97;
    end
    assign _1448 = { _1447,
                     f_winner };
    assign _3814 = _1448 == _1451;
    assign _3815 = ~ _3814;
    assign _4152 = ~ _1443;
    assign _4153 = _1440 & _4152;
    assign _98 = _4153;
    always @(posedge _376) begin
        if (_374)
            _1443 <= _1296;
        else
            _1443 <= _98;
    end
    assign _1439 = _1438[2:2];
    assign _1440 = _1435 & _1439;
    assign _3813 = _1440 & _1443;
    assign _3816 = _3813 & _3815;
    assign _4155 = _3816 ? _3883 : _2822;
    assign _4157 = _2554 ? _1296 : _4155;
    assign _99 = _4157;
    always @(posedge _376) begin
        if (_374)
            _2822 <= _1296;
        else
            _2822 <= _99;
    end
    assign _100 = _2822;
    assign _3784 = _194 & _3106;
    assign _4162 = _3784 ? _3883 : _4160;
    assign _4164 = _2554 ? _1296 : _4162;
    assign _101 = _4164;
    always @(posedge _376) begin
        if (_374)
            _4160 <= _1296;
        else
            _4160 <= _101;
    end
    assign _102 = _4160;
    assign _4165 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4165;
    assign _103 = f_pkt_drop1;
    assign _4167 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4167;
    assign _104 = f_pkt_drop0;
    assign _4174 = _104 | _103;
    assign _4172 = _316 & _3665;
    assign _3768 = ~ _3767;
    assign _3761 = f_eng_wait & f_eng_push;
    assign _3769 = _3761 & _3768;
    assign _3706 = ~ _3705;
    assign _3702 = _3698 & _3701;
    assign _3707 = _3702 & _3706;
    assign _4169 = _3707 | _3769;
    assign _105 = _4169;
    assign _4170 = f_rx_push & _762;
    assign _4171 = _4170 | _105;
    assign _4173 = _4171 | _4172;
    assign _4175 = _4173 | _4174;
    assign _4177 = _4175 ? _3883 : _2819;
    assign _4179 = _2554 ? _1296 : _4177;
    assign _106 = _4179;
    always @(posedge _376) begin
        if (_374)
            _2819 <= _1296;
        else
            _2819 <= _106;
    end
    assign _107 = _2819;
    assign _7689 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4181 = _3807 == _2417;
    assign _4182 = _4181 ? _1505 : _2644;
    assign _4183 = _3805 ? _4182 : _2644;
    assign _108 = _4183;
    always @(posedge _376) begin
        if (_374)
            _2644 <= _1527;
        else
            _2644 <= _108;
    end
    assign _7688 = { _2759,
                     _2550 };
    assign _7686 = { _2759,
                     _2545 };
    assign _109 = f_in_fetch;
    assign _110 = _3665;
    assign _111 = _2851;
    assign _7683 = ~ _111;
    assign _112 = _2906;
    assign _7682 = ~ _112;
    assign _2783 = _487[60:60];
    assign _2784 = f_in_eval & _2783;
    assign _113 = _2784;
    assign _4192 = _487[61:61];
    assign _4193 = f_entry_now & _4192;
    assign _4195 = _4193 ? _3883 : _2857;
    assign _4186 = _1505[2:2];
    assign _4185 = _3807 == _2437;
    assign _4187 = _4185 ? _4186 : _1296;
    assign _4188 = _3805 ? _4187 : _1296;
    assign _114 = _4188;
    always @(posedge _376) begin
        if (_374)
            _4191 <= _1296;
        else
            _4191 <= _114;
    end
    assign _4197 = _4191 ? _1296 : _4195;
    assign _4199 = _2554 ? _1296 : _4197;
    assign _115 = _4199;
    always @(posedge _376) begin
        if (_374)
            _2857 <= _1296;
        else
            _2857 <= _115;
    end
    assign _4216 = _117 + _2432;
    assign _4214 = _117 - _2432;
    assign _4217 = _3108 ? _4216 : _4214;
    assign _3592 = ~ _2851;
    assign _4205 = _1575[2:0];
    assign _4207 = _4205 == _3632;
    assign _4203 = _1489 == _3620;
    assign _4204 = _4201 & _4203;
    assign _4208 = _4204 & _4207;
    assign _4211 = _4208 ? _3883 : _1296;
    assign _116 = _4211;
    always @(posedge _376) begin
        if (_374)
            _3591 <= _1296;
        else
            _3591 <= _116;
    end
    assign _3593 = _3591 & _3592;
    assign _3106 = _117 == _2397;
    assign _3107 = ~ _3106;
    assign _3108 = _194 & _3107;
    assign _4212 = _3108 ^ _3593;
    assign _4218 = _4212 ? _4217 : _117;
    always @(posedge _376) begin
        if (_374)
            _4221 <= _2437;
        else
            _4221 <= _4218;
    end
    assign _117 = _4221;
    assign _2851 = _117 == _2437;
    assign _2852 = ~ _2851;
    assign _4225 = _1505[4:0];
    assign _4222 = _1575[3:0];
    assign _4224 = _4222 == _2372;
    assign _4226 = _4224 ? _4225 : _2844;
    assign _4227 = _3894 ? _4226 : _2844;
    assign _118 = _4227;
    always @(posedge _376) begin
        if (_374)
            _2844 <= _2914;
        else
            _2844 <= _118;
    end
    assign _2845 = { gnd,
                     _2844 };
    assign _2846 = _2845 < _317;
    assign _2847 = ~ _2846;
    assign _2841 = _2832[5:5];
    assign _2848 = _2841 & _2847;
    assign _2831 = 6'b000000;
    assign _4232 = _1505[4:0];
    assign _4231 = _1505[7:7];
    assign _4233 = { _4231,
                     _4232 };
    assign _4228 = _1575[3:0];
    assign _4230 = _4228 == _2377;
    assign _4234 = _4230 ? _4233 : _2832;
    assign _4235 = _3894 ? _4234 : _2832;
    assign _119 = _4235;
    always @(posedge _376) begin
        if (_374)
            _2832 <= _2831;
        else
            _2832 <= _119;
    end
    assign _2833 = _2832[4:0];
    assign _2835 = _2833 == _2914;
    assign _2837 = _2835 ? _2920 : _2833;
    assign _2838 = { gnd,
                     _2837 };
    assign _2839 = f_rx_rc < _2838;
    assign _2840 = ~ _2839;
    assign _2849 = _2840 | _2848;
    assign _2853 = _2849 | _2852;
    assign _2854 = _2853 | _2788;
    assign _2858 = _2854 | _2857;
    assign _120 = _2858;
    assign _4240 = f_policy == _1577;
    assign _4242 = _4240 ? _3883 : _2788;
    assign _4238 = f_policy == _2759;
    assign _4244 = _4238 ? _3883 : _4242;
    assign _4245 = f_viol_now ? _4244 : _2788;
    assign _4246 = _1435 ? _2788 : _4245;
    assign _4236 = _383 == _1519;
    assign _4247 = _4236 ? _4246 : _2788;
    assign _4249 = _2554 ? _1296 : _4247;
    assign _121 = _4249;
    always @(posedge _376) begin
        if (_374)
            _2788 <= _1296;
        else
            _2788 <= _121;
    end
    assign _122 = _2788;
    assign _7612 = f_entry_now ? _1519 : _383;
    assign _7608 = _4265 ? _1518 : _383;
    assign _7599 = f_policy == _1577;
    assign _7601 = _7599 ? _2759 : _383;
    assign _7598 = f_policy == _1519;
    assign _7603 = _7598 ? _1518 : _7601;
    assign _7597 = f_policy == _2759;
    assign _7605 = _7597 ? _2759 : _7603;
    assign _7606 = f_viol_now ? _7605 : _383;
    assign _1430 = f_chgmask3 & f_multi_eff;
    assign _1432 = _1430 == _1527;
    assign _1423 = _1378 == _1293;
    assign _1418 = 16'b0000000000000000;
    assign _1419 = _1378 == _1418;
    assign _1420 = _1419 & _1400;
    assign _1417 = _1344 == _1374;
    assign _1421 = _1417 | _1420;
    assign _1424 = _1343 ? _1423 : _1421;
    assign _1414 = _857[3:0];
    assign _1416 = _1414 == _2437;
    assign _1425 = _1416 | _1424;
    assign _1412 = _1378 == _1293;
    assign _1408 = _1378 == _1418;
    assign _1409 = _1408 & _1400;
    assign _1406 = _1344 == _1374;
    assign _1410 = _1406 | _1409;
    assign _1413 = _1343 ? _1412 : _1410;
    assign _1404 = _1360 == _1293;
    assign _1399 = { _1311,
                     f_adjage3 };
    assign _1400 = _1341 < _1399;
    assign _1397 = _1360 == _1418;
    assign _1401 = _1397 & _1400;
    assign _1395 = _1344 == _1357;
    assign _1402 = _1395 | _1401;
    assign _1405 = _1343 ? _1404 : _1402;
    assign _1394 = _899[104:103];
    always @* begin
        case (_1394)
        0:
            _1426 = vdd;
        1:
            _1426 = _1405;
        2:
            _1426 = _1413;
        default:
            _1426 = _1425;
        endcase
    end
    assign _1393 = ~ _830;
    assign _1427 = _1393 | _1426;
    assign _1386 = _899[62:62];
    assign _1385 = _1383 == _2437;
    assign _1387 = _1385 & _1386;
    assign _1388 = _1387 & f_tx_last;
    assign _1389 = ~ _1388;
    assign _1383 = _899[61:58];
    always @* begin
        case (_1383)
        0:
            _1390 = _1389;
        1:
            _1390 = _750;
        2:
            _1390 = _754;
        3:
            _1390 = _758;
        4:
            _1390 = f_tx_empty;
        5:
            _1390 = _762;
        6:
            _1390 = f_flag6;
        7:
            _1390 = _783;
        8:
            _1390 = _788;
        9:
            _1390 = _791;
        10:
            _1390 = _794;
        11:
            _1390 = _797;
        12:
            _1390 = _802;
        13:
            _1390 = _805;
        14:
            _1390 = _819;
        default:
            _1390 = _822;
        endcase
    end
    assign _1391 = _1390 ^ _1386;
    assign _1378 = _899[57:42];
    assign _1380 = _1378 == _1293;
    assign _1373 = 17'b00000000000000000;
    assign _1368 = _349[73:58];
    assign _1367 = _388[73:58];
    assign _1365 = f_beat == _3626;
    assign _1366 = f_in_fetch & _1365;
    assign _1369 = _1366 ? _1368 : _1367;
    assign _1370 = { gnd,
                     _1369 };
    assign _1371 = _1370 + _1353;
    always @(posedge _376) begin
        if (_374)
            _1374 <= _1373;
        else
            _1374 <= _1371;
    end
    assign _1375 = _1374 < _1344;
    assign _1376 = ~ _1375;
    assign _1360 = _899[41:26];
    assign _1362 = _1360 == _1418;
    assign _1352 = 14'b00000000000000;
    assign _1353 = { _1352,
                     _1280 };
    assign _1349 = _349[57:42];
    assign _1348 = _388[57:42];
    assign _1346 = f_beat == _3626;
    assign _1347 = f_in_fetch & _1346;
    assign _1350 = _1347 ? _1349 : _1348;
    assign _1351 = { gnd,
                     _1350 };
    assign _1354 = _1351 + _1353;
    always @(posedge _376) begin
        if (_374)
            _1357 <= _1373;
        else
            _1357 <= _1354;
    end
    assign _1344 = { gnd,
                     _1341 };
    assign _1358 = _1344 < _1357;
    assign _1359 = ~ _1358;
    assign _1363 = _1359 | _1362;
    assign _1377 = _1363 & _1376;
    assign _1286 = _899[25:24];
    always @* begin
        case (_1286)
        0:
            _1341 = f_clk0;
        1:
            _1341 = _442;
        2:
            _1341 = _445;
        default:
            _1341 = _445;
        endcase
    end
    assign _1343 = _1341 == _1293;
    assign _1381 = _1343 ? _1380 : _1377;
    assign _1335 = f_changed_all & f_chgmask3;
    assign _1337 = _1335 == _1527;
    assign _1338 = ~ _1337;
    assign _1334 = f_chgmask3 == _1527;
    assign _1339 = _1334 | _1338;
    assign _1328 = _899[7:0];
    assign _1326 = _899[15:8];
    assign _1327 = f_pins_s ^ _1326;
    assign _1329 = _1327 & _1328;
    assign _1331 = _1329 == _1527;
    assign _1332 = f_valid3 & _1331;
    assign _1340 = _1332 & _1339;
    assign _1382 = _1340 & _1381;
    assign _1392 = _1382 & _1391;
    assign _1428 = _1392 & _1427;
    assign _1429 = f_in_eval & _1428;
    assign _1433 = _1429 & _1432;
    assign f_fire3 = _1433 & _914;
    assign _879 = f_chgmask0 & f_multi_eff;
    assign _881 = _879 == _1527;
    assign _867 = _731 == _1293;
    assign _863 = _731 == _1418;
    assign _864 = _863 & _841;
    assign _861 = _450 == _727;
    assign _865 = _861 | _864;
    assign _868 = _448 ? _867 : _865;
    assign _858 = _857[3:0];
    assign _860 = _858 == _2437;
    assign _869 = _860 | _868;
    assign _853 = _731 == _1293;
    assign _849 = _731 == _1418;
    assign _850 = _849 & _841;
    assign _847 = _450 == _727;
    assign _851 = _847 | _850;
    assign _854 = _448 ? _853 : _851;
    assign _845 = _713 == _1293;
    assign _840 = { _1311,
                    f_adjage0 };
    assign _841 = _446 < _840;
    assign _835 = _713 == _1418;
    assign _842 = _835 & _841;
    assign _833 = _450 == _710;
    assign _843 = _833 | _842;
    assign _846 = _448 ? _845 : _843;
    assign _832 = _399[104:103];
    always @* begin
        case (_832)
        0:
            _870 = vdd;
        1:
            _870 = _846;
        2:
            _870 = _854;
        default:
            _870 = _869;
        endcase
    end
    assign _831 = ~ _830;
    assign _871 = _831 | _870;
    assign _739 = _399[62:62];
    assign _738 = _736 == _2437;
    assign _740 = _738 & _739;
    assign _744 = _740 & f_tx_last;
    assign _745 = ~ _744;
    assign _736 = _399[61:58];
    always @* begin
        case (_736)
        0:
            _823 = _745;
        1:
            _823 = _750;
        2:
            _823 = _754;
        3:
            _823 = _758;
        4:
            _823 = f_tx_empty;
        5:
            _823 = _762;
        6:
            _823 = f_flag6;
        7:
            _823 = _783;
        8:
            _823 = _788;
        9:
            _823 = _791;
        10:
            _823 = _794;
        11:
            _823 = _797;
        12:
            _823 = _802;
        13:
            _823 = _805;
        14:
            _823 = _819;
        default:
            _823 = _822;
        endcase
    end
    assign _824 = _823 ^ _739;
    assign _731 = _399[57:42];
    assign _733 = _731 == _1293;
    assign _721 = _349[121:106];
    assign _720 = _397[121:106];
    assign _718 = f_beat == _3608;
    assign _719 = f_in_fetch & _718;
    assign _722 = _719 ? _721 : _720;
    assign _723 = { gnd,
                    _722 };
    assign _724 = _723 + _706;
    always @(posedge _376) begin
        if (_374)
            _727 <= _1373;
        else
            _727 <= _724;
    end
    assign _728 = _727 < _450;
    assign _729 = ~ _728;
    assign _713 = _399[41:26];
    assign _715 = _713 == _1418;
    assign _706 = { _1352,
                    _705 };
    assign _460 = _349[105:90];
    assign _459 = _397[105:90];
    assign _457 = f_beat == _3608;
    assign _458 = f_in_fetch & _457;
    assign _461 = _458 ? _460 : _459;
    assign _462 = { gnd,
                    _461 };
    assign _707 = _462 + _706;
    always @(posedge _376) begin
        if (_374)
            _710 <= _1373;
        else
            _710 <= _707;
    end
    assign _450 = { gnd,
                    _446 };
    assign _711 = _450 < _710;
    assign _712 = ~ _711;
    assign _716 = _712 | _715;
    assign _730 = _716 & _729;
    assign _436 = _399[25:24];
    always @* begin
        case (_436)
        0:
            _446 = f_clk0;
        1:
            _446 = _442;
        2:
            _446 = _445;
        default:
            _446 = _445;
        endcase
    end
    assign _448 = _446 == _1293;
    assign _734 = _448 ? _733 : _730;
    assign _430 = f_changed_all & f_chgmask0;
    assign _432 = _430 == _1527;
    assign _433 = ~ _432;
    assign _416 = f_chgmask0 == _1527;
    assign _434 = _416 | _433;
    assign _409 = _399[7:0];
    assign _407 = _399[15:8];
    assign _408 = f_pins_s ^ _407;
    assign _410 = _408 & _409;
    assign _412 = _410 == _1527;
    assign _7337 = f_beat + _3608;
    assign _4266 = _4265 ? _4263 : _1447;
    assign _4253 = _2554 ? _2550 : _4252;
    assign _123 = _4253;
    always @(posedge _376) begin
        if (_374)
            _4252 <= _2831;
        else
            _4252 <= _123;
    end
    assign _4256 = f_policy == _1519;
    assign _4257 = _4256 ? _4252 : _1447;
    assign _4258 = f_viol_now ? _4257 : _1447;
    assign _4267 = _1435 ? _4266 : _4258;
    assign _4254 = _383 == _1519;
    assign _4268 = _4254 ? _4267 : _1447;
    assign _4269 = _2554 ? _2545 : _4268;
    assign _124 = _4269;
    always @(posedge _376) begin
        if (_374)
            _1447 <= _2831;
        else
            _1447 <= _124;
    end
    assign _4262 = _899[110:105];
    assign _4261 = _893[110:105];
    assign _4260 = _887[110:105];
    assign _4259 = _399[110:105];
    always @* begin
        case (f_winner)
        0:
            _4263 = _4259;
        1:
            _4263 = _4260;
        2:
            _4263 = _4261;
        default:
            _4263 = _4262;
        endcase
    end
    assign _4264 = _4263 == _1447;
    assign _4265 = ~ _4264;
    assign _7333 = _4265 ? _1304 : f_beat;
    assign _7328 = f_policy == _1519;
    assign _7330 = _7328 ? _1304 : f_beat;
    assign _2806 = f_changed_all & f_watch;
    assign _2808 = _2806 == _1527;
    assign _2809 = ~ _2808;
    assign _2804 = ~ _1435;
    assign _2805 = f_in_eval & _2804;
    assign f_unexp_now = _2805 & _2809;
    assign _4273 = ~ f_amb_now;
    assign _4274 = _2803 & _4273;
    assign _4276 = _4274 ? _3883 : _4272;
    assign _4277 = _1435 ? _4272 : _4276;
    assign _4272 = f_act_en ? _1296 : _2801;
    assign _4270 = _383 == _1519;
    assign _4278 = _4270 ? _4277 : _4272;
    assign _125 = _4278;
    always @(posedge _376) begin
        if (_374)
            _2801 <= _1296;
        else
            _2801 <= _125;
    end
    assign _2802 = ~ _2801;
    assign _7322 = { _1311,
                     _7197 };
    assign _7318 = 16'b0000000000000001;
    assign _7319 = f_clk0 + _7318;
    assign _7315 = f_clk0 == _1293;
    assign _7316 = ~ _7315;
    assign _7317 = f_tick & _7316;
    assign _7320 = _7317 ? _7319 : f_clk0;
    assign _7183 = _487[26:24];
    assign _7181 = _899[93:91];
    assign _7180 = _893[93:91];
    assign _7179 = _887[93:91];
    assign _7178 = _399[93:91];
    assign _1225 = f_chgmask2 & f_multi_eff;
    assign _1227 = _1225 == _1527;
    assign _1218 = _1170 == _1293;
    assign _1214 = _1170 == _1418;
    assign _1215 = _1214 & _1195;
    assign _1212 = _1092 == _1166;
    assign _1216 = _1212 | _1215;
    assign _1219 = _1091 ? _1218 : _1216;
    assign _1209 = _857[3:0];
    assign _1211 = _1209 == _2437;
    assign _1220 = _1211 | _1219;
    assign _1207 = _1170 == _1293;
    assign _1203 = _1170 == _1418;
    assign _1204 = _1203 & _1195;
    assign _1201 = _1092 == _1166;
    assign _1205 = _1201 | _1204;
    assign _1208 = _1091 ? _1207 : _1205;
    assign _1199 = _1152 == _1293;
    assign _1194 = { _1311,
                     f_adjage2 };
    assign _1195 = _1089 < _1194;
    assign _1189 = _1152 == _1418;
    assign _1196 = _1189 & _1195;
    assign _1187 = _1092 == _1149;
    assign _1197 = _1187 | _1196;
    assign _1200 = _1091 ? _1199 : _1197;
    assign _1186 = _893[104:103];
    always @* begin
        case (_1186)
        0:
            _1221 = vdd;
        1:
            _1221 = _1200;
        2:
            _1221 = _1208;
        default:
            _1221 = _1220;
        endcase
    end
    assign _1185 = ~ _830;
    assign _1222 = _1185 | _1221;
    assign _1178 = _893[62:62];
    assign _1177 = _1175 == _2437;
    assign _1179 = _1177 & _1178;
    assign _1180 = _1179 & f_tx_last;
    assign _1181 = ~ _1180;
    assign _1175 = _893[61:58];
    always @* begin
        case (_1175)
        0:
            _1182 = _1181;
        1:
            _1182 = _750;
        2:
            _1182 = _754;
        3:
            _1182 = _758;
        4:
            _1182 = f_tx_empty;
        5:
            _1182 = _762;
        6:
            _1182 = f_flag6;
        7:
            _1182 = _783;
        8:
            _1182 = _788;
        9:
            _1182 = _791;
        10:
            _1182 = _794;
        11:
            _1182 = _797;
        12:
            _1182 = _802;
        13:
            _1182 = _805;
        14:
            _1182 = _819;
        default:
            _1182 = _822;
        endcase
    end
    assign _1183 = _1182 ^ _1178;
    assign _1170 = _893[57:42];
    assign _1172 = _1170 == _1293;
    assign _1160 = _349[89:74];
    assign _1159 = _391[89:74];
    assign _1157 = f_beat == _3620;
    assign _1158 = f_in_fetch & _1157;
    assign _1161 = _1158 ? _1160 : _1159;
    assign _1162 = { gnd,
                     _1161 };
    assign _1163 = _1162 + _1145;
    always @(posedge _376) begin
        if (_374)
            _1166 <= _1373;
        else
            _1166 <= _1163;
    end
    assign _1167 = _1166 < _1092;
    assign _1168 = ~ _1167;
    assign _1152 = _893[41:26];
    assign _1154 = _1152 == _1418;
    assign _1145 = { _1352,
                     _1144 };
    assign _1097 = _349[73:58];
    assign _1096 = _391[73:58];
    assign _1094 = f_beat == _3620;
    assign _1095 = f_in_fetch & _1094;
    assign _1098 = _1095 ? _1097 : _1096;
    assign _1099 = { gnd,
                     _1098 };
    assign _1146 = _1099 + _1145;
    always @(posedge _376) begin
        if (_374)
            _1149 <= _1373;
        else
            _1149 <= _1146;
    end
    assign _1092 = { gnd,
                     _1089 };
    assign _1150 = _1092 < _1149;
    assign _1151 = ~ _1150;
    assign _1155 = _1151 | _1154;
    assign _1169 = _1155 & _1168;
    assign _1088 = _893[25:24];
    always @* begin
        case (_1088)
        0:
            _1089 = f_clk0;
        1:
            _1089 = _442;
        2:
            _1089 = _445;
        default:
            _1089 = _445;
        endcase
    end
    assign _1091 = _1089 == _1293;
    assign _1173 = _1091 ? _1172 : _1169;
    assign _1082 = f_changed_all & f_chgmask2;
    assign _1084 = _1082 == _1527;
    assign _1085 = ~ _1084;
    assign _1081 = f_chgmask2 == _1527;
    assign _1086 = _1081 | _1085;
    assign _1075 = _893[7:0];
    assign _1073 = _893[15:8];
    assign _1074 = f_pins_s ^ _1073;
    assign _1076 = _1074 & _1075;
    assign _1078 = _1076 == _1527;
    assign _1079 = f_valid2 & _1078;
    assign _1087 = _1079 & _1086;
    assign _1174 = _1087 & _1173;
    assign _1184 = _1174 & _1183;
    assign _1223 = _1184 & _1222;
    assign _1224 = f_in_eval & _1223;
    assign _1228 = _1224 & _1227;
    assign f_fire2 = _1228 & _914;
    assign _1232 = f_fire2 ? _1519 : _1577;
    assign f_policy = _487[59:58];
    assign _913 = f_policy == _1518;
    assign f_valid3 = _899[111:111];
    assign _903 = f_valid3 ? f_chgmask3 : _1527;
    assign f_valid2 = _893[111:111];
    assign _897 = f_valid2 ? f_chgmask2 : _1527;
    assign _891 = f_valid1 ? f_chgmask1 : _1527;
    assign _885 = f_valid0 ? f_chgmask0 : _1527;
    assign _886 = f_watch | _885;
    assign _892 = _886 | _891;
    assign _898 = _892 | _897;
    assign f_relevant = _898 | _903;
    assign _905 = f_multi_eff & f_relevant;
    assign _907 = _905 == _1527;
    assign _908 = ~ _907;
    assign f_amb_now = f_in_eval & _908;
    assign _910 = ~ f_amb_now;
    assign _914 = _910 | _913;
    assign _877 = f_changed & f_chg_now;
    assign _4283 = f_changed & f_chg_now;
    assign _4284 = _876 | _4283;
    assign _4280 = _383 == _1519;
    assign _4282 = _4280 ? _1527 : _876;
    assign _4279 = _383 == _1518;
    assign _4285 = _4279 ? _4284 : _4282;
    assign _4287 = _2554 ? _1527 : _4285;
    assign _126 = _4287;
    always @(posedge _376) begin
        if (_374)
            _876 <= _1527;
        else
            _876 <= _126;
    end
    assign f_multi_eff = _876 | _877;
    assign _1068 = f_chgmask1 & f_multi_eff;
    assign _1070 = _1068 == _1527;
    assign _1061 = _1013 == _1293;
    assign _1057 = _1013 == _1418;
    assign _1058 = _1057 & _1038;
    assign _1055 = _935 == _1009;
    assign _1059 = _1055 | _1058;
    assign _1062 = _934 ? _1061 : _1059;
    assign _856 = 16'b1010110011100001;
    assign _4292 = _857[10:10];
    assign _4291 = _857[12:12];
    assign _4293 = _4291 ^ _4292;
    assign _4290 = _857[13:13];
    assign _4294 = _4290 ^ _4293;
    assign _4289 = _857[15:15];
    assign _4295 = _4289 ^ _4294;
    assign _4288 = _857[14:0];
    assign _4296 = { _4288,
                     _4295 };
    assign _127 = _4296;
    always @(posedge _376) begin
        if (_374)
            _857 <= _856;
        else
            _857 <= _127;
    end
    assign _1052 = _857[3:0];
    assign _1054 = _1052 == _2437;
    assign _1063 = _1054 | _1062;
    assign _1050 = _1013 == _1293;
    assign _1046 = _1013 == _1418;
    assign _1047 = _1046 & _1038;
    assign _1044 = _935 == _1009;
    assign _1048 = _1044 | _1047;
    assign _1051 = _934 ? _1050 : _1048;
    assign _1042 = _995 == _1293;
    assign _1037 = { _1311,
                     f_adjage1 };
    assign _1038 = _932 < _1037;
    assign _1032 = _995 == _1418;
    assign _1039 = _1032 & _1038;
    assign _1030 = _935 == _992;
    assign _1040 = _1030 | _1039;
    assign _1043 = _934 ? _1042 : _1040;
    assign _1029 = _887[104:103];
    always @* begin
        case (_1029)
        0:
            _1064 = vdd;
        1:
            _1064 = _1043;
        2:
            _1064 = _1051;
        default:
            _1064 = _1063;
        endcase
    end
    assign _4297 = _1438[1:0];
    assign _4298 = _2554 ? _4297 : _828;
    assign _128 = _4298;
    always @(posedge _376) begin
        if (_374)
            _828 <= _2759;
        else
            _828 <= _128;
    end
    assign _830 = _828 == _1519;
    assign _1028 = ~ _830;
    assign _1065 = _1028 | _1064;
    assign _4302 = _4016 ? _3883 : _4300;
    assign _4300 = _3982 ? _3883 : _822;
    assign _4303 = _1833 ? _4302 : _4300;
    assign _4305 = _3968 ? _1296 : _4303;
    assign _4307 = _3712 ? _1296 : _4305;
    assign _129 = _4307;
    always @(posedge _376) begin
        if (_374)
            _822 <= _1296;
        else
            _822 <= _129;
    end
    assign _4811 = _4326[7:0];
    assign _4812 = _4811 == _4610;
    assign _4777 = _4326[7:0];
    assign _4778 = _4777 + _4610;
    assign _4779 = { _1527,
                     _4778 };
    assign _4773 = 16'b1010000000000001;
    assign _4771 = _4765[15:1];
    assign _4772 = { _1296,
                     _4771 };
    assign _4774 = _4772 ^ _4773;
    assign _4768 = _4765[15:1];
    assign _4769 = { _1296,
                     _4768 };
    assign _4761 = _4755[15:1];
    assign _4762 = { _1296,
                     _4761 };
    assign _4764 = _4762 ^ _4773;
    assign _4758 = _4755[15:1];
    assign _4759 = { _1296,
                     _4758 };
    assign _4751 = _4745[15:1];
    assign _4752 = { _1296,
                     _4751 };
    assign _4754 = _4752 ^ _4773;
    assign _4748 = _4745[15:1];
    assign _4749 = { _1296,
                     _4748 };
    assign _4741 = _4735[15:1];
    assign _4742 = { _1296,
                     _4741 };
    assign _4744 = _4742 ^ _4773;
    assign _4738 = _4735[15:1];
    assign _4739 = { _1296,
                     _4738 };
    assign _4731 = _4725[15:1];
    assign _4732 = { _1296,
                     _4731 };
    assign _4734 = _4732 ^ _4773;
    assign _4728 = _4725[15:1];
    assign _4729 = { _1296,
                     _4728 };
    assign _4721 = _4715[15:1];
    assign _4722 = { _1296,
                     _4721 };
    assign _4724 = _4722 ^ _4773;
    assign _4718 = _4715[15:1];
    assign _4719 = { _1296,
                     _4718 };
    assign _4711 = _4705[15:1];
    assign _4712 = { _1296,
                     _4711 };
    assign _4714 = _4712 ^ _4773;
    assign _4708 = _4705[15:1];
    assign _4709 = { _1296,
                     _4708 };
    assign _4701 = _4695[15:1];
    assign _4702 = { _1296,
                     _4701 };
    assign _4704 = _4702 ^ _4773;
    assign _4698 = _4695[15:1];
    assign _4699 = { _1296,
                     _4698 };
    assign _4694 = { _1527,
                     _4610 };
    assign _4695 = _4326 ^ _4694;
    assign _4696 = _4695[0:0];
    assign _4705 = _4696 ? _4704 : _4699;
    assign _4706 = _4705[0:0];
    assign _4715 = _4706 ? _4714 : _4709;
    assign _4716 = _4715[0:0];
    assign _4725 = _4716 ? _4724 : _4719;
    assign _4726 = _4725[0:0];
    assign _4735 = _4726 ? _4734 : _4729;
    assign _4736 = _4735[0:0];
    assign _4745 = _4736 ? _4744 : _4739;
    assign _4746 = _4745[0:0];
    assign _4755 = _4746 ? _4754 : _4749;
    assign _4756 = _4755[0:0];
    assign _4765 = _4756 ? _4764 : _4759;
    assign _4766 = _4765[0:0];
    assign _4775 = _4766 ? _4774 : _4769;
    assign _4689 = 8'b00000111;
    assign _4686 = _4681[6:0];
    assign _4688 = { _4686,
                     _1296 };
    assign _4690 = _4688 ^ _4689;
    assign _4683 = _4681[6:0];
    assign _4685 = { _4683,
                     _1296 };
    assign _4676 = _4671[6:0];
    assign _4678 = { _4676,
                     _1296 };
    assign _4680 = _4678 ^ _4689;
    assign _4673 = _4671[6:0];
    assign _4675 = { _4673,
                     _1296 };
    assign _4666 = _4661[6:0];
    assign _4668 = { _4666,
                     _1296 };
    assign _4670 = _4668 ^ _4689;
    assign _4663 = _4661[6:0];
    assign _4665 = { _4663,
                     _1296 };
    assign _4656 = _4651[6:0];
    assign _4658 = { _4656,
                     _1296 };
    assign _4660 = _4658 ^ _4689;
    assign _4653 = _4651[6:0];
    assign _4655 = { _4653,
                     _1296 };
    assign _4646 = _4641[6:0];
    assign _4648 = { _4646,
                     _1296 };
    assign _4650 = _4648 ^ _4689;
    assign _4643 = _4641[6:0];
    assign _4645 = { _4643,
                     _1296 };
    assign _4636 = _4631[6:0];
    assign _4638 = { _4636,
                     _1296 };
    assign _4640 = _4638 ^ _4689;
    assign _4633 = _4631[6:0];
    assign _4635 = { _4633,
                     _1296 };
    assign _4626 = _4621[6:0];
    assign _4628 = { _4626,
                     _1296 };
    assign _4630 = _4628 ^ _4689;
    assign _4623 = _4621[6:0];
    assign _4625 = { _4623,
                     _1296 };
    assign _4616 = _4611[6:0];
    assign _4618 = { _4616,
                     _1296 };
    assign _4620 = _4618 ^ _4689;
    assign _4613 = _4611[6:0];
    assign _4615 = { _4613,
                     _1296 };
    always @(posedge _376) begin
        if (_374)
            _4609 <= _1527;
        else
            _4609 <= _4606;
    end
    assign _4329 = _808[2:2];
    assign _4610 = _4329 ? _4609 : f_eng_d;
    assign _4328 = _4326[7:0];
    assign _4611 = _4328 ^ _4610;
    assign _4612 = _4611[7:7];
    assign _4621 = _4612 ? _4620 : _4615;
    assign _4622 = _4621[7:7];
    assign _4631 = _4622 ? _4630 : _4625;
    assign _4632 = _4631[7:7];
    assign _4641 = _4632 ? _4640 : _4635;
    assign _4642 = _4641[7:7];
    assign _4651 = _4642 ? _4650 : _4645;
    assign _4652 = _4651[7:7];
    assign _4661 = _4652 ? _4660 : _4655;
    assign _4662 = _4661[7:7];
    assign _4671 = _4662 ? _4670 : _4665;
    assign _4672 = _4671[7:7];
    assign _4681 = _4672 ? _4680 : _4675;
    assign _4682 = _4681[7:7];
    assign _4691 = _4682 ? _4690 : _4685;
    assign _4692 = { _1527,
                     _4691 };
    assign _4322 = _4308 == _1519;
    assign _4325 = _4322 ? _1293 : _1418;
    assign _4783 = _4308 == _2759;
    assign _4785 = _4783 ? _1418 : _4325;
    assign _4781 = _4317 ? _4780 : _3655;
    assign _4786 = _4311 ? _4785 : _4781;
    assign _130 = _4786;
    always @(posedge _376) begin
        if (_374)
            _3655 <= _1418;
        else
            _3655 <= _130;
    end
    assign _4802 = _4317 ? _1296 : _4320;
    assign _4798 = f_w_rx_pin[2:2];
    assign _4796 = f_w_rx_op == _2759;
    assign _4797 = _1435 & _4796;
    assign _4799 = _4797 & _4798;
    assign _4794 = _4793 | _195;
    assign _4800 = _4794 | _4799;
    assign _4804 = _4800 ? _3883 : _4802;
    assign _4806 = _4311 ? _1296 : _4804;
    assign _131 = _4806;
    always @(posedge _376) begin
        if (_374)
            _4320 <= _1296;
        else
            _4320 <= _131;
    end
    assign _4326 = _4320 ? _4325 : _3655;
    always @* begin
        case (_4308)
        0:
            _4780 = _4326;
        1:
            _4780 = _4692;
        2:
            _4780 = _4775;
        default:
            _4780 = _4779;
        endcase
    end
    assign _4810 = _4780 == _1418;
    assign _4808 = _4308 == _1577;
    assign _4813 = _4808 ? _4812 : _4810;
    assign _4313 = f_act_en & _3844;
    always @(posedge _376) begin
        if (_374)
            _4316 <= _1296;
        else
            _4316 <= _4313;
    end
    assign _4312 = _808[2:2];
    assign _4317 = _4312 ? _4316 : f_eng_push;
    assign _4814 = _4317 ? _4813 : _818;
    assign _4308 = _808[1:0];
    assign _4310 = _4308 == _2759;
    assign _4311 = _2554 | _4310;
    assign _4816 = _4311 ? _1296 : _4814;
    assign _132 = _4816;
    always @(posedge _376) begin
        if (_374)
            _818 <= _1296;
        else
            _818 <= _132;
    end
    assign _4831 = _4823 ^ _4830;
    assign _4839 = _4831 & _4838;
    assign _4841 = _4839 == _1418;
    assign _4818 = ~ _4817;
    assign _4842 = _4818 & _4841;
    assign _4844 = _4842 ? _3883 : _815;
    assign _4845 = _1847 ? _4844 : _815;
    assign _4846 = _4016 ? _815 : _4845;
    assign _4847 = _1833 ? _4846 : _815;
    assign _4849 = _3968 ? _1296 : _4847;
    assign _4851 = _3712 ? _1296 : _4849;
    assign _133 = _4851;
    always @(posedge _376) begin
        if (_374)
            _815 <= _1296;
        else
            _815 <= _133;
    end
    assign _4855 = _1505[2:0];
    assign _4852 = _1575[3:0];
    assign _4854 = _4852 == _2361;
    assign _4856 = _4854 ? _4855 : _808;
    assign _4857 = _3894 ? _4856 : _808;
    assign _134 = _4857;
    always @(posedge _376) begin
        if (_374)
            _808 <= _1304;
        else
            _808 <= _134;
    end
    assign _809 = _808[1:0];
    assign _811 = _809 == _2759;
    assign _812 = ~ _811;
    assign _819 = _812 ? _818 : _815;
    assign _4865 = _311[1:1];
    assign _4866 = ~ _4865;
    assign _4861 = _1575[4:0];
    assign _4863 = _4861 == _3022;
    assign _4858 = _1575[5:5];
    assign _4860 = _4858 == _3883;
    assign _4864 = _4860 & _4863;
    assign _4867 = _4864 & _4866;
    assign _4868 = _4867 ? _1505 : _4837;
    assign _4869 = _4126 ? _4868 : _4837;
    assign _135 = _4869;
    always @(posedge _376) begin
        if (_374)
            _4837 <= _1527;
        else
            _4837 <= _135;
    end
    assign _4877 = _311[1:1];
    assign _4878 = ~ _4877;
    assign _4873 = _1575[4:0];
    assign _4875 = _4873 == _3028;
    assign _4870 = _1575[5:5];
    assign _4872 = _4870 == _3883;
    assign _4876 = _4872 & _4875;
    assign _4879 = _4876 & _4878;
    assign _4880 = _4879 ? _1505 : _4834;
    assign _4881 = _4126 ? _4880 : _4834;
    assign _136 = _4881;
    always @(posedge _376) begin
        if (_374)
            _4834 <= _1527;
        else
            _4834 <= _136;
    end
    assign _4838 = { _4834,
                     _4837 };
    assign _4889 = _311[1:1];
    assign _4890 = ~ _4889;
    assign _4885 = _1575[4:0];
    assign _4887 = _4885 == _3010;
    assign _4882 = _1575[5:5];
    assign _4884 = _4882 == _3883;
    assign _4888 = _4884 & _4887;
    assign _4891 = _4888 & _4890;
    assign _4892 = _4891 ? _1505 : _4829;
    assign _4893 = _4126 ? _4892 : _4829;
    assign _137 = _4893;
    always @(posedge _376) begin
        if (_374)
            _4829 <= _1527;
        else
            _4829 <= _137;
    end
    assign _4901 = _311[1:1];
    assign _4902 = ~ _4901;
    assign _4897 = _1575[4:0];
    assign _4899 = _4897 == _3016;
    assign _4894 = _1575[5:5];
    assign _4896 = _4894 == _3883;
    assign _4900 = _4896 & _4899;
    assign _4903 = _4900 & _4902;
    assign _4904 = _4903 ? _1505 : _4826;
    assign _4905 = _4126 ? _4904 : _4826;
    assign _138 = _4905;
    always @(posedge _376) begin
        if (_374)
            _4826 <= _1527;
        else
            _4826 <= _138;
    end
    assign _4830 = { _4826,
                     _4829 };
    assign _4944 = g_crc_0[31:16];
    assign _4945 = _4944 ^ _4830;
    assign _4946 = _4945 & _4838;
    assign _4948 = _4946 == _1418;
    assign _4919 = _4007 == _4918;
    assign _4920 = ~ _4919;
    assign _4922 = _4912 ? _4921 : g_crc_bad;
    assign _4923 = _1847 ? _4922 : g_crc_bad;
    assign _4924 = _4016 ? g_crc_bad : _4923;
    assign _4925 = _1833 ? _4924 : g_crc_bad;
    assign _4927 = _3968 ? _1296 : _4925;
    assign _139 = _4927;
    always @(posedge _376) begin
        if (_374)
            g_crc_bad <= _1296;
        else
            g_crc_bad <= _139;
    end
    assign _4921 = g_crc_bad | _4920;
    assign _4938 = ~ _4921;
    assign _4936 = 6'b000001;
    assign _4937 = g_left_0 == _4936;
    assign _4939 = _4937 ? _4938 : _805;
    assign _4940 = _4912 ? _4939 : _805;
    assign _4941 = _1847 ? _4940 : _805;
    assign _4942 = _4016 ? _805 : _4941;
    assign _4943 = _1833 ? _4942 : _805;
    assign _4931 = ~ _3712;
    assign _4929 = ~ _3968;
    assign _4928 = g_rx_push & _4817;
    assign _4930 = _4928 & _4929;
    assign _4932 = _4930 & _4931;
    assign _140 = _4932;
    always @(posedge _376) begin
        if (_374)
            g_resid_chk <= _1296;
        else
            g_resid_chk <= _140;
    end
    assign _4949 = g_resid_chk ? _4948 : _4943;
    assign _4951 = _3968 ? _1296 : _4949;
    assign _4953 = _3712 ? _1296 : _4951;
    assign _141 = _4953;
    always @(posedge _376) begin
        if (_374)
            _805 <= _1296;
        else
            _805 <= _141;
    end
    assign _4957 = _3959 ? _3883 : _4955;
    assign _4955 = _3925 ? _3883 : _797;
    assign _4958 = _2200 ? _4957 : _4955;
    assign _4960 = _3911 ? _1296 : _4958;
    assign _4962 = _3670 ? _1296 : _4960;
    assign _142 = _4962;
    always @(posedge _376) begin
        if (_374)
            _797 <= _1296;
        else
            _797 <= _142;
    end
    assign _4977 = _4969 ^ _4976;
    assign _4985 = _4977 & _4984;
    assign _4987 = _4985 == _1418;
    assign _4964 = ~ _4963;
    assign _4988 = _4964 & _4987;
    assign _4990 = _4988 ? _3883 : _794;
    assign _4991 = _2214 ? _4990 : _794;
    assign _4992 = _3959 ? _794 : _4991;
    assign _4993 = _2200 ? _4992 : _794;
    assign _4995 = _3911 ? _1296 : _4993;
    assign _4997 = _3670 ? _1296 : _4995;
    assign _143 = _4997;
    always @(posedge _376) begin
        if (_374)
            _794 <= _1296;
        else
            _794 <= _143;
    end
    assign _5005 = _311[0:0];
    assign _5006 = ~ _5005;
    assign _5001 = _1575[4:0];
    assign _5003 = _5001 == _3022;
    assign _4998 = _1575[5:5];
    assign _5000 = _4998 == _1296;
    assign _5004 = _5000 & _5003;
    assign _5007 = _5004 & _5006;
    assign _5008 = _5007 ? _1505 : _4983;
    assign _5009 = _4126 ? _5008 : _4983;
    assign _144 = _5009;
    always @(posedge _376) begin
        if (_374)
            _4983 <= _1527;
        else
            _4983 <= _144;
    end
    assign _5017 = _311[0:0];
    assign _5018 = ~ _5017;
    assign _5013 = _1575[4:0];
    assign _5015 = _5013 == _3028;
    assign _5010 = _1575[5:5];
    assign _5012 = _5010 == _1296;
    assign _5016 = _5012 & _5015;
    assign _5019 = _5016 & _5018;
    assign _5020 = _5019 ? _1505 : _4980;
    assign _5021 = _4126 ? _5020 : _4980;
    assign _145 = _5021;
    always @(posedge _376) begin
        if (_374)
            _4980 <= _1527;
        else
            _4980 <= _145;
    end
    assign _4984 = { _4980,
                     _4983 };
    assign _5029 = _311[0:0];
    assign _5030 = ~ _5029;
    assign _5025 = _1575[4:0];
    assign _5027 = _5025 == _3010;
    assign _5022 = _1575[5:5];
    assign _5024 = _5022 == _1296;
    assign _5028 = _5024 & _5027;
    assign _5031 = _5028 & _5030;
    assign _5032 = _5031 ? _1505 : _4975;
    assign _5033 = _4126 ? _5032 : _4975;
    assign _146 = _5033;
    always @(posedge _376) begin
        if (_374)
            _4975 <= _1527;
        else
            _4975 <= _146;
    end
    assign _5041 = _311[0:0];
    assign _5042 = ~ _5041;
    assign _5037 = _1575[4:0];
    assign _5039 = _5037 == _3016;
    assign _5034 = _1575[5:5];
    assign _5036 = _5034 == _1296;
    assign _5040 = _5036 & _5039;
    assign _5043 = _5040 & _5042;
    assign _5044 = _5043 ? _1505 : _4972;
    assign _5045 = _4126 ? _5044 : _4972;
    assign _147 = _5045;
    always @(posedge _376) begin
        if (_374)
            _4972 <= _1527;
        else
            _4972 <= _147;
    end
    assign _4976 = { _4972,
                     _4975 };
    assign _5084 = g_crc[31:16];
    assign _5085 = _5084 ^ _4976;
    assign _5086 = _5085 & _4984;
    assign _5088 = _5086 == _1418;
    assign _5059 = _3950 == _5058;
    assign _5060 = ~ _5059;
    assign _5062 = _5052 ? _5061 : g_crc_bad_0;
    assign _5063 = _2214 ? _5062 : g_crc_bad_0;
    assign _5064 = _3959 ? g_crc_bad_0 : _5063;
    assign _5065 = _2200 ? _5064 : g_crc_bad_0;
    assign _5067 = _3911 ? _1296 : _5065;
    assign _148 = _5067;
    always @(posedge _376) begin
        if (_374)
            g_crc_bad_0 <= _1296;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5061 = g_crc_bad_0 | _5060;
    assign _5078 = ~ _5061;
    assign _5077 = g_left == _4936;
    assign _5079 = _5077 ? _5078 : _791;
    assign _5080 = _5052 ? _5079 : _791;
    assign _5081 = _2214 ? _5080 : _791;
    assign _5082 = _3959 ? _791 : _5081;
    assign _5083 = _2200 ? _5082 : _791;
    assign _5071 = ~ _3670;
    assign _5069 = ~ _3911;
    assign _5068 = g_rx_push_0 & _4963;
    assign _5070 = _5068 & _5069;
    assign _5072 = _5070 & _5071;
    assign _149 = _5072;
    always @(posedge _376) begin
        if (_374)
            g_resid_chk_0 <= _1296;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5089 = g_resid_chk_0 ? _5088 : _5083;
    assign _5091 = _3911 ? _1296 : _5089;
    assign _5093 = _3670 ? _1296 : _5091;
    assign _150 = _5093;
    always @(posedge _376) begin
        if (_374)
            _791 <= _1296;
        else
            _791 <= _150;
    end
    assign _5095 = _3807 == _2412;
    assign _5096 = _5095 ? _1505 : _781;
    assign _5097 = _3805 ? _5096 : _781;
    assign _151 = _5097;
    always @(posedge _376) begin
        if (_374)
            _781 <= _1527;
        else
            _781 <= _151;
    end
    assign _782 = _781[6:0];
    assign _778 = f_rx_sr[7:1];
    assign _783 = _778 == _782;
    assign _776 = f_rx_sr[7:7];
    assign _774 = f_rx_sr[6:6];
    assign _772 = f_rx_sr[5:5];
    assign _770 = f_rx_sr[4:4];
    assign _768 = f_rx_sr[3:3];
    assign _766 = f_rx_sr[2:2];
    assign _764 = f_rx_sr[1:1];
    assign _763 = f_rx_sr[0:0];
    assign _765 = _763 ^ _764;
    assign _767 = _765 ^ _766;
    assign _769 = _767 ^ _768;
    assign _771 = _769 ^ _770;
    assign _773 = _771 ^ _772;
    assign _775 = _773 ^ _774;
    assign f_flag6 = _775 ^ _776;
    assign _761 = 6'b100000;
    assign _5136 = f_rx_used + _4936;
    assign _5134 = f_rx_used - _4936;
    assign _5137 = _2889 ? _5136 : _5134;
    assign _5130 = f_rx_rc - _4936;
    assign _5131 = _2908 ? _5130 : f_rx_rc;
    assign _5126 = ~ _195;
    assign _5119 = ~ f_eng_push;
    assign _5120 = _4793 & _5119;
    assign _5108 = _4793 & f_eng_push;
    assign _5107 = _5106 | _4793;
    assign _5109 = _3767 ? _5108 : _5107;
    assign _5102 = ~ _3767;
    assign _5103 = _5102 & _4793;
    assign _5110 = f_eng_wait ? _5109 : _5103;
    assign _5099 = ~ f_eng_push;
    assign _5098 = ~ f_eng_wait;
    assign _5100 = _5098 & _5099;
    assign _5101 = _195 | _5100;
    assign _5112 = _5101 ? _1296 : _5110;
    assign _152 = _5112;
    always @(posedge _376) begin
        if (_374)
            _5106 <= _1296;
        else
            _5106 <= _152;
    end
    assign _5121 = _5106 | _5120;
    assign _5118 = f_eng_wait & _3767;
    assign _5122 = _5118 & _5121;
    assign _5115 = ~ f_eng_push;
    assign _5116 = _5115 | _3767;
    assign _4789 = f_w_rx_pin[1:1];
    assign _4787 = ~ f_entry_now;
    assign _4788 = _3745 & _4787;
    assign _4790 = _4788 & _4789;
    always @(posedge _376) begin
        if (_374)
            _4793 <= _1296;
        else
            _4793 <= _4790;
    end
    assign _5113 = ~ f_eng_wait;
    assign _5114 = _5113 & _4793;
    assign _5117 = _5114 & _5116;
    assign _5123 = _5117 | _5122;
    assign _153 = _5123;
    assign _5127 = _153 & _5126;
    assign _5125 = ~ _5124;
    assign _5128 = _5125 | _5127;
    assign _5139 = _5128 ? _5138 : _5131;
    always @(posedge _376) begin
        if (_374)
            _5142 <= _2831;
        else
            _5142 <= _5139;
    end
    assign f_rx_rc = _5142;
    assign _2906 = f_rx_rc == _2831;
    assign _2907 = ~ _2906;
    assign _5144 = _1489 == _3632;
    assign _4200 = _1476 & _1481;
    assign _4201 = _4200 & _1486;
    assign _5145 = _4201 & _5144;
    assign _5148 = _5145 ? _3883 : _1296;
    assign _155 = _5148;
    always @(posedge _376) begin
        if (_374)
            _2904 <= _1296;
        else
            _2904 <= _155;
    end
    assign _2908 = _2904 & _2907;
    assign _2888 = ~ _195;
    assign _2886 = ~ _762;
    assign _5155 = ~ _5154;
    assign _5151 = f_eng_wait | f_eng_push;
    assign _5149 = _3698 | _3701;
    assign _5150 = _3662 | _5149;
    assign _5152 = _5150 | _5151;
    assign _5156 = _5152 & _5155;
    assign f_rx_push = _5156;
    assign _2887 = f_rx_push & _2886;
    assign _2889 = _2887 & _2888;
    assign _5132 = _2889 ^ _2908;
    assign _5138 = _5132 ? _5137 : f_rx_used;
    assign _5157 = _195 ? _5131 : _5138;
    always @(posedge _376) begin
        if (_374)
            _5160 <= _2831;
        else
            _5160 <= _5157;
    end
    assign f_rx_used = _5160;
    assign _762 = f_rx_used == _761;
    assign _758 = f_rx_sr[0:0];
    assign _5180 = f_tx_sr[7:1];
    assign _5181 = { vdd,
                     _5180 };
    assign _5176 = f_tx_sr[7:4];
    assign _5177 = { _2361,
                     _5176 };
    assign _5173 = f_tx_sr[7:2];
    assign _5174 = { _1577,
                     _5173 };
    assign _5170 = f_tx_sr[7:1];
    assign _5171 = { vdd,
                     _5170 };
    assign _2616 = f_w_rx_pin[1:0];
    assign _2609 = f_w_rx_op == _2759;
    assign _2617 = _2609 ? _2616 : _2759;
    always @* begin
        case (_2617)
        0:
            _5179 = _5171;
        1:
            _5179 = _5174;
        2:
            _5179 = _5177;
        default:
            _5179 = _1525;
        endcase
    end
    assign _5182 = f_entry_now ? _5181 : _5179;
    assign _5168 = _4606[7:7];
    assign _5167 = _4606[6:6];
    assign _5166 = _4606[5:5];
    assign _5165 = _4606[4:4];
    assign _5164 = _4606[3:3];
    assign _5163 = _4606[2:2];
    assign _5162 = _4606[1:1];
    assign _5161 = _4606[0:0];
    assign _5169 = { _5161,
                     _5162,
                     _5163,
                     _5164,
                     _5165,
                     _5166,
                     _5167,
                     _5168 };
    assign _4606 = f_tx_empty ? _1525 : _4604;
    always @* begin
        case (f_a_tx_op)
        0:
            _5183 = f_tx_sr;
        1:
            _5183 = _4606;
        2:
            _5183 = _5169;
        default:
            _5183 = _5182;
        endcase
    end
    assign _5184 = f_act_en ? _5183 : f_tx_sr;
    assign _158 = _5184;
    always @(posedge _376) begin
        if (_374)
            f_tx_sr <= _1527;
        else
            f_tx_sr <= _158;
    end
    assign _754 = f_tx_sr[0:0];
    assign _5186 = 8'b00001000;
    assign _5189 = _3807 == _2361;
    assign _5190 = _5189 ? _1505 : _5187;
    assign _5191 = _3805 ? _5190 : _5187;
    assign _159 = _5191;
    always @(posedge _376) begin
        if (_374)
            _5187 <= _5186;
        else
            _5187 <= _159;
    end
    assign _5210 = _748 + _2618;
    assign _5196 = _3807 == _2367;
    assign _5197 = _5196 ? _1505 : _5194;
    assign _5198 = _3805 ? _5197 : _5194;
    assign _160 = _5198;
    always @(posedge _376) begin
        if (_374)
            _5194 <= _4689;
        else
            _5194 <= _160;
    end
    assign _5208 = _1438[7:7];
    assign _5211 = _5208 ? _5210 : _5194;
    assign _5207 = _748 - _2618;
    assign _5204 = _487[30:29];
    assign _5202 = _899[99:98];
    assign _5201 = _893[99:98];
    assign _5200 = _887[99:98];
    assign _5199 = _399[99:98];
    always @* begin
        case (f_winner)
        0:
            _5203 = _5199;
        1:
            _5203 = _5200;
        2:
            _5203 = _5201;
        default:
            _5203 = _5202;
        endcase
    end
    assign _5205 = f_entry_now ? _5204 : _5203;
    always @* begin
        case (_5205)
        0:
            _5212 = _748;
        1:
            _5212 = _5207;
        2:
            _5212 = _5211;
        default:
            _5212 = _5187;
        endcase
    end
    assign _5213 = f_act_en ? _5212 : _748;
    assign _161 = _5213;
    always @(posedge _376) begin
        if (_374)
            _748 <= _1527;
        else
            _748 <= _161;
    end
    assign _750 = _748 == _1527;
    assign f_tx_head_mark = _4603[8:8];
    assign _7162 = _317 + _4936;
    assign _7160 = _317 - _4936;
    assign _7163 = _4409 ? _7162 : _7160;
    assign _3665 = _317 == _761;
    assign _4408 = ~ _3665;
    assign _4405 = ~ _3663;
    assign _5219 = _5216 ? _3883 : _1296;
    assign _162 = _5219;
    always @(posedge _376) begin
        if (_374)
            _4090 <= _1296;
        else
            _4090 <= _162;
    end
    assign _4406 = _4090 & _4405;
    assign _3660 = _2265 & _2010;
    assign _3661 = ~ _3660;
    assign _2302 = ~ g_rx_push_0;
    assign _2296 = g_bitpos + _3608;
    assign _2291 = ~ _2213;
    assign g_tx_bit = _2281 & _2289;
    assign _2292 = g_tx_bit & _2291;
    assign _2293 = _2292 & g_data_left;
    assign _2294 = _2249 | _2293;
    assign _2297 = _2294 ? _2296 : g_bitpos;
    assign _2299 = _2297 == _1304;
    assign _2300 = ~ _2299;
    assign _2261 = _2260 & _2010;
    assign _2301 = _2261 & _2300;
    assign _2303 = _2301 & _2302;
    always @(posedge _376) begin
        if (_374)
            _2306 <= _1296;
        else
            _2306 <= _2303;
    end
    assign _2254 = g_bitpos == _3644;
    assign _2241 = g_cnt[5:0];
    assign _2246 = _2241 < _2245;
    assign _2247 = ~ _2246;
    assign _2237 = g_cnt[15:6];
    assign _2239 = _2237 == _1308;
    assign _2240 = ~ _2239;
    assign _2248 = _2240 | _2247;
    assign _7145 = ~ _2012;
    assign _7146 = _2010 & _7145;
    assign _7147 = _7146 | _2267;
    assign _7150 = _7147 ? _1518 : _1519;
    assign _7138 = ~ _2289;
    assign _7139 = _2281 & _7138;
    assign _7140 = _788 | _7139;
    assign _7141 = _7140 | _7130;
    assign _7143 = _7141 ? _1519 : _7137;
    assign _7124 = g_run + _3608;
    assign _7121 = g_run + _3608;
    assign _7117 = vdd == g_last;
    assign _7115 = g_run == _1304;
    assign _7116 = ~ _7115;
    assign _7118 = _7116 & _7117;
    assign _7122 = _7118 ? _7121 : _3608;
    assign _7113 = _2204 == _1519;
    assign _7125 = _7113 ? _7124 : _7122;
    assign _7126 = _7125 == _2211;
    assign _7107 = g_run + _3608;
    assign _7103 = gnd == g_last;
    assign _7101 = g_run == _1304;
    assign _7102 = ~ _7101;
    assign _7104 = _7102 & _7103;
    assign _7108 = _7104 ? _7107 : _3608;
    assign _7099 = _2204 == _1519;
    assign _7110 = _7099 ? _1304 : _7108;
    assign _7111 = _7110 == _2211;
    assign _7127 = _3950 ? _7126 : _7111;
    assign _7128 = _2207 & _7127;
    assign _7129 = ~ _7128;
    assign _7095 = g_left == _4936;
    assign _7093 = g_left == _2831;
    assign _7096 = _5052 ? _7095 : _7093;
    assign _7088 = g_cnt + _7318;
    assign _7089 = _7088 == _2234;
    assign _7086 = g_cnt == _2234;
    assign _7090 = _2236 ? _7089 : _7086;
    assign _7084 = ~ _3959;
    assign _7085 = _2200 & _7084;
    assign _7091 = _7085 & _7090;
    assign _7097 = _7091 & _7096;
    assign _7130 = _7097 & _7129;
    assign _7132 = _7130 ? _1577 : _7083;
    assign _7134 = _3959 ? _2759 : _7132;
    assign _7080 = _2289 ? _7078 : _1577;
    assign _7074 = _2037 & _2035;
    assign _7076 = _7074 ? _1519 : g_mode_0;
    assign _7078 = _2269 ? _1519 : _7076;
    assign _7081 = _2281 ? _7080 : _7078;
    assign _5251 = _2289 ? _5250 : _5222;
    assign _5252 = _2281 ? _5251 : _5222;
    assign _163 = _5252;
    always @(posedge _376) begin
        if (_374)
            _5222 <= _1296;
        else
            _5222 <= _163;
    end
    assign _5264 = ~ _5250;
    assign _5262 = ~ f_lane0_out;
    assign _5263 = _5250 ? f_lane0_out : _5262;
    always @* begin
        case (_2038)
        0:
            _5265 = _5250;
        1:
            _5265 = _5263;
        2:
            _5265 = _5264;
        default:
            _5265 = _5250;
        endcase
    end
    assign _5266 = _2289 ? _5265 : _3883;
    assign _5267 = _2281 ? _5266 : f_lane0_out;
    assign _5259 = ~ _2280;
    assign _5256 = _2038 == _1519;
    assign _5253 = ~ _2010;
    assign _5254 = _2006 & _5253;
    assign _5257 = _5254 & _5256;
    assign _5258 = _5257 & _2199;
    assign _5260 = _5258 & _5259;
    assign _5268 = _5260 ? _5222 : _5267;
    assign _5270 = _3925 ? _3883 : _5268;
    assign _5272 = _2260 ? _3883 : _5270;
    assign _5274 = _3911 ? _3883 : _5272;
    assign _5276 = _3670 ? _3883 : _5274;
    assign _164 = _5276;
    always @(posedge _376) begin
        if (_374)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _164;
    end
    assign _3923 = _2028 == f_lane0_out;
    assign _3924 = ~ _3923;
    assign _2175 = _2169 == _1418;
    assign _2172 = _2090 == _2169;
    assign _2163 = _2054[15:2];
    assign _2164 = { _2759,
                     _2163 };
    assign _2160 = _2054[15:1];
    assign _2161 = { _1296,
                     _2160 };
    assign _2165 = _2161 + _2164;
    assign _2157 = _2054[15:1];
    assign _2158 = { _1296,
                     _2157 };
    assign _2155 = _2010 & _2040;
    assign _2166 = _2155 ? _2165 : _2158;
    always @(posedge _376) begin
        if (_374)
            _2169 <= _1418;
        else
            _2169 <= _2166;
    end
    assign _2170 = g_ph == _2169;
    assign _2154 = ~ _2153;
    assign _2171 = _2154 & _2170;
    assign _2173 = _2147 ? _2172 : _2171;
    assign _2176 = _2043 ? _2175 : _2173;
    assign _2199 = _2012 ? _2198 : _2176;
    assign _3919 = _2038 == _1519;
    assign _3920 = ~ _3919;
    assign _3916 = ~ _2012;
    assign _3914 = _2009[6:6];
    assign _7048 = ~ _1642;
    assign _7049 = _1640 & _7048;
    assign _7050 = _7049 | _1900;
    assign _7053 = _7050 ? _1518 : _1519;
    assign _7041 = ~ _1922;
    assign _7042 = _1914 & _7041;
    assign _7043 = _802 | _7042;
    assign _7044 = _7043 | _7033;
    assign _7046 = _7044 ? _1519 : _7040;
    assign _7027 = g_run_0 + _3608;
    assign _7024 = g_run_0 + _3608;
    assign _7020 = vdd == g_last_0;
    assign _7018 = g_run_0 == _1304;
    assign _7019 = ~ _7018;
    assign _7021 = _7019 & _7020;
    assign _7025 = _7021 ? _7024 : _3608;
    assign _7016 = _1837 == _1519;
    assign _7028 = _7016 ? _7027 : _7025;
    assign _7029 = _7028 == _1844;
    assign _7010 = g_run_0 + _3608;
    assign _7006 = gnd == g_last_0;
    assign _7004 = g_run_0 == _1304;
    assign _7005 = ~ _7004;
    assign _7007 = _7005 & _7006;
    assign _7011 = _7007 ? _7010 : _3608;
    assign _7002 = _1837 == _1519;
    assign _7013 = _7002 ? _1304 : _7011;
    assign _7014 = _7013 == _1844;
    assign _7030 = _4007 ? _7029 : _7014;
    assign _7031 = _1840 & _7030;
    assign _7032 = ~ _7031;
    assign _6998 = g_left_0 == _4936;
    assign _6996 = g_left_0 == _2831;
    assign _6999 = _4912 ? _6998 : _6996;
    assign _6991 = g_cnt_0 + _7318;
    assign _6992 = _6991 == _1867;
    assign _6989 = g_cnt_0 == _1867;
    assign _6993 = _1869 ? _6992 : _6989;
    assign _6987 = ~ _4016;
    assign _6988 = _1833 & _6987;
    assign _6994 = _6988 & _6993;
    assign _7000 = _6994 & _6999;
    assign _7033 = _7000 & _7032;
    assign _7035 = _7033 ? _1577 : _6986;
    assign _7037 = _4016 ? _2759 : _7035;
    assign _6983 = _1922 ? _6981 : _1577;
    assign _6977 = _1667 & _1665;
    assign _6979 = _6977 ? _1519 : g_mode;
    assign _6981 = _1902 ? _1519 : _6979;
    assign _6984 = _1914 ? _6983 : _6981;
    assign _5308 = _1922 ? _5307 : _5279;
    assign _5309 = _1914 ? _5308 : _5279;
    assign _165 = _5309;
    always @(posedge _376) begin
        if (_374)
            _5279 <= _1296;
        else
            _5279 <= _165;
    end
    assign _5321 = ~ _5307;
    assign _5319 = ~ f_lane1_out;
    assign _5320 = _5307 ? f_lane1_out : _5319;
    always @* begin
        case (_1668)
        0:
            _5322 = _5307;
        1:
            _5322 = _5320;
        2:
            _5322 = _5321;
        default:
            _5322 = _5307;
        endcase
    end
    assign _5323 = _1922 ? _5322 : _3883;
    assign _5324 = _1914 ? _5323 : f_lane1_out;
    assign _5316 = ~ _1913;
    assign _5313 = _1668 == _1519;
    assign _5310 = ~ _1640;
    assign _5311 = _1636 & _5310;
    assign _5314 = _5311 & _5313;
    assign _5315 = _5314 & _1832;
    assign _5317 = _5315 & _5316;
    assign _5325 = _5317 ? _5279 : _5324;
    assign _5327 = _3982 ? _3883 : _5325;
    assign _5329 = _1893 ? _3883 : _5327;
    assign _5331 = _3968 ? _3883 : _5329;
    assign _5333 = _3712 ? _3883 : _5331;
    assign _166 = _5333;
    always @(posedge _376) begin
        if (_374)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _166;
    end
    assign _3980 = _1658 == f_lane1_out;
    assign _3981 = ~ _3980;
    assign _3976 = _1668 == _1519;
    assign _3977 = ~ _3976;
    assign _3973 = ~ _1642;
    assign _3971 = _1639[6:6];
    assign _3969 = ~ _1640;
    assign _3970 = _1636 & _3969;
    assign _3972 = _3970 & _3971;
    assign _3974 = _3972 & _3973;
    assign _3978 = _3974 & _3977;
    assign _3979 = _3978 & _1832;
    assign _3982 = _3979 & _3981;
    assign _6986 = _3982 ? _2759 : _6984;
    assign _1808 = _1802 == _1418;
    assign _1805 = _1723 == _1802;
    assign _1796 = _1684[15:2];
    assign _1797 = { _2759,
                     _1796 };
    assign _1793 = _1684[15:1];
    assign _1794 = { _1296,
                     _1793 };
    assign _1798 = _1794 + _1797;
    assign _1790 = _1684[15:1];
    assign _1791 = { _1296,
                     _1790 };
    assign _1788 = _1640 & _1670;
    assign _1799 = _1788 ? _1798 : _1791;
    always @(posedge _376) begin
        if (_374)
            _1802 <= _1418;
        else
            _1802 <= _1799;
    end
    assign _1803 = g_ph_0 == _1802;
    assign _1787 = ~ _1786;
    assign _1804 = _1787 & _1803;
    assign _1779 = ~ g_hoff_0;
    assign _1756 = _1753[17:0];
    assign _1752 = 19'b0000000000000000000;
    assign _1750 = _1687 + _1689;
    always @(posedge _376) begin
        if (_374)
            _1753 <= _1752;
        else
            _1753 <= _1750;
    end
    assign _1754 = _1753[18:18];
    assign _1755 = ~ _1754;
    assign _1757 = { _1755,
                     _1756 };
    assign _1748 = _1740[17:0];
    assign _1746 = _1740[18:18];
    assign _1747 = ~ _1746;
    assign _1749 = { _1747,
                     _1748 };
    assign _1758 = _1749 < _1757;
    assign _1743 = _1740[17:0];
    assign _1738 = ~ _1718;
    assign _1737 = ~ _1736;
    assign _1739 = _1737 & _1738;
    assign _1733 = { gnd,
                     g_ph_0 };
    assign _1726 = g_ph_0 == _1418;
    assign _1727 = { _1726,
                     _1726 };
    assign _1728 = { _1727,
                     _1727 };
    assign _1729 = { _1728,
                     _1728 };
    assign _1730 = { _1729,
                     _1729 };
    assign _1731 = { _1730,
                     _1726 };
    assign _1724 = { gnd,
                     _1723 };
    assign _1732 = _1724 | _1731;
    assign _1717 = ~ _1716;
    assign _6925 = ~ g_hoff_0;
    assign _6922 = _1667 & _1665;
    assign _6923 = _6922 & _1670;
    assign _6924 = _6923 ? _1716 : g_hoff_0;
    assign _1782 = _1766 < g_ph_0;
    assign _1783 = ~ _1782;
    assign _1723 = g_ph_0 - _7318;
    assign _6908 = g_ph_0 + _7318;
    assign _6909 = _1786 ? _6908 : g_ph_0;
    assign _6910 = _1780 ? _1723 : _6909;
    assign _6912 = _1673 ? _1418 : _6910;
    assign _6914 = _6912 + _7318;
    assign _5380 = _5376 == _1373;
    assign _5372 = { gnd,
                     _1684 };
    always @(posedge _376) begin
        if (_374)
            _5375 <= _1373;
        else
            _5375 <= _5372;
    end
    assign _5367 = 17'b00000000000000001;
    assign _5366 = { gnd,
                     _1684 };
    assign _5368 = _5366 - _5367;
    always @(posedge _376) begin
        if (_374)
            _5371 <= _1373;
        else
            _5371 <= _5368;
    end
    assign _5344 = _311[1:1];
    assign _5345 = ~ _5344;
    assign _5340 = _1575[4:0];
    assign _5342 = _5340 == _2926;
    assign _5337 = _1575[5:5];
    assign _5339 = _5337 == _3883;
    assign _5343 = _5339 & _5342;
    assign _5346 = _5343 & _5345;
    assign _5347 = _5346 ? _1505 : _5336;
    assign _5348 = _4126 ? _5347 : _5336;
    assign _167 = _5348;
    always @(posedge _376) begin
        if (_374)
            _5336 <= _1527;
        else
            _5336 <= _167;
    end
    assign _5384 = { gnd,
                     _5336 };
    assign _5386 = _5385[7:0];
    assign _5387 = _5382 ? _5386 : _5357;
    assign _5388 = _5354 ? _5387 : _5357;
    assign _5390 = _3968 ? _1527 : _5388;
    assign _168 = _5390;
    always @(posedge _376) begin
        if (_374)
            _5357 <= _1527;
        else
            _5357 <= _168;
    end
    assign _5383 = { gnd,
                     _5357 };
    assign _5385 = _5383 + _5384;
    assign _5391 = _5385[8:8];
    assign _5392 = _5382 ? _5391 : g_extra;
    assign _5393 = _5354 ? _5392 : g_extra;
    assign _5395 = _3968 ? _1296 : _5393;
    assign _169 = _5395;
    always @(posedge _376) begin
        if (_374)
            g_extra <= _1296;
        else
            g_extra <= _169;
    end
    assign _5376 = g_extra ? _5375 : _5371;
    assign _5362 = { gnd,
                     g_ph_0 };
    assign _5377 = _5362 == _5376;
    assign _5360 = ~ _1786;
    assign _5359 = ~ _1780;
    assign _5361 = _5359 & _5360;
    assign _5378 = _5361 & _5377;
    assign _5381 = _1673 ? _5380 : _5378;
    assign _5358 = ~ _1642;
    assign _5382 = _5358 & _5381;
    assign _6916 = _5382 ? _1418 : _6914;
    assign _5353 = ~ _1642;
    assign _6893 = ~ _1996;
    assign _6886 = _2489 ? _3883 : _2484;
    assign _3872 = ~ _3871;
    assign _3865 = g_bitpos_0 == _1304;
    assign _1844 = _1836[4:2];
    assign _6863 = g_run_0 + _3608;
    assign _6864 = _4007 ? _6863 : _1304;
    assign _6859 = g_run_0 + _3608;
    assign _6855 = _4007 == g_last_0;
    assign _6853 = g_run_0 == _1304;
    assign _6854 = ~ _6853;
    assign _6856 = _6854 & _6855;
    assign _6860 = _6856 ? _6859 : _3608;
    assign _6851 = _1837 == _1519;
    assign _6865 = _6851 ? _6864 : _6860;
    assign _6866 = _4016 ? _6849 : _6865;
    assign _6845 = g_run_0 + _3608;
    assign _6846 = _5307 ? _6845 : _1304;
    assign _6841 = g_run_0 + _3608;
    assign _6837 = _5307 == g_last_0;
    assign _6835 = g_run_0 == _1304;
    assign _6836 = ~ _6835;
    assign _6838 = _6836 & _6837;
    assign _6842 = _6838 ? _6841 : _3608;
    assign _6833 = _1837 == _1519;
    assign _6847 = _6833 ? _6846 : _6842;
    assign _5415 = _5414 ? _5412 : g_lim;
    assign _5416 = g_len_cap ? _5415 : g_lim;
    assign _170 = _5416;
    always @(posedge _376) begin
        if (_374)
            g_lim <= _1527;
        else
            g_lim <= _170;
    end
    assign _1866 = { _1527,
                     g_lim };
    assign _5424 = _311[1:1];
    assign _5425 = ~ _5424;
    assign _5420 = _1575[4:0];
    assign _5422 = _5420 == _3034;
    assign _5417 = _1575[5:5];
    assign _5419 = _5417 == _3883;
    assign _5423 = _5419 & _5422;
    assign _5426 = _5423 & _5425;
    assign _5427 = _5426 ? _1505 : _1860;
    assign _5428 = _4126 ? _5427 : _1860;
    assign _171 = _5428;
    always @(posedge _376) begin
        if (_374)
            _1860 <= _1527;
        else
            _1860 <= _171;
    end
    assign _5436 = _311[1:1];
    assign _5437 = ~ _5436;
    assign _5432 = _1575[4:0];
    assign _5434 = _5432 == _3040;
    assign _5429 = _1575[5:5];
    assign _5431 = _5429 == _3883;
    assign _5435 = _5431 & _5434;
    assign _5438 = _5435 & _5437;
    assign _5439 = _5438 ? _1505 : _1857;
    assign _5440 = _4126 ? _5439 : _1857;
    assign _172 = _5440;
    always @(posedge _376) begin
        if (_374)
            _1857 <= _1527;
        else
            _1857 <= _172;
    end
    assign _1861 = { _1857,
                     _1860 };
    assign _4822 = g_sr[14:0];
    assign _4823 = { _4822,
                     _4007 };
    assign _5441 = _1847 ? _4823 : g_sr;
    assign _5442 = _4016 ? g_sr : _5441;
    assign _5443 = _1833 ? _5442 : g_sr;
    assign _5445 = _3968 ? _1418 : _5443;
    assign _173 = _5445;
    always @(posedge _376) begin
        if (_374)
            g_sr <= _1418;
        else
            g_sr <= _173;
    end
    assign _5407 = g_sr[3:0];
    assign _5453 = _311[1:1];
    assign _5454 = ~ _5453;
    assign _5449 = _1575[4:0];
    assign _5451 = _5449 == _3052;
    assign _5446 = _1575[5:5];
    assign _5448 = _5446 == _3883;
    assign _5452 = _5448 & _5451;
    assign _5455 = _5452 & _5454;
    assign _5456 = _5455 ? _1505 : _5405;
    assign _5457 = _4126 ? _5456 : _5405;
    assign _174 = _5457;
    always @(posedge _376) begin
        if (_374)
            _5405 <= _1527;
        else
            _5405 <= _174;
    end
    assign _5406 = _5405[3:0];
    assign _5408 = _5406 < _5407;
    assign _5409 = _5408 ? _5406 : _5407;
    assign _5411 = { _1296,
                     _5409,
                     _1304 };
    assign _5401 = { _2759,
                     _1878 };
    assign _5412 = _5401 + _5411;
    assign _5413 = { _1527,
                     _5412 };
    assign _5414 = _5413 < _1861;
    assign _5483 = _5414 ? _3883 : g_len_known;
    assign _5465 = g_cnt_0[5:0];
    assign _5470 = _5465 == _5469;
    assign _5461 = g_cnt_0[15:6];
    assign _5463 = _5461 == _1308;
    assign _5459 = ~ _4817;
    assign _5458 = _1877[7:7];
    assign _5460 = _5458 & _5459;
    assign _5464 = _5460 & _5463;
    assign _5471 = _5464 & _5470;
    assign _5473 = _5471 ? _3883 : g_len_cap;
    assign _5474 = _1869 ? _5473 : g_len_cap;
    assign _5475 = _1847 ? _5474 : g_len_cap;
    assign _5476 = _4016 ? g_len_cap : _5475;
    assign _5477 = _1833 ? _5476 : g_len_cap;
    assign _5479 = g_len_cap ? _1296 : _5477;
    assign _5481 = _3968 ? _1296 : _5479;
    assign _175 = _5481;
    always @(posedge _376) begin
        if (_374)
            g_len_cap <= _1296;
        else
            g_len_cap <= _175;
    end
    assign _5484 = g_len_cap ? _5483 : g_len_known;
    assign _5486 = _3968 ? _1296 : _5484;
    assign _176 = _5486;
    always @(posedge _376) begin
        if (_374)
            g_len_known <= _1296;
        else
            g_len_known <= _176;
    end
    assign _1867 = g_len_known ? _1866 : _1861;
    assign _6825 = g_cnt_0 + _7318;
    assign _6826 = _1869 ? _6825 : _6823;
    assign _6827 = _1847 ? _6826 : _6823;
    assign _6800 = _4016 ? _6799 : _4007;
    assign _5304 = _5296[7:7];
    assign _5303 = _5296[6:6];
    assign _5302 = _5296[5:5];
    assign _5301 = _5296[4:4];
    assign _5300 = _5296[3:3];
    assign _5299 = _5296[2:2];
    assign _5298 = _5296[1:1];
    assign _5294 = _5286[7:7];
    assign _5293 = _5286[6:6];
    assign _5292 = _5286[5:5];
    assign _5291 = _5286[4:4];
    assign _5290 = _5286[3:3];
    assign _5289 = _5286[2:2];
    assign _5288 = _5286[1:1];
    assign _5490 = _2489 ? _2884 : _5489;
    assign _177 = _5490;
    always @(posedge _376) begin
        if (_374)
            _5489 <= _1527;
        else
            _5489 <= _177;
    end
    assign _178 = _5489;
    assign _4600 = _4412 == _3100;
    assign _4601 = _4409 & _4600;
    assign _4598 = 9'b000000000;
    always @(posedge _376) begin
        if (_374)
            _4602 <= _4598;
        else
            if (_4601)
                _4602 <= _4402;
    end
    assign _4594 = _4412 == _3094;
    assign _4595 = _4409 & _4594;
    always @(posedge _376) begin
        if (_374)
            _4596 <= _4598;
        else
            if (_4595)
                _4596 <= _4402;
    end
    assign _4588 = _4412 == _3088;
    assign _4589 = _4409 & _4588;
    always @(posedge _376) begin
        if (_374)
            _4590 <= _4598;
        else
            if (_4589)
                _4590 <= _4402;
    end
    assign _4582 = _4412 == _3082;
    assign _4583 = _4409 & _4582;
    always @(posedge _376) begin
        if (_374)
            _4584 <= _4598;
        else
            if (_4583)
                _4584 <= _4402;
    end
    assign _4576 = _4412 == _3076;
    assign _4577 = _4409 & _4576;
    always @(posedge _376) begin
        if (_374)
            _4578 <= _4598;
        else
            if (_4577)
                _4578 <= _4402;
    end
    assign _4570 = _4412 == _3070;
    assign _4571 = _4409 & _4570;
    always @(posedge _376) begin
        if (_374)
            _4572 <= _4598;
        else
            if (_4571)
                _4572 <= _4402;
    end
    assign _4564 = _4412 == _3064;
    assign _4565 = _4409 & _4564;
    always @(posedge _376) begin
        if (_374)
            _4566 <= _4598;
        else
            if (_4565)
                _4566 <= _4402;
    end
    assign _4558 = _4412 == _3058;
    assign _4559 = _4409 & _4558;
    always @(posedge _376) begin
        if (_374)
            _4560 <= _4598;
        else
            if (_4559)
                _4560 <= _4402;
    end
    assign _4552 = _4412 == _3052;
    assign _4553 = _4409 & _4552;
    always @(posedge _376) begin
        if (_374)
            _4554 <= _4598;
        else
            if (_4553)
                _4554 <= _4402;
    end
    assign _4546 = _4412 == _3046;
    assign _4547 = _4409 & _4546;
    always @(posedge _376) begin
        if (_374)
            _4548 <= _4598;
        else
            if (_4547)
                _4548 <= _4402;
    end
    assign _4540 = _4412 == _3040;
    assign _4541 = _4409 & _4540;
    always @(posedge _376) begin
        if (_374)
            _4542 <= _4598;
        else
            if (_4541)
                _4542 <= _4402;
    end
    assign _4534 = _4412 == _3034;
    assign _4535 = _4409 & _4534;
    always @(posedge _376) begin
        if (_374)
            _4536 <= _4598;
        else
            if (_4535)
                _4536 <= _4402;
    end
    assign _4528 = _4412 == _3028;
    assign _4529 = _4409 & _4528;
    always @(posedge _376) begin
        if (_374)
            _4530 <= _4598;
        else
            if (_4529)
                _4530 <= _4402;
    end
    assign _4522 = _4412 == _3022;
    assign _4523 = _4409 & _4522;
    always @(posedge _376) begin
        if (_374)
            _4524 <= _4598;
        else
            if (_4523)
                _4524 <= _4402;
    end
    assign _4516 = _4412 == _3016;
    assign _4517 = _4409 & _4516;
    always @(posedge _376) begin
        if (_374)
            _4518 <= _4598;
        else
            if (_4517)
                _4518 <= _4402;
    end
    assign _4510 = _4412 == _3010;
    assign _4511 = _4409 & _4510;
    always @(posedge _376) begin
        if (_374)
            _4512 <= _4598;
        else
            if (_4511)
                _4512 <= _4402;
    end
    assign _4504 = _4412 == _3004;
    assign _4505 = _4409 & _4504;
    always @(posedge _376) begin
        if (_374)
            _4506 <= _4598;
        else
            if (_4505)
                _4506 <= _4402;
    end
    assign _4498 = _4412 == _2998;
    assign _4499 = _4409 & _4498;
    always @(posedge _376) begin
        if (_374)
            _4500 <= _4598;
        else
            if (_4499)
                _4500 <= _4402;
    end
    assign _4492 = _4412 == _2992;
    assign _4493 = _4409 & _4492;
    always @(posedge _376) begin
        if (_374)
            _4494 <= _4598;
        else
            if (_4493)
                _4494 <= _4402;
    end
    assign _4486 = _4412 == _2986;
    assign _4487 = _4409 & _4486;
    always @(posedge _376) begin
        if (_374)
            _4488 <= _4598;
        else
            if (_4487)
                _4488 <= _4402;
    end
    assign _4480 = _4412 == _2980;
    assign _4481 = _4409 & _4480;
    always @(posedge _376) begin
        if (_374)
            _4482 <= _4598;
        else
            if (_4481)
                _4482 <= _4402;
    end
    assign _4474 = _4412 == _2974;
    assign _4475 = _4409 & _4474;
    always @(posedge _376) begin
        if (_374)
            _4476 <= _4598;
        else
            if (_4475)
                _4476 <= _4402;
    end
    assign _4468 = _4412 == _2968;
    assign _4469 = _4409 & _4468;
    always @(posedge _376) begin
        if (_374)
            _4470 <= _4598;
        else
            if (_4469)
                _4470 <= _4402;
    end
    assign _4462 = _4412 == _2962;
    assign _4463 = _4409 & _4462;
    always @(posedge _376) begin
        if (_374)
            _4464 <= _4598;
        else
            if (_4463)
                _4464 <= _4402;
    end
    assign _4456 = _4412 == _2956;
    assign _4457 = _4409 & _4456;
    always @(posedge _376) begin
        if (_374)
            _4458 <= _4598;
        else
            if (_4457)
                _4458 <= _4402;
    end
    assign _4450 = _4412 == _2950;
    assign _4451 = _4409 & _4450;
    always @(posedge _376) begin
        if (_374)
            _4452 <= _4598;
        else
            if (_4451)
                _4452 <= _4402;
    end
    assign _4444 = _4412 == _2944;
    assign _4445 = _4409 & _4444;
    always @(posedge _376) begin
        if (_374)
            _4446 <= _4598;
        else
            if (_4445)
                _4446 <= _4402;
    end
    assign _4438 = _4412 == _2938;
    assign _4439 = _4409 & _4438;
    always @(posedge _376) begin
        if (_374)
            _4440 <= _4598;
        else
            if (_4439)
                _4440 <= _4402;
    end
    assign _4432 = _4412 == _2932;
    assign _4433 = _4409 & _4432;
    always @(posedge _376) begin
        if (_374)
            _4434 <= _4598;
        else
            if (_4433)
                _4434 <= _4402;
    end
    assign _4426 = _4412 == _2926;
    assign _4427 = _4409 & _4426;
    always @(posedge _376) begin
        if (_374)
            _4428 <= _4598;
        else
            if (_4427)
                _4428 <= _4402;
    end
    assign _4420 = _4412 == _2920;
    assign _4421 = _4409 & _4420;
    always @(posedge _376) begin
        if (_374)
            _4422 <= _4598;
        else
            if (_4421)
                _4422 <= _4402;
    end
    assign _5492 = _4412 + _2920;
    assign _5493 = _4409 ? _5492 : _4412;
    assign _179 = _5493;
    always @(posedge _376) begin
        if (_374)
            _4412 <= _2914;
        else
            _4412 <= _179;
    end
    assign _4414 = _4412 == _2914;
    assign _4415 = _4409 & _4414;
    assign _5501 = _5500 ? g_byte_0 : _5498;
    assign _5499 = _5495 ? g_byte_0 : _5498;
    assign _5502 = _3705 ? _5501 : _5499;
    assign _180 = _5502;
    always @(posedge _376) begin
        if (_374)
            _5498 <= _1527;
        else
            _5498 <= _180;
    end
    assign _5723 = _3698 ? _5498 : g_byte_0;
    assign _5510 = _5509 ? f_eng_d : _5507;
    assign _5508 = _5504 ? f_eng_d : _5507;
    assign _5511 = _3767 ? _5510 : _5508;
    assign _5512 = _195 ? _5507 : _5511;
    assign _181 = _5512;
    always @(posedge _376) begin
        if (_374)
            _5507 <= _1527;
        else
            _5507 <= _181;
    end
    assign _4382 = f_rx_sr[0:0];
    assign _4384 = { _4382,
                     _1514 };
    assign _4380 = f_rx_sr[7:7];
    assign _4381 = { _1514,
                     _4380 };
    assign _4385 = f_rx_msb ? _4384 : _4381;
    assign _4375 = f_rx_sr[1:0];
    assign _4377 = { _4375,
                     _2831 };
    assign _4373 = f_rx_sr[7:6];
    assign _4374 = { _2831,
                     _4373 };
    assign _4378 = f_rx_msb ? _4377 : _4374;
    assign _4368 = f_rx_sr[2:0];
    assign _4370 = { _4368,
                     _2914 };
    assign _4366 = f_rx_sr[7:5];
    assign _4367 = { _2914,
                     _4366 };
    assign _4371 = f_rx_msb ? _4370 : _4367;
    assign _4361 = f_rx_sr[3:0];
    assign _4363 = { _4361,
                     _2437 };
    assign _4359 = f_rx_sr[7:4];
    assign _4360 = { _2437,
                     _4359 };
    assign _4364 = f_rx_msb ? _4363 : _4360;
    assign _4354 = f_rx_sr[4:0];
    assign _4356 = { _4354,
                     _1304 };
    assign _4352 = f_rx_sr[7:3];
    assign _4353 = { _1304,
                     _4352 };
    assign _4357 = f_rx_msb ? _4356 : _4353;
    assign _4347 = f_rx_sr[5:0];
    assign _4349 = { _4347,
                     _2759 };
    assign _4345 = f_rx_sr[7:2];
    assign _4346 = { _2759,
                     _4345 };
    assign _4350 = f_rx_msb ? _4349 : _4346;
    assign _4340 = f_rx_sr[6:0];
    assign _4342 = { _4340,
                     _1296 };
    assign _4338 = f_rx_sr[7:1];
    assign _4339 = { _1296,
                     _4338 };
    assign _4343 = f_rx_msb ? _4342 : _4339;
    assign _5516 = f_a_rx_op == _1519;
    assign _5518 = _5516 ? _3883 : f_rx_msb;
    assign _5514 = f_a_rx_op == _1518;
    assign _5520 = _5514 ? _1296 : _5518;
    assign _5521 = f_act_en ? _5520 : f_rx_msb;
    assign _182 = _5521;
    always @(posedge _376) begin
        if (_374)
            f_rx_msb <= _1296;
        else
            f_rx_msb <= _182;
    end
    assign _4336 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4331 = f_rx_n[2:0];
    assign _4332 = _1304 - _4331;
    always @* begin
        case (_4332)
        0:
            _4386 = _4336;
        1:
            _4386 = _4343;
        2:
            _4386 = _4350;
        3:
            _4386 = _4357;
        4:
            _4386 = _4364;
        5:
            _4386 = _4371;
        6:
            _4386 = _4378;
        default:
            _4386 = _4385;
        endcase
    end
    assign _5608 = _5590[3:0];
    assign _5607 = f_rx_sr[3:0];
    assign _5609 = { _5607,
                     _5608 };
    assign _5605 = _5590[1:0];
    assign _5604 = f_rx_sr[5:0];
    assign _5606 = { _5604,
                     _5605 };
    assign _5602 = _5590[0:0];
    assign _5601 = f_rx_sr[6:0];
    assign _5603 = { _5601,
                     _5602 };
    always @* begin
        case (_5569)
        0:
            _5610 = _5603;
        1:
            _5610 = _5606;
        2:
            _5610 = _5609;
        default:
            _5610 = _5590;
        endcase
    end
    assign _5598 = f_rx_sr[7:4];
    assign _5597 = _5590[3:0];
    assign _5599 = { _5597,
                     _5598 };
    assign _5595 = f_rx_sr[7:2];
    assign _5594 = _5590[1:0];
    assign _5596 = { _5594,
                     _5595 };
    assign _5592 = f_rx_sr[7:1];
    always @* begin
        case (_5569)
        0:
            _5589 = _2618;
        1:
            _5589 = _2619;
        2:
            _5589 = _2620;
        default:
            _5589 = _1525;
        endcase
    end
    assign _5582 = _5580[7:4];
    assign _5583 = { _2437,
                     _5582 };
    assign _5578 = _5576[7:2];
    assign _5579 = { _2759,
                     _5578 };
    assign _5574 = f_pins_s[7:1];
    assign _5575 = { _1296,
                     _5574 };
    assign _5572 = _5560[0:0];
    assign _5576 = _5572 ? _5575 : f_pins_s;
    assign _5571 = _5560[1:1];
    assign _5580 = _5571 ? _5579 : _5576;
    assign _5570 = _5560[2:2];
    assign _5584 = _5570 ? _5583 : _5580;
    assign _5590 = _5584 & _5589;
    assign _5591 = _5590[0:0];
    assign _5593 = { _5591,
                     _5592 };
    always @* begin
        case (_5569)
        0:
            _5600 = _5593;
        1:
            _5600 = _5596;
        2:
            _5600 = _5599;
        default:
            _5600 = _5590;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5611 = f_rx_sr;
        1:
            _5611 = _5600;
        2:
            _5611 = _5610;
        default:
            _5611 = f_rx_sr;
        endcase
    end
    assign _5612 = f_act_en ? _5611 : f_rx_sr;
    assign _183 = _5612;
    always @(posedge _376) begin
        if (_374)
            f_rx_sr <= _1527;
        else
            f_rx_sr <= _183;
    end
    assign _4387 = f_partial ? _4386 : f_rx_sr;
    always @(posedge _376) begin
        if (_374)
            f_eng_d <= _1527;
        else
            f_eng_d <= _4387;
    end
    assign _5509 = f_eng_wait & f_eng_push;
    assign _5713 = _5509 ? f_eng_wait : _1296;
    assign _5503 = ~ f_eng_wait;
    assign _5504 = _5503 & f_eng_push;
    assign _5711 = _5504 ? _3883 : f_eng_wait;
    assign _5700 = _5698[3:0];
    assign _5567 = _5563[4:3];
    assign _5625 = _1505[4:0];
    assign _5621 = _1575[3:0];
    assign _5623 = _5621 == _2377;
    assign _5618 = _1575[4:4];
    assign _5619 = ~ _5618;
    assign _5616 = _1575[5:5];
    assign _5614 = _1489 == _1304;
    assign _5615 = _1488 & _5614;
    assign _5617 = _5615 & _5616;
    assign _5620 = _5617 & _5619;
    assign _5624 = _5620 & _5623;
    assign _5626 = _5624 ? _5625 : _5563;
    assign _184 = _5626;
    always @(posedge _376) begin
        if (_374)
            _5563 <= _2914;
        else
            _5563 <= _184;
    end
    assign _5564 = _5563[2:0];
    assign _5560 = _5555[2:0];
    assign _5565 = _5560 == _5564;
    assign _5568 = _5565 ? _5567 : _2759;
    assign _5554 = _5546[39:35];
    assign _5553 = _5546[34:30];
    assign _5552 = _5546[29:25];
    assign _5551 = _5546[24:20];
    assign _5550 = _5546[19:15];
    assign _5549 = _5546[14:10];
    assign _5548 = _5546[9:5];
    assign _5640 = _1505[4:0];
    assign _5637 = _1575[2:0];
    assign _5639 = _5637 == _1304;
    assign _5641 = _5639 ? _5640 : _5545;
    assign _5642 = _5636 ? _5641 : _5545;
    assign _185 = _5642;
    always @(posedge _376) begin
        if (_374)
            _5545 <= _2914;
        else
            _5545 <= _185;
    end
    assign _5646 = _1505[4:0];
    assign _5643 = _1575[2:0];
    assign _5645 = _5643 == _3608;
    assign _5647 = _5645 ? _5646 : _5542;
    assign _5648 = _5636 ? _5647 : _5542;
    assign _186 = _5648;
    always @(posedge _376) begin
        if (_374)
            _5542 <= _2920;
        else
            _5542 <= _186;
    end
    assign _5652 = _1505[4:0];
    assign _5649 = _1575[2:0];
    assign _5651 = _5649 == _3614;
    assign _5653 = _5651 ? _5652 : _5539;
    assign _5654 = _5636 ? _5653 : _5539;
    assign _187 = _5654;
    always @(posedge _376) begin
        if (_374)
            _5539 <= _2926;
        else
            _5539 <= _187;
    end
    assign _5658 = _1505[4:0];
    assign _5655 = _1575[2:0];
    assign _5657 = _5655 == _3620;
    assign _5659 = _5657 ? _5658 : _5536;
    assign _5660 = _5636 ? _5659 : _5536;
    assign _188 = _5660;
    always @(posedge _376) begin
        if (_374)
            _5536 <= _2932;
        else
            _5536 <= _188;
    end
    assign _5664 = _1505[4:0];
    assign _5661 = _1575[2:0];
    assign _5663 = _5661 == _3626;
    assign _5665 = _5663 ? _5664 : _5533;
    assign _5666 = _5636 ? _5665 : _5533;
    assign _189 = _5666;
    always @(posedge _376) begin
        if (_374)
            _5533 <= _2938;
        else
            _5533 <= _189;
    end
    assign _5670 = _1505[4:0];
    assign _5667 = _1575[2:0];
    assign _5669 = _5667 == _3632;
    assign _5671 = _5669 ? _5670 : _5530;
    assign _5672 = _5636 ? _5671 : _5530;
    assign _190 = _5672;
    always @(posedge _376) begin
        if (_374)
            _5530 <= _2944;
        else
            _5530 <= _190;
    end
    assign _5676 = _1505[4:0];
    assign _5673 = _1575[2:0];
    assign _5675 = _5673 == _3638;
    assign _5677 = _5675 ? _5676 : _5527;
    assign _5678 = _5636 ? _5677 : _5527;
    assign _191 = _5678;
    always @(posedge _376) begin
        if (_374)
            _5527 <= _2950;
        else
            _5527 <= _191;
    end
    assign _5682 = _1505[4:0];
    assign _5679 = _1575[2:0];
    assign _5681 = _5679 == _3644;
    assign _5683 = _5681 ? _5682 : _5524;
    assign _5634 = _1575[3:3];
    assign _5635 = ~ _5634;
    assign _5632 = _1575[4:4];
    assign _5630 = _1575[5:5];
    assign _5628 = _1489 == _1304;
    assign _5629 = _1488 & _5628;
    assign _5631 = _5629 & _5630;
    assign _5633 = _5631 & _5632;
    assign _5636 = _5633 & _5635;
    assign _5684 = _5636 ? _5683 : _5524;
    assign _192 = _5684;
    always @(posedge _376) begin
        if (_374)
            _5524 <= _2956;
        else
            _5524 <= _192;
    end
    assign _5546 = { _5524,
                     _5527,
                     _5530,
                     _5533,
                     _5536,
                     _5539,
                     _5542,
                     _5545 };
    assign _5547 = _5546[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5555 = _5547;
        1:
            _5555 = _5548;
        2:
            _5555 = _5549;
        3:
            _5555 = _5550;
        4:
            _5555 = _5551;
        5:
            _5555 = _5552;
        6:
            _5555 = _5553;
        default:
            _5555 = _5554;
        endcase
    end
    assign _5556 = _5555[4:3];
    assign _5558 = _5556 == _2759;
    assign _5559 = ~ _5558;
    assign _5569 = _5559 ? _5556 : _5568;
    always @* begin
        case (_5569)
        0:
            _5697 = _2920;
        1:
            _5697 = _2926;
        2:
            _5697 = _2938;
        default:
            _5697 = _2962;
        endcase
    end
    assign _5692 = { gnd,
                     f_rx_n };
    assign _5698 = _5692 + _5697;
    assign _5699 = _2962 < _5698;
    assign _5702 = _5699 ? _2397 : _5700;
    assign _5688 = f_a_rx_op == _1577;
    assign _5690 = _5688 ? _2437 : f_rx_n;
    assign _5686 = f_a_rx_op == _1519;
    assign _5703 = _5686 ? _5702 : _5690;
    assign _5685 = f_a_rx_op == _1518;
    assign _5704 = _5685 ? _5702 : _5703;
    assign _5705 = f_act_en ? _5704 : f_rx_n;
    assign _193 = _5705;
    always @(posedge _376) begin
        if (_374)
            f_rx_n <= _2437;
        else
            f_rx_n <= _193;
    end
    assign _3754 = f_rx_n == _2437;
    assign _3755 = ~ _3754;
    assign _2614 = _899[102:100];
    assign _2613 = _893[102:100];
    assign _2612 = _887[102:100];
    assign _2611 = _399[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2611;
        1:
            f_w_rx_pin = _2612;
        2:
            f_w_rx_pin = _2613;
        default:
            f_w_rx_pin = _2614;
        endcase
    end
    assign _3747 = f_w_rx_pin[0:0];
    assign _3746 = ~ f_entry_now;
    assign f_partial = _3746 & _3747;
    assign _3749 = ~ f_partial;
    assign _3756 = _3749 | _3755;
    assign _2606 = _899[97:96];
    assign _2605 = _893[97:96];
    assign _2604 = _887[97:96];
    assign _2603 = _399[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2603;
        1:
            f_w_rx_op = _2604;
        2:
            f_w_rx_op = _2605;
        default:
            f_w_rx_op = _2606;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2759 : f_w_rx_op;
    assign _3744 = f_a_rx_op == _1577;
    assign _3745 = f_act_en & _3744;
    assign _3757 = _3745 & _3756;
    always @(posedge _376) begin
        if (_374)
            f_eng_push <= _1296;
        else
            f_eng_push <= _3757;
    end
    assign _3766 = f_eng_wait | f_eng_push;
    assign _3763 = _3698 | _3701;
    assign _3764 = ~ _3763;
    assign _3762 = ~ _3662;
    assign _3765 = _3762 & _3764;
    assign _3767 = _3765 & _3766;
    assign _5714 = _3767 ? _5713 : _5711;
    assign _5124 = _1438[6:6];
    always @(posedge _376) begin
        if (_374)
            _5708 <= _1296;
        else
            _5708 <= f_viol_now;
    end
    assign _194 = _5708;
    assign _5709 = _194 & _5124;
    assign _195 = _5709;
    assign _5716 = _195 ? _1296 : _5714;
    assign _196 = _5716;
    always @(posedge _376) begin
        if (_374)
            f_eng_wait <= _1296;
        else
            f_eng_wait <= _196;
    end
    assign _5722 = f_eng_wait ? _5507 : f_eng_d;
    assign _5500 = _3698 & _3701;
    assign _5720 = _5500 ? _3698 : _1296;
    assign _3699 = _1898 & _1640;
    assign _3700 = ~ _3699;
    assign _3701 = _1940 & _3700;
    assign _5494 = ~ _3698;
    assign _5495 = _5494 & _3701;
    assign _5718 = _5495 ? _3883 : _3698;
    assign _5721 = _3705 ? _5720 : _5718;
    assign _197 = _5721;
    always @(posedge _376) begin
        if (_374)
            _3698 <= _1296;
        else
            _3698 <= _197;
    end
    assign _3704 = _3698 | _3701;
    assign _3703 = ~ _3662;
    assign _3705 = _3703 & _3704;
    assign _5724 = _3705 ? _5723 : _5722;
    assign _5725 = _3662 ? g_byte : _5724;
    assign _198 = _5725;
    assign _199 = _198;
    assign _4401 = { gnd,
                     _199 };
    assign _5726 = _5216 ? _1505 : _4399;
    assign _200 = _5726;
    always @(posedge _376) begin
        if (_374)
            _4399 <= _1527;
        else
            _4399 <= _200;
    end
    assign _5727 = _1575[15:15];
    assign _5215 = _1489 == _3626;
    assign _5216 = _1488 & _5215;
    assign _5728 = _5216 ? _5727 : _4396;
    assign _201 = _5728;
    always @(posedge _376) begin
        if (_374)
            _4396 <= _1296;
        else
            _4396 <= _201;
    end
    assign _4400 = { _4396,
                     _4399 };
    assign _4402 = _316 ? _4401 : _4400;
    always @(posedge _376) begin
        if (_374)
            _4416 <= _4598;
        else
            if (_4415)
                _4416 <= _4402;
    end
    assign _6543 = _4393 + _2920;
    assign _6540 = ~ f_tx_empty;
    assign _3874 = ~ _1640;
    assign _3875 = _1898 & _3874;
    assign _3876 = ~ _3875;
    assign _3877 = _3873 & _3876;
    assign _3858 = ~ _2010;
    assign _3859 = _2265 & _3858;
    assign _3860 = ~ _3859;
    assign _3856 = ~ _3855;
    assign _3849 = g_bitpos == _1304;
    assign _2211 = _2203[4:2];
    assign _6148 = g_run + _3608;
    assign _6149 = _3950 ? _6148 : _1304;
    assign _6144 = g_run + _3608;
    assign _6140 = _3950 == g_last;
    assign _6138 = g_run == _1304;
    assign _6139 = ~ _6138;
    assign _6141 = _6139 & _6140;
    assign _6145 = _6141 ? _6144 : _3608;
    assign _6136 = _2204 == _1519;
    assign _6150 = _6136 ? _6149 : _6145;
    assign _6151 = _3959 ? _6134 : _6150;
    assign _6130 = g_run + _3608;
    assign _6131 = _5250 ? _6130 : _1304;
    assign _6126 = g_run + _3608;
    assign _6122 = _5250 == g_last;
    assign _6120 = g_run == _1304;
    assign _6121 = ~ _6120;
    assign _6123 = _6121 & _6122;
    assign _6127 = _6123 ? _6126 : _3608;
    assign _6118 = _2204 == _1519;
    assign _6132 = _6118 ? _6131 : _6127;
    assign _5748 = _5747 ? _5745 : g_lim_0;
    assign _5749 = g_len_cap_0 ? _5748 : g_lim_0;
    assign _202 = _5749;
    always @(posedge _376) begin
        if (_374)
            g_lim_0 <= _1527;
        else
            g_lim_0 <= _202;
    end
    assign _2233 = { _1527,
                     g_lim_0 };
    assign _5757 = _311[0:0];
    assign _5758 = ~ _5757;
    assign _5753 = _1575[4:0];
    assign _5755 = _5753 == _3034;
    assign _5750 = _1575[5:5];
    assign _5752 = _5750 == _1296;
    assign _5756 = _5752 & _5755;
    assign _5759 = _5756 & _5758;
    assign _5760 = _5759 ? _1505 : _2227;
    assign _5761 = _4126 ? _5760 : _2227;
    assign _203 = _5761;
    always @(posedge _376) begin
        if (_374)
            _2227 <= _1527;
        else
            _2227 <= _203;
    end
    assign _5769 = _311[0:0];
    assign _5770 = ~ _5769;
    assign _5765 = _1575[4:0];
    assign _5767 = _5765 == _3040;
    assign _5762 = _1575[5:5];
    assign _5764 = _5762 == _1296;
    assign _5768 = _5764 & _5767;
    assign _5771 = _5768 & _5770;
    assign _5772 = _5771 ? _1505 : _2224;
    assign _5773 = _4126 ? _5772 : _2224;
    assign _204 = _5773;
    always @(posedge _376) begin
        if (_374)
            _2224 <= _1527;
        else
            _2224 <= _204;
    end
    assign _2228 = { _2224,
                     _2227 };
    assign _4968 = g_sr_0[14:0];
    assign _4969 = { _4968,
                     _3950 };
    assign _5774 = _2214 ? _4969 : g_sr_0;
    assign _5775 = _3959 ? g_sr_0 : _5774;
    assign _5776 = _2200 ? _5775 : g_sr_0;
    assign _5778 = _3911 ? _1418 : _5776;
    assign _205 = _5778;
    always @(posedge _376) begin
        if (_374)
            g_sr_0 <= _1418;
        else
            g_sr_0 <= _205;
    end
    assign _5740 = g_sr_0[3:0];
    assign _5786 = _311[0:0];
    assign _5787 = ~ _5786;
    assign _5782 = _1575[4:0];
    assign _5784 = _5782 == _3052;
    assign _5779 = _1575[5:5];
    assign _5781 = _5779 == _1296;
    assign _5785 = _5781 & _5784;
    assign _5788 = _5785 & _5787;
    assign _5789 = _5788 ? _1505 : _5738;
    assign _5790 = _4126 ? _5789 : _5738;
    assign _206 = _5790;
    always @(posedge _376) begin
        if (_374)
            _5738 <= _1527;
        else
            _5738 <= _206;
    end
    assign _5739 = _5738[3:0];
    assign _5741 = _5739 < _5740;
    assign _5742 = _5741 ? _5739 : _5740;
    assign _5744 = { _1296,
                     _5742,
                     _1304 };
    assign _2245 = _2244[5:0];
    assign _5734 = { _2759,
                     _2245 };
    assign _5745 = _5734 + _5744;
    assign _5746 = { _1527,
                     _5745 };
    assign _5747 = _5746 < _2228;
    assign _5816 = _5747 ? _3883 : g_len_known_0;
    assign _5798 = g_cnt[5:0];
    assign _5803 = _5798 == _5802;
    assign _5794 = g_cnt[15:6];
    assign _5796 = _5794 == _1308;
    assign _5792 = ~ _4963;
    assign _5791 = _2244[7:7];
    assign _5793 = _5791 & _5792;
    assign _5797 = _5793 & _5796;
    assign _5804 = _5797 & _5803;
    assign _5806 = _5804 ? _3883 : g_len_cap_0;
    assign _5807 = _2236 ? _5806 : g_len_cap_0;
    assign _5808 = _2214 ? _5807 : g_len_cap_0;
    assign _5809 = _3959 ? g_len_cap_0 : _5808;
    assign _5810 = _2200 ? _5809 : g_len_cap_0;
    assign _5812 = g_len_cap_0 ? _1296 : _5810;
    assign _5814 = _3911 ? _1296 : _5812;
    assign _207 = _5814;
    always @(posedge _376) begin
        if (_374)
            g_len_cap_0 <= _1296;
        else
            g_len_cap_0 <= _207;
    end
    assign _5817 = g_len_cap_0 ? _5816 : g_len_known_0;
    assign _5819 = _3911 ? _1296 : _5817;
    assign _208 = _5819;
    always @(posedge _376) begin
        if (_374)
            g_len_known_0 <= _1296;
        else
            g_len_known_0 <= _208;
    end
    assign _2234 = g_len_known_0 ? _2233 : _2228;
    assign _6110 = g_cnt + _7318;
    assign _6111 = _2236 ? _6110 : _6108;
    assign _6112 = _2214 ? _6111 : _6108;
    assign _6085 = _3959 ? _6084 : _3950;
    assign _5247 = _5239[7:7];
    assign _5246 = _5239[6:6];
    assign _5245 = _5239[5:5];
    assign _5244 = _5239[4:4];
    assign _5243 = _5239[3:3];
    assign _5242 = _5239[2:2];
    assign _5241 = _5239[1:1];
    assign _5237 = _5229[7:7];
    assign _5236 = _5229[6:6];
    assign _5235 = _5229[5:5];
    assign _5234 = _5229[4:4];
    assign _5233 = _5229[3:3];
    assign _5232 = _5229[2:2];
    assign _5231 = _5229[1:1];
    assign _2883 = _349[127:120];
    assign _2882 = _349[119:112];
    assign _2881 = _349[111:104];
    assign _2880 = _349[103:96];
    assign _2879 = _349[95:88];
    assign _2878 = _349[87:80];
    assign _2877 = _349[79:72];
    assign _2876 = _349[71:64];
    assign _2875 = _349[63:56];
    assign _2874 = _349[55:48];
    assign _2873 = _349[47:40];
    assign _2872 = _349[39:32];
    assign _2871 = _349[31:24];
    assign _2870 = _349[23:16];
    assign _2869 = _349[15:8];
    assign _2868 = _349[7:0];
    always @* begin
        case (_1965)
        0:
            _2359 = f_pkt_wa0;
        1:
            _2359 = f_pkt_wa1;
        2:
            _2359 = _2358;
        default:
            _2359 = _2358;
        endcase
    end
    assign _2522 = f_pkt_addr0[11:0];
    assign _5820 = f_pkt_addr0[11:0];
    assign _5821 = f_pkt_acc0 ? _5820 : f_pkt_wa0;
    assign _209 = _5821;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wa0 <= _1534;
        else
            f_pkt_wa0 <= _209;
    end
    assign _2523 = f_pkt_tx_req0 ? _2522 : f_pkt_wa0;
    assign _2519 = f_pkt_addr1[11:0];
    assign _5822 = f_pkt_addr1[11:0];
    assign _5823 = f_pkt_acc1 ? _5822 : f_pkt_wa1;
    assign _210 = _5823;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wa1 <= _1534;
        else
            f_pkt_wa1 <= _210;
    end
    assign _2520 = f_pkt_tx_req1 ? _2519 : f_pkt_wa1;
    assign _5824 = _1627 ? _1613 : _2358;
    assign _211 = _5824;
    always @(posedge _376) begin
        if (_374)
            _2358 <= _1534;
        else
            _2358 <= _211;
    end
    assign _2521 = f_pkt_g1 ? _2520 : _2358;
    assign _2524 = f_pkt_g0 ? _2523 : _2521;
    assign _2525 = f_rmw_go ? _2359 : _2524;
    assign _5825 = _2525[3:0];
    assign _212 = _5825;
    always @(posedge _376) begin
        if (_374)
            _2867 <= _2437;
        else
            _2867 <= _212;
    end
    always @* begin
        case (_2867)
        0:
            _2884 = _2868;
        1:
            _2884 = _2869;
        2:
            _2884 = _2870;
        3:
            _2884 = _2871;
        4:
            _2884 = _2872;
        5:
            _2884 = _2873;
        6:
            _2884 = _2874;
        7:
            _2884 = _2875;
        8:
            _2884 = _2876;
        9:
            _2884 = _2877;
        10:
            _2884 = _2878;
        11:
            _2884 = _2879;
        12:
            _2884 = _2880;
        13:
            _2884 = _2881;
        14:
            _2884 = _2882;
        default:
            _2884 = _2883;
        endcase
    end
    assign _5829 = _2463 ? _2884 : _5828;
    assign _213 = _5829;
    always @(posedge _376) begin
        if (_374)
            _5828 <= _1527;
        else
            _5828 <= _213;
    end
    assign _214 = _5828;
    assign _5224 = ~ _2010;
    assign _5225 = _2265 & _5224;
    assign _5226 = _5225 ? _214 : _4604;
    assign _215 = _2458;
    assign _3854 = ~ _215;
    assign _3852 = ~ _2010;
    assign _3853 = _2265 & _3852;
    assign _3855 = _3853 ? _3854 : f_tx_empty;
    assign _5228 = _3855 ? _1525 : _5226;
    assign _5836 = g_byte[7:1];
    assign _5837 = { _3950,
                     _5836 };
    assign _5834 = g_byte[6:0];
    assign _5835 = { _5834,
                     _3950 };
    assign _5838 = _5223 ? _5837 : _5835;
    assign _5839 = _2249 ? _5838 : _5833;
    assign _5840 = _2236 ? _5839 : _5833;
    assign _5841 = _2214 ? _5840 : _5833;
    assign _5842 = _3959 ? _5833 : _5841;
    assign _5830 = g_data_left ? _5229 : g_byte;
    assign _5831 = _2213 ? g_byte : _5830;
    assign _5832 = _2289 ? _5831 : g_byte;
    assign _5833 = _2281 ? _5832 : g_byte;
    assign _5843 = _2200 ? _5842 : _5833;
    assign _216 = _5843;
    always @(posedge _376) begin
        if (_374)
            g_byte <= _1527;
        else
            g_byte <= _216;
    end
    assign _5229 = _3850 ? _5228 : g_byte;
    assign _5230 = _5229[0:0];
    assign _5238 = { _5230,
                     _5231,
                     _5232,
                     _5233,
                     _5234,
                     _5235,
                     _5236,
                     _5237 };
    assign _5223 = _2009[5:5];
    assign _5239 = _5223 ? _5229 : _5238;
    assign _5240 = _5239[0:0];
    assign _5851 = g_bitpos + _3608;
    assign _5852 = _2249 ? _5851 : _5849;
    assign _5853 = _2236 ? _5852 : _5849;
    assign _5854 = _2214 ? _5853 : _5849;
    assign _5855 = _3959 ? _5849 : _5854;
    assign _5845 = g_bitpos + _3608;
    assign _5846 = g_data_left ? _5845 : g_bitpos;
    assign _5847 = _2213 ? g_bitpos : _5846;
    assign _5848 = _2289 ? _5847 : g_bitpos;
    assign _5849 = _2281 ? _5848 : g_bitpos;
    assign _5856 = _2200 ? _5855 : _5849;
    assign _5858 = _3911 ? _1304 : _5856;
    assign _217 = _5858;
    always @(posedge _376) begin
        if (_374)
            g_bitpos <= _1304;
        else
            g_bitpos <= _217;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5248 = _5240;
        1:
            _5248 = _5241;
        2:
            _5248 = _5242;
        3:
            _5248 = _5243;
        4:
            _5248 = _5244;
        5:
            _5248 = _5245;
        6:
            _5248 = _5246;
        default:
            _5248 = _5247;
        endcase
    end
    assign _5057 = _2009[7:7];
    assign _5869 = _311[0:0];
    assign _5870 = ~ _5869;
    assign _5865 = _1575[4:0];
    assign _5867 = _5865 == _2986;
    assign _5862 = _1575[5:5];
    assign _5864 = _5862 == _1296;
    assign _5868 = _5864 & _5867;
    assign _5871 = _5868 & _5870;
    assign _5872 = _5871 ? _1505 : _5861;
    assign _5873 = _4126 ? _5872 : _5861;
    assign _218 = _5873;
    always @(posedge _376) begin
        if (_374)
            _5861 <= _1527;
        else
            _5861 <= _218;
    end
    assign _5884 = _311[0:0];
    assign _5885 = ~ _5884;
    assign _5880 = _1575[4:0];
    assign _5882 = _5880 == _2992;
    assign _5877 = _1575[5:5];
    assign _5879 = _5877 == _1296;
    assign _5883 = _5879 & _5882;
    assign _5886 = _5883 & _5885;
    assign _5887 = _5886 ? _1505 : _5876;
    assign _5888 = _4126 ? _5887 : _5876;
    assign _219 = _5888;
    always @(posedge _376) begin
        if (_374)
            _5876 <= _1527;
        else
            _5876 <= _219;
    end
    assign _5899 = _311[0:0];
    assign _5900 = ~ _5899;
    assign _5895 = _1575[4:0];
    assign _5897 = _5895 == _2998;
    assign _5892 = _1575[5:5];
    assign _5894 = _5892 == _1296;
    assign _5898 = _5894 & _5897;
    assign _5901 = _5898 & _5900;
    assign _5902 = _5901 ? _1505 : _5891;
    assign _5903 = _4126 ? _5902 : _5891;
    assign _220 = _5903;
    always @(posedge _376) begin
        if (_374)
            _5891 <= _1527;
        else
            _5891 <= _220;
    end
    assign _5914 = _311[0:0];
    assign _5915 = ~ _5914;
    assign _5910 = _1575[4:0];
    assign _5912 = _5910 == _3004;
    assign _5907 = _1575[5:5];
    assign _5909 = _5907 == _1296;
    assign _5913 = _5909 & _5912;
    assign _5916 = _5913 & _5915;
    assign _5917 = _5916 ? _1505 : _5906;
    assign _5918 = _4126 ? _5917 : _5906;
    assign _221 = _5918;
    always @(posedge _376) begin
        if (_374)
            _5906 <= _1527;
        else
            _5906 <= _221;
    end
    assign _6079 = { _5906,
                     _5891,
                     _5876,
                     _5861 };
    assign _6072 = g_crc[30:0];
    assign _6074 = { _6072,
                     _1296 };
    assign _6065 = g_crc[31:31];
    assign _6066 = _3950 ^ _6065;
    assign _6068 = _6066 ? _6045 : _1494;
    assign _6062 = g_crc[30:0];
    assign _6064 = { _6062,
                     _1296 };
    assign _6069 = _6064 ^ _6068;
    assign _5926 = _311[0:0];
    assign _5927 = ~ _5926;
    assign _5922 = _1575[4:0];
    assign _5924 = _5922 == _3046;
    assign _5919 = _1575[5:5];
    assign _5921 = _5919 == _1296;
    assign _5925 = _5921 & _5924;
    assign _5928 = _5925 & _5927;
    assign _5929 = _5928 ? _1505 : _5801;
    assign _5930 = _4126 ? _5929 : _5801;
    assign _222 = _5930;
    always @(posedge _376) begin
        if (_374)
            _5801 <= _1527;
        else
            _5801 <= _222;
    end
    assign _5802 = _5801[5:0];
    assign _6058 = g_cnt[5:0];
    assign _6059 = _6058 < _5802;
    assign _6060 = ~ _6059;
    assign _6053 = g_cnt[15:6];
    assign _6055 = _6053 == _1308;
    assign _6056 = ~ _6055;
    assign _5938 = _311[0:0];
    assign _5939 = ~ _5938;
    assign _5934 = _1575[4:0];
    assign _5936 = _5934 == _2956;
    assign _5931 = _1575[5:5];
    assign _5933 = _5931 == _1296;
    assign _5937 = _5933 & _5936;
    assign _5940 = _5937 & _5939;
    assign _5941 = _5940 ? _1505 : _2244;
    assign _5942 = _4126 ? _5941 : _2244;
    assign _223 = _5942;
    always @(posedge _376) begin
        if (_374)
            _2244 <= _1527;
        else
            _2244 <= _223;
    end
    assign _4963 = _2244[6:6];
    assign _6052 = ~ _4963;
    assign _6057 = _6052 | _6056;
    assign _6061 = _6057 | _6060;
    assign _6070 = _6061 ? _6069 : _6051;
    assign _6071 = _2236 ? _6070 : _6051;
    assign _5953 = _311[0:0];
    assign _5954 = ~ _5953;
    assign _5949 = _1575[4:0];
    assign _5951 = _5949 == _2950;
    assign _5946 = _1575[5:5];
    assign _5948 = _5946 == _1296;
    assign _5952 = _5948 & _5951;
    assign _5955 = _5952 & _5954;
    assign _5956 = _5955 ? _1505 : _5945;
    assign _5957 = _4126 ? _5956 : _5945;
    assign _224 = _5957;
    always @(posedge _376) begin
        if (_374)
            _5945 <= _1527;
        else
            _5945 <= _224;
    end
    assign _5972 = _5945[5:0];
    assign _5967 = g_left - _4936;
    assign _5968 = _5052 ? _5967 : _5965;
    assign _5969 = _2214 ? _5968 : _5965;
    assign _5970 = _3959 ? _5965 : _5969;
    assign _5961 = g_left - _4936;
    assign _5962 = g_data_left ? g_left : _5961;
    assign _5963 = _2213 ? g_left : _5962;
    assign _5964 = _2289 ? _5963 : g_left;
    assign _5965 = _2281 ? _5964 : g_left;
    assign _5971 = _2200 ? _5970 : _5965;
    assign _5973 = _5959 ? _5972 : _5971;
    assign _5975 = _3911 ? _2831 : _5973;
    assign _225 = _5975;
    always @(posedge _376) begin
        if (_374)
            g_left <= _2831;
        else
            g_left <= _225;
    end
    assign _2287 = g_left == _2831;
    assign _2288 = ~ _2287;
    assign _5050 = ~ g_data_left;
    assign _5049 = _2200 & _2214;
    assign _5051 = _5049 & _5050;
    assign _5052 = _5051 & _2288;
    assign _6075 = _5052 ? _6074 : _6071;
    assign _2214 = ~ _2213;
    assign _6076 = _2214 ? _6075 : _6051;
    assign _6077 = _3959 ? _6051 : _6076;
    assign _5986 = _311[0:0];
    assign _5987 = ~ _5986;
    assign _5982 = _1575[4:0];
    assign _5984 = _5982 == _2962;
    assign _5979 = _1575[5:5];
    assign _5981 = _5979 == _1296;
    assign _5985 = _5981 & _5984;
    assign _5988 = _5985 & _5987;
    assign _5989 = _5988 ? _1505 : _5978;
    assign _5990 = _4126 ? _5989 : _5978;
    assign _226 = _5990;
    always @(posedge _376) begin
        if (_374)
            _5978 <= _1527;
        else
            _5978 <= _226;
    end
    assign _6001 = _311[0:0];
    assign _6002 = ~ _6001;
    assign _5997 = _1575[4:0];
    assign _5999 = _5997 == _2968;
    assign _5994 = _1575[5:5];
    assign _5996 = _5994 == _1296;
    assign _6000 = _5996 & _5999;
    assign _6003 = _6000 & _6002;
    assign _6004 = _6003 ? _1505 : _5993;
    assign _6005 = _4126 ? _6004 : _5993;
    assign _227 = _6005;
    always @(posedge _376) begin
        if (_374)
            _5993 <= _1527;
        else
            _5993 <= _227;
    end
    assign _6016 = _311[0:0];
    assign _6017 = ~ _6016;
    assign _6012 = _1575[4:0];
    assign _6014 = _6012 == _2974;
    assign _6009 = _1575[5:5];
    assign _6011 = _6009 == _1296;
    assign _6015 = _6011 & _6014;
    assign _6018 = _6015 & _6017;
    assign _6019 = _6018 ? _1505 : _6008;
    assign _6020 = _4126 ? _6019 : _6008;
    assign _228 = _6020;
    always @(posedge _376) begin
        if (_374)
            _6008 <= _1527;
        else
            _6008 <= _228;
    end
    assign _6031 = _311[0:0];
    assign _6032 = ~ _6031;
    assign _6027 = _1575[4:0];
    assign _6029 = _6027 == _2980;
    assign _6024 = _1575[5:5];
    assign _6026 = _6024 == _1296;
    assign _6030 = _6026 & _6029;
    assign _6033 = _6030 & _6032;
    assign _6034 = _6033 ? _1505 : _6023;
    assign _6035 = _4126 ? _6034 : _6023;
    assign _229 = _6035;
    always @(posedge _376) begin
        if (_374)
            _6023 <= _1527;
        else
            _6023 <= _229;
    end
    assign _6045 = { _6023,
                     _6008,
                     _5993,
                     _5978 };
    assign _6042 = g_crc[31:31];
    assign _6043 = _5250 ^ _6042;
    assign _6046 = _6043 ? _6045 : _1494;
    assign _6039 = g_crc[30:0];
    assign _6041 = { _6039,
                     _1296 };
    assign _6047 = _6041 ^ _6046;
    assign _6036 = g_crc[30:0];
    assign _6038 = { _6036,
                     _1296 };
    assign _6048 = g_data_left ? _6047 : _6038;
    assign _6049 = _2213 ? g_crc : _6048;
    assign _6050 = _2289 ? _6049 : g_crc;
    assign _6051 = _2281 ? _6050 : g_crc;
    assign _6078 = _2200 ? _6077 : _6051;
    assign _6080 = _3911 ? _6079 : _6078;
    assign _6082 = _3670 ? _1494 : _6080;
    assign _230 = _6082;
    always @(posedge _376) begin
        if (_374)
            g_crc <= _1494;
        else
            g_crc <= _230;
    end
    assign _5056 = g_crc[31:31];
    assign _5058 = _5056 ^ _5057;
    assign _5249 = g_data_left ? _5248 : _5058;
    assign _5250 = _2213 ? _3956 : _5249;
    assign _6083 = _2289 ? _5250 : g_last;
    assign _6084 = _2281 ? _6083 : g_last;
    assign _6086 = _2200 ? _6085 : _6084;
    assign _6088 = _3911 ? _3883 : _6086;
    assign _231 = _6088;
    always @(posedge _376) begin
        if (_374)
            g_last <= vdd;
        else
            g_last <= _231;
    end
    assign _3955 = ~ g_last;
    assign _3952 = _2204 == _1518;
    assign _3956 = _3952 ? _3955 : gnd;
    assign _6090 = _2038 == _1518;
    assign _6091 = _6090 ? _2028 : g_prev;
    assign _6092 = _2200 ? _6091 : g_prev;
    assign _6094 = _3911 ? _3883 : _6092;
    assign _232 = _6094;
    always @(posedge _376) begin
        if (_374)
            g_prev <= vdd;
        else
            g_prev <= _232;
    end
    assign _3949 = _2028 == g_prev;
    assign _6095 = _2127 ? _2028 : _3945;
    assign _6096 = _2200 ? _3945 : _6095;
    assign _233 = _6096;
    always @(posedge _376) begin
        if (_374)
            _3945 <= _1296;
        else
            _3945 <= _233;
    end
    assign _3941 = ~ _2127;
    assign _6098 = _2127 ? _3883 : _3939;
    assign _6100 = _2200 ? _1296 : _6098;
    assign _6102 = _3911 ? _1296 : _6100;
    assign _234 = _6102;
    always @(posedge _376) begin
        if (_374)
            _3939 <= _1296;
        else
            _3939 <= _234;
    end
    assign _3935 = ~ _2012;
    assign _3936 = _2040 & _3935;
    assign _3940 = _3936 & _3939;
    assign _3942 = _3940 & _3941;
    assign _3946 = _3942 ? _3945 : _2028;
    assign _3934 = _2038 == _1518;
    assign _3950 = _3934 ? _3949 : _3946;
    assign _3957 = _3950 == _3956;
    assign _3958 = ~ _3957;
    assign _3959 = _2213 & _3958;
    assign _6113 = _3959 ? _6108 : _6112;
    assign _6104 = g_cnt + _7318;
    assign _6105 = g_data_left ? _6104 : g_cnt;
    assign _6106 = _2213 ? g_cnt : _6105;
    assign _6107 = _2289 ? _6106 : g_cnt;
    assign _6108 = _2281 ? _6107 : g_cnt;
    assign _6114 = _2200 ? _6113 : _6108;
    assign _6116 = _3911 ? _1418 : _6114;
    assign _235 = _6116;
    always @(posedge _376) begin
        if (_374)
            g_cnt <= _1418;
        else
            g_cnt <= _235;
    end
    assign g_data_left = g_cnt < _2234;
    assign _2282 = _2213 | g_data_left;
    assign _2289 = _2282 | _2288;
    assign _6133 = _2289 ? _6132 : g_run;
    assign _6134 = _2281 ? _6133 : g_run;
    assign _6152 = _2200 ? _6151 : _6134;
    assign _6154 = _3911 ? _1304 : _6152;
    assign _236 = _6154;
    always @(posedge _376) begin
        if (_374)
            g_run <= _1304;
        else
            g_run <= _236;
    end
    assign _2212 = g_run == _2211;
    assign _6162 = _311[0:0];
    assign _6163 = ~ _6162;
    assign _6158 = _1575[4:0];
    assign _6160 = _6158 == _2944;
    assign _6155 = _1575[5:5];
    assign _6157 = _6155 == _1296;
    assign _6161 = _6157 & _6160;
    assign _6164 = _6161 & _6163;
    assign _6165 = _6164 ? _1505 : _2203;
    assign _6166 = _4126 ? _6165 : _2203;
    assign _237 = _6166;
    always @(posedge _376) begin
        if (_374)
            _2203 <= _1527;
        else
            _2203 <= _237;
    end
    assign _2204 = _2203[1:0];
    assign _2206 = _2204 == _2759;
    assign _2207 = ~ _2206;
    assign _2213 = _2207 & _2212;
    assign _3846 = ~ _2213;
    assign _3847 = _3846 & g_data_left;
    assign _3850 = _3847 & _3849;
    assign _2196 = ~ _2190;
    assign _2197 = _2193 & _2196;
    always @(posedge _376) begin
        if (_374)
            _2193 <= _1296;
        else
            _2193 <= _2190;
    end
    assign _2194 = ~ _2193;
    assign _2186 = _403[7:7];
    assign _2185 = _403[6:6];
    assign _2184 = _403[5:5];
    assign _2183 = _403[4:4];
    assign _2182 = _403[3:3];
    assign _2181 = _403[2:2];
    assign _2180 = _403[1:1];
    assign _2179 = _403[0:0];
    assign _2178 = _2015[2:0];
    always @* begin
        case (_2178)
        0:
            _2187 = _2179;
        1:
            _2187 = _2180;
        2:
            _2187 = _2181;
        3:
            _2187 = _2182;
        4:
            _2187 = _2183;
        5:
            _2187 = _2184;
        6:
            _2187 = _2185;
        default:
            _2187 = _2186;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _2190 <= _1296;
        else
            _2190 <= _2187;
    end
    assign _2195 = _2190 & _2194;
    assign _2177 = _2009[2:2];
    assign _2198 = _2177 ? _2197 : _2195;
    assign _2277 = g_ph == _1418;
    assign _2274 = ~ _2153;
    assign _2146 = ~ g_hoff;
    assign _2123 = _2120[17:0];
    assign _2117 = _2057 + _2059;
    always @(posedge _376) begin
        if (_374)
            _2120 <= _1752;
        else
            _2120 <= _2117;
    end
    assign _2121 = _2120[18:18];
    assign _2122 = ~ _2121;
    assign _2124 = { _2122,
                     _2123 };
    assign _2115 = _2107[17:0];
    assign _2113 = _2107[18:18];
    assign _2114 = ~ _2113;
    assign _2116 = { _2114,
                     _2115 };
    assign _2125 = _2116 < _2124;
    assign _2110 = _2107[17:0];
    assign _2105 = ~ _2085;
    assign _2104 = ~ _2103;
    assign _2106 = _2104 & _2105;
    assign _2100 = { gnd,
                     g_ph };
    assign _2093 = g_ph == _1418;
    assign _2094 = { _2093,
                     _2093 };
    assign _2095 = { _2094,
                     _2094 };
    assign _2096 = { _2095,
                     _2095 };
    assign _2097 = { _2096,
                     _2096 };
    assign _2098 = { _2097,
                     _2093 };
    assign _2091 = { gnd,
                     _2090 };
    assign _2099 = _2091 | _2098;
    assign _2084 = ~ _2083;
    assign _6247 = ~ g_hoff;
    assign _6244 = _2037 & _2035;
    assign _6245 = _6244 & _2040;
    assign _6246 = _6245 ? _2083 : g_hoff;
    assign _2149 = _2133 < g_ph;
    assign _2150 = ~ _2149;
    assign _2090 = g_ph - _7318;
    assign _6230 = g_ph + _7318;
    assign _6231 = _2153 ? _6230 : g_ph;
    assign _6232 = _2147 ? _2090 : _6231;
    assign _6234 = _2043 ? _1418 : _6232;
    assign _6236 = _6234 + _7318;
    assign _6213 = _6209 == _1373;
    assign _6205 = { gnd,
                     _2054 };
    always @(posedge _376) begin
        if (_374)
            _6208 <= _1373;
        else
            _6208 <= _6205;
    end
    assign _6199 = { gnd,
                     _2054 };
    assign _6201 = _6199 - _5367;
    always @(posedge _376) begin
        if (_374)
            _6204 <= _1373;
        else
            _6204 <= _6201;
    end
    assign _6177 = _311[0:0];
    assign _6178 = ~ _6177;
    assign _6173 = _1575[4:0];
    assign _6175 = _6173 == _2926;
    assign _6170 = _1575[5:5];
    assign _6172 = _6170 == _1296;
    assign _6176 = _6172 & _6175;
    assign _6179 = _6176 & _6178;
    assign _6180 = _6179 ? _1505 : _6169;
    assign _6181 = _4126 ? _6180 : _6169;
    assign _238 = _6181;
    always @(posedge _376) begin
        if (_374)
            _6169 <= _1527;
        else
            _6169 <= _238;
    end
    assign _6217 = { gnd,
                     _6169 };
    assign _6219 = _6218[7:0];
    assign _6220 = _6215 ? _6219 : _6190;
    assign _6221 = _6187 ? _6220 : _6190;
    assign _6223 = _3911 ? _1527 : _6221;
    assign _239 = _6223;
    always @(posedge _376) begin
        if (_374)
            _6190 <= _1527;
        else
            _6190 <= _239;
    end
    assign _6216 = { gnd,
                     _6190 };
    assign _6218 = _6216 + _6217;
    assign _6224 = _6218[8:8];
    assign _6225 = _6215 ? _6224 : g_extra_0;
    assign _6226 = _6187 ? _6225 : g_extra_0;
    assign _6228 = _3911 ? _1296 : _6226;
    assign _240 = _6228;
    always @(posedge _376) begin
        if (_374)
            g_extra_0 <= _1296;
        else
            g_extra_0 <= _240;
    end
    assign _6209 = g_extra_0 ? _6208 : _6204;
    assign _6195 = { gnd,
                     g_ph };
    assign _6210 = _6195 == _6209;
    assign _2152 = _2127 & _2151;
    assign _2153 = _2152 & g_hoff;
    assign _6193 = ~ _2153;
    assign _6192 = ~ _2147;
    assign _6194 = _6192 & _6193;
    assign _6211 = _6194 & _6210;
    assign _6214 = _2043 ? _6213 : _6211;
    assign _6191 = ~ _2012;
    assign _6215 = _6191 & _6214;
    assign _6238 = _6215 ? _1418 : _6236;
    assign _6186 = ~ _2012;
    assign _6183 = _2037 & _2035;
    assign _6182 = _2006 | _788;
    assign _6184 = _6182 | _6183;
    assign _6185 = _6184 | _2269;
    assign _6187 = _6185 & _6186;
    assign _6239 = _6187 ? _6238 : g_ph;
    assign _6241 = _3911 ? _1418 : _6239;
    assign _241 = _6241;
    always @(posedge _376) begin
        if (_374)
            g_ph <= _1418;
        else
            g_ph <= _241;
    end
    assign _2148 = g_ph < _2133;
    assign _2078 = _1703[7:7];
    assign _2077 = _1703[6:6];
    assign _2076 = _1703[5:5];
    assign _2075 = _1703[4:4];
    assign _2074 = _1703[3:3];
    assign _2073 = _1703[2:2];
    assign _2072 = _1703[1:1];
    assign _2071 = _1703[0:0];
    always @* begin
        case (_2016)
        0:
            _2079 = _2071;
        1:
            _2079 = _2072;
        2:
            _2079 = _2073;
        3:
            _2079 = _2074;
        4:
            _2079 = _2075;
        5:
            _2079 = _2076;
        6:
            _2079 = _2077;
        default:
            _2079 = _2078;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _2082 <= _1296;
        else
            _2082 <= _2079;
    end
    assign _2083 = _2082 == _2028;
    assign _2102 = ~ g_hoff;
    assign _2103 = _2102 & _2083;
    assign _2151 = _2103 ? _2150 : _2148;
    assign _2142 = _2107[17:0];
    assign _2140 = _2107[18:18];
    assign _2141 = ~ _2140;
    assign _2143 = { _2141,
                     _2142 };
    assign _2138 = _2135[17:0];
    assign _2129 = _2054[15:1];
    assign _2130 = { _1296,
                     _2129 };
    always @(posedge _376) begin
        if (_374)
            _2133 <= _1418;
        else
            _2133 <= _2130;
    end
    assign _2135 = { gnd,
                     _2133,
                     _1518 };
    assign _2136 = _2135[18:18];
    assign _2137 = ~ _2136;
    assign _2139 = { _2137,
                     _2138 };
    assign _2144 = _2139 < _2143;
    assign _6242 = _2144 | _2151;
    assign _6243 = _2127 & _6242;
    assign _6248 = _6243 ? _6247 : _6246;
    assign _6250 = _3911 ? _1296 : _6248;
    assign _242 = _6250;
    always @(posedge _376) begin
        if (_374)
            g_hoff <= _1296;
        else
            g_hoff <= _242;
    end
    assign _2085 = g_hoff & _2084;
    assign _2101 = _2085 ? _2100 : _2099;
    assign _2107 = { _2101,
                     _2106,
                     vdd };
    assign _2108 = _2107[18:18];
    assign _2109 = ~ _2108;
    assign _2111 = { _2109,
                     _2110 };
    assign _2066 = _2063[17:0];
    assign _2059 = { _1304,
                     _2054 };
    assign _6258 = _311[0:0];
    assign _6259 = ~ _6258;
    assign _6254 = _1575[4:0];
    assign _6256 = _6254 == _2914;
    assign _6251 = _1575[5:5];
    assign _6253 = _6251 == _1296;
    assign _6257 = _6253 & _6256;
    assign _6260 = _6257 & _6259;
    assign _6261 = _6260 ? _1505 : _2053;
    assign _6262 = _4126 ? _6261 : _2053;
    assign _243 = _6262;
    always @(posedge _376) begin
        if (_374)
            _2053 <= _1527;
        else
            _2053 <= _243;
    end
    assign _6270 = _311[0:0];
    assign _6271 = ~ _6270;
    assign _6266 = _1575[4:0];
    assign _6268 = _6266 == _2920;
    assign _6263 = _1575[5:5];
    assign _6265 = _6263 == _1296;
    assign _6269 = _6265 & _6268;
    assign _6272 = _6269 & _6271;
    assign _6273 = _6272 ? _1505 : _2050;
    assign _6274 = _4126 ? _6273 : _2050;
    assign _244 = _6274;
    always @(posedge _376) begin
        if (_374)
            _2050 <= _1527;
        else
            _2050 <= _244;
    end
    assign _2054 = { _2050,
                     _2053 };
    assign _2055 = _2054[15:1];
    assign _2057 = { _2759,
                     _2055,
                     _2759 };
    assign _2060 = _2057 - _2059;
    always @(posedge _376) begin
        if (_374)
            _2063 <= _1752;
        else
            _2063 <= _2060;
    end
    assign _2064 = _2063[18:18];
    assign _2065 = ~ _2064;
    assign _2067 = { _2065,
                     _2066 };
    assign _2112 = _2067 < _2111;
    assign _2126 = _2112 & _2125;
    assign _788 = g_mode_0 == _1577;
    assign _2045 = _2006 | _788;
    assign _2044 = _2035 & _2040;
    assign _2046 = _2044 & _2045;
    assign _2127 = _2046 & _2126;
    assign _2145 = _2127 & _2144;
    assign _2147 = _2145 & _2146;
    assign _2273 = ~ _2147;
    assign _2275 = _2273 & _2274;
    assign _2278 = _2275 & _2277;
    assign _2038 = _2009[4:3];
    assign _2040 = _2038 == _1519;
    assign _2041 = ~ _2040;
    assign _2042 = _2037 | _2041;
    assign _2034 = ~ _2012;
    always @(posedge _376) begin
        if (_374)
            _2031 <= _1296;
        else
            _2031 <= _2028;
    end
    assign _2024 = _403[7:7];
    assign _2023 = _403[6:6];
    assign _2022 = _403[5:5];
    assign _2021 = _403[4:4];
    assign _2020 = _403[3:3];
    assign _2019 = _403[2:2];
    assign _2018 = _403[1:1];
    assign _2017 = _403[0:0];
    assign _6282 = _311[0:0];
    assign _6283 = ~ _6282;
    assign _6278 = _1575[4:0];
    assign _6280 = _6278 == _2938;
    assign _6275 = _1575[5:5];
    assign _6277 = _6275 == _1296;
    assign _6281 = _6277 & _6280;
    assign _6284 = _6281 & _6283;
    assign _6285 = _6284 ? _1505 : _2015;
    assign _6286 = _4126 ? _6285 : _2015;
    assign _245 = _6286;
    always @(posedge _376) begin
        if (_374)
            _2015 <= _1527;
        else
            _2015 <= _245;
    end
    assign _2016 = _2015[5:3];
    always @* begin
        case (_2016)
        0:
            _2025 = _2017;
        1:
            _2025 = _2018;
        2:
            _2025 = _2019;
        3:
            _2025 = _2020;
        4:
            _2025 = _2021;
        5:
            _2025 = _2022;
        6:
            _2025 = _2023;
        default:
            _2025 = _2024;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _2028 <= _1296;
        else
            _2028 <= _2025;
    end
    assign _2032 = _2028 ^ _2031;
    assign _2033 = _2010 & _2032;
    assign _2035 = _2033 & _2034;
    assign _2043 = _2035 & _2042;
    assign _2279 = _2043 ? vdd : _2278;
    assign _2012 = _2009[1:1];
    assign _2280 = _2012 ? _2198 : _2279;
    assign _2271 = ~ _2010;
    assign _6524 = ~ _2344;
    assign _2469 = f_pkt_tx_req0 | _2468;
    assign _6356 = _1965 == _1519;
    assign _6357 = f_rmw_go & _6356;
    assign _6353 = ~ _6332;
    assign _6354 = f_pkt_gh & _6353;
    assign _6358 = _6354 | _6357;
    assign _6360 = _6358 ? _1296 : _2506;
    assign _1626 = ~ f_sweeping;
    assign _6311 = 12'b000000000001;
    assign _6312 = _6296 + _6311;
    assign _6313 = _6310 ? _6312 : _6301;
    assign _6314 = _4034 ? _6313 : _6301;
    assign _6300 = _6298 + _6311;
    assign _6301 = _6293 ? _6300 : _6296;
    assign _6315 = _4029 ? _6314 : _6301;
    assign _246 = _6315;
    always @(posedge _376) begin
        if (_374)
            _6296 <= _1534;
        else
            _6296 <= _246;
    end
    assign _6319 = _6310 ? _6296 : _6318;
    assign _6320 = _4034 ? _6319 : _6318;
    assign _6297 = _1575[11:8];
    assign _6298 = { _6297,
                     _1505 };
    assign _6316 = _1575[11:0];
    assign _6317 = _1600 ? _6316 : _1613;
    assign _6318 = _6293 ? _6298 : _6317;
    assign _6321 = _4029 ? _6320 : _6318;
    assign _247 = _6321;
    always @(posedge _376) begin
        if (_374)
            _1613 <= _1534;
        else
            _1613 <= _247;
    end
    assign _1614 = { gnd,
                     _1613 };
    assign _1620 = _1614 < _1619;
    assign _1621 = _1610 & _1620;
    assign _6327 = _6310 ? _1296 : _6325;
    assign _6328 = _4034 ? _6327 : _6325;
    assign _6323 = _1600 ? _3883 : _1610;
    assign _6325 = _6293 ? _1296 : _6323;
    assign _6329 = _4029 ? _6328 : _6325;
    assign _248 = _6329;
    always @(posedge _376) begin
        if (_374)
            _1610 <= _1296;
        else
            _1610 <= _248;
    end
    assign _6333 = _1627 ? _1610 : _6332;
    assign _249 = _6333;
    always @(posedge _376) begin
        if (_374)
            _6332 <= _1296;
        else
            _6332 <= _249;
    end
    assign _6334 = ~ _6332;
    assign _6335 = f_pkt_gh & _6334;
    assign _250 = _6335;
    always @(posedge _376) begin
        if (_374)
            _2861 <= _1296;
        else
            _2861 <= _250;
    end
    assign _6336 = _2506 | _2861;
    assign _251 = _6336;
    assign _1622 = _251 | _1621;
    assign _1623 = _1607 & _1622;
    assign _1624 = ~ _1623;
    assign _6340 = _1481 ? _1296 : _6338;
    assign _6341 = _4034 ? _6340 : _6338;
    assign _6338 = _6293 ? _3883 : _6308;
    assign _6342 = _4029 ? _6341 : _6338;
    assign _252 = _6342;
    always @(posedge _376) begin
        if (_374)
            _6308 <= _1296;
        else
            _6308 <= _252;
    end
    assign _6309 = ~ _6308;
    assign _6304 = _1489 == _3644;
    assign _6302 = _1481 & _1486;
    assign _6305 = _6302 & _6304;
    assign _6310 = _6305 & _6309;
    assign _6349 = _6310 ? _3883 : _6347;
    assign _6350 = _4034 ? _6349 : _6347;
    assign _1599 = _1489 == _3644;
    assign _1600 = _1488 & _1599;
    assign _6345 = _1600 ? _3883 : _1296;
    assign _6292 = _1489 == _3644;
    assign _6288 = _1479 == _1519;
    assign _6289 = _1476 & _6288;
    assign _6290 = _6289 & _1486;
    assign _6293 = _6290 & _6292;
    assign _6347 = _6293 ? _3883 : _6345;
    assign _6351 = _4029 ? _6350 : _6347;
    assign _253 = _6351;
    always @(posedge _376) begin
        if (_374)
            _1607 <= _1296;
        else
            _1607 <= _253;
    end
    assign _1625 = _1607 & _1624;
    assign _1627 = _1625 & _1626;
    assign _6362 = _1627 ? _3883 : _6360;
    assign _6364 = f_spec_we ? _1296 : _6362;
    assign _254 = _6364;
    always @(posedge _376) begin
        if (_374)
            _2506 <= _1296;
        else
            _2506 <= _254;
    end
    assign _2501 = f_pkt_tx_req1 | _2494;
    assign _2502 = ~ _2501;
    assign _2498 = f_pkt_tx_req0 | _2468;
    assign _2499 = ~ _2498;
    assign _2500 = _2447 & _2499;
    assign _2503 = _2500 & _2502;
    assign f_pkt_gh = _2503 & _2506;
    assign _6504 = f_pkt_gh & _6332;
    assign _6502 = f_pkt_g1 & _2494;
    assign _6496 = f_pkt_wr0 ? _1296 : f_pkt_wv0;
    assign _2493 = _1898 & _1640;
    assign _2494 = _2493 & f_pkt_wv1;
    assign _1994 = f_pkt_addr1 < _1619;
    assign _1995 = ~ _1994;
    assign _1989 = { gnd,
                     _1973 };
    assign _6372 = _311[1:1];
    assign _6373 = ~ _6372;
    assign _6368 = _1575[4:0];
    assign _6370 = _6368 == _3058;
    assign _6365 = _1575[5:5];
    assign _6367 = _6365 == _3883;
    assign _6371 = _6367 & _6370;
    assign _6374 = _6371 & _6373;
    assign _6375 = _6374 ? _1505 : _1986;
    assign _6376 = _4126 ? _6375 : _1986;
    assign _255 = _6376;
    always @(posedge _376) begin
        if (_374)
            _1986 <= _1527;
        else
            _1986 <= _255;
    end
    assign _6384 = _311[1:1];
    assign _6385 = ~ _6384;
    assign _6380 = _1575[4:0];
    assign _6382 = _6380 == _3064;
    assign _6377 = _1575[5:5];
    assign _6379 = _6377 == _3883;
    assign _6383 = _6379 & _6382;
    assign _6386 = _6383 & _6385;
    assign _6387 = _6386 ? _1505 : _1982;
    assign _6388 = _4126 ? _6387 : _1982;
    assign _256 = _6388;
    always @(posedge _376) begin
        if (_374)
            _1982 <= _1527;
        else
            _1982 <= _256;
    end
    assign _1983 = _1982[3:0];
    assign _1987 = { _1983,
                     _1986 };
    assign _1988 = { gnd,
                     _1987 };
    assign f_pkt_addr1 = _1988 + _1989;
    assign _1991 = f_pkt_addr1[12:12];
    assign _1992 = ~ _1991;
    assign _6396 = _311[1:1];
    assign _6397 = ~ _6396;
    assign _6392 = _1575[4:0];
    assign _6394 = _6392 == _3070;
    assign _6389 = _1575[5:5];
    assign _6391 = _6389 == _3883;
    assign _6395 = _6391 & _6394;
    assign _6398 = _6395 & _6397;
    assign _6399 = _6398 ? _1505 : _1977;
    assign _6400 = _4126 ? _6399 : _1977;
    assign _257 = _6400;
    always @(posedge _376) begin
        if (_374)
            _1977 <= _1527;
        else
            _1977 <= _257;
    end
    assign _1974 = _1897[3:0];
    assign _1978 = { _1974,
                     _1977 };
    assign _6414 = _1973 + _6311;
    assign _6411 = _1973 + _6311;
    assign _6409 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6412 = _6409 ? _6411 : _1973;
    assign _1967 = _1965 == _1518;
    assign f_pkt_wr1 = f_rmw_go & _1967;
    assign _6402 = f_pkt_wr1 ? _1296 : f_pkt_wv1;
    assign _6404 = f_pkt_acc1 ? _3883 : _6402;
    assign _6406 = f_spec_we ? _1296 : _6404;
    assign _258 = _6406;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wv1 <= _1296;
        else
            f_pkt_wv1 <= _258;
    end
    assign _1946 = ~ f_pkt_wv1;
    assign _1969 = _1946 | f_pkt_wr1;
    assign _1941 = _1898 & _1640;
    assign _1935 = ~ g_rx_push;
    assign _1929 = g_bitpos_0 + _3608;
    assign _1924 = ~ _1846;
    assign g_tx_bit_0 = _1914 & _1922;
    assign _1925 = g_tx_bit_0 & _1924;
    assign _1926 = _1925 & g_data_left_0;
    assign _1927 = _1882 | _1926;
    assign _1930 = _1927 ? _1929 : g_bitpos_0;
    assign _1932 = _1930 == _1304;
    assign _1933 = ~ _1932;
    assign _1894 = _1893 & _1640;
    assign _1934 = _1894 & _1933;
    assign _1936 = _1934 & _1935;
    always @(posedge _376) begin
        if (_374)
            _1939 <= _1296;
        else
            _1939 <= _1936;
    end
    assign _1887 = g_bitpos_0 == _3644;
    assign g_rx_push = _1882 & _1887;
    always @(posedge _376) begin
        if (_374)
            g_push_r <= _1296;
        else
            g_push_r <= g_rx_push;
    end
    assign _1940 = g_push_r | _1939;
    assign f_pkt_push1 = _1940 & _1941;
    assign _1970 = f_pkt_push1 & _1969;
    assign f_pkt_acc1 = _1970 & _1996;
    assign _6415 = f_pkt_acc1 ? _6414 : _6412;
    assign _6417 = _6408 ? _1534 : _6415;
    assign _259 = _6417;
    always @(posedge _376) begin
        if (_374)
            _1973 <= _1534;
        else
            _1973 <= _259;
    end
    assign _1979 = _1973 < _1978;
    assign _1993 = _1979 & _1992;
    assign _1996 = _1993 & _1995;
    assign _6424 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6426 = _6408 ? _1296 : _6424;
    assign _6428 = _6423 ? _1296 : _6426;
    assign _260 = _6428;
    always @(posedge _376) begin
        if (_374)
            _2489 <= _1296;
        else
            _2489 <= _260;
    end
    assign _2490 = ~ _2489;
    assign _2485 = ~ _2484;
    assign _6430 = _6408 ? _3883 : _2478;
    assign _6432 = _6423 ? _1296 : _6430;
    assign _261 = _6432;
    always @(posedge _376) begin
        if (_374)
            _2478 <= _1296;
        else
            _2478 <= _261;
    end
    assign _2474 = ~ _1640;
    assign _2475 = _1898 & _2474;
    assign _2479 = _2475 & _2478;
    assign _2481 = _2479 & _2480;
    assign _2486 = _2481 & _2485;
    assign _2491 = _2486 & _2490;
    assign f_pkt_tx_req1 = _2491 & _1996;
    assign _2495 = f_pkt_tx_req1 | _2494;
    assign _2342 = f_pkt_addr0 < _1619;
    assign _2343 = ~ _2342;
    assign _2337 = { gnd,
                     _2321 };
    assign _6440 = _311[0:0];
    assign _6441 = ~ _6440;
    assign _6436 = _1575[4:0];
    assign _6438 = _6436 == _3058;
    assign _6433 = _1575[5:5];
    assign _6435 = _6433 == _1296;
    assign _6439 = _6435 & _6438;
    assign _6442 = _6439 & _6441;
    assign _6443 = _6442 ? _1505 : _2334;
    assign _6444 = _4126 ? _6443 : _2334;
    assign _262 = _6444;
    always @(posedge _376) begin
        if (_374)
            _2334 <= _1527;
        else
            _2334 <= _262;
    end
    assign _6452 = _311[0:0];
    assign _6453 = ~ _6452;
    assign _6448 = _1575[4:0];
    assign _6450 = _6448 == _3064;
    assign _6445 = _1575[5:5];
    assign _6447 = _6445 == _1296;
    assign _6451 = _6447 & _6450;
    assign _6454 = _6451 & _6453;
    assign _6455 = _6454 ? _1505 : _2330;
    assign _6456 = _4126 ? _6455 : _2330;
    assign _263 = _6456;
    always @(posedge _376) begin
        if (_374)
            _2330 <= _1527;
        else
            _2330 <= _263;
    end
    assign _2331 = _2330[3:0];
    assign _2335 = { _2331,
                     _2334 };
    assign _2336 = { gnd,
                     _2335 };
    assign f_pkt_addr0 = _2336 + _2337;
    assign _2339 = f_pkt_addr0[12:12];
    assign _2340 = ~ _2339;
    assign _6464 = _311[0:0];
    assign _6465 = ~ _6464;
    assign _6460 = _1575[4:0];
    assign _6462 = _6460 == _3070;
    assign _6457 = _1575[5:5];
    assign _6459 = _6457 == _1296;
    assign _6463 = _6459 & _6462;
    assign _6466 = _6463 & _6465;
    assign _6467 = _6466 ? _1505 : _2325;
    assign _6468 = _4126 ? _6467 : _2325;
    assign _264 = _6468;
    always @(posedge _376) begin
        if (_374)
            _2325 <= _1527;
        else
            _2325 <= _264;
    end
    assign _2322 = _2264[3:0];
    assign _2326 = { _2322,
                     _2325 };
    assign _6476 = _2321 + _6311;
    assign _6473 = _2321 + _6311;
    assign _6471 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6474 = _6471 ? _6473 : _2321;
    assign _6477 = f_pkt_acc0 ? _6476 : _6474;
    assign _6479 = _6470 ? _1534 : _6477;
    assign _265 = _6479;
    always @(posedge _376) begin
        if (_374)
            _2321 <= _1534;
        else
            _2321 <= _265;
    end
    assign _2327 = _2321 < _2326;
    assign _2341 = _2327 & _2340;
    assign _2344 = _2341 & _2343;
    assign _2464 = ~ _2463;
    assign _2459 = ~ _2458;
    assign _2454 = _2037 | _2006;
    assign _6487 = _6470 ? _3883 : _2452;
    assign _6489 = _6485 ? _1296 : _6487;
    assign _266 = _6489;
    always @(posedge _376) begin
        if (_374)
            _2452 <= _1296;
        else
            _2452 <= _266;
    end
    assign _2448 = ~ _2010;
    assign _2449 = _2265 & _2448;
    assign _2453 = _2449 & _2452;
    assign _2455 = _2453 & _2454;
    assign _2460 = _2455 & _2459;
    assign _2465 = _2460 & _2464;
    assign f_pkt_tx_req0 = _2465 & _2344;
    assign _2471 = f_pkt_tx_req0 | _2468;
    assign _2472 = ~ _2471;
    assign _2473 = _2447 & _2472;
    assign f_pkt_g1 = _2473 & _2495;
    assign _6492 = f_pkt_g1 ? _1518 : _1519;
    assign _6494 = f_pkt_g0 ? _2759 : _6492;
    assign _267 = _6494;
    always @(posedge _376) begin
        if (_374)
            _1965 <= _2759;
        else
            _1965 <= _267;
    end
    assign _2315 = _1965 == _2759;
    assign _1961 = ~ _1960;
    assign f_rmw_go = _1949 & _1961;
    assign f_pkt_wr0 = f_rmw_go & _2315;
    assign _2313 = ~ f_pkt_wv0;
    assign _2317 = _2313 | f_pkt_wr0;
    assign _2308 = _2265 & _2010;
    assign f_pkt_push0 = _2307 & _2308;
    assign _2318 = f_pkt_push0 & _2317;
    assign f_pkt_acc0 = _2318 & _2344;
    assign _6498 = f_pkt_acc0 ? _3883 : _6496;
    assign _6500 = f_spec_we ? _1296 : _6498;
    assign _268 = _6500;
    always @(posedge _376) begin
        if (_374)
            f_pkt_wv0 <= _1296;
        else
            f_pkt_wv0 <= _268;
    end
    assign _2467 = _2265 & _2010;
    assign _2468 = _2467 & f_pkt_wv0;
    assign _6501 = f_pkt_g0 & _2468;
    assign _6503 = _6501 | _6502;
    assign _6505 = _6503 | _6504;
    assign _6507 = f_spec_we ? _1296 : _6505;
    assign _269 = _6507;
    always @(posedge _376) begin
        if (_374)
            _1949 <= _1296;
        else
            _1949 <= _269;
    end
    assign _2446 = ~ _1949;
    assign _1951 = f_beat < _3626;
    assign f_fetch_rd = f_in_fetch & _1951;
    assign _1953 = f_fetch_rd | f_sweeping;
    assign _1960 = _1953 | f_store_we;
    assign _2445 = ~ _1960;
    assign _2447 = _2445 & _2446;
    assign f_pkt_g0 = _2447 & _2469;
    assign _6508 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6510 = _6470 ? _1296 : _6508;
    assign _6512 = _6485 ? _1296 : _6510;
    assign _270 = _6512;
    always @(posedge _376) begin
        if (_374)
            _2463 <= _1296;
        else
            _2463 <= _270;
    end
    assign _6517 = _2463 ? _3883 : _2458;
    assign _6513 = ~ _2010;
    assign _6514 = _2265 & _6513;
    assign _6515 = _6514 & _3857;
    assign _6519 = _6515 ? _1296 : _6517;
    assign _6470 = _313 == _3608;
    assign _6521 = _6470 ? _1296 : _6519;
    assign _6483 = _313 == _3626;
    assign _6481 = _313 == _3614;
    assign _6484 = _6481 | _6483;
    assign _6485 = _6484 | _2557;
    assign _6523 = _6485 ? _1296 : _6521;
    assign _271 = _6523;
    always @(posedge _376) begin
        if (_374)
            _2458 <= _1296;
        else
            _2458 <= _271;
    end
    assign _6525 = _2458 | _6524;
    assign _272 = _6525;
    assign _2266 = ~ _2010;
    assign _6533 = _311[0:0];
    assign _6534 = ~ _6533;
    assign _6529 = _1575[4:0];
    assign _6531 = _6529 == _3076;
    assign _6526 = _1575[5:5];
    assign _6528 = _6526 == _1296;
    assign _6532 = _6528 & _6531;
    assign _6535 = _6532 & _6534;
    assign _6536 = _6535 ? _1505 : _2264;
    assign _6537 = _4126 ? _6536 : _2264;
    assign _273 = _6537;
    always @(posedge _376) begin
        if (_374)
            _2264 <= _1527;
        else
            _2264 <= _273;
    end
    assign _2265 = _2264[7:7];
    assign _2267 = _2265 & _2266;
    assign _2037 = g_mode_0 == _1518;
    assign _2268 = _2037 & _2267;
    assign _2269 = _2268 & _272;
    assign _2270 = _2006 | _2269;
    assign _2272 = _2270 & _2271;
    assign _2281 = _2272 & _2280;
    assign _3851 = _2281 & _3850;
    assign _3857 = _3851 & _3856;
    assign _3861 = _3857 & _3860;
    assign _3878 = _3861 | _3877;
    assign _3843 = f_a_tx_op == _1519;
    assign _3841 = f_a_tx_op == _1518;
    assign _3844 = _3841 | _3843;
    assign _6538 = f_act_en & _3844;
    assign _6539 = _6538 | _3878;
    assign _274 = _6539;
    assign _6541 = _274 & _6540;
    assign _6544 = _6541 ? _6543 : _4393;
    assign _275 = _6544;
    always @(posedge _376) begin
        if (_374)
            _4393 <= _2914;
        else
            _4393 <= _275;
    end
    always @* begin
        case (_4393)
        0:
            _4603 = _4416;
        1:
            _4603 = _4422;
        2:
            _4603 = _4428;
        3:
            _4603 = _4434;
        4:
            _4603 = _4440;
        5:
            _4603 = _4446;
        6:
            _4603 = _4452;
        7:
            _4603 = _4458;
        8:
            _4603 = _4464;
        9:
            _4603 = _4470;
        10:
            _4603 = _4476;
        11:
            _4603 = _4482;
        12:
            _4603 = _4488;
        13:
            _4603 = _4494;
        14:
            _4603 = _4500;
        15:
            _4603 = _4506;
        16:
            _4603 = _4512;
        17:
            _4603 = _4518;
        18:
            _4603 = _4524;
        19:
            _4603 = _4530;
        20:
            _4603 = _4536;
        21:
            _4603 = _4542;
        22:
            _4603 = _4548;
        23:
            _4603 = _4554;
        24:
            _4603 = _4560;
        25:
            _4603 = _4566;
        26:
            _4603 = _4572;
        27:
            _4603 = _4578;
        28:
            _4603 = _4584;
        29:
            _4603 = _4590;
        30:
            _4603 = _4596;
        default:
            _4603 = _4602;
        endcase
    end
    assign _4604 = _4603[7:0];
    assign _5281 = ~ _1640;
    assign _5282 = _1898 & _5281;
    assign _5283 = _5282 ? _178 : _4604;
    assign _276 = _2484;
    assign _3870 = ~ _276;
    assign _3868 = ~ _1640;
    assign _3869 = _1898 & _3868;
    assign _3871 = _3869 ? _3870 : f_tx_empty;
    assign _5285 = _3871 ? _1525 : _5283;
    assign _6551 = g_byte_0[7:1];
    assign _6552 = { _4007,
                     _6551 };
    assign _6549 = g_byte_0[6:0];
    assign _6550 = { _6549,
                     _4007 };
    assign _6553 = _5280 ? _6552 : _6550;
    assign _6554 = _1882 ? _6553 : _6548;
    assign _6555 = _1869 ? _6554 : _6548;
    assign _6556 = _1847 ? _6555 : _6548;
    assign _6557 = _4016 ? _6548 : _6556;
    assign _6545 = g_data_left_0 ? _5286 : g_byte_0;
    assign _6546 = _1846 ? g_byte_0 : _6545;
    assign _6547 = _1922 ? _6546 : g_byte_0;
    assign _6548 = _1914 ? _6547 : g_byte_0;
    assign _6558 = _1833 ? _6557 : _6548;
    assign _277 = _6558;
    always @(posedge _376) begin
        if (_374)
            g_byte_0 <= _1527;
        else
            g_byte_0 <= _277;
    end
    assign _5286 = _3866 ? _5285 : g_byte_0;
    assign _5287 = _5286[0:0];
    assign _5295 = { _5287,
                     _5288,
                     _5289,
                     _5290,
                     _5291,
                     _5292,
                     _5293,
                     _5294 };
    assign _5280 = _1639[5:5];
    assign _5296 = _5280 ? _5286 : _5295;
    assign _5297 = _5296[0:0];
    assign _6566 = g_bitpos_0 + _3608;
    assign _1878 = _1877[5:0];
    assign _1874 = g_cnt_0[5:0];
    assign _1879 = _1874 < _1878;
    assign _1880 = ~ _1879;
    assign _1870 = g_cnt_0[15:6];
    assign _1872 = _1870 == _1308;
    assign _1873 = ~ _1872;
    assign _1881 = _1873 | _1880;
    assign _1882 = _1869 & _1881;
    assign _6567 = _1882 ? _6566 : _6564;
    assign _6568 = _1869 ? _6567 : _6564;
    assign _6569 = _1847 ? _6568 : _6564;
    assign _6570 = _4016 ? _6564 : _6569;
    assign _6560 = g_bitpos_0 + _3608;
    assign _6561 = g_data_left_0 ? _6560 : g_bitpos_0;
    assign _6562 = _1846 ? g_bitpos_0 : _6561;
    assign _6563 = _1922 ? _6562 : g_bitpos_0;
    assign _6564 = _1914 ? _6563 : g_bitpos_0;
    assign _6571 = _1833 ? _6570 : _6564;
    assign _6573 = _3968 ? _1304 : _6571;
    assign _278 = _6573;
    always @(posedge _376) begin
        if (_374)
            g_bitpos_0 <= _1304;
        else
            g_bitpos_0 <= _278;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5305 = _5297;
        1:
            _5305 = _5298;
        2:
            _5305 = _5299;
        3:
            _5305 = _5300;
        4:
            _5305 = _5301;
        5:
            _5305 = _5302;
        6:
            _5305 = _5303;
        default:
            _5305 = _5304;
        endcase
    end
    assign _4917 = _1639[7:7];
    assign _6584 = _311[1:1];
    assign _6585 = ~ _6584;
    assign _6580 = _1575[4:0];
    assign _6582 = _6580 == _2986;
    assign _6577 = _1575[5:5];
    assign _6579 = _6577 == _3883;
    assign _6583 = _6579 & _6582;
    assign _6586 = _6583 & _6585;
    assign _6587 = _6586 ? _1505 : _6576;
    assign _6588 = _4126 ? _6587 : _6576;
    assign _279 = _6588;
    always @(posedge _376) begin
        if (_374)
            _6576 <= _1527;
        else
            _6576 <= _279;
    end
    assign _6599 = _311[1:1];
    assign _6600 = ~ _6599;
    assign _6595 = _1575[4:0];
    assign _6597 = _6595 == _2992;
    assign _6592 = _1575[5:5];
    assign _6594 = _6592 == _3883;
    assign _6598 = _6594 & _6597;
    assign _6601 = _6598 & _6600;
    assign _6602 = _6601 ? _1505 : _6591;
    assign _6603 = _4126 ? _6602 : _6591;
    assign _280 = _6603;
    always @(posedge _376) begin
        if (_374)
            _6591 <= _1527;
        else
            _6591 <= _280;
    end
    assign _6614 = _311[1:1];
    assign _6615 = ~ _6614;
    assign _6610 = _1575[4:0];
    assign _6612 = _6610 == _2998;
    assign _6607 = _1575[5:5];
    assign _6609 = _6607 == _3883;
    assign _6613 = _6609 & _6612;
    assign _6616 = _6613 & _6615;
    assign _6617 = _6616 ? _1505 : _6606;
    assign _6618 = _4126 ? _6617 : _6606;
    assign _281 = _6618;
    always @(posedge _376) begin
        if (_374)
            _6606 <= _1527;
        else
            _6606 <= _281;
    end
    assign _6629 = _311[1:1];
    assign _6630 = ~ _6629;
    assign _6625 = _1575[4:0];
    assign _6627 = _6625 == _3004;
    assign _6622 = _1575[5:5];
    assign _6624 = _6622 == _3883;
    assign _6628 = _6624 & _6627;
    assign _6631 = _6628 & _6630;
    assign _6632 = _6631 ? _1505 : _6621;
    assign _6633 = _4126 ? _6632 : _6621;
    assign _282 = _6633;
    always @(posedge _376) begin
        if (_374)
            _6621 <= _1527;
        else
            _6621 <= _282;
    end
    assign _6794 = { _6621,
                     _6606,
                     _6591,
                     _6576 };
    assign _6787 = g_crc_0[30:0];
    assign _6789 = { _6787,
                     _1296 };
    assign _6780 = g_crc_0[31:31];
    assign _6781 = _4007 ^ _6780;
    assign _6783 = _6781 ? _6760 : _1494;
    assign _6777 = g_crc_0[30:0];
    assign _6779 = { _6777,
                     _1296 };
    assign _6784 = _6779 ^ _6783;
    assign _6641 = _311[1:1];
    assign _6642 = ~ _6641;
    assign _6637 = _1575[4:0];
    assign _6639 = _6637 == _3046;
    assign _6634 = _1575[5:5];
    assign _6636 = _6634 == _3883;
    assign _6640 = _6636 & _6639;
    assign _6643 = _6640 & _6642;
    assign _6644 = _6643 ? _1505 : _5468;
    assign _6645 = _4126 ? _6644 : _5468;
    assign _283 = _6645;
    always @(posedge _376) begin
        if (_374)
            _5468 <= _1527;
        else
            _5468 <= _283;
    end
    assign _5469 = _5468[5:0];
    assign _6773 = g_cnt_0[5:0];
    assign _6774 = _6773 < _5469;
    assign _6775 = ~ _6774;
    assign _6768 = g_cnt_0[15:6];
    assign _6770 = _6768 == _1308;
    assign _6771 = ~ _6770;
    assign _6653 = _311[1:1];
    assign _6654 = ~ _6653;
    assign _6649 = _1575[4:0];
    assign _6651 = _6649 == _2956;
    assign _6646 = _1575[5:5];
    assign _6648 = _6646 == _3883;
    assign _6652 = _6648 & _6651;
    assign _6655 = _6652 & _6654;
    assign _6656 = _6655 ? _1505 : _1877;
    assign _6657 = _4126 ? _6656 : _1877;
    assign _284 = _6657;
    always @(posedge _376) begin
        if (_374)
            _1877 <= _1527;
        else
            _1877 <= _284;
    end
    assign _4817 = _1877[6:6];
    assign _6767 = ~ _4817;
    assign _6772 = _6767 | _6771;
    assign _6776 = _6772 | _6775;
    assign _6785 = _6776 ? _6784 : _6766;
    assign _1848 = _1833 & _1847;
    assign _1869 = _1848 & g_data_left_0;
    assign _6786 = _1869 ? _6785 : _6766;
    assign _6668 = _311[1:1];
    assign _6669 = ~ _6668;
    assign _6664 = _1575[4:0];
    assign _6666 = _6664 == _2950;
    assign _6661 = _1575[5:5];
    assign _6663 = _6661 == _3883;
    assign _6667 = _6663 & _6666;
    assign _6670 = _6667 & _6669;
    assign _6671 = _6670 ? _1505 : _6660;
    assign _6672 = _4126 ? _6671 : _6660;
    assign _285 = _6672;
    always @(posedge _376) begin
        if (_374)
            _6660 <= _1527;
        else
            _6660 <= _285;
    end
    assign _6687 = _6660[5:0];
    assign _6682 = g_left_0 - _4936;
    assign _6683 = _4912 ? _6682 : _6680;
    assign _6684 = _1847 ? _6683 : _6680;
    assign _6685 = _4016 ? _6680 : _6684;
    assign _6676 = g_left_0 - _4936;
    assign _6677 = g_data_left_0 ? g_left_0 : _6676;
    assign _6678 = _1846 ? g_left_0 : _6677;
    assign _6679 = _1922 ? _6678 : g_left_0;
    assign _6680 = _1914 ? _6679 : g_left_0;
    assign _6686 = _1833 ? _6685 : _6680;
    assign _6688 = _6674 ? _6687 : _6686;
    assign _6690 = _3968 ? _2831 : _6688;
    assign _286 = _6690;
    always @(posedge _376) begin
        if (_374)
            g_left_0 <= _2831;
        else
            g_left_0 <= _286;
    end
    assign _1920 = g_left_0 == _2831;
    assign _1921 = ~ _1920;
    assign _4910 = ~ g_data_left_0;
    assign _4909 = _1833 & _1847;
    assign _4911 = _4909 & _4910;
    assign _4912 = _4911 & _1921;
    assign _6790 = _4912 ? _6789 : _6786;
    assign _1847 = ~ _1846;
    assign _6791 = _1847 ? _6790 : _6766;
    assign _6792 = _4016 ? _6766 : _6791;
    assign _6701 = _311[1:1];
    assign _6702 = ~ _6701;
    assign _6697 = _1575[4:0];
    assign _6699 = _6697 == _2962;
    assign _6694 = _1575[5:5];
    assign _6696 = _6694 == _3883;
    assign _6700 = _6696 & _6699;
    assign _6703 = _6700 & _6702;
    assign _6704 = _6703 ? _1505 : _6693;
    assign _6705 = _4126 ? _6704 : _6693;
    assign _287 = _6705;
    always @(posedge _376) begin
        if (_374)
            _6693 <= _1527;
        else
            _6693 <= _287;
    end
    assign _6716 = _311[1:1];
    assign _6717 = ~ _6716;
    assign _6712 = _1575[4:0];
    assign _6714 = _6712 == _2968;
    assign _6709 = _1575[5:5];
    assign _6711 = _6709 == _3883;
    assign _6715 = _6711 & _6714;
    assign _6718 = _6715 & _6717;
    assign _6719 = _6718 ? _1505 : _6708;
    assign _6720 = _4126 ? _6719 : _6708;
    assign _288 = _6720;
    always @(posedge _376) begin
        if (_374)
            _6708 <= _1527;
        else
            _6708 <= _288;
    end
    assign _6731 = _311[1:1];
    assign _6732 = ~ _6731;
    assign _6727 = _1575[4:0];
    assign _6729 = _6727 == _2974;
    assign _6724 = _1575[5:5];
    assign _6726 = _6724 == _3883;
    assign _6730 = _6726 & _6729;
    assign _6733 = _6730 & _6732;
    assign _6734 = _6733 ? _1505 : _6723;
    assign _6735 = _4126 ? _6734 : _6723;
    assign _289 = _6735;
    always @(posedge _376) begin
        if (_374)
            _6723 <= _1527;
        else
            _6723 <= _289;
    end
    assign _6746 = _311[1:1];
    assign _6747 = ~ _6746;
    assign _6742 = _1575[4:0];
    assign _6744 = _6742 == _2980;
    assign _6739 = _1575[5:5];
    assign _6741 = _6739 == _3883;
    assign _6745 = _6741 & _6744;
    assign _6748 = _6745 & _6747;
    assign _6749 = _6748 ? _1505 : _6738;
    assign _6750 = _4126 ? _6749 : _6738;
    assign _290 = _6750;
    always @(posedge _376) begin
        if (_374)
            _6738 <= _1527;
        else
            _6738 <= _290;
    end
    assign _6760 = { _6738,
                     _6723,
                     _6708,
                     _6693 };
    assign _6757 = g_crc_0[31:31];
    assign _6758 = _5307 ^ _6757;
    assign _6761 = _6758 ? _6760 : _1494;
    assign _6754 = g_crc_0[30:0];
    assign _6756 = { _6754,
                     _1296 };
    assign _6762 = _6756 ^ _6761;
    assign _6751 = g_crc_0[30:0];
    assign _6753 = { _6751,
                     _1296 };
    assign _6763 = g_data_left_0 ? _6762 : _6753;
    assign _6764 = _1846 ? g_crc_0 : _6763;
    assign _6765 = _1922 ? _6764 : g_crc_0;
    assign _6766 = _1914 ? _6765 : g_crc_0;
    assign _6793 = _1833 ? _6792 : _6766;
    assign _6795 = _3968 ? _6794 : _6793;
    assign _6797 = _3712 ? _1494 : _6795;
    assign _291 = _6797;
    always @(posedge _376) begin
        if (_374)
            g_crc_0 <= _1494;
        else
            g_crc_0 <= _291;
    end
    assign _4916 = g_crc_0[31:31];
    assign _4918 = _4916 ^ _4917;
    assign _5306 = g_data_left_0 ? _5305 : _4918;
    assign _5307 = _1846 ? _4013 : _5306;
    assign _6798 = _1922 ? _5307 : g_last_0;
    assign _6799 = _1914 ? _6798 : g_last_0;
    assign _6801 = _1833 ? _6800 : _6799;
    assign _6803 = _3968 ? _3883 : _6801;
    assign _292 = _6803;
    always @(posedge _376) begin
        if (_374)
            g_last_0 <= vdd;
        else
            g_last_0 <= _292;
    end
    assign _4012 = ~ g_last_0;
    assign _4009 = _1837 == _1518;
    assign _4013 = _4009 ? _4012 : gnd;
    assign _6805 = _1668 == _1518;
    assign _6806 = _6805 ? _1658 : g_prev_0;
    assign _6807 = _1833 ? _6806 : g_prev_0;
    assign _6809 = _3968 ? _3883 : _6807;
    assign _293 = _6809;
    always @(posedge _376) begin
        if (_374)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _293;
    end
    assign _4006 = _1658 == g_prev_0;
    assign _6810 = _1760 ? _1658 : _4002;
    assign _6811 = _1833 ? _4002 : _6810;
    assign _294 = _6811;
    always @(posedge _376) begin
        if (_374)
            _4002 <= _1296;
        else
            _4002 <= _294;
    end
    assign _3998 = ~ _1760;
    assign _6813 = _1760 ? _3883 : _3996;
    assign _6815 = _1833 ? _1296 : _6813;
    assign _6817 = _3968 ? _1296 : _6815;
    assign _295 = _6817;
    always @(posedge _376) begin
        if (_374)
            _3996 <= _1296;
        else
            _3996 <= _295;
    end
    assign _3992 = ~ _1642;
    assign _3993 = _1670 & _3992;
    assign _3997 = _3993 & _3996;
    assign _3999 = _3997 & _3998;
    assign _4003 = _3999 ? _4002 : _1658;
    assign _3991 = _1668 == _1518;
    assign _4007 = _3991 ? _4006 : _4003;
    assign _4014 = _4007 == _4013;
    assign _4015 = ~ _4014;
    assign _4016 = _1846 & _4015;
    assign _6828 = _4016 ? _6823 : _6827;
    assign _6819 = g_cnt_0 + _7318;
    assign _6820 = g_data_left_0 ? _6819 : g_cnt_0;
    assign _6821 = _1846 ? g_cnt_0 : _6820;
    assign _6822 = _1922 ? _6821 : g_cnt_0;
    assign _6823 = _1914 ? _6822 : g_cnt_0;
    assign _6829 = _1833 ? _6828 : _6823;
    assign _6831 = _3968 ? _1418 : _6829;
    assign _296 = _6831;
    always @(posedge _376) begin
        if (_374)
            g_cnt_0 <= _1418;
        else
            g_cnt_0 <= _296;
    end
    assign g_data_left_0 = g_cnt_0 < _1867;
    assign _1915 = _1846 | g_data_left_0;
    assign _1922 = _1915 | _1921;
    assign _6848 = _1922 ? _6847 : g_run_0;
    assign _6849 = _1914 ? _6848 : g_run_0;
    assign _6867 = _1833 ? _6866 : _6849;
    assign _6869 = _3968 ? _1304 : _6867;
    assign _297 = _6869;
    always @(posedge _376) begin
        if (_374)
            g_run_0 <= _1304;
        else
            g_run_0 <= _297;
    end
    assign _1845 = g_run_0 == _1844;
    assign _6877 = _311[1:1];
    assign _6878 = ~ _6877;
    assign _6873 = _1575[4:0];
    assign _6875 = _6873 == _2944;
    assign _6870 = _1575[5:5];
    assign _6872 = _6870 == _3883;
    assign _6876 = _6872 & _6875;
    assign _6879 = _6876 & _6878;
    assign _6880 = _6879 ? _1505 : _1836;
    assign _6881 = _4126 ? _6880 : _1836;
    assign _298 = _6881;
    always @(posedge _376) begin
        if (_374)
            _1836 <= _1527;
        else
            _1836 <= _298;
    end
    assign _1837 = _1836[1:0];
    assign _1839 = _1837 == _2759;
    assign _1840 = ~ _1839;
    assign _1846 = _1840 & _1845;
    assign _3862 = ~ _1846;
    assign _3863 = _3862 & g_data_left_0;
    assign _3866 = _3863 & _3865;
    assign _1829 = ~ _1823;
    assign _1830 = _1826 & _1829;
    always @(posedge _376) begin
        if (_374)
            _1826 <= _1296;
        else
            _1826 <= _1823;
    end
    assign _1827 = ~ _1826;
    assign _1819 = _403[7:7];
    assign _1818 = _403[6:6];
    assign _1817 = _403[5:5];
    assign _1816 = _403[4:4];
    assign _1815 = _403[3:3];
    assign _1814 = _403[2:2];
    assign _1813 = _403[1:1];
    assign _1812 = _403[0:0];
    assign _1811 = _1645[2:0];
    always @* begin
        case (_1811)
        0:
            _1820 = _1812;
        1:
            _1820 = _1813;
        2:
            _1820 = _1814;
        3:
            _1820 = _1815;
        4:
            _1820 = _1816;
        5:
            _1820 = _1817;
        6:
            _1820 = _1818;
        default:
            _1820 = _1819;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _1823 <= _1296;
        else
            _1823 <= _1820;
    end
    assign _1828 = _1823 & _1827;
    assign _1810 = _1639[2:2];
    assign _1831 = _1810 ? _1830 : _1828;
    assign _1910 = g_ph_0 == _1418;
    assign _1785 = _1760 & _1784;
    assign _1786 = _1785 & g_hoff_0;
    assign _1907 = ~ _1786;
    assign _1906 = ~ _1780;
    assign _1908 = _1906 & _1907;
    assign _1911 = _1908 & _1910;
    assign _1912 = _1673 ? vdd : _1911;
    assign _1913 = _1642 ? _1831 : _1912;
    assign _1904 = ~ _1640;
    assign _1903 = _1636 | _1902;
    assign _1905 = _1903 & _1904;
    assign _1914 = _1905 & _1913;
    assign _3867 = _1914 & _3866;
    assign _3873 = _3867 & _3872;
    assign _6882 = ~ _1640;
    assign _6883 = _1898 & _6882;
    assign _6884 = _6883 & _3873;
    assign _6888 = _6884 ? _1296 : _6886;
    assign _6408 = _313 == _3632;
    assign _6890 = _6408 ? _1296 : _6888;
    assign _6421 = _313 == _3626;
    assign _6419 = _313 == _3638;
    assign _6422 = _6419 | _6421;
    assign _6423 = _6422 | _2557;
    assign _6892 = _6423 ? _1296 : _6890;
    assign _299 = _6892;
    always @(posedge _376) begin
        if (_374)
            _2484 <= _1296;
        else
            _2484 <= _299;
    end
    assign _6894 = _2484 | _6893;
    assign _300 = _6894;
    assign _1899 = ~ _1640;
    assign _6902 = _311[1:1];
    assign _6903 = ~ _6902;
    assign _6898 = _1575[4:0];
    assign _6900 = _6898 == _3076;
    assign _6895 = _1575[5:5];
    assign _6897 = _6895 == _3883;
    assign _6901 = _6897 & _6900;
    assign _6904 = _6901 & _6903;
    assign _6905 = _6904 ? _1505 : _1897;
    assign _6906 = _4126 ? _6905 : _1897;
    assign _301 = _6906;
    always @(posedge _376) begin
        if (_374)
            _1897 <= _1527;
        else
            _1897 <= _301;
    end
    assign _1898 = _1897[7:7];
    assign _1900 = _1898 & _1899;
    assign _1901 = _1667 & _1900;
    assign _1902 = _1901 & _300;
    assign _5350 = _1667 & _1665;
    assign _5349 = _1636 | _802;
    assign _5351 = _5349 | _5350;
    assign _5352 = _5351 | _1902;
    assign _5354 = _5352 & _5353;
    assign _6917 = _5354 ? _6916 : g_ph_0;
    assign _6919 = _3968 ? _1418 : _6917;
    assign _302 = _6919;
    always @(posedge _376) begin
        if (_374)
            g_ph_0 <= _1418;
        else
            g_ph_0 <= _302;
    end
    assign _1781 = g_ph_0 < _1766;
    assign _1711 = _1703[7:7];
    assign _1710 = _1703[6:6];
    assign _1709 = _1703[5:5];
    assign _1708 = _1703[4:4];
    assign _1707 = _1703[3:3];
    assign _1706 = _1703[2:2];
    assign _1705 = _1703[1:1];
    assign _304 = pins_hn;
    always @(posedge _376) begin
        if (_374)
            _1703 <= _1527;
        else
            _1703 <= _304;
    end
    assign _1704 = _1703[0:0];
    always @* begin
        case (_1646)
        0:
            _1712 = _1704;
        1:
            _1712 = _1705;
        2:
            _1712 = _1706;
        3:
            _1712 = _1707;
        4:
            _1712 = _1708;
        5:
            _1712 = _1709;
        6:
            _1712 = _1710;
        default:
            _1712 = _1711;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _1715 <= _1296;
        else
            _1715 <= _1712;
    end
    assign _1716 = _1715 == _1658;
    assign _1735 = ~ g_hoff_0;
    assign _1736 = _1735 & _1716;
    assign _1784 = _1736 ? _1783 : _1781;
    assign _1775 = _1740[17:0];
    assign _1773 = _1740[18:18];
    assign _1774 = ~ _1773;
    assign _1776 = { _1774,
                     _1775 };
    assign _1771 = _1768[17:0];
    assign _1762 = _1684[15:1];
    assign _1763 = { _1296,
                     _1762 };
    always @(posedge _376) begin
        if (_374)
            _1766 <= _1418;
        else
            _1766 <= _1763;
    end
    assign _1768 = { gnd,
                     _1766,
                     _1518 };
    assign _1769 = _1768[18:18];
    assign _1770 = ~ _1769;
    assign _1772 = { _1770,
                     _1771 };
    assign _1777 = _1772 < _1776;
    assign _6920 = _1777 | _1784;
    assign _6921 = _1760 & _6920;
    assign _6926 = _6921 ? _6925 : _6924;
    assign _6928 = _3968 ? _1296 : _6926;
    assign _305 = _6928;
    always @(posedge _376) begin
        if (_374)
            g_hoff_0 <= _1296;
        else
            g_hoff_0 <= _305;
    end
    assign _1718 = g_hoff_0 & _1717;
    assign _1734 = _1718 ? _1733 : _1732;
    assign _1740 = { _1734,
                     _1739,
                     vdd };
    assign _1741 = _1740[18:18];
    assign _1742 = ~ _1741;
    assign _1744 = { _1742,
                     _1743 };
    assign _1696 = _1693[17:0];
    assign _1689 = { _1304,
                     _1684 };
    assign _6936 = _311[1:1];
    assign _6937 = ~ _6936;
    assign _6932 = _1575[4:0];
    assign _6934 = _6932 == _2914;
    assign _6929 = _1575[5:5];
    assign _6931 = _6929 == _3883;
    assign _6935 = _6931 & _6934;
    assign _6938 = _6935 & _6937;
    assign _6939 = _6938 ? _1505 : _1683;
    assign _6940 = _4126 ? _6939 : _1683;
    assign _306 = _6940;
    always @(posedge _376) begin
        if (_374)
            _1683 <= _1527;
        else
            _1683 <= _306;
    end
    assign _6948 = _311[1:1];
    assign _6949 = ~ _6948;
    assign _6944 = _1575[4:0];
    assign _6946 = _6944 == _2920;
    assign _6941 = _1575[5:5];
    assign _6943 = _6941 == _3883;
    assign _6947 = _6943 & _6946;
    assign _6950 = _6947 & _6949;
    assign _6951 = _6950 ? _1505 : _1680;
    assign _6952 = _4126 ? _6951 : _1680;
    assign _307 = _6952;
    always @(posedge _376) begin
        if (_374)
            _1680 <= _1527;
        else
            _1680 <= _307;
    end
    assign _1684 = { _1680,
                     _1683 };
    assign _1685 = _1684[15:1];
    assign _1687 = { _2759,
                     _1685,
                     _2759 };
    assign _1690 = _1687 - _1689;
    always @(posedge _376) begin
        if (_374)
            _1693 <= _1752;
        else
            _1693 <= _1690;
    end
    assign _1694 = _1693[18:18];
    assign _1695 = ~ _1694;
    assign _1697 = { _1695,
                     _1696 };
    assign _1745 = _1697 < _1744;
    assign _1759 = _1745 & _1758;
    assign _802 = g_mode == _1577;
    assign _1675 = _1636 | _802;
    assign _1674 = _1665 & _1670;
    assign _1676 = _1674 & _1675;
    assign _1760 = _1676 & _1759;
    assign _1778 = _1760 & _1777;
    assign _1780 = _1778 & _1779;
    assign _1806 = _1780 ? _1805 : _1804;
    assign _1668 = _1639[4:3];
    assign _1670 = _1668 == _1519;
    assign _1671 = ~ _1670;
    assign _1672 = _1667 | _1671;
    assign _1664 = ~ _1642;
    always @(posedge _376) begin
        if (_374)
            _1661 <= _1296;
        else
            _1661 <= _1658;
    end
    assign _1654 = _403[7:7];
    assign _1653 = _403[6:6];
    assign _1652 = _403[5:5];
    assign _1651 = _403[4:4];
    assign _1650 = _403[3:3];
    assign _1649 = _403[2:2];
    assign _1648 = _403[1:1];
    assign _1647 = _403[0:0];
    assign _6960 = _311[1:1];
    assign _6961 = ~ _6960;
    assign _6956 = _1575[4:0];
    assign _6958 = _6956 == _2938;
    assign _6953 = _1575[5:5];
    assign _6955 = _6953 == _3883;
    assign _6959 = _6955 & _6958;
    assign _6962 = _6959 & _6961;
    assign _6963 = _6962 ? _1505 : _1645;
    assign _6964 = _4126 ? _6963 : _1645;
    assign _308 = _6964;
    always @(posedge _376) begin
        if (_374)
            _1645 <= _1527;
        else
            _1645 <= _308;
    end
    assign _1646 = _1645[5:3];
    always @* begin
        case (_1646)
        0:
            _1655 = _1647;
        1:
            _1655 = _1648;
        2:
            _1655 = _1649;
        3:
            _1655 = _1650;
        4:
            _1655 = _1651;
        5:
            _1655 = _1652;
        6:
            _1655 = _1653;
        default:
            _1655 = _1654;
        endcase
    end
    always @(posedge _376) begin
        if (_374)
            _1658 <= _1296;
        else
            _1658 <= _1655;
    end
    assign _1662 = _1658 ^ _1661;
    assign _1663 = _1640 & _1662;
    assign _1665 = _1663 & _1664;
    assign _1673 = _1665 & _1672;
    assign _1809 = _1673 ? _1808 : _1806;
    assign _1642 = _1639[1:1];
    assign _1832 = _1642 ? _1831 : _1809;
    assign _6972 = _311[1:1];
    assign _6973 = ~ _6972;
    assign _6968 = _1575[4:0];
    assign _6970 = _6968 == _2932;
    assign _6965 = _1575[5:5];
    assign _6967 = _6965 == _3883;
    assign _6971 = _6967 & _6970;
    assign _6974 = _6971 & _6973;
    assign _6975 = _6974 ? _1505 : _1639;
    assign _6976 = _4126 ? _6975 : _1639;
    assign _309 = _6976;
    always @(posedge _376) begin
        if (_374)
            _1639 <= _1527;
        else
            _1639 <= _309;
    end
    assign _1640 = _1639[0:0];
    assign _1636 = g_mode == _1519;
    assign _1641 = _1636 & _1640;
    assign _1833 = _1641 & _1832;
    assign _7038 = _1833 ? _7037 : _6986;
    assign _1893 = _313 == _3638;
    assign _7040 = _1893 ? _2759 : _7038;
    assign _6674 = _313 == _3644;
    assign _7047 = _6674 ? _7046 : _7040;
    assign _3968 = _313 == _3632;
    assign _7054 = _3968 ? _7053 : _7047;
    assign _3711 = _313 == _3626;
    assign _3712 = _3711 | _2557;
    assign _7056 = _3712 ? _2759 : _7054;
    assign _310 = _7056;
    always @(posedge _376) begin
        if (_374)
            g_mode <= _2759;
        else
            g_mode <= _310;
    end
    assign _1667 = g_mode == _1518;
    assign _2480 = _1667 | _1636;
    assign _7057 = { _2480,
                     _2454 };
    assign _311 = _7057;
    assign _7065 = _311[0:0];
    assign _7066 = ~ _7065;
    assign _7061 = _1575[4:0];
    assign _7063 = _7061 == _2932;
    assign _7058 = _1575[5:5];
    assign _7060 = _7058 == _1296;
    assign _7064 = _7060 & _7063;
    assign _7067 = _7064 & _7066;
    assign _7068 = _7067 ? _1505 : _2009;
    assign _4125 = _1489 == _3638;
    assign _4126 = _1488 & _4125;
    assign _7069 = _4126 ? _7068 : _2009;
    assign _312 = _7069;
    always @(posedge _376) begin
        if (_374)
            _2009 <= _1527;
        else
            _2009 <= _312;
    end
    assign _2010 = _2009[0:0];
    assign _3912 = ~ _2010;
    assign _3913 = _2006 & _3912;
    assign _3915 = _3913 & _3914;
    assign _3917 = _3915 & _3916;
    assign _3921 = _3917 & _3920;
    assign _3922 = _3921 & _2199;
    assign _3925 = _3922 & _3924;
    assign _7083 = _3925 ? _2759 : _7081;
    assign _7135 = _2200 ? _7134 : _7083;
    assign _2260 = _313 == _3614;
    assign _7137 = _2260 ? _2759 : _7135;
    assign _5959 = _313 == _3620;
    assign _7144 = _5959 ? _7143 : _7137;
    assign _3911 = _313 == _3608;
    assign _7151 = _3911 ? _7150 : _7144;
    assign _2598 = _899[90:88];
    assign _2597 = _893[90:88];
    assign _2596 = _887[90:88];
    assign _2595 = _399[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2595;
        1:
            f_w_tx_pin = _2596;
        2:
            f_w_tx_pin = _2597;
        default:
            f_w_tx_pin = _2598;
        endcase
    end
    assign _2591 = _899[87:87];
    assign _2590 = _893[87:87];
    assign _2589 = _887[87:87];
    assign _2588 = _399[87:87];
    always @* begin
        case (f_winner)
        0:
            _2592 = _2588;
        1:
            _2592 = _2589;
        2:
            _2592 = _2590;
        default:
            _2592 = _2591;
        endcase
    end
    assign _7070 = ~ _2592;
    assign _7071 = _1435 & _7070;
    assign _7073 = _7071 ? f_w_tx_pin : _1304;
    assign _313 = _7073;
    assign _3669 = _313 == _3626;
    assign _3670 = _3669 | _2557;
    assign _7153 = _3670 ? _2759 : _7151;
    assign _314 = _7153;
    always @(posedge _376) begin
        if (_374)
            g_mode_0 <= _2759;
        else
            g_mode_0 <= _314;
    end
    assign _2006 = g_mode_0 == _1519;
    assign _2011 = _2006 & _2010;
    assign _2200 = _2011 & _2199;
    assign _2215 = _2200 & _2214;
    assign _2236 = _2215 & g_data_left;
    assign _2249 = _2236 & _2248;
    assign g_rx_push_0 = _2249 & _2254;
    always @(posedge _376) begin
        if (_374)
            g_push_r_0 <= _1296;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2307 = g_push_r_0 | _2306;
    assign _3662 = _2307 & _3661;
    assign _5153 = _3662 | _3705;
    assign _7155 = _3807 == _2432;
    assign _7156 = _7155 ? _1505 : _1438;
    assign _7157 = _3805 ? _7156 : _1438;
    assign _315 = _7157;
    always @(posedge _376) begin
        if (_374)
            _1438 <= _1527;
        else
            _1438 <= _315;
    end
    assign _3663 = _1438[3:3];
    assign _5154 = _3663 & _5153;
    assign _316 = _5154;
    assign _4407 = _316 | _4406;
    assign _4409 = _4407 & _4408;
    assign _7158 = _4409 ^ _6541;
    assign _7164 = _7158 ? _7163 : _317;
    always @(posedge _376) begin
        if (_374)
            _7167 <= _2831;
        else
            _7167 <= _7164;
    end
    assign _317 = _7167;
    assign f_tx_empty = _317 == _2831;
    assign _7174 = ~ f_tx_empty;
    assign _7176 = _7174 & f_tx_head_mark;
    assign _7171 = f_a_tx_op == _1519;
    assign _3838 = _487[28:27];
    assign _3836 = _899[95:94];
    assign _3835 = _893[95:94];
    assign _3834 = _887[95:94];
    assign _3833 = _399[95:94];
    always @* begin
        case (f_winner)
        0:
            _3837 = _3833;
        1:
            _3837 = _3834;
        2:
            _3837 = _3835;
        default:
            _3837 = _3836;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3838 : _3837;
    assign _7169 = f_a_tx_op == _1518;
    assign _7172 = _7169 | _7171;
    assign _7173 = f_act_en & _7172;
    assign _7177 = _7173 ? _7176 : f_tx_last;
    assign _318 = _7177;
    always @(posedge _376) begin
        if (_374)
            f_tx_last <= _1296;
        else
            f_tx_last <= _318;
    end
    assign _1021 = _887[62:62];
    assign _1020 = _1018 == _2437;
    assign _1022 = _1020 & _1021;
    assign _1023 = _1022 & f_tx_last;
    assign _1024 = ~ _1023;
    assign _1018 = _887[61:58];
    always @* begin
        case (_1018)
        0:
            _1025 = _1024;
        1:
            _1025 = _750;
        2:
            _1025 = _754;
        3:
            _1025 = _758;
        4:
            _1025 = f_tx_empty;
        5:
            _1025 = _762;
        6:
            _1025 = f_flag6;
        7:
            _1025 = _783;
        8:
            _1025 = _788;
        9:
            _1025 = _791;
        10:
            _1025 = _794;
        11:
            _1025 = _797;
        12:
            _1025 = _802;
        13:
            _1025 = _805;
        14:
            _1025 = _819;
        default:
            _1025 = _822;
        endcase
    end
    assign _1026 = _1025 ^ _1021;
    assign _1013 = _887[57:42];
    assign _1015 = _1013 == _1293;
    assign _1003 = _349[105:90];
    assign _1002 = _394[105:90];
    assign _1000 = f_beat == _3614;
    assign _1001 = f_in_fetch & _1000;
    assign _1004 = _1001 ? _1003 : _1002;
    assign _1005 = { gnd,
                     _1004 };
    assign _1006 = _1005 + _988;
    always @(posedge _376) begin
        if (_374)
            _1009 <= _1373;
        else
            _1009 <= _1006;
    end
    assign _1010 = _1009 < _935;
    assign _1011 = ~ _1010;
    assign _995 = _887[41:26];
    assign _997 = _995 == _1418;
    assign _988 = { _1352,
                    _987 };
    assign _940 = _349[89:74];
    assign _939 = _394[89:74];
    assign _937 = f_beat == _3614;
    assign _938 = f_in_fetch & _937;
    assign _941 = _938 ? _940 : _939;
    assign _942 = { gnd,
                    _941 };
    assign _989 = _942 + _988;
    always @(posedge _376) begin
        if (_374)
            _992 <= _1373;
        else
            _992 <= _989;
    end
    assign _935 = { gnd,
                    _932 };
    assign _993 = _935 < _992;
    assign _994 = ~ _993;
    assign _998 = _994 | _997;
    assign _1012 = _998 & _1011;
    assign _7198 = { _1311,
                     _7197 };
    assign _7192 = _445 + _7318;
    assign _7188 = _445 == _1293;
    assign _7189 = ~ _7188;
    assign _7190 = f_tick & _7189;
    assign _7193 = _7190 ? _7192 : _445;
    assign _7185 = f_a_rst[2:2];
    assign _7186 = f_act_en & _7185;
    assign _7199 = _7186 ? _7198 : _7193;
    assign _7201 = _2554 ? _1418 : _7199;
    assign _319 = _7201;
    always @(posedge _376) begin
        if (_374)
            _445 <= _1418;
        else
            _445 <= _319;
    end
    assign _1272 = _1242[0:0];
    assign _1274 = _1272 ? _698 : _1304;
    assign _1269 = _1242[1:1];
    assign _1271 = _1269 ? _672 : _1304;
    assign _1275 = _1271 < _1274;
    assign _1276 = _1275 ? _1274 : _1271;
    assign _1264 = _1242[2:2];
    assign _1266 = _1264 ? _644 : _1304;
    assign _1261 = _1242[3:3];
    assign _1263 = _1261 ? _618 : _1304;
    assign _1267 = _1263 < _1266;
    assign _1268 = _1267 ? _1266 : _1263;
    assign _1277 = _1268 < _1276;
    assign _1278 = _1277 ? _1276 : _1268;
    assign _1254 = _1242[4:4];
    assign _1256 = _1254 ? _588 : _1304;
    assign _1251 = _1242[5:5];
    assign _1253 = _1251 ? _562 : _1304;
    assign _1257 = _1253 < _1256;
    assign _1258 = _1257 ? _1256 : _1253;
    assign _1246 = _1242[6:6];
    assign _1248 = _1246 ? _534 : _1304;
    assign _1241 = _349[39:32];
    assign _1240 = _388[39:32];
    assign _1238 = f_beat == _3626;
    assign _1239 = f_in_fetch & _1238;
    assign _1242 = _1239 ? _1241 : _1240;
    assign _1243 = _1242[7:7];
    assign _1245 = _1243 ? _508 : _1304;
    assign _1249 = _1245 < _1248;
    assign _1250 = _1249 ? _1248 : _1245;
    assign _1259 = _1250 < _1258;
    assign _1260 = _1259 ? _1258 : _1250;
    assign _1279 = _1260 < _1278;
    assign _1280 = _1279 ? _1278 : _1260;
    always @(posedge _376) begin
        if (_374)
            f_adjage3 <= _1304;
        else
            f_adjage3 <= _1280;
    end
    assign _1136 = _1106[0:0];
    assign _1138 = _1136 ? _698 : _1304;
    assign _1133 = _1106[1:1];
    assign _1135 = _1133 ? _672 : _1304;
    assign _1139 = _1135 < _1138;
    assign _1140 = _1139 ? _1138 : _1135;
    assign _1128 = _1106[2:2];
    assign _1130 = _1128 ? _644 : _1304;
    assign _1125 = _1106[3:3];
    assign _1127 = _1125 ? _618 : _1304;
    assign _1131 = _1127 < _1130;
    assign _1132 = _1131 ? _1130 : _1127;
    assign _1141 = _1132 < _1140;
    assign _1142 = _1141 ? _1140 : _1132;
    assign _1118 = _1106[4:4];
    assign _1120 = _1118 ? _588 : _1304;
    assign _1115 = _1106[5:5];
    assign _1117 = _1115 ? _562 : _1304;
    assign _1121 = _1117 < _1120;
    assign _1122 = _1121 ? _1120 : _1117;
    assign _1110 = _1106[6:6];
    assign _1112 = _1110 ? _534 : _1304;
    assign _1105 = _349[55:48];
    assign _7204 = f_beat == _3620;
    assign _7205 = _7204 ? _349 : _391;
    assign _7202 = _383 == _1518;
    assign _7206 = _7202 ? _7205 : _391;
    assign _320 = _7206;
    always @(posedge _376) begin
        if (_374)
            _391 <= _1593;
        else
            _391 <= _320;
    end
    assign _1104 = _391[55:48];
    assign _1102 = f_beat == _3620;
    assign _1103 = f_in_fetch & _1102;
    assign _1106 = _1103 ? _1105 : _1104;
    assign _1107 = _1106[7:7];
    assign _1109 = _1107 ? _508 : _1304;
    assign _1113 = _1109 < _1112;
    assign _1114 = _1113 ? _1112 : _1109;
    assign _1123 = _1114 < _1122;
    assign _1124 = _1123 ? _1122 : _1114;
    assign _1143 = _1124 < _1142;
    assign _1144 = _1143 ? _1142 : _1124;
    always @(posedge _376) begin
        if (_374)
            f_adjage2 <= _1304;
        else
            f_adjage2 <= _1144;
    end
    assign _979 = _949[0:0];
    assign _981 = _979 ? _698 : _1304;
    assign _976 = _949[1:1];
    assign _978 = _976 ? _672 : _1304;
    assign _982 = _978 < _981;
    assign _983 = _982 ? _981 : _978;
    assign _971 = _949[2:2];
    assign _973 = _971 ? _644 : _1304;
    assign _968 = _949[3:3];
    assign _970 = _968 ? _618 : _1304;
    assign _974 = _970 < _973;
    assign _975 = _974 ? _973 : _970;
    assign _984 = _975 < _983;
    assign _985 = _984 ? _983 : _975;
    assign _961 = _949[4:4];
    assign _963 = _961 ? _588 : _1304;
    assign _958 = _949[5:5];
    assign _960 = _958 ? _562 : _1304;
    assign _964 = _960 < _963;
    assign _965 = _964 ? _963 : _960;
    assign _953 = _949[6:6];
    assign _955 = _953 ? _534 : _1304;
    assign _948 = _349[71:64];
    assign _7209 = f_beat == _3614;
    assign _7210 = _7209 ? _349 : _394;
    assign _7207 = _383 == _1518;
    assign _7211 = _7207 ? _7210 : _394;
    assign _321 = _7211;
    always @(posedge _376) begin
        if (_374)
            _394 <= _1593;
        else
            _394 <= _321;
    end
    assign _947 = _394[71:64];
    assign _945 = f_beat == _3614;
    assign _946 = f_in_fetch & _945;
    assign _949 = _946 ? _948 : _947;
    assign _950 = _949[7:7];
    assign _952 = _950 ? _508 : _1304;
    assign _956 = _952 < _955;
    assign _957 = _956 ? _955 : _952;
    assign _966 = _957 < _965;
    assign _967 = _966 ? _965 : _957;
    assign _986 = _967 < _985;
    assign _987 = _986 ? _985 : _967;
    always @(posedge _376) begin
        if (_374)
            f_adjage1 <= _1304;
        else
            f_adjage1 <= _987;
    end
    assign _696 = { _2759,
                    f_tick };
    assign _693 = f_tage0 + _3608;
    assign _7213 = _383 == _1519;
    assign _7215 = _7213 ? _1304 : f_tage0;
    assign _7212 = _383 == _1518;
    assign _7216 = _7212 ? _697 : _7215;
    assign _322 = _7216;
    always @(posedge _376) begin
        if (_374)
            f_tage0 <= _1304;
        else
            f_tage0 <= _322;
    end
    assign _688 = f_tage0 == _3644;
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
    assign _698 = _677 ? _697 : _1304;
    assign _674 = _469[0:0];
    assign _699 = _674 ? _698 : _1304;
    assign _670 = { _2759,
                    f_tick };
    assign _667 = f_tage1 + _3608;
    assign _7218 = _383 == _1519;
    assign _7220 = _7218 ? _1304 : f_tage1;
    assign _7217 = _383 == _1518;
    assign _7221 = _7217 ? _671 : _7220;
    assign _323 = _7221;
    always @(posedge _376) begin
        if (_374)
            f_tage1 <= _1304;
        else
            f_tage1 <= _323;
    end
    assign _662 = f_tage1 == _3644;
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
    assign _672 = _651 ? _671 : _1304;
    assign _648 = _469[1:1];
    assign _673 = _648 ? _672 : _1304;
    assign _700 = _673 < _699;
    assign _701 = _700 ? _699 : _673;
    assign _642 = { _2759,
                    f_tick };
    assign _639 = f_tage2 + _3608;
    assign _7223 = _383 == _1519;
    assign _7225 = _7223 ? _1304 : f_tage2;
    assign _7222 = _383 == _1518;
    assign _7226 = _7222 ? _643 : _7225;
    assign _324 = _7226;
    always @(posedge _376) begin
        if (_374)
            f_tage2 <= _1304;
        else
            f_tage2 <= _324;
    end
    assign _634 = f_tage2 == _3644;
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
    assign _644 = _623 ? _643 : _1304;
    assign _620 = _469[2:2];
    assign _645 = _620 ? _644 : _1304;
    assign _616 = { _2759,
                    f_tick };
    assign _613 = f_tage3 + _3608;
    assign _7228 = _383 == _1519;
    assign _7230 = _7228 ? _1304 : f_tage3;
    assign _7227 = _383 == _1518;
    assign _7231 = _7227 ? _617 : _7230;
    assign _325 = _7231;
    always @(posedge _376) begin
        if (_374)
            f_tage3 <= _1304;
        else
            f_tage3 <= _325;
    end
    assign _608 = f_tage3 == _3644;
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
    assign _618 = _597 ? _617 : _1304;
    assign _594 = _469[3:3];
    assign _619 = _594 ? _618 : _1304;
    assign _646 = _619 < _645;
    assign _647 = _646 ? _645 : _619;
    assign _702 = _647 < _701;
    assign _703 = _702 ? _701 : _647;
    assign _586 = { _2759,
                    f_tick };
    assign _583 = f_tage4 + _3608;
    assign _7233 = _383 == _1519;
    assign _7235 = _7233 ? _1304 : f_tage4;
    assign _7232 = _383 == _1518;
    assign _7236 = _7232 ? _587 : _7235;
    assign _326 = _7236;
    always @(posedge _376) begin
        if (_374)
            f_tage4 <= _1304;
        else
            f_tage4 <= _326;
    end
    assign _578 = f_tage4 == _3644;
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
    assign _588 = _567 ? _587 : _1304;
    assign _564 = _469[4:4];
    assign _589 = _564 ? _588 : _1304;
    assign _560 = { _2759,
                    f_tick };
    assign _557 = f_tage5 + _3608;
    assign _7238 = _383 == _1519;
    assign _7240 = _7238 ? _1304 : f_tage5;
    assign _7237 = _383 == _1518;
    assign _7241 = _7237 ? _561 : _7240;
    assign _327 = _7241;
    always @(posedge _376) begin
        if (_374)
            f_tage5 <= _1304;
        else
            f_tage5 <= _327;
    end
    assign _552 = f_tage5 == _3644;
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
    assign _562 = _541 ? _561 : _1304;
    assign _538 = _469[5:5];
    assign _563 = _538 ? _562 : _1304;
    assign _590 = _563 < _589;
    assign _591 = _590 ? _589 : _563;
    assign _532 = { _2759,
                    f_tick };
    assign _529 = f_tage6 + _3608;
    assign _7243 = _383 == _1519;
    assign _7245 = _7243 ? _1304 : f_tage6;
    assign _7242 = _383 == _1518;
    assign _7246 = _7242 ? _533 : _7245;
    assign _328 = _7246;
    always @(posedge _376) begin
        if (_374)
            f_tage6 <= _1304;
        else
            f_tage6 <= _328;
    end
    assign _524 = f_tage6 == _3644;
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
    assign _534 = _513 ? _533 : _1304;
    assign _510 = _469[6:6];
    assign _535 = _510 ? _534 : _1304;
    assign _506 = { _2759,
                    f_tick };
    assign _503 = f_tage7 + _3608;
    assign _7248 = _383 == _1519;
    assign _7250 = _7248 ? _1304 : f_tage7;
    assign _7247 = _383 == _1518;
    assign _7251 = _7247 ? _507 : _7250;
    assign _329 = _7251;
    always @(posedge _376) begin
        if (_374)
            f_tage7 <= _1304;
        else
            f_tage7 <= _329;
    end
    assign _484 = f_tage7 == _3644;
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
    assign _508 = _473 ? _507 : _1304;
    assign _468 = _349[87:80];
    assign _7254 = f_beat == _3608;
    assign _7255 = _7254 ? _349 : _397;
    assign _7252 = _383 == _1518;
    assign _7256 = _7252 ? _7255 : _397;
    assign _330 = _7256;
    always @(posedge _376) begin
        if (_374)
            _397 <= _1593;
        else
            _397 <= _330;
    end
    assign _467 = _397[87:80];
    assign _465 = f_beat == _3608;
    assign _466 = f_in_fetch & _465;
    assign _469 = _466 ? _468 : _467;
    assign _470 = _469[7:7];
    assign _509 = _470 ? _508 : _1304;
    assign _536 = _509 < _535;
    assign _537 = _536 ? _535 : _509;
    assign _592 = _537 < _591;
    assign _593 = _592 ? _591 : _537;
    assign _704 = _593 < _703;
    assign _705 = _704 ? _703 : _593;
    always @(posedge _376) begin
        if (_374)
            f_adjage0 <= _1304;
        else
            f_adjage0 <= _705;
    end
    always @* begin
        case (f_winner)
        0:
            _7195 = f_adjage0;
        1:
            _7195 = f_adjage1;
        2:
            _7195 = f_adjage2;
        default:
            _7195 = f_adjage3;
        endcase
    end
    assign _7197 = f_entry_now ? _1304 : _7195;
    assign _7271 = { _1311,
                     _7197 };
    assign _7268 = _442 + _7318;
    assign _7264 = _442 == _1293;
    assign _7265 = ~ _7264;
    assign _498 = 9'b111111111;
    assign _499 = _491 == _498;
    assign _496 = 6'b111111;
    assign _495 = _491[5:0];
    assign _497 = _495 == _496;
    assign _7257 = 9'b000000001;
    assign _7258 = _491 + _7257;
    assign _7260 = _2554 ? _4598 : _7258;
    assign _331 = _7260;
    always @(posedge _376) begin
        if (_374)
            _491 <= _4598;
        else
            _491 <= _331;
    end
    assign _492 = _491[2:0];
    assign _494 = _492 == _3644;
    assign _488 = _487[63:62];
    always @* begin
        case (_488)
        0:
            f_tick = vdd;
        1:
            f_tick = _494;
        2:
            f_tick = _497;
        default:
            f_tick = _499;
        endcase
    end
    assign _7266 = f_tick & _7265;
    assign _7269 = _7266 ? _7268 : _442;
    assign _7261 = f_a_rst[1:1];
    assign _7262 = f_act_en & _7261;
    assign _7272 = _7262 ? _7271 : _7269;
    assign _7274 = _2554 ? _1418 : _7272;
    assign _332 = _7274;
    always @(posedge _376) begin
        if (_374)
            _442 <= _1418;
        else
            _442 <= _332;
    end
    assign _931 = _887[25:24];
    always @* begin
        case (_931)
        0:
            _932 = f_clk0;
        1:
            _932 = _442;
        2:
            _932 = _445;
        default:
            _932 = _445;
        endcase
    end
    assign _934 = _932 == _1293;
    assign _1016 = _934 ? _1015 : _1012;
    assign _425 = { f_in_eval,
                    f_in_eval };
    assign _426 = { _425,
                    _425 };
    assign _427 = { _426,
                    _426 };
    assign _899 = _398[511:400];
    assign f_chgmask3 = _899[23:16];
    assign _893 = _398[399:288];
    assign f_chgmask2 = _893[23:16];
    assign f_chgmask0 = _399[23:16];
    always @* begin
        case (f_winner)
        0:
            _7297 = f_chgmask0;
        1:
            _7297 = f_chgmask1;
        2:
            _7297 = f_chgmask2;
        default:
            _7297 = f_chgmask3;
        endcase
    end
    assign _7298 = _1435 ? _7297 : _1527;
    assign _7299 = ~ _7298;
    assign f_watch = _487[57:50];
    assign _7294 = ~ f_watch;
    assign _7295 = f_changed_all & _7294;
    assign _7300 = _7295 & _7299;
    assign _7290 = _1505[0:0];
    assign _7283 = _1575[3:0];
    assign _7285 = _7283 == _2372;
    assign _7280 = _1575[4:4];
    assign _7281 = ~ _7280;
    assign _7278 = _1575[5:5];
    assign _7276 = _1489 == _1304;
    assign _7277 = _1488 & _7276;
    assign _7279 = _7277 & _7278;
    assign _7282 = _7279 & _7281;
    assign _7286 = _7282 & _7285;
    assign _7291 = _7286 ? _7290 : _7289;
    assign _333 = _7291;
    always @(posedge _376) begin
        if (_374)
            _7289 <= _1296;
        else
            _7289 <= _333;
    end
    assign _7292 = f_in_eval & _7289;
    assign _7301 = _7292 ? _7300 : _1527;
    always @(posedge _376) begin
        if (_374)
            _7304 <= _1527;
        else
            _7304 <= _7301;
    end
    assign f_kept = _7304;
    assign _428 = f_kept & _427;
    always @(posedge _376) begin
        if (_374)
            _422 <= _1527;
        else
            _422 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _422;
    assign _7306 = _383 == _1519;
    assign _7308 = _7306 ? _1527 : f_changed;
    assign _7305 = _383 == _1518;
    assign _7309 = _7305 ? f_changed_all : _7308;
    assign _7311 = _2554 ? _1527 : _7309;
    assign _335 = _7311;
    always @(posedge _376) begin
        if (_374)
            f_changed <= _1527;
        else
            f_changed <= _335;
    end
    assign _424 = f_changed | f_chg_now;
    assign f_changed_all = _424 | _428;
    assign _925 = f_changed_all & f_chgmask1;
    assign _927 = _925 == _1527;
    assign _928 = ~ _927;
    assign f_chgmask1 = _887[23:16];
    assign _924 = f_chgmask1 == _1527;
    assign _929 = _924 | _928;
    assign _918 = _887[7:0];
    assign _916 = _887[15:8];
    assign _337 = pins_in;
    always @(posedge _376) begin
        if (_374)
            _403 <= _1527;
        else
            _403 <= _337;
    end
    always @(posedge _376) begin
        if (_374)
            f_pins_s <= _1527;
        else
            f_pins_s <= _403;
    end
    assign _917 = f_pins_s ^ _916;
    assign _919 = _917 & _918;
    assign _921 = _919 == _1527;
    assign _887 = _398[287:176];
    assign f_valid1 = _887[111:111];
    assign _922 = f_valid1 & _921;
    assign _930 = _922 & _929;
    assign _1017 = _930 & _1016;
    assign _1027 = _1017 & _1026;
    assign _1066 = _1027 & _1065;
    assign _1067 = f_in_eval & _1066;
    assign _1071 = _1067 & _1070;
    assign f_fire1 = _1071 & _914;
    assign _1234 = f_fire1 ? _1518 : _1232;
    assign f_winner = f_fire0 ? _2759 : _1234;
    always @* begin
        case (f_winner)
        0:
            _7182 = _7178;
        1:
            _7182 = _7179;
        2:
            _7182 = _7180;
        default:
            _7182 = _7181;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7183 : _7182;
    assign _7312 = f_a_rst[0:0];
    assign _2559 = f_beat == _3626;
    assign f_in_fetch = _383 == _1518;
    assign f_entry_now = f_in_fetch & _2559;
    assign f_act_en = f_entry_now | _1435;
    assign _7313 = f_act_en & _7312;
    assign _7323 = _7313 ? _7322 : _7320;
    assign _7325 = _2554 ? _1418 : _7323;
    assign _338 = _7325;
    always @(posedge _376) begin
        if (_374)
            f_clk0 <= _1418;
        else
            f_clk0 <= _338;
    end
    assign _2795 = _487[33:32];
    always @* begin
        case (_2795)
        0:
            _2796 = f_clk0;
        1:
            _2796 = _442;
        2:
            _2796 = _445;
        default:
            _2796 = _445;
        endcase
    end
    assign _2794 = _487[49:34];
    assign _2797 = _2794 < _2796;
    assign _487 = _398[63:0];
    assign _2792 = _487[31:31];
    assign _2790 = ~ _1435;
    assign _2791 = f_in_eval & _2790;
    assign _2793 = _2791 & _2792;
    assign _2798 = _2793 & _2797;
    assign _2803 = _2798 & _2802;
    assign _2825 = _2803 | f_unexp_now;
    assign f_viol_now = _2825 | f_amb_now;
    assign _7331 = f_viol_now ? _7330 : f_beat;
    assign _7334 = _1435 ? _7333 : _7331;
    assign _7327 = _383 == _1519;
    assign _7335 = _7327 ? _7334 : f_beat;
    assign _7326 = _383 == _1518;
    assign _7338 = _7326 ? _7337 : _7335;
    assign _7340 = _2554 ? _1304 : _7338;
    assign _339 = _7340;
    always @(posedge _376) begin
        if (_374)
            f_beat <= _1304;
        else
            f_beat <= _339;
    end
    assign _7343 = f_beat == _3626;
    assign _7344 = _7343 ? _349 : _388;
    assign _7341 = _383 == _1518;
    assign _7345 = _7341 ? _7344 : _388;
    assign _340 = _7345;
    always @(posedge _376) begin
        if (_374)
            _388 <= _1593;
        else
            _388 <= _340;
    end
    assign _398 = { _388,
                    _391,
                    _394,
                    _397 };
    assign _399 = _398[175:64];
    assign f_valid0 = _399[111:111];
    assign _413 = f_valid0 & _412;
    assign _435 = _413 & _434;
    assign _735 = _435 & _734;
    assign _825 = _735 & _824;
    assign _872 = _825 & _871;
    assign f_in_eval = _383 == _1519;
    assign _873 = f_in_eval & _872;
    assign _882 = _873 & _881;
    assign f_fire0 = _882 & _914;
    assign _1324 = f_fire0 | f_fire1;
    assign _1325 = _1324 | f_fire2;
    assign _1435 = _1325 | f_fire3;
    assign _7609 = _1435 ? _7608 : _7606;
    assign _7594 = _383 == _1577;
    assign _7596 = _7594 ? _2759 : _383;
    assign _7592 = _383 == _1519;
    assign _7610 = _7592 ? _7609 : _7596;
    assign _7591 = _383 == _1518;
    assign _7613 = _7591 ? _7612 : _7610;
    assign _7348 = _1505[1:1];
    assign _7347 = _3807 == _2437;
    assign _7349 = _7347 ? _7348 : _1296;
    assign _7350 = _3805 ? _7349 : _1296;
    assign _341 = _7350;
    always @(posedge _376) begin
        if (_374)
            _2557 <= _1296;
        else
            _2557 <= _341;
    end
    assign _7615 = _2557 ? _2759 : _7613;
    assign _7353 = _1505[5:0];
    assign _7352 = _3807 == _2422;
    assign _7354 = _7352 ? _7353 : _2550;
    assign _7355 = _3805 ? _7354 : _2550;
    assign _342 = _7355;
    always @(posedge _376) begin
        if (_374)
            _2550 <= _2831;
        else
            _2550 <= _342;
    end
    assign _2551 = { gnd,
                     _2550 };
    assign _2552 = _2551 < _1617;
    assign _7358 = _1505[5:0];
    assign _7357 = _3807 == _2427;
    assign _7359 = _7357 ? _7358 : _2545;
    assign _7360 = _3805 ? _7359 : _2545;
    assign _343 = _7360;
    always @(posedge _376) begin
        if (_374)
            _2545 <= _2831;
        else
            _2545 <= _343;
    end
    assign gnd = 1'b0;
    assign _2546 = { gnd,
                     _2545 };
    assign _2547 = _2546 < _1617;
    assign _2553 = _2547 & _2552;
    assign _7367 = _7366 ? _1505 : _7363;
    assign _7368 = _3894 ? _7367 : _7363;
    assign _344 = _7368;
    always @(posedge _376) begin
        if (_374)
            _7363 <= _1527;
        else
            _7363 <= _344;
    end
    assign _7375 = _7374 ? _1505 : _7371;
    assign _7376 = _3894 ? _7375 : _7371;
    assign _345 = _7376;
    always @(posedge _376) begin
        if (_374)
            _7371 <= _1527;
        else
            _7371 <= _345;
    end
    assign _7383 = _7382 ? _1505 : _7379;
    assign _7384 = _3894 ? _7383 : _7379;
    assign _346 = _7384;
    always @(posedge _376) begin
        if (_374)
            _7379 <= _1527;
        else
            _7379 <= _346;
    end
    assign _7391 = _7390 ? _1505 : _7387;
    assign _7392 = _3894 ? _7391 : _7387;
    assign _347 = _7392;
    always @(posedge _376) begin
        if (_374)
            _7387 <= _1527;
        else
            _7387 <= _347;
    end
    assign _7580 = { _7387,
                     _7379,
                     _7371,
                     _7363 };
    assign _7578 = 32'b11111111111111111111111111111111;
    assign _7507 = 32'b11101101101110001000001100100000;
    assign _7505 = _7499[31:1];
    assign _7506 = { _1296,
                     _7505 };
    assign _7508 = _7506 ^ _7507;
    assign _7502 = _7499[31:1];
    assign _7503 = { _1296,
                     _7502 };
    assign _7495 = _7489[31:1];
    assign _7496 = { _1296,
                     _7495 };
    assign _7498 = _7496 ^ _7507;
    assign _7492 = _7489[31:1];
    assign _7493 = { _1296,
                     _7492 };
    assign _7485 = _7479[31:1];
    assign _7486 = { _1296,
                     _7485 };
    assign _7488 = _7486 ^ _7507;
    assign _7482 = _7479[31:1];
    assign _7483 = { _1296,
                     _7482 };
    assign _7475 = _7469[31:1];
    assign _7476 = { _1296,
                     _7475 };
    assign _7478 = _7476 ^ _7507;
    assign _7472 = _7469[31:1];
    assign _7473 = { _1296,
                     _7472 };
    assign _7465 = _7459[31:1];
    assign _7466 = { _1296,
                     _7465 };
    assign _7468 = _7466 ^ _7507;
    assign _7462 = _7459[31:1];
    assign _7463 = { _1296,
                     _7462 };
    assign _7455 = _7449[31:1];
    assign _7456 = { _1296,
                     _7455 };
    assign _7458 = _7456 ^ _7507;
    assign _7452 = _7449[31:1];
    assign _7453 = { _1296,
                     _7452 };
    assign _7445 = _7439[31:1];
    assign _7446 = { _1296,
                     _7445 };
    assign _7448 = _7446 ^ _7507;
    assign _7442 = _7439[31:1];
    assign _7443 = { _1296,
                     _7442 };
    assign _7435 = _7429[31:1];
    assign _7436 = { _1296,
                     _7435 };
    assign _7438 = _7436 ^ _7507;
    assign _7432 = _7429[31:1];
    assign _7433 = { _1296,
                     _7432 };
    assign _7426 = _349[127:120];
    assign _7425 = _349[119:112];
    assign _7424 = _349[111:104];
    assign _7423 = _349[103:96];
    assign _7422 = _349[95:88];
    assign _7421 = _349[87:80];
    assign _7420 = _349[79:72];
    assign _7419 = _349[71:64];
    assign _7418 = _349[63:56];
    assign _7417 = _349[55:48];
    assign _7416 = _349[47:40];
    assign _7415 = _349[39:32];
    assign _7414 = _349[31:24];
    assign _7413 = _349[23:16];
    assign _7412 = _349[15:8];
    assign _349 = ram_rec_rdata;
    assign _7411 = _349[7:0];
    assign _7408 = f_sw_cnt[3:0];
    assign _7410 = _7408 - _2432;
    always @* begin
        case (_7410)
        0:
            _7427 = _7411;
        1:
            _7427 = _7412;
        2:
            _7427 = _7413;
        3:
            _7427 = _7414;
        4:
            _7427 = _7415;
        5:
            _7427 = _7416;
        6:
            _7427 = _7417;
        7:
            _7427 = _7418;
        8:
            _7427 = _7419;
        9:
            _7427 = _7420;
        10:
            _7427 = _7421;
        11:
            _7427 = _7422;
        12:
            _7427 = _7423;
        13:
            _7427 = _7424;
        14:
            _7427 = _7425;
        default:
            _7427 = _7426;
        endcase
    end
    assign _7428 = { _4031,
                     _7427 };
    assign _7405 = f_sw_cnt == _1311;
    assign _7406 = ~ _7405;
    assign _7510 = _7406 ? _7509 : _7403;
    assign _7403 = _7398 ? _7578 : _7401;
    assign _7511 = f_sweeping ? _7510 : _7403;
    assign _350 = _7511;
    always @(posedge _376) begin
        if (_374)
            _7401 <= _7578;
        else
            _7401 <= _350;
    end
    assign _7429 = _7401 ^ _7428;
    assign _7430 = _7429[0:0];
    assign _7439 = _7430 ? _7438 : _7433;
    assign _7440 = _7439[0:0];
    assign _7449 = _7440 ? _7448 : _7443;
    assign _7450 = _7449[0:0];
    assign _7459 = _7450 ? _7458 : _7453;
    assign _7460 = _7459[0:0];
    assign _7469 = _7460 ? _7468 : _7463;
    assign _7470 = _7469[0:0];
    assign _7479 = _7470 ? _7478 : _7473;
    assign _7480 = _7479[0:0];
    assign _7489 = _7480 ? _7488 : _7483;
    assign _7490 = _7489[0:0];
    assign _7499 = _7490 ? _7498 : _7493;
    assign _7500 = _7499[0:0];
    assign _7509 = _7500 ? _7508 : _7503;
    assign _7579 = _7509 ^ _7578;
    assign f_sw_match = _7579 == _7580;
    assign _7582 = f_sw_last ? f_sw_match : _7577;
    assign _7584 = _7565 ? _1296 : _7582;
    assign _1958 = ~ f_sweeping;
    assign _1957 = _1956 & _1555;
    assign f_store_we = _1957 & _1958;
    assign _7572 = f_store_we | _7562;
    assign _7573 = _7572 | f_spec_we;
    assign _7575 = _7573 ? _1296 : f_image_valid;
    assign _7577 = _7398 ? _1296 : _7575;
    assign _1616 = 7'b1000000;
    assign _7524 = _1616 < _7514;
    assign _7518 = _1505[6:0];
    assign _7519 = _7517 ? _7518 : _7514;
    assign _7520 = _3894 ? _7519 : _7514;
    assign _351 = _7520;
    always @(posedge _376) begin
        if (_374)
            _7514 <= _1514;
        else
            _7514 <= _351;
    end
    assign _7522 = _7514 == _1514;
    assign _7525 = _7522 | _7524;
    assign _7527 = _7525 ? _1616 : _7514;
    assign _7528 = f_spec_we ? _7527 : _1617;
    assign _352 = _7528;
    always @(posedge _376) begin
        if (_374)
            _1617 <= _1616;
        else
            _1617 <= _352;
    end
    assign _1619 = { _1617,
                     _2831 };
    assign _7531 = 13'b0000000000001;
    assign _7532 = f_sw_cnt + _7531;
    assign _7530 = _7398 ? _1311 : f_sw_cnt;
    assign _7533 = f_sweeping ? _7532 : _7530;
    assign _353 = _7533;
    always @(posedge _376) begin
        if (_374)
            f_sw_cnt <= _1311;
        else
            f_sw_cnt <= _353;
    end
    assign f_sw_last = f_sw_cnt == _1619;
    assign _7568 = f_sw_last ? _1296 : _7558;
    assign _7515 = _1575[3:0];
    assign _7517 = _7515 == _2367;
    assign _7536 = _7517 ? _3883 : _1296;
    assign _7537 = _3894 ? _7536 : _1296;
    assign _354 = _7537;
    always @(posedge _376) begin
        if (_374)
            _4051 <= _1296;
        else
            _4051 <= _354;
    end
    assign f_spec_we = _4051 & _1555;
    assign _7364 = _1575[3:0];
    assign _7366 = _7364 == _2397;
    assign _7540 = _7366 ? _3883 : _1296;
    assign _7372 = _1575[3:0];
    assign _7374 = _7372 == _2392;
    assign _7542 = _7374 ? _3883 : _7540;
    assign _7380 = _1575[3:0];
    assign _7382 = _7380 == _2387;
    assign _7544 = _7382 ? _3883 : _7542;
    assign _7388 = _1575[3:0];
    assign _7390 = _7388 == _2382;
    assign _7546 = _7390 ? _3883 : _7544;
    assign _3893 = _1575[4:4];
    assign _3890 = _1575[5:5];
    assign _3891 = ~ _3890;
    assign _3888 = _1489 == _1304;
    assign _3889 = _1488 & _3888;
    assign _3892 = _3889 & _3891;
    assign _3894 = _3892 & _3893;
    assign _7547 = _3894 ? _7546 : _1296;
    assign _355 = _7547;
    always @(posedge _376) begin
        if (_374)
            _7562 <= _1296;
        else
            _7562 <= _355;
    end
    assign _2513 = _1575[3:0];
    assign _2515 = _2513 == _2361;
    assign _7550 = _2515 ? _3883 : _1296;
    assign _1590 = _1489 == _3608;
    assign _1591 = _1488 & _1590;
    assign _7551 = _1591 ? _7550 : _1296;
    assign _356 = _7551;
    always @(posedge _376) begin
        if (_374)
            _1956 <= _1296;
        else
            _1956 <= _356;
    end
    assign _7559 = _2538 | _1956;
    assign _7563 = _7559 | _7562;
    assign _7564 = _7563 | f_spec_we;
    assign _7565 = f_sweeping & _7564;
    assign _7570 = _7565 ? _1296 : _7568;
    assign _7397 = ~ f_sweeping;
    assign _7554 = _1505[4:4];
    assign _7553 = _3807 == _2437;
    assign _7555 = _7553 ? _7554 : _1296;
    assign _7556 = _3805 ? _7555 : _1296;
    assign _357 = _7556;
    always @(posedge _376) begin
        if (_374)
            _7395 <= _1296;
        else
            _7395 <= _357;
    end
    assign _7396 = _7395 & _1555;
    assign _7398 = _7396 & _7397;
    assign _7558 = _7398 ? _3883 : f_sweeping;
    assign _7571 = f_sweeping ? _7570 : _7558;
    assign _358 = _7571;
    always @(posedge _376) begin
        if (_374)
            f_sweeping <= _1296;
        else
            f_sweeping <= _358;
    end
    assign _7585 = f_sweeping ? _7584 : _7577;
    assign _359 = _7585;
    always @(posedge _376) begin
        if (_374)
            f_image_valid <= _1296;
        else
            f_image_valid <= _359;
    end
    assign _7588 = _1505[0:0];
    assign _3807 = _1575[3:0];
    assign _7587 = _3807 == _2437;
    assign _7589 = _7587 ? _7588 : _1296;
    assign _3803 = _1575[4:4];
    assign _3804 = ~ _3803;
    assign _3800 = _1575[5:5];
    assign _3801 = ~ _3800;
    assign _3798 = _1489 == _1304;
    assign _1487 = ~ _1486;
    assign _1482 = _1476 & _1481;
    assign _1488 = _1482 & _1487;
    assign _3799 = _1488 & _3798;
    assign _3802 = _3799 & _3801;
    assign _3805 = _3802 & _3804;
    assign _7590 = _3805 ? _7589 : _1296;
    assign _360 = _7590;
    always @(posedge _376) begin
        if (_374)
            _2538 <= _1296;
        else
            _2538 <= _360;
    end
    assign _2542 = _2538 & f_image_valid;
    assign _2554 = _2542 & _2553;
    assign _7617 = _2554 ? _1518 : _7615;
    assign _361 = _7617;
    always @(posedge _376) begin
        if (_374)
            _383 <= _2759;
        else
            _383 <= _361;
    end
    assign _1555 = _383 == _2759;
    assign _2785 = ~ _1555;
    assign _362 = _2785;
    assign _7684 = { _362,
                     _122,
                     _120,
                     _113,
                     _7682,
                     _7683,
                     _110,
                     _109 };
    assign _7681 = _1575[3:0];
    always @* begin
        case (_7681)
        0:
            _7698 = _7684;
        1:
            _7698 = _1438;
        2:
            _7698 = _7686;
        3:
            _7698 = _7688;
        4:
            _7698 = _2644;
        5:
            _7698 = _781;
        6:
            _7698 = _7689;
        7:
            _7698 = _7691;
        8:
            _7698 = _7692;
        9:
            _7698 = _7693;
        10:
            _7698 = _7694;
        11:
            _7698 = _7695;
        12:
            _7698 = _7696;
        13:
            _7698 = _7697;
        14:
            _7698 = _5194;
        default:
            _7698 = _5187;
        endcase
    end
    assign _7680 = _1575[4:4];
    assign _7716 = _7680 ? _7715 : _7698;
    assign _7679 = _1575[5:5];
    assign _7739 = _7679 ? _7738 : _7716;
    assign _7677 = _1575[4:4];
    assign _7636 = _1575[15:3];
    assign _7638 = { _7636,
                     _1304 };
    assign _7635 = _1575 + _7318;
    assign _7630 = _1575[2:0];
    assign _7632 = _7630 == _3632;
    assign _7629 = _1489 == _3620;
    assign _7633 = _7629 & _7632;
    assign _7639 = _7633 ? _7638 : _7635;
    assign _7625 = _1575[15:8];
    assign _7626 = { _7625,
                     _1505 };
    assign _7622 = _1575[7:0];
    assign _7623 = { _1505,
                     _7622 };
    assign _7621 = _1479 == _1518;
    assign _7624 = _7621 ? _7623 : _1575;
    assign _7619 = _1479 == _1519;
    assign _7627 = _7619 ? _7626 : _7624;
    assign _7640 = _1481 ? _7639 : _7627;
    assign _7641 = _1476 ? _7640 : _1575;
    assign _363 = _7641;
    always @(posedge _376) begin
        if (_374)
            _1575 <= _1418;
        else
            _1575 <= _363;
    end
    assign _7676 = _1575[5:5];
    assign _7678 = _7676 & _7677;
    assign _7761 = _7678 ? _7760 : _7739;
    assign _1489 = _1485[2:0];
    always @* begin
        case (_1489)
        0:
            _7785 = _7761;
        1:
            _7785 = _1527;
        2:
            _7785 = _7768;
        3:
            _7785 = _7778;
        4:
            _7785 = _1527;
        5:
            _7785 = _7781;
        6:
            _7785 = _1527;
        default:
            _7785 = _7784;
        endcase
    end
    assign _365 = mosi;
    always @(posedge _376) begin
        if (_374)
            _1501 <= _1296;
        else
            _1501 <= _365;
    end
    always @(posedge _376) begin
        if (_374)
            _1504 <= _1296;
        else
            _1504 <= _1501;
    end
    assign _7642 = _1505[6:0];
    assign _7643 = _1470 ? _7642 : _1498;
    assign _366 = _7643;
    always @(posedge _376) begin
        if (_374)
            _1498 <= _1514;
        else
            _1498 <= _366;
    end
    assign _1505 = { _1498,
                     _1504 };
    assign _7649 = _1479 == _2759;
    assign _7650 = _7649 ? _1505 : _1485;
    assign _7651 = _1476 ? _7650 : _1485;
    assign _7653 = _7647 ? _1527 : _7651;
    assign _367 = _7653;
    always @(posedge _376) begin
        if (_374)
            _1485 <= _1527;
        else
            _1485 <= _367;
    end
    assign _1486 = _1485[7:7];
    assign _7658 = _1479 + _1518;
    assign _7655 = _1479 == _1577;
    assign _7656 = ~ _7655;
    assign _7659 = _7656 ? _7658 : _1479;
    assign _1475 = _1473 == _3644;
    assign _1476 = _1470 & _1475;
    assign _7660 = _1476 ? _7659 : _1479;
    assign _7662 = _7647 ? _2759 : _7660;
    assign _368 = _7662;
    always @(posedge _376) begin
        if (_374)
            _1479 <= _2759;
        else
            _1479 <= _368;
    end
    assign _1481 = _1479 == _1577;
    assign _7674 = _1481 & _1486;
    assign _7786 = _7674 ? _7785 : _1527;
    assign _7671 = _7670[6:0];
    assign _7673 = { _7671,
                     _1296 };
    assign _7664 = _1473 + _3608;
    assign _1469 = ~ _1468;
    assign _1465 = _1458 & _1464;
    assign _1470 = _1465 & _1469;
    assign _7665 = _1470 ? _7664 : _1473;
    assign _7667 = _7647 ? _1304 : _7665;
    assign _369 = _7667;
    always @(posedge _376) begin
        if (_374)
            _1473 <= _1304;
        else
            _1473 <= _369;
    end
    assign _4034 = _1473 == _1304;
    assign _7787 = _4034 ? _7786 : _7673;
    always @(posedge _376) begin
        if (_374)
            _1468 <= _1296;
        else
            _1468 <= _1464;
    end
    assign _371 = sck;
    always @(posedge _376) begin
        if (_374)
            _1461 <= _1296;
        else
            _1461 <= _371;
    end
    always @(posedge _376) begin
        if (_374)
            _1464 <= _1296;
        else
            _1464 <= _1461;
    end
    assign _4027 = ~ _1464;
    assign _4028 = _1458 & _4027;
    assign _4029 = _4028 & _1468;
    assign _7788 = _4029 ? _7787 : _7670;
    assign _7646 = ~ _1457;
    always @(posedge _376) begin
        if (_374)
            _7645 <= vdd;
        else
            _7645 <= _1457;
    end
    assign _7647 = _7645 & _7646;
    assign _7792 = _7647 ? _7791 : _7788;
    assign _372 = _7792;
    always @(posedge _376) begin
        if (_374)
            _7670 <= _1527;
        else
            _7670 <= _372;
    end
    assign _7793 = _7670[7:7];
    assign vdd = 1'b1;
    assign _374 = clear;
    assign _376 = clock;
    assign _378 = cs_n;
    always @(posedge _376) begin
        if (_374)
            _1455 <= vdd;
        else
            _1455 <= _378;
    end
    always @(posedge _376) begin
        if (_374)
            _1457 <= vdd;
        else
            _1457 <= _1455;
    end
    assign _1458 = ~ _1457;
    assign _7794 = _1458 & _7793;
    assign miso = _7794;
    assign irq = _2858;
    assign viol = _2829;
    assign entry = f_in_fetch;
    assign dbg = _2824;
    assign pins_out = _2772;
    assign pins_oe = _2737;
    assign ram_rec_addr = _2535;
    assign ram_rec_re = _2509;
    assign ram_rec_we = _2443;
    assign ram_rec_wdata = _2442;
    assign ram_cov_addr = _1588;
    assign ram_cov_re = _1569;
    assign ram_cov_we = _1566;
    assign ram_cov_wdata = _1550;

endmodule
