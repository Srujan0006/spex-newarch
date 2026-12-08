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
    wire [7:0] _2762;
    wire [7:0] _2763;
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
    wire [7:0] _2663;
    wire [7:0] _2664;
    wire [7:0] _2666;
    wire [7:0] _2668;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2764;
    wire [7:0] _2844;
    wire _2759;
    wire _2758;
    wire _2756;
    wire _2757;
    wire _2755;
    wire _2754;
    wire _2753;
    wire [2:0] _2752;
    reg _2760;
    wire _2750;
    wire _2749;
    wire _2747;
    wire _2748;
    wire _2746;
    wire _2745;
    wire _2744;
    wire [2:0] _2743;
    reg _2751;
    wire _2741;
    wire _2740;
    wire _2738;
    wire _2739;
    wire _2737;
    wire _2736;
    wire _2735;
    wire [2:0] _2734;
    reg _2742;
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
    wire _2691;
    wire _2692;
    wire _2690;
    wire _2689;
    wire [3:0] _2834;
    wire [7:0] _2836;
    wire [1:0] _2831;
    wire [5:0] _2830;
    wire [7:0] _2832;
    wire [6:0] _2826;
    wire [7:0] _2828;
    wire _2825;
    wire [7:0] _2829;
    wire _2824;
    wire [7:0] _2833;
    wire _2823;
    wire [7:0] _2837;
    wire [3:0] _2819;
    wire [7:0] _2821;
    wire [5:0] _2815;
    wire [7:0] _2817;
    wire [6:0] _2811;
    wire [7:0] _2813;
    wire _2810;
    wire [7:0] _2814;
    wire _2809;
    wire [7:0] _2818;
    wire _2808;
    wire [7:0] _2822;
    wire [3:0] _2804;
    wire [7:0] _2806;
    wire [5:0] _2800;
    wire [7:0] _2802;
    wire [6:0] _2796;
    wire [7:0] _2798;
    wire _2795;
    wire [7:0] _2799;
    wire _2794;
    wire [7:0] _2803;
    wire _2793;
    wire [7:0] _2807;
    wire [3:0] _2789;
    wire [7:0] _2791;
    wire [5:0] _2785;
    wire [7:0] _2787;
    wire [6:0] _2781;
    wire [7:0] _2783;
    wire _2780;
    wire [7:0] _2784;
    wire _2779;
    wire [7:0] _2788;
    wire _2778;
    wire [7:0] _2792;
    reg [7:0] _2838;
    wire [7:0] _2839;
    wire [3:0] _2657;
    wire [7:0] _2659;
    wire [5:0] _2653;
    wire [7:0] _2655;
    wire [6:0] _2649;
    wire [7:0] _2651;
    wire [7:0] _2646;
    wire [7:0] _2645;
    wire [7:0] _2644;
    wire [1:0] _2642;
    wire _2639;
    wire [1:0] _2643;
    reg [7:0] _2648;
    wire _2636;
    wire [7:0] _2652;
    wire _2635;
    wire [7:0] _2656;
    wire _2634;
    wire [7:0] _2660;
    wire [3:0] _2629;
    wire [7:0] _2631;
    wire [5:0] _2625;
    wire [7:0] _2627;
    wire [6:0] _2621;
    wire [7:0] _2623;
    wire [1:0] _2614;
    wire _2611;
    wire [1:0] _2615;
    reg [7:0] _2620;
    wire _2608;
    wire [7:0] _2624;
    wire _2607;
    wire [7:0] _2628;
    wire _2606;
    wire [7:0] _2632;
    wire [3:0] _2601;
    wire [7:0] _2603;
    wire [5:0] _2597;
    wire [7:0] _2599;
    wire [6:0] _2593;
    wire [7:0] _2595;
    wire [1:0] _2586;
    wire _2583;
    wire [1:0] _2587;
    reg [7:0] _2592;
    wire _2580;
    wire [7:0] _2596;
    wire _2579;
    wire [7:0] _2600;
    wire _2578;
    wire [7:0] _2604;
    wire [3:0] _2573;
    wire [7:0] _2575;
    wire [5:0] _2569;
    wire [7:0] _2571;
    wire [6:0] _2565;
    wire [7:0] _2567;
    wire [1:0] _2558;
    wire _2555;
    wire [1:0] _2559;
    reg [7:0] _2564;
    wire _2552;
    wire [7:0] _2568;
    wire _2551;
    wire [7:0] _2572;
    wire _2550;
    wire [7:0] _2576;
    reg [7:0] _2661;
    wire _2541;
    wire f_a_tx_en;
    wire [7:0] _2662;
    wire [7:0] _2776;
    wire [7:0] _2772;
    wire [7:0] _2770;
    wire [7:0] _2769;
    wire [7:0] _2768;
    wire [7:0] _2767;
    reg [7:0] _2771;
    wire [7:0] _2773;
    wire [7:0] _2774;
    wire [7:0] _2528;
    wire [7:0] _2526;
    wire [7:0] _2525;
    wire [7:0] _2524;
    wire [7:0] _2523;
    reg [7:0] _2527;
    wire [7:0] f_a_mask;
    wire [7:0] _2765;
    wire [7:0] _2766;
    wire [7:0] _2775;
    wire [7:0] _2777;
    wire [7:0] _2840;
    wire _2517;
    wire f_drive;
    wire _2519;
    wire [7:0] _2841;
    wire [7:0] _2843;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2686;
    wire [23:0] _2681;
    wire [2:0] _2682;
    reg _2697;
    wire [7:0] _2761;
    wire [7:0] _2845;
    reg [1:0] _2889;
    wire [3:0] _2896;
    reg _2855;
    wire [3:0] _2862;
    reg [1:0] _2851;
    wire [1:0] _2848;
    wire [3:0] _2852;
    wire [3:0] _2847;
    wire [1:0] _2846;
    reg [3:0] _2897;
    reg _2902;
    wire _8149;
    wire _8148;
    wire [7:0] _8150;
    wire [7:0] _2958;
    wire [7:0] _34;
    reg [7:0] _2937;
    wire [7:0] _35;
    wire [7:0] _8143;
    wire [4:0] _3173;
    wire _3174;
    wire _3175;
    reg [7:0] _3176;
    wire [4:0] _3167;
    wire _3168;
    wire _3169;
    reg [7:0] _3170;
    wire [4:0] _3161;
    wire _3162;
    wire _3163;
    reg [7:0] _3164;
    wire [4:0] _3155;
    wire _3156;
    wire _3157;
    reg [7:0] _3158;
    wire [4:0] _3149;
    wire _3150;
    wire _3151;
    reg [7:0] _3152;
    wire [4:0] _3143;
    wire _3144;
    wire _3145;
    reg [7:0] _3146;
    wire [4:0] _3137;
    wire _3138;
    wire _3139;
    reg [7:0] _3140;
    wire [4:0] _3131;
    wire _3132;
    wire _3133;
    reg [7:0] _3134;
    wire [4:0] _3125;
    wire _3126;
    wire _3127;
    reg [7:0] _3128;
    wire [4:0] _3119;
    wire _3120;
    wire _3121;
    reg [7:0] _3122;
    wire [4:0] _3113;
    wire _3114;
    wire _3115;
    reg [7:0] _3116;
    wire [4:0] _3107;
    wire _3108;
    wire _3109;
    reg [7:0] _3110;
    wire [4:0] _3101;
    wire _3102;
    wire _3103;
    reg [7:0] _3104;
    wire [4:0] _3095;
    wire _3096;
    wire _3097;
    reg [7:0] _3098;
    wire [4:0] _3089;
    wire _3090;
    wire _3091;
    reg [7:0] _3092;
    wire [4:0] _3083;
    wire _3084;
    wire _3085;
    reg [7:0] _3086;
    wire [4:0] _3077;
    wire _3078;
    wire _3079;
    reg [7:0] _3080;
    wire [4:0] _3071;
    wire _3072;
    wire _3073;
    reg [7:0] _3074;
    wire [4:0] _3065;
    wire _3066;
    wire _3067;
    reg [7:0] _3068;
    wire [4:0] _3059;
    wire _3060;
    wire _3061;
    reg [7:0] _3062;
    wire [4:0] _3053;
    wire _3054;
    wire _3055;
    reg [7:0] _3056;
    wire [4:0] _3047;
    wire _3048;
    wire _3049;
    reg [7:0] _3050;
    wire [4:0] _3041;
    wire _3042;
    wire _3043;
    reg [7:0] _3044;
    wire [4:0] _3035;
    wire _3036;
    wire _3037;
    reg [7:0] _3038;
    wire [4:0] _3029;
    wire _3030;
    wire _3031;
    reg [7:0] _3032;
    wire [4:0] _3023;
    wire _3024;
    wire _3025;
    reg [7:0] _3026;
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
    wire [4:0] _2969;
    wire [4:0] _2970;
    wire [4:0] _2964;
    wire [4:0] _2965;
    wire [4:0] _2971;
    reg [4:0] _2974;
    wire [4:0] _36;
    wire _2988;
    wire _2989;
    reg [7:0] _2990;
    wire [4:0] _2983;
    wire [4:0] _2984;
    wire [4:0] _37;
    reg [4:0] _2968;
    reg [7:0] _3177;
    wire [7:0] _38;
    wire [7:0] _8140;
    wire [7:0] _8134;
    wire [7:0] _8133;
    wire [7:0] _8132;
    wire [7:0] _8131;
    wire [7:0] _8130;
    wire [2:0] _3716;
    wire _3717;
    wire _3718;
    wire [47:0] _3715;
    reg [47:0] _3719;
    wire [2:0] _3710;
    wire _3711;
    wire _3712;
    reg [47:0] _3713;
    wire [2:0] _3704;
    wire _3705;
    wire _3706;
    reg [47:0] _3707;
    wire [2:0] _3698;
    wire _3699;
    wire _3700;
    reg [47:0] _3701;
    wire [2:0] _3692;
    wire _3693;
    wire _3694;
    reg [47:0] _3695;
    wire [2:0] _3686;
    wire _3687;
    wire _3688;
    reg [47:0] _3689;
    wire [2:0] _3680;
    wire _3681;
    wire _3682;
    reg [47:0] _3683;
    wire [2:0] _3186;
    wire [2:0] _3187;
    wire [2:0] _39;
    reg [2:0] _3184;
    wire _3675;
    wire _3676;
    wire [1:0] _2884;
    wire [1:0] _2886;
    wire [2:0] _3655;
    wire [28:0] _3195;
    wire [28:0] _3194;
    wire [28:0] _3197;
    wire [28:0] _3198;
    wire [2:0] _3191;
    wire _3193;
    wire [28:0] _3199;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3653;
    wire [2:0] _3217;
    wire _3213;
    wire _3214;
    wire _3211;
    wire _3215;
    wire [2:0] _3218;
    wire _3208;
    wire _3209;
    wire _3206;
    wire _3205;
    wire _3207;
    wire _3210;
    wire [2:0] _3220;
    wire _3201;
    wire [2:0] _3221;
    wire [2:0] _41;
    reg [2:0] _3204;
    wire _3644;
    wire [2:0] _3646;
    wire [2:0] _3238;
    wire _3234;
    wire _3235;
    wire _3232;
    wire _3236;
    wire [2:0] _3239;
    wire _3229;
    wire _3230;
    wire _3227;
    wire _3226;
    wire _3228;
    wire _3231;
    wire [2:0] _3241;
    wire _3222;
    wire [2:0] _3242;
    wire [2:0] _42;
    reg [2:0] _3225;
    wire _3641;
    wire [2:0] _3643;
    wire [2:0] _3647;
    wire [2:0] _3259;
    wire _3255;
    wire _3256;
    wire _3253;
    wire _3257;
    wire [2:0] _3260;
    wire _3250;
    wire _3251;
    wire _3248;
    wire _3247;
    wire _3249;
    wire _3252;
    wire [2:0] _3262;
    wire _3243;
    wire [2:0] _3263;
    wire [2:0] _43;
    reg [2:0] _3246;
    wire _3637;
    wire [2:0] _3639;
    wire [2:0] _3280;
    wire _3276;
    wire _3277;
    wire _3274;
    wire _3278;
    wire [2:0] _3281;
    wire _3271;
    wire _3272;
    wire _3269;
    wire _3268;
    wire _3270;
    wire _3273;
    wire [2:0] _3283;
    wire _3264;
    wire [2:0] _3284;
    wire [2:0] _44;
    reg [2:0] _3267;
    wire _3634;
    wire [2:0] _3636;
    wire [2:0] _3640;
    wire [2:0] _3648;
    wire [2:0] _3301;
    wire _3297;
    wire _3298;
    wire _3295;
    wire _3299;
    wire [2:0] _3302;
    wire _3292;
    wire _3293;
    wire _3290;
    wire _3289;
    wire _3291;
    wire _3294;
    wire [2:0] _3304;
    wire _3285;
    wire [2:0] _3305;
    wire [2:0] _45;
    reg [2:0] _3288;
    wire _3629;
    wire [2:0] _3631;
    wire [2:0] _3322;
    wire _3318;
    wire _3319;
    wire _3316;
    wire _3320;
    wire [2:0] _3323;
    wire _3313;
    wire _3314;
    wire _3311;
    wire _3310;
    wire _3312;
    wire _3315;
    wire [2:0] _3325;
    wire _3306;
    wire [2:0] _3326;
    wire [2:0] _46;
    reg [2:0] _3309;
    wire _3626;
    wire [2:0] _3628;
    wire [2:0] _3632;
    wire [2:0] _3343;
    wire _3339;
    wire _3340;
    wire _3337;
    wire _3341;
    wire [2:0] _3344;
    wire _3334;
    wire _3335;
    wire _3332;
    wire _3331;
    wire _3333;
    wire _3336;
    wire [2:0] _3346;
    wire _3327;
    wire [2:0] _3347;
    wire [2:0] _47;
    reg [2:0] _3330;
    wire _3622;
    wire [2:0] _3624;
    wire [2:0] _3364;
    wire _3360;
    wire _3361;
    wire _3358;
    wire _3362;
    wire [2:0] _3365;
    wire _3355;
    wire _3356;
    wire _3353;
    wire _3352;
    wire _3354;
    wire _3357;
    wire [2:0] _3367;
    wire _3348;
    wire [2:0] _3368;
    wire [2:0] _48;
    reg [2:0] _3351;
    wire _3619;
    wire [2:0] _3621;
    wire [2:0] _3625;
    wire [2:0] _3633;
    wire [2:0] _3649;
    wire _3614;
    wire _3613;
    wire _3615;
    wire _3611;
    wire _3610;
    wire _3612;
    wire _3616;
    wire _3607;
    wire _3606;
    wire _3608;
    wire _3604;
    wire _3603;
    wire _3605;
    wire _3609;
    wire _3617;
    wire [2:0] _3650;
    wire [2:0] _3387;
    wire _3383;
    wire _3384;
    wire _3381;
    wire _3385;
    wire [2:0] _3388;
    wire _3378;
    wire _3379;
    wire _3377;
    wire _3380;
    wire [2:0] _3390;
    wire _3371;
    wire [2:0] _3376;
    wire _3369;
    wire [2:0] _3391;
    wire [2:0] _49;
    reg [2:0] _3374;
    wire _3592;
    wire _3591;
    wire _3593;
    wire [2:0] _3595;
    wire [2:0] _3409;
    wire _3405;
    wire _3406;
    wire _3403;
    wire _3407;
    wire [2:0] _3410;
    wire _3400;
    wire _3401;
    wire _3399;
    wire _3402;
    wire [2:0] _3412;
    wire _3393;
    wire [2:0] _3398;
    wire _3392;
    wire [2:0] _3413;
    wire [2:0] _50;
    reg [2:0] _3396;
    wire _3587;
    wire _3586;
    wire _3588;
    wire [2:0] _3590;
    wire _3596;
    wire [2:0] _3597;
    wire [2:0] _3431;
    wire _3427;
    wire _3428;
    wire _3425;
    wire _3429;
    wire [2:0] _3432;
    wire _3422;
    wire _3423;
    wire _3421;
    wire _3424;
    wire [2:0] _3434;
    wire _3415;
    wire [2:0] _3420;
    wire _3414;
    wire [2:0] _3435;
    wire [2:0] _51;
    reg [2:0] _3418;
    wire _3580;
    wire _3579;
    wire _3581;
    wire [2:0] _3583;
    wire [2:0] _3453;
    wire _3449;
    wire _3450;
    wire _3447;
    wire _3451;
    wire [2:0] _3454;
    wire _3444;
    wire _3445;
    wire _3443;
    wire _3446;
    wire [2:0] _3456;
    wire _3437;
    wire [2:0] _3442;
    wire _3436;
    wire [2:0] _3457;
    wire [2:0] _52;
    reg [2:0] _3440;
    wire _3575;
    wire _3574;
    wire _3576;
    wire [2:0] _3578;
    wire _3584;
    wire [2:0] _3585;
    wire _3598;
    wire [2:0] _3599;
    wire [2:0] _3475;
    wire _3471;
    wire _3472;
    wire _3469;
    wire _3473;
    wire [2:0] _3476;
    wire _3466;
    wire _3467;
    wire _3465;
    wire _3468;
    wire [2:0] _3478;
    wire _3459;
    wire [2:0] _3464;
    wire _3458;
    wire [2:0] _3479;
    wire [2:0] _53;
    reg [2:0] _3462;
    wire _3566;
    wire _3565;
    wire _3567;
    wire [2:0] _3569;
    wire [2:0] _3497;
    wire _3493;
    wire _3494;
    wire _3491;
    wire _3495;
    wire [2:0] _3498;
    wire _3488;
    wire _3489;
    wire _3487;
    wire _3490;
    wire [2:0] _3500;
    wire _3481;
    wire [2:0] _3486;
    wire _3480;
    wire [2:0] _3501;
    wire [2:0] _54;
    reg [2:0] _3484;
    wire _3561;
    wire _3560;
    wire _3562;
    wire [2:0] _3564;
    wire _3570;
    wire [2:0] _3571;
    wire [2:0] _3519;
    wire _3515;
    wire _3516;
    wire _3513;
    wire _3517;
    wire [2:0] _3520;
    wire _3510;
    wire _3511;
    wire _3509;
    wire _3512;
    wire [2:0] _3522;
    wire _3503;
    wire [2:0] _3508;
    wire _3502;
    wire [2:0] _3523;
    wire [2:0] _55;
    reg [2:0] _3506;
    wire _3554;
    wire _3553;
    wire _3555;
    wire [2:0] _3557;
    wire [2:0] _3541;
    wire _3537;
    wire _3538;
    wire _3535;
    wire _3539;
    wire [2:0] _3542;
    wire _3532;
    wire _3533;
    wire _3531;
    wire _3534;
    wire [2:0] _3544;
    wire _3525;
    wire [2:0] _3530;
    wire _3524;
    wire [2:0] _3545;
    wire [2:0] _56;
    reg [2:0] _3528;
    wire _3549;
    wire _3548;
    wire _3550;
    wire [2:0] _3552;
    wire _3558;
    wire [2:0] _3559;
    wire _3572;
    wire [2:0] _3573;
    wire _3600;
    wire [2:0] _3601;
    wire [2:0] _3602;
    wire [2:0] _3651;
    wire [2:0] _3546;
    wire _3652;
    wire [28:0] _3654;
    wire [31:0] _3656;
    wire [47:0] _3657;
    reg [47:0] _3660;
    wire [47:0] _57;
    reg [47:0] _3677;
    wire [2:0] _3670;
    wire [2:0] _3671;
    wire [2:0] _58;
    reg [2:0] _3668;
    reg [47:0] _3720;
    wire [47:0] _59;
    wire [7:0] _8129;
    wire [2:0] _8128;
    reg [7:0] _8135;
    wire [7:0] _8137;
    wire [7:0] _8126;
    wire [7:0] _8125;
    wire [7:0] _8124;
    wire [31:0] _61;
    wire _3721;
    wire _3722;
    wire [31:0] _3724;
    wire [31:0] _62;
    wire [7:0] _8123;
    wire [1:0] _8122;
    reg [7:0] _8127;
    wire [7:0] _8117;
    wire [7:0] _8115;
    wire [15:0] _63;
    wire [7:0] _8114;
    wire [7:0] _64;
    wire [3:0] _8112;
    wire [7:0] _8113;
    wire [7:0] _8110;
    wire [3:0] _8108;
    wire [7:0] _8109;
    wire [23:0] _3728;
    wire [23:0] _65;
    wire [7:0] _8106;
    wire [7:0] _8105;
    wire [7:0] _8104;
    wire [7:0] _8103;
    wire [7:0] _8102;
    wire [7:0] _3764;
    wire _3760;
    wire _3761;
    wire _3752;
    wire _3749;
    wire _3750;
    wire _3746;
    wire _3743;
    wire _3744;
    wire _3745;
    wire _3747;
    wire _3751;
    wire _3753;
    wire _3739;
    wire _3754;
    wire _3755;
    wire _3762;
    wire [7:0] _3765;
    wire [7:0] _3767;
    wire [7:0] _66;
    reg [7:0] _3758;
    wire [7:0] _3806;
    wire _3802;
    wire _3803;
    wire _3794;
    wire _3791;
    wire _3792;
    wire _3788;
    wire _3785;
    wire _3786;
    wire _3787;
    wire _3789;
    wire _3793;
    wire _3795;
    wire _3738;
    wire _3780;
    wire _3781;
    wire _3796;
    wire _3797;
    wire _3804;
    wire [7:0] _3807;
    wire [7:0] _3809;
    wire [7:0] _67;
    reg [7:0] _3800;
    wire [7:0] _3854;
    wire _3850;
    wire _3851;
    wire _3844;
    wire _3845;
    wire _3852;
    wire [7:0] _3855;
    wire [7:0] _3857;
    wire [7:0] _68;
    reg [7:0] _3848;
    wire [7:0] _3867;
    wire _3863;
    wire _3864;
    wire _3865;
    wire [7:0] _3868;
    wire [7:0] _3870;
    wire [7:0] _69;
    reg [7:0] _3861;
    wire [7:0] _3899;
    wire _3895;
    wire _3896;
    wire _3897;
    wire [7:0] _3900;
    wire _3884;
    wire _3883;
    wire _3885;
    wire _3886;
    wire _70;
    reg _3731;
    wire [7:0] _3902;
    wire [7:0] _71;
    reg [7:0] _3893;
    wire [39:0] _3903;
    wire [39:0] _72;
    wire [7:0] _8101;
    wire [3:0] _8100;
    reg [7:0] _8119;
    wire [7:0] _8097;
    wire [6:0] _73;
    wire [7:0] _8095;
    wire [7:0] _8094;
    wire [4:0] _8091;
    wire _8089;
    wire [7:0] _8092;
    wire [7:0] _8088;
    wire [7:0] _8087;
    wire [7:0] _8086;
    wire [7:0] _8085;
    wire _3957;
    wire _3919;
    wire _3953;
    wire _3958;
    wire _3960;
    wire _74;
    reg _3956;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _8084;
    wire [3:0] _3969;
    wire _3971;
    wire [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _78;
    reg [7:0] _2674;
    wire [3:0] _3974;
    wire _3976;
    wire [7:0] _3977;
    wire [7:0] _3978;
    wire [7:0] _79;
    reg [7:0] _2677;
    wire [3:0] _3979;
    wire _3981;
    wire [7:0] _3982;
    wire [7:0] _3983;
    wire [7:0] _80;
    reg [7:0] _2680;
    wire [3:0] _8082;
    reg [7:0] _8098;
    wire [7:0] _8080;
    wire [2:0] _4035;
    wire [2:0] _4005;
    wire [2:0] _4006;
    wire [2:0] _4036;
    wire [2:0] _4038;
    wire [2:0] _4040;
    wire [2:0] _81;
    reg [2:0] _4002;
    wire [7:0] _4099;
    wire [2:0] _4092;
    wire [2:0] _4062;
    wire [2:0] _4063;
    wire [2:0] _4093;
    wire [2:0] _4095;
    wire [2:0] _4097;
    wire [2:0] _82;
    reg [2:0] _4059;
    wire [7:0] _4098;
    wire [15:0] _4100;
    wire [15:0] _83;
    wire [7:0] _8079;
    wire [7:0] _8078;
    wire [7:0] _8077;
    wire [23:0] _4105;
    wire [23:0] _4117;
    wire [3:0] _4113;
    wire _4115;
    wire _4111;
    wire _4109;
    wire _4112;
    wire _4116;
    wire [23:0] _4118;
    wire [23:0] _4119;
    wire [23:0] _4120;
    wire [23:0] _84;
    reg [23:0] _4106;
    wire [7:0] _8076;
    wire [31:0] _4121;
    wire [31:0] _4122;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _8075;
    wire [5:0] _87;
    wire [7:0] _8074;
    wire [2:0] _4195;
    wire [2:0] _4197;
    wire [2:0] _88;
    reg [2:0] _4194;
    wire [2:0] _89;
    wire _4190;
    wire [2:0] _4180;
    wire [2:0] _4177;
    wire [2:0] _4181;
    wire [2:0] _4173;
    wire [2:0] _4174;
    wire [2:0] _4182;
    wire _4165;
    wire _4158;
    wire _4159;
    wire _4160;
    wire _4161;
    wire _4166;
    wire _4167;
    wire _4153;
    wire _4154;
    wire _4155;
    wire _4150;
    wire _4151;
    wire _4205;
    wire _4207;
    wire [1:0] _4209;
    wire _4202;
    wire _4204;
    wire [1:0] _4211;
    wire [1:0] _4212;
    wire [1:0] _90;
    reg [1:0] _4147;
    wire _4148;
    wire _4149;
    wire _4152;
    wire _4156;
    wire _91;
    reg _1457;
    wire _4141;
    wire _4140;
    wire _4142;
    wire _4138;
    wire _4135;
    wire _4130;
    wire _4131;
    wire _4132;
    wire _4133;
    wire _4136;
    wire [1:0] _1523;
    wire [1:0] _1522;
    wire _1524;
    wire _4215;
    wire _1437;
    wire _1438;
    wire _4216;
    wire _92;
    reg _1499;
    wire _4137;
    wire _4139;
    wire _4143;
    wire _4127;
    wire _4126;
    wire _4128;
    wire _4144;
    wire _4157;
    wire _4168;
    wire [2:0] _4183;
    wire _4185;
    wire _4186;
    wire _4191;
    wire _4223;
    wire _4219;
    wire _4218;
    wire _4220;
    wire _4221;
    wire _93;
    reg _3906;
    wire _4225;
    wire _94;
    reg _4189;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1397;
    wire [7:0] _1394;
    wire _3888;
    wire _3889;
    wire _4226;
    wire _4227;
    wire _98;
    reg _1389;
    wire _1385;
    wire _1386;
    wire _3887;
    wire _3890;
    wire _4229;
    wire _4231;
    wire _99;
    reg _2895;
    wire _100;
    wire _3858;
    wire _4236;
    wire _4238;
    wire _101;
    reg _4234;
    wire _102;
    wire _4239;
    wire f_pkt_drop1;
    wire _103;
    wire _4241;
    wire f_pkt_drop0;
    wire _104;
    wire _4248;
    wire _4246;
    wire _3842;
    wire _3835;
    wire _3843;
    wire _3778;
    wire _3774;
    wire _3779;
    wire _4243;
    wire _105;
    wire _4244;
    wire _4245;
    wire _4247;
    wire _4249;
    wire _4251;
    wire _4253;
    wire _106;
    reg _2892;
    wire _107;
    wire [7:0] _8072;
    wire _4255;
    wire [7:0] _4256;
    wire [7:0] _4257;
    wire [7:0] _108;
    reg [7:0] _2671;
    wire [7:0] _8071;
    wire [7:0] _8069;
    wire _109;
    wire _110;
    wire _111;
    wire _8066;
    wire _112;
    wire _8065;
    wire _2856;
    wire _2857;
    wire _113;
    wire _4266;
    wire _4267;
    wire _4269;
    wire _4260;
    wire _4259;
    wire _4261;
    wire _4262;
    wire _114;
    reg _4265;
    wire _4271;
    wire _4273;
    wire _115;
    reg _2930;
    wire [3:0] _4290;
    wire [3:0] _4288;
    wire [3:0] _4291;
    wire _3664;
    wire [2:0] _4279;
    wire _4281;
    wire _4277;
    wire _4278;
    wire _4282;
    wire _4285;
    wire _116;
    reg _3663;
    wire _3665;
    wire _3179;
    wire _3180;
    wire _3181;
    wire _4286;
    wire [3:0] _4292;
    reg [3:0] _4295;
    wire [3:0] _117;
    wire _2924;
    wire _2925;
    wire [4:0] _4299;
    wire [3:0] _4296;
    wire _4298;
    wire [4:0] _4300;
    wire [4:0] _4301;
    wire [4:0] _118;
    reg [4:0] _2917;
    wire [5:0] _2918;
    wire _2919;
    wire _2920;
    wire _2914;
    wire _2921;
    wire [5:0] _2904;
    wire [4:0] _4306;
    wire _4305;
    wire [5:0] _4307;
    wire [3:0] _4302;
    wire _4304;
    wire [5:0] _4308;
    wire [5:0] _4309;
    wire [5:0] _119;
    reg [5:0] _2905;
    wire [4:0] _2906;
    wire _2908;
    wire [4:0] _2910;
    wire [5:0] _2911;
    wire _2912;
    wire _2913;
    wire _2922;
    wire _2926;
    wire _2927;
    wire _2931;
    wire _120;
    wire _4314;
    wire _4316;
    wire _4312;
    wire _4318;
    wire _4319;
    wire _4320;
    wire _4310;
    wire _4321;
    wire _4323;
    wire _121;
    reg _2861;
    wire _122;
    wire [1:0] _7998;
    wire [1:0] _7994;
    wire _7985;
    wire [1:0] _7987;
    wire _7984;
    wire [1:0] _7989;
    wire _7983;
    wire [1:0] _7991;
    wire [1:0] _7992;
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
    wire [2:0] _7723;
    wire [5:0] _4340;
    wire [5:0] _4327;
    wire [5:0] _123;
    reg [5:0] _4326;
    wire _4330;
    wire [5:0] _4331;
    wire [5:0] _4332;
    wire [5:0] _4341;
    wire _4328;
    wire [5:0] _4342;
    wire [5:0] _4343;
    wire [5:0] _124;
    reg [5:0] _1393;
    wire [5:0] _4336;
    wire [5:0] _4335;
    wire [5:0] _4334;
    wire [5:0] _4333;
    reg [5:0] _4337;
    wire _4338;
    wire _4339;
    wire [2:0] _7719;
    wire _7714;
    wire [2:0] _7716;
    wire [7:0] _2879;
    wire _2881;
    wire _2882;
    wire _2877;
    wire _2878;
    wire f_unexp_now;
    wire _4347;
    wire _4348;
    wire _4350;
    wire _4351;
    wire _4346;
    wire _4344;
    wire _4352;
    wire _125;
    reg _2874;
    wire _2875;
    wire [15:0] _7708;
    wire [15:0] _7704;
    wire [15:0] _7705;
    wire _7701;
    wire _7702;
    wire _7703;
    wire [15:0] _7706;
    wire [2:0] _7599;
    wire [2:0] _7597;
    wire [2:0] _7596;
    wire [2:0] _7595;
    wire [2:0] _7594;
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
    wire [7:0] _4357;
    wire [7:0] _4358;
    wire _4354;
    wire [7:0] _4356;
    wire _4353;
    wire [7:0] _4359;
    wire [7:0] _4361;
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
    wire _4366;
    wire _4365;
    wire _4367;
    wire _4364;
    wire _4368;
    wire _4363;
    wire _4369;
    wire [14:0] _4362;
    wire [15:0] _4370;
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
    wire [1:0] _4371;
    wire [1:0] _4372;
    wire [1:0] _128;
    reg [1:0] _816;
    wire _818;
    wire _1002;
    wire _1039;
    wire _4376;
    wire _4374;
    wire _4377;
    wire _4379;
    wire _4381;
    wire _129;
    reg _810;
    wire [7:0] _4885;
    wire _4886;
    wire [7:0] _4851;
    wire [7:0] _4852;
    wire [15:0] _4853;
    wire [15:0] _4847;
    wire [14:0] _4845;
    wire [15:0] _4846;
    wire [15:0] _4848;
    wire [14:0] _4842;
    wire [15:0] _4843;
    wire [14:0] _4835;
    wire [15:0] _4836;
    wire [15:0] _4838;
    wire [14:0] _4832;
    wire [15:0] _4833;
    wire [14:0] _4825;
    wire [15:0] _4826;
    wire [15:0] _4828;
    wire [14:0] _4822;
    wire [15:0] _4823;
    wire [14:0] _4815;
    wire [15:0] _4816;
    wire [15:0] _4818;
    wire [14:0] _4812;
    wire [15:0] _4813;
    wire [14:0] _4805;
    wire [15:0] _4806;
    wire [15:0] _4808;
    wire [14:0] _4802;
    wire [15:0] _4803;
    wire [14:0] _4795;
    wire [15:0] _4796;
    wire [15:0] _4798;
    wire [14:0] _4792;
    wire [15:0] _4793;
    wire [14:0] _4785;
    wire [15:0] _4786;
    wire [15:0] _4788;
    wire [14:0] _4782;
    wire [15:0] _4783;
    wire [14:0] _4775;
    wire [15:0] _4776;
    wire [15:0] _4778;
    wire [14:0] _4772;
    wire [15:0] _4773;
    wire [15:0] _4768;
    wire [15:0] _4769;
    wire _4770;
    wire [15:0] _4779;
    wire _4780;
    wire [15:0] _4789;
    wire _4790;
    wire [15:0] _4799;
    wire _4800;
    wire [15:0] _4809;
    wire _4810;
    wire [15:0] _4819;
    wire _4820;
    wire [15:0] _4829;
    wire _4830;
    wire [15:0] _4839;
    wire _4840;
    wire [15:0] _4849;
    wire [7:0] _4763;
    wire [6:0] _4760;
    wire [7:0] _4762;
    wire [7:0] _4764;
    wire [6:0] _4757;
    wire [7:0] _4759;
    wire [6:0] _4750;
    wire [7:0] _4752;
    wire [7:0] _4754;
    wire [6:0] _4747;
    wire [7:0] _4749;
    wire [6:0] _4740;
    wire [7:0] _4742;
    wire [7:0] _4744;
    wire [6:0] _4737;
    wire [7:0] _4739;
    wire [6:0] _4730;
    wire [7:0] _4732;
    wire [7:0] _4734;
    wire [6:0] _4727;
    wire [7:0] _4729;
    wire [6:0] _4720;
    wire [7:0] _4722;
    wire [7:0] _4724;
    wire [6:0] _4717;
    wire [7:0] _4719;
    wire [6:0] _4710;
    wire [7:0] _4712;
    wire [7:0] _4714;
    wire [6:0] _4707;
    wire [7:0] _4709;
    wire [6:0] _4700;
    wire [7:0] _4702;
    wire [7:0] _4704;
    wire [6:0] _4697;
    wire [7:0] _4699;
    wire [6:0] _4690;
    wire [7:0] _4692;
    wire [7:0] _4694;
    wire [6:0] _4687;
    wire [7:0] _4689;
    reg [7:0] _4683;
    wire _4403;
    wire [7:0] _4684;
    wire [7:0] _4402;
    wire [7:0] _4685;
    wire _4686;
    wire [7:0] _4695;
    wire _4696;
    wire [7:0] _4705;
    wire _4706;
    wire [7:0] _4715;
    wire _4716;
    wire [7:0] _4725;
    wire _4726;
    wire [7:0] _4735;
    wire _4736;
    wire [7:0] _4745;
    wire _4746;
    wire [7:0] _4755;
    wire _4756;
    wire [7:0] _4765;
    wire [15:0] _4766;
    wire _4396;
    wire [15:0] _4399;
    wire _4857;
    wire [15:0] _4859;
    wire [15:0] _4855;
    wire [15:0] _4860;
    wire [15:0] _130;
    reg [15:0] _3727;
    wire _4876;
    wire _4872;
    wire _4870;
    wire _4871;
    wire _4873;
    wire _4868;
    wire _4874;
    wire _4878;
    wire _4880;
    wire _131;
    reg _4394;
    wire [15:0] _4400;
    reg [15:0] _4854;
    wire _4884;
    wire _4882;
    wire _4887;
    wire _4387;
    reg _4390;
    wire _4386;
    wire _4391;
    wire _4888;
    wire [1:0] _4382;
    wire _4384;
    wire _4385;
    wire _4890;
    wire _132;
    reg _806;
    wire [15:0] _4905;
    wire [15:0] _4913;
    wire _4915;
    wire _4892;
    wire _4916;
    wire _4918;
    wire _4919;
    wire _4920;
    wire _4921;
    wire _4923;
    wire _4925;
    wire _133;
    reg _803;
    wire [2:0] _4929;
    wire [3:0] _4926;
    wire _4928;
    wire [2:0] _4930;
    wire [2:0] _4931;
    wire [2:0] _134;
    reg [2:0] _796;
    wire [1:0] _797;
    wire _799;
    wire _800;
    wire _807;
    wire _4939;
    wire _4940;
    wire [4:0] _4935;
    wire _4937;
    wire _4932;
    wire _4934;
    wire _4938;
    wire _4941;
    wire [7:0] _4942;
    wire [7:0] _4943;
    wire [7:0] _135;
    reg [7:0] _4911;
    wire _4951;
    wire _4952;
    wire [4:0] _4947;
    wire _4949;
    wire _4944;
    wire _4946;
    wire _4950;
    wire _4953;
    wire [7:0] _4954;
    wire [7:0] _4955;
    wire [7:0] _136;
    reg [7:0] _4908;
    wire [15:0] _4912;
    wire _4963;
    wire _4964;
    wire [4:0] _4959;
    wire _4961;
    wire _4956;
    wire _4958;
    wire _4962;
    wire _4965;
    wire [7:0] _4966;
    wire [7:0] _4967;
    wire [7:0] _137;
    reg [7:0] _4903;
    wire _4975;
    wire _4976;
    wire [4:0] _4971;
    wire _4973;
    wire _4968;
    wire _4970;
    wire _4974;
    wire _4977;
    wire [7:0] _4978;
    wire [7:0] _4979;
    wire [7:0] _138;
    reg [7:0] _4900;
    wire [15:0] _4904;
    wire [15:0] _5018;
    wire [15:0] _5019;
    wire [15:0] _5020;
    wire _5022;
    wire _4993;
    wire _4994;
    wire _4996;
    wire _4997;
    wire _4998;
    wire _4999;
    wire _5001;
    wire _139;
    reg g_crc_bad;
    wire _4995;
    wire _5012;
    wire [5:0] _5010;
    wire _5011;
    wire _5013;
    wire _5014;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5005;
    wire _5003;
    wire _5002;
    wire _5004;
    wire _5006;
    wire _140;
    reg g_resid_chk;
    wire _5023;
    wire _5025;
    wire _5027;
    wire _141;
    reg _793;
    wire _5031;
    wire _5029;
    wire _5032;
    wire _5034;
    wire _5036;
    wire _142;
    reg _785;
    wire [15:0] _5051;
    wire [15:0] _5059;
    wire _5061;
    wire _5038;
    wire _5062;
    wire _5064;
    wire _5065;
    wire _5066;
    wire _5067;
    wire _5069;
    wire _5071;
    wire _143;
    reg _782;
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
    wire [7:0] _144;
    reg [7:0] _5057;
    wire _5091;
    wire _5092;
    wire [4:0] _5087;
    wire _5089;
    wire _5084;
    wire _5086;
    wire _5090;
    wire _5093;
    wire [7:0] _5094;
    wire [7:0] _5095;
    wire [7:0] _145;
    reg [7:0] _5054;
    wire [15:0] _5058;
    wire _5103;
    wire _5104;
    wire [4:0] _5099;
    wire _5101;
    wire _5096;
    wire _5098;
    wire _5102;
    wire _5105;
    wire [7:0] _5106;
    wire [7:0] _5107;
    wire [7:0] _146;
    reg [7:0] _5049;
    wire _5115;
    wire _5116;
    wire [4:0] _5111;
    wire _5113;
    wire _5108;
    wire _5110;
    wire _5114;
    wire _5117;
    wire [7:0] _5118;
    wire [7:0] _5119;
    wire [7:0] _147;
    reg [7:0] _5046;
    wire [15:0] _5050;
    wire [15:0] _5158;
    wire [15:0] _5159;
    wire [15:0] _5160;
    wire _5162;
    wire _5133;
    wire _5134;
    wire _5136;
    wire _5137;
    wire _5138;
    wire _5139;
    wire _5141;
    wire _148;
    reg g_crc_bad_0;
    wire _5135;
    wire _5152;
    wire _5151;
    wire _5153;
    wire _5154;
    wire _5155;
    wire _5156;
    wire _5157;
    wire _5145;
    wire _5143;
    wire _5142;
    wire _5144;
    wire _5146;
    wire _149;
    reg g_resid_chk_0;
    wire _5163;
    wire _5165;
    wire _5167;
    wire _150;
    reg _779;
    wire _5169;
    wire [7:0] _5170;
    wire [7:0] _5171;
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
    wire [5:0] _5210;
    wire [5:0] _5208;
    wire [5:0] _5211;
    wire [5:0] _5204;
    wire [5:0] _5205;
    wire _5200;
    wire _5193;
    wire _5194;
    wire _5182;
    wire _5181;
    wire _5183;
    wire _5176;
    wire _5177;
    wire _5184;
    wire _5173;
    wire _5172;
    wire _5174;
    wire _5175;
    wire _5186;
    wire _152;
    reg _5180;
    wire _5195;
    wire _5192;
    wire _5196;
    wire _5189;
    wire _5190;
    wire _4863;
    wire _4861;
    wire _4862;
    wire _4864;
    reg _4867;
    wire _5187;
    wire _5188;
    wire _5191;
    wire _5197;
    wire _153;
    wire _5201;
    wire _5199;
    wire _5202;
    wire [5:0] _5213;
    reg [5:0] _5216;
    wire [5:0] f_rx_rc;
    wire _2979;
    wire _2980;
    wire _5218;
    wire _4274;
    wire _4275;
    wire _5219;
    wire _5222;
    wire _155;
    reg _2977;
    wire _2981;
    wire _2961;
    wire _2959;
    wire _5229;
    wire _5225;
    wire _5223;
    wire _5224;
    wire _5226;
    wire _5230;
    wire f_rx_push;
    wire _2960;
    wire _2962;
    wire _5206;
    wire [5:0] _5212;
    wire [5:0] _5231;
    reg [5:0] _5234;
    wire [5:0] f_rx_used;
    wire _750;
    wire _746;
    wire [6:0] _5305;
    wire [7:0] _5306;
    wire [3:0] _5300;
    wire [7:0] _5301;
    wire [5:0] _5297;
    wire [7:0] _5298;
    wire [6:0] _5294;
    wire [7:0] _5295;
    wire [1:0] _5292;
    wire _5290;
    wire [1:0] _5293;
    reg [7:0] _5303;
    wire [3:0] _5285;
    wire [7:0] _5286;
    wire [5:0] _5282;
    wire [7:0] _5283;
    wire [6:0] _5279;
    wire [7:0] _5280;
    wire [1:0] _5277;
    wire _5275;
    wire [1:0] _5278;
    reg [7:0] _5288;
    wire [3:0] _5270;
    wire [7:0] _5271;
    wire [5:0] _5267;
    wire [7:0] _5268;
    wire [6:0] _5264;
    wire [7:0] _5265;
    wire [1:0] _5262;
    wire _5260;
    wire [1:0] _5263;
    reg [7:0] _5273;
    wire [3:0] _5255;
    wire [7:0] _5256;
    wire [5:0] _5252;
    wire [7:0] _5253;
    wire [6:0] _5249;
    wire [7:0] _5250;
    wire [1:0] _5247;
    wire _5245;
    wire [1:0] _5248;
    reg [7:0] _5258;
    reg [7:0] _5304;
    wire [7:0] _5307;
    wire _5242;
    wire _5241;
    wire _5240;
    wire _5239;
    wire _5238;
    wire _5237;
    wire _5236;
    wire _5235;
    wire [7:0] _5243;
    wire [7:0] _4680;
    reg [7:0] _5308;
    wire [7:0] _5309;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _742;
    wire [7:0] _5311;
    wire _5314;
    wire [7:0] _5315;
    wire [7:0] _5316;
    wire [7:0] _159;
    reg [7:0] _5312;
    wire [7:0] _5335;
    wire _5321;
    wire [7:0] _5322;
    wire [7:0] _5323;
    wire [7:0] _160;
    reg [7:0] _5319;
    wire _5333;
    wire [7:0] _5336;
    wire [7:0] _5332;
    wire [1:0] _5329;
    wire [1:0] _5327;
    wire [1:0] _5326;
    wire [1:0] _5325;
    wire [1:0] _5324;
    reg [1:0] _5328;
    wire [1:0] _5330;
    reg [7:0] _5337;
    wire [7:0] _5338;
    wire [7:0] _161;
    reg [7:0] _736;
    wire _738;
    wire f_tx_head_mark;
    wire [5:0] _7578;
    wire [5:0] _7576;
    wire [5:0] _7579;
    wire _3737;
    wire _4482;
    wire _4479;
    wire _5344;
    wire _162;
    reg _4164;
    wire _4480;
    wire _3732;
    wire _3733;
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
    wire _7561;
    wire _7562;
    wire _7563;
    wire [1:0] _7566;
    wire _7554;
    wire _7555;
    wire _7556;
    wire _7557;
    wire [1:0] _7559;
    wire [2:0] _7540;
    wire [2:0] _7537;
    wire _7533;
    wire _7531;
    wire _7532;
    wire _7534;
    wire [2:0] _7538;
    wire _7529;
    wire [2:0] _7541;
    wire _7542;
    wire [2:0] _7523;
    wire _7519;
    wire _7517;
    wire _7518;
    wire _7520;
    wire [2:0] _7524;
    wire _7515;
    wire [2:0] _7526;
    wire _7527;
    wire _7543;
    wire _7544;
    wire _7545;
    wire _7511;
    wire _7509;
    wire _7512;
    wire [15:0] _7504;
    wire _7505;
    wire _7502;
    wire _7506;
    wire _7500;
    wire _7501;
    wire _7507;
    wire _7513;
    wire _7546;
    wire [1:0] _7548;
    wire [1:0] _7550;
    wire [1:0] _7496;
    wire _7490;
    wire [1:0] _7492;
    wire [1:0] _7494;
    wire [1:0] _7497;
    wire _5376;
    wire _5377;
    wire _163;
    reg _5347;
    wire _5389;
    wire _5387;
    wire _5388;
    reg _5390;
    wire _5391;
    wire _5392;
    wire _5384;
    wire _5381;
    wire _5378;
    wire _5379;
    wire _5382;
    wire _5383;
    wire _5385;
    wire _5393;
    wire _5395;
    wire _5397;
    wire _5399;
    wire _5401;
    wire _164;
    reg f_lane0_out;
    wire _3997;
    wire _3998;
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
    wire _3993;
    wire _3994;
    wire _3990;
    wire _3988;
    wire _7463;
    wire _7464;
    wire _7465;
    wire [1:0] _7468;
    wire _7456;
    wire _7457;
    wire _7458;
    wire _7459;
    wire [1:0] _7461;
    wire [2:0] _7442;
    wire [2:0] _7439;
    wire _7435;
    wire _7433;
    wire _7434;
    wire _7436;
    wire [2:0] _7440;
    wire _7431;
    wire [2:0] _7443;
    wire _7444;
    wire [2:0] _7425;
    wire _7421;
    wire _7419;
    wire _7420;
    wire _7422;
    wire [2:0] _7426;
    wire _7417;
    wire [2:0] _7428;
    wire _7429;
    wire _7445;
    wire _7446;
    wire _7447;
    wire _7413;
    wire _7411;
    wire _7414;
    wire [15:0] _7406;
    wire _7407;
    wire _7404;
    wire _7408;
    wire _7402;
    wire _7403;
    wire _7409;
    wire _7415;
    wire _7448;
    wire [1:0] _7450;
    wire [1:0] _7452;
    wire [1:0] _7398;
    wire _7392;
    wire [1:0] _7394;
    wire [1:0] _7396;
    wire [1:0] _7399;
    wire _5433;
    wire _5434;
    wire _165;
    reg _5404;
    wire _5446;
    wire _5444;
    wire _5445;
    reg _5447;
    wire _5448;
    wire _5449;
    wire _5441;
    wire _5438;
    wire _5435;
    wire _5436;
    wire _5439;
    wire _5440;
    wire _5442;
    wire _5450;
    wire _5452;
    wire _5454;
    wire _5456;
    wire _5458;
    wire _166;
    reg f_lane1_out;
    wire _4054;
    wire _4055;
    wire _4050;
    wire _4051;
    wire _4047;
    wire _4045;
    wire _4043;
    wire _4044;
    wire _4046;
    wire _4048;
    wire _4052;
    wire _4053;
    wire _4056;
    wire [1:0] _7401;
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
    wire _7340;
    wire _7337;
    wire _7338;
    wire _7339;
    wire _1732;
    wire _1733;
    wire [15:0] _1673;
    wire [15:0] _7323;
    wire [15:0] _7324;
    wire [15:0] _7325;
    wire [15:0] _7327;
    wire [15:0] _7329;
    wire _5505;
    wire [16:0] _5497;
    reg [16:0] _5500;
    wire [16:0] _5492;
    wire [16:0] _5491;
    wire [16:0] _5493;
    reg [16:0] _5496;
    wire _5469;
    wire _5470;
    wire [4:0] _5465;
    wire _5467;
    wire _5462;
    wire _5464;
    wire _5468;
    wire _5471;
    wire [7:0] _5472;
    wire [7:0] _5473;
    wire [7:0] _167;
    reg [7:0] _5461;
    wire [8:0] _5509;
    wire [7:0] _5511;
    wire [7:0] _5512;
    wire [7:0] _5513;
    wire [7:0] _5515;
    wire [7:0] _168;
    reg [7:0] _5482;
    wire [8:0] _5508;
    wire [8:0] _5510;
    wire _5516;
    wire _5517;
    wire _5518;
    wire _5520;
    wire _169;
    reg g_extra;
    wire [16:0] _5501;
    wire [16:0] _5487;
    wire _5502;
    wire _5485;
    wire _5484;
    wire _5486;
    wire _5503;
    wire _5506;
    wire _5483;
    wire _5507;
    wire [15:0] _7331;
    wire _5478;
    wire _7308;
    wire _7301;
    wire _3946;
    wire _3939;
    wire [2:0] _1794;
    wire [2:0] _7278;
    wire [2:0] _7279;
    wire [2:0] _7274;
    wire _7270;
    wire _7268;
    wire _7269;
    wire _7271;
    wire [2:0] _7275;
    wire _7266;
    wire [2:0] _7280;
    wire [2:0] _7281;
    wire [2:0] _7260;
    wire [2:0] _7261;
    wire [2:0] _7256;
    wire _7252;
    wire _7250;
    wire _7251;
    wire _7253;
    wire [2:0] _7257;
    wire _7248;
    wire [2:0] _7262;
    wire [7:0] _5540;
    wire [7:0] _5541;
    wire [7:0] _170;
    reg [7:0] g_lim;
    wire [15:0] _1816;
    wire _5549;
    wire _5550;
    wire [4:0] _5545;
    wire _5547;
    wire _5542;
    wire _5544;
    wire _5548;
    wire _5551;
    wire [7:0] _5552;
    wire [7:0] _5553;
    wire [7:0] _171;
    reg [7:0] _1810;
    wire _5561;
    wire _5562;
    wire [4:0] _5557;
    wire _5559;
    wire _5554;
    wire _5556;
    wire _5560;
    wire _5563;
    wire [7:0] _5564;
    wire [7:0] _5565;
    wire [7:0] _172;
    reg [7:0] _1807;
    wire [15:0] _1811;
    wire [14:0] _4896;
    wire [15:0] _4897;
    wire [15:0] _5566;
    wire [15:0] _5567;
    wire [15:0] _5568;
    wire [15:0] _5570;
    wire [15:0] _173;
    reg [15:0] g_sr;
    wire [3:0] _5532;
    wire _5578;
    wire _5579;
    wire [4:0] _5574;
    wire _5576;
    wire _5571;
    wire _5573;
    wire _5577;
    wire _5580;
    wire [7:0] _5581;
    wire [7:0] _5582;
    wire [7:0] _174;
    reg [7:0] _5530;
    wire [3:0] _5531;
    wire _5533;
    wire [3:0] _5534;
    wire [7:0] _5536;
    wire [7:0] _5526;
    wire [7:0] _5537;
    wire [15:0] _5538;
    wire _5539;
    wire _5608;
    wire [5:0] _5590;
    wire _5595;
    wire [9:0] _5586;
    wire _5588;
    wire _5584;
    wire _5583;
    wire _5585;
    wire _5589;
    wire _5596;
    wire _5598;
    wire _5599;
    wire _5600;
    wire _5601;
    wire _5602;
    wire _5604;
    wire _5606;
    wire _175;
    reg g_len_cap;
    wire _5609;
    wire _5611;
    wire _176;
    reg g_len_known;
    wire [15:0] _1817;
    wire [15:0] _7240;
    wire [15:0] _7241;
    wire [15:0] _7242;
    wire _7215;
    wire _5429;
    wire _5428;
    wire _5427;
    wire _5426;
    wire _5425;
    wire _5424;
    wire _5423;
    wire _5419;
    wire _5418;
    wire _5417;
    wire _5416;
    wire _5415;
    wire _5414;
    wire _5413;
    wire [7:0] _5615;
    wire [7:0] _177;
    reg [7:0] _5614;
    wire [7:0] _178;
    wire _4674;
    wire _4675;
    wire [8:0] _4672;
    reg [8:0] _4676;
    wire _4668;
    wire _4669;
    reg [8:0] _4670;
    wire _4662;
    wire _4663;
    reg [8:0] _4664;
    wire _4656;
    wire _4657;
    reg [8:0] _4658;
    wire _4650;
    wire _4651;
    reg [8:0] _4652;
    wire _4644;
    wire _4645;
    reg [8:0] _4646;
    wire _4638;
    wire _4639;
    reg [8:0] _4640;
    wire _4632;
    wire _4633;
    reg [8:0] _4634;
    wire _4626;
    wire _4627;
    reg [8:0] _4628;
    wire _4620;
    wire _4621;
    reg [8:0] _4622;
    wire _4614;
    wire _4615;
    reg [8:0] _4616;
    wire _4608;
    wire _4609;
    reg [8:0] _4610;
    wire _4602;
    wire _4603;
    reg [8:0] _4604;
    wire _4596;
    wire _4597;
    reg [8:0] _4598;
    wire _4590;
    wire _4591;
    reg [8:0] _4592;
    wire _4584;
    wire _4585;
    reg [8:0] _4586;
    wire _4578;
    wire _4579;
    reg [8:0] _4580;
    wire _4572;
    wire _4573;
    reg [8:0] _4574;
    wire _4566;
    wire _4567;
    reg [8:0] _4568;
    wire _4560;
    wire _4561;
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
    wire [4:0] _5617;
    wire [4:0] _5618;
    wire [4:0] _179;
    reg [4:0] _4486;
    wire _4488;
    wire _4489;
    wire [7:0] _5626;
    wire [7:0] _5624;
    wire [7:0] _5627;
    wire [7:0] _180;
    reg [7:0] _5623;
    wire [7:0] _6137;
    wire [7:0] _5635;
    wire [7:0] _5633;
    wire [7:0] _5636;
    wire [7:0] _5637;
    wire [7:0] _181;
    reg [7:0] _5632;
    wire _4456;
    wire [7:0] _4458;
    wire _4454;
    wire [7:0] _4455;
    wire [7:0] _4459;
    wire [1:0] _4449;
    wire [7:0] _4451;
    wire [1:0] _4447;
    wire [7:0] _4448;
    wire [7:0] _4452;
    wire [2:0] _4442;
    wire [7:0] _4444;
    wire [2:0] _4440;
    wire [7:0] _4441;
    wire [7:0] _4445;
    wire [3:0] _4435;
    wire [7:0] _4437;
    wire [3:0] _4433;
    wire [7:0] _4434;
    wire [7:0] _4438;
    wire [4:0] _4428;
    wire [7:0] _4430;
    wire [4:0] _4426;
    wire [7:0] _4427;
    wire [7:0] _4431;
    wire [5:0] _4421;
    wire [7:0] _4423;
    wire [5:0] _4419;
    wire [7:0] _4420;
    wire [7:0] _4424;
    wire [6:0] _4414;
    wire [7:0] _4416;
    wire [6:0] _4412;
    wire [7:0] _4413;
    wire [7:0] _4417;
    wire _5641;
    wire _5643;
    wire _5639;
    wire _5645;
    wire _5646;
    wire _182;
    reg f_rx_msb;
    wire [7:0] _4410;
    wire [3:0] _4405;
    wire [2:0] _4406;
    reg [7:0] _4460;
    wire [3:0] _5961;
    wire [3:0] _5960;
    wire [7:0] _5962;
    wire [1:0] _5958;
    wire [5:0] _5957;
    wire [7:0] _5959;
    wire [1:0] _5947;
    wire _5945;
    wire [1:0] _5948;
    reg [7:0] _5953;
    wire [3:0] _5942;
    wire [7:0] _5943;
    wire [5:0] _5938;
    wire [7:0] _5939;
    wire [6:0] _5934;
    wire [7:0] _5935;
    wire _5932;
    wire [7:0] _5936;
    wire _5931;
    wire [7:0] _5940;
    wire _5930;
    wire [7:0] _5944;
    wire [7:0] _5954;
    wire _5955;
    wire [6:0] _5929;
    wire [7:0] _5956;
    wire [1:0] _5927;
    wire _5925;
    wire [1:0] _5928;
    reg [7:0] _5963;
    wire [3:0] _5922;
    wire [3:0] _5921;
    wire [7:0] _5923;
    wire [1:0] _5919;
    wire [5:0] _5918;
    wire [7:0] _5920;
    wire [1:0] _5908;
    wire _5906;
    wire [1:0] _5909;
    reg [7:0] _5914;
    wire [3:0] _5903;
    wire [7:0] _5904;
    wire [5:0] _5899;
    wire [7:0] _5900;
    wire [6:0] _5895;
    wire [7:0] _5896;
    wire _5893;
    wire [7:0] _5897;
    wire _5892;
    wire [7:0] _5901;
    wire _5891;
    wire [7:0] _5905;
    wire [7:0] _5915;
    wire _5916;
    wire [6:0] _5890;
    wire [7:0] _5917;
    wire [1:0] _5888;
    wire _5886;
    wire [1:0] _5889;
    reg [7:0] _5924;
    wire [3:0] _5883;
    wire [3:0] _5882;
    wire [7:0] _5884;
    wire [1:0] _5880;
    wire [5:0] _5879;
    wire [7:0] _5881;
    wire [1:0] _5869;
    wire _5867;
    wire [1:0] _5870;
    reg [7:0] _5875;
    wire [3:0] _5864;
    wire [7:0] _5865;
    wire [5:0] _5860;
    wire [7:0] _5861;
    wire [6:0] _5856;
    wire [7:0] _5857;
    wire _5854;
    wire [7:0] _5858;
    wire _5853;
    wire [7:0] _5862;
    wire _5852;
    wire [7:0] _5866;
    wire [7:0] _5876;
    wire _5877;
    wire [6:0] _5851;
    wire [7:0] _5878;
    wire [1:0] _5849;
    wire _5847;
    wire [1:0] _5850;
    reg [7:0] _5885;
    wire [3:0] _5844;
    wire [3:0] _5843;
    wire [7:0] _5845;
    wire [1:0] _5841;
    wire [5:0] _5840;
    wire [7:0] _5842;
    wire [1:0] _5830;
    wire _5828;
    wire [1:0] _5831;
    reg [7:0] _5836;
    wire [3:0] _5825;
    wire [7:0] _5826;
    wire [5:0] _5821;
    wire [7:0] _5822;
    wire [6:0] _5817;
    wire [7:0] _5818;
    wire _5815;
    wire [7:0] _5819;
    wire _5814;
    wire [7:0] _5823;
    wire _5813;
    wire [7:0] _5827;
    wire [7:0] _5837;
    wire _5838;
    wire [6:0] _5812;
    wire [7:0] _5839;
    wire [1:0] _5810;
    wire _5808;
    wire [1:0] _5811;
    reg [7:0] _5846;
    reg [7:0] _5964;
    wire [3:0] _5804;
    wire [3:0] _5803;
    wire [7:0] _5805;
    wire [5:0] _5801;
    wire [1:0] _5800;
    wire [7:0] _5802;
    wire [6:0] _5798;
    wire [1:0] _5789;
    wire _5787;
    wire [1:0] _5790;
    reg [7:0] _5795;
    wire [3:0] _5784;
    wire [7:0] _5785;
    wire [5:0] _5780;
    wire [7:0] _5781;
    wire [6:0] _5776;
    wire [7:0] _5777;
    wire _5774;
    wire [7:0] _5778;
    wire _5773;
    wire [7:0] _5782;
    wire _5772;
    wire [7:0] _5786;
    wire [7:0] _5796;
    wire _5797;
    wire [7:0] _5799;
    wire [1:0] _5770;
    wire _5768;
    wire [1:0] _5771;
    reg [7:0] _5806;
    wire [3:0] _5765;
    wire [3:0] _5764;
    wire [7:0] _5766;
    wire [5:0] _5762;
    wire [1:0] _5761;
    wire [7:0] _5763;
    wire [6:0] _5759;
    wire [1:0] _5750;
    wire _5748;
    wire [1:0] _5751;
    reg [7:0] _5756;
    wire [3:0] _5745;
    wire [7:0] _5746;
    wire [5:0] _5741;
    wire [7:0] _5742;
    wire [6:0] _5737;
    wire [7:0] _5738;
    wire _5735;
    wire [7:0] _5739;
    wire _5734;
    wire [7:0] _5743;
    wire _5733;
    wire [7:0] _5747;
    wire [7:0] _5757;
    wire _5758;
    wire [7:0] _5760;
    wire [1:0] _5731;
    wire _5729;
    wire [1:0] _5732;
    reg [7:0] _5767;
    wire [3:0] _5726;
    wire [3:0] _5725;
    wire [7:0] _5727;
    wire [5:0] _5723;
    wire [1:0] _5722;
    wire [7:0] _5724;
    wire [6:0] _5720;
    wire [1:0] _5711;
    wire _5709;
    wire [1:0] _5712;
    reg [7:0] _5717;
    wire [3:0] _5706;
    wire [7:0] _5707;
    wire [5:0] _5702;
    wire [7:0] _5703;
    wire [6:0] _5698;
    wire [7:0] _5699;
    wire _5696;
    wire [7:0] _5700;
    wire _5695;
    wire [7:0] _5704;
    wire _5694;
    wire [7:0] _5708;
    wire [7:0] _5718;
    wire _5719;
    wire [7:0] _5721;
    wire [1:0] _5692;
    wire _5690;
    wire [1:0] _5693;
    reg [7:0] _5728;
    wire [3:0] _5687;
    wire [3:0] _5686;
    wire [7:0] _5688;
    wire [5:0] _5684;
    wire [1:0] _5683;
    wire [7:0] _5685;
    wire [6:0] _5681;
    wire [1:0] _5672;
    wire _5670;
    wire [1:0] _5673;
    reg [7:0] _5678;
    wire [3:0] _5667;
    wire [7:0] _5668;
    wire [5:0] _5663;
    wire [7:0] _5664;
    wire [6:0] _5659;
    wire [7:0] _5660;
    wire _5657;
    wire [7:0] _5661;
    wire _5656;
    wire [7:0] _5665;
    wire _5655;
    wire [7:0] _5669;
    wire [7:0] _5679;
    wire _5680;
    wire [7:0] _5682;
    wire [1:0] _5653;
    wire _5651;
    wire [1:0] _5654;
    reg [7:0] _5689;
    reg [7:0] _5807;
    reg [7:0] _5965;
    wire [7:0] _5966;
    wire [7:0] _183;
    reg [7:0] f_rx_sr;
    wire [7:0] _4461;
    reg [7:0] f_eng_d;
    wire _5634;
    wire _6127;
    wire _5628;
    wire _5629;
    wire _6125;
    wire [3:0] _6114;
    wire [1:0] _6105;
    wire _6103;
    wire [1:0] _6106;
    reg [4:0] _6111;
    wire [4:0] _6102;
    wire [4:0] _6112;
    wire _6113;
    wire [3:0] _6116;
    wire [3:0] _6098;
    wire [1:0] _6089;
    wire _6087;
    wire [1:0] _6090;
    reg [4:0] _6095;
    wire [4:0] _6086;
    wire [4:0] _6096;
    wire _6097;
    wire [3:0] _6100;
    wire [3:0] _6082;
    wire [1:0] _6073;
    wire _6071;
    wire [1:0] _6074;
    reg [4:0] _6079;
    wire [4:0] _6070;
    wire [4:0] _6080;
    wire _6081;
    wire [3:0] _6084;
    wire [3:0] _6066;
    wire [1:0] _6057;
    wire _6055;
    wire [1:0] _6058;
    reg [4:0] _6063;
    wire [4:0] _6054;
    wire [4:0] _6064;
    wire _6065;
    wire [3:0] _6068;
    reg [3:0] _6117;
    wire [3:0] _6048;
    wire [1:0] _6039;
    wire _6037;
    wire [1:0] _6040;
    reg [4:0] _6045;
    wire [4:0] _6036;
    wire [4:0] _6046;
    wire _6047;
    wire [3:0] _6050;
    wire [3:0] _6032;
    wire [1:0] _6023;
    wire _6021;
    wire [1:0] _6024;
    reg [4:0] _6029;
    wire [4:0] _6020;
    wire [4:0] _6030;
    wire _6031;
    wire [3:0] _6034;
    wire [3:0] _6016;
    wire [1:0] _6007;
    wire _6005;
    wire [1:0] _6008;
    reg [4:0] _6013;
    wire [4:0] _6004;
    wire [4:0] _6014;
    wire _6015;
    wire [3:0] _6018;
    wire [3:0] _6000;
    wire [1:0] _5991;
    wire [4:0] _5979;
    wire [3:0] _5975;
    wire _5977;
    wire _5972;
    wire _5973;
    wire _5970;
    wire _5968;
    wire _5969;
    wire _5971;
    wire _5974;
    wire _5978;
    wire [4:0] _5980;
    wire [4:0] _184;
    reg [4:0] _5649;
    wire [2:0] _5650;
    wire _5989;
    wire [1:0] _5992;
    reg [4:0] _5997;
    wire [4:0] _5988;
    wire [4:0] _5998;
    wire _5999;
    wire [3:0] _6002;
    reg [3:0] _6051;
    wire _5984;
    wire [3:0] _5986;
    wire _5982;
    wire [3:0] _6052;
    wire _5981;
    wire [3:0] _6118;
    wire [3:0] _6119;
    wire [3:0] _185;
    reg [3:0] f_rx_n;
    wire _3828;
    wire _3829;
    wire [2:0] _2641;
    wire [2:0] _2613;
    wire [2:0] _2585;
    wire [2:0] _2557;
    reg [2:0] f_w_rx_pin;
    wire _3821;
    wire _3819;
    wire f_partial;
    wire _3823;
    wire _3830;
    wire [1:0] _2637;
    wire [1:0] _2609;
    wire [1:0] _2581;
    wire [1:0] _2553;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3817;
    wire _3818;
    wire _3831;
    reg f_eng_push;
    wire _3840;
    wire _3837;
    wire _3838;
    wire _3836;
    wire _3839;
    wire _3841;
    wire _6128;
    wire _5198;
    reg _6122;
    wire _186;
    wire _6123;
    wire _187;
    wire _6130;
    wire _188;
    reg f_eng_wait;
    wire [7:0] _6136;
    wire _5625;
    wire _6134;
    wire _3771;
    wire _3772;
    wire _3773;
    wire _5619;
    wire _5620;
    wire _6132;
    wire _6135;
    wire _189;
    reg _3770;
    wire _3776;
    wire _3775;
    wire _3777;
    wire [7:0] _6138;
    wire [7:0] _6139;
    wire [7:0] _190;
    wire [7:0] _191;
    wire [8:0] _4475;
    wire [7:0] _6140;
    wire [7:0] _192;
    reg [7:0] _4473;
    wire _6141;
    wire _5340;
    wire _5341;
    wire _6142;
    wire _193;
    reg _4470;
    wire [8:0] _4474;
    wire [8:0] _4476;
    reg [8:0] _4490;
    wire [4:0] _6958;
    wire _6955;
    wire _3948;
    wire _3949;
    wire _3950;
    wire _3951;
    wire _3932;
    wire _3933;
    wire _3934;
    wire _3930;
    wire _3923;
    wire [2:0] _2165;
    wire [2:0] _6562;
    wire [2:0] _6563;
    wire [2:0] _6558;
    wire _6554;
    wire _6552;
    wire _6553;
    wire _6555;
    wire [2:0] _6559;
    wire _6550;
    wire [2:0] _6564;
    wire [2:0] _6565;
    wire [2:0] _6544;
    wire [2:0] _6545;
    wire [2:0] _6540;
    wire _6536;
    wire _6534;
    wire _6535;
    wire _6537;
    wire [2:0] _6541;
    wire _6532;
    wire [2:0] _6546;
    wire [7:0] _6162;
    wire [7:0] _6163;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2187;
    wire _6171;
    wire _6172;
    wire [4:0] _6167;
    wire _6169;
    wire _6164;
    wire _6166;
    wire _6170;
    wire _6173;
    wire [7:0] _6174;
    wire [7:0] _6175;
    wire [7:0] _195;
    reg [7:0] _2181;
    wire _6183;
    wire _6184;
    wire [4:0] _6179;
    wire _6181;
    wire _6176;
    wire _6178;
    wire _6182;
    wire _6185;
    wire [7:0] _6186;
    wire [7:0] _6187;
    wire [7:0] _196;
    reg [7:0] _2178;
    wire [15:0] _2182;
    wire [14:0] _5042;
    wire [15:0] _5043;
    wire [15:0] _6188;
    wire [15:0] _6189;
    wire [15:0] _6190;
    wire [15:0] _6192;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _6154;
    wire _6200;
    wire _6201;
    wire [4:0] _6196;
    wire _6198;
    wire _6193;
    wire _6195;
    wire _6199;
    wire _6202;
    wire [7:0] _6203;
    wire [7:0] _6204;
    wire [7:0] _198;
    reg [7:0] _6152;
    wire [3:0] _6153;
    wire _6155;
    wire [3:0] _6156;
    wire [7:0] _6158;
    wire [5:0] _2199;
    wire [7:0] _6148;
    wire [7:0] _6159;
    wire [15:0] _6160;
    wire _6161;
    wire _6230;
    wire [5:0] _6212;
    wire _6217;
    wire [9:0] _6208;
    wire _6210;
    wire _6206;
    wire _6205;
    wire _6207;
    wire _6211;
    wire _6218;
    wire _6220;
    wire _6221;
    wire _6222;
    wire _6223;
    wire _6224;
    wire _6226;
    wire _6228;
    wire _199;
    reg g_len_cap_0;
    wire _6231;
    wire _6233;
    wire _200;
    reg g_len_known_0;
    wire [15:0] _2188;
    wire [15:0] _6524;
    wire [15:0] _6525;
    wire [15:0] _6526;
    wire _6499;
    wire _5372;
    wire _5371;
    wire _5370;
    wire _5369;
    wire _5368;
    wire _5367;
    wire _5366;
    wire _5362;
    wire _5361;
    wire _5360;
    wire _5359;
    wire _5358;
    wire _5357;
    wire _5356;
    wire [7:0] _2956;
    wire [7:0] _2955;
    wire [7:0] _2954;
    wire [7:0] _2953;
    wire [7:0] _2952;
    wire [7:0] _2951;
    wire [7:0] _2950;
    wire [7:0] _2949;
    wire [7:0] _2948;
    wire [7:0] _2947;
    wire [7:0] _2946;
    wire [7:0] _2945;
    wire [7:0] _2944;
    wire [7:0] _2943;
    wire [7:0] _2942;
    wire [7:0] _2941;
    reg [11:0] _2313;
    wire [11:0] _2476;
    wire [11:0] _6234;
    wire [11:0] _6235;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2477;
    wire [11:0] _2473;
    wire [11:0] _6236;
    wire [11:0] _6237;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2474;
    wire [11:0] _6238;
    wire [11:0] _203;
    reg [11:0] _2312;
    wire [11:0] _2475;
    wire [11:0] _2478;
    wire [11:0] _2479;
    wire [3:0] _6239;
    wire [3:0] _204;
    reg [3:0] _2940;
    reg [7:0] _2957;
    wire [7:0] _6243;
    wire [7:0] _205;
    reg [7:0] _6242;
    wire [7:0] _206;
    wire _5349;
    wire _5350;
    wire [7:0] _5351;
    wire _207;
    wire _3928;
    wire _3926;
    wire _3927;
    wire _3929;
    wire [7:0] _5353;
    wire [6:0] _6250;
    wire [7:0] _6251;
    wire [6:0] _6248;
    wire [7:0] _6249;
    wire [7:0] _6252;
    wire [7:0] _6253;
    wire [7:0] _6254;
    wire [7:0] _6255;
    wire [7:0] _6256;
    wire [7:0] _6244;
    wire [7:0] _6245;
    wire [7:0] _6246;
    wire [7:0] _6247;
    wire [7:0] _6257;
    wire [7:0] _208;
    reg [7:0] g_byte;
    wire [7:0] _5354;
    wire _5355;
    wire [7:0] _5363;
    wire _5348;
    wire [7:0] _5364;
    wire _5365;
    wire [2:0] _6265;
    wire [2:0] _6266;
    wire [2:0] _6267;
    wire [2:0] _6268;
    wire [2:0] _6269;
    wire [2:0] _6259;
    wire [2:0] _6260;
    wire [2:0] _6261;
    wire [2:0] _6262;
    wire [2:0] _6263;
    wire [2:0] _6270;
    wire [2:0] _6272;
    wire [2:0] _209;
    reg [2:0] g_bitpos;
    reg _5373;
    wire _5131;
    wire _6283;
    wire _6284;
    wire [4:0] _6279;
    wire _6281;
    wire _6276;
    wire _6278;
    wire _6282;
    wire _6285;
    wire [7:0] _6286;
    wire [7:0] _6287;
    wire [7:0] _210;
    reg [7:0] _6275;
    wire _6298;
    wire _6299;
    wire [4:0] _6294;
    wire _6296;
    wire _6291;
    wire _6293;
    wire _6297;
    wire _6300;
    wire [7:0] _6301;
    wire [7:0] _6302;
    wire [7:0] _211;
    reg [7:0] _6290;
    wire _6313;
    wire _6314;
    wire [4:0] _6309;
    wire _6311;
    wire _6306;
    wire _6308;
    wire _6312;
    wire _6315;
    wire [7:0] _6316;
    wire [7:0] _6317;
    wire [7:0] _212;
    reg [7:0] _6305;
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
    wire [7:0] _213;
    reg [7:0] _6320;
    wire [31:0] _6493;
    wire [30:0] _6486;
    wire [31:0] _6488;
    wire _6479;
    wire _6480;
    wire [31:0] _6482;
    wire [30:0] _6476;
    wire [31:0] _6478;
    wire [31:0] _6483;
    wire _6340;
    wire _6341;
    wire [4:0] _6336;
    wire _6338;
    wire _6333;
    wire _6335;
    wire _6339;
    wire _6342;
    wire [7:0] _6343;
    wire [7:0] _6344;
    wire [7:0] _214;
    reg [7:0] _6215;
    wire [5:0] _6216;
    wire [5:0] _6472;
    wire _6473;
    wire _6474;
    wire [9:0] _6467;
    wire _6469;
    wire _6470;
    wire _6352;
    wire _6353;
    wire [4:0] _6348;
    wire _6350;
    wire _6345;
    wire _6347;
    wire _6351;
    wire _6354;
    wire [7:0] _6355;
    wire [7:0] _6356;
    wire [7:0] _215;
    reg [7:0] _2198;
    wire _5037;
    wire _6466;
    wire _6471;
    wire _6475;
    wire [31:0] _6484;
    wire [31:0] _6485;
    wire _6367;
    wire _6368;
    wire [4:0] _6363;
    wire _6365;
    wire _6360;
    wire _6362;
    wire _6366;
    wire _6369;
    wire [7:0] _6370;
    wire [7:0] _6371;
    wire [7:0] _216;
    reg [7:0] _6359;
    wire [5:0] _6386;
    wire [5:0] _6381;
    wire [5:0] _6382;
    wire [5:0] _6383;
    wire [5:0] _6384;
    wire [5:0] _6375;
    wire [5:0] _6376;
    wire [5:0] _6377;
    wire [5:0] _6378;
    wire [5:0] _6379;
    wire [5:0] _6385;
    wire [5:0] _6387;
    wire [5:0] _6389;
    wire [5:0] _217;
    reg [5:0] g_left;
    wire _2241;
    wire _2242;
    wire _5124;
    wire _5123;
    wire _5125;
    wire _5126;
    wire [31:0] _6489;
    wire _2168;
    wire [31:0] _6490;
    wire [31:0] _6491;
    wire _6400;
    wire _6401;
    wire [4:0] _6396;
    wire _6398;
    wire _6393;
    wire _6395;
    wire _6399;
    wire _6402;
    wire [7:0] _6403;
    wire [7:0] _6404;
    wire [7:0] _218;
    reg [7:0] _6392;
    wire _6415;
    wire _6416;
    wire [4:0] _6411;
    wire _6413;
    wire _6408;
    wire _6410;
    wire _6414;
    wire _6417;
    wire [7:0] _6418;
    wire [7:0] _6419;
    wire [7:0] _219;
    reg [7:0] _6407;
    wire _6430;
    wire _6431;
    wire [4:0] _6426;
    wire _6428;
    wire _6423;
    wire _6425;
    wire _6429;
    wire _6432;
    wire [7:0] _6433;
    wire [7:0] _6434;
    wire [7:0] _220;
    reg [7:0] _6422;
    wire _6445;
    wire _6446;
    wire [4:0] _6441;
    wire _6443;
    wire _6438;
    wire _6440;
    wire _6444;
    wire _6447;
    wire [7:0] _6448;
    wire [7:0] _6449;
    wire [7:0] _221;
    reg [7:0] _6437;
    wire [31:0] _6459;
    wire _6456;
    wire _6457;
    wire [31:0] _6460;
    wire [30:0] _6453;
    wire [31:0] _6455;
    wire [31:0] _6461;
    wire [30:0] _6450;
    wire [31:0] _6452;
    wire [31:0] _6462;
    wire [31:0] _6463;
    wire [31:0] _6464;
    wire [31:0] _6465;
    wire [31:0] _6492;
    wire [31:0] _6494;
    wire [31:0] _6496;
    wire [31:0] _222;
    reg [31:0] g_crc;
    wire _5130;
    wire _5132;
    wire _5374;
    wire _5375;
    wire _6497;
    wire _6498;
    wire _6500;
    wire _6502;
    wire _223;
    reg g_last;
    wire _4029;
    wire _4026;
    wire _4030;
    wire _6504;
    wire _6505;
    wire _6506;
    wire _6508;
    wire _224;
    reg g_prev;
    wire _4023;
    wire _6509;
    wire _6510;
    wire _225;
    reg _4019;
    wire _4015;
    wire _6512;
    wire _6514;
    wire _6516;
    wire _226;
    reg _4013;
    wire _4009;
    wire _4010;
    wire _4014;
    wire _4016;
    wire _4020;
    wire _4008;
    wire _4024;
    wire _4031;
    wire _4032;
    wire _4033;
    wire [15:0] _6527;
    wire [15:0] _6518;
    wire [15:0] _6519;
    wire [15:0] _6520;
    wire [15:0] _6521;
    wire [15:0] _6522;
    wire [15:0] _6528;
    wire [15:0] _6530;
    wire [15:0] _227;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2236;
    wire _2243;
    wire [2:0] _6547;
    wire [2:0] _6548;
    wire [2:0] _6566;
    wire [2:0] _6568;
    wire [2:0] _228;
    reg [2:0] g_run;
    wire _2166;
    wire _6576;
    wire _6577;
    wire [4:0] _6572;
    wire _6574;
    wire _6569;
    wire _6571;
    wire _6575;
    wire _6578;
    wire [7:0] _6579;
    wire [7:0] _6580;
    wire [7:0] _229;
    reg [7:0] _2157;
    wire [1:0] _2158;
    wire _2160;
    wire _2161;
    wire _2167;
    wire _3920;
    wire _3921;
    wire _3924;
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
    wire _6661;
    wire _6658;
    wire _6659;
    wire _6660;
    wire _2103;
    wire _2104;
    wire [15:0] _2044;
    wire [15:0] _6644;
    wire [15:0] _6645;
    wire [15:0] _6646;
    wire [15:0] _6648;
    wire [15:0] _6650;
    wire _6627;
    wire [16:0] _6619;
    reg [16:0] _6622;
    wire [16:0] _6613;
    wire [16:0] _6615;
    reg [16:0] _6618;
    wire _6591;
    wire _6592;
    wire [4:0] _6587;
    wire _6589;
    wire _6584;
    wire _6586;
    wire _6590;
    wire _6593;
    wire [7:0] _6594;
    wire [7:0] _6595;
    wire [7:0] _230;
    reg [7:0] _6583;
    wire [8:0] _6631;
    wire [7:0] _6633;
    wire [7:0] _6634;
    wire [7:0] _6635;
    wire [7:0] _6637;
    wire [7:0] _231;
    reg [7:0] _6604;
    wire [8:0] _6630;
    wire [8:0] _6632;
    wire _6638;
    wire _6639;
    wire _6640;
    wire _6642;
    wire _232;
    reg g_extra_0;
    wire [16:0] _6623;
    wire [16:0] _6609;
    wire _6624;
    wire _2106;
    wire _2107;
    wire _6607;
    wire _6606;
    wire _6608;
    wire _6625;
    wire _6628;
    wire _6605;
    wire _6629;
    wire [15:0] _6652;
    wire _6600;
    wire _6597;
    wire _6596;
    wire _6598;
    wire _6599;
    wire _6601;
    wire [15:0] _6653;
    wire [15:0] _6655;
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
    wire _6656;
    wire _6657;
    wire _6662;
    wire _6664;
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
    wire _6672;
    wire _6673;
    wire [4:0] _6668;
    wire _6670;
    wire _6665;
    wire _6667;
    wire _6671;
    wire _6674;
    wire [7:0] _6675;
    wire [7:0] _6676;
    wire [7:0] _235;
    reg [7:0] _2004;
    wire _6684;
    wire _6685;
    wire [4:0] _6680;
    wire _6682;
    wire _6677;
    wire _6679;
    wire _6683;
    wire _6686;
    wire [7:0] _6687;
    wire [7:0] _6688;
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
    wire _6696;
    wire _6697;
    wire [4:0] _6692;
    wire _6694;
    wire _6689;
    wire _6691;
    wire _6695;
    wire _6698;
    wire [7:0] _6699;
    wire [7:0] _6700;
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
    wire _6939;
    wire _2423;
    wire _6771;
    wire _6772;
    wire _6768;
    wire _6769;
    wire _6773;
    wire _6775;
    wire _1572;
    wire [11:0] _6726;
    wire [11:0] _6727;
    wire [11:0] _6728;
    wire [11:0] _6729;
    wire [11:0] _6715;
    wire [11:0] _6716;
    wire [11:0] _6730;
    wire [11:0] _238;
    reg [11:0] _6710;
    wire [11:0] _6734;
    wire [11:0] _6735;
    wire [7:0] _6711;
    wire [15:0] _6712;
    wire [11:0] _6713;
    wire [11:0] _6731;
    wire [11:0] _6732;
    wire [11:0] _6733;
    wire [11:0] _6736;
    wire [11:0] _239;
    reg [11:0] _1559;
    wire [12:0] _1560;
    wire _1566;
    wire _1567;
    wire _6742;
    wire _6743;
    wire _6738;
    wire _6740;
    wire _6744;
    wire _240;
    reg _1556;
    wire _6748;
    wire _241;
    reg _6747;
    wire _6749;
    wire _6750;
    wire _242;
    reg _2934;
    wire _6751;
    wire _243;
    wire _1568;
    wire _1569;
    wire _1570;
    wire _6755;
    wire _6756;
    wire _6753;
    wire _6757;
    wire _244;
    reg _6723;
    wire _6724;
    wire _6719;
    wire _6717;
    wire _6720;
    wire _6725;
    wire _6764;
    wire _6765;
    wire _1545;
    wire _1546;
    wire _6760;
    wire _6706;
    wire _6702;
    wire _6703;
    wire _6704;
    wire _6707;
    wire _6762;
    wire _6766;
    wire _245;
    reg _1553;
    wire _1571;
    wire _1573;
    wire _6777;
    wire _6779;
    wire _246;
    reg _2460;
    wire _2455;
    wire _2456;
    wire _2452;
    wire _2453;
    wire _2454;
    wire _2457;
    wire f_pkt_gh;
    wire _6919;
    wire _6917;
    wire _6911;
    wire _2447;
    wire _2448;
    wire _1944;
    wire _1945;
    wire [12:0] _1939;
    wire _6787;
    wire _6788;
    wire [4:0] _6783;
    wire _6785;
    wire _6780;
    wire _6782;
    wire _6786;
    wire _6789;
    wire [7:0] _6790;
    wire [7:0] _6791;
    wire [7:0] _247;
    reg [7:0] _1935;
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
    wire [7:0] _248;
    reg [7:0] _1932;
    wire [15:0] _1936;
    wire [11:0] _1937;
    wire [12:0] _1938;
    wire [12:0] f_pkt_addr1;
    wire _1941;
    wire _1942;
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
    wire [7:0] _249;
    reg [7:0] _1926;
    wire [15:0] _1927;
    wire [11:0] _1928;
    wire [11:0] _6829;
    wire [11:0] _6826;
    wire _6824;
    wire [11:0] _6827;
    wire _1917;
    wire f_pkt_wr1;
    wire _6817;
    wire _6819;
    wire _6821;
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
    wire [11:0] _6830;
    wire [11:0] _6832;
    wire [11:0] _251;
    reg [11:0] _1923;
    wire _1929;
    wire _1943;
    wire _1946;
    wire _6839;
    wire _6841;
    wire _6843;
    wire _252;
    reg _2443;
    wire _2444;
    wire _2439;
    wire _6845;
    wire _6847;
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
    wire _6855;
    wire _6856;
    wire [4:0] _6851;
    wire _6853;
    wire _6848;
    wire _6850;
    wire _6854;
    wire _6857;
    wire [7:0] _6858;
    wire [7:0] _6859;
    wire [7:0] _254;
    reg [7:0] _2287;
    wire _6867;
    wire _6868;
    wire [4:0] _6863;
    wire _6865;
    wire _6860;
    wire _6862;
    wire _6866;
    wire _6869;
    wire [7:0] _6870;
    wire [7:0] _6871;
    wire [7:0] _255;
    reg [7:0] _2284;
    wire [15:0] _2288;
    wire [11:0] _2289;
    wire [12:0] _2290;
    wire [12:0] f_pkt_addr0;
    wire _2293;
    wire _2294;
    wire _6879;
    wire _6880;
    wire [4:0] _6875;
    wire _6877;
    wire _6872;
    wire _6874;
    wire _6878;
    wire _6881;
    wire [7:0] _6882;
    wire [7:0] _6883;
    wire [7:0] _256;
    reg [7:0] _2278;
    wire [15:0] _2279;
    wire [11:0] _2280;
    wire [11:0] _6891;
    wire [11:0] _6888;
    wire _6886;
    wire [11:0] _6889;
    wire [11:0] _6892;
    wire [11:0] _6894;
    wire [11:0] _257;
    reg [11:0] _2275;
    wire _2281;
    wire _2295;
    wire _2298;
    wire _2418;
    wire _2413;
    wire _2408;
    wire _6902;
    wire _6904;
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
    wire [1:0] _6907;
    wire [1:0] _6909;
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
    wire _6913;
    wire _6915;
    wire _260;
    reg f_pkt_wv0;
    wire _2421;
    wire _2422;
    wire _6916;
    wire _6918;
    wire _6920;
    wire _6922;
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
    wire _6923;
    wire _6925;
    wire _6927;
    wire _262;
    reg _2417;
    wire _6932;
    wire _6928;
    wire _6929;
    wire _6930;
    wire _6934;
    wire _6885;
    wire _6936;
    wire _6898;
    wire _6896;
    wire _6899;
    wire _6900;
    wire _6938;
    wire _263;
    reg _2412;
    wire _6940;
    wire _264;
    wire _2220;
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
    wire _3925;
    wire _3931;
    wire _3935;
    wire _3952;
    wire _3917;
    wire _3915;
    wire _3918;
    wire _6953;
    wire _6954;
    wire _266;
    wire _6956;
    wire [4:0] _6959;
    wire [4:0] _267;
    reg [4:0] _4467;
    reg [8:0] _4677;
    wire [7:0] _4678;
    wire _5406;
    wire _5407;
    wire [7:0] _5408;
    wire _268;
    wire _3944;
    wire _3942;
    wire _3943;
    wire _3945;
    wire [7:0] _5410;
    wire [6:0] _6966;
    wire [7:0] _6967;
    wire [6:0] _6964;
    wire [7:0] _6965;
    wire [7:0] _6968;
    wire [7:0] _6969;
    wire [7:0] _6970;
    wire [7:0] _6971;
    wire [7:0] _6972;
    wire [7:0] _6960;
    wire [7:0] _6961;
    wire [7:0] _6962;
    wire [7:0] _6963;
    wire [7:0] _6973;
    wire [7:0] _269;
    reg [7:0] g_byte_0;
    wire [7:0] _5411;
    wire _5412;
    wire [7:0] _5420;
    wire _5405;
    wire [7:0] _5421;
    wire _5422;
    wire [2:0] _6981;
    wire [5:0] _1828;
    wire [5:0] _1824;
    wire _1829;
    wire _1830;
    wire [9:0] _1820;
    wire _1822;
    wire _1823;
    wire _1831;
    wire _1832;
    wire [2:0] _6982;
    wire [2:0] _6983;
    wire [2:0] _6984;
    wire [2:0] _6985;
    wire [2:0] _6975;
    wire [2:0] _6976;
    wire [2:0] _6977;
    wire [2:0] _6978;
    wire [2:0] _6979;
    wire [2:0] _6986;
    wire [2:0] _6988;
    wire [2:0] _270;
    reg [2:0] g_bitpos_0;
    reg _5430;
    wire _4991;
    wire _6999;
    wire _7000;
    wire [4:0] _6995;
    wire _6997;
    wire _6992;
    wire _6994;
    wire _6998;
    wire _7001;
    wire [7:0] _7002;
    wire [7:0] _7003;
    wire [7:0] _271;
    reg [7:0] _6991;
    wire _7014;
    wire _7015;
    wire [4:0] _7010;
    wire _7012;
    wire _7007;
    wire _7009;
    wire _7013;
    wire _7016;
    wire [7:0] _7017;
    wire [7:0] _7018;
    wire [7:0] _272;
    reg [7:0] _7006;
    wire _7029;
    wire _7030;
    wire [4:0] _7025;
    wire _7027;
    wire _7022;
    wire _7024;
    wire _7028;
    wire _7031;
    wire [7:0] _7032;
    wire [7:0] _7033;
    wire [7:0] _273;
    reg [7:0] _7021;
    wire _7044;
    wire _7045;
    wire [4:0] _7040;
    wire _7042;
    wire _7037;
    wire _7039;
    wire _7043;
    wire _7046;
    wire [7:0] _7047;
    wire [7:0] _7048;
    wire [7:0] _274;
    reg [7:0] _7036;
    wire [31:0] _7209;
    wire [30:0] _7202;
    wire [31:0] _7204;
    wire _7195;
    wire _7196;
    wire [31:0] _7198;
    wire [30:0] _7192;
    wire [31:0] _7194;
    wire [31:0] _7199;
    wire _7056;
    wire _7057;
    wire [4:0] _7052;
    wire _7054;
    wire _7049;
    wire _7051;
    wire _7055;
    wire _7058;
    wire [7:0] _7059;
    wire [7:0] _7060;
    wire [7:0] _275;
    reg [7:0] _5593;
    wire [5:0] _5594;
    wire [5:0] _7188;
    wire _7189;
    wire _7190;
    wire [9:0] _7183;
    wire _7185;
    wire _7186;
    wire _7068;
    wire _7069;
    wire [4:0] _7064;
    wire _7066;
    wire _7061;
    wire _7063;
    wire _7067;
    wire _7070;
    wire [7:0] _7071;
    wire [7:0] _7072;
    wire [7:0] _276;
    reg [7:0] _1827;
    wire _4891;
    wire _7182;
    wire _7187;
    wire _7191;
    wire [31:0] _7200;
    wire _1798;
    wire _1819;
    wire [31:0] _7201;
    wire _7083;
    wire _7084;
    wire [4:0] _7079;
    wire _7081;
    wire _7076;
    wire _7078;
    wire _7082;
    wire _7085;
    wire [7:0] _7086;
    wire [7:0] _7087;
    wire [7:0] _277;
    reg [7:0] _7075;
    wire [5:0] _7102;
    wire [5:0] _7097;
    wire [5:0] _7098;
    wire [5:0] _7099;
    wire [5:0] _7100;
    wire [5:0] _7091;
    wire [5:0] _7092;
    wire [5:0] _7093;
    wire [5:0] _7094;
    wire [5:0] _7095;
    wire [5:0] _7101;
    wire [5:0] _7103;
    wire [5:0] _7105;
    wire [5:0] _278;
    reg [5:0] g_left_0;
    wire _1870;
    wire _1871;
    wire _4984;
    wire _4983;
    wire _4985;
    wire _4986;
    wire [31:0] _7205;
    wire _1797;
    wire [31:0] _7206;
    wire [31:0] _7207;
    wire _7116;
    wire _7117;
    wire [4:0] _7112;
    wire _7114;
    wire _7109;
    wire _7111;
    wire _7115;
    wire _7118;
    wire [7:0] _7119;
    wire [7:0] _7120;
    wire [7:0] _279;
    reg [7:0] _7108;
    wire _7131;
    wire _7132;
    wire [4:0] _7127;
    wire _7129;
    wire _7124;
    wire _7126;
    wire _7130;
    wire _7133;
    wire [7:0] _7134;
    wire [7:0] _7135;
    wire [7:0] _280;
    reg [7:0] _7123;
    wire _7146;
    wire _7147;
    wire [4:0] _7142;
    wire _7144;
    wire _7139;
    wire _7141;
    wire _7145;
    wire _7148;
    wire [7:0] _7149;
    wire [7:0] _7150;
    wire [7:0] _281;
    reg [7:0] _7138;
    wire _7161;
    wire _7162;
    wire [4:0] _7157;
    wire _7159;
    wire _7154;
    wire _7156;
    wire _7160;
    wire _7163;
    wire [7:0] _7164;
    wire [7:0] _7165;
    wire [7:0] _282;
    reg [7:0] _7153;
    wire [31:0] _7175;
    wire _7172;
    wire _7173;
    wire [31:0] _7176;
    wire [30:0] _7169;
    wire [31:0] _7171;
    wire [31:0] _7177;
    wire [30:0] _7166;
    wire [31:0] _7168;
    wire [31:0] _7178;
    wire [31:0] _7179;
    wire [31:0] _7180;
    wire [31:0] _7181;
    wire [31:0] _7208;
    wire [31:0] _7210;
    wire [31:0] _7212;
    wire [31:0] _283;
    reg [31:0] g_crc_0;
    wire _4990;
    wire _4992;
    wire _5431;
    wire _5432;
    wire _7213;
    wire _7214;
    wire _7216;
    wire _7218;
    wire _284;
    reg g_last_0;
    wire _4086;
    wire _4083;
    wire _4087;
    wire _7220;
    wire _7221;
    wire _7222;
    wire _7224;
    wire _285;
    reg g_prev_0;
    wire _4080;
    wire _7225;
    wire _7226;
    wire _286;
    reg _4076;
    wire _4072;
    wire _7228;
    wire _7230;
    wire _7232;
    wire _287;
    reg _4070;
    wire _4066;
    wire _4067;
    wire _4071;
    wire _4073;
    wire _4077;
    wire _4065;
    wire _4081;
    wire _4088;
    wire _4089;
    wire _4090;
    wire [15:0] _7243;
    wire [15:0] _7234;
    wire [15:0] _7235;
    wire [15:0] _7236;
    wire [15:0] _7237;
    wire [15:0] _7238;
    wire [15:0] _7244;
    wire [15:0] _7246;
    wire [15:0] _288;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1865;
    wire _1872;
    wire [2:0] _7263;
    wire [2:0] _7264;
    wire [2:0] _7282;
    wire [2:0] _7284;
    wire [2:0] _289;
    reg [2:0] g_run_0;
    wire _1795;
    wire _7292;
    wire _7293;
    wire [4:0] _7288;
    wire _7290;
    wire _7285;
    wire _7287;
    wire _7291;
    wire _7294;
    wire [7:0] _7295;
    wire [7:0] _7296;
    wire [7:0] _290;
    reg [7:0] _1786;
    wire [1:0] _1787;
    wire _1789;
    wire _1790;
    wire _1796;
    wire _3936;
    wire _3937;
    wire _3940;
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
    wire _3941;
    wire _3947;
    wire _7297;
    wire _7298;
    wire _7299;
    wire _7303;
    wire _6823;
    wire _7305;
    wire _6836;
    wire _6834;
    wire _6837;
    wire _6838;
    wire _7307;
    wire _291;
    reg _2438;
    wire _7309;
    wire _292;
    wire _1849;
    wire _7317;
    wire _7318;
    wire [4:0] _7313;
    wire _7315;
    wire _7310;
    wire _7312;
    wire _7316;
    wire _7319;
    wire [7:0] _7320;
    wire [7:0] _7321;
    wire [7:0] _293;
    reg [7:0] _1847;
    wire _1848;
    wire _1850;
    wire _1851;
    wire _1852;
    wire _5475;
    wire _5474;
    wire _5476;
    wire _5477;
    wire _5479;
    wire [15:0] _7332;
    wire [15:0] _7334;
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
    wire _7335;
    wire _7336;
    wire _7341;
    wire _7343;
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
    wire _7351;
    wire _7352;
    wire [4:0] _7347;
    wire _7349;
    wire _7344;
    wire _7346;
    wire _7350;
    wire _7353;
    wire [7:0] _7354;
    wire [7:0] _7355;
    wire [7:0] _298;
    reg [7:0] _1630;
    wire _7363;
    wire _7364;
    wire [4:0] _7359;
    wire _7361;
    wire _7356;
    wire _7358;
    wire _7362;
    wire _7365;
    wire [7:0] _7366;
    wire [7:0] _7367;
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
    wire _7375;
    wire _7376;
    wire [4:0] _7371;
    wire _7373;
    wire _7368;
    wire _7370;
    wire _7374;
    wire _7377;
    wire [7:0] _7378;
    wire [7:0] _7379;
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
    wire _7387;
    wire _7388;
    wire [4:0] _7383;
    wire _7385;
    wire _7380;
    wire _7382;
    wire _7386;
    wire _7389;
    wire [7:0] _7390;
    wire [7:0] _7391;
    wire [7:0] _301;
    reg [7:0] _1585;
    wire _1586;
    wire _1582;
    wire _1587;
    wire _1783;
    wire [1:0] _7453;
    wire _1843;
    wire [1:0] _7455;
    wire _7089;
    wire [1:0] _7462;
    wire _4042;
    wire [1:0] _7469;
    wire _3783;
    wire _3784;
    wire [1:0] _7471;
    wire [1:0] _302;
    reg [1:0] g_mode;
    wire _1613;
    wire _2434;
    wire [1:0] _7472;
    wire [1:0] _303;
    wire _7480;
    wire _7481;
    wire [4:0] _7476;
    wire _7478;
    wire _7473;
    wire _7475;
    wire _7479;
    wire _7482;
    wire [7:0] _7483;
    wire _4199;
    wire _4200;
    wire [7:0] _7484;
    wire [7:0] _304;
    reg [7:0] _1959;
    wire _1960;
    wire _3986;
    wire _3987;
    wire _3989;
    wire _3991;
    wire _3995;
    wire _3996;
    wire _3999;
    wire [1:0] _7499;
    wire [1:0] _7551;
    wire _2214;
    wire [1:0] _7553;
    wire _6373;
    wire [1:0] _7560;
    wire _3985;
    wire [1:0] _7567;
    wire [2:0] _2633;
    wire [2:0] _2605;
    wire [2:0] _2577;
    wire [2:0] _2549;
    reg [2:0] f_w_tx_pin;
    wire _2545;
    wire _2544;
    wire _2543;
    wire _2542;
    reg _2546;
    wire _7485;
    wire _7486;
    wire [2:0] _7489;
    wire [2:0] _305;
    wire _3741;
    wire _3742;
    wire [1:0] _7569;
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
    wire _3734;
    wire _5227;
    wire _7571;
    wire [7:0] _7572;
    wire [7:0] _7573;
    wire [7:0] _307;
    reg [7:0] _1384;
    wire _3735;
    wire _5228;
    wire _308;
    wire _4481;
    wire _4483;
    wire _7574;
    wire [5:0] _7580;
    reg [5:0] _7583;
    wire [5:0] _309;
    wire f_tx_empty;
    wire _7590;
    wire _7592;
    wire _7587;
    wire [1:0] _3912;
    wire [111:0] _887;
    wire [1:0] _3910;
    wire [111:0] _881;
    wire [1:0] _3909;
    wire [1:0] _3908;
    wire [1:0] _3907;
    reg [1:0] _3911;
    wire [1:0] f_a_tx_op;
    wire _7585;
    wire _7588;
    wire _7589;
    wire _7593;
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
    wire [15:0] _7614;
    wire [15:0] _7608;
    wire _7604;
    wire _7605;
    wire _7606;
    wire [15:0] _7609;
    wire _7601;
    wire _7602;
    wire [15:0] _7615;
    wire [15:0] _7617;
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
    wire _7619;
    wire [2:0] _7621;
    wire _7618;
    wire [2:0] _7622;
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
    wire _7624;
    wire [2:0] _7626;
    wire _7623;
    wire [2:0] _7627;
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
    wire _7629;
    wire [2:0] _7631;
    wire _7628;
    wire [2:0] _7632;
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
    wire _7634;
    wire [2:0] _7636;
    wire _7633;
    wire [2:0] _7637;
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
    wire _7639;
    wire [2:0] _7641;
    wire _7638;
    wire [2:0] _7642;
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
    wire _7644;
    wire [2:0] _7646;
    wire _7643;
    wire [2:0] _7647;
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
    wire _7649;
    wire [2:0] _7651;
    wire _7648;
    wire [2:0] _7652;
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
    wire _7654;
    wire [2:0] _7656;
    wire _7653;
    wire [2:0] _7657;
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
    wire _7660;
    wire [127:0] _7661;
    wire _7658;
    wire [127:0] _7662;
    wire [127:0] _320;
    reg [127:0] _387;
    wire _454;
    wire _455;
    wire [127:0] _456;
    wire _7665;
    wire [127:0] _7666;
    wire _7663;
    wire [127:0] _7667;
    wire [127:0] _321;
    reg [127:0] _384;
    wire _450;
    wire _451;
    wire [127:0] _452;
    wire _7670;
    wire [127:0] _7671;
    wire _7668;
    wire [127:0] _7672;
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
    reg [2:0] _7611;
    wire [2:0] _7613;
    wire [15:0] _7687;
    wire [15:0] _7684;
    wire _7680;
    wire _7681;
    wire [8:0] _491;
    wire _492;
    wire [5:0] _489;
    wire [5:0] _488;
    wire _490;
    wire [8:0] _7673;
    wire [8:0] _7674;
    wire [8:0] _7676;
    wire [8:0] _323;
    reg [8:0] _484;
    wire [2:0] _485;
    wire _487;
    wire [1:0] _481;
    reg f_tick;
    wire _7682;
    wire [15:0] _7685;
    wire _7677;
    wire _7678;
    wire [15:0] _7688;
    wire [15:0] _7690;
    wire [15:0] _324;
    reg [15:0] _427;
    wire [1:0] _919;
    reg [15:0] _920;
    wire _922;
    wire _990;
    reg [7:0] _412;
    wire [7:0] f_chg_now;
    wire _7692;
    wire [7:0] _7694;
    wire _7691;
    wire [7:0] _7695;
    wire [7:0] _7697;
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
    reg [2:0] _7598;
    wire [2:0] f_a_rst;
    wire _7698;
    wire _2513;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7699;
    wire [15:0] _7709;
    wire [15:0] _7711;
    wire [15:0] _328;
    reg [15:0] f_clk0;
    wire [1:0] _2868;
    reg [15:0] _2869;
    wire [15:0] _2867;
    wire _2870;
    wire [63:0] _480;
    wire _2865;
    wire _2863;
    wire _2864;
    wire _2866;
    wire _2871;
    wire _2876;
    wire _2898;
    wire f_viol_now;
    wire [2:0] _7717;
    wire [2:0] _7720;
    wire _7713;
    wire [2:0] _7721;
    wire _7712;
    wire [2:0] _7724;
    wire [2:0] _7726;
    wire [2:0] _329;
    reg [2:0] f_beat;
    wire _7729;
    wire [127:0] _7730;
    wire _7727;
    wire [127:0] _7731;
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
    wire [1:0] _7995;
    wire _7980;
    wire [1:0] _7982;
    wire _7978;
    wire [1:0] _7996;
    wire _7977;
    wire [1:0] _7999;
    wire _7734;
    wire _7733;
    wire _7735;
    wire _7736;
    wire _331;
    reg _2511;
    wire [1:0] _8001;
    wire [5:0] _7739;
    wire _7738;
    wire [5:0] _7740;
    wire [5:0] _7741;
    wire [5:0] _332;
    reg [5:0] _2504;
    wire [6:0] _2505;
    wire _2506;
    wire [5:0] _7744;
    wire _7743;
    wire [5:0] _7745;
    wire [5:0] _7746;
    wire [5:0] _333;
    reg [5:0] _2499;
    wire gnd;
    wire [6:0] _2500;
    wire _2501;
    wire _2507;
    wire [7:0] _7753;
    wire [7:0] _7754;
    wire [7:0] _334;
    reg [7:0] _7749;
    wire [7:0] _7761;
    wire [7:0] _7762;
    wire [7:0] _335;
    reg [7:0] _7757;
    wire [7:0] _7769;
    wire [7:0] _7770;
    wire [7:0] _336;
    reg [7:0] _7765;
    wire [7:0] _7777;
    wire [7:0] _7778;
    wire [7:0] _337;
    reg [7:0] _7773;
    wire [31:0] _7966;
    wire [31:0] _7964;
    wire [31:0] _7893;
    wire [30:0] _7891;
    wire [31:0] _7892;
    wire [31:0] _7894;
    wire [30:0] _7888;
    wire [31:0] _7889;
    wire [30:0] _7881;
    wire [31:0] _7882;
    wire [31:0] _7884;
    wire [30:0] _7878;
    wire [31:0] _7879;
    wire [30:0] _7871;
    wire [31:0] _7872;
    wire [31:0] _7874;
    wire [30:0] _7868;
    wire [31:0] _7869;
    wire [30:0] _7861;
    wire [31:0] _7862;
    wire [31:0] _7864;
    wire [30:0] _7858;
    wire [31:0] _7859;
    wire [30:0] _7851;
    wire [31:0] _7852;
    wire [31:0] _7854;
    wire [30:0] _7848;
    wire [31:0] _7849;
    wire [30:0] _7841;
    wire [31:0] _7842;
    wire [31:0] _7844;
    wire [30:0] _7838;
    wire [31:0] _7839;
    wire [30:0] _7831;
    wire [31:0] _7832;
    wire [31:0] _7834;
    wire [30:0] _7828;
    wire [31:0] _7829;
    wire [30:0] _7821;
    wire [31:0] _7822;
    wire [31:0] _7824;
    wire [30:0] _7818;
    wire [31:0] _7819;
    wire [7:0] _7812;
    wire [7:0] _7811;
    wire [7:0] _7810;
    wire [7:0] _7809;
    wire [7:0] _7808;
    wire [7:0] _7807;
    wire [7:0] _7806;
    wire [7:0] _7805;
    wire [7:0] _7804;
    wire [7:0] _7803;
    wire [7:0] _7802;
    wire [7:0] _7801;
    wire [7:0] _7800;
    wire [7:0] _7799;
    wire [7:0] _7798;
    wire [127:0] _339;
    wire [7:0] _7797;
    wire [12:0] _7794;
    wire [12:0] _7795;
    wire [3:0] _7796;
    reg [7:0] _7813;
    wire [31:0] _7814;
    wire _7791;
    wire _7792;
    wire [31:0] _7896;
    wire [31:0] _7789;
    wire [31:0] _7897;
    wire [31:0] _340;
    reg [31:0] _7787;
    wire [31:0] _7815;
    wire _7816;
    wire [31:0] _7825;
    wire _7826;
    wire [31:0] _7835;
    wire _7836;
    wire [31:0] _7845;
    wire _7846;
    wire [31:0] _7855;
    wire _7856;
    wire [31:0] _7865;
    wire _7866;
    wire [31:0] _7875;
    wire _7876;
    wire [31:0] _7885;
    wire _7886;
    wire [31:0] _7895;
    wire [31:0] _7965;
    wire f_sw_match;
    wire _7968;
    wire _7970;
    wire _1908;
    wire _1907;
    wire f_store_we;
    wire _7958;
    wire _7959;
    wire _7961;
    wire _7963;
    wire [6:0] _1562;
    wire _7910;
    wire [6:0] _7904;
    wire [6:0] _7905;
    wire [6:0] _7906;
    wire [6:0] _341;
    reg [6:0] _7900;
    wire _7908;
    wire _7911;
    wire [6:0] _7913;
    wire [6:0] _7914;
    wire [6:0] _342;
    reg [6:0] _1563;
    wire [12:0] _1565;
    wire [12:0] _7918;
    wire [12:0] _7916;
    wire [12:0] _7919;
    wire [12:0] _343;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7954;
    wire [3:0] _7901;
    wire _7903;
    wire _7922;
    wire _7923;
    wire _344;
    reg _4125;
    wire f_spec_we;
    wire [3:0] _7750;
    wire _7752;
    wire _7926;
    wire [3:0] _7758;
    wire _7760;
    wire _7928;
    wire [3:0] _7766;
    wire _7768;
    wire _7930;
    wire [3:0] _7774;
    wire _7776;
    wire _7932;
    wire _3967;
    wire _3964;
    wire _3965;
    wire _3962;
    wire _3963;
    wire _3966;
    wire _3968;
    wire _7933;
    wire _345;
    reg _7948;
    wire [3:0] _2467;
    wire _2469;
    wire _7936;
    wire _1536;
    wire _1537;
    wire _7937;
    wire _346;
    reg _1906;
    wire _7945;
    wire _7949;
    wire _7950;
    wire _7951;
    wire _7956;
    wire _7783;
    wire _7940;
    wire _7939;
    wire _7941;
    wire _7942;
    wire _347;
    reg _7781;
    wire _7782;
    wire _7784;
    wire _7944;
    wire _7957;
    wire _348;
    reg f_sweeping;
    wire _7971;
    wire _349;
    reg f_image_valid;
    wire _7974;
    wire [3:0] _3881;
    wire _7973;
    wire _7975;
    wire _3877;
    wire _3878;
    wire _3874;
    wire _3875;
    wire _3872;
    wire _1433;
    wire _1428;
    wire _1434;
    wire _3873;
    wire _3876;
    wire _3879;
    wire _7976;
    wire _350;
    reg _2492;
    wire _2496;
    wire _2508;
    wire [1:0] _8003;
    wire [1:0] _351;
    reg [1:0] _373;
    wire _1501;
    wire _2858;
    wire _352;
    wire [7:0] _8067;
    wire [3:0] _8064;
    reg [7:0] _8081;
    wire _8063;
    wire [7:0] _8099;
    wire [12:0] _8022;
    wire [15:0] _8024;
    wire [15:0] _8021;
    wire [2:0] _8016;
    wire _8018;
    wire _8015;
    wire _8019;
    wire [15:0] _8025;
    wire [7:0] _8011;
    wire [15:0] _8012;
    wire [7:0] _8008;
    wire [15:0] _8009;
    wire _8007;
    wire [15:0] _8010;
    wire _8005;
    wire [15:0] _8013;
    wire [15:0] _8026;
    wire [15:0] _8027;
    wire [15:0] _353;
    reg [15:0] _1521;
    wire _8062;
    wire [7:0] _8120;
    wire [2:0] _1435;
    reg [7:0] _8144;
    wire _355;
    reg _1447;
    reg _1450;
    wire [6:0] _8028;
    wire [6:0] _8029;
    wire [6:0] _356;
    reg [6:0] _1444;
    wire [7:0] _1451;
    wire _8035;
    wire [7:0] _8036;
    wire [7:0] _8037;
    wire [7:0] _8039;
    wire [7:0] _357;
    reg [7:0] _1431;
    wire _1432;
    wire [1:0] _8044;
    wire _8041;
    wire _8042;
    wire [1:0] _8045;
    wire _1421;
    wire _1422;
    wire [1:0] _8046;
    wire [1:0] _8048;
    wire [1:0] _358;
    reg [1:0] _1425;
    wire _1427;
    wire _8060;
    wire [7:0] _8145;
    wire [6:0] _8057;
    wire [7:0] _8059;
    wire [2:0] _8050;
    wire _1415;
    wire _1411;
    wire _1416;
    wire [2:0] _8051;
    wire [2:0] _8053;
    wire [2:0] _359;
    reg [2:0] _1419;
    wire _4108;
    wire [7:0] _8146;
    reg _1414;
    wire _361;
    reg _1407;
    reg _1410;
    wire _4101;
    wire _4102;
    wire _4103;
    wire [7:0] _8147;
    wire _8032;
    reg _8031;
    wire _8033;
    wire [7:0] _8151;
    wire [7:0] _362;
    reg [7:0] _8056;
    wire _8152;
    wire vdd;
    wire _364;
    wire _366;
    wire _368;
    reg _1401;
    reg _1403;
    wire _1404;
    wire _8153;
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
    assign _2762 = _2671 & _2761;
    assign _2763 = ~ _2762;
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
    assign _2663 = _2540 | _2662;
    assign _2664 = _2519 ? _2663 : f_poe;
    assign _2666 = _2511 ? _1473 : _2664;
    assign _2668 = _2508 ? _1473 : _2666;
    assign _26 = _2668;
    always @(posedge _366) begin
        if (_364)
            f_poe <= _1473;
        else
            f_poe <= _26;
    end
    assign _2764 = f_poe & _2763;
    assign _2844 = ~ _2671;
    assign _2759 = f_lane1_out & _2753;
    assign _2758 = ~ f_lane1_out;
    assign _2756 = ~ f_lane0_out;
    assign _2757 = _2756 & _2753;
    assign _2755 = f_lane0_out & _2753;
    assign _2754 = ~ f_lane0_out;
    assign _2753 = f_pout[0:0];
    assign _2752 = _2681[2:0];
    always @* begin
        case (_2752)
        0:
            _2760 <= _2753;
        1:
            _2760 <= f_lane0_out;
        2:
            _2760 <= _2754;
        3:
            _2760 <= _2755;
        4:
            _2760 <= _2757;
        5:
            _2760 <= f_lane1_out;
        6:
            _2760 <= _2758;
        default:
            _2760 <= _2759;
        endcase
    end
    assign _2750 = f_lane1_out & _2744;
    assign _2749 = ~ f_lane1_out;
    assign _2747 = ~ f_lane0_out;
    assign _2748 = _2747 & _2744;
    assign _2746 = f_lane0_out & _2744;
    assign _2745 = ~ f_lane0_out;
    assign _2744 = f_pout[1:1];
    assign _2743 = _2681[5:3];
    always @* begin
        case (_2743)
        0:
            _2751 <= _2744;
        1:
            _2751 <= f_lane0_out;
        2:
            _2751 <= _2745;
        3:
            _2751 <= _2746;
        4:
            _2751 <= _2748;
        5:
            _2751 <= f_lane1_out;
        6:
            _2751 <= _2749;
        default:
            _2751 <= _2750;
        endcase
    end
    assign _2741 = f_lane1_out & _2735;
    assign _2740 = ~ f_lane1_out;
    assign _2738 = ~ f_lane0_out;
    assign _2739 = _2738 & _2735;
    assign _2737 = f_lane0_out & _2735;
    assign _2736 = ~ f_lane0_out;
    assign _2735 = f_pout[2:2];
    assign _2734 = _2681[8:6];
    always @* begin
        case (_2734)
        0:
            _2742 <= _2735;
        1:
            _2742 <= f_lane0_out;
        2:
            _2742 <= _2736;
        3:
            _2742 <= _2737;
        4:
            _2742 <= _2739;
        5:
            _2742 <= f_lane1_out;
        6:
            _2742 <= _2740;
        default:
            _2742 <= _2741;
        endcase
    end
    assign _2732 = f_lane1_out & _2726;
    assign _2731 = ~ f_lane1_out;
    assign _2729 = ~ f_lane0_out;
    assign _2730 = _2729 & _2726;
    assign _2728 = f_lane0_out & _2726;
    assign _2727 = ~ f_lane0_out;
    assign _2726 = f_pout[3:3];
    assign _2725 = _2681[11:9];
    always @* begin
        case (_2725)
        0:
            _2733 <= _2726;
        1:
            _2733 <= f_lane0_out;
        2:
            _2733 <= _2727;
        3:
            _2733 <= _2728;
        4:
            _2733 <= _2730;
        5:
            _2733 <= f_lane1_out;
        6:
            _2733 <= _2731;
        default:
            _2733 <= _2732;
        endcase
    end
    assign _2723 = f_lane1_out & _2717;
    assign _2722 = ~ f_lane1_out;
    assign _2720 = ~ f_lane0_out;
    assign _2721 = _2720 & _2717;
    assign _2719 = f_lane0_out & _2717;
    assign _2718 = ~ f_lane0_out;
    assign _2717 = f_pout[4:4];
    assign _2716 = _2681[14:12];
    always @* begin
        case (_2716)
        0:
            _2724 <= _2717;
        1:
            _2724 <= f_lane0_out;
        2:
            _2724 <= _2718;
        3:
            _2724 <= _2719;
        4:
            _2724 <= _2721;
        5:
            _2724 <= f_lane1_out;
        6:
            _2724 <= _2722;
        default:
            _2724 <= _2723;
        endcase
    end
    assign _2714 = f_lane1_out & _2708;
    assign _2713 = ~ f_lane1_out;
    assign _2711 = ~ f_lane0_out;
    assign _2712 = _2711 & _2708;
    assign _2710 = f_lane0_out & _2708;
    assign _2709 = ~ f_lane0_out;
    assign _2708 = f_pout[5:5];
    assign _2707 = _2681[17:15];
    always @* begin
        case (_2707)
        0:
            _2715 <= _2708;
        1:
            _2715 <= f_lane0_out;
        2:
            _2715 <= _2709;
        3:
            _2715 <= _2710;
        4:
            _2715 <= _2712;
        5:
            _2715 <= f_lane1_out;
        6:
            _2715 <= _2713;
        default:
            _2715 <= _2714;
        endcase
    end
    assign _2705 = f_lane1_out & _2699;
    assign _2704 = ~ f_lane1_out;
    assign _2702 = ~ f_lane0_out;
    assign _2703 = _2702 & _2699;
    assign _2701 = f_lane0_out & _2699;
    assign _2700 = ~ f_lane0_out;
    assign _2699 = f_pout[6:6];
    assign _2698 = _2681[20:18];
    always @* begin
        case (_2698)
        0:
            _2706 <= _2699;
        1:
            _2706 <= f_lane0_out;
        2:
            _2706 <= _2700;
        3:
            _2706 <= _2701;
        4:
            _2706 <= _2703;
        5:
            _2706 <= f_lane1_out;
        6:
            _2706 <= _2704;
        default:
            _2706 <= _2705;
        endcase
    end
    assign _2696 = f_lane1_out & _2686;
    assign _2695 = ~ f_lane1_out;
    assign _2691 = ~ f_lane0_out;
    assign _2692 = _2691 & _2686;
    assign _2690 = f_lane0_out & _2686;
    assign _2689 = ~ f_lane0_out;
    assign _2834 = _2833[3:0];
    assign _2836 = { _2834,
                     _2391 };
    assign _2831 = 2'b00;
    assign _2830 = _2829[5:0];
    assign _2832 = { _2830,
                     _2831 };
    assign _2826 = f_tx_sr[6:0];
    assign _2828 = { _2826,
                     _1252 };
    assign _2825 = _2633[0:0];
    assign _2829 = _2825 ? _2828 : f_tx_sr;
    assign _2824 = _2633[1:1];
    assign _2833 = _2824 ? _2832 : _2829;
    assign _2823 = _2633[2:2];
    assign _2837 = _2823 ? _2836 : _2833;
    assign _2819 = _2818[3:0];
    assign _2821 = { _2819,
                     _2391 };
    assign _2815 = _2814[5:0];
    assign _2817 = { _2815,
                     _2831 };
    assign _2811 = f_tx_sr[6:0];
    assign _2813 = { _2811,
                     _1252 };
    assign _2810 = _2605[0:0];
    assign _2814 = _2810 ? _2813 : f_tx_sr;
    assign _2809 = _2605[1:1];
    assign _2818 = _2809 ? _2817 : _2814;
    assign _2808 = _2605[2:2];
    assign _2822 = _2808 ? _2821 : _2818;
    assign _2804 = _2803[3:0];
    assign _2806 = { _2804,
                     _2391 };
    assign _2800 = _2799[5:0];
    assign _2802 = { _2800,
                     _2831 };
    assign _2796 = f_tx_sr[6:0];
    assign _2798 = { _2796,
                     _1252 };
    assign _2795 = _2577[0:0];
    assign _2799 = _2795 ? _2798 : f_tx_sr;
    assign _2794 = _2577[1:1];
    assign _2803 = _2794 ? _2802 : _2799;
    assign _2793 = _2577[2:2];
    assign _2807 = _2793 ? _2806 : _2803;
    assign _2789 = _2788[3:0];
    assign _2791 = { _2789,
                     _2391 };
    assign _2785 = _2784[5:0];
    assign _2787 = { _2785,
                     _2831 };
    assign _2781 = f_tx_sr[6:0];
    assign _2783 = { _2781,
                     _1252 };
    assign _2780 = _2549[0:0];
    assign _2784 = _2780 ? _2783 : f_tx_sr;
    assign _2779 = _2549[1:1];
    assign _2788 = _2779 ? _2787 : _2784;
    assign _2778 = _2549[2:2];
    assign _2792 = _2778 ? _2791 : _2788;
    always @* begin
        case (f_winner)
        0:
            _2838 <= _2792;
        1:
            _2838 <= _2807;
        2:
            _2838 <= _2822;
        default:
            _2838 <= _2837;
        endcase
    end
    assign _2839 = _2838 & _2662;
    assign _2657 = _2656[3:0];
    assign _2659 = { _2657,
                     _2391 };
    assign _2653 = _2652[5:0];
    assign _2655 = { _2653,
                     _2831 };
    assign _2649 = _2648[6:0];
    assign _2651 = { _2649,
                     _1252 };
    assign _2646 = 8'b00001111;
    assign _2645 = 8'b00000011;
    assign _2644 = 8'b00000001;
    assign _2642 = _2641[1:0];
    assign _2639 = _2637 == _2831;
    assign _2643 = _2639 ? _2642 : _2831;
    always @* begin
        case (_2643)
        0:
            _2648 <= _2644;
        1:
            _2648 <= _2645;
        2:
            _2648 <= _2646;
        default:
            _2648 <= _1471;
        endcase
    end
    assign _2636 = _2633[0:0];
    assign _2652 = _2636 ? _2651 : _2648;
    assign _2635 = _2633[1:1];
    assign _2656 = _2635 ? _2655 : _2652;
    assign _2634 = _2633[2:2];
    assign _2660 = _2634 ? _2659 : _2656;
    assign _2629 = _2628[3:0];
    assign _2631 = { _2629,
                     _2391 };
    assign _2625 = _2624[5:0];
    assign _2627 = { _2625,
                     _2831 };
    assign _2621 = _2620[6:0];
    assign _2623 = { _2621,
                     _1252 };
    assign _2614 = _2613[1:0];
    assign _2611 = _2609 == _2831;
    assign _2615 = _2611 ? _2614 : _2831;
    always @* begin
        case (_2615)
        0:
            _2620 <= _2644;
        1:
            _2620 <= _2645;
        2:
            _2620 <= _2646;
        default:
            _2620 <= _1471;
        endcase
    end
    assign _2608 = _2605[0:0];
    assign _2624 = _2608 ? _2623 : _2620;
    assign _2607 = _2605[1:1];
    assign _2628 = _2607 ? _2627 : _2624;
    assign _2606 = _2605[2:2];
    assign _2632 = _2606 ? _2631 : _2628;
    assign _2601 = _2600[3:0];
    assign _2603 = { _2601,
                     _2391 };
    assign _2597 = _2596[5:0];
    assign _2599 = { _2597,
                     _2831 };
    assign _2593 = _2592[6:0];
    assign _2595 = { _2593,
                     _1252 };
    assign _2586 = _2585[1:0];
    assign _2583 = _2581 == _2831;
    assign _2587 = _2583 ? _2586 : _2831;
    always @* begin
        case (_2587)
        0:
            _2592 <= _2644;
        1:
            _2592 <= _2645;
        2:
            _2592 <= _2646;
        default:
            _2592 <= _1471;
        endcase
    end
    assign _2580 = _2577[0:0];
    assign _2596 = _2580 ? _2595 : _2592;
    assign _2579 = _2577[1:1];
    assign _2600 = _2579 ? _2599 : _2596;
    assign _2578 = _2577[2:2];
    assign _2604 = _2578 ? _2603 : _2600;
    assign _2573 = _2572[3:0];
    assign _2575 = { _2573,
                     _2391 };
    assign _2569 = _2568[5:0];
    assign _2571 = { _2569,
                     _2831 };
    assign _2565 = _2564[6:0];
    assign _2567 = { _2565,
                     _1252 };
    assign _2558 = _2557[1:0];
    assign _2555 = _2553 == _2831;
    assign _2559 = _2555 ? _2558 : _2831;
    always @* begin
        case (_2559)
        0:
            _2564 <= _2644;
        1:
            _2564 <= _2645;
        2:
            _2564 <= _2646;
        default:
            _2564 <= _1471;
        endcase
    end
    assign _2552 = _2549[0:0];
    assign _2568 = _2552 ? _2567 : _2564;
    assign _2551 = _2549[1:1];
    assign _2572 = _2551 ? _2571 : _2568;
    assign _2550 = _2549[2:2];
    assign _2576 = _2550 ? _2575 : _2572;
    always @* begin
        case (f_winner)
        0:
            _2661 <= _2576;
        1:
            _2661 <= _2604;
        2:
            _2661 <= _2632;
        default:
            _2661 <= _2660;
        endcase
    end
    assign _2541 = ~ f_entry_now;
    assign f_a_tx_en = _2541 & _2546;
    assign _2662 = f_a_tx_en ? _2661 : _1473;
    assign _2776 = ~ _2662;
    assign _2772 = _480[15:8];
    assign _2770 = _887[78:71];
    assign _2769 = _881[78:71];
    assign _2768 = _875[78:71];
    assign _2767 = _389[78:71];
    always @* begin
        case (f_winner)
        0:
            _2771 <= _2767;
        1:
            _2771 <= _2768;
        2:
            _2771 <= _2769;
        default:
            _2771 <= _2770;
        endcase
    end
    assign _2773 = f_entry_now ? _2772 : _2771;
    assign _2774 = _2773 & f_a_mask;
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
    assign _2765 = ~ f_a_mask;
    assign _2766 = f_pout & _2765;
    assign _2775 = _2766 | _2774;
    assign _2777 = _2775 & _2776;
    assign _2840 = _2777 | _2839;
    assign _2517 = _816 == _2831;
    assign f_drive = _2517 | _818;
    assign _2519 = f_act_en & f_drive;
    assign _2841 = _2519 ? _2840 : f_pout;
    assign _2843 = _2508 ? _1473 : _2841;
    assign _28 = _2843;
    always @(posedge _366) begin
        if (_364)
            f_pout <= _1473;
        else
            f_pout <= _28;
    end
    assign _2686 = f_pout[7:7];
    assign _2681 = { _2674,
                     _2677,
                     _2680 };
    assign _2682 = _2681[23:21];
    always @* begin
        case (_2682)
        0:
            _2697 <= _2686;
        1:
            _2697 <= f_lane0_out;
        2:
            _2697 <= _2689;
        3:
            _2697 <= _2690;
        4:
            _2697 <= _2692;
        5:
            _2697 <= f_lane1_out;
        6:
            _2697 <= _2695;
        default:
            _2697 <= _2696;
        endcase
    end
    assign _2761 = { _2697,
                     _2706,
                     _2715,
                     _2724,
                     _2733,
                     _2742,
                     _2751,
                     _2760 };
    assign _2845 = _2761 & _2844;
    always @(posedge _366) begin
        if (_364)
            _2889 <= _2831;
        else
            _2889 <= _2886;
    end
    assign _2896 = { _2889,
                     _2892,
                     _2895 };
    always @(posedge _366) begin
        if (_364)
            _2855 <= _1252;
        else
            _2855 <= _1381;
    end
    assign _2862 = { _2855,
                     _2857,
                     _2858,
                     _2861 };
    always @(posedge _366) begin
        if (_364)
            _2851 <= _2831;
        else
            _2851 <= f_winner;
    end
    assign _2848 = _1393[5:4];
    assign _2852 = { _2848,
                     _2851 };
    assign _2847 = _1393[3:0];
    assign _2846 = _1384[5:4];
    always @* begin
        case (_2846)
        0:
            _2897 <= _2847;
        1:
            _2897 <= _2852;
        2:
            _2897 <= _2862;
        default:
            _2897 <= _2896;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _2902 <= _1252;
        else
            _2902 <= f_viol_now;
    end
    assign _8149 = ~ _111;
    assign _8148 = ~ _112;
    assign _8150 = { _352,
                     _122,
                     _120,
                     _113,
                     _8148,
                     _8149,
                     _110,
                     _109 };
    assign _2958 = _2934 ? _2957 : _2937;
    assign _34 = _2958;
    always @(posedge _366) begin
        if (_364)
            _2937 <= _1473;
        else
            _2937 <= _34;
    end
    assign _35 = _2937;
    assign _8143 = _6723 ? _1473 : _35;
    assign _3173 = 5'b11111;
    assign _3174 = _36 == _3173;
    assign _3175 = _2962 & _3174;
    always @(posedge _366) begin
        if (_364)
            _3176 <= _1473;
        else
            if (_3175)
                _3176 <= _190;
    end
    assign _3167 = 5'b11110;
    assign _3168 = _36 == _3167;
    assign _3169 = _2962 & _3168;
    always @(posedge _366) begin
        if (_364)
            _3170 <= _1473;
        else
            if (_3169)
                _3170 <= _190;
    end
    assign _3161 = 5'b11101;
    assign _3162 = _36 == _3161;
    assign _3163 = _2962 & _3162;
    always @(posedge _366) begin
        if (_364)
            _3164 <= _1473;
        else
            if (_3163)
                _3164 <= _190;
    end
    assign _3155 = 5'b11100;
    assign _3156 = _36 == _3155;
    assign _3157 = _2962 & _3156;
    always @(posedge _366) begin
        if (_364)
            _3158 <= _1473;
        else
            if (_3157)
                _3158 <= _190;
    end
    assign _3149 = 5'b11011;
    assign _3150 = _36 == _3149;
    assign _3151 = _2962 & _3150;
    always @(posedge _366) begin
        if (_364)
            _3152 <= _1473;
        else
            if (_3151)
                _3152 <= _190;
    end
    assign _3143 = 5'b11010;
    assign _3144 = _36 == _3143;
    assign _3145 = _2962 & _3144;
    always @(posedge _366) begin
        if (_364)
            _3146 <= _1473;
        else
            if (_3145)
                _3146 <= _190;
    end
    assign _3137 = 5'b11001;
    assign _3138 = _36 == _3137;
    assign _3139 = _2962 & _3138;
    always @(posedge _366) begin
        if (_364)
            _3140 <= _1473;
        else
            if (_3139)
                _3140 <= _190;
    end
    assign _3131 = 5'b11000;
    assign _3132 = _36 == _3131;
    assign _3133 = _2962 & _3132;
    always @(posedge _366) begin
        if (_364)
            _3134 <= _1473;
        else
            if (_3133)
                _3134 <= _190;
    end
    assign _3125 = 5'b10111;
    assign _3126 = _36 == _3125;
    assign _3127 = _2962 & _3126;
    always @(posedge _366) begin
        if (_364)
            _3128 <= _1473;
        else
            if (_3127)
                _3128 <= _190;
    end
    assign _3119 = 5'b10110;
    assign _3120 = _36 == _3119;
    assign _3121 = _2962 & _3120;
    always @(posedge _366) begin
        if (_364)
            _3122 <= _1473;
        else
            if (_3121)
                _3122 <= _190;
    end
    assign _3113 = 5'b10101;
    assign _3114 = _36 == _3113;
    assign _3115 = _2962 & _3114;
    always @(posedge _366) begin
        if (_364)
            _3116 <= _1473;
        else
            if (_3115)
                _3116 <= _190;
    end
    assign _3107 = 5'b10100;
    assign _3108 = _36 == _3107;
    assign _3109 = _2962 & _3108;
    always @(posedge _366) begin
        if (_364)
            _3110 <= _1473;
        else
            if (_3109)
                _3110 <= _190;
    end
    assign _3101 = 5'b10011;
    assign _3102 = _36 == _3101;
    assign _3103 = _2962 & _3102;
    always @(posedge _366) begin
        if (_364)
            _3104 <= _1473;
        else
            if (_3103)
                _3104 <= _190;
    end
    assign _3095 = 5'b10010;
    assign _3096 = _36 == _3095;
    assign _3097 = _2962 & _3096;
    always @(posedge _366) begin
        if (_364)
            _3098 <= _1473;
        else
            if (_3097)
                _3098 <= _190;
    end
    assign _3089 = 5'b10001;
    assign _3090 = _36 == _3089;
    assign _3091 = _2962 & _3090;
    always @(posedge _366) begin
        if (_364)
            _3092 <= _1473;
        else
            if (_3091)
                _3092 <= _190;
    end
    assign _3083 = 5'b10000;
    assign _3084 = _36 == _3083;
    assign _3085 = _2962 & _3084;
    always @(posedge _366) begin
        if (_364)
            _3086 <= _1473;
        else
            if (_3085)
                _3086 <= _190;
    end
    assign _3077 = 5'b01111;
    assign _3078 = _36 == _3077;
    assign _3079 = _2962 & _3078;
    always @(posedge _366) begin
        if (_364)
            _3080 <= _1473;
        else
            if (_3079)
                _3080 <= _190;
    end
    assign _3071 = 5'b01110;
    assign _3072 = _36 == _3071;
    assign _3073 = _2962 & _3072;
    always @(posedge _366) begin
        if (_364)
            _3074 <= _1473;
        else
            if (_3073)
                _3074 <= _190;
    end
    assign _3065 = 5'b01101;
    assign _3066 = _36 == _3065;
    assign _3067 = _2962 & _3066;
    always @(posedge _366) begin
        if (_364)
            _3068 <= _1473;
        else
            if (_3067)
                _3068 <= _190;
    end
    assign _3059 = 5'b01100;
    assign _3060 = _36 == _3059;
    assign _3061 = _2962 & _3060;
    always @(posedge _366) begin
        if (_364)
            _3062 <= _1473;
        else
            if (_3061)
                _3062 <= _190;
    end
    assign _3053 = 5'b01011;
    assign _3054 = _36 == _3053;
    assign _3055 = _2962 & _3054;
    always @(posedge _366) begin
        if (_364)
            _3056 <= _1473;
        else
            if (_3055)
                _3056 <= _190;
    end
    assign _3047 = 5'b01010;
    assign _3048 = _36 == _3047;
    assign _3049 = _2962 & _3048;
    always @(posedge _366) begin
        if (_364)
            _3050 <= _1473;
        else
            if (_3049)
                _3050 <= _190;
    end
    assign _3041 = 5'b01001;
    assign _3042 = _36 == _3041;
    assign _3043 = _2962 & _3042;
    always @(posedge _366) begin
        if (_364)
            _3044 <= _1473;
        else
            if (_3043)
                _3044 <= _190;
    end
    assign _3035 = 5'b01000;
    assign _3036 = _36 == _3035;
    assign _3037 = _2962 & _3036;
    always @(posedge _366) begin
        if (_364)
            _3038 <= _1473;
        else
            if (_3037)
                _3038 <= _190;
    end
    assign _3029 = 5'b00111;
    assign _3030 = _36 == _3029;
    assign _3031 = _2962 & _3030;
    always @(posedge _366) begin
        if (_364)
            _3032 <= _1473;
        else
            if (_3031)
                _3032 <= _190;
    end
    assign _3023 = 5'b00110;
    assign _3024 = _36 == _3023;
    assign _3025 = _2962 & _3024;
    always @(posedge _366) begin
        if (_364)
            _3026 <= _1473;
        else
            if (_3025)
                _3026 <= _190;
    end
    assign _3017 = 5'b00101;
    assign _3018 = _36 == _3017;
    assign _3019 = _2962 & _3018;
    always @(posedge _366) begin
        if (_364)
            _3020 <= _1473;
        else
            if (_3019)
                _3020 <= _190;
    end
    assign _3011 = 5'b00100;
    assign _3012 = _36 == _3011;
    assign _3013 = _2962 & _3012;
    always @(posedge _366) begin
        if (_364)
            _3014 <= _1473;
        else
            if (_3013)
                _3014 <= _190;
    end
    assign _3005 = 5'b00011;
    assign _3006 = _36 == _3005;
    assign _3007 = _2962 & _3006;
    always @(posedge _366) begin
        if (_364)
            _3008 <= _1473;
        else
            if (_3007)
                _3008 <= _190;
    end
    assign _2999 = 5'b00010;
    assign _3000 = _36 == _2999;
    assign _3001 = _2962 & _3000;
    always @(posedge _366) begin
        if (_364)
            _3002 <= _1473;
        else
            if (_3001)
                _3002 <= _190;
    end
    assign _2993 = 5'b00001;
    assign _2994 = _36 == _2993;
    assign _2995 = _2962 & _2994;
    always @(posedge _366) begin
        if (_364)
            _2996 <= _1473;
        else
            if (_2995)
                _2996 <= _190;
    end
    assign _2987 = 5'b00000;
    assign _2969 = f_rx_rc[4:0];
    assign _2970 = _2968 + _2969;
    assign _2964 = _36 + _2993;
    assign _2965 = _2962 ? _2964 : _36;
    assign _2971 = _187 ? _2970 : _2965;
    always @(posedge _366) begin
        if (_364)
            _2974 <= _2987;
        else
            _2974 <= _2971;
    end
    assign _36 = _2974;
    assign _2988 = _36 == _2987;
    assign _2989 = _2962 & _2988;
    always @(posedge _366) begin
        if (_364)
            _2990 <= _1473;
        else
            if (_2989)
                _2990 <= _190;
    end
    assign _2983 = _2968 + _2993;
    assign _2984 = _2981 ? _2983 : _2968;
    assign _37 = _2984;
    always @(posedge _366) begin
        if (_364)
            _2968 <= _2987;
        else
            _2968 <= _37;
    end
    always @* begin
        case (_2968)
        0:
            _3177 <= _2990;
        1:
            _3177 <= _2996;
        2:
            _3177 <= _3002;
        3:
            _3177 <= _3008;
        4:
            _3177 <= _3014;
        5:
            _3177 <= _3020;
        6:
            _3177 <= _3026;
        7:
            _3177 <= _3032;
        8:
            _3177 <= _3038;
        9:
            _3177 <= _3044;
        10:
            _3177 <= _3050;
        11:
            _3177 <= _3056;
        12:
            _3177 <= _3062;
        13:
            _3177 <= _3068;
        14:
            _3177 <= _3074;
        15:
            _3177 <= _3080;
        16:
            _3177 <= _3086;
        17:
            _3177 <= _3092;
        18:
            _3177 <= _3098;
        19:
            _3177 <= _3104;
        20:
            _3177 <= _3110;
        21:
            _3177 <= _3116;
        22:
            _3177 <= _3122;
        23:
            _3177 <= _3128;
        24:
            _3177 <= _3134;
        25:
            _3177 <= _3140;
        26:
            _3177 <= _3146;
        27:
            _3177 <= _3152;
        28:
            _3177 <= _3158;
        29:
            _3177 <= _3164;
        30:
            _3177 <= _3170;
        default:
            _3177 <= _3176;
        endcase
    end
    assign _38 = _3177;
    assign _8140 = _112 ? _1473 : _38;
    assign _8134 = _59[47:40];
    assign _8133 = _59[39:32];
    assign _8132 = _59[31:24];
    assign _8131 = _59[23:16];
    assign _8130 = _59[15:8];
    assign _3716 = 3'b111;
    assign _3717 = _3184 == _3716;
    assign _3718 = _3181 & _3717;
    assign _3715 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _366) begin
        if (_364)
            _3719 <= _3715;
        else
            if (_3718)
                _3719 <= _57;
    end
    assign _3710 = 3'b110;
    assign _3711 = _3184 == _3710;
    assign _3712 = _3181 & _3711;
    always @(posedge _366) begin
        if (_364)
            _3713 <= _3715;
        else
            if (_3712)
                _3713 <= _57;
    end
    assign _3704 = 3'b101;
    assign _3705 = _3184 == _3704;
    assign _3706 = _3181 & _3705;
    always @(posedge _366) begin
        if (_364)
            _3707 <= _3715;
        else
            if (_3706)
                _3707 <= _57;
    end
    assign _3698 = 3'b100;
    assign _3699 = _3184 == _3698;
    assign _3700 = _3181 & _3699;
    always @(posedge _366) begin
        if (_364)
            _3701 <= _3715;
        else
            if (_3700)
                _3701 <= _57;
    end
    assign _3692 = 3'b011;
    assign _3693 = _3184 == _3692;
    assign _3694 = _3181 & _3693;
    always @(posedge _366) begin
        if (_364)
            _3695 <= _3715;
        else
            if (_3694)
                _3695 <= _57;
    end
    assign _3686 = 3'b010;
    assign _3687 = _3184 == _3686;
    assign _3688 = _3181 & _3687;
    always @(posedge _366) begin
        if (_364)
            _3689 <= _3715;
        else
            if (_3688)
                _3689 <= _57;
    end
    assign _3680 = 3'b001;
    assign _3681 = _3184 == _3680;
    assign _3682 = _3181 & _3681;
    always @(posedge _366) begin
        if (_364)
            _3683 <= _3715;
        else
            if (_3682)
                _3683 <= _57;
    end
    assign _3186 = _3184 + _3680;
    assign _3187 = _3181 ? _3186 : _3184;
    assign _39 = _3187;
    always @(posedge _366) begin
        if (_364)
            _3184 <= _1260;
        else
            _3184 <= _39;
    end
    assign _3675 = _3184 == _1260;
    assign _3676 = _3181 & _3675;
    assign _2884 = { _2876,
                     f_unexp_now };
    assign _2886 = f_amb_now ? _2831 : _2884;
    assign _3655 = _3546 - _3651;
    assign _3195 = 29'b11111111111111111111111111111;
    assign _3194 = 29'b00000000000000000000000000000;
    assign _3197 = 29'b00000000000000000000000000001;
    assign _3198 = ts_hi_m1 + _3197;
    assign _3191 = ts_reg[2:0];
    assign _3193 = _3191 == _3716;
    assign _3199 = _3193 ? _3198 : ts_hi_m1;
    assign _40 = _3199;
    always @(posedge _366) begin
        if (_364)
            ts_hi_m1 <= _3195;
        else
            ts_hi_m1 <= _40;
    end
    assign _3653 = ts_reg[31:3];
    assign _3217 = _3204 + _3680;
    assign _3213 = _3204 == _3716;
    assign _3214 = ~ _3213;
    assign _3211 = _864[0:0];
    assign _3215 = _3211 & _3214;
    assign _3218 = _3215 ? _3217 : _3204;
    assign _3208 = _864[0:0];
    assign _3209 = ~ _3208;
    assign _3206 = f_changed[0:0];
    assign _3205 = f_chg_now[0:0];
    assign _3207 = _3205 & _3206;
    assign _3210 = _3207 & _3209;
    assign _3220 = _3210 ? _3680 : _3218;
    assign _3201 = _373 == _1464;
    assign _3221 = _3201 ? _3220 : _3204;
    assign _41 = _3221;
    always @(posedge _366) begin
        if (_364)
            _3204 <= _1260;
        else
            _3204 <= _41;
    end
    assign _3644 = _864[0:0];
    assign _3646 = _3644 ? _3204 : _1260;
    assign _3238 = _3225 + _3680;
    assign _3234 = _3225 == _3716;
    assign _3235 = ~ _3234;
    assign _3232 = _864[1:1];
    assign _3236 = _3232 & _3235;
    assign _3239 = _3236 ? _3238 : _3225;
    assign _3229 = _864[1:1];
    assign _3230 = ~ _3229;
    assign _3227 = f_changed[1:1];
    assign _3226 = f_chg_now[1:1];
    assign _3228 = _3226 & _3227;
    assign _3231 = _3228 & _3230;
    assign _3241 = _3231 ? _3680 : _3239;
    assign _3222 = _373 == _1464;
    assign _3242 = _3222 ? _3241 : _3225;
    assign _42 = _3242;
    always @(posedge _366) begin
        if (_364)
            _3225 <= _1260;
        else
            _3225 <= _42;
    end
    assign _3641 = _864[1:1];
    assign _3643 = _3641 ? _3225 : _1260;
    assign _3647 = _3603 ? _3646 : _3643;
    assign _3259 = _3246 + _3680;
    assign _3255 = _3246 == _3716;
    assign _3256 = ~ _3255;
    assign _3253 = _864[2:2];
    assign _3257 = _3253 & _3256;
    assign _3260 = _3257 ? _3259 : _3246;
    assign _3250 = _864[2:2];
    assign _3251 = ~ _3250;
    assign _3248 = f_changed[2:2];
    assign _3247 = f_chg_now[2:2];
    assign _3249 = _3247 & _3248;
    assign _3252 = _3249 & _3251;
    assign _3262 = _3252 ? _3680 : _3260;
    assign _3243 = _373 == _1464;
    assign _3263 = _3243 ? _3262 : _3246;
    assign _43 = _3263;
    always @(posedge _366) begin
        if (_364)
            _3246 <= _1260;
        else
            _3246 <= _43;
    end
    assign _3637 = _864[2:2];
    assign _3639 = _3637 ? _3246 : _1260;
    assign _3280 = _3267 + _3680;
    assign _3276 = _3267 == _3716;
    assign _3277 = ~ _3276;
    assign _3274 = _864[3:3];
    assign _3278 = _3274 & _3277;
    assign _3281 = _3278 ? _3280 : _3267;
    assign _3271 = _864[3:3];
    assign _3272 = ~ _3271;
    assign _3269 = f_changed[3:3];
    assign _3268 = f_chg_now[3:3];
    assign _3270 = _3268 & _3269;
    assign _3273 = _3270 & _3272;
    assign _3283 = _3273 ? _3680 : _3281;
    assign _3264 = _373 == _1464;
    assign _3284 = _3264 ? _3283 : _3267;
    assign _44 = _3284;
    always @(posedge _366) begin
        if (_364)
            _3267 <= _1260;
        else
            _3267 <= _44;
    end
    assign _3634 = _864[3:3];
    assign _3636 = _3634 ? _3267 : _1260;
    assign _3640 = _3606 ? _3639 : _3636;
    assign _3648 = _3605 ? _3647 : _3640;
    assign _3301 = _3288 + _3680;
    assign _3297 = _3288 == _3716;
    assign _3298 = ~ _3297;
    assign _3295 = _864[4:4];
    assign _3299 = _3295 & _3298;
    assign _3302 = _3299 ? _3301 : _3288;
    assign _3292 = _864[4:4];
    assign _3293 = ~ _3292;
    assign _3290 = f_changed[4:4];
    assign _3289 = f_chg_now[4:4];
    assign _3291 = _3289 & _3290;
    assign _3294 = _3291 & _3293;
    assign _3304 = _3294 ? _3680 : _3302;
    assign _3285 = _373 == _1464;
    assign _3305 = _3285 ? _3304 : _3288;
    assign _45 = _3305;
    always @(posedge _366) begin
        if (_364)
            _3288 <= _1260;
        else
            _3288 <= _45;
    end
    assign _3629 = _864[4:4];
    assign _3631 = _3629 ? _3288 : _1260;
    assign _3322 = _3309 + _3680;
    assign _3318 = _3309 == _3716;
    assign _3319 = ~ _3318;
    assign _3316 = _864[5:5];
    assign _3320 = _3316 & _3319;
    assign _3323 = _3320 ? _3322 : _3309;
    assign _3313 = _864[5:5];
    assign _3314 = ~ _3313;
    assign _3311 = f_changed[5:5];
    assign _3310 = f_chg_now[5:5];
    assign _3312 = _3310 & _3311;
    assign _3315 = _3312 & _3314;
    assign _3325 = _3315 ? _3680 : _3323;
    assign _3306 = _373 == _1464;
    assign _3326 = _3306 ? _3325 : _3309;
    assign _46 = _3326;
    always @(posedge _366) begin
        if (_364)
            _3309 <= _1260;
        else
            _3309 <= _46;
    end
    assign _3626 = _864[5:5];
    assign _3628 = _3626 ? _3309 : _1260;
    assign _3632 = _3610 ? _3631 : _3628;
    assign _3343 = _3330 + _3680;
    assign _3339 = _3330 == _3716;
    assign _3340 = ~ _3339;
    assign _3337 = _864[6:6];
    assign _3341 = _3337 & _3340;
    assign _3344 = _3341 ? _3343 : _3330;
    assign _3334 = _864[6:6];
    assign _3335 = ~ _3334;
    assign _3332 = f_changed[6:6];
    assign _3331 = f_chg_now[6:6];
    assign _3333 = _3331 & _3332;
    assign _3336 = _3333 & _3335;
    assign _3346 = _3336 ? _3680 : _3344;
    assign _3327 = _373 == _1464;
    assign _3347 = _3327 ? _3346 : _3330;
    assign _47 = _3347;
    always @(posedge _366) begin
        if (_364)
            _3330 <= _1260;
        else
            _3330 <= _47;
    end
    assign _3622 = _864[6:6];
    assign _3624 = _3622 ? _3330 : _1260;
    assign _3364 = _3351 + _3680;
    assign _3360 = _3351 == _3716;
    assign _3361 = ~ _3360;
    assign _3358 = _864[7:7];
    assign _3362 = _3358 & _3361;
    assign _3365 = _3362 ? _3364 : _3351;
    assign _3355 = _864[7:7];
    assign _3356 = ~ _3355;
    assign _3353 = f_changed[7:7];
    assign _3352 = f_chg_now[7:7];
    assign _3354 = _3352 & _3353;
    assign _3357 = _3354 & _3356;
    assign _3367 = _3357 ? _3680 : _3365;
    assign _3348 = _373 == _1464;
    assign _3368 = _3348 ? _3367 : _3351;
    assign _48 = _3368;
    always @(posedge _366) begin
        if (_364)
            _3351 <= _1260;
        else
            _3351 <= _48;
    end
    assign _3619 = _864[7:7];
    assign _3621 = _3619 ? _3351 : _1260;
    assign _3625 = _3613 ? _3624 : _3621;
    assign _3633 = _3612 ? _3632 : _3625;
    assign _3649 = _3609 ? _3648 : _3633;
    assign _3614 = _893[7:7];
    assign _3613 = _893[6:6];
    assign _3615 = _3613 | _3614;
    assign _3611 = _893[5:5];
    assign _3610 = _893[4:4];
    assign _3612 = _3610 | _3611;
    assign _3616 = _3612 | _3615;
    assign _3607 = _893[3:3];
    assign _3606 = _893[2:2];
    assign _3608 = _3606 | _3607;
    assign _3604 = _893[1:1];
    assign _3603 = _893[0:0];
    assign _3605 = _3603 | _3604;
    assign _3609 = _3605 | _3608;
    assign _3617 = _3609 | _3616;
    assign _3650 = _3617 ? _3649 : _1260;
    assign _3387 = _3374 + _3680;
    assign _3383 = _3374 == _3716;
    assign _3384 = ~ _3383;
    assign _3381 = f_changed[0:0];
    assign _3385 = _3381 & _3384;
    assign _3388 = _3385 ? _3387 : _3374;
    assign _3378 = f_changed[0:0];
    assign _3379 = ~ _3378;
    assign _3377 = f_chg_now[0:0];
    assign _3380 = _3377 & _3379;
    assign _3390 = _3380 ? _3680 : _3388;
    assign _3371 = _373 == _1465;
    assign _3376 = _3371 ? _1260 : _3374;
    assign _3369 = _373 == _1464;
    assign _3391 = _3369 ? _3390 : _3376;
    assign _49 = _3391;
    always @(posedge _366) begin
        if (_364)
            _3374 <= _1260;
        else
            _3374 <= _49;
    end
    assign _3592 = f_watch[0:0];
    assign _3591 = f_changed[0:0];
    assign _3593 = _3591 & _3592;
    assign _3595 = _3593 ? _3374 : _1260;
    assign _3409 = _3396 + _3680;
    assign _3405 = _3396 == _3716;
    assign _3406 = ~ _3405;
    assign _3403 = f_changed[1:1];
    assign _3407 = _3403 & _3406;
    assign _3410 = _3407 ? _3409 : _3396;
    assign _3400 = f_changed[1:1];
    assign _3401 = ~ _3400;
    assign _3399 = f_chg_now[1:1];
    assign _3402 = _3399 & _3401;
    assign _3412 = _3402 ? _3680 : _3410;
    assign _3393 = _373 == _1465;
    assign _3398 = _3393 ? _1260 : _3396;
    assign _3392 = _373 == _1464;
    assign _3413 = _3392 ? _3412 : _3398;
    assign _50 = _3413;
    always @(posedge _366) begin
        if (_364)
            _3396 <= _1260;
        else
            _3396 <= _50;
    end
    assign _3587 = f_watch[1:1];
    assign _3586 = f_changed[1:1];
    assign _3588 = _3586 & _3587;
    assign _3590 = _3588 ? _3396 : _1260;
    assign _3596 = _3590 < _3595;
    assign _3597 = _3596 ? _3595 : _3590;
    assign _3431 = _3418 + _3680;
    assign _3427 = _3418 == _3716;
    assign _3428 = ~ _3427;
    assign _3425 = f_changed[2:2];
    assign _3429 = _3425 & _3428;
    assign _3432 = _3429 ? _3431 : _3418;
    assign _3422 = f_changed[2:2];
    assign _3423 = ~ _3422;
    assign _3421 = f_chg_now[2:2];
    assign _3424 = _3421 & _3423;
    assign _3434 = _3424 ? _3680 : _3432;
    assign _3415 = _373 == _1465;
    assign _3420 = _3415 ? _1260 : _3418;
    assign _3414 = _373 == _1464;
    assign _3435 = _3414 ? _3434 : _3420;
    assign _51 = _3435;
    always @(posedge _366) begin
        if (_364)
            _3418 <= _1260;
        else
            _3418 <= _51;
    end
    assign _3580 = f_watch[2:2];
    assign _3579 = f_changed[2:2];
    assign _3581 = _3579 & _3580;
    assign _3583 = _3581 ? _3418 : _1260;
    assign _3453 = _3440 + _3680;
    assign _3449 = _3440 == _3716;
    assign _3450 = ~ _3449;
    assign _3447 = f_changed[3:3];
    assign _3451 = _3447 & _3450;
    assign _3454 = _3451 ? _3453 : _3440;
    assign _3444 = f_changed[3:3];
    assign _3445 = ~ _3444;
    assign _3443 = f_chg_now[3:3];
    assign _3446 = _3443 & _3445;
    assign _3456 = _3446 ? _3680 : _3454;
    assign _3437 = _373 == _1465;
    assign _3442 = _3437 ? _1260 : _3440;
    assign _3436 = _373 == _1464;
    assign _3457 = _3436 ? _3456 : _3442;
    assign _52 = _3457;
    always @(posedge _366) begin
        if (_364)
            _3440 <= _1260;
        else
            _3440 <= _52;
    end
    assign _3575 = f_watch[3:3];
    assign _3574 = f_changed[3:3];
    assign _3576 = _3574 & _3575;
    assign _3578 = _3576 ? _3440 : _1260;
    assign _3584 = _3578 < _3583;
    assign _3585 = _3584 ? _3583 : _3578;
    assign _3598 = _3585 < _3597;
    assign _3599 = _3598 ? _3597 : _3585;
    assign _3475 = _3462 + _3680;
    assign _3471 = _3462 == _3716;
    assign _3472 = ~ _3471;
    assign _3469 = f_changed[4:4];
    assign _3473 = _3469 & _3472;
    assign _3476 = _3473 ? _3475 : _3462;
    assign _3466 = f_changed[4:4];
    assign _3467 = ~ _3466;
    assign _3465 = f_chg_now[4:4];
    assign _3468 = _3465 & _3467;
    assign _3478 = _3468 ? _3680 : _3476;
    assign _3459 = _373 == _1465;
    assign _3464 = _3459 ? _1260 : _3462;
    assign _3458 = _373 == _1464;
    assign _3479 = _3458 ? _3478 : _3464;
    assign _53 = _3479;
    always @(posedge _366) begin
        if (_364)
            _3462 <= _1260;
        else
            _3462 <= _53;
    end
    assign _3566 = f_watch[4:4];
    assign _3565 = f_changed[4:4];
    assign _3567 = _3565 & _3566;
    assign _3569 = _3567 ? _3462 : _1260;
    assign _3497 = _3484 + _3680;
    assign _3493 = _3484 == _3716;
    assign _3494 = ~ _3493;
    assign _3491 = f_changed[5:5];
    assign _3495 = _3491 & _3494;
    assign _3498 = _3495 ? _3497 : _3484;
    assign _3488 = f_changed[5:5];
    assign _3489 = ~ _3488;
    assign _3487 = f_chg_now[5:5];
    assign _3490 = _3487 & _3489;
    assign _3500 = _3490 ? _3680 : _3498;
    assign _3481 = _373 == _1465;
    assign _3486 = _3481 ? _1260 : _3484;
    assign _3480 = _373 == _1464;
    assign _3501 = _3480 ? _3500 : _3486;
    assign _54 = _3501;
    always @(posedge _366) begin
        if (_364)
            _3484 <= _1260;
        else
            _3484 <= _54;
    end
    assign _3561 = f_watch[5:5];
    assign _3560 = f_changed[5:5];
    assign _3562 = _3560 & _3561;
    assign _3564 = _3562 ? _3484 : _1260;
    assign _3570 = _3564 < _3569;
    assign _3571 = _3570 ? _3569 : _3564;
    assign _3519 = _3506 + _3680;
    assign _3515 = _3506 == _3716;
    assign _3516 = ~ _3515;
    assign _3513 = f_changed[6:6];
    assign _3517 = _3513 & _3516;
    assign _3520 = _3517 ? _3519 : _3506;
    assign _3510 = f_changed[6:6];
    assign _3511 = ~ _3510;
    assign _3509 = f_chg_now[6:6];
    assign _3512 = _3509 & _3511;
    assign _3522 = _3512 ? _3680 : _3520;
    assign _3503 = _373 == _1465;
    assign _3508 = _3503 ? _1260 : _3506;
    assign _3502 = _373 == _1464;
    assign _3523 = _3502 ? _3522 : _3508;
    assign _55 = _3523;
    always @(posedge _366) begin
        if (_364)
            _3506 <= _1260;
        else
            _3506 <= _55;
    end
    assign _3554 = f_watch[6:6];
    assign _3553 = f_changed[6:6];
    assign _3555 = _3553 & _3554;
    assign _3557 = _3555 ? _3506 : _1260;
    assign _3541 = _3528 + _3680;
    assign _3537 = _3528 == _3716;
    assign _3538 = ~ _3537;
    assign _3535 = f_changed[7:7];
    assign _3539 = _3535 & _3538;
    assign _3542 = _3539 ? _3541 : _3528;
    assign _3532 = f_changed[7:7];
    assign _3533 = ~ _3532;
    assign _3531 = f_chg_now[7:7];
    assign _3534 = _3531 & _3533;
    assign _3544 = _3534 ? _3680 : _3542;
    assign _3525 = _373 == _1465;
    assign _3530 = _3525 ? _1260 : _3528;
    assign _3524 = _373 == _1464;
    assign _3545 = _3524 ? _3544 : _3530;
    assign _56 = _3545;
    always @(posedge _366) begin
        if (_364)
            _3528 <= _1260;
        else
            _3528 <= _56;
    end
    assign _3549 = f_watch[7:7];
    assign _3548 = f_changed[7:7];
    assign _3550 = _3548 & _3549;
    assign _3552 = _3550 ? _3528 : _1260;
    assign _3558 = _3552 < _3557;
    assign _3559 = _3558 ? _3557 : _3552;
    assign _3572 = _3559 < _3571;
    assign _3573 = _3572 ? _3571 : _3559;
    assign _3600 = _3573 < _3599;
    assign _3601 = _3600 ? _3599 : _3573;
    assign _3602 = f_unexp_now ? _3601 : _1260;
    assign _3651 = f_amb_now ? _3650 : _3602;
    assign _3546 = ts_reg[2:0];
    assign _3652 = _3546 < _3651;
    assign _3654 = _3652 ? ts_hi_m1 : _3653;
    assign _3656 = { _3654,
                     _3655 };
    assign _3657 = { _3656,
                     _1393,
                     _2886,
                     _396 };
    always @(posedge _366) begin
        if (_364)
            _3660 <= _3715;
        else
            _3660 <= _3657;
    end
    assign _57 = _3660;
    always @(posedge _366) begin
        if (_364)
            _3677 <= _3715;
        else
            if (_3676)
                _3677 <= _57;
    end
    assign _3670 = _3668 + _3680;
    assign _3671 = _3665 ? _3670 : _3668;
    assign _58 = _3671;
    always @(posedge _366) begin
        if (_364)
            _3668 <= _1260;
        else
            _3668 <= _58;
    end
    always @* begin
        case (_3668)
        0:
            _3720 <= _3677;
        1:
            _3720 <= _3683;
        2:
            _3720 <= _3689;
        3:
            _3720 <= _3695;
        4:
            _3720 <= _3701;
        5:
            _3720 <= _3707;
        6:
            _3720 <= _3713;
        default:
            _3720 <= _3719;
        endcase
    end
    assign _59 = _3720;
    assign _8129 = _59[7:0];
    assign _8128 = _1521[2:0];
    always @* begin
        case (_8128)
        0:
            _8135 <= _8129;
        1:
            _8135 <= _8130;
        2:
            _8135 <= _8131;
        3:
            _8135 <= _8132;
        4:
            _8135 <= _8133;
        default:
            _8135 <= _8134;
        endcase
    end
    assign _8137 = _111 ? _1473 : _8135;
    assign _8126 = _62[31:24];
    assign _8125 = _62[23:16];
    assign _8124 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3721 = ~ f_sweeping;
    assign _3722 = _1501 & _3721;
    assign _3724 = _3722 ? _61 : _1440;
    assign _62 = _3724;
    assign _8123 = _62[7:0];
    assign _8122 = _1521[1:0];
    always @* begin
        case (_8122)
        0:
            _8127 <= _8123;
        1:
            _8127 <= _8124;
        2:
            _8127 <= _8125;
        default:
            _8127 <= _8126;
        endcase
    end
    assign _8117 = { _1260,
                     _5649 };
    assign _8115 = _63[15:8];
    assign _63 = _3727;
    assign _8114 = _63[7:0];
    assign _64 = _736;
    assign _8112 = _65[23:20];
    assign _8113 = { _2391,
                     _8112 };
    assign _8110 = _65[19:12];
    assign _8108 = _65[11:8];
    assign _8109 = { _2391,
                     _8108 };
    assign _3728 = { _1923,
                     _2275 };
    assign _65 = _3728;
    assign _8106 = _65[7:0];
    assign _8105 = _72[39:32];
    assign _8104 = _72[31:24];
    assign _8103 = _72[23:16];
    assign _8102 = _72[15:8];
    assign _3764 = _3758 + _2644;
    assign _3760 = _3758 == _1471;
    assign _3761 = ~ _3760;
    assign _3752 = ~ g_rx_push_0;
    assign _3749 = _2251 == _1260;
    assign _3750 = ~ _3749;
    assign _3746 = _1956 | _776;
    assign _3743 = ~ _2214;
    assign _3744 = _3742 & _3743;
    assign _3745 = _3744 & _1960;
    assign _3747 = _3745 & _3746;
    assign _3751 = _3747 & _3750;
    assign _3753 = _3751 & _3752;
    assign _3739 = _3734 & _3738;
    assign _3754 = _3739 | _3753;
    assign _3755 = _3754 | _104;
    assign _3762 = _3755 & _3761;
    assign _3765 = _3762 ? _3764 : _3758;
    assign _3767 = _3731 ? _1473 : _3765;
    assign _66 = _3767;
    always @(posedge _366) begin
        if (_364)
            _3758 <= _1473;
        else
            _3758 <= _66;
    end
    assign _3806 = _3800 + _2644;
    assign _3802 = _3800 == _1471;
    assign _3803 = ~ _3802;
    assign _3794 = ~ g_rx_push;
    assign _3791 = _1880 == _1260;
    assign _3792 = ~ _3791;
    assign _3788 = _1582 | _790;
    assign _3785 = ~ _1843;
    assign _3786 = _3784 & _3785;
    assign _3787 = _3786 & _1586;
    assign _3789 = _3787 & _3788;
    assign _3793 = _3789 & _3792;
    assign _3795 = _3793 & _3794;
    assign _3738 = _3735 ? _3737 : _750;
    assign _3780 = _3777 & _3738;
    assign _3781 = _3779 | _3780;
    assign _3796 = _3781 | _3795;
    assign _3797 = _3796 | _103;
    assign _3804 = _3797 & _3803;
    assign _3807 = _3804 ? _3806 : _3800;
    assign _3809 = _3731 ? _1473 : _3807;
    assign _67 = _3809;
    always @(posedge _366) begin
        if (_364)
            _3800 <= _1473;
        else
            _3800 <= _67;
    end
    assign _3854 = _3848 + _2644;
    assign _3850 = _3848 == _1471;
    assign _3851 = ~ _3850;
    assign _3844 = _3841 & _750;
    assign _3845 = _3843 | _3844;
    assign _3852 = _3845 & _3851;
    assign _3855 = _3852 ? _3854 : _3848;
    assign _3857 = _3731 ? _1473 : _3855;
    assign _68 = _3857;
    always @(posedge _366) begin
        if (_364)
            _3848 <= _1473;
        else
            _3848 <= _68;
    end
    assign _3867 = _3861 + _2644;
    assign _3863 = _3861 == _1471;
    assign _3864 = ~ _3863;
    assign _3865 = _3858 & _3864;
    assign _3868 = _3865 ? _3867 : _3861;
    assign _3870 = _3731 ? _1473 : _3868;
    assign _69 = _3870;
    always @(posedge _366) begin
        if (_364)
            _3861 <= _1473;
        else
            _3861 <= _69;
    end
    assign _3899 = _3893 + _2644;
    assign _3895 = _3893 == _1471;
    assign _3896 = ~ _3895;
    assign _3897 = _3890 & _3896;
    assign _3900 = _3897 ? _3899 : _3893;
    assign _3884 = _1451[5:5];
    assign _3883 = _3881 == _2391;
    assign _3885 = _3883 ? _3884 : _1252;
    assign _3886 = _3879 ? _3885 : _1252;
    assign _70 = _3886;
    always @(posedge _366) begin
        if (_364)
            _3731 <= _1252;
        else
            _3731 <= _70;
    end
    assign _3902 = _3731 ? _1473 : _3900;
    assign _71 = _3902;
    always @(posedge _366) begin
        if (_364)
            _3893 <= _1473;
        else
            _3893 <= _71;
    end
    assign _3903 = { _3893,
                     _3861,
                     _3848,
                     _3800,
                     _3758 };
    assign _72 = _3903;
    assign _8101 = _72[7:0];
    assign _8100 = _1521[3:0];
    always @* begin
        case (_8100)
        0:
            _8119 <= _8101;
        1:
            _8119 <= _8102;
        2:
            _8119 <= _8103;
        3:
            _8119 <= _8104;
        4:
            _8119 <= _8105;
        5:
            _8119 <= _8106;
        6:
            _8119 <= _8109;
        7:
            _8119 <= _8110;
        8:
            _8119 <= _8113;
        9:
            _8119 <= _64;
        10:
            _8119 <= _8114;
        11:
            _8119 <= _8115;
        12:
            _8119 <= _8117;
        default:
            _8119 <= _1473;
        endcase
    end
    assign _8097 = { _2987,
                     _796 };
    assign _73 = _1563;
    assign _8095 = { gnd,
                     _73 };
    assign _8094 = { _1260,
                     _2917 };
    assign _8091 = _2905[4:0];
    assign _8089 = _2905[5:5];
    assign _8092 = { _8089,
                     _2831,
                     _8091 };
    assign _8088 = 8'b01000000;
    assign _8087 = 8'b00100000;
    assign _8086 = 8'b00100100;
    assign _8085 = 8'b00000010;
    assign _3957 = 1'b1;
    assign _3919 = f_act_en & _3918;
    assign _3953 = _3919 & _3952;
    assign _3958 = _3953 ? _3957 : _3956;
    assign _3960 = _3906 ? _1252 : _3958;
    assign _74 = _3960;
    always @(posedge _366) begin
        if (_364)
            _3956 <= _1252;
        else
            _3956 <= _74;
    end
    assign _75 = _3956;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _8084 = { _77,
                     _76,
                     _75,
                     _2987 };
    assign _3969 = _1521[3:0];
    assign _3971 = _3969 == _2381;
    assign _3972 = _3971 ? _1451 : _2674;
    assign _3973 = _3968 ? _3972 : _2674;
    assign _78 = _3973;
    always @(posedge _366) begin
        if (_364)
            _2674 <= _1473;
        else
            _2674 <= _78;
    end
    assign _3974 = _1521[3:0];
    assign _3976 = _3974 == _2386;
    assign _3977 = _3976 ? _1451 : _2677;
    assign _3978 = _3968 ? _3977 : _2677;
    assign _79 = _3978;
    always @(posedge _366) begin
        if (_364)
            _2677 <= _1473;
        else
            _2677 <= _79;
    end
    assign _3979 = _1521[3:0];
    assign _3981 = _3979 == _2391;
    assign _3982 = _3981 ? _1451 : _2680;
    assign _3983 = _3968 ? _3982 : _2680;
    assign _80 = _3983;
    always @(posedge _366) begin
        if (_364)
            _2680 <= _1473;
        else
            _2680 <= _80;
    end
    assign _8082 = _1521[3:0];
    always @* begin
        case (_8082)
        0:
            _8098 <= _2680;
        1:
            _8098 <= _2677;
        2:
            _8098 <= _2674;
        3:
            _8098 <= _8084;
        4:
            _8098 <= _8085;
        5:
            _8098 <= _8086;
        6:
            _8098 <= _8087;
        7:
            _8098 <= _8088;
        8:
            _8098 <= _7749;
        9:
            _8098 <= _7757;
        10:
            _8098 <= _7765;
        11:
            _8098 <= _7773;
        12:
            _8098 <= _8092;
        13:
            _8098 <= _8094;
        14:
            _8098 <= _8095;
        default:
            _8098 <= _8097;
        endcase
    end
    assign _8080 = _83[15:8];
    assign _4035 = _4033 ? _3680 : _4006;
    assign _4005 = f_lane0_out ? _3698 : _3686;
    assign _4006 = _3999 ? _4005 : _4002;
    assign _4036 = _2154 ? _4035 : _4006;
    assign _4038 = _3985 ? _1260 : _4036;
    assign _4040 = _3742 ? _1260 : _4038;
    assign _81 = _4040;
    always @(posedge _366) begin
        if (_364)
            _4002 <= _1260;
        else
            _4002 <= _81;
    end
    assign _4099 = { _776,
                     _779,
                     _782,
                     _785,
                     gnd,
                     _4002 };
    assign _4092 = _4090 ? _3680 : _4063;
    assign _4062 = f_lane1_out ? _3698 : _3686;
    assign _4063 = _4056 ? _4062 : _4059;
    assign _4093 = _1783 ? _4092 : _4063;
    assign _4095 = _4042 ? _1260 : _4093;
    assign _4097 = _3784 ? _1260 : _4095;
    assign _82 = _4097;
    always @(posedge _366) begin
        if (_364)
            _4059 <= _1260;
        else
            _4059 <= _82;
    end
    assign _4098 = { _790,
                     _793,
                     _803,
                     _810,
                     gnd,
                     _4059 };
    assign _4100 = { _4098,
                     _4099 };
    assign _83 = _4100;
    assign _8079 = _83[7:0];
    assign _8078 = _4106[23:16];
    assign _8077 = _4106[15:8];
    assign _4105 = 24'b000000000000000000000000;
    assign _4117 = _86[31:8];
    assign _4113 = _1521[3:0];
    assign _4115 = _4113 == _2351;
    assign _4111 = _1435 == _1260;
    assign _4109 = _1427 & _1432;
    assign _4112 = _4109 & _4111;
    assign _4116 = _4112 & _4115;
    assign _4118 = _4116 ? _4117 : _4106;
    assign _4119 = _4108 ? _4118 : _4106;
    assign _4120 = _4103 ? _4119 : _4106;
    assign _84 = _4120;
    always @(posedge _366) begin
        if (_364)
            _4106 <= _4105;
        else
            _4106 <= _84;
    end
    assign _8076 = _4106[7:0];
    assign _4121 = 32'b00000000000000000000000000000001;
    assign _4122 = ts_reg + _4121;
    assign _85 = _4122;
    always @(posedge _366) begin
        if (_364)
            ts_reg <= _1440;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _8075 = _86[7:0];
    assign _87 = _1393;
    assign _8074 = { _2831,
                     _87 };
    assign _4195 = _4191 ? _4183 : _4194;
    assign _4197 = _3906 ? _1260 : _4195;
    assign _88 = _4197;
    always @(posedge _366) begin
        if (_364)
            _4194 <= _1260;
        else
            _4194 <= _88;
    end
    assign _89 = _4194;
    assign _4190 = ~ _4189;
    assign _4180 = _4128 ? _3680 : _3686;
    assign _4177 = _4152 ? _3692 : _3698;
    assign _4181 = _4144 ? _4180 : _4177;
    assign _4173 = _4161 ? _3704 : _3710;
    assign _4174 = _4166 ? _4173 : _3716;
    assign _4182 = _4157 ? _4181 : _4174;
    assign _4165 = _4164 & _3735;
    assign _4158 = _1906 | _1499;
    assign _4159 = _4158 | _4136;
    assign _4160 = _4159 | _1553;
    assign _4161 = f_sweeping & _4160;
    assign _4166 = _4161 | _4165;
    assign _4167 = _4166 | _1569;
    assign _4153 = f_image_valid & _2507;
    assign _4154 = ~ _4153;
    assign _4155 = _2492 & _4154;
    assign _4150 = _4147[1:1];
    assign _4151 = _4150 & _2434;
    assign _4205 = _1521[5:5];
    assign _4207 = _4205 == _1252;
    assign _4209 = _4207 ? _1464 : _2831;
    assign _4202 = _1521[5:5];
    assign _4204 = _4202 == _3957;
    assign _4211 = _4204 ? _1465 : _4209;
    assign _4212 = _4200 ? _4211 : _2831;
    assign _90 = _4212;
    always @(posedge _366) begin
        if (_364)
            _4147 <= _2831;
        else
            _4147 <= _90;
    end
    assign _4148 = _4147[0:0];
    assign _4149 = _4148 & _2408;
    assign _4152 = _4149 | _4151;
    assign _4156 = _4152 | _4155;
    assign _91 = _1389;
    always @(posedge _366) begin
        if (_364)
            _1457 <= _1252;
        else
            _1457 <= _91;
    end
    assign _4141 = _1389 | _1457;
    assign _4140 = _1499 & _1501;
    assign _4142 = _4140 & _4141;
    assign _4138 = ~ _1501;
    assign _4135 = _1435 == _3686;
    assign _4130 = _1419 == _1260;
    assign _4131 = _4103 & _4130;
    assign _4132 = _4131 & _1427;
    assign _4133 = _4132 & _1432;
    assign _4136 = _4133 & _4135;
    assign _1523 = 2'b11;
    assign _1522 = _1521[1:0];
    assign _1524 = _1522 == _1523;
    assign _4215 = _1524 ? _3957 : _1252;
    assign _1437 = _1435 == _3686;
    assign _1438 = _1434 & _1437;
    assign _4216 = _1438 ? _4215 : _1252;
    assign _92 = _4216;
    always @(posedge _366) begin
        if (_364)
            _1499 <= _1252;
        else
            _1499 <= _92;
    end
    assign _4137 = _1499 | _4136;
    assign _4139 = _4137 & _4138;
    assign _4143 = _4139 | _4142;
    assign _4127 = ~ _1501;
    assign _4126 = _1906 | _4125;
    assign _4128 = _4126 & _4127;
    assign _4144 = _4128 | _4143;
    assign _4157 = _4144 | _4156;
    assign _4168 = _4157 | _4167;
    assign _4183 = _4168 ? _4182 : _1260;
    assign _4185 = _4183 == _1260;
    assign _4186 = ~ _4185;
    assign _4191 = _4186 & _4190;
    assign _4223 = _4191 ? _3957 : _4189;
    assign _4219 = _1451[3:3];
    assign _4218 = _3881 == _2391;
    assign _4220 = _4218 ? _4219 : _1252;
    assign _4221 = _3879 ? _4220 : _1252;
    assign _93 = _4221;
    always @(posedge _366) begin
        if (_364)
            _3906 <= _1252;
        else
            _3906 <= _93;
    end
    assign _4225 = _3906 ? _1252 : _4223;
    assign _94 = _4225;
    always @(posedge _366) begin
        if (_364)
            _4189 <= _1252;
        else
            _4189 <= _94;
    end
    assign _95 = _4189;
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
    assign _3888 = _1394 == _1397;
    assign _3889 = ~ _3888;
    assign _4226 = ~ _1389;
    assign _4227 = _1386 & _4226;
    assign _98 = _4227;
    always @(posedge _366) begin
        if (_364)
            _1389 <= _1252;
        else
            _1389 <= _98;
    end
    assign _1385 = _1384[2:2];
    assign _1386 = _1381 & _1385;
    assign _3887 = _1386 & _1389;
    assign _3890 = _3887 & _3889;
    assign _4229 = _3890 ? _3957 : _2895;
    assign _4231 = _2508 ? _1252 : _4229;
    assign _99 = _4231;
    always @(posedge _366) begin
        if (_364)
            _2895 <= _1252;
        else
            _2895 <= _99;
    end
    assign _100 = _2895;
    assign _3858 = _186 & _3179;
    assign _4236 = _3858 ? _3957 : _4234;
    assign _4238 = _2508 ? _1252 : _4236;
    assign _101 = _4238;
    always @(posedge _366) begin
        if (_364)
            _4234 <= _1252;
        else
            _4234 <= _101;
    end
    assign _102 = _4234;
    assign _4239 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4239;
    assign _103 = f_pkt_drop1;
    assign _4241 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4241;
    assign _104 = f_pkt_drop0;
    assign _4248 = _104 | _103;
    assign _4246 = _308 & _3737;
    assign _3842 = ~ _3841;
    assign _3835 = f_eng_wait & f_eng_push;
    assign _3843 = _3835 & _3842;
    assign _3778 = ~ _3777;
    assign _3774 = _3770 & _3773;
    assign _3779 = _3774 & _3778;
    assign _4243 = _3779 | _3843;
    assign _105 = _4243;
    assign _4244 = f_rx_push & _750;
    assign _4245 = _4244 | _105;
    assign _4247 = _4245 | _4246;
    assign _4249 = _4247 | _4248;
    assign _4251 = _4249 ? _3957 : _2892;
    assign _4253 = _2508 ? _1252 : _4251;
    assign _106 = _4253;
    always @(posedge _366) begin
        if (_364)
            _2892 <= _1252;
        else
            _2892 <= _106;
    end
    assign _107 = _2892;
    assign _8072 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4255 = _3881 == _2371;
    assign _4256 = _4255 ? _1451 : _2671;
    assign _4257 = _3879 ? _4256 : _2671;
    assign _108 = _4257;
    always @(posedge _366) begin
        if (_364)
            _2671 <= _1473;
        else
            _2671 <= _108;
    end
    assign _8071 = { _2831,
                     _2504 };
    assign _8069 = { _2831,
                     _2499 };
    assign _109 = f_in_fetch;
    assign _110 = _3737;
    assign _111 = _2924;
    assign _8066 = ~ _111;
    assign _112 = _2979;
    assign _8065 = ~ _112;
    assign _2856 = _480[60:60];
    assign _2857 = f_in_eval & _2856;
    assign _113 = _2857;
    assign _4266 = _480[61:61];
    assign _4267 = f_entry_now & _4266;
    assign _4269 = _4267 ? _3957 : _2930;
    assign _4260 = _1451[2:2];
    assign _4259 = _3881 == _2391;
    assign _4261 = _4259 ? _4260 : _1252;
    assign _4262 = _3879 ? _4261 : _1252;
    assign _114 = _4262;
    always @(posedge _366) begin
        if (_364)
            _4265 <= _1252;
        else
            _4265 <= _114;
    end
    assign _4271 = _4265 ? _1252 : _4269;
    assign _4273 = _2508 ? _1252 : _4271;
    assign _115 = _4273;
    always @(posedge _366) begin
        if (_364)
            _2930 <= _1252;
        else
            _2930 <= _115;
    end
    assign _4290 = _117 + _2386;
    assign _4288 = _117 - _2386;
    assign _4291 = _3181 ? _4290 : _4288;
    assign _3664 = ~ _2924;
    assign _4279 = _1521[2:0];
    assign _4281 = _4279 == _3704;
    assign _4277 = _1435 == _3692;
    assign _4278 = _4275 & _4277;
    assign _4282 = _4278 & _4281;
    assign _4285 = _4282 ? _3957 : _1252;
    assign _116 = _4285;
    always @(posedge _366) begin
        if (_364)
            _3663 <= _1252;
        else
            _3663 <= _116;
    end
    assign _3665 = _3663 & _3664;
    assign _3179 = _117 == _2351;
    assign _3180 = ~ _3179;
    assign _3181 = _186 & _3180;
    assign _4286 = _3181 ^ _3665;
    assign _4292 = _4286 ? _4291 : _117;
    always @(posedge _366) begin
        if (_364)
            _4295 <= _2391;
        else
            _4295 <= _4292;
    end
    assign _117 = _4295;
    assign _2924 = _117 == _2391;
    assign _2925 = ~ _2924;
    assign _4299 = _1451[4:0];
    assign _4296 = _1521[3:0];
    assign _4298 = _4296 == _2326;
    assign _4300 = _4298 ? _4299 : _2917;
    assign _4301 = _3968 ? _4300 : _2917;
    assign _118 = _4301;
    always @(posedge _366) begin
        if (_364)
            _2917 <= _2987;
        else
            _2917 <= _118;
    end
    assign _2918 = { gnd,
                     _2917 };
    assign _2919 = _2918 < _309;
    assign _2920 = ~ _2919;
    assign _2914 = _2905[5:5];
    assign _2921 = _2914 & _2920;
    assign _2904 = 6'b000000;
    assign _4306 = _1451[4:0];
    assign _4305 = _1451[7:7];
    assign _4307 = { _4305,
                     _4306 };
    assign _4302 = _1521[3:0];
    assign _4304 = _4302 == _2331;
    assign _4308 = _4304 ? _4307 : _2905;
    assign _4309 = _3968 ? _4308 : _2905;
    assign _119 = _4309;
    always @(posedge _366) begin
        if (_364)
            _2905 <= _2904;
        else
            _2905 <= _119;
    end
    assign _2906 = _2905[4:0];
    assign _2908 = _2906 == _2987;
    assign _2910 = _2908 ? _2993 : _2906;
    assign _2911 = { gnd,
                     _2910 };
    assign _2912 = f_rx_rc < _2911;
    assign _2913 = ~ _2912;
    assign _2922 = _2913 | _2921;
    assign _2926 = _2922 | _2925;
    assign _2927 = _2926 | _2861;
    assign _2931 = _2927 | _2930;
    assign _120 = _2931;
    assign _4314 = f_policy == _1523;
    assign _4316 = _4314 ? _3957 : _2861;
    assign _4312 = f_policy == _2831;
    assign _4318 = _4312 ? _3957 : _4316;
    assign _4319 = f_viol_now ? _4318 : _2861;
    assign _4320 = _1381 ? _2861 : _4319;
    assign _4310 = _373 == _1465;
    assign _4321 = _4310 ? _4320 : _2861;
    assign _4323 = _2508 ? _1252 : _4321;
    assign _121 = _4323;
    always @(posedge _366) begin
        if (_364)
            _2861 <= _1252;
        else
            _2861 <= _121;
    end
    assign _122 = _2861;
    assign _7998 = f_entry_now ? _1465 : _373;
    assign _7994 = _4339 ? _1464 : _373;
    assign _7985 = f_policy == _1523;
    assign _7987 = _7985 ? _2831 : _373;
    assign _7984 = f_policy == _1465;
    assign _7989 = _7984 ? _1464 : _7987;
    assign _7983 = f_policy == _2831;
    assign _7991 = _7983 ? _2831 : _7989;
    assign _7992 = f_viol_now ? _7991 : _373;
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
    assign _7723 = f_beat + _3680;
    assign _4340 = _4339 ? _4337 : _1393;
    assign _4327 = _2508 ? _2504 : _4326;
    assign _123 = _4327;
    always @(posedge _366) begin
        if (_364)
            _4326 <= _2904;
        else
            _4326 <= _123;
    end
    assign _4330 = f_policy == _1465;
    assign _4331 = _4330 ? _4326 : _1393;
    assign _4332 = f_viol_now ? _4331 : _1393;
    assign _4341 = _1381 ? _4340 : _4332;
    assign _4328 = _373 == _1465;
    assign _4342 = _4328 ? _4341 : _1393;
    assign _4343 = _2508 ? _2499 : _4342;
    assign _124 = _4343;
    always @(posedge _366) begin
        if (_364)
            _1393 <= _2904;
        else
            _1393 <= _124;
    end
    assign _4336 = _887[110:105];
    assign _4335 = _881[110:105];
    assign _4334 = _875[110:105];
    assign _4333 = _389[110:105];
    always @* begin
        case (f_winner)
        0:
            _4337 <= _4333;
        1:
            _4337 <= _4334;
        2:
            _4337 <= _4335;
        default:
            _4337 <= _4336;
        endcase
    end
    assign _4338 = _4337 == _1393;
    assign _4339 = ~ _4338;
    assign _7719 = _4339 ? _1260 : f_beat;
    assign _7714 = f_policy == _1465;
    assign _7716 = _7714 ? _1260 : f_beat;
    assign _2879 = f_changed_all & f_watch;
    assign _2881 = _2879 == _1473;
    assign _2882 = ~ _2881;
    assign _2877 = ~ _1381;
    assign _2878 = f_in_eval & _2877;
    assign f_unexp_now = _2878 & _2882;
    assign _4347 = ~ f_amb_now;
    assign _4348 = _2876 & _4347;
    assign _4350 = _4348 ? _3957 : _4346;
    assign _4351 = _1381 ? _4346 : _4350;
    assign _4346 = f_act_en ? _1252 : _2874;
    assign _4344 = _373 == _1465;
    assign _4352 = _4344 ? _4351 : _4346;
    assign _125 = _4352;
    always @(posedge _366) begin
        if (_364)
            _2874 <= _1252;
        else
            _2874 <= _125;
    end
    assign _2875 = ~ _2874;
    assign _7708 = { _1267,
                     _7613 };
    assign _7704 = 16'b0000000000000001;
    assign _7705 = f_clk0 + _7704;
    assign _7701 = f_clk0 == _1249;
    assign _7702 = ~ _7701;
    assign _7703 = f_tick & _7702;
    assign _7706 = _7703 ? _7705 : f_clk0;
    assign _7599 = _480[26:24];
    assign _7597 = _887[93:91];
    assign _7596 = _881[93:91];
    assign _7595 = _875[93:91];
    assign _7594 = _389[93:91];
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
    assign _4357 = f_changed & f_chg_now;
    assign _4358 = _864 | _4357;
    assign _4354 = _373 == _1465;
    assign _4356 = _4354 ? _1473 : _864;
    assign _4353 = _373 == _1464;
    assign _4359 = _4353 ? _4358 : _4356;
    assign _4361 = _2508 ? _1473 : _4359;
    assign _126 = _4361;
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
    assign _4366 = _845[10:10];
    assign _4365 = _845[12:12];
    assign _4367 = _4365 ^ _4366;
    assign _4364 = _845[13:13];
    assign _4368 = _4364 ^ _4367;
    assign _4363 = _845[15:15];
    assign _4369 = _4363 ^ _4368;
    assign _4362 = _845[14:0];
    assign _4370 = { _4362,
                     _4369 };
    assign _127 = _4370;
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
    assign _4371 = _1384[1:0];
    assign _4372 = _2508 ? _4371 : _816;
    assign _128 = _4372;
    always @(posedge _366) begin
        if (_364)
            _816 <= _2831;
        else
            _816 <= _128;
    end
    assign _818 = _816 == _1465;
    assign _1002 = ~ _818;
    assign _1039 = _1002 | _1038;
    assign _4376 = _4090 ? _3957 : _4374;
    assign _4374 = _4056 ? _3957 : _810;
    assign _4377 = _1783 ? _4376 : _4374;
    assign _4379 = _4042 ? _1252 : _4377;
    assign _4381 = _3784 ? _1252 : _4379;
    assign _129 = _4381;
    always @(posedge _366) begin
        if (_364)
            _810 <= _1252;
        else
            _810 <= _129;
    end
    assign _4885 = _4400[7:0];
    assign _4886 = _4885 == _4684;
    assign _4851 = _4400[7:0];
    assign _4852 = _4851 + _4684;
    assign _4853 = { _1473,
                     _4852 };
    assign _4847 = 16'b1010000000000001;
    assign _4845 = _4839[15:1];
    assign _4846 = { _1252,
                     _4845 };
    assign _4848 = _4846 ^ _4847;
    assign _4842 = _4839[15:1];
    assign _4843 = { _1252,
                     _4842 };
    assign _4835 = _4829[15:1];
    assign _4836 = { _1252,
                     _4835 };
    assign _4838 = _4836 ^ _4847;
    assign _4832 = _4829[15:1];
    assign _4833 = { _1252,
                     _4832 };
    assign _4825 = _4819[15:1];
    assign _4826 = { _1252,
                     _4825 };
    assign _4828 = _4826 ^ _4847;
    assign _4822 = _4819[15:1];
    assign _4823 = { _1252,
                     _4822 };
    assign _4815 = _4809[15:1];
    assign _4816 = { _1252,
                     _4815 };
    assign _4818 = _4816 ^ _4847;
    assign _4812 = _4809[15:1];
    assign _4813 = { _1252,
                     _4812 };
    assign _4805 = _4799[15:1];
    assign _4806 = { _1252,
                     _4805 };
    assign _4808 = _4806 ^ _4847;
    assign _4802 = _4799[15:1];
    assign _4803 = { _1252,
                     _4802 };
    assign _4795 = _4789[15:1];
    assign _4796 = { _1252,
                     _4795 };
    assign _4798 = _4796 ^ _4847;
    assign _4792 = _4789[15:1];
    assign _4793 = { _1252,
                     _4792 };
    assign _4785 = _4779[15:1];
    assign _4786 = { _1252,
                     _4785 };
    assign _4788 = _4786 ^ _4847;
    assign _4782 = _4779[15:1];
    assign _4783 = { _1252,
                     _4782 };
    assign _4775 = _4769[15:1];
    assign _4776 = { _1252,
                     _4775 };
    assign _4778 = _4776 ^ _4847;
    assign _4772 = _4769[15:1];
    assign _4773 = { _1252,
                     _4772 };
    assign _4768 = { _1473,
                     _4684 };
    assign _4769 = _4400 ^ _4768;
    assign _4770 = _4769[0:0];
    assign _4779 = _4770 ? _4778 : _4773;
    assign _4780 = _4779[0:0];
    assign _4789 = _4780 ? _4788 : _4783;
    assign _4790 = _4789[0:0];
    assign _4799 = _4790 ? _4798 : _4793;
    assign _4800 = _4799[0:0];
    assign _4809 = _4800 ? _4808 : _4803;
    assign _4810 = _4809[0:0];
    assign _4819 = _4810 ? _4818 : _4813;
    assign _4820 = _4819[0:0];
    assign _4829 = _4820 ? _4828 : _4823;
    assign _4830 = _4829[0:0];
    assign _4839 = _4830 ? _4838 : _4833;
    assign _4840 = _4839[0:0];
    assign _4849 = _4840 ? _4848 : _4843;
    assign _4763 = 8'b00000111;
    assign _4760 = _4755[6:0];
    assign _4762 = { _4760,
                     _1252 };
    assign _4764 = _4762 ^ _4763;
    assign _4757 = _4755[6:0];
    assign _4759 = { _4757,
                     _1252 };
    assign _4750 = _4745[6:0];
    assign _4752 = { _4750,
                     _1252 };
    assign _4754 = _4752 ^ _4763;
    assign _4747 = _4745[6:0];
    assign _4749 = { _4747,
                     _1252 };
    assign _4740 = _4735[6:0];
    assign _4742 = { _4740,
                     _1252 };
    assign _4744 = _4742 ^ _4763;
    assign _4737 = _4735[6:0];
    assign _4739 = { _4737,
                     _1252 };
    assign _4730 = _4725[6:0];
    assign _4732 = { _4730,
                     _1252 };
    assign _4734 = _4732 ^ _4763;
    assign _4727 = _4725[6:0];
    assign _4729 = { _4727,
                     _1252 };
    assign _4720 = _4715[6:0];
    assign _4722 = { _4720,
                     _1252 };
    assign _4724 = _4722 ^ _4763;
    assign _4717 = _4715[6:0];
    assign _4719 = { _4717,
                     _1252 };
    assign _4710 = _4705[6:0];
    assign _4712 = { _4710,
                     _1252 };
    assign _4714 = _4712 ^ _4763;
    assign _4707 = _4705[6:0];
    assign _4709 = { _4707,
                     _1252 };
    assign _4700 = _4695[6:0];
    assign _4702 = { _4700,
                     _1252 };
    assign _4704 = _4702 ^ _4763;
    assign _4697 = _4695[6:0];
    assign _4699 = { _4697,
                     _1252 };
    assign _4690 = _4685[6:0];
    assign _4692 = { _4690,
                     _1252 };
    assign _4694 = _4692 ^ _4763;
    assign _4687 = _4685[6:0];
    assign _4689 = { _4687,
                     _1252 };
    always @(posedge _366) begin
        if (_364)
            _4683 <= _1473;
        else
            _4683 <= _4680;
    end
    assign _4403 = _796[2:2];
    assign _4684 = _4403 ? _4683 : f_eng_d;
    assign _4402 = _4400[7:0];
    assign _4685 = _4402 ^ _4684;
    assign _4686 = _4685[7:7];
    assign _4695 = _4686 ? _4694 : _4689;
    assign _4696 = _4695[7:7];
    assign _4705 = _4696 ? _4704 : _4699;
    assign _4706 = _4705[7:7];
    assign _4715 = _4706 ? _4714 : _4709;
    assign _4716 = _4715[7:7];
    assign _4725 = _4716 ? _4724 : _4719;
    assign _4726 = _4725[7:7];
    assign _4735 = _4726 ? _4734 : _4729;
    assign _4736 = _4735[7:7];
    assign _4745 = _4736 ? _4744 : _4739;
    assign _4746 = _4745[7:7];
    assign _4755 = _4746 ? _4754 : _4749;
    assign _4756 = _4755[7:7];
    assign _4765 = _4756 ? _4764 : _4759;
    assign _4766 = { _1473,
                     _4765 };
    assign _4396 = _4382 == _1465;
    assign _4399 = _4396 ? _1249 : _1364;
    assign _4857 = _4382 == _2831;
    assign _4859 = _4857 ? _1364 : _4399;
    assign _4855 = _4391 ? _4854 : _3727;
    assign _4860 = _4385 ? _4859 : _4855;
    assign _130 = _4860;
    always @(posedge _366) begin
        if (_364)
            _3727 <= _1364;
        else
            _3727 <= _130;
    end
    assign _4876 = _4391 ? _1252 : _4394;
    assign _4872 = f_w_rx_pin[2:2];
    assign _4870 = f_w_rx_op == _2831;
    assign _4871 = _1381 & _4870;
    assign _4873 = _4871 & _4872;
    assign _4868 = _4867 | _187;
    assign _4874 = _4868 | _4873;
    assign _4878 = _4874 ? _3957 : _4876;
    assign _4880 = _4385 ? _1252 : _4878;
    assign _131 = _4880;
    always @(posedge _366) begin
        if (_364)
            _4394 <= _1252;
        else
            _4394 <= _131;
    end
    assign _4400 = _4394 ? _4399 : _3727;
    always @* begin
        case (_4382)
        0:
            _4854 <= _4400;
        1:
            _4854 <= _4766;
        2:
            _4854 <= _4849;
        default:
            _4854 <= _4853;
        endcase
    end
    assign _4884 = _4854 == _1364;
    assign _4882 = _4382 == _1523;
    assign _4887 = _4882 ? _4886 : _4884;
    assign _4387 = f_act_en & _3918;
    always @(posedge _366) begin
        if (_364)
            _4390 <= _1252;
        else
            _4390 <= _4387;
    end
    assign _4386 = _796[2:2];
    assign _4391 = _4386 ? _4390 : f_eng_push;
    assign _4888 = _4391 ? _4887 : _806;
    assign _4382 = _796[1:0];
    assign _4384 = _4382 == _2831;
    assign _4385 = _2508 | _4384;
    assign _4890 = _4385 ? _1252 : _4888;
    assign _132 = _4890;
    always @(posedge _366) begin
        if (_364)
            _806 <= _1252;
        else
            _806 <= _132;
    end
    assign _4905 = _4897 ^ _4904;
    assign _4913 = _4905 & _4912;
    assign _4915 = _4913 == _1364;
    assign _4892 = ~ _4891;
    assign _4916 = _4892 & _4915;
    assign _4918 = _4916 ? _3957 : _803;
    assign _4919 = _1797 ? _4918 : _803;
    assign _4920 = _4090 ? _803 : _4919;
    assign _4921 = _1783 ? _4920 : _803;
    assign _4923 = _4042 ? _1252 : _4921;
    assign _4925 = _3784 ? _1252 : _4923;
    assign _133 = _4925;
    always @(posedge _366) begin
        if (_364)
            _803 <= _1252;
        else
            _803 <= _133;
    end
    assign _4929 = _1451[2:0];
    assign _4926 = _1521[3:0];
    assign _4928 = _4926 == _2315;
    assign _4930 = _4928 ? _4929 : _796;
    assign _4931 = _3968 ? _4930 : _796;
    assign _134 = _4931;
    always @(posedge _366) begin
        if (_364)
            _796 <= _1260;
        else
            _796 <= _134;
    end
    assign _797 = _796[1:0];
    assign _799 = _797 == _2831;
    assign _800 = ~ _799;
    assign _807 = _800 ? _806 : _803;
    assign _4939 = _303[1:1];
    assign _4940 = ~ _4939;
    assign _4935 = _1521[4:0];
    assign _4937 = _4935 == _3095;
    assign _4932 = _1521[5:5];
    assign _4934 = _4932 == _3957;
    assign _4938 = _4934 & _4937;
    assign _4941 = _4938 & _4940;
    assign _4942 = _4941 ? _1451 : _4911;
    assign _4943 = _4200 ? _4942 : _4911;
    assign _135 = _4943;
    always @(posedge _366) begin
        if (_364)
            _4911 <= _1473;
        else
            _4911 <= _135;
    end
    assign _4951 = _303[1:1];
    assign _4952 = ~ _4951;
    assign _4947 = _1521[4:0];
    assign _4949 = _4947 == _3101;
    assign _4944 = _1521[5:5];
    assign _4946 = _4944 == _3957;
    assign _4950 = _4946 & _4949;
    assign _4953 = _4950 & _4952;
    assign _4954 = _4953 ? _1451 : _4908;
    assign _4955 = _4200 ? _4954 : _4908;
    assign _136 = _4955;
    always @(posedge _366) begin
        if (_364)
            _4908 <= _1473;
        else
            _4908 <= _136;
    end
    assign _4912 = { _4908,
                     _4911 };
    assign _4963 = _303[1:1];
    assign _4964 = ~ _4963;
    assign _4959 = _1521[4:0];
    assign _4961 = _4959 == _3083;
    assign _4956 = _1521[5:5];
    assign _4958 = _4956 == _3957;
    assign _4962 = _4958 & _4961;
    assign _4965 = _4962 & _4964;
    assign _4966 = _4965 ? _1451 : _4903;
    assign _4967 = _4200 ? _4966 : _4903;
    assign _137 = _4967;
    always @(posedge _366) begin
        if (_364)
            _4903 <= _1473;
        else
            _4903 <= _137;
    end
    assign _4975 = _303[1:1];
    assign _4976 = ~ _4975;
    assign _4971 = _1521[4:0];
    assign _4973 = _4971 == _3089;
    assign _4968 = _1521[5:5];
    assign _4970 = _4968 == _3957;
    assign _4974 = _4970 & _4973;
    assign _4977 = _4974 & _4976;
    assign _4978 = _4977 ? _1451 : _4900;
    assign _4979 = _4200 ? _4978 : _4900;
    assign _138 = _4979;
    always @(posedge _366) begin
        if (_364)
            _4900 <= _1473;
        else
            _4900 <= _138;
    end
    assign _4904 = { _4900,
                     _4903 };
    assign _5018 = g_crc_0[31:16];
    assign _5019 = _5018 ^ _4904;
    assign _5020 = _5019 & _4912;
    assign _5022 = _5020 == _1364;
    assign _4993 = _4081 == _4992;
    assign _4994 = ~ _4993;
    assign _4996 = _4986 ? _4995 : g_crc_bad;
    assign _4997 = _1797 ? _4996 : g_crc_bad;
    assign _4998 = _4090 ? g_crc_bad : _4997;
    assign _4999 = _1783 ? _4998 : g_crc_bad;
    assign _5001 = _4042 ? _1252 : _4999;
    assign _139 = _5001;
    always @(posedge _366) begin
        if (_364)
            g_crc_bad <= _1252;
        else
            g_crc_bad <= _139;
    end
    assign _4995 = g_crc_bad | _4994;
    assign _5012 = ~ _4995;
    assign _5010 = 6'b000001;
    assign _5011 = g_left_0 == _5010;
    assign _5013 = _5011 ? _5012 : _793;
    assign _5014 = _4986 ? _5013 : _793;
    assign _5015 = _1797 ? _5014 : _793;
    assign _5016 = _4090 ? _793 : _5015;
    assign _5017 = _1783 ? _5016 : _793;
    assign _5005 = ~ _3784;
    assign _5003 = ~ _4042;
    assign _5002 = g_rx_push & _4891;
    assign _5004 = _5002 & _5003;
    assign _5006 = _5004 & _5005;
    assign _140 = _5006;
    always @(posedge _366) begin
        if (_364)
            g_resid_chk <= _1252;
        else
            g_resid_chk <= _140;
    end
    assign _5023 = g_resid_chk ? _5022 : _5017;
    assign _5025 = _4042 ? _1252 : _5023;
    assign _5027 = _3784 ? _1252 : _5025;
    assign _141 = _5027;
    always @(posedge _366) begin
        if (_364)
            _793 <= _1252;
        else
            _793 <= _141;
    end
    assign _5031 = _4033 ? _3957 : _5029;
    assign _5029 = _3999 ? _3957 : _785;
    assign _5032 = _2154 ? _5031 : _5029;
    assign _5034 = _3985 ? _1252 : _5032;
    assign _5036 = _3742 ? _1252 : _5034;
    assign _142 = _5036;
    always @(posedge _366) begin
        if (_364)
            _785 <= _1252;
        else
            _785 <= _142;
    end
    assign _5051 = _5043 ^ _5050;
    assign _5059 = _5051 & _5058;
    assign _5061 = _5059 == _1364;
    assign _5038 = ~ _5037;
    assign _5062 = _5038 & _5061;
    assign _5064 = _5062 ? _3957 : _782;
    assign _5065 = _2168 ? _5064 : _782;
    assign _5066 = _4033 ? _782 : _5065;
    assign _5067 = _2154 ? _5066 : _782;
    assign _5069 = _3985 ? _1252 : _5067;
    assign _5071 = _3742 ? _1252 : _5069;
    assign _143 = _5071;
    always @(posedge _366) begin
        if (_364)
            _782 <= _1252;
        else
            _782 <= _143;
    end
    assign _5079 = _303[0:0];
    assign _5080 = ~ _5079;
    assign _5075 = _1521[4:0];
    assign _5077 = _5075 == _3095;
    assign _5072 = _1521[5:5];
    assign _5074 = _5072 == _1252;
    assign _5078 = _5074 & _5077;
    assign _5081 = _5078 & _5080;
    assign _5082 = _5081 ? _1451 : _5057;
    assign _5083 = _4200 ? _5082 : _5057;
    assign _144 = _5083;
    always @(posedge _366) begin
        if (_364)
            _5057 <= _1473;
        else
            _5057 <= _144;
    end
    assign _5091 = _303[0:0];
    assign _5092 = ~ _5091;
    assign _5087 = _1521[4:0];
    assign _5089 = _5087 == _3101;
    assign _5084 = _1521[5:5];
    assign _5086 = _5084 == _1252;
    assign _5090 = _5086 & _5089;
    assign _5093 = _5090 & _5092;
    assign _5094 = _5093 ? _1451 : _5054;
    assign _5095 = _4200 ? _5094 : _5054;
    assign _145 = _5095;
    always @(posedge _366) begin
        if (_364)
            _5054 <= _1473;
        else
            _5054 <= _145;
    end
    assign _5058 = { _5054,
                     _5057 };
    assign _5103 = _303[0:0];
    assign _5104 = ~ _5103;
    assign _5099 = _1521[4:0];
    assign _5101 = _5099 == _3083;
    assign _5096 = _1521[5:5];
    assign _5098 = _5096 == _1252;
    assign _5102 = _5098 & _5101;
    assign _5105 = _5102 & _5104;
    assign _5106 = _5105 ? _1451 : _5049;
    assign _5107 = _4200 ? _5106 : _5049;
    assign _146 = _5107;
    always @(posedge _366) begin
        if (_364)
            _5049 <= _1473;
        else
            _5049 <= _146;
    end
    assign _5115 = _303[0:0];
    assign _5116 = ~ _5115;
    assign _5111 = _1521[4:0];
    assign _5113 = _5111 == _3089;
    assign _5108 = _1521[5:5];
    assign _5110 = _5108 == _1252;
    assign _5114 = _5110 & _5113;
    assign _5117 = _5114 & _5116;
    assign _5118 = _5117 ? _1451 : _5046;
    assign _5119 = _4200 ? _5118 : _5046;
    assign _147 = _5119;
    always @(posedge _366) begin
        if (_364)
            _5046 <= _1473;
        else
            _5046 <= _147;
    end
    assign _5050 = { _5046,
                     _5049 };
    assign _5158 = g_crc[31:16];
    assign _5159 = _5158 ^ _5050;
    assign _5160 = _5159 & _5058;
    assign _5162 = _5160 == _1364;
    assign _5133 = _4024 == _5132;
    assign _5134 = ~ _5133;
    assign _5136 = _5126 ? _5135 : g_crc_bad_0;
    assign _5137 = _2168 ? _5136 : g_crc_bad_0;
    assign _5138 = _4033 ? g_crc_bad_0 : _5137;
    assign _5139 = _2154 ? _5138 : g_crc_bad_0;
    assign _5141 = _3985 ? _1252 : _5139;
    assign _148 = _5141;
    always @(posedge _366) begin
        if (_364)
            g_crc_bad_0 <= _1252;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5135 = g_crc_bad_0 | _5134;
    assign _5152 = ~ _5135;
    assign _5151 = g_left == _5010;
    assign _5153 = _5151 ? _5152 : _779;
    assign _5154 = _5126 ? _5153 : _779;
    assign _5155 = _2168 ? _5154 : _779;
    assign _5156 = _4033 ? _779 : _5155;
    assign _5157 = _2154 ? _5156 : _779;
    assign _5145 = ~ _3742;
    assign _5143 = ~ _3985;
    assign _5142 = g_rx_push_0 & _5037;
    assign _5144 = _5142 & _5143;
    assign _5146 = _5144 & _5145;
    assign _149 = _5146;
    always @(posedge _366) begin
        if (_364)
            g_resid_chk_0 <= _1252;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5163 = g_resid_chk_0 ? _5162 : _5157;
    assign _5165 = _3985 ? _1252 : _5163;
    assign _5167 = _3742 ? _1252 : _5165;
    assign _150 = _5167;
    always @(posedge _366) begin
        if (_364)
            _779 <= _1252;
        else
            _779 <= _150;
    end
    assign _5169 = _3881 == _2366;
    assign _5170 = _5169 ? _1451 : _769;
    assign _5171 = _3879 ? _5170 : _769;
    assign _151 = _5171;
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
    assign _5210 = f_rx_used + _5010;
    assign _5208 = f_rx_used - _5010;
    assign _5211 = _2962 ? _5210 : _5208;
    assign _5204 = f_rx_rc - _5010;
    assign _5205 = _2981 ? _5204 : f_rx_rc;
    assign _5200 = ~ _187;
    assign _5193 = ~ f_eng_push;
    assign _5194 = _4867 & _5193;
    assign _5182 = _4867 & f_eng_push;
    assign _5181 = _5180 | _4867;
    assign _5183 = _3841 ? _5182 : _5181;
    assign _5176 = ~ _3841;
    assign _5177 = _5176 & _4867;
    assign _5184 = f_eng_wait ? _5183 : _5177;
    assign _5173 = ~ f_eng_push;
    assign _5172 = ~ f_eng_wait;
    assign _5174 = _5172 & _5173;
    assign _5175 = _187 | _5174;
    assign _5186 = _5175 ? _1252 : _5184;
    assign _152 = _5186;
    always @(posedge _366) begin
        if (_364)
            _5180 <= _1252;
        else
            _5180 <= _152;
    end
    assign _5195 = _5180 | _5194;
    assign _5192 = f_eng_wait & _3841;
    assign _5196 = _5192 & _5195;
    assign _5189 = ~ f_eng_push;
    assign _5190 = _5189 | _3841;
    assign _4863 = f_w_rx_pin[1:1];
    assign _4861 = ~ f_entry_now;
    assign _4862 = _3818 & _4861;
    assign _4864 = _4862 & _4863;
    always @(posedge _366) begin
        if (_364)
            _4867 <= _1252;
        else
            _4867 <= _4864;
    end
    assign _5187 = ~ f_eng_wait;
    assign _5188 = _5187 & _4867;
    assign _5191 = _5188 & _5190;
    assign _5197 = _5191 | _5196;
    assign _153 = _5197;
    assign _5201 = _153 & _5200;
    assign _5199 = ~ _5198;
    assign _5202 = _5199 | _5201;
    assign _5213 = _5202 ? _5212 : _5205;
    always @(posedge _366) begin
        if (_364)
            _5216 <= _2904;
        else
            _5216 <= _5213;
    end
    assign f_rx_rc = _5216;
    assign _2979 = f_rx_rc == _2904;
    assign _2980 = ~ _2979;
    assign _5218 = _1435 == _3704;
    assign _4274 = _1422 & _1427;
    assign _4275 = _4274 & _1432;
    assign _5219 = _4275 & _5218;
    assign _5222 = _5219 ? _3957 : _1252;
    assign _155 = _5222;
    always @(posedge _366) begin
        if (_364)
            _2977 <= _1252;
        else
            _2977 <= _155;
    end
    assign _2981 = _2977 & _2980;
    assign _2961 = ~ _187;
    assign _2959 = ~ _750;
    assign _5229 = ~ _5228;
    assign _5225 = f_eng_wait | f_eng_push;
    assign _5223 = _3770 | _3773;
    assign _5224 = _3734 | _5223;
    assign _5226 = _5224 | _5225;
    assign _5230 = _5226 & _5229;
    assign f_rx_push = _5230;
    assign _2960 = f_rx_push & _2959;
    assign _2962 = _2960 & _2961;
    assign _5206 = _2962 ^ _2981;
    assign _5212 = _5206 ? _5211 : f_rx_used;
    assign _5231 = _187 ? _5205 : _5212;
    always @(posedge _366) begin
        if (_364)
            _5234 <= _2904;
        else
            _5234 <= _5231;
    end
    assign f_rx_used = _5234;
    assign _750 = f_rx_used == _749;
    assign _746 = f_rx_sr[0:0];
    assign _5305 = f_tx_sr[7:1];
    assign _5306 = { vdd,
                     _5305 };
    assign _5300 = f_tx_sr[7:4];
    assign _5301 = { _2315,
                     _5300 };
    assign _5297 = f_tx_sr[7:2];
    assign _5298 = { _1523,
                     _5297 };
    assign _5294 = f_tx_sr[7:1];
    assign _5295 = { vdd,
                     _5294 };
    assign _5292 = _2641[1:0];
    assign _5290 = _2637 == _2831;
    assign _5293 = _5290 ? _5292 : _2831;
    always @* begin
        case (_5293)
        0:
            _5303 <= _5295;
        1:
            _5303 <= _5298;
        2:
            _5303 <= _5301;
        default:
            _5303 <= _1471;
        endcase
    end
    assign _5285 = f_tx_sr[7:4];
    assign _5286 = { _2315,
                     _5285 };
    assign _5282 = f_tx_sr[7:2];
    assign _5283 = { _1523,
                     _5282 };
    assign _5279 = f_tx_sr[7:1];
    assign _5280 = { vdd,
                     _5279 };
    assign _5277 = _2613[1:0];
    assign _5275 = _2609 == _2831;
    assign _5278 = _5275 ? _5277 : _2831;
    always @* begin
        case (_5278)
        0:
            _5288 <= _5280;
        1:
            _5288 <= _5283;
        2:
            _5288 <= _5286;
        default:
            _5288 <= _1471;
        endcase
    end
    assign _5270 = f_tx_sr[7:4];
    assign _5271 = { _2315,
                     _5270 };
    assign _5267 = f_tx_sr[7:2];
    assign _5268 = { _1523,
                     _5267 };
    assign _5264 = f_tx_sr[7:1];
    assign _5265 = { vdd,
                     _5264 };
    assign _5262 = _2585[1:0];
    assign _5260 = _2581 == _2831;
    assign _5263 = _5260 ? _5262 : _2831;
    always @* begin
        case (_5263)
        0:
            _5273 <= _5265;
        1:
            _5273 <= _5268;
        2:
            _5273 <= _5271;
        default:
            _5273 <= _1471;
        endcase
    end
    assign _5255 = f_tx_sr[7:4];
    assign _5256 = { _2315,
                     _5255 };
    assign _5252 = f_tx_sr[7:2];
    assign _5253 = { _1523,
                     _5252 };
    assign _5249 = f_tx_sr[7:1];
    assign _5250 = { vdd,
                     _5249 };
    assign _5247 = _2557[1:0];
    assign _5245 = _2553 == _2831;
    assign _5248 = _5245 ? _5247 : _2831;
    always @* begin
        case (_5248)
        0:
            _5258 <= _5250;
        1:
            _5258 <= _5253;
        2:
            _5258 <= _5256;
        default:
            _5258 <= _1471;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5304 <= _5258;
        1:
            _5304 <= _5273;
        2:
            _5304 <= _5288;
        default:
            _5304 <= _5303;
        endcase
    end
    assign _5307 = f_entry_now ? _5306 : _5304;
    assign _5242 = _4680[7:7];
    assign _5241 = _4680[6:6];
    assign _5240 = _4680[5:5];
    assign _5239 = _4680[4:4];
    assign _5238 = _4680[3:3];
    assign _5237 = _4680[2:2];
    assign _5236 = _4680[1:1];
    assign _5235 = _4680[0:0];
    assign _5243 = { _5235,
                     _5236,
                     _5237,
                     _5238,
                     _5239,
                     _5240,
                     _5241,
                     _5242 };
    assign _4680 = f_tx_empty ? _1471 : _4678;
    always @* begin
        case (f_a_tx_op)
        0:
            _5308 <= f_tx_sr;
        1:
            _5308 <= _4680;
        2:
            _5308 <= _5243;
        default:
            _5308 <= _5307;
        endcase
    end
    assign _5309 = f_act_en ? _5308 : f_tx_sr;
    assign _158 = _5309;
    always @(posedge _366) begin
        if (_364)
            f_tx_sr <= _1473;
        else
            f_tx_sr <= _158;
    end
    assign _742 = f_tx_sr[0:0];
    assign _5311 = 8'b00001000;
    assign _5314 = _3881 == _2315;
    assign _5315 = _5314 ? _1451 : _5312;
    assign _5316 = _3879 ? _5315 : _5312;
    assign _159 = _5316;
    always @(posedge _366) begin
        if (_364)
            _5312 <= _5311;
        else
            _5312 <= _159;
    end
    assign _5335 = _736 + _2644;
    assign _5321 = _3881 == _2321;
    assign _5322 = _5321 ? _1451 : _5319;
    assign _5323 = _3879 ? _5322 : _5319;
    assign _160 = _5323;
    always @(posedge _366) begin
        if (_364)
            _5319 <= _4763;
        else
            _5319 <= _160;
    end
    assign _5333 = _1384[7:7];
    assign _5336 = _5333 ? _5335 : _5319;
    assign _5332 = _736 - _2644;
    assign _5329 = _480[30:29];
    assign _5327 = _887[99:98];
    assign _5326 = _881[99:98];
    assign _5325 = _875[99:98];
    assign _5324 = _389[99:98];
    always @* begin
        case (f_winner)
        0:
            _5328 <= _5324;
        1:
            _5328 <= _5325;
        2:
            _5328 <= _5326;
        default:
            _5328 <= _5327;
        endcase
    end
    assign _5330 = f_entry_now ? _5329 : _5328;
    always @* begin
        case (_5330)
        0:
            _5337 <= _736;
        1:
            _5337 <= _5332;
        2:
            _5337 <= _5336;
        default:
            _5337 <= _5312;
        endcase
    end
    assign _5338 = f_act_en ? _5337 : _736;
    assign _161 = _5338;
    always @(posedge _366) begin
        if (_364)
            _736 <= _1473;
        else
            _736 <= _161;
    end
    assign _738 = _736 == _1473;
    assign f_tx_head_mark = _4677[8:8];
    assign _7578 = _309 + _5010;
    assign _7576 = _309 - _5010;
    assign _7579 = _4483 ? _7578 : _7576;
    assign _3737 = _309 == _749;
    assign _4482 = ~ _3737;
    assign _4479 = ~ _3735;
    assign _5344 = _5341 ? _3957 : _1252;
    assign _162 = _5344;
    always @(posedge _366) begin
        if (_364)
            _4164 <= _1252;
        else
            _4164 <= _162;
    end
    assign _4480 = _4164 & _4479;
    assign _3732 = _2219 & _1960;
    assign _3733 = ~ _3732;
    assign _2256 = ~ g_rx_push_0;
    assign _2250 = g_bitpos + _3680;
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
    assign _2208 = g_bitpos == _3716;
    assign _2195 = g_cnt[5:0];
    assign _2200 = _2195 < _2199;
    assign _2201 = ~ _2200;
    assign _2191 = g_cnt[15:6];
    assign _2193 = _2191 == _1264;
    assign _2194 = ~ _2193;
    assign _2202 = _2194 | _2201;
    assign _7561 = ~ _1962;
    assign _7562 = _1960 & _7561;
    assign _7563 = _7562 | _2221;
    assign _7566 = _7563 ? _1464 : _1465;
    assign _7554 = ~ _2243;
    assign _7555 = _2235 & _7554;
    assign _7556 = _776 | _7555;
    assign _7557 = _7556 | _7546;
    assign _7559 = _7557 ? _1465 : _7553;
    assign _7540 = g_run + _3680;
    assign _7537 = g_run + _3680;
    assign _7533 = vdd == g_last;
    assign _7531 = g_run == _1260;
    assign _7532 = ~ _7531;
    assign _7534 = _7532 & _7533;
    assign _7538 = _7534 ? _7537 : _3680;
    assign _7529 = _2158 == _1465;
    assign _7541 = _7529 ? _7540 : _7538;
    assign _7542 = _7541 == _2165;
    assign _7523 = g_run + _3680;
    assign _7519 = gnd == g_last;
    assign _7517 = g_run == _1260;
    assign _7518 = ~ _7517;
    assign _7520 = _7518 & _7519;
    assign _7524 = _7520 ? _7523 : _3680;
    assign _7515 = _2158 == _1465;
    assign _7526 = _7515 ? _1260 : _7524;
    assign _7527 = _7526 == _2165;
    assign _7543 = _4024 ? _7542 : _7527;
    assign _7544 = _2161 & _7543;
    assign _7545 = ~ _7544;
    assign _7511 = g_left == _5010;
    assign _7509 = g_left == _2904;
    assign _7512 = _5126 ? _7511 : _7509;
    assign _7504 = g_cnt + _7704;
    assign _7505 = _7504 == _2188;
    assign _7502 = g_cnt == _2188;
    assign _7506 = _2190 ? _7505 : _7502;
    assign _7500 = ~ _4033;
    assign _7501 = _2154 & _7500;
    assign _7507 = _7501 & _7506;
    assign _7513 = _7507 & _7512;
    assign _7546 = _7513 & _7545;
    assign _7548 = _7546 ? _1523 : _7499;
    assign _7550 = _4033 ? _2831 : _7548;
    assign _7496 = _2243 ? _7494 : _1523;
    assign _7490 = _1987 & _1985;
    assign _7492 = _7490 ? _1465 : g_mode_0;
    assign _7494 = _2223 ? _1465 : _7492;
    assign _7497 = _2235 ? _7496 : _7494;
    assign _5376 = _2243 ? _5375 : _5347;
    assign _5377 = _2235 ? _5376 : _5347;
    assign _163 = _5377;
    always @(posedge _366) begin
        if (_364)
            _5347 <= _1252;
        else
            _5347 <= _163;
    end
    assign _5389 = ~ _5375;
    assign _5387 = ~ f_lane0_out;
    assign _5388 = _5375 ? f_lane0_out : _5387;
    always @* begin
        case (_1988)
        0:
            _5390 <= _5375;
        1:
            _5390 <= _5388;
        2:
            _5390 <= _5389;
        default:
            _5390 <= _5375;
        endcase
    end
    assign _5391 = _2243 ? _5390 : _3957;
    assign _5392 = _2235 ? _5391 : f_lane0_out;
    assign _5384 = ~ _2234;
    assign _5381 = _1988 == _1465;
    assign _5378 = ~ _1960;
    assign _5379 = _1956 & _5378;
    assign _5382 = _5379 & _5381;
    assign _5383 = _5382 & _2153;
    assign _5385 = _5383 & _5384;
    assign _5393 = _5385 ? _5347 : _5392;
    assign _5395 = _3999 ? _3957 : _5393;
    assign _5397 = _2214 ? _3957 : _5395;
    assign _5399 = _3985 ? _3957 : _5397;
    assign _5401 = _3742 ? _3957 : _5399;
    assign _164 = _5401;
    always @(posedge _366) begin
        if (_364)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _164;
    end
    assign _3997 = _1978 == f_lane0_out;
    assign _3998 = ~ _3997;
    assign _2129 = _2123 == _1364;
    assign _2126 = _2044 == _2123;
    assign _2117 = _2005[15:2];
    assign _2118 = { _2831,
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
    assign _3993 = _1988 == _1465;
    assign _3994 = ~ _3993;
    assign _3990 = ~ _1962;
    assign _3988 = _1959[6:6];
    assign _7463 = ~ _1588;
    assign _7464 = _1586 & _7463;
    assign _7465 = _7464 | _1850;
    assign _7468 = _7465 ? _1464 : _1465;
    assign _7456 = ~ _1872;
    assign _7457 = _1864 & _7456;
    assign _7458 = _790 | _7457;
    assign _7459 = _7458 | _7448;
    assign _7461 = _7459 ? _1465 : _7455;
    assign _7442 = g_run_0 + _3680;
    assign _7439 = g_run_0 + _3680;
    assign _7435 = vdd == g_last_0;
    assign _7433 = g_run_0 == _1260;
    assign _7434 = ~ _7433;
    assign _7436 = _7434 & _7435;
    assign _7440 = _7436 ? _7439 : _3680;
    assign _7431 = _1787 == _1465;
    assign _7443 = _7431 ? _7442 : _7440;
    assign _7444 = _7443 == _1794;
    assign _7425 = g_run_0 + _3680;
    assign _7421 = gnd == g_last_0;
    assign _7419 = g_run_0 == _1260;
    assign _7420 = ~ _7419;
    assign _7422 = _7420 & _7421;
    assign _7426 = _7422 ? _7425 : _3680;
    assign _7417 = _1787 == _1465;
    assign _7428 = _7417 ? _1260 : _7426;
    assign _7429 = _7428 == _1794;
    assign _7445 = _4081 ? _7444 : _7429;
    assign _7446 = _1790 & _7445;
    assign _7447 = ~ _7446;
    assign _7413 = g_left_0 == _5010;
    assign _7411 = g_left_0 == _2904;
    assign _7414 = _4986 ? _7413 : _7411;
    assign _7406 = g_cnt_0 + _7704;
    assign _7407 = _7406 == _1817;
    assign _7404 = g_cnt_0 == _1817;
    assign _7408 = _1819 ? _7407 : _7404;
    assign _7402 = ~ _4090;
    assign _7403 = _1783 & _7402;
    assign _7409 = _7403 & _7408;
    assign _7415 = _7409 & _7414;
    assign _7448 = _7415 & _7447;
    assign _7450 = _7448 ? _1523 : _7401;
    assign _7452 = _4090 ? _2831 : _7450;
    assign _7398 = _1872 ? _7396 : _1523;
    assign _7392 = _1613 & _1611;
    assign _7394 = _7392 ? _1465 : g_mode;
    assign _7396 = _1852 ? _1465 : _7394;
    assign _7399 = _1864 ? _7398 : _7396;
    assign _5433 = _1872 ? _5432 : _5404;
    assign _5434 = _1864 ? _5433 : _5404;
    assign _165 = _5434;
    always @(posedge _366) begin
        if (_364)
            _5404 <= _1252;
        else
            _5404 <= _165;
    end
    assign _5446 = ~ _5432;
    assign _5444 = ~ f_lane1_out;
    assign _5445 = _5432 ? f_lane1_out : _5444;
    always @* begin
        case (_1614)
        0:
            _5447 <= _5432;
        1:
            _5447 <= _5445;
        2:
            _5447 <= _5446;
        default:
            _5447 <= _5432;
        endcase
    end
    assign _5448 = _1872 ? _5447 : _3957;
    assign _5449 = _1864 ? _5448 : f_lane1_out;
    assign _5441 = ~ _1863;
    assign _5438 = _1614 == _1465;
    assign _5435 = ~ _1586;
    assign _5436 = _1582 & _5435;
    assign _5439 = _5436 & _5438;
    assign _5440 = _5439 & _1782;
    assign _5442 = _5440 & _5441;
    assign _5450 = _5442 ? _5404 : _5449;
    assign _5452 = _4056 ? _3957 : _5450;
    assign _5454 = _1843 ? _3957 : _5452;
    assign _5456 = _4042 ? _3957 : _5454;
    assign _5458 = _3784 ? _3957 : _5456;
    assign _166 = _5458;
    always @(posedge _366) begin
        if (_364)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _166;
    end
    assign _4054 = _1604 == f_lane1_out;
    assign _4055 = ~ _4054;
    assign _4050 = _1614 == _1465;
    assign _4051 = ~ _4050;
    assign _4047 = ~ _1588;
    assign _4045 = _1585[6:6];
    assign _4043 = ~ _1586;
    assign _4044 = _1582 & _4043;
    assign _4046 = _4044 & _4045;
    assign _4048 = _4046 & _4047;
    assign _4052 = _4048 & _4051;
    assign _4053 = _4052 & _1782;
    assign _4056 = _4053 & _4055;
    assign _7401 = _4056 ? _2831 : _7399;
    assign _1758 = _1752 == _1364;
    assign _1755 = _1673 == _1752;
    assign _1746 = _1631[15:2];
    assign _1747 = { _2831,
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
    assign _7340 = ~ g_hoff_0;
    assign _7337 = _1613 & _1611;
    assign _7338 = _7337 & _1616;
    assign _7339 = _7338 ? _1666 : g_hoff_0;
    assign _1732 = _1716 < g_ph_0;
    assign _1733 = ~ _1732;
    assign _1673 = g_ph_0 - _7704;
    assign _7323 = g_ph_0 + _7704;
    assign _7324 = _1736 ? _7323 : g_ph_0;
    assign _7325 = _1730 ? _1673 : _7324;
    assign _7327 = _1619 ? _1364 : _7325;
    assign _7329 = _7327 + _7704;
    assign _5505 = _5501 == _1319;
    assign _5497 = { gnd,
                     _1631 };
    always @(posedge _366) begin
        if (_364)
            _5500 <= _1319;
        else
            _5500 <= _5497;
    end
    assign _5492 = 17'b00000000000000001;
    assign _5491 = { gnd,
                     _1631 };
    assign _5493 = _5491 - _5492;
    always @(posedge _366) begin
        if (_364)
            _5496 <= _1319;
        else
            _5496 <= _5493;
    end
    assign _5469 = _303[1:1];
    assign _5470 = ~ _5469;
    assign _5465 = _1521[4:0];
    assign _5467 = _5465 == _2999;
    assign _5462 = _1521[5:5];
    assign _5464 = _5462 == _3957;
    assign _5468 = _5464 & _5467;
    assign _5471 = _5468 & _5470;
    assign _5472 = _5471 ? _1451 : _5461;
    assign _5473 = _4200 ? _5472 : _5461;
    assign _167 = _5473;
    always @(posedge _366) begin
        if (_364)
            _5461 <= _1473;
        else
            _5461 <= _167;
    end
    assign _5509 = { gnd,
                     _5461 };
    assign _5511 = _5510[7:0];
    assign _5512 = _5507 ? _5511 : _5482;
    assign _5513 = _5479 ? _5512 : _5482;
    assign _5515 = _4042 ? _1473 : _5513;
    assign _168 = _5515;
    always @(posedge _366) begin
        if (_364)
            _5482 <= _1473;
        else
            _5482 <= _168;
    end
    assign _5508 = { gnd,
                     _5482 };
    assign _5510 = _5508 + _5509;
    assign _5516 = _5510[8:8];
    assign _5517 = _5507 ? _5516 : g_extra;
    assign _5518 = _5479 ? _5517 : g_extra;
    assign _5520 = _4042 ? _1252 : _5518;
    assign _169 = _5520;
    always @(posedge _366) begin
        if (_364)
            g_extra <= _1252;
        else
            g_extra <= _169;
    end
    assign _5501 = g_extra ? _5500 : _5496;
    assign _5487 = { gnd,
                     g_ph_0 };
    assign _5502 = _5487 == _5501;
    assign _5485 = ~ _1736;
    assign _5484 = ~ _1730;
    assign _5486 = _5484 & _5485;
    assign _5503 = _5486 & _5502;
    assign _5506 = _1619 ? _5505 : _5503;
    assign _5483 = ~ _1588;
    assign _5507 = _5483 & _5506;
    assign _7331 = _5507 ? _1364 : _7329;
    assign _5478 = ~ _1588;
    assign _7308 = ~ _1946;
    assign _7301 = _2443 ? _3957 : _2438;
    assign _3946 = ~ _3945;
    assign _3939 = g_bitpos_0 == _1260;
    assign _1794 = _1786[4:2];
    assign _7278 = g_run_0 + _3680;
    assign _7279 = _4081 ? _7278 : _1260;
    assign _7274 = g_run_0 + _3680;
    assign _7270 = _4081 == g_last_0;
    assign _7268 = g_run_0 == _1260;
    assign _7269 = ~ _7268;
    assign _7271 = _7269 & _7270;
    assign _7275 = _7271 ? _7274 : _3680;
    assign _7266 = _1787 == _1465;
    assign _7280 = _7266 ? _7279 : _7275;
    assign _7281 = _4090 ? _7264 : _7280;
    assign _7260 = g_run_0 + _3680;
    assign _7261 = _5432 ? _7260 : _1260;
    assign _7256 = g_run_0 + _3680;
    assign _7252 = _5432 == g_last_0;
    assign _7250 = g_run_0 == _1260;
    assign _7251 = ~ _7250;
    assign _7253 = _7251 & _7252;
    assign _7257 = _7253 ? _7256 : _3680;
    assign _7248 = _1787 == _1465;
    assign _7262 = _7248 ? _7261 : _7257;
    assign _5540 = _5539 ? _5537 : g_lim;
    assign _5541 = g_len_cap ? _5540 : g_lim;
    assign _170 = _5541;
    always @(posedge _366) begin
        if (_364)
            g_lim <= _1473;
        else
            g_lim <= _170;
    end
    assign _1816 = { _1473,
                     g_lim };
    assign _5549 = _303[1:1];
    assign _5550 = ~ _5549;
    assign _5545 = _1521[4:0];
    assign _5547 = _5545 == _3107;
    assign _5542 = _1521[5:5];
    assign _5544 = _5542 == _3957;
    assign _5548 = _5544 & _5547;
    assign _5551 = _5548 & _5550;
    assign _5552 = _5551 ? _1451 : _1810;
    assign _5553 = _4200 ? _5552 : _1810;
    assign _171 = _5553;
    always @(posedge _366) begin
        if (_364)
            _1810 <= _1473;
        else
            _1810 <= _171;
    end
    assign _5561 = _303[1:1];
    assign _5562 = ~ _5561;
    assign _5557 = _1521[4:0];
    assign _5559 = _5557 == _3113;
    assign _5554 = _1521[5:5];
    assign _5556 = _5554 == _3957;
    assign _5560 = _5556 & _5559;
    assign _5563 = _5560 & _5562;
    assign _5564 = _5563 ? _1451 : _1807;
    assign _5565 = _4200 ? _5564 : _1807;
    assign _172 = _5565;
    always @(posedge _366) begin
        if (_364)
            _1807 <= _1473;
        else
            _1807 <= _172;
    end
    assign _1811 = { _1807,
                     _1810 };
    assign _4896 = g_sr[14:0];
    assign _4897 = { _4896,
                     _4081 };
    assign _5566 = _1797 ? _4897 : g_sr;
    assign _5567 = _4090 ? g_sr : _5566;
    assign _5568 = _1783 ? _5567 : g_sr;
    assign _5570 = _4042 ? _1364 : _5568;
    assign _173 = _5570;
    always @(posedge _366) begin
        if (_364)
            g_sr <= _1364;
        else
            g_sr <= _173;
    end
    assign _5532 = g_sr[3:0];
    assign _5578 = _303[1:1];
    assign _5579 = ~ _5578;
    assign _5574 = _1521[4:0];
    assign _5576 = _5574 == _3125;
    assign _5571 = _1521[5:5];
    assign _5573 = _5571 == _3957;
    assign _5577 = _5573 & _5576;
    assign _5580 = _5577 & _5579;
    assign _5581 = _5580 ? _1451 : _5530;
    assign _5582 = _4200 ? _5581 : _5530;
    assign _174 = _5582;
    always @(posedge _366) begin
        if (_364)
            _5530 <= _1473;
        else
            _5530 <= _174;
    end
    assign _5531 = _5530[3:0];
    assign _5533 = _5531 < _5532;
    assign _5534 = _5533 ? _5531 : _5532;
    assign _5536 = { _1252,
                     _5534,
                     _1260 };
    assign _5526 = { _2831,
                     _1828 };
    assign _5537 = _5526 + _5536;
    assign _5538 = { _1473,
                     _5537 };
    assign _5539 = _5538 < _1811;
    assign _5608 = _5539 ? _3957 : g_len_known;
    assign _5590 = g_cnt_0[5:0];
    assign _5595 = _5590 == _5594;
    assign _5586 = g_cnt_0[15:6];
    assign _5588 = _5586 == _1264;
    assign _5584 = ~ _4891;
    assign _5583 = _1827[7:7];
    assign _5585 = _5583 & _5584;
    assign _5589 = _5585 & _5588;
    assign _5596 = _5589 & _5595;
    assign _5598 = _5596 ? _3957 : g_len_cap;
    assign _5599 = _1819 ? _5598 : g_len_cap;
    assign _5600 = _1797 ? _5599 : g_len_cap;
    assign _5601 = _4090 ? g_len_cap : _5600;
    assign _5602 = _1783 ? _5601 : g_len_cap;
    assign _5604 = g_len_cap ? _1252 : _5602;
    assign _5606 = _4042 ? _1252 : _5604;
    assign _175 = _5606;
    always @(posedge _366) begin
        if (_364)
            g_len_cap <= _1252;
        else
            g_len_cap <= _175;
    end
    assign _5609 = g_len_cap ? _5608 : g_len_known;
    assign _5611 = _4042 ? _1252 : _5609;
    assign _176 = _5611;
    always @(posedge _366) begin
        if (_364)
            g_len_known <= _1252;
        else
            g_len_known <= _176;
    end
    assign _1817 = g_len_known ? _1816 : _1811;
    assign _7240 = g_cnt_0 + _7704;
    assign _7241 = _1819 ? _7240 : _7238;
    assign _7242 = _1797 ? _7241 : _7238;
    assign _7215 = _4090 ? _7214 : _4081;
    assign _5429 = _5421[7:7];
    assign _5428 = _5421[6:6];
    assign _5427 = _5421[5:5];
    assign _5426 = _5421[4:4];
    assign _5425 = _5421[3:3];
    assign _5424 = _5421[2:2];
    assign _5423 = _5421[1:1];
    assign _5419 = _5411[7:7];
    assign _5418 = _5411[6:6];
    assign _5417 = _5411[5:5];
    assign _5416 = _5411[4:4];
    assign _5415 = _5411[3:3];
    assign _5414 = _5411[2:2];
    assign _5413 = _5411[1:1];
    assign _5615 = _2443 ? _2957 : _5614;
    assign _177 = _5615;
    always @(posedge _366) begin
        if (_364)
            _5614 <= _1473;
        else
            _5614 <= _177;
    end
    assign _178 = _5614;
    assign _4674 = _4486 == _3173;
    assign _4675 = _4483 & _4674;
    assign _4672 = 9'b000000000;
    always @(posedge _366) begin
        if (_364)
            _4676 <= _4672;
        else
            if (_4675)
                _4676 <= _4476;
    end
    assign _4668 = _4486 == _3167;
    assign _4669 = _4483 & _4668;
    always @(posedge _366) begin
        if (_364)
            _4670 <= _4672;
        else
            if (_4669)
                _4670 <= _4476;
    end
    assign _4662 = _4486 == _3161;
    assign _4663 = _4483 & _4662;
    always @(posedge _366) begin
        if (_364)
            _4664 <= _4672;
        else
            if (_4663)
                _4664 <= _4476;
    end
    assign _4656 = _4486 == _3155;
    assign _4657 = _4483 & _4656;
    always @(posedge _366) begin
        if (_364)
            _4658 <= _4672;
        else
            if (_4657)
                _4658 <= _4476;
    end
    assign _4650 = _4486 == _3149;
    assign _4651 = _4483 & _4650;
    always @(posedge _366) begin
        if (_364)
            _4652 <= _4672;
        else
            if (_4651)
                _4652 <= _4476;
    end
    assign _4644 = _4486 == _3143;
    assign _4645 = _4483 & _4644;
    always @(posedge _366) begin
        if (_364)
            _4646 <= _4672;
        else
            if (_4645)
                _4646 <= _4476;
    end
    assign _4638 = _4486 == _3137;
    assign _4639 = _4483 & _4638;
    always @(posedge _366) begin
        if (_364)
            _4640 <= _4672;
        else
            if (_4639)
                _4640 <= _4476;
    end
    assign _4632 = _4486 == _3131;
    assign _4633 = _4483 & _4632;
    always @(posedge _366) begin
        if (_364)
            _4634 <= _4672;
        else
            if (_4633)
                _4634 <= _4476;
    end
    assign _4626 = _4486 == _3125;
    assign _4627 = _4483 & _4626;
    always @(posedge _366) begin
        if (_364)
            _4628 <= _4672;
        else
            if (_4627)
                _4628 <= _4476;
    end
    assign _4620 = _4486 == _3119;
    assign _4621 = _4483 & _4620;
    always @(posedge _366) begin
        if (_364)
            _4622 <= _4672;
        else
            if (_4621)
                _4622 <= _4476;
    end
    assign _4614 = _4486 == _3113;
    assign _4615 = _4483 & _4614;
    always @(posedge _366) begin
        if (_364)
            _4616 <= _4672;
        else
            if (_4615)
                _4616 <= _4476;
    end
    assign _4608 = _4486 == _3107;
    assign _4609 = _4483 & _4608;
    always @(posedge _366) begin
        if (_364)
            _4610 <= _4672;
        else
            if (_4609)
                _4610 <= _4476;
    end
    assign _4602 = _4486 == _3101;
    assign _4603 = _4483 & _4602;
    always @(posedge _366) begin
        if (_364)
            _4604 <= _4672;
        else
            if (_4603)
                _4604 <= _4476;
    end
    assign _4596 = _4486 == _3095;
    assign _4597 = _4483 & _4596;
    always @(posedge _366) begin
        if (_364)
            _4598 <= _4672;
        else
            if (_4597)
                _4598 <= _4476;
    end
    assign _4590 = _4486 == _3089;
    assign _4591 = _4483 & _4590;
    always @(posedge _366) begin
        if (_364)
            _4592 <= _4672;
        else
            if (_4591)
                _4592 <= _4476;
    end
    assign _4584 = _4486 == _3083;
    assign _4585 = _4483 & _4584;
    always @(posedge _366) begin
        if (_364)
            _4586 <= _4672;
        else
            if (_4585)
                _4586 <= _4476;
    end
    assign _4578 = _4486 == _3077;
    assign _4579 = _4483 & _4578;
    always @(posedge _366) begin
        if (_364)
            _4580 <= _4672;
        else
            if (_4579)
                _4580 <= _4476;
    end
    assign _4572 = _4486 == _3071;
    assign _4573 = _4483 & _4572;
    always @(posedge _366) begin
        if (_364)
            _4574 <= _4672;
        else
            if (_4573)
                _4574 <= _4476;
    end
    assign _4566 = _4486 == _3065;
    assign _4567 = _4483 & _4566;
    always @(posedge _366) begin
        if (_364)
            _4568 <= _4672;
        else
            if (_4567)
                _4568 <= _4476;
    end
    assign _4560 = _4486 == _3059;
    assign _4561 = _4483 & _4560;
    always @(posedge _366) begin
        if (_364)
            _4562 <= _4672;
        else
            if (_4561)
                _4562 <= _4476;
    end
    assign _4554 = _4486 == _3053;
    assign _4555 = _4483 & _4554;
    always @(posedge _366) begin
        if (_364)
            _4556 <= _4672;
        else
            if (_4555)
                _4556 <= _4476;
    end
    assign _4548 = _4486 == _3047;
    assign _4549 = _4483 & _4548;
    always @(posedge _366) begin
        if (_364)
            _4550 <= _4672;
        else
            if (_4549)
                _4550 <= _4476;
    end
    assign _4542 = _4486 == _3041;
    assign _4543 = _4483 & _4542;
    always @(posedge _366) begin
        if (_364)
            _4544 <= _4672;
        else
            if (_4543)
                _4544 <= _4476;
    end
    assign _4536 = _4486 == _3035;
    assign _4537 = _4483 & _4536;
    always @(posedge _366) begin
        if (_364)
            _4538 <= _4672;
        else
            if (_4537)
                _4538 <= _4476;
    end
    assign _4530 = _4486 == _3029;
    assign _4531 = _4483 & _4530;
    always @(posedge _366) begin
        if (_364)
            _4532 <= _4672;
        else
            if (_4531)
                _4532 <= _4476;
    end
    assign _4524 = _4486 == _3023;
    assign _4525 = _4483 & _4524;
    always @(posedge _366) begin
        if (_364)
            _4526 <= _4672;
        else
            if (_4525)
                _4526 <= _4476;
    end
    assign _4518 = _4486 == _3017;
    assign _4519 = _4483 & _4518;
    always @(posedge _366) begin
        if (_364)
            _4520 <= _4672;
        else
            if (_4519)
                _4520 <= _4476;
    end
    assign _4512 = _4486 == _3011;
    assign _4513 = _4483 & _4512;
    always @(posedge _366) begin
        if (_364)
            _4514 <= _4672;
        else
            if (_4513)
                _4514 <= _4476;
    end
    assign _4506 = _4486 == _3005;
    assign _4507 = _4483 & _4506;
    always @(posedge _366) begin
        if (_364)
            _4508 <= _4672;
        else
            if (_4507)
                _4508 <= _4476;
    end
    assign _4500 = _4486 == _2999;
    assign _4501 = _4483 & _4500;
    always @(posedge _366) begin
        if (_364)
            _4502 <= _4672;
        else
            if (_4501)
                _4502 <= _4476;
    end
    assign _4494 = _4486 == _2993;
    assign _4495 = _4483 & _4494;
    always @(posedge _366) begin
        if (_364)
            _4496 <= _4672;
        else
            if (_4495)
                _4496 <= _4476;
    end
    assign _5617 = _4486 + _2993;
    assign _5618 = _4483 ? _5617 : _4486;
    assign _179 = _5618;
    always @(posedge _366) begin
        if (_364)
            _4486 <= _2987;
        else
            _4486 <= _179;
    end
    assign _4488 = _4486 == _2987;
    assign _4489 = _4483 & _4488;
    assign _5626 = _5625 ? g_byte_0 : _5623;
    assign _5624 = _5620 ? g_byte_0 : _5623;
    assign _5627 = _3777 ? _5626 : _5624;
    assign _180 = _5627;
    always @(posedge _366) begin
        if (_364)
            _5623 <= _1473;
        else
            _5623 <= _180;
    end
    assign _6137 = _3770 ? _5623 : g_byte_0;
    assign _5635 = _5634 ? f_eng_d : _5632;
    assign _5633 = _5629 ? f_eng_d : _5632;
    assign _5636 = _3841 ? _5635 : _5633;
    assign _5637 = _187 ? _5632 : _5636;
    assign _181 = _5637;
    always @(posedge _366) begin
        if (_364)
            _5632 <= _1473;
        else
            _5632 <= _181;
    end
    assign _4456 = f_rx_sr[0:0];
    assign _4458 = { _4456,
                     _1460 };
    assign _4454 = f_rx_sr[7:7];
    assign _4455 = { _1460,
                     _4454 };
    assign _4459 = f_rx_msb ? _4458 : _4455;
    assign _4449 = f_rx_sr[1:0];
    assign _4451 = { _4449,
                     _2904 };
    assign _4447 = f_rx_sr[7:6];
    assign _4448 = { _2904,
                     _4447 };
    assign _4452 = f_rx_msb ? _4451 : _4448;
    assign _4442 = f_rx_sr[2:0];
    assign _4444 = { _4442,
                     _2987 };
    assign _4440 = f_rx_sr[7:5];
    assign _4441 = { _2987,
                     _4440 };
    assign _4445 = f_rx_msb ? _4444 : _4441;
    assign _4435 = f_rx_sr[3:0];
    assign _4437 = { _4435,
                     _2391 };
    assign _4433 = f_rx_sr[7:4];
    assign _4434 = { _2391,
                     _4433 };
    assign _4438 = f_rx_msb ? _4437 : _4434;
    assign _4428 = f_rx_sr[4:0];
    assign _4430 = { _4428,
                     _1260 };
    assign _4426 = f_rx_sr[7:3];
    assign _4427 = { _1260,
                     _4426 };
    assign _4431 = f_rx_msb ? _4430 : _4427;
    assign _4421 = f_rx_sr[5:0];
    assign _4423 = { _4421,
                     _2831 };
    assign _4419 = f_rx_sr[7:2];
    assign _4420 = { _2831,
                     _4419 };
    assign _4424 = f_rx_msb ? _4423 : _4420;
    assign _4414 = f_rx_sr[6:0];
    assign _4416 = { _4414,
                     _1252 };
    assign _4412 = f_rx_sr[7:1];
    assign _4413 = { _1252,
                     _4412 };
    assign _4417 = f_rx_msb ? _4416 : _4413;
    assign _5641 = f_a_rx_op == _1465;
    assign _5643 = _5641 ? _3957 : f_rx_msb;
    assign _5639 = f_a_rx_op == _1464;
    assign _5645 = _5639 ? _1252 : _5643;
    assign _5646 = f_act_en ? _5645 : f_rx_msb;
    assign _182 = _5646;
    always @(posedge _366) begin
        if (_364)
            f_rx_msb <= _1252;
        else
            f_rx_msb <= _182;
    end
    assign _4410 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4405 = _2351 - f_rx_n;
    assign _4406 = _4405[2:0];
    always @* begin
        case (_4406)
        0:
            _4460 <= _4410;
        1:
            _4460 <= _4417;
        2:
            _4460 <= _4424;
        3:
            _4460 <= _4431;
        4:
            _4460 <= _4438;
        5:
            _4460 <= _4445;
        6:
            _4460 <= _4452;
        default:
            _4460 <= _4459;
        endcase
    end
    assign _5961 = _5954[3:0];
    assign _5960 = f_rx_sr[3:0];
    assign _5962 = { _5960,
                     _5961 };
    assign _5958 = _5954[1:0];
    assign _5957 = f_rx_sr[5:0];
    assign _5959 = { _5957,
                     _5958 };
    assign _5947 = _5649[4:3];
    assign _5945 = _2641 == _5650;
    assign _5948 = _5945 ? _5947 : _2831;
    always @* begin
        case (_5948)
        0:
            _5953 <= _2644;
        1:
            _5953 <= _2645;
        2:
            _5953 <= _2646;
        default:
            _5953 <= _1471;
        endcase
    end
    assign _5942 = _5940[7:4];
    assign _5943 = { _2391,
                     _5942 };
    assign _5938 = _5936[7:2];
    assign _5939 = { _2831,
                     _5938 };
    assign _5934 = _396[7:1];
    assign _5935 = { _1252,
                     _5934 };
    assign _5932 = _2641[0:0];
    assign _5936 = _5932 ? _5935 : _396;
    assign _5931 = _2641[1:1];
    assign _5940 = _5931 ? _5939 : _5936;
    assign _5930 = _2641[2:2];
    assign _5944 = _5930 ? _5943 : _5940;
    assign _5954 = _5944 & _5953;
    assign _5955 = _5954[0:0];
    assign _5929 = f_rx_sr[6:0];
    assign _5956 = { _5929,
                     _5955 };
    assign _5927 = _5649[4:3];
    assign _5925 = _2641 == _5650;
    assign _5928 = _5925 ? _5927 : _2831;
    always @* begin
        case (_5928)
        0:
            _5963 <= _5956;
        1:
            _5963 <= _5959;
        2:
            _5963 <= _5962;
        default:
            _5963 <= _5954;
        endcase
    end
    assign _5922 = _5915[3:0];
    assign _5921 = f_rx_sr[3:0];
    assign _5923 = { _5921,
                     _5922 };
    assign _5919 = _5915[1:0];
    assign _5918 = f_rx_sr[5:0];
    assign _5920 = { _5918,
                     _5919 };
    assign _5908 = _5649[4:3];
    assign _5906 = _2613 == _5650;
    assign _5909 = _5906 ? _5908 : _2831;
    always @* begin
        case (_5909)
        0:
            _5914 <= _2644;
        1:
            _5914 <= _2645;
        2:
            _5914 <= _2646;
        default:
            _5914 <= _1471;
        endcase
    end
    assign _5903 = _5901[7:4];
    assign _5904 = { _2391,
                     _5903 };
    assign _5899 = _5897[7:2];
    assign _5900 = { _2831,
                     _5899 };
    assign _5895 = _396[7:1];
    assign _5896 = { _1252,
                     _5895 };
    assign _5893 = _2613[0:0];
    assign _5897 = _5893 ? _5896 : _396;
    assign _5892 = _2613[1:1];
    assign _5901 = _5892 ? _5900 : _5897;
    assign _5891 = _2613[2:2];
    assign _5905 = _5891 ? _5904 : _5901;
    assign _5915 = _5905 & _5914;
    assign _5916 = _5915[0:0];
    assign _5890 = f_rx_sr[6:0];
    assign _5917 = { _5890,
                     _5916 };
    assign _5888 = _5649[4:3];
    assign _5886 = _2613 == _5650;
    assign _5889 = _5886 ? _5888 : _2831;
    always @* begin
        case (_5889)
        0:
            _5924 <= _5917;
        1:
            _5924 <= _5920;
        2:
            _5924 <= _5923;
        default:
            _5924 <= _5915;
        endcase
    end
    assign _5883 = _5876[3:0];
    assign _5882 = f_rx_sr[3:0];
    assign _5884 = { _5882,
                     _5883 };
    assign _5880 = _5876[1:0];
    assign _5879 = f_rx_sr[5:0];
    assign _5881 = { _5879,
                     _5880 };
    assign _5869 = _5649[4:3];
    assign _5867 = _2585 == _5650;
    assign _5870 = _5867 ? _5869 : _2831;
    always @* begin
        case (_5870)
        0:
            _5875 <= _2644;
        1:
            _5875 <= _2645;
        2:
            _5875 <= _2646;
        default:
            _5875 <= _1471;
        endcase
    end
    assign _5864 = _5862[7:4];
    assign _5865 = { _2391,
                     _5864 };
    assign _5860 = _5858[7:2];
    assign _5861 = { _2831,
                     _5860 };
    assign _5856 = _396[7:1];
    assign _5857 = { _1252,
                     _5856 };
    assign _5854 = _2585[0:0];
    assign _5858 = _5854 ? _5857 : _396;
    assign _5853 = _2585[1:1];
    assign _5862 = _5853 ? _5861 : _5858;
    assign _5852 = _2585[2:2];
    assign _5866 = _5852 ? _5865 : _5862;
    assign _5876 = _5866 & _5875;
    assign _5877 = _5876[0:0];
    assign _5851 = f_rx_sr[6:0];
    assign _5878 = { _5851,
                     _5877 };
    assign _5849 = _5649[4:3];
    assign _5847 = _2585 == _5650;
    assign _5850 = _5847 ? _5849 : _2831;
    always @* begin
        case (_5850)
        0:
            _5885 <= _5878;
        1:
            _5885 <= _5881;
        2:
            _5885 <= _5884;
        default:
            _5885 <= _5876;
        endcase
    end
    assign _5844 = _5837[3:0];
    assign _5843 = f_rx_sr[3:0];
    assign _5845 = { _5843,
                     _5844 };
    assign _5841 = _5837[1:0];
    assign _5840 = f_rx_sr[5:0];
    assign _5842 = { _5840,
                     _5841 };
    assign _5830 = _5649[4:3];
    assign _5828 = _2557 == _5650;
    assign _5831 = _5828 ? _5830 : _2831;
    always @* begin
        case (_5831)
        0:
            _5836 <= _2644;
        1:
            _5836 <= _2645;
        2:
            _5836 <= _2646;
        default:
            _5836 <= _1471;
        endcase
    end
    assign _5825 = _5823[7:4];
    assign _5826 = { _2391,
                     _5825 };
    assign _5821 = _5819[7:2];
    assign _5822 = { _2831,
                     _5821 };
    assign _5817 = _396[7:1];
    assign _5818 = { _1252,
                     _5817 };
    assign _5815 = _2557[0:0];
    assign _5819 = _5815 ? _5818 : _396;
    assign _5814 = _2557[1:1];
    assign _5823 = _5814 ? _5822 : _5819;
    assign _5813 = _2557[2:2];
    assign _5827 = _5813 ? _5826 : _5823;
    assign _5837 = _5827 & _5836;
    assign _5838 = _5837[0:0];
    assign _5812 = f_rx_sr[6:0];
    assign _5839 = { _5812,
                     _5838 };
    assign _5810 = _5649[4:3];
    assign _5808 = _2557 == _5650;
    assign _5811 = _5808 ? _5810 : _2831;
    always @* begin
        case (_5811)
        0:
            _5846 <= _5839;
        1:
            _5846 <= _5842;
        2:
            _5846 <= _5845;
        default:
            _5846 <= _5837;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5964 <= _5846;
        1:
            _5964 <= _5885;
        2:
            _5964 <= _5924;
        default:
            _5964 <= _5963;
        endcase
    end
    assign _5804 = f_rx_sr[7:4];
    assign _5803 = _5796[3:0];
    assign _5805 = { _5803,
                     _5804 };
    assign _5801 = f_rx_sr[7:2];
    assign _5800 = _5796[1:0];
    assign _5802 = { _5800,
                     _5801 };
    assign _5798 = f_rx_sr[7:1];
    assign _5789 = _5649[4:3];
    assign _5787 = _2641 == _5650;
    assign _5790 = _5787 ? _5789 : _2831;
    always @* begin
        case (_5790)
        0:
            _5795 <= _2644;
        1:
            _5795 <= _2645;
        2:
            _5795 <= _2646;
        default:
            _5795 <= _1471;
        endcase
    end
    assign _5784 = _5782[7:4];
    assign _5785 = { _2391,
                     _5784 };
    assign _5780 = _5778[7:2];
    assign _5781 = { _2831,
                     _5780 };
    assign _5776 = _396[7:1];
    assign _5777 = { _1252,
                     _5776 };
    assign _5774 = _2641[0:0];
    assign _5778 = _5774 ? _5777 : _396;
    assign _5773 = _2641[1:1];
    assign _5782 = _5773 ? _5781 : _5778;
    assign _5772 = _2641[2:2];
    assign _5786 = _5772 ? _5785 : _5782;
    assign _5796 = _5786 & _5795;
    assign _5797 = _5796[0:0];
    assign _5799 = { _5797,
                     _5798 };
    assign _5770 = _5649[4:3];
    assign _5768 = _2641 == _5650;
    assign _5771 = _5768 ? _5770 : _2831;
    always @* begin
        case (_5771)
        0:
            _5806 <= _5799;
        1:
            _5806 <= _5802;
        2:
            _5806 <= _5805;
        default:
            _5806 <= _5796;
        endcase
    end
    assign _5765 = f_rx_sr[7:4];
    assign _5764 = _5757[3:0];
    assign _5766 = { _5764,
                     _5765 };
    assign _5762 = f_rx_sr[7:2];
    assign _5761 = _5757[1:0];
    assign _5763 = { _5761,
                     _5762 };
    assign _5759 = f_rx_sr[7:1];
    assign _5750 = _5649[4:3];
    assign _5748 = _2613 == _5650;
    assign _5751 = _5748 ? _5750 : _2831;
    always @* begin
        case (_5751)
        0:
            _5756 <= _2644;
        1:
            _5756 <= _2645;
        2:
            _5756 <= _2646;
        default:
            _5756 <= _1471;
        endcase
    end
    assign _5745 = _5743[7:4];
    assign _5746 = { _2391,
                     _5745 };
    assign _5741 = _5739[7:2];
    assign _5742 = { _2831,
                     _5741 };
    assign _5737 = _396[7:1];
    assign _5738 = { _1252,
                     _5737 };
    assign _5735 = _2613[0:0];
    assign _5739 = _5735 ? _5738 : _396;
    assign _5734 = _2613[1:1];
    assign _5743 = _5734 ? _5742 : _5739;
    assign _5733 = _2613[2:2];
    assign _5747 = _5733 ? _5746 : _5743;
    assign _5757 = _5747 & _5756;
    assign _5758 = _5757[0:0];
    assign _5760 = { _5758,
                     _5759 };
    assign _5731 = _5649[4:3];
    assign _5729 = _2613 == _5650;
    assign _5732 = _5729 ? _5731 : _2831;
    always @* begin
        case (_5732)
        0:
            _5767 <= _5760;
        1:
            _5767 <= _5763;
        2:
            _5767 <= _5766;
        default:
            _5767 <= _5757;
        endcase
    end
    assign _5726 = f_rx_sr[7:4];
    assign _5725 = _5718[3:0];
    assign _5727 = { _5725,
                     _5726 };
    assign _5723 = f_rx_sr[7:2];
    assign _5722 = _5718[1:0];
    assign _5724 = { _5722,
                     _5723 };
    assign _5720 = f_rx_sr[7:1];
    assign _5711 = _5649[4:3];
    assign _5709 = _2585 == _5650;
    assign _5712 = _5709 ? _5711 : _2831;
    always @* begin
        case (_5712)
        0:
            _5717 <= _2644;
        1:
            _5717 <= _2645;
        2:
            _5717 <= _2646;
        default:
            _5717 <= _1471;
        endcase
    end
    assign _5706 = _5704[7:4];
    assign _5707 = { _2391,
                     _5706 };
    assign _5702 = _5700[7:2];
    assign _5703 = { _2831,
                     _5702 };
    assign _5698 = _396[7:1];
    assign _5699 = { _1252,
                     _5698 };
    assign _5696 = _2585[0:0];
    assign _5700 = _5696 ? _5699 : _396;
    assign _5695 = _2585[1:1];
    assign _5704 = _5695 ? _5703 : _5700;
    assign _5694 = _2585[2:2];
    assign _5708 = _5694 ? _5707 : _5704;
    assign _5718 = _5708 & _5717;
    assign _5719 = _5718[0:0];
    assign _5721 = { _5719,
                     _5720 };
    assign _5692 = _5649[4:3];
    assign _5690 = _2585 == _5650;
    assign _5693 = _5690 ? _5692 : _2831;
    always @* begin
        case (_5693)
        0:
            _5728 <= _5721;
        1:
            _5728 <= _5724;
        2:
            _5728 <= _5727;
        default:
            _5728 <= _5718;
        endcase
    end
    assign _5687 = f_rx_sr[7:4];
    assign _5686 = _5679[3:0];
    assign _5688 = { _5686,
                     _5687 };
    assign _5684 = f_rx_sr[7:2];
    assign _5683 = _5679[1:0];
    assign _5685 = { _5683,
                     _5684 };
    assign _5681 = f_rx_sr[7:1];
    assign _5672 = _5649[4:3];
    assign _5670 = _2557 == _5650;
    assign _5673 = _5670 ? _5672 : _2831;
    always @* begin
        case (_5673)
        0:
            _5678 <= _2644;
        1:
            _5678 <= _2645;
        2:
            _5678 <= _2646;
        default:
            _5678 <= _1471;
        endcase
    end
    assign _5667 = _5665[7:4];
    assign _5668 = { _2391,
                     _5667 };
    assign _5663 = _5661[7:2];
    assign _5664 = { _2831,
                     _5663 };
    assign _5659 = _396[7:1];
    assign _5660 = { _1252,
                     _5659 };
    assign _5657 = _2557[0:0];
    assign _5661 = _5657 ? _5660 : _396;
    assign _5656 = _2557[1:1];
    assign _5665 = _5656 ? _5664 : _5661;
    assign _5655 = _2557[2:2];
    assign _5669 = _5655 ? _5668 : _5665;
    assign _5679 = _5669 & _5678;
    assign _5680 = _5679[0:0];
    assign _5682 = { _5680,
                     _5681 };
    assign _5653 = _5649[4:3];
    assign _5651 = _2557 == _5650;
    assign _5654 = _5651 ? _5653 : _2831;
    always @* begin
        case (_5654)
        0:
            _5689 <= _5682;
        1:
            _5689 <= _5685;
        2:
            _5689 <= _5688;
        default:
            _5689 <= _5679;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5807 <= _5689;
        1:
            _5807 <= _5728;
        2:
            _5807 <= _5767;
        default:
            _5807 <= _5806;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5965 <= f_rx_sr;
        1:
            _5965 <= _5807;
        2:
            _5965 <= _5964;
        default:
            _5965 <= f_rx_sr;
        endcase
    end
    assign _5966 = f_act_en ? _5965 : f_rx_sr;
    assign _183 = _5966;
    always @(posedge _366) begin
        if (_364)
            f_rx_sr <= _1473;
        else
            f_rx_sr <= _183;
    end
    assign _4461 = f_partial ? _4460 : f_rx_sr;
    always @(posedge _366) begin
        if (_364)
            f_eng_d <= _1473;
        else
            f_eng_d <= _4461;
    end
    assign _5634 = f_eng_wait & f_eng_push;
    assign _6127 = _5634 ? f_eng_wait : _1252;
    assign _5628 = ~ f_eng_wait;
    assign _5629 = _5628 & f_eng_push;
    assign _6125 = _5629 ? _3957 : f_eng_wait;
    assign _6114 = _6112[3:0];
    assign _6105 = _5649[4:3];
    assign _6103 = _2641 == _5650;
    assign _6106 = _6103 ? _6105 : _2831;
    always @* begin
        case (_6106)
        0:
            _6111 <= _2993;
        1:
            _6111 <= _2999;
        2:
            _6111 <= _3011;
        default:
            _6111 <= _3035;
        endcase
    end
    assign _6102 = { gnd,
                     f_rx_n };
    assign _6112 = _6102 + _6111;
    assign _6113 = _3035 < _6112;
    assign _6116 = _6113 ? _2351 : _6114;
    assign _6098 = _6096[3:0];
    assign _6089 = _5649[4:3];
    assign _6087 = _2613 == _5650;
    assign _6090 = _6087 ? _6089 : _2831;
    always @* begin
        case (_6090)
        0:
            _6095 <= _2993;
        1:
            _6095 <= _2999;
        2:
            _6095 <= _3011;
        default:
            _6095 <= _3035;
        endcase
    end
    assign _6086 = { gnd,
                     f_rx_n };
    assign _6096 = _6086 + _6095;
    assign _6097 = _3035 < _6096;
    assign _6100 = _6097 ? _2351 : _6098;
    assign _6082 = _6080[3:0];
    assign _6073 = _5649[4:3];
    assign _6071 = _2585 == _5650;
    assign _6074 = _6071 ? _6073 : _2831;
    always @* begin
        case (_6074)
        0:
            _6079 <= _2993;
        1:
            _6079 <= _2999;
        2:
            _6079 <= _3011;
        default:
            _6079 <= _3035;
        endcase
    end
    assign _6070 = { gnd,
                     f_rx_n };
    assign _6080 = _6070 + _6079;
    assign _6081 = _3035 < _6080;
    assign _6084 = _6081 ? _2351 : _6082;
    assign _6066 = _6064[3:0];
    assign _6057 = _5649[4:3];
    assign _6055 = _2557 == _5650;
    assign _6058 = _6055 ? _6057 : _2831;
    always @* begin
        case (_6058)
        0:
            _6063 <= _2993;
        1:
            _6063 <= _2999;
        2:
            _6063 <= _3011;
        default:
            _6063 <= _3035;
        endcase
    end
    assign _6054 = { gnd,
                     f_rx_n };
    assign _6064 = _6054 + _6063;
    assign _6065 = _3035 < _6064;
    assign _6068 = _6065 ? _2351 : _6066;
    always @* begin
        case (f_winner)
        0:
            _6117 <= _6068;
        1:
            _6117 <= _6084;
        2:
            _6117 <= _6100;
        default:
            _6117 <= _6116;
        endcase
    end
    assign _6048 = _6046[3:0];
    assign _6039 = _5649[4:3];
    assign _6037 = _2641 == _5650;
    assign _6040 = _6037 ? _6039 : _2831;
    always @* begin
        case (_6040)
        0:
            _6045 <= _2993;
        1:
            _6045 <= _2999;
        2:
            _6045 <= _3011;
        default:
            _6045 <= _3035;
        endcase
    end
    assign _6036 = { gnd,
                     f_rx_n };
    assign _6046 = _6036 + _6045;
    assign _6047 = _3035 < _6046;
    assign _6050 = _6047 ? _2351 : _6048;
    assign _6032 = _6030[3:0];
    assign _6023 = _5649[4:3];
    assign _6021 = _2613 == _5650;
    assign _6024 = _6021 ? _6023 : _2831;
    always @* begin
        case (_6024)
        0:
            _6029 <= _2993;
        1:
            _6029 <= _2999;
        2:
            _6029 <= _3011;
        default:
            _6029 <= _3035;
        endcase
    end
    assign _6020 = { gnd,
                     f_rx_n };
    assign _6030 = _6020 + _6029;
    assign _6031 = _3035 < _6030;
    assign _6034 = _6031 ? _2351 : _6032;
    assign _6016 = _6014[3:0];
    assign _6007 = _5649[4:3];
    assign _6005 = _2585 == _5650;
    assign _6008 = _6005 ? _6007 : _2831;
    always @* begin
        case (_6008)
        0:
            _6013 <= _2993;
        1:
            _6013 <= _2999;
        2:
            _6013 <= _3011;
        default:
            _6013 <= _3035;
        endcase
    end
    assign _6004 = { gnd,
                     f_rx_n };
    assign _6014 = _6004 + _6013;
    assign _6015 = _3035 < _6014;
    assign _6018 = _6015 ? _2351 : _6016;
    assign _6000 = _5998[3:0];
    assign _5991 = _5649[4:3];
    assign _5979 = _1451[4:0];
    assign _5975 = _1521[3:0];
    assign _5977 = _5975 == _2331;
    assign _5972 = _1521[4:4];
    assign _5973 = ~ _5972;
    assign _5970 = _1521[5:5];
    assign _5968 = _1435 == _1260;
    assign _5969 = _1434 & _5968;
    assign _5971 = _5969 & _5970;
    assign _5974 = _5971 & _5973;
    assign _5978 = _5974 & _5977;
    assign _5980 = _5978 ? _5979 : _5649;
    assign _184 = _5980;
    always @(posedge _366) begin
        if (_364)
            _5649 <= _2987;
        else
            _5649 <= _184;
    end
    assign _5650 = _5649[2:0];
    assign _5989 = _2557 == _5650;
    assign _5992 = _5989 ? _5991 : _2831;
    always @* begin
        case (_5992)
        0:
            _5997 <= _2993;
        1:
            _5997 <= _2999;
        2:
            _5997 <= _3011;
        default:
            _5997 <= _3035;
        endcase
    end
    assign _5988 = { gnd,
                     f_rx_n };
    assign _5998 = _5988 + _5997;
    assign _5999 = _3035 < _5998;
    assign _6002 = _5999 ? _2351 : _6000;
    always @* begin
        case (f_winner)
        0:
            _6051 <= _6002;
        1:
            _6051 <= _6018;
        2:
            _6051 <= _6034;
        default:
            _6051 <= _6050;
        endcase
    end
    assign _5984 = f_a_rx_op == _1523;
    assign _5986 = _5984 ? _2391 : f_rx_n;
    assign _5982 = f_a_rx_op == _1465;
    assign _6052 = _5982 ? _6051 : _5986;
    assign _5981 = f_a_rx_op == _1464;
    assign _6118 = _5981 ? _6117 : _6052;
    assign _6119 = f_act_en ? _6118 : f_rx_n;
    assign _185 = _6119;
    always @(posedge _366) begin
        if (_364)
            f_rx_n <= _2391;
        else
            f_rx_n <= _185;
    end
    assign _3828 = f_rx_n == _2391;
    assign _3829 = ~ _3828;
    assign _2641 = _887[102:100];
    assign _2613 = _881[102:100];
    assign _2585 = _875[102:100];
    assign _2557 = _389[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2557;
        1:
            f_w_rx_pin <= _2585;
        2:
            f_w_rx_pin <= _2613;
        default:
            f_w_rx_pin <= _2641;
        endcase
    end
    assign _3821 = f_w_rx_pin[0:0];
    assign _3819 = ~ f_entry_now;
    assign f_partial = _3819 & _3821;
    assign _3823 = ~ f_partial;
    assign _3830 = _3823 | _3829;
    assign _2637 = _887[97:96];
    assign _2609 = _881[97:96];
    assign _2581 = _875[97:96];
    assign _2553 = _389[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2553;
        1:
            f_w_rx_op <= _2581;
        2:
            f_w_rx_op <= _2609;
        default:
            f_w_rx_op <= _2637;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2831 : f_w_rx_op;
    assign _3817 = f_a_rx_op == _1523;
    assign _3818 = f_act_en & _3817;
    assign _3831 = _3818 & _3830;
    always @(posedge _366) begin
        if (_364)
            f_eng_push <= _1252;
        else
            f_eng_push <= _3831;
    end
    assign _3840 = f_eng_wait | f_eng_push;
    assign _3837 = _3770 | _3773;
    assign _3838 = ~ _3837;
    assign _3836 = ~ _3734;
    assign _3839 = _3836 & _3838;
    assign _3841 = _3839 & _3840;
    assign _6128 = _3841 ? _6127 : _6125;
    assign _5198 = _1384[6:6];
    always @(posedge _366) begin
        if (_364)
            _6122 <= _1252;
        else
            _6122 <= f_viol_now;
    end
    assign _186 = _6122;
    assign _6123 = _186 & _5198;
    assign _187 = _6123;
    assign _6130 = _187 ? _1252 : _6128;
    assign _188 = _6130;
    always @(posedge _366) begin
        if (_364)
            f_eng_wait <= _1252;
        else
            f_eng_wait <= _188;
    end
    assign _6136 = f_eng_wait ? _5632 : f_eng_d;
    assign _5625 = _3770 & _3773;
    assign _6134 = _5625 ? _3770 : _1252;
    assign _3771 = _1848 & _1586;
    assign _3772 = ~ _3771;
    assign _3773 = _1890 & _3772;
    assign _5619 = ~ _3770;
    assign _5620 = _5619 & _3773;
    assign _6132 = _5620 ? _3957 : _3770;
    assign _6135 = _3777 ? _6134 : _6132;
    assign _189 = _6135;
    always @(posedge _366) begin
        if (_364)
            _3770 <= _1252;
        else
            _3770 <= _189;
    end
    assign _3776 = _3770 | _3773;
    assign _3775 = ~ _3734;
    assign _3777 = _3775 & _3776;
    assign _6138 = _3777 ? _6137 : _6136;
    assign _6139 = _3734 ? g_byte : _6138;
    assign _190 = _6139;
    assign _191 = _190;
    assign _4475 = { gnd,
                     _191 };
    assign _6140 = _5341 ? _1451 : _4473;
    assign _192 = _6140;
    always @(posedge _366) begin
        if (_364)
            _4473 <= _1473;
        else
            _4473 <= _192;
    end
    assign _6141 = _1521[15:15];
    assign _5340 = _1435 == _3698;
    assign _5341 = _1434 & _5340;
    assign _6142 = _5341 ? _6141 : _4470;
    assign _193 = _6142;
    always @(posedge _366) begin
        if (_364)
            _4470 <= _1252;
        else
            _4470 <= _193;
    end
    assign _4474 = { _4470,
                     _4473 };
    assign _4476 = _308 ? _4475 : _4474;
    always @(posedge _366) begin
        if (_364)
            _4490 <= _4672;
        else
            if (_4489)
                _4490 <= _4476;
    end
    assign _6958 = _4467 + _2993;
    assign _6955 = ~ f_tx_empty;
    assign _3948 = ~ _1586;
    assign _3949 = _1848 & _3948;
    assign _3950 = ~ _3949;
    assign _3951 = _3947 & _3950;
    assign _3932 = ~ _1960;
    assign _3933 = _2219 & _3932;
    assign _3934 = ~ _3933;
    assign _3930 = ~ _3929;
    assign _3923 = g_bitpos == _1260;
    assign _2165 = _2157[4:2];
    assign _6562 = g_run + _3680;
    assign _6563 = _4024 ? _6562 : _1260;
    assign _6558 = g_run + _3680;
    assign _6554 = _4024 == g_last;
    assign _6552 = g_run == _1260;
    assign _6553 = ~ _6552;
    assign _6555 = _6553 & _6554;
    assign _6559 = _6555 ? _6558 : _3680;
    assign _6550 = _2158 == _1465;
    assign _6564 = _6550 ? _6563 : _6559;
    assign _6565 = _4033 ? _6548 : _6564;
    assign _6544 = g_run + _3680;
    assign _6545 = _5375 ? _6544 : _1260;
    assign _6540 = g_run + _3680;
    assign _6536 = _5375 == g_last;
    assign _6534 = g_run == _1260;
    assign _6535 = ~ _6534;
    assign _6537 = _6535 & _6536;
    assign _6541 = _6537 ? _6540 : _3680;
    assign _6532 = _2158 == _1465;
    assign _6546 = _6532 ? _6545 : _6541;
    assign _6162 = _6161 ? _6159 : g_lim_0;
    assign _6163 = g_len_cap_0 ? _6162 : g_lim_0;
    assign _194 = _6163;
    always @(posedge _366) begin
        if (_364)
            g_lim_0 <= _1473;
        else
            g_lim_0 <= _194;
    end
    assign _2187 = { _1473,
                     g_lim_0 };
    assign _6171 = _303[0:0];
    assign _6172 = ~ _6171;
    assign _6167 = _1521[4:0];
    assign _6169 = _6167 == _3107;
    assign _6164 = _1521[5:5];
    assign _6166 = _6164 == _1252;
    assign _6170 = _6166 & _6169;
    assign _6173 = _6170 & _6172;
    assign _6174 = _6173 ? _1451 : _2181;
    assign _6175 = _4200 ? _6174 : _2181;
    assign _195 = _6175;
    always @(posedge _366) begin
        if (_364)
            _2181 <= _1473;
        else
            _2181 <= _195;
    end
    assign _6183 = _303[0:0];
    assign _6184 = ~ _6183;
    assign _6179 = _1521[4:0];
    assign _6181 = _6179 == _3113;
    assign _6176 = _1521[5:5];
    assign _6178 = _6176 == _1252;
    assign _6182 = _6178 & _6181;
    assign _6185 = _6182 & _6184;
    assign _6186 = _6185 ? _1451 : _2178;
    assign _6187 = _4200 ? _6186 : _2178;
    assign _196 = _6187;
    always @(posedge _366) begin
        if (_364)
            _2178 <= _1473;
        else
            _2178 <= _196;
    end
    assign _2182 = { _2178,
                     _2181 };
    assign _5042 = g_sr_0[14:0];
    assign _5043 = { _5042,
                     _4024 };
    assign _6188 = _2168 ? _5043 : g_sr_0;
    assign _6189 = _4033 ? g_sr_0 : _6188;
    assign _6190 = _2154 ? _6189 : g_sr_0;
    assign _6192 = _3985 ? _1364 : _6190;
    assign _197 = _6192;
    always @(posedge _366) begin
        if (_364)
            g_sr_0 <= _1364;
        else
            g_sr_0 <= _197;
    end
    assign _6154 = g_sr_0[3:0];
    assign _6200 = _303[0:0];
    assign _6201 = ~ _6200;
    assign _6196 = _1521[4:0];
    assign _6198 = _6196 == _3125;
    assign _6193 = _1521[5:5];
    assign _6195 = _6193 == _1252;
    assign _6199 = _6195 & _6198;
    assign _6202 = _6199 & _6201;
    assign _6203 = _6202 ? _1451 : _6152;
    assign _6204 = _4200 ? _6203 : _6152;
    assign _198 = _6204;
    always @(posedge _366) begin
        if (_364)
            _6152 <= _1473;
        else
            _6152 <= _198;
    end
    assign _6153 = _6152[3:0];
    assign _6155 = _6153 < _6154;
    assign _6156 = _6155 ? _6153 : _6154;
    assign _6158 = { _1252,
                     _6156,
                     _1260 };
    assign _2199 = _2198[5:0];
    assign _6148 = { _2831,
                     _2199 };
    assign _6159 = _6148 + _6158;
    assign _6160 = { _1473,
                     _6159 };
    assign _6161 = _6160 < _2182;
    assign _6230 = _6161 ? _3957 : g_len_known_0;
    assign _6212 = g_cnt[5:0];
    assign _6217 = _6212 == _6216;
    assign _6208 = g_cnt[15:6];
    assign _6210 = _6208 == _1264;
    assign _6206 = ~ _5037;
    assign _6205 = _2198[7:7];
    assign _6207 = _6205 & _6206;
    assign _6211 = _6207 & _6210;
    assign _6218 = _6211 & _6217;
    assign _6220 = _6218 ? _3957 : g_len_cap_0;
    assign _6221 = _2190 ? _6220 : g_len_cap_0;
    assign _6222 = _2168 ? _6221 : g_len_cap_0;
    assign _6223 = _4033 ? g_len_cap_0 : _6222;
    assign _6224 = _2154 ? _6223 : g_len_cap_0;
    assign _6226 = g_len_cap_0 ? _1252 : _6224;
    assign _6228 = _3985 ? _1252 : _6226;
    assign _199 = _6228;
    always @(posedge _366) begin
        if (_364)
            g_len_cap_0 <= _1252;
        else
            g_len_cap_0 <= _199;
    end
    assign _6231 = g_len_cap_0 ? _6230 : g_len_known_0;
    assign _6233 = _3985 ? _1252 : _6231;
    assign _200 = _6233;
    always @(posedge _366) begin
        if (_364)
            g_len_known_0 <= _1252;
        else
            g_len_known_0 <= _200;
    end
    assign _2188 = g_len_known_0 ? _2187 : _2182;
    assign _6524 = g_cnt + _7704;
    assign _6525 = _2190 ? _6524 : _6522;
    assign _6526 = _2168 ? _6525 : _6522;
    assign _6499 = _4033 ? _6498 : _4024;
    assign _5372 = _5364[7:7];
    assign _5371 = _5364[6:6];
    assign _5370 = _5364[5:5];
    assign _5369 = _5364[4:4];
    assign _5368 = _5364[3:3];
    assign _5367 = _5364[2:2];
    assign _5366 = _5364[1:1];
    assign _5362 = _5354[7:7];
    assign _5361 = _5354[6:6];
    assign _5360 = _5354[5:5];
    assign _5359 = _5354[4:4];
    assign _5358 = _5354[3:3];
    assign _5357 = _5354[2:2];
    assign _5356 = _5354[1:1];
    assign _2956 = _339[127:120];
    assign _2955 = _339[119:112];
    assign _2954 = _339[111:104];
    assign _2953 = _339[103:96];
    assign _2952 = _339[95:88];
    assign _2951 = _339[87:80];
    assign _2950 = _339[79:72];
    assign _2949 = _339[71:64];
    assign _2948 = _339[63:56];
    assign _2947 = _339[55:48];
    assign _2946 = _339[47:40];
    assign _2945 = _339[39:32];
    assign _2944 = _339[31:24];
    assign _2943 = _339[23:16];
    assign _2942 = _339[15:8];
    assign _2941 = _339[7:0];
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
    assign _6234 = f_pkt_addr0[11:0];
    assign _6235 = f_pkt_acc0 ? _6234 : f_pkt_wa0;
    assign _201 = _6235;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wa0 <= _1480;
        else
            f_pkt_wa0 <= _201;
    end
    assign _2477 = f_pkt_tx_req0 ? _2476 : f_pkt_wa0;
    assign _2473 = f_pkt_addr1[11:0];
    assign _6236 = f_pkt_addr1[11:0];
    assign _6237 = f_pkt_acc1 ? _6236 : f_pkt_wa1;
    assign _202 = _6237;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wa1 <= _1480;
        else
            f_pkt_wa1 <= _202;
    end
    assign _2474 = f_pkt_tx_req1 ? _2473 : f_pkt_wa1;
    assign _6238 = _1573 ? _1559 : _2312;
    assign _203 = _6238;
    always @(posedge _366) begin
        if (_364)
            _2312 <= _1480;
        else
            _2312 <= _203;
    end
    assign _2475 = f_pkt_g1 ? _2474 : _2312;
    assign _2478 = f_pkt_g0 ? _2477 : _2475;
    assign _2479 = f_rmw_go ? _2313 : _2478;
    assign _6239 = _2479[3:0];
    assign _204 = _6239;
    always @(posedge _366) begin
        if (_364)
            _2940 <= _2391;
        else
            _2940 <= _204;
    end
    always @* begin
        case (_2940)
        0:
            _2957 <= _2941;
        1:
            _2957 <= _2942;
        2:
            _2957 <= _2943;
        3:
            _2957 <= _2944;
        4:
            _2957 <= _2945;
        5:
            _2957 <= _2946;
        6:
            _2957 <= _2947;
        7:
            _2957 <= _2948;
        8:
            _2957 <= _2949;
        9:
            _2957 <= _2950;
        10:
            _2957 <= _2951;
        11:
            _2957 <= _2952;
        12:
            _2957 <= _2953;
        13:
            _2957 <= _2954;
        14:
            _2957 <= _2955;
        default:
            _2957 <= _2956;
        endcase
    end
    assign _6243 = _2417 ? _2957 : _6242;
    assign _205 = _6243;
    always @(posedge _366) begin
        if (_364)
            _6242 <= _1473;
        else
            _6242 <= _205;
    end
    assign _206 = _6242;
    assign _5349 = ~ _1960;
    assign _5350 = _2219 & _5349;
    assign _5351 = _5350 ? _206 : _4678;
    assign _207 = _2412;
    assign _3928 = ~ _207;
    assign _3926 = ~ _1960;
    assign _3927 = _2219 & _3926;
    assign _3929 = _3927 ? _3928 : f_tx_empty;
    assign _5353 = _3929 ? _1471 : _5351;
    assign _6250 = g_byte[7:1];
    assign _6251 = { _4024,
                     _6250 };
    assign _6248 = g_byte[6:0];
    assign _6249 = { _6248,
                     _4024 };
    assign _6252 = _5348 ? _6251 : _6249;
    assign _6253 = _2203 ? _6252 : _6247;
    assign _6254 = _2190 ? _6253 : _6247;
    assign _6255 = _2168 ? _6254 : _6247;
    assign _6256 = _4033 ? _6247 : _6255;
    assign _6244 = g_data_left ? _5354 : g_byte;
    assign _6245 = _2167 ? g_byte : _6244;
    assign _6246 = _2243 ? _6245 : g_byte;
    assign _6247 = _2235 ? _6246 : g_byte;
    assign _6257 = _2154 ? _6256 : _6247;
    assign _208 = _6257;
    always @(posedge _366) begin
        if (_364)
            g_byte <= _1473;
        else
            g_byte <= _208;
    end
    assign _5354 = _3924 ? _5353 : g_byte;
    assign _5355 = _5354[0:0];
    assign _5363 = { _5355,
                     _5356,
                     _5357,
                     _5358,
                     _5359,
                     _5360,
                     _5361,
                     _5362 };
    assign _5348 = _1959[5:5];
    assign _5364 = _5348 ? _5354 : _5363;
    assign _5365 = _5364[0:0];
    assign _6265 = g_bitpos + _3680;
    assign _6266 = _2203 ? _6265 : _6263;
    assign _6267 = _2190 ? _6266 : _6263;
    assign _6268 = _2168 ? _6267 : _6263;
    assign _6269 = _4033 ? _6263 : _6268;
    assign _6259 = g_bitpos + _3680;
    assign _6260 = g_data_left ? _6259 : g_bitpos;
    assign _6261 = _2167 ? g_bitpos : _6260;
    assign _6262 = _2243 ? _6261 : g_bitpos;
    assign _6263 = _2235 ? _6262 : g_bitpos;
    assign _6270 = _2154 ? _6269 : _6263;
    assign _6272 = _3985 ? _1260 : _6270;
    assign _209 = _6272;
    always @(posedge _366) begin
        if (_364)
            g_bitpos <= _1260;
        else
            g_bitpos <= _209;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5373 <= _5365;
        1:
            _5373 <= _5366;
        2:
            _5373 <= _5367;
        3:
            _5373 <= _5368;
        4:
            _5373 <= _5369;
        5:
            _5373 <= _5370;
        6:
            _5373 <= _5371;
        default:
            _5373 <= _5372;
        endcase
    end
    assign _5131 = _1959[7:7];
    assign _6283 = _303[0:0];
    assign _6284 = ~ _6283;
    assign _6279 = _1521[4:0];
    assign _6281 = _6279 == _3059;
    assign _6276 = _1521[5:5];
    assign _6278 = _6276 == _1252;
    assign _6282 = _6278 & _6281;
    assign _6285 = _6282 & _6284;
    assign _6286 = _6285 ? _1451 : _6275;
    assign _6287 = _4200 ? _6286 : _6275;
    assign _210 = _6287;
    always @(posedge _366) begin
        if (_364)
            _6275 <= _1473;
        else
            _6275 <= _210;
    end
    assign _6298 = _303[0:0];
    assign _6299 = ~ _6298;
    assign _6294 = _1521[4:0];
    assign _6296 = _6294 == _3065;
    assign _6291 = _1521[5:5];
    assign _6293 = _6291 == _1252;
    assign _6297 = _6293 & _6296;
    assign _6300 = _6297 & _6299;
    assign _6301 = _6300 ? _1451 : _6290;
    assign _6302 = _4200 ? _6301 : _6290;
    assign _211 = _6302;
    always @(posedge _366) begin
        if (_364)
            _6290 <= _1473;
        else
            _6290 <= _211;
    end
    assign _6313 = _303[0:0];
    assign _6314 = ~ _6313;
    assign _6309 = _1521[4:0];
    assign _6311 = _6309 == _3071;
    assign _6306 = _1521[5:5];
    assign _6308 = _6306 == _1252;
    assign _6312 = _6308 & _6311;
    assign _6315 = _6312 & _6314;
    assign _6316 = _6315 ? _1451 : _6305;
    assign _6317 = _4200 ? _6316 : _6305;
    assign _212 = _6317;
    always @(posedge _366) begin
        if (_364)
            _6305 <= _1473;
        else
            _6305 <= _212;
    end
    assign _6328 = _303[0:0];
    assign _6329 = ~ _6328;
    assign _6324 = _1521[4:0];
    assign _6326 = _6324 == _3077;
    assign _6321 = _1521[5:5];
    assign _6323 = _6321 == _1252;
    assign _6327 = _6323 & _6326;
    assign _6330 = _6327 & _6329;
    assign _6331 = _6330 ? _1451 : _6320;
    assign _6332 = _4200 ? _6331 : _6320;
    assign _213 = _6332;
    always @(posedge _366) begin
        if (_364)
            _6320 <= _1473;
        else
            _6320 <= _213;
    end
    assign _6493 = { _6320,
                     _6305,
                     _6290,
                     _6275 };
    assign _6486 = g_crc[30:0];
    assign _6488 = { _6486,
                     _1252 };
    assign _6479 = g_crc[31:31];
    assign _6480 = _4024 ^ _6479;
    assign _6482 = _6480 ? _6459 : _1440;
    assign _6476 = g_crc[30:0];
    assign _6478 = { _6476,
                     _1252 };
    assign _6483 = _6478 ^ _6482;
    assign _6340 = _303[0:0];
    assign _6341 = ~ _6340;
    assign _6336 = _1521[4:0];
    assign _6338 = _6336 == _3119;
    assign _6333 = _1521[5:5];
    assign _6335 = _6333 == _1252;
    assign _6339 = _6335 & _6338;
    assign _6342 = _6339 & _6341;
    assign _6343 = _6342 ? _1451 : _6215;
    assign _6344 = _4200 ? _6343 : _6215;
    assign _214 = _6344;
    always @(posedge _366) begin
        if (_364)
            _6215 <= _1473;
        else
            _6215 <= _214;
    end
    assign _6216 = _6215[5:0];
    assign _6472 = g_cnt[5:0];
    assign _6473 = _6472 < _6216;
    assign _6474 = ~ _6473;
    assign _6467 = g_cnt[15:6];
    assign _6469 = _6467 == _1264;
    assign _6470 = ~ _6469;
    assign _6352 = _303[0:0];
    assign _6353 = ~ _6352;
    assign _6348 = _1521[4:0];
    assign _6350 = _6348 == _3029;
    assign _6345 = _1521[5:5];
    assign _6347 = _6345 == _1252;
    assign _6351 = _6347 & _6350;
    assign _6354 = _6351 & _6353;
    assign _6355 = _6354 ? _1451 : _2198;
    assign _6356 = _4200 ? _6355 : _2198;
    assign _215 = _6356;
    always @(posedge _366) begin
        if (_364)
            _2198 <= _1473;
        else
            _2198 <= _215;
    end
    assign _5037 = _2198[6:6];
    assign _6466 = ~ _5037;
    assign _6471 = _6466 | _6470;
    assign _6475 = _6471 | _6474;
    assign _6484 = _6475 ? _6483 : _6465;
    assign _6485 = _2190 ? _6484 : _6465;
    assign _6367 = _303[0:0];
    assign _6368 = ~ _6367;
    assign _6363 = _1521[4:0];
    assign _6365 = _6363 == _3023;
    assign _6360 = _1521[5:5];
    assign _6362 = _6360 == _1252;
    assign _6366 = _6362 & _6365;
    assign _6369 = _6366 & _6368;
    assign _6370 = _6369 ? _1451 : _6359;
    assign _6371 = _4200 ? _6370 : _6359;
    assign _216 = _6371;
    always @(posedge _366) begin
        if (_364)
            _6359 <= _1473;
        else
            _6359 <= _216;
    end
    assign _6386 = _6359[5:0];
    assign _6381 = g_left - _5010;
    assign _6382 = _5126 ? _6381 : _6379;
    assign _6383 = _2168 ? _6382 : _6379;
    assign _6384 = _4033 ? _6379 : _6383;
    assign _6375 = g_left - _5010;
    assign _6376 = g_data_left ? g_left : _6375;
    assign _6377 = _2167 ? g_left : _6376;
    assign _6378 = _2243 ? _6377 : g_left;
    assign _6379 = _2235 ? _6378 : g_left;
    assign _6385 = _2154 ? _6384 : _6379;
    assign _6387 = _6373 ? _6386 : _6385;
    assign _6389 = _3985 ? _2904 : _6387;
    assign _217 = _6389;
    always @(posedge _366) begin
        if (_364)
            g_left <= _2904;
        else
            g_left <= _217;
    end
    assign _2241 = g_left == _2904;
    assign _2242 = ~ _2241;
    assign _5124 = ~ g_data_left;
    assign _5123 = _2154 & _2168;
    assign _5125 = _5123 & _5124;
    assign _5126 = _5125 & _2242;
    assign _6489 = _5126 ? _6488 : _6485;
    assign _2168 = ~ _2167;
    assign _6490 = _2168 ? _6489 : _6465;
    assign _6491 = _4033 ? _6465 : _6490;
    assign _6400 = _303[0:0];
    assign _6401 = ~ _6400;
    assign _6396 = _1521[4:0];
    assign _6398 = _6396 == _3035;
    assign _6393 = _1521[5:5];
    assign _6395 = _6393 == _1252;
    assign _6399 = _6395 & _6398;
    assign _6402 = _6399 & _6401;
    assign _6403 = _6402 ? _1451 : _6392;
    assign _6404 = _4200 ? _6403 : _6392;
    assign _218 = _6404;
    always @(posedge _366) begin
        if (_364)
            _6392 <= _1473;
        else
            _6392 <= _218;
    end
    assign _6415 = _303[0:0];
    assign _6416 = ~ _6415;
    assign _6411 = _1521[4:0];
    assign _6413 = _6411 == _3041;
    assign _6408 = _1521[5:5];
    assign _6410 = _6408 == _1252;
    assign _6414 = _6410 & _6413;
    assign _6417 = _6414 & _6416;
    assign _6418 = _6417 ? _1451 : _6407;
    assign _6419 = _4200 ? _6418 : _6407;
    assign _219 = _6419;
    always @(posedge _366) begin
        if (_364)
            _6407 <= _1473;
        else
            _6407 <= _219;
    end
    assign _6430 = _303[0:0];
    assign _6431 = ~ _6430;
    assign _6426 = _1521[4:0];
    assign _6428 = _6426 == _3047;
    assign _6423 = _1521[5:5];
    assign _6425 = _6423 == _1252;
    assign _6429 = _6425 & _6428;
    assign _6432 = _6429 & _6431;
    assign _6433 = _6432 ? _1451 : _6422;
    assign _6434 = _4200 ? _6433 : _6422;
    assign _220 = _6434;
    always @(posedge _366) begin
        if (_364)
            _6422 <= _1473;
        else
            _6422 <= _220;
    end
    assign _6445 = _303[0:0];
    assign _6446 = ~ _6445;
    assign _6441 = _1521[4:0];
    assign _6443 = _6441 == _3053;
    assign _6438 = _1521[5:5];
    assign _6440 = _6438 == _1252;
    assign _6444 = _6440 & _6443;
    assign _6447 = _6444 & _6446;
    assign _6448 = _6447 ? _1451 : _6437;
    assign _6449 = _4200 ? _6448 : _6437;
    assign _221 = _6449;
    always @(posedge _366) begin
        if (_364)
            _6437 <= _1473;
        else
            _6437 <= _221;
    end
    assign _6459 = { _6437,
                     _6422,
                     _6407,
                     _6392 };
    assign _6456 = g_crc[31:31];
    assign _6457 = _5375 ^ _6456;
    assign _6460 = _6457 ? _6459 : _1440;
    assign _6453 = g_crc[30:0];
    assign _6455 = { _6453,
                     _1252 };
    assign _6461 = _6455 ^ _6460;
    assign _6450 = g_crc[30:0];
    assign _6452 = { _6450,
                     _1252 };
    assign _6462 = g_data_left ? _6461 : _6452;
    assign _6463 = _2167 ? g_crc : _6462;
    assign _6464 = _2243 ? _6463 : g_crc;
    assign _6465 = _2235 ? _6464 : g_crc;
    assign _6492 = _2154 ? _6491 : _6465;
    assign _6494 = _3985 ? _6493 : _6492;
    assign _6496 = _3742 ? _1440 : _6494;
    assign _222 = _6496;
    always @(posedge _366) begin
        if (_364)
            g_crc <= _1440;
        else
            g_crc <= _222;
    end
    assign _5130 = g_crc[31:31];
    assign _5132 = _5130 ^ _5131;
    assign _5374 = g_data_left ? _5373 : _5132;
    assign _5375 = _2167 ? _4030 : _5374;
    assign _6497 = _2243 ? _5375 : g_last;
    assign _6498 = _2235 ? _6497 : g_last;
    assign _6500 = _2154 ? _6499 : _6498;
    assign _6502 = _3985 ? _3957 : _6500;
    assign _223 = _6502;
    always @(posedge _366) begin
        if (_364)
            g_last <= vdd;
        else
            g_last <= _223;
    end
    assign _4029 = ~ g_last;
    assign _4026 = _2158 == _1464;
    assign _4030 = _4026 ? _4029 : gnd;
    assign _6504 = _1988 == _1464;
    assign _6505 = _6504 ? _1978 : g_prev;
    assign _6506 = _2154 ? _6505 : g_prev;
    assign _6508 = _3985 ? _3957 : _6506;
    assign _224 = _6508;
    always @(posedge _366) begin
        if (_364)
            g_prev <= vdd;
        else
            g_prev <= _224;
    end
    assign _4023 = _1978 == g_prev;
    assign _6509 = _2081 ? _1978 : _4019;
    assign _6510 = _2154 ? _4019 : _6509;
    assign _225 = _6510;
    always @(posedge _366) begin
        if (_364)
            _4019 <= _1252;
        else
            _4019 <= _225;
    end
    assign _4015 = ~ _2081;
    assign _6512 = _2081 ? _3957 : _4013;
    assign _6514 = _2154 ? _1252 : _6512;
    assign _6516 = _3985 ? _1252 : _6514;
    assign _226 = _6516;
    always @(posedge _366) begin
        if (_364)
            _4013 <= _1252;
        else
            _4013 <= _226;
    end
    assign _4009 = ~ _1962;
    assign _4010 = _1990 & _4009;
    assign _4014 = _4010 & _4013;
    assign _4016 = _4014 & _4015;
    assign _4020 = _4016 ? _4019 : _1978;
    assign _4008 = _1988 == _1464;
    assign _4024 = _4008 ? _4023 : _4020;
    assign _4031 = _4024 == _4030;
    assign _4032 = ~ _4031;
    assign _4033 = _2167 & _4032;
    assign _6527 = _4033 ? _6522 : _6526;
    assign _6518 = g_cnt + _7704;
    assign _6519 = g_data_left ? _6518 : g_cnt;
    assign _6520 = _2167 ? g_cnt : _6519;
    assign _6521 = _2243 ? _6520 : g_cnt;
    assign _6522 = _2235 ? _6521 : g_cnt;
    assign _6528 = _2154 ? _6527 : _6522;
    assign _6530 = _3985 ? _1364 : _6528;
    assign _227 = _6530;
    always @(posedge _366) begin
        if (_364)
            g_cnt <= _1364;
        else
            g_cnt <= _227;
    end
    assign g_data_left = g_cnt < _2188;
    assign _2236 = _2167 | g_data_left;
    assign _2243 = _2236 | _2242;
    assign _6547 = _2243 ? _6546 : g_run;
    assign _6548 = _2235 ? _6547 : g_run;
    assign _6566 = _2154 ? _6565 : _6548;
    assign _6568 = _3985 ? _1260 : _6566;
    assign _228 = _6568;
    always @(posedge _366) begin
        if (_364)
            g_run <= _1260;
        else
            g_run <= _228;
    end
    assign _2166 = g_run == _2165;
    assign _6576 = _303[0:0];
    assign _6577 = ~ _6576;
    assign _6572 = _1521[4:0];
    assign _6574 = _6572 == _3017;
    assign _6569 = _1521[5:5];
    assign _6571 = _6569 == _1252;
    assign _6575 = _6571 & _6574;
    assign _6578 = _6575 & _6577;
    assign _6579 = _6578 ? _1451 : _2157;
    assign _6580 = _4200 ? _6579 : _2157;
    assign _229 = _6580;
    always @(posedge _366) begin
        if (_364)
            _2157 <= _1473;
        else
            _2157 <= _229;
    end
    assign _2158 = _2157[1:0];
    assign _2160 = _2158 == _2831;
    assign _2161 = ~ _2160;
    assign _2167 = _2161 & _2166;
    assign _3920 = ~ _2167;
    assign _3921 = _3920 & g_data_left;
    assign _3924 = _3921 & _3923;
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
    assign _6661 = ~ g_hoff;
    assign _6658 = _1987 & _1985;
    assign _6659 = _6658 & _1990;
    assign _6660 = _6659 ? _2037 : g_hoff;
    assign _2103 = _2087 < g_ph;
    assign _2104 = ~ _2103;
    assign _2044 = g_ph - _7704;
    assign _6644 = g_ph + _7704;
    assign _6645 = _2107 ? _6644 : g_ph;
    assign _6646 = _2101 ? _2044 : _6645;
    assign _6648 = _1993 ? _1364 : _6646;
    assign _6650 = _6648 + _7704;
    assign _6627 = _6623 == _1319;
    assign _6619 = { gnd,
                     _2005 };
    always @(posedge _366) begin
        if (_364)
            _6622 <= _1319;
        else
            _6622 <= _6619;
    end
    assign _6613 = { gnd,
                     _2005 };
    assign _6615 = _6613 - _5492;
    always @(posedge _366) begin
        if (_364)
            _6618 <= _1319;
        else
            _6618 <= _6615;
    end
    assign _6591 = _303[0:0];
    assign _6592 = ~ _6591;
    assign _6587 = _1521[4:0];
    assign _6589 = _6587 == _2999;
    assign _6584 = _1521[5:5];
    assign _6586 = _6584 == _1252;
    assign _6590 = _6586 & _6589;
    assign _6593 = _6590 & _6592;
    assign _6594 = _6593 ? _1451 : _6583;
    assign _6595 = _4200 ? _6594 : _6583;
    assign _230 = _6595;
    always @(posedge _366) begin
        if (_364)
            _6583 <= _1473;
        else
            _6583 <= _230;
    end
    assign _6631 = { gnd,
                     _6583 };
    assign _6633 = _6632[7:0];
    assign _6634 = _6629 ? _6633 : _6604;
    assign _6635 = _6601 ? _6634 : _6604;
    assign _6637 = _3985 ? _1473 : _6635;
    assign _231 = _6637;
    always @(posedge _366) begin
        if (_364)
            _6604 <= _1473;
        else
            _6604 <= _231;
    end
    assign _6630 = { gnd,
                     _6604 };
    assign _6632 = _6630 + _6631;
    assign _6638 = _6632[8:8];
    assign _6639 = _6629 ? _6638 : g_extra_0;
    assign _6640 = _6601 ? _6639 : g_extra_0;
    assign _6642 = _3985 ? _1252 : _6640;
    assign _232 = _6642;
    always @(posedge _366) begin
        if (_364)
            g_extra_0 <= _1252;
        else
            g_extra_0 <= _232;
    end
    assign _6623 = g_extra_0 ? _6622 : _6618;
    assign _6609 = { gnd,
                     g_ph };
    assign _6624 = _6609 == _6623;
    assign _2106 = _2081 & _2105;
    assign _2107 = _2106 & g_hoff;
    assign _6607 = ~ _2107;
    assign _6606 = ~ _2101;
    assign _6608 = _6606 & _6607;
    assign _6625 = _6608 & _6624;
    assign _6628 = _1993 ? _6627 : _6625;
    assign _6605 = ~ _1962;
    assign _6629 = _6605 & _6628;
    assign _6652 = _6629 ? _1364 : _6650;
    assign _6600 = ~ _1962;
    assign _6597 = _1987 & _1985;
    assign _6596 = _1956 | _776;
    assign _6598 = _6596 | _6597;
    assign _6599 = _6598 | _2223;
    assign _6601 = _6599 & _6600;
    assign _6653 = _6601 ? _6652 : g_ph;
    assign _6655 = _3985 ? _1364 : _6653;
    assign _233 = _6655;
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
    assign _6656 = _2098 | _2105;
    assign _6657 = _2081 & _6656;
    assign _6662 = _6657 ? _6661 : _6660;
    assign _6664 = _3985 ? _1252 : _6662;
    assign _234 = _6664;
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
    assign _6672 = _303[0:0];
    assign _6673 = ~ _6672;
    assign _6668 = _1521[4:0];
    assign _6670 = _6668 == _2987;
    assign _6665 = _1521[5:5];
    assign _6667 = _6665 == _1252;
    assign _6671 = _6667 & _6670;
    assign _6674 = _6671 & _6673;
    assign _6675 = _6674 ? _1451 : _2004;
    assign _6676 = _4200 ? _6675 : _2004;
    assign _235 = _6676;
    always @(posedge _366) begin
        if (_364)
            _2004 <= _1473;
        else
            _2004 <= _235;
    end
    assign _6684 = _303[0:0];
    assign _6685 = ~ _6684;
    assign _6680 = _1521[4:0];
    assign _6682 = _6680 == _2993;
    assign _6677 = _1521[5:5];
    assign _6679 = _6677 == _1252;
    assign _6683 = _6679 & _6682;
    assign _6686 = _6683 & _6685;
    assign _6687 = _6686 ? _1451 : _2001;
    assign _6688 = _4200 ? _6687 : _2001;
    assign _236 = _6688;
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
                     _2831 };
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
    assign _6696 = _303[0:0];
    assign _6697 = ~ _6696;
    assign _6692 = _1521[4:0];
    assign _6694 = _6692 == _3011;
    assign _6689 = _1521[5:5];
    assign _6691 = _6689 == _1252;
    assign _6695 = _6691 & _6694;
    assign _6698 = _6695 & _6697;
    assign _6699 = _6698 ? _1451 : _1965;
    assign _6700 = _4200 ? _6699 : _1965;
    assign _237 = _6700;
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
    assign _6939 = ~ _2298;
    assign _2423 = f_pkt_tx_req0 | _2422;
    assign _6771 = _1915 == _1465;
    assign _6772 = f_rmw_go & _6771;
    assign _6768 = ~ _6747;
    assign _6769 = f_pkt_gh & _6768;
    assign _6773 = _6769 | _6772;
    assign _6775 = _6773 ? _1252 : _2460;
    assign _1572 = ~ f_sweeping;
    assign _6726 = 12'b000000000001;
    assign _6727 = _6710 + _6726;
    assign _6728 = _6725 ? _6727 : _6716;
    assign _6729 = _4108 ? _6728 : _6716;
    assign _6715 = _6713 + _6726;
    assign _6716 = _6707 ? _6715 : _6710;
    assign _6730 = _4103 ? _6729 : _6716;
    assign _238 = _6730;
    always @(posedge _366) begin
        if (_364)
            _6710 <= _1480;
        else
            _6710 <= _238;
    end
    assign _6734 = _6725 ? _6710 : _6733;
    assign _6735 = _4108 ? _6734 : _6733;
    assign _6711 = _1521[15:8];
    assign _6712 = { _6711,
                     _1451 };
    assign _6713 = _6712[11:0];
    assign _6731 = _1521[11:0];
    assign _6732 = _1546 ? _6731 : _1559;
    assign _6733 = _6707 ? _6713 : _6732;
    assign _6736 = _4103 ? _6735 : _6733;
    assign _239 = _6736;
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
    assign _6742 = _6725 ? _1252 : _6740;
    assign _6743 = _4108 ? _6742 : _6740;
    assign _6738 = _1546 ? _3957 : _1556;
    assign _6740 = _6707 ? _1252 : _6738;
    assign _6744 = _4103 ? _6743 : _6740;
    assign _240 = _6744;
    always @(posedge _366) begin
        if (_364)
            _1556 <= _1252;
        else
            _1556 <= _240;
    end
    assign _6748 = _1573 ? _1556 : _6747;
    assign _241 = _6748;
    always @(posedge _366) begin
        if (_364)
            _6747 <= _1252;
        else
            _6747 <= _241;
    end
    assign _6749 = ~ _6747;
    assign _6750 = f_pkt_gh & _6749;
    assign _242 = _6750;
    always @(posedge _366) begin
        if (_364)
            _2934 <= _1252;
        else
            _2934 <= _242;
    end
    assign _6751 = _2460 | _2934;
    assign _243 = _6751;
    assign _1568 = _243 | _1567;
    assign _1569 = _1553 & _1568;
    assign _1570 = ~ _1569;
    assign _6755 = _1427 ? _1252 : _6753;
    assign _6756 = _4108 ? _6755 : _6753;
    assign _6753 = _6707 ? _3957 : _6723;
    assign _6757 = _4103 ? _6756 : _6753;
    assign _244 = _6757;
    always @(posedge _366) begin
        if (_364)
            _6723 <= _1252;
        else
            _6723 <= _244;
    end
    assign _6724 = ~ _6723;
    assign _6719 = _1435 == _3716;
    assign _6717 = _1427 & _1432;
    assign _6720 = _6717 & _6719;
    assign _6725 = _6720 & _6724;
    assign _6764 = _6725 ? _3957 : _6762;
    assign _6765 = _4108 ? _6764 : _6762;
    assign _1545 = _1435 == _3716;
    assign _1546 = _1434 & _1545;
    assign _6760 = _1546 ? _3957 : _1252;
    assign _6706 = _1435 == _3716;
    assign _6702 = _1425 == _1465;
    assign _6703 = _1422 & _6702;
    assign _6704 = _6703 & _1432;
    assign _6707 = _6704 & _6706;
    assign _6762 = _6707 ? _3957 : _6760;
    assign _6766 = _4103 ? _6765 : _6762;
    assign _245 = _6766;
    always @(posedge _366) begin
        if (_364)
            _1553 <= _1252;
        else
            _1553 <= _245;
    end
    assign _1571 = _1553 & _1570;
    assign _1573 = _1571 & _1572;
    assign _6777 = _1573 ? _3957 : _6775;
    assign _6779 = f_spec_we ? _1252 : _6777;
    assign _246 = _6779;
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
    assign _6919 = f_pkt_gh & _6747;
    assign _6917 = f_pkt_g1 & _2448;
    assign _6911 = f_pkt_wr0 ? _1252 : f_pkt_wv0;
    assign _2447 = _1848 & _1586;
    assign _2448 = _2447 & f_pkt_wv1;
    assign _1944 = f_pkt_addr1 < _1565;
    assign _1945 = ~ _1944;
    assign _1939 = { gnd,
                     _1923 };
    assign _6787 = _303[1:1];
    assign _6788 = ~ _6787;
    assign _6783 = _1521[4:0];
    assign _6785 = _6783 == _3131;
    assign _6780 = _1521[5:5];
    assign _6782 = _6780 == _3957;
    assign _6786 = _6782 & _6785;
    assign _6789 = _6786 & _6788;
    assign _6790 = _6789 ? _1451 : _1935;
    assign _6791 = _4200 ? _6790 : _1935;
    assign _247 = _6791;
    always @(posedge _366) begin
        if (_364)
            _1935 <= _1473;
        else
            _1935 <= _247;
    end
    assign _6799 = _303[1:1];
    assign _6800 = ~ _6799;
    assign _6795 = _1521[4:0];
    assign _6797 = _6795 == _3137;
    assign _6792 = _1521[5:5];
    assign _6794 = _6792 == _3957;
    assign _6798 = _6794 & _6797;
    assign _6801 = _6798 & _6800;
    assign _6802 = _6801 ? _1451 : _1932;
    assign _6803 = _4200 ? _6802 : _1932;
    assign _248 = _6803;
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
    assign _6811 = _303[1:1];
    assign _6812 = ~ _6811;
    assign _6807 = _1521[4:0];
    assign _6809 = _6807 == _3143;
    assign _6804 = _1521[5:5];
    assign _6806 = _6804 == _3957;
    assign _6810 = _6806 & _6809;
    assign _6813 = _6810 & _6812;
    assign _6814 = _6813 ? _1451 : _1926;
    assign _6815 = _4200 ? _6814 : _1926;
    assign _249 = _6815;
    always @(posedge _366) begin
        if (_364)
            _1926 <= _1473;
        else
            _1926 <= _249;
    end
    assign _1927 = { _1847,
                     _1926 };
    assign _1928 = _1927[11:0];
    assign _6829 = _1923 + _6726;
    assign _6826 = _1923 + _6726;
    assign _6824 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6827 = _6824 ? _6826 : _1923;
    assign _1917 = _1915 == _1464;
    assign f_pkt_wr1 = f_rmw_go & _1917;
    assign _6817 = f_pkt_wr1 ? _1252 : f_pkt_wv1;
    assign _6819 = f_pkt_acc1 ? _3957 : _6817;
    assign _6821 = f_spec_we ? _1252 : _6819;
    assign _250 = _6821;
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
    assign _1879 = g_bitpos_0 + _3680;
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
    assign _1837 = g_bitpos_0 == _3716;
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
    assign _6830 = f_pkt_acc1 ? _6829 : _6827;
    assign _6832 = _6823 ? _1480 : _6830;
    assign _251 = _6832;
    always @(posedge _366) begin
        if (_364)
            _1923 <= _1480;
        else
            _1923 <= _251;
    end
    assign _1929 = _1923 < _1928;
    assign _1943 = _1929 & _1942;
    assign _1946 = _1943 & _1945;
    assign _6839 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6841 = _6823 ? _1252 : _6839;
    assign _6843 = _6838 ? _1252 : _6841;
    assign _252 = _6843;
    always @(posedge _366) begin
        if (_364)
            _2443 <= _1252;
        else
            _2443 <= _252;
    end
    assign _2444 = ~ _2443;
    assign _2439 = ~ _2438;
    assign _6845 = _6823 ? _3957 : _2432;
    assign _6847 = _6838 ? _1252 : _6845;
    assign _253 = _6847;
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
    assign _6855 = _303[0:0];
    assign _6856 = ~ _6855;
    assign _6851 = _1521[4:0];
    assign _6853 = _6851 == _3131;
    assign _6848 = _1521[5:5];
    assign _6850 = _6848 == _1252;
    assign _6854 = _6850 & _6853;
    assign _6857 = _6854 & _6856;
    assign _6858 = _6857 ? _1451 : _2287;
    assign _6859 = _4200 ? _6858 : _2287;
    assign _254 = _6859;
    always @(posedge _366) begin
        if (_364)
            _2287 <= _1473;
        else
            _2287 <= _254;
    end
    assign _6867 = _303[0:0];
    assign _6868 = ~ _6867;
    assign _6863 = _1521[4:0];
    assign _6865 = _6863 == _3137;
    assign _6860 = _1521[5:5];
    assign _6862 = _6860 == _1252;
    assign _6866 = _6862 & _6865;
    assign _6869 = _6866 & _6868;
    assign _6870 = _6869 ? _1451 : _2284;
    assign _6871 = _4200 ? _6870 : _2284;
    assign _255 = _6871;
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
    assign _6879 = _303[0:0];
    assign _6880 = ~ _6879;
    assign _6875 = _1521[4:0];
    assign _6877 = _6875 == _3143;
    assign _6872 = _1521[5:5];
    assign _6874 = _6872 == _1252;
    assign _6878 = _6874 & _6877;
    assign _6881 = _6878 & _6880;
    assign _6882 = _6881 ? _1451 : _2278;
    assign _6883 = _4200 ? _6882 : _2278;
    assign _256 = _6883;
    always @(posedge _366) begin
        if (_364)
            _2278 <= _1473;
        else
            _2278 <= _256;
    end
    assign _2279 = { _2218,
                     _2278 };
    assign _2280 = _2279[11:0];
    assign _6891 = _2275 + _6726;
    assign _6888 = _2275 + _6726;
    assign _6886 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6889 = _6886 ? _6888 : _2275;
    assign _6892 = f_pkt_acc0 ? _6891 : _6889;
    assign _6894 = _6885 ? _1480 : _6892;
    assign _257 = _6894;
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
    assign _6902 = _6885 ? _3957 : _2406;
    assign _6904 = _6900 ? _1252 : _6902;
    assign _258 = _6904;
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
    assign _6907 = f_pkt_g1 ? _1464 : _1465;
    assign _6909 = f_pkt_g0 ? _2831 : _6907;
    assign _259 = _6909;
    always @(posedge _366) begin
        if (_364)
            _1915 <= _2831;
        else
            _1915 <= _259;
    end
    assign _2269 = _1915 == _2831;
    assign _1911 = ~ _1910;
    assign f_rmw_go = _1899 & _1911;
    assign f_pkt_wr0 = f_rmw_go & _2269;
    assign _2267 = ~ f_pkt_wv0;
    assign _2271 = _2267 | f_pkt_wr0;
    assign _2262 = _2219 & _1960;
    assign f_pkt_push0 = _2261 & _2262;
    assign _2272 = f_pkt_push0 & _2271;
    assign f_pkt_acc0 = _2272 & _2298;
    assign _6913 = f_pkt_acc0 ? _3957 : _6911;
    assign _6915 = f_spec_we ? _1252 : _6913;
    assign _260 = _6915;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wv0 <= _1252;
        else
            f_pkt_wv0 <= _260;
    end
    assign _2421 = _2219 & _1960;
    assign _2422 = _2421 & f_pkt_wv0;
    assign _6916 = f_pkt_g0 & _2422;
    assign _6918 = _6916 | _6917;
    assign _6920 = _6918 | _6919;
    assign _6922 = f_spec_we ? _1252 : _6920;
    assign _261 = _6922;
    always @(posedge _366) begin
        if (_364)
            _1899 <= _1252;
        else
            _1899 <= _261;
    end
    assign _2400 = ~ _1899;
    assign _1901 = f_beat < _3698;
    assign f_fetch_rd = f_in_fetch & _1901;
    assign _1903 = f_fetch_rd | f_sweeping;
    assign _1910 = _1903 | f_store_we;
    assign _2399 = ~ _1910;
    assign _2401 = _2399 & _2400;
    assign f_pkt_g0 = _2401 & _2423;
    assign _6923 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6925 = _6885 ? _1252 : _6923;
    assign _6927 = _6900 ? _1252 : _6925;
    assign _262 = _6927;
    always @(posedge _366) begin
        if (_364)
            _2417 <= _1252;
        else
            _2417 <= _262;
    end
    assign _6932 = _2417 ? _3957 : _2412;
    assign _6928 = ~ _1960;
    assign _6929 = _2219 & _6928;
    assign _6930 = _6929 & _3931;
    assign _6934 = _6930 ? _1252 : _6932;
    assign _6885 = _305 == _3680;
    assign _6936 = _6885 ? _1252 : _6934;
    assign _6898 = _305 == _3698;
    assign _6896 = _305 == _3686;
    assign _6899 = _6896 | _6898;
    assign _6900 = _6899 | _2511;
    assign _6938 = _6900 ? _1252 : _6936;
    assign _263 = _6938;
    always @(posedge _366) begin
        if (_364)
            _2412 <= _1252;
        else
            _2412 <= _263;
    end
    assign _6940 = _2412 | _6939;
    assign _264 = _6940;
    assign _2220 = ~ _1960;
    assign _6948 = _303[0:0];
    assign _6949 = ~ _6948;
    assign _6944 = _1521[4:0];
    assign _6946 = _6944 == _3149;
    assign _6941 = _1521[5:5];
    assign _6943 = _6941 == _1252;
    assign _6947 = _6943 & _6946;
    assign _6950 = _6947 & _6949;
    assign _6951 = _6950 ? _1451 : _2218;
    assign _6952 = _4200 ? _6951 : _2218;
    assign _265 = _6952;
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
    assign _3925 = _2235 & _3924;
    assign _3931 = _3925 & _3930;
    assign _3935 = _3931 & _3934;
    assign _3952 = _3935 | _3951;
    assign _3917 = f_a_tx_op == _1465;
    assign _3915 = f_a_tx_op == _1464;
    assign _3918 = _3915 | _3917;
    assign _6953 = f_act_en & _3918;
    assign _6954 = _6953 | _3952;
    assign _266 = _6954;
    assign _6956 = _266 & _6955;
    assign _6959 = _6956 ? _6958 : _4467;
    assign _267 = _6959;
    always @(posedge _366) begin
        if (_364)
            _4467 <= _2987;
        else
            _4467 <= _267;
    end
    always @* begin
        case (_4467)
        0:
            _4677 <= _4490;
        1:
            _4677 <= _4496;
        2:
            _4677 <= _4502;
        3:
            _4677 <= _4508;
        4:
            _4677 <= _4514;
        5:
            _4677 <= _4520;
        6:
            _4677 <= _4526;
        7:
            _4677 <= _4532;
        8:
            _4677 <= _4538;
        9:
            _4677 <= _4544;
        10:
            _4677 <= _4550;
        11:
            _4677 <= _4556;
        12:
            _4677 <= _4562;
        13:
            _4677 <= _4568;
        14:
            _4677 <= _4574;
        15:
            _4677 <= _4580;
        16:
            _4677 <= _4586;
        17:
            _4677 <= _4592;
        18:
            _4677 <= _4598;
        19:
            _4677 <= _4604;
        20:
            _4677 <= _4610;
        21:
            _4677 <= _4616;
        22:
            _4677 <= _4622;
        23:
            _4677 <= _4628;
        24:
            _4677 <= _4634;
        25:
            _4677 <= _4640;
        26:
            _4677 <= _4646;
        27:
            _4677 <= _4652;
        28:
            _4677 <= _4658;
        29:
            _4677 <= _4664;
        30:
            _4677 <= _4670;
        default:
            _4677 <= _4676;
        endcase
    end
    assign _4678 = _4677[7:0];
    assign _5406 = ~ _1586;
    assign _5407 = _1848 & _5406;
    assign _5408 = _5407 ? _178 : _4678;
    assign _268 = _2438;
    assign _3944 = ~ _268;
    assign _3942 = ~ _1586;
    assign _3943 = _1848 & _3942;
    assign _3945 = _3943 ? _3944 : f_tx_empty;
    assign _5410 = _3945 ? _1471 : _5408;
    assign _6966 = g_byte_0[7:1];
    assign _6967 = { _4081,
                     _6966 };
    assign _6964 = g_byte_0[6:0];
    assign _6965 = { _6964,
                     _4081 };
    assign _6968 = _5405 ? _6967 : _6965;
    assign _6969 = _1832 ? _6968 : _6963;
    assign _6970 = _1819 ? _6969 : _6963;
    assign _6971 = _1797 ? _6970 : _6963;
    assign _6972 = _4090 ? _6963 : _6971;
    assign _6960 = g_data_left_0 ? _5411 : g_byte_0;
    assign _6961 = _1796 ? g_byte_0 : _6960;
    assign _6962 = _1872 ? _6961 : g_byte_0;
    assign _6963 = _1864 ? _6962 : g_byte_0;
    assign _6973 = _1783 ? _6972 : _6963;
    assign _269 = _6973;
    always @(posedge _366) begin
        if (_364)
            g_byte_0 <= _1473;
        else
            g_byte_0 <= _269;
    end
    assign _5411 = _3940 ? _5410 : g_byte_0;
    assign _5412 = _5411[0:0];
    assign _5420 = { _5412,
                     _5413,
                     _5414,
                     _5415,
                     _5416,
                     _5417,
                     _5418,
                     _5419 };
    assign _5405 = _1585[5:5];
    assign _5421 = _5405 ? _5411 : _5420;
    assign _5422 = _5421[0:0];
    assign _6981 = g_bitpos_0 + _3680;
    assign _1828 = _1827[5:0];
    assign _1824 = g_cnt_0[5:0];
    assign _1829 = _1824 < _1828;
    assign _1830 = ~ _1829;
    assign _1820 = g_cnt_0[15:6];
    assign _1822 = _1820 == _1264;
    assign _1823 = ~ _1822;
    assign _1831 = _1823 | _1830;
    assign _1832 = _1819 & _1831;
    assign _6982 = _1832 ? _6981 : _6979;
    assign _6983 = _1819 ? _6982 : _6979;
    assign _6984 = _1797 ? _6983 : _6979;
    assign _6985 = _4090 ? _6979 : _6984;
    assign _6975 = g_bitpos_0 + _3680;
    assign _6976 = g_data_left_0 ? _6975 : g_bitpos_0;
    assign _6977 = _1796 ? g_bitpos_0 : _6976;
    assign _6978 = _1872 ? _6977 : g_bitpos_0;
    assign _6979 = _1864 ? _6978 : g_bitpos_0;
    assign _6986 = _1783 ? _6985 : _6979;
    assign _6988 = _4042 ? _1260 : _6986;
    assign _270 = _6988;
    always @(posedge _366) begin
        if (_364)
            g_bitpos_0 <= _1260;
        else
            g_bitpos_0 <= _270;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5430 <= _5422;
        1:
            _5430 <= _5423;
        2:
            _5430 <= _5424;
        3:
            _5430 <= _5425;
        4:
            _5430 <= _5426;
        5:
            _5430 <= _5427;
        6:
            _5430 <= _5428;
        default:
            _5430 <= _5429;
        endcase
    end
    assign _4991 = _1585[7:7];
    assign _6999 = _303[1:1];
    assign _7000 = ~ _6999;
    assign _6995 = _1521[4:0];
    assign _6997 = _6995 == _3059;
    assign _6992 = _1521[5:5];
    assign _6994 = _6992 == _3957;
    assign _6998 = _6994 & _6997;
    assign _7001 = _6998 & _7000;
    assign _7002 = _7001 ? _1451 : _6991;
    assign _7003 = _4200 ? _7002 : _6991;
    assign _271 = _7003;
    always @(posedge _366) begin
        if (_364)
            _6991 <= _1473;
        else
            _6991 <= _271;
    end
    assign _7014 = _303[1:1];
    assign _7015 = ~ _7014;
    assign _7010 = _1521[4:0];
    assign _7012 = _7010 == _3065;
    assign _7007 = _1521[5:5];
    assign _7009 = _7007 == _3957;
    assign _7013 = _7009 & _7012;
    assign _7016 = _7013 & _7015;
    assign _7017 = _7016 ? _1451 : _7006;
    assign _7018 = _4200 ? _7017 : _7006;
    assign _272 = _7018;
    always @(posedge _366) begin
        if (_364)
            _7006 <= _1473;
        else
            _7006 <= _272;
    end
    assign _7029 = _303[1:1];
    assign _7030 = ~ _7029;
    assign _7025 = _1521[4:0];
    assign _7027 = _7025 == _3071;
    assign _7022 = _1521[5:5];
    assign _7024 = _7022 == _3957;
    assign _7028 = _7024 & _7027;
    assign _7031 = _7028 & _7030;
    assign _7032 = _7031 ? _1451 : _7021;
    assign _7033 = _4200 ? _7032 : _7021;
    assign _273 = _7033;
    always @(posedge _366) begin
        if (_364)
            _7021 <= _1473;
        else
            _7021 <= _273;
    end
    assign _7044 = _303[1:1];
    assign _7045 = ~ _7044;
    assign _7040 = _1521[4:0];
    assign _7042 = _7040 == _3077;
    assign _7037 = _1521[5:5];
    assign _7039 = _7037 == _3957;
    assign _7043 = _7039 & _7042;
    assign _7046 = _7043 & _7045;
    assign _7047 = _7046 ? _1451 : _7036;
    assign _7048 = _4200 ? _7047 : _7036;
    assign _274 = _7048;
    always @(posedge _366) begin
        if (_364)
            _7036 <= _1473;
        else
            _7036 <= _274;
    end
    assign _7209 = { _7036,
                     _7021,
                     _7006,
                     _6991 };
    assign _7202 = g_crc_0[30:0];
    assign _7204 = { _7202,
                     _1252 };
    assign _7195 = g_crc_0[31:31];
    assign _7196 = _4081 ^ _7195;
    assign _7198 = _7196 ? _7175 : _1440;
    assign _7192 = g_crc_0[30:0];
    assign _7194 = { _7192,
                     _1252 };
    assign _7199 = _7194 ^ _7198;
    assign _7056 = _303[1:1];
    assign _7057 = ~ _7056;
    assign _7052 = _1521[4:0];
    assign _7054 = _7052 == _3119;
    assign _7049 = _1521[5:5];
    assign _7051 = _7049 == _3957;
    assign _7055 = _7051 & _7054;
    assign _7058 = _7055 & _7057;
    assign _7059 = _7058 ? _1451 : _5593;
    assign _7060 = _4200 ? _7059 : _5593;
    assign _275 = _7060;
    always @(posedge _366) begin
        if (_364)
            _5593 <= _1473;
        else
            _5593 <= _275;
    end
    assign _5594 = _5593[5:0];
    assign _7188 = g_cnt_0[5:0];
    assign _7189 = _7188 < _5594;
    assign _7190 = ~ _7189;
    assign _7183 = g_cnt_0[15:6];
    assign _7185 = _7183 == _1264;
    assign _7186 = ~ _7185;
    assign _7068 = _303[1:1];
    assign _7069 = ~ _7068;
    assign _7064 = _1521[4:0];
    assign _7066 = _7064 == _3029;
    assign _7061 = _1521[5:5];
    assign _7063 = _7061 == _3957;
    assign _7067 = _7063 & _7066;
    assign _7070 = _7067 & _7069;
    assign _7071 = _7070 ? _1451 : _1827;
    assign _7072 = _4200 ? _7071 : _1827;
    assign _276 = _7072;
    always @(posedge _366) begin
        if (_364)
            _1827 <= _1473;
        else
            _1827 <= _276;
    end
    assign _4891 = _1827[6:6];
    assign _7182 = ~ _4891;
    assign _7187 = _7182 | _7186;
    assign _7191 = _7187 | _7190;
    assign _7200 = _7191 ? _7199 : _7181;
    assign _1798 = _1783 & _1797;
    assign _1819 = _1798 & g_data_left_0;
    assign _7201 = _1819 ? _7200 : _7181;
    assign _7083 = _303[1:1];
    assign _7084 = ~ _7083;
    assign _7079 = _1521[4:0];
    assign _7081 = _7079 == _3023;
    assign _7076 = _1521[5:5];
    assign _7078 = _7076 == _3957;
    assign _7082 = _7078 & _7081;
    assign _7085 = _7082 & _7084;
    assign _7086 = _7085 ? _1451 : _7075;
    assign _7087 = _4200 ? _7086 : _7075;
    assign _277 = _7087;
    always @(posedge _366) begin
        if (_364)
            _7075 <= _1473;
        else
            _7075 <= _277;
    end
    assign _7102 = _7075[5:0];
    assign _7097 = g_left_0 - _5010;
    assign _7098 = _4986 ? _7097 : _7095;
    assign _7099 = _1797 ? _7098 : _7095;
    assign _7100 = _4090 ? _7095 : _7099;
    assign _7091 = g_left_0 - _5010;
    assign _7092 = g_data_left_0 ? g_left_0 : _7091;
    assign _7093 = _1796 ? g_left_0 : _7092;
    assign _7094 = _1872 ? _7093 : g_left_0;
    assign _7095 = _1864 ? _7094 : g_left_0;
    assign _7101 = _1783 ? _7100 : _7095;
    assign _7103 = _7089 ? _7102 : _7101;
    assign _7105 = _4042 ? _2904 : _7103;
    assign _278 = _7105;
    always @(posedge _366) begin
        if (_364)
            g_left_0 <= _2904;
        else
            g_left_0 <= _278;
    end
    assign _1870 = g_left_0 == _2904;
    assign _1871 = ~ _1870;
    assign _4984 = ~ g_data_left_0;
    assign _4983 = _1783 & _1797;
    assign _4985 = _4983 & _4984;
    assign _4986 = _4985 & _1871;
    assign _7205 = _4986 ? _7204 : _7201;
    assign _1797 = ~ _1796;
    assign _7206 = _1797 ? _7205 : _7181;
    assign _7207 = _4090 ? _7181 : _7206;
    assign _7116 = _303[1:1];
    assign _7117 = ~ _7116;
    assign _7112 = _1521[4:0];
    assign _7114 = _7112 == _3035;
    assign _7109 = _1521[5:5];
    assign _7111 = _7109 == _3957;
    assign _7115 = _7111 & _7114;
    assign _7118 = _7115 & _7117;
    assign _7119 = _7118 ? _1451 : _7108;
    assign _7120 = _4200 ? _7119 : _7108;
    assign _279 = _7120;
    always @(posedge _366) begin
        if (_364)
            _7108 <= _1473;
        else
            _7108 <= _279;
    end
    assign _7131 = _303[1:1];
    assign _7132 = ~ _7131;
    assign _7127 = _1521[4:0];
    assign _7129 = _7127 == _3041;
    assign _7124 = _1521[5:5];
    assign _7126 = _7124 == _3957;
    assign _7130 = _7126 & _7129;
    assign _7133 = _7130 & _7132;
    assign _7134 = _7133 ? _1451 : _7123;
    assign _7135 = _4200 ? _7134 : _7123;
    assign _280 = _7135;
    always @(posedge _366) begin
        if (_364)
            _7123 <= _1473;
        else
            _7123 <= _280;
    end
    assign _7146 = _303[1:1];
    assign _7147 = ~ _7146;
    assign _7142 = _1521[4:0];
    assign _7144 = _7142 == _3047;
    assign _7139 = _1521[5:5];
    assign _7141 = _7139 == _3957;
    assign _7145 = _7141 & _7144;
    assign _7148 = _7145 & _7147;
    assign _7149 = _7148 ? _1451 : _7138;
    assign _7150 = _4200 ? _7149 : _7138;
    assign _281 = _7150;
    always @(posedge _366) begin
        if (_364)
            _7138 <= _1473;
        else
            _7138 <= _281;
    end
    assign _7161 = _303[1:1];
    assign _7162 = ~ _7161;
    assign _7157 = _1521[4:0];
    assign _7159 = _7157 == _3053;
    assign _7154 = _1521[5:5];
    assign _7156 = _7154 == _3957;
    assign _7160 = _7156 & _7159;
    assign _7163 = _7160 & _7162;
    assign _7164 = _7163 ? _1451 : _7153;
    assign _7165 = _4200 ? _7164 : _7153;
    assign _282 = _7165;
    always @(posedge _366) begin
        if (_364)
            _7153 <= _1473;
        else
            _7153 <= _282;
    end
    assign _7175 = { _7153,
                     _7138,
                     _7123,
                     _7108 };
    assign _7172 = g_crc_0[31:31];
    assign _7173 = _5432 ^ _7172;
    assign _7176 = _7173 ? _7175 : _1440;
    assign _7169 = g_crc_0[30:0];
    assign _7171 = { _7169,
                     _1252 };
    assign _7177 = _7171 ^ _7176;
    assign _7166 = g_crc_0[30:0];
    assign _7168 = { _7166,
                     _1252 };
    assign _7178 = g_data_left_0 ? _7177 : _7168;
    assign _7179 = _1796 ? g_crc_0 : _7178;
    assign _7180 = _1872 ? _7179 : g_crc_0;
    assign _7181 = _1864 ? _7180 : g_crc_0;
    assign _7208 = _1783 ? _7207 : _7181;
    assign _7210 = _4042 ? _7209 : _7208;
    assign _7212 = _3784 ? _1440 : _7210;
    assign _283 = _7212;
    always @(posedge _366) begin
        if (_364)
            g_crc_0 <= _1440;
        else
            g_crc_0 <= _283;
    end
    assign _4990 = g_crc_0[31:31];
    assign _4992 = _4990 ^ _4991;
    assign _5431 = g_data_left_0 ? _5430 : _4992;
    assign _5432 = _1796 ? _4087 : _5431;
    assign _7213 = _1872 ? _5432 : g_last_0;
    assign _7214 = _1864 ? _7213 : g_last_0;
    assign _7216 = _1783 ? _7215 : _7214;
    assign _7218 = _4042 ? _3957 : _7216;
    assign _284 = _7218;
    always @(posedge _366) begin
        if (_364)
            g_last_0 <= vdd;
        else
            g_last_0 <= _284;
    end
    assign _4086 = ~ g_last_0;
    assign _4083 = _1787 == _1464;
    assign _4087 = _4083 ? _4086 : gnd;
    assign _7220 = _1614 == _1464;
    assign _7221 = _7220 ? _1604 : g_prev_0;
    assign _7222 = _1783 ? _7221 : g_prev_0;
    assign _7224 = _4042 ? _3957 : _7222;
    assign _285 = _7224;
    always @(posedge _366) begin
        if (_364)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _285;
    end
    assign _4080 = _1604 == g_prev_0;
    assign _7225 = _1710 ? _1604 : _4076;
    assign _7226 = _1783 ? _4076 : _7225;
    assign _286 = _7226;
    always @(posedge _366) begin
        if (_364)
            _4076 <= _1252;
        else
            _4076 <= _286;
    end
    assign _4072 = ~ _1710;
    assign _7228 = _1710 ? _3957 : _4070;
    assign _7230 = _1783 ? _1252 : _7228;
    assign _7232 = _4042 ? _1252 : _7230;
    assign _287 = _7232;
    always @(posedge _366) begin
        if (_364)
            _4070 <= _1252;
        else
            _4070 <= _287;
    end
    assign _4066 = ~ _1588;
    assign _4067 = _1616 & _4066;
    assign _4071 = _4067 & _4070;
    assign _4073 = _4071 & _4072;
    assign _4077 = _4073 ? _4076 : _1604;
    assign _4065 = _1614 == _1464;
    assign _4081 = _4065 ? _4080 : _4077;
    assign _4088 = _4081 == _4087;
    assign _4089 = ~ _4088;
    assign _4090 = _1796 & _4089;
    assign _7243 = _4090 ? _7238 : _7242;
    assign _7234 = g_cnt_0 + _7704;
    assign _7235 = g_data_left_0 ? _7234 : g_cnt_0;
    assign _7236 = _1796 ? g_cnt_0 : _7235;
    assign _7237 = _1872 ? _7236 : g_cnt_0;
    assign _7238 = _1864 ? _7237 : g_cnt_0;
    assign _7244 = _1783 ? _7243 : _7238;
    assign _7246 = _4042 ? _1364 : _7244;
    assign _288 = _7246;
    always @(posedge _366) begin
        if (_364)
            g_cnt_0 <= _1364;
        else
            g_cnt_0 <= _288;
    end
    assign g_data_left_0 = g_cnt_0 < _1817;
    assign _1865 = _1796 | g_data_left_0;
    assign _1872 = _1865 | _1871;
    assign _7263 = _1872 ? _7262 : g_run_0;
    assign _7264 = _1864 ? _7263 : g_run_0;
    assign _7282 = _1783 ? _7281 : _7264;
    assign _7284 = _4042 ? _1260 : _7282;
    assign _289 = _7284;
    always @(posedge _366) begin
        if (_364)
            g_run_0 <= _1260;
        else
            g_run_0 <= _289;
    end
    assign _1795 = g_run_0 == _1794;
    assign _7292 = _303[1:1];
    assign _7293 = ~ _7292;
    assign _7288 = _1521[4:0];
    assign _7290 = _7288 == _3017;
    assign _7285 = _1521[5:5];
    assign _7287 = _7285 == _3957;
    assign _7291 = _7287 & _7290;
    assign _7294 = _7291 & _7293;
    assign _7295 = _7294 ? _1451 : _1786;
    assign _7296 = _4200 ? _7295 : _1786;
    assign _290 = _7296;
    always @(posedge _366) begin
        if (_364)
            _1786 <= _1473;
        else
            _1786 <= _290;
    end
    assign _1787 = _1786[1:0];
    assign _1789 = _1787 == _2831;
    assign _1790 = ~ _1789;
    assign _1796 = _1790 & _1795;
    assign _3936 = ~ _1796;
    assign _3937 = _3936 & g_data_left_0;
    assign _3940 = _3937 & _3939;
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
    assign _3941 = _1864 & _3940;
    assign _3947 = _3941 & _3946;
    assign _7297 = ~ _1586;
    assign _7298 = _1848 & _7297;
    assign _7299 = _7298 & _3947;
    assign _7303 = _7299 ? _1252 : _7301;
    assign _6823 = _305 == _3704;
    assign _7305 = _6823 ? _1252 : _7303;
    assign _6836 = _305 == _3698;
    assign _6834 = _305 == _3710;
    assign _6837 = _6834 | _6836;
    assign _6838 = _6837 | _2511;
    assign _7307 = _6838 ? _1252 : _7305;
    assign _291 = _7307;
    always @(posedge _366) begin
        if (_364)
            _2438 <= _1252;
        else
            _2438 <= _291;
    end
    assign _7309 = _2438 | _7308;
    assign _292 = _7309;
    assign _1849 = ~ _1586;
    assign _7317 = _303[1:1];
    assign _7318 = ~ _7317;
    assign _7313 = _1521[4:0];
    assign _7315 = _7313 == _3149;
    assign _7310 = _1521[5:5];
    assign _7312 = _7310 == _3957;
    assign _7316 = _7312 & _7315;
    assign _7319 = _7316 & _7318;
    assign _7320 = _7319 ? _1451 : _1847;
    assign _7321 = _4200 ? _7320 : _1847;
    assign _293 = _7321;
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
    assign _5475 = _1613 & _1611;
    assign _5474 = _1582 | _790;
    assign _5476 = _5474 | _5475;
    assign _5477 = _5476 | _1852;
    assign _5479 = _5477 & _5478;
    assign _7332 = _5479 ? _7331 : g_ph_0;
    assign _7334 = _4042 ? _1364 : _7332;
    assign _294 = _7334;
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
    assign _7335 = _1727 | _1734;
    assign _7336 = _1710 & _7335;
    assign _7341 = _7336 ? _7340 : _7339;
    assign _7343 = _4042 ? _1252 : _7341;
    assign _297 = _7343;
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
    assign _7351 = _303[1:1];
    assign _7352 = ~ _7351;
    assign _7347 = _1521[4:0];
    assign _7349 = _7347 == _2987;
    assign _7344 = _1521[5:5];
    assign _7346 = _7344 == _3957;
    assign _7350 = _7346 & _7349;
    assign _7353 = _7350 & _7352;
    assign _7354 = _7353 ? _1451 : _1630;
    assign _7355 = _4200 ? _7354 : _1630;
    assign _298 = _7355;
    always @(posedge _366) begin
        if (_364)
            _1630 <= _1473;
        else
            _1630 <= _298;
    end
    assign _7363 = _303[1:1];
    assign _7364 = ~ _7363;
    assign _7359 = _1521[4:0];
    assign _7361 = _7359 == _2993;
    assign _7356 = _1521[5:5];
    assign _7358 = _7356 == _3957;
    assign _7362 = _7358 & _7361;
    assign _7365 = _7362 & _7364;
    assign _7366 = _7365 ? _1451 : _1627;
    assign _7367 = _4200 ? _7366 : _1627;
    assign _299 = _7367;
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
                     _2831 };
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
    assign _7375 = _303[1:1];
    assign _7376 = ~ _7375;
    assign _7371 = _1521[4:0];
    assign _7373 = _7371 == _3011;
    assign _7368 = _1521[5:5];
    assign _7370 = _7368 == _3957;
    assign _7374 = _7370 & _7373;
    assign _7377 = _7374 & _7376;
    assign _7378 = _7377 ? _1451 : _1591;
    assign _7379 = _4200 ? _7378 : _1591;
    assign _300 = _7379;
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
    assign _7387 = _303[1:1];
    assign _7388 = ~ _7387;
    assign _7383 = _1521[4:0];
    assign _7385 = _7383 == _3005;
    assign _7380 = _1521[5:5];
    assign _7382 = _7380 == _3957;
    assign _7386 = _7382 & _7385;
    assign _7389 = _7386 & _7388;
    assign _7390 = _7389 ? _1451 : _1585;
    assign _7391 = _4200 ? _7390 : _1585;
    assign _301 = _7391;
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
    assign _7453 = _1783 ? _7452 : _7401;
    assign _1843 = _305 == _3710;
    assign _7455 = _1843 ? _2831 : _7453;
    assign _7089 = _305 == _3716;
    assign _7462 = _7089 ? _7461 : _7455;
    assign _4042 = _305 == _3704;
    assign _7469 = _4042 ? _7468 : _7462;
    assign _3783 = _305 == _3698;
    assign _3784 = _3783 | _2511;
    assign _7471 = _3784 ? _2831 : _7469;
    assign _302 = _7471;
    always @(posedge _366) begin
        if (_364)
            g_mode <= _2831;
        else
            g_mode <= _302;
    end
    assign _1613 = g_mode == _1464;
    assign _2434 = _1613 | _1582;
    assign _7472 = { _2434,
                     _2408 };
    assign _303 = _7472;
    assign _7480 = _303[0:0];
    assign _7481 = ~ _7480;
    assign _7476 = _1521[4:0];
    assign _7478 = _7476 == _3005;
    assign _7473 = _1521[5:5];
    assign _7475 = _7473 == _1252;
    assign _7479 = _7475 & _7478;
    assign _7482 = _7479 & _7481;
    assign _7483 = _7482 ? _1451 : _1959;
    assign _4199 = _1435 == _3710;
    assign _4200 = _1434 & _4199;
    assign _7484 = _4200 ? _7483 : _1959;
    assign _304 = _7484;
    always @(posedge _366) begin
        if (_364)
            _1959 <= _1473;
        else
            _1959 <= _304;
    end
    assign _1960 = _1959[0:0];
    assign _3986 = ~ _1960;
    assign _3987 = _1956 & _3986;
    assign _3989 = _3987 & _3988;
    assign _3991 = _3989 & _3990;
    assign _3995 = _3991 & _3994;
    assign _3996 = _3995 & _2153;
    assign _3999 = _3996 & _3998;
    assign _7499 = _3999 ? _2831 : _7497;
    assign _7551 = _2154 ? _7550 : _7499;
    assign _2214 = _305 == _3686;
    assign _7553 = _2214 ? _2831 : _7551;
    assign _6373 = _305 == _3692;
    assign _7560 = _6373 ? _7559 : _7553;
    assign _3985 = _305 == _3680;
    assign _7567 = _3985 ? _7566 : _7560;
    assign _2633 = _887[90:88];
    assign _2605 = _881[90:88];
    assign _2577 = _875[90:88];
    assign _2549 = _389[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2549;
        1:
            f_w_tx_pin <= _2577;
        2:
            f_w_tx_pin <= _2605;
        default:
            f_w_tx_pin <= _2633;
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
    assign _7485 = ~ _2546;
    assign _7486 = _1381 & _7485;
    assign _7489 = _7486 ? f_w_tx_pin : _1260;
    assign _305 = _7489;
    assign _3741 = _305 == _3698;
    assign _3742 = _3741 | _2511;
    assign _7569 = _3742 ? _2831 : _7567;
    assign _306 = _7569;
    always @(posedge _366) begin
        if (_364)
            g_mode_0 <= _2831;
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
    assign _3734 = _2261 & _3733;
    assign _5227 = _3734 | _3777;
    assign _7571 = _3881 == _2386;
    assign _7572 = _7571 ? _1451 : _1384;
    assign _7573 = _3879 ? _7572 : _1384;
    assign _307 = _7573;
    always @(posedge _366) begin
        if (_364)
            _1384 <= _1473;
        else
            _1384 <= _307;
    end
    assign _3735 = _1384[3:3];
    assign _5228 = _3735 & _5227;
    assign _308 = _5228;
    assign _4481 = _308 | _4480;
    assign _4483 = _4481 & _4482;
    assign _7574 = _4483 ^ _6956;
    assign _7580 = _7574 ? _7579 : _309;
    always @(posedge _366) begin
        if (_364)
            _7583 <= _2904;
        else
            _7583 <= _7580;
    end
    assign _309 = _7583;
    assign f_tx_empty = _309 == _2904;
    assign _7590 = ~ f_tx_empty;
    assign _7592 = _7590 & f_tx_head_mark;
    assign _7587 = f_a_tx_op == _1465;
    assign _3912 = _480[28:27];
    assign _887 = _388[511:400];
    assign _3910 = _887[95:94];
    assign _881 = _388[399:288];
    assign _3909 = _881[95:94];
    assign _3908 = _875[95:94];
    assign _3907 = _389[95:94];
    always @* begin
        case (f_winner)
        0:
            _3911 <= _3907;
        1:
            _3911 <= _3908;
        2:
            _3911 <= _3909;
        default:
            _3911 <= _3910;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3912 : _3911;
    assign _7585 = f_a_tx_op == _1464;
    assign _7588 = _7585 | _7587;
    assign _7589 = f_act_en & _7588;
    assign _7593 = _7589 ? _7592 : f_tx_last;
    assign _310 = _7593;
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
    assign _7614 = { _1267,
                     _7613 };
    assign _7608 = _430 + _7704;
    assign _7604 = _430 == _1249;
    assign _7605 = ~ _7604;
    assign _7606 = f_tick & _7605;
    assign _7609 = _7606 ? _7608 : _430;
    assign _7601 = f_a_rst[2:2];
    assign _7602 = f_act_en & _7601;
    assign _7615 = _7602 ? _7614 : _7609;
    assign _7617 = _2508 ? _1364 : _7615;
    assign _311 = _7617;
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
    assign _689 = { _2831,
                    f_tick };
    assign _686 = f_tage0 + _3680;
    assign _7619 = _373 == _1465;
    assign _7621 = _7619 ? _1260 : f_tage0;
    assign _7618 = _373 == _1464;
    assign _7622 = _7618 ? _690 : _7621;
    assign _312 = _7622;
    always @(posedge _366) begin
        if (_364)
            f_tage0 <= _1260;
        else
            f_tage0 <= _312;
    end
    assign _681 = f_tage0 == _3716;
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
    assign _663 = { _2831,
                    f_tick };
    assign _660 = f_tage1 + _3680;
    assign _7624 = _373 == _1465;
    assign _7626 = _7624 ? _1260 : f_tage1;
    assign _7623 = _373 == _1464;
    assign _7627 = _7623 ? _664 : _7626;
    assign _313 = _7627;
    always @(posedge _366) begin
        if (_364)
            f_tage1 <= _1260;
        else
            f_tage1 <= _313;
    end
    assign _655 = f_tage1 == _3716;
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
    assign _635 = { _2831,
                    f_tick };
    assign _632 = f_tage2 + _3680;
    assign _7629 = _373 == _1465;
    assign _7631 = _7629 ? _1260 : f_tage2;
    assign _7628 = _373 == _1464;
    assign _7632 = _7628 ? _636 : _7631;
    assign _314 = _7632;
    always @(posedge _366) begin
        if (_364)
            f_tage2 <= _1260;
        else
            f_tage2 <= _314;
    end
    assign _627 = f_tage2 == _3716;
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
    assign _609 = { _2831,
                    f_tick };
    assign _606 = f_tage3 + _3680;
    assign _7634 = _373 == _1465;
    assign _7636 = _7634 ? _1260 : f_tage3;
    assign _7633 = _373 == _1464;
    assign _7637 = _7633 ? _610 : _7636;
    assign _315 = _7637;
    always @(posedge _366) begin
        if (_364)
            f_tage3 <= _1260;
        else
            f_tage3 <= _315;
    end
    assign _601 = f_tage3 == _3716;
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
    assign _579 = { _2831,
                    f_tick };
    assign _576 = f_tage4 + _3680;
    assign _7639 = _373 == _1465;
    assign _7641 = _7639 ? _1260 : f_tage4;
    assign _7638 = _373 == _1464;
    assign _7642 = _7638 ? _580 : _7641;
    assign _316 = _7642;
    always @(posedge _366) begin
        if (_364)
            f_tage4 <= _1260;
        else
            f_tage4 <= _316;
    end
    assign _571 = f_tage4 == _3716;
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
    assign _553 = { _2831,
                    f_tick };
    assign _550 = f_tage5 + _3680;
    assign _7644 = _373 == _1465;
    assign _7646 = _7644 ? _1260 : f_tage5;
    assign _7643 = _373 == _1464;
    assign _7647 = _7643 ? _554 : _7646;
    assign _317 = _7647;
    always @(posedge _366) begin
        if (_364)
            f_tage5 <= _1260;
        else
            f_tage5 <= _317;
    end
    assign _545 = f_tage5 == _3716;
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
    assign _525 = { _2831,
                    f_tick };
    assign _522 = f_tage6 + _3680;
    assign _7649 = _373 == _1465;
    assign _7651 = _7649 ? _1260 : f_tage6;
    assign _7648 = _373 == _1464;
    assign _7652 = _7648 ? _526 : _7651;
    assign _318 = _7652;
    always @(posedge _366) begin
        if (_364)
            f_tage6 <= _1260;
        else
            f_tage6 <= _318;
    end
    assign _517 = f_tage6 == _3716;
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
    assign _499 = { _2831,
                    f_tick };
    assign _496 = f_tage7 + _3680;
    assign _7654 = _373 == _1465;
    assign _7656 = _7654 ? _1260 : f_tage7;
    assign _7653 = _373 == _1464;
    assign _7657 = _7653 ? _500 : _7656;
    assign _319 = _7657;
    always @(posedge _366) begin
        if (_364)
            f_tage7 <= _1260;
        else
            f_tage7 <= _319;
    end
    assign _477 = f_tage7 == _3716;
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
    assign _7660 = f_beat == _3680;
    assign _7661 = _7660 ? _339 : _387;
    assign _7658 = _373 == _1464;
    assign _7662 = _7658 ? _7661 : _387;
    assign _320 = _7662;
    always @(posedge _366) begin
        if (_364)
            _387 <= _1539;
        else
            _387 <= _320;
    end
    assign _454 = f_beat == _3680;
    assign _455 = f_in_fetch & _454;
    assign _456 = _455 ? _339 : _387;
    assign _7665 = f_beat == _3686;
    assign _7666 = _7665 ? _339 : _384;
    assign _7663 = _373 == _1464;
    assign _7667 = _7663 ? _7666 : _384;
    assign _321 = _7667;
    always @(posedge _366) begin
        if (_364)
            _384 <= _1539;
        else
            _384 <= _321;
    end
    assign _450 = f_beat == _3686;
    assign _451 = f_in_fetch & _450;
    assign _452 = _451 ? _339 : _384;
    assign _7670 = f_beat == _3692;
    assign _7671 = _7670 ? _339 : _381;
    assign _7668 = _373 == _1464;
    assign _7672 = _7668 ? _7671 : _381;
    assign _322 = _7672;
    always @(posedge _366) begin
        if (_364)
            _381 <= _1539;
        else
            _381 <= _322;
    end
    assign _446 = f_beat == _3692;
    assign _447 = f_in_fetch & _446;
    assign _448 = _447 ? _339 : _381;
    assign _442 = f_beat == _3698;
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
            _7611 <= f_adjage0;
        1:
            _7611 <= f_adjage1;
        2:
            _7611 <= f_adjage2;
        default:
            _7611 <= f_adjage3;
        endcase
    end
    assign _7613 = f_entry_now ? _1260 : _7611;
    assign _7687 = { _1267,
                     _7613 };
    assign _7684 = _427 + _7704;
    assign _7680 = _427 == _1249;
    assign _7681 = ~ _7680;
    assign _491 = 9'b111111111;
    assign _492 = _484 == _491;
    assign _489 = 6'b111111;
    assign _488 = _484[5:0];
    assign _490 = _488 == _489;
    assign _7673 = 9'b000000001;
    assign _7674 = _484 + _7673;
    assign _7676 = _2508 ? _4672 : _7674;
    assign _323 = _7676;
    always @(posedge _366) begin
        if (_364)
            _484 <= _4672;
        else
            _484 <= _323;
    end
    assign _485 = _484[2:0];
    assign _487 = _485 == _3716;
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
    assign _7682 = f_tick & _7681;
    assign _7685 = _7682 ? _7684 : _427;
    assign _7677 = f_a_rst[1:1];
    assign _7678 = f_act_en & _7677;
    assign _7688 = _7678 ? _7687 : _7685;
    assign _7690 = _2508 ? _1364 : _7688;
    assign _324 = _7690;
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
    assign _7692 = _373 == _1465;
    assign _7694 = _7692 ? _1473 : f_changed;
    assign _7691 = _373 == _1464;
    assign _7695 = _7691 ? f_changed_all : _7694;
    assign _7697 = _2508 ? _1473 : _7695;
    assign _325 = _7697;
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
    assign f_winner = f_fire0 ? _2831 : _1194;
    always @* begin
        case (f_winner)
        0:
            _7598 <= _7594;
        1:
            _7598 <= _7595;
        2:
            _7598 <= _7596;
        default:
            _7598 <= _7597;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7599 : _7598;
    assign _7698 = f_a_rst[0:0];
    assign _2513 = f_beat == _3698;
    assign f_in_fetch = _373 == _1464;
    assign f_entry_now = f_in_fetch & _2513;
    assign f_act_en = f_entry_now | _1381;
    assign _7699 = f_act_en & _7698;
    assign _7709 = _7699 ? _7708 : _7706;
    assign _7711 = _2508 ? _1364 : _7709;
    assign _328 = _7711;
    always @(posedge _366) begin
        if (_364)
            f_clk0 <= _1364;
        else
            f_clk0 <= _328;
    end
    assign _2868 = _480[33:32];
    always @* begin
        case (_2868)
        0:
            _2869 <= f_clk0;
        1:
            _2869 <= _427;
        2:
            _2869 <= _430;
        default:
            _2869 <= _430;
        endcase
    end
    assign _2867 = _480[49:34];
    assign _2870 = _2867 < _2869;
    assign _480 = _388[63:0];
    assign _2865 = _480[31:31];
    assign _2863 = ~ _1381;
    assign _2864 = f_in_eval & _2863;
    assign _2866 = _2864 & _2865;
    assign _2871 = _2866 & _2870;
    assign _2876 = _2871 & _2875;
    assign _2898 = _2876 | f_unexp_now;
    assign f_viol_now = _2898 | f_amb_now;
    assign _7717 = f_viol_now ? _7716 : f_beat;
    assign _7720 = _1381 ? _7719 : _7717;
    assign _7713 = _373 == _1465;
    assign _7721 = _7713 ? _7720 : f_beat;
    assign _7712 = _373 == _1464;
    assign _7724 = _7712 ? _7723 : _7721;
    assign _7726 = _2508 ? _1260 : _7724;
    assign _329 = _7726;
    always @(posedge _366) begin
        if (_364)
            f_beat <= _1260;
        else
            f_beat <= _329;
    end
    assign _7729 = f_beat == _3698;
    assign _7730 = _7729 ? _339 : _378;
    assign _7727 = _373 == _1464;
    assign _7731 = _7727 ? _7730 : _378;
    assign _330 = _7731;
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
    assign _7995 = _1381 ? _7994 : _7992;
    assign _7980 = _373 == _1523;
    assign _7982 = _7980 ? _2831 : _373;
    assign _7978 = _373 == _1465;
    assign _7996 = _7978 ? _7995 : _7982;
    assign _7977 = _373 == _1464;
    assign _7999 = _7977 ? _7998 : _7996;
    assign _7734 = _1451[1:1];
    assign _7733 = _3881 == _2391;
    assign _7735 = _7733 ? _7734 : _1252;
    assign _7736 = _3879 ? _7735 : _1252;
    assign _331 = _7736;
    always @(posedge _366) begin
        if (_364)
            _2511 <= _1252;
        else
            _2511 <= _331;
    end
    assign _8001 = _2511 ? _2831 : _7999;
    assign _7739 = _1451[5:0];
    assign _7738 = _3881 == _2376;
    assign _7740 = _7738 ? _7739 : _2504;
    assign _7741 = _3879 ? _7740 : _2504;
    assign _332 = _7741;
    always @(posedge _366) begin
        if (_364)
            _2504 <= _2904;
        else
            _2504 <= _332;
    end
    assign _2505 = { gnd,
                     _2504 };
    assign _2506 = _2505 < _1563;
    assign _7744 = _1451[5:0];
    assign _7743 = _3881 == _2381;
    assign _7745 = _7743 ? _7744 : _2499;
    assign _7746 = _3879 ? _7745 : _2499;
    assign _333 = _7746;
    always @(posedge _366) begin
        if (_364)
            _2499 <= _2904;
        else
            _2499 <= _333;
    end
    assign gnd = 1'b0;
    assign _2500 = { gnd,
                     _2499 };
    assign _2501 = _2500 < _1563;
    assign _2507 = _2501 & _2506;
    assign _7753 = _7752 ? _1451 : _7749;
    assign _7754 = _3968 ? _7753 : _7749;
    assign _334 = _7754;
    always @(posedge _366) begin
        if (_364)
            _7749 <= _1473;
        else
            _7749 <= _334;
    end
    assign _7761 = _7760 ? _1451 : _7757;
    assign _7762 = _3968 ? _7761 : _7757;
    assign _335 = _7762;
    always @(posedge _366) begin
        if (_364)
            _7757 <= _1473;
        else
            _7757 <= _335;
    end
    assign _7769 = _7768 ? _1451 : _7765;
    assign _7770 = _3968 ? _7769 : _7765;
    assign _336 = _7770;
    always @(posedge _366) begin
        if (_364)
            _7765 <= _1473;
        else
            _7765 <= _336;
    end
    assign _7777 = _7776 ? _1451 : _7773;
    assign _7778 = _3968 ? _7777 : _7773;
    assign _337 = _7778;
    always @(posedge _366) begin
        if (_364)
            _7773 <= _1473;
        else
            _7773 <= _337;
    end
    assign _7966 = { _7773,
                     _7765,
                     _7757,
                     _7749 };
    assign _7964 = 32'b11111111111111111111111111111111;
    assign _7893 = 32'b11101101101110001000001100100000;
    assign _7891 = _7885[31:1];
    assign _7892 = { _1252,
                     _7891 };
    assign _7894 = _7892 ^ _7893;
    assign _7888 = _7885[31:1];
    assign _7889 = { _1252,
                     _7888 };
    assign _7881 = _7875[31:1];
    assign _7882 = { _1252,
                     _7881 };
    assign _7884 = _7882 ^ _7893;
    assign _7878 = _7875[31:1];
    assign _7879 = { _1252,
                     _7878 };
    assign _7871 = _7865[31:1];
    assign _7872 = { _1252,
                     _7871 };
    assign _7874 = _7872 ^ _7893;
    assign _7868 = _7865[31:1];
    assign _7869 = { _1252,
                     _7868 };
    assign _7861 = _7855[31:1];
    assign _7862 = { _1252,
                     _7861 };
    assign _7864 = _7862 ^ _7893;
    assign _7858 = _7855[31:1];
    assign _7859 = { _1252,
                     _7858 };
    assign _7851 = _7845[31:1];
    assign _7852 = { _1252,
                     _7851 };
    assign _7854 = _7852 ^ _7893;
    assign _7848 = _7845[31:1];
    assign _7849 = { _1252,
                     _7848 };
    assign _7841 = _7835[31:1];
    assign _7842 = { _1252,
                     _7841 };
    assign _7844 = _7842 ^ _7893;
    assign _7838 = _7835[31:1];
    assign _7839 = { _1252,
                     _7838 };
    assign _7831 = _7825[31:1];
    assign _7832 = { _1252,
                     _7831 };
    assign _7834 = _7832 ^ _7893;
    assign _7828 = _7825[31:1];
    assign _7829 = { _1252,
                     _7828 };
    assign _7821 = _7815[31:1];
    assign _7822 = { _1252,
                     _7821 };
    assign _7824 = _7822 ^ _7893;
    assign _7818 = _7815[31:1];
    assign _7819 = { _1252,
                     _7818 };
    assign _7812 = _339[127:120];
    assign _7811 = _339[119:112];
    assign _7810 = _339[111:104];
    assign _7809 = _339[103:96];
    assign _7808 = _339[95:88];
    assign _7807 = _339[87:80];
    assign _7806 = _339[79:72];
    assign _7805 = _339[71:64];
    assign _7804 = _339[63:56];
    assign _7803 = _339[55:48];
    assign _7802 = _339[47:40];
    assign _7801 = _339[39:32];
    assign _7800 = _339[31:24];
    assign _7799 = _339[23:16];
    assign _7798 = _339[15:8];
    assign _339 = ram_rec_rdata;
    assign _7797 = _339[7:0];
    assign _7794 = 13'b0000000000001;
    assign _7795 = f_sw_cnt - _7794;
    assign _7796 = _7795[3:0];
    always @* begin
        case (_7796)
        0:
            _7813 <= _7797;
        1:
            _7813 <= _7798;
        2:
            _7813 <= _7799;
        3:
            _7813 <= _7800;
        4:
            _7813 <= _7801;
        5:
            _7813 <= _7802;
        6:
            _7813 <= _7803;
        7:
            _7813 <= _7804;
        8:
            _7813 <= _7805;
        9:
            _7813 <= _7806;
        10:
            _7813 <= _7807;
        11:
            _7813 <= _7808;
        12:
            _7813 <= _7809;
        13:
            _7813 <= _7810;
        14:
            _7813 <= _7811;
        default:
            _7813 <= _7812;
        endcase
    end
    assign _7814 = { _4105,
                     _7813 };
    assign _7791 = f_sw_cnt == _1267;
    assign _7792 = ~ _7791;
    assign _7896 = _7792 ? _7895 : _7789;
    assign _7789 = _7784 ? _7964 : _7787;
    assign _7897 = f_sweeping ? _7896 : _7789;
    assign _340 = _7897;
    always @(posedge _366) begin
        if (_364)
            _7787 <= _7964;
        else
            _7787 <= _340;
    end
    assign _7815 = _7787 ^ _7814;
    assign _7816 = _7815[0:0];
    assign _7825 = _7816 ? _7824 : _7819;
    assign _7826 = _7825[0:0];
    assign _7835 = _7826 ? _7834 : _7829;
    assign _7836 = _7835[0:0];
    assign _7845 = _7836 ? _7844 : _7839;
    assign _7846 = _7845[0:0];
    assign _7855 = _7846 ? _7854 : _7849;
    assign _7856 = _7855[0:0];
    assign _7865 = _7856 ? _7864 : _7859;
    assign _7866 = _7865[0:0];
    assign _7875 = _7866 ? _7874 : _7869;
    assign _7876 = _7875[0:0];
    assign _7885 = _7876 ? _7884 : _7879;
    assign _7886 = _7885[0:0];
    assign _7895 = _7886 ? _7894 : _7889;
    assign _7965 = _7895 ^ _7964;
    assign f_sw_match = _7965 == _7966;
    assign _7968 = f_sw_last ? f_sw_match : _7963;
    assign _7970 = _7951 ? _1252 : _7968;
    assign _1908 = ~ f_sweeping;
    assign _1907 = _1906 & _1501;
    assign f_store_we = _1907 & _1908;
    assign _7958 = f_store_we | _7948;
    assign _7959 = _7958 | f_spec_we;
    assign _7961 = _7959 ? _1252 : f_image_valid;
    assign _7963 = _7784 ? _1252 : _7961;
    assign _1562 = 7'b1000000;
    assign _7910 = _1562 < _7900;
    assign _7904 = _1451[6:0];
    assign _7905 = _7903 ? _7904 : _7900;
    assign _7906 = _3968 ? _7905 : _7900;
    assign _341 = _7906;
    always @(posedge _366) begin
        if (_364)
            _7900 <= _1460;
        else
            _7900 <= _341;
    end
    assign _7908 = _7900 == _1460;
    assign _7911 = _7908 | _7910;
    assign _7913 = _7911 ? _1562 : _7900;
    assign _7914 = f_spec_we ? _7913 : _1563;
    assign _342 = _7914;
    always @(posedge _366) begin
        if (_364)
            _1563 <= _1562;
        else
            _1563 <= _342;
    end
    assign _1565 = { _1563,
                     _2904 };
    assign _7918 = f_sw_cnt + _7794;
    assign _7916 = _7784 ? _1267 : f_sw_cnt;
    assign _7919 = f_sweeping ? _7918 : _7916;
    assign _343 = _7919;
    always @(posedge _366) begin
        if (_364)
            f_sw_cnt <= _1267;
        else
            f_sw_cnt <= _343;
    end
    assign f_sw_last = f_sw_cnt == _1565;
    assign _7954 = f_sw_last ? _1252 : _7944;
    assign _7901 = _1521[3:0];
    assign _7903 = _7901 == _2321;
    assign _7922 = _7903 ? _3957 : _1252;
    assign _7923 = _3968 ? _7922 : _1252;
    assign _344 = _7923;
    always @(posedge _366) begin
        if (_364)
            _4125 <= _1252;
        else
            _4125 <= _344;
    end
    assign f_spec_we = _4125 & _1501;
    assign _7750 = _1521[3:0];
    assign _7752 = _7750 == _2351;
    assign _7926 = _7752 ? _3957 : _1252;
    assign _7758 = _1521[3:0];
    assign _7760 = _7758 == _2346;
    assign _7928 = _7760 ? _3957 : _7926;
    assign _7766 = _1521[3:0];
    assign _7768 = _7766 == _2341;
    assign _7930 = _7768 ? _3957 : _7928;
    assign _7774 = _1521[3:0];
    assign _7776 = _7774 == _2336;
    assign _7932 = _7776 ? _3957 : _7930;
    assign _3967 = _1521[4:4];
    assign _3964 = _1521[5:5];
    assign _3965 = ~ _3964;
    assign _3962 = _1435 == _1260;
    assign _3963 = _1434 & _3962;
    assign _3966 = _3963 & _3965;
    assign _3968 = _3966 & _3967;
    assign _7933 = _3968 ? _7932 : _1252;
    assign _345 = _7933;
    always @(posedge _366) begin
        if (_364)
            _7948 <= _1252;
        else
            _7948 <= _345;
    end
    assign _2467 = _1521[3:0];
    assign _2469 = _2467 == _2315;
    assign _7936 = _2469 ? _3957 : _1252;
    assign _1536 = _1435 == _3680;
    assign _1537 = _1434 & _1536;
    assign _7937 = _1537 ? _7936 : _1252;
    assign _346 = _7937;
    always @(posedge _366) begin
        if (_364)
            _1906 <= _1252;
        else
            _1906 <= _346;
    end
    assign _7945 = _2492 | _1906;
    assign _7949 = _7945 | _7948;
    assign _7950 = _7949 | f_spec_we;
    assign _7951 = f_sweeping & _7950;
    assign _7956 = _7951 ? _1252 : _7954;
    assign _7783 = ~ f_sweeping;
    assign _7940 = _1451[4:4];
    assign _7939 = _3881 == _2391;
    assign _7941 = _7939 ? _7940 : _1252;
    assign _7942 = _3879 ? _7941 : _1252;
    assign _347 = _7942;
    always @(posedge _366) begin
        if (_364)
            _7781 <= _1252;
        else
            _7781 <= _347;
    end
    assign _7782 = _7781 & _1501;
    assign _7784 = _7782 & _7783;
    assign _7944 = _7784 ? _3957 : f_sweeping;
    assign _7957 = f_sweeping ? _7956 : _7944;
    assign _348 = _7957;
    always @(posedge _366) begin
        if (_364)
            f_sweeping <= _1252;
        else
            f_sweeping <= _348;
    end
    assign _7971 = f_sweeping ? _7970 : _7963;
    assign _349 = _7971;
    always @(posedge _366) begin
        if (_364)
            f_image_valid <= _1252;
        else
            f_image_valid <= _349;
    end
    assign _7974 = _1451[0:0];
    assign _3881 = _1521[3:0];
    assign _7973 = _3881 == _2391;
    assign _7975 = _7973 ? _7974 : _1252;
    assign _3877 = _1521[4:4];
    assign _3878 = ~ _3877;
    assign _3874 = _1521[5:5];
    assign _3875 = ~ _3874;
    assign _3872 = _1435 == _1260;
    assign _1433 = ~ _1432;
    assign _1428 = _1422 & _1427;
    assign _1434 = _1428 & _1433;
    assign _3873 = _1434 & _3872;
    assign _3876 = _3873 & _3875;
    assign _3879 = _3876 & _3878;
    assign _7976 = _3879 ? _7975 : _1252;
    assign _350 = _7976;
    always @(posedge _366) begin
        if (_364)
            _2492 <= _1252;
        else
            _2492 <= _350;
    end
    assign _2496 = _2492 & f_image_valid;
    assign _2508 = _2496 & _2507;
    assign _8003 = _2508 ? _1464 : _8001;
    assign _351 = _8003;
    always @(posedge _366) begin
        if (_364)
            _373 <= _2831;
        else
            _373 <= _351;
    end
    assign _1501 = _373 == _2831;
    assign _2858 = ~ _1501;
    assign _352 = _2858;
    assign _8067 = { _352,
                     _122,
                     _120,
                     _113,
                     _8065,
                     _8066,
                     _110,
                     _109 };
    assign _8064 = _1521[3:0];
    always @* begin
        case (_8064)
        0:
            _8081 <= _8067;
        1:
            _8081 <= _1384;
        2:
            _8081 <= _8069;
        3:
            _8081 <= _8071;
        4:
            _8081 <= _2671;
        5:
            _8081 <= _769;
        6:
            _8081 <= _8072;
        7:
            _8081 <= _8074;
        8:
            _8081 <= _8075;
        9:
            _8081 <= _8076;
        10:
            _8081 <= _8077;
        11:
            _8081 <= _8078;
        12:
            _8081 <= _8079;
        13:
            _8081 <= _8080;
        14:
            _8081 <= _5319;
        default:
            _8081 <= _5312;
        endcase
    end
    assign _8063 = _1521[4:4];
    assign _8099 = _8063 ? _8098 : _8081;
    assign _8022 = _1521[15:3];
    assign _8024 = { _8022,
                     _1260 };
    assign _8021 = _1521 + _7704;
    assign _8016 = _1521[2:0];
    assign _8018 = _8016 == _3704;
    assign _8015 = _1435 == _3692;
    assign _8019 = _8015 & _8018;
    assign _8025 = _8019 ? _8024 : _8021;
    assign _8011 = _1521[15:8];
    assign _8012 = { _8011,
                     _1451 };
    assign _8008 = _1521[7:0];
    assign _8009 = { _1451,
                     _8008 };
    assign _8007 = _1425 == _1464;
    assign _8010 = _8007 ? _8009 : _1521;
    assign _8005 = _1425 == _1465;
    assign _8013 = _8005 ? _8012 : _8010;
    assign _8026 = _1427 ? _8025 : _8013;
    assign _8027 = _1422 ? _8026 : _1521;
    assign _353 = _8027;
    always @(posedge _366) begin
        if (_364)
            _1521 <= _1364;
        else
            _1521 <= _353;
    end
    assign _8062 = _1521[5:5];
    assign _8120 = _8062 ? _8119 : _8099;
    assign _1435 = _1431[2:0];
    always @* begin
        case (_1435)
        0:
            _8144 <= _8120;
        1:
            _8144 <= _1473;
        2:
            _8144 <= _8127;
        3:
            _8144 <= _8137;
        4:
            _8144 <= _1473;
        5:
            _8144 <= _8140;
        6:
            _8144 <= _1473;
        default:
            _8144 <= _8143;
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
    assign _8028 = _1451[6:0];
    assign _8029 = _1416 ? _8028 : _1444;
    assign _356 = _8029;
    always @(posedge _366) begin
        if (_364)
            _1444 <= _1460;
        else
            _1444 <= _356;
    end
    assign _1451 = { _1444,
                     _1450 };
    assign _8035 = _1425 == _2831;
    assign _8036 = _8035 ? _1451 : _1431;
    assign _8037 = _1422 ? _8036 : _1431;
    assign _8039 = _8033 ? _1473 : _8037;
    assign _357 = _8039;
    always @(posedge _366) begin
        if (_364)
            _1431 <= _1473;
        else
            _1431 <= _357;
    end
    assign _1432 = _1431[7:7];
    assign _8044 = _1425 + _1464;
    assign _8041 = _1425 == _1523;
    assign _8042 = ~ _8041;
    assign _8045 = _8042 ? _8044 : _1425;
    assign _1421 = _1419 == _3716;
    assign _1422 = _1416 & _1421;
    assign _8046 = _1422 ? _8045 : _1425;
    assign _8048 = _8033 ? _2831 : _8046;
    assign _358 = _8048;
    always @(posedge _366) begin
        if (_364)
            _1425 <= _2831;
        else
            _1425 <= _358;
    end
    assign _1427 = _1425 == _1523;
    assign _8060 = _1427 & _1432;
    assign _8145 = _8060 ? _8144 : _1473;
    assign _8057 = _8056[6:0];
    assign _8059 = { _8057,
                     _1252 };
    assign _8050 = _1419 + _3680;
    assign _1415 = ~ _1414;
    assign _1411 = _1404 & _1410;
    assign _1416 = _1411 & _1415;
    assign _8051 = _1416 ? _8050 : _1419;
    assign _8053 = _8033 ? _1260 : _8051;
    assign _359 = _8053;
    always @(posedge _366) begin
        if (_364)
            _1419 <= _1260;
        else
            _1419 <= _359;
    end
    assign _4108 = _1419 == _1260;
    assign _8146 = _4108 ? _8145 : _8059;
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
    assign _4101 = ~ _1410;
    assign _4102 = _1404 & _4101;
    assign _4103 = _4102 & _1414;
    assign _8147 = _4103 ? _8146 : _8056;
    assign _8032 = ~ _1403;
    always @(posedge _366) begin
        if (_364)
            _8031 <= vdd;
        else
            _8031 <= _1403;
    end
    assign _8033 = _8031 & _8032;
    assign _8151 = _8033 ? _8150 : _8147;
    assign _362 = _8151;
    always @(posedge _366) begin
        if (_364)
            _8056 <= _1473;
        else
            _8056 <= _362;
    end
    assign _8152 = _8056[7:7];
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
    assign _8153 = _1404 & _8152;
    assign miso = _8153;
    assign irq = _2931;
    assign viol = _2902;
    assign entry = f_in_fetch;
    assign dbg = _2897;
    assign pins_out = _2845;
    assign pins_oe = _2764;
    assign ram_rec_addr = _2489;
    assign ram_rec_re = _2463;
    assign ram_rec_we = _2397;
    assign ram_rec_wdata = _2396;
    assign ram_cov_addr = _1534;
    assign ram_cov_re = _1515;
    assign ram_cov_we = _1512;
    assign ram_cov_wdata = _1496;

endmodule
