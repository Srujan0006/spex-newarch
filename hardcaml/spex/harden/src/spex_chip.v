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
    output [8:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [8:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1567;
    wire _1564;
    wire _1565;
    wire [11:0] _1566;
    wire _1568;
    wire [11:0] _1569;
    wire [11:0] _1570;
    wire [11:0] _1556;
    wire [11:0] _1346;
    wire [11:0] _1343;
    wire [12:0] _1340;
    wire [9:0] _1337;
    wire [12:0] _1338;
    wire [12:0] _1339;
    wire [2:0] _1333;
    reg [2:0] _1313;
    wire [2:0] _1;
    reg [2:0] _1334;
    wire [12:0] _1335;
    wire [12:0] _1320;
    wire [12:0] _1319;
    wire [15:0] _1314;
    wire _1318;
    wire [12:0] _1321;
    wire [12:0] _2;
    reg [12:0] _1330;
    wire _1336;
    wire [12:0] _1341;
    wire [12:0] _1327;
    wire _1342;
    wire [11:0] _1345;
    wire _1325;
    wire [15:0] _1322;
    wire _1323;
    wire _3;
    reg _1326;
    wire [11:0] _1347;
    wire [11:0] _4;
    reg [11:0] _1557;
    wire [11:0] _1350;
    reg [1:0] _1316;
    reg [15:0] _1317;
    wire [15:0] _1348;
    wire _1349;
    wire [11:0] _1352;
    wire [11:0] _5;
    reg [11:0] _1554;
    wire _1558;
    wire _1559;
    wire [11:0] _1560;
    wire [11:0] _1551;
    wire _1561;
    wire [11:0] _1562;
    wire [7:0] _1549;
    wire _1550;
    wire [11:0] _1563;
    wire [7:0] _1547;
    wire [7:0] _1546;
    wire [1:0] _1541;
    wire [1:0] _1540;
    wire _1474;
    wire _1466;
    wire _1475;
    wire _6;
    reg _1539;
    wire [1:0] _1542;
    wire [6:0] _1536;
    wire [8:0] _1543;
    wire [7:0] _1534;
    wire [8:0] _1535;
    wire [8:0] _1544;
    wire _1545;
    wire [7:0] _1548;
    wire [31:0] _1571;
    wire [31:0] _1516;
    wire [23:0] _1528;
    wire [31:0] _1529;
    wire [31:0] _1530;
    wire [31:0] _7;
    reg [31:0] _1517;
    wire [31:0] _1572;
    wire _1588;
    wire _1586;
    wire _1581;
    wire _1579;
    wire _1578;
    wire _1580;
    wire _1582;
    wire f_host_cov_we;
    wire _1590;
    wire _1589;
    wire _1591;
    wire [8:0] _1608;
    wire [8:0] _11;
    reg [8:0] _1609;
    wire [8:0] _1601;
    wire [8:0] _1602;
    wire [8:0] _1603;
    wire [8:0] _12;
    reg [8:0] _1594;
    wire [8:0] _1604;
    wire [8:0] _1605;
    wire [8:0] _1606;
    wire [8:0] _1610;
    wire [127:0] _1615;
    wire [119:0] _1617;
    wire [127:0] _1618;
    wire [127:0] _1619;
    wire [127:0] _14;
    reg [127:0] _1616;
    wire [7:0] _2496;
    wire [3:0] _2494;
    wire [3:0] _2493;
    wire _2495;
    wire [7:0] _2497;
    wire [7:0] _2491;
    wire [3:0] _2489;
    wire [3:0] _2488;
    wire _2490;
    wire [7:0] _2492;
    wire [7:0] _2486;
    wire [3:0] _2484;
    wire [3:0] _2483;
    wire _2485;
    wire [7:0] _2487;
    wire [7:0] _2481;
    wire [3:0] _2479;
    wire [3:0] _2478;
    wire _2480;
    wire [7:0] _2482;
    wire [7:0] _2476;
    wire [3:0] _2474;
    wire [3:0] _2473;
    wire _2475;
    wire [7:0] _2477;
    wire [7:0] _2471;
    wire [3:0] _2469;
    wire [3:0] _2468;
    wire _2470;
    wire [7:0] _2472;
    wire [7:0] _2466;
    wire [3:0] _2464;
    wire [3:0] _2463;
    wire _2465;
    wire [7:0] _2467;
    wire [7:0] _2461;
    wire [3:0] _2459;
    wire [3:0] _2458;
    wire _2460;
    wire [7:0] _2462;
    wire [7:0] _2456;
    wire [3:0] _2454;
    wire [3:0] _2453;
    wire _2455;
    wire [7:0] _2457;
    wire [7:0] _2451;
    wire [3:0] _2449;
    wire [3:0] _2448;
    wire _2450;
    wire [7:0] _2452;
    wire [7:0] _2446;
    wire [3:0] _2444;
    wire [3:0] _2443;
    wire _2445;
    wire [7:0] _2447;
    wire [7:0] _2441;
    wire [3:0] _2439;
    wire [3:0] _2438;
    wire _2440;
    wire [7:0] _2442;
    wire [7:0] _2436;
    wire [3:0] _2434;
    wire [3:0] _2433;
    wire _2435;
    wire [7:0] _2437;
    wire [7:0] _2431;
    wire [3:0] _2429;
    wire [3:0] _2428;
    wire _2430;
    wire [7:0] _2432;
    wire [7:0] _2426;
    wire [3:0] _2424;
    wire [3:0] _2423;
    wire _2425;
    wire [7:0] _2427;
    wire [7:0] _1626;
    wire [7:0] _15;
    reg [7:0] _1625;
    wire [7:0] _1653;
    wire [7:0] _16;
    reg [7:0] _1652;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2054;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2406;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2421;
    wire [7:0] _2420;
    wire [3:0] _2418;
    wire [3:0] _2417;
    wire _2419;
    wire [7:0] _2422;
    wire [127:0] _2498;
    wire [127:0] _2499;
    wire _2500;
    wire _2554;
    wire _2565;
    wire _2501;
    wire _2566;
    wire _2581;
    wire [1:0] _2609;
    wire [1:0] _2608;
    wire [1:0] _2610;
    wire [2:0] f_beat;
    wire [1:0] _2612;
    wire [8:0] _2613;
    wire [8:0] _2606;
    wire [8:0] _2588;
    wire [8:0] _2589;
    wire [8:0] _2590;
    wire [8:0] _24;
    reg [8:0] _2584;
    wire [1:0] _2599;
    wire [8:0] _2600;
    wire [8:0] _2598;
    wire [8:0] _2601;
    wire [8:0] _2602;
    wire [8:0] _2607;
    wire [8:0] _2614;
    wire [7:0] _2829;
    wire [7:0] _2830;
    wire [7:0] _2676;
    wire [7:0] _2675;
    wire [7:0] _2677;
    wire [7:0] _2673;
    wire [7:0] _2672;
    wire [7:0] _2671;
    wire [7:0] _2670;
    reg [7:0] _2674;
    wire [7:0] _2678;
    wire [7:0] _2679;
    wire [7:0] _2668;
    wire [7:0] _2669;
    wire [7:0] _2680;
    wire [7:0] _2730;
    wire [7:0] _2731;
    wire [7:0] _2733;
    wire [7:0] _2735;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2831;
    wire [7:0] _2867;
    wire _2826;
    wire _2825;
    wire _2823;
    wire _2824;
    wire _2822;
    wire _2821;
    wire _2820;
    wire [2:0] _2819;
    reg _2827;
    wire _2817;
    wire _2816;
    wire _2814;
    wire _2815;
    wire _2813;
    wire _2812;
    wire _2811;
    wire [2:0] _2810;
    reg _2818;
    wire _2808;
    wire _2807;
    wire _2805;
    wire _2806;
    wire _2804;
    wire _2803;
    wire _2802;
    wire [2:0] _2801;
    reg _2809;
    wire _2799;
    wire _2798;
    wire _2796;
    wire _2797;
    wire _2795;
    wire _2794;
    wire _2793;
    wire [2:0] _2792;
    reg _2800;
    wire _2790;
    wire _2789;
    wire _2787;
    wire _2788;
    wire _2786;
    wire _2785;
    wire _2784;
    wire [2:0] _2783;
    reg _2791;
    wire _2781;
    wire _2780;
    wire _2778;
    wire _2779;
    wire _2777;
    wire _2776;
    wire _2775;
    wire [2:0] _2774;
    reg _2782;
    wire _2772;
    wire _2771;
    wire _2769;
    wire _2770;
    wire _2768;
    wire _2767;
    wire _2766;
    wire [2:0] _2765;
    reg _2773;
    wire _2763;
    wire _2762;
    wire _2758;
    wire _2759;
    wire _2757;
    wire _2756;
    wire [3:0] _2858;
    wire [7:0] _2860;
    wire [1:0] _2855;
    wire [5:0] _2854;
    wire [7:0] _2856;
    wire [6:0] _2850;
    wire [7:0] _2852;
    wire _2849;
    wire [7:0] _2853;
    wire _2848;
    wire [7:0] _2857;
    wire _2847;
    wire [7:0] _2861;
    wire [7:0] _2862;
    wire [3:0] _2725;
    wire [7:0] _2727;
    wire [5:0] _2721;
    wire [7:0] _2723;
    wire [6:0] _2717;
    wire [7:0] _2719;
    wire [7:0] _2714;
    wire [7:0] _2713;
    wire [7:0] _2712;
    reg [7:0] _2716;
    wire _2696;
    wire [7:0] _2720;
    wire _2695;
    wire [7:0] _2724;
    wire _2694;
    wire [7:0] _2728;
    wire _2681;
    wire f_a_tx_en;
    wire [7:0] _2729;
    wire [7:0] _2845;
    wire [7:0] _2840;
    wire [7:0] _2839;
    wire [7:0] _2841;
    wire [7:0] _2837;
    wire [7:0] _2836;
    wire [7:0] _2835;
    wire [7:0] _2834;
    reg [7:0] _2838;
    wire [7:0] _2842;
    wire [7:0] _2843;
    wire [7:0] _2665;
    wire [7:0] _2663;
    wire [7:0] _2666;
    wire [7:0] _2661;
    wire [7:0] _2660;
    wire [7:0] _2659;
    wire [7:0] _2658;
    reg [7:0] _2662;
    wire [7:0] f_a_mask;
    wire [7:0] _2832;
    wire [7:0] _2833;
    wire [7:0] _2844;
    wire [7:0] _2846;
    wire [7:0] _2863;
    wire _2652;
    wire f_drive;
    wire _2654;
    wire [7:0] _2864;
    wire [7:0] _2866;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2753;
    wire [23:0] _2748;
    wire [2:0] _2749;
    reg _2764;
    wire [7:0] _2828;
    wire [7:0] _2868;
    reg [1:0] _2912;
    wire [3:0] _2919;
    reg _2878;
    wire [3:0] _2885;
    reg [1:0] _2874;
    wire [1:0] _2871;
    wire [3:0] _2875;
    wire [3:0] _2870;
    wire [1:0] _2869;
    reg [3:0] _2920;
    reg _2925;
    wire _8002;
    wire _8001;
    wire [7:0] _8003;
    wire [7:0] _2981;
    wire [7:0] _34;
    reg [7:0] _2960;
    wire [7:0] _35;
    wire [7:0] _7996;
    wire [4:0] _3196;
    wire _3197;
    wire _3198;
    reg [7:0] _3199;
    wire [4:0] _3190;
    wire _3191;
    wire _3192;
    reg [7:0] _3193;
    wire [4:0] _3184;
    wire _3185;
    wire _3186;
    reg [7:0] _3187;
    wire [4:0] _3178;
    wire _3179;
    wire _3180;
    reg [7:0] _3181;
    wire [4:0] _3172;
    wire _3173;
    wire _3174;
    reg [7:0] _3175;
    wire [4:0] _3166;
    wire _3167;
    wire _3168;
    reg [7:0] _3169;
    wire [4:0] _3160;
    wire _3161;
    wire _3162;
    reg [7:0] _3163;
    wire [4:0] _3154;
    wire _3155;
    wire _3156;
    reg [7:0] _3157;
    wire [4:0] _3148;
    wire _3149;
    wire _3150;
    reg [7:0] _3151;
    wire [4:0] _3142;
    wire _3143;
    wire _3144;
    reg [7:0] _3145;
    wire [4:0] _3136;
    wire _3137;
    wire _3138;
    reg [7:0] _3139;
    wire [4:0] _3130;
    wire _3131;
    wire _3132;
    reg [7:0] _3133;
    wire [4:0] _3124;
    wire _3125;
    wire _3126;
    reg [7:0] _3127;
    wire [4:0] _3118;
    wire _3119;
    wire _3120;
    reg [7:0] _3121;
    wire [4:0] _3112;
    wire _3113;
    wire _3114;
    reg [7:0] _3115;
    wire [4:0] _3106;
    wire _3107;
    wire _3108;
    reg [7:0] _3109;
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
    wire [4:0] _2992;
    wire [4:0] _2993;
    wire [4:0] _2987;
    wire [4:0] _2988;
    wire [4:0] _2994;
    reg [4:0] _2997;
    wire [4:0] _36;
    wire _3011;
    wire _3012;
    reg [7:0] _3013;
    wire [4:0] _3006;
    wire [4:0] _3007;
    wire [4:0] _37;
    reg [4:0] _2991;
    reg [7:0] _3200;
    wire [7:0] _38;
    wire [7:0] _7993;
    wire [7:0] _7987;
    wire [7:0] _7986;
    wire [7:0] _7985;
    wire [7:0] _7984;
    wire [7:0] _7983;
    wire [7:0] _7982;
    wire [2:0] _3742;
    wire _3743;
    wire _3744;
    wire [55:0] _3741;
    reg [55:0] _3745;
    wire [2:0] _3736;
    wire _3737;
    wire _3738;
    reg [55:0] _3739;
    wire [2:0] _3730;
    wire _3731;
    wire _3732;
    reg [55:0] _3733;
    wire [2:0] _3724;
    wire _3725;
    wire _3726;
    reg [55:0] _3727;
    wire [2:0] _3718;
    wire _3719;
    wire _3720;
    reg [55:0] _3721;
    wire [2:0] _3712;
    wire _3713;
    wire _3714;
    reg [55:0] _3715;
    wire [2:0] _3706;
    wire _3707;
    wire _3708;
    reg [55:0] _3709;
    wire [2:0] _3209;
    wire [2:0] _3210;
    wire [2:0] _39;
    reg [2:0] _3207;
    wire _3701;
    wire _3702;
    wire [1:0] _2907;
    wire [1:0] _2909;
    wire [5:0] _3682;
    wire [2:0] _3680;
    wire [28:0] _3218;
    wire [28:0] _3217;
    wire [28:0] _3220;
    wire [28:0] _3221;
    wire [2:0] _3214;
    wire _3216;
    wire [28:0] _3222;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3678;
    wire [2:0] _3240;
    wire _3236;
    wire _3237;
    wire _3234;
    wire _3238;
    wire [2:0] _3241;
    wire _3231;
    wire _3232;
    wire _3229;
    wire _3228;
    wire _3230;
    wire _3233;
    wire [2:0] _3243;
    wire _3224;
    wire [2:0] _3244;
    wire [2:0] _41;
    reg [2:0] _3227;
    wire _3669;
    wire [2:0] _3671;
    wire [2:0] _3261;
    wire _3257;
    wire _3258;
    wire _3255;
    wire _3259;
    wire [2:0] _3262;
    wire _3252;
    wire _3253;
    wire _3250;
    wire _3249;
    wire _3251;
    wire _3254;
    wire [2:0] _3264;
    wire _3245;
    wire [2:0] _3265;
    wire [2:0] _42;
    reg [2:0] _3248;
    wire _3666;
    wire [2:0] _3668;
    wire [2:0] _3672;
    wire [2:0] _3282;
    wire _3278;
    wire _3279;
    wire _3276;
    wire _3280;
    wire [2:0] _3283;
    wire _3273;
    wire _3274;
    wire _3271;
    wire _3270;
    wire _3272;
    wire _3275;
    wire [2:0] _3285;
    wire _3266;
    wire [2:0] _3286;
    wire [2:0] _43;
    reg [2:0] _3269;
    wire _3662;
    wire [2:0] _3664;
    wire [2:0] _3303;
    wire _3299;
    wire _3300;
    wire _3297;
    wire _3301;
    wire [2:0] _3304;
    wire _3294;
    wire _3295;
    wire _3292;
    wire _3291;
    wire _3293;
    wire _3296;
    wire [2:0] _3306;
    wire _3287;
    wire [2:0] _3307;
    wire [2:0] _44;
    reg [2:0] _3290;
    wire _3659;
    wire [2:0] _3661;
    wire [2:0] _3665;
    wire [2:0] _3673;
    wire [2:0] _3324;
    wire _3320;
    wire _3321;
    wire _3318;
    wire _3322;
    wire [2:0] _3325;
    wire _3315;
    wire _3316;
    wire _3313;
    wire _3312;
    wire _3314;
    wire _3317;
    wire [2:0] _3327;
    wire _3308;
    wire [2:0] _3328;
    wire [2:0] _45;
    reg [2:0] _3311;
    wire _3654;
    wire [2:0] _3656;
    wire [2:0] _3345;
    wire _3341;
    wire _3342;
    wire _3339;
    wire _3343;
    wire [2:0] _3346;
    wire _3336;
    wire _3337;
    wire _3334;
    wire _3333;
    wire _3335;
    wire _3338;
    wire [2:0] _3348;
    wire _3329;
    wire [2:0] _3349;
    wire [2:0] _46;
    reg [2:0] _3332;
    wire _3651;
    wire [2:0] _3653;
    wire [2:0] _3657;
    wire [2:0] _3366;
    wire _3362;
    wire _3363;
    wire _3360;
    wire _3364;
    wire [2:0] _3367;
    wire _3357;
    wire _3358;
    wire _3355;
    wire _3354;
    wire _3356;
    wire _3359;
    wire [2:0] _3369;
    wire _3350;
    wire [2:0] _3370;
    wire [2:0] _47;
    reg [2:0] _3353;
    wire _3647;
    wire [2:0] _3649;
    wire [2:0] _3387;
    wire _3383;
    wire _3384;
    wire _3381;
    wire _3385;
    wire [2:0] _3388;
    wire _3378;
    wire _3379;
    wire _3376;
    wire _3375;
    wire _3377;
    wire _3380;
    wire [2:0] _3390;
    wire _3371;
    wire [2:0] _3391;
    wire [2:0] _48;
    reg [2:0] _3374;
    wire _3644;
    wire [2:0] _3646;
    wire [2:0] _3650;
    wire [2:0] _3658;
    wire [2:0] _3674;
    wire _3639;
    wire _3638;
    wire _3640;
    wire _3636;
    wire _3635;
    wire _3637;
    wire _3641;
    wire _3632;
    wire _3631;
    wire _3633;
    wire _3629;
    wire _3628;
    wire _3630;
    wire _3634;
    wire _3642;
    wire [2:0] _3675;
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
    wire _3392;
    wire [2:0] _3414;
    wire [2:0] _49;
    reg [2:0] _3397;
    wire _3617;
    wire _3616;
    wire _3618;
    wire [2:0] _3620;
    wire [2:0] _3432;
    wire _3428;
    wire _3429;
    wire _3426;
    wire _3430;
    wire [2:0] _3433;
    wire _3423;
    wire _3424;
    wire _3422;
    wire _3425;
    wire [2:0] _3435;
    wire _3416;
    wire [2:0] _3421;
    wire _3415;
    wire [2:0] _3436;
    wire [2:0] _50;
    reg [2:0] _3419;
    wire _3612;
    wire _3611;
    wire _3613;
    wire [2:0] _3615;
    wire _3621;
    wire [2:0] _3622;
    wire [2:0] _3454;
    wire _3450;
    wire _3451;
    wire _3448;
    wire _3452;
    wire [2:0] _3455;
    wire _3445;
    wire _3446;
    wire _3444;
    wire _3447;
    wire [2:0] _3457;
    wire _3438;
    wire [2:0] _3443;
    wire _3437;
    wire [2:0] _3458;
    wire [2:0] _51;
    reg [2:0] _3441;
    wire _3605;
    wire _3604;
    wire _3606;
    wire [2:0] _3608;
    wire [2:0] _3476;
    wire _3472;
    wire _3473;
    wire _3470;
    wire _3474;
    wire [2:0] _3477;
    wire _3467;
    wire _3468;
    wire _3466;
    wire _3469;
    wire [2:0] _3479;
    wire _3460;
    wire [2:0] _3465;
    wire _3459;
    wire [2:0] _3480;
    wire [2:0] _52;
    reg [2:0] _3463;
    wire _3600;
    wire _3599;
    wire _3601;
    wire [2:0] _3603;
    wire _3609;
    wire [2:0] _3610;
    wire _3623;
    wire [2:0] _3624;
    wire [2:0] _3498;
    wire _3494;
    wire _3495;
    wire _3492;
    wire _3496;
    wire [2:0] _3499;
    wire _3489;
    wire _3490;
    wire _3488;
    wire _3491;
    wire [2:0] _3501;
    wire _3482;
    wire [2:0] _3487;
    wire _3481;
    wire [2:0] _3502;
    wire [2:0] _53;
    reg [2:0] _3485;
    wire _3591;
    wire _3590;
    wire _3592;
    wire [2:0] _3594;
    wire [2:0] _3520;
    wire _3516;
    wire _3517;
    wire _3514;
    wire _3518;
    wire [2:0] _3521;
    wire _3511;
    wire _3512;
    wire _3510;
    wire _3513;
    wire [2:0] _3523;
    wire _3504;
    wire [2:0] _3509;
    wire _3503;
    wire [2:0] _3524;
    wire [2:0] _54;
    reg [2:0] _3507;
    wire _3586;
    wire _3585;
    wire _3587;
    wire [2:0] _3589;
    wire _3595;
    wire [2:0] _3596;
    wire [2:0] _3542;
    wire _3538;
    wire _3539;
    wire _3536;
    wire _3540;
    wire [2:0] _3543;
    wire _3533;
    wire _3534;
    wire _3532;
    wire _3535;
    wire [2:0] _3545;
    wire _3526;
    wire [2:0] _3531;
    wire _3525;
    wire [2:0] _3546;
    wire [2:0] _55;
    reg [2:0] _3529;
    wire _3579;
    wire _3578;
    wire _3580;
    wire [2:0] _3582;
    wire [2:0] _3564;
    wire _3560;
    wire _3561;
    wire _3558;
    wire _3562;
    wire [2:0] _3565;
    wire _3555;
    wire _3556;
    wire _3554;
    wire _3557;
    wire [2:0] _3567;
    wire _3548;
    wire [2:0] _3553;
    wire _3547;
    wire [2:0] _3568;
    wire [2:0] _56;
    reg [2:0] _3551;
    wire _3574;
    wire _3573;
    wire _3575;
    wire [2:0] _3577;
    wire _3583;
    wire [2:0] _3584;
    wire _3597;
    wire [2:0] _3598;
    wire _3625;
    wire [2:0] _3626;
    wire [2:0] _3627;
    wire [2:0] _3676;
    wire [2:0] _3571;
    wire _3677;
    wire [28:0] _3679;
    wire [31:0] _3681;
    wire _3570;
    wire [55:0] _3683;
    reg [55:0] _3686;
    wire [55:0] _57;
    reg [55:0] _3703;
    wire [2:0] _3696;
    wire [2:0] _3697;
    wire [2:0] _58;
    reg [2:0] _3694;
    reg [55:0] _3746;
    wire [55:0] _59;
    wire [7:0] _7981;
    wire [2:0] _7980;
    reg [7:0] _7988;
    wire [7:0] _7990;
    wire [7:0] _7978;
    wire [7:0] _7977;
    wire [7:0] _7976;
    wire [31:0] _61;
    wire _3747;
    wire _3748;
    wire [31:0] _3750;
    wire [31:0] _62;
    wire [7:0] _7975;
    wire [1:0] _7974;
    reg [7:0] _7979;
    wire [7:0] _7968;
    wire [7:0] _7966;
    wire [7:0] _7964;
    wire [7:0] _7962;
    wire [7:0] _7960;
    wire [7:0] _7958;
    wire [7:0] _7956;
    wire [7:0] _7954;
    wire [2:0] _7952;
    reg [7:0] _7969;
    wire _7951;
    wire [7:0] _7971;
    wire [5:0] _7946;
    wire [7:0] _7947;
    wire [7:0] _7945;
    wire [7:0] _7943;
    wire [15:0] _63;
    wire [7:0] _7942;
    wire [7:0] _64;
    wire [4:0] _7940;
    wire [7:0] _7941;
    wire [7:0] _7938;
    wire [4:0] _7936;
    wire [7:0] _7937;
    wire [25:0] _3754;
    wire [25:0] _65;
    wire [7:0] _7934;
    wire [7:0] _7933;
    wire [7:0] _7932;
    wire [7:0] _7931;
    wire [7:0] _7930;
    wire [7:0] _3790;
    wire _3786;
    wire _3787;
    wire _3778;
    wire _3775;
    wire _3776;
    wire _3772;
    wire _3769;
    wire _3770;
    wire _3771;
    wire _3773;
    wire _3777;
    wire _3779;
    wire _3765;
    wire _3780;
    wire _3781;
    wire _3788;
    wire [7:0] _3791;
    wire [7:0] _3793;
    wire [7:0] _66;
    reg [7:0] _3784;
    wire [7:0] _3832;
    wire _3828;
    wire _3829;
    wire _3820;
    wire _3817;
    wire _3818;
    wire _3814;
    wire _3811;
    wire _3812;
    wire _3813;
    wire _3815;
    wire _3819;
    wire _3821;
    wire _3764;
    wire _3806;
    wire _3807;
    wire _3822;
    wire _3823;
    wire _3830;
    wire [7:0] _3833;
    wire [7:0] _3835;
    wire [7:0] _67;
    reg [7:0] _3826;
    wire [7:0] _3878;
    wire _3874;
    wire _3875;
    wire _3868;
    wire _3869;
    wire _3876;
    wire [7:0] _3879;
    wire [7:0] _3881;
    wire [7:0] _68;
    reg [7:0] _3872;
    wire [7:0] _3891;
    wire _3887;
    wire _3888;
    wire _3889;
    wire [7:0] _3892;
    wire [7:0] _3894;
    wire [7:0] _69;
    reg [7:0] _3885;
    wire [7:0] _3923;
    wire _3919;
    wire _3920;
    wire _3921;
    wire [7:0] _3924;
    wire _3908;
    wire _3907;
    wire _3909;
    wire _3910;
    wire _70;
    reg _3757;
    wire [7:0] _3926;
    wire [7:0] _71;
    reg [7:0] _3917;
    wire [39:0] _3927;
    wire [39:0] _72;
    wire [7:0] _7929;
    wire [3:0] _7928;
    reg [7:0] _7949;
    wire [7:0] _7925;
    wire [7:0] _73;
    wire [7:0] _7923;
    wire [4:0] _7920;
    wire _7918;
    wire [7:0] _7921;
    wire [7:0] _7917;
    wire [7:0] _7916;
    wire [7:0] _7915;
    wire _3983;
    wire _3945;
    wire _3979;
    wire _3984;
    wire _3986;
    wire _74;
    reg _3982;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7913;
    wire [3:0] _3995;
    wire _3997;
    wire [7:0] _3998;
    wire [7:0] _3999;
    wire [7:0] _78;
    reg [7:0] _2741;
    wire [3:0] _4000;
    wire _4002;
    wire [7:0] _4003;
    wire [7:0] _4004;
    wire [7:0] _79;
    reg [7:0] _2744;
    wire [3:0] _4005;
    wire _4007;
    wire [7:0] _4008;
    wire [7:0] _4009;
    wire [7:0] _80;
    reg [7:0] _2747;
    wire [3:0] _7911;
    reg [7:0] _7926;
    wire [7:0] _7909;
    wire [2:0] _4061;
    wire [2:0] _4031;
    wire [2:0] _4032;
    wire [2:0] _4062;
    wire [2:0] _4064;
    wire [2:0] _4066;
    wire [2:0] _81;
    reg [2:0] _4028;
    wire [7:0] _4125;
    wire [2:0] _4118;
    wire [2:0] _4088;
    wire [2:0] _4089;
    wire [2:0] _4119;
    wire [2:0] _4121;
    wire [2:0] _4123;
    wire [2:0] _82;
    reg [2:0] _4085;
    wire [7:0] _4124;
    wire [15:0] _4126;
    wire [15:0] _83;
    wire [7:0] _7908;
    wire [7:0] _7907;
    wire [7:0] _7906;
    wire [23:0] _4131;
    wire [23:0] _4143;
    wire [3:0] _4139;
    wire _4141;
    wire _4137;
    wire _4135;
    wire _4138;
    wire _4142;
    wire [23:0] _4144;
    wire [23:0] _4145;
    wire [23:0] _4146;
    wire [23:0] _84;
    reg [23:0] _4132;
    wire [7:0] _7905;
    wire [31:0] _4147;
    wire [31:0] _4148;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7904;
    wire [6:0] _87;
    wire [7:0] _7903;
    wire [2:0] _4221;
    wire [2:0] _4223;
    wire [2:0] _88;
    reg [2:0] _4220;
    wire [2:0] _89;
    wire _4216;
    wire [2:0] _4206;
    wire [2:0] _4203;
    wire [2:0] _4207;
    wire [2:0] _4199;
    wire [2:0] _4200;
    wire [2:0] _4208;
    wire _4191;
    wire _4184;
    wire _4185;
    wire _4186;
    wire _4187;
    wire _4192;
    wire _4193;
    wire _4179;
    wire _4180;
    wire _4181;
    wire _4176;
    wire _4177;
    wire _4231;
    wire _4233;
    wire [1:0] _4235;
    wire _4228;
    wire _4230;
    wire [1:0] _4237;
    wire [1:0] _4238;
    wire [1:0] _90;
    reg [1:0] _4173;
    wire _4174;
    wire _4175;
    wire _4178;
    wire _4182;
    wire _91;
    reg _1533;
    wire _4167;
    wire _4166;
    wire _4168;
    wire _4164;
    wire _4161;
    wire _4156;
    wire _4157;
    wire _4158;
    wire _4159;
    wire _4162;
    wire [1:0] _1599;
    wire [1:0] _1598;
    wire _1600;
    wire _4241;
    wire _1513;
    wire _1514;
    wire _4242;
    wire _92;
    reg _1575;
    wire _4163;
    wire _4165;
    wire _4169;
    wire _4153;
    wire _4152;
    wire _4154;
    wire _4170;
    wire _4183;
    wire _4194;
    wire [2:0] _4209;
    wire _4211;
    wire _4212;
    wire _4217;
    wire _4249;
    wire _4245;
    wire _4244;
    wire _4246;
    wire _4247;
    wire _93;
    reg _3930;
    wire _4251;
    wire _94;
    reg _4215;
    wire _95;
    wire _96;
    wire [8:0] _97;
    reg [8:0] _1473;
    wire [8:0] _1470;
    wire _3912;
    wire _3913;
    wire _4252;
    wire _4253;
    wire _98;
    reg _1465;
    wire _1461;
    wire _1462;
    wire _3911;
    wire _3914;
    wire _4255;
    wire _4257;
    wire _99;
    reg _2918;
    wire _100;
    wire _3882;
    wire _4262;
    wire _4264;
    wire _101;
    reg _4260;
    wire _102;
    wire _4265;
    wire f_pkt_drop1;
    wire _103;
    wire _4267;
    wire f_pkt_drop0;
    wire _104;
    wire _4274;
    wire _4272;
    wire _3866;
    wire _3859;
    wire _3867;
    wire _3804;
    wire _3800;
    wire _3805;
    wire _4269;
    wire _105;
    wire _4270;
    wire _4271;
    wire _4273;
    wire _4275;
    wire _4277;
    wire _4279;
    wire _106;
    reg _2915;
    wire _107;
    wire [7:0] _7902;
    wire _4281;
    wire [7:0] _4282;
    wire [7:0] _4283;
    wire [7:0] _108;
    reg [7:0] _2738;
    wire [7:0] _7901;
    wire [7:0] _7900;
    wire _109;
    wire _110;
    wire _111;
    wire _7898;
    wire _112;
    wire _7897;
    wire _2879;
    wire _2880;
    wire _113;
    wire _4293;
    wire _4292;
    wire _4294;
    wire _4295;
    wire _4297;
    wire _4286;
    wire _4285;
    wire _4287;
    wire _4288;
    wire _114;
    reg _4291;
    wire _4299;
    wire _4301;
    wire _115;
    reg _2953;
    wire [3:0] _4318;
    wire [3:0] _4316;
    wire [3:0] _4319;
    wire _3690;
    wire [2:0] _4307;
    wire _4309;
    wire _4305;
    wire _4306;
    wire _4310;
    wire _4313;
    wire _116;
    reg _3689;
    wire _3691;
    wire _3202;
    wire _3203;
    wire _3204;
    wire _4314;
    wire [3:0] _4320;
    reg [3:0] _4323;
    wire [3:0] _117;
    wire _2947;
    wire _2948;
    wire [4:0] _4327;
    wire [3:0] _4324;
    wire _4326;
    wire [4:0] _4328;
    wire [4:0] _4329;
    wire [4:0] _118;
    reg [4:0] _2940;
    wire [5:0] _2941;
    wire _2942;
    wire _2943;
    wire _2937;
    wire _2944;
    wire [4:0] _4334;
    wire _4333;
    wire [5:0] _4335;
    wire [3:0] _4330;
    wire _4332;
    wire [5:0] _4336;
    wire [5:0] _4337;
    wire [5:0] _119;
    reg [5:0] _2928;
    wire [4:0] _2929;
    wire _2931;
    wire [4:0] _2933;
    wire [5:0] _2934;
    wire _2935;
    wire _2936;
    wire _2945;
    wire _2949;
    wire _2950;
    wire _2954;
    wire _120;
    wire _4342;
    wire _4344;
    wire _4340;
    wire _4346;
    wire _4347;
    wire _4348;
    wire _4338;
    wire _4349;
    wire _4351;
    wire _121;
    reg _2884;
    wire _122;
    wire [1:0] _7827;
    wire [1:0] _7823;
    wire _7814;
    wire [1:0] _7816;
    wire _7813;
    wire [1:0] _7818;
    wire _7812;
    wire [1:0] _7820;
    wire [1:0] _7821;
    wire [7:0] _1452;
    wire _1454;
    wire _1445;
    wire [15:0] _1440;
    wire _1441;
    wire _1442;
    wire _1439;
    wire _1443;
    wire _1446;
    wire [3:0] _1436;
    wire _1438;
    wire _1447;
    wire _1434;
    wire _1430;
    wire _1431;
    wire _1428;
    wire _1432;
    wire _1435;
    wire _1426;
    wire [15:0] _1421;
    wire _1422;
    wire _1419;
    wire _1423;
    wire _1417;
    wire _1424;
    wire _1427;
    wire [1:0] _1416;
    reg _1448;
    wire _1415;
    wire _1449;
    wire [15:0] _1400;
    wire _1402;
    wire [16:0] _1395;
    wire [15:0] _1391;
    wire [16:0] _1392;
    wire [16:0] _1393;
    reg [16:0] _1396;
    wire _1397;
    wire _1398;
    wire [15:0] _1387;
    wire _1389;
    wire [13:0] _1379;
    wire [16:0] _1380;
    wire [15:0] _1377;
    wire [16:0] _1378;
    wire [16:0] _1381;
    reg [16:0] _1384;
    wire [16:0] _1376;
    wire _1385;
    wire _1386;
    wire _1390;
    wire _1399;
    wire [1:0] _1315;
    reg [15:0] _1373;
    wire _1375;
    wire _1403;
    wire [7:0] _1367;
    wire _1369;
    wire _1370;
    wire _1366;
    wire _1371;
    wire [7:0] _1360;
    wire [7:0] _1358;
    wire [7:0] _1359;
    wire [7:0] _1361;
    wire _1363;
    wire [6:0] _1355;
    wire _1356;
    wire _1357;
    wire _1364;
    wire _1372;
    wire _1404;
    wire _1414;
    wire _1450;
    wire _1451;
    wire _1455;
    wire f_fire3;
    wire [7:0] _919;
    wire _921;
    wire _907;
    wire _903;
    wire _904;
    wire _901;
    wire _905;
    wire _908;
    wire [3:0] _898;
    wire _900;
    wire _909;
    wire _893;
    wire _889;
    wire _890;
    wire _887;
    wire _891;
    wire _894;
    wire _885;
    wire [15:0] _880;
    wire _881;
    wire _875;
    wire _882;
    wire _873;
    wire _883;
    wire _886;
    wire [1:0] _872;
    reg _910;
    wire _871;
    wire _911;
    wire [15:0] _771;
    wire _773;
    wire [15:0] _762;
    wire [16:0] _763;
    wire [16:0] _764;
    reg [16:0] _767;
    wire _768;
    wire _769;
    wire [15:0] _758;
    wire _760;
    wire [16:0] _751;
    wire [15:0] _511;
    wire [16:0] _512;
    wire [16:0] _752;
    reg [16:0] _755;
    wire [16:0] _464;
    wire _756;
    wire _757;
    wire _761;
    wire _770;
    wire [1:0] _450;
    reg [15:0] _460;
    wire _462;
    wire _774;
    wire [7:0] _444;
    wire _446;
    wire _447;
    wire _430;
    wire _448;
    wire [7:0] _423;
    wire [7:0] _421;
    wire [7:0] _422;
    wire [7:0] _424;
    wire _426;
    wire _7558;
    wire [127:0] _7559;
    wire [2:0] _7550;
    wire [2:0] _7552;
    wire [2:0] _7546;
    wire _7541;
    wire [2:0] _7543;
    wire [7:0] _2902;
    wire _2904;
    wire _2905;
    wire _2900;
    wire _2901;
    wire f_unexp_now;
    wire _4355;
    wire _4356;
    wire _4358;
    wire _4359;
    wire _4354;
    wire _4352;
    wire _4360;
    wire _123;
    reg _2897;
    wire _2898;
    wire [15:0] _7535;
    wire [15:0] _7531;
    wire [15:0] _7532;
    wire _7528;
    wire _7529;
    wire _7530;
    wire [15:0] _7533;
    wire _7525;
    wire _2645;
    wire _2646;
    wire _2643;
    wire _2647;
    wire _1995;
    wire [6:0] _4417;
    wire [6:0] _124;
    reg [6:0] f_pf_loc;
    wire [6:0] _4409;
    wire [6:0] _4408;
    wire [6:0] _4410;
    wire _4406;
    wire _4405;
    wire _4407;
    wire [6:0] _4411;
    wire [6:0] _4402;
    wire [6:0] _4401;
    wire [6:0] _4403;
    wire _4399;
    wire _4398;
    wire _4400;
    wire [6:0] _4404;
    wire _1408;
    wire _1407;
    wire _1409;
    wire _1410;
    wire _1411;
    wire [3:0] _1405;
    reg _1412;
    wire _1413;
    wire _4396;
    wire _4394;
    wire _4392;
    wire _779;
    wire _778;
    wire _780;
    wire _784;
    wire _785;
    wire [3:0] _776;
    reg _863;
    wire _864;
    wire _4391;
    wire _4393;
    wire _4395;
    wire _4397;
    wire [6:0] _4412;
    wire _4413;
    wire _4414;
    wire _4390;
    wire _4415;
    wire _4385;
    wire _4386;
    wire _4383;
    wire _4384;
    wire _4387;
    wire _4378;
    wire _4379;
    wire _4376;
    wire _4377;
    wire _4380;
    wire _4371;
    wire _4372;
    wire _4369;
    wire _4370;
    wire _4373;
    wire [7:0] _1258;
    wire _1260;
    wire _1251;
    wire _1247;
    wire _1248;
    wire _1245;
    wire _1249;
    wire _1252;
    wire [3:0] _1242;
    wire _1244;
    wire _1253;
    wire _1240;
    wire _1236;
    wire _1237;
    wire _1234;
    wire _1238;
    wire _1241;
    wire _1232;
    wire [15:0] _1227;
    wire _1228;
    wire _1222;
    wire _1229;
    wire _1220;
    wire _1230;
    wire _1233;
    wire [1:0] _1219;
    reg _1254;
    wire _1218;
    wire _1255;
    wire _1211;
    wire _1210;
    wire _1212;
    wire _1213;
    wire _1214;
    wire [3:0] _1208;
    reg _1215;
    wire _1216;
    wire [15:0] _1203;
    wire _1205;
    wire [15:0] _1194;
    wire [16:0] _1195;
    wire [16:0] _1196;
    reg [16:0] _1199;
    wire _1200;
    wire _1201;
    wire [15:0] _1190;
    wire _1192;
    wire [16:0] _1183;
    wire [15:0] _1141;
    wire [16:0] _1142;
    wire [16:0] _1184;
    reg [16:0] _1187;
    wire [16:0] _1139;
    wire _1188;
    wire _1189;
    wire _1193;
    wire _1202;
    wire [1:0] _1135;
    reg [15:0] _1136;
    wire _1138;
    wire _1206;
    wire [7:0] _1129;
    wire _1131;
    wire _1132;
    wire _1128;
    wire _1133;
    wire [7:0] _1122;
    wire [7:0] _1120;
    wire [7:0] _1121;
    wire [7:0] _1123;
    wire _1125;
    wire _1118;
    wire _1119;
    wire _1126;
    wire _1134;
    wire _1207;
    wire _1217;
    wire _1256;
    wire _1257;
    wire _1261;
    wire f_fire2;
    wire [1:0] _1265;
    wire _968;
    wire [6:0] _951;
    wire [6:0] _952;
    wire _954;
    wire f_valid3;
    wire [7:0] _958;
    wire [6:0] _941;
    wire [6:0] _942;
    wire _944;
    wire f_valid2;
    wire [7:0] _948;
    wire _934;
    wire f_valid1;
    wire [7:0] _938;
    wire _925;
    wire f_valid0;
    wire [7:0] _928;
    wire [7:0] _929;
    wire [7:0] _939;
    wire [7:0] _949;
    wire [7:0] f_relevant;
    wire [7:0] _960;
    wire _962;
    wire _963;
    wire f_amb_now;
    wire _965;
    wire _969;
    wire [7:0] _917;
    wire [7:0] _4422;
    wire [7:0] _4423;
    wire _4419;
    wire [7:0] _4421;
    wire _4418;
    wire [7:0] _4424;
    wire [7:0] _4426;
    wire [7:0] _125;
    reg [7:0] _916;
    wire [7:0] f_multi_eff;
    wire [7:0] _1112;
    wire _1114;
    wire _1105;
    wire _1101;
    wire _1102;
    wire _1099;
    wire _1103;
    wire _1106;
    wire [15:0] _896;
    wire _4431;
    wire _4430;
    wire _4432;
    wire _4429;
    wire _4433;
    wire _4428;
    wire _4434;
    wire [14:0] _4427;
    wire [15:0] _4435;
    wire [15:0] _126;
    reg [15:0] _897;
    wire [3:0] _1096;
    wire _1098;
    wire _1107;
    wire _1094;
    wire _1090;
    wire _1091;
    wire _1088;
    wire _1092;
    wire _1095;
    wire _1086;
    wire [15:0] _1081;
    wire _1082;
    wire _1076;
    wire _1083;
    wire _1074;
    wire _1084;
    wire _1087;
    wire [1:0] _1073;
    reg _1108;
    wire [1:0] _4436;
    wire [1:0] _4437;
    wire [1:0] _127;
    reg [1:0] _868;
    wire _870;
    wire _1072;
    wire _1109;
    wire _4441;
    wire _4439;
    wire _4442;
    wire _4444;
    wire _4446;
    wire _128;
    reg _862;
    wire [7:0] _4950;
    wire _4951;
    wire [7:0] _4916;
    wire [7:0] _4917;
    wire [15:0] _4918;
    wire [15:0] _4912;
    wire [14:0] _4910;
    wire [15:0] _4911;
    wire [15:0] _4913;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [14:0] _4900;
    wire [15:0] _4901;
    wire [15:0] _4903;
    wire [14:0] _4897;
    wire [15:0] _4898;
    wire [14:0] _4890;
    wire [15:0] _4891;
    wire [15:0] _4893;
    wire [14:0] _4887;
    wire [15:0] _4888;
    wire [14:0] _4880;
    wire [15:0] _4881;
    wire [15:0] _4883;
    wire [14:0] _4877;
    wire [15:0] _4878;
    wire [14:0] _4870;
    wire [15:0] _4871;
    wire [15:0] _4873;
    wire [14:0] _4867;
    wire [15:0] _4868;
    wire [14:0] _4860;
    wire [15:0] _4861;
    wire [15:0] _4863;
    wire [14:0] _4857;
    wire [15:0] _4858;
    wire [14:0] _4850;
    wire [15:0] _4851;
    wire [15:0] _4853;
    wire [14:0] _4847;
    wire [15:0] _4848;
    wire [14:0] _4840;
    wire [15:0] _4841;
    wire [15:0] _4843;
    wire [14:0] _4837;
    wire [15:0] _4838;
    wire [15:0] _4833;
    wire [15:0] _4834;
    wire _4835;
    wire [15:0] _4844;
    wire _4845;
    wire [15:0] _4854;
    wire _4855;
    wire [15:0] _4864;
    wire _4865;
    wire [15:0] _4874;
    wire _4875;
    wire [15:0] _4884;
    wire _4885;
    wire [15:0] _4894;
    wire _4895;
    wire [15:0] _4904;
    wire _4905;
    wire [15:0] _4914;
    wire [7:0] _4828;
    wire [6:0] _4825;
    wire [7:0] _4827;
    wire [7:0] _4829;
    wire [6:0] _4822;
    wire [7:0] _4824;
    wire [6:0] _4815;
    wire [7:0] _4817;
    wire [7:0] _4819;
    wire [6:0] _4812;
    wire [7:0] _4814;
    wire [6:0] _4805;
    wire [7:0] _4807;
    wire [7:0] _4809;
    wire [6:0] _4802;
    wire [7:0] _4804;
    wire [6:0] _4795;
    wire [7:0] _4797;
    wire [7:0] _4799;
    wire [6:0] _4792;
    wire [7:0] _4794;
    wire [6:0] _4785;
    wire [7:0] _4787;
    wire [7:0] _4789;
    wire [6:0] _4782;
    wire [7:0] _4784;
    wire [6:0] _4775;
    wire [7:0] _4777;
    wire [7:0] _4779;
    wire [6:0] _4772;
    wire [7:0] _4774;
    wire [6:0] _4765;
    wire [7:0] _4767;
    wire [7:0] _4769;
    wire [6:0] _4762;
    wire [7:0] _4764;
    wire [6:0] _4755;
    wire [7:0] _4757;
    wire [7:0] _4759;
    wire [6:0] _4752;
    wire [7:0] _4754;
    reg [7:0] _4748;
    wire _4468;
    wire [7:0] _4749;
    wire [7:0] _4467;
    wire [7:0] _4750;
    wire _4751;
    wire [7:0] _4760;
    wire _4761;
    wire [7:0] _4770;
    wire _4771;
    wire [7:0] _4780;
    wire _4781;
    wire [7:0] _4790;
    wire _4791;
    wire [7:0] _4800;
    wire _4801;
    wire [7:0] _4810;
    wire _4811;
    wire [7:0] _4820;
    wire _4821;
    wire [7:0] _4830;
    wire [15:0] _4831;
    wire _4461;
    wire [15:0] _4464;
    wire _4922;
    wire [15:0] _4924;
    wire [15:0] _4920;
    wire [15:0] _4925;
    wire [15:0] _129;
    reg [15:0] _3753;
    wire _4941;
    wire _4937;
    wire _4935;
    wire _4936;
    wire _4938;
    wire _4933;
    wire _4939;
    wire _4943;
    wire _4945;
    wire _130;
    reg _4459;
    wire [15:0] _4465;
    reg [15:0] _4919;
    wire _4949;
    wire _4947;
    wire _4952;
    wire _4452;
    reg _4455;
    wire _4451;
    wire _4456;
    wire _4953;
    wire [1:0] _4447;
    wire _4449;
    wire _4450;
    wire _4955;
    wire _131;
    reg _858;
    wire [15:0] _4970;
    wire [15:0] _4978;
    wire _4980;
    wire _4957;
    wire _4981;
    wire _4983;
    wire _4984;
    wire _4985;
    wire _4986;
    wire _4988;
    wire _4990;
    wire _132;
    reg _855;
    wire [2:0] _4994;
    wire [3:0] _4991;
    wire _4993;
    wire [2:0] _4995;
    wire [2:0] _4996;
    wire [2:0] _133;
    reg [2:0] _848;
    wire [1:0] _849;
    wire _851;
    wire _852;
    wire _859;
    wire _5004;
    wire _5005;
    wire [4:0] _5000;
    wire _5002;
    wire _4997;
    wire _4999;
    wire _5003;
    wire _5006;
    wire [7:0] _5007;
    wire [7:0] _5008;
    wire [7:0] _134;
    reg [7:0] _4976;
    wire _5016;
    wire _5017;
    wire [4:0] _5012;
    wire _5014;
    wire _5009;
    wire _5011;
    wire _5015;
    wire _5018;
    wire [7:0] _5019;
    wire [7:0] _5020;
    wire [7:0] _135;
    reg [7:0] _4973;
    wire [15:0] _4977;
    wire _5028;
    wire _5029;
    wire [4:0] _5024;
    wire _5026;
    wire _5021;
    wire _5023;
    wire _5027;
    wire _5030;
    wire [7:0] _5031;
    wire [7:0] _5032;
    wire [7:0] _136;
    reg [7:0] _4968;
    wire _5040;
    wire _5041;
    wire [4:0] _5036;
    wire _5038;
    wire _5033;
    wire _5035;
    wire _5039;
    wire _5042;
    wire [7:0] _5043;
    wire [7:0] _5044;
    wire [7:0] _137;
    reg [7:0] _4965;
    wire [15:0] _4969;
    wire [15:0] _5083;
    wire [15:0] _5084;
    wire [15:0] _5085;
    wire _5087;
    wire _5058;
    wire _5059;
    wire _5061;
    wire _5062;
    wire _5063;
    wire _5064;
    wire _5066;
    wire _138;
    reg g_crc_bad;
    wire _5060;
    wire _5077;
    wire [5:0] _5075;
    wire _5076;
    wire _5078;
    wire _5079;
    wire _5080;
    wire _5081;
    wire _5082;
    wire _5070;
    wire _5068;
    wire _5067;
    wire _5069;
    wire _5071;
    wire _139;
    reg g_resid_chk;
    wire _5088;
    wire _5090;
    wire _5092;
    wire _140;
    reg _845;
    wire _5096;
    wire _5094;
    wire _5097;
    wire _5099;
    wire _5101;
    wire _141;
    reg _837;
    wire [15:0] _5116;
    wire [15:0] _5124;
    wire _5126;
    wire _5103;
    wire _5127;
    wire _5129;
    wire _5130;
    wire _5131;
    wire _5132;
    wire _5134;
    wire _5136;
    wire _142;
    reg _834;
    wire _5144;
    wire _5145;
    wire [4:0] _5140;
    wire _5142;
    wire _5137;
    wire _5139;
    wire _5143;
    wire _5146;
    wire [7:0] _5147;
    wire [7:0] _5148;
    wire [7:0] _143;
    reg [7:0] _5122;
    wire _5156;
    wire _5157;
    wire [4:0] _5152;
    wire _5154;
    wire _5149;
    wire _5151;
    wire _5155;
    wire _5158;
    wire [7:0] _5159;
    wire [7:0] _5160;
    wire [7:0] _144;
    reg [7:0] _5119;
    wire [15:0] _5123;
    wire _5168;
    wire _5169;
    wire [4:0] _5164;
    wire _5166;
    wire _5161;
    wire _5163;
    wire _5167;
    wire _5170;
    wire [7:0] _5171;
    wire [7:0] _5172;
    wire [7:0] _145;
    reg [7:0] _5114;
    wire _5180;
    wire _5181;
    wire [4:0] _5176;
    wire _5178;
    wire _5173;
    wire _5175;
    wire _5179;
    wire _5182;
    wire [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _146;
    reg [7:0] _5111;
    wire [15:0] _5115;
    wire [15:0] _5223;
    wire [15:0] _5224;
    wire [15:0] _5225;
    wire _5227;
    wire _5198;
    wire _5199;
    wire _5201;
    wire _5202;
    wire _5203;
    wire _5204;
    wire _5206;
    wire _147;
    reg g_crc_bad_0;
    wire _5200;
    wire _5217;
    wire _5216;
    wire _5218;
    wire _5219;
    wire _5220;
    wire _5221;
    wire _5222;
    wire _5210;
    wire _5208;
    wire _5207;
    wire _5209;
    wire _5211;
    wire _148;
    reg g_resid_chk_0;
    wire _5228;
    wire _5230;
    wire _5232;
    wire _149;
    reg _831;
    wire _5234;
    wire [7:0] _5235;
    wire [7:0] _5236;
    wire [7:0] _150;
    reg [7:0] _821;
    wire [6:0] _822;
    wire [6:0] _818;
    wire _823;
    wire _816;
    wire _814;
    wire _812;
    wire _810;
    wire _808;
    wire _806;
    wire _804;
    wire _803;
    wire _805;
    wire _807;
    wire _809;
    wire _811;
    wire _813;
    wire _815;
    wire f_flag6;
    wire [5:0] _801;
    wire [5:0] _5275;
    wire [5:0] _5273;
    wire [5:0] _5276;
    wire [5:0] _5269;
    wire [5:0] _5270;
    wire _5265;
    wire _5258;
    wire _5259;
    wire _5247;
    wire _5246;
    wire _5248;
    wire _5241;
    wire _5242;
    wire _5249;
    wire _5238;
    wire _5237;
    wire _5239;
    wire _5240;
    wire _5251;
    wire _151;
    reg _5245;
    wire _5260;
    wire _5257;
    wire _5261;
    wire _5254;
    wire _5255;
    wire _4928;
    wire _4926;
    wire _4927;
    wire _4929;
    reg _4932;
    wire _5252;
    wire _5253;
    wire _5256;
    wire _5262;
    wire _152;
    wire _5266;
    wire _5264;
    wire _5267;
    wire [5:0] _5278;
    reg [5:0] _5281;
    wire [5:0] f_rx_rc;
    wire _3002;
    wire _3003;
    wire _5283;
    wire _4302;
    wire _4303;
    wire _5284;
    wire _5287;
    wire _154;
    reg _3000;
    wire _3004;
    wire _2984;
    wire _2982;
    wire _5294;
    wire _5290;
    wire _5288;
    wire _5289;
    wire _5291;
    wire _5295;
    wire f_rx_push;
    wire _2983;
    wire _2985;
    wire _5271;
    wire [5:0] _5277;
    wire [5:0] _5296;
    reg [5:0] _5299;
    wire [5:0] f_rx_used;
    wire _802;
    wire _798;
    wire [6:0] _5319;
    wire [7:0] _5320;
    wire [3:0] _5315;
    wire [7:0] _5316;
    wire [5:0] _5312;
    wire [7:0] _5313;
    wire [6:0] _5309;
    wire [7:0] _5310;
    wire [1:0] _2710;
    wire _2703;
    wire [1:0] _2711;
    reg [7:0] _5318;
    wire [7:0] _5321;
    wire _5307;
    wire _5306;
    wire _5305;
    wire _5304;
    wire _5303;
    wire _5302;
    wire _5301;
    wire _5300;
    wire [7:0] _5308;
    wire [7:0] _4745;
    reg [7:0] _5322;
    wire [7:0] _5323;
    wire [7:0] _157;
    reg [7:0] f_tx_sr;
    wire _794;
    wire [7:0] _5325;
    wire _5328;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _158;
    reg [7:0] _5326;
    wire [7:0] _5351;
    wire _5335;
    wire [7:0] _5336;
    wire [7:0] _5337;
    wire [7:0] _159;
    reg [7:0] _5333;
    wire _5349;
    wire [7:0] _5352;
    wire [7:0] _5348;
    wire [1:0] _5344;
    wire [1:0] _5343;
    wire [1:0] _5345;
    wire [1:0] _5341;
    wire [1:0] _5340;
    wire [1:0] _5339;
    wire [1:0] _5338;
    reg [1:0] _5342;
    wire [1:0] _5346;
    reg [7:0] _5353;
    wire [7:0] _5354;
    wire [7:0] _160;
    reg [7:0] _788;
    wire _790;
    wire f_tx_head_mark;
    wire _5361;
    wire _5363;
    wire _5358;
    wire _5356;
    wire _5359;
    wire _5360;
    wire _5364;
    wire _161;
    reg f_tx_last;
    wire _1065;
    wire _1064;
    wire _1066;
    wire _1067;
    wire _1068;
    wire [3:0] _1062;
    reg _1069;
    wire _1070;
    wire [15:0] _1057;
    wire _1059;
    wire [15:0] _1048;
    wire [16:0] _1049;
    wire [16:0] _1050;
    reg [16:0] _1053;
    wire _1054;
    wire _1055;
    wire [15:0] _1044;
    wire _1046;
    wire [16:0] _1037;
    wire [15:0] _995;
    wire [16:0] _996;
    wire [16:0] _1038;
    reg [16:0] _1041;
    wire [16:0] _993;
    wire _1042;
    wire _1043;
    wire _1047;
    wire _1056;
    wire [15:0] _5387;
    wire [15:0] _5381;
    wire _5377;
    wire _5378;
    wire _5379;
    wire [15:0] _5382;
    wire _5374;
    wire _5375;
    wire [15:0] _5388;
    wire [15:0] _5390;
    wire [15:0] _162;
    reg [15:0] _459;
    wire _1301;
    wire [2:0] _1303;
    wire _1298;
    wire [2:0] _1300;
    wire _1304;
    wire [2:0] _1305;
    wire _1293;
    wire [2:0] _1295;
    wire _1290;
    wire [2:0] _1292;
    wire _1296;
    wire [2:0] _1297;
    wire _1306;
    wire [2:0] _1307;
    wire _1283;
    wire [2:0] _1285;
    wire _1280;
    wire [2:0] _1282;
    wire _1286;
    wire [2:0] _1287;
    wire _1275;
    wire [2:0] _1277;
    wire [111:0] _1270;
    wire [7:0] _1271;
    wire _1272;
    wire [2:0] _1274;
    wire _1278;
    wire [2:0] _1279;
    wire _1288;
    wire [2:0] _1289;
    wire _1308;
    wire [2:0] _1309;
    reg [2:0] f_adjage3;
    wire _1174;
    wire [2:0] _1176;
    wire _1171;
    wire [2:0] _1173;
    wire _1177;
    wire [2:0] _1178;
    wire _1166;
    wire [2:0] _1168;
    wire _1163;
    wire [2:0] _1165;
    wire _1169;
    wire [2:0] _1170;
    wire _1179;
    wire [2:0] _1180;
    wire _1156;
    wire [2:0] _1158;
    wire _1153;
    wire [2:0] _1155;
    wire _1159;
    wire [2:0] _1160;
    wire _1148;
    wire [2:0] _1150;
    wire [111:0] _1140;
    wire [7:0] _1144;
    wire _1145;
    wire [2:0] _1147;
    wire _1151;
    wire [2:0] _1152;
    wire _1161;
    wire [2:0] _1162;
    wire _1181;
    wire [2:0] _1182;
    reg [2:0] f_adjage2;
    wire _1028;
    wire [2:0] _1030;
    wire _1025;
    wire [2:0] _1027;
    wire _1031;
    wire [2:0] _1032;
    wire _1020;
    wire [2:0] _1022;
    wire _1017;
    wire [2:0] _1019;
    wire _1023;
    wire [2:0] _1024;
    wire _1033;
    wire [2:0] _1034;
    wire _1010;
    wire [2:0] _1012;
    wire _1007;
    wire [2:0] _1009;
    wire _1013;
    wire [2:0] _1014;
    wire _1002;
    wire [2:0] _1004;
    wire [111:0] _994;
    wire [7:0] _998;
    wire _999;
    wire [2:0] _1001;
    wire _1005;
    wire [2:0] _1006;
    wire _1015;
    wire [2:0] _1016;
    wire _1035;
    wire [2:0] _1036;
    reg [2:0] f_adjage1;
    wire [2:0] _741;
    wire [2:0] _738;
    wire _5392;
    wire [2:0] _5394;
    wire _5391;
    wire [2:0] _5395;
    wire [2:0] _163;
    reg [2:0] f_tage0;
    wire _733;
    wire _734;
    wire _728;
    wire _735;
    wire _736;
    wire [2:0] _739;
    wire _725;
    wire _726;
    wire _724;
    wire _727;
    wire [2:0] _742;
    wire _721;
    wire _722;
    wire [2:0] _743;
    wire _719;
    wire [2:0] _744;
    wire [2:0] _715;
    wire [2:0] _712;
    wire _5397;
    wire [2:0] _5399;
    wire _5396;
    wire [2:0] _5400;
    wire [2:0] _164;
    reg [2:0] f_tage1;
    wire _707;
    wire _708;
    wire _702;
    wire _709;
    wire _710;
    wire [2:0] _713;
    wire _699;
    wire _700;
    wire _698;
    wire _701;
    wire [2:0] _716;
    wire _695;
    wire _696;
    wire [2:0] _717;
    wire _693;
    wire [2:0] _718;
    wire _745;
    wire [2:0] _746;
    wire [2:0] _687;
    wire [2:0] _684;
    wire _5402;
    wire [2:0] _5404;
    wire _5401;
    wire [2:0] _5405;
    wire [2:0] _165;
    reg [2:0] f_tage2;
    wire _679;
    wire _680;
    wire _674;
    wire _681;
    wire _682;
    wire [2:0] _685;
    wire _671;
    wire _672;
    wire _670;
    wire _673;
    wire [2:0] _688;
    wire _667;
    wire _668;
    wire [2:0] _689;
    wire _665;
    wire [2:0] _690;
    wire [2:0] _661;
    wire [2:0] _658;
    wire _5407;
    wire [2:0] _5409;
    wire _5406;
    wire [2:0] _5410;
    wire [2:0] _166;
    reg [2:0] f_tage3;
    wire _653;
    wire _654;
    wire _648;
    wire _655;
    wire _656;
    wire [2:0] _659;
    wire _645;
    wire _646;
    wire _644;
    wire _647;
    wire [2:0] _662;
    wire _641;
    wire _642;
    wire [2:0] _663;
    wire _639;
    wire [2:0] _664;
    wire _691;
    wire [2:0] _692;
    wire _747;
    wire [2:0] _748;
    wire [2:0] _631;
    wire [2:0] _628;
    wire _5412;
    wire [2:0] _5414;
    wire _5411;
    wire [2:0] _5415;
    wire [2:0] _167;
    reg [2:0] f_tage4;
    wire _623;
    wire _624;
    wire _618;
    wire _625;
    wire _626;
    wire [2:0] _629;
    wire _615;
    wire _616;
    wire _614;
    wire _617;
    wire [2:0] _632;
    wire _611;
    wire _612;
    wire [2:0] _633;
    wire _609;
    wire [2:0] _634;
    wire [2:0] _605;
    wire [2:0] _602;
    wire _5417;
    wire [2:0] _5419;
    wire _5416;
    wire [2:0] _5420;
    wire [2:0] _168;
    reg [2:0] f_tage5;
    wire _597;
    wire _598;
    wire _592;
    wire _599;
    wire _600;
    wire [2:0] _603;
    wire _589;
    wire _590;
    wire _588;
    wire _591;
    wire [2:0] _606;
    wire _585;
    wire _586;
    wire [2:0] _607;
    wire _583;
    wire [2:0] _608;
    wire _635;
    wire [2:0] _636;
    wire [2:0] _577;
    wire [2:0] _574;
    wire _5422;
    wire [2:0] _5424;
    wire _5421;
    wire [2:0] _5425;
    wire [2:0] _169;
    reg [2:0] f_tage6;
    wire _569;
    wire _570;
    wire _564;
    wire _571;
    wire _572;
    wire [2:0] _575;
    wire _561;
    wire _562;
    wire _560;
    wire _563;
    wire [2:0] _578;
    wire _557;
    wire _558;
    wire [2:0] _579;
    wire _555;
    wire [2:0] _580;
    wire [2:0] _551;
    wire [2:0] _548;
    wire _5427;
    wire [2:0] _5429;
    wire _5426;
    wire [2:0] _5430;
    wire [2:0] _170;
    reg [2:0] f_tage7;
    wire _529;
    wire _530;
    wire _524;
    wire _531;
    wire _546;
    wire [2:0] _549;
    wire _521;
    wire _522;
    wire _520;
    wire _523;
    wire [2:0] _552;
    wire _517;
    wire _518;
    wire [2:0] _553;
    wire [63:0] _5437;
    wire [63:0] _5436;
    wire [63:0] _5438;
    wire [63:0] _5435;
    wire [127:0] _5439;
    wire _5433;
    wire [127:0] _5434;
    wire [127:0] _5440;
    wire _5431;
    wire [127:0] _5441;
    wire [127:0] _171;
    reg [127:0] _407;
    wire _502;
    wire _503;
    wire [127:0] _504;
    wire [127:0] _508;
    wire [1:0] _5442;
    wire _5444;
    wire _5445;
    wire [127:0] _5446;
    wire [127:0] _172;
    reg [127:0] f_shadow1;
    wire _5449;
    wire [127:0] _5450;
    wire [127:0] _5451;
    wire _5447;
    wire [127:0] _5452;
    wire [127:0] _173;
    reg [127:0] _404;
    wire _494;
    wire _495;
    wire [127:0] _496;
    wire [127:0] _500;
    wire [1:0] _5453;
    wire _5455;
    wire _5456;
    wire [127:0] _5457;
    wire [127:0] _174;
    reg [127:0] f_shadow2;
    wire _5460;
    wire [127:0] _5461;
    wire [127:0] _5462;
    wire _5458;
    wire [127:0] _5463;
    wire [127:0] _175;
    reg [127:0] _401;
    wire _486;
    wire _487;
    wire [127:0] _488;
    wire [127:0] _492;
    wire [1:0] _5464;
    wire _5466;
    wire _5467;
    wire [127:0] _5468;
    wire [127:0] _176;
    reg [127:0] f_shadow3;
    wire [127:0] _483;
    wire _474;
    wire _475;
    wire [127:0] _476;
    wire [127:0] _484;
    wire [511:0] _509;
    wire [111:0] _510;
    wire [7:0] _514;
    wire _515;
    wire [2:0] _554;
    wire _581;
    wire [2:0] _582;
    wire _637;
    wire [2:0] _638;
    wire _749;
    wire [2:0] _750;
    reg [2:0] f_adjage0;
    reg [2:0] _5384;
    wire [2:0] _5386;
    wire [15:0] _7464;
    wire [15:0] _7461;
    wire _7457;
    wire _7458;
    wire [8:0] _543;
    wire _544;
    wire [5:0] _541;
    wire [5:0] _540;
    wire _542;
    wire [8:0] _5469;
    wire [8:0] _5470;
    wire [8:0] _5472;
    wire [8:0] _177;
    reg [8:0] _536;
    wire [2:0] _537;
    wire _539;
    wire [1:0] _533;
    reg f_tick;
    wire _7459;
    wire [15:0] _7462;
    wire [2:0] _5478;
    wire [2:0] _5479;
    wire [2:0] _5481;
    wire [2:0] _5482;
    wire [2:0] _178;
    reg [2:0] f_pf_got;
    wire [1:0] _7449;
    wire _7451;
    wire _7438;
    wire _2578;
    wire _2579;
    wire _2573;
    wire _2570;
    wire _2571;
    wire _2567;
    wire _2568;
    wire _7434;
    wire _7432;
    wire _2521;
    wire _2516;
    wire _5492;
    wire _5494;
    wire _179;
    reg _2509;
    wire _2505;
    wire _2511;
    wire _7409;
    wire _7410;
    wire _7411;
    wire [1:0] _7414;
    wire _7402;
    wire _7403;
    wire _7404;
    wire _7405;
    wire [1:0] _7407;
    wire [2:0] _7388;
    wire [2:0] _7385;
    wire _7381;
    wire _7379;
    wire _7380;
    wire _7382;
    wire [2:0] _7386;
    wire _7377;
    wire [2:0] _7389;
    wire _7390;
    wire [2:0] _7371;
    wire _7367;
    wire _7365;
    wire _7366;
    wire _7368;
    wire [2:0] _7372;
    wire _7363;
    wire [2:0] _7374;
    wire _7375;
    wire _7391;
    wire _7392;
    wire _7393;
    wire _7359;
    wire _7357;
    wire _7360;
    wire [15:0] _7352;
    wire _7353;
    wire _7350;
    wire _7354;
    wire _7348;
    wire _7349;
    wire _7355;
    wire _7361;
    wire _7394;
    wire [1:0] _7396;
    wire [1:0] _7398;
    wire [1:0] _7344;
    wire _7338;
    wire [1:0] _7340;
    wire [1:0] _7342;
    wire [1:0] _7345;
    wire _5526;
    wire _5527;
    wire _180;
    reg _5497;
    wire _5539;
    wire _5537;
    wire _5538;
    reg _5540;
    wire _5541;
    wire _5542;
    wire _5534;
    wire _5531;
    wire _5528;
    wire _5529;
    wire _5532;
    wire _5533;
    wire _5535;
    wire _5543;
    wire _5545;
    wire _5547;
    wire _5549;
    wire _5551;
    wire _181;
    reg f_lane1_out;
    wire _4080;
    wire _4081;
    wire _4076;
    wire _4077;
    wire _4073;
    wire _4071;
    wire _4069;
    wire _4070;
    wire _4072;
    wire _4074;
    wire _4078;
    wire _4079;
    wire _4082;
    wire [1:0] _7347;
    wire _1834;
    wire _1831;
    wire [13:0] _1822;
    wire [15:0] _1823;
    wire [14:0] _1819;
    wire [15:0] _1820;
    wire [15:0] _1824;
    wire [14:0] _1816;
    wire [15:0] _1817;
    wire _1814;
    wire [15:0] _1825;
    reg [15:0] _1828;
    wire _1829;
    wire _1813;
    wire _1830;
    wire _1805;
    wire [17:0] _1782;
    wire [18:0] _1778;
    wire [18:0] _1776;
    reg [18:0] _1779;
    wire _1780;
    wire _1781;
    wire [18:0] _1783;
    wire [17:0] _1774;
    wire _1772;
    wire _1773;
    wire [18:0] _1775;
    wire _1784;
    wire [17:0] _1769;
    wire _1764;
    wire _1763;
    wire _1765;
    wire [16:0] _1759;
    wire _1752;
    wire [1:0] _1753;
    wire [3:0] _1754;
    wire [7:0] _1755;
    wire [15:0] _1756;
    wire [16:0] _1757;
    wire [16:0] _1750;
    wire [16:0] _1758;
    wire _1743;
    wire _7282;
    wire _7279;
    wire _7280;
    wire _7281;
    wire _1808;
    wire _1809;
    wire [15:0] _1749;
    wire [15:0] _7265;
    wire [15:0] _7266;
    wire [15:0] _7267;
    wire [15:0] _7269;
    wire [15:0] _7271;
    wire _5598;
    wire [16:0] _5590;
    reg [16:0] _5593;
    wire [16:0] _5585;
    wire [16:0] _5584;
    wire [16:0] _5586;
    reg [16:0] _5589;
    wire _5562;
    wire _5563;
    wire [4:0] _5558;
    wire _5560;
    wire _5555;
    wire _5557;
    wire _5561;
    wire _5564;
    wire [7:0] _5565;
    wire [7:0] _5566;
    wire [7:0] _182;
    reg [7:0] _5554;
    wire [8:0] _5602;
    wire [7:0] _5604;
    wire [7:0] _5605;
    wire [7:0] _5606;
    wire [7:0] _5608;
    wire [7:0] _183;
    reg [7:0] _5575;
    wire [8:0] _5601;
    wire [8:0] _5603;
    wire _5609;
    wire _5610;
    wire _5611;
    wire _5613;
    wire _184;
    reg g_extra;
    wire [16:0] _5594;
    wire [16:0] _5580;
    wire _5595;
    wire _5578;
    wire _5577;
    wire _5579;
    wire _5596;
    wire _5599;
    wire _5576;
    wire _5600;
    wire [15:0] _7273;
    wire _5571;
    wire _7250;
    wire _7243;
    wire _3972;
    wire _3965;
    wire [2:0] _1870;
    wire [2:0] _7220;
    wire [2:0] _7221;
    wire [2:0] _7216;
    wire _7212;
    wire _7210;
    wire _7211;
    wire _7213;
    wire [2:0] _7217;
    wire _7208;
    wire [2:0] _7222;
    wire [2:0] _7223;
    wire [2:0] _7202;
    wire [2:0] _7203;
    wire [2:0] _7198;
    wire _7194;
    wire _7192;
    wire _7193;
    wire _7195;
    wire [2:0] _7199;
    wire _7190;
    wire [2:0] _7204;
    wire [7:0] _5633;
    wire [7:0] _5634;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1892;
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
    wire [7:0] _186;
    reg [7:0] _1886;
    wire _5654;
    wire _5655;
    wire [4:0] _5650;
    wire _5652;
    wire _5647;
    wire _5649;
    wire _5653;
    wire _5656;
    wire [7:0] _5657;
    wire [7:0] _5658;
    wire [7:0] _187;
    reg [7:0] _1883;
    wire [15:0] _1887;
    wire [14:0] _4961;
    wire [15:0] _4962;
    wire [15:0] _5659;
    wire [15:0] _5660;
    wire [15:0] _5661;
    wire [15:0] _5663;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _5625;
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
    wire [7:0] _189;
    reg [7:0] _5623;
    wire [3:0] _5624;
    wire _5626;
    wire [3:0] _5627;
    wire [7:0] _5629;
    wire [7:0] _5619;
    wire [7:0] _5630;
    wire [15:0] _5631;
    wire _5632;
    wire _5701;
    wire [5:0] _5683;
    wire _5688;
    wire [9:0] _5679;
    wire _5681;
    wire _5677;
    wire _5676;
    wire _5678;
    wire _5682;
    wire _5689;
    wire _5691;
    wire _5692;
    wire _5693;
    wire _5694;
    wire _5695;
    wire _5697;
    wire _5699;
    wire _190;
    reg g_len_cap;
    wire _5702;
    wire _5704;
    wire _191;
    reg g_len_known;
    wire [15:0] _1893;
    wire [15:0] _7182;
    wire [15:0] _7183;
    wire [15:0] _7184;
    wire _7157;
    wire _5522;
    wire _5521;
    wire _5520;
    wire _5519;
    wire _5518;
    wire _5517;
    wire _5516;
    wire _5512;
    wire _5511;
    wire _5510;
    wire _5509;
    wire _5508;
    wire _5507;
    wire _5506;
    wire [7:0] _5708;
    wire [7:0] _192;
    reg [7:0] _5707;
    wire [7:0] _193;
    wire _5499;
    wire _5500;
    wire [7:0] _5501;
    wire _194;
    wire _3970;
    wire [5:0] _6896;
    wire [5:0] _6894;
    wire [5:0] _6897;
    wire _3763;
    wire _4547;
    wire _4544;
    wire _5714;
    wire _195;
    reg _4190;
    wire _4545;
    wire _3758;
    wire _3759;
    wire _2359;
    wire [2:0] _2353;
    wire _2348;
    wire g_tx_bit;
    wire _2349;
    wire _2350;
    wire _2351;
    wire [2:0] _2354;
    wire _2356;
    wire _2357;
    wire _2318;
    wire _2358;
    wire _2360;
    reg _2363;
    wire _2311;
    wire [5:0] _2298;
    wire _2303;
    wire _2304;
    wire [9:0] _2294;
    wire _2296;
    wire _2297;
    wire _2305;
    wire _6879;
    wire _6880;
    wire _6881;
    wire [1:0] _6884;
    wire _6872;
    wire _6873;
    wire _6874;
    wire _6875;
    wire [1:0] _6877;
    wire [2:0] _6858;
    wire [2:0] _6855;
    wire _6851;
    wire _6849;
    wire _6850;
    wire _6852;
    wire [2:0] _6856;
    wire _6847;
    wire [2:0] _6859;
    wire _6860;
    wire [2:0] _6841;
    wire _6837;
    wire _6835;
    wire _6836;
    wire _6838;
    wire [2:0] _6842;
    wire _6833;
    wire [2:0] _6844;
    wire _6845;
    wire _6861;
    wire _6862;
    wire _6863;
    wire _6829;
    wire _6827;
    wire _6830;
    wire [15:0] _6822;
    wire _6823;
    wire _6820;
    wire _6824;
    wire _6818;
    wire _6819;
    wire _6825;
    wire _6831;
    wire _6864;
    wire [1:0] _6866;
    wire [1:0] _6868;
    wire [1:0] _6814;
    wire _6808;
    wire [1:0] _6810;
    wire [1:0] _6812;
    wire [1:0] _6815;
    wire _5746;
    wire _5747;
    wire _196;
    reg _5717;
    wire _5759;
    wire _5757;
    wire _5758;
    reg _5760;
    wire _5761;
    wire _5762;
    wire _5754;
    wire _5751;
    wire _5748;
    wire _5749;
    wire _5752;
    wire _5753;
    wire _5755;
    wire _5763;
    wire _5765;
    wire _5767;
    wire _5769;
    wire _5771;
    wire _197;
    reg f_lane0_out;
    wire _4023;
    wire _4024;
    wire _2232;
    wire _2229;
    wire [13:0] _2220;
    wire [15:0] _2221;
    wire [14:0] _2217;
    wire [15:0] _2218;
    wire [15:0] _2222;
    wire [14:0] _2214;
    wire [15:0] _2215;
    wire _2212;
    wire [15:0] _2223;
    reg [15:0] _2226;
    wire _2227;
    wire _2211;
    wire _2228;
    wire _2203;
    wire [17:0] _2180;
    wire [18:0] _2174;
    reg [18:0] _2177;
    wire _2178;
    wire _2179;
    wire [18:0] _2181;
    wire [17:0] _2172;
    wire _2170;
    wire _2171;
    wire [18:0] _2173;
    wire _2182;
    wire [17:0] _2167;
    wire _2162;
    wire _2161;
    wire _2163;
    wire [16:0] _2157;
    wire _2150;
    wire [1:0] _2151;
    wire [3:0] _2152;
    wire [7:0] _2153;
    wire [15:0] _2154;
    wire [16:0] _2155;
    wire [16:0] _2148;
    wire [16:0] _2156;
    wire _2141;
    wire _6756;
    wire _6753;
    wire _6754;
    wire _6755;
    wire _2206;
    wire _2207;
    wire [15:0] _2147;
    wire [15:0] _6739;
    wire [15:0] _6740;
    wire [15:0] _6741;
    wire [15:0] _6743;
    wire [15:0] _6745;
    wire _5818;
    wire [16:0] _5810;
    reg [16:0] _5813;
    wire [16:0] _5804;
    wire [16:0] _5806;
    reg [16:0] _5809;
    wire _5782;
    wire _5783;
    wire [4:0] _5778;
    wire _5780;
    wire _5775;
    wire _5777;
    wire _5781;
    wire _5784;
    wire [7:0] _5785;
    wire [7:0] _5786;
    wire [7:0] _198;
    reg [7:0] _5774;
    wire [8:0] _5822;
    wire [7:0] _5824;
    wire [7:0] _5825;
    wire [7:0] _5826;
    wire [7:0] _5828;
    wire [7:0] _199;
    reg [7:0] _5795;
    wire [8:0] _5821;
    wire [8:0] _5823;
    wire _5829;
    wire _5830;
    wire _5831;
    wire _5833;
    wire _200;
    reg g_extra_0;
    wire [16:0] _5814;
    wire [16:0] _5800;
    wire _5815;
    wire _5798;
    wire _5797;
    wire _5799;
    wire _5816;
    wire _5819;
    wire _5796;
    wire _5820;
    wire [15:0] _6747;
    wire _5791;
    wire _6736;
    wire _6729;
    wire _3956;
    wire _3949;
    wire [2:0] _2268;
    wire [2:0] _6706;
    wire [2:0] _6707;
    wire [2:0] _6702;
    wire _6698;
    wire _6696;
    wire _6697;
    wire _6699;
    wire [2:0] _6703;
    wire _6694;
    wire [2:0] _6708;
    wire [2:0] _6709;
    wire [2:0] _6688;
    wire [2:0] _6689;
    wire [2:0] _6684;
    wire _6680;
    wire _6678;
    wire _6679;
    wire _6681;
    wire [2:0] _6685;
    wire _6676;
    wire [2:0] _6690;
    wire [7:0] _5853;
    wire [7:0] _5854;
    wire [7:0] _201;
    reg [7:0] g_lim_0;
    wire [15:0] _2290;
    wire _5862;
    wire _5863;
    wire [4:0] _5858;
    wire _5860;
    wire _5855;
    wire _5857;
    wire _5861;
    wire _5864;
    wire [7:0] _5865;
    wire [7:0] _5866;
    wire [7:0] _202;
    reg [7:0] _2284;
    wire _5874;
    wire _5875;
    wire [4:0] _5870;
    wire _5872;
    wire _5867;
    wire _5869;
    wire _5873;
    wire _5876;
    wire [7:0] _5877;
    wire [7:0] _5878;
    wire [7:0] _203;
    reg [7:0] _2281;
    wire [15:0] _2285;
    wire [14:0] _5107;
    wire [15:0] _5108;
    wire [15:0] _5879;
    wire [15:0] _5880;
    wire [15:0] _5881;
    wire [15:0] _5883;
    wire [15:0] _204;
    reg [15:0] g_sr_0;
    wire [3:0] _5845;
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
    wire [7:0] _205;
    reg [7:0] _5843;
    wire [3:0] _5844;
    wire _5846;
    wire [3:0] _5847;
    wire [7:0] _5849;
    wire [5:0] _2302;
    wire [7:0] _5839;
    wire [7:0] _5850;
    wire [15:0] _5851;
    wire _5852;
    wire _5921;
    wire [5:0] _5903;
    wire _5908;
    wire [9:0] _5899;
    wire _5901;
    wire _5897;
    wire _5896;
    wire _5898;
    wire _5902;
    wire _5909;
    wire _5911;
    wire _5912;
    wire _5913;
    wire _5914;
    wire _5915;
    wire _5917;
    wire _5919;
    wire _206;
    reg g_len_cap_0;
    wire _5922;
    wire _5924;
    wire _207;
    reg g_len_known_0;
    wire [15:0] _2291;
    wire [15:0] _6668;
    wire [15:0] _6669;
    wire [15:0] _6670;
    wire _6643;
    wire _5742;
    wire _5741;
    wire _5740;
    wire _5739;
    wire _5738;
    wire _5737;
    wire _5736;
    wire _5732;
    wire _5731;
    wire _5730;
    wire _5729;
    wire _5728;
    wire _5727;
    wire _5726;
    wire [7:0] _2979;
    wire [7:0] _2978;
    wire [7:0] _2977;
    wire [7:0] _2976;
    wire [7:0] _2975;
    wire [7:0] _2974;
    wire [7:0] _2973;
    wire [7:0] _2972;
    wire [7:0] _2971;
    wire [7:0] _2970;
    wire [7:0] _2969;
    wire [7:0] _2968;
    wire [7:0] _2967;
    wire [7:0] _2966;
    wire [7:0] _2965;
    wire [7:0] _2964;
    reg [12:0] _2416;
    wire [12:0] _2594;
    wire [12:0] _5925;
    wire [12:0] _5926;
    wire [12:0] _208;
    reg [12:0] f_pkt_wa0;
    wire [12:0] _2595;
    wire [12:0] _2591;
    wire [12:0] _5927;
    wire [12:0] _5928;
    wire [12:0] _209;
    reg [12:0] f_pkt_wa1;
    wire [12:0] _2592;
    wire _1648;
    wire [12:0] _5954;
    wire [12:0] _5955;
    wire [12:0] _5956;
    wire [12:0] _5957;
    wire [12:0] _5943;
    wire [12:0] _5944;
    wire [12:0] _5958;
    wire [12:0] _210;
    reg [12:0] _5938;
    wire [12:0] _5962;
    wire [12:0] _5963;
    wire [7:0] _5939;
    wire [15:0] _5940;
    wire [12:0] _5941;
    wire [12:0] _5959;
    wire [12:0] _5960;
    wire [12:0] _5961;
    wire [12:0] _5964;
    wire [12:0] _211;
    reg [12:0] _1635;
    wire [13:0] _1636;
    wire _1642;
    wire _1643;
    wire _5968;
    wire _5969;
    wire _212;
    reg _2957;
    wire _5983;
    wire _5984;
    wire _5975;
    wire _5976;
    wire _5971;
    wire _5973;
    wire _5977;
    wire _213;
    reg _1632;
    wire _5978;
    wire _214;
    reg _5967;
    wire _5980;
    wire _2558;
    wire _2559;
    wire _2555;
    wire _2556;
    wire _2557;
    wire _2560;
    wire f_pkt_gh;
    wire _5981;
    wire _5985;
    wire _5987;
    wire _5989;
    wire _5991;
    wire _215;
    reg _2563;
    wire _5992;
    wire _216;
    wire _1644;
    wire _1645;
    wire _1646;
    wire _5996;
    wire _5997;
    wire _5994;
    wire _5998;
    wire _217;
    reg _5951;
    wire _5952;
    wire _5947;
    wire _5945;
    wire _5948;
    wire _5953;
    wire _6005;
    wire _6006;
    wire _1621;
    wire _1622;
    wire _6001;
    wire _5934;
    wire _5930;
    wire _5931;
    wire _5932;
    wire _5935;
    wire _6003;
    wire _6007;
    wire _218;
    reg _1629;
    wire _1647;
    wire _1649;
    wire [12:0] _6008;
    wire [12:0] _219;
    reg [12:0] _2415;
    wire _2550;
    wire _2551;
    wire _2047;
    wire _2048;
    wire [13:0] _2042;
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
    wire [7:0] _220;
    reg [7:0] _2038;
    wire _6028;
    wire _6029;
    wire [4:0] _6024;
    wire _6026;
    wire _6021;
    wire _6023;
    wire _6027;
    wire _6030;
    wire [7:0] _6031;
    wire [7:0] _6032;
    wire [7:0] _221;
    reg [7:0] _2035;
    wire [15:0] _2039;
    wire [12:0] _2040;
    wire [13:0] _2041;
    wire [13:0] f_pkt_addr1;
    wire _2044;
    wire _2045;
    wire _6040;
    wire _6041;
    wire [4:0] _6036;
    wire _6038;
    wire _6033;
    wire _6035;
    wire _6039;
    wire _6042;
    wire [7:0] _6043;
    wire [7:0] _6044;
    wire [7:0] _222;
    reg [7:0] _2029;
    wire [15:0] _2030;
    wire [12:0] _2031;
    wire [12:0] _6058;
    wire [12:0] _6055;
    wire _6053;
    wire [12:0] _6056;
    wire _2020;
    wire f_pkt_wr1;
    wire _6046;
    wire _6048;
    wire _6050;
    wire _223;
    reg f_pkt_wv1;
    wire _1972;
    wire _2022;
    wire _1967;
    wire f_pkt_push1;
    wire _2023;
    wire f_pkt_acc1;
    wire [12:0] _6059;
    wire [12:0] _6061;
    wire [12:0] _224;
    reg [12:0] _2026;
    wire _2032;
    wire _2046;
    wire _2049;
    wire _6068;
    wire _6070;
    wire _6072;
    wire _225;
    reg _2546;
    wire _2547;
    wire _2542;
    wire _6074;
    wire _6076;
    wire _226;
    reg _2535;
    wire _2531;
    wire _2532;
    wire _2536;
    wire _2538;
    wire _2543;
    wire _2548;
    wire f_pkt_tx_req1;
    wire _2552;
    wire _6128;
    wire _2399;
    wire _2400;
    wire [13:0] _2394;
    wire _6084;
    wire _6085;
    wire [4:0] _6080;
    wire _6082;
    wire _6077;
    wire _6079;
    wire _6083;
    wire _6086;
    wire [7:0] _6087;
    wire [7:0] _6088;
    wire [7:0] _227;
    reg [7:0] _2390;
    wire _6096;
    wire _6097;
    wire [4:0] _6092;
    wire _6094;
    wire _6089;
    wire _6091;
    wire _6095;
    wire _6098;
    wire [7:0] _6099;
    wire [7:0] _6100;
    wire [7:0] _228;
    reg [7:0] _2387;
    wire [15:0] _2391;
    wire [12:0] _2392;
    wire [13:0] _2393;
    wire [13:0] f_pkt_addr0;
    wire _2396;
    wire _2397;
    wire _6108;
    wire _6109;
    wire [4:0] _6104;
    wire _6106;
    wire _6101;
    wire _6103;
    wire _6107;
    wire _6110;
    wire [7:0] _6111;
    wire [7:0] _6112;
    wire [7:0] _229;
    reg [7:0] _2381;
    wire [15:0] _2382;
    wire [12:0] _2383;
    wire [12:0] _6118;
    wire [12:0] _6115;
    wire _6113;
    wire [12:0] _6116;
    wire [12:0] _6119;
    wire [12:0] _6121;
    wire [12:0] _230;
    reg [12:0] _2378;
    wire _2384;
    wire _2398;
    wire _2401;
    wire [1:0] _6124;
    wire [1:0] _6126;
    wire [1:0] _231;
    reg [1:0] _2018;
    wire _2372;
    wire f_pkt_wr0;
    wire _2370;
    wire _2374;
    wire _2365;
    wire f_pkt_push0;
    wire _2375;
    wire f_pkt_acc0;
    wire _6130;
    wire _6132;
    wire _232;
    reg f_pkt_wv0;
    wire _2524;
    wire _2525;
    wire _2528;
    wire _2529;
    wire _2530;
    wire f_pkt_g1;
    wire [12:0] _2593;
    wire [12:0] _2596;
    wire _2014;
    wire f_rmw_go;
    wire [12:0] _2597;
    wire [3:0] _6133;
    wire [3:0] _233;
    reg [3:0] _2963;
    reg [7:0] _2980;
    wire _6134;
    wire _6136;
    wire _6138;
    wire _234;
    reg _2520;
    wire [7:0] _6142;
    wire [7:0] _235;
    reg [7:0] _6141;
    wire [7:0] _236;
    wire _4739;
    wire _4740;
    reg [8:0] _4741;
    wire _4733;
    wire _4734;
    reg [8:0] _4735;
    wire _4727;
    wire _4728;
    reg [8:0] _4729;
    wire _4721;
    wire _4722;
    reg [8:0] _4723;
    wire _4715;
    wire _4716;
    reg [8:0] _4717;
    wire _4709;
    wire _4710;
    reg [8:0] _4711;
    wire _4703;
    wire _4704;
    reg [8:0] _4705;
    wire _4697;
    wire _4698;
    reg [8:0] _4699;
    wire _4691;
    wire _4692;
    reg [8:0] _4693;
    wire _4685;
    wire _4686;
    reg [8:0] _4687;
    wire _4679;
    wire _4680;
    reg [8:0] _4681;
    wire _4673;
    wire _4674;
    reg [8:0] _4675;
    wire _4667;
    wire _4668;
    reg [8:0] _4669;
    wire _4661;
    wire _4662;
    reg [8:0] _4663;
    wire _4655;
    wire _4656;
    reg [8:0] _4657;
    wire _4649;
    wire _4650;
    reg [8:0] _4651;
    wire _4643;
    wire _4644;
    reg [8:0] _4645;
    wire _4637;
    wire _4638;
    reg [8:0] _4639;
    wire _4631;
    wire _4632;
    reg [8:0] _4633;
    wire _4625;
    wire _4626;
    reg [8:0] _4627;
    wire _4619;
    wire _4620;
    reg [8:0] _4621;
    wire _4613;
    wire _4614;
    reg [8:0] _4615;
    wire _4607;
    wire _4608;
    reg [8:0] _4609;
    wire _4601;
    wire _4602;
    reg [8:0] _4603;
    wire _4595;
    wire _4596;
    reg [8:0] _4597;
    wire _4589;
    wire _4590;
    reg [8:0] _4591;
    wire _4583;
    wire _4584;
    reg [8:0] _4585;
    wire _4577;
    wire _4578;
    reg [8:0] _4579;
    wire _4571;
    wire _4572;
    reg [8:0] _4573;
    wire _4565;
    wire _4566;
    reg [8:0] _4567;
    wire _4559;
    wire _4560;
    reg [8:0] _4561;
    wire [4:0] _6144;
    wire [4:0] _6145;
    wire [4:0] _237;
    reg [4:0] _4551;
    wire _4553;
    wire _4554;
    wire [7:0] _6153;
    wire [7:0] _6151;
    wire [7:0] _6154;
    wire [7:0] _238;
    reg [7:0] _6150;
    wire [7:0] _6375;
    wire [7:0] _6162;
    wire [7:0] _6160;
    wire [7:0] _6163;
    wire [7:0] _6164;
    wire [7:0] _239;
    reg [7:0] _6159;
    wire _4521;
    wire [7:0] _4523;
    wire _4519;
    wire [7:0] _4520;
    wire [7:0] _4524;
    wire [1:0] _4514;
    wire [7:0] _4516;
    wire [1:0] _4512;
    wire [7:0] _4513;
    wire [7:0] _4517;
    wire [2:0] _4507;
    wire [7:0] _4509;
    wire [2:0] _4505;
    wire [7:0] _4506;
    wire [7:0] _4510;
    wire [3:0] _4500;
    wire [7:0] _4502;
    wire [3:0] _4498;
    wire [7:0] _4499;
    wire [7:0] _4503;
    wire [4:0] _4493;
    wire [7:0] _4495;
    wire [4:0] _4491;
    wire [7:0] _4492;
    wire [7:0] _4496;
    wire [5:0] _4486;
    wire [7:0] _4488;
    wire [5:0] _4484;
    wire [7:0] _4485;
    wire [7:0] _4489;
    wire [6:0] _4479;
    wire [7:0] _4481;
    wire [6:0] _4477;
    wire [7:0] _4478;
    wire [7:0] _4482;
    wire _6168;
    wire _6170;
    wire _6166;
    wire _6172;
    wire _6173;
    wire _240;
    reg f_rx_msb;
    wire [7:0] _4475;
    wire [3:0] _4470;
    wire [2:0] _4471;
    reg [7:0] _4525;
    wire [3:0] _6260;
    wire [3:0] _6259;
    wire [7:0] _6261;
    wire [1:0] _6257;
    wire [5:0] _6256;
    wire [7:0] _6258;
    wire _6254;
    wire [6:0] _6253;
    wire [7:0] _6255;
    reg [7:0] _6262;
    wire [3:0] _6250;
    wire [3:0] _6249;
    wire [7:0] _6251;
    wire [5:0] _6247;
    wire [1:0] _6246;
    wire [7:0] _6248;
    wire [6:0] _6244;
    reg [7:0] _6241;
    wire [3:0] _6234;
    wire [7:0] _6235;
    wire [5:0] _6230;
    wire [7:0] _6231;
    wire [6:0] _6226;
    wire [7:0] _6227;
    wire _6224;
    wire [7:0] _6228;
    wire _6223;
    wire [7:0] _6232;
    wire _6222;
    wire [7:0] _6236;
    wire [7:0] _6242;
    wire _6243;
    wire [7:0] _6245;
    reg [7:0] _6252;
    reg [7:0] _6263;
    wire [7:0] _6264;
    wire [7:0] _241;
    reg [7:0] f_rx_sr;
    wire [7:0] _4526;
    reg [7:0] f_eng_d;
    wire _6161;
    wire _6365;
    wire _6155;
    wire _6156;
    wire _6363;
    wire [3:0] _6352;
    wire [1:0] _6219;
    wire [4:0] _6277;
    wire [3:0] _6273;
    wire _6275;
    wire _6270;
    wire _6271;
    wire _6268;
    wire _6266;
    wire _6267;
    wire _6269;
    wire _6272;
    wire _6276;
    wire [4:0] _6278;
    wire [4:0] _242;
    reg [4:0] _6215;
    wire [2:0] _6216;
    wire [2:0] _6212;
    wire _6217;
    wire [1:0] _6220;
    wire [4:0] _6206;
    wire [4:0] _6205;
    wire [4:0] _6204;
    wire [4:0] _6203;
    wire [4:0] _6202;
    wire [4:0] _6201;
    wire [4:0] _6200;
    wire [4:0] _6292;
    wire [2:0] _6289;
    wire _6291;
    wire [4:0] _6293;
    wire [4:0] _6294;
    wire [4:0] _243;
    reg [4:0] _6197;
    wire [4:0] _6298;
    wire [2:0] _6295;
    wire _6297;
    wire [4:0] _6299;
    wire [4:0] _6300;
    wire [4:0] _244;
    reg [4:0] _6194;
    wire [4:0] _6304;
    wire [2:0] _6301;
    wire _6303;
    wire [4:0] _6305;
    wire [4:0] _6306;
    wire [4:0] _245;
    reg [4:0] _6191;
    wire [4:0] _6310;
    wire [2:0] _6307;
    wire _6309;
    wire [4:0] _6311;
    wire [4:0] _6312;
    wire [4:0] _246;
    reg [4:0] _6188;
    wire [4:0] _6316;
    wire [2:0] _6313;
    wire _6315;
    wire [4:0] _6317;
    wire [4:0] _6318;
    wire [4:0] _247;
    reg [4:0] _6185;
    wire [4:0] _6322;
    wire [2:0] _6319;
    wire _6321;
    wire [4:0] _6323;
    wire [4:0] _6324;
    wire [4:0] _248;
    reg [4:0] _6182;
    wire [4:0] _6328;
    wire [2:0] _6325;
    wire _6327;
    wire [4:0] _6329;
    wire [4:0] _6330;
    wire [4:0] _249;
    reg [4:0] _6179;
    wire [4:0] _6334;
    wire [2:0] _6331;
    wire _6333;
    wire [4:0] _6335;
    wire _6286;
    wire _6287;
    wire _6284;
    wire _6282;
    wire _6280;
    wire _6281;
    wire _6283;
    wire _6285;
    wire _6288;
    wire [4:0] _6336;
    wire [4:0] _250;
    reg [4:0] _6176;
    wire [39:0] _6198;
    wire [4:0] _6199;
    reg [4:0] _6207;
    wire [1:0] _6208;
    wire _6210;
    wire _6211;
    wire [1:0] _6221;
    reg [4:0] _6349;
    wire [4:0] _6344;
    wire [4:0] _6350;
    wire _6351;
    wire [3:0] _6354;
    wire _6340;
    wire [3:0] _6342;
    wire _6338;
    wire [3:0] _6355;
    wire _6337;
    wire [3:0] _6356;
    wire [3:0] _6357;
    wire [3:0] _251;
    reg [3:0] f_rx_n;
    wire _3852;
    wire _3853;
    wire [2:0] _2708;
    wire [2:0] _2707;
    wire [2:0] _2706;
    wire [2:0] _2705;
    reg [2:0] f_w_rx_pin;
    wire _3845;
    wire _3844;
    wire f_partial;
    wire _3847;
    wire _3854;
    wire [1:0] _2700;
    wire [1:0] _2699;
    wire [1:0] _2698;
    wire [1:0] _2697;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3842;
    wire _3843;
    wire _3855;
    reg f_eng_push;
    wire _3864;
    wire _3861;
    wire _3862;
    wire _3860;
    wire _3863;
    wire _3865;
    wire _6366;
    wire _5263;
    reg _6360;
    wire _252;
    wire _6361;
    wire _253;
    wire _6368;
    wire _254;
    reg f_eng_wait;
    wire [7:0] _6374;
    wire _6152;
    wire _6372;
    wire _3797;
    wire _3798;
    wire _1961;
    wire [2:0] _1955;
    wire _1950;
    wire g_tx_bit_0;
    wire _1951;
    wire _1952;
    wire _1953;
    wire [2:0] _1956;
    wire _1958;
    wire _1959;
    wire _1920;
    wire _1960;
    wire _1962;
    reg _1965;
    wire _1913;
    wire g_rx_push;
    reg g_push_r;
    wire _1966;
    wire _3799;
    wire _6146;
    wire _6147;
    wire _6370;
    wire _6373;
    wire _255;
    reg _3796;
    wire _3802;
    wire _3801;
    wire _3803;
    wire [7:0] _6376;
    wire [7:0] _6377;
    wire [7:0] _256;
    wire [7:0] _257;
    wire [8:0] _4540;
    wire [7:0] _6378;
    wire [7:0] _258;
    reg [7:0] _4538;
    wire _6379;
    wire _5710;
    wire _5711;
    wire _6380;
    wire _259;
    reg _4535;
    wire [8:0] _4539;
    wire [8:0] _4541;
    reg [8:0] _4555;
    wire [4:0] _6386;
    wire _6383;
    wire _3974;
    wire _3975;
    wire _3976;
    wire _3977;
    wire _3958;
    wire _3959;
    wire _3960;
    wire _3961;
    wire _3978;
    wire _3943;
    wire [1:0] _3937;
    wire [1:0] _3936;
    wire [1:0] _3938;
    wire [1:0] _3934;
    wire [1:0] _3933;
    wire [1:0] _3932;
    wire [1:0] _3931;
    reg [1:0] _3935;
    wire [1:0] f_a_tx_op;
    wire _3941;
    wire _3944;
    wire _6381;
    wire _6382;
    wire _260;
    wire _6384;
    wire [4:0] _6387;
    wire [4:0] _261;
    reg [4:0] _4532;
    reg [8:0] _4742;
    wire [7:0] _4743;
    wire _5719;
    wire _5720;
    wire [7:0] _5721;
    wire _262;
    wire _3954;
    wire _3952;
    wire _3953;
    wire _3955;
    wire [7:0] _5723;
    wire [6:0] _6394;
    wire [7:0] _6395;
    wire [6:0] _6392;
    wire [7:0] _6393;
    wire [7:0] _6396;
    wire [7:0] _6397;
    wire [7:0] _6398;
    wire [7:0] _6399;
    wire [7:0] _6400;
    wire [7:0] _6388;
    wire [7:0] _6389;
    wire [7:0] _6390;
    wire [7:0] _6391;
    wire [7:0] _6401;
    wire [7:0] _263;
    reg [7:0] g_byte;
    wire [7:0] _5724;
    wire _5725;
    wire [7:0] _5733;
    wire _5718;
    wire [7:0] _5734;
    wire _5735;
    wire [2:0] _6409;
    wire [2:0] _6410;
    wire [2:0] _6411;
    wire [2:0] _6412;
    wire [2:0] _6413;
    wire [2:0] _6403;
    wire [2:0] _6404;
    wire [2:0] _6405;
    wire [2:0] _6406;
    wire [2:0] _6407;
    wire [2:0] _6414;
    wire [2:0] _6416;
    wire [2:0] _264;
    reg [2:0] g_bitpos;
    reg _5743;
    wire _5196;
    wire _6427;
    wire _6428;
    wire [4:0] _6423;
    wire _6425;
    wire _6420;
    wire _6422;
    wire _6426;
    wire _6429;
    wire [7:0] _6430;
    wire [7:0] _6431;
    wire [7:0] _265;
    reg [7:0] _6419;
    wire _6442;
    wire _6443;
    wire [4:0] _6438;
    wire _6440;
    wire _6435;
    wire _6437;
    wire _6441;
    wire _6444;
    wire [7:0] _6445;
    wire [7:0] _6446;
    wire [7:0] _266;
    reg [7:0] _6434;
    wire _6457;
    wire _6458;
    wire [4:0] _6453;
    wire _6455;
    wire _6450;
    wire _6452;
    wire _6456;
    wire _6459;
    wire [7:0] _6460;
    wire [7:0] _6461;
    wire [7:0] _267;
    reg [7:0] _6449;
    wire _6472;
    wire _6473;
    wire [4:0] _6468;
    wire _6470;
    wire _6465;
    wire _6467;
    wire _6471;
    wire _6474;
    wire [7:0] _6475;
    wire [7:0] _6476;
    wire [7:0] _268;
    reg [7:0] _6464;
    wire [31:0] _6637;
    wire [30:0] _6630;
    wire [31:0] _6632;
    wire _6623;
    wire _6624;
    wire [31:0] _6626;
    wire [30:0] _6620;
    wire [31:0] _6622;
    wire [31:0] _6627;
    wire _6484;
    wire _6485;
    wire [4:0] _6480;
    wire _6482;
    wire _6477;
    wire _6479;
    wire _6483;
    wire _6486;
    wire [7:0] _6487;
    wire [7:0] _6488;
    wire [7:0] _269;
    reg [7:0] _5906;
    wire [5:0] _5907;
    wire [5:0] _6616;
    wire _6617;
    wire _6618;
    wire [9:0] _6611;
    wire _6613;
    wire _6614;
    wire _6496;
    wire _6497;
    wire [4:0] _6492;
    wire _6494;
    wire _6489;
    wire _6491;
    wire _6495;
    wire _6498;
    wire [7:0] _6499;
    wire [7:0] _6500;
    wire [7:0] _270;
    reg [7:0] _2301;
    wire _5102;
    wire _6610;
    wire _6615;
    wire _6619;
    wire [31:0] _6628;
    wire [31:0] _6629;
    wire _6511;
    wire _6512;
    wire [4:0] _6507;
    wire _6509;
    wire _6504;
    wire _6506;
    wire _6510;
    wire _6513;
    wire [7:0] _6514;
    wire [7:0] _6515;
    wire [7:0] _271;
    reg [7:0] _6503;
    wire [5:0] _6530;
    wire [5:0] _6525;
    wire [5:0] _6526;
    wire [5:0] _6527;
    wire [5:0] _6528;
    wire [5:0] _6519;
    wire [5:0] _6520;
    wire [5:0] _6521;
    wire [5:0] _6522;
    wire [5:0] _6523;
    wire [5:0] _6529;
    wire [5:0] _6531;
    wire [5:0] _6533;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _2344;
    wire _2345;
    wire _5189;
    wire _5188;
    wire _5190;
    wire _5191;
    wire [31:0] _6633;
    wire _2271;
    wire [31:0] _6634;
    wire [31:0] _6635;
    wire _6544;
    wire _6545;
    wire [4:0] _6540;
    wire _6542;
    wire _6537;
    wire _6539;
    wire _6543;
    wire _6546;
    wire [7:0] _6547;
    wire [7:0] _6548;
    wire [7:0] _273;
    reg [7:0] _6536;
    wire _6559;
    wire _6560;
    wire [4:0] _6555;
    wire _6557;
    wire _6552;
    wire _6554;
    wire _6558;
    wire _6561;
    wire [7:0] _6562;
    wire [7:0] _6563;
    wire [7:0] _274;
    reg [7:0] _6551;
    wire _6574;
    wire _6575;
    wire [4:0] _6570;
    wire _6572;
    wire _6567;
    wire _6569;
    wire _6573;
    wire _6576;
    wire [7:0] _6577;
    wire [7:0] _6578;
    wire [7:0] _275;
    reg [7:0] _6566;
    wire _6589;
    wire _6590;
    wire [4:0] _6585;
    wire _6587;
    wire _6582;
    wire _6584;
    wire _6588;
    wire _6591;
    wire [7:0] _6592;
    wire [7:0] _6593;
    wire [7:0] _276;
    reg [7:0] _6581;
    wire [31:0] _6603;
    wire _6600;
    wire _6601;
    wire [31:0] _6604;
    wire [30:0] _6597;
    wire [31:0] _6599;
    wire [31:0] _6605;
    wire [30:0] _6594;
    wire [31:0] _6596;
    wire [31:0] _6606;
    wire [31:0] _6607;
    wire [31:0] _6608;
    wire [31:0] _6609;
    wire [31:0] _6636;
    wire [31:0] _6638;
    wire [31:0] _6640;
    wire [31:0] _277;
    reg [31:0] g_crc;
    wire _5195;
    wire _5197;
    wire _5744;
    wire _5745;
    wire _6641;
    wire _6642;
    wire _6644;
    wire _6646;
    wire _278;
    reg g_last;
    wire _4055;
    wire _4052;
    wire _4056;
    wire _6648;
    wire _6649;
    wire _6650;
    wire _6652;
    wire _279;
    reg g_prev;
    wire _4049;
    wire _6653;
    wire _6654;
    wire _280;
    reg _4045;
    wire _4041;
    wire _6656;
    wire _6658;
    wire _6660;
    wire _281;
    reg _4039;
    wire _4035;
    wire _4036;
    wire _4040;
    wire _4042;
    wire _4046;
    wire _4034;
    wire _4050;
    wire _4057;
    wire _4058;
    wire _4059;
    wire [15:0] _6671;
    wire [15:0] _6662;
    wire [15:0] _6663;
    wire [15:0] _6664;
    wire [15:0] _6665;
    wire [15:0] _6666;
    wire [15:0] _6672;
    wire [15:0] _6674;
    wire [15:0] _282;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2339;
    wire _2346;
    wire [2:0] _6691;
    wire [2:0] _6692;
    wire [2:0] _6710;
    wire [2:0] _6712;
    wire [2:0] _283;
    reg [2:0] g_run;
    wire _2269;
    wire _6720;
    wire _6721;
    wire [4:0] _6716;
    wire _6718;
    wire _6713;
    wire _6715;
    wire _6719;
    wire _6722;
    wire [7:0] _6723;
    wire [7:0] _6724;
    wire [7:0] _284;
    reg [7:0] _2260;
    wire [1:0] _2261;
    wire _2263;
    wire _2264;
    wire _2270;
    wire _3946;
    wire _3947;
    wire _3950;
    wire _2253;
    wire _2254;
    reg _2250;
    wire _2251;
    wire _2243;
    wire _2242;
    wire _2241;
    wire _2240;
    wire _2239;
    wire _2238;
    wire _2237;
    wire _2236;
    wire [2:0] _2235;
    reg _2244;
    reg _2247;
    wire _2252;
    wire _2234;
    wire _2255;
    wire _2334;
    wire _2209;
    wire _2210;
    wire _2331;
    wire _2330;
    wire _2332;
    wire _2335;
    wire _2336;
    wire _2337;
    wire _2328;
    wire _2327;
    wire _2329;
    wire _2338;
    wire _3951;
    wire _3957;
    wire _6725;
    wire _6726;
    wire _6727;
    wire _6731;
    wire _5490;
    wire _6733;
    wire _5486;
    wire _5484;
    wire _5487;
    wire _5488;
    wire _6735;
    wire _285;
    reg _2515;
    wire _6737;
    wire _286;
    wire _2323;
    wire _2324;
    wire _2325;
    wire _2326;
    wire _5788;
    wire _5787;
    wire _5789;
    wire _5790;
    wire _5792;
    wire [15:0] _6748;
    wire [15:0] _6750;
    wire [15:0] _287;
    reg [15:0] g_ph;
    wire _2205;
    wire _2135;
    wire _2134;
    wire _2133;
    wire _2132;
    wire _2131;
    wire _2130;
    wire _2129;
    wire _2128;
    reg _2136;
    reg _2139;
    wire _2140;
    wire _2159;
    wire _2160;
    wire _2208;
    wire [17:0] _2199;
    wire _2197;
    wire _2198;
    wire [18:0] _2200;
    wire [17:0] _2195;
    wire [14:0] _2186;
    wire [15:0] _2187;
    reg [15:0] _2190;
    wire [18:0] _2192;
    wire _2193;
    wire _2194;
    wire [18:0] _2196;
    wire _2201;
    wire _6751;
    wire _6752;
    wire _6757;
    wire _6759;
    wire _288;
    reg g_hoff;
    wire _2142;
    wire [16:0] _2158;
    wire [18:0] _2164;
    wire _2165;
    wire _2166;
    wire [18:0] _2168;
    wire [17:0] _2123;
    wire [18:0] _2116;
    wire _6767;
    wire _6768;
    wire [4:0] _6763;
    wire _6765;
    wire _6760;
    wire _6762;
    wire _6766;
    wire _6769;
    wire [7:0] _6770;
    wire [7:0] _6771;
    wire [7:0] _289;
    reg [7:0] _2107;
    wire _6779;
    wire _6780;
    wire [4:0] _6775;
    wire _6777;
    wire _6772;
    wire _6774;
    wire _6778;
    wire _6781;
    wire [7:0] _6782;
    wire [7:0] _6783;
    wire [7:0] _290;
    reg [7:0] _2104;
    wire [15:0] _2108;
    wire [14:0] _2109;
    wire [15:0] _2110;
    wire [18:0] _2111;
    wire [16:0] _2112;
    wire [18:0] _2114;
    wire [18:0] _2117;
    reg [18:0] _2120;
    wire _2121;
    wire _2122;
    wire [18:0] _2124;
    wire _2169;
    wire _2183;
    wire _828;
    wire _2098;
    wire _2097;
    wire _2099;
    wire _2184;
    wire _2202;
    wire _2204;
    wire _2230;
    wire _2093;
    wire _2094;
    wire _2090;
    wire _2095;
    wire _2087;
    reg _2084;
    wire _2077;
    wire _2076;
    wire _2075;
    wire _2074;
    wire _2073;
    wire _2072;
    wire _2071;
    wire _2070;
    wire _6791;
    wire _6792;
    wire [4:0] _6787;
    wire _6789;
    wire _6784;
    wire _6786;
    wire _6790;
    wire _6793;
    wire [7:0] _6794;
    wire [7:0] _6795;
    wire [7:0] _291;
    reg [7:0] _2068;
    wire [2:0] _2069;
    reg _2078;
    reg _2081;
    wire _2085;
    wire _2086;
    wire _2088;
    wire _2096;
    wire _2233;
    wire _2256;
    wire [1:0] _2091;
    wire _4019;
    wire _4020;
    wire _2065;
    wire _4016;
    wire _4014;
    wire _6803;
    wire _6804;
    wire [4:0] _6799;
    wire _6801;
    wire _6796;
    wire _6798;
    wire _6802;
    wire _6805;
    wire [7:0] _6806;
    wire [7:0] _6807;
    wire [7:0] _292;
    reg [7:0] _2062;
    wire _2063;
    wire _4012;
    wire _4013;
    wire _4015;
    wire _4017;
    wire _4021;
    wire _4022;
    wire _4025;
    wire [1:0] _6817;
    wire [1:0] _6869;
    wire _2317;
    wire [1:0] _6871;
    wire _6517;
    wire [1:0] _6878;
    wire _4011;
    wire [1:0] _6885;
    wire _3767;
    wire _3768;
    wire [1:0] _6887;
    wire [1:0] _293;
    reg [1:0] g_mode;
    wire _2059;
    wire _2064;
    wire _2257;
    wire _2272;
    wire _2293;
    wire _2306;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2364;
    wire _3760;
    wire _5292;
    wire _6889;
    wire [7:0] _6890;
    wire [7:0] _6891;
    wire [7:0] _294;
    reg [7:0] _1460;
    wire _3761;
    wire _5293;
    wire _295;
    wire _4546;
    wire _4548;
    wire _6892;
    wire [5:0] _6898;
    reg [5:0] _6901;
    wire [5:0] _296;
    wire f_tx_empty;
    wire _3968;
    wire _3969;
    wire _3971;
    wire [7:0] _5503;
    wire [6:0] _6908;
    wire [7:0] _6909;
    wire [6:0] _6906;
    wire [7:0] _6907;
    wire [7:0] _6910;
    wire [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] _6914;
    wire [7:0] _6902;
    wire [7:0] _6903;
    wire [7:0] _6904;
    wire [7:0] _6905;
    wire [7:0] _6915;
    wire [7:0] _297;
    reg [7:0] g_byte_0;
    wire [7:0] _5504;
    wire _5505;
    wire [7:0] _5513;
    wire _5498;
    wire [7:0] _5514;
    wire _5515;
    wire [2:0] _6923;
    wire [5:0] _1904;
    wire [5:0] _1900;
    wire _1905;
    wire _1906;
    wire [9:0] _1896;
    wire _1898;
    wire _1899;
    wire _1907;
    wire _1908;
    wire [2:0] _6924;
    wire [2:0] _6925;
    wire [2:0] _6926;
    wire [2:0] _6927;
    wire [2:0] _6917;
    wire [2:0] _6918;
    wire [2:0] _6919;
    wire [2:0] _6920;
    wire [2:0] _6921;
    wire [2:0] _6928;
    wire [2:0] _6930;
    wire [2:0] _298;
    reg [2:0] g_bitpos_0;
    reg _5523;
    wire _5056;
    wire _6941;
    wire _6942;
    wire [4:0] _6937;
    wire _6939;
    wire _6934;
    wire _6936;
    wire _6940;
    wire _6943;
    wire [7:0] _6944;
    wire [7:0] _6945;
    wire [7:0] _299;
    reg [7:0] _6933;
    wire _6956;
    wire _6957;
    wire [4:0] _6952;
    wire _6954;
    wire _6949;
    wire _6951;
    wire _6955;
    wire _6958;
    wire [7:0] _6959;
    wire [7:0] _6960;
    wire [7:0] _300;
    reg [7:0] _6948;
    wire _6971;
    wire _6972;
    wire [4:0] _6967;
    wire _6969;
    wire _6964;
    wire _6966;
    wire _6970;
    wire _6973;
    wire [7:0] _6974;
    wire [7:0] _6975;
    wire [7:0] _301;
    reg [7:0] _6963;
    wire _6986;
    wire _6987;
    wire [4:0] _6982;
    wire _6984;
    wire _6979;
    wire _6981;
    wire _6985;
    wire _6988;
    wire [7:0] _6989;
    wire [7:0] _6990;
    wire [7:0] _302;
    reg [7:0] _6978;
    wire [31:0] _7151;
    wire [30:0] _7144;
    wire [31:0] _7146;
    wire _7137;
    wire _7138;
    wire [31:0] _7140;
    wire [30:0] _7134;
    wire [31:0] _7136;
    wire [31:0] _7141;
    wire _6998;
    wire _6999;
    wire [4:0] _6994;
    wire _6996;
    wire _6991;
    wire _6993;
    wire _6997;
    wire _7000;
    wire [7:0] _7001;
    wire [7:0] _7002;
    wire [7:0] _303;
    reg [7:0] _5686;
    wire [5:0] _5687;
    wire [5:0] _7130;
    wire _7131;
    wire _7132;
    wire [9:0] _7125;
    wire _7127;
    wire _7128;
    wire _7010;
    wire _7011;
    wire [4:0] _7006;
    wire _7008;
    wire _7003;
    wire _7005;
    wire _7009;
    wire _7012;
    wire [7:0] _7013;
    wire [7:0] _7014;
    wire [7:0] _304;
    reg [7:0] _1903;
    wire _4956;
    wire _7124;
    wire _7129;
    wire _7133;
    wire [31:0] _7142;
    wire _1874;
    wire _1895;
    wire [31:0] _7143;
    wire _7025;
    wire _7026;
    wire [4:0] _7021;
    wire _7023;
    wire _7018;
    wire _7020;
    wire _7024;
    wire _7027;
    wire [7:0] _7028;
    wire [7:0] _7029;
    wire [7:0] _305;
    reg [7:0] _7017;
    wire [5:0] _7044;
    wire [5:0] _7039;
    wire [5:0] _7040;
    wire [5:0] _7041;
    wire [5:0] _7042;
    wire [5:0] _7033;
    wire [5:0] _7034;
    wire [5:0] _7035;
    wire [5:0] _7036;
    wire [5:0] _7037;
    wire [5:0] _7043;
    wire [5:0] _7045;
    wire [5:0] _7047;
    wire [5:0] _306;
    reg [5:0] g_left_0;
    wire _1946;
    wire _1947;
    wire _5049;
    wire _5048;
    wire _5050;
    wire _5051;
    wire [31:0] _7147;
    wire _1873;
    wire [31:0] _7148;
    wire [31:0] _7149;
    wire _7058;
    wire _7059;
    wire [4:0] _7054;
    wire _7056;
    wire _7051;
    wire _7053;
    wire _7057;
    wire _7060;
    wire [7:0] _7061;
    wire [7:0] _7062;
    wire [7:0] _307;
    reg [7:0] _7050;
    wire _7073;
    wire _7074;
    wire [4:0] _7069;
    wire _7071;
    wire _7066;
    wire _7068;
    wire _7072;
    wire _7075;
    wire [7:0] _7076;
    wire [7:0] _7077;
    wire [7:0] _308;
    reg [7:0] _7065;
    wire _7088;
    wire _7089;
    wire [4:0] _7084;
    wire _7086;
    wire _7081;
    wire _7083;
    wire _7087;
    wire _7090;
    wire [7:0] _7091;
    wire [7:0] _7092;
    wire [7:0] _309;
    reg [7:0] _7080;
    wire _7103;
    wire _7104;
    wire [4:0] _7099;
    wire _7101;
    wire _7096;
    wire _7098;
    wire _7102;
    wire _7105;
    wire [7:0] _7106;
    wire [7:0] _7107;
    wire [7:0] _310;
    reg [7:0] _7095;
    wire [31:0] _7117;
    wire _7114;
    wire _7115;
    wire [31:0] _7118;
    wire [30:0] _7111;
    wire [31:0] _7113;
    wire [31:0] _7119;
    wire [30:0] _7108;
    wire [31:0] _7110;
    wire [31:0] _7120;
    wire [31:0] _7121;
    wire [31:0] _7122;
    wire [31:0] _7123;
    wire [31:0] _7150;
    wire [31:0] _7152;
    wire [31:0] _7154;
    wire [31:0] _311;
    reg [31:0] g_crc_0;
    wire _5055;
    wire _5057;
    wire _5524;
    wire _5525;
    wire _7155;
    wire _7156;
    wire _7158;
    wire _7160;
    wire _312;
    reg g_last_0;
    wire _4112;
    wire _4109;
    wire _4113;
    wire _7162;
    wire _7163;
    wire _7164;
    wire _7166;
    wire _313;
    reg g_prev_0;
    wire _4106;
    wire _7167;
    wire _7168;
    wire _314;
    reg _4102;
    wire _4098;
    wire _7170;
    wire _7172;
    wire _7174;
    wire _315;
    reg _4096;
    wire _4092;
    wire _4093;
    wire _4097;
    wire _4099;
    wire _4103;
    wire _4091;
    wire _4107;
    wire _4114;
    wire _4115;
    wire _4116;
    wire [15:0] _7185;
    wire [15:0] _7176;
    wire [15:0] _7177;
    wire [15:0] _7178;
    wire [15:0] _7179;
    wire [15:0] _7180;
    wire [15:0] _7186;
    wire [15:0] _7188;
    wire [15:0] _316;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1941;
    wire _1948;
    wire [2:0] _7205;
    wire [2:0] _7206;
    wire [2:0] _7224;
    wire [2:0] _7226;
    wire [2:0] _317;
    reg [2:0] g_run_0;
    wire _1871;
    wire _7234;
    wire _7235;
    wire [4:0] _7230;
    wire _7232;
    wire _7227;
    wire _7229;
    wire _7233;
    wire _7236;
    wire [7:0] _7237;
    wire [7:0] _7238;
    wire [7:0] _318;
    reg [7:0] _1862;
    wire [1:0] _1863;
    wire _1865;
    wire _1866;
    wire _1872;
    wire _3962;
    wire _3963;
    wire _3966;
    wire _1855;
    wire _1856;
    reg _1852;
    wire _1853;
    wire _1845;
    wire _1844;
    wire _1843;
    wire _1842;
    wire _1841;
    wire _1840;
    wire _1839;
    wire _1838;
    wire [2:0] _1837;
    reg _1846;
    reg _1849;
    wire _1854;
    wire _1836;
    wire _1857;
    wire _1936;
    wire _1811;
    wire _1812;
    wire _1933;
    wire _1932;
    wire _1934;
    wire _1937;
    wire _1938;
    wire _1939;
    wire _1930;
    wire _1929;
    wire _1931;
    wire _1940;
    wire _3967;
    wire _3973;
    wire _7239;
    wire _7240;
    wire _7241;
    wire _7245;
    wire _6052;
    wire _7247;
    wire _6065;
    wire _6063;
    wire _6066;
    wire _6067;
    wire _7249;
    wire _319;
    reg _2541;
    wire _7251;
    wire _320;
    wire _1925;
    wire _7259;
    wire _7260;
    wire [4:0] _7255;
    wire _7257;
    wire _7252;
    wire _7254;
    wire _7258;
    wire _7261;
    wire [7:0] _7262;
    wire [7:0] _7263;
    wire [7:0] _321;
    reg [7:0] _1923;
    wire _1924;
    wire _1926;
    wire _1927;
    wire _1928;
    wire _5568;
    wire _5567;
    wire _5569;
    wire _5570;
    wire _5572;
    wire [15:0] _7274;
    wire [15:0] _7276;
    wire [15:0] _322;
    reg [15:0] g_ph_0;
    wire _1807;
    wire _1737;
    wire _1736;
    wire _1735;
    wire _1734;
    wire _1733;
    wire _1732;
    wire _1731;
    wire [7:0] _324;
    reg [7:0] _1729;
    wire _1730;
    reg _1738;
    reg _1741;
    wire _1742;
    wire _1761;
    wire _1762;
    wire _1810;
    wire [17:0] _1801;
    wire _1799;
    wire _1800;
    wire [18:0] _1802;
    wire [17:0] _1797;
    wire [14:0] _1788;
    wire [15:0] _1789;
    reg [15:0] _1792;
    wire [18:0] _1794;
    wire _1795;
    wire _1796;
    wire [18:0] _1798;
    wire _1803;
    wire _7277;
    wire _7278;
    wire _7283;
    wire _7285;
    wire _325;
    reg g_hoff_0;
    wire _1744;
    wire [16:0] _1760;
    wire [18:0] _1766;
    wire _1767;
    wire _1768;
    wire [18:0] _1770;
    wire [17:0] _1722;
    wire [18:0] _1715;
    wire _7293;
    wire _7294;
    wire [4:0] _7289;
    wire _7291;
    wire _7286;
    wire _7288;
    wire _7292;
    wire _7295;
    wire [7:0] _7296;
    wire [7:0] _7297;
    wire [7:0] _326;
    reg [7:0] _1706;
    wire _7305;
    wire _7306;
    wire [4:0] _7301;
    wire _7303;
    wire _7298;
    wire _7300;
    wire _7304;
    wire _7307;
    wire [7:0] _7308;
    wire [7:0] _7309;
    wire [7:0] _327;
    reg [7:0] _1703;
    wire [15:0] _1707;
    wire [14:0] _1708;
    wire [15:0] _1709;
    wire [18:0] _1710;
    wire [16:0] _1711;
    wire [18:0] _1713;
    wire [18:0] _1716;
    reg [18:0] _1719;
    wire _1720;
    wire _1721;
    wire [18:0] _1723;
    wire _1771;
    wire _1785;
    wire _842;
    wire _1697;
    wire _1696;
    wire _1698;
    wire _1786;
    wire _1804;
    wire _1806;
    wire _1832;
    wire [1:0] _1690;
    wire _1692;
    wire _1693;
    wire _1694;
    wire _1686;
    reg _1683;
    wire _1676;
    wire _1675;
    wire _1674;
    wire _1673;
    wire _1672;
    wire _1671;
    wire _1670;
    wire _1669;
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
    wire [7:0] _328;
    reg [7:0] _1667;
    wire [2:0] _1668;
    reg _1677;
    reg _1680;
    wire _1684;
    wire _1685;
    wire _1687;
    wire _1695;
    wire _1835;
    wire _1664;
    wire _1858;
    wire _7329;
    wire _7330;
    wire [4:0] _7325;
    wire _7327;
    wire _7322;
    wire _7324;
    wire _7328;
    wire _7331;
    wire [7:0] _7332;
    wire [7:0] _7333;
    wire [7:0] _329;
    reg [7:0] _1661;
    wire _1662;
    wire _1658;
    wire _1663;
    wire _1859;
    wire [1:0] _7399;
    wire _1919;
    wire [1:0] _7401;
    wire _7031;
    wire [1:0] _7408;
    wire _4068;
    wire [1:0] _7415;
    wire [2:0] _2692;
    wire [2:0] _2691;
    wire [2:0] _2690;
    wire [2:0] _2689;
    reg [2:0] f_w_tx_pin;
    wire _2685;
    wire _2684;
    wire _2683;
    wire _2682;
    reg _2686;
    wire _7334;
    wire _7335;
    wire [2:0] _7337;
    wire [2:0] _330;
    wire _3809;
    wire _3810;
    wire [1:0] _7417;
    wire [1:0] _331;
    reg [1:0] g_mode_0;
    wire _1689;
    wire _2537;
    wire [1:0] _7418;
    wire [1:0] _332;
    wire _7426;
    wire _7427;
    wire [4:0] _7422;
    wire _7424;
    wire _7419;
    wire _7421;
    wire _7425;
    wire _7428;
    wire [7:0] _7429;
    wire _4225;
    wire _4226;
    wire [7:0] _7430;
    wire [7:0] _333;
    reg [7:0] _2321;
    wire _2322;
    wire _2506;
    wire _2510;
    wire _2512;
    wire _2517;
    wire _2522;
    wire f_pkt_tx_req0;
    wire _2526;
    wire f_pkt_g0;
    wire _7431;
    wire _7433;
    wire _7435;
    wire _7437;
    wire _334;
    reg _1975;
    wire _2503;
    wire [2:0] _7441;
    wire [2:0] _7442;
    wire [2:0] _7444;
    wire [2:0] _7445;
    wire [2:0] _335;
    reg [2:0] f_pf_n;
    wire _2002;
    wire _2003;
    wire _1998;
    wire _2004;
    wire f_fetch_rd;
    wire _2006;
    wire _2013;
    wire _2502;
    wire _2504;
    wire _2569;
    wire _2572;
    wire _2574;
    wire _2575;
    wire _2576;
    wire _2577;
    wire _2580;
    wire _7439;
    wire _7447;
    wire _7448;
    wire _336;
    reg f_pf_infl;
    wire _7452;
    wire [127:0] _7453;
    wire [127:0] _337;
    reg [127:0] f_shadow0;
    wire [63:0] _2664;
    wire [2:0] _5371;
    wire [2:0] _5370;
    wire [2:0] _5372;
    wire [2:0] _5368;
    wire [2:0] _5367;
    wire [2:0] _5366;
    wire [2:0] _5365;
    reg [2:0] _5369;
    wire [2:0] f_a_rst;
    wire _7454;
    wire _7455;
    wire [15:0] _7465;
    wire [15:0] _7467;
    wire [15:0] _338;
    reg [15:0] _456;
    wire [1:0] _989;
    reg [15:0] _990;
    wire _992;
    wire _1060;
    wire [1:0] _439;
    wire [3:0] _440;
    wire [7:0] _441;
    wire [111:0] _950;
    wire [7:0] f_chgmask3;
    wire [111:0] _940;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7474;
    wire [7:0] _7475;
    wire [7:0] _7476;
    wire [7:0] f_watch;
    wire [7:0] _7471;
    wire [7:0] _7472;
    wire [7:0] _7477;
    wire _7468;
    wire _7469;
    wire [7:0] _7478;
    reg [7:0] _7481;
    wire [7:0] f_kept;
    wire [7:0] _442;
    reg [7:0] _436;
    wire [7:0] f_chg_now;
    wire _7483;
    wire [7:0] _7485;
    wire _7482;
    wire [7:0] _7486;
    wire [7:0] _7488;
    wire [7:0] _340;
    reg [7:0] f_changed;
    wire [7:0] _438;
    wire [7:0] f_changed_all;
    wire [7:0] _983;
    wire _985;
    wire _986;
    wire [7:0] f_chgmask1;
    wire _982;
    wire _987;
    wire [7:0] _976;
    wire [7:0] _974;
    wire [7:0] _342;
    reg [7:0] _417;
    reg [7:0] f_pins_s;
    wire [7:0] _975;
    wire [7:0] _977;
    wire _979;
    wire [111:0] _930;
    wire [6:0] _931;
    wire [6:0] _932;
    wire _972;
    wire _973;
    wire _980;
    wire _988;
    wire _1061;
    wire _1071;
    wire _1110;
    wire _1111;
    wire _1115;
    wire f_fire1;
    wire [1:0] _1267;
    wire [1:0] f_winner;
    reg [6:0] _7498;
    wire _7499;
    wire _7500;
    wire [6:0] _7501;
    wire [6:0] _7492;
    wire [6:0] _343;
    reg [6:0] _7491;
    wire [1:0] f_policy;
    wire _7495;
    wire [6:0] _7496;
    wire [6:0] _7497;
    wire [6:0] _7502;
    wire _7493;
    wire [6:0] _7503;
    wire [6:0] _7504;
    wire [6:0] _344;
    reg [6:0] _1469;
    wire _4365;
    wire _4366;
    wire _4363;
    wire _4364;
    wire _4367;
    wire _4374;
    wire _4381;
    wire _4388;
    wire _4361;
    wire _4389;
    wire _4416;
    wire _7506;
    wire _5474;
    wire _5475;
    wire _5473;
    wire _5476;
    wire _7508;
    wire _345;
    reg f_pf_on;
    wire _7509;
    wire _7510;
    wire _346;
    reg _1985;
    wire [1:0] _7523;
    wire [3:0] _7519;
    wire _7521;
    wire _7516;
    wire _7517;
    wire _7514;
    wire _7512;
    wire _7513;
    wire _7515;
    wire _7518;
    wire _7522;
    wire [1:0] _7524;
    wire [1:0] _347;
    reg [1:0] _1981;
    wire _1982;
    wire _1986;
    wire _1977;
    wire _1978;
    wire _1987;
    wire _1991;
    wire _1996;
    wire _2648;
    wire _2638;
    wire _2639;
    wire f_entry_now;
    wire f_act_en;
    wire _7526;
    wire [15:0] _7536;
    wire [15:0] _7538;
    wire [15:0] _348;
    reg [15:0] f_clk0;
    wire [1:0] _2891;
    reg [15:0] _2892;
    wire [15:0] _2890;
    wire _2893;
    wire [63:0] _532;
    wire _2888;
    wire _2886;
    wire _2887;
    wire _2889;
    wire _2894;
    wire _2899;
    wire _2921;
    wire f_viol_now;
    wire [2:0] _7544;
    wire [2:0] _7547;
    wire _7540;
    wire [2:0] _7548;
    wire _7539;
    wire [2:0] _7553;
    wire [2:0] _7555;
    wire [2:0] _349;
    reg [2:0] f_beat_r;
    wire _471;
    wire f_in_fetch;
    wire _472;
    wire [127:0] _7560;
    wire _7556;
    wire [127:0] _7561;
    wire [127:0] _350;
    reg [127:0] _398;
    wire [511:0] f_rec;
    wire [111:0] _409;
    wire [6:0] _410;
    wire [6:0] _411;
    wire _413;
    wire _414;
    wire _427;
    wire _449;
    wire _775;
    wire _865;
    wire _912;
    wire f_in_eval;
    wire _913;
    wire _922;
    wire f_fire0;
    wire _1353;
    wire _1354;
    wire _1457;
    wire [1:0] _7824;
    wire _7809;
    wire [1:0] _7811;
    wire _7807;
    wire [1:0] _7825;
    wire _7806;
    wire [1:0] _7828;
    wire _7564;
    wire _7563;
    wire _7565;
    wire _7566;
    wire _351;
    reg _2636;
    wire [1:0] _7830;
    wire [6:0] _7569;
    wire _7568;
    wire [6:0] _7570;
    wire [6:0] _7571;
    wire [6:0] _352;
    reg [6:0] _2629;
    wire [7:0] _2630;
    wire _2631;
    wire [6:0] _7574;
    wire _7573;
    wire [6:0] _7575;
    wire [6:0] _7576;
    wire [6:0] _353;
    reg [6:0] _2624;
    wire gnd;
    wire [7:0] _2625;
    wire _2626;
    wire _2632;
    wire [7:0] _7583;
    wire [7:0] _7584;
    wire [7:0] _354;
    reg [7:0] _7579;
    wire [7:0] _7591;
    wire [7:0] _7592;
    wire [7:0] _355;
    reg [7:0] _7587;
    wire [7:0] _7599;
    wire [7:0] _7600;
    wire [7:0] _356;
    reg [7:0] _7595;
    wire [7:0] _7607;
    wire [7:0] _7608;
    wire [7:0] _357;
    reg [7:0] _7603;
    wire [31:0] _7795;
    wire [31:0] _7793;
    wire [31:0] _7723;
    wire [30:0] _7721;
    wire [31:0] _7722;
    wire [31:0] _7724;
    wire [30:0] _7718;
    wire [31:0] _7719;
    wire [30:0] _7711;
    wire [31:0] _7712;
    wire [31:0] _7714;
    wire [30:0] _7708;
    wire [31:0] _7709;
    wire [30:0] _7701;
    wire [31:0] _7702;
    wire [31:0] _7704;
    wire [30:0] _7698;
    wire [31:0] _7699;
    wire [30:0] _7691;
    wire [31:0] _7692;
    wire [31:0] _7694;
    wire [30:0] _7688;
    wire [31:0] _7689;
    wire [30:0] _7681;
    wire [31:0] _7682;
    wire [31:0] _7684;
    wire [30:0] _7678;
    wire [31:0] _7679;
    wire [30:0] _7671;
    wire [31:0] _7672;
    wire [31:0] _7674;
    wire [30:0] _7668;
    wire [31:0] _7669;
    wire [30:0] _7661;
    wire [31:0] _7662;
    wire [31:0] _7664;
    wire [30:0] _7658;
    wire [31:0] _7659;
    wire [30:0] _7651;
    wire [31:0] _7652;
    wire [31:0] _7654;
    wire [30:0] _7648;
    wire [31:0] _7649;
    wire [7:0] _7642;
    wire [7:0] _7641;
    wire [7:0] _7640;
    wire [7:0] _7639;
    wire [7:0] _7638;
    wire [7:0] _7637;
    wire [7:0] _7636;
    wire [7:0] _7635;
    wire [7:0] _7634;
    wire [7:0] _7633;
    wire [7:0] _7632;
    wire [7:0] _7631;
    wire [7:0] _7630;
    wire [7:0] _7629;
    wire [7:0] _7628;
    wire [127:0] _359;
    wire [7:0] _7627;
    wire [13:0] _7624;
    wire [13:0] _7625;
    wire [3:0] _7626;
    reg [7:0] _7643;
    wire [31:0] _7644;
    wire _7621;
    wire _7622;
    wire [31:0] _7726;
    wire [31:0] _7619;
    wire [31:0] _7727;
    wire [31:0] _360;
    reg [31:0] _7617;
    wire [31:0] _7645;
    wire _7646;
    wire [31:0] _7655;
    wire _7656;
    wire [31:0] _7665;
    wire _7666;
    wire [31:0] _7675;
    wire _7676;
    wire [31:0] _7685;
    wire _7686;
    wire [31:0] _7695;
    wire _7696;
    wire [31:0] _7705;
    wire _7706;
    wire [31:0] _7715;
    wire _7716;
    wire [31:0] _7725;
    wire [31:0] _7794;
    wire f_sw_match;
    wire _7797;
    wire _7799;
    wire _2011;
    wire _2010;
    wire f_store_we;
    wire _7787;
    wire _7788;
    wire _7790;
    wire _7792;
    wire _7739;
    wire [7:0] _7734;
    wire [7:0] _7735;
    wire [7:0] _361;
    reg [7:0] _7730;
    wire _7737;
    wire _7740;
    wire [7:0] _7742;
    wire [7:0] _7743;
    wire [7:0] _362;
    reg [7:0] _1639;
    wire [13:0] _1641;
    wire [13:0] _7747;
    wire [13:0] _7745;
    wire [13:0] _7748;
    wire [13:0] _363;
    reg [13:0] f_sw_cnt;
    wire f_sw_last;
    wire _7783;
    wire [3:0] _7731;
    wire _7733;
    wire _7751;
    wire _7752;
    wire _364;
    reg _4151;
    wire f_spec_we;
    wire [3:0] _7580;
    wire _7582;
    wire _7755;
    wire [3:0] _7588;
    wire _7590;
    wire _7757;
    wire [3:0] _7596;
    wire _7598;
    wire _7759;
    wire [3:0] _7604;
    wire _7606;
    wire _7761;
    wire _3993;
    wire _3990;
    wire _3991;
    wire _3988;
    wire _3989;
    wire _3992;
    wire _3994;
    wire _7762;
    wire _365;
    reg _7777;
    wire [3:0] _2585;
    wire _2587;
    wire _7765;
    wire _1612;
    wire _1613;
    wire _7766;
    wire _366;
    reg _2009;
    wire _7774;
    wire _7778;
    wire _7779;
    wire _7780;
    wire _7785;
    wire _7613;
    wire _7769;
    wire _7768;
    wire _7770;
    wire _7771;
    wire _367;
    reg _7611;
    wire _7612;
    wire _7614;
    wire _7773;
    wire _7786;
    wire _368;
    reg f_sweeping;
    wire _7800;
    wire _369;
    reg f_image_valid;
    wire _7803;
    wire [3:0] _3905;
    wire _7802;
    wire _7804;
    wire _3901;
    wire _3902;
    wire _3898;
    wire _3899;
    wire _3896;
    wire _1509;
    wire _1504;
    wire _1510;
    wire _3897;
    wire _3900;
    wire _3903;
    wire _7805;
    wire _370;
    reg _2617;
    wire _2621;
    wire _2633;
    wire [1:0] _7832;
    wire [1:0] _371;
    reg [1:0] _393;
    wire _1577;
    wire _2881;
    wire _372;
    wire [7:0] _7899;
    wire [3:0] _7896;
    reg [7:0] _7910;
    wire _7895;
    wire [7:0] _7927;
    wire _7894;
    wire [7:0] _7950;
    wire _7892;
    wire [12:0] _7851;
    wire [15:0] _7853;
    wire [15:0] _7850;
    wire [2:0] _7845;
    wire _7847;
    wire _7844;
    wire _7848;
    wire [15:0] _7854;
    wire [7:0] _7840;
    wire [15:0] _7841;
    wire [7:0] _7837;
    wire [15:0] _7838;
    wire _7836;
    wire [15:0] _7839;
    wire _7834;
    wire [15:0] _7842;
    wire [15:0] _7855;
    wire [15:0] _7856;
    wire [15:0] _373;
    reg [15:0] _1597;
    wire _7891;
    wire _7893;
    wire [7:0] _7972;
    wire [2:0] _1511;
    reg [7:0] _7997;
    wire _375;
    reg _1523;
    reg _1526;
    wire [6:0] _7857;
    wire [6:0] _7858;
    wire [6:0] _376;
    reg [6:0] _1520;
    wire [7:0] _1527;
    wire _7864;
    wire [7:0] _7865;
    wire [7:0] _7866;
    wire [7:0] _7868;
    wire [7:0] _377;
    reg [7:0] _1507;
    wire _1508;
    wire [1:0] _7873;
    wire _7870;
    wire _7871;
    wire [1:0] _7874;
    wire _1497;
    wire _1498;
    wire [1:0] _7875;
    wire [1:0] _7877;
    wire [1:0] _378;
    reg [1:0] _1501;
    wire _1503;
    wire _7889;
    wire [7:0] _7998;
    wire [6:0] _7886;
    wire [7:0] _7888;
    wire [2:0] _7879;
    wire _1491;
    wire _1487;
    wire _1492;
    wire [2:0] _7880;
    wire [2:0] _7882;
    wire [2:0] _379;
    reg [2:0] _1495;
    wire _4134;
    wire [7:0] _7999;
    reg _1490;
    wire _381;
    reg _1483;
    reg _1486;
    wire _4127;
    wire _4128;
    wire _4129;
    wire [7:0] _8000;
    wire _7861;
    reg _7860;
    wire _7862;
    wire [7:0] _8004;
    wire [7:0] _382;
    reg [7:0] _7885;
    wire _8005;
    wire vdd;
    wire _384;
    wire _386;
    wire _388;
    reg _1477;
    reg _1479;
    wire _1480;
    wire _8006;
    assign _1567 = _61[11:0];
    assign _1564 = _1557 < _1554;
    assign _1565 = _1539 & _1564;
    assign _1566 = _1565 ? _1554 : _1557;
    assign _1568 = _1566 < _1567;
    assign _1569 = _1568 ? _1567 : _1566;
    assign _1570 = _1550 ? _1566 : _1569;
    assign _1556 = 12'b000000000000;
    assign _1346 = 12'b111111111111;
    assign _1343 = _1341[11:0];
    assign _1340 = 13'b0000000000000;
    assign _1337 = 10'b0000000000;
    assign _1338 = { _1337,
                     _1334 };
    assign _1339 = _1330 - _1338;
    assign _1333 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1313 <= f_adjage0;
        1:
            _1313 <= f_adjage1;
        2:
            _1313 <= f_adjage2;
        default:
            _1313 <= f_adjage3;
        endcase
    end
    assign _1 = _1313;
    always @(posedge _386) begin
        if (_384)
            _1334 <= _1333;
        else
            _1334 <= _1;
    end
    assign _1335 = { _1337,
                     _1334 };
    assign _1320 = 13'b1111111111111;
    assign _1319 = _1317[12:0];
    assign _1314 = 16'b0001111111111111;
    assign _1318 = _1314 < _1317;
    assign _1321 = _1318 ? _1320 : _1319;
    assign _2 = _1321;
    always @(posedge _386) begin
        if (_384)
            _1330 <= _1340;
        else
            _1330 <= _2;
    end
    assign _1336 = _1330 < _1335;
    assign _1341 = _1336 ? _1340 : _1339;
    assign _1327 = 13'b0111111111111;
    assign _1342 = _1327 < _1341;
    assign _1345 = _1342 ? _1346 : _1343;
    assign _1325 = 1'b0;
    assign _1322 = 16'b1111111111111111;
    assign _1323 = _1317 == _1322;
    assign _3 = _1323;
    always @(posedge _386) begin
        if (_384)
            _1326 <= _1325;
        else
            _1326 <= _3;
    end
    assign _1347 = _1326 ? _1346 : _1345;
    assign _4 = _1347;
    always @(posedge _386) begin
        if (_384)
            _1557 <= _1556;
        else
            _1557 <= _4;
    end
    assign _1350 = _1317[11:0];
    always @* begin
        case (f_winner)
        0:
            _1316 <= _450;
        1:
            _1316 <= _989;
        2:
            _1316 <= _1135;
        default:
            _1316 <= _1315;
        endcase
    end
    always @* begin
        case (_1316)
        0:
            _1317 <= f_clk0;
        1:
            _1317 <= _456;
        2:
            _1317 <= _459;
        default:
            _1317 <= _459;
        endcase
    end
    assign _1348 = 16'b0000111111111111;
    assign _1349 = _1348 < _1317;
    assign _1352 = _1349 ? _1346 : _1350;
    assign _5 = _1352;
    always @(posedge _386) begin
        if (_384)
            _1554 <= _1556;
        else
            _1554 <= _5;
    end
    assign _1558 = _1554 < _1557;
    assign _1559 = _1539 & _1558;
    assign _1560 = _1559 ? _1554 : _1557;
    assign _1551 = _61[23:12];
    assign _1561 = _1551 < _1560;
    assign _1562 = _1561 ? _1551 : _1560;
    assign _1549 = 8'b00000000;
    assign _1550 = _1534 == _1549;
    assign _1563 = _1550 ? _1560 : _1562;
    assign _1547 = 8'b11111111;
    assign _1546 = _1544[7:0];
    assign _1541 = 2'b10;
    assign _1540 = 2'b01;
    assign _1474 = _1470 == _1473;
    assign _1466 = _1462 & _1465;
    assign _1475 = _1466 & _1474;
    assign _6 = _1475;
    always @(posedge _386) begin
        if (_384)
            _1539 <= _1325;
        else
            _1539 <= _6;
    end
    assign _1542 = _1539 ? _1541 : _1540;
    assign _1536 = 7'b0000000;
    assign _1543 = { _1536,
                     _1542 };
    assign _1534 = _61[31:24];
    assign _1535 = { gnd,
                     _1534 };
    assign _1544 = _1535 + _1543;
    assign _1545 = _1544[8:8];
    assign _1548 = _1545 ? _1547 : _1546;
    assign _1571 = { _1548,
                     _1563,
                     _1570 };
    assign _1516 = 32'b00000000000000000000000000000000;
    assign _1528 = _1517[31:8];
    assign _1529 = { _1527,
                     _1528 };
    assign _1530 = _1514 ? _1529 : _1517;
    assign _7 = _1530;
    always @(posedge _386) begin
        if (_384)
            _1517 <= _1516;
        else
            _1517 <= _7;
    end
    assign _1572 = _1533 ? _1571 : _1517;
    assign _1588 = _1533 | f_host_cov_we;
    assign _1586 = ~ f_sweeping;
    assign _1581 = ~ _1465;
    assign _1579 = ~ _1533;
    assign _1578 = _1575 & _1577;
    assign _1580 = _1578 & _1579;
    assign _1582 = _1580 & _1581;
    assign f_host_cov_we = _1582 & _1586;
    assign _1590 = ~ f_host_cov_we;
    assign _1589 = ~ _1533;
    assign _1591 = _1589 & _1590;
    assign _1608 = 9'b000000000;
    assign _11 = _1473;
    always @(posedge _386) begin
        if (_384)
            _1609 <= _1608;
        else
            _1609 <= _11;
    end
    assign _1601 = _1597[10:2];
    assign _1602 = _1600 ? _1601 : _1594;
    assign _1603 = _1514 ? _1602 : _1594;
    assign _12 = _1603;
    always @(posedge _386) begin
        if (_384)
            _1594 <= _1608;
        else
            _1594 <= _12;
    end
    assign _1604 = _1597[10:2];
    assign _1605 = _1575 ? _1594 : _1604;
    assign _1606 = _1465 ? _1473 : _1605;
    assign _1610 = _1533 ? _1609 : _1606;
    assign _1615 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1617 = _1616[127:8];
    assign _1618 = { _1527,
                     _1617 };
    assign _1619 = _1613 ? _1618 : _1616;
    assign _14 = _1619;
    always @(posedge _386) begin
        if (_384)
            _1616 <= _1615;
        else
            _1616 <= _14;
    end
    assign _2496 = _359[7:0];
    assign _2494 = 4'b0000;
    assign _2493 = _2416[3:0];
    assign _2495 = _2493 == _2494;
    assign _2497 = _2495 ? _2421 : _2496;
    assign _2491 = _359[15:8];
    assign _2489 = 4'b0001;
    assign _2488 = _2416[3:0];
    assign _2490 = _2488 == _2489;
    assign _2492 = _2490 ? _2421 : _2491;
    assign _2486 = _359[23:16];
    assign _2484 = 4'b0010;
    assign _2483 = _2416[3:0];
    assign _2485 = _2483 == _2484;
    assign _2487 = _2485 ? _2421 : _2486;
    assign _2481 = _359[31:24];
    assign _2479 = 4'b0011;
    assign _2478 = _2416[3:0];
    assign _2480 = _2478 == _2479;
    assign _2482 = _2480 ? _2421 : _2481;
    assign _2476 = _359[39:32];
    assign _2474 = 4'b0100;
    assign _2473 = _2416[3:0];
    assign _2475 = _2473 == _2474;
    assign _2477 = _2475 ? _2421 : _2476;
    assign _2471 = _359[47:40];
    assign _2469 = 4'b0101;
    assign _2468 = _2416[3:0];
    assign _2470 = _2468 == _2469;
    assign _2472 = _2470 ? _2421 : _2471;
    assign _2466 = _359[55:48];
    assign _2464 = 4'b0110;
    assign _2463 = _2416[3:0];
    assign _2465 = _2463 == _2464;
    assign _2467 = _2465 ? _2421 : _2466;
    assign _2461 = _359[63:56];
    assign _2459 = 4'b0111;
    assign _2458 = _2416[3:0];
    assign _2460 = _2458 == _2459;
    assign _2462 = _2460 ? _2421 : _2461;
    assign _2456 = _359[71:64];
    assign _2454 = 4'b1000;
    assign _2453 = _2416[3:0];
    assign _2455 = _2453 == _2454;
    assign _2457 = _2455 ? _2421 : _2456;
    assign _2451 = _359[79:72];
    assign _2449 = 4'b1001;
    assign _2448 = _2416[3:0];
    assign _2450 = _2448 == _2449;
    assign _2452 = _2450 ? _2421 : _2451;
    assign _2446 = _359[87:80];
    assign _2444 = 4'b1010;
    assign _2443 = _2416[3:0];
    assign _2445 = _2443 == _2444;
    assign _2447 = _2445 ? _2421 : _2446;
    assign _2441 = _359[95:88];
    assign _2439 = 4'b1011;
    assign _2438 = _2416[3:0];
    assign _2440 = _2438 == _2439;
    assign _2442 = _2440 ? _2421 : _2441;
    assign _2436 = _359[103:96];
    assign _2434 = 4'b1100;
    assign _2433 = _2416[3:0];
    assign _2435 = _2433 == _2434;
    assign _2437 = _2435 ? _2421 : _2436;
    assign _2431 = _359[111:104];
    assign _2429 = 4'b1101;
    assign _2428 = _2416[3:0];
    assign _2430 = _2428 == _2429;
    assign _2432 = _2430 ? _2421 : _2431;
    assign _2426 = _359[119:112];
    assign _2424 = 4'b1110;
    assign _2423 = _2416[3:0];
    assign _2425 = _2423 == _2424;
    assign _2427 = _2425 ? _2421 : _2426;
    assign _1626 = _1622 ? _1527 : _1625;
    assign _15 = _1626;
    always @(posedge _386) begin
        if (_384)
            _1625 <= _1549;
        else
            _1625 <= _15;
    end
    assign _1653 = _1649 ? _1625 : _1652;
    assign _16 = _1653;
    always @(posedge _386) begin
        if (_384)
            _1652 <= _1549;
        else
            _1652 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2054 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2054;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wd1 <= _1549;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2406 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2406;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wd0 <= _1549;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_2018)
        0:
            _2421 <= f_pkt_wd0;
        1:
            _2421 <= f_pkt_wd1;
        2:
            _2421 <= _1652;
        default:
            _2421 <= _1652;
        endcase
    end
    assign _2420 = _359[127:120];
    assign _2418 = 4'b1111;
    assign _2417 = _2416[3:0];
    assign _2419 = _2417 == _2418;
    assign _2422 = _2419 ? _2421 : _2420;
    assign _2498 = { _2422,
                     _2427,
                     _2432,
                     _2437,
                     _2442,
                     _2447,
                     _2452,
                     _2457,
                     _2462,
                     _2467,
                     _2472,
                     _2477,
                     _2482,
                     _2487,
                     _2492,
                     _2497 };
    assign _2499 = f_store_we ? _1616 : _2498;
    assign _2500 = f_store_we | f_rmw_go;
    assign _2554 = f_pkt_g0 | f_pkt_g1;
    assign _2565 = _2554 | f_pkt_gh;
    assign _2501 = f_fetch_rd | f_sweeping;
    assign _2566 = _2501 | _2565;
    assign _2581 = _2566 | _2580;
    assign _2609 = f_pf_n[1:0];
    assign _2608 = f_beat_r[1:0];
    assign _2610 = _1996 ? _2609 : _2608;
    assign f_beat = { gnd,
                      _2610 };
    assign _2612 = f_beat[1:0];
    assign _2613 = { _1469,
                     _2612 };
    assign _2606 = f_sw_cnt[12:4];
    assign _2588 = _1597[12:4];
    assign _2589 = _2587 ? _2588 : _2584;
    assign _2590 = _1613 ? _2589 : _2584;
    assign _24 = _2590;
    always @(posedge _386) begin
        if (_384)
            _2584 <= _1608;
        else
            _2584 <= _24;
    end
    assign _2599 = f_pf_n[1:0];
    assign _2600 = { f_pf_loc,
                     _2599 };
    assign _2598 = _2597[12:4];
    assign _2601 = _2580 ? _2600 : _2598;
    assign _2602 = f_store_we ? _2584 : _2601;
    assign _2607 = f_sweeping ? _2606 : _2602;
    assign _2614 = f_fetch_rd ? _2613 : _2607;
    assign _2829 = _2738 & _2828;
    assign _2830 = ~ _2829;
    assign _2676 = _2664[23:16];
    assign _2675 = _532[23:16];
    assign _2677 = _1996 ? _2676 : _2675;
    assign _2673 = _950[86:79];
    assign _2672 = _940[86:79];
    assign _2671 = _930[86:79];
    assign _2670 = _409[86:79];
    always @* begin
        case (f_winner)
        0:
            _2674 <= _2670;
        1:
            _2674 <= _2671;
        2:
            _2674 <= _2672;
        default:
            _2674 <= _2673;
        endcase
    end
    assign _2678 = f_entry_now ? _2677 : _2674;
    assign _2679 = _2678 & f_a_mask;
    assign _2668 = ~ f_a_mask;
    assign _2669 = f_poe & _2668;
    assign _2680 = _2669 | _2679;
    assign _2730 = _2680 | _2729;
    assign _2731 = _2654 ? _2730 : f_poe;
    assign _2733 = _2636 ? _1549 : _2731;
    assign _2735 = _2633 ? _1549 : _2733;
    assign _26 = _2735;
    always @(posedge _386) begin
        if (_384)
            f_poe <= _1549;
        else
            f_poe <= _26;
    end
    assign _2831 = f_poe & _2830;
    assign _2867 = ~ _2738;
    assign _2826 = f_lane1_out & _2820;
    assign _2825 = ~ f_lane1_out;
    assign _2823 = ~ f_lane0_out;
    assign _2824 = _2823 & _2820;
    assign _2822 = f_lane0_out & _2820;
    assign _2821 = ~ f_lane0_out;
    assign _2820 = f_pout[0:0];
    assign _2819 = _2748[2:0];
    always @* begin
        case (_2819)
        0:
            _2827 <= _2820;
        1:
            _2827 <= f_lane0_out;
        2:
            _2827 <= _2821;
        3:
            _2827 <= _2822;
        4:
            _2827 <= _2824;
        5:
            _2827 <= f_lane1_out;
        6:
            _2827 <= _2825;
        default:
            _2827 <= _2826;
        endcase
    end
    assign _2817 = f_lane1_out & _2811;
    assign _2816 = ~ f_lane1_out;
    assign _2814 = ~ f_lane0_out;
    assign _2815 = _2814 & _2811;
    assign _2813 = f_lane0_out & _2811;
    assign _2812 = ~ f_lane0_out;
    assign _2811 = f_pout[1:1];
    assign _2810 = _2748[5:3];
    always @* begin
        case (_2810)
        0:
            _2818 <= _2811;
        1:
            _2818 <= f_lane0_out;
        2:
            _2818 <= _2812;
        3:
            _2818 <= _2813;
        4:
            _2818 <= _2815;
        5:
            _2818 <= f_lane1_out;
        6:
            _2818 <= _2816;
        default:
            _2818 <= _2817;
        endcase
    end
    assign _2808 = f_lane1_out & _2802;
    assign _2807 = ~ f_lane1_out;
    assign _2805 = ~ f_lane0_out;
    assign _2806 = _2805 & _2802;
    assign _2804 = f_lane0_out & _2802;
    assign _2803 = ~ f_lane0_out;
    assign _2802 = f_pout[2:2];
    assign _2801 = _2748[8:6];
    always @* begin
        case (_2801)
        0:
            _2809 <= _2802;
        1:
            _2809 <= f_lane0_out;
        2:
            _2809 <= _2803;
        3:
            _2809 <= _2804;
        4:
            _2809 <= _2806;
        5:
            _2809 <= f_lane1_out;
        6:
            _2809 <= _2807;
        default:
            _2809 <= _2808;
        endcase
    end
    assign _2799 = f_lane1_out & _2793;
    assign _2798 = ~ f_lane1_out;
    assign _2796 = ~ f_lane0_out;
    assign _2797 = _2796 & _2793;
    assign _2795 = f_lane0_out & _2793;
    assign _2794 = ~ f_lane0_out;
    assign _2793 = f_pout[3:3];
    assign _2792 = _2748[11:9];
    always @* begin
        case (_2792)
        0:
            _2800 <= _2793;
        1:
            _2800 <= f_lane0_out;
        2:
            _2800 <= _2794;
        3:
            _2800 <= _2795;
        4:
            _2800 <= _2797;
        5:
            _2800 <= f_lane1_out;
        6:
            _2800 <= _2798;
        default:
            _2800 <= _2799;
        endcase
    end
    assign _2790 = f_lane1_out & _2784;
    assign _2789 = ~ f_lane1_out;
    assign _2787 = ~ f_lane0_out;
    assign _2788 = _2787 & _2784;
    assign _2786 = f_lane0_out & _2784;
    assign _2785 = ~ f_lane0_out;
    assign _2784 = f_pout[4:4];
    assign _2783 = _2748[14:12];
    always @* begin
        case (_2783)
        0:
            _2791 <= _2784;
        1:
            _2791 <= f_lane0_out;
        2:
            _2791 <= _2785;
        3:
            _2791 <= _2786;
        4:
            _2791 <= _2788;
        5:
            _2791 <= f_lane1_out;
        6:
            _2791 <= _2789;
        default:
            _2791 <= _2790;
        endcase
    end
    assign _2781 = f_lane1_out & _2775;
    assign _2780 = ~ f_lane1_out;
    assign _2778 = ~ f_lane0_out;
    assign _2779 = _2778 & _2775;
    assign _2777 = f_lane0_out & _2775;
    assign _2776 = ~ f_lane0_out;
    assign _2775 = f_pout[5:5];
    assign _2774 = _2748[17:15];
    always @* begin
        case (_2774)
        0:
            _2782 <= _2775;
        1:
            _2782 <= f_lane0_out;
        2:
            _2782 <= _2776;
        3:
            _2782 <= _2777;
        4:
            _2782 <= _2779;
        5:
            _2782 <= f_lane1_out;
        6:
            _2782 <= _2780;
        default:
            _2782 <= _2781;
        endcase
    end
    assign _2772 = f_lane1_out & _2766;
    assign _2771 = ~ f_lane1_out;
    assign _2769 = ~ f_lane0_out;
    assign _2770 = _2769 & _2766;
    assign _2768 = f_lane0_out & _2766;
    assign _2767 = ~ f_lane0_out;
    assign _2766 = f_pout[6:6];
    assign _2765 = _2748[20:18];
    always @* begin
        case (_2765)
        0:
            _2773 <= _2766;
        1:
            _2773 <= f_lane0_out;
        2:
            _2773 <= _2767;
        3:
            _2773 <= _2768;
        4:
            _2773 <= _2770;
        5:
            _2773 <= f_lane1_out;
        6:
            _2773 <= _2771;
        default:
            _2773 <= _2772;
        endcase
    end
    assign _2763 = f_lane1_out & _2753;
    assign _2762 = ~ f_lane1_out;
    assign _2758 = ~ f_lane0_out;
    assign _2759 = _2758 & _2753;
    assign _2757 = f_lane0_out & _2753;
    assign _2756 = ~ f_lane0_out;
    assign _2858 = _2857[3:0];
    assign _2860 = { _2858,
                     _2494 };
    assign _2855 = 2'b00;
    assign _2854 = _2853[5:0];
    assign _2856 = { _2854,
                     _2855 };
    assign _2850 = f_tx_sr[6:0];
    assign _2852 = { _2850,
                     _1325 };
    assign _2849 = f_w_tx_pin[0:0];
    assign _2853 = _2849 ? _2852 : f_tx_sr;
    assign _2848 = f_w_tx_pin[1:1];
    assign _2857 = _2848 ? _2856 : _2853;
    assign _2847 = f_w_tx_pin[2:2];
    assign _2861 = _2847 ? _2860 : _2857;
    assign _2862 = _2861 & _2729;
    assign _2725 = _2724[3:0];
    assign _2727 = { _2725,
                     _2494 };
    assign _2721 = _2720[5:0];
    assign _2723 = { _2721,
                     _2855 };
    assign _2717 = _2716[6:0];
    assign _2719 = { _2717,
                     _1325 };
    assign _2714 = 8'b00001111;
    assign _2713 = 8'b00000011;
    assign _2712 = 8'b00000001;
    always @* begin
        case (_2711)
        0:
            _2716 <= _2712;
        1:
            _2716 <= _2713;
        2:
            _2716 <= _2714;
        default:
            _2716 <= _1547;
        endcase
    end
    assign _2696 = f_w_tx_pin[0:0];
    assign _2720 = _2696 ? _2719 : _2716;
    assign _2695 = f_w_tx_pin[1:1];
    assign _2724 = _2695 ? _2723 : _2720;
    assign _2694 = f_w_tx_pin[2:2];
    assign _2728 = _2694 ? _2727 : _2724;
    assign _2681 = ~ f_entry_now;
    assign f_a_tx_en = _2681 & _2686;
    assign _2729 = f_a_tx_en ? _2728 : _1549;
    assign _2845 = ~ _2729;
    assign _2840 = _2664[15:8];
    assign _2839 = _532[15:8];
    assign _2841 = _1996 ? _2840 : _2839;
    assign _2837 = _950[78:71];
    assign _2836 = _940[78:71];
    assign _2835 = _930[78:71];
    assign _2834 = _409[78:71];
    always @* begin
        case (f_winner)
        0:
            _2838 <= _2834;
        1:
            _2838 <= _2835;
        2:
            _2838 <= _2836;
        default:
            _2838 <= _2837;
        endcase
    end
    assign _2842 = f_entry_now ? _2841 : _2838;
    assign _2843 = _2842 & f_a_mask;
    assign _2665 = _2664[7:0];
    assign _2663 = _532[7:0];
    assign _2666 = _1996 ? _2665 : _2663;
    assign _2661 = _950[70:63];
    assign _2660 = _940[70:63];
    assign _2659 = _930[70:63];
    assign _2658 = _409[70:63];
    always @* begin
        case (f_winner)
        0:
            _2662 <= _2658;
        1:
            _2662 <= _2659;
        2:
            _2662 <= _2660;
        default:
            _2662 <= _2661;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2666 : _2662;
    assign _2832 = ~ f_a_mask;
    assign _2833 = f_pout & _2832;
    assign _2844 = _2833 | _2843;
    assign _2846 = _2844 & _2845;
    assign _2863 = _2846 | _2862;
    assign _2652 = _868 == _2855;
    assign f_drive = _2652 | _870;
    assign _2654 = f_act_en & f_drive;
    assign _2864 = _2654 ? _2863 : f_pout;
    assign _2866 = _2633 ? _1549 : _2864;
    assign _28 = _2866;
    always @(posedge _386) begin
        if (_384)
            f_pout <= _1549;
        else
            f_pout <= _28;
    end
    assign _2753 = f_pout[7:7];
    assign _2748 = { _2741,
                     _2744,
                     _2747 };
    assign _2749 = _2748[23:21];
    always @* begin
        case (_2749)
        0:
            _2764 <= _2753;
        1:
            _2764 <= f_lane0_out;
        2:
            _2764 <= _2756;
        3:
            _2764 <= _2757;
        4:
            _2764 <= _2759;
        5:
            _2764 <= f_lane1_out;
        6:
            _2764 <= _2762;
        default:
            _2764 <= _2763;
        endcase
    end
    assign _2828 = { _2764,
                     _2773,
                     _2782,
                     _2791,
                     _2800,
                     _2809,
                     _2818,
                     _2827 };
    assign _2868 = _2828 & _2867;
    always @(posedge _386) begin
        if (_384)
            _2912 <= _2855;
        else
            _2912 <= _2909;
    end
    assign _2919 = { _2912,
                     _2915,
                     _2918 };
    always @(posedge _386) begin
        if (_384)
            _2878 <= _1325;
        else
            _2878 <= _1457;
    end
    assign _2885 = { _2878,
                     _2880,
                     _2881,
                     _2884 };
    always @(posedge _386) begin
        if (_384)
            _2874 <= _2855;
        else
            _2874 <= f_winner;
    end
    assign _2871 = _1469[5:4];
    assign _2875 = { _2871,
                     _2874 };
    assign _2870 = _1469[3:0];
    assign _2869 = _1460[5:4];
    always @* begin
        case (_2869)
        0:
            _2920 <= _2870;
        1:
            _2920 <= _2875;
        2:
            _2920 <= _2885;
        default:
            _2920 <= _2919;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2925 <= _1325;
        else
            _2925 <= f_viol_now;
    end
    assign _8002 = ~ _111;
    assign _8001 = ~ _112;
    assign _8003 = { _372,
                     _122,
                     _120,
                     _113,
                     _8001,
                     _8002,
                     _110,
                     _109 };
    assign _2981 = _2957 ? _2980 : _2960;
    assign _34 = _2981;
    always @(posedge _386) begin
        if (_384)
            _2960 <= _1549;
        else
            _2960 <= _34;
    end
    assign _35 = _2960;
    assign _7996 = _5951 ? _1549 : _35;
    assign _3196 = 5'b11111;
    assign _3197 = _36 == _3196;
    assign _3198 = _2985 & _3197;
    always @(posedge _386) begin
        if (_384)
            _3199 <= _1549;
        else
            if (_3198)
                _3199 <= _256;
    end
    assign _3190 = 5'b11110;
    assign _3191 = _36 == _3190;
    assign _3192 = _2985 & _3191;
    always @(posedge _386) begin
        if (_384)
            _3193 <= _1549;
        else
            if (_3192)
                _3193 <= _256;
    end
    assign _3184 = 5'b11101;
    assign _3185 = _36 == _3184;
    assign _3186 = _2985 & _3185;
    always @(posedge _386) begin
        if (_384)
            _3187 <= _1549;
        else
            if (_3186)
                _3187 <= _256;
    end
    assign _3178 = 5'b11100;
    assign _3179 = _36 == _3178;
    assign _3180 = _2985 & _3179;
    always @(posedge _386) begin
        if (_384)
            _3181 <= _1549;
        else
            if (_3180)
                _3181 <= _256;
    end
    assign _3172 = 5'b11011;
    assign _3173 = _36 == _3172;
    assign _3174 = _2985 & _3173;
    always @(posedge _386) begin
        if (_384)
            _3175 <= _1549;
        else
            if (_3174)
                _3175 <= _256;
    end
    assign _3166 = 5'b11010;
    assign _3167 = _36 == _3166;
    assign _3168 = _2985 & _3167;
    always @(posedge _386) begin
        if (_384)
            _3169 <= _1549;
        else
            if (_3168)
                _3169 <= _256;
    end
    assign _3160 = 5'b11001;
    assign _3161 = _36 == _3160;
    assign _3162 = _2985 & _3161;
    always @(posedge _386) begin
        if (_384)
            _3163 <= _1549;
        else
            if (_3162)
                _3163 <= _256;
    end
    assign _3154 = 5'b11000;
    assign _3155 = _36 == _3154;
    assign _3156 = _2985 & _3155;
    always @(posedge _386) begin
        if (_384)
            _3157 <= _1549;
        else
            if (_3156)
                _3157 <= _256;
    end
    assign _3148 = 5'b10111;
    assign _3149 = _36 == _3148;
    assign _3150 = _2985 & _3149;
    always @(posedge _386) begin
        if (_384)
            _3151 <= _1549;
        else
            if (_3150)
                _3151 <= _256;
    end
    assign _3142 = 5'b10110;
    assign _3143 = _36 == _3142;
    assign _3144 = _2985 & _3143;
    always @(posedge _386) begin
        if (_384)
            _3145 <= _1549;
        else
            if (_3144)
                _3145 <= _256;
    end
    assign _3136 = 5'b10101;
    assign _3137 = _36 == _3136;
    assign _3138 = _2985 & _3137;
    always @(posedge _386) begin
        if (_384)
            _3139 <= _1549;
        else
            if (_3138)
                _3139 <= _256;
    end
    assign _3130 = 5'b10100;
    assign _3131 = _36 == _3130;
    assign _3132 = _2985 & _3131;
    always @(posedge _386) begin
        if (_384)
            _3133 <= _1549;
        else
            if (_3132)
                _3133 <= _256;
    end
    assign _3124 = 5'b10011;
    assign _3125 = _36 == _3124;
    assign _3126 = _2985 & _3125;
    always @(posedge _386) begin
        if (_384)
            _3127 <= _1549;
        else
            if (_3126)
                _3127 <= _256;
    end
    assign _3118 = 5'b10010;
    assign _3119 = _36 == _3118;
    assign _3120 = _2985 & _3119;
    always @(posedge _386) begin
        if (_384)
            _3121 <= _1549;
        else
            if (_3120)
                _3121 <= _256;
    end
    assign _3112 = 5'b10001;
    assign _3113 = _36 == _3112;
    assign _3114 = _2985 & _3113;
    always @(posedge _386) begin
        if (_384)
            _3115 <= _1549;
        else
            if (_3114)
                _3115 <= _256;
    end
    assign _3106 = 5'b10000;
    assign _3107 = _36 == _3106;
    assign _3108 = _2985 & _3107;
    always @(posedge _386) begin
        if (_384)
            _3109 <= _1549;
        else
            if (_3108)
                _3109 <= _256;
    end
    assign _3100 = 5'b01111;
    assign _3101 = _36 == _3100;
    assign _3102 = _2985 & _3101;
    always @(posedge _386) begin
        if (_384)
            _3103 <= _1549;
        else
            if (_3102)
                _3103 <= _256;
    end
    assign _3094 = 5'b01110;
    assign _3095 = _36 == _3094;
    assign _3096 = _2985 & _3095;
    always @(posedge _386) begin
        if (_384)
            _3097 <= _1549;
        else
            if (_3096)
                _3097 <= _256;
    end
    assign _3088 = 5'b01101;
    assign _3089 = _36 == _3088;
    assign _3090 = _2985 & _3089;
    always @(posedge _386) begin
        if (_384)
            _3091 <= _1549;
        else
            if (_3090)
                _3091 <= _256;
    end
    assign _3082 = 5'b01100;
    assign _3083 = _36 == _3082;
    assign _3084 = _2985 & _3083;
    always @(posedge _386) begin
        if (_384)
            _3085 <= _1549;
        else
            if (_3084)
                _3085 <= _256;
    end
    assign _3076 = 5'b01011;
    assign _3077 = _36 == _3076;
    assign _3078 = _2985 & _3077;
    always @(posedge _386) begin
        if (_384)
            _3079 <= _1549;
        else
            if (_3078)
                _3079 <= _256;
    end
    assign _3070 = 5'b01010;
    assign _3071 = _36 == _3070;
    assign _3072 = _2985 & _3071;
    always @(posedge _386) begin
        if (_384)
            _3073 <= _1549;
        else
            if (_3072)
                _3073 <= _256;
    end
    assign _3064 = 5'b01001;
    assign _3065 = _36 == _3064;
    assign _3066 = _2985 & _3065;
    always @(posedge _386) begin
        if (_384)
            _3067 <= _1549;
        else
            if (_3066)
                _3067 <= _256;
    end
    assign _3058 = 5'b01000;
    assign _3059 = _36 == _3058;
    assign _3060 = _2985 & _3059;
    always @(posedge _386) begin
        if (_384)
            _3061 <= _1549;
        else
            if (_3060)
                _3061 <= _256;
    end
    assign _3052 = 5'b00111;
    assign _3053 = _36 == _3052;
    assign _3054 = _2985 & _3053;
    always @(posedge _386) begin
        if (_384)
            _3055 <= _1549;
        else
            if (_3054)
                _3055 <= _256;
    end
    assign _3046 = 5'b00110;
    assign _3047 = _36 == _3046;
    assign _3048 = _2985 & _3047;
    always @(posedge _386) begin
        if (_384)
            _3049 <= _1549;
        else
            if (_3048)
                _3049 <= _256;
    end
    assign _3040 = 5'b00101;
    assign _3041 = _36 == _3040;
    assign _3042 = _2985 & _3041;
    always @(posedge _386) begin
        if (_384)
            _3043 <= _1549;
        else
            if (_3042)
                _3043 <= _256;
    end
    assign _3034 = 5'b00100;
    assign _3035 = _36 == _3034;
    assign _3036 = _2985 & _3035;
    always @(posedge _386) begin
        if (_384)
            _3037 <= _1549;
        else
            if (_3036)
                _3037 <= _256;
    end
    assign _3028 = 5'b00011;
    assign _3029 = _36 == _3028;
    assign _3030 = _2985 & _3029;
    always @(posedge _386) begin
        if (_384)
            _3031 <= _1549;
        else
            if (_3030)
                _3031 <= _256;
    end
    assign _3022 = 5'b00010;
    assign _3023 = _36 == _3022;
    assign _3024 = _2985 & _3023;
    always @(posedge _386) begin
        if (_384)
            _3025 <= _1549;
        else
            if (_3024)
                _3025 <= _256;
    end
    assign _3016 = 5'b00001;
    assign _3017 = _36 == _3016;
    assign _3018 = _2985 & _3017;
    always @(posedge _386) begin
        if (_384)
            _3019 <= _1549;
        else
            if (_3018)
                _3019 <= _256;
    end
    assign _3010 = 5'b00000;
    assign _2992 = f_rx_rc[4:0];
    assign _2993 = _2991 + _2992;
    assign _2987 = _36 + _3016;
    assign _2988 = _2985 ? _2987 : _36;
    assign _2994 = _253 ? _2993 : _2988;
    always @(posedge _386) begin
        if (_384)
            _2997 <= _3010;
        else
            _2997 <= _2994;
    end
    assign _36 = _2997;
    assign _3011 = _36 == _3010;
    assign _3012 = _2985 & _3011;
    always @(posedge _386) begin
        if (_384)
            _3013 <= _1549;
        else
            if (_3012)
                _3013 <= _256;
    end
    assign _3006 = _2991 + _3016;
    assign _3007 = _3004 ? _3006 : _2991;
    assign _37 = _3007;
    always @(posedge _386) begin
        if (_384)
            _2991 <= _3010;
        else
            _2991 <= _37;
    end
    always @* begin
        case (_2991)
        0:
            _3200 <= _3013;
        1:
            _3200 <= _3019;
        2:
            _3200 <= _3025;
        3:
            _3200 <= _3031;
        4:
            _3200 <= _3037;
        5:
            _3200 <= _3043;
        6:
            _3200 <= _3049;
        7:
            _3200 <= _3055;
        8:
            _3200 <= _3061;
        9:
            _3200 <= _3067;
        10:
            _3200 <= _3073;
        11:
            _3200 <= _3079;
        12:
            _3200 <= _3085;
        13:
            _3200 <= _3091;
        14:
            _3200 <= _3097;
        15:
            _3200 <= _3103;
        16:
            _3200 <= _3109;
        17:
            _3200 <= _3115;
        18:
            _3200 <= _3121;
        19:
            _3200 <= _3127;
        20:
            _3200 <= _3133;
        21:
            _3200 <= _3139;
        22:
            _3200 <= _3145;
        23:
            _3200 <= _3151;
        24:
            _3200 <= _3157;
        25:
            _3200 <= _3163;
        26:
            _3200 <= _3169;
        27:
            _3200 <= _3175;
        28:
            _3200 <= _3181;
        29:
            _3200 <= _3187;
        30:
            _3200 <= _3193;
        default:
            _3200 <= _3199;
        endcase
    end
    assign _38 = _3200;
    assign _7993 = _112 ? _1549 : _38;
    assign _7987 = _59[55:48];
    assign _7986 = _59[47:40];
    assign _7985 = _59[39:32];
    assign _7984 = _59[31:24];
    assign _7983 = _59[23:16];
    assign _7982 = _59[15:8];
    assign _3742 = 3'b111;
    assign _3743 = _3207 == _3742;
    assign _3744 = _3204 & _3743;
    assign _3741 = 56'b00000000000000000000000000000000000000000000000000000000;
    always @(posedge _386) begin
        if (_384)
            _3745 <= _3741;
        else
            if (_3744)
                _3745 <= _57;
    end
    assign _3736 = 3'b110;
    assign _3737 = _3207 == _3736;
    assign _3738 = _3204 & _3737;
    always @(posedge _386) begin
        if (_384)
            _3739 <= _3741;
        else
            if (_3738)
                _3739 <= _57;
    end
    assign _3730 = 3'b101;
    assign _3731 = _3207 == _3730;
    assign _3732 = _3204 & _3731;
    always @(posedge _386) begin
        if (_384)
            _3733 <= _3741;
        else
            if (_3732)
                _3733 <= _57;
    end
    assign _3724 = 3'b100;
    assign _3725 = _3207 == _3724;
    assign _3726 = _3204 & _3725;
    always @(posedge _386) begin
        if (_384)
            _3727 <= _3741;
        else
            if (_3726)
                _3727 <= _57;
    end
    assign _3718 = 3'b011;
    assign _3719 = _3207 == _3718;
    assign _3720 = _3204 & _3719;
    always @(posedge _386) begin
        if (_384)
            _3721 <= _3741;
        else
            if (_3720)
                _3721 <= _57;
    end
    assign _3712 = 3'b010;
    assign _3713 = _3207 == _3712;
    assign _3714 = _3204 & _3713;
    always @(posedge _386) begin
        if (_384)
            _3715 <= _3741;
        else
            if (_3714)
                _3715 <= _57;
    end
    assign _3706 = 3'b001;
    assign _3707 = _3207 == _3706;
    assign _3708 = _3204 & _3707;
    always @(posedge _386) begin
        if (_384)
            _3709 <= _3741;
        else
            if (_3708)
                _3709 <= _57;
    end
    assign _3209 = _3207 + _3706;
    assign _3210 = _3204 ? _3209 : _3207;
    assign _39 = _3210;
    always @(posedge _386) begin
        if (_384)
            _3207 <= _1333;
        else
            _3207 <= _39;
    end
    assign _3701 = _3207 == _1333;
    assign _3702 = _3204 & _3701;
    assign _2907 = { _2899,
                     f_unexp_now };
    assign _2909 = f_amb_now ? _2855 : _2907;
    assign _3682 = _1469[5:0];
    assign _3680 = _3571 - _3676;
    assign _3218 = 29'b11111111111111111111111111111;
    assign _3217 = 29'b00000000000000000000000000000;
    assign _3220 = 29'b00000000000000000000000000001;
    assign _3221 = ts_hi_m1 + _3220;
    assign _3214 = ts_reg[2:0];
    assign _3216 = _3214 == _3742;
    assign _3222 = _3216 ? _3221 : ts_hi_m1;
    assign _40 = _3222;
    always @(posedge _386) begin
        if (_384)
            ts_hi_m1 <= _3218;
        else
            ts_hi_m1 <= _40;
    end
    assign _3678 = ts_reg[31:3];
    assign _3240 = _3227 + _3706;
    assign _3236 = _3227 == _3742;
    assign _3237 = ~ _3236;
    assign _3234 = _916[0:0];
    assign _3238 = _3234 & _3237;
    assign _3241 = _3238 ? _3240 : _3227;
    assign _3231 = _916[0:0];
    assign _3232 = ~ _3231;
    assign _3229 = f_changed[0:0];
    assign _3228 = f_chg_now[0:0];
    assign _3230 = _3228 & _3229;
    assign _3233 = _3230 & _3232;
    assign _3243 = _3233 ? _3706 : _3241;
    assign _3224 = _393 == _1540;
    assign _3244 = _3224 ? _3243 : _3227;
    assign _41 = _3244;
    always @(posedge _386) begin
        if (_384)
            _3227 <= _1333;
        else
            _3227 <= _41;
    end
    assign _3669 = _916[0:0];
    assign _3671 = _3669 ? _3227 : _1333;
    assign _3261 = _3248 + _3706;
    assign _3257 = _3248 == _3742;
    assign _3258 = ~ _3257;
    assign _3255 = _916[1:1];
    assign _3259 = _3255 & _3258;
    assign _3262 = _3259 ? _3261 : _3248;
    assign _3252 = _916[1:1];
    assign _3253 = ~ _3252;
    assign _3250 = f_changed[1:1];
    assign _3249 = f_chg_now[1:1];
    assign _3251 = _3249 & _3250;
    assign _3254 = _3251 & _3253;
    assign _3264 = _3254 ? _3706 : _3262;
    assign _3245 = _393 == _1540;
    assign _3265 = _3245 ? _3264 : _3248;
    assign _42 = _3265;
    always @(posedge _386) begin
        if (_384)
            _3248 <= _1333;
        else
            _3248 <= _42;
    end
    assign _3666 = _916[1:1];
    assign _3668 = _3666 ? _3248 : _1333;
    assign _3672 = _3628 ? _3671 : _3668;
    assign _3282 = _3269 + _3706;
    assign _3278 = _3269 == _3742;
    assign _3279 = ~ _3278;
    assign _3276 = _916[2:2];
    assign _3280 = _3276 & _3279;
    assign _3283 = _3280 ? _3282 : _3269;
    assign _3273 = _916[2:2];
    assign _3274 = ~ _3273;
    assign _3271 = f_changed[2:2];
    assign _3270 = f_chg_now[2:2];
    assign _3272 = _3270 & _3271;
    assign _3275 = _3272 & _3274;
    assign _3285 = _3275 ? _3706 : _3283;
    assign _3266 = _393 == _1540;
    assign _3286 = _3266 ? _3285 : _3269;
    assign _43 = _3286;
    always @(posedge _386) begin
        if (_384)
            _3269 <= _1333;
        else
            _3269 <= _43;
    end
    assign _3662 = _916[2:2];
    assign _3664 = _3662 ? _3269 : _1333;
    assign _3303 = _3290 + _3706;
    assign _3299 = _3290 == _3742;
    assign _3300 = ~ _3299;
    assign _3297 = _916[3:3];
    assign _3301 = _3297 & _3300;
    assign _3304 = _3301 ? _3303 : _3290;
    assign _3294 = _916[3:3];
    assign _3295 = ~ _3294;
    assign _3292 = f_changed[3:3];
    assign _3291 = f_chg_now[3:3];
    assign _3293 = _3291 & _3292;
    assign _3296 = _3293 & _3295;
    assign _3306 = _3296 ? _3706 : _3304;
    assign _3287 = _393 == _1540;
    assign _3307 = _3287 ? _3306 : _3290;
    assign _44 = _3307;
    always @(posedge _386) begin
        if (_384)
            _3290 <= _1333;
        else
            _3290 <= _44;
    end
    assign _3659 = _916[3:3];
    assign _3661 = _3659 ? _3290 : _1333;
    assign _3665 = _3631 ? _3664 : _3661;
    assign _3673 = _3630 ? _3672 : _3665;
    assign _3324 = _3311 + _3706;
    assign _3320 = _3311 == _3742;
    assign _3321 = ~ _3320;
    assign _3318 = _916[4:4];
    assign _3322 = _3318 & _3321;
    assign _3325 = _3322 ? _3324 : _3311;
    assign _3315 = _916[4:4];
    assign _3316 = ~ _3315;
    assign _3313 = f_changed[4:4];
    assign _3312 = f_chg_now[4:4];
    assign _3314 = _3312 & _3313;
    assign _3317 = _3314 & _3316;
    assign _3327 = _3317 ? _3706 : _3325;
    assign _3308 = _393 == _1540;
    assign _3328 = _3308 ? _3327 : _3311;
    assign _45 = _3328;
    always @(posedge _386) begin
        if (_384)
            _3311 <= _1333;
        else
            _3311 <= _45;
    end
    assign _3654 = _916[4:4];
    assign _3656 = _3654 ? _3311 : _1333;
    assign _3345 = _3332 + _3706;
    assign _3341 = _3332 == _3742;
    assign _3342 = ~ _3341;
    assign _3339 = _916[5:5];
    assign _3343 = _3339 & _3342;
    assign _3346 = _3343 ? _3345 : _3332;
    assign _3336 = _916[5:5];
    assign _3337 = ~ _3336;
    assign _3334 = f_changed[5:5];
    assign _3333 = f_chg_now[5:5];
    assign _3335 = _3333 & _3334;
    assign _3338 = _3335 & _3337;
    assign _3348 = _3338 ? _3706 : _3346;
    assign _3329 = _393 == _1540;
    assign _3349 = _3329 ? _3348 : _3332;
    assign _46 = _3349;
    always @(posedge _386) begin
        if (_384)
            _3332 <= _1333;
        else
            _3332 <= _46;
    end
    assign _3651 = _916[5:5];
    assign _3653 = _3651 ? _3332 : _1333;
    assign _3657 = _3635 ? _3656 : _3653;
    assign _3366 = _3353 + _3706;
    assign _3362 = _3353 == _3742;
    assign _3363 = ~ _3362;
    assign _3360 = _916[6:6];
    assign _3364 = _3360 & _3363;
    assign _3367 = _3364 ? _3366 : _3353;
    assign _3357 = _916[6:6];
    assign _3358 = ~ _3357;
    assign _3355 = f_changed[6:6];
    assign _3354 = f_chg_now[6:6];
    assign _3356 = _3354 & _3355;
    assign _3359 = _3356 & _3358;
    assign _3369 = _3359 ? _3706 : _3367;
    assign _3350 = _393 == _1540;
    assign _3370 = _3350 ? _3369 : _3353;
    assign _47 = _3370;
    always @(posedge _386) begin
        if (_384)
            _3353 <= _1333;
        else
            _3353 <= _47;
    end
    assign _3647 = _916[6:6];
    assign _3649 = _3647 ? _3353 : _1333;
    assign _3387 = _3374 + _3706;
    assign _3383 = _3374 == _3742;
    assign _3384 = ~ _3383;
    assign _3381 = _916[7:7];
    assign _3385 = _3381 & _3384;
    assign _3388 = _3385 ? _3387 : _3374;
    assign _3378 = _916[7:7];
    assign _3379 = ~ _3378;
    assign _3376 = f_changed[7:7];
    assign _3375 = f_chg_now[7:7];
    assign _3377 = _3375 & _3376;
    assign _3380 = _3377 & _3379;
    assign _3390 = _3380 ? _3706 : _3388;
    assign _3371 = _393 == _1540;
    assign _3391 = _3371 ? _3390 : _3374;
    assign _48 = _3391;
    always @(posedge _386) begin
        if (_384)
            _3374 <= _1333;
        else
            _3374 <= _48;
    end
    assign _3644 = _916[7:7];
    assign _3646 = _3644 ? _3374 : _1333;
    assign _3650 = _3638 ? _3649 : _3646;
    assign _3658 = _3637 ? _3657 : _3650;
    assign _3674 = _3634 ? _3673 : _3658;
    assign _3639 = _960[7:7];
    assign _3638 = _960[6:6];
    assign _3640 = _3638 | _3639;
    assign _3636 = _960[5:5];
    assign _3635 = _960[4:4];
    assign _3637 = _3635 | _3636;
    assign _3641 = _3637 | _3640;
    assign _3632 = _960[3:3];
    assign _3631 = _960[2:2];
    assign _3633 = _3631 | _3632;
    assign _3629 = _960[1:1];
    assign _3628 = _960[0:0];
    assign _3630 = _3628 | _3629;
    assign _3634 = _3630 | _3633;
    assign _3642 = _3634 | _3641;
    assign _3675 = _3642 ? _3674 : _1333;
    assign _3410 = _3397 + _3706;
    assign _3406 = _3397 == _3742;
    assign _3407 = ~ _3406;
    assign _3404 = f_changed[0:0];
    assign _3408 = _3404 & _3407;
    assign _3411 = _3408 ? _3410 : _3397;
    assign _3401 = f_changed[0:0];
    assign _3402 = ~ _3401;
    assign _3400 = f_chg_now[0:0];
    assign _3403 = _3400 & _3402;
    assign _3413 = _3403 ? _3706 : _3411;
    assign _3394 = _393 == _1541;
    assign _3399 = _3394 ? _1333 : _3397;
    assign _3392 = _393 == _1540;
    assign _3414 = _3392 ? _3413 : _3399;
    assign _49 = _3414;
    always @(posedge _386) begin
        if (_384)
            _3397 <= _1333;
        else
            _3397 <= _49;
    end
    assign _3617 = f_watch[0:0];
    assign _3616 = f_changed[0:0];
    assign _3618 = _3616 & _3617;
    assign _3620 = _3618 ? _3397 : _1333;
    assign _3432 = _3419 + _3706;
    assign _3428 = _3419 == _3742;
    assign _3429 = ~ _3428;
    assign _3426 = f_changed[1:1];
    assign _3430 = _3426 & _3429;
    assign _3433 = _3430 ? _3432 : _3419;
    assign _3423 = f_changed[1:1];
    assign _3424 = ~ _3423;
    assign _3422 = f_chg_now[1:1];
    assign _3425 = _3422 & _3424;
    assign _3435 = _3425 ? _3706 : _3433;
    assign _3416 = _393 == _1541;
    assign _3421 = _3416 ? _1333 : _3419;
    assign _3415 = _393 == _1540;
    assign _3436 = _3415 ? _3435 : _3421;
    assign _50 = _3436;
    always @(posedge _386) begin
        if (_384)
            _3419 <= _1333;
        else
            _3419 <= _50;
    end
    assign _3612 = f_watch[1:1];
    assign _3611 = f_changed[1:1];
    assign _3613 = _3611 & _3612;
    assign _3615 = _3613 ? _3419 : _1333;
    assign _3621 = _3615 < _3620;
    assign _3622 = _3621 ? _3620 : _3615;
    assign _3454 = _3441 + _3706;
    assign _3450 = _3441 == _3742;
    assign _3451 = ~ _3450;
    assign _3448 = f_changed[2:2];
    assign _3452 = _3448 & _3451;
    assign _3455 = _3452 ? _3454 : _3441;
    assign _3445 = f_changed[2:2];
    assign _3446 = ~ _3445;
    assign _3444 = f_chg_now[2:2];
    assign _3447 = _3444 & _3446;
    assign _3457 = _3447 ? _3706 : _3455;
    assign _3438 = _393 == _1541;
    assign _3443 = _3438 ? _1333 : _3441;
    assign _3437 = _393 == _1540;
    assign _3458 = _3437 ? _3457 : _3443;
    assign _51 = _3458;
    always @(posedge _386) begin
        if (_384)
            _3441 <= _1333;
        else
            _3441 <= _51;
    end
    assign _3605 = f_watch[2:2];
    assign _3604 = f_changed[2:2];
    assign _3606 = _3604 & _3605;
    assign _3608 = _3606 ? _3441 : _1333;
    assign _3476 = _3463 + _3706;
    assign _3472 = _3463 == _3742;
    assign _3473 = ~ _3472;
    assign _3470 = f_changed[3:3];
    assign _3474 = _3470 & _3473;
    assign _3477 = _3474 ? _3476 : _3463;
    assign _3467 = f_changed[3:3];
    assign _3468 = ~ _3467;
    assign _3466 = f_chg_now[3:3];
    assign _3469 = _3466 & _3468;
    assign _3479 = _3469 ? _3706 : _3477;
    assign _3460 = _393 == _1541;
    assign _3465 = _3460 ? _1333 : _3463;
    assign _3459 = _393 == _1540;
    assign _3480 = _3459 ? _3479 : _3465;
    assign _52 = _3480;
    always @(posedge _386) begin
        if (_384)
            _3463 <= _1333;
        else
            _3463 <= _52;
    end
    assign _3600 = f_watch[3:3];
    assign _3599 = f_changed[3:3];
    assign _3601 = _3599 & _3600;
    assign _3603 = _3601 ? _3463 : _1333;
    assign _3609 = _3603 < _3608;
    assign _3610 = _3609 ? _3608 : _3603;
    assign _3623 = _3610 < _3622;
    assign _3624 = _3623 ? _3622 : _3610;
    assign _3498 = _3485 + _3706;
    assign _3494 = _3485 == _3742;
    assign _3495 = ~ _3494;
    assign _3492 = f_changed[4:4];
    assign _3496 = _3492 & _3495;
    assign _3499 = _3496 ? _3498 : _3485;
    assign _3489 = f_changed[4:4];
    assign _3490 = ~ _3489;
    assign _3488 = f_chg_now[4:4];
    assign _3491 = _3488 & _3490;
    assign _3501 = _3491 ? _3706 : _3499;
    assign _3482 = _393 == _1541;
    assign _3487 = _3482 ? _1333 : _3485;
    assign _3481 = _393 == _1540;
    assign _3502 = _3481 ? _3501 : _3487;
    assign _53 = _3502;
    always @(posedge _386) begin
        if (_384)
            _3485 <= _1333;
        else
            _3485 <= _53;
    end
    assign _3591 = f_watch[4:4];
    assign _3590 = f_changed[4:4];
    assign _3592 = _3590 & _3591;
    assign _3594 = _3592 ? _3485 : _1333;
    assign _3520 = _3507 + _3706;
    assign _3516 = _3507 == _3742;
    assign _3517 = ~ _3516;
    assign _3514 = f_changed[5:5];
    assign _3518 = _3514 & _3517;
    assign _3521 = _3518 ? _3520 : _3507;
    assign _3511 = f_changed[5:5];
    assign _3512 = ~ _3511;
    assign _3510 = f_chg_now[5:5];
    assign _3513 = _3510 & _3512;
    assign _3523 = _3513 ? _3706 : _3521;
    assign _3504 = _393 == _1541;
    assign _3509 = _3504 ? _1333 : _3507;
    assign _3503 = _393 == _1540;
    assign _3524 = _3503 ? _3523 : _3509;
    assign _54 = _3524;
    always @(posedge _386) begin
        if (_384)
            _3507 <= _1333;
        else
            _3507 <= _54;
    end
    assign _3586 = f_watch[5:5];
    assign _3585 = f_changed[5:5];
    assign _3587 = _3585 & _3586;
    assign _3589 = _3587 ? _3507 : _1333;
    assign _3595 = _3589 < _3594;
    assign _3596 = _3595 ? _3594 : _3589;
    assign _3542 = _3529 + _3706;
    assign _3538 = _3529 == _3742;
    assign _3539 = ~ _3538;
    assign _3536 = f_changed[6:6];
    assign _3540 = _3536 & _3539;
    assign _3543 = _3540 ? _3542 : _3529;
    assign _3533 = f_changed[6:6];
    assign _3534 = ~ _3533;
    assign _3532 = f_chg_now[6:6];
    assign _3535 = _3532 & _3534;
    assign _3545 = _3535 ? _3706 : _3543;
    assign _3526 = _393 == _1541;
    assign _3531 = _3526 ? _1333 : _3529;
    assign _3525 = _393 == _1540;
    assign _3546 = _3525 ? _3545 : _3531;
    assign _55 = _3546;
    always @(posedge _386) begin
        if (_384)
            _3529 <= _1333;
        else
            _3529 <= _55;
    end
    assign _3579 = f_watch[6:6];
    assign _3578 = f_changed[6:6];
    assign _3580 = _3578 & _3579;
    assign _3582 = _3580 ? _3529 : _1333;
    assign _3564 = _3551 + _3706;
    assign _3560 = _3551 == _3742;
    assign _3561 = ~ _3560;
    assign _3558 = f_changed[7:7];
    assign _3562 = _3558 & _3561;
    assign _3565 = _3562 ? _3564 : _3551;
    assign _3555 = f_changed[7:7];
    assign _3556 = ~ _3555;
    assign _3554 = f_chg_now[7:7];
    assign _3557 = _3554 & _3556;
    assign _3567 = _3557 ? _3706 : _3565;
    assign _3548 = _393 == _1541;
    assign _3553 = _3548 ? _1333 : _3551;
    assign _3547 = _393 == _1540;
    assign _3568 = _3547 ? _3567 : _3553;
    assign _56 = _3568;
    always @(posedge _386) begin
        if (_384)
            _3551 <= _1333;
        else
            _3551 <= _56;
    end
    assign _3574 = f_watch[7:7];
    assign _3573 = f_changed[7:7];
    assign _3575 = _3573 & _3574;
    assign _3577 = _3575 ? _3551 : _1333;
    assign _3583 = _3577 < _3582;
    assign _3584 = _3583 ? _3582 : _3577;
    assign _3597 = _3584 < _3596;
    assign _3598 = _3597 ? _3596 : _3584;
    assign _3625 = _3598 < _3624;
    assign _3626 = _3625 ? _3624 : _3598;
    assign _3627 = f_unexp_now ? _3626 : _1333;
    assign _3676 = f_amb_now ? _3675 : _3627;
    assign _3571 = ts_reg[2:0];
    assign _3677 = _3571 < _3676;
    assign _3679 = _3677 ? ts_hi_m1 : _3678;
    assign _3681 = { _3679,
                     _3680 };
    assign _3570 = _1469[6:6];
    assign _3683 = { _1536,
                     _3570,
                     _3681,
                     _3682,
                     _2909,
                     f_pins_s };
    always @(posedge _386) begin
        if (_384)
            _3686 <= _3741;
        else
            _3686 <= _3683;
    end
    assign _57 = _3686;
    always @(posedge _386) begin
        if (_384)
            _3703 <= _3741;
        else
            if (_3702)
                _3703 <= _57;
    end
    assign _3696 = _3694 + _3706;
    assign _3697 = _3691 ? _3696 : _3694;
    assign _58 = _3697;
    always @(posedge _386) begin
        if (_384)
            _3694 <= _1333;
        else
            _3694 <= _58;
    end
    always @* begin
        case (_3694)
        0:
            _3746 <= _3703;
        1:
            _3746 <= _3709;
        2:
            _3746 <= _3715;
        3:
            _3746 <= _3721;
        4:
            _3746 <= _3727;
        5:
            _3746 <= _3733;
        6:
            _3746 <= _3739;
        default:
            _3746 <= _3745;
        endcase
    end
    assign _59 = _3746;
    assign _7981 = _59[7:0];
    assign _7980 = _1597[2:0];
    always @* begin
        case (_7980)
        0:
            _7988 <= _7981;
        1:
            _7988 <= _7982;
        2:
            _7988 <= _7983;
        3:
            _7988 <= _7984;
        4:
            _7988 <= _7985;
        5:
            _7988 <= _7986;
        default:
            _7988 <= _7987;
        endcase
    end
    assign _7990 = _111 ? _1549 : _7988;
    assign _7978 = _62[31:24];
    assign _7977 = _62[23:16];
    assign _7976 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3747 = ~ f_sweeping;
    assign _3748 = _1577 & _3747;
    assign _3750 = _3748 ? _61 : _1516;
    assign _62 = _3750;
    assign _7975 = _62[7:0];
    assign _7974 = _1597[1:0];
    always @* begin
        case (_7974)
        0:
            _7979 <= _7975;
        1:
            _7979 <= _7976;
        2:
            _7979 <= _7977;
        default:
            _7979 <= _7978;
        endcase
    end
    assign _7968 = { _1333,
                     _6176 };
    assign _7966 = { _1333,
                     _6179 };
    assign _7964 = { _1333,
                     _6182 };
    assign _7962 = { _1333,
                     _6185 };
    assign _7960 = { _1333,
                     _6188 };
    assign _7958 = { _1333,
                     _6191 };
    assign _7956 = { _1333,
                     _6194 };
    assign _7954 = { _1333,
                     _6197 };
    assign _7952 = _1597[2:0];
    always @* begin
        case (_7952)
        0:
            _7969 <= _7954;
        1:
            _7969 <= _7956;
        2:
            _7969 <= _7958;
        3:
            _7969 <= _7960;
        4:
            _7969 <= _7962;
        5:
            _7969 <= _7964;
        6:
            _7969 <= _7966;
        default:
            _7969 <= _7968;
        endcase
    end
    assign _7951 = _1597[3:3];
    assign _7971 = _7951 ? _1549 : _7969;
    assign _7946 = 6'b000000;
    assign _7947 = { _7946,
                     _1981 };
    assign _7945 = { _1333,
                     _6215 };
    assign _7943 = _63[15:8];
    assign _63 = _3753;
    assign _7942 = _63[7:0];
    assign _64 = _788;
    assign _7940 = _65[25:21];
    assign _7941 = { _1333,
                     _7940 };
    assign _7938 = _65[20:13];
    assign _7936 = _65[12:8];
    assign _7937 = { _1333,
                     _7936 };
    assign _3754 = { _2026,
                     _2378 };
    assign _65 = _3754;
    assign _7934 = _65[7:0];
    assign _7933 = _72[39:32];
    assign _7932 = _72[31:24];
    assign _7931 = _72[23:16];
    assign _7930 = _72[15:8];
    assign _3790 = _3784 + _2712;
    assign _3786 = _3784 == _1547;
    assign _3787 = ~ _3786;
    assign _3778 = ~ g_rx_push_0;
    assign _3775 = _2354 == _1333;
    assign _3776 = ~ _3775;
    assign _3772 = _2059 | _828;
    assign _3769 = ~ _2317;
    assign _3770 = _3768 & _3769;
    assign _3771 = _3770 & _2063;
    assign _3773 = _3771 & _3772;
    assign _3777 = _3773 & _3776;
    assign _3779 = _3777 & _3778;
    assign _3765 = _3760 & _3764;
    assign _3780 = _3765 | _3779;
    assign _3781 = _3780 | _104;
    assign _3788 = _3781 & _3787;
    assign _3791 = _3788 ? _3790 : _3784;
    assign _3793 = _3757 ? _1549 : _3791;
    assign _66 = _3793;
    always @(posedge _386) begin
        if (_384)
            _3784 <= _1549;
        else
            _3784 <= _66;
    end
    assign _3832 = _3826 + _2712;
    assign _3828 = _3826 == _1547;
    assign _3829 = ~ _3828;
    assign _3820 = ~ g_rx_push;
    assign _3817 = _1956 == _1333;
    assign _3818 = ~ _3817;
    assign _3814 = _1658 | _842;
    assign _3811 = ~ _1919;
    assign _3812 = _3810 & _3811;
    assign _3813 = _3812 & _1662;
    assign _3815 = _3813 & _3814;
    assign _3819 = _3815 & _3818;
    assign _3821 = _3819 & _3820;
    assign _3764 = _3761 ? _3763 : _802;
    assign _3806 = _3803 & _3764;
    assign _3807 = _3805 | _3806;
    assign _3822 = _3807 | _3821;
    assign _3823 = _3822 | _103;
    assign _3830 = _3823 & _3829;
    assign _3833 = _3830 ? _3832 : _3826;
    assign _3835 = _3757 ? _1549 : _3833;
    assign _67 = _3835;
    always @(posedge _386) begin
        if (_384)
            _3826 <= _1549;
        else
            _3826 <= _67;
    end
    assign _3878 = _3872 + _2712;
    assign _3874 = _3872 == _1547;
    assign _3875 = ~ _3874;
    assign _3868 = _3865 & _802;
    assign _3869 = _3867 | _3868;
    assign _3876 = _3869 & _3875;
    assign _3879 = _3876 ? _3878 : _3872;
    assign _3881 = _3757 ? _1549 : _3879;
    assign _68 = _3881;
    always @(posedge _386) begin
        if (_384)
            _3872 <= _1549;
        else
            _3872 <= _68;
    end
    assign _3891 = _3885 + _2712;
    assign _3887 = _3885 == _1547;
    assign _3888 = ~ _3887;
    assign _3889 = _3882 & _3888;
    assign _3892 = _3889 ? _3891 : _3885;
    assign _3894 = _3757 ? _1549 : _3892;
    assign _69 = _3894;
    always @(posedge _386) begin
        if (_384)
            _3885 <= _1549;
        else
            _3885 <= _69;
    end
    assign _3923 = _3917 + _2712;
    assign _3919 = _3917 == _1547;
    assign _3920 = ~ _3919;
    assign _3921 = _3914 & _3920;
    assign _3924 = _3921 ? _3923 : _3917;
    assign _3908 = _1527[5:5];
    assign _3907 = _3905 == _2494;
    assign _3909 = _3907 ? _3908 : _1325;
    assign _3910 = _3903 ? _3909 : _1325;
    assign _70 = _3910;
    always @(posedge _386) begin
        if (_384)
            _3757 <= _1325;
        else
            _3757 <= _70;
    end
    assign _3926 = _3757 ? _1549 : _3924;
    assign _71 = _3926;
    always @(posedge _386) begin
        if (_384)
            _3917 <= _1549;
        else
            _3917 <= _71;
    end
    assign _3927 = { _3917,
                     _3885,
                     _3872,
                     _3826,
                     _3784 };
    assign _72 = _3927;
    assign _7929 = _72[7:0];
    assign _7928 = _1597[3:0];
    always @* begin
        case (_7928)
        0:
            _7949 <= _7929;
        1:
            _7949 <= _7930;
        2:
            _7949 <= _7931;
        3:
            _7949 <= _7932;
        4:
            _7949 <= _7933;
        5:
            _7949 <= _7934;
        6:
            _7949 <= _7937;
        7:
            _7949 <= _7938;
        8:
            _7949 <= _7941;
        9:
            _7949 <= _64;
        10:
            _7949 <= _7942;
        11:
            _7949 <= _7943;
        12:
            _7949 <= _7945;
        13:
            _7949 <= _7947;
        default:
            _7949 <= _1549;
        endcase
    end
    assign _7925 = { _3010,
                     _848 };
    assign _73 = _1639;
    assign _7923 = { _1333,
                     _2940 };
    assign _7920 = _2928[4:0];
    assign _7918 = _2928[5:5];
    assign _7921 = { _7918,
                     _2855,
                     _7920 };
    assign _7917 = 8'b10000000;
    assign _7916 = 8'b00100000;
    assign _7915 = 8'b00100100;
    assign _3983 = 1'b1;
    assign _3945 = f_act_en & _3944;
    assign _3979 = _3945 & _3978;
    assign _3984 = _3979 ? _3983 : _3982;
    assign _3986 = _3930 ? _1325 : _3984;
    assign _74 = _3986;
    always @(posedge _386) begin
        if (_384)
            _3982 <= _1325;
        else
            _3982 <= _74;
    end
    assign _75 = _3982;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7913 = { _77,
                     _76,
                     _75,
                     _3010 };
    assign _3995 = _1597[3:0];
    assign _3997 = _3995 == _2484;
    assign _3998 = _3997 ? _1527 : _2741;
    assign _3999 = _3994 ? _3998 : _2741;
    assign _78 = _3999;
    always @(posedge _386) begin
        if (_384)
            _2741 <= _1549;
        else
            _2741 <= _78;
    end
    assign _4000 = _1597[3:0];
    assign _4002 = _4000 == _2489;
    assign _4003 = _4002 ? _1527 : _2744;
    assign _4004 = _3994 ? _4003 : _2744;
    assign _79 = _4004;
    always @(posedge _386) begin
        if (_384)
            _2744 <= _1549;
        else
            _2744 <= _79;
    end
    assign _4005 = _1597[3:0];
    assign _4007 = _4005 == _2494;
    assign _4008 = _4007 ? _1527 : _2747;
    assign _4009 = _3994 ? _4008 : _2747;
    assign _80 = _4009;
    always @(posedge _386) begin
        if (_384)
            _2747 <= _1549;
        else
            _2747 <= _80;
    end
    assign _7911 = _1597[3:0];
    always @* begin
        case (_7911)
        0:
            _7926 <= _2747;
        1:
            _7926 <= _2744;
        2:
            _7926 <= _2741;
        3:
            _7926 <= _7913;
        4:
            _7926 <= _2713;
        5:
            _7926 <= _7915;
        6:
            _7926 <= _7916;
        7:
            _7926 <= _7917;
        8:
            _7926 <= _7579;
        9:
            _7926 <= _7587;
        10:
            _7926 <= _7595;
        11:
            _7926 <= _7603;
        12:
            _7926 <= _7921;
        13:
            _7926 <= _7923;
        14:
            _7926 <= _73;
        default:
            _7926 <= _7925;
        endcase
    end
    assign _7909 = _83[15:8];
    assign _4061 = _4059 ? _3706 : _4032;
    assign _4031 = f_lane0_out ? _3724 : _3712;
    assign _4032 = _4025 ? _4031 : _4028;
    assign _4062 = _2257 ? _4061 : _4032;
    assign _4064 = _4011 ? _1333 : _4062;
    assign _4066 = _3768 ? _1333 : _4064;
    assign _81 = _4066;
    always @(posedge _386) begin
        if (_384)
            _4028 <= _1333;
        else
            _4028 <= _81;
    end
    assign _4125 = { _828,
                     _831,
                     _834,
                     _837,
                     gnd,
                     _4028 };
    assign _4118 = _4116 ? _3706 : _4089;
    assign _4088 = f_lane1_out ? _3724 : _3712;
    assign _4089 = _4082 ? _4088 : _4085;
    assign _4119 = _1859 ? _4118 : _4089;
    assign _4121 = _4068 ? _1333 : _4119;
    assign _4123 = _3810 ? _1333 : _4121;
    assign _82 = _4123;
    always @(posedge _386) begin
        if (_384)
            _4085 <= _1333;
        else
            _4085 <= _82;
    end
    assign _4124 = { _842,
                     _845,
                     _855,
                     _862,
                     gnd,
                     _4085 };
    assign _4126 = { _4124,
                     _4125 };
    assign _83 = _4126;
    assign _7908 = _83[7:0];
    assign _7907 = _4132[23:16];
    assign _7906 = _4132[15:8];
    assign _4131 = 24'b000000000000000000000000;
    assign _4143 = _86[31:8];
    assign _4139 = _1597[3:0];
    assign _4141 = _4139 == _2454;
    assign _4137 = _1511 == _1333;
    assign _4135 = _1503 & _1508;
    assign _4138 = _4135 & _4137;
    assign _4142 = _4138 & _4141;
    assign _4144 = _4142 ? _4143 : _4132;
    assign _4145 = _4134 ? _4144 : _4132;
    assign _4146 = _4129 ? _4145 : _4132;
    assign _84 = _4146;
    always @(posedge _386) begin
        if (_384)
            _4132 <= _4131;
        else
            _4132 <= _84;
    end
    assign _7905 = _4132[7:0];
    assign _4147 = 32'b00000000000000000000000000000001;
    assign _4148 = ts_reg + _4147;
    assign _85 = _4148;
    always @(posedge _386) begin
        if (_384)
            ts_reg <= _1516;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7904 = _86[7:0];
    assign _87 = _1469;
    assign _7903 = { gnd,
                     _87 };
    assign _4221 = _4217 ? _4209 : _4220;
    assign _4223 = _3930 ? _1333 : _4221;
    assign _88 = _4223;
    always @(posedge _386) begin
        if (_384)
            _4220 <= _1333;
        else
            _4220 <= _88;
    end
    assign _89 = _4220;
    assign _4216 = ~ _4215;
    assign _4206 = _4154 ? _3706 : _3712;
    assign _4203 = _4178 ? _3718 : _3724;
    assign _4207 = _4170 ? _4206 : _4203;
    assign _4199 = _4187 ? _3730 : _3736;
    assign _4200 = _4192 ? _4199 : _3742;
    assign _4208 = _4183 ? _4207 : _4200;
    assign _4191 = _4190 & _3761;
    assign _4184 = _2009 | _1575;
    assign _4185 = _4184 | _4162;
    assign _4186 = _4185 | _1629;
    assign _4187 = f_sweeping & _4186;
    assign _4192 = _4187 | _4191;
    assign _4193 = _4192 | _1645;
    assign _4179 = f_image_valid & _2632;
    assign _4180 = ~ _4179;
    assign _4181 = _2617 & _4180;
    assign _4176 = _4173[1:1];
    assign _4177 = _4176 & _2537;
    assign _4231 = _1597[5:5];
    assign _4233 = _4231 == _1325;
    assign _4235 = _4233 ? _1540 : _2855;
    assign _4228 = _1597[5:5];
    assign _4230 = _4228 == _3983;
    assign _4237 = _4230 ? _1541 : _4235;
    assign _4238 = _4226 ? _4237 : _2855;
    assign _90 = _4238;
    always @(posedge _386) begin
        if (_384)
            _4173 <= _2855;
        else
            _4173 <= _90;
    end
    assign _4174 = _4173[0:0];
    assign _4175 = _4174 & _2511;
    assign _4178 = _4175 | _4177;
    assign _4182 = _4178 | _4181;
    assign _91 = _1465;
    always @(posedge _386) begin
        if (_384)
            _1533 <= _1325;
        else
            _1533 <= _91;
    end
    assign _4167 = _1465 | _1533;
    assign _4166 = _1575 & _1577;
    assign _4168 = _4166 & _4167;
    assign _4164 = ~ _1577;
    assign _4161 = _1511 == _3712;
    assign _4156 = _1495 == _1333;
    assign _4157 = _4129 & _4156;
    assign _4158 = _4157 & _1503;
    assign _4159 = _4158 & _1508;
    assign _4162 = _4159 & _4161;
    assign _1599 = 2'b11;
    assign _1598 = _1597[1:0];
    assign _1600 = _1598 == _1599;
    assign _4241 = _1600 ? _3983 : _1325;
    assign _1513 = _1511 == _3712;
    assign _1514 = _1510 & _1513;
    assign _4242 = _1514 ? _4241 : _1325;
    assign _92 = _4242;
    always @(posedge _386) begin
        if (_384)
            _1575 <= _1325;
        else
            _1575 <= _92;
    end
    assign _4163 = _1575 | _4162;
    assign _4165 = _4163 & _4164;
    assign _4169 = _4165 | _4168;
    assign _4153 = ~ _1577;
    assign _4152 = _2009 | _4151;
    assign _4154 = _4152 & _4153;
    assign _4170 = _4154 | _4169;
    assign _4183 = _4170 | _4182;
    assign _4194 = _4183 | _4193;
    assign _4209 = _4194 ? _4208 : _1333;
    assign _4211 = _4209 == _1333;
    assign _4212 = ~ _4211;
    assign _4217 = _4212 & _4216;
    assign _4249 = _4217 ? _3983 : _4215;
    assign _4245 = _1527[3:3];
    assign _4244 = _3905 == _2494;
    assign _4246 = _4244 ? _4245 : _1325;
    assign _4247 = _3903 ? _4246 : _1325;
    assign _93 = _4247;
    always @(posedge _386) begin
        if (_384)
            _3930 <= _1325;
        else
            _3930 <= _93;
    end
    assign _4251 = _3930 ? _1325 : _4249;
    assign _94 = _4251;
    always @(posedge _386) begin
        if (_384)
            _4215 <= _1325;
        else
            _4215 <= _94;
    end
    assign _95 = _4215;
    assign _96 = f_tx_empty;
    assign _97 = _1470;
    always @(posedge _386) begin
        if (_384)
            _1473 <= _1608;
        else
            _1473 <= _97;
    end
    assign _1470 = { _1469,
                     f_winner };
    assign _3912 = _1470 == _1473;
    assign _3913 = ~ _3912;
    assign _4252 = ~ _1465;
    assign _4253 = _1462 & _4252;
    assign _98 = _4253;
    always @(posedge _386) begin
        if (_384)
            _1465 <= _1325;
        else
            _1465 <= _98;
    end
    assign _1461 = _1460[2:2];
    assign _1462 = _1457 & _1461;
    assign _3911 = _1462 & _1465;
    assign _3914 = _3911 & _3913;
    assign _4255 = _3914 ? _3983 : _2918;
    assign _4257 = _2633 ? _1325 : _4255;
    assign _99 = _4257;
    always @(posedge _386) begin
        if (_384)
            _2918 <= _1325;
        else
            _2918 <= _99;
    end
    assign _100 = _2918;
    assign _3882 = _252 & _3202;
    assign _4262 = _3882 ? _3983 : _4260;
    assign _4264 = _2633 ? _1325 : _4262;
    assign _101 = _4264;
    always @(posedge _386) begin
        if (_384)
            _4260 <= _1325;
        else
            _4260 <= _101;
    end
    assign _102 = _4260;
    assign _4265 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4265;
    assign _103 = f_pkt_drop1;
    assign _4267 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4267;
    assign _104 = f_pkt_drop0;
    assign _4274 = _104 | _103;
    assign _4272 = _295 & _3763;
    assign _3866 = ~ _3865;
    assign _3859 = f_eng_wait & f_eng_push;
    assign _3867 = _3859 & _3866;
    assign _3804 = ~ _3803;
    assign _3800 = _3796 & _3799;
    assign _3805 = _3800 & _3804;
    assign _4269 = _3805 | _3867;
    assign _105 = _4269;
    assign _4270 = f_rx_push & _802;
    assign _4271 = _4270 | _105;
    assign _4273 = _4271 | _4272;
    assign _4275 = _4273 | _4274;
    assign _4277 = _4275 ? _3983 : _2915;
    assign _4279 = _2633 ? _1325 : _4277;
    assign _106 = _4279;
    always @(posedge _386) begin
        if (_384)
            _2915 <= _1325;
        else
            _2915 <= _106;
    end
    assign _107 = _2915;
    assign _7902 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4281 = _3905 == _2474;
    assign _4282 = _4281 ? _1527 : _2738;
    assign _4283 = _3903 ? _4282 : _2738;
    assign _108 = _4283;
    always @(posedge _386) begin
        if (_384)
            _2738 <= _1549;
        else
            _2738 <= _108;
    end
    assign _7901 = { gnd,
                     _2629 };
    assign _7900 = { gnd,
                     _2624 };
    assign _109 = f_in_fetch;
    assign _110 = _3763;
    assign _111 = _2947;
    assign _7898 = ~ _111;
    assign _112 = _3002;
    assign _7897 = ~ _112;
    assign _2879 = _532[60:60];
    assign _2880 = f_in_eval & _2879;
    assign _113 = _2880;
    assign _4293 = _2664[61:61];
    assign _4292 = _532[61:61];
    assign _4294 = _1996 ? _4293 : _4292;
    assign _4295 = f_entry_now & _4294;
    assign _4297 = _4295 ? _3983 : _2953;
    assign _4286 = _1527[2:2];
    assign _4285 = _3905 == _2494;
    assign _4287 = _4285 ? _4286 : _1325;
    assign _4288 = _3903 ? _4287 : _1325;
    assign _114 = _4288;
    always @(posedge _386) begin
        if (_384)
            _4291 <= _1325;
        else
            _4291 <= _114;
    end
    assign _4299 = _4291 ? _1325 : _4297;
    assign _4301 = _2633 ? _1325 : _4299;
    assign _115 = _4301;
    always @(posedge _386) begin
        if (_384)
            _2953 <= _1325;
        else
            _2953 <= _115;
    end
    assign _4318 = _117 + _2489;
    assign _4316 = _117 - _2489;
    assign _4319 = _3204 ? _4318 : _4316;
    assign _3690 = ~ _2947;
    assign _4307 = _1597[2:0];
    assign _4309 = _4307 == _3736;
    assign _4305 = _1511 == _3718;
    assign _4306 = _4303 & _4305;
    assign _4310 = _4306 & _4309;
    assign _4313 = _4310 ? _3983 : _1325;
    assign _116 = _4313;
    always @(posedge _386) begin
        if (_384)
            _3689 <= _1325;
        else
            _3689 <= _116;
    end
    assign _3691 = _3689 & _3690;
    assign _3202 = _117 == _2454;
    assign _3203 = ~ _3202;
    assign _3204 = _252 & _3203;
    assign _4314 = _3204 ^ _3691;
    assign _4320 = _4314 ? _4319 : _117;
    always @(posedge _386) begin
        if (_384)
            _4323 <= _2494;
        else
            _4323 <= _4320;
    end
    assign _117 = _4323;
    assign _2947 = _117 == _2494;
    assign _2948 = ~ _2947;
    assign _4327 = _1527[4:0];
    assign _4324 = _1597[3:0];
    assign _4326 = _4324 == _2429;
    assign _4328 = _4326 ? _4327 : _2940;
    assign _4329 = _3994 ? _4328 : _2940;
    assign _118 = _4329;
    always @(posedge _386) begin
        if (_384)
            _2940 <= _3010;
        else
            _2940 <= _118;
    end
    assign _2941 = { gnd,
                     _2940 };
    assign _2942 = _2941 < _296;
    assign _2943 = ~ _2942;
    assign _2937 = _2928[5:5];
    assign _2944 = _2937 & _2943;
    assign _4334 = _1527[4:0];
    assign _4333 = _1527[7:7];
    assign _4335 = { _4333,
                     _4334 };
    assign _4330 = _1597[3:0];
    assign _4332 = _4330 == _2434;
    assign _4336 = _4332 ? _4335 : _2928;
    assign _4337 = _3994 ? _4336 : _2928;
    assign _119 = _4337;
    always @(posedge _386) begin
        if (_384)
            _2928 <= _7946;
        else
            _2928 <= _119;
    end
    assign _2929 = _2928[4:0];
    assign _2931 = _2929 == _3010;
    assign _2933 = _2931 ? _3016 : _2929;
    assign _2934 = { gnd,
                     _2933 };
    assign _2935 = f_rx_rc < _2934;
    assign _2936 = ~ _2935;
    assign _2945 = _2936 | _2944;
    assign _2949 = _2945 | _2948;
    assign _2950 = _2949 | _2884;
    assign _2954 = _2950 | _2953;
    assign _120 = _2954;
    assign _4342 = f_policy == _1599;
    assign _4344 = _4342 ? _3983 : _2884;
    assign _4340 = f_policy == _2855;
    assign _4346 = _4340 ? _3983 : _4344;
    assign _4347 = f_viol_now ? _4346 : _2884;
    assign _4348 = _1457 ? _2884 : _4347;
    assign _4338 = _393 == _1541;
    assign _4349 = _4338 ? _4348 : _2884;
    assign _4351 = _2633 ? _1325 : _4349;
    assign _121 = _4351;
    always @(posedge _386) begin
        if (_384)
            _2884 <= _1325;
        else
            _2884 <= _121;
    end
    assign _122 = _2884;
    assign _7827 = f_entry_now ? _1541 : _393;
    assign _7823 = _7500 ? _1540 : _393;
    assign _7814 = f_policy == _1599;
    assign _7816 = _7814 ? _2855 : _393;
    assign _7813 = f_policy == _1541;
    assign _7818 = _7813 ? _1540 : _7816;
    assign _7812 = f_policy == _2855;
    assign _7820 = _7812 ? _2855 : _7818;
    assign _7821 = f_viol_now ? _7820 : _393;
    assign _1452 = f_chgmask3 & f_multi_eff;
    assign _1454 = _1452 == _1549;
    assign _1445 = _1400 == _1322;
    assign _1440 = 16'b0000000000000000;
    assign _1441 = _1400 == _1440;
    assign _1442 = _1441 & _1422;
    assign _1439 = _1376 == _1396;
    assign _1443 = _1439 | _1442;
    assign _1446 = _1375 ? _1445 : _1443;
    assign _1436 = _897[3:0];
    assign _1438 = _1436 == _2494;
    assign _1447 = _1438 | _1446;
    assign _1434 = _1400 == _1322;
    assign _1430 = _1400 == _1440;
    assign _1431 = _1430 & _1422;
    assign _1428 = _1376 == _1396;
    assign _1432 = _1428 | _1431;
    assign _1435 = _1375 ? _1434 : _1432;
    assign _1426 = _1387 == _1322;
    assign _1421 = { _1340,
                     f_adjage3 };
    assign _1422 = _1373 < _1421;
    assign _1419 = _1387 == _1440;
    assign _1423 = _1419 & _1422;
    assign _1417 = _1376 == _1384;
    assign _1424 = _1417 | _1423;
    assign _1427 = _1375 ? _1426 : _1424;
    assign _1416 = _950[104:103];
    always @* begin
        case (_1416)
        0:
            _1448 <= vdd;
        1:
            _1448 <= _1427;
        2:
            _1448 <= _1435;
        default:
            _1448 <= _1447;
        endcase
    end
    assign _1415 = ~ _870;
    assign _1449 = _1415 | _1448;
    assign _1400 = _950[57:42];
    assign _1402 = _1400 == _1322;
    assign _1395 = 17'b00000000000000000;
    assign _1391 = _1270[57:42];
    assign _1392 = { gnd,
                     _1391 };
    assign _1393 = _1392 + _1380;
    always @(posedge _386) begin
        if (_384)
            _1396 <= _1395;
        else
            _1396 <= _1393;
    end
    assign _1397 = _1396 < _1376;
    assign _1398 = ~ _1397;
    assign _1387 = _950[41:26];
    assign _1389 = _1387 == _1440;
    assign _1379 = 14'b00000000000000;
    assign _1380 = { _1379,
                     _1309 };
    assign _1377 = _1270[41:26];
    assign _1378 = { gnd,
                     _1377 };
    assign _1381 = _1378 + _1380;
    always @(posedge _386) begin
        if (_384)
            _1384 <= _1395;
        else
            _1384 <= _1381;
    end
    assign _1376 = { gnd,
                     _1373 };
    assign _1385 = _1376 < _1384;
    assign _1386 = ~ _1385;
    assign _1390 = _1386 | _1389;
    assign _1399 = _1390 & _1398;
    assign _1315 = _950[25:24];
    always @* begin
        case (_1315)
        0:
            _1373 <= f_clk0;
        1:
            _1373 <= _456;
        2:
            _1373 <= _459;
        default:
            _1373 <= _459;
        endcase
    end
    assign _1375 = _1373 == _1322;
    assign _1403 = _1375 ? _1402 : _1399;
    assign _1367 = f_changed_all & f_chgmask3;
    assign _1369 = _1367 == _1549;
    assign _1370 = ~ _1369;
    assign _1366 = f_chgmask3 == _1549;
    assign _1371 = _1366 | _1370;
    assign _1360 = _950[7:0];
    assign _1358 = _950[15:8];
    assign _1359 = f_pins_s ^ _1358;
    assign _1361 = _1359 & _1360;
    assign _1363 = _1361 == _1549;
    assign _1355 = 7'b1111111;
    assign _1356 = _952 == _1355;
    assign _1357 = ~ _1356;
    assign _1364 = _1357 & _1363;
    assign _1372 = _1364 & _1371;
    assign _1404 = _1372 & _1403;
    assign _1414 = _1404 & _1413;
    assign _1450 = _1414 & _1449;
    assign _1451 = f_in_eval & _1450;
    assign _1455 = _1451 & _1454;
    assign f_fire3 = _1455 & _969;
    assign _919 = f_chgmask0 & f_multi_eff;
    assign _921 = _919 == _1549;
    assign _907 = _771 == _1322;
    assign _903 = _771 == _1440;
    assign _904 = _903 & _881;
    assign _901 = _464 == _767;
    assign _905 = _901 | _904;
    assign _908 = _462 ? _907 : _905;
    assign _898 = _897[3:0];
    assign _900 = _898 == _2494;
    assign _909 = _900 | _908;
    assign _893 = _771 == _1322;
    assign _889 = _771 == _1440;
    assign _890 = _889 & _881;
    assign _887 = _464 == _767;
    assign _891 = _887 | _890;
    assign _894 = _462 ? _893 : _891;
    assign _885 = _758 == _1322;
    assign _880 = { _1340,
                    f_adjage0 };
    assign _881 = _460 < _880;
    assign _875 = _758 == _1440;
    assign _882 = _875 & _881;
    assign _873 = _464 == _755;
    assign _883 = _873 | _882;
    assign _886 = _462 ? _885 : _883;
    assign _872 = _409[104:103];
    always @* begin
        case (_872)
        0:
            _910 <= vdd;
        1:
            _910 <= _886;
        2:
            _910 <= _894;
        default:
            _910 <= _909;
        endcase
    end
    assign _871 = ~ _870;
    assign _911 = _871 | _910;
    assign _771 = _409[57:42];
    assign _773 = _771 == _1322;
    assign _762 = _510[57:42];
    assign _763 = { gnd,
                    _762 };
    assign _764 = _763 + _751;
    always @(posedge _386) begin
        if (_384)
            _767 <= _1395;
        else
            _767 <= _764;
    end
    assign _768 = _767 < _464;
    assign _769 = ~ _768;
    assign _758 = _409[41:26];
    assign _760 = _758 == _1440;
    assign _751 = { _1379,
                    _750 };
    assign _511 = _510[41:26];
    assign _512 = { gnd,
                    _511 };
    assign _752 = _512 + _751;
    always @(posedge _386) begin
        if (_384)
            _755 <= _1395;
        else
            _755 <= _752;
    end
    assign _464 = { gnd,
                    _460 };
    assign _756 = _464 < _755;
    assign _757 = ~ _756;
    assign _761 = _757 | _760;
    assign _770 = _761 & _769;
    assign _450 = _409[25:24];
    always @* begin
        case (_450)
        0:
            _460 <= f_clk0;
        1:
            _460 <= _456;
        2:
            _460 <= _459;
        default:
            _460 <= _459;
        endcase
    end
    assign _462 = _460 == _1322;
    assign _774 = _462 ? _773 : _770;
    assign _444 = f_changed_all & f_chgmask0;
    assign _446 = _444 == _1549;
    assign _447 = ~ _446;
    assign _430 = f_chgmask0 == _1549;
    assign _448 = _430 | _447;
    assign _423 = _409[7:0];
    assign _421 = _409[15:8];
    assign _422 = f_pins_s ^ _421;
    assign _424 = _422 & _423;
    assign _426 = _424 == _1549;
    assign _7558 = f_beat_r == _3724;
    assign _7559 = _7558 ? _359 : _398;
    assign _7550 = f_beat_r + _3706;
    assign _7552 = _1996 ? _1333 : _7550;
    assign _7546 = _7500 ? _1333 : f_beat_r;
    assign _7541 = f_policy == _1541;
    assign _7543 = _7541 ? _1333 : f_beat_r;
    assign _2902 = f_changed_all & f_watch;
    assign _2904 = _2902 == _1549;
    assign _2905 = ~ _2904;
    assign _2900 = ~ _1457;
    assign _2901 = f_in_eval & _2900;
    assign f_unexp_now = _2901 & _2905;
    assign _4355 = ~ f_amb_now;
    assign _4356 = _2899 & _4355;
    assign _4358 = _4356 ? _3983 : _4354;
    assign _4359 = _1457 ? _4354 : _4358;
    assign _4354 = f_act_en ? _1325 : _2897;
    assign _4352 = _393 == _1541;
    assign _4360 = _4352 ? _4359 : _4354;
    assign _123 = _4360;
    always @(posedge _386) begin
        if (_384)
            _2897 <= _1325;
        else
            _2897 <= _123;
    end
    assign _2898 = ~ _2897;
    assign _7535 = { _1340,
                     _5386 };
    assign _7531 = 16'b0000000000000001;
    assign _7532 = f_clk0 + _7531;
    assign _7528 = f_clk0 == _1322;
    assign _7529 = ~ _7528;
    assign _7530 = f_tick & _7529;
    assign _7533 = _7530 ? _7532 : f_clk0;
    assign _7525 = f_a_rst[0:0];
    assign _2645 = f_pf_got == _3718;
    assign _2646 = _2645 & f_pf_infl;
    assign _2643 = f_pf_got[2:2];
    assign _2647 = _2643 | _2646;
    assign _1995 = f_pf_loc == _1469;
    assign _4417 = _4416 ? _4412 : f_pf_loc;
    assign _124 = _4417;
    always @(posedge _386) begin
        if (_384)
            f_pf_loc <= _1536;
        else
            f_pf_loc <= _124;
    end
    assign _4409 = _4391 ? _411 : _932;
    assign _4408 = _4394 ? _942 : _952;
    assign _4410 = _4405 ? _4409 : _4408;
    assign _4406 = _4394 | _4396;
    assign _4405 = _4391 | _4392;
    assign _4407 = _4405 | _4406;
    assign _4411 = _4407 ? _4410 : _952;
    assign _4402 = _4367 ? _411 : _932;
    assign _4401 = _4380 ? _942 : _952;
    assign _4403 = _4398 ? _4402 : _4401;
    assign _4399 = _4380 | _4387;
    assign _4398 = _4367 | _4373;
    assign _4400 = _4398 | _4399;
    assign _4404 = _4400 ? _4403 : _952;
    assign _1408 = _950[62:62];
    assign _1407 = _1405 == _2494;
    assign _1409 = _1407 & _1408;
    assign _1410 = _1409 & f_tx_last;
    assign _1411 = ~ _1410;
    assign _1405 = _950[61:58];
    always @* begin
        case (_1405)
        0:
            _1412 <= _1411;
        1:
            _1412 <= _790;
        2:
            _1412 <= _794;
        3:
            _1412 <= _798;
        4:
            _1412 <= f_tx_empty;
        5:
            _1412 <= _802;
        6:
            _1412 <= f_flag6;
        7:
            _1412 <= _823;
        8:
            _1412 <= _828;
        9:
            _1412 <= _831;
        10:
            _1412 <= _834;
        11:
            _1412 <= _837;
        12:
            _1412 <= _842;
        13:
            _1412 <= _845;
        14:
            _1412 <= _859;
        default:
            _1412 <= _862;
        endcase
    end
    assign _1413 = _1412 ^ _1408;
    assign _4396 = _4387 & _1413;
    assign _4394 = _4380 & _1216;
    assign _4392 = _4373 & _1070;
    assign _779 = _409[62:62];
    assign _778 = _776 == _2494;
    assign _780 = _778 & _779;
    assign _784 = _780 & f_tx_last;
    assign _785 = ~ _784;
    assign _776 = _409[61:58];
    always @* begin
        case (_776)
        0:
            _863 <= _785;
        1:
            _863 <= _790;
        2:
            _863 <= _794;
        3:
            _863 <= _798;
        4:
            _863 <= f_tx_empty;
        5:
            _863 <= _802;
        6:
            _863 <= f_flag6;
        7:
            _863 <= _823;
        8:
            _863 <= _828;
        9:
            _863 <= _831;
        10:
            _863 <= _834;
        11:
            _863 <= _837;
        12:
            _863 <= _842;
        13:
            _863 <= _845;
        14:
            _863 <= _859;
        default:
            _863 <= _862;
        endcase
    end
    assign _864 = _863 ^ _779;
    assign _4391 = _4367 & _864;
    assign _4393 = _4391 | _4392;
    assign _4395 = _4393 | _4394;
    assign _4397 = _4395 | _4396;
    assign _4412 = _4397 ? _4411 : _4404;
    assign _4413 = _4412 == f_pf_loc;
    assign _4414 = ~ _4413;
    assign _4390 = ~ f_pf_on;
    assign _4415 = _4390 | _4414;
    assign _4385 = _952 == _1469;
    assign _4386 = ~ _4385;
    assign _4383 = _952 == _1355;
    assign _4384 = ~ _4383;
    assign _4387 = _4384 & _4386;
    assign _4378 = _942 == _1469;
    assign _4379 = ~ _4378;
    assign _4376 = _942 == _1355;
    assign _4377 = ~ _4376;
    assign _4380 = _4377 & _4379;
    assign _4371 = _932 == _1469;
    assign _4372 = ~ _4371;
    assign _4369 = _932 == _1355;
    assign _4370 = ~ _4369;
    assign _4373 = _4370 & _4372;
    assign _1258 = f_chgmask2 & f_multi_eff;
    assign _1260 = _1258 == _1549;
    assign _1251 = _1203 == _1322;
    assign _1247 = _1203 == _1440;
    assign _1248 = _1247 & _1228;
    assign _1245 = _1139 == _1199;
    assign _1249 = _1245 | _1248;
    assign _1252 = _1138 ? _1251 : _1249;
    assign _1242 = _897[3:0];
    assign _1244 = _1242 == _2494;
    assign _1253 = _1244 | _1252;
    assign _1240 = _1203 == _1322;
    assign _1236 = _1203 == _1440;
    assign _1237 = _1236 & _1228;
    assign _1234 = _1139 == _1199;
    assign _1238 = _1234 | _1237;
    assign _1241 = _1138 ? _1240 : _1238;
    assign _1232 = _1190 == _1322;
    assign _1227 = { _1340,
                     f_adjage2 };
    assign _1228 = _1136 < _1227;
    assign _1222 = _1190 == _1440;
    assign _1229 = _1222 & _1228;
    assign _1220 = _1139 == _1187;
    assign _1230 = _1220 | _1229;
    assign _1233 = _1138 ? _1232 : _1230;
    assign _1219 = _940[104:103];
    always @* begin
        case (_1219)
        0:
            _1254 <= vdd;
        1:
            _1254 <= _1233;
        2:
            _1254 <= _1241;
        default:
            _1254 <= _1253;
        endcase
    end
    assign _1218 = ~ _870;
    assign _1255 = _1218 | _1254;
    assign _1211 = _940[62:62];
    assign _1210 = _1208 == _2494;
    assign _1212 = _1210 & _1211;
    assign _1213 = _1212 & f_tx_last;
    assign _1214 = ~ _1213;
    assign _1208 = _940[61:58];
    always @* begin
        case (_1208)
        0:
            _1215 <= _1214;
        1:
            _1215 <= _790;
        2:
            _1215 <= _794;
        3:
            _1215 <= _798;
        4:
            _1215 <= f_tx_empty;
        5:
            _1215 <= _802;
        6:
            _1215 <= f_flag6;
        7:
            _1215 <= _823;
        8:
            _1215 <= _828;
        9:
            _1215 <= _831;
        10:
            _1215 <= _834;
        11:
            _1215 <= _837;
        12:
            _1215 <= _842;
        13:
            _1215 <= _845;
        14:
            _1215 <= _859;
        default:
            _1215 <= _862;
        endcase
    end
    assign _1216 = _1215 ^ _1211;
    assign _1203 = _940[57:42];
    assign _1205 = _1203 == _1322;
    assign _1194 = _1140[57:42];
    assign _1195 = { gnd,
                     _1194 };
    assign _1196 = _1195 + _1183;
    always @(posedge _386) begin
        if (_384)
            _1199 <= _1395;
        else
            _1199 <= _1196;
    end
    assign _1200 = _1199 < _1139;
    assign _1201 = ~ _1200;
    assign _1190 = _940[41:26];
    assign _1192 = _1190 == _1440;
    assign _1183 = { _1379,
                     _1182 };
    assign _1141 = _1140[41:26];
    assign _1142 = { gnd,
                     _1141 };
    assign _1184 = _1142 + _1183;
    always @(posedge _386) begin
        if (_384)
            _1187 <= _1395;
        else
            _1187 <= _1184;
    end
    assign _1139 = { gnd,
                     _1136 };
    assign _1188 = _1139 < _1187;
    assign _1189 = ~ _1188;
    assign _1193 = _1189 | _1192;
    assign _1202 = _1193 & _1201;
    assign _1135 = _940[25:24];
    always @* begin
        case (_1135)
        0:
            _1136 <= f_clk0;
        1:
            _1136 <= _456;
        2:
            _1136 <= _459;
        default:
            _1136 <= _459;
        endcase
    end
    assign _1138 = _1136 == _1322;
    assign _1206 = _1138 ? _1205 : _1202;
    assign _1129 = f_changed_all & f_chgmask2;
    assign _1131 = _1129 == _1549;
    assign _1132 = ~ _1131;
    assign _1128 = f_chgmask2 == _1549;
    assign _1133 = _1128 | _1132;
    assign _1122 = _940[7:0];
    assign _1120 = _940[15:8];
    assign _1121 = f_pins_s ^ _1120;
    assign _1123 = _1121 & _1122;
    assign _1125 = _1123 == _1549;
    assign _1118 = _942 == _1355;
    assign _1119 = ~ _1118;
    assign _1126 = _1119 & _1125;
    assign _1134 = _1126 & _1133;
    assign _1207 = _1134 & _1206;
    assign _1217 = _1207 & _1216;
    assign _1256 = _1217 & _1255;
    assign _1257 = f_in_eval & _1256;
    assign _1261 = _1257 & _1260;
    assign f_fire2 = _1261 & _969;
    assign _1265 = f_fire2 ? _1541 : _1599;
    assign _968 = f_policy == _1540;
    assign _951 = _950[111:105];
    assign _952 = ~ _951;
    assign _954 = _952 == _1355;
    assign f_valid3 = ~ _954;
    assign _958 = f_valid3 ? f_chgmask3 : _1549;
    assign _941 = _940[111:105];
    assign _942 = ~ _941;
    assign _944 = _942 == _1355;
    assign f_valid2 = ~ _944;
    assign _948 = f_valid2 ? f_chgmask2 : _1549;
    assign _934 = _932 == _1355;
    assign f_valid1 = ~ _934;
    assign _938 = f_valid1 ? f_chgmask1 : _1549;
    assign _925 = _411 == _1355;
    assign f_valid0 = ~ _925;
    assign _928 = f_valid0 ? f_chgmask0 : _1549;
    assign _929 = f_watch | _928;
    assign _939 = _929 | _938;
    assign _949 = _939 | _948;
    assign f_relevant = _949 | _958;
    assign _960 = f_multi_eff & f_relevant;
    assign _962 = _960 == _1549;
    assign _963 = ~ _962;
    assign f_amb_now = f_in_eval & _963;
    assign _965 = ~ f_amb_now;
    assign _969 = _965 | _968;
    assign _917 = f_changed & f_chg_now;
    assign _4422 = f_changed & f_chg_now;
    assign _4423 = _916 | _4422;
    assign _4419 = _393 == _1541;
    assign _4421 = _4419 ? _1549 : _916;
    assign _4418 = _393 == _1540;
    assign _4424 = _4418 ? _4423 : _4421;
    assign _4426 = _2633 ? _1549 : _4424;
    assign _125 = _4426;
    always @(posedge _386) begin
        if (_384)
            _916 <= _1549;
        else
            _916 <= _125;
    end
    assign f_multi_eff = _916 | _917;
    assign _1112 = f_chgmask1 & f_multi_eff;
    assign _1114 = _1112 == _1549;
    assign _1105 = _1057 == _1322;
    assign _1101 = _1057 == _1440;
    assign _1102 = _1101 & _1082;
    assign _1099 = _993 == _1053;
    assign _1103 = _1099 | _1102;
    assign _1106 = _992 ? _1105 : _1103;
    assign _896 = 16'b1010110011100001;
    assign _4431 = _897[10:10];
    assign _4430 = _897[12:12];
    assign _4432 = _4430 ^ _4431;
    assign _4429 = _897[13:13];
    assign _4433 = _4429 ^ _4432;
    assign _4428 = _897[15:15];
    assign _4434 = _4428 ^ _4433;
    assign _4427 = _897[14:0];
    assign _4435 = { _4427,
                     _4434 };
    assign _126 = _4435;
    always @(posedge _386) begin
        if (_384)
            _897 <= _896;
        else
            _897 <= _126;
    end
    assign _1096 = _897[3:0];
    assign _1098 = _1096 == _2494;
    assign _1107 = _1098 | _1106;
    assign _1094 = _1057 == _1322;
    assign _1090 = _1057 == _1440;
    assign _1091 = _1090 & _1082;
    assign _1088 = _993 == _1053;
    assign _1092 = _1088 | _1091;
    assign _1095 = _992 ? _1094 : _1092;
    assign _1086 = _1044 == _1322;
    assign _1081 = { _1340,
                     f_adjage1 };
    assign _1082 = _990 < _1081;
    assign _1076 = _1044 == _1440;
    assign _1083 = _1076 & _1082;
    assign _1074 = _993 == _1041;
    assign _1084 = _1074 | _1083;
    assign _1087 = _992 ? _1086 : _1084;
    assign _1073 = _930[104:103];
    always @* begin
        case (_1073)
        0:
            _1108 <= vdd;
        1:
            _1108 <= _1087;
        2:
            _1108 <= _1095;
        default:
            _1108 <= _1107;
        endcase
    end
    assign _4436 = _1460[1:0];
    assign _4437 = _2633 ? _4436 : _868;
    assign _127 = _4437;
    always @(posedge _386) begin
        if (_384)
            _868 <= _2855;
        else
            _868 <= _127;
    end
    assign _870 = _868 == _1541;
    assign _1072 = ~ _870;
    assign _1109 = _1072 | _1108;
    assign _4441 = _4116 ? _3983 : _4439;
    assign _4439 = _4082 ? _3983 : _862;
    assign _4442 = _1859 ? _4441 : _4439;
    assign _4444 = _4068 ? _1325 : _4442;
    assign _4446 = _3810 ? _1325 : _4444;
    assign _128 = _4446;
    always @(posedge _386) begin
        if (_384)
            _862 <= _1325;
        else
            _862 <= _128;
    end
    assign _4950 = _4465[7:0];
    assign _4951 = _4950 == _4749;
    assign _4916 = _4465[7:0];
    assign _4917 = _4916 + _4749;
    assign _4918 = { _1549,
                     _4917 };
    assign _4912 = 16'b1010000000000001;
    assign _4910 = _4904[15:1];
    assign _4911 = { _1325,
                     _4910 };
    assign _4913 = _4911 ^ _4912;
    assign _4907 = _4904[15:1];
    assign _4908 = { _1325,
                     _4907 };
    assign _4900 = _4894[15:1];
    assign _4901 = { _1325,
                     _4900 };
    assign _4903 = _4901 ^ _4912;
    assign _4897 = _4894[15:1];
    assign _4898 = { _1325,
                     _4897 };
    assign _4890 = _4884[15:1];
    assign _4891 = { _1325,
                     _4890 };
    assign _4893 = _4891 ^ _4912;
    assign _4887 = _4884[15:1];
    assign _4888 = { _1325,
                     _4887 };
    assign _4880 = _4874[15:1];
    assign _4881 = { _1325,
                     _4880 };
    assign _4883 = _4881 ^ _4912;
    assign _4877 = _4874[15:1];
    assign _4878 = { _1325,
                     _4877 };
    assign _4870 = _4864[15:1];
    assign _4871 = { _1325,
                     _4870 };
    assign _4873 = _4871 ^ _4912;
    assign _4867 = _4864[15:1];
    assign _4868 = { _1325,
                     _4867 };
    assign _4860 = _4854[15:1];
    assign _4861 = { _1325,
                     _4860 };
    assign _4863 = _4861 ^ _4912;
    assign _4857 = _4854[15:1];
    assign _4858 = { _1325,
                     _4857 };
    assign _4850 = _4844[15:1];
    assign _4851 = { _1325,
                     _4850 };
    assign _4853 = _4851 ^ _4912;
    assign _4847 = _4844[15:1];
    assign _4848 = { _1325,
                     _4847 };
    assign _4840 = _4834[15:1];
    assign _4841 = { _1325,
                     _4840 };
    assign _4843 = _4841 ^ _4912;
    assign _4837 = _4834[15:1];
    assign _4838 = { _1325,
                     _4837 };
    assign _4833 = { _1549,
                     _4749 };
    assign _4834 = _4465 ^ _4833;
    assign _4835 = _4834[0:0];
    assign _4844 = _4835 ? _4843 : _4838;
    assign _4845 = _4844[0:0];
    assign _4854 = _4845 ? _4853 : _4848;
    assign _4855 = _4854[0:0];
    assign _4864 = _4855 ? _4863 : _4858;
    assign _4865 = _4864[0:0];
    assign _4874 = _4865 ? _4873 : _4868;
    assign _4875 = _4874[0:0];
    assign _4884 = _4875 ? _4883 : _4878;
    assign _4885 = _4884[0:0];
    assign _4894 = _4885 ? _4893 : _4888;
    assign _4895 = _4894[0:0];
    assign _4904 = _4895 ? _4903 : _4898;
    assign _4905 = _4904[0:0];
    assign _4914 = _4905 ? _4913 : _4908;
    assign _4828 = 8'b00000111;
    assign _4825 = _4820[6:0];
    assign _4827 = { _4825,
                     _1325 };
    assign _4829 = _4827 ^ _4828;
    assign _4822 = _4820[6:0];
    assign _4824 = { _4822,
                     _1325 };
    assign _4815 = _4810[6:0];
    assign _4817 = { _4815,
                     _1325 };
    assign _4819 = _4817 ^ _4828;
    assign _4812 = _4810[6:0];
    assign _4814 = { _4812,
                     _1325 };
    assign _4805 = _4800[6:0];
    assign _4807 = { _4805,
                     _1325 };
    assign _4809 = _4807 ^ _4828;
    assign _4802 = _4800[6:0];
    assign _4804 = { _4802,
                     _1325 };
    assign _4795 = _4790[6:0];
    assign _4797 = { _4795,
                     _1325 };
    assign _4799 = _4797 ^ _4828;
    assign _4792 = _4790[6:0];
    assign _4794 = { _4792,
                     _1325 };
    assign _4785 = _4780[6:0];
    assign _4787 = { _4785,
                     _1325 };
    assign _4789 = _4787 ^ _4828;
    assign _4782 = _4780[6:0];
    assign _4784 = { _4782,
                     _1325 };
    assign _4775 = _4770[6:0];
    assign _4777 = { _4775,
                     _1325 };
    assign _4779 = _4777 ^ _4828;
    assign _4772 = _4770[6:0];
    assign _4774 = { _4772,
                     _1325 };
    assign _4765 = _4760[6:0];
    assign _4767 = { _4765,
                     _1325 };
    assign _4769 = _4767 ^ _4828;
    assign _4762 = _4760[6:0];
    assign _4764 = { _4762,
                     _1325 };
    assign _4755 = _4750[6:0];
    assign _4757 = { _4755,
                     _1325 };
    assign _4759 = _4757 ^ _4828;
    assign _4752 = _4750[6:0];
    assign _4754 = { _4752,
                     _1325 };
    always @(posedge _386) begin
        if (_384)
            _4748 <= _1549;
        else
            _4748 <= _4745;
    end
    assign _4468 = _848[2:2];
    assign _4749 = _4468 ? _4748 : f_eng_d;
    assign _4467 = _4465[7:0];
    assign _4750 = _4467 ^ _4749;
    assign _4751 = _4750[7:7];
    assign _4760 = _4751 ? _4759 : _4754;
    assign _4761 = _4760[7:7];
    assign _4770 = _4761 ? _4769 : _4764;
    assign _4771 = _4770[7:7];
    assign _4780 = _4771 ? _4779 : _4774;
    assign _4781 = _4780[7:7];
    assign _4790 = _4781 ? _4789 : _4784;
    assign _4791 = _4790[7:7];
    assign _4800 = _4791 ? _4799 : _4794;
    assign _4801 = _4800[7:7];
    assign _4810 = _4801 ? _4809 : _4804;
    assign _4811 = _4810[7:7];
    assign _4820 = _4811 ? _4819 : _4814;
    assign _4821 = _4820[7:7];
    assign _4830 = _4821 ? _4829 : _4824;
    assign _4831 = { _1549,
                     _4830 };
    assign _4461 = _4447 == _1541;
    assign _4464 = _4461 ? _1322 : _1440;
    assign _4922 = _4447 == _2855;
    assign _4924 = _4922 ? _1440 : _4464;
    assign _4920 = _4456 ? _4919 : _3753;
    assign _4925 = _4450 ? _4924 : _4920;
    assign _129 = _4925;
    always @(posedge _386) begin
        if (_384)
            _3753 <= _1440;
        else
            _3753 <= _129;
    end
    assign _4941 = _4456 ? _1325 : _4459;
    assign _4937 = f_w_rx_pin[2:2];
    assign _4935 = f_w_rx_op == _2855;
    assign _4936 = _1457 & _4935;
    assign _4938 = _4936 & _4937;
    assign _4933 = _4932 | _253;
    assign _4939 = _4933 | _4938;
    assign _4943 = _4939 ? _3983 : _4941;
    assign _4945 = _4450 ? _1325 : _4943;
    assign _130 = _4945;
    always @(posedge _386) begin
        if (_384)
            _4459 <= _1325;
        else
            _4459 <= _130;
    end
    assign _4465 = _4459 ? _4464 : _3753;
    always @* begin
        case (_4447)
        0:
            _4919 <= _4465;
        1:
            _4919 <= _4831;
        2:
            _4919 <= _4914;
        default:
            _4919 <= _4918;
        endcase
    end
    assign _4949 = _4919 == _1440;
    assign _4947 = _4447 == _1599;
    assign _4952 = _4947 ? _4951 : _4949;
    assign _4452 = f_act_en & _3944;
    always @(posedge _386) begin
        if (_384)
            _4455 <= _1325;
        else
            _4455 <= _4452;
    end
    assign _4451 = _848[2:2];
    assign _4456 = _4451 ? _4455 : f_eng_push;
    assign _4953 = _4456 ? _4952 : _858;
    assign _4447 = _848[1:0];
    assign _4449 = _4447 == _2855;
    assign _4450 = _2633 | _4449;
    assign _4955 = _4450 ? _1325 : _4953;
    assign _131 = _4955;
    always @(posedge _386) begin
        if (_384)
            _858 <= _1325;
        else
            _858 <= _131;
    end
    assign _4970 = _4962 ^ _4969;
    assign _4978 = _4970 & _4977;
    assign _4980 = _4978 == _1440;
    assign _4957 = ~ _4956;
    assign _4981 = _4957 & _4980;
    assign _4983 = _4981 ? _3983 : _855;
    assign _4984 = _1873 ? _4983 : _855;
    assign _4985 = _4116 ? _855 : _4984;
    assign _4986 = _1859 ? _4985 : _855;
    assign _4988 = _4068 ? _1325 : _4986;
    assign _4990 = _3810 ? _1325 : _4988;
    assign _132 = _4990;
    always @(posedge _386) begin
        if (_384)
            _855 <= _1325;
        else
            _855 <= _132;
    end
    assign _4994 = _1527[2:0];
    assign _4991 = _1597[3:0];
    assign _4993 = _4991 == _2418;
    assign _4995 = _4993 ? _4994 : _848;
    assign _4996 = _3994 ? _4995 : _848;
    assign _133 = _4996;
    always @(posedge _386) begin
        if (_384)
            _848 <= _1333;
        else
            _848 <= _133;
    end
    assign _849 = _848[1:0];
    assign _851 = _849 == _2855;
    assign _852 = ~ _851;
    assign _859 = _852 ? _858 : _855;
    assign _5004 = _332[1:1];
    assign _5005 = ~ _5004;
    assign _5000 = _1597[4:0];
    assign _5002 = _5000 == _3118;
    assign _4997 = _1597[5:5];
    assign _4999 = _4997 == _3983;
    assign _5003 = _4999 & _5002;
    assign _5006 = _5003 & _5005;
    assign _5007 = _5006 ? _1527 : _4976;
    assign _5008 = _4226 ? _5007 : _4976;
    assign _134 = _5008;
    always @(posedge _386) begin
        if (_384)
            _4976 <= _1549;
        else
            _4976 <= _134;
    end
    assign _5016 = _332[1:1];
    assign _5017 = ~ _5016;
    assign _5012 = _1597[4:0];
    assign _5014 = _5012 == _3124;
    assign _5009 = _1597[5:5];
    assign _5011 = _5009 == _3983;
    assign _5015 = _5011 & _5014;
    assign _5018 = _5015 & _5017;
    assign _5019 = _5018 ? _1527 : _4973;
    assign _5020 = _4226 ? _5019 : _4973;
    assign _135 = _5020;
    always @(posedge _386) begin
        if (_384)
            _4973 <= _1549;
        else
            _4973 <= _135;
    end
    assign _4977 = { _4973,
                     _4976 };
    assign _5028 = _332[1:1];
    assign _5029 = ~ _5028;
    assign _5024 = _1597[4:0];
    assign _5026 = _5024 == _3106;
    assign _5021 = _1597[5:5];
    assign _5023 = _5021 == _3983;
    assign _5027 = _5023 & _5026;
    assign _5030 = _5027 & _5029;
    assign _5031 = _5030 ? _1527 : _4968;
    assign _5032 = _4226 ? _5031 : _4968;
    assign _136 = _5032;
    always @(posedge _386) begin
        if (_384)
            _4968 <= _1549;
        else
            _4968 <= _136;
    end
    assign _5040 = _332[1:1];
    assign _5041 = ~ _5040;
    assign _5036 = _1597[4:0];
    assign _5038 = _5036 == _3112;
    assign _5033 = _1597[5:5];
    assign _5035 = _5033 == _3983;
    assign _5039 = _5035 & _5038;
    assign _5042 = _5039 & _5041;
    assign _5043 = _5042 ? _1527 : _4965;
    assign _5044 = _4226 ? _5043 : _4965;
    assign _137 = _5044;
    always @(posedge _386) begin
        if (_384)
            _4965 <= _1549;
        else
            _4965 <= _137;
    end
    assign _4969 = { _4965,
                     _4968 };
    assign _5083 = g_crc_0[31:16];
    assign _5084 = _5083 ^ _4969;
    assign _5085 = _5084 & _4977;
    assign _5087 = _5085 == _1440;
    assign _5058 = _4107 == _5057;
    assign _5059 = ~ _5058;
    assign _5061 = _5051 ? _5060 : g_crc_bad;
    assign _5062 = _1873 ? _5061 : g_crc_bad;
    assign _5063 = _4116 ? g_crc_bad : _5062;
    assign _5064 = _1859 ? _5063 : g_crc_bad;
    assign _5066 = _4068 ? _1325 : _5064;
    assign _138 = _5066;
    always @(posedge _386) begin
        if (_384)
            g_crc_bad <= _1325;
        else
            g_crc_bad <= _138;
    end
    assign _5060 = g_crc_bad | _5059;
    assign _5077 = ~ _5060;
    assign _5075 = 6'b000001;
    assign _5076 = g_left_0 == _5075;
    assign _5078 = _5076 ? _5077 : _845;
    assign _5079 = _5051 ? _5078 : _845;
    assign _5080 = _1873 ? _5079 : _845;
    assign _5081 = _4116 ? _845 : _5080;
    assign _5082 = _1859 ? _5081 : _845;
    assign _5070 = ~ _3810;
    assign _5068 = ~ _4068;
    assign _5067 = g_rx_push & _4956;
    assign _5069 = _5067 & _5068;
    assign _5071 = _5069 & _5070;
    assign _139 = _5071;
    always @(posedge _386) begin
        if (_384)
            g_resid_chk <= _1325;
        else
            g_resid_chk <= _139;
    end
    assign _5088 = g_resid_chk ? _5087 : _5082;
    assign _5090 = _4068 ? _1325 : _5088;
    assign _5092 = _3810 ? _1325 : _5090;
    assign _140 = _5092;
    always @(posedge _386) begin
        if (_384)
            _845 <= _1325;
        else
            _845 <= _140;
    end
    assign _5096 = _4059 ? _3983 : _5094;
    assign _5094 = _4025 ? _3983 : _837;
    assign _5097 = _2257 ? _5096 : _5094;
    assign _5099 = _4011 ? _1325 : _5097;
    assign _5101 = _3768 ? _1325 : _5099;
    assign _141 = _5101;
    always @(posedge _386) begin
        if (_384)
            _837 <= _1325;
        else
            _837 <= _141;
    end
    assign _5116 = _5108 ^ _5115;
    assign _5124 = _5116 & _5123;
    assign _5126 = _5124 == _1440;
    assign _5103 = ~ _5102;
    assign _5127 = _5103 & _5126;
    assign _5129 = _5127 ? _3983 : _834;
    assign _5130 = _2271 ? _5129 : _834;
    assign _5131 = _4059 ? _834 : _5130;
    assign _5132 = _2257 ? _5131 : _834;
    assign _5134 = _4011 ? _1325 : _5132;
    assign _5136 = _3768 ? _1325 : _5134;
    assign _142 = _5136;
    always @(posedge _386) begin
        if (_384)
            _834 <= _1325;
        else
            _834 <= _142;
    end
    assign _5144 = _332[0:0];
    assign _5145 = ~ _5144;
    assign _5140 = _1597[4:0];
    assign _5142 = _5140 == _3118;
    assign _5137 = _1597[5:5];
    assign _5139 = _5137 == _1325;
    assign _5143 = _5139 & _5142;
    assign _5146 = _5143 & _5145;
    assign _5147 = _5146 ? _1527 : _5122;
    assign _5148 = _4226 ? _5147 : _5122;
    assign _143 = _5148;
    always @(posedge _386) begin
        if (_384)
            _5122 <= _1549;
        else
            _5122 <= _143;
    end
    assign _5156 = _332[0:0];
    assign _5157 = ~ _5156;
    assign _5152 = _1597[4:0];
    assign _5154 = _5152 == _3124;
    assign _5149 = _1597[5:5];
    assign _5151 = _5149 == _1325;
    assign _5155 = _5151 & _5154;
    assign _5158 = _5155 & _5157;
    assign _5159 = _5158 ? _1527 : _5119;
    assign _5160 = _4226 ? _5159 : _5119;
    assign _144 = _5160;
    always @(posedge _386) begin
        if (_384)
            _5119 <= _1549;
        else
            _5119 <= _144;
    end
    assign _5123 = { _5119,
                     _5122 };
    assign _5168 = _332[0:0];
    assign _5169 = ~ _5168;
    assign _5164 = _1597[4:0];
    assign _5166 = _5164 == _3106;
    assign _5161 = _1597[5:5];
    assign _5163 = _5161 == _1325;
    assign _5167 = _5163 & _5166;
    assign _5170 = _5167 & _5169;
    assign _5171 = _5170 ? _1527 : _5114;
    assign _5172 = _4226 ? _5171 : _5114;
    assign _145 = _5172;
    always @(posedge _386) begin
        if (_384)
            _5114 <= _1549;
        else
            _5114 <= _145;
    end
    assign _5180 = _332[0:0];
    assign _5181 = ~ _5180;
    assign _5176 = _1597[4:0];
    assign _5178 = _5176 == _3112;
    assign _5173 = _1597[5:5];
    assign _5175 = _5173 == _1325;
    assign _5179 = _5175 & _5178;
    assign _5182 = _5179 & _5181;
    assign _5183 = _5182 ? _1527 : _5111;
    assign _5184 = _4226 ? _5183 : _5111;
    assign _146 = _5184;
    always @(posedge _386) begin
        if (_384)
            _5111 <= _1549;
        else
            _5111 <= _146;
    end
    assign _5115 = { _5111,
                     _5114 };
    assign _5223 = g_crc[31:16];
    assign _5224 = _5223 ^ _5115;
    assign _5225 = _5224 & _5123;
    assign _5227 = _5225 == _1440;
    assign _5198 = _4050 == _5197;
    assign _5199 = ~ _5198;
    assign _5201 = _5191 ? _5200 : g_crc_bad_0;
    assign _5202 = _2271 ? _5201 : g_crc_bad_0;
    assign _5203 = _4059 ? g_crc_bad_0 : _5202;
    assign _5204 = _2257 ? _5203 : g_crc_bad_0;
    assign _5206 = _4011 ? _1325 : _5204;
    assign _147 = _5206;
    always @(posedge _386) begin
        if (_384)
            g_crc_bad_0 <= _1325;
        else
            g_crc_bad_0 <= _147;
    end
    assign _5200 = g_crc_bad_0 | _5199;
    assign _5217 = ~ _5200;
    assign _5216 = g_left == _5075;
    assign _5218 = _5216 ? _5217 : _831;
    assign _5219 = _5191 ? _5218 : _831;
    assign _5220 = _2271 ? _5219 : _831;
    assign _5221 = _4059 ? _831 : _5220;
    assign _5222 = _2257 ? _5221 : _831;
    assign _5210 = ~ _3768;
    assign _5208 = ~ _4011;
    assign _5207 = g_rx_push_0 & _5102;
    assign _5209 = _5207 & _5208;
    assign _5211 = _5209 & _5210;
    assign _148 = _5211;
    always @(posedge _386) begin
        if (_384)
            g_resid_chk_0 <= _1325;
        else
            g_resid_chk_0 <= _148;
    end
    assign _5228 = g_resid_chk_0 ? _5227 : _5222;
    assign _5230 = _4011 ? _1325 : _5228;
    assign _5232 = _3768 ? _1325 : _5230;
    assign _149 = _5232;
    always @(posedge _386) begin
        if (_384)
            _831 <= _1325;
        else
            _831 <= _149;
    end
    assign _5234 = _3905 == _2469;
    assign _5235 = _5234 ? _1527 : _821;
    assign _5236 = _3903 ? _5235 : _821;
    assign _150 = _5236;
    always @(posedge _386) begin
        if (_384)
            _821 <= _1549;
        else
            _821 <= _150;
    end
    assign _822 = _821[6:0];
    assign _818 = f_rx_sr[7:1];
    assign _823 = _818 == _822;
    assign _816 = f_rx_sr[7:7];
    assign _814 = f_rx_sr[6:6];
    assign _812 = f_rx_sr[5:5];
    assign _810 = f_rx_sr[4:4];
    assign _808 = f_rx_sr[3:3];
    assign _806 = f_rx_sr[2:2];
    assign _804 = f_rx_sr[1:1];
    assign _803 = f_rx_sr[0:0];
    assign _805 = _803 ^ _804;
    assign _807 = _805 ^ _806;
    assign _809 = _807 ^ _808;
    assign _811 = _809 ^ _810;
    assign _813 = _811 ^ _812;
    assign _815 = _813 ^ _814;
    assign f_flag6 = _815 ^ _816;
    assign _801 = 6'b100000;
    assign _5275 = f_rx_used + _5075;
    assign _5273 = f_rx_used - _5075;
    assign _5276 = _2985 ? _5275 : _5273;
    assign _5269 = f_rx_rc - _5075;
    assign _5270 = _3004 ? _5269 : f_rx_rc;
    assign _5265 = ~ _253;
    assign _5258 = ~ f_eng_push;
    assign _5259 = _4932 & _5258;
    assign _5247 = _4932 & f_eng_push;
    assign _5246 = _5245 | _4932;
    assign _5248 = _3865 ? _5247 : _5246;
    assign _5241 = ~ _3865;
    assign _5242 = _5241 & _4932;
    assign _5249 = f_eng_wait ? _5248 : _5242;
    assign _5238 = ~ f_eng_push;
    assign _5237 = ~ f_eng_wait;
    assign _5239 = _5237 & _5238;
    assign _5240 = _253 | _5239;
    assign _5251 = _5240 ? _1325 : _5249;
    assign _151 = _5251;
    always @(posedge _386) begin
        if (_384)
            _5245 <= _1325;
        else
            _5245 <= _151;
    end
    assign _5260 = _5245 | _5259;
    assign _5257 = f_eng_wait & _3865;
    assign _5261 = _5257 & _5260;
    assign _5254 = ~ f_eng_push;
    assign _5255 = _5254 | _3865;
    assign _4928 = f_w_rx_pin[1:1];
    assign _4926 = ~ f_entry_now;
    assign _4927 = _3843 & _4926;
    assign _4929 = _4927 & _4928;
    always @(posedge _386) begin
        if (_384)
            _4932 <= _1325;
        else
            _4932 <= _4929;
    end
    assign _5252 = ~ f_eng_wait;
    assign _5253 = _5252 & _4932;
    assign _5256 = _5253 & _5255;
    assign _5262 = _5256 | _5261;
    assign _152 = _5262;
    assign _5266 = _152 & _5265;
    assign _5264 = ~ _5263;
    assign _5267 = _5264 | _5266;
    assign _5278 = _5267 ? _5277 : _5270;
    always @(posedge _386) begin
        if (_384)
            _5281 <= _7946;
        else
            _5281 <= _5278;
    end
    assign f_rx_rc = _5281;
    assign _3002 = f_rx_rc == _7946;
    assign _3003 = ~ _3002;
    assign _5283 = _1511 == _3730;
    assign _4302 = _1498 & _1503;
    assign _4303 = _4302 & _1508;
    assign _5284 = _4303 & _5283;
    assign _5287 = _5284 ? _3983 : _1325;
    assign _154 = _5287;
    always @(posedge _386) begin
        if (_384)
            _3000 <= _1325;
        else
            _3000 <= _154;
    end
    assign _3004 = _3000 & _3003;
    assign _2984 = ~ _253;
    assign _2982 = ~ _802;
    assign _5294 = ~ _5293;
    assign _5290 = f_eng_wait | f_eng_push;
    assign _5288 = _3796 | _3799;
    assign _5289 = _3760 | _5288;
    assign _5291 = _5289 | _5290;
    assign _5295 = _5291 & _5294;
    assign f_rx_push = _5295;
    assign _2983 = f_rx_push & _2982;
    assign _2985 = _2983 & _2984;
    assign _5271 = _2985 ^ _3004;
    assign _5277 = _5271 ? _5276 : f_rx_used;
    assign _5296 = _253 ? _5270 : _5277;
    always @(posedge _386) begin
        if (_384)
            _5299 <= _7946;
        else
            _5299 <= _5296;
    end
    assign f_rx_used = _5299;
    assign _802 = f_rx_used == _801;
    assign _798 = f_rx_sr[0:0];
    assign _5319 = f_tx_sr[7:1];
    assign _5320 = { vdd,
                     _5319 };
    assign _5315 = f_tx_sr[7:4];
    assign _5316 = { _2418,
                     _5315 };
    assign _5312 = f_tx_sr[7:2];
    assign _5313 = { _1599,
                     _5312 };
    assign _5309 = f_tx_sr[7:1];
    assign _5310 = { vdd,
                     _5309 };
    assign _2710 = f_w_rx_pin[1:0];
    assign _2703 = f_w_rx_op == _2855;
    assign _2711 = _2703 ? _2710 : _2855;
    always @* begin
        case (_2711)
        0:
            _5318 <= _5310;
        1:
            _5318 <= _5313;
        2:
            _5318 <= _5316;
        default:
            _5318 <= _1547;
        endcase
    end
    assign _5321 = f_entry_now ? _5320 : _5318;
    assign _5307 = _4745[7:7];
    assign _5306 = _4745[6:6];
    assign _5305 = _4745[5:5];
    assign _5304 = _4745[4:4];
    assign _5303 = _4745[3:3];
    assign _5302 = _4745[2:2];
    assign _5301 = _4745[1:1];
    assign _5300 = _4745[0:0];
    assign _5308 = { _5300,
                     _5301,
                     _5302,
                     _5303,
                     _5304,
                     _5305,
                     _5306,
                     _5307 };
    assign _4745 = f_tx_empty ? _1547 : _4743;
    always @* begin
        case (f_a_tx_op)
        0:
            _5322 <= f_tx_sr;
        1:
            _5322 <= _4745;
        2:
            _5322 <= _5308;
        default:
            _5322 <= _5321;
        endcase
    end
    assign _5323 = f_act_en ? _5322 : f_tx_sr;
    assign _157 = _5323;
    always @(posedge _386) begin
        if (_384)
            f_tx_sr <= _1549;
        else
            f_tx_sr <= _157;
    end
    assign _794 = f_tx_sr[0:0];
    assign _5325 = 8'b00001000;
    assign _5328 = _3905 == _2418;
    assign _5329 = _5328 ? _1527 : _5326;
    assign _5330 = _3903 ? _5329 : _5326;
    assign _158 = _5330;
    always @(posedge _386) begin
        if (_384)
            _5326 <= _5325;
        else
            _5326 <= _158;
    end
    assign _5351 = _788 + _2712;
    assign _5335 = _3905 == _2424;
    assign _5336 = _5335 ? _1527 : _5333;
    assign _5337 = _3903 ? _5336 : _5333;
    assign _159 = _5337;
    always @(posedge _386) begin
        if (_384)
            _5333 <= _4828;
        else
            _5333 <= _159;
    end
    assign _5349 = _1460[7:7];
    assign _5352 = _5349 ? _5351 : _5333;
    assign _5348 = _788 - _2712;
    assign _5344 = _2664[30:29];
    assign _5343 = _532[30:29];
    assign _5345 = _1996 ? _5344 : _5343;
    assign _5341 = _950[99:98];
    assign _5340 = _940[99:98];
    assign _5339 = _930[99:98];
    assign _5338 = _409[99:98];
    always @* begin
        case (f_winner)
        0:
            _5342 <= _5338;
        1:
            _5342 <= _5339;
        2:
            _5342 <= _5340;
        default:
            _5342 <= _5341;
        endcase
    end
    assign _5346 = f_entry_now ? _5345 : _5342;
    always @* begin
        case (_5346)
        0:
            _5353 <= _788;
        1:
            _5353 <= _5348;
        2:
            _5353 <= _5352;
        default:
            _5353 <= _5326;
        endcase
    end
    assign _5354 = f_act_en ? _5353 : _788;
    assign _160 = _5354;
    always @(posedge _386) begin
        if (_384)
            _788 <= _1549;
        else
            _788 <= _160;
    end
    assign _790 = _788 == _1549;
    assign f_tx_head_mark = _4742[8:8];
    assign _5361 = ~ f_tx_empty;
    assign _5363 = _5361 & f_tx_head_mark;
    assign _5358 = f_a_tx_op == _1541;
    assign _5356 = f_a_tx_op == _1540;
    assign _5359 = _5356 | _5358;
    assign _5360 = f_act_en & _5359;
    assign _5364 = _5360 ? _5363 : f_tx_last;
    assign _161 = _5364;
    always @(posedge _386) begin
        if (_384)
            f_tx_last <= _1325;
        else
            f_tx_last <= _161;
    end
    assign _1065 = _930[62:62];
    assign _1064 = _1062 == _2494;
    assign _1066 = _1064 & _1065;
    assign _1067 = _1066 & f_tx_last;
    assign _1068 = ~ _1067;
    assign _1062 = _930[61:58];
    always @* begin
        case (_1062)
        0:
            _1069 <= _1068;
        1:
            _1069 <= _790;
        2:
            _1069 <= _794;
        3:
            _1069 <= _798;
        4:
            _1069 <= f_tx_empty;
        5:
            _1069 <= _802;
        6:
            _1069 <= f_flag6;
        7:
            _1069 <= _823;
        8:
            _1069 <= _828;
        9:
            _1069 <= _831;
        10:
            _1069 <= _834;
        11:
            _1069 <= _837;
        12:
            _1069 <= _842;
        13:
            _1069 <= _845;
        14:
            _1069 <= _859;
        default:
            _1069 <= _862;
        endcase
    end
    assign _1070 = _1069 ^ _1065;
    assign _1057 = _930[57:42];
    assign _1059 = _1057 == _1322;
    assign _1048 = _994[57:42];
    assign _1049 = { gnd,
                     _1048 };
    assign _1050 = _1049 + _1037;
    always @(posedge _386) begin
        if (_384)
            _1053 <= _1395;
        else
            _1053 <= _1050;
    end
    assign _1054 = _1053 < _993;
    assign _1055 = ~ _1054;
    assign _1044 = _930[41:26];
    assign _1046 = _1044 == _1440;
    assign _1037 = { _1379,
                     _1036 };
    assign _995 = _994[41:26];
    assign _996 = { gnd,
                    _995 };
    assign _1038 = _996 + _1037;
    always @(posedge _386) begin
        if (_384)
            _1041 <= _1395;
        else
            _1041 <= _1038;
    end
    assign _993 = { gnd,
                    _990 };
    assign _1042 = _993 < _1041;
    assign _1043 = ~ _1042;
    assign _1047 = _1043 | _1046;
    assign _1056 = _1047 & _1055;
    assign _5387 = { _1340,
                     _5386 };
    assign _5381 = _459 + _7531;
    assign _5377 = _459 == _1322;
    assign _5378 = ~ _5377;
    assign _5379 = f_tick & _5378;
    assign _5382 = _5379 ? _5381 : _459;
    assign _5374 = f_a_rst[2:2];
    assign _5375 = f_act_en & _5374;
    assign _5388 = _5375 ? _5387 : _5382;
    assign _5390 = _2633 ? _1440 : _5388;
    assign _162 = _5390;
    always @(posedge _386) begin
        if (_384)
            _459 <= _1440;
        else
            _459 <= _162;
    end
    assign _1301 = _1271[0:0];
    assign _1303 = _1301 ? _743 : _1333;
    assign _1298 = _1271[1:1];
    assign _1300 = _1298 ? _717 : _1333;
    assign _1304 = _1300 < _1303;
    assign _1305 = _1304 ? _1303 : _1300;
    assign _1293 = _1271[2:2];
    assign _1295 = _1293 ? _689 : _1333;
    assign _1290 = _1271[3:3];
    assign _1292 = _1290 ? _663 : _1333;
    assign _1296 = _1292 < _1295;
    assign _1297 = _1296 ? _1295 : _1292;
    assign _1306 = _1297 < _1305;
    assign _1307 = _1306 ? _1305 : _1297;
    assign _1283 = _1271[4:4];
    assign _1285 = _1283 ? _633 : _1333;
    assign _1280 = _1271[5:5];
    assign _1282 = _1280 ? _607 : _1333;
    assign _1286 = _1282 < _1285;
    assign _1287 = _1286 ? _1285 : _1282;
    assign _1275 = _1271[6:6];
    assign _1277 = _1275 ? _579 : _1333;
    assign _1270 = _509[511:400];
    assign _1271 = _1270[23:16];
    assign _1272 = _1271[7:7];
    assign _1274 = _1272 ? _553 : _1333;
    assign _1278 = _1274 < _1277;
    assign _1279 = _1278 ? _1277 : _1274;
    assign _1288 = _1279 < _1287;
    assign _1289 = _1288 ? _1287 : _1279;
    assign _1308 = _1289 < _1307;
    assign _1309 = _1308 ? _1307 : _1289;
    always @(posedge _386) begin
        if (_384)
            f_adjage3 <= _1333;
        else
            f_adjage3 <= _1309;
    end
    assign _1174 = _1144[0:0];
    assign _1176 = _1174 ? _743 : _1333;
    assign _1171 = _1144[1:1];
    assign _1173 = _1171 ? _717 : _1333;
    assign _1177 = _1173 < _1176;
    assign _1178 = _1177 ? _1176 : _1173;
    assign _1166 = _1144[2:2];
    assign _1168 = _1166 ? _689 : _1333;
    assign _1163 = _1144[3:3];
    assign _1165 = _1163 ? _663 : _1333;
    assign _1169 = _1165 < _1168;
    assign _1170 = _1169 ? _1168 : _1165;
    assign _1179 = _1170 < _1178;
    assign _1180 = _1179 ? _1178 : _1170;
    assign _1156 = _1144[4:4];
    assign _1158 = _1156 ? _633 : _1333;
    assign _1153 = _1144[5:5];
    assign _1155 = _1153 ? _607 : _1333;
    assign _1159 = _1155 < _1158;
    assign _1160 = _1159 ? _1158 : _1155;
    assign _1148 = _1144[6:6];
    assign _1150 = _1148 ? _579 : _1333;
    assign _1140 = _509[399:288];
    assign _1144 = _1140[23:16];
    assign _1145 = _1144[7:7];
    assign _1147 = _1145 ? _553 : _1333;
    assign _1151 = _1147 < _1150;
    assign _1152 = _1151 ? _1150 : _1147;
    assign _1161 = _1152 < _1160;
    assign _1162 = _1161 ? _1160 : _1152;
    assign _1181 = _1162 < _1180;
    assign _1182 = _1181 ? _1180 : _1162;
    always @(posedge _386) begin
        if (_384)
            f_adjage2 <= _1333;
        else
            f_adjage2 <= _1182;
    end
    assign _1028 = _998[0:0];
    assign _1030 = _1028 ? _743 : _1333;
    assign _1025 = _998[1:1];
    assign _1027 = _1025 ? _717 : _1333;
    assign _1031 = _1027 < _1030;
    assign _1032 = _1031 ? _1030 : _1027;
    assign _1020 = _998[2:2];
    assign _1022 = _1020 ? _689 : _1333;
    assign _1017 = _998[3:3];
    assign _1019 = _1017 ? _663 : _1333;
    assign _1023 = _1019 < _1022;
    assign _1024 = _1023 ? _1022 : _1019;
    assign _1033 = _1024 < _1032;
    assign _1034 = _1033 ? _1032 : _1024;
    assign _1010 = _998[4:4];
    assign _1012 = _1010 ? _633 : _1333;
    assign _1007 = _998[5:5];
    assign _1009 = _1007 ? _607 : _1333;
    assign _1013 = _1009 < _1012;
    assign _1014 = _1013 ? _1012 : _1009;
    assign _1002 = _998[6:6];
    assign _1004 = _1002 ? _579 : _1333;
    assign _994 = _509[287:176];
    assign _998 = _994[23:16];
    assign _999 = _998[7:7];
    assign _1001 = _999 ? _553 : _1333;
    assign _1005 = _1001 < _1004;
    assign _1006 = _1005 ? _1004 : _1001;
    assign _1015 = _1006 < _1014;
    assign _1016 = _1015 ? _1014 : _1006;
    assign _1035 = _1016 < _1034;
    assign _1036 = _1035 ? _1034 : _1016;
    always @(posedge _386) begin
        if (_384)
            f_adjage1 <= _1333;
        else
            f_adjage1 <= _1036;
    end
    assign _741 = { _2855,
                    f_tick };
    assign _738 = f_tage0 + _3706;
    assign _5392 = _393 == _1541;
    assign _5394 = _5392 ? _1333 : f_tage0;
    assign _5391 = _393 == _1540;
    assign _5395 = _5391 ? _742 : _5394;
    assign _163 = _5395;
    always @(posedge _386) begin
        if (_384)
            f_tage0 <= _1333;
        else
            f_tage0 <= _163;
    end
    assign _733 = f_tage0 == _3742;
    assign _734 = ~ _733;
    assign _728 = f_changed[0:0];
    assign _735 = _728 & _734;
    assign _736 = _735 & f_tick;
    assign _739 = _736 ? _738 : f_tage0;
    assign _725 = f_changed[0:0];
    assign _726 = ~ _725;
    assign _724 = f_chg_now[0:0];
    assign _727 = _724 & _726;
    assign _742 = _727 ? _741 : _739;
    assign _721 = f_changed_all[0:0];
    assign _722 = f_in_fetch & _721;
    assign _743 = _722 ? _742 : _1333;
    assign _719 = _514[0:0];
    assign _744 = _719 ? _743 : _1333;
    assign _715 = { _2855,
                    f_tick };
    assign _712 = f_tage1 + _3706;
    assign _5397 = _393 == _1541;
    assign _5399 = _5397 ? _1333 : f_tage1;
    assign _5396 = _393 == _1540;
    assign _5400 = _5396 ? _716 : _5399;
    assign _164 = _5400;
    always @(posedge _386) begin
        if (_384)
            f_tage1 <= _1333;
        else
            f_tage1 <= _164;
    end
    assign _707 = f_tage1 == _3742;
    assign _708 = ~ _707;
    assign _702 = f_changed[1:1];
    assign _709 = _702 & _708;
    assign _710 = _709 & f_tick;
    assign _713 = _710 ? _712 : f_tage1;
    assign _699 = f_changed[1:1];
    assign _700 = ~ _699;
    assign _698 = f_chg_now[1:1];
    assign _701 = _698 & _700;
    assign _716 = _701 ? _715 : _713;
    assign _695 = f_changed_all[1:1];
    assign _696 = f_in_fetch & _695;
    assign _717 = _696 ? _716 : _1333;
    assign _693 = _514[1:1];
    assign _718 = _693 ? _717 : _1333;
    assign _745 = _718 < _744;
    assign _746 = _745 ? _744 : _718;
    assign _687 = { _2855,
                    f_tick };
    assign _684 = f_tage2 + _3706;
    assign _5402 = _393 == _1541;
    assign _5404 = _5402 ? _1333 : f_tage2;
    assign _5401 = _393 == _1540;
    assign _5405 = _5401 ? _688 : _5404;
    assign _165 = _5405;
    always @(posedge _386) begin
        if (_384)
            f_tage2 <= _1333;
        else
            f_tage2 <= _165;
    end
    assign _679 = f_tage2 == _3742;
    assign _680 = ~ _679;
    assign _674 = f_changed[2:2];
    assign _681 = _674 & _680;
    assign _682 = _681 & f_tick;
    assign _685 = _682 ? _684 : f_tage2;
    assign _671 = f_changed[2:2];
    assign _672 = ~ _671;
    assign _670 = f_chg_now[2:2];
    assign _673 = _670 & _672;
    assign _688 = _673 ? _687 : _685;
    assign _667 = f_changed_all[2:2];
    assign _668 = f_in_fetch & _667;
    assign _689 = _668 ? _688 : _1333;
    assign _665 = _514[2:2];
    assign _690 = _665 ? _689 : _1333;
    assign _661 = { _2855,
                    f_tick };
    assign _658 = f_tage3 + _3706;
    assign _5407 = _393 == _1541;
    assign _5409 = _5407 ? _1333 : f_tage3;
    assign _5406 = _393 == _1540;
    assign _5410 = _5406 ? _662 : _5409;
    assign _166 = _5410;
    always @(posedge _386) begin
        if (_384)
            f_tage3 <= _1333;
        else
            f_tage3 <= _166;
    end
    assign _653 = f_tage3 == _3742;
    assign _654 = ~ _653;
    assign _648 = f_changed[3:3];
    assign _655 = _648 & _654;
    assign _656 = _655 & f_tick;
    assign _659 = _656 ? _658 : f_tage3;
    assign _645 = f_changed[3:3];
    assign _646 = ~ _645;
    assign _644 = f_chg_now[3:3];
    assign _647 = _644 & _646;
    assign _662 = _647 ? _661 : _659;
    assign _641 = f_changed_all[3:3];
    assign _642 = f_in_fetch & _641;
    assign _663 = _642 ? _662 : _1333;
    assign _639 = _514[3:3];
    assign _664 = _639 ? _663 : _1333;
    assign _691 = _664 < _690;
    assign _692 = _691 ? _690 : _664;
    assign _747 = _692 < _746;
    assign _748 = _747 ? _746 : _692;
    assign _631 = { _2855,
                    f_tick };
    assign _628 = f_tage4 + _3706;
    assign _5412 = _393 == _1541;
    assign _5414 = _5412 ? _1333 : f_tage4;
    assign _5411 = _393 == _1540;
    assign _5415 = _5411 ? _632 : _5414;
    assign _167 = _5415;
    always @(posedge _386) begin
        if (_384)
            f_tage4 <= _1333;
        else
            f_tage4 <= _167;
    end
    assign _623 = f_tage4 == _3742;
    assign _624 = ~ _623;
    assign _618 = f_changed[4:4];
    assign _625 = _618 & _624;
    assign _626 = _625 & f_tick;
    assign _629 = _626 ? _628 : f_tage4;
    assign _615 = f_changed[4:4];
    assign _616 = ~ _615;
    assign _614 = f_chg_now[4:4];
    assign _617 = _614 & _616;
    assign _632 = _617 ? _631 : _629;
    assign _611 = f_changed_all[4:4];
    assign _612 = f_in_fetch & _611;
    assign _633 = _612 ? _632 : _1333;
    assign _609 = _514[4:4];
    assign _634 = _609 ? _633 : _1333;
    assign _605 = { _2855,
                    f_tick };
    assign _602 = f_tage5 + _3706;
    assign _5417 = _393 == _1541;
    assign _5419 = _5417 ? _1333 : f_tage5;
    assign _5416 = _393 == _1540;
    assign _5420 = _5416 ? _606 : _5419;
    assign _168 = _5420;
    always @(posedge _386) begin
        if (_384)
            f_tage5 <= _1333;
        else
            f_tage5 <= _168;
    end
    assign _597 = f_tage5 == _3742;
    assign _598 = ~ _597;
    assign _592 = f_changed[5:5];
    assign _599 = _592 & _598;
    assign _600 = _599 & f_tick;
    assign _603 = _600 ? _602 : f_tage5;
    assign _589 = f_changed[5:5];
    assign _590 = ~ _589;
    assign _588 = f_chg_now[5:5];
    assign _591 = _588 & _590;
    assign _606 = _591 ? _605 : _603;
    assign _585 = f_changed_all[5:5];
    assign _586 = f_in_fetch & _585;
    assign _607 = _586 ? _606 : _1333;
    assign _583 = _514[5:5];
    assign _608 = _583 ? _607 : _1333;
    assign _635 = _608 < _634;
    assign _636 = _635 ? _634 : _608;
    assign _577 = { _2855,
                    f_tick };
    assign _574 = f_tage6 + _3706;
    assign _5422 = _393 == _1541;
    assign _5424 = _5422 ? _1333 : f_tage6;
    assign _5421 = _393 == _1540;
    assign _5425 = _5421 ? _578 : _5424;
    assign _169 = _5425;
    always @(posedge _386) begin
        if (_384)
            f_tage6 <= _1333;
        else
            f_tage6 <= _169;
    end
    assign _569 = f_tage6 == _3742;
    assign _570 = ~ _569;
    assign _564 = f_changed[6:6];
    assign _571 = _564 & _570;
    assign _572 = _571 & f_tick;
    assign _575 = _572 ? _574 : f_tage6;
    assign _561 = f_changed[6:6];
    assign _562 = ~ _561;
    assign _560 = f_chg_now[6:6];
    assign _563 = _560 & _562;
    assign _578 = _563 ? _577 : _575;
    assign _557 = f_changed_all[6:6];
    assign _558 = f_in_fetch & _557;
    assign _579 = _558 ? _578 : _1333;
    assign _555 = _514[6:6];
    assign _580 = _555 ? _579 : _1333;
    assign _551 = { _2855,
                    f_tick };
    assign _548 = f_tage7 + _3706;
    assign _5427 = _393 == _1541;
    assign _5429 = _5427 ? _1333 : f_tage7;
    assign _5426 = _393 == _1540;
    assign _5430 = _5426 ? _552 : _5429;
    assign _170 = _5430;
    always @(posedge _386) begin
        if (_384)
            f_tage7 <= _1333;
        else
            f_tage7 <= _170;
    end
    assign _529 = f_tage7 == _3742;
    assign _530 = ~ _529;
    assign _524 = f_changed[7:7];
    assign _531 = _524 & _530;
    assign _546 = _531 & f_tick;
    assign _549 = _546 ? _548 : f_tage7;
    assign _521 = f_changed[7:7];
    assign _522 = ~ _521;
    assign _520 = f_chg_now[7:7];
    assign _523 = _520 & _522;
    assign _552 = _523 ? _551 : _549;
    assign _517 = f_changed_all[7:7];
    assign _518 = f_in_fetch & _517;
    assign _553 = _518 ? _552 : _1333;
    assign _5437 = f_shadow0[63:0];
    assign _5436 = _407[63:0];
    assign _5438 = _2648 ? _5437 : _5436;
    assign _5435 = f_shadow0[127:64];
    assign _5439 = { _5435,
                     _5438 };
    assign _5433 = f_beat_r == _3706;
    assign _5434 = _5433 ? _359 : _407;
    assign _5440 = _472 ? _5439 : _5434;
    assign _5431 = _393 == _1540;
    assign _5441 = _5431 ? _5440 : _407;
    assign _171 = _5441;
    always @(posedge _386) begin
        if (_384)
            _407 <= _1615;
        else
            _407 <= _171;
    end
    assign _502 = f_beat_r == _3706;
    assign _503 = f_in_fetch & _502;
    assign _504 = _503 ? _359 : _407;
    assign _508 = _472 ? f_shadow0 : _504;
    assign _5442 = f_pf_got[1:0];
    assign _5444 = _5442 == _1540;
    assign _5445 = f_pf_infl & _5444;
    assign _5446 = _5445 ? _359 : f_shadow1;
    assign _172 = _5446;
    always @(posedge _386) begin
        if (_384)
            f_shadow1 <= _1615;
        else
            f_shadow1 <= _172;
    end
    assign _5449 = f_beat_r == _3712;
    assign _5450 = _5449 ? _359 : _404;
    assign _5451 = _472 ? f_shadow1 : _5450;
    assign _5447 = _393 == _1540;
    assign _5452 = _5447 ? _5451 : _404;
    assign _173 = _5452;
    always @(posedge _386) begin
        if (_384)
            _404 <= _1615;
        else
            _404 <= _173;
    end
    assign _494 = f_beat_r == _3712;
    assign _495 = f_in_fetch & _494;
    assign _496 = _495 ? _359 : _404;
    assign _500 = _472 ? f_shadow1 : _496;
    assign _5453 = f_pf_got[1:0];
    assign _5455 = _5453 == _1541;
    assign _5456 = f_pf_infl & _5455;
    assign _5457 = _5456 ? _359 : f_shadow2;
    assign _174 = _5457;
    always @(posedge _386) begin
        if (_384)
            f_shadow2 <= _1615;
        else
            f_shadow2 <= _174;
    end
    assign _5460 = f_beat_r == _3718;
    assign _5461 = _5460 ? _359 : _401;
    assign _5462 = _472 ? f_shadow2 : _5461;
    assign _5458 = _393 == _1540;
    assign _5463 = _5458 ? _5462 : _401;
    assign _175 = _5463;
    always @(posedge _386) begin
        if (_384)
            _401 <= _1615;
        else
            _401 <= _175;
    end
    assign _486 = f_beat_r == _3718;
    assign _487 = f_in_fetch & _486;
    assign _488 = _487 ? _359 : _401;
    assign _492 = _472 ? f_shadow2 : _488;
    assign _5464 = f_pf_got[1:0];
    assign _5466 = _5464 == _1599;
    assign _5467 = f_pf_infl & _5466;
    assign _5468 = _5467 ? _359 : f_shadow3;
    assign _176 = _5468;
    always @(posedge _386) begin
        if (_384)
            f_shadow3 <= _1615;
        else
            f_shadow3 <= _176;
    end
    assign _483 = f_pf_infl ? _359 : f_shadow3;
    assign _474 = f_beat_r == _3724;
    assign _475 = f_in_fetch & _474;
    assign _476 = _475 ? _359 : _398;
    assign _484 = _472 ? _483 : _476;
    assign _509 = { _484,
                    _492,
                    _500,
                    _508 };
    assign _510 = _509[175:64];
    assign _514 = _510[23:16];
    assign _515 = _514[7:7];
    assign _554 = _515 ? _553 : _1333;
    assign _581 = _554 < _580;
    assign _582 = _581 ? _580 : _554;
    assign _637 = _582 < _636;
    assign _638 = _637 ? _636 : _582;
    assign _749 = _638 < _748;
    assign _750 = _749 ? _748 : _638;
    always @(posedge _386) begin
        if (_384)
            f_adjage0 <= _1333;
        else
            f_adjage0 <= _750;
    end
    always @* begin
        case (f_winner)
        0:
            _5384 <= f_adjage0;
        1:
            _5384 <= f_adjage1;
        2:
            _5384 <= f_adjage2;
        default:
            _5384 <= f_adjage3;
        endcase
    end
    assign _5386 = f_entry_now ? _1333 : _5384;
    assign _7464 = { _1340,
                     _5386 };
    assign _7461 = _456 + _7531;
    assign _7457 = _456 == _1322;
    assign _7458 = ~ _7457;
    assign _543 = 9'b111111111;
    assign _544 = _536 == _543;
    assign _541 = 6'b111111;
    assign _540 = _536[5:0];
    assign _542 = _540 == _541;
    assign _5469 = 9'b000000001;
    assign _5470 = _536 + _5469;
    assign _5472 = _2633 ? _1608 : _5470;
    assign _177 = _5472;
    always @(posedge _386) begin
        if (_384)
            _536 <= _1608;
        else
            _536 <= _177;
    end
    assign _537 = _536[2:0];
    assign _539 = _537 == _3742;
    assign _533 = _532[63:62];
    always @* begin
        case (_533)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _539;
        2:
            f_tick <= _542;
        default:
            f_tick <= _544;
        endcase
    end
    assign _7459 = f_tick & _7458;
    assign _7462 = _7459 ? _7461 : _456;
    assign _5478 = f_pf_got + _3706;
    assign _5479 = f_pf_infl ? _5478 : f_pf_got;
    assign _5481 = _4416 ? _1333 : _5479;
    assign _5482 = _5476 ? _1333 : _5481;
    assign _178 = _5482;
    always @(posedge _386) begin
        if (_384)
            f_pf_got <= _1333;
        else
            f_pf_got <= _178;
    end
    assign _7449 = f_pf_got[1:0];
    assign _7451 = _7449 == _2855;
    assign _7438 = _1996 & f_fetch_rd;
    assign _2578 = f_pf_n[2:2];
    assign _2579 = ~ _2578;
    assign _2573 = ~ _2563;
    assign _2570 = f_pkt_tx_req1 | _2551;
    assign _2571 = ~ _2570;
    assign _2567 = f_pkt_tx_req0 | _2525;
    assign _2568 = ~ _2567;
    assign _7434 = f_pkt_gh & _5967;
    assign _7432 = f_pkt_g1 & _2551;
    assign _2521 = ~ _2520;
    assign _2516 = ~ _2515;
    assign _5492 = _5490 ? _3983 : _2509;
    assign _5494 = _5488 ? _1325 : _5492;
    assign _179 = _5494;
    always @(posedge _386) begin
        if (_384)
            _2509 <= _1325;
        else
            _2509 <= _179;
    end
    assign _2505 = ~ _2063;
    assign _2511 = _2090 | _2059;
    assign _7409 = ~ _1664;
    assign _7410 = _1662 & _7409;
    assign _7411 = _7410 | _1926;
    assign _7414 = _7411 ? _1540 : _1541;
    assign _7402 = ~ _1948;
    assign _7403 = _1940 & _7402;
    assign _7404 = _842 | _7403;
    assign _7405 = _7404 | _7394;
    assign _7407 = _7405 ? _1541 : _7401;
    assign _7388 = g_run_0 + _3706;
    assign _7385 = g_run_0 + _3706;
    assign _7381 = vdd == g_last_0;
    assign _7379 = g_run_0 == _1333;
    assign _7380 = ~ _7379;
    assign _7382 = _7380 & _7381;
    assign _7386 = _7382 ? _7385 : _3706;
    assign _7377 = _1863 == _1541;
    assign _7389 = _7377 ? _7388 : _7386;
    assign _7390 = _7389 == _1870;
    assign _7371 = g_run_0 + _3706;
    assign _7367 = gnd == g_last_0;
    assign _7365 = g_run_0 == _1333;
    assign _7366 = ~ _7365;
    assign _7368 = _7366 & _7367;
    assign _7372 = _7368 ? _7371 : _3706;
    assign _7363 = _1863 == _1541;
    assign _7374 = _7363 ? _1333 : _7372;
    assign _7375 = _7374 == _1870;
    assign _7391 = _4107 ? _7390 : _7375;
    assign _7392 = _1866 & _7391;
    assign _7393 = ~ _7392;
    assign _7359 = g_left_0 == _5075;
    assign _7357 = g_left_0 == _7946;
    assign _7360 = _5051 ? _7359 : _7357;
    assign _7352 = g_cnt_0 + _7531;
    assign _7353 = _7352 == _1893;
    assign _7350 = g_cnt_0 == _1893;
    assign _7354 = _1895 ? _7353 : _7350;
    assign _7348 = ~ _4116;
    assign _7349 = _1859 & _7348;
    assign _7355 = _7349 & _7354;
    assign _7361 = _7355 & _7360;
    assign _7394 = _7361 & _7393;
    assign _7396 = _7394 ? _1599 : _7347;
    assign _7398 = _4116 ? _2855 : _7396;
    assign _7344 = _1948 ? _7342 : _1599;
    assign _7338 = _1689 & _1687;
    assign _7340 = _7338 ? _1541 : g_mode_0;
    assign _7342 = _1928 ? _1541 : _7340;
    assign _7345 = _1940 ? _7344 : _7342;
    assign _5526 = _1948 ? _5525 : _5497;
    assign _5527 = _1940 ? _5526 : _5497;
    assign _180 = _5527;
    always @(posedge _386) begin
        if (_384)
            _5497 <= _1325;
        else
            _5497 <= _180;
    end
    assign _5539 = ~ _5525;
    assign _5537 = ~ f_lane1_out;
    assign _5538 = _5525 ? f_lane1_out : _5537;
    always @* begin
        case (_1690)
        0:
            _5540 <= _5525;
        1:
            _5540 <= _5538;
        2:
            _5540 <= _5539;
        default:
            _5540 <= _5525;
        endcase
    end
    assign _5541 = _1948 ? _5540 : _3983;
    assign _5542 = _1940 ? _5541 : f_lane1_out;
    assign _5534 = ~ _1939;
    assign _5531 = _1690 == _1541;
    assign _5528 = ~ _1662;
    assign _5529 = _1658 & _5528;
    assign _5532 = _5529 & _5531;
    assign _5533 = _5532 & _1858;
    assign _5535 = _5533 & _5534;
    assign _5543 = _5535 ? _5497 : _5542;
    assign _5545 = _4082 ? _3983 : _5543;
    assign _5547 = _1919 ? _3983 : _5545;
    assign _5549 = _4068 ? _3983 : _5547;
    assign _5551 = _3810 ? _3983 : _5549;
    assign _181 = _5551;
    always @(posedge _386) begin
        if (_384)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _181;
    end
    assign _4080 = _1680 == f_lane1_out;
    assign _4081 = ~ _4080;
    assign _4076 = _1690 == _1541;
    assign _4077 = ~ _4076;
    assign _4073 = ~ _1664;
    assign _4071 = _1661[6:6];
    assign _4069 = ~ _1662;
    assign _4070 = _1658 & _4069;
    assign _4072 = _4070 & _4071;
    assign _4074 = _4072 & _4073;
    assign _4078 = _4074 & _4077;
    assign _4079 = _4078 & _1858;
    assign _4082 = _4079 & _4081;
    assign _7347 = _4082 ? _2855 : _7345;
    assign _1834 = _1828 == _1440;
    assign _1831 = _1749 == _1828;
    assign _1822 = _1707[15:2];
    assign _1823 = { _2855,
                     _1822 };
    assign _1819 = _1707[15:1];
    assign _1820 = { _1325,
                     _1819 };
    assign _1824 = _1820 + _1823;
    assign _1816 = _1707[15:1];
    assign _1817 = { _1325,
                     _1816 };
    assign _1814 = _1662 & _1692;
    assign _1825 = _1814 ? _1824 : _1817;
    always @(posedge _386) begin
        if (_384)
            _1828 <= _1440;
        else
            _1828 <= _1825;
    end
    assign _1829 = g_ph_0 == _1828;
    assign _1813 = ~ _1812;
    assign _1830 = _1813 & _1829;
    assign _1805 = ~ g_hoff_0;
    assign _1782 = _1779[17:0];
    assign _1778 = 19'b0000000000000000000;
    assign _1776 = _1713 + _1715;
    always @(posedge _386) begin
        if (_384)
            _1779 <= _1778;
        else
            _1779 <= _1776;
    end
    assign _1780 = _1779[18:18];
    assign _1781 = ~ _1780;
    assign _1783 = { _1781,
                     _1782 };
    assign _1774 = _1766[17:0];
    assign _1772 = _1766[18:18];
    assign _1773 = ~ _1772;
    assign _1775 = { _1773,
                     _1774 };
    assign _1784 = _1775 < _1783;
    assign _1769 = _1766[17:0];
    assign _1764 = ~ _1744;
    assign _1763 = ~ _1762;
    assign _1765 = _1763 & _1764;
    assign _1759 = { gnd,
                     g_ph_0 };
    assign _1752 = g_ph_0 == _1440;
    assign _1753 = { _1752,
                     _1752 };
    assign _1754 = { _1753,
                     _1753 };
    assign _1755 = { _1754,
                     _1754 };
    assign _1756 = { _1755,
                     _1755 };
    assign _1757 = { _1756,
                     _1752 };
    assign _1750 = { gnd,
                     _1749 };
    assign _1758 = _1750 | _1757;
    assign _1743 = ~ _1742;
    assign _7282 = ~ g_hoff_0;
    assign _7279 = _1689 & _1687;
    assign _7280 = _7279 & _1692;
    assign _7281 = _7280 ? _1742 : g_hoff_0;
    assign _1808 = _1792 < g_ph_0;
    assign _1809 = ~ _1808;
    assign _1749 = g_ph_0 - _7531;
    assign _7265 = g_ph_0 + _7531;
    assign _7266 = _1812 ? _7265 : g_ph_0;
    assign _7267 = _1806 ? _1749 : _7266;
    assign _7269 = _1695 ? _1440 : _7267;
    assign _7271 = _7269 + _7531;
    assign _5598 = _5594 == _1395;
    assign _5590 = { gnd,
                     _1707 };
    always @(posedge _386) begin
        if (_384)
            _5593 <= _1395;
        else
            _5593 <= _5590;
    end
    assign _5585 = 17'b00000000000000001;
    assign _5584 = { gnd,
                     _1707 };
    assign _5586 = _5584 - _5585;
    always @(posedge _386) begin
        if (_384)
            _5589 <= _1395;
        else
            _5589 <= _5586;
    end
    assign _5562 = _332[1:1];
    assign _5563 = ~ _5562;
    assign _5558 = _1597[4:0];
    assign _5560 = _5558 == _3022;
    assign _5555 = _1597[5:5];
    assign _5557 = _5555 == _3983;
    assign _5561 = _5557 & _5560;
    assign _5564 = _5561 & _5563;
    assign _5565 = _5564 ? _1527 : _5554;
    assign _5566 = _4226 ? _5565 : _5554;
    assign _182 = _5566;
    always @(posedge _386) begin
        if (_384)
            _5554 <= _1549;
        else
            _5554 <= _182;
    end
    assign _5602 = { gnd,
                     _5554 };
    assign _5604 = _5603[7:0];
    assign _5605 = _5600 ? _5604 : _5575;
    assign _5606 = _5572 ? _5605 : _5575;
    assign _5608 = _4068 ? _1549 : _5606;
    assign _183 = _5608;
    always @(posedge _386) begin
        if (_384)
            _5575 <= _1549;
        else
            _5575 <= _183;
    end
    assign _5601 = { gnd,
                     _5575 };
    assign _5603 = _5601 + _5602;
    assign _5609 = _5603[8:8];
    assign _5610 = _5600 ? _5609 : g_extra;
    assign _5611 = _5572 ? _5610 : g_extra;
    assign _5613 = _4068 ? _1325 : _5611;
    assign _184 = _5613;
    always @(posedge _386) begin
        if (_384)
            g_extra <= _1325;
        else
            g_extra <= _184;
    end
    assign _5594 = g_extra ? _5593 : _5589;
    assign _5580 = { gnd,
                     g_ph_0 };
    assign _5595 = _5580 == _5594;
    assign _5578 = ~ _1812;
    assign _5577 = ~ _1806;
    assign _5579 = _5577 & _5578;
    assign _5596 = _5579 & _5595;
    assign _5599 = _1695 ? _5598 : _5596;
    assign _5576 = ~ _1664;
    assign _5600 = _5576 & _5599;
    assign _7273 = _5600 ? _1440 : _7271;
    assign _5571 = ~ _1664;
    assign _7250 = ~ _2049;
    assign _7243 = _2546 ? _3983 : _2541;
    assign _3972 = ~ _3971;
    assign _3965 = g_bitpos_0 == _1333;
    assign _1870 = _1862[4:2];
    assign _7220 = g_run_0 + _3706;
    assign _7221 = _4107 ? _7220 : _1333;
    assign _7216 = g_run_0 + _3706;
    assign _7212 = _4107 == g_last_0;
    assign _7210 = g_run_0 == _1333;
    assign _7211 = ~ _7210;
    assign _7213 = _7211 & _7212;
    assign _7217 = _7213 ? _7216 : _3706;
    assign _7208 = _1863 == _1541;
    assign _7222 = _7208 ? _7221 : _7217;
    assign _7223 = _4116 ? _7206 : _7222;
    assign _7202 = g_run_0 + _3706;
    assign _7203 = _5525 ? _7202 : _1333;
    assign _7198 = g_run_0 + _3706;
    assign _7194 = _5525 == g_last_0;
    assign _7192 = g_run_0 == _1333;
    assign _7193 = ~ _7192;
    assign _7195 = _7193 & _7194;
    assign _7199 = _7195 ? _7198 : _3706;
    assign _7190 = _1863 == _1541;
    assign _7204 = _7190 ? _7203 : _7199;
    assign _5633 = _5632 ? _5630 : g_lim;
    assign _5634 = g_len_cap ? _5633 : g_lim;
    assign _185 = _5634;
    always @(posedge _386) begin
        if (_384)
            g_lim <= _1549;
        else
            g_lim <= _185;
    end
    assign _1892 = { _1549,
                     g_lim };
    assign _5642 = _332[1:1];
    assign _5643 = ~ _5642;
    assign _5638 = _1597[4:0];
    assign _5640 = _5638 == _3130;
    assign _5635 = _1597[5:5];
    assign _5637 = _5635 == _3983;
    assign _5641 = _5637 & _5640;
    assign _5644 = _5641 & _5643;
    assign _5645 = _5644 ? _1527 : _1886;
    assign _5646 = _4226 ? _5645 : _1886;
    assign _186 = _5646;
    always @(posedge _386) begin
        if (_384)
            _1886 <= _1549;
        else
            _1886 <= _186;
    end
    assign _5654 = _332[1:1];
    assign _5655 = ~ _5654;
    assign _5650 = _1597[4:0];
    assign _5652 = _5650 == _3136;
    assign _5647 = _1597[5:5];
    assign _5649 = _5647 == _3983;
    assign _5653 = _5649 & _5652;
    assign _5656 = _5653 & _5655;
    assign _5657 = _5656 ? _1527 : _1883;
    assign _5658 = _4226 ? _5657 : _1883;
    assign _187 = _5658;
    always @(posedge _386) begin
        if (_384)
            _1883 <= _1549;
        else
            _1883 <= _187;
    end
    assign _1887 = { _1883,
                     _1886 };
    assign _4961 = g_sr[14:0];
    assign _4962 = { _4961,
                     _4107 };
    assign _5659 = _1873 ? _4962 : g_sr;
    assign _5660 = _4116 ? g_sr : _5659;
    assign _5661 = _1859 ? _5660 : g_sr;
    assign _5663 = _4068 ? _1440 : _5661;
    assign _188 = _5663;
    always @(posedge _386) begin
        if (_384)
            g_sr <= _1440;
        else
            g_sr <= _188;
    end
    assign _5625 = g_sr[3:0];
    assign _5671 = _332[1:1];
    assign _5672 = ~ _5671;
    assign _5667 = _1597[4:0];
    assign _5669 = _5667 == _3148;
    assign _5664 = _1597[5:5];
    assign _5666 = _5664 == _3983;
    assign _5670 = _5666 & _5669;
    assign _5673 = _5670 & _5672;
    assign _5674 = _5673 ? _1527 : _5623;
    assign _5675 = _4226 ? _5674 : _5623;
    assign _189 = _5675;
    always @(posedge _386) begin
        if (_384)
            _5623 <= _1549;
        else
            _5623 <= _189;
    end
    assign _5624 = _5623[3:0];
    assign _5626 = _5624 < _5625;
    assign _5627 = _5626 ? _5624 : _5625;
    assign _5629 = { _1325,
                     _5627,
                     _1333 };
    assign _5619 = { _2855,
                     _1904 };
    assign _5630 = _5619 + _5629;
    assign _5631 = { _1549,
                     _5630 };
    assign _5632 = _5631 < _1887;
    assign _5701 = _5632 ? _3983 : g_len_known;
    assign _5683 = g_cnt_0[5:0];
    assign _5688 = _5683 == _5687;
    assign _5679 = g_cnt_0[15:6];
    assign _5681 = _5679 == _1337;
    assign _5677 = ~ _4956;
    assign _5676 = _1903[7:7];
    assign _5678 = _5676 & _5677;
    assign _5682 = _5678 & _5681;
    assign _5689 = _5682 & _5688;
    assign _5691 = _5689 ? _3983 : g_len_cap;
    assign _5692 = _1895 ? _5691 : g_len_cap;
    assign _5693 = _1873 ? _5692 : g_len_cap;
    assign _5694 = _4116 ? g_len_cap : _5693;
    assign _5695 = _1859 ? _5694 : g_len_cap;
    assign _5697 = g_len_cap ? _1325 : _5695;
    assign _5699 = _4068 ? _1325 : _5697;
    assign _190 = _5699;
    always @(posedge _386) begin
        if (_384)
            g_len_cap <= _1325;
        else
            g_len_cap <= _190;
    end
    assign _5702 = g_len_cap ? _5701 : g_len_known;
    assign _5704 = _4068 ? _1325 : _5702;
    assign _191 = _5704;
    always @(posedge _386) begin
        if (_384)
            g_len_known <= _1325;
        else
            g_len_known <= _191;
    end
    assign _1893 = g_len_known ? _1892 : _1887;
    assign _7182 = g_cnt_0 + _7531;
    assign _7183 = _1895 ? _7182 : _7180;
    assign _7184 = _1873 ? _7183 : _7180;
    assign _7157 = _4116 ? _7156 : _4107;
    assign _5522 = _5514[7:7];
    assign _5521 = _5514[6:6];
    assign _5520 = _5514[5:5];
    assign _5519 = _5514[4:4];
    assign _5518 = _5514[3:3];
    assign _5517 = _5514[2:2];
    assign _5516 = _5514[1:1];
    assign _5512 = _5504[7:7];
    assign _5511 = _5504[6:6];
    assign _5510 = _5504[5:5];
    assign _5509 = _5504[4:4];
    assign _5508 = _5504[3:3];
    assign _5507 = _5504[2:2];
    assign _5506 = _5504[1:1];
    assign _5708 = _2546 ? _2980 : _5707;
    assign _192 = _5708;
    always @(posedge _386) begin
        if (_384)
            _5707 <= _1549;
        else
            _5707 <= _192;
    end
    assign _193 = _5707;
    assign _5499 = ~ _1662;
    assign _5500 = _1924 & _5499;
    assign _5501 = _5500 ? _193 : _4743;
    assign _194 = _2541;
    assign _3970 = ~ _194;
    assign _6896 = _296 + _5075;
    assign _6894 = _296 - _5075;
    assign _6897 = _4548 ? _6896 : _6894;
    assign _3763 = _296 == _801;
    assign _4547 = ~ _3763;
    assign _4544 = ~ _3761;
    assign _5714 = _5711 ? _3983 : _1325;
    assign _195 = _5714;
    always @(posedge _386) begin
        if (_384)
            _4190 <= _1325;
        else
            _4190 <= _195;
    end
    assign _4545 = _4190 & _4544;
    assign _3758 = _2322 & _2063;
    assign _3759 = ~ _3758;
    assign _2359 = ~ g_rx_push_0;
    assign _2353 = g_bitpos + _3706;
    assign _2348 = ~ _2270;
    assign g_tx_bit = _2338 & _2346;
    assign _2349 = g_tx_bit & _2348;
    assign _2350 = _2349 & g_data_left;
    assign _2351 = _2306 | _2350;
    assign _2354 = _2351 ? _2353 : g_bitpos;
    assign _2356 = _2354 == _1333;
    assign _2357 = ~ _2356;
    assign _2318 = _2317 & _2063;
    assign _2358 = _2318 & _2357;
    assign _2360 = _2358 & _2359;
    always @(posedge _386) begin
        if (_384)
            _2363 <= _1325;
        else
            _2363 <= _2360;
    end
    assign _2311 = g_bitpos == _3742;
    assign _2298 = g_cnt[5:0];
    assign _2303 = _2298 < _2302;
    assign _2304 = ~ _2303;
    assign _2294 = g_cnt[15:6];
    assign _2296 = _2294 == _1337;
    assign _2297 = ~ _2296;
    assign _2305 = _2297 | _2304;
    assign _6879 = ~ _2065;
    assign _6880 = _2063 & _6879;
    assign _6881 = _6880 | _2324;
    assign _6884 = _6881 ? _1540 : _1541;
    assign _6872 = ~ _2346;
    assign _6873 = _2338 & _6872;
    assign _6874 = _828 | _6873;
    assign _6875 = _6874 | _6864;
    assign _6877 = _6875 ? _1541 : _6871;
    assign _6858 = g_run + _3706;
    assign _6855 = g_run + _3706;
    assign _6851 = vdd == g_last;
    assign _6849 = g_run == _1333;
    assign _6850 = ~ _6849;
    assign _6852 = _6850 & _6851;
    assign _6856 = _6852 ? _6855 : _3706;
    assign _6847 = _2261 == _1541;
    assign _6859 = _6847 ? _6858 : _6856;
    assign _6860 = _6859 == _2268;
    assign _6841 = g_run + _3706;
    assign _6837 = gnd == g_last;
    assign _6835 = g_run == _1333;
    assign _6836 = ~ _6835;
    assign _6838 = _6836 & _6837;
    assign _6842 = _6838 ? _6841 : _3706;
    assign _6833 = _2261 == _1541;
    assign _6844 = _6833 ? _1333 : _6842;
    assign _6845 = _6844 == _2268;
    assign _6861 = _4050 ? _6860 : _6845;
    assign _6862 = _2264 & _6861;
    assign _6863 = ~ _6862;
    assign _6829 = g_left == _5075;
    assign _6827 = g_left == _7946;
    assign _6830 = _5191 ? _6829 : _6827;
    assign _6822 = g_cnt + _7531;
    assign _6823 = _6822 == _2291;
    assign _6820 = g_cnt == _2291;
    assign _6824 = _2293 ? _6823 : _6820;
    assign _6818 = ~ _4059;
    assign _6819 = _2257 & _6818;
    assign _6825 = _6819 & _6824;
    assign _6831 = _6825 & _6830;
    assign _6864 = _6831 & _6863;
    assign _6866 = _6864 ? _1599 : _6817;
    assign _6868 = _4059 ? _2855 : _6866;
    assign _6814 = _2346 ? _6812 : _1599;
    assign _6808 = _2090 & _2088;
    assign _6810 = _6808 ? _1541 : g_mode;
    assign _6812 = _2326 ? _1541 : _6810;
    assign _6815 = _2338 ? _6814 : _6812;
    assign _5746 = _2346 ? _5745 : _5717;
    assign _5747 = _2338 ? _5746 : _5717;
    assign _196 = _5747;
    always @(posedge _386) begin
        if (_384)
            _5717 <= _1325;
        else
            _5717 <= _196;
    end
    assign _5759 = ~ _5745;
    assign _5757 = ~ f_lane0_out;
    assign _5758 = _5745 ? f_lane0_out : _5757;
    always @* begin
        case (_2091)
        0:
            _5760 <= _5745;
        1:
            _5760 <= _5758;
        2:
            _5760 <= _5759;
        default:
            _5760 <= _5745;
        endcase
    end
    assign _5761 = _2346 ? _5760 : _3983;
    assign _5762 = _2338 ? _5761 : f_lane0_out;
    assign _5754 = ~ _2337;
    assign _5751 = _2091 == _1541;
    assign _5748 = ~ _2063;
    assign _5749 = _2059 & _5748;
    assign _5752 = _5749 & _5751;
    assign _5753 = _5752 & _2256;
    assign _5755 = _5753 & _5754;
    assign _5763 = _5755 ? _5717 : _5762;
    assign _5765 = _4025 ? _3983 : _5763;
    assign _5767 = _2317 ? _3983 : _5765;
    assign _5769 = _4011 ? _3983 : _5767;
    assign _5771 = _3768 ? _3983 : _5769;
    assign _197 = _5771;
    always @(posedge _386) begin
        if (_384)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _197;
    end
    assign _4023 = _2081 == f_lane0_out;
    assign _4024 = ~ _4023;
    assign _2232 = _2226 == _1440;
    assign _2229 = _2147 == _2226;
    assign _2220 = _2108[15:2];
    assign _2221 = { _2855,
                     _2220 };
    assign _2217 = _2108[15:1];
    assign _2218 = { _1325,
                     _2217 };
    assign _2222 = _2218 + _2221;
    assign _2214 = _2108[15:1];
    assign _2215 = { _1325,
                     _2214 };
    assign _2212 = _2063 & _2093;
    assign _2223 = _2212 ? _2222 : _2215;
    always @(posedge _386) begin
        if (_384)
            _2226 <= _1440;
        else
            _2226 <= _2223;
    end
    assign _2227 = g_ph == _2226;
    assign _2211 = ~ _2210;
    assign _2228 = _2211 & _2227;
    assign _2203 = ~ g_hoff;
    assign _2180 = _2177[17:0];
    assign _2174 = _2114 + _2116;
    always @(posedge _386) begin
        if (_384)
            _2177 <= _1778;
        else
            _2177 <= _2174;
    end
    assign _2178 = _2177[18:18];
    assign _2179 = ~ _2178;
    assign _2181 = { _2179,
                     _2180 };
    assign _2172 = _2164[17:0];
    assign _2170 = _2164[18:18];
    assign _2171 = ~ _2170;
    assign _2173 = { _2171,
                     _2172 };
    assign _2182 = _2173 < _2181;
    assign _2167 = _2164[17:0];
    assign _2162 = ~ _2142;
    assign _2161 = ~ _2160;
    assign _2163 = _2161 & _2162;
    assign _2157 = { gnd,
                     g_ph };
    assign _2150 = g_ph == _1440;
    assign _2151 = { _2150,
                     _2150 };
    assign _2152 = { _2151,
                     _2151 };
    assign _2153 = { _2152,
                     _2152 };
    assign _2154 = { _2153,
                     _2153 };
    assign _2155 = { _2154,
                     _2150 };
    assign _2148 = { gnd,
                     _2147 };
    assign _2156 = _2148 | _2155;
    assign _2141 = ~ _2140;
    assign _6756 = ~ g_hoff;
    assign _6753 = _2090 & _2088;
    assign _6754 = _6753 & _2093;
    assign _6755 = _6754 ? _2140 : g_hoff;
    assign _2206 = _2190 < g_ph;
    assign _2207 = ~ _2206;
    assign _2147 = g_ph - _7531;
    assign _6739 = g_ph + _7531;
    assign _6740 = _2210 ? _6739 : g_ph;
    assign _6741 = _2204 ? _2147 : _6740;
    assign _6743 = _2096 ? _1440 : _6741;
    assign _6745 = _6743 + _7531;
    assign _5818 = _5814 == _1395;
    assign _5810 = { gnd,
                     _2108 };
    always @(posedge _386) begin
        if (_384)
            _5813 <= _1395;
        else
            _5813 <= _5810;
    end
    assign _5804 = { gnd,
                     _2108 };
    assign _5806 = _5804 - _5585;
    always @(posedge _386) begin
        if (_384)
            _5809 <= _1395;
        else
            _5809 <= _5806;
    end
    assign _5782 = _332[0:0];
    assign _5783 = ~ _5782;
    assign _5778 = _1597[4:0];
    assign _5780 = _5778 == _3022;
    assign _5775 = _1597[5:5];
    assign _5777 = _5775 == _1325;
    assign _5781 = _5777 & _5780;
    assign _5784 = _5781 & _5783;
    assign _5785 = _5784 ? _1527 : _5774;
    assign _5786 = _4226 ? _5785 : _5774;
    assign _198 = _5786;
    always @(posedge _386) begin
        if (_384)
            _5774 <= _1549;
        else
            _5774 <= _198;
    end
    assign _5822 = { gnd,
                     _5774 };
    assign _5824 = _5823[7:0];
    assign _5825 = _5820 ? _5824 : _5795;
    assign _5826 = _5792 ? _5825 : _5795;
    assign _5828 = _4011 ? _1549 : _5826;
    assign _199 = _5828;
    always @(posedge _386) begin
        if (_384)
            _5795 <= _1549;
        else
            _5795 <= _199;
    end
    assign _5821 = { gnd,
                     _5795 };
    assign _5823 = _5821 + _5822;
    assign _5829 = _5823[8:8];
    assign _5830 = _5820 ? _5829 : g_extra_0;
    assign _5831 = _5792 ? _5830 : g_extra_0;
    assign _5833 = _4011 ? _1325 : _5831;
    assign _200 = _5833;
    always @(posedge _386) begin
        if (_384)
            g_extra_0 <= _1325;
        else
            g_extra_0 <= _200;
    end
    assign _5814 = g_extra_0 ? _5813 : _5809;
    assign _5800 = { gnd,
                     g_ph };
    assign _5815 = _5800 == _5814;
    assign _5798 = ~ _2210;
    assign _5797 = ~ _2204;
    assign _5799 = _5797 & _5798;
    assign _5816 = _5799 & _5815;
    assign _5819 = _2096 ? _5818 : _5816;
    assign _5796 = ~ _2065;
    assign _5820 = _5796 & _5819;
    assign _6747 = _5820 ? _1440 : _6745;
    assign _5791 = ~ _2065;
    assign _6736 = ~ _2401;
    assign _6729 = _2520 ? _3983 : _2515;
    assign _3956 = ~ _3955;
    assign _3949 = g_bitpos == _1333;
    assign _2268 = _2260[4:2];
    assign _6706 = g_run + _3706;
    assign _6707 = _4050 ? _6706 : _1333;
    assign _6702 = g_run + _3706;
    assign _6698 = _4050 == g_last;
    assign _6696 = g_run == _1333;
    assign _6697 = ~ _6696;
    assign _6699 = _6697 & _6698;
    assign _6703 = _6699 ? _6702 : _3706;
    assign _6694 = _2261 == _1541;
    assign _6708 = _6694 ? _6707 : _6703;
    assign _6709 = _4059 ? _6692 : _6708;
    assign _6688 = g_run + _3706;
    assign _6689 = _5745 ? _6688 : _1333;
    assign _6684 = g_run + _3706;
    assign _6680 = _5745 == g_last;
    assign _6678 = g_run == _1333;
    assign _6679 = ~ _6678;
    assign _6681 = _6679 & _6680;
    assign _6685 = _6681 ? _6684 : _3706;
    assign _6676 = _2261 == _1541;
    assign _6690 = _6676 ? _6689 : _6685;
    assign _5853 = _5852 ? _5850 : g_lim_0;
    assign _5854 = g_len_cap_0 ? _5853 : g_lim_0;
    assign _201 = _5854;
    always @(posedge _386) begin
        if (_384)
            g_lim_0 <= _1549;
        else
            g_lim_0 <= _201;
    end
    assign _2290 = { _1549,
                     g_lim_0 };
    assign _5862 = _332[0:0];
    assign _5863 = ~ _5862;
    assign _5858 = _1597[4:0];
    assign _5860 = _5858 == _3130;
    assign _5855 = _1597[5:5];
    assign _5857 = _5855 == _1325;
    assign _5861 = _5857 & _5860;
    assign _5864 = _5861 & _5863;
    assign _5865 = _5864 ? _1527 : _2284;
    assign _5866 = _4226 ? _5865 : _2284;
    assign _202 = _5866;
    always @(posedge _386) begin
        if (_384)
            _2284 <= _1549;
        else
            _2284 <= _202;
    end
    assign _5874 = _332[0:0];
    assign _5875 = ~ _5874;
    assign _5870 = _1597[4:0];
    assign _5872 = _5870 == _3136;
    assign _5867 = _1597[5:5];
    assign _5869 = _5867 == _1325;
    assign _5873 = _5869 & _5872;
    assign _5876 = _5873 & _5875;
    assign _5877 = _5876 ? _1527 : _2281;
    assign _5878 = _4226 ? _5877 : _2281;
    assign _203 = _5878;
    always @(posedge _386) begin
        if (_384)
            _2281 <= _1549;
        else
            _2281 <= _203;
    end
    assign _2285 = { _2281,
                     _2284 };
    assign _5107 = g_sr_0[14:0];
    assign _5108 = { _5107,
                     _4050 };
    assign _5879 = _2271 ? _5108 : g_sr_0;
    assign _5880 = _4059 ? g_sr_0 : _5879;
    assign _5881 = _2257 ? _5880 : g_sr_0;
    assign _5883 = _4011 ? _1440 : _5881;
    assign _204 = _5883;
    always @(posedge _386) begin
        if (_384)
            g_sr_0 <= _1440;
        else
            g_sr_0 <= _204;
    end
    assign _5845 = g_sr_0[3:0];
    assign _5891 = _332[0:0];
    assign _5892 = ~ _5891;
    assign _5887 = _1597[4:0];
    assign _5889 = _5887 == _3148;
    assign _5884 = _1597[5:5];
    assign _5886 = _5884 == _1325;
    assign _5890 = _5886 & _5889;
    assign _5893 = _5890 & _5892;
    assign _5894 = _5893 ? _1527 : _5843;
    assign _5895 = _4226 ? _5894 : _5843;
    assign _205 = _5895;
    always @(posedge _386) begin
        if (_384)
            _5843 <= _1549;
        else
            _5843 <= _205;
    end
    assign _5844 = _5843[3:0];
    assign _5846 = _5844 < _5845;
    assign _5847 = _5846 ? _5844 : _5845;
    assign _5849 = { _1325,
                     _5847,
                     _1333 };
    assign _2302 = _2301[5:0];
    assign _5839 = { _2855,
                     _2302 };
    assign _5850 = _5839 + _5849;
    assign _5851 = { _1549,
                     _5850 };
    assign _5852 = _5851 < _2285;
    assign _5921 = _5852 ? _3983 : g_len_known_0;
    assign _5903 = g_cnt[5:0];
    assign _5908 = _5903 == _5907;
    assign _5899 = g_cnt[15:6];
    assign _5901 = _5899 == _1337;
    assign _5897 = ~ _5102;
    assign _5896 = _2301[7:7];
    assign _5898 = _5896 & _5897;
    assign _5902 = _5898 & _5901;
    assign _5909 = _5902 & _5908;
    assign _5911 = _5909 ? _3983 : g_len_cap_0;
    assign _5912 = _2293 ? _5911 : g_len_cap_0;
    assign _5913 = _2271 ? _5912 : g_len_cap_0;
    assign _5914 = _4059 ? g_len_cap_0 : _5913;
    assign _5915 = _2257 ? _5914 : g_len_cap_0;
    assign _5917 = g_len_cap_0 ? _1325 : _5915;
    assign _5919 = _4011 ? _1325 : _5917;
    assign _206 = _5919;
    always @(posedge _386) begin
        if (_384)
            g_len_cap_0 <= _1325;
        else
            g_len_cap_0 <= _206;
    end
    assign _5922 = g_len_cap_0 ? _5921 : g_len_known_0;
    assign _5924 = _4011 ? _1325 : _5922;
    assign _207 = _5924;
    always @(posedge _386) begin
        if (_384)
            g_len_known_0 <= _1325;
        else
            g_len_known_0 <= _207;
    end
    assign _2291 = g_len_known_0 ? _2290 : _2285;
    assign _6668 = g_cnt + _7531;
    assign _6669 = _2293 ? _6668 : _6666;
    assign _6670 = _2271 ? _6669 : _6666;
    assign _6643 = _4059 ? _6642 : _4050;
    assign _5742 = _5734[7:7];
    assign _5741 = _5734[6:6];
    assign _5740 = _5734[5:5];
    assign _5739 = _5734[4:4];
    assign _5738 = _5734[3:3];
    assign _5737 = _5734[2:2];
    assign _5736 = _5734[1:1];
    assign _5732 = _5724[7:7];
    assign _5731 = _5724[6:6];
    assign _5730 = _5724[5:5];
    assign _5729 = _5724[4:4];
    assign _5728 = _5724[3:3];
    assign _5727 = _5724[2:2];
    assign _5726 = _5724[1:1];
    assign _2979 = _359[127:120];
    assign _2978 = _359[119:112];
    assign _2977 = _359[111:104];
    assign _2976 = _359[103:96];
    assign _2975 = _359[95:88];
    assign _2974 = _359[87:80];
    assign _2973 = _359[79:72];
    assign _2972 = _359[71:64];
    assign _2971 = _359[63:56];
    assign _2970 = _359[55:48];
    assign _2969 = _359[47:40];
    assign _2968 = _359[39:32];
    assign _2967 = _359[31:24];
    assign _2966 = _359[23:16];
    assign _2965 = _359[15:8];
    assign _2964 = _359[7:0];
    always @* begin
        case (_2018)
        0:
            _2416 <= f_pkt_wa0;
        1:
            _2416 <= f_pkt_wa1;
        2:
            _2416 <= _2415;
        default:
            _2416 <= _2415;
        endcase
    end
    assign _2594 = f_pkt_addr0[12:0];
    assign _5925 = f_pkt_addr0[12:0];
    assign _5926 = f_pkt_acc0 ? _5925 : f_pkt_wa0;
    assign _208 = _5926;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wa0 <= _1340;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2595 = f_pkt_tx_req0 ? _2594 : f_pkt_wa0;
    assign _2591 = f_pkt_addr1[12:0];
    assign _5927 = f_pkt_addr1[12:0];
    assign _5928 = f_pkt_acc1 ? _5927 : f_pkt_wa1;
    assign _209 = _5928;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wa1 <= _1340;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2592 = f_pkt_tx_req1 ? _2591 : f_pkt_wa1;
    assign _1648 = ~ f_sweeping;
    assign _5954 = 13'b0000000000001;
    assign _5955 = _5938 + _5954;
    assign _5956 = _5953 ? _5955 : _5944;
    assign _5957 = _4134 ? _5956 : _5944;
    assign _5943 = _5941 + _5954;
    assign _5944 = _5935 ? _5943 : _5938;
    assign _5958 = _4129 ? _5957 : _5944;
    assign _210 = _5958;
    always @(posedge _386) begin
        if (_384)
            _5938 <= _1340;
        else
            _5938 <= _210;
    end
    assign _5962 = _5953 ? _5938 : _5961;
    assign _5963 = _4134 ? _5962 : _5961;
    assign _5939 = _1597[15:8];
    assign _5940 = { _5939,
                     _1527 };
    assign _5941 = _5940[12:0];
    assign _5959 = _1597[12:0];
    assign _5960 = _1622 ? _5959 : _1635;
    assign _5961 = _5935 ? _5941 : _5960;
    assign _5964 = _4129 ? _5963 : _5961;
    assign _211 = _5964;
    always @(posedge _386) begin
        if (_384)
            _1635 <= _1340;
        else
            _1635 <= _211;
    end
    assign _1636 = { gnd,
                     _1635 };
    assign _1642 = _1636 < _1641;
    assign _1643 = _1632 & _1642;
    assign _5968 = ~ _5967;
    assign _5969 = f_pkt_gh & _5968;
    assign _212 = _5969;
    always @(posedge _386) begin
        if (_384)
            _2957 <= _1325;
        else
            _2957 <= _212;
    end
    assign _5983 = _2018 == _1541;
    assign _5984 = f_rmw_go & _5983;
    assign _5975 = _5953 ? _1325 : _5973;
    assign _5976 = _4134 ? _5975 : _5973;
    assign _5971 = _1622 ? _3983 : _1632;
    assign _5973 = _5935 ? _1325 : _5971;
    assign _5977 = _4129 ? _5976 : _5973;
    assign _213 = _5977;
    always @(posedge _386) begin
        if (_384)
            _1632 <= _1325;
        else
            _1632 <= _213;
    end
    assign _5978 = _1649 ? _1632 : _5967;
    assign _214 = _5978;
    always @(posedge _386) begin
        if (_384)
            _5967 <= _1325;
        else
            _5967 <= _214;
    end
    assign _5980 = ~ _5967;
    assign _2558 = f_pkt_tx_req1 | _2551;
    assign _2559 = ~ _2558;
    assign _2555 = f_pkt_tx_req0 | _2525;
    assign _2556 = ~ _2555;
    assign _2557 = _2504 & _2556;
    assign _2560 = _2557 & _2559;
    assign f_pkt_gh = _2560 & _2563;
    assign _5981 = f_pkt_gh & _5980;
    assign _5985 = _5981 | _5984;
    assign _5987 = _5985 ? _1325 : _2563;
    assign _5989 = _1649 ? _3983 : _5987;
    assign _5991 = f_spec_we ? _1325 : _5989;
    assign _215 = _5991;
    always @(posedge _386) begin
        if (_384)
            _2563 <= _1325;
        else
            _2563 <= _215;
    end
    assign _5992 = _2563 | _2957;
    assign _216 = _5992;
    assign _1644 = _216 | _1643;
    assign _1645 = _1629 & _1644;
    assign _1646 = ~ _1645;
    assign _5996 = _1503 ? _1325 : _5994;
    assign _5997 = _4134 ? _5996 : _5994;
    assign _5994 = _5935 ? _3983 : _5951;
    assign _5998 = _4129 ? _5997 : _5994;
    assign _217 = _5998;
    always @(posedge _386) begin
        if (_384)
            _5951 <= _1325;
        else
            _5951 <= _217;
    end
    assign _5952 = ~ _5951;
    assign _5947 = _1511 == _3742;
    assign _5945 = _1503 & _1508;
    assign _5948 = _5945 & _5947;
    assign _5953 = _5948 & _5952;
    assign _6005 = _5953 ? _3983 : _6003;
    assign _6006 = _4134 ? _6005 : _6003;
    assign _1621 = _1511 == _3742;
    assign _1622 = _1510 & _1621;
    assign _6001 = _1622 ? _3983 : _1325;
    assign _5934 = _1511 == _3742;
    assign _5930 = _1501 == _1541;
    assign _5931 = _1498 & _5930;
    assign _5932 = _5931 & _1508;
    assign _5935 = _5932 & _5934;
    assign _6003 = _5935 ? _3983 : _6001;
    assign _6007 = _4129 ? _6006 : _6003;
    assign _218 = _6007;
    always @(posedge _386) begin
        if (_384)
            _1629 <= _1325;
        else
            _1629 <= _218;
    end
    assign _1647 = _1629 & _1646;
    assign _1649 = _1647 & _1648;
    assign _6008 = _1649 ? _1635 : _2415;
    assign _219 = _6008;
    always @(posedge _386) begin
        if (_384)
            _2415 <= _1340;
        else
            _2415 <= _219;
    end
    assign _2550 = _1924 & _1662;
    assign _2551 = _2550 & f_pkt_wv1;
    assign _2047 = f_pkt_addr1 < _1641;
    assign _2048 = ~ _2047;
    assign _2042 = { gnd,
                     _2026 };
    assign _6016 = _332[1:1];
    assign _6017 = ~ _6016;
    assign _6012 = _1597[4:0];
    assign _6014 = _6012 == _3154;
    assign _6009 = _1597[5:5];
    assign _6011 = _6009 == _3983;
    assign _6015 = _6011 & _6014;
    assign _6018 = _6015 & _6017;
    assign _6019 = _6018 ? _1527 : _2038;
    assign _6020 = _4226 ? _6019 : _2038;
    assign _220 = _6020;
    always @(posedge _386) begin
        if (_384)
            _2038 <= _1549;
        else
            _2038 <= _220;
    end
    assign _6028 = _332[1:1];
    assign _6029 = ~ _6028;
    assign _6024 = _1597[4:0];
    assign _6026 = _6024 == _3160;
    assign _6021 = _1597[5:5];
    assign _6023 = _6021 == _3983;
    assign _6027 = _6023 & _6026;
    assign _6030 = _6027 & _6029;
    assign _6031 = _6030 ? _1527 : _2035;
    assign _6032 = _4226 ? _6031 : _2035;
    assign _221 = _6032;
    always @(posedge _386) begin
        if (_384)
            _2035 <= _1549;
        else
            _2035 <= _221;
    end
    assign _2039 = { _2035,
                     _2038 };
    assign _2040 = _2039[12:0];
    assign _2041 = { gnd,
                     _2040 };
    assign f_pkt_addr1 = _2041 + _2042;
    assign _2044 = f_pkt_addr1[13:13];
    assign _2045 = ~ _2044;
    assign _6040 = _332[1:1];
    assign _6041 = ~ _6040;
    assign _6036 = _1597[4:0];
    assign _6038 = _6036 == _3166;
    assign _6033 = _1597[5:5];
    assign _6035 = _6033 == _3983;
    assign _6039 = _6035 & _6038;
    assign _6042 = _6039 & _6041;
    assign _6043 = _6042 ? _1527 : _2029;
    assign _6044 = _4226 ? _6043 : _2029;
    assign _222 = _6044;
    always @(posedge _386) begin
        if (_384)
            _2029 <= _1549;
        else
            _2029 <= _222;
    end
    assign _2030 = { _1923,
                     _2029 };
    assign _2031 = _2030[12:0];
    assign _6058 = _2026 + _5954;
    assign _6055 = _2026 + _5954;
    assign _6053 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6056 = _6053 ? _6055 : _2026;
    assign _2020 = _2018 == _1540;
    assign f_pkt_wr1 = f_rmw_go & _2020;
    assign _6046 = f_pkt_wr1 ? _1325 : f_pkt_wv1;
    assign _6048 = f_pkt_acc1 ? _3983 : _6046;
    assign _6050 = f_spec_we ? _1325 : _6048;
    assign _223 = _6050;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wv1 <= _1325;
        else
            f_pkt_wv1 <= _223;
    end
    assign _1972 = ~ f_pkt_wv1;
    assign _2022 = _1972 | f_pkt_wr1;
    assign _1967 = _1924 & _1662;
    assign f_pkt_push1 = _1966 & _1967;
    assign _2023 = f_pkt_push1 & _2022;
    assign f_pkt_acc1 = _2023 & _2049;
    assign _6059 = f_pkt_acc1 ? _6058 : _6056;
    assign _6061 = _6052 ? _1340 : _6059;
    assign _224 = _6061;
    always @(posedge _386) begin
        if (_384)
            _2026 <= _1340;
        else
            _2026 <= _224;
    end
    assign _2032 = _2026 < _2031;
    assign _2046 = _2032 & _2045;
    assign _2049 = _2046 & _2048;
    assign _6068 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6070 = _6052 ? _1325 : _6068;
    assign _6072 = _6067 ? _1325 : _6070;
    assign _225 = _6072;
    always @(posedge _386) begin
        if (_384)
            _2546 <= _1325;
        else
            _2546 <= _225;
    end
    assign _2547 = ~ _2546;
    assign _2542 = ~ _2541;
    assign _6074 = _6052 ? _3983 : _2535;
    assign _6076 = _6067 ? _1325 : _6074;
    assign _226 = _6076;
    always @(posedge _386) begin
        if (_384)
            _2535 <= _1325;
        else
            _2535 <= _226;
    end
    assign _2531 = ~ _1662;
    assign _2532 = _1924 & _2531;
    assign _2536 = _2532 & _2535;
    assign _2538 = _2536 & _2537;
    assign _2543 = _2538 & _2542;
    assign _2548 = _2543 & _2547;
    assign f_pkt_tx_req1 = _2548 & _2049;
    assign _2552 = f_pkt_tx_req1 | _2551;
    assign _6128 = f_pkt_wr0 ? _1325 : f_pkt_wv0;
    assign _2399 = f_pkt_addr0 < _1641;
    assign _2400 = ~ _2399;
    assign _2394 = { gnd,
                     _2378 };
    assign _6084 = _332[0:0];
    assign _6085 = ~ _6084;
    assign _6080 = _1597[4:0];
    assign _6082 = _6080 == _3154;
    assign _6077 = _1597[5:5];
    assign _6079 = _6077 == _1325;
    assign _6083 = _6079 & _6082;
    assign _6086 = _6083 & _6085;
    assign _6087 = _6086 ? _1527 : _2390;
    assign _6088 = _4226 ? _6087 : _2390;
    assign _227 = _6088;
    always @(posedge _386) begin
        if (_384)
            _2390 <= _1549;
        else
            _2390 <= _227;
    end
    assign _6096 = _332[0:0];
    assign _6097 = ~ _6096;
    assign _6092 = _1597[4:0];
    assign _6094 = _6092 == _3160;
    assign _6089 = _1597[5:5];
    assign _6091 = _6089 == _1325;
    assign _6095 = _6091 & _6094;
    assign _6098 = _6095 & _6097;
    assign _6099 = _6098 ? _1527 : _2387;
    assign _6100 = _4226 ? _6099 : _2387;
    assign _228 = _6100;
    always @(posedge _386) begin
        if (_384)
            _2387 <= _1549;
        else
            _2387 <= _228;
    end
    assign _2391 = { _2387,
                     _2390 };
    assign _2392 = _2391[12:0];
    assign _2393 = { gnd,
                     _2392 };
    assign f_pkt_addr0 = _2393 + _2394;
    assign _2396 = f_pkt_addr0[13:13];
    assign _2397 = ~ _2396;
    assign _6108 = _332[0:0];
    assign _6109 = ~ _6108;
    assign _6104 = _1597[4:0];
    assign _6106 = _6104 == _3166;
    assign _6101 = _1597[5:5];
    assign _6103 = _6101 == _1325;
    assign _6107 = _6103 & _6106;
    assign _6110 = _6107 & _6109;
    assign _6111 = _6110 ? _1527 : _2381;
    assign _6112 = _4226 ? _6111 : _2381;
    assign _229 = _6112;
    always @(posedge _386) begin
        if (_384)
            _2381 <= _1549;
        else
            _2381 <= _229;
    end
    assign _2382 = { _2321,
                     _2381 };
    assign _2383 = _2382[12:0];
    assign _6118 = _2378 + _5954;
    assign _6115 = _2378 + _5954;
    assign _6113 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6116 = _6113 ? _6115 : _2378;
    assign _6119 = f_pkt_acc0 ? _6118 : _6116;
    assign _6121 = _5490 ? _1340 : _6119;
    assign _230 = _6121;
    always @(posedge _386) begin
        if (_384)
            _2378 <= _1340;
        else
            _2378 <= _230;
    end
    assign _2384 = _2378 < _2383;
    assign _2398 = _2384 & _2397;
    assign _2401 = _2398 & _2400;
    assign _6124 = f_pkt_g1 ? _1540 : _1541;
    assign _6126 = f_pkt_g0 ? _2855 : _6124;
    assign _231 = _6126;
    always @(posedge _386) begin
        if (_384)
            _2018 <= _2855;
        else
            _2018 <= _231;
    end
    assign _2372 = _2018 == _2855;
    assign f_pkt_wr0 = f_rmw_go & _2372;
    assign _2370 = ~ f_pkt_wv0;
    assign _2374 = _2370 | f_pkt_wr0;
    assign _2365 = _2322 & _2063;
    assign f_pkt_push0 = _2364 & _2365;
    assign _2375 = f_pkt_push0 & _2374;
    assign f_pkt_acc0 = _2375 & _2401;
    assign _6130 = f_pkt_acc0 ? _3983 : _6128;
    assign _6132 = f_spec_we ? _1325 : _6130;
    assign _232 = _6132;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wv0 <= _1325;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2524 = _2322 & _2063;
    assign _2525 = _2524 & f_pkt_wv0;
    assign _2528 = f_pkt_tx_req0 | _2525;
    assign _2529 = ~ _2528;
    assign _2530 = _2504 & _2529;
    assign f_pkt_g1 = _2530 & _2552;
    assign _2593 = f_pkt_g1 ? _2592 : _2415;
    assign _2596 = f_pkt_g0 ? _2595 : _2593;
    assign _2014 = ~ _2013;
    assign f_rmw_go = _1975 & _2014;
    assign _2597 = f_rmw_go ? _2416 : _2596;
    assign _6133 = _2597[3:0];
    assign _233 = _6133;
    always @(posedge _386) begin
        if (_384)
            _2963 <= _2494;
        else
            _2963 <= _233;
    end
    always @* begin
        case (_2963)
        0:
            _2980 <= _2964;
        1:
            _2980 <= _2965;
        2:
            _2980 <= _2966;
        3:
            _2980 <= _2967;
        4:
            _2980 <= _2968;
        5:
            _2980 <= _2969;
        6:
            _2980 <= _2970;
        7:
            _2980 <= _2971;
        8:
            _2980 <= _2972;
        9:
            _2980 <= _2973;
        10:
            _2980 <= _2974;
        11:
            _2980 <= _2975;
        12:
            _2980 <= _2976;
        13:
            _2980 <= _2977;
        14:
            _2980 <= _2978;
        default:
            _2980 <= _2979;
        endcase
    end
    assign _6134 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6136 = _5490 ? _1325 : _6134;
    assign _6138 = _5488 ? _1325 : _6136;
    assign _234 = _6138;
    always @(posedge _386) begin
        if (_384)
            _2520 <= _1325;
        else
            _2520 <= _234;
    end
    assign _6142 = _2520 ? _2980 : _6141;
    assign _235 = _6142;
    always @(posedge _386) begin
        if (_384)
            _6141 <= _1549;
        else
            _6141 <= _235;
    end
    assign _236 = _6141;
    assign _4739 = _4551 == _3196;
    assign _4740 = _4548 & _4739;
    always @(posedge _386) begin
        if (_384)
            _4741 <= _1608;
        else
            if (_4740)
                _4741 <= _4541;
    end
    assign _4733 = _4551 == _3190;
    assign _4734 = _4548 & _4733;
    always @(posedge _386) begin
        if (_384)
            _4735 <= _1608;
        else
            if (_4734)
                _4735 <= _4541;
    end
    assign _4727 = _4551 == _3184;
    assign _4728 = _4548 & _4727;
    always @(posedge _386) begin
        if (_384)
            _4729 <= _1608;
        else
            if (_4728)
                _4729 <= _4541;
    end
    assign _4721 = _4551 == _3178;
    assign _4722 = _4548 & _4721;
    always @(posedge _386) begin
        if (_384)
            _4723 <= _1608;
        else
            if (_4722)
                _4723 <= _4541;
    end
    assign _4715 = _4551 == _3172;
    assign _4716 = _4548 & _4715;
    always @(posedge _386) begin
        if (_384)
            _4717 <= _1608;
        else
            if (_4716)
                _4717 <= _4541;
    end
    assign _4709 = _4551 == _3166;
    assign _4710 = _4548 & _4709;
    always @(posedge _386) begin
        if (_384)
            _4711 <= _1608;
        else
            if (_4710)
                _4711 <= _4541;
    end
    assign _4703 = _4551 == _3160;
    assign _4704 = _4548 & _4703;
    always @(posedge _386) begin
        if (_384)
            _4705 <= _1608;
        else
            if (_4704)
                _4705 <= _4541;
    end
    assign _4697 = _4551 == _3154;
    assign _4698 = _4548 & _4697;
    always @(posedge _386) begin
        if (_384)
            _4699 <= _1608;
        else
            if (_4698)
                _4699 <= _4541;
    end
    assign _4691 = _4551 == _3148;
    assign _4692 = _4548 & _4691;
    always @(posedge _386) begin
        if (_384)
            _4693 <= _1608;
        else
            if (_4692)
                _4693 <= _4541;
    end
    assign _4685 = _4551 == _3142;
    assign _4686 = _4548 & _4685;
    always @(posedge _386) begin
        if (_384)
            _4687 <= _1608;
        else
            if (_4686)
                _4687 <= _4541;
    end
    assign _4679 = _4551 == _3136;
    assign _4680 = _4548 & _4679;
    always @(posedge _386) begin
        if (_384)
            _4681 <= _1608;
        else
            if (_4680)
                _4681 <= _4541;
    end
    assign _4673 = _4551 == _3130;
    assign _4674 = _4548 & _4673;
    always @(posedge _386) begin
        if (_384)
            _4675 <= _1608;
        else
            if (_4674)
                _4675 <= _4541;
    end
    assign _4667 = _4551 == _3124;
    assign _4668 = _4548 & _4667;
    always @(posedge _386) begin
        if (_384)
            _4669 <= _1608;
        else
            if (_4668)
                _4669 <= _4541;
    end
    assign _4661 = _4551 == _3118;
    assign _4662 = _4548 & _4661;
    always @(posedge _386) begin
        if (_384)
            _4663 <= _1608;
        else
            if (_4662)
                _4663 <= _4541;
    end
    assign _4655 = _4551 == _3112;
    assign _4656 = _4548 & _4655;
    always @(posedge _386) begin
        if (_384)
            _4657 <= _1608;
        else
            if (_4656)
                _4657 <= _4541;
    end
    assign _4649 = _4551 == _3106;
    assign _4650 = _4548 & _4649;
    always @(posedge _386) begin
        if (_384)
            _4651 <= _1608;
        else
            if (_4650)
                _4651 <= _4541;
    end
    assign _4643 = _4551 == _3100;
    assign _4644 = _4548 & _4643;
    always @(posedge _386) begin
        if (_384)
            _4645 <= _1608;
        else
            if (_4644)
                _4645 <= _4541;
    end
    assign _4637 = _4551 == _3094;
    assign _4638 = _4548 & _4637;
    always @(posedge _386) begin
        if (_384)
            _4639 <= _1608;
        else
            if (_4638)
                _4639 <= _4541;
    end
    assign _4631 = _4551 == _3088;
    assign _4632 = _4548 & _4631;
    always @(posedge _386) begin
        if (_384)
            _4633 <= _1608;
        else
            if (_4632)
                _4633 <= _4541;
    end
    assign _4625 = _4551 == _3082;
    assign _4626 = _4548 & _4625;
    always @(posedge _386) begin
        if (_384)
            _4627 <= _1608;
        else
            if (_4626)
                _4627 <= _4541;
    end
    assign _4619 = _4551 == _3076;
    assign _4620 = _4548 & _4619;
    always @(posedge _386) begin
        if (_384)
            _4621 <= _1608;
        else
            if (_4620)
                _4621 <= _4541;
    end
    assign _4613 = _4551 == _3070;
    assign _4614 = _4548 & _4613;
    always @(posedge _386) begin
        if (_384)
            _4615 <= _1608;
        else
            if (_4614)
                _4615 <= _4541;
    end
    assign _4607 = _4551 == _3064;
    assign _4608 = _4548 & _4607;
    always @(posedge _386) begin
        if (_384)
            _4609 <= _1608;
        else
            if (_4608)
                _4609 <= _4541;
    end
    assign _4601 = _4551 == _3058;
    assign _4602 = _4548 & _4601;
    always @(posedge _386) begin
        if (_384)
            _4603 <= _1608;
        else
            if (_4602)
                _4603 <= _4541;
    end
    assign _4595 = _4551 == _3052;
    assign _4596 = _4548 & _4595;
    always @(posedge _386) begin
        if (_384)
            _4597 <= _1608;
        else
            if (_4596)
                _4597 <= _4541;
    end
    assign _4589 = _4551 == _3046;
    assign _4590 = _4548 & _4589;
    always @(posedge _386) begin
        if (_384)
            _4591 <= _1608;
        else
            if (_4590)
                _4591 <= _4541;
    end
    assign _4583 = _4551 == _3040;
    assign _4584 = _4548 & _4583;
    always @(posedge _386) begin
        if (_384)
            _4585 <= _1608;
        else
            if (_4584)
                _4585 <= _4541;
    end
    assign _4577 = _4551 == _3034;
    assign _4578 = _4548 & _4577;
    always @(posedge _386) begin
        if (_384)
            _4579 <= _1608;
        else
            if (_4578)
                _4579 <= _4541;
    end
    assign _4571 = _4551 == _3028;
    assign _4572 = _4548 & _4571;
    always @(posedge _386) begin
        if (_384)
            _4573 <= _1608;
        else
            if (_4572)
                _4573 <= _4541;
    end
    assign _4565 = _4551 == _3022;
    assign _4566 = _4548 & _4565;
    always @(posedge _386) begin
        if (_384)
            _4567 <= _1608;
        else
            if (_4566)
                _4567 <= _4541;
    end
    assign _4559 = _4551 == _3016;
    assign _4560 = _4548 & _4559;
    always @(posedge _386) begin
        if (_384)
            _4561 <= _1608;
        else
            if (_4560)
                _4561 <= _4541;
    end
    assign _6144 = _4551 + _3016;
    assign _6145 = _4548 ? _6144 : _4551;
    assign _237 = _6145;
    always @(posedge _386) begin
        if (_384)
            _4551 <= _3010;
        else
            _4551 <= _237;
    end
    assign _4553 = _4551 == _3010;
    assign _4554 = _4548 & _4553;
    assign _6153 = _6152 ? g_byte_0 : _6150;
    assign _6151 = _6147 ? g_byte_0 : _6150;
    assign _6154 = _3803 ? _6153 : _6151;
    assign _238 = _6154;
    always @(posedge _386) begin
        if (_384)
            _6150 <= _1549;
        else
            _6150 <= _238;
    end
    assign _6375 = _3796 ? _6150 : g_byte_0;
    assign _6162 = _6161 ? f_eng_d : _6159;
    assign _6160 = _6156 ? f_eng_d : _6159;
    assign _6163 = _3865 ? _6162 : _6160;
    assign _6164 = _253 ? _6159 : _6163;
    assign _239 = _6164;
    always @(posedge _386) begin
        if (_384)
            _6159 <= _1549;
        else
            _6159 <= _239;
    end
    assign _4521 = f_rx_sr[0:0];
    assign _4523 = { _4521,
                     _1536 };
    assign _4519 = f_rx_sr[7:7];
    assign _4520 = { _1536,
                     _4519 };
    assign _4524 = f_rx_msb ? _4523 : _4520;
    assign _4514 = f_rx_sr[1:0];
    assign _4516 = { _4514,
                     _7946 };
    assign _4512 = f_rx_sr[7:6];
    assign _4513 = { _7946,
                     _4512 };
    assign _4517 = f_rx_msb ? _4516 : _4513;
    assign _4507 = f_rx_sr[2:0];
    assign _4509 = { _4507,
                     _3010 };
    assign _4505 = f_rx_sr[7:5];
    assign _4506 = { _3010,
                     _4505 };
    assign _4510 = f_rx_msb ? _4509 : _4506;
    assign _4500 = f_rx_sr[3:0];
    assign _4502 = { _4500,
                     _2494 };
    assign _4498 = f_rx_sr[7:4];
    assign _4499 = { _2494,
                     _4498 };
    assign _4503 = f_rx_msb ? _4502 : _4499;
    assign _4493 = f_rx_sr[4:0];
    assign _4495 = { _4493,
                     _1333 };
    assign _4491 = f_rx_sr[7:3];
    assign _4492 = { _1333,
                     _4491 };
    assign _4496 = f_rx_msb ? _4495 : _4492;
    assign _4486 = f_rx_sr[5:0];
    assign _4488 = { _4486,
                     _2855 };
    assign _4484 = f_rx_sr[7:2];
    assign _4485 = { _2855,
                     _4484 };
    assign _4489 = f_rx_msb ? _4488 : _4485;
    assign _4479 = f_rx_sr[6:0];
    assign _4481 = { _4479,
                     _1325 };
    assign _4477 = f_rx_sr[7:1];
    assign _4478 = { _1325,
                     _4477 };
    assign _4482 = f_rx_msb ? _4481 : _4478;
    assign _6168 = f_a_rx_op == _1541;
    assign _6170 = _6168 ? _3983 : f_rx_msb;
    assign _6166 = f_a_rx_op == _1540;
    assign _6172 = _6166 ? _1325 : _6170;
    assign _6173 = f_act_en ? _6172 : f_rx_msb;
    assign _240 = _6173;
    always @(posedge _386) begin
        if (_384)
            f_rx_msb <= _1325;
        else
            f_rx_msb <= _240;
    end
    assign _4475 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4470 = _2454 - f_rx_n;
    assign _4471 = _4470[2:0];
    always @* begin
        case (_4471)
        0:
            _4525 <= _4475;
        1:
            _4525 <= _4482;
        2:
            _4525 <= _4489;
        3:
            _4525 <= _4496;
        4:
            _4525 <= _4503;
        5:
            _4525 <= _4510;
        6:
            _4525 <= _4517;
        default:
            _4525 <= _4524;
        endcase
    end
    assign _6260 = _6242[3:0];
    assign _6259 = f_rx_sr[3:0];
    assign _6261 = { _6259,
                     _6260 };
    assign _6257 = _6242[1:0];
    assign _6256 = f_rx_sr[5:0];
    assign _6258 = { _6256,
                     _6257 };
    assign _6254 = _6242[0:0];
    assign _6253 = f_rx_sr[6:0];
    assign _6255 = { _6253,
                     _6254 };
    always @* begin
        case (_6221)
        0:
            _6262 <= _6255;
        1:
            _6262 <= _6258;
        2:
            _6262 <= _6261;
        default:
            _6262 <= _6242;
        endcase
    end
    assign _6250 = f_rx_sr[7:4];
    assign _6249 = _6242[3:0];
    assign _6251 = { _6249,
                     _6250 };
    assign _6247 = f_rx_sr[7:2];
    assign _6246 = _6242[1:0];
    assign _6248 = { _6246,
                     _6247 };
    assign _6244 = f_rx_sr[7:1];
    always @* begin
        case (_6221)
        0:
            _6241 <= _2712;
        1:
            _6241 <= _2713;
        2:
            _6241 <= _2714;
        default:
            _6241 <= _1547;
        endcase
    end
    assign _6234 = _6232[7:4];
    assign _6235 = { _2494,
                     _6234 };
    assign _6230 = _6228[7:2];
    assign _6231 = { _2855,
                     _6230 };
    assign _6226 = f_pins_s[7:1];
    assign _6227 = { _1325,
                     _6226 };
    assign _6224 = _6212[0:0];
    assign _6228 = _6224 ? _6227 : f_pins_s;
    assign _6223 = _6212[1:1];
    assign _6232 = _6223 ? _6231 : _6228;
    assign _6222 = _6212[2:2];
    assign _6236 = _6222 ? _6235 : _6232;
    assign _6242 = _6236 & _6241;
    assign _6243 = _6242[0:0];
    assign _6245 = { _6243,
                     _6244 };
    always @* begin
        case (_6221)
        0:
            _6252 <= _6245;
        1:
            _6252 <= _6248;
        2:
            _6252 <= _6251;
        default:
            _6252 <= _6242;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6263 <= f_rx_sr;
        1:
            _6263 <= _6252;
        2:
            _6263 <= _6262;
        default:
            _6263 <= f_rx_sr;
        endcase
    end
    assign _6264 = f_act_en ? _6263 : f_rx_sr;
    assign _241 = _6264;
    always @(posedge _386) begin
        if (_384)
            f_rx_sr <= _1549;
        else
            f_rx_sr <= _241;
    end
    assign _4526 = f_partial ? _4525 : f_rx_sr;
    always @(posedge _386) begin
        if (_384)
            f_eng_d <= _1549;
        else
            f_eng_d <= _4526;
    end
    assign _6161 = f_eng_wait & f_eng_push;
    assign _6365 = _6161 ? f_eng_wait : _1325;
    assign _6155 = ~ f_eng_wait;
    assign _6156 = _6155 & f_eng_push;
    assign _6363 = _6156 ? _3983 : f_eng_wait;
    assign _6352 = _6350[3:0];
    assign _6219 = _6215[4:3];
    assign _6277 = _1527[4:0];
    assign _6273 = _1597[3:0];
    assign _6275 = _6273 == _2434;
    assign _6270 = _1597[4:4];
    assign _6271 = ~ _6270;
    assign _6268 = _1597[5:5];
    assign _6266 = _1511 == _1333;
    assign _6267 = _1510 & _6266;
    assign _6269 = _6267 & _6268;
    assign _6272 = _6269 & _6271;
    assign _6276 = _6272 & _6275;
    assign _6278 = _6276 ? _6277 : _6215;
    assign _242 = _6278;
    always @(posedge _386) begin
        if (_384)
            _6215 <= _3010;
        else
            _6215 <= _242;
    end
    assign _6216 = _6215[2:0];
    assign _6212 = _6207[2:0];
    assign _6217 = _6212 == _6216;
    assign _6220 = _6217 ? _6219 : _2855;
    assign _6206 = _6198[39:35];
    assign _6205 = _6198[34:30];
    assign _6204 = _6198[29:25];
    assign _6203 = _6198[24:20];
    assign _6202 = _6198[19:15];
    assign _6201 = _6198[14:10];
    assign _6200 = _6198[9:5];
    assign _6292 = _1527[4:0];
    assign _6289 = _1597[2:0];
    assign _6291 = _6289 == _1333;
    assign _6293 = _6291 ? _6292 : _6197;
    assign _6294 = _6288 ? _6293 : _6197;
    assign _243 = _6294;
    always @(posedge _386) begin
        if (_384)
            _6197 <= _3010;
        else
            _6197 <= _243;
    end
    assign _6298 = _1527[4:0];
    assign _6295 = _1597[2:0];
    assign _6297 = _6295 == _3706;
    assign _6299 = _6297 ? _6298 : _6194;
    assign _6300 = _6288 ? _6299 : _6194;
    assign _244 = _6300;
    always @(posedge _386) begin
        if (_384)
            _6194 <= _3016;
        else
            _6194 <= _244;
    end
    assign _6304 = _1527[4:0];
    assign _6301 = _1597[2:0];
    assign _6303 = _6301 == _3712;
    assign _6305 = _6303 ? _6304 : _6191;
    assign _6306 = _6288 ? _6305 : _6191;
    assign _245 = _6306;
    always @(posedge _386) begin
        if (_384)
            _6191 <= _3022;
        else
            _6191 <= _245;
    end
    assign _6310 = _1527[4:0];
    assign _6307 = _1597[2:0];
    assign _6309 = _6307 == _3718;
    assign _6311 = _6309 ? _6310 : _6188;
    assign _6312 = _6288 ? _6311 : _6188;
    assign _246 = _6312;
    always @(posedge _386) begin
        if (_384)
            _6188 <= _3028;
        else
            _6188 <= _246;
    end
    assign _6316 = _1527[4:0];
    assign _6313 = _1597[2:0];
    assign _6315 = _6313 == _3724;
    assign _6317 = _6315 ? _6316 : _6185;
    assign _6318 = _6288 ? _6317 : _6185;
    assign _247 = _6318;
    always @(posedge _386) begin
        if (_384)
            _6185 <= _3034;
        else
            _6185 <= _247;
    end
    assign _6322 = _1527[4:0];
    assign _6319 = _1597[2:0];
    assign _6321 = _6319 == _3730;
    assign _6323 = _6321 ? _6322 : _6182;
    assign _6324 = _6288 ? _6323 : _6182;
    assign _248 = _6324;
    always @(posedge _386) begin
        if (_384)
            _6182 <= _3040;
        else
            _6182 <= _248;
    end
    assign _6328 = _1527[4:0];
    assign _6325 = _1597[2:0];
    assign _6327 = _6325 == _3736;
    assign _6329 = _6327 ? _6328 : _6179;
    assign _6330 = _6288 ? _6329 : _6179;
    assign _249 = _6330;
    always @(posedge _386) begin
        if (_384)
            _6179 <= _3046;
        else
            _6179 <= _249;
    end
    assign _6334 = _1527[4:0];
    assign _6331 = _1597[2:0];
    assign _6333 = _6331 == _3742;
    assign _6335 = _6333 ? _6334 : _6176;
    assign _6286 = _1597[3:3];
    assign _6287 = ~ _6286;
    assign _6284 = _1597[4:4];
    assign _6282 = _1597[5:5];
    assign _6280 = _1511 == _1333;
    assign _6281 = _1510 & _6280;
    assign _6283 = _6281 & _6282;
    assign _6285 = _6283 & _6284;
    assign _6288 = _6285 & _6287;
    assign _6336 = _6288 ? _6335 : _6176;
    assign _250 = _6336;
    always @(posedge _386) begin
        if (_384)
            _6176 <= _3052;
        else
            _6176 <= _250;
    end
    assign _6198 = { _6176,
                     _6179,
                     _6182,
                     _6185,
                     _6188,
                     _6191,
                     _6194,
                     _6197 };
    assign _6199 = _6198[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6207 <= _6199;
        1:
            _6207 <= _6200;
        2:
            _6207 <= _6201;
        3:
            _6207 <= _6202;
        4:
            _6207 <= _6203;
        5:
            _6207 <= _6204;
        6:
            _6207 <= _6205;
        default:
            _6207 <= _6206;
        endcase
    end
    assign _6208 = _6207[4:3];
    assign _6210 = _6208 == _2855;
    assign _6211 = ~ _6210;
    assign _6221 = _6211 ? _6208 : _6220;
    always @* begin
        case (_6221)
        0:
            _6349 <= _3016;
        1:
            _6349 <= _3022;
        2:
            _6349 <= _3034;
        default:
            _6349 <= _3058;
        endcase
    end
    assign _6344 = { gnd,
                     f_rx_n };
    assign _6350 = _6344 + _6349;
    assign _6351 = _3058 < _6350;
    assign _6354 = _6351 ? _2454 : _6352;
    assign _6340 = f_a_rx_op == _1599;
    assign _6342 = _6340 ? _2494 : f_rx_n;
    assign _6338 = f_a_rx_op == _1541;
    assign _6355 = _6338 ? _6354 : _6342;
    assign _6337 = f_a_rx_op == _1540;
    assign _6356 = _6337 ? _6354 : _6355;
    assign _6357 = f_act_en ? _6356 : f_rx_n;
    assign _251 = _6357;
    always @(posedge _386) begin
        if (_384)
            f_rx_n <= _2494;
        else
            f_rx_n <= _251;
    end
    assign _3852 = f_rx_n == _2494;
    assign _3853 = ~ _3852;
    assign _2708 = _950[102:100];
    assign _2707 = _940[102:100];
    assign _2706 = _930[102:100];
    assign _2705 = _409[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2705;
        1:
            f_w_rx_pin <= _2706;
        2:
            f_w_rx_pin <= _2707;
        default:
            f_w_rx_pin <= _2708;
        endcase
    end
    assign _3845 = f_w_rx_pin[0:0];
    assign _3844 = ~ f_entry_now;
    assign f_partial = _3844 & _3845;
    assign _3847 = ~ f_partial;
    assign _3854 = _3847 | _3853;
    assign _2700 = _950[97:96];
    assign _2699 = _940[97:96];
    assign _2698 = _930[97:96];
    assign _2697 = _409[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2697;
        1:
            f_w_rx_op <= _2698;
        2:
            f_w_rx_op <= _2699;
        default:
            f_w_rx_op <= _2700;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2855 : f_w_rx_op;
    assign _3842 = f_a_rx_op == _1599;
    assign _3843 = f_act_en & _3842;
    assign _3855 = _3843 & _3854;
    always @(posedge _386) begin
        if (_384)
            f_eng_push <= _1325;
        else
            f_eng_push <= _3855;
    end
    assign _3864 = f_eng_wait | f_eng_push;
    assign _3861 = _3796 | _3799;
    assign _3862 = ~ _3861;
    assign _3860 = ~ _3760;
    assign _3863 = _3860 & _3862;
    assign _3865 = _3863 & _3864;
    assign _6366 = _3865 ? _6365 : _6363;
    assign _5263 = _1460[6:6];
    always @(posedge _386) begin
        if (_384)
            _6360 <= _1325;
        else
            _6360 <= f_viol_now;
    end
    assign _252 = _6360;
    assign _6361 = _252 & _5263;
    assign _253 = _6361;
    assign _6368 = _253 ? _1325 : _6366;
    assign _254 = _6368;
    always @(posedge _386) begin
        if (_384)
            f_eng_wait <= _1325;
        else
            f_eng_wait <= _254;
    end
    assign _6374 = f_eng_wait ? _6159 : f_eng_d;
    assign _6152 = _3796 & _3799;
    assign _6372 = _6152 ? _3796 : _1325;
    assign _3797 = _1924 & _1662;
    assign _3798 = ~ _3797;
    assign _1961 = ~ g_rx_push;
    assign _1955 = g_bitpos_0 + _3706;
    assign _1950 = ~ _1872;
    assign g_tx_bit_0 = _1940 & _1948;
    assign _1951 = g_tx_bit_0 & _1950;
    assign _1952 = _1951 & g_data_left_0;
    assign _1953 = _1908 | _1952;
    assign _1956 = _1953 ? _1955 : g_bitpos_0;
    assign _1958 = _1956 == _1333;
    assign _1959 = ~ _1958;
    assign _1920 = _1919 & _1662;
    assign _1960 = _1920 & _1959;
    assign _1962 = _1960 & _1961;
    always @(posedge _386) begin
        if (_384)
            _1965 <= _1325;
        else
            _1965 <= _1962;
    end
    assign _1913 = g_bitpos_0 == _3742;
    assign g_rx_push = _1908 & _1913;
    always @(posedge _386) begin
        if (_384)
            g_push_r <= _1325;
        else
            g_push_r <= g_rx_push;
    end
    assign _1966 = g_push_r | _1965;
    assign _3799 = _1966 & _3798;
    assign _6146 = ~ _3796;
    assign _6147 = _6146 & _3799;
    assign _6370 = _6147 ? _3983 : _3796;
    assign _6373 = _3803 ? _6372 : _6370;
    assign _255 = _6373;
    always @(posedge _386) begin
        if (_384)
            _3796 <= _1325;
        else
            _3796 <= _255;
    end
    assign _3802 = _3796 | _3799;
    assign _3801 = ~ _3760;
    assign _3803 = _3801 & _3802;
    assign _6376 = _3803 ? _6375 : _6374;
    assign _6377 = _3760 ? g_byte : _6376;
    assign _256 = _6377;
    assign _257 = _256;
    assign _4540 = { gnd,
                     _257 };
    assign _6378 = _5711 ? _1527 : _4538;
    assign _258 = _6378;
    always @(posedge _386) begin
        if (_384)
            _4538 <= _1549;
        else
            _4538 <= _258;
    end
    assign _6379 = _1597[15:15];
    assign _5710 = _1511 == _3724;
    assign _5711 = _1510 & _5710;
    assign _6380 = _5711 ? _6379 : _4535;
    assign _259 = _6380;
    always @(posedge _386) begin
        if (_384)
            _4535 <= _1325;
        else
            _4535 <= _259;
    end
    assign _4539 = { _4535,
                     _4538 };
    assign _4541 = _295 ? _4540 : _4539;
    always @(posedge _386) begin
        if (_384)
            _4555 <= _1608;
        else
            if (_4554)
                _4555 <= _4541;
    end
    assign _6386 = _4532 + _3016;
    assign _6383 = ~ f_tx_empty;
    assign _3974 = ~ _1662;
    assign _3975 = _1924 & _3974;
    assign _3976 = ~ _3975;
    assign _3977 = _3973 & _3976;
    assign _3958 = ~ _2063;
    assign _3959 = _2322 & _3958;
    assign _3960 = ~ _3959;
    assign _3961 = _3957 & _3960;
    assign _3978 = _3961 | _3977;
    assign _3943 = f_a_tx_op == _1541;
    assign _3937 = _2664[28:27];
    assign _3936 = _532[28:27];
    assign _3938 = _1996 ? _3937 : _3936;
    assign _3934 = _950[95:94];
    assign _3933 = _940[95:94];
    assign _3932 = _930[95:94];
    assign _3931 = _409[95:94];
    always @* begin
        case (f_winner)
        0:
            _3935 <= _3931;
        1:
            _3935 <= _3932;
        2:
            _3935 <= _3933;
        default:
            _3935 <= _3934;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3938 : _3935;
    assign _3941 = f_a_tx_op == _1540;
    assign _3944 = _3941 | _3943;
    assign _6381 = f_act_en & _3944;
    assign _6382 = _6381 | _3978;
    assign _260 = _6382;
    assign _6384 = _260 & _6383;
    assign _6387 = _6384 ? _6386 : _4532;
    assign _261 = _6387;
    always @(posedge _386) begin
        if (_384)
            _4532 <= _3010;
        else
            _4532 <= _261;
    end
    always @* begin
        case (_4532)
        0:
            _4742 <= _4555;
        1:
            _4742 <= _4561;
        2:
            _4742 <= _4567;
        3:
            _4742 <= _4573;
        4:
            _4742 <= _4579;
        5:
            _4742 <= _4585;
        6:
            _4742 <= _4591;
        7:
            _4742 <= _4597;
        8:
            _4742 <= _4603;
        9:
            _4742 <= _4609;
        10:
            _4742 <= _4615;
        11:
            _4742 <= _4621;
        12:
            _4742 <= _4627;
        13:
            _4742 <= _4633;
        14:
            _4742 <= _4639;
        15:
            _4742 <= _4645;
        16:
            _4742 <= _4651;
        17:
            _4742 <= _4657;
        18:
            _4742 <= _4663;
        19:
            _4742 <= _4669;
        20:
            _4742 <= _4675;
        21:
            _4742 <= _4681;
        22:
            _4742 <= _4687;
        23:
            _4742 <= _4693;
        24:
            _4742 <= _4699;
        25:
            _4742 <= _4705;
        26:
            _4742 <= _4711;
        27:
            _4742 <= _4717;
        28:
            _4742 <= _4723;
        29:
            _4742 <= _4729;
        30:
            _4742 <= _4735;
        default:
            _4742 <= _4741;
        endcase
    end
    assign _4743 = _4742[7:0];
    assign _5719 = ~ _2063;
    assign _5720 = _2322 & _5719;
    assign _5721 = _5720 ? _236 : _4743;
    assign _262 = _2515;
    assign _3954 = ~ _262;
    assign _3952 = ~ _2063;
    assign _3953 = _2322 & _3952;
    assign _3955 = _3953 ? _3954 : f_tx_empty;
    assign _5723 = _3955 ? _1547 : _5721;
    assign _6394 = g_byte[7:1];
    assign _6395 = { _4050,
                     _6394 };
    assign _6392 = g_byte[6:0];
    assign _6393 = { _6392,
                     _4050 };
    assign _6396 = _5718 ? _6395 : _6393;
    assign _6397 = _2306 ? _6396 : _6391;
    assign _6398 = _2293 ? _6397 : _6391;
    assign _6399 = _2271 ? _6398 : _6391;
    assign _6400 = _4059 ? _6391 : _6399;
    assign _6388 = g_data_left ? _5724 : g_byte;
    assign _6389 = _2270 ? g_byte : _6388;
    assign _6390 = _2346 ? _6389 : g_byte;
    assign _6391 = _2338 ? _6390 : g_byte;
    assign _6401 = _2257 ? _6400 : _6391;
    assign _263 = _6401;
    always @(posedge _386) begin
        if (_384)
            g_byte <= _1549;
        else
            g_byte <= _263;
    end
    assign _5724 = _3950 ? _5723 : g_byte;
    assign _5725 = _5724[0:0];
    assign _5733 = { _5725,
                     _5726,
                     _5727,
                     _5728,
                     _5729,
                     _5730,
                     _5731,
                     _5732 };
    assign _5718 = _2062[5:5];
    assign _5734 = _5718 ? _5724 : _5733;
    assign _5735 = _5734[0:0];
    assign _6409 = g_bitpos + _3706;
    assign _6410 = _2306 ? _6409 : _6407;
    assign _6411 = _2293 ? _6410 : _6407;
    assign _6412 = _2271 ? _6411 : _6407;
    assign _6413 = _4059 ? _6407 : _6412;
    assign _6403 = g_bitpos + _3706;
    assign _6404 = g_data_left ? _6403 : g_bitpos;
    assign _6405 = _2270 ? g_bitpos : _6404;
    assign _6406 = _2346 ? _6405 : g_bitpos;
    assign _6407 = _2338 ? _6406 : g_bitpos;
    assign _6414 = _2257 ? _6413 : _6407;
    assign _6416 = _4011 ? _1333 : _6414;
    assign _264 = _6416;
    always @(posedge _386) begin
        if (_384)
            g_bitpos <= _1333;
        else
            g_bitpos <= _264;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5743 <= _5735;
        1:
            _5743 <= _5736;
        2:
            _5743 <= _5737;
        3:
            _5743 <= _5738;
        4:
            _5743 <= _5739;
        5:
            _5743 <= _5740;
        6:
            _5743 <= _5741;
        default:
            _5743 <= _5742;
        endcase
    end
    assign _5196 = _2062[7:7];
    assign _6427 = _332[0:0];
    assign _6428 = ~ _6427;
    assign _6423 = _1597[4:0];
    assign _6425 = _6423 == _3082;
    assign _6420 = _1597[5:5];
    assign _6422 = _6420 == _1325;
    assign _6426 = _6422 & _6425;
    assign _6429 = _6426 & _6428;
    assign _6430 = _6429 ? _1527 : _6419;
    assign _6431 = _4226 ? _6430 : _6419;
    assign _265 = _6431;
    always @(posedge _386) begin
        if (_384)
            _6419 <= _1549;
        else
            _6419 <= _265;
    end
    assign _6442 = _332[0:0];
    assign _6443 = ~ _6442;
    assign _6438 = _1597[4:0];
    assign _6440 = _6438 == _3088;
    assign _6435 = _1597[5:5];
    assign _6437 = _6435 == _1325;
    assign _6441 = _6437 & _6440;
    assign _6444 = _6441 & _6443;
    assign _6445 = _6444 ? _1527 : _6434;
    assign _6446 = _4226 ? _6445 : _6434;
    assign _266 = _6446;
    always @(posedge _386) begin
        if (_384)
            _6434 <= _1549;
        else
            _6434 <= _266;
    end
    assign _6457 = _332[0:0];
    assign _6458 = ~ _6457;
    assign _6453 = _1597[4:0];
    assign _6455 = _6453 == _3094;
    assign _6450 = _1597[5:5];
    assign _6452 = _6450 == _1325;
    assign _6456 = _6452 & _6455;
    assign _6459 = _6456 & _6458;
    assign _6460 = _6459 ? _1527 : _6449;
    assign _6461 = _4226 ? _6460 : _6449;
    assign _267 = _6461;
    always @(posedge _386) begin
        if (_384)
            _6449 <= _1549;
        else
            _6449 <= _267;
    end
    assign _6472 = _332[0:0];
    assign _6473 = ~ _6472;
    assign _6468 = _1597[4:0];
    assign _6470 = _6468 == _3100;
    assign _6465 = _1597[5:5];
    assign _6467 = _6465 == _1325;
    assign _6471 = _6467 & _6470;
    assign _6474 = _6471 & _6473;
    assign _6475 = _6474 ? _1527 : _6464;
    assign _6476 = _4226 ? _6475 : _6464;
    assign _268 = _6476;
    always @(posedge _386) begin
        if (_384)
            _6464 <= _1549;
        else
            _6464 <= _268;
    end
    assign _6637 = { _6464,
                     _6449,
                     _6434,
                     _6419 };
    assign _6630 = g_crc[30:0];
    assign _6632 = { _6630,
                     _1325 };
    assign _6623 = g_crc[31:31];
    assign _6624 = _4050 ^ _6623;
    assign _6626 = _6624 ? _6603 : _1516;
    assign _6620 = g_crc[30:0];
    assign _6622 = { _6620,
                     _1325 };
    assign _6627 = _6622 ^ _6626;
    assign _6484 = _332[0:0];
    assign _6485 = ~ _6484;
    assign _6480 = _1597[4:0];
    assign _6482 = _6480 == _3142;
    assign _6477 = _1597[5:5];
    assign _6479 = _6477 == _1325;
    assign _6483 = _6479 & _6482;
    assign _6486 = _6483 & _6485;
    assign _6487 = _6486 ? _1527 : _5906;
    assign _6488 = _4226 ? _6487 : _5906;
    assign _269 = _6488;
    always @(posedge _386) begin
        if (_384)
            _5906 <= _1549;
        else
            _5906 <= _269;
    end
    assign _5907 = _5906[5:0];
    assign _6616 = g_cnt[5:0];
    assign _6617 = _6616 < _5907;
    assign _6618 = ~ _6617;
    assign _6611 = g_cnt[15:6];
    assign _6613 = _6611 == _1337;
    assign _6614 = ~ _6613;
    assign _6496 = _332[0:0];
    assign _6497 = ~ _6496;
    assign _6492 = _1597[4:0];
    assign _6494 = _6492 == _3052;
    assign _6489 = _1597[5:5];
    assign _6491 = _6489 == _1325;
    assign _6495 = _6491 & _6494;
    assign _6498 = _6495 & _6497;
    assign _6499 = _6498 ? _1527 : _2301;
    assign _6500 = _4226 ? _6499 : _2301;
    assign _270 = _6500;
    always @(posedge _386) begin
        if (_384)
            _2301 <= _1549;
        else
            _2301 <= _270;
    end
    assign _5102 = _2301[6:6];
    assign _6610 = ~ _5102;
    assign _6615 = _6610 | _6614;
    assign _6619 = _6615 | _6618;
    assign _6628 = _6619 ? _6627 : _6609;
    assign _6629 = _2293 ? _6628 : _6609;
    assign _6511 = _332[0:0];
    assign _6512 = ~ _6511;
    assign _6507 = _1597[4:0];
    assign _6509 = _6507 == _3046;
    assign _6504 = _1597[5:5];
    assign _6506 = _6504 == _1325;
    assign _6510 = _6506 & _6509;
    assign _6513 = _6510 & _6512;
    assign _6514 = _6513 ? _1527 : _6503;
    assign _6515 = _4226 ? _6514 : _6503;
    assign _271 = _6515;
    always @(posedge _386) begin
        if (_384)
            _6503 <= _1549;
        else
            _6503 <= _271;
    end
    assign _6530 = _6503[5:0];
    assign _6525 = g_left - _5075;
    assign _6526 = _5191 ? _6525 : _6523;
    assign _6527 = _2271 ? _6526 : _6523;
    assign _6528 = _4059 ? _6523 : _6527;
    assign _6519 = g_left - _5075;
    assign _6520 = g_data_left ? g_left : _6519;
    assign _6521 = _2270 ? g_left : _6520;
    assign _6522 = _2346 ? _6521 : g_left;
    assign _6523 = _2338 ? _6522 : g_left;
    assign _6529 = _2257 ? _6528 : _6523;
    assign _6531 = _6517 ? _6530 : _6529;
    assign _6533 = _4011 ? _7946 : _6531;
    assign _272 = _6533;
    always @(posedge _386) begin
        if (_384)
            g_left <= _7946;
        else
            g_left <= _272;
    end
    assign _2344 = g_left == _7946;
    assign _2345 = ~ _2344;
    assign _5189 = ~ g_data_left;
    assign _5188 = _2257 & _2271;
    assign _5190 = _5188 & _5189;
    assign _5191 = _5190 & _2345;
    assign _6633 = _5191 ? _6632 : _6629;
    assign _2271 = ~ _2270;
    assign _6634 = _2271 ? _6633 : _6609;
    assign _6635 = _4059 ? _6609 : _6634;
    assign _6544 = _332[0:0];
    assign _6545 = ~ _6544;
    assign _6540 = _1597[4:0];
    assign _6542 = _6540 == _3058;
    assign _6537 = _1597[5:5];
    assign _6539 = _6537 == _1325;
    assign _6543 = _6539 & _6542;
    assign _6546 = _6543 & _6545;
    assign _6547 = _6546 ? _1527 : _6536;
    assign _6548 = _4226 ? _6547 : _6536;
    assign _273 = _6548;
    always @(posedge _386) begin
        if (_384)
            _6536 <= _1549;
        else
            _6536 <= _273;
    end
    assign _6559 = _332[0:0];
    assign _6560 = ~ _6559;
    assign _6555 = _1597[4:0];
    assign _6557 = _6555 == _3064;
    assign _6552 = _1597[5:5];
    assign _6554 = _6552 == _1325;
    assign _6558 = _6554 & _6557;
    assign _6561 = _6558 & _6560;
    assign _6562 = _6561 ? _1527 : _6551;
    assign _6563 = _4226 ? _6562 : _6551;
    assign _274 = _6563;
    always @(posedge _386) begin
        if (_384)
            _6551 <= _1549;
        else
            _6551 <= _274;
    end
    assign _6574 = _332[0:0];
    assign _6575 = ~ _6574;
    assign _6570 = _1597[4:0];
    assign _6572 = _6570 == _3070;
    assign _6567 = _1597[5:5];
    assign _6569 = _6567 == _1325;
    assign _6573 = _6569 & _6572;
    assign _6576 = _6573 & _6575;
    assign _6577 = _6576 ? _1527 : _6566;
    assign _6578 = _4226 ? _6577 : _6566;
    assign _275 = _6578;
    always @(posedge _386) begin
        if (_384)
            _6566 <= _1549;
        else
            _6566 <= _275;
    end
    assign _6589 = _332[0:0];
    assign _6590 = ~ _6589;
    assign _6585 = _1597[4:0];
    assign _6587 = _6585 == _3076;
    assign _6582 = _1597[5:5];
    assign _6584 = _6582 == _1325;
    assign _6588 = _6584 & _6587;
    assign _6591 = _6588 & _6590;
    assign _6592 = _6591 ? _1527 : _6581;
    assign _6593 = _4226 ? _6592 : _6581;
    assign _276 = _6593;
    always @(posedge _386) begin
        if (_384)
            _6581 <= _1549;
        else
            _6581 <= _276;
    end
    assign _6603 = { _6581,
                     _6566,
                     _6551,
                     _6536 };
    assign _6600 = g_crc[31:31];
    assign _6601 = _5745 ^ _6600;
    assign _6604 = _6601 ? _6603 : _1516;
    assign _6597 = g_crc[30:0];
    assign _6599 = { _6597,
                     _1325 };
    assign _6605 = _6599 ^ _6604;
    assign _6594 = g_crc[30:0];
    assign _6596 = { _6594,
                     _1325 };
    assign _6606 = g_data_left ? _6605 : _6596;
    assign _6607 = _2270 ? g_crc : _6606;
    assign _6608 = _2346 ? _6607 : g_crc;
    assign _6609 = _2338 ? _6608 : g_crc;
    assign _6636 = _2257 ? _6635 : _6609;
    assign _6638 = _4011 ? _6637 : _6636;
    assign _6640 = _3768 ? _1516 : _6638;
    assign _277 = _6640;
    always @(posedge _386) begin
        if (_384)
            g_crc <= _1516;
        else
            g_crc <= _277;
    end
    assign _5195 = g_crc[31:31];
    assign _5197 = _5195 ^ _5196;
    assign _5744 = g_data_left ? _5743 : _5197;
    assign _5745 = _2270 ? _4056 : _5744;
    assign _6641 = _2346 ? _5745 : g_last;
    assign _6642 = _2338 ? _6641 : g_last;
    assign _6644 = _2257 ? _6643 : _6642;
    assign _6646 = _4011 ? _3983 : _6644;
    assign _278 = _6646;
    always @(posedge _386) begin
        if (_384)
            g_last <= vdd;
        else
            g_last <= _278;
    end
    assign _4055 = ~ g_last;
    assign _4052 = _2261 == _1540;
    assign _4056 = _4052 ? _4055 : gnd;
    assign _6648 = _2091 == _1540;
    assign _6649 = _6648 ? _2081 : g_prev;
    assign _6650 = _2257 ? _6649 : g_prev;
    assign _6652 = _4011 ? _3983 : _6650;
    assign _279 = _6652;
    always @(posedge _386) begin
        if (_384)
            g_prev <= vdd;
        else
            g_prev <= _279;
    end
    assign _4049 = _2081 == g_prev;
    assign _6653 = _2184 ? _2081 : _4045;
    assign _6654 = _2257 ? _4045 : _6653;
    assign _280 = _6654;
    always @(posedge _386) begin
        if (_384)
            _4045 <= _1325;
        else
            _4045 <= _280;
    end
    assign _4041 = ~ _2184;
    assign _6656 = _2184 ? _3983 : _4039;
    assign _6658 = _2257 ? _1325 : _6656;
    assign _6660 = _4011 ? _1325 : _6658;
    assign _281 = _6660;
    always @(posedge _386) begin
        if (_384)
            _4039 <= _1325;
        else
            _4039 <= _281;
    end
    assign _4035 = ~ _2065;
    assign _4036 = _2093 & _4035;
    assign _4040 = _4036 & _4039;
    assign _4042 = _4040 & _4041;
    assign _4046 = _4042 ? _4045 : _2081;
    assign _4034 = _2091 == _1540;
    assign _4050 = _4034 ? _4049 : _4046;
    assign _4057 = _4050 == _4056;
    assign _4058 = ~ _4057;
    assign _4059 = _2270 & _4058;
    assign _6671 = _4059 ? _6666 : _6670;
    assign _6662 = g_cnt + _7531;
    assign _6663 = g_data_left ? _6662 : g_cnt;
    assign _6664 = _2270 ? g_cnt : _6663;
    assign _6665 = _2346 ? _6664 : g_cnt;
    assign _6666 = _2338 ? _6665 : g_cnt;
    assign _6672 = _2257 ? _6671 : _6666;
    assign _6674 = _4011 ? _1440 : _6672;
    assign _282 = _6674;
    always @(posedge _386) begin
        if (_384)
            g_cnt <= _1440;
        else
            g_cnt <= _282;
    end
    assign g_data_left = g_cnt < _2291;
    assign _2339 = _2270 | g_data_left;
    assign _2346 = _2339 | _2345;
    assign _6691 = _2346 ? _6690 : g_run;
    assign _6692 = _2338 ? _6691 : g_run;
    assign _6710 = _2257 ? _6709 : _6692;
    assign _6712 = _4011 ? _1333 : _6710;
    assign _283 = _6712;
    always @(posedge _386) begin
        if (_384)
            g_run <= _1333;
        else
            g_run <= _283;
    end
    assign _2269 = g_run == _2268;
    assign _6720 = _332[0:0];
    assign _6721 = ~ _6720;
    assign _6716 = _1597[4:0];
    assign _6718 = _6716 == _3040;
    assign _6713 = _1597[5:5];
    assign _6715 = _6713 == _1325;
    assign _6719 = _6715 & _6718;
    assign _6722 = _6719 & _6721;
    assign _6723 = _6722 ? _1527 : _2260;
    assign _6724 = _4226 ? _6723 : _2260;
    assign _284 = _6724;
    always @(posedge _386) begin
        if (_384)
            _2260 <= _1549;
        else
            _2260 <= _284;
    end
    assign _2261 = _2260[1:0];
    assign _2263 = _2261 == _2855;
    assign _2264 = ~ _2263;
    assign _2270 = _2264 & _2269;
    assign _3946 = ~ _2270;
    assign _3947 = _3946 & g_data_left;
    assign _3950 = _3947 & _3949;
    assign _2253 = ~ _2247;
    assign _2254 = _2250 & _2253;
    always @(posedge _386) begin
        if (_384)
            _2250 <= _1325;
        else
            _2250 <= _2247;
    end
    assign _2251 = ~ _2250;
    assign _2243 = _417[7:7];
    assign _2242 = _417[6:6];
    assign _2241 = _417[5:5];
    assign _2240 = _417[4:4];
    assign _2239 = _417[3:3];
    assign _2238 = _417[2:2];
    assign _2237 = _417[1:1];
    assign _2236 = _417[0:0];
    assign _2235 = _2068[2:0];
    always @* begin
        case (_2235)
        0:
            _2244 <= _2236;
        1:
            _2244 <= _2237;
        2:
            _2244 <= _2238;
        3:
            _2244 <= _2239;
        4:
            _2244 <= _2240;
        5:
            _2244 <= _2241;
        6:
            _2244 <= _2242;
        default:
            _2244 <= _2243;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2247 <= _1325;
        else
            _2247 <= _2244;
    end
    assign _2252 = _2247 & _2251;
    assign _2234 = _2062[2:2];
    assign _2255 = _2234 ? _2254 : _2252;
    assign _2334 = g_ph == _1440;
    assign _2209 = _2184 & _2208;
    assign _2210 = _2209 & g_hoff;
    assign _2331 = ~ _2210;
    assign _2330 = ~ _2204;
    assign _2332 = _2330 & _2331;
    assign _2335 = _2332 & _2334;
    assign _2336 = _2096 ? vdd : _2335;
    assign _2337 = _2065 ? _2255 : _2336;
    assign _2328 = ~ _2063;
    assign _2327 = _2059 | _2326;
    assign _2329 = _2327 & _2328;
    assign _2338 = _2329 & _2337;
    assign _3951 = _2338 & _3950;
    assign _3957 = _3951 & _3956;
    assign _6725 = ~ _2063;
    assign _6726 = _2322 & _6725;
    assign _6727 = _6726 & _3957;
    assign _6731 = _6727 ? _1325 : _6729;
    assign _5490 = _330 == _3706;
    assign _6733 = _5490 ? _1325 : _6731;
    assign _5486 = _330 == _3724;
    assign _5484 = _330 == _3712;
    assign _5487 = _5484 | _5486;
    assign _5488 = _5487 | _2636;
    assign _6735 = _5488 ? _1325 : _6733;
    assign _285 = _6735;
    always @(posedge _386) begin
        if (_384)
            _2515 <= _1325;
        else
            _2515 <= _285;
    end
    assign _6737 = _2515 | _6736;
    assign _286 = _6737;
    assign _2323 = ~ _2063;
    assign _2324 = _2322 & _2323;
    assign _2325 = _2090 & _2324;
    assign _2326 = _2325 & _286;
    assign _5788 = _2090 & _2088;
    assign _5787 = _2059 | _828;
    assign _5789 = _5787 | _5788;
    assign _5790 = _5789 | _2326;
    assign _5792 = _5790 & _5791;
    assign _6748 = _5792 ? _6747 : g_ph;
    assign _6750 = _4011 ? _1440 : _6748;
    assign _287 = _6750;
    always @(posedge _386) begin
        if (_384)
            g_ph <= _1440;
        else
            g_ph <= _287;
    end
    assign _2205 = g_ph < _2190;
    assign _2135 = _1729[7:7];
    assign _2134 = _1729[6:6];
    assign _2133 = _1729[5:5];
    assign _2132 = _1729[4:4];
    assign _2131 = _1729[3:3];
    assign _2130 = _1729[2:2];
    assign _2129 = _1729[1:1];
    assign _2128 = _1729[0:0];
    always @* begin
        case (_2069)
        0:
            _2136 <= _2128;
        1:
            _2136 <= _2129;
        2:
            _2136 <= _2130;
        3:
            _2136 <= _2131;
        4:
            _2136 <= _2132;
        5:
            _2136 <= _2133;
        6:
            _2136 <= _2134;
        default:
            _2136 <= _2135;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2139 <= _1325;
        else
            _2139 <= _2136;
    end
    assign _2140 = _2139 == _2081;
    assign _2159 = ~ g_hoff;
    assign _2160 = _2159 & _2140;
    assign _2208 = _2160 ? _2207 : _2205;
    assign _2199 = _2164[17:0];
    assign _2197 = _2164[18:18];
    assign _2198 = ~ _2197;
    assign _2200 = { _2198,
                     _2199 };
    assign _2195 = _2192[17:0];
    assign _2186 = _2108[15:1];
    assign _2187 = { _1325,
                     _2186 };
    always @(posedge _386) begin
        if (_384)
            _2190 <= _1440;
        else
            _2190 <= _2187;
    end
    assign _2192 = { gnd,
                     _2190,
                     _1540 };
    assign _2193 = _2192[18:18];
    assign _2194 = ~ _2193;
    assign _2196 = { _2194,
                     _2195 };
    assign _2201 = _2196 < _2200;
    assign _6751 = _2201 | _2208;
    assign _6752 = _2184 & _6751;
    assign _6757 = _6752 ? _6756 : _6755;
    assign _6759 = _4011 ? _1325 : _6757;
    assign _288 = _6759;
    always @(posedge _386) begin
        if (_384)
            g_hoff <= _1325;
        else
            g_hoff <= _288;
    end
    assign _2142 = g_hoff & _2141;
    assign _2158 = _2142 ? _2157 : _2156;
    assign _2164 = { _2158,
                     _2163,
                     vdd };
    assign _2165 = _2164[18:18];
    assign _2166 = ~ _2165;
    assign _2168 = { _2166,
                     _2167 };
    assign _2123 = _2120[17:0];
    assign _2116 = { _1333,
                     _2108 };
    assign _6767 = _332[0:0];
    assign _6768 = ~ _6767;
    assign _6763 = _1597[4:0];
    assign _6765 = _6763 == _3010;
    assign _6760 = _1597[5:5];
    assign _6762 = _6760 == _1325;
    assign _6766 = _6762 & _6765;
    assign _6769 = _6766 & _6768;
    assign _6770 = _6769 ? _1527 : _2107;
    assign _6771 = _4226 ? _6770 : _2107;
    assign _289 = _6771;
    always @(posedge _386) begin
        if (_384)
            _2107 <= _1549;
        else
            _2107 <= _289;
    end
    assign _6779 = _332[0:0];
    assign _6780 = ~ _6779;
    assign _6775 = _1597[4:0];
    assign _6777 = _6775 == _3016;
    assign _6772 = _1597[5:5];
    assign _6774 = _6772 == _1325;
    assign _6778 = _6774 & _6777;
    assign _6781 = _6778 & _6780;
    assign _6782 = _6781 ? _1527 : _2104;
    assign _6783 = _4226 ? _6782 : _2104;
    assign _290 = _6783;
    always @(posedge _386) begin
        if (_384)
            _2104 <= _1549;
        else
            _2104 <= _290;
    end
    assign _2108 = { _2104,
                     _2107 };
    assign _2109 = _2108[15:1];
    assign _2110 = { _1325,
                     _2109 };
    assign _2111 = { _1333,
                     _2110 };
    assign _2112 = _2111[16:0];
    assign _2114 = { _2112,
                     _2855 };
    assign _2117 = _2114 - _2116;
    always @(posedge _386) begin
        if (_384)
            _2120 <= _1778;
        else
            _2120 <= _2117;
    end
    assign _2121 = _2120[18:18];
    assign _2122 = ~ _2121;
    assign _2124 = { _2122,
                     _2123 };
    assign _2169 = _2124 < _2168;
    assign _2183 = _2169 & _2182;
    assign _828 = g_mode == _1599;
    assign _2098 = _2059 | _828;
    assign _2097 = _2088 & _2093;
    assign _2099 = _2097 & _2098;
    assign _2184 = _2099 & _2183;
    assign _2202 = _2184 & _2201;
    assign _2204 = _2202 & _2203;
    assign _2230 = _2204 ? _2229 : _2228;
    assign _2093 = _2091 == _1541;
    assign _2094 = ~ _2093;
    assign _2090 = g_mode == _1540;
    assign _2095 = _2090 | _2094;
    assign _2087 = ~ _2065;
    always @(posedge _386) begin
        if (_384)
            _2084 <= _1325;
        else
            _2084 <= _2081;
    end
    assign _2077 = _417[7:7];
    assign _2076 = _417[6:6];
    assign _2075 = _417[5:5];
    assign _2074 = _417[4:4];
    assign _2073 = _417[3:3];
    assign _2072 = _417[2:2];
    assign _2071 = _417[1:1];
    assign _2070 = _417[0:0];
    assign _6791 = _332[0:0];
    assign _6792 = ~ _6791;
    assign _6787 = _1597[4:0];
    assign _6789 = _6787 == _3034;
    assign _6784 = _1597[5:5];
    assign _6786 = _6784 == _1325;
    assign _6790 = _6786 & _6789;
    assign _6793 = _6790 & _6792;
    assign _6794 = _6793 ? _1527 : _2068;
    assign _6795 = _4226 ? _6794 : _2068;
    assign _291 = _6795;
    always @(posedge _386) begin
        if (_384)
            _2068 <= _1549;
        else
            _2068 <= _291;
    end
    assign _2069 = _2068[5:3];
    always @* begin
        case (_2069)
        0:
            _2078 <= _2070;
        1:
            _2078 <= _2071;
        2:
            _2078 <= _2072;
        3:
            _2078 <= _2073;
        4:
            _2078 <= _2074;
        5:
            _2078 <= _2075;
        6:
            _2078 <= _2076;
        default:
            _2078 <= _2077;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2081 <= _1325;
        else
            _2081 <= _2078;
    end
    assign _2085 = _2081 ^ _2084;
    assign _2086 = _2063 & _2085;
    assign _2088 = _2086 & _2087;
    assign _2096 = _2088 & _2095;
    assign _2233 = _2096 ? _2232 : _2230;
    assign _2256 = _2065 ? _2255 : _2233;
    assign _2091 = _2062[4:3];
    assign _4019 = _2091 == _1541;
    assign _4020 = ~ _4019;
    assign _2065 = _2062[1:1];
    assign _4016 = ~ _2065;
    assign _4014 = _2062[6:6];
    assign _6803 = _332[0:0];
    assign _6804 = ~ _6803;
    assign _6799 = _1597[4:0];
    assign _6801 = _6799 == _3028;
    assign _6796 = _1597[5:5];
    assign _6798 = _6796 == _1325;
    assign _6802 = _6798 & _6801;
    assign _6805 = _6802 & _6804;
    assign _6806 = _6805 ? _1527 : _2062;
    assign _6807 = _4226 ? _6806 : _2062;
    assign _292 = _6807;
    always @(posedge _386) begin
        if (_384)
            _2062 <= _1549;
        else
            _2062 <= _292;
    end
    assign _2063 = _2062[0:0];
    assign _4012 = ~ _2063;
    assign _4013 = _2059 & _4012;
    assign _4015 = _4013 & _4014;
    assign _4017 = _4015 & _4016;
    assign _4021 = _4017 & _4020;
    assign _4022 = _4021 & _2256;
    assign _4025 = _4022 & _4024;
    assign _6817 = _4025 ? _2855 : _6815;
    assign _6869 = _2257 ? _6868 : _6817;
    assign _2317 = _330 == _3712;
    assign _6871 = _2317 ? _2855 : _6869;
    assign _6517 = _330 == _3718;
    assign _6878 = _6517 ? _6877 : _6871;
    assign _4011 = _330 == _3706;
    assign _6885 = _4011 ? _6884 : _6878;
    assign _3767 = _330 == _3724;
    assign _3768 = _3767 | _2636;
    assign _6887 = _3768 ? _2855 : _6885;
    assign _293 = _6887;
    always @(posedge _386) begin
        if (_384)
            g_mode <= _2855;
        else
            g_mode <= _293;
    end
    assign _2059 = g_mode == _1541;
    assign _2064 = _2059 & _2063;
    assign _2257 = _2064 & _2256;
    assign _2272 = _2257 & _2271;
    assign _2293 = _2272 & g_data_left;
    assign _2306 = _2293 & _2305;
    assign g_rx_push_0 = _2306 & _2311;
    always @(posedge _386) begin
        if (_384)
            g_push_r_0 <= _1325;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2364 = g_push_r_0 | _2363;
    assign _3760 = _2364 & _3759;
    assign _5292 = _3760 | _3803;
    assign _6889 = _3905 == _2489;
    assign _6890 = _6889 ? _1527 : _1460;
    assign _6891 = _3903 ? _6890 : _1460;
    assign _294 = _6891;
    always @(posedge _386) begin
        if (_384)
            _1460 <= _1549;
        else
            _1460 <= _294;
    end
    assign _3761 = _1460[3:3];
    assign _5293 = _3761 & _5292;
    assign _295 = _5293;
    assign _4546 = _295 | _4545;
    assign _4548 = _4546 & _4547;
    assign _6892 = _4548 ^ _6384;
    assign _6898 = _6892 ? _6897 : _296;
    always @(posedge _386) begin
        if (_384)
            _6901 <= _7946;
        else
            _6901 <= _6898;
    end
    assign _296 = _6901;
    assign f_tx_empty = _296 == _7946;
    assign _3968 = ~ _1662;
    assign _3969 = _1924 & _3968;
    assign _3971 = _3969 ? _3970 : f_tx_empty;
    assign _5503 = _3971 ? _1547 : _5501;
    assign _6908 = g_byte_0[7:1];
    assign _6909 = { _4107,
                     _6908 };
    assign _6906 = g_byte_0[6:0];
    assign _6907 = { _6906,
                     _4107 };
    assign _6910 = _5498 ? _6909 : _6907;
    assign _6911 = _1908 ? _6910 : _6905;
    assign _6912 = _1895 ? _6911 : _6905;
    assign _6913 = _1873 ? _6912 : _6905;
    assign _6914 = _4116 ? _6905 : _6913;
    assign _6902 = g_data_left_0 ? _5504 : g_byte_0;
    assign _6903 = _1872 ? g_byte_0 : _6902;
    assign _6904 = _1948 ? _6903 : g_byte_0;
    assign _6905 = _1940 ? _6904 : g_byte_0;
    assign _6915 = _1859 ? _6914 : _6905;
    assign _297 = _6915;
    always @(posedge _386) begin
        if (_384)
            g_byte_0 <= _1549;
        else
            g_byte_0 <= _297;
    end
    assign _5504 = _3966 ? _5503 : g_byte_0;
    assign _5505 = _5504[0:0];
    assign _5513 = { _5505,
                     _5506,
                     _5507,
                     _5508,
                     _5509,
                     _5510,
                     _5511,
                     _5512 };
    assign _5498 = _1661[5:5];
    assign _5514 = _5498 ? _5504 : _5513;
    assign _5515 = _5514[0:0];
    assign _6923 = g_bitpos_0 + _3706;
    assign _1904 = _1903[5:0];
    assign _1900 = g_cnt_0[5:0];
    assign _1905 = _1900 < _1904;
    assign _1906 = ~ _1905;
    assign _1896 = g_cnt_0[15:6];
    assign _1898 = _1896 == _1337;
    assign _1899 = ~ _1898;
    assign _1907 = _1899 | _1906;
    assign _1908 = _1895 & _1907;
    assign _6924 = _1908 ? _6923 : _6921;
    assign _6925 = _1895 ? _6924 : _6921;
    assign _6926 = _1873 ? _6925 : _6921;
    assign _6927 = _4116 ? _6921 : _6926;
    assign _6917 = g_bitpos_0 + _3706;
    assign _6918 = g_data_left_0 ? _6917 : g_bitpos_0;
    assign _6919 = _1872 ? g_bitpos_0 : _6918;
    assign _6920 = _1948 ? _6919 : g_bitpos_0;
    assign _6921 = _1940 ? _6920 : g_bitpos_0;
    assign _6928 = _1859 ? _6927 : _6921;
    assign _6930 = _4068 ? _1333 : _6928;
    assign _298 = _6930;
    always @(posedge _386) begin
        if (_384)
            g_bitpos_0 <= _1333;
        else
            g_bitpos_0 <= _298;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5523 <= _5515;
        1:
            _5523 <= _5516;
        2:
            _5523 <= _5517;
        3:
            _5523 <= _5518;
        4:
            _5523 <= _5519;
        5:
            _5523 <= _5520;
        6:
            _5523 <= _5521;
        default:
            _5523 <= _5522;
        endcase
    end
    assign _5056 = _1661[7:7];
    assign _6941 = _332[1:1];
    assign _6942 = ~ _6941;
    assign _6937 = _1597[4:0];
    assign _6939 = _6937 == _3082;
    assign _6934 = _1597[5:5];
    assign _6936 = _6934 == _3983;
    assign _6940 = _6936 & _6939;
    assign _6943 = _6940 & _6942;
    assign _6944 = _6943 ? _1527 : _6933;
    assign _6945 = _4226 ? _6944 : _6933;
    assign _299 = _6945;
    always @(posedge _386) begin
        if (_384)
            _6933 <= _1549;
        else
            _6933 <= _299;
    end
    assign _6956 = _332[1:1];
    assign _6957 = ~ _6956;
    assign _6952 = _1597[4:0];
    assign _6954 = _6952 == _3088;
    assign _6949 = _1597[5:5];
    assign _6951 = _6949 == _3983;
    assign _6955 = _6951 & _6954;
    assign _6958 = _6955 & _6957;
    assign _6959 = _6958 ? _1527 : _6948;
    assign _6960 = _4226 ? _6959 : _6948;
    assign _300 = _6960;
    always @(posedge _386) begin
        if (_384)
            _6948 <= _1549;
        else
            _6948 <= _300;
    end
    assign _6971 = _332[1:1];
    assign _6972 = ~ _6971;
    assign _6967 = _1597[4:0];
    assign _6969 = _6967 == _3094;
    assign _6964 = _1597[5:5];
    assign _6966 = _6964 == _3983;
    assign _6970 = _6966 & _6969;
    assign _6973 = _6970 & _6972;
    assign _6974 = _6973 ? _1527 : _6963;
    assign _6975 = _4226 ? _6974 : _6963;
    assign _301 = _6975;
    always @(posedge _386) begin
        if (_384)
            _6963 <= _1549;
        else
            _6963 <= _301;
    end
    assign _6986 = _332[1:1];
    assign _6987 = ~ _6986;
    assign _6982 = _1597[4:0];
    assign _6984 = _6982 == _3100;
    assign _6979 = _1597[5:5];
    assign _6981 = _6979 == _3983;
    assign _6985 = _6981 & _6984;
    assign _6988 = _6985 & _6987;
    assign _6989 = _6988 ? _1527 : _6978;
    assign _6990 = _4226 ? _6989 : _6978;
    assign _302 = _6990;
    always @(posedge _386) begin
        if (_384)
            _6978 <= _1549;
        else
            _6978 <= _302;
    end
    assign _7151 = { _6978,
                     _6963,
                     _6948,
                     _6933 };
    assign _7144 = g_crc_0[30:0];
    assign _7146 = { _7144,
                     _1325 };
    assign _7137 = g_crc_0[31:31];
    assign _7138 = _4107 ^ _7137;
    assign _7140 = _7138 ? _7117 : _1516;
    assign _7134 = g_crc_0[30:0];
    assign _7136 = { _7134,
                     _1325 };
    assign _7141 = _7136 ^ _7140;
    assign _6998 = _332[1:1];
    assign _6999 = ~ _6998;
    assign _6994 = _1597[4:0];
    assign _6996 = _6994 == _3142;
    assign _6991 = _1597[5:5];
    assign _6993 = _6991 == _3983;
    assign _6997 = _6993 & _6996;
    assign _7000 = _6997 & _6999;
    assign _7001 = _7000 ? _1527 : _5686;
    assign _7002 = _4226 ? _7001 : _5686;
    assign _303 = _7002;
    always @(posedge _386) begin
        if (_384)
            _5686 <= _1549;
        else
            _5686 <= _303;
    end
    assign _5687 = _5686[5:0];
    assign _7130 = g_cnt_0[5:0];
    assign _7131 = _7130 < _5687;
    assign _7132 = ~ _7131;
    assign _7125 = g_cnt_0[15:6];
    assign _7127 = _7125 == _1337;
    assign _7128 = ~ _7127;
    assign _7010 = _332[1:1];
    assign _7011 = ~ _7010;
    assign _7006 = _1597[4:0];
    assign _7008 = _7006 == _3052;
    assign _7003 = _1597[5:5];
    assign _7005 = _7003 == _3983;
    assign _7009 = _7005 & _7008;
    assign _7012 = _7009 & _7011;
    assign _7013 = _7012 ? _1527 : _1903;
    assign _7014 = _4226 ? _7013 : _1903;
    assign _304 = _7014;
    always @(posedge _386) begin
        if (_384)
            _1903 <= _1549;
        else
            _1903 <= _304;
    end
    assign _4956 = _1903[6:6];
    assign _7124 = ~ _4956;
    assign _7129 = _7124 | _7128;
    assign _7133 = _7129 | _7132;
    assign _7142 = _7133 ? _7141 : _7123;
    assign _1874 = _1859 & _1873;
    assign _1895 = _1874 & g_data_left_0;
    assign _7143 = _1895 ? _7142 : _7123;
    assign _7025 = _332[1:1];
    assign _7026 = ~ _7025;
    assign _7021 = _1597[4:0];
    assign _7023 = _7021 == _3046;
    assign _7018 = _1597[5:5];
    assign _7020 = _7018 == _3983;
    assign _7024 = _7020 & _7023;
    assign _7027 = _7024 & _7026;
    assign _7028 = _7027 ? _1527 : _7017;
    assign _7029 = _4226 ? _7028 : _7017;
    assign _305 = _7029;
    always @(posedge _386) begin
        if (_384)
            _7017 <= _1549;
        else
            _7017 <= _305;
    end
    assign _7044 = _7017[5:0];
    assign _7039 = g_left_0 - _5075;
    assign _7040 = _5051 ? _7039 : _7037;
    assign _7041 = _1873 ? _7040 : _7037;
    assign _7042 = _4116 ? _7037 : _7041;
    assign _7033 = g_left_0 - _5075;
    assign _7034 = g_data_left_0 ? g_left_0 : _7033;
    assign _7035 = _1872 ? g_left_0 : _7034;
    assign _7036 = _1948 ? _7035 : g_left_0;
    assign _7037 = _1940 ? _7036 : g_left_0;
    assign _7043 = _1859 ? _7042 : _7037;
    assign _7045 = _7031 ? _7044 : _7043;
    assign _7047 = _4068 ? _7946 : _7045;
    assign _306 = _7047;
    always @(posedge _386) begin
        if (_384)
            g_left_0 <= _7946;
        else
            g_left_0 <= _306;
    end
    assign _1946 = g_left_0 == _7946;
    assign _1947 = ~ _1946;
    assign _5049 = ~ g_data_left_0;
    assign _5048 = _1859 & _1873;
    assign _5050 = _5048 & _5049;
    assign _5051 = _5050 & _1947;
    assign _7147 = _5051 ? _7146 : _7143;
    assign _1873 = ~ _1872;
    assign _7148 = _1873 ? _7147 : _7123;
    assign _7149 = _4116 ? _7123 : _7148;
    assign _7058 = _332[1:1];
    assign _7059 = ~ _7058;
    assign _7054 = _1597[4:0];
    assign _7056 = _7054 == _3058;
    assign _7051 = _1597[5:5];
    assign _7053 = _7051 == _3983;
    assign _7057 = _7053 & _7056;
    assign _7060 = _7057 & _7059;
    assign _7061 = _7060 ? _1527 : _7050;
    assign _7062 = _4226 ? _7061 : _7050;
    assign _307 = _7062;
    always @(posedge _386) begin
        if (_384)
            _7050 <= _1549;
        else
            _7050 <= _307;
    end
    assign _7073 = _332[1:1];
    assign _7074 = ~ _7073;
    assign _7069 = _1597[4:0];
    assign _7071 = _7069 == _3064;
    assign _7066 = _1597[5:5];
    assign _7068 = _7066 == _3983;
    assign _7072 = _7068 & _7071;
    assign _7075 = _7072 & _7074;
    assign _7076 = _7075 ? _1527 : _7065;
    assign _7077 = _4226 ? _7076 : _7065;
    assign _308 = _7077;
    always @(posedge _386) begin
        if (_384)
            _7065 <= _1549;
        else
            _7065 <= _308;
    end
    assign _7088 = _332[1:1];
    assign _7089 = ~ _7088;
    assign _7084 = _1597[4:0];
    assign _7086 = _7084 == _3070;
    assign _7081 = _1597[5:5];
    assign _7083 = _7081 == _3983;
    assign _7087 = _7083 & _7086;
    assign _7090 = _7087 & _7089;
    assign _7091 = _7090 ? _1527 : _7080;
    assign _7092 = _4226 ? _7091 : _7080;
    assign _309 = _7092;
    always @(posedge _386) begin
        if (_384)
            _7080 <= _1549;
        else
            _7080 <= _309;
    end
    assign _7103 = _332[1:1];
    assign _7104 = ~ _7103;
    assign _7099 = _1597[4:0];
    assign _7101 = _7099 == _3076;
    assign _7096 = _1597[5:5];
    assign _7098 = _7096 == _3983;
    assign _7102 = _7098 & _7101;
    assign _7105 = _7102 & _7104;
    assign _7106 = _7105 ? _1527 : _7095;
    assign _7107 = _4226 ? _7106 : _7095;
    assign _310 = _7107;
    always @(posedge _386) begin
        if (_384)
            _7095 <= _1549;
        else
            _7095 <= _310;
    end
    assign _7117 = { _7095,
                     _7080,
                     _7065,
                     _7050 };
    assign _7114 = g_crc_0[31:31];
    assign _7115 = _5525 ^ _7114;
    assign _7118 = _7115 ? _7117 : _1516;
    assign _7111 = g_crc_0[30:0];
    assign _7113 = { _7111,
                     _1325 };
    assign _7119 = _7113 ^ _7118;
    assign _7108 = g_crc_0[30:0];
    assign _7110 = { _7108,
                     _1325 };
    assign _7120 = g_data_left_0 ? _7119 : _7110;
    assign _7121 = _1872 ? g_crc_0 : _7120;
    assign _7122 = _1948 ? _7121 : g_crc_0;
    assign _7123 = _1940 ? _7122 : g_crc_0;
    assign _7150 = _1859 ? _7149 : _7123;
    assign _7152 = _4068 ? _7151 : _7150;
    assign _7154 = _3810 ? _1516 : _7152;
    assign _311 = _7154;
    always @(posedge _386) begin
        if (_384)
            g_crc_0 <= _1516;
        else
            g_crc_0 <= _311;
    end
    assign _5055 = g_crc_0[31:31];
    assign _5057 = _5055 ^ _5056;
    assign _5524 = g_data_left_0 ? _5523 : _5057;
    assign _5525 = _1872 ? _4113 : _5524;
    assign _7155 = _1948 ? _5525 : g_last_0;
    assign _7156 = _1940 ? _7155 : g_last_0;
    assign _7158 = _1859 ? _7157 : _7156;
    assign _7160 = _4068 ? _3983 : _7158;
    assign _312 = _7160;
    always @(posedge _386) begin
        if (_384)
            g_last_0 <= vdd;
        else
            g_last_0 <= _312;
    end
    assign _4112 = ~ g_last_0;
    assign _4109 = _1863 == _1540;
    assign _4113 = _4109 ? _4112 : gnd;
    assign _7162 = _1690 == _1540;
    assign _7163 = _7162 ? _1680 : g_prev_0;
    assign _7164 = _1859 ? _7163 : g_prev_0;
    assign _7166 = _4068 ? _3983 : _7164;
    assign _313 = _7166;
    always @(posedge _386) begin
        if (_384)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _313;
    end
    assign _4106 = _1680 == g_prev_0;
    assign _7167 = _1786 ? _1680 : _4102;
    assign _7168 = _1859 ? _4102 : _7167;
    assign _314 = _7168;
    always @(posedge _386) begin
        if (_384)
            _4102 <= _1325;
        else
            _4102 <= _314;
    end
    assign _4098 = ~ _1786;
    assign _7170 = _1786 ? _3983 : _4096;
    assign _7172 = _1859 ? _1325 : _7170;
    assign _7174 = _4068 ? _1325 : _7172;
    assign _315 = _7174;
    always @(posedge _386) begin
        if (_384)
            _4096 <= _1325;
        else
            _4096 <= _315;
    end
    assign _4092 = ~ _1664;
    assign _4093 = _1692 & _4092;
    assign _4097 = _4093 & _4096;
    assign _4099 = _4097 & _4098;
    assign _4103 = _4099 ? _4102 : _1680;
    assign _4091 = _1690 == _1540;
    assign _4107 = _4091 ? _4106 : _4103;
    assign _4114 = _4107 == _4113;
    assign _4115 = ~ _4114;
    assign _4116 = _1872 & _4115;
    assign _7185 = _4116 ? _7180 : _7184;
    assign _7176 = g_cnt_0 + _7531;
    assign _7177 = g_data_left_0 ? _7176 : g_cnt_0;
    assign _7178 = _1872 ? g_cnt_0 : _7177;
    assign _7179 = _1948 ? _7178 : g_cnt_0;
    assign _7180 = _1940 ? _7179 : g_cnt_0;
    assign _7186 = _1859 ? _7185 : _7180;
    assign _7188 = _4068 ? _1440 : _7186;
    assign _316 = _7188;
    always @(posedge _386) begin
        if (_384)
            g_cnt_0 <= _1440;
        else
            g_cnt_0 <= _316;
    end
    assign g_data_left_0 = g_cnt_0 < _1893;
    assign _1941 = _1872 | g_data_left_0;
    assign _1948 = _1941 | _1947;
    assign _7205 = _1948 ? _7204 : g_run_0;
    assign _7206 = _1940 ? _7205 : g_run_0;
    assign _7224 = _1859 ? _7223 : _7206;
    assign _7226 = _4068 ? _1333 : _7224;
    assign _317 = _7226;
    always @(posedge _386) begin
        if (_384)
            g_run_0 <= _1333;
        else
            g_run_0 <= _317;
    end
    assign _1871 = g_run_0 == _1870;
    assign _7234 = _332[1:1];
    assign _7235 = ~ _7234;
    assign _7230 = _1597[4:0];
    assign _7232 = _7230 == _3040;
    assign _7227 = _1597[5:5];
    assign _7229 = _7227 == _3983;
    assign _7233 = _7229 & _7232;
    assign _7236 = _7233 & _7235;
    assign _7237 = _7236 ? _1527 : _1862;
    assign _7238 = _4226 ? _7237 : _1862;
    assign _318 = _7238;
    always @(posedge _386) begin
        if (_384)
            _1862 <= _1549;
        else
            _1862 <= _318;
    end
    assign _1863 = _1862[1:0];
    assign _1865 = _1863 == _2855;
    assign _1866 = ~ _1865;
    assign _1872 = _1866 & _1871;
    assign _3962 = ~ _1872;
    assign _3963 = _3962 & g_data_left_0;
    assign _3966 = _3963 & _3965;
    assign _1855 = ~ _1849;
    assign _1856 = _1852 & _1855;
    always @(posedge _386) begin
        if (_384)
            _1852 <= _1325;
        else
            _1852 <= _1849;
    end
    assign _1853 = ~ _1852;
    assign _1845 = _417[7:7];
    assign _1844 = _417[6:6];
    assign _1843 = _417[5:5];
    assign _1842 = _417[4:4];
    assign _1841 = _417[3:3];
    assign _1840 = _417[2:2];
    assign _1839 = _417[1:1];
    assign _1838 = _417[0:0];
    assign _1837 = _1667[2:0];
    always @* begin
        case (_1837)
        0:
            _1846 <= _1838;
        1:
            _1846 <= _1839;
        2:
            _1846 <= _1840;
        3:
            _1846 <= _1841;
        4:
            _1846 <= _1842;
        5:
            _1846 <= _1843;
        6:
            _1846 <= _1844;
        default:
            _1846 <= _1845;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1849 <= _1325;
        else
            _1849 <= _1846;
    end
    assign _1854 = _1849 & _1853;
    assign _1836 = _1661[2:2];
    assign _1857 = _1836 ? _1856 : _1854;
    assign _1936 = g_ph_0 == _1440;
    assign _1811 = _1786 & _1810;
    assign _1812 = _1811 & g_hoff_0;
    assign _1933 = ~ _1812;
    assign _1932 = ~ _1806;
    assign _1934 = _1932 & _1933;
    assign _1937 = _1934 & _1936;
    assign _1938 = _1695 ? vdd : _1937;
    assign _1939 = _1664 ? _1857 : _1938;
    assign _1930 = ~ _1662;
    assign _1929 = _1658 | _1928;
    assign _1931 = _1929 & _1930;
    assign _1940 = _1931 & _1939;
    assign _3967 = _1940 & _3966;
    assign _3973 = _3967 & _3972;
    assign _7239 = ~ _1662;
    assign _7240 = _1924 & _7239;
    assign _7241 = _7240 & _3973;
    assign _7245 = _7241 ? _1325 : _7243;
    assign _6052 = _330 == _3730;
    assign _7247 = _6052 ? _1325 : _7245;
    assign _6065 = _330 == _3724;
    assign _6063 = _330 == _3736;
    assign _6066 = _6063 | _6065;
    assign _6067 = _6066 | _2636;
    assign _7249 = _6067 ? _1325 : _7247;
    assign _319 = _7249;
    always @(posedge _386) begin
        if (_384)
            _2541 <= _1325;
        else
            _2541 <= _319;
    end
    assign _7251 = _2541 | _7250;
    assign _320 = _7251;
    assign _1925 = ~ _1662;
    assign _7259 = _332[1:1];
    assign _7260 = ~ _7259;
    assign _7255 = _1597[4:0];
    assign _7257 = _7255 == _3172;
    assign _7252 = _1597[5:5];
    assign _7254 = _7252 == _3983;
    assign _7258 = _7254 & _7257;
    assign _7261 = _7258 & _7260;
    assign _7262 = _7261 ? _1527 : _1923;
    assign _7263 = _4226 ? _7262 : _1923;
    assign _321 = _7263;
    always @(posedge _386) begin
        if (_384)
            _1923 <= _1549;
        else
            _1923 <= _321;
    end
    assign _1924 = _1923[7:7];
    assign _1926 = _1924 & _1925;
    assign _1927 = _1689 & _1926;
    assign _1928 = _1927 & _320;
    assign _5568 = _1689 & _1687;
    assign _5567 = _1658 | _842;
    assign _5569 = _5567 | _5568;
    assign _5570 = _5569 | _1928;
    assign _5572 = _5570 & _5571;
    assign _7274 = _5572 ? _7273 : g_ph_0;
    assign _7276 = _4068 ? _1440 : _7274;
    assign _322 = _7276;
    always @(posedge _386) begin
        if (_384)
            g_ph_0 <= _1440;
        else
            g_ph_0 <= _322;
    end
    assign _1807 = g_ph_0 < _1792;
    assign _1737 = _1729[7:7];
    assign _1736 = _1729[6:6];
    assign _1735 = _1729[5:5];
    assign _1734 = _1729[4:4];
    assign _1733 = _1729[3:3];
    assign _1732 = _1729[2:2];
    assign _1731 = _1729[1:1];
    assign _324 = pins_hn;
    always @(posedge _386) begin
        if (_384)
            _1729 <= _1549;
        else
            _1729 <= _324;
    end
    assign _1730 = _1729[0:0];
    always @* begin
        case (_1668)
        0:
            _1738 <= _1730;
        1:
            _1738 <= _1731;
        2:
            _1738 <= _1732;
        3:
            _1738 <= _1733;
        4:
            _1738 <= _1734;
        5:
            _1738 <= _1735;
        6:
            _1738 <= _1736;
        default:
            _1738 <= _1737;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1741 <= _1325;
        else
            _1741 <= _1738;
    end
    assign _1742 = _1741 == _1680;
    assign _1761 = ~ g_hoff_0;
    assign _1762 = _1761 & _1742;
    assign _1810 = _1762 ? _1809 : _1807;
    assign _1801 = _1766[17:0];
    assign _1799 = _1766[18:18];
    assign _1800 = ~ _1799;
    assign _1802 = { _1800,
                     _1801 };
    assign _1797 = _1794[17:0];
    assign _1788 = _1707[15:1];
    assign _1789 = { _1325,
                     _1788 };
    always @(posedge _386) begin
        if (_384)
            _1792 <= _1440;
        else
            _1792 <= _1789;
    end
    assign _1794 = { gnd,
                     _1792,
                     _1540 };
    assign _1795 = _1794[18:18];
    assign _1796 = ~ _1795;
    assign _1798 = { _1796,
                     _1797 };
    assign _1803 = _1798 < _1802;
    assign _7277 = _1803 | _1810;
    assign _7278 = _1786 & _7277;
    assign _7283 = _7278 ? _7282 : _7281;
    assign _7285 = _4068 ? _1325 : _7283;
    assign _325 = _7285;
    always @(posedge _386) begin
        if (_384)
            g_hoff_0 <= _1325;
        else
            g_hoff_0 <= _325;
    end
    assign _1744 = g_hoff_0 & _1743;
    assign _1760 = _1744 ? _1759 : _1758;
    assign _1766 = { _1760,
                     _1765,
                     vdd };
    assign _1767 = _1766[18:18];
    assign _1768 = ~ _1767;
    assign _1770 = { _1768,
                     _1769 };
    assign _1722 = _1719[17:0];
    assign _1715 = { _1333,
                     _1707 };
    assign _7293 = _332[1:1];
    assign _7294 = ~ _7293;
    assign _7289 = _1597[4:0];
    assign _7291 = _7289 == _3010;
    assign _7286 = _1597[5:5];
    assign _7288 = _7286 == _3983;
    assign _7292 = _7288 & _7291;
    assign _7295 = _7292 & _7294;
    assign _7296 = _7295 ? _1527 : _1706;
    assign _7297 = _4226 ? _7296 : _1706;
    assign _326 = _7297;
    always @(posedge _386) begin
        if (_384)
            _1706 <= _1549;
        else
            _1706 <= _326;
    end
    assign _7305 = _332[1:1];
    assign _7306 = ~ _7305;
    assign _7301 = _1597[4:0];
    assign _7303 = _7301 == _3016;
    assign _7298 = _1597[5:5];
    assign _7300 = _7298 == _3983;
    assign _7304 = _7300 & _7303;
    assign _7307 = _7304 & _7306;
    assign _7308 = _7307 ? _1527 : _1703;
    assign _7309 = _4226 ? _7308 : _1703;
    assign _327 = _7309;
    always @(posedge _386) begin
        if (_384)
            _1703 <= _1549;
        else
            _1703 <= _327;
    end
    assign _1707 = { _1703,
                     _1706 };
    assign _1708 = _1707[15:1];
    assign _1709 = { _1325,
                     _1708 };
    assign _1710 = { _1333,
                     _1709 };
    assign _1711 = _1710[16:0];
    assign _1713 = { _1711,
                     _2855 };
    assign _1716 = _1713 - _1715;
    always @(posedge _386) begin
        if (_384)
            _1719 <= _1778;
        else
            _1719 <= _1716;
    end
    assign _1720 = _1719[18:18];
    assign _1721 = ~ _1720;
    assign _1723 = { _1721,
                     _1722 };
    assign _1771 = _1723 < _1770;
    assign _1785 = _1771 & _1784;
    assign _842 = g_mode_0 == _1599;
    assign _1697 = _1658 | _842;
    assign _1696 = _1687 & _1692;
    assign _1698 = _1696 & _1697;
    assign _1786 = _1698 & _1785;
    assign _1804 = _1786 & _1803;
    assign _1806 = _1804 & _1805;
    assign _1832 = _1806 ? _1831 : _1830;
    assign _1690 = _1661[4:3];
    assign _1692 = _1690 == _1541;
    assign _1693 = ~ _1692;
    assign _1694 = _1689 | _1693;
    assign _1686 = ~ _1664;
    always @(posedge _386) begin
        if (_384)
            _1683 <= _1325;
        else
            _1683 <= _1680;
    end
    assign _1676 = _417[7:7];
    assign _1675 = _417[6:6];
    assign _1674 = _417[5:5];
    assign _1673 = _417[4:4];
    assign _1672 = _417[3:3];
    assign _1671 = _417[2:2];
    assign _1670 = _417[1:1];
    assign _1669 = _417[0:0];
    assign _7317 = _332[1:1];
    assign _7318 = ~ _7317;
    assign _7313 = _1597[4:0];
    assign _7315 = _7313 == _3034;
    assign _7310 = _1597[5:5];
    assign _7312 = _7310 == _3983;
    assign _7316 = _7312 & _7315;
    assign _7319 = _7316 & _7318;
    assign _7320 = _7319 ? _1527 : _1667;
    assign _7321 = _4226 ? _7320 : _1667;
    assign _328 = _7321;
    always @(posedge _386) begin
        if (_384)
            _1667 <= _1549;
        else
            _1667 <= _328;
    end
    assign _1668 = _1667[5:3];
    always @* begin
        case (_1668)
        0:
            _1677 <= _1669;
        1:
            _1677 <= _1670;
        2:
            _1677 <= _1671;
        3:
            _1677 <= _1672;
        4:
            _1677 <= _1673;
        5:
            _1677 <= _1674;
        6:
            _1677 <= _1675;
        default:
            _1677 <= _1676;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1680 <= _1325;
        else
            _1680 <= _1677;
    end
    assign _1684 = _1680 ^ _1683;
    assign _1685 = _1662 & _1684;
    assign _1687 = _1685 & _1686;
    assign _1695 = _1687 & _1694;
    assign _1835 = _1695 ? _1834 : _1832;
    assign _1664 = _1661[1:1];
    assign _1858 = _1664 ? _1857 : _1835;
    assign _7329 = _332[1:1];
    assign _7330 = ~ _7329;
    assign _7325 = _1597[4:0];
    assign _7327 = _7325 == _3028;
    assign _7322 = _1597[5:5];
    assign _7324 = _7322 == _3983;
    assign _7328 = _7324 & _7327;
    assign _7331 = _7328 & _7330;
    assign _7332 = _7331 ? _1527 : _1661;
    assign _7333 = _4226 ? _7332 : _1661;
    assign _329 = _7333;
    always @(posedge _386) begin
        if (_384)
            _1661 <= _1549;
        else
            _1661 <= _329;
    end
    assign _1662 = _1661[0:0];
    assign _1658 = g_mode_0 == _1541;
    assign _1663 = _1658 & _1662;
    assign _1859 = _1663 & _1858;
    assign _7399 = _1859 ? _7398 : _7347;
    assign _1919 = _330 == _3736;
    assign _7401 = _1919 ? _2855 : _7399;
    assign _7031 = _330 == _3742;
    assign _7408 = _7031 ? _7407 : _7401;
    assign _4068 = _330 == _3730;
    assign _7415 = _4068 ? _7414 : _7408;
    assign _2692 = _950[90:88];
    assign _2691 = _940[90:88];
    assign _2690 = _930[90:88];
    assign _2689 = _409[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2689;
        1:
            f_w_tx_pin <= _2690;
        2:
            f_w_tx_pin <= _2691;
        default:
            f_w_tx_pin <= _2692;
        endcase
    end
    assign _2685 = _950[87:87];
    assign _2684 = _940[87:87];
    assign _2683 = _930[87:87];
    assign _2682 = _409[87:87];
    always @* begin
        case (f_winner)
        0:
            _2686 <= _2682;
        1:
            _2686 <= _2683;
        2:
            _2686 <= _2684;
        default:
            _2686 <= _2685;
        endcase
    end
    assign _7334 = ~ _2686;
    assign _7335 = _1457 & _7334;
    assign _7337 = _7335 ? f_w_tx_pin : _1333;
    assign _330 = _7337;
    assign _3809 = _330 == _3724;
    assign _3810 = _3809 | _2636;
    assign _7417 = _3810 ? _2855 : _7415;
    assign _331 = _7417;
    always @(posedge _386) begin
        if (_384)
            g_mode_0 <= _2855;
        else
            g_mode_0 <= _331;
    end
    assign _1689 = g_mode_0 == _1540;
    assign _2537 = _1689 | _1658;
    assign _7418 = { _2537,
                     _2511 };
    assign _332 = _7418;
    assign _7426 = _332[0:0];
    assign _7427 = ~ _7426;
    assign _7422 = _1597[4:0];
    assign _7424 = _7422 == _3172;
    assign _7419 = _1597[5:5];
    assign _7421 = _7419 == _1325;
    assign _7425 = _7421 & _7424;
    assign _7428 = _7425 & _7427;
    assign _7429 = _7428 ? _1527 : _2321;
    assign _4225 = _1511 == _3736;
    assign _4226 = _1510 & _4225;
    assign _7430 = _4226 ? _7429 : _2321;
    assign _333 = _7430;
    always @(posedge _386) begin
        if (_384)
            _2321 <= _1549;
        else
            _2321 <= _333;
    end
    assign _2322 = _2321[7:7];
    assign _2506 = _2322 & _2505;
    assign _2510 = _2506 & _2509;
    assign _2512 = _2510 & _2511;
    assign _2517 = _2512 & _2516;
    assign _2522 = _2517 & _2521;
    assign f_pkt_tx_req0 = _2522 & _2401;
    assign _2526 = f_pkt_tx_req0 | _2525;
    assign f_pkt_g0 = _2504 & _2526;
    assign _7431 = f_pkt_g0 & _2525;
    assign _7433 = _7431 | _7432;
    assign _7435 = _7433 | _7434;
    assign _7437 = f_spec_we ? _1325 : _7435;
    assign _334 = _7437;
    always @(posedge _386) begin
        if (_384)
            _1975 <= _1325;
        else
            _1975 <= _334;
    end
    assign _2503 = ~ _1975;
    assign _7441 = f_pf_n + _3706;
    assign _7442 = _7439 ? _7441 : f_pf_n;
    assign _7444 = _4416 ? _1333 : _7442;
    assign _7445 = _5476 ? _1333 : _7444;
    assign _335 = _7445;
    always @(posedge _386) begin
        if (_384)
            f_pf_n <= _1333;
        else
            f_pf_n <= _335;
    end
    assign _2002 = f_pf_n[2:2];
    assign _2003 = ~ _2002;
    assign _1998 = f_beat_r < _3724;
    assign _2004 = _1996 ? _2003 : _1998;
    assign f_fetch_rd = f_in_fetch & _2004;
    assign _2006 = f_fetch_rd | f_sweeping;
    assign _2013 = _2006 | f_store_we;
    assign _2502 = ~ _2013;
    assign _2504 = _2502 & _2503;
    assign _2569 = _2504 & _2568;
    assign _2572 = _2569 & _2571;
    assign _2574 = _2572 & _2573;
    assign _2575 = _2574 & f_in_eval;
    assign _2576 = _2575 & _1982;
    assign _2577 = _2576 & f_pf_on;
    assign _2580 = _2577 & _2579;
    assign _7439 = _2580 | _7438;
    assign _7447 = _4416 ? _1325 : _7439;
    assign _7448 = _5476 ? _1325 : _7447;
    assign _336 = _7448;
    always @(posedge _386) begin
        if (_384)
            f_pf_infl <= _1325;
        else
            f_pf_infl <= _336;
    end
    assign _7452 = f_pf_infl & _7451;
    assign _7453 = _7452 ? _359 : f_shadow0;
    assign _337 = _7453;
    always @(posedge _386) begin
        if (_384)
            f_shadow0 <= _1615;
        else
            f_shadow0 <= _337;
    end
    assign _2664 = f_shadow0[63:0];
    assign _5371 = _2664[26:24];
    assign _5370 = _532[26:24];
    assign _5372 = _1996 ? _5371 : _5370;
    assign _5368 = _950[93:91];
    assign _5367 = _940[93:91];
    assign _5366 = _930[93:91];
    assign _5365 = _409[93:91];
    always @* begin
        case (f_winner)
        0:
            _5369 <= _5365;
        1:
            _5369 <= _5366;
        2:
            _5369 <= _5367;
        default:
            _5369 <= _5368;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5372 : _5369;
    assign _7454 = f_a_rst[1:1];
    assign _7455 = f_act_en & _7454;
    assign _7465 = _7455 ? _7464 : _7462;
    assign _7467 = _2633 ? _1440 : _7465;
    assign _338 = _7467;
    always @(posedge _386) begin
        if (_384)
            _456 <= _1440;
        else
            _456 <= _338;
    end
    assign _989 = _930[25:24];
    always @* begin
        case (_989)
        0:
            _990 <= f_clk0;
        1:
            _990 <= _456;
        2:
            _990 <= _459;
        default:
            _990 <= _459;
        endcase
    end
    assign _992 = _990 == _1322;
    assign _1060 = _992 ? _1059 : _1056;
    assign _439 = { f_in_eval,
                    f_in_eval };
    assign _440 = { _439,
                    _439 };
    assign _441 = { _440,
                    _440 };
    assign _950 = f_rec[511:400];
    assign f_chgmask3 = _950[23:16];
    assign _940 = f_rec[399:288];
    assign f_chgmask2 = _940[23:16];
    assign f_chgmask0 = _409[23:16];
    always @* begin
        case (f_winner)
        0:
            _7474 <= f_chgmask0;
        1:
            _7474 <= f_chgmask1;
        2:
            _7474 <= f_chgmask2;
        default:
            _7474 <= f_chgmask3;
        endcase
    end
    assign _7475 = _1457 ? _7474 : _1549;
    assign _7476 = ~ _7475;
    assign f_watch = _532[57:50];
    assign _7471 = ~ f_watch;
    assign _7472 = f_changed_all & _7471;
    assign _7477 = _7472 & _7476;
    assign _7468 = _1981[0:0];
    assign _7469 = f_in_eval & _7468;
    assign _7478 = _7469 ? _7477 : _1549;
    always @(posedge _386) begin
        if (_384)
            _7481 <= _1549;
        else
            _7481 <= _7478;
    end
    assign f_kept = _7481;
    assign _442 = f_kept & _441;
    always @(posedge _386) begin
        if (_384)
            _436 <= _1549;
        else
            _436 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _436;
    assign _7483 = _393 == _1541;
    assign _7485 = _7483 ? _1549 : f_changed;
    assign _7482 = _393 == _1540;
    assign _7486 = _7482 ? f_changed_all : _7485;
    assign _7488 = _2633 ? _1549 : _7486;
    assign _340 = _7488;
    always @(posedge _386) begin
        if (_384)
            f_changed <= _1549;
        else
            f_changed <= _340;
    end
    assign _438 = f_changed | f_chg_now;
    assign f_changed_all = _438 | _442;
    assign _983 = f_changed_all & f_chgmask1;
    assign _985 = _983 == _1549;
    assign _986 = ~ _985;
    assign f_chgmask1 = _930[23:16];
    assign _982 = f_chgmask1 == _1549;
    assign _987 = _982 | _986;
    assign _976 = _930[7:0];
    assign _974 = _930[15:8];
    assign _342 = pins_in;
    always @(posedge _386) begin
        if (_384)
            _417 <= _1549;
        else
            _417 <= _342;
    end
    always @(posedge _386) begin
        if (_384)
            f_pins_s <= _1549;
        else
            f_pins_s <= _417;
    end
    assign _975 = f_pins_s ^ _974;
    assign _977 = _975 & _976;
    assign _979 = _977 == _1549;
    assign _930 = f_rec[287:176];
    assign _931 = _930[111:105];
    assign _932 = ~ _931;
    assign _972 = _932 == _1355;
    assign _973 = ~ _972;
    assign _980 = _973 & _979;
    assign _988 = _980 & _987;
    assign _1061 = _988 & _1060;
    assign _1071 = _1061 & _1070;
    assign _1110 = _1071 & _1109;
    assign _1111 = f_in_eval & _1110;
    assign _1115 = _1111 & _1114;
    assign f_fire1 = _1115 & _969;
    assign _1267 = f_fire1 ? _1540 : _1265;
    assign f_winner = f_fire0 ? _2855 : _1267;
    always @* begin
        case (f_winner)
        0:
            _7498 <= _411;
        1:
            _7498 <= _932;
        2:
            _7498 <= _942;
        default:
            _7498 <= _952;
        endcase
    end
    assign _7499 = _7498 == _1469;
    assign _7500 = ~ _7499;
    assign _7501 = _7500 ? _7498 : _1469;
    assign _7492 = _2633 ? _2629 : _7491;
    assign _343 = _7492;
    always @(posedge _386) begin
        if (_384)
            _7491 <= _1536;
        else
            _7491 <= _343;
    end
    assign f_policy = _532[59:58];
    assign _7495 = f_policy == _1541;
    assign _7496 = _7495 ? _7491 : _1469;
    assign _7497 = f_viol_now ? _7496 : _1469;
    assign _7502 = _1457 ? _7501 : _7497;
    assign _7493 = _393 == _1541;
    assign _7503 = _7493 ? _7502 : _1469;
    assign _7504 = _2633 ? _2624 : _7503;
    assign _344 = _7504;
    always @(posedge _386) begin
        if (_384)
            _1469 <= _1536;
        else
            _1469 <= _344;
    end
    assign _4365 = _411 == _1469;
    assign _4366 = ~ _4365;
    assign _4363 = _411 == _1355;
    assign _4364 = ~ _4363;
    assign _4367 = _4364 & _4366;
    assign _4374 = _4367 | _4373;
    assign _4381 = _4374 | _4380;
    assign _4388 = _4381 | _4387;
    assign _4361 = f_in_eval & _1982;
    assign _4389 = _4361 & _4388;
    assign _4416 = _4389 & _4415;
    assign _7506 = _4416 ? _3983 : f_pf_on;
    assign _5474 = ~ _1996;
    assign _5475 = f_in_fetch & _5474;
    assign _5473 = _2633 | _2648;
    assign _5476 = _5473 | _5475;
    assign _7508 = _5476 ? _1325 : _7506;
    assign _345 = _7508;
    always @(posedge _386) begin
        if (_384)
            f_pf_on <= _1325;
        else
            f_pf_on <= _345;
    end
    assign _7509 = ~ _2648;
    assign _7510 = _1996 & _7509;
    assign _346 = _7510;
    always @(posedge _386) begin
        if (_384)
            _1985 <= _1325;
        else
            _1985 <= _346;
    end
    assign _7523 = _1527[1:0];
    assign _7519 = _1597[3:0];
    assign _7521 = _7519 == _2429;
    assign _7516 = _1597[4:4];
    assign _7517 = ~ _7516;
    assign _7514 = _1597[5:5];
    assign _7512 = _1511 == _1333;
    assign _7513 = _1510 & _7512;
    assign _7515 = _7513 & _7514;
    assign _7518 = _7515 & _7517;
    assign _7522 = _7518 & _7521;
    assign _7524 = _7522 ? _7523 : _1981;
    assign _347 = _7524;
    always @(posedge _386) begin
        if (_384)
            _1981 <= _2855;
        else
            _1981 <= _347;
    end
    assign _1982 = _1981[1:1];
    assign _1986 = _1982 | _1985;
    assign _1977 = f_beat_r == _1333;
    assign _1978 = f_in_fetch & _1977;
    assign _1987 = _1978 & _1986;
    assign _1991 = _1987 & f_pf_on;
    assign _1996 = _1991 & _1995;
    assign _2648 = _1996 & _2647;
    assign _2638 = f_beat_r == _3724;
    assign _2639 = f_in_fetch & _2638;
    assign f_entry_now = _2639 | _2648;
    assign f_act_en = f_entry_now | _1457;
    assign _7526 = f_act_en & _7525;
    assign _7536 = _7526 ? _7535 : _7533;
    assign _7538 = _2633 ? _1440 : _7536;
    assign _348 = _7538;
    always @(posedge _386) begin
        if (_384)
            f_clk0 <= _1440;
        else
            f_clk0 <= _348;
    end
    assign _2891 = _532[33:32];
    always @* begin
        case (_2891)
        0:
            _2892 <= f_clk0;
        1:
            _2892 <= _456;
        2:
            _2892 <= _459;
        default:
            _2892 <= _459;
        endcase
    end
    assign _2890 = _532[49:34];
    assign _2893 = _2890 < _2892;
    assign _532 = f_rec[63:0];
    assign _2888 = _532[31:31];
    assign _2886 = ~ _1457;
    assign _2887 = f_in_eval & _2886;
    assign _2889 = _2887 & _2888;
    assign _2894 = _2889 & _2893;
    assign _2899 = _2894 & _2898;
    assign _2921 = _2899 | f_unexp_now;
    assign f_viol_now = _2921 | f_amb_now;
    assign _7544 = f_viol_now ? _7543 : f_beat_r;
    assign _7547 = _1457 ? _7546 : _7544;
    assign _7540 = _393 == _1541;
    assign _7548 = _7540 ? _7547 : f_beat_r;
    assign _7539 = _393 == _1540;
    assign _7553 = _7539 ? _7552 : _7548;
    assign _7555 = _2633 ? _1333 : _7553;
    assign _349 = _7555;
    always @(posedge _386) begin
        if (_384)
            f_beat_r <= _1333;
        else
            f_beat_r <= _349;
    end
    assign _471 = f_beat_r == _1333;
    assign f_in_fetch = _393 == _1540;
    assign _472 = f_in_fetch & _471;
    assign _7560 = _472 ? _483 : _7559;
    assign _7556 = _393 == _1540;
    assign _7561 = _7556 ? _7560 : _398;
    assign _350 = _7561;
    always @(posedge _386) begin
        if (_384)
            _398 <= _1615;
        else
            _398 <= _350;
    end
    assign f_rec = { _398,
                     _401,
                     _404,
                     _407 };
    assign _409 = f_rec[175:64];
    assign _410 = _409[111:105];
    assign _411 = ~ _410;
    assign _413 = _411 == _1355;
    assign _414 = ~ _413;
    assign _427 = _414 & _426;
    assign _449 = _427 & _448;
    assign _775 = _449 & _774;
    assign _865 = _775 & _864;
    assign _912 = _865 & _911;
    assign f_in_eval = _393 == _1541;
    assign _913 = f_in_eval & _912;
    assign _922 = _913 & _921;
    assign f_fire0 = _922 & _969;
    assign _1353 = f_fire0 | f_fire1;
    assign _1354 = _1353 | f_fire2;
    assign _1457 = _1354 | f_fire3;
    assign _7824 = _1457 ? _7823 : _7821;
    assign _7809 = _393 == _1599;
    assign _7811 = _7809 ? _2855 : _393;
    assign _7807 = _393 == _1541;
    assign _7825 = _7807 ? _7824 : _7811;
    assign _7806 = _393 == _1540;
    assign _7828 = _7806 ? _7827 : _7825;
    assign _7564 = _1527[1:1];
    assign _7563 = _3905 == _2494;
    assign _7565 = _7563 ? _7564 : _1325;
    assign _7566 = _3903 ? _7565 : _1325;
    assign _351 = _7566;
    always @(posedge _386) begin
        if (_384)
            _2636 <= _1325;
        else
            _2636 <= _351;
    end
    assign _7830 = _2636 ? _2855 : _7828;
    assign _7569 = _1527[6:0];
    assign _7568 = _3905 == _2479;
    assign _7570 = _7568 ? _7569 : _2629;
    assign _7571 = _3903 ? _7570 : _2629;
    assign _352 = _7571;
    always @(posedge _386) begin
        if (_384)
            _2629 <= _1536;
        else
            _2629 <= _352;
    end
    assign _2630 = { gnd,
                     _2629 };
    assign _2631 = _2630 < _1639;
    assign _7574 = _1527[6:0];
    assign _7573 = _3905 == _2484;
    assign _7575 = _7573 ? _7574 : _2624;
    assign _7576 = _3903 ? _7575 : _2624;
    assign _353 = _7576;
    always @(posedge _386) begin
        if (_384)
            _2624 <= _1536;
        else
            _2624 <= _353;
    end
    assign gnd = 1'b0;
    assign _2625 = { gnd,
                     _2624 };
    assign _2626 = _2625 < _1639;
    assign _2632 = _2626 & _2631;
    assign _7583 = _7582 ? _1527 : _7579;
    assign _7584 = _3994 ? _7583 : _7579;
    assign _354 = _7584;
    always @(posedge _386) begin
        if (_384)
            _7579 <= _1549;
        else
            _7579 <= _354;
    end
    assign _7591 = _7590 ? _1527 : _7587;
    assign _7592 = _3994 ? _7591 : _7587;
    assign _355 = _7592;
    always @(posedge _386) begin
        if (_384)
            _7587 <= _1549;
        else
            _7587 <= _355;
    end
    assign _7599 = _7598 ? _1527 : _7595;
    assign _7600 = _3994 ? _7599 : _7595;
    assign _356 = _7600;
    always @(posedge _386) begin
        if (_384)
            _7595 <= _1549;
        else
            _7595 <= _356;
    end
    assign _7607 = _7606 ? _1527 : _7603;
    assign _7608 = _3994 ? _7607 : _7603;
    assign _357 = _7608;
    always @(posedge _386) begin
        if (_384)
            _7603 <= _1549;
        else
            _7603 <= _357;
    end
    assign _7795 = { _7603,
                     _7595,
                     _7587,
                     _7579 };
    assign _7793 = 32'b11111111111111111111111111111111;
    assign _7723 = 32'b11101101101110001000001100100000;
    assign _7721 = _7715[31:1];
    assign _7722 = { _1325,
                     _7721 };
    assign _7724 = _7722 ^ _7723;
    assign _7718 = _7715[31:1];
    assign _7719 = { _1325,
                     _7718 };
    assign _7711 = _7705[31:1];
    assign _7712 = { _1325,
                     _7711 };
    assign _7714 = _7712 ^ _7723;
    assign _7708 = _7705[31:1];
    assign _7709 = { _1325,
                     _7708 };
    assign _7701 = _7695[31:1];
    assign _7702 = { _1325,
                     _7701 };
    assign _7704 = _7702 ^ _7723;
    assign _7698 = _7695[31:1];
    assign _7699 = { _1325,
                     _7698 };
    assign _7691 = _7685[31:1];
    assign _7692 = { _1325,
                     _7691 };
    assign _7694 = _7692 ^ _7723;
    assign _7688 = _7685[31:1];
    assign _7689 = { _1325,
                     _7688 };
    assign _7681 = _7675[31:1];
    assign _7682 = { _1325,
                     _7681 };
    assign _7684 = _7682 ^ _7723;
    assign _7678 = _7675[31:1];
    assign _7679 = { _1325,
                     _7678 };
    assign _7671 = _7665[31:1];
    assign _7672 = { _1325,
                     _7671 };
    assign _7674 = _7672 ^ _7723;
    assign _7668 = _7665[31:1];
    assign _7669 = { _1325,
                     _7668 };
    assign _7661 = _7655[31:1];
    assign _7662 = { _1325,
                     _7661 };
    assign _7664 = _7662 ^ _7723;
    assign _7658 = _7655[31:1];
    assign _7659 = { _1325,
                     _7658 };
    assign _7651 = _7645[31:1];
    assign _7652 = { _1325,
                     _7651 };
    assign _7654 = _7652 ^ _7723;
    assign _7648 = _7645[31:1];
    assign _7649 = { _1325,
                     _7648 };
    assign _7642 = _359[127:120];
    assign _7641 = _359[119:112];
    assign _7640 = _359[111:104];
    assign _7639 = _359[103:96];
    assign _7638 = _359[95:88];
    assign _7637 = _359[87:80];
    assign _7636 = _359[79:72];
    assign _7635 = _359[71:64];
    assign _7634 = _359[63:56];
    assign _7633 = _359[55:48];
    assign _7632 = _359[47:40];
    assign _7631 = _359[39:32];
    assign _7630 = _359[31:24];
    assign _7629 = _359[23:16];
    assign _7628 = _359[15:8];
    assign _359 = ram_rec_rdata;
    assign _7627 = _359[7:0];
    assign _7624 = 14'b00000000000001;
    assign _7625 = f_sw_cnt - _7624;
    assign _7626 = _7625[3:0];
    always @* begin
        case (_7626)
        0:
            _7643 <= _7627;
        1:
            _7643 <= _7628;
        2:
            _7643 <= _7629;
        3:
            _7643 <= _7630;
        4:
            _7643 <= _7631;
        5:
            _7643 <= _7632;
        6:
            _7643 <= _7633;
        7:
            _7643 <= _7634;
        8:
            _7643 <= _7635;
        9:
            _7643 <= _7636;
        10:
            _7643 <= _7637;
        11:
            _7643 <= _7638;
        12:
            _7643 <= _7639;
        13:
            _7643 <= _7640;
        14:
            _7643 <= _7641;
        default:
            _7643 <= _7642;
        endcase
    end
    assign _7644 = { _4131,
                     _7643 };
    assign _7621 = f_sw_cnt == _1379;
    assign _7622 = ~ _7621;
    assign _7726 = _7622 ? _7725 : _7619;
    assign _7619 = _7614 ? _7793 : _7617;
    assign _7727 = f_sweeping ? _7726 : _7619;
    assign _360 = _7727;
    always @(posedge _386) begin
        if (_384)
            _7617 <= _7793;
        else
            _7617 <= _360;
    end
    assign _7645 = _7617 ^ _7644;
    assign _7646 = _7645[0:0];
    assign _7655 = _7646 ? _7654 : _7649;
    assign _7656 = _7655[0:0];
    assign _7665 = _7656 ? _7664 : _7659;
    assign _7666 = _7665[0:0];
    assign _7675 = _7666 ? _7674 : _7669;
    assign _7676 = _7675[0:0];
    assign _7685 = _7676 ? _7684 : _7679;
    assign _7686 = _7685[0:0];
    assign _7695 = _7686 ? _7694 : _7689;
    assign _7696 = _7695[0:0];
    assign _7705 = _7696 ? _7704 : _7699;
    assign _7706 = _7705[0:0];
    assign _7715 = _7706 ? _7714 : _7709;
    assign _7716 = _7715[0:0];
    assign _7725 = _7716 ? _7724 : _7719;
    assign _7794 = _7725 ^ _7793;
    assign f_sw_match = _7794 == _7795;
    assign _7797 = f_sw_last ? f_sw_match : _7792;
    assign _7799 = _7780 ? _1325 : _7797;
    assign _2011 = ~ f_sweeping;
    assign _2010 = _2009 & _1577;
    assign f_store_we = _2010 & _2011;
    assign _7787 = f_store_we | _7777;
    assign _7788 = _7787 | f_spec_we;
    assign _7790 = _7788 ? _1325 : f_image_valid;
    assign _7792 = _7614 ? _1325 : _7790;
    assign _7739 = _7917 < _7730;
    assign _7734 = _7733 ? _1527 : _7730;
    assign _7735 = _3994 ? _7734 : _7730;
    assign _361 = _7735;
    always @(posedge _386) begin
        if (_384)
            _7730 <= _1549;
        else
            _7730 <= _361;
    end
    assign _7737 = _7730 == _1549;
    assign _7740 = _7737 | _7739;
    assign _7742 = _7740 ? _7917 : _7730;
    assign _7743 = f_spec_we ? _7742 : _1639;
    assign _362 = _7743;
    always @(posedge _386) begin
        if (_384)
            _1639 <= _7917;
        else
            _1639 <= _362;
    end
    assign _1641 = { _1639,
                     _7946 };
    assign _7747 = f_sw_cnt + _7624;
    assign _7745 = _7614 ? _1379 : f_sw_cnt;
    assign _7748 = f_sweeping ? _7747 : _7745;
    assign _363 = _7748;
    always @(posedge _386) begin
        if (_384)
            f_sw_cnt <= _1379;
        else
            f_sw_cnt <= _363;
    end
    assign f_sw_last = f_sw_cnt == _1641;
    assign _7783 = f_sw_last ? _1325 : _7773;
    assign _7731 = _1597[3:0];
    assign _7733 = _7731 == _2424;
    assign _7751 = _7733 ? _3983 : _1325;
    assign _7752 = _3994 ? _7751 : _1325;
    assign _364 = _7752;
    always @(posedge _386) begin
        if (_384)
            _4151 <= _1325;
        else
            _4151 <= _364;
    end
    assign f_spec_we = _4151 & _1577;
    assign _7580 = _1597[3:0];
    assign _7582 = _7580 == _2454;
    assign _7755 = _7582 ? _3983 : _1325;
    assign _7588 = _1597[3:0];
    assign _7590 = _7588 == _2449;
    assign _7757 = _7590 ? _3983 : _7755;
    assign _7596 = _1597[3:0];
    assign _7598 = _7596 == _2444;
    assign _7759 = _7598 ? _3983 : _7757;
    assign _7604 = _1597[3:0];
    assign _7606 = _7604 == _2439;
    assign _7761 = _7606 ? _3983 : _7759;
    assign _3993 = _1597[4:4];
    assign _3990 = _1597[5:5];
    assign _3991 = ~ _3990;
    assign _3988 = _1511 == _1333;
    assign _3989 = _1510 & _3988;
    assign _3992 = _3989 & _3991;
    assign _3994 = _3992 & _3993;
    assign _7762 = _3994 ? _7761 : _1325;
    assign _365 = _7762;
    always @(posedge _386) begin
        if (_384)
            _7777 <= _1325;
        else
            _7777 <= _365;
    end
    assign _2585 = _1597[3:0];
    assign _2587 = _2585 == _2418;
    assign _7765 = _2587 ? _3983 : _1325;
    assign _1612 = _1511 == _3706;
    assign _1613 = _1510 & _1612;
    assign _7766 = _1613 ? _7765 : _1325;
    assign _366 = _7766;
    always @(posedge _386) begin
        if (_384)
            _2009 <= _1325;
        else
            _2009 <= _366;
    end
    assign _7774 = _2617 | _2009;
    assign _7778 = _7774 | _7777;
    assign _7779 = _7778 | f_spec_we;
    assign _7780 = f_sweeping & _7779;
    assign _7785 = _7780 ? _1325 : _7783;
    assign _7613 = ~ f_sweeping;
    assign _7769 = _1527[4:4];
    assign _7768 = _3905 == _2494;
    assign _7770 = _7768 ? _7769 : _1325;
    assign _7771 = _3903 ? _7770 : _1325;
    assign _367 = _7771;
    always @(posedge _386) begin
        if (_384)
            _7611 <= _1325;
        else
            _7611 <= _367;
    end
    assign _7612 = _7611 & _1577;
    assign _7614 = _7612 & _7613;
    assign _7773 = _7614 ? _3983 : f_sweeping;
    assign _7786 = f_sweeping ? _7785 : _7773;
    assign _368 = _7786;
    always @(posedge _386) begin
        if (_384)
            f_sweeping <= _1325;
        else
            f_sweeping <= _368;
    end
    assign _7800 = f_sweeping ? _7799 : _7792;
    assign _369 = _7800;
    always @(posedge _386) begin
        if (_384)
            f_image_valid <= _1325;
        else
            f_image_valid <= _369;
    end
    assign _7803 = _1527[0:0];
    assign _3905 = _1597[3:0];
    assign _7802 = _3905 == _2494;
    assign _7804 = _7802 ? _7803 : _1325;
    assign _3901 = _1597[4:4];
    assign _3902 = ~ _3901;
    assign _3898 = _1597[5:5];
    assign _3899 = ~ _3898;
    assign _3896 = _1511 == _1333;
    assign _1509 = ~ _1508;
    assign _1504 = _1498 & _1503;
    assign _1510 = _1504 & _1509;
    assign _3897 = _1510 & _3896;
    assign _3900 = _3897 & _3899;
    assign _3903 = _3900 & _3902;
    assign _7805 = _3903 ? _7804 : _1325;
    assign _370 = _7805;
    always @(posedge _386) begin
        if (_384)
            _2617 <= _1325;
        else
            _2617 <= _370;
    end
    assign _2621 = _2617 & f_image_valid;
    assign _2633 = _2621 & _2632;
    assign _7832 = _2633 ? _1540 : _7830;
    assign _371 = _7832;
    always @(posedge _386) begin
        if (_384)
            _393 <= _2855;
        else
            _393 <= _371;
    end
    assign _1577 = _393 == _2855;
    assign _2881 = ~ _1577;
    assign _372 = _2881;
    assign _7899 = { _372,
                     _122,
                     _120,
                     _113,
                     _7897,
                     _7898,
                     _110,
                     _109 };
    assign _7896 = _1597[3:0];
    always @* begin
        case (_7896)
        0:
            _7910 <= _7899;
        1:
            _7910 <= _1460;
        2:
            _7910 <= _7900;
        3:
            _7910 <= _7901;
        4:
            _7910 <= _2738;
        5:
            _7910 <= _821;
        6:
            _7910 <= _7902;
        7:
            _7910 <= _7903;
        8:
            _7910 <= _7904;
        9:
            _7910 <= _7905;
        10:
            _7910 <= _7906;
        11:
            _7910 <= _7907;
        12:
            _7910 <= _7908;
        13:
            _7910 <= _7909;
        14:
            _7910 <= _5333;
        default:
            _7910 <= _5326;
        endcase
    end
    assign _7895 = _1597[4:4];
    assign _7927 = _7895 ? _7926 : _7910;
    assign _7894 = _1597[5:5];
    assign _7950 = _7894 ? _7949 : _7927;
    assign _7892 = _1597[4:4];
    assign _7851 = _1597[15:3];
    assign _7853 = { _7851,
                     _1333 };
    assign _7850 = _1597 + _7531;
    assign _7845 = _1597[2:0];
    assign _7847 = _7845 == _3736;
    assign _7844 = _1511 == _3718;
    assign _7848 = _7844 & _7847;
    assign _7854 = _7848 ? _7853 : _7850;
    assign _7840 = _1597[15:8];
    assign _7841 = { _7840,
                     _1527 };
    assign _7837 = _1597[7:0];
    assign _7838 = { _1527,
                     _7837 };
    assign _7836 = _1501 == _1540;
    assign _7839 = _7836 ? _7838 : _1597;
    assign _7834 = _1501 == _1541;
    assign _7842 = _7834 ? _7841 : _7839;
    assign _7855 = _1503 ? _7854 : _7842;
    assign _7856 = _1498 ? _7855 : _1597;
    assign _373 = _7856;
    always @(posedge _386) begin
        if (_384)
            _1597 <= _1440;
        else
            _1597 <= _373;
    end
    assign _7891 = _1597[5:5];
    assign _7893 = _7891 & _7892;
    assign _7972 = _7893 ? _7971 : _7950;
    assign _1511 = _1507[2:0];
    always @* begin
        case (_1511)
        0:
            _7997 <= _7972;
        1:
            _7997 <= _1549;
        2:
            _7997 <= _7979;
        3:
            _7997 <= _7990;
        4:
            _7997 <= _1549;
        5:
            _7997 <= _7993;
        6:
            _7997 <= _1549;
        default:
            _7997 <= _7996;
        endcase
    end
    assign _375 = mosi;
    always @(posedge _386) begin
        if (_384)
            _1523 <= _1325;
        else
            _1523 <= _375;
    end
    always @(posedge _386) begin
        if (_384)
            _1526 <= _1325;
        else
            _1526 <= _1523;
    end
    assign _7857 = _1527[6:0];
    assign _7858 = _1492 ? _7857 : _1520;
    assign _376 = _7858;
    always @(posedge _386) begin
        if (_384)
            _1520 <= _1536;
        else
            _1520 <= _376;
    end
    assign _1527 = { _1520,
                     _1526 };
    assign _7864 = _1501 == _2855;
    assign _7865 = _7864 ? _1527 : _1507;
    assign _7866 = _1498 ? _7865 : _1507;
    assign _7868 = _7862 ? _1549 : _7866;
    assign _377 = _7868;
    always @(posedge _386) begin
        if (_384)
            _1507 <= _1549;
        else
            _1507 <= _377;
    end
    assign _1508 = _1507[7:7];
    assign _7873 = _1501 + _1540;
    assign _7870 = _1501 == _1599;
    assign _7871 = ~ _7870;
    assign _7874 = _7871 ? _7873 : _1501;
    assign _1497 = _1495 == _3742;
    assign _1498 = _1492 & _1497;
    assign _7875 = _1498 ? _7874 : _1501;
    assign _7877 = _7862 ? _2855 : _7875;
    assign _378 = _7877;
    always @(posedge _386) begin
        if (_384)
            _1501 <= _2855;
        else
            _1501 <= _378;
    end
    assign _1503 = _1501 == _1599;
    assign _7889 = _1503 & _1508;
    assign _7998 = _7889 ? _7997 : _1549;
    assign _7886 = _7885[6:0];
    assign _7888 = { _7886,
                     _1325 };
    assign _7879 = _1495 + _3706;
    assign _1491 = ~ _1490;
    assign _1487 = _1480 & _1486;
    assign _1492 = _1487 & _1491;
    assign _7880 = _1492 ? _7879 : _1495;
    assign _7882 = _7862 ? _1333 : _7880;
    assign _379 = _7882;
    always @(posedge _386) begin
        if (_384)
            _1495 <= _1333;
        else
            _1495 <= _379;
    end
    assign _4134 = _1495 == _1333;
    assign _7999 = _4134 ? _7998 : _7888;
    always @(posedge _386) begin
        if (_384)
            _1490 <= _1325;
        else
            _1490 <= _1486;
    end
    assign _381 = sck;
    always @(posedge _386) begin
        if (_384)
            _1483 <= _1325;
        else
            _1483 <= _381;
    end
    always @(posedge _386) begin
        if (_384)
            _1486 <= _1325;
        else
            _1486 <= _1483;
    end
    assign _4127 = ~ _1486;
    assign _4128 = _1480 & _4127;
    assign _4129 = _4128 & _1490;
    assign _8000 = _4129 ? _7999 : _7885;
    assign _7861 = ~ _1479;
    always @(posedge _386) begin
        if (_384)
            _7860 <= vdd;
        else
            _7860 <= _1479;
    end
    assign _7862 = _7860 & _7861;
    assign _8004 = _7862 ? _8003 : _8000;
    assign _382 = _8004;
    always @(posedge _386) begin
        if (_384)
            _7885 <= _1549;
        else
            _7885 <= _382;
    end
    assign _8005 = _7885[7:7];
    assign vdd = 1'b1;
    assign _384 = clear;
    assign _386 = clock;
    assign _388 = cs_n;
    always @(posedge _386) begin
        if (_384)
            _1477 <= vdd;
        else
            _1477 <= _388;
    end
    always @(posedge _386) begin
        if (_384)
            _1479 <= vdd;
        else
            _1479 <= _1477;
    end
    assign _1480 = ~ _1479;
    assign _8006 = _1480 & _8005;
    assign miso = _8006;
    assign irq = _2954;
    assign viol = _2925;
    assign entry = f_in_fetch;
    assign dbg = _2920;
    assign pins_out = _2868;
    assign pins_oe = _2831;
    assign ram_rec_addr = _2614;
    assign ram_rec_re = _2581;
    assign ram_rec_we = _2500;
    assign ram_rec_wdata = _2499;
    assign ram_cov_addr = _1610;
    assign ram_cov_re = _1591;
    assign ram_cov_we = _1588;
    assign ram_cov_wdata = _1572;

endmodule
