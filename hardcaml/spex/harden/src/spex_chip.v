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
    ram_rec_bm,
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
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1591;
    wire _1588;
    wire _1589;
    wire [11:0] _1590;
    wire _1592;
    wire [11:0] _1593;
    wire [11:0] _1594;
    wire [11:0] _1580;
    wire [11:0] _1359;
    wire [11:0] _1356;
    wire [12:0] _1353;
    wire [9:0] _1350;
    wire [12:0] _1351;
    wire [12:0] _1352;
    wire [2:0] _1346;
    reg [2:0] _1326;
    wire [2:0] _1;
    reg [2:0] _1347;
    wire [12:0] _1348;
    wire [12:0] _1333;
    wire [12:0] _1332;
    wire [15:0] _1327;
    wire _1331;
    wire [12:0] _1334;
    wire [12:0] _2;
    reg [12:0] _1343;
    wire _1349;
    wire [12:0] _1354;
    wire [12:0] _1340;
    wire _1355;
    wire [11:0] _1358;
    wire _1338;
    wire [15:0] _1335;
    wire _1336;
    wire _3;
    reg _1339;
    wire [11:0] _1360;
    wire [11:0] _4;
    reg [11:0] _1581;
    wire [11:0] _1363;
    reg [1:0] _1329;
    reg [15:0] _1330;
    wire [15:0] _1361;
    wire _1362;
    wire [11:0] _1365;
    wire [11:0] _5;
    reg [11:0] _1578;
    wire _1582;
    wire _1583;
    wire [11:0] _1584;
    wire [11:0] _1575;
    wire _1585;
    wire [11:0] _1586;
    wire [7:0] _1573;
    wire _1574;
    wire [11:0] _1587;
    wire [7:0] _1571;
    wire [7:0] _1570;
    wire [1:0] _1565;
    wire [1:0] _1564;
    wire _1498;
    wire _1490;
    wire _1499;
    wire _6;
    reg _1563;
    wire [1:0] _1566;
    wire [6:0] _1560;
    wire [8:0] _1567;
    wire [7:0] _1558;
    wire [8:0] _1559;
    wire [8:0] _1568;
    wire _1569;
    wire [7:0] _1572;
    wire [31:0] _1595;
    wire [31:0] _1540;
    wire [23:0] _1552;
    wire [31:0] _1553;
    wire [31:0] _1554;
    wire [31:0] _7;
    reg [31:0] _1541;
    wire [31:0] _1596;
    wire _1612;
    wire _1610;
    wire _1605;
    wire _1603;
    wire _1602;
    wire _1604;
    wire _1606;
    wire f_host_cov_we;
    wire _1614;
    wire _1613;
    wire _1615;
    wire [7:0] _11;
    reg [7:0] _1633;
    wire [7:0] _1625;
    wire [7:0] _1626;
    wire [7:0] _1627;
    wire [7:0] _12;
    reg [7:0] _1618;
    wire [7:0] _1628;
    wire [7:0] _1629;
    wire [7:0] _1630;
    wire [7:0] _1634;
    wire [3:0] _1700;
    wire [3:0] _1699;
    wire _1701;
    wire [3:0] _1697;
    wire [3:0] _1696;
    wire _1698;
    wire [3:0] _1694;
    wire [3:0] _1693;
    wire _1695;
    wire [3:0] _1691;
    wire [3:0] _1690;
    wire _1692;
    wire [3:0] _1688;
    wire [3:0] _1687;
    wire _1689;
    wire [3:0] _1685;
    wire [3:0] _1684;
    wire _1686;
    wire [3:0] _1682;
    wire [3:0] _1681;
    wire _1683;
    wire [3:0] _1679;
    wire [3:0] _1678;
    wire _1680;
    wire [3:0] _1676;
    wire [3:0] _1675;
    wire _1677;
    wire [3:0] _1673;
    wire [3:0] _1672;
    wire _1674;
    wire [3:0] _1670;
    wire [3:0] _1669;
    wire _1671;
    wire [3:0] _1667;
    wire [3:0] _1666;
    wire _1668;
    wire [3:0] _1664;
    wire [3:0] _1663;
    wire _1665;
    wire [3:0] _1661;
    wire [3:0] _1660;
    wire _1662;
    wire [3:0] _1658;
    wire [3:0] _1657;
    wire _1659;
    wire [3:0] _1655;
    wire [3:0] _1654;
    wire _1656;
    wire [15:0] _1702;
    wire [15:0] _1704;
    wire [127:0] _1709;
    wire [119:0] _1711;
    wire [127:0] _1712;
    wire [127:0] _1713;
    wire [127:0] _15;
    reg [127:0] _1710;
    wire [7:0] _1720;
    wire [7:0] _16;
    reg [7:0] _1719;
    wire [7:0] _1747;
    wire [7:0] _17;
    reg [7:0] _1746;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2135;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2483;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2484;
    wire [15:0] _2485;
    wire [31:0] _2486;
    wire [63:0] _2487;
    wire [127:0] _2488;
    wire [127:0] _2489;
    wire _2490;
    wire _2544;
    wire _2555;
    wire _2491;
    wire _2556;
    wire _2571;
    wire [1:0] _2599;
    wire [1:0] _2598;
    wire [1:0] _2600;
    wire [2:0] f_beat;
    wire [1:0] _2602;
    wire [7:0] _2603;
    wire [7:0] _2596;
    wire [7:0] _2578;
    wire [7:0] _2579;
    wire [7:0] _2580;
    wire [7:0] _25;
    reg [7:0] _2574;
    wire [1:0] _2589;
    wire [7:0] _2590;
    wire [7:0] _2588;
    wire [7:0] _2591;
    wire [7:0] _2592;
    wire [7:0] _2597;
    wire [7:0] _2604;
    wire [7:0] _2819;
    wire [7:0] _2820;
    wire [7:0] _2666;
    wire [7:0] _2665;
    wire [7:0] _2667;
    wire [7:0] _2663;
    wire [7:0] _2662;
    wire [7:0] _2661;
    wire [7:0] _2660;
    reg [7:0] _2664;
    wire [7:0] _2668;
    wire [7:0] _2669;
    wire [7:0] _2658;
    wire [7:0] _2659;
    wire [7:0] _2670;
    wire [7:0] _2720;
    wire [7:0] _2721;
    wire [7:0] _2723;
    wire [7:0] _2725;
    wire [7:0] _27;
    reg [7:0] f_poe;
    wire [7:0] _2821;
    wire [7:0] _2857;
    wire _2816;
    wire _2815;
    wire _2813;
    wire _2814;
    wire _2812;
    wire _2811;
    wire _2810;
    wire [2:0] _2809;
    reg _2817;
    wire _2807;
    wire _2806;
    wire _2804;
    wire _2805;
    wire _2803;
    wire _2802;
    wire _2801;
    wire [2:0] _2800;
    reg _2808;
    wire _2798;
    wire _2797;
    wire _2795;
    wire _2796;
    wire _2794;
    wire _2793;
    wire _2792;
    wire [2:0] _2791;
    reg _2799;
    wire _2789;
    wire _2788;
    wire _2786;
    wire _2787;
    wire _2785;
    wire _2784;
    wire _2783;
    wire [2:0] _2782;
    reg _2790;
    wire _2780;
    wire _2779;
    wire _2777;
    wire _2778;
    wire _2776;
    wire _2775;
    wire _2774;
    wire [2:0] _2773;
    reg _2781;
    wire _2771;
    wire _2770;
    wire _2768;
    wire _2769;
    wire _2767;
    wire _2766;
    wire _2765;
    wire [2:0] _2764;
    reg _2772;
    wire _2762;
    wire _2761;
    wire _2759;
    wire _2760;
    wire _2758;
    wire _2757;
    wire _2756;
    wire [2:0] _2755;
    reg _2763;
    wire _2753;
    wire _2752;
    wire _2748;
    wire _2749;
    wire _2747;
    wire _2746;
    wire [3:0] _2848;
    wire [7:0] _2850;
    wire [1:0] _2845;
    wire [5:0] _2844;
    wire [7:0] _2846;
    wire [6:0] _2840;
    wire [7:0] _2842;
    wire _2839;
    wire [7:0] _2843;
    wire _2838;
    wire [7:0] _2847;
    wire _2837;
    wire [7:0] _2851;
    wire [7:0] _2852;
    wire [3:0] _2715;
    wire [7:0] _2717;
    wire [5:0] _2711;
    wire [7:0] _2713;
    wire [6:0] _2707;
    wire [7:0] _2709;
    wire [7:0] _2704;
    wire [7:0] _2703;
    wire [7:0] _2702;
    reg [7:0] _2706;
    wire _2686;
    wire [7:0] _2710;
    wire _2685;
    wire [7:0] _2714;
    wire _2684;
    wire [7:0] _2718;
    wire _2671;
    wire f_a_tx_en;
    wire [7:0] _2719;
    wire [7:0] _2835;
    wire [7:0] _2830;
    wire [7:0] _2829;
    wire [7:0] _2831;
    wire [7:0] _2827;
    wire [7:0] _2826;
    wire [7:0] _2825;
    wire [7:0] _2824;
    reg [7:0] _2828;
    wire [7:0] _2832;
    wire [7:0] _2833;
    wire [7:0] _2655;
    wire [7:0] _2653;
    wire [7:0] _2656;
    wire [7:0] _2651;
    wire [7:0] _2650;
    wire [7:0] _2649;
    wire [7:0] _2648;
    reg [7:0] _2652;
    wire [7:0] f_a_mask;
    wire [7:0] _2822;
    wire [7:0] _2823;
    wire [7:0] _2834;
    wire [7:0] _2836;
    wire [7:0] _2853;
    wire _2642;
    wire f_drive;
    wire _2644;
    wire [7:0] _2854;
    wire [7:0] _2856;
    wire [7:0] _29;
    reg [7:0] f_pout;
    wire _2743;
    wire [23:0] _2738;
    wire [2:0] _2739;
    reg _2754;
    wire [7:0] _2818;
    wire [7:0] _2858;
    reg [1:0] _2902;
    wire [3:0] _2909;
    reg _2868;
    wire [3:0] _2875;
    reg [1:0] _2864;
    wire [1:0] _2861;
    wire [3:0] _2865;
    wire [3:0] _2860;
    wire [1:0] _2859;
    reg [3:0] _2910;
    reg _2915;
    wire _7862;
    wire _7861;
    wire [7:0] _7863;
    wire [7:0] _2971;
    wire [7:0] _35;
    reg [7:0] _2950;
    wire [7:0] _36;
    wire [7:0] _7856;
    wire [4:0] _3186;
    wire _3187;
    wire _3188;
    reg [7:0] _3189;
    wire [4:0] _3180;
    wire _3181;
    wire _3182;
    reg [7:0] _3183;
    wire [4:0] _3174;
    wire _3175;
    wire _3176;
    reg [7:0] _3177;
    wire [4:0] _3168;
    wire _3169;
    wire _3170;
    reg [7:0] _3171;
    wire [4:0] _3162;
    wire _3163;
    wire _3164;
    reg [7:0] _3165;
    wire [4:0] _3156;
    wire _3157;
    wire _3158;
    reg [7:0] _3159;
    wire [4:0] _3150;
    wire _3151;
    wire _3152;
    reg [7:0] _3153;
    wire [4:0] _3144;
    wire _3145;
    wire _3146;
    reg [7:0] _3147;
    wire [4:0] _3138;
    wire _3139;
    wire _3140;
    reg [7:0] _3141;
    wire [4:0] _3132;
    wire _3133;
    wire _3134;
    reg [7:0] _3135;
    wire [4:0] _3126;
    wire _3127;
    wire _3128;
    reg [7:0] _3129;
    wire [4:0] _3120;
    wire _3121;
    wire _3122;
    reg [7:0] _3123;
    wire [4:0] _3114;
    wire _3115;
    wire _3116;
    reg [7:0] _3117;
    wire [4:0] _3108;
    wire _3109;
    wire _3110;
    reg [7:0] _3111;
    wire [4:0] _3102;
    wire _3103;
    wire _3104;
    reg [7:0] _3105;
    wire [4:0] _3096;
    wire _3097;
    wire _3098;
    reg [7:0] _3099;
    wire [4:0] _3090;
    wire _3091;
    wire _3092;
    reg [7:0] _3093;
    wire [4:0] _3084;
    wire _3085;
    wire _3086;
    reg [7:0] _3087;
    wire [4:0] _3078;
    wire _3079;
    wire _3080;
    reg [7:0] _3081;
    wire [4:0] _3072;
    wire _3073;
    wire _3074;
    reg [7:0] _3075;
    wire [4:0] _3066;
    wire _3067;
    wire _3068;
    reg [7:0] _3069;
    wire [4:0] _3060;
    wire _3061;
    wire _3062;
    reg [7:0] _3063;
    wire [4:0] _3054;
    wire _3055;
    wire _3056;
    reg [7:0] _3057;
    wire [4:0] _3048;
    wire _3049;
    wire _3050;
    reg [7:0] _3051;
    wire [4:0] _3042;
    wire _3043;
    wire _3044;
    reg [7:0] _3045;
    wire [4:0] _3036;
    wire _3037;
    wire _3038;
    reg [7:0] _3039;
    wire [4:0] _3030;
    wire _3031;
    wire _3032;
    reg [7:0] _3033;
    wire [4:0] _3024;
    wire _3025;
    wire _3026;
    reg [7:0] _3027;
    wire [4:0] _3018;
    wire _3019;
    wire _3020;
    reg [7:0] _3021;
    wire [4:0] _3012;
    wire _3013;
    wire _3014;
    reg [7:0] _3015;
    wire [4:0] _3006;
    wire _3007;
    wire _3008;
    reg [7:0] _3009;
    wire [4:0] _3000;
    wire [4:0] _2982;
    wire [4:0] _2983;
    wire [4:0] _2977;
    wire [4:0] _2978;
    wire [4:0] _2984;
    reg [4:0] _2987;
    wire [4:0] _37;
    wire _3001;
    wire _3002;
    reg [7:0] _3003;
    wire [4:0] _2996;
    wire [4:0] _2997;
    wire [4:0] _38;
    reg [4:0] _2981;
    reg [7:0] _3190;
    wire [7:0] _39;
    wire [7:0] _7853;
    wire [7:0] _7847;
    wire [7:0] _7846;
    wire [7:0] _7845;
    wire [7:0] _7844;
    wire [7:0] _7843;
    wire [2:0] _3730;
    wire _3731;
    wire _3732;
    wire [47:0] _3729;
    reg [47:0] _3733;
    wire [2:0] _3724;
    wire _3725;
    wire _3726;
    reg [47:0] _3727;
    wire [2:0] _3718;
    wire _3719;
    wire _3720;
    reg [47:0] _3721;
    wire [2:0] _3712;
    wire _3713;
    wire _3714;
    reg [47:0] _3715;
    wire [2:0] _3706;
    wire _3707;
    wire _3708;
    reg [47:0] _3709;
    wire [2:0] _3700;
    wire _3701;
    wire _3702;
    reg [47:0] _3703;
    wire [2:0] _3694;
    wire _3695;
    wire _3696;
    reg [47:0] _3697;
    wire [2:0] _3199;
    wire [2:0] _3200;
    wire [2:0] _40;
    reg [2:0] _3197;
    wire _3689;
    wire _3690;
    wire [1:0] _2897;
    wire [1:0] _2899;
    wire [2:0] _3669;
    wire [28:0] _3208;
    wire [28:0] _3210;
    wire [28:0] _3211;
    wire [2:0] _3204;
    wire _3206;
    wire [28:0] _3212;
    wire [28:0] _41;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3666;
    wire [2:0] _3230;
    wire _3226;
    wire _3227;
    wire _3224;
    wire _3228;
    wire [2:0] _3231;
    wire _3221;
    wire _3222;
    wire _3219;
    wire _3218;
    wire _3220;
    wire _3223;
    wire [2:0] _3233;
    wire _3214;
    wire [2:0] _3234;
    wire [2:0] _42;
    reg [2:0] _3217;
    wire _3657;
    wire [2:0] _3659;
    wire [2:0] _3251;
    wire _3247;
    wire _3248;
    wire _3245;
    wire _3249;
    wire [2:0] _3252;
    wire _3242;
    wire _3243;
    wire _3240;
    wire _3239;
    wire _3241;
    wire _3244;
    wire [2:0] _3254;
    wire _3235;
    wire [2:0] _3255;
    wire [2:0] _43;
    reg [2:0] _3238;
    wire _3654;
    wire [2:0] _3656;
    wire [2:0] _3660;
    wire [2:0] _3272;
    wire _3268;
    wire _3269;
    wire _3266;
    wire _3270;
    wire [2:0] _3273;
    wire _3263;
    wire _3264;
    wire _3261;
    wire _3260;
    wire _3262;
    wire _3265;
    wire [2:0] _3275;
    wire _3256;
    wire [2:0] _3276;
    wire [2:0] _44;
    reg [2:0] _3259;
    wire _3650;
    wire [2:0] _3652;
    wire [2:0] _3293;
    wire _3289;
    wire _3290;
    wire _3287;
    wire _3291;
    wire [2:0] _3294;
    wire _3284;
    wire _3285;
    wire _3282;
    wire _3281;
    wire _3283;
    wire _3286;
    wire [2:0] _3296;
    wire _3277;
    wire [2:0] _3297;
    wire [2:0] _45;
    reg [2:0] _3280;
    wire _3647;
    wire [2:0] _3649;
    wire [2:0] _3653;
    wire [2:0] _3661;
    wire [2:0] _3314;
    wire _3310;
    wire _3311;
    wire _3308;
    wire _3312;
    wire [2:0] _3315;
    wire _3305;
    wire _3306;
    wire _3303;
    wire _3302;
    wire _3304;
    wire _3307;
    wire [2:0] _3317;
    wire _3298;
    wire [2:0] _3318;
    wire [2:0] _46;
    reg [2:0] _3301;
    wire _3642;
    wire [2:0] _3644;
    wire [2:0] _3335;
    wire _3331;
    wire _3332;
    wire _3329;
    wire _3333;
    wire [2:0] _3336;
    wire _3326;
    wire _3327;
    wire _3324;
    wire _3323;
    wire _3325;
    wire _3328;
    wire [2:0] _3338;
    wire _3319;
    wire [2:0] _3339;
    wire [2:0] _47;
    reg [2:0] _3322;
    wire _3639;
    wire [2:0] _3641;
    wire [2:0] _3645;
    wire [2:0] _3356;
    wire _3352;
    wire _3353;
    wire _3350;
    wire _3354;
    wire [2:0] _3357;
    wire _3347;
    wire _3348;
    wire _3345;
    wire _3344;
    wire _3346;
    wire _3349;
    wire [2:0] _3359;
    wire _3340;
    wire [2:0] _3360;
    wire [2:0] _48;
    reg [2:0] _3343;
    wire _3635;
    wire [2:0] _3637;
    wire [2:0] _3377;
    wire _3373;
    wire _3374;
    wire _3371;
    wire _3375;
    wire [2:0] _3378;
    wire _3368;
    wire _3369;
    wire _3366;
    wire _3365;
    wire _3367;
    wire _3370;
    wire [2:0] _3380;
    wire _3361;
    wire [2:0] _3381;
    wire [2:0] _49;
    reg [2:0] _3364;
    wire _3632;
    wire [2:0] _3634;
    wire [2:0] _3638;
    wire [2:0] _3646;
    wire [2:0] _3662;
    wire _3627;
    wire _3626;
    wire _3628;
    wire _3624;
    wire _3623;
    wire _3625;
    wire _3629;
    wire _3620;
    wire _3619;
    wire _3621;
    wire _3617;
    wire _3616;
    wire _3618;
    wire _3622;
    wire _3630;
    wire [2:0] _3663;
    wire [2:0] _3400;
    wire _3396;
    wire _3397;
    wire _3394;
    wire _3398;
    wire [2:0] _3401;
    wire _3391;
    wire _3392;
    wire _3390;
    wire _3393;
    wire [2:0] _3403;
    wire _3384;
    wire [2:0] _3389;
    wire _3382;
    wire [2:0] _3404;
    wire [2:0] _50;
    reg [2:0] _3387;
    wire _3605;
    wire _3604;
    wire _3606;
    wire [2:0] _3608;
    wire [2:0] _3422;
    wire _3418;
    wire _3419;
    wire _3416;
    wire _3420;
    wire [2:0] _3423;
    wire _3413;
    wire _3414;
    wire _3412;
    wire _3415;
    wire [2:0] _3425;
    wire _3406;
    wire [2:0] _3411;
    wire _3405;
    wire [2:0] _3426;
    wire [2:0] _51;
    reg [2:0] _3409;
    wire _3600;
    wire _3599;
    wire _3601;
    wire [2:0] _3603;
    wire _3609;
    wire [2:0] _3610;
    wire [2:0] _3444;
    wire _3440;
    wire _3441;
    wire _3438;
    wire _3442;
    wire [2:0] _3445;
    wire _3435;
    wire _3436;
    wire _3434;
    wire _3437;
    wire [2:0] _3447;
    wire _3428;
    wire [2:0] _3433;
    wire _3427;
    wire [2:0] _3448;
    wire [2:0] _52;
    reg [2:0] _3431;
    wire _3593;
    wire _3592;
    wire _3594;
    wire [2:0] _3596;
    wire [2:0] _3466;
    wire _3462;
    wire _3463;
    wire _3460;
    wire _3464;
    wire [2:0] _3467;
    wire _3457;
    wire _3458;
    wire _3456;
    wire _3459;
    wire [2:0] _3469;
    wire _3450;
    wire [2:0] _3455;
    wire _3449;
    wire [2:0] _3470;
    wire [2:0] _53;
    reg [2:0] _3453;
    wire _3588;
    wire _3587;
    wire _3589;
    wire [2:0] _3591;
    wire _3597;
    wire [2:0] _3598;
    wire _3611;
    wire [2:0] _3612;
    wire [2:0] _3488;
    wire _3484;
    wire _3485;
    wire _3482;
    wire _3486;
    wire [2:0] _3489;
    wire _3479;
    wire _3480;
    wire _3478;
    wire _3481;
    wire [2:0] _3491;
    wire _3472;
    wire [2:0] _3477;
    wire _3471;
    wire [2:0] _3492;
    wire [2:0] _54;
    reg [2:0] _3475;
    wire _3579;
    wire _3578;
    wire _3580;
    wire [2:0] _3582;
    wire [2:0] _3510;
    wire _3506;
    wire _3507;
    wire _3504;
    wire _3508;
    wire [2:0] _3511;
    wire _3501;
    wire _3502;
    wire _3500;
    wire _3503;
    wire [2:0] _3513;
    wire _3494;
    wire [2:0] _3499;
    wire _3493;
    wire [2:0] _3514;
    wire [2:0] _55;
    reg [2:0] _3497;
    wire _3574;
    wire _3573;
    wire _3575;
    wire [2:0] _3577;
    wire _3583;
    wire [2:0] _3584;
    wire [2:0] _3532;
    wire _3528;
    wire _3529;
    wire _3526;
    wire _3530;
    wire [2:0] _3533;
    wire _3523;
    wire _3524;
    wire _3522;
    wire _3525;
    wire [2:0] _3535;
    wire _3516;
    wire [2:0] _3521;
    wire _3515;
    wire [2:0] _3536;
    wire [2:0] _56;
    reg [2:0] _3519;
    wire _3567;
    wire _3566;
    wire _3568;
    wire [2:0] _3570;
    wire [2:0] _3554;
    wire _3550;
    wire _3551;
    wire _3548;
    wire _3552;
    wire [2:0] _3555;
    wire _3545;
    wire _3546;
    wire _3544;
    wire _3547;
    wire [2:0] _3557;
    wire _3538;
    wire [2:0] _3543;
    wire _3537;
    wire [2:0] _3558;
    wire [2:0] _57;
    reg [2:0] _3541;
    wire _3562;
    wire _3561;
    wire _3563;
    wire [2:0] _3565;
    wire _3571;
    wire [2:0] _3572;
    wire _3585;
    wire [2:0] _3586;
    wire _3613;
    wire [2:0] _3614;
    wire [2:0] _3615;
    wire [2:0] _3664;
    wire [2:0] _3559;
    wire _3665;
    wire [28:0] _3668;
    wire [31:0] _3670;
    wire [47:0] _3671;
    reg [47:0] _3674;
    wire [47:0] _58;
    reg [47:0] _3691;
    wire [2:0] _3684;
    wire [2:0] _3685;
    wire [2:0] _59;
    reg [2:0] _3682;
    reg [47:0] _3734;
    wire [47:0] _60;
    wire [7:0] _7842;
    wire [2:0] _7841;
    reg [7:0] _7848;
    wire [7:0] _7850;
    wire [7:0] _7839;
    wire [7:0] _7838;
    wire [7:0] _7837;
    wire [31:0] _62;
    wire _3735;
    wire _3736;
    wire [31:0] _3738;
    wire [31:0] _63;
    wire [7:0] _7836;
    wire [1:0] _7835;
    reg [7:0] _7840;
    wire [5:0] _7829;
    wire [7:0] _7830;
    wire [7:0] _7828;
    wire [7:0] _7826;
    wire [15:0] _64;
    wire [7:0] _7825;
    wire [7:0] _65;
    wire [3:0] _7823;
    wire [7:0] _7824;
    wire [7:0] _7821;
    wire [3:0] _7819;
    wire [7:0] _7820;
    wire [23:0] _3742;
    wire [23:0] _66;
    wire [7:0] _7817;
    wire [7:0] _7816;
    wire [7:0] _7815;
    wire [7:0] _7814;
    wire [7:0] _7813;
    wire [7:0] _3778;
    wire _3774;
    wire _3775;
    wire _3766;
    wire _3763;
    wire _3764;
    wire _3760;
    wire _3757;
    wire _3758;
    wire _3759;
    wire _3761;
    wire _3765;
    wire _3767;
    wire _3753;
    wire _3768;
    wire _3769;
    wire _3776;
    wire [7:0] _3779;
    wire [7:0] _3781;
    wire [7:0] _67;
    reg [7:0] _3772;
    wire [7:0] _3820;
    wire _3816;
    wire _3817;
    wire _3808;
    wire _3805;
    wire _3806;
    wire _3802;
    wire _3799;
    wire _3800;
    wire _3801;
    wire _3803;
    wire _3807;
    wire _3809;
    wire _3752;
    wire _3794;
    wire _3795;
    wire _3810;
    wire _3811;
    wire _3818;
    wire [7:0] _3821;
    wire [7:0] _3823;
    wire [7:0] _68;
    reg [7:0] _3814;
    wire [7:0] _3866;
    wire _3862;
    wire _3863;
    wire _3856;
    wire _3857;
    wire _3864;
    wire [7:0] _3867;
    wire [7:0] _3869;
    wire [7:0] _69;
    reg [7:0] _3860;
    wire [7:0] _3879;
    wire _3875;
    wire _3876;
    wire _3877;
    wire [7:0] _3880;
    wire [7:0] _3882;
    wire [7:0] _70;
    reg [7:0] _3873;
    wire [7:0] _3911;
    wire _3907;
    wire _3908;
    wire _3909;
    wire [7:0] _3912;
    wire _3896;
    wire _3895;
    wire _3897;
    wire _3898;
    wire _71;
    reg _3745;
    wire [7:0] _3914;
    wire [7:0] _72;
    reg [7:0] _3905;
    wire [39:0] _3915;
    wire [39:0] _73;
    wire [7:0] _7812;
    wire [3:0] _7811;
    reg [7:0] _7832;
    wire [7:0] _7808;
    wire [6:0] _74;
    wire [7:0] _7806;
    wire [7:0] _7805;
    wire [4:0] _7802;
    wire _7800;
    wire [7:0] _7803;
    wire [7:0] _7799;
    wire [7:0] _7798;
    wire [7:0] _7797;
    wire [7:0] _7796;
    wire _3971;
    wire _3933;
    wire _3967;
    wire _3972;
    wire _3974;
    wire _75;
    reg _3970;
    wire _76;
    wire _77;
    wire _78;
    wire [7:0] _7795;
    wire [3:0] _3983;
    wire _3985;
    wire [7:0] _3986;
    wire [7:0] _3987;
    wire [7:0] _79;
    reg [7:0] _2731;
    wire [3:0] _3988;
    wire _3990;
    wire [7:0] _3991;
    wire [7:0] _3992;
    wire [7:0] _80;
    reg [7:0] _2734;
    wire [3:0] _3993;
    wire _3995;
    wire [7:0] _3996;
    wire [7:0] _3997;
    wire [7:0] _81;
    reg [7:0] _2737;
    wire [3:0] _7793;
    reg [7:0] _7809;
    wire [7:0] _7791;
    wire [2:0] _4049;
    wire [2:0] _4019;
    wire [2:0] _4020;
    wire [2:0] _4050;
    wire [2:0] _4052;
    wire [2:0] _4054;
    wire [2:0] _82;
    reg [2:0] _4016;
    wire [7:0] _4113;
    wire [2:0] _4106;
    wire [2:0] _4076;
    wire [2:0] _4077;
    wire [2:0] _4107;
    wire [2:0] _4109;
    wire [2:0] _4111;
    wire [2:0] _83;
    reg [2:0] _4073;
    wire [7:0] _4112;
    wire [15:0] _4114;
    wire [15:0] _84;
    wire [7:0] _7790;
    wire [7:0] _7789;
    wire [7:0] _7788;
    wire [23:0] _4119;
    wire [23:0] _4131;
    wire [3:0] _4127;
    wire _4129;
    wire _4125;
    wire _4123;
    wire _4126;
    wire _4130;
    wire [23:0] _4132;
    wire [23:0] _4133;
    wire [23:0] _4134;
    wire [23:0] _85;
    reg [23:0] _4120;
    wire [7:0] _7787;
    wire [31:0] _4135;
    wire [31:0] _4136;
    wire [31:0] _86;
    reg [31:0] ts_reg;
    wire [31:0] _87;
    wire [7:0] _7786;
    wire [5:0] _88;
    wire [7:0] _7785;
    wire [2:0] _4209;
    wire [2:0] _4211;
    wire [2:0] _89;
    reg [2:0] _4208;
    wire [2:0] _90;
    wire _4204;
    wire [2:0] _4194;
    wire [2:0] _4191;
    wire [2:0] _4195;
    wire [2:0] _4187;
    wire [2:0] _4188;
    wire [2:0] _4196;
    wire _4179;
    wire _4172;
    wire _4173;
    wire _4174;
    wire _4175;
    wire _4180;
    wire _4181;
    wire _4167;
    wire _4168;
    wire _4169;
    wire _4164;
    wire _4165;
    wire _4219;
    wire _4221;
    wire [1:0] _4223;
    wire _4216;
    wire _4218;
    wire [1:0] _4225;
    wire [1:0] _4226;
    wire [1:0] _91;
    reg [1:0] _4161;
    wire _4162;
    wire _4163;
    wire _4166;
    wire _4170;
    wire _92;
    reg _1557;
    wire _4155;
    wire _4154;
    wire _4156;
    wire _4152;
    wire _4149;
    wire _4144;
    wire _4145;
    wire _4146;
    wire _4147;
    wire _4150;
    wire [1:0] _1623;
    wire [1:0] _1622;
    wire _1624;
    wire _4229;
    wire _1537;
    wire _1538;
    wire _4230;
    wire _93;
    reg _1599;
    wire _4151;
    wire _4153;
    wire _4157;
    wire _4141;
    wire _4140;
    wire _4142;
    wire _4158;
    wire _4171;
    wire _4182;
    wire [2:0] _4197;
    wire _4199;
    wire _4200;
    wire _4205;
    wire _4237;
    wire _4233;
    wire _4232;
    wire _4234;
    wire _4235;
    wire _94;
    reg _3918;
    wire _4239;
    wire _95;
    reg _4203;
    wire _96;
    wire _97;
    wire [7:0] _98;
    reg [7:0] _1497;
    wire [7:0] _1494;
    wire _3900;
    wire _3901;
    wire _4240;
    wire _4241;
    wire _99;
    reg _1489;
    wire _1485;
    wire _1486;
    wire _3899;
    wire _3902;
    wire _4243;
    wire _4245;
    wire _100;
    reg _2908;
    wire _101;
    wire _3870;
    wire _4250;
    wire _4252;
    wire _102;
    reg _4248;
    wire _103;
    wire _4253;
    wire f_pkt_drop1;
    wire _104;
    wire _4255;
    wire f_pkt_drop0;
    wire _105;
    wire _4262;
    wire _4260;
    wire _3854;
    wire _3847;
    wire _3855;
    wire _3792;
    wire _3788;
    wire _3793;
    wire _4257;
    wire _106;
    wire _4258;
    wire _4259;
    wire _4261;
    wire _4263;
    wire _4265;
    wire _4267;
    wire _107;
    reg _2905;
    wire _108;
    wire [7:0] _7783;
    wire _4269;
    wire [7:0] _4270;
    wire [7:0] _4271;
    wire [7:0] _109;
    reg [7:0] _2728;
    wire [7:0] _7782;
    wire [7:0] _7780;
    wire _110;
    wire _111;
    wire _112;
    wire _7777;
    wire _113;
    wire _7776;
    wire _2869;
    wire _2870;
    wire _114;
    wire _4281;
    wire _4280;
    wire _4282;
    wire _4283;
    wire _4285;
    wire _4274;
    wire _4273;
    wire _4275;
    wire _4276;
    wire _115;
    reg _4279;
    wire _4287;
    wire _4289;
    wire _116;
    reg _2943;
    wire [3:0] _4306;
    wire [3:0] _4304;
    wire [3:0] _4307;
    wire _3678;
    wire [2:0] _4295;
    wire _4297;
    wire _4293;
    wire _4294;
    wire _4298;
    wire _4301;
    wire _117;
    reg _3677;
    wire _3679;
    wire _3192;
    wire _3193;
    wire _3194;
    wire _4302;
    wire [3:0] _4308;
    reg [3:0] _4311;
    wire [3:0] _118;
    wire _2937;
    wire _2938;
    wire [4:0] _4315;
    wire [3:0] _4312;
    wire _4314;
    wire [4:0] _4316;
    wire [4:0] _4317;
    wire [4:0] _119;
    reg [4:0] _2930;
    wire [5:0] _2931;
    wire _2932;
    wire _2933;
    wire _2927;
    wire _2934;
    wire [4:0] _4322;
    wire _4321;
    wire [5:0] _4323;
    wire [3:0] _4318;
    wire _4320;
    wire [5:0] _4324;
    wire [5:0] _4325;
    wire [5:0] _120;
    reg [5:0] _2918;
    wire [4:0] _2919;
    wire _2921;
    wire [4:0] _2923;
    wire [5:0] _2924;
    wire _2925;
    wire _2926;
    wire _2935;
    wire _2939;
    wire _2940;
    wire _2944;
    wire _121;
    wire _4330;
    wire _4332;
    wire _4328;
    wire _4334;
    wire _4335;
    wire _4336;
    wire _4326;
    wire _4337;
    wire _4339;
    wire _122;
    reg _2874;
    wire _123;
    wire [1:0] _7709;
    wire [1:0] _7705;
    wire _7696;
    wire [1:0] _7698;
    wire _7695;
    wire [1:0] _7700;
    wire _7694;
    wire [1:0] _7702;
    wire [1:0] _7703;
    wire [7:0] _1476;
    wire _1478;
    wire _1469;
    wire [15:0] _1464;
    wire _1465;
    wire _1466;
    wire _1463;
    wire _1467;
    wire _1470;
    wire [3:0] _1460;
    wire _1462;
    wire _1471;
    wire _1458;
    wire _1454;
    wire _1455;
    wire _1452;
    wire _1456;
    wire _1459;
    wire _1450;
    wire [15:0] _1445;
    wire _1446;
    wire _1443;
    wire _1447;
    wire _1441;
    wire _1448;
    wire _1451;
    wire [1:0] _1440;
    reg _1472;
    wire _1439;
    wire _1473;
    wire [15:0] _1424;
    wire _1426;
    wire [16:0] _1419;
    wire [15:0] _1414;
    wire [15:0] _1412;
    wire [15:0] _1411;
    wire _1409;
    wire _1410;
    wire [15:0] _1413;
    wire [15:0] _1415;
    wire [16:0] _1416;
    wire [16:0] _1417;
    reg [16:0] _1420;
    wire _1421;
    wire _1422;
    wire [15:0] _1404;
    wire _1406;
    wire [13:0] _1396;
    wire [16:0] _1397;
    wire [15:0] _1393;
    wire [15:0] _1391;
    wire [15:0] _1390;
    wire _1388;
    wire _1389;
    wire [15:0] _1392;
    wire [15:0] _1394;
    wire [16:0] _1395;
    wire [16:0] _1398;
    reg [16:0] _1401;
    wire [16:0] _1386;
    wire _1402;
    wire _1403;
    wire _1407;
    wire _1423;
    wire [1:0] _1328;
    reg [15:0] _1383;
    wire _1385;
    wire _1427;
    wire [7:0] _1377;
    wire _1379;
    wire _1380;
    wire _1376;
    wire _1381;
    wire [7:0] _1370;
    wire [7:0] _1368;
    wire [7:0] _1369;
    wire [7:0] _1371;
    wire _1373;
    wire _1374;
    wire _1382;
    wire _1428;
    wire _1438;
    wire _1474;
    wire _1475;
    wire _1479;
    wire f_fire3;
    wire [7:0] _894;
    wire _896;
    wire _882;
    wire _878;
    wire _879;
    wire _876;
    wire _880;
    wire _883;
    wire [3:0] _873;
    wire _875;
    wire _884;
    wire _868;
    wire _864;
    wire _865;
    wire _862;
    wire _866;
    wire _869;
    wire _860;
    wire [15:0] _855;
    wire _856;
    wire _850;
    wire _857;
    wire _848;
    wire _858;
    wire _861;
    wire [1:0] _847;
    reg _885;
    wire _846;
    wire _886;
    wire [15:0] _746;
    wire _748;
    wire [15:0] _736;
    wire [15:0] _734;
    wire [15:0] _733;
    wire _731;
    wire _732;
    wire [15:0] _735;
    wire [15:0] _737;
    wire [16:0] _738;
    wire [16:0] _739;
    reg [16:0] _742;
    wire _743;
    wire _744;
    wire [15:0] _726;
    wire _728;
    wire [16:0] _719;
    wire [15:0] _471;
    wire [15:0] _466;
    wire [15:0] _465;
    wire _463;
    wire _464;
    wire [15:0] _467;
    wire [15:0] _472;
    wire [16:0] _473;
    wire [16:0] _720;
    reg [16:0] _723;
    wire [16:0] _453;
    wire _724;
    wire _725;
    wire _729;
    wire _745;
    wire [1:0] _439;
    reg [15:0] _449;
    wire _451;
    wire _749;
    wire [7:0] _433;
    wire _435;
    wire _436;
    wire _419;
    wire _437;
    wire [7:0] _412;
    wire [7:0] _410;
    wire [7:0] _411;
    wire [7:0] _413;
    wire _415;
    wire _7439;
    wire [127:0] _7440;
    wire [2:0] _7431;
    wire [2:0] _7433;
    wire [2:0] _7427;
    wire _7422;
    wire [2:0] _7424;
    wire [7:0] _2892;
    wire _2894;
    wire _2895;
    wire _2890;
    wire _2891;
    wire f_unexp_now;
    wire _4343;
    wire _4344;
    wire _4346;
    wire _4347;
    wire _4342;
    wire _4340;
    wire _4348;
    wire _124;
    reg _2887;
    wire _2888;
    wire [15:0] _7416;
    wire [15:0] _7412;
    wire [15:0] _7413;
    wire _7409;
    wire _7410;
    wire _7411;
    wire [15:0] _7414;
    wire _7406;
    wire _2635;
    wire _2636;
    wire _2633;
    wire _2637;
    wire _2085;
    wire [5:0] _4397;
    wire [5:0] _125;
    reg [5:0] f_pf_loc;
    wire [5:0] _4389;
    wire [5:0] _4388;
    wire [5:0] _4390;
    wire _4386;
    wire _4385;
    wire _4387;
    wire [5:0] _4391;
    wire [5:0] _4382;
    wire [5:0] _4381;
    wire [5:0] _4383;
    wire _4379;
    wire _4378;
    wire _4380;
    wire [5:0] _4384;
    wire _1432;
    wire _1431;
    wire _1433;
    wire _1434;
    wire _1435;
    wire [3:0] _1429;
    reg _1436;
    wire _1437;
    wire _4376;
    wire _4374;
    wire _4372;
    wire _754;
    wire _753;
    wire _755;
    wire _759;
    wire _760;
    wire [3:0] _751;
    reg _838;
    wire _839;
    wire _4371;
    wire _4373;
    wire _4375;
    wire _4377;
    wire [5:0] _4392;
    wire _4393;
    wire _4394;
    wire _4370;
    wire _4395;
    wire _4365;
    wire _4366;
    wire _4367;
    wire _4360;
    wire _4361;
    wire _4362;
    wire _4355;
    wire _4356;
    wire _4357;
    wire [5:0] _4364;
    wire [5:0] _4359;
    wire [5:0] _4354;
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
    wire [15:0] _1193;
    wire [15:0] _1191;
    wire [15:0] _1190;
    wire _1188;
    wire _1189;
    wire [15:0] _1192;
    wire [15:0] _1194;
    wire [16:0] _1195;
    wire [16:0] _1196;
    reg [16:0] _1199;
    wire _1200;
    wire _1201;
    wire [15:0] _1183;
    wire _1185;
    wire [16:0] _1176;
    wire [15:0] _1126;
    wire [15:0] _1121;
    wire [15:0] _1120;
    wire _1118;
    wire _1119;
    wire [15:0] _1122;
    wire [15:0] _1127;
    wire [16:0] _1128;
    wire [16:0] _1177;
    reg [16:0] _1180;
    wire [16:0] _1116;
    wire _1181;
    wire _1182;
    wire _1186;
    wire _1202;
    wire [1:0] _1112;
    reg [15:0] _1113;
    wire _1115;
    wire _1206;
    wire [7:0] _1106;
    wire _1108;
    wire _1109;
    wire _1105;
    wire _1110;
    wire [7:0] _1099;
    wire [7:0] _1097;
    wire [7:0] _1098;
    wire [7:0] _1100;
    wire _1102;
    wire _1103;
    wire _1111;
    wire _1207;
    wire _1217;
    wire _1256;
    wire _1257;
    wire _1261;
    wire f_fire2;
    wire [1:0] _1265;
    wire _928;
    wire f_valid3;
    wire [7:0] _918;
    wire f_valid2;
    wire [7:0] _912;
    wire [7:0] _906;
    wire [7:0] _900;
    wire [7:0] _901;
    wire [7:0] _907;
    wire [7:0] _913;
    wire [7:0] f_relevant;
    wire [7:0] _920;
    wire _922;
    wire _923;
    wire f_amb_now;
    wire _925;
    wire _929;
    wire [7:0] _892;
    wire [7:0] _4402;
    wire [7:0] _4403;
    wire _4399;
    wire [7:0] _4401;
    wire _4398;
    wire [7:0] _4404;
    wire [7:0] _4406;
    wire [7:0] _126;
    reg [7:0] _891;
    wire [7:0] f_multi_eff;
    wire [7:0] _1092;
    wire _1094;
    wire _1085;
    wire _1081;
    wire _1082;
    wire _1079;
    wire _1083;
    wire _1086;
    wire [15:0] _870;
    wire _4411;
    wire _4410;
    wire _4412;
    wire _4409;
    wire _4413;
    wire _4408;
    wire _4414;
    wire [14:0] _4407;
    wire [15:0] _4415;
    wire [15:0] _127;
    reg [15:0] _872;
    wire [3:0] _1076;
    wire _1078;
    wire _1087;
    wire _1074;
    wire _1070;
    wire _1071;
    wire _1068;
    wire _1072;
    wire _1075;
    wire _1066;
    wire [15:0] _1061;
    wire _1062;
    wire _1056;
    wire _1063;
    wire _1054;
    wire _1064;
    wire _1067;
    wire [1:0] _1053;
    reg _1088;
    wire [1:0] _4416;
    wire [1:0] _4417;
    wire [1:0] _128;
    reg [1:0] _843;
    wire _845;
    wire _1052;
    wire _1089;
    wire _4421;
    wire _4419;
    wire _4422;
    wire _4424;
    wire _4426;
    wire _129;
    reg _837;
    wire [7:0] _4930;
    wire _4931;
    wire [7:0] _4896;
    wire [7:0] _4897;
    wire [15:0] _4898;
    wire [15:0] _4892;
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
    wire [14:0] _4830;
    wire [15:0] _4831;
    wire [15:0] _4833;
    wire [14:0] _4827;
    wire [15:0] _4828;
    wire [14:0] _4820;
    wire [15:0] _4821;
    wire [15:0] _4823;
    wire [14:0] _4817;
    wire [15:0] _4818;
    wire [15:0] _4813;
    wire [15:0] _4814;
    wire _4815;
    wire [15:0] _4824;
    wire _4825;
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
    wire [7:0] _4808;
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
    wire [6:0] _4745;
    wire [7:0] _4747;
    wire [7:0] _4749;
    wire [6:0] _4742;
    wire [7:0] _4744;
    wire [6:0] _4735;
    wire [7:0] _4737;
    wire [7:0] _4739;
    wire [6:0] _4732;
    wire [7:0] _4734;
    reg [7:0] _4728;
    wire _4448;
    wire [7:0] _4729;
    wire [7:0] _4447;
    wire [7:0] _4730;
    wire _4731;
    wire [7:0] _4740;
    wire _4741;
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
    wire [15:0] _4811;
    wire _4441;
    wire [15:0] _4444;
    wire _4902;
    wire [15:0] _4904;
    wire [15:0] _4900;
    wire [15:0] _4905;
    wire [15:0] _130;
    reg [15:0] _3741;
    wire _4921;
    wire _4917;
    wire _4915;
    wire _4916;
    wire _4918;
    wire _4913;
    wire _4919;
    wire _4923;
    wire _4925;
    wire _131;
    reg _4439;
    wire [15:0] _4445;
    reg [15:0] _4899;
    wire _4929;
    wire _4927;
    wire _4932;
    wire _4432;
    reg _4435;
    wire _4431;
    wire _4436;
    wire _4933;
    wire [1:0] _4427;
    wire _4429;
    wire _4430;
    wire _4935;
    wire _132;
    reg _833;
    wire [15:0] _4950;
    wire [15:0] _4958;
    wire _4960;
    wire _4937;
    wire _4961;
    wire _4963;
    wire _4964;
    wire _4965;
    wire _4966;
    wire _4968;
    wire _4970;
    wire _133;
    reg _830;
    wire [2:0] _4974;
    wire [3:0] _4971;
    wire _4973;
    wire [2:0] _4975;
    wire [2:0] _4976;
    wire [2:0] _134;
    reg [2:0] _823;
    wire [1:0] _824;
    wire _826;
    wire _827;
    wire _834;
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
    wire [7:0] _135;
    reg [7:0] _4956;
    wire _4996;
    wire _4997;
    wire [4:0] _4992;
    wire _4994;
    wire _4989;
    wire _4991;
    wire _4995;
    wire _4998;
    wire [7:0] _4999;
    wire [7:0] _5000;
    wire [7:0] _136;
    reg [7:0] _4953;
    wire [15:0] _4957;
    wire _5008;
    wire _5009;
    wire [4:0] _5004;
    wire _5006;
    wire _5001;
    wire _5003;
    wire _5007;
    wire _5010;
    wire [7:0] _5011;
    wire [7:0] _5012;
    wire [7:0] _137;
    reg [7:0] _4948;
    wire _5020;
    wire _5021;
    wire [4:0] _5016;
    wire _5018;
    wire _5013;
    wire _5015;
    wire _5019;
    wire _5022;
    wire [7:0] _5023;
    wire [7:0] _5024;
    wire [7:0] _138;
    reg [7:0] _4945;
    wire [15:0] _4949;
    wire [15:0] _5063;
    wire [15:0] _5064;
    wire [15:0] _5065;
    wire _5067;
    wire _5038;
    wire _5039;
    wire _5041;
    wire _5042;
    wire _5043;
    wire _5044;
    wire _5046;
    wire _139;
    reg g_crc_bad;
    wire _5040;
    wire _5057;
    wire [5:0] _5055;
    wire _5056;
    wire _5058;
    wire _5059;
    wire _5060;
    wire _5061;
    wire _5062;
    wire _5050;
    wire _5048;
    wire _5047;
    wire _5049;
    wire _5051;
    wire _140;
    reg g_resid_chk;
    wire _5068;
    wire _5070;
    wire _5072;
    wire _141;
    reg _820;
    wire _5076;
    wire _5074;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _142;
    reg _812;
    wire [15:0] _5096;
    wire [15:0] _5104;
    wire _5106;
    wire _5083;
    wire _5107;
    wire _5109;
    wire _5110;
    wire _5111;
    wire _5112;
    wire _5114;
    wire _5116;
    wire _143;
    reg _809;
    wire _5124;
    wire _5125;
    wire [4:0] _5120;
    wire _5122;
    wire _5117;
    wire _5119;
    wire _5123;
    wire _5126;
    wire [7:0] _5127;
    wire [7:0] _5128;
    wire [7:0] _144;
    reg [7:0] _5102;
    wire _5136;
    wire _5137;
    wire [4:0] _5132;
    wire _5134;
    wire _5129;
    wire _5131;
    wire _5135;
    wire _5138;
    wire [7:0] _5139;
    wire [7:0] _5140;
    wire [7:0] _145;
    reg [7:0] _5099;
    wire [15:0] _5103;
    wire _5148;
    wire _5149;
    wire [4:0] _5144;
    wire _5146;
    wire _5141;
    wire _5143;
    wire _5147;
    wire _5150;
    wire [7:0] _5151;
    wire [7:0] _5152;
    wire [7:0] _146;
    reg [7:0] _5094;
    wire _5160;
    wire _5161;
    wire [4:0] _5156;
    wire _5158;
    wire _5153;
    wire _5155;
    wire _5159;
    wire _5162;
    wire [7:0] _5163;
    wire [7:0] _5164;
    wire [7:0] _147;
    reg [7:0] _5091;
    wire [15:0] _5095;
    wire [15:0] _5203;
    wire [15:0] _5204;
    wire [15:0] _5205;
    wire _5207;
    wire _5178;
    wire _5179;
    wire _5181;
    wire _5182;
    wire _5183;
    wire _5184;
    wire _5186;
    wire _148;
    reg g_crc_bad_0;
    wire _5180;
    wire _5197;
    wire _5196;
    wire _5198;
    wire _5199;
    wire _5200;
    wire _5201;
    wire _5202;
    wire _5190;
    wire _5188;
    wire _5187;
    wire _5189;
    wire _5191;
    wire _149;
    reg g_resid_chk_0;
    wire _5208;
    wire _5210;
    wire _5212;
    wire _150;
    reg _806;
    wire _5214;
    wire [7:0] _5215;
    wire [7:0] _5216;
    wire [7:0] _151;
    reg [7:0] _796;
    wire [6:0] _797;
    wire [6:0] _793;
    wire _798;
    wire _791;
    wire _789;
    wire _787;
    wire _785;
    wire _783;
    wire _781;
    wire _779;
    wire _778;
    wire _780;
    wire _782;
    wire _784;
    wire _786;
    wire _788;
    wire _790;
    wire f_flag6;
    wire [5:0] _776;
    wire [5:0] _5255;
    wire [5:0] _5253;
    wire [5:0] _5256;
    wire [5:0] _5249;
    wire [5:0] _5250;
    wire _5245;
    wire _5238;
    wire _5239;
    wire _5227;
    wire _5226;
    wire _5228;
    wire _5221;
    wire _5222;
    wire _5229;
    wire _5218;
    wire _5217;
    wire _5219;
    wire _5220;
    wire _5231;
    wire _152;
    reg _5225;
    wire _5240;
    wire _5237;
    wire _5241;
    wire _5234;
    wire _5235;
    wire _4908;
    wire _4906;
    wire _4907;
    wire _4909;
    reg _4912;
    wire _5232;
    wire _5233;
    wire _5236;
    wire _5242;
    wire _153;
    wire _5246;
    wire _5244;
    wire _5247;
    wire [5:0] _5258;
    reg [5:0] _5261;
    wire [5:0] f_rx_rc;
    wire _2992;
    wire _2993;
    wire _5263;
    wire _4290;
    wire _4291;
    wire _5264;
    wire _5267;
    wire _155;
    reg _2990;
    wire _2994;
    wire _2974;
    wire _2972;
    wire _5274;
    wire _5270;
    wire _5268;
    wire _5269;
    wire _5271;
    wire _5275;
    wire f_rx_push;
    wire _2973;
    wire _2975;
    wire _5251;
    wire [5:0] _5257;
    wire [5:0] _5276;
    reg [5:0] _5279;
    wire [5:0] f_rx_used;
    wire _777;
    wire _773;
    wire [6:0] _5299;
    wire [7:0] _5300;
    wire [3:0] _5295;
    wire [7:0] _5296;
    wire [5:0] _5292;
    wire [7:0] _5293;
    wire [6:0] _5289;
    wire [7:0] _5290;
    wire [1:0] _2700;
    wire _2693;
    wire [1:0] _2701;
    reg [7:0] _5298;
    wire [7:0] _5301;
    wire _5287;
    wire _5286;
    wire _5285;
    wire _5284;
    wire _5283;
    wire _5282;
    wire _5281;
    wire _5280;
    wire [7:0] _5288;
    wire [7:0] _4725;
    reg [7:0] _5302;
    wire [7:0] _5303;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _769;
    wire [7:0] _5304;
    wire _5308;
    wire [7:0] _5309;
    wire [7:0] _5310;
    wire [7:0] _159;
    reg [7:0] _5306;
    wire [7:0] _5331;
    wire _5315;
    wire [7:0] _5316;
    wire [7:0] _5317;
    wire [7:0] _160;
    reg [7:0] _5313;
    wire _5329;
    wire [7:0] _5332;
    wire [7:0] _5328;
    wire [1:0] _5324;
    wire [1:0] _5323;
    wire [1:0] _5325;
    wire [1:0] _5321;
    wire [1:0] _5320;
    wire [1:0] _5319;
    wire [1:0] _5318;
    reg [1:0] _5322;
    wire [1:0] _5326;
    reg [7:0] _5333;
    wire [7:0] _5334;
    wire [7:0] _161;
    reg [7:0] _763;
    wire _765;
    wire f_tx_head_mark;
    wire _5341;
    wire _5343;
    wire _5338;
    wire _5336;
    wire _5339;
    wire _5340;
    wire _5344;
    wire _162;
    reg f_tx_last;
    wire _1045;
    wire _1044;
    wire _1046;
    wire _1047;
    wire _1048;
    wire [3:0] _1042;
    reg _1049;
    wire _1050;
    wire [15:0] _1037;
    wire _1039;
    wire [15:0] _1027;
    wire [15:0] _1025;
    wire [15:0] _1024;
    wire _1022;
    wire _1023;
    wire [15:0] _1026;
    wire [15:0] _1028;
    wire [16:0] _1029;
    wire [16:0] _1030;
    reg [16:0] _1033;
    wire _1034;
    wire _1035;
    wire [15:0] _1017;
    wire _1019;
    wire [16:0] _1010;
    wire [15:0] _960;
    wire [15:0] _955;
    wire [15:0] _954;
    wire _952;
    wire _953;
    wire [15:0] _956;
    wire [15:0] _961;
    wire [16:0] _962;
    wire [16:0] _1011;
    reg [16:0] _1014;
    wire [16:0] _950;
    wire _1015;
    wire _1016;
    wire _1020;
    wire _1036;
    wire [15:0] _5367;
    wire [15:0] _5361;
    wire _5357;
    wire _5358;
    wire _5359;
    wire [15:0] _5362;
    wire _5354;
    wire _5355;
    wire [15:0] _5368;
    wire [15:0] _5370;
    wire [15:0] _163;
    reg [15:0] _448;
    wire _1314;
    wire [2:0] _1316;
    wire _1311;
    wire [2:0] _1313;
    wire _1317;
    wire [2:0] _1318;
    wire _1306;
    wire [2:0] _1308;
    wire _1303;
    wire [2:0] _1305;
    wire _1309;
    wire [2:0] _1310;
    wire _1319;
    wire [2:0] _1320;
    wire _1296;
    wire [2:0] _1298;
    wire _1293;
    wire [2:0] _1295;
    wire _1299;
    wire [2:0] _1300;
    wire _1288;
    wire [2:0] _1290;
    wire [1:0] _5371;
    wire _5373;
    wire _5374;
    wire [127:0] _5375;
    wire [127:0] _164;
    reg [127:0] f_shadow3;
    wire [127:0] _1282;
    wire [7:0] _1283;
    wire [7:0] _1274;
    wire [7:0] _1273;
    wire _1271;
    wire _1272;
    wire [7:0] _1275;
    wire [7:0] _1284;
    wire _1285;
    wire [2:0] _1287;
    wire _1291;
    wire [2:0] _1292;
    wire _1301;
    wire [2:0] _1302;
    wire _1321;
    wire [2:0] _1322;
    reg [2:0] f_adjage3;
    wire _1167;
    wire [2:0] _1169;
    wire _1164;
    wire [2:0] _1166;
    wire _1170;
    wire [2:0] _1171;
    wire _1159;
    wire [2:0] _1161;
    wire _1156;
    wire [2:0] _1158;
    wire _1162;
    wire [2:0] _1163;
    wire _1172;
    wire [2:0] _1173;
    wire _1149;
    wire [2:0] _1151;
    wire _1146;
    wire [2:0] _1148;
    wire _1152;
    wire [2:0] _1153;
    wire _1141;
    wire [2:0] _1143;
    wire [7:0] _1136;
    wire [7:0] _1134;
    wire [1:0] _5376;
    wire _5378;
    wire _5379;
    wire [127:0] _5380;
    wire [127:0] _165;
    reg [127:0] f_shadow2;
    wire _5383;
    wire [127:0] _5384;
    wire [127:0] _5385;
    wire _5381;
    wire [127:0] _5386;
    wire [127:0] _166;
    reg [127:0] _394;
    wire [7:0] _1133;
    wire _1131;
    wire _1132;
    wire [7:0] _1135;
    wire [7:0] _1137;
    wire _1138;
    wire [2:0] _1140;
    wire _1144;
    wire [2:0] _1145;
    wire _1154;
    wire [2:0] _1155;
    wire _1174;
    wire [2:0] _1175;
    reg [2:0] f_adjage2;
    wire _1001;
    wire [2:0] _1003;
    wire _998;
    wire [2:0] _1000;
    wire _1004;
    wire [2:0] _1005;
    wire _993;
    wire [2:0] _995;
    wire _990;
    wire [2:0] _992;
    wire _996;
    wire [2:0] _997;
    wire _1006;
    wire [2:0] _1007;
    wire _983;
    wire [2:0] _985;
    wire _980;
    wire [2:0] _982;
    wire _986;
    wire [2:0] _987;
    wire _975;
    wire [2:0] _977;
    wire [7:0] _970;
    wire [7:0] _968;
    wire [1:0] _5387;
    wire _5389;
    wire _5390;
    wire [127:0] _5391;
    wire [127:0] _167;
    reg [127:0] f_shadow1;
    wire _5394;
    wire [127:0] _5395;
    wire [127:0] _5396;
    wire _5392;
    wire [127:0] _5397;
    wire [127:0] _168;
    reg [127:0] _397;
    wire [7:0] _967;
    wire _965;
    wire _966;
    wire [7:0] _969;
    wire [7:0] _971;
    wire _972;
    wire [2:0] _974;
    wire _978;
    wire [2:0] _979;
    wire _988;
    wire [2:0] _989;
    wire _1008;
    wire [2:0] _1009;
    reg [2:0] f_adjage1;
    wire [2:0] _709;
    wire [2:0] _706;
    wire _5399;
    wire [2:0] _5401;
    wire _5398;
    wire [2:0] _5402;
    wire [2:0] _169;
    reg [2:0] f_tage0;
    wire _701;
    wire _702;
    wire _696;
    wire _703;
    wire _704;
    wire [2:0] _707;
    wire _693;
    wire _694;
    wire _692;
    wire _695;
    wire [2:0] _710;
    wire _689;
    wire _690;
    wire [2:0] _711;
    wire _687;
    wire [2:0] _712;
    wire [2:0] _683;
    wire [2:0] _680;
    wire _5404;
    wire [2:0] _5406;
    wire _5403;
    wire [2:0] _5407;
    wire [2:0] _170;
    reg [2:0] f_tage1;
    wire _675;
    wire _676;
    wire _670;
    wire _677;
    wire _678;
    wire [2:0] _681;
    wire _667;
    wire _668;
    wire _666;
    wire _669;
    wire [2:0] _684;
    wire _663;
    wire _664;
    wire [2:0] _685;
    wire _661;
    wire [2:0] _686;
    wire _713;
    wire [2:0] _714;
    wire [2:0] _655;
    wire [2:0] _652;
    wire _5409;
    wire [2:0] _5411;
    wire _5408;
    wire [2:0] _5412;
    wire [2:0] _171;
    reg [2:0] f_tage2;
    wire _647;
    wire _648;
    wire _642;
    wire _649;
    wire _650;
    wire [2:0] _653;
    wire _639;
    wire _640;
    wire _638;
    wire _641;
    wire [2:0] _656;
    wire _635;
    wire _636;
    wire [2:0] _657;
    wire _633;
    wire [2:0] _658;
    wire [2:0] _629;
    wire [2:0] _626;
    wire _5414;
    wire [2:0] _5416;
    wire _5413;
    wire [2:0] _5417;
    wire [2:0] _172;
    reg [2:0] f_tage3;
    wire _621;
    wire _622;
    wire _616;
    wire _623;
    wire _624;
    wire [2:0] _627;
    wire _613;
    wire _614;
    wire _612;
    wire _615;
    wire [2:0] _630;
    wire _609;
    wire _610;
    wire [2:0] _631;
    wire _607;
    wire [2:0] _632;
    wire _659;
    wire [2:0] _660;
    wire _715;
    wire [2:0] _716;
    wire [2:0] _599;
    wire [2:0] _596;
    wire _5419;
    wire [2:0] _5421;
    wire _5418;
    wire [2:0] _5422;
    wire [2:0] _173;
    reg [2:0] f_tage4;
    wire _591;
    wire _592;
    wire _586;
    wire _593;
    wire _594;
    wire [2:0] _597;
    wire _583;
    wire _584;
    wire _582;
    wire _585;
    wire [2:0] _600;
    wire _579;
    wire _580;
    wire [2:0] _601;
    wire _577;
    wire [2:0] _602;
    wire [2:0] _573;
    wire [2:0] _570;
    wire _5424;
    wire [2:0] _5426;
    wire _5423;
    wire [2:0] _5427;
    wire [2:0] _174;
    reg [2:0] f_tage5;
    wire _565;
    wire _566;
    wire _560;
    wire _567;
    wire _568;
    wire [2:0] _571;
    wire _557;
    wire _558;
    wire _556;
    wire _559;
    wire [2:0] _574;
    wire _553;
    wire _554;
    wire [2:0] _575;
    wire _551;
    wire [2:0] _576;
    wire _603;
    wire [2:0] _604;
    wire [2:0] _545;
    wire [2:0] _542;
    wire _5429;
    wire [2:0] _5431;
    wire _5428;
    wire [2:0] _5432;
    wire [2:0] _175;
    reg [2:0] f_tage6;
    wire _537;
    wire _538;
    wire _532;
    wire _539;
    wire _540;
    wire [2:0] _543;
    wire _529;
    wire _530;
    wire _528;
    wire _531;
    wire [2:0] _546;
    wire _525;
    wire _526;
    wire [2:0] _547;
    wire _523;
    wire [2:0] _548;
    wire [2:0] _519;
    wire [2:0] _516;
    wire _5434;
    wire [2:0] _5436;
    wire _5433;
    wire [2:0] _5437;
    wire [2:0] _176;
    reg [2:0] f_tage7;
    wire _497;
    wire _498;
    wire _492;
    wire _499;
    wire _514;
    wire [2:0] _517;
    wire _489;
    wire _490;
    wire _488;
    wire _491;
    wire [2:0] _520;
    wire _485;
    wire _486;
    wire [2:0] _521;
    wire [7:0] _481;
    wire [7:0] _479;
    wire [63:0] _5444;
    wire [63:0] _5443;
    wire [63:0] _5445;
    wire [63:0] _5442;
    wire [127:0] _5446;
    wire _5440;
    wire [127:0] _5441;
    wire [127:0] _5447;
    wire _5438;
    wire [127:0] _5448;
    wire [127:0] _177;
    reg [127:0] _400;
    wire [7:0] _478;
    wire _476;
    wire _477;
    wire [7:0] _480;
    wire [7:0] _482;
    wire _483;
    wire [2:0] _522;
    wire _549;
    wire [2:0] _550;
    wire _605;
    wire [2:0] _606;
    wire _717;
    wire [2:0] _718;
    reg [2:0] f_adjage0;
    reg [2:0] _5364;
    wire [2:0] _5366;
    wire [15:0] _7345;
    wire [15:0] _7342;
    wire _7338;
    wire _7339;
    wire [8:0] _511;
    wire _512;
    wire [5:0] _509;
    wire [5:0] _508;
    wire _510;
    wire [8:0] _503;
    wire [8:0] _5449;
    wire [8:0] _5450;
    wire [8:0] _5452;
    wire [8:0] _178;
    reg [8:0] _504;
    wire [2:0] _505;
    wire _507;
    wire [1:0] _501;
    reg f_tick;
    wire _7340;
    wire [15:0] _7343;
    wire [2:0] _5458;
    wire [2:0] _5459;
    wire [2:0] _5461;
    wire [2:0] _5462;
    wire [2:0] _179;
    reg [2:0] f_pf_got;
    wire [1:0] _7330;
    wire _7332;
    wire _7319;
    wire _2568;
    wire _2569;
    wire _2563;
    wire _2560;
    wire _2561;
    wire _2557;
    wire _2558;
    wire _7315;
    wire _7313;
    wire _2511;
    wire _2506;
    wire _5472;
    wire _5474;
    wire _180;
    reg _2499;
    wire _2495;
    wire _2501;
    wire _7290;
    wire _7291;
    wire _7292;
    wire [1:0] _7295;
    wire _7283;
    wire _7284;
    wire _7285;
    wire _7286;
    wire [1:0] _7288;
    wire [2:0] _7269;
    wire [2:0] _7266;
    wire _7262;
    wire _7260;
    wire _7261;
    wire _7263;
    wire [2:0] _7267;
    wire _7258;
    wire [2:0] _7270;
    wire _7271;
    wire [2:0] _7252;
    wire _7248;
    wire _7246;
    wire _7247;
    wire _7249;
    wire [2:0] _7253;
    wire _7244;
    wire [2:0] _7255;
    wire _7256;
    wire _7272;
    wire _7273;
    wire _7274;
    wire _7240;
    wire _7238;
    wire _7241;
    wire [15:0] _7233;
    wire _7234;
    wire _7231;
    wire _7235;
    wire _7229;
    wire _7230;
    wire _7236;
    wire _7242;
    wire _7275;
    wire [1:0] _7277;
    wire [1:0] _7279;
    wire [1:0] _7225;
    wire _7219;
    wire [1:0] _7221;
    wire [1:0] _7223;
    wire [1:0] _7226;
    wire _5506;
    wire _5507;
    wire _181;
    reg _5477;
    wire _5519;
    wire _5517;
    wire _5518;
    reg _5520;
    wire _5521;
    wire _5522;
    wire _5514;
    wire _5511;
    wire _5508;
    wire _5509;
    wire _5512;
    wire _5513;
    wire _5515;
    wire _5523;
    wire _5525;
    wire _5527;
    wire _5529;
    wire _5531;
    wire _182;
    reg f_lane1_out;
    wire _4068;
    wire _4069;
    wire _4064;
    wire _4065;
    wire _4061;
    wire _4059;
    wire _4057;
    wire _4058;
    wire _4060;
    wire _4062;
    wire _4066;
    wire _4067;
    wire _4070;
    wire [1:0] _7228;
    wire _1924;
    wire _1921;
    wire [13:0] _1912;
    wire [15:0] _1913;
    wire [14:0] _1909;
    wire [15:0] _1910;
    wire [15:0] _1914;
    wire [14:0] _1906;
    wire [15:0] _1907;
    wire _1904;
    wire [15:0] _1915;
    reg [15:0] _1918;
    wire _1919;
    wire _1903;
    wire _1920;
    wire _1895;
    wire [17:0] _1872;
    wire [18:0] _1868;
    wire [18:0] _1866;
    reg [18:0] _1869;
    wire _1870;
    wire _1871;
    wire [18:0] _1873;
    wire [17:0] _1864;
    wire _1862;
    wire _1863;
    wire [18:0] _1865;
    wire _1874;
    wire [17:0] _1859;
    wire _1854;
    wire _1853;
    wire _1855;
    wire [16:0] _1849;
    wire _1842;
    wire [1:0] _1843;
    wire [3:0] _1844;
    wire [7:0] _1845;
    wire [15:0] _1846;
    wire [16:0] _1847;
    wire [16:0] _1840;
    wire [16:0] _1848;
    wire _1833;
    wire _7163;
    wire _7160;
    wire _7161;
    wire _7162;
    wire _1898;
    wire _1899;
    wire [15:0] _1839;
    wire [15:0] _7146;
    wire [15:0] _7147;
    wire [15:0] _7148;
    wire [15:0] _7150;
    wire [15:0] _7152;
    wire _5578;
    wire [16:0] _5570;
    reg [16:0] _5573;
    wire [16:0] _5565;
    wire [16:0] _5564;
    wire [16:0] _5566;
    reg [16:0] _5569;
    wire _5542;
    wire _5543;
    wire [4:0] _5538;
    wire _5540;
    wire _5535;
    wire _5537;
    wire _5541;
    wire _5544;
    wire [7:0] _5545;
    wire [7:0] _5546;
    wire [7:0] _183;
    reg [7:0] _5534;
    wire [8:0] _5582;
    wire [7:0] _5584;
    wire [7:0] _5585;
    wire [7:0] _5586;
    wire [7:0] _5588;
    wire [7:0] _184;
    reg [7:0] _5555;
    wire [8:0] _5581;
    wire [8:0] _5583;
    wire _5589;
    wire _5590;
    wire _5591;
    wire _5593;
    wire _185;
    reg g_extra;
    wire [16:0] _5574;
    wire [16:0] _5560;
    wire _5575;
    wire _5558;
    wire _5557;
    wire _5559;
    wire _5576;
    wire _5579;
    wire _5556;
    wire _5580;
    wire [15:0] _7154;
    wire _5551;
    wire _7131;
    wire _7124;
    wire _3960;
    wire _3953;
    wire [2:0] _1960;
    wire [2:0] _7101;
    wire [2:0] _7102;
    wire [2:0] _7097;
    wire _7093;
    wire _7091;
    wire _7092;
    wire _7094;
    wire [2:0] _7098;
    wire _7089;
    wire [2:0] _7103;
    wire [2:0] _7104;
    wire [2:0] _7083;
    wire [2:0] _7084;
    wire [2:0] _7079;
    wire _7075;
    wire _7073;
    wire _7074;
    wire _7076;
    wire [2:0] _7080;
    wire _7071;
    wire [2:0] _7085;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _186;
    reg [7:0] g_lim;
    wire [15:0] _1982;
    wire _5622;
    wire _5623;
    wire [4:0] _5618;
    wire _5620;
    wire _5615;
    wire _5617;
    wire _5621;
    wire _5624;
    wire [7:0] _5625;
    wire [7:0] _5626;
    wire [7:0] _187;
    reg [7:0] _1976;
    wire _5634;
    wire _5635;
    wire [4:0] _5630;
    wire _5632;
    wire _5627;
    wire _5629;
    wire _5633;
    wire _5636;
    wire [7:0] _5637;
    wire [7:0] _5638;
    wire [7:0] _188;
    reg [7:0] _1973;
    wire [15:0] _1977;
    wire [14:0] _4941;
    wire [15:0] _4942;
    wire [15:0] _5639;
    wire [15:0] _5640;
    wire [15:0] _5641;
    wire [15:0] _5643;
    wire [15:0] _189;
    reg [15:0] g_sr;
    wire [3:0] _5605;
    wire _5651;
    wire _5652;
    wire [4:0] _5647;
    wire _5649;
    wire _5644;
    wire _5646;
    wire _5650;
    wire _5653;
    wire [7:0] _5654;
    wire [7:0] _5655;
    wire [7:0] _190;
    reg [7:0] _5603;
    wire [3:0] _5604;
    wire _5606;
    wire [3:0] _5607;
    wire [7:0] _5609;
    wire [7:0] _5599;
    wire [7:0] _5610;
    wire [15:0] _5611;
    wire _5612;
    wire _5681;
    wire [5:0] _5663;
    wire _5668;
    wire [9:0] _5659;
    wire _5661;
    wire _5657;
    wire _5656;
    wire _5658;
    wire _5662;
    wire _5669;
    wire _5671;
    wire _5672;
    wire _5673;
    wire _5674;
    wire _5675;
    wire _5677;
    wire _5679;
    wire _191;
    reg g_len_cap;
    wire _5682;
    wire _5684;
    wire _192;
    reg g_len_known;
    wire [15:0] _1983;
    wire [15:0] _7063;
    wire [15:0] _7064;
    wire [15:0] _7065;
    wire _7038;
    wire _5502;
    wire _5501;
    wire _5500;
    wire _5499;
    wire _5498;
    wire _5497;
    wire _5496;
    wire _5492;
    wire _5491;
    wire _5490;
    wire _5489;
    wire _5488;
    wire _5487;
    wire _5486;
    wire [7:0] _5688;
    wire [7:0] _193;
    reg [7:0] _5687;
    wire [7:0] _194;
    wire _5479;
    wire _5480;
    wire [7:0] _5481;
    wire _195;
    wire _3958;
    wire [5:0] _6777;
    wire [5:0] _6775;
    wire [5:0] _6778;
    wire _3751;
    wire _4527;
    wire _4524;
    wire _5694;
    wire _196;
    reg _4178;
    wire _4525;
    wire _3746;
    wire _3747;
    wire _2436;
    wire [2:0] _2430;
    wire _2425;
    wire g_tx_bit;
    wire _2426;
    wire _2427;
    wire _2428;
    wire [2:0] _2431;
    wire _2433;
    wire _2434;
    wire _2395;
    wire _2435;
    wire _2437;
    reg _2440;
    wire _2388;
    wire [5:0] _2375;
    wire _2380;
    wire _2381;
    wire [9:0] _2371;
    wire _2373;
    wire _2374;
    wire _2382;
    wire _6760;
    wire _6761;
    wire _6762;
    wire [1:0] _6765;
    wire _6753;
    wire _6754;
    wire _6755;
    wire _6756;
    wire [1:0] _6758;
    wire [2:0] _6739;
    wire [2:0] _6736;
    wire _6732;
    wire _6730;
    wire _6731;
    wire _6733;
    wire [2:0] _6737;
    wire _6728;
    wire [2:0] _6740;
    wire _6741;
    wire [2:0] _6722;
    wire _6718;
    wire _6716;
    wire _6717;
    wire _6719;
    wire [2:0] _6723;
    wire _6714;
    wire [2:0] _6725;
    wire _6726;
    wire _6742;
    wire _6743;
    wire _6744;
    wire _6710;
    wire _6708;
    wire _6711;
    wire [15:0] _6703;
    wire _6704;
    wire _6701;
    wire _6705;
    wire _6699;
    wire _6700;
    wire _6706;
    wire _6712;
    wire _6745;
    wire [1:0] _6747;
    wire [1:0] _6749;
    wire [1:0] _6695;
    wire _6689;
    wire [1:0] _6691;
    wire [1:0] _6693;
    wire [1:0] _6696;
    wire _5726;
    wire _5727;
    wire _197;
    reg _5697;
    wire _5739;
    wire _5737;
    wire _5738;
    reg _5740;
    wire _5741;
    wire _5742;
    wire _5734;
    wire _5731;
    wire _5728;
    wire _5729;
    wire _5732;
    wire _5733;
    wire _5735;
    wire _5743;
    wire _5745;
    wire _5747;
    wire _5749;
    wire _5751;
    wire _198;
    reg f_lane0_out;
    wire _4011;
    wire _4012;
    wire _2309;
    wire _2306;
    wire [13:0] _2297;
    wire [15:0] _2298;
    wire [14:0] _2294;
    wire [15:0] _2295;
    wire [15:0] _2299;
    wire [14:0] _2291;
    wire [15:0] _2292;
    wire _2289;
    wire [15:0] _2300;
    reg [15:0] _2303;
    wire _2304;
    wire _2288;
    wire _2305;
    wire _2280;
    wire [17:0] _2257;
    wire [18:0] _2251;
    reg [18:0] _2254;
    wire _2255;
    wire _2256;
    wire [18:0] _2258;
    wire [17:0] _2249;
    wire _2247;
    wire _2248;
    wire [18:0] _2250;
    wire _2259;
    wire [17:0] _2244;
    wire _2239;
    wire _2238;
    wire _2240;
    wire [16:0] _2234;
    wire _2227;
    wire [1:0] _2228;
    wire [3:0] _2229;
    wire [7:0] _2230;
    wire [15:0] _2231;
    wire [16:0] _2232;
    wire [16:0] _2225;
    wire [16:0] _2233;
    wire _2218;
    wire _6637;
    wire _6634;
    wire _6635;
    wire _6636;
    wire _2283;
    wire _2284;
    wire [15:0] _2224;
    wire [15:0] _6620;
    wire [15:0] _6621;
    wire [15:0] _6622;
    wire [15:0] _6624;
    wire [15:0] _6626;
    wire _5798;
    wire [16:0] _5790;
    reg [16:0] _5793;
    wire [16:0] _5784;
    wire [16:0] _5786;
    reg [16:0] _5789;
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
    wire [7:0] _199;
    reg [7:0] _5754;
    wire [8:0] _5802;
    wire [7:0] _5804;
    wire [7:0] _5805;
    wire [7:0] _5806;
    wire [7:0] _5808;
    wire [7:0] _200;
    reg [7:0] _5775;
    wire [8:0] _5801;
    wire [8:0] _5803;
    wire _5809;
    wire _5810;
    wire _5811;
    wire _5813;
    wire _201;
    reg g_extra_0;
    wire [16:0] _5794;
    wire [16:0] _5780;
    wire _5795;
    wire _5778;
    wire _5777;
    wire _5779;
    wire _5796;
    wire _5799;
    wire _5776;
    wire _5800;
    wire [15:0] _6628;
    wire _5771;
    wire _6617;
    wire _6610;
    wire _3944;
    wire _3937;
    wire [2:0] _2345;
    wire [2:0] _6587;
    wire [2:0] _6588;
    wire [2:0] _6583;
    wire _6579;
    wire _6577;
    wire _6578;
    wire _6580;
    wire [2:0] _6584;
    wire _6575;
    wire [2:0] _6589;
    wire [2:0] _6590;
    wire [2:0] _6569;
    wire [2:0] _6570;
    wire [2:0] _6565;
    wire _6561;
    wire _6559;
    wire _6560;
    wire _6562;
    wire [2:0] _6566;
    wire _6557;
    wire [2:0] _6571;
    wire [7:0] _5833;
    wire [7:0] _5834;
    wire [7:0] _202;
    reg [7:0] g_lim_0;
    wire [15:0] _2367;
    wire _5842;
    wire _5843;
    wire [4:0] _5838;
    wire _5840;
    wire _5835;
    wire _5837;
    wire _5841;
    wire _5844;
    wire [7:0] _5845;
    wire [7:0] _5846;
    wire [7:0] _203;
    reg [7:0] _2361;
    wire _5854;
    wire _5855;
    wire [4:0] _5850;
    wire _5852;
    wire _5847;
    wire _5849;
    wire _5853;
    wire _5856;
    wire [7:0] _5857;
    wire [7:0] _5858;
    wire [7:0] _204;
    reg [7:0] _2358;
    wire [15:0] _2362;
    wire [14:0] _5087;
    wire [15:0] _5088;
    wire [15:0] _5859;
    wire [15:0] _5860;
    wire [15:0] _5861;
    wire [15:0] _5863;
    wire [15:0] _205;
    reg [15:0] g_sr_0;
    wire [3:0] _5825;
    wire _5871;
    wire _5872;
    wire [4:0] _5867;
    wire _5869;
    wire _5864;
    wire _5866;
    wire _5870;
    wire _5873;
    wire [7:0] _5874;
    wire [7:0] _5875;
    wire [7:0] _206;
    reg [7:0] _5823;
    wire [3:0] _5824;
    wire _5826;
    wire [3:0] _5827;
    wire [7:0] _5829;
    wire [5:0] _2379;
    wire [7:0] _5819;
    wire [7:0] _5830;
    wire [15:0] _5831;
    wire _5832;
    wire _5901;
    wire [5:0] _5883;
    wire _5888;
    wire [9:0] _5879;
    wire _5881;
    wire _5877;
    wire _5876;
    wire _5878;
    wire _5882;
    wire _5889;
    wire _5891;
    wire _5892;
    wire _5893;
    wire _5894;
    wire _5895;
    wire _5897;
    wire _5899;
    wire _207;
    reg g_len_cap_0;
    wire _5902;
    wire _5904;
    wire _208;
    reg g_len_known_0;
    wire [15:0] _2368;
    wire [15:0] _6549;
    wire [15:0] _6550;
    wire [15:0] _6551;
    wire _6524;
    wire _5722;
    wire _5721;
    wire _5720;
    wire _5719;
    wire _5718;
    wire _5717;
    wire _5716;
    wire _5712;
    wire _5711;
    wire _5710;
    wire _5709;
    wire _5708;
    wire _5707;
    wire _5706;
    wire [7:0] _2969;
    wire [7:0] _2968;
    wire [7:0] _2967;
    wire [7:0] _2966;
    wire [7:0] _2965;
    wire [7:0] _2964;
    wire [7:0] _2963;
    wire [7:0] _2962;
    wire [7:0] _2961;
    wire [7:0] _2960;
    wire [7:0] _2959;
    wire [7:0] _2958;
    wire [7:0] _2957;
    wire [7:0] _2956;
    wire [7:0] _2955;
    wire [7:0] _2954;
    reg [11:0] _1653;
    wire [11:0] _2584;
    wire [11:0] _5905;
    wire [11:0] _5906;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2585;
    wire [11:0] _2581;
    wire [11:0] _5907;
    wire [11:0] _5908;
    wire [11:0] _210;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2582;
    wire _1742;
    wire [11:0] _5933;
    wire [11:0] _5934;
    wire [11:0] _5935;
    wire [11:0] _5936;
    wire [11:0] _5922;
    wire [11:0] _5923;
    wire [11:0] _5937;
    wire [11:0] _211;
    reg [11:0] _5918;
    wire [11:0] _5941;
    wire [11:0] _5942;
    wire [3:0] _5919;
    wire [11:0] _5920;
    wire [11:0] _5938;
    wire [11:0] _5939;
    wire [11:0] _5940;
    wire [11:0] _5943;
    wire [11:0] _212;
    reg [11:0] _1729;
    wire [12:0] _1730;
    wire _1736;
    wire _1737;
    wire _5947;
    wire _5948;
    wire _213;
    reg _2947;
    wire _5962;
    wire _5963;
    wire _5954;
    wire _5955;
    wire _5950;
    wire _5952;
    wire _5956;
    wire _214;
    reg _1726;
    wire _5957;
    wire _215;
    reg _5946;
    wire _5959;
    wire _2548;
    wire _2549;
    wire _2545;
    wire _2546;
    wire _2547;
    wire _2550;
    wire f_pkt_gh;
    wire _5960;
    wire _5964;
    wire _5966;
    wire _5968;
    wire _5970;
    wire _216;
    reg _2553;
    wire _5971;
    wire _217;
    wire _1738;
    wire _1739;
    wire _1740;
    wire _5975;
    wire _5976;
    wire _5973;
    wire _5977;
    wire _218;
    reg _5930;
    wire _5931;
    wire _5926;
    wire _5924;
    wire _5927;
    wire _5932;
    wire _5984;
    wire _5985;
    wire _1715;
    wire _1716;
    wire _5980;
    wire _5914;
    wire _5910;
    wire _5911;
    wire _5912;
    wire _5915;
    wire _5982;
    wire _5986;
    wire _219;
    reg _1723;
    wire _1741;
    wire _1743;
    wire [11:0] _5987;
    wire [11:0] _220;
    reg [11:0] _1652;
    wire _2540;
    wire _2541;
    wire _2128;
    wire _2129;
    wire [12:0] _2123;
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
    wire [7:0] _221;
    reg [7:0] _2120;
    wire _6007;
    wire _6008;
    wire [4:0] _6003;
    wire _6005;
    wire _6000;
    wire _6002;
    wire _6006;
    wire _6009;
    wire [7:0] _6010;
    wire [7:0] _6011;
    wire [7:0] _222;
    reg [7:0] _2116;
    wire [3:0] _2117;
    wire [11:0] _2121;
    wire [12:0] _2122;
    wire [12:0] f_pkt_addr1;
    wire _2125;
    wire _2126;
    wire _6019;
    wire _6020;
    wire [4:0] _6015;
    wire _6017;
    wire _6012;
    wire _6014;
    wire _6018;
    wire _6021;
    wire [7:0] _6022;
    wire [7:0] _6023;
    wire [7:0] _223;
    reg [7:0] _2111;
    wire [3:0] _2108;
    wire [11:0] _2112;
    wire [11:0] _6037;
    wire [11:0] _6034;
    wire _6032;
    wire [11:0] _6035;
    wire _2101;
    wire f_pkt_wr1;
    wire _6025;
    wire _6027;
    wire _6029;
    wire _224;
    reg f_pkt_wv1;
    wire _2062;
    wire _2103;
    wire _2057;
    wire f_pkt_push1;
    wire _2104;
    wire f_pkt_acc1;
    wire [11:0] _6038;
    wire [11:0] _6040;
    wire [11:0] _225;
    reg [11:0] _2107;
    wire _2113;
    wire _2127;
    wire _2130;
    wire _6047;
    wire _6049;
    wire _6051;
    wire _226;
    reg _2536;
    wire _2537;
    wire _2532;
    wire _6053;
    wire _6055;
    wire _227;
    reg _2525;
    wire _2521;
    wire _2522;
    wire _2526;
    wire _2528;
    wire _2533;
    wire _2538;
    wire f_pkt_tx_req1;
    wire _2542;
    wire _6107;
    wire _2476;
    wire _2477;
    wire [12:0] _2471;
    wire _6063;
    wire _6064;
    wire [4:0] _6059;
    wire _6061;
    wire _6056;
    wire _6058;
    wire _6062;
    wire _6065;
    wire [7:0] _6066;
    wire [7:0] _6067;
    wire [7:0] _228;
    reg [7:0] _2468;
    wire _6075;
    wire _6076;
    wire [4:0] _6071;
    wire _6073;
    wire _6068;
    wire _6070;
    wire _6074;
    wire _6077;
    wire [7:0] _6078;
    wire [7:0] _6079;
    wire [7:0] _229;
    reg [7:0] _2464;
    wire [3:0] _2465;
    wire [11:0] _2469;
    wire [12:0] _2470;
    wire [12:0] f_pkt_addr0;
    wire _2473;
    wire _2474;
    wire _6087;
    wire _6088;
    wire [4:0] _6083;
    wire _6085;
    wire _6080;
    wire _6082;
    wire _6086;
    wire _6089;
    wire [7:0] _6090;
    wire [7:0] _6091;
    wire [7:0] _230;
    reg [7:0] _2459;
    wire [3:0] _2456;
    wire [11:0] _2460;
    wire [11:0] _6097;
    wire [11:0] _6094;
    wire _6092;
    wire [11:0] _6095;
    wire [11:0] _6098;
    wire [11:0] _6100;
    wire [11:0] _231;
    reg [11:0] _2455;
    wire _2461;
    wire _2475;
    wire _2478;
    wire [1:0] _6103;
    wire [1:0] _6105;
    wire [1:0] _232;
    reg [1:0] _1643;
    wire _2449;
    wire f_pkt_wr0;
    wire _2447;
    wire _2451;
    wire _2442;
    wire f_pkt_push0;
    wire _2452;
    wire f_pkt_acc0;
    wire _6109;
    wire _6111;
    wire _233;
    reg f_pkt_wv0;
    wire _2514;
    wire _2515;
    wire _2518;
    wire _2519;
    wire _2520;
    wire f_pkt_g1;
    wire [11:0] _2583;
    wire [11:0] _2586;
    wire _2098;
    wire f_rmw_go;
    wire [11:0] _2587;
    wire [3:0] _6112;
    wire [3:0] _234;
    reg [3:0] _2953;
    reg [7:0] _2970;
    wire _6113;
    wire _6115;
    wire _6117;
    wire _235;
    reg _2510;
    wire [7:0] _6121;
    wire [7:0] _236;
    reg [7:0] _6120;
    wire [7:0] _237;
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
    wire _4539;
    wire _4540;
    reg [8:0] _4541;
    wire [4:0] _6123;
    wire [4:0] _6124;
    wire [4:0] _238;
    reg [4:0] _4531;
    wire _4533;
    wire _4534;
    wire [7:0] _6132;
    wire [7:0] _6130;
    wire [7:0] _6133;
    wire [7:0] _239;
    reg [7:0] _6129;
    wire [7:0] _6256;
    wire [7:0] _6141;
    wire [7:0] _6139;
    wire [7:0] _6142;
    wire [7:0] _6143;
    wire [7:0] _240;
    reg [7:0] _6138;
    wire _4501;
    wire [7:0] _4503;
    wire _4499;
    wire [7:0] _4500;
    wire [7:0] _4504;
    wire [1:0] _4494;
    wire [7:0] _4496;
    wire [1:0] _4492;
    wire [7:0] _4493;
    wire [7:0] _4497;
    wire [2:0] _4487;
    wire [7:0] _4489;
    wire [2:0] _4485;
    wire [7:0] _4486;
    wire [7:0] _4490;
    wire [3:0] _4480;
    wire [7:0] _4482;
    wire [3:0] _4478;
    wire [7:0] _4479;
    wire [7:0] _4483;
    wire [4:0] _4473;
    wire [7:0] _4475;
    wire [4:0] _4471;
    wire [7:0] _4472;
    wire [7:0] _4476;
    wire [5:0] _4466;
    wire [7:0] _4468;
    wire [5:0] _4464;
    wire [7:0] _4465;
    wire [7:0] _4469;
    wire [6:0] _4459;
    wire [7:0] _4461;
    wire [6:0] _4457;
    wire [7:0] _4458;
    wire [7:0] _4462;
    wire _6147;
    wire _6149;
    wire _6145;
    wire _6151;
    wire _6152;
    wire _241;
    reg f_rx_msb;
    wire [7:0] _4455;
    wire [2:0] _4450;
    wire [2:0] _4451;
    reg [7:0] _4505;
    wire [3:0] _6199;
    wire [3:0] _6198;
    wire [7:0] _6200;
    wire [1:0] _6196;
    wire [5:0] _6195;
    wire [7:0] _6197;
    wire _6193;
    wire [6:0] _6192;
    wire [7:0] _6194;
    reg [7:0] _6201;
    wire [3:0] _6189;
    wire [3:0] _6188;
    wire [7:0] _6190;
    wire [5:0] _6186;
    wire [1:0] _6185;
    wire [7:0] _6187;
    wire [6:0] _6183;
    reg [7:0] _6180;
    wire [3:0] _6173;
    wire [7:0] _6174;
    wire [5:0] _6169;
    wire [7:0] _6170;
    wire [6:0] _6165;
    wire [7:0] _6166;
    wire _6163;
    wire [7:0] _6167;
    wire _6162;
    wire [7:0] _6171;
    wire _6161;
    wire [7:0] _6175;
    wire [7:0] _6181;
    wire _6182;
    wire [7:0] _6184;
    reg [7:0] _6191;
    reg [7:0] _6202;
    wire [7:0] _6203;
    wire [7:0] _242;
    reg [7:0] f_rx_sr;
    wire [7:0] _4506;
    reg [7:0] f_eng_d;
    wire _6140;
    wire _6246;
    wire _6134;
    wire _6135;
    wire _6244;
    wire [3:0] _6233;
    wire [1:0] _6159;
    wire [4:0] _6216;
    wire [3:0] _6212;
    wire _6214;
    wire _6209;
    wire _6210;
    wire _6207;
    wire _6205;
    wire _6206;
    wire _6208;
    wire _6211;
    wire _6215;
    wire [4:0] _6217;
    wire [4:0] _243;
    reg [4:0] _6155;
    wire [2:0] _6156;
    wire _6157;
    wire [1:0] _6160;
    reg [4:0] _6230;
    wire [4:0] _6225;
    wire [4:0] _6231;
    wire _6232;
    wire [3:0] _6235;
    wire _6221;
    wire [3:0] _6223;
    wire _6219;
    wire [3:0] _6236;
    wire _6218;
    wire [3:0] _6237;
    wire [3:0] _6238;
    wire [3:0] _244;
    reg [3:0] f_rx_n;
    wire _3840;
    wire _3841;
    wire [2:0] _2698;
    wire [2:0] _2697;
    wire [2:0] _2696;
    wire [2:0] _2695;
    reg [2:0] f_w_rx_pin;
    wire _3833;
    wire _3832;
    wire f_partial;
    wire _3835;
    wire _3842;
    wire [1:0] _2690;
    wire [1:0] _2689;
    wire [1:0] _2688;
    wire [1:0] _2687;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3830;
    wire _3831;
    wire _3843;
    reg f_eng_push;
    wire _3852;
    wire _3849;
    wire _3850;
    wire _3848;
    wire _3851;
    wire _3853;
    wire _6247;
    wire _5243;
    reg _6241;
    wire _245;
    wire _6242;
    wire _246;
    wire _6249;
    wire _247;
    reg f_eng_wait;
    wire [7:0] _6255;
    wire _6131;
    wire _6253;
    wire _3785;
    wire _3786;
    wire _2051;
    wire [2:0] _2045;
    wire _2040;
    wire g_tx_bit_0;
    wire _2041;
    wire _2042;
    wire _2043;
    wire [2:0] _2046;
    wire _2048;
    wire _2049;
    wire _2010;
    wire _2050;
    wire _2052;
    reg _2055;
    wire _2003;
    wire g_rx_push;
    reg g_push_r;
    wire _2056;
    wire _3787;
    wire _6125;
    wire _6126;
    wire _6251;
    wire _6254;
    wire _248;
    reg _3784;
    wire _3790;
    wire _3789;
    wire _3791;
    wire [7:0] _6257;
    wire [7:0] _6258;
    wire [7:0] _249;
    wire [7:0] _250;
    wire [8:0] _4520;
    wire [7:0] _6259;
    wire [7:0] _251;
    reg [7:0] _4518;
    wire _6260;
    wire _5690;
    wire _5691;
    wire _6261;
    wire _252;
    reg _4515;
    wire [8:0] _4519;
    wire [8:0] _4521;
    reg [8:0] _4535;
    wire [4:0] _6267;
    wire _6264;
    wire _3962;
    wire _3963;
    wire _3964;
    wire _3965;
    wire _3946;
    wire _3947;
    wire _3948;
    wire _3949;
    wire _3966;
    wire _3931;
    wire [1:0] _3925;
    wire [1:0] _3924;
    wire [1:0] _3926;
    wire [1:0] _3922;
    wire [1:0] _3921;
    wire [1:0] _3920;
    wire [1:0] _3919;
    reg [1:0] _3923;
    wire [1:0] f_a_tx_op;
    wire _3929;
    wire _3932;
    wire _6262;
    wire _6263;
    wire _253;
    wire _6265;
    wire [4:0] _6268;
    wire [4:0] _254;
    reg [4:0] _4512;
    reg [8:0] _4722;
    wire [7:0] _4723;
    wire _5699;
    wire _5700;
    wire [7:0] _5701;
    wire _255;
    wire _3942;
    wire _3940;
    wire _3941;
    wire _3943;
    wire [7:0] _5703;
    wire [6:0] _6275;
    wire [7:0] _6276;
    wire [6:0] _6273;
    wire [7:0] _6274;
    wire [7:0] _6277;
    wire [7:0] _6278;
    wire [7:0] _6279;
    wire [7:0] _6280;
    wire [7:0] _6281;
    wire [7:0] _6269;
    wire [7:0] _6270;
    wire [7:0] _6271;
    wire [7:0] _6272;
    wire [7:0] _6282;
    wire [7:0] _256;
    reg [7:0] g_byte;
    wire [7:0] _5704;
    wire _5705;
    wire [7:0] _5713;
    wire _5698;
    wire [7:0] _5714;
    wire _5715;
    wire [2:0] _6290;
    wire [2:0] _6291;
    wire [2:0] _6292;
    wire [2:0] _6293;
    wire [2:0] _6294;
    wire [2:0] _6284;
    wire [2:0] _6285;
    wire [2:0] _6286;
    wire [2:0] _6287;
    wire [2:0] _6288;
    wire [2:0] _6295;
    wire [2:0] _6297;
    wire [2:0] _257;
    reg [2:0] g_bitpos;
    reg _5723;
    wire _5176;
    wire _6308;
    wire _6309;
    wire [4:0] _6304;
    wire _6306;
    wire _6301;
    wire _6303;
    wire _6307;
    wire _6310;
    wire [7:0] _6311;
    wire [7:0] _6312;
    wire [7:0] _258;
    reg [7:0] _6300;
    wire _6323;
    wire _6324;
    wire [4:0] _6319;
    wire _6321;
    wire _6316;
    wire _6318;
    wire _6322;
    wire _6325;
    wire [7:0] _6326;
    wire [7:0] _6327;
    wire [7:0] _259;
    reg [7:0] _6315;
    wire _6338;
    wire _6339;
    wire [4:0] _6334;
    wire _6336;
    wire _6331;
    wire _6333;
    wire _6337;
    wire _6340;
    wire [7:0] _6341;
    wire [7:0] _6342;
    wire [7:0] _260;
    reg [7:0] _6330;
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
    wire [7:0] _261;
    reg [7:0] _6345;
    wire [31:0] _6518;
    wire [30:0] _6511;
    wire [31:0] _6513;
    wire _6504;
    wire _6505;
    wire [31:0] _6507;
    wire [30:0] _6501;
    wire [31:0] _6503;
    wire [31:0] _6508;
    wire _6365;
    wire _6366;
    wire [4:0] _6361;
    wire _6363;
    wire _6358;
    wire _6360;
    wire _6364;
    wire _6367;
    wire [7:0] _6368;
    wire [7:0] _6369;
    wire [7:0] _262;
    reg [7:0] _5886;
    wire [5:0] _5887;
    wire [5:0] _6497;
    wire _6498;
    wire _6499;
    wire [9:0] _6492;
    wire _6494;
    wire _6495;
    wire _6377;
    wire _6378;
    wire [4:0] _6373;
    wire _6375;
    wire _6370;
    wire _6372;
    wire _6376;
    wire _6379;
    wire [7:0] _6380;
    wire [7:0] _6381;
    wire [7:0] _263;
    reg [7:0] _2378;
    wire _5082;
    wire _6491;
    wire _6496;
    wire _6500;
    wire [31:0] _6509;
    wire [31:0] _6510;
    wire _6392;
    wire _6393;
    wire [4:0] _6388;
    wire _6390;
    wire _6385;
    wire _6387;
    wire _6391;
    wire _6394;
    wire [7:0] _6395;
    wire [7:0] _6396;
    wire [7:0] _264;
    reg [7:0] _6384;
    wire [5:0] _6411;
    wire [5:0] _6406;
    wire [5:0] _6407;
    wire [5:0] _6408;
    wire [5:0] _6409;
    wire [5:0] _6400;
    wire [5:0] _6401;
    wire [5:0] _6402;
    wire [5:0] _6403;
    wire [5:0] _6404;
    wire [5:0] _6410;
    wire [5:0] _6412;
    wire [5:0] _6414;
    wire [5:0] _265;
    reg [5:0] g_left;
    wire _2421;
    wire _2422;
    wire _5169;
    wire _5168;
    wire _5170;
    wire _5171;
    wire [31:0] _6514;
    wire _2348;
    wire [31:0] _6515;
    wire [31:0] _6516;
    wire _6425;
    wire _6426;
    wire [4:0] _6421;
    wire _6423;
    wire _6418;
    wire _6420;
    wire _6424;
    wire _6427;
    wire [7:0] _6428;
    wire [7:0] _6429;
    wire [7:0] _266;
    reg [7:0] _6417;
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
    wire [7:0] _267;
    reg [7:0] _6432;
    wire _6455;
    wire _6456;
    wire [4:0] _6451;
    wire _6453;
    wire _6448;
    wire _6450;
    wire _6454;
    wire _6457;
    wire [7:0] _6458;
    wire [7:0] _6459;
    wire [7:0] _268;
    reg [7:0] _6447;
    wire _6470;
    wire _6471;
    wire [4:0] _6466;
    wire _6468;
    wire _6463;
    wire _6465;
    wire _6469;
    wire _6472;
    wire [7:0] _6473;
    wire [7:0] _6474;
    wire [7:0] _269;
    reg [7:0] _6462;
    wire [31:0] _6484;
    wire _6481;
    wire _6482;
    wire [31:0] _6485;
    wire [30:0] _6478;
    wire [31:0] _6480;
    wire [31:0] _6486;
    wire [30:0] _6475;
    wire [31:0] _6477;
    wire [31:0] _6487;
    wire [31:0] _6488;
    wire [31:0] _6489;
    wire [31:0] _6490;
    wire [31:0] _6517;
    wire [31:0] _6519;
    wire [31:0] _6521;
    wire [31:0] _270;
    reg [31:0] g_crc;
    wire _5175;
    wire _5177;
    wire _5724;
    wire _5725;
    wire _6522;
    wire _6523;
    wire _6525;
    wire _6527;
    wire _271;
    reg g_last;
    wire _4043;
    wire _4040;
    wire _4044;
    wire _6529;
    wire _6530;
    wire _6531;
    wire _6533;
    wire _272;
    reg g_prev;
    wire _4037;
    wire _6534;
    wire _6535;
    wire _273;
    reg _4033;
    wire _4029;
    wire _6537;
    wire _6539;
    wire _6541;
    wire _274;
    reg _4027;
    wire _4023;
    wire _4024;
    wire _4028;
    wire _4030;
    wire _4034;
    wire _4022;
    wire _4038;
    wire _4045;
    wire _4046;
    wire _4047;
    wire [15:0] _6552;
    wire [15:0] _6543;
    wire [15:0] _6544;
    wire [15:0] _6545;
    wire [15:0] _6546;
    wire [15:0] _6547;
    wire [15:0] _6553;
    wire [15:0] _6555;
    wire [15:0] _275;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2416;
    wire _2423;
    wire [2:0] _6572;
    wire [2:0] _6573;
    wire [2:0] _6591;
    wire [2:0] _6593;
    wire [2:0] _276;
    reg [2:0] g_run;
    wire _2346;
    wire _6601;
    wire _6602;
    wire [4:0] _6597;
    wire _6599;
    wire _6594;
    wire _6596;
    wire _6600;
    wire _6603;
    wire [7:0] _6604;
    wire [7:0] _6605;
    wire [7:0] _277;
    reg [7:0] _2337;
    wire [1:0] _2338;
    wire _2340;
    wire _2341;
    wire _2347;
    wire _3934;
    wire _3935;
    wire _3938;
    wire _2330;
    wire _2331;
    reg _2327;
    wire _2328;
    wire _2320;
    wire _2319;
    wire _2318;
    wire _2317;
    wire _2316;
    wire _2315;
    wire _2314;
    wire _2313;
    wire [2:0] _2312;
    reg _2321;
    reg _2324;
    wire _2329;
    wire _2311;
    wire _2332;
    wire _2411;
    wire _2286;
    wire _2287;
    wire _2408;
    wire _2407;
    wire _2409;
    wire _2412;
    wire _2413;
    wire _2414;
    wire _2405;
    wire _2404;
    wire _2406;
    wire _2415;
    wire _3939;
    wire _3945;
    wire _6606;
    wire _6607;
    wire _6608;
    wire _6612;
    wire _5470;
    wire _6614;
    wire _5466;
    wire _5464;
    wire _5467;
    wire _5468;
    wire _6616;
    wire _278;
    reg _2505;
    wire _6618;
    wire _279;
    wire _2400;
    wire _2401;
    wire _2402;
    wire _2403;
    wire _5768;
    wire _5767;
    wire _5769;
    wire _5770;
    wire _5772;
    wire [15:0] _6629;
    wire [15:0] _6631;
    wire [15:0] _280;
    reg [15:0] g_ph;
    wire _2282;
    wire _2212;
    wire _2211;
    wire _2210;
    wire _2209;
    wire _2208;
    wire _2207;
    wire _2206;
    wire _2205;
    reg _2213;
    reg _2216;
    wire _2217;
    wire _2236;
    wire _2237;
    wire _2285;
    wire [17:0] _2276;
    wire _2274;
    wire _2275;
    wire [18:0] _2277;
    wire [17:0] _2272;
    wire [14:0] _2263;
    wire [15:0] _2264;
    reg [15:0] _2267;
    wire [18:0] _2269;
    wire _2270;
    wire _2271;
    wire [18:0] _2273;
    wire _2278;
    wire _6632;
    wire _6633;
    wire _6638;
    wire _6640;
    wire _281;
    reg g_hoff;
    wire _2219;
    wire [16:0] _2235;
    wire [18:0] _2241;
    wire _2242;
    wire _2243;
    wire [18:0] _2245;
    wire [17:0] _2200;
    wire [18:0] _2193;
    wire _6648;
    wire _6649;
    wire [4:0] _6644;
    wire _6646;
    wire _6641;
    wire _6643;
    wire _6647;
    wire _6650;
    wire [7:0] _6651;
    wire [7:0] _6652;
    wire [7:0] _282;
    reg [7:0] _2187;
    wire _6660;
    wire _6661;
    wire [4:0] _6656;
    wire _6658;
    wire _6653;
    wire _6655;
    wire _6659;
    wire _6662;
    wire [7:0] _6663;
    wire [7:0] _6664;
    wire [7:0] _283;
    reg [7:0] _2184;
    wire [15:0] _2188;
    wire [14:0] _2189;
    wire [18:0] _2191;
    wire [18:0] _2194;
    reg [18:0] _2197;
    wire _2198;
    wire _2199;
    wire [18:0] _2201;
    wire _2246;
    wire _2260;
    wire _803;
    wire _2179;
    wire _2178;
    wire _2180;
    wire _2261;
    wire _2279;
    wire _2281;
    wire _2307;
    wire _2174;
    wire _2175;
    wire _2171;
    wire _2176;
    wire _2168;
    reg _2165;
    wire _2158;
    wire _2157;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire _2151;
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
    wire [7:0] _284;
    reg [7:0] _2149;
    wire [2:0] _2150;
    reg _2159;
    reg _2162;
    wire _2166;
    wire _2167;
    wire _2169;
    wire _2177;
    wire _2310;
    wire _2333;
    wire [1:0] _2172;
    wire _4007;
    wire _4008;
    wire _2146;
    wire _4004;
    wire _4002;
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
    wire [7:0] _285;
    reg [7:0] _2143;
    wire _2144;
    wire _4000;
    wire _4001;
    wire _4003;
    wire _4005;
    wire _4009;
    wire _4010;
    wire _4013;
    wire [1:0] _6698;
    wire [1:0] _6750;
    wire _2394;
    wire [1:0] _6752;
    wire _6398;
    wire [1:0] _6759;
    wire _3999;
    wire [1:0] _6766;
    wire _3755;
    wire _3756;
    wire [1:0] _6768;
    wire [1:0] _286;
    reg [1:0] g_mode;
    wire _2140;
    wire _2145;
    wire _2334;
    wire _2349;
    wire _2370;
    wire _2383;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2441;
    wire _3748;
    wire _5272;
    wire _6770;
    wire [7:0] _6771;
    wire [7:0] _6772;
    wire [7:0] _287;
    reg [7:0] _1484;
    wire _3749;
    wire _5273;
    wire _288;
    wire _4526;
    wire _4528;
    wire _6773;
    wire [5:0] _6779;
    reg [5:0] _6782;
    wire [5:0] _289;
    wire f_tx_empty;
    wire _3956;
    wire _3957;
    wire _3959;
    wire [7:0] _5483;
    wire [6:0] _6789;
    wire [7:0] _6790;
    wire [6:0] _6787;
    wire [7:0] _6788;
    wire [7:0] _6791;
    wire [7:0] _6792;
    wire [7:0] _6793;
    wire [7:0] _6794;
    wire [7:0] _6795;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _6785;
    wire [7:0] _6786;
    wire [7:0] _6796;
    wire [7:0] _290;
    reg [7:0] g_byte_0;
    wire [7:0] _5484;
    wire _5485;
    wire [7:0] _5493;
    wire _5478;
    wire [7:0] _5494;
    wire _5495;
    wire [2:0] _6804;
    wire [5:0] _1994;
    wire [5:0] _1990;
    wire _1995;
    wire _1996;
    wire [9:0] _1986;
    wire _1988;
    wire _1989;
    wire _1997;
    wire _1998;
    wire [2:0] _6805;
    wire [2:0] _6806;
    wire [2:0] _6807;
    wire [2:0] _6808;
    wire [2:0] _6798;
    wire [2:0] _6799;
    wire [2:0] _6800;
    wire [2:0] _6801;
    wire [2:0] _6802;
    wire [2:0] _6809;
    wire [2:0] _6811;
    wire [2:0] _291;
    reg [2:0] g_bitpos_0;
    reg _5503;
    wire _5036;
    wire _6822;
    wire _6823;
    wire [4:0] _6818;
    wire _6820;
    wire _6815;
    wire _6817;
    wire _6821;
    wire _6824;
    wire [7:0] _6825;
    wire [7:0] _6826;
    wire [7:0] _292;
    reg [7:0] _6814;
    wire _6837;
    wire _6838;
    wire [4:0] _6833;
    wire _6835;
    wire _6830;
    wire _6832;
    wire _6836;
    wire _6839;
    wire [7:0] _6840;
    wire [7:0] _6841;
    wire [7:0] _293;
    reg [7:0] _6829;
    wire _6852;
    wire _6853;
    wire [4:0] _6848;
    wire _6850;
    wire _6845;
    wire _6847;
    wire _6851;
    wire _6854;
    wire [7:0] _6855;
    wire [7:0] _6856;
    wire [7:0] _294;
    reg [7:0] _6844;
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
    wire [7:0] _295;
    reg [7:0] _6859;
    wire [31:0] _7032;
    wire [30:0] _7025;
    wire [31:0] _7027;
    wire _7018;
    wire _7019;
    wire [31:0] _7021;
    wire [30:0] _7015;
    wire [31:0] _7017;
    wire [31:0] _7022;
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
    wire [7:0] _296;
    reg [7:0] _5666;
    wire [5:0] _5667;
    wire [5:0] _7011;
    wire _7012;
    wire _7013;
    wire [9:0] _7006;
    wire _7008;
    wire _7009;
    wire _6891;
    wire _6892;
    wire [4:0] _6887;
    wire _6889;
    wire _6884;
    wire _6886;
    wire _6890;
    wire _6893;
    wire [7:0] _6894;
    wire [7:0] _6895;
    wire [7:0] _297;
    reg [7:0] _1993;
    wire _4936;
    wire _7005;
    wire _7010;
    wire _7014;
    wire [31:0] _7023;
    wire _1964;
    wire _1985;
    wire [31:0] _7024;
    wire _6906;
    wire _6907;
    wire [4:0] _6902;
    wire _6904;
    wire _6899;
    wire _6901;
    wire _6905;
    wire _6908;
    wire [7:0] _6909;
    wire [7:0] _6910;
    wire [7:0] _298;
    reg [7:0] _6898;
    wire [5:0] _6925;
    wire [5:0] _6920;
    wire [5:0] _6921;
    wire [5:0] _6922;
    wire [5:0] _6923;
    wire [5:0] _6914;
    wire [5:0] _6915;
    wire [5:0] _6916;
    wire [5:0] _6917;
    wire [5:0] _6918;
    wire [5:0] _6924;
    wire [5:0] _6926;
    wire [5:0] _6928;
    wire [5:0] _299;
    reg [5:0] g_left_0;
    wire _2036;
    wire _2037;
    wire _5029;
    wire _5028;
    wire _5030;
    wire _5031;
    wire [31:0] _7028;
    wire _1963;
    wire [31:0] _7029;
    wire [31:0] _7030;
    wire _6939;
    wire _6940;
    wire [4:0] _6935;
    wire _6937;
    wire _6932;
    wire _6934;
    wire _6938;
    wire _6941;
    wire [7:0] _6942;
    wire [7:0] _6943;
    wire [7:0] _300;
    reg [7:0] _6931;
    wire _6954;
    wire _6955;
    wire [4:0] _6950;
    wire _6952;
    wire _6947;
    wire _6949;
    wire _6953;
    wire _6956;
    wire [7:0] _6957;
    wire [7:0] _6958;
    wire [7:0] _301;
    reg [7:0] _6946;
    wire _6969;
    wire _6970;
    wire [4:0] _6965;
    wire _6967;
    wire _6962;
    wire _6964;
    wire _6968;
    wire _6971;
    wire [7:0] _6972;
    wire [7:0] _6973;
    wire [7:0] _302;
    reg [7:0] _6961;
    wire _6984;
    wire _6985;
    wire [4:0] _6980;
    wire _6982;
    wire _6977;
    wire _6979;
    wire _6983;
    wire _6986;
    wire [7:0] _6987;
    wire [7:0] _6988;
    wire [7:0] _303;
    reg [7:0] _6976;
    wire [31:0] _6998;
    wire _6995;
    wire _6996;
    wire [31:0] _6999;
    wire [30:0] _6992;
    wire [31:0] _6994;
    wire [31:0] _7000;
    wire [30:0] _6989;
    wire [31:0] _6991;
    wire [31:0] _7001;
    wire [31:0] _7002;
    wire [31:0] _7003;
    wire [31:0] _7004;
    wire [31:0] _7031;
    wire [31:0] _7033;
    wire [31:0] _7035;
    wire [31:0] _304;
    reg [31:0] g_crc_0;
    wire _5035;
    wire _5037;
    wire _5504;
    wire _5505;
    wire _7036;
    wire _7037;
    wire _7039;
    wire _7041;
    wire _305;
    reg g_last_0;
    wire _4100;
    wire _4097;
    wire _4101;
    wire _7043;
    wire _7044;
    wire _7045;
    wire _7047;
    wire _306;
    reg g_prev_0;
    wire _4094;
    wire _7048;
    wire _7049;
    wire _307;
    reg _4090;
    wire _4086;
    wire _7051;
    wire _7053;
    wire _7055;
    wire _308;
    reg _4084;
    wire _4080;
    wire _4081;
    wire _4085;
    wire _4087;
    wire _4091;
    wire _4079;
    wire _4095;
    wire _4102;
    wire _4103;
    wire _4104;
    wire [15:0] _7066;
    wire [15:0] _7057;
    wire [15:0] _7058;
    wire [15:0] _7059;
    wire [15:0] _7060;
    wire [15:0] _7061;
    wire [15:0] _7067;
    wire [15:0] _7069;
    wire [15:0] _309;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2031;
    wire _2038;
    wire [2:0] _7086;
    wire [2:0] _7087;
    wire [2:0] _7105;
    wire [2:0] _7107;
    wire [2:0] _310;
    reg [2:0] g_run_0;
    wire _1961;
    wire _7115;
    wire _7116;
    wire [4:0] _7111;
    wire _7113;
    wire _7108;
    wire _7110;
    wire _7114;
    wire _7117;
    wire [7:0] _7118;
    wire [7:0] _7119;
    wire [7:0] _311;
    reg [7:0] _1952;
    wire [1:0] _1953;
    wire _1955;
    wire _1956;
    wire _1962;
    wire _3950;
    wire _3951;
    wire _3954;
    wire _1945;
    wire _1946;
    reg _1942;
    wire _1943;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _1931;
    wire _1930;
    wire _1929;
    wire _1928;
    wire [2:0] _1927;
    reg _1936;
    reg _1939;
    wire _1944;
    wire _1926;
    wire _1947;
    wire _2026;
    wire _1901;
    wire _1902;
    wire _2023;
    wire _2022;
    wire _2024;
    wire _2027;
    wire _2028;
    wire _2029;
    wire _2020;
    wire _2019;
    wire _2021;
    wire _2030;
    wire _3955;
    wire _3961;
    wire _7120;
    wire _7121;
    wire _7122;
    wire _7126;
    wire _6031;
    wire _7128;
    wire _6044;
    wire _6042;
    wire _6045;
    wire _6046;
    wire _7130;
    wire _312;
    reg _2531;
    wire _7132;
    wire _313;
    wire _2015;
    wire _7140;
    wire _7141;
    wire [4:0] _7136;
    wire _7138;
    wire _7133;
    wire _7135;
    wire _7139;
    wire _7142;
    wire [7:0] _7143;
    wire [7:0] _7144;
    wire [7:0] _314;
    reg [7:0] _2013;
    wire _2014;
    wire _2016;
    wire _2017;
    wire _2018;
    wire _5548;
    wire _5547;
    wire _5549;
    wire _5550;
    wire _5552;
    wire [15:0] _7155;
    wire [15:0] _7157;
    wire [15:0] _315;
    reg [15:0] g_ph_0;
    wire _1897;
    wire _1827;
    wire _1826;
    wire _1825;
    wire _1824;
    wire _1823;
    wire _1822;
    wire _1821;
    wire [7:0] _317;
    reg [7:0] _1819;
    wire _1820;
    reg _1828;
    reg _1831;
    wire _1832;
    wire _1851;
    wire _1852;
    wire _1900;
    wire [17:0] _1891;
    wire _1889;
    wire _1890;
    wire [18:0] _1892;
    wire [17:0] _1887;
    wire [14:0] _1878;
    wire [15:0] _1879;
    reg [15:0] _1882;
    wire [18:0] _1884;
    wire _1885;
    wire _1886;
    wire [18:0] _1888;
    wire _1893;
    wire _7158;
    wire _7159;
    wire _7164;
    wire _7166;
    wire _318;
    reg g_hoff_0;
    wire _1834;
    wire [16:0] _1850;
    wire [18:0] _1856;
    wire _1857;
    wire _1858;
    wire [18:0] _1860;
    wire [17:0] _1812;
    wire [18:0] _1805;
    wire _7174;
    wire _7175;
    wire [4:0] _7170;
    wire _7172;
    wire _7167;
    wire _7169;
    wire _7173;
    wire _7176;
    wire [7:0] _7177;
    wire [7:0] _7178;
    wire [7:0] _319;
    reg [7:0] _1799;
    wire _7186;
    wire _7187;
    wire [4:0] _7182;
    wire _7184;
    wire _7179;
    wire _7181;
    wire _7185;
    wire _7188;
    wire [7:0] _7189;
    wire [7:0] _7190;
    wire [7:0] _320;
    reg [7:0] _1796;
    wire [15:0] _1800;
    wire [14:0] _1801;
    wire [18:0] _1803;
    wire [18:0] _1806;
    reg [18:0] _1809;
    wire _1810;
    wire _1811;
    wire [18:0] _1813;
    wire _1861;
    wire _1875;
    wire _817;
    wire _1791;
    wire _1790;
    wire _1792;
    wire _1876;
    wire _1894;
    wire _1896;
    wire _1922;
    wire [1:0] _1784;
    wire _1786;
    wire _1787;
    wire _1788;
    wire _1780;
    reg _1777;
    wire _1770;
    wire _1769;
    wire _1768;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _7198;
    wire _7199;
    wire [4:0] _7194;
    wire _7196;
    wire _7191;
    wire _7193;
    wire _7197;
    wire _7200;
    wire [7:0] _7201;
    wire [7:0] _7202;
    wire [7:0] _321;
    reg [7:0] _1761;
    wire [2:0] _1762;
    reg _1771;
    reg _1774;
    wire _1778;
    wire _1779;
    wire _1781;
    wire _1789;
    wire _1925;
    wire _1758;
    wire _1948;
    wire _7210;
    wire _7211;
    wire [4:0] _7206;
    wire _7208;
    wire _7203;
    wire _7205;
    wire _7209;
    wire _7212;
    wire [7:0] _7213;
    wire [7:0] _7214;
    wire [7:0] _322;
    reg [7:0] _1755;
    wire _1756;
    wire _1752;
    wire _1757;
    wire _1949;
    wire [1:0] _7280;
    wire _2009;
    wire [1:0] _7282;
    wire _6912;
    wire [1:0] _7289;
    wire _4056;
    wire [1:0] _7296;
    wire [2:0] _2682;
    wire [2:0] _2681;
    wire [2:0] _2680;
    wire [2:0] _2679;
    reg [2:0] f_w_tx_pin;
    wire _2675;
    wire _2674;
    wire _2673;
    wire _2672;
    reg _2676;
    wire _7215;
    wire _7216;
    wire [2:0] _7218;
    wire [2:0] _323;
    wire _3797;
    wire _3798;
    wire [1:0] _7298;
    wire [1:0] _324;
    reg [1:0] g_mode_0;
    wire _1783;
    wire _2527;
    wire [1:0] _7299;
    wire [1:0] _325;
    wire _7307;
    wire _7308;
    wire [4:0] _7303;
    wire _7305;
    wire _7300;
    wire _7302;
    wire _7306;
    wire _7309;
    wire [7:0] _7310;
    wire _4213;
    wire _4214;
    wire [7:0] _7311;
    wire [7:0] _326;
    reg [7:0] _2398;
    wire _2399;
    wire _2496;
    wire _2500;
    wire _2502;
    wire _2507;
    wire _2512;
    wire f_pkt_tx_req0;
    wire _2516;
    wire f_pkt_g0;
    wire _7312;
    wire _7314;
    wire _7316;
    wire _7318;
    wire _327;
    reg _2065;
    wire _2493;
    wire [2:0] _7322;
    wire [2:0] _7323;
    wire [2:0] _7325;
    wire [2:0] _7326;
    wire [2:0] _328;
    reg [2:0] f_pf_n;
    wire _2092;
    wire _2093;
    wire _2088;
    wire _2094;
    wire f_fetch_rd;
    wire _2096;
    wire _2097;
    wire _2492;
    wire _2494;
    wire _2559;
    wire _2562;
    wire _2564;
    wire _2565;
    wire _2566;
    wire _2567;
    wire _2570;
    wire _7320;
    wire _7328;
    wire _7329;
    wire _329;
    reg f_pf_infl;
    wire _7333;
    wire [127:0] _7334;
    wire [127:0] _330;
    reg [127:0] f_shadow0;
    wire [63:0] _2654;
    wire [2:0] _5351;
    wire [2:0] _5350;
    wire [2:0] _5352;
    wire [2:0] _5348;
    wire [2:0] _5347;
    wire [2:0] _5346;
    wire [2:0] _5345;
    reg [2:0] _5349;
    wire [2:0] f_a_rst;
    wire _7335;
    wire _7336;
    wire [15:0] _7346;
    wire [15:0] _7348;
    wire [15:0] _331;
    reg [15:0] _445;
    wire [1:0] _946;
    reg [15:0] _947;
    wire _949;
    wire _1040;
    wire [1:0] _428;
    wire [3:0] _429;
    wire [7:0] _430;
    wire [111:0] _914;
    wire [7:0] f_chgmask3;
    wire [111:0] _908;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7355;
    wire [7:0] _7356;
    wire [7:0] _7357;
    wire [7:0] f_watch;
    wire [7:0] _7352;
    wire [7:0] _7353;
    wire [7:0] _7358;
    wire _7349;
    wire _7350;
    wire [7:0] _7359;
    reg [7:0] _7362;
    wire [7:0] f_kept;
    wire [7:0] _431;
    reg [7:0] _425;
    wire [7:0] f_chg_now;
    wire _7364;
    wire [7:0] _7366;
    wire _7363;
    wire [7:0] _7367;
    wire [7:0] _7369;
    wire [7:0] _333;
    reg [7:0] f_changed;
    wire [7:0] _427;
    wire [7:0] f_changed_all;
    wire [7:0] _940;
    wire _942;
    wire _943;
    wire [7:0] f_chgmask1;
    wire _939;
    wire _944;
    wire [7:0] _933;
    wire [7:0] _931;
    wire [7:0] _335;
    reg [7:0] _406;
    reg [7:0] _409;
    wire [7:0] _932;
    wire [7:0] _934;
    wire _936;
    wire [111:0] _902;
    wire f_valid1;
    wire _937;
    wire _945;
    wire _1041;
    wire _1051;
    wire _1090;
    wire _1091;
    wire _1095;
    wire f_fire1;
    wire [1:0] _1267;
    wire [1:0] f_winner;
    reg [5:0] _7379;
    wire _7380;
    wire _7381;
    wire [5:0] _7382;
    wire [5:0] _7373;
    wire [5:0] _336;
    reg [5:0] _7372;
    wire [1:0] f_policy;
    wire _7376;
    wire [5:0] _7377;
    wire [5:0] _7378;
    wire [5:0] _7383;
    wire _7374;
    wire [5:0] _7384;
    wire [5:0] _7385;
    wire [5:0] _337;
    reg [5:0] _1493;
    wire [5:0] _4350;
    wire _4351;
    wire _4352;
    wire _4353;
    wire _4358;
    wire _4363;
    wire _4368;
    wire _4349;
    wire _4369;
    wire _4396;
    wire _7387;
    wire _5454;
    wire _5455;
    wire _5453;
    wire _5456;
    wire _7389;
    wire _338;
    reg f_pf_on;
    wire _7390;
    wire _7391;
    wire _339;
    reg _2075;
    wire [1:0] _7404;
    wire [3:0] _7400;
    wire _7402;
    wire _7397;
    wire _7398;
    wire _7395;
    wire _7393;
    wire _7394;
    wire _7396;
    wire _7399;
    wire _7403;
    wire [1:0] _7405;
    wire [1:0] _340;
    reg [1:0] _2071;
    wire _2072;
    wire _2076;
    wire _2067;
    wire _2068;
    wire _2077;
    wire _2081;
    wire _2086;
    wire _2638;
    wire _2628;
    wire _2629;
    wire f_entry_now;
    wire f_act_en;
    wire _7407;
    wire [15:0] _7417;
    wire [15:0] _7419;
    wire [15:0] _341;
    reg [15:0] f_clk0;
    wire [1:0] _2881;
    reg [15:0] _2882;
    wire [15:0] _2880;
    wire _2883;
    wire [63:0] _500;
    wire _2878;
    wire _2876;
    wire _2877;
    wire _2879;
    wire _2884;
    wire _2889;
    wire _2911;
    wire f_viol_now;
    wire [2:0] _7425;
    wire [2:0] _7428;
    wire _7421;
    wire [2:0] _7429;
    wire _7420;
    wire [2:0] _7434;
    wire [2:0] _7436;
    wire [2:0] _342;
    reg [2:0] f_beat_r;
    wire _460;
    wire f_in_fetch;
    wire _461;
    wire [127:0] _7441;
    wire _7437;
    wire [127:0] _7442;
    wire [127:0] _343;
    reg [127:0] _391;
    wire [511:0] f_rec;
    wire [111:0] _402;
    wire f_valid0;
    wire _416;
    wire _438;
    wire _750;
    wire _840;
    wire _887;
    wire f_in_eval;
    wire _888;
    wire _897;
    wire f_fire0;
    wire _1366;
    wire _1367;
    wire _1481;
    wire [1:0] _7706;
    wire _7691;
    wire [1:0] _7693;
    wire _7689;
    wire [1:0] _7707;
    wire _7688;
    wire [1:0] _7710;
    wire _7445;
    wire _7444;
    wire _7446;
    wire _7447;
    wire _344;
    reg _2626;
    wire [1:0] _7712;
    wire [5:0] _7450;
    wire _7449;
    wire [5:0] _7451;
    wire [5:0] _7452;
    wire [5:0] _345;
    reg [5:0] _2619;
    wire [6:0] _2620;
    wire _2621;
    wire [5:0] _7455;
    wire _7454;
    wire [5:0] _7456;
    wire [5:0] _7457;
    wire [5:0] _346;
    reg [5:0] _2614;
    wire gnd;
    wire [6:0] _2615;
    wire _2616;
    wire _2622;
    wire [7:0] _7464;
    wire [7:0] _7465;
    wire [7:0] _347;
    reg [7:0] _7460;
    wire [7:0] _7472;
    wire [7:0] _7473;
    wire [7:0] _348;
    reg [7:0] _7468;
    wire [7:0] _7480;
    wire [7:0] _7481;
    wire [7:0] _349;
    reg [7:0] _7476;
    wire [7:0] _7488;
    wire [7:0] _7489;
    wire [7:0] _350;
    reg [7:0] _7484;
    wire [31:0] _7677;
    wire [31:0] _7675;
    wire [31:0] _7604;
    wire [30:0] _7602;
    wire [31:0] _7603;
    wire [31:0] _7605;
    wire [30:0] _7599;
    wire [31:0] _7600;
    wire [30:0] _7592;
    wire [31:0] _7593;
    wire [31:0] _7595;
    wire [30:0] _7589;
    wire [31:0] _7590;
    wire [30:0] _7582;
    wire [31:0] _7583;
    wire [31:0] _7585;
    wire [30:0] _7579;
    wire [31:0] _7580;
    wire [30:0] _7572;
    wire [31:0] _7573;
    wire [31:0] _7575;
    wire [30:0] _7569;
    wire [31:0] _7570;
    wire [30:0] _7562;
    wire [31:0] _7563;
    wire [31:0] _7565;
    wire [30:0] _7559;
    wire [31:0] _7560;
    wire [30:0] _7552;
    wire [31:0] _7553;
    wire [31:0] _7555;
    wire [30:0] _7549;
    wire [31:0] _7550;
    wire [30:0] _7542;
    wire [31:0] _7543;
    wire [31:0] _7545;
    wire [30:0] _7539;
    wire [31:0] _7540;
    wire [30:0] _7532;
    wire [31:0] _7533;
    wire [31:0] _7535;
    wire [30:0] _7529;
    wire [31:0] _7530;
    wire [7:0] _7523;
    wire [7:0] _7522;
    wire [7:0] _7521;
    wire [7:0] _7520;
    wire [7:0] _7519;
    wire [7:0] _7518;
    wire [7:0] _7517;
    wire [7:0] _7516;
    wire [7:0] _7515;
    wire [7:0] _7514;
    wire [7:0] _7513;
    wire [7:0] _7512;
    wire [7:0] _7511;
    wire [7:0] _7510;
    wire [7:0] _7509;
    wire [127:0] _352;
    wire [7:0] _7508;
    wire [3:0] _7505;
    wire [3:0] _7507;
    reg [7:0] _7524;
    wire [31:0] _7525;
    wire _7502;
    wire _7503;
    wire [31:0] _7607;
    wire [31:0] _7500;
    wire [31:0] _7608;
    wire [31:0] _353;
    reg [31:0] _7498;
    wire [31:0] _7526;
    wire _7527;
    wire [31:0] _7536;
    wire _7537;
    wire [31:0] _7546;
    wire _7547;
    wire [31:0] _7556;
    wire _7557;
    wire [31:0] _7566;
    wire _7567;
    wire [31:0] _7576;
    wire _7577;
    wire [31:0] _7586;
    wire _7587;
    wire [31:0] _7596;
    wire _7597;
    wire [31:0] _7606;
    wire [31:0] _7676;
    wire f_sw_match;
    wire _7679;
    wire _7681;
    wire _1639;
    wire _1638;
    wire f_store_we;
    wire _7669;
    wire _7670;
    wire _7672;
    wire _7674;
    wire [6:0] _1731;
    wire _7621;
    wire [6:0] _7615;
    wire [6:0] _7616;
    wire [6:0] _7617;
    wire [6:0] _354;
    reg [6:0] _7611;
    wire _7619;
    wire _7622;
    wire [6:0] _7624;
    wire [6:0] _7625;
    wire [6:0] _355;
    reg [6:0] _1733;
    wire [12:0] _1735;
    wire [12:0] _7628;
    wire [12:0] _7629;
    wire [12:0] _7627;
    wire [12:0] _7630;
    wire [12:0] _356;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7665;
    wire [3:0] _7612;
    wire _7614;
    wire _7633;
    wire _7634;
    wire _357;
    reg _4139;
    wire f_spec_we;
    wire [3:0] _7461;
    wire _7463;
    wire _7637;
    wire [3:0] _7469;
    wire _7471;
    wire _7639;
    wire [3:0] _7477;
    wire _7479;
    wire _7641;
    wire [3:0] _7485;
    wire _7487;
    wire _7643;
    wire _3981;
    wire _3978;
    wire _3979;
    wire _3976;
    wire _3977;
    wire _3980;
    wire _3982;
    wire _7644;
    wire _358;
    reg _7659;
    wire [3:0] _2575;
    wire _2577;
    wire _7647;
    wire _1706;
    wire _1707;
    wire _7648;
    wire _359;
    reg _1637;
    wire _7656;
    wire _7660;
    wire _7661;
    wire _7662;
    wire _7667;
    wire _7494;
    wire _7651;
    wire _7650;
    wire _7652;
    wire _7653;
    wire _360;
    reg _7492;
    wire _7493;
    wire _7495;
    wire _7655;
    wire _7668;
    wire _361;
    reg f_sweeping;
    wire _7682;
    wire _362;
    reg f_image_valid;
    wire _7685;
    wire [3:0] _3893;
    wire _7684;
    wire _7686;
    wire _3889;
    wire _3890;
    wire _3886;
    wire _3887;
    wire _3884;
    wire _1533;
    wire _1528;
    wire _1534;
    wire _3885;
    wire _3888;
    wire _3891;
    wire _7687;
    wire _363;
    reg _2607;
    wire _2611;
    wire _2623;
    wire [1:0] _7714;
    wire [1:0] _364;
    reg [1:0] _386;
    wire _1601;
    wire _2871;
    wire _365;
    wire [7:0] _7778;
    wire [3:0] _7775;
    reg [7:0] _7792;
    wire _7774;
    wire [7:0] _7810;
    wire [12:0] _7733;
    wire [15:0] _7735;
    wire [15:0] _7732;
    wire [2:0] _7727;
    wire _7729;
    wire _7726;
    wire _7730;
    wire [15:0] _7736;
    wire [7:0] _7722;
    wire [15:0] _7723;
    wire [7:0] _7719;
    wire [15:0] _7720;
    wire _7718;
    wire [15:0] _7721;
    wire _7716;
    wire [15:0] _7724;
    wire [15:0] _7737;
    wire [15:0] _7738;
    wire [15:0] _366;
    reg [15:0] _1621;
    wire _7773;
    wire [7:0] _7833;
    wire [2:0] _1535;
    reg [7:0] _7857;
    wire _368;
    reg _1547;
    reg _1550;
    wire [6:0] _7739;
    wire [6:0] _7740;
    wire [6:0] _369;
    reg [6:0] _1544;
    wire [7:0] _1551;
    wire _7746;
    wire [7:0] _7747;
    wire [7:0] _7748;
    wire [7:0] _7750;
    wire [7:0] _370;
    reg [7:0] _1531;
    wire _1532;
    wire [1:0] _7755;
    wire _7752;
    wire _7753;
    wire [1:0] _7756;
    wire _1521;
    wire _1522;
    wire [1:0] _7757;
    wire [1:0] _7759;
    wire [1:0] _371;
    reg [1:0] _1525;
    wire _1527;
    wire _7771;
    wire [7:0] _7858;
    wire [6:0] _7768;
    wire [7:0] _7770;
    wire [2:0] _7761;
    wire _1515;
    wire _1511;
    wire _1516;
    wire [2:0] _7762;
    wire [2:0] _7764;
    wire [2:0] _372;
    reg [2:0] _1519;
    wire _4122;
    wire [7:0] _7859;
    reg _1514;
    wire _374;
    reg _1507;
    reg _1510;
    wire _4115;
    wire _4116;
    wire _4117;
    wire [7:0] _7860;
    wire _7743;
    reg _7742;
    wire _7744;
    wire [7:0] _7864;
    wire [7:0] _375;
    reg [7:0] _7767;
    wire _7865;
    wire vdd;
    wire _377;
    wire _379;
    wire _381;
    reg _1501;
    reg _1503;
    wire _1504;
    wire _7866;
    assign _1591 = _62[11:0];
    assign _1588 = _1581 < _1578;
    assign _1589 = _1563 & _1588;
    assign _1590 = _1589 ? _1578 : _1581;
    assign _1592 = _1590 < _1591;
    assign _1593 = _1592 ? _1591 : _1590;
    assign _1594 = _1574 ? _1590 : _1593;
    assign _1580 = 12'b000000000000;
    assign _1359 = 12'b111111111111;
    assign _1356 = _1354[11:0];
    assign _1353 = 13'b0000000000000;
    assign _1350 = 10'b0000000000;
    assign _1351 = { _1350,
                     _1347 };
    assign _1352 = _1343 - _1351;
    assign _1346 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1326 = f_adjage0;
        1:
            _1326 = f_adjage1;
        2:
            _1326 = f_adjage2;
        default:
            _1326 = f_adjage3;
        endcase
    end
    assign _1 = _1326;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1347 <= _1346;
        else
            _1347 <= _1;
    end
    assign _1348 = { _1350,
                     _1347 };
    assign _1333 = 13'b1111111111111;
    assign _1332 = _1330[12:0];
    assign _1327 = 16'b0001111111111111;
    assign _1331 = _1327 < _1330;
    assign _1334 = _1331 ? _1333 : _1332;
    assign _2 = _1334;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1343 <= _1353;
        else
            _1343 <= _2;
    end
    assign _1349 = _1343 < _1348;
    assign _1354 = _1349 ? _1353 : _1352;
    assign _1340 = 13'b0111111111111;
    assign _1355 = _1340 < _1354;
    assign _1358 = _1355 ? _1359 : _1356;
    assign _1338 = 1'b0;
    assign _1335 = 16'b1111111111111111;
    assign _1336 = _1330 == _1335;
    assign _3 = _1336;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1339 <= _1338;
        else
            _1339 <= _3;
    end
    assign _1360 = _1339 ? _1359 : _1358;
    assign _4 = _1360;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1581 <= _1580;
        else
            _1581 <= _4;
    end
    assign _1363 = _1330[11:0];
    always @* begin
        case (f_winner)
        0:
            _1329 = _439;
        1:
            _1329 = _946;
        2:
            _1329 = _1112;
        default:
            _1329 = _1328;
        endcase
    end
    always @* begin
        case (_1329)
        0:
            _1330 = f_clk0;
        1:
            _1330 = _445;
        2:
            _1330 = _448;
        default:
            _1330 = _448;
        endcase
    end
    assign _1361 = 16'b0000111111111111;
    assign _1362 = _1361 < _1330;
    assign _1365 = _1362 ? _1359 : _1363;
    assign _5 = _1365;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1578 <= _1580;
        else
            _1578 <= _5;
    end
    assign _1582 = _1578 < _1581;
    assign _1583 = _1563 & _1582;
    assign _1584 = _1583 ? _1578 : _1581;
    assign _1575 = _62[23:12];
    assign _1585 = _1575 < _1584;
    assign _1586 = _1585 ? _1575 : _1584;
    assign _1573 = 8'b00000000;
    assign _1574 = _1558 == _1573;
    assign _1587 = _1574 ? _1584 : _1586;
    assign _1571 = 8'b11111111;
    assign _1570 = _1568[7:0];
    assign _1565 = 2'b10;
    assign _1564 = 2'b01;
    assign _1498 = _1494 == _1497;
    assign _1490 = _1486 & _1489;
    assign _1499 = _1490 & _1498;
    assign _6 = _1499;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1563 <= _1338;
        else
            _1563 <= _6;
    end
    assign _1566 = _1563 ? _1565 : _1564;
    assign _1560 = 7'b0000000;
    assign _1567 = { _1560,
                     _1566 };
    assign _1558 = _62[31:24];
    assign _1559 = { gnd,
                     _1558 };
    assign _1568 = _1559 + _1567;
    assign _1569 = _1568[8:8];
    assign _1572 = _1569 ? _1571 : _1570;
    assign _1595 = { _1572,
                     _1587,
                     _1594 };
    assign _1540 = 32'b00000000000000000000000000000000;
    assign _1552 = _1541[31:8];
    assign _1553 = { _1551,
                     _1552 };
    assign _1554 = _1538 ? _1553 : _1541;
    assign _7 = _1554;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1541 <= _1540;
        else
            _1541 <= _7;
    end
    assign _1596 = _1557 ? _1595 : _1541;
    assign _1612 = _1557 | f_host_cov_we;
    assign _1610 = ~ f_sweeping;
    assign _1605 = ~ _1489;
    assign _1603 = ~ _1557;
    assign _1602 = _1599 & _1601;
    assign _1604 = _1602 & _1603;
    assign _1606 = _1604 & _1605;
    assign f_host_cov_we = _1606 & _1610;
    assign _1614 = ~ f_host_cov_we;
    assign _1613 = ~ _1557;
    assign _1615 = _1613 & _1614;
    assign _11 = _1497;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1633 <= _1573;
        else
            _1633 <= _11;
    end
    assign _1625 = _1621[9:2];
    assign _1626 = _1624 ? _1625 : _1618;
    assign _1627 = _1538 ? _1626 : _1618;
    assign _12 = _1627;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1618 <= _1573;
        else
            _1618 <= _12;
    end
    assign _1628 = _1621[9:2];
    assign _1629 = _1599 ? _1618 : _1628;
    assign _1630 = _1489 ? _1497 : _1629;
    assign _1634 = _1557 ? _1633 : _1630;
    assign _1700 = 4'b0000;
    assign _1699 = _1653[3:0];
    assign _1701 = _1699 == _1700;
    assign _1697 = 4'b0001;
    assign _1696 = _1653[3:0];
    assign _1698 = _1696 == _1697;
    assign _1694 = 4'b0010;
    assign _1693 = _1653[3:0];
    assign _1695 = _1693 == _1694;
    assign _1691 = 4'b0011;
    assign _1690 = _1653[3:0];
    assign _1692 = _1690 == _1691;
    assign _1688 = 4'b0100;
    assign _1687 = _1653[3:0];
    assign _1689 = _1687 == _1688;
    assign _1685 = 4'b0101;
    assign _1684 = _1653[3:0];
    assign _1686 = _1684 == _1685;
    assign _1682 = 4'b0110;
    assign _1681 = _1653[3:0];
    assign _1683 = _1681 == _1682;
    assign _1679 = 4'b0111;
    assign _1678 = _1653[3:0];
    assign _1680 = _1678 == _1679;
    assign _1676 = 4'b1000;
    assign _1675 = _1653[3:0];
    assign _1677 = _1675 == _1676;
    assign _1673 = 4'b1001;
    assign _1672 = _1653[3:0];
    assign _1674 = _1672 == _1673;
    assign _1670 = 4'b1010;
    assign _1669 = _1653[3:0];
    assign _1671 = _1669 == _1670;
    assign _1667 = 4'b1011;
    assign _1666 = _1653[3:0];
    assign _1668 = _1666 == _1667;
    assign _1664 = 4'b1100;
    assign _1663 = _1653[3:0];
    assign _1665 = _1663 == _1664;
    assign _1661 = 4'b1101;
    assign _1660 = _1653[3:0];
    assign _1662 = _1660 == _1661;
    assign _1658 = 4'b1110;
    assign _1657 = _1653[3:0];
    assign _1659 = _1657 == _1658;
    assign _1655 = 4'b1111;
    assign _1654 = _1653[3:0];
    assign _1656 = _1654 == _1655;
    assign _1702 = { _1656,
                     _1659,
                     _1662,
                     _1665,
                     _1668,
                     _1671,
                     _1674,
                     _1677,
                     _1680,
                     _1683,
                     _1686,
                     _1689,
                     _1692,
                     _1695,
                     _1698,
                     _1701 };
    assign _1704 = f_store_we ? _1335 : _1702;
    assign _1709 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1711 = _1710[127:8];
    assign _1712 = { _1551,
                     _1711 };
    assign _1713 = _1707 ? _1712 : _1710;
    assign _15 = _1713;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1710 <= _1709;
        else
            _1710 <= _15;
    end
    assign _1720 = _1716 ? _1551 : _1719;
    assign _16 = _1720;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1719 <= _1573;
        else
            _1719 <= _16;
    end
    assign _1747 = _1743 ? _1719 : _1746;
    assign _17 = _1747;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1746 <= _1573;
        else
            _1746 <= _17;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2135 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _19 = _2135;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wd1 <= _1573;
        else
            f_pkt_wd1 <= _19;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2483 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _21 = _2483;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wd0 <= _1573;
        else
            f_pkt_wd0 <= _21;
    end
    always @* begin
        case (_1643)
        0:
            _2484 = f_pkt_wd0;
        1:
            _2484 = f_pkt_wd1;
        2:
            _2484 = _1746;
        default:
            _2484 = _1746;
        endcase
    end
    assign _2485 = { _2484,
                     _2484 };
    assign _2486 = { _2485,
                     _2485 };
    assign _2487 = { _2486,
                     _2486 };
    assign _2488 = { _2487,
                     _2487 };
    assign _2489 = f_store_we ? _1710 : _2488;
    assign _2490 = f_store_we | f_rmw_go;
    assign _2544 = f_pkt_g0 | f_pkt_g1;
    assign _2555 = _2544 | f_pkt_gh;
    assign _2491 = f_fetch_rd | f_sweeping;
    assign _2556 = _2491 | _2555;
    assign _2571 = _2556 | _2570;
    assign _2599 = f_pf_n[1:0];
    assign _2598 = f_beat_r[1:0];
    assign _2600 = _2086 ? _2599 : _2598;
    assign f_beat = { gnd,
                      _2600 };
    assign _2602 = f_beat[1:0];
    assign _2603 = { _1493,
                     _2602 };
    assign _2596 = f_sw_cnt[11:4];
    assign _2578 = _1621[11:4];
    assign _2579 = _2577 ? _2578 : _2574;
    assign _2580 = _1707 ? _2579 : _2574;
    assign _25 = _2580;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2574 <= _1573;
        else
            _2574 <= _25;
    end
    assign _2589 = f_pf_n[1:0];
    assign _2590 = { f_pf_loc,
                     _2589 };
    assign _2588 = _2587[11:4];
    assign _2591 = _2570 ? _2590 : _2588;
    assign _2592 = f_store_we ? _2574 : _2591;
    assign _2597 = f_sweeping ? _2596 : _2592;
    assign _2604 = f_fetch_rd ? _2603 : _2597;
    assign _2819 = _2728 & _2818;
    assign _2820 = ~ _2819;
    assign _2666 = _2654[23:16];
    assign _2665 = _500[23:16];
    assign _2667 = _2086 ? _2666 : _2665;
    assign _2663 = _914[86:79];
    assign _2662 = _908[86:79];
    assign _2661 = _902[86:79];
    assign _2660 = _402[86:79];
    always @* begin
        case (f_winner)
        0:
            _2664 = _2660;
        1:
            _2664 = _2661;
        2:
            _2664 = _2662;
        default:
            _2664 = _2663;
        endcase
    end
    assign _2668 = f_entry_now ? _2667 : _2664;
    assign _2669 = _2668 & f_a_mask;
    assign _2658 = ~ f_a_mask;
    assign _2659 = f_poe & _2658;
    assign _2670 = _2659 | _2669;
    assign _2720 = _2670 | _2719;
    assign _2721 = _2644 ? _2720 : f_poe;
    assign _2723 = _2626 ? _1573 : _2721;
    assign _2725 = _2623 ? _1573 : _2723;
    assign _27 = _2725;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_poe <= _1573;
        else
            f_poe <= _27;
    end
    assign _2821 = f_poe & _2820;
    assign _2857 = ~ _2728;
    assign _2816 = f_lane1_out & _2810;
    assign _2815 = ~ f_lane1_out;
    assign _2813 = ~ f_lane0_out;
    assign _2814 = _2813 & _2810;
    assign _2812 = f_lane0_out & _2810;
    assign _2811 = ~ f_lane0_out;
    assign _2810 = f_pout[0:0];
    assign _2809 = _2738[2:0];
    always @* begin
        case (_2809)
        0:
            _2817 = _2810;
        1:
            _2817 = f_lane0_out;
        2:
            _2817 = _2811;
        3:
            _2817 = _2812;
        4:
            _2817 = _2814;
        5:
            _2817 = f_lane1_out;
        6:
            _2817 = _2815;
        default:
            _2817 = _2816;
        endcase
    end
    assign _2807 = f_lane1_out & _2801;
    assign _2806 = ~ f_lane1_out;
    assign _2804 = ~ f_lane0_out;
    assign _2805 = _2804 & _2801;
    assign _2803 = f_lane0_out & _2801;
    assign _2802 = ~ f_lane0_out;
    assign _2801 = f_pout[1:1];
    assign _2800 = _2738[5:3];
    always @* begin
        case (_2800)
        0:
            _2808 = _2801;
        1:
            _2808 = f_lane0_out;
        2:
            _2808 = _2802;
        3:
            _2808 = _2803;
        4:
            _2808 = _2805;
        5:
            _2808 = f_lane1_out;
        6:
            _2808 = _2806;
        default:
            _2808 = _2807;
        endcase
    end
    assign _2798 = f_lane1_out & _2792;
    assign _2797 = ~ f_lane1_out;
    assign _2795 = ~ f_lane0_out;
    assign _2796 = _2795 & _2792;
    assign _2794 = f_lane0_out & _2792;
    assign _2793 = ~ f_lane0_out;
    assign _2792 = f_pout[2:2];
    assign _2791 = _2738[8:6];
    always @* begin
        case (_2791)
        0:
            _2799 = _2792;
        1:
            _2799 = f_lane0_out;
        2:
            _2799 = _2793;
        3:
            _2799 = _2794;
        4:
            _2799 = _2796;
        5:
            _2799 = f_lane1_out;
        6:
            _2799 = _2797;
        default:
            _2799 = _2798;
        endcase
    end
    assign _2789 = f_lane1_out & _2783;
    assign _2788 = ~ f_lane1_out;
    assign _2786 = ~ f_lane0_out;
    assign _2787 = _2786 & _2783;
    assign _2785 = f_lane0_out & _2783;
    assign _2784 = ~ f_lane0_out;
    assign _2783 = f_pout[3:3];
    assign _2782 = _2738[11:9];
    always @* begin
        case (_2782)
        0:
            _2790 = _2783;
        1:
            _2790 = f_lane0_out;
        2:
            _2790 = _2784;
        3:
            _2790 = _2785;
        4:
            _2790 = _2787;
        5:
            _2790 = f_lane1_out;
        6:
            _2790 = _2788;
        default:
            _2790 = _2789;
        endcase
    end
    assign _2780 = f_lane1_out & _2774;
    assign _2779 = ~ f_lane1_out;
    assign _2777 = ~ f_lane0_out;
    assign _2778 = _2777 & _2774;
    assign _2776 = f_lane0_out & _2774;
    assign _2775 = ~ f_lane0_out;
    assign _2774 = f_pout[4:4];
    assign _2773 = _2738[14:12];
    always @* begin
        case (_2773)
        0:
            _2781 = _2774;
        1:
            _2781 = f_lane0_out;
        2:
            _2781 = _2775;
        3:
            _2781 = _2776;
        4:
            _2781 = _2778;
        5:
            _2781 = f_lane1_out;
        6:
            _2781 = _2779;
        default:
            _2781 = _2780;
        endcase
    end
    assign _2771 = f_lane1_out & _2765;
    assign _2770 = ~ f_lane1_out;
    assign _2768 = ~ f_lane0_out;
    assign _2769 = _2768 & _2765;
    assign _2767 = f_lane0_out & _2765;
    assign _2766 = ~ f_lane0_out;
    assign _2765 = f_pout[5:5];
    assign _2764 = _2738[17:15];
    always @* begin
        case (_2764)
        0:
            _2772 = _2765;
        1:
            _2772 = f_lane0_out;
        2:
            _2772 = _2766;
        3:
            _2772 = _2767;
        4:
            _2772 = _2769;
        5:
            _2772 = f_lane1_out;
        6:
            _2772 = _2770;
        default:
            _2772 = _2771;
        endcase
    end
    assign _2762 = f_lane1_out & _2756;
    assign _2761 = ~ f_lane1_out;
    assign _2759 = ~ f_lane0_out;
    assign _2760 = _2759 & _2756;
    assign _2758 = f_lane0_out & _2756;
    assign _2757 = ~ f_lane0_out;
    assign _2756 = f_pout[6:6];
    assign _2755 = _2738[20:18];
    always @* begin
        case (_2755)
        0:
            _2763 = _2756;
        1:
            _2763 = f_lane0_out;
        2:
            _2763 = _2757;
        3:
            _2763 = _2758;
        4:
            _2763 = _2760;
        5:
            _2763 = f_lane1_out;
        6:
            _2763 = _2761;
        default:
            _2763 = _2762;
        endcase
    end
    assign _2753 = f_lane1_out & _2743;
    assign _2752 = ~ f_lane1_out;
    assign _2748 = ~ f_lane0_out;
    assign _2749 = _2748 & _2743;
    assign _2747 = f_lane0_out & _2743;
    assign _2746 = ~ f_lane0_out;
    assign _2848 = _2847[3:0];
    assign _2850 = { _2848,
                     _1700 };
    assign _2845 = 2'b00;
    assign _2844 = _2843[5:0];
    assign _2846 = { _2844,
                     _2845 };
    assign _2840 = f_tx_sr[6:0];
    assign _2842 = { _2840,
                     _1338 };
    assign _2839 = f_w_tx_pin[0:0];
    assign _2843 = _2839 ? _2842 : f_tx_sr;
    assign _2838 = f_w_tx_pin[1:1];
    assign _2847 = _2838 ? _2846 : _2843;
    assign _2837 = f_w_tx_pin[2:2];
    assign _2851 = _2837 ? _2850 : _2847;
    assign _2852 = _2851 & _2719;
    assign _2715 = _2714[3:0];
    assign _2717 = { _2715,
                     _1700 };
    assign _2711 = _2710[5:0];
    assign _2713 = { _2711,
                     _2845 };
    assign _2707 = _2706[6:0];
    assign _2709 = { _2707,
                     _1338 };
    assign _2704 = 8'b00001111;
    assign _2703 = 8'b00000011;
    assign _2702 = 8'b00000001;
    always @* begin
        case (_2701)
        0:
            _2706 = _2702;
        1:
            _2706 = _2703;
        2:
            _2706 = _2704;
        default:
            _2706 = _1571;
        endcase
    end
    assign _2686 = f_w_tx_pin[0:0];
    assign _2710 = _2686 ? _2709 : _2706;
    assign _2685 = f_w_tx_pin[1:1];
    assign _2714 = _2685 ? _2713 : _2710;
    assign _2684 = f_w_tx_pin[2:2];
    assign _2718 = _2684 ? _2717 : _2714;
    assign _2671 = ~ f_entry_now;
    assign f_a_tx_en = _2671 & _2676;
    assign _2719 = f_a_tx_en ? _2718 : _1573;
    assign _2835 = ~ _2719;
    assign _2830 = _2654[15:8];
    assign _2829 = _500[15:8];
    assign _2831 = _2086 ? _2830 : _2829;
    assign _2827 = _914[78:71];
    assign _2826 = _908[78:71];
    assign _2825 = _902[78:71];
    assign _2824 = _402[78:71];
    always @* begin
        case (f_winner)
        0:
            _2828 = _2824;
        1:
            _2828 = _2825;
        2:
            _2828 = _2826;
        default:
            _2828 = _2827;
        endcase
    end
    assign _2832 = f_entry_now ? _2831 : _2828;
    assign _2833 = _2832 & f_a_mask;
    assign _2655 = _2654[7:0];
    assign _2653 = _500[7:0];
    assign _2656 = _2086 ? _2655 : _2653;
    assign _2651 = _914[70:63];
    assign _2650 = _908[70:63];
    assign _2649 = _902[70:63];
    assign _2648 = _402[70:63];
    always @* begin
        case (f_winner)
        0:
            _2652 = _2648;
        1:
            _2652 = _2649;
        2:
            _2652 = _2650;
        default:
            _2652 = _2651;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2656 : _2652;
    assign _2822 = ~ f_a_mask;
    assign _2823 = f_pout & _2822;
    assign _2834 = _2823 | _2833;
    assign _2836 = _2834 & _2835;
    assign _2853 = _2836 | _2852;
    assign _2642 = _843 == _2845;
    assign f_drive = _2642 | _845;
    assign _2644 = f_act_en & f_drive;
    assign _2854 = _2644 ? _2853 : f_pout;
    assign _2856 = _2623 ? _1573 : _2854;
    assign _29 = _2856;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pout <= _1573;
        else
            f_pout <= _29;
    end
    assign _2743 = f_pout[7:7];
    assign _2738 = { _2731,
                     _2734,
                     _2737 };
    assign _2739 = _2738[23:21];
    always @* begin
        case (_2739)
        0:
            _2754 = _2743;
        1:
            _2754 = f_lane0_out;
        2:
            _2754 = _2746;
        3:
            _2754 = _2747;
        4:
            _2754 = _2749;
        5:
            _2754 = f_lane1_out;
        6:
            _2754 = _2752;
        default:
            _2754 = _2753;
        endcase
    end
    assign _2818 = { _2754,
                     _2763,
                     _2772,
                     _2781,
                     _2790,
                     _2799,
                     _2808,
                     _2817 };
    assign _2858 = _2818 & _2857;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2902 <= _2845;
        else
            _2902 <= _2899;
    end
    assign _2909 = { _2902,
                     _2905,
                     _2908 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2868 <= _1338;
        else
            _2868 <= _1481;
    end
    assign _2875 = { _2868,
                     _2870,
                     _2871,
                     _2874 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2864 <= _2845;
        else
            _2864 <= f_winner;
    end
    assign _2861 = _1493[5:4];
    assign _2865 = { _2861,
                     _2864 };
    assign _2860 = _1493[3:0];
    assign _2859 = _1484[5:4];
    always @* begin
        case (_2859)
        0:
            _2910 = _2860;
        1:
            _2910 = _2865;
        2:
            _2910 = _2875;
        default:
            _2910 = _2909;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2915 <= _1338;
        else
            _2915 <= f_viol_now;
    end
    assign _7862 = ~ _112;
    assign _7861 = ~ _113;
    assign _7863 = { _365,
                     _123,
                     _121,
                     _114,
                     _7861,
                     _7862,
                     _111,
                     _110 };
    assign _2971 = _2947 ? _2970 : _2950;
    assign _35 = _2971;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2950 <= _1573;
        else
            _2950 <= _35;
    end
    assign _36 = _2950;
    assign _7856 = _5930 ? _1573 : _36;
    assign _3186 = 5'b11111;
    assign _3187 = _37 == _3186;
    assign _3188 = _2975 & _3187;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3189 <= _1573;
        else
            if (_3188)
                _3189 <= _249;
    end
    assign _3180 = 5'b11110;
    assign _3181 = _37 == _3180;
    assign _3182 = _2975 & _3181;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3183 <= _1573;
        else
            if (_3182)
                _3183 <= _249;
    end
    assign _3174 = 5'b11101;
    assign _3175 = _37 == _3174;
    assign _3176 = _2975 & _3175;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3177 <= _1573;
        else
            if (_3176)
                _3177 <= _249;
    end
    assign _3168 = 5'b11100;
    assign _3169 = _37 == _3168;
    assign _3170 = _2975 & _3169;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3171 <= _1573;
        else
            if (_3170)
                _3171 <= _249;
    end
    assign _3162 = 5'b11011;
    assign _3163 = _37 == _3162;
    assign _3164 = _2975 & _3163;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3165 <= _1573;
        else
            if (_3164)
                _3165 <= _249;
    end
    assign _3156 = 5'b11010;
    assign _3157 = _37 == _3156;
    assign _3158 = _2975 & _3157;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3159 <= _1573;
        else
            if (_3158)
                _3159 <= _249;
    end
    assign _3150 = 5'b11001;
    assign _3151 = _37 == _3150;
    assign _3152 = _2975 & _3151;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3153 <= _1573;
        else
            if (_3152)
                _3153 <= _249;
    end
    assign _3144 = 5'b11000;
    assign _3145 = _37 == _3144;
    assign _3146 = _2975 & _3145;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3147 <= _1573;
        else
            if (_3146)
                _3147 <= _249;
    end
    assign _3138 = 5'b10111;
    assign _3139 = _37 == _3138;
    assign _3140 = _2975 & _3139;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3141 <= _1573;
        else
            if (_3140)
                _3141 <= _249;
    end
    assign _3132 = 5'b10110;
    assign _3133 = _37 == _3132;
    assign _3134 = _2975 & _3133;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3135 <= _1573;
        else
            if (_3134)
                _3135 <= _249;
    end
    assign _3126 = 5'b10101;
    assign _3127 = _37 == _3126;
    assign _3128 = _2975 & _3127;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3129 <= _1573;
        else
            if (_3128)
                _3129 <= _249;
    end
    assign _3120 = 5'b10100;
    assign _3121 = _37 == _3120;
    assign _3122 = _2975 & _3121;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3123 <= _1573;
        else
            if (_3122)
                _3123 <= _249;
    end
    assign _3114 = 5'b10011;
    assign _3115 = _37 == _3114;
    assign _3116 = _2975 & _3115;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3117 <= _1573;
        else
            if (_3116)
                _3117 <= _249;
    end
    assign _3108 = 5'b10010;
    assign _3109 = _37 == _3108;
    assign _3110 = _2975 & _3109;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3111 <= _1573;
        else
            if (_3110)
                _3111 <= _249;
    end
    assign _3102 = 5'b10001;
    assign _3103 = _37 == _3102;
    assign _3104 = _2975 & _3103;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3105 <= _1573;
        else
            if (_3104)
                _3105 <= _249;
    end
    assign _3096 = 5'b10000;
    assign _3097 = _37 == _3096;
    assign _3098 = _2975 & _3097;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3099 <= _1573;
        else
            if (_3098)
                _3099 <= _249;
    end
    assign _3090 = 5'b01111;
    assign _3091 = _37 == _3090;
    assign _3092 = _2975 & _3091;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3093 <= _1573;
        else
            if (_3092)
                _3093 <= _249;
    end
    assign _3084 = 5'b01110;
    assign _3085 = _37 == _3084;
    assign _3086 = _2975 & _3085;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3087 <= _1573;
        else
            if (_3086)
                _3087 <= _249;
    end
    assign _3078 = 5'b01101;
    assign _3079 = _37 == _3078;
    assign _3080 = _2975 & _3079;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3081 <= _1573;
        else
            if (_3080)
                _3081 <= _249;
    end
    assign _3072 = 5'b01100;
    assign _3073 = _37 == _3072;
    assign _3074 = _2975 & _3073;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3075 <= _1573;
        else
            if (_3074)
                _3075 <= _249;
    end
    assign _3066 = 5'b01011;
    assign _3067 = _37 == _3066;
    assign _3068 = _2975 & _3067;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3069 <= _1573;
        else
            if (_3068)
                _3069 <= _249;
    end
    assign _3060 = 5'b01010;
    assign _3061 = _37 == _3060;
    assign _3062 = _2975 & _3061;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3063 <= _1573;
        else
            if (_3062)
                _3063 <= _249;
    end
    assign _3054 = 5'b01001;
    assign _3055 = _37 == _3054;
    assign _3056 = _2975 & _3055;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3057 <= _1573;
        else
            if (_3056)
                _3057 <= _249;
    end
    assign _3048 = 5'b01000;
    assign _3049 = _37 == _3048;
    assign _3050 = _2975 & _3049;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3051 <= _1573;
        else
            if (_3050)
                _3051 <= _249;
    end
    assign _3042 = 5'b00111;
    assign _3043 = _37 == _3042;
    assign _3044 = _2975 & _3043;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3045 <= _1573;
        else
            if (_3044)
                _3045 <= _249;
    end
    assign _3036 = 5'b00110;
    assign _3037 = _37 == _3036;
    assign _3038 = _2975 & _3037;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3039 <= _1573;
        else
            if (_3038)
                _3039 <= _249;
    end
    assign _3030 = 5'b00101;
    assign _3031 = _37 == _3030;
    assign _3032 = _2975 & _3031;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3033 <= _1573;
        else
            if (_3032)
                _3033 <= _249;
    end
    assign _3024 = 5'b00100;
    assign _3025 = _37 == _3024;
    assign _3026 = _2975 & _3025;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3027 <= _1573;
        else
            if (_3026)
                _3027 <= _249;
    end
    assign _3018 = 5'b00011;
    assign _3019 = _37 == _3018;
    assign _3020 = _2975 & _3019;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3021 <= _1573;
        else
            if (_3020)
                _3021 <= _249;
    end
    assign _3012 = 5'b00010;
    assign _3013 = _37 == _3012;
    assign _3014 = _2975 & _3013;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3015 <= _1573;
        else
            if (_3014)
                _3015 <= _249;
    end
    assign _3006 = 5'b00001;
    assign _3007 = _37 == _3006;
    assign _3008 = _2975 & _3007;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3009 <= _1573;
        else
            if (_3008)
                _3009 <= _249;
    end
    assign _3000 = 5'b00000;
    assign _2982 = f_rx_rc[4:0];
    assign _2983 = _2981 + _2982;
    assign _2977 = _37 + _3006;
    assign _2978 = _2975 ? _2977 : _37;
    assign _2984 = _246 ? _2983 : _2978;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2987 <= _3000;
        else
            _2987 <= _2984;
    end
    assign _37 = _2987;
    assign _3001 = _37 == _3000;
    assign _3002 = _2975 & _3001;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3003 <= _1573;
        else
            if (_3002)
                _3003 <= _249;
    end
    assign _2996 = _2981 + _3006;
    assign _2997 = _2994 ? _2996 : _2981;
    assign _38 = _2997;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2981 <= _3000;
        else
            _2981 <= _38;
    end
    always @* begin
        case (_2981)
        0:
            _3190 = _3003;
        1:
            _3190 = _3009;
        2:
            _3190 = _3015;
        3:
            _3190 = _3021;
        4:
            _3190 = _3027;
        5:
            _3190 = _3033;
        6:
            _3190 = _3039;
        7:
            _3190 = _3045;
        8:
            _3190 = _3051;
        9:
            _3190 = _3057;
        10:
            _3190 = _3063;
        11:
            _3190 = _3069;
        12:
            _3190 = _3075;
        13:
            _3190 = _3081;
        14:
            _3190 = _3087;
        15:
            _3190 = _3093;
        16:
            _3190 = _3099;
        17:
            _3190 = _3105;
        18:
            _3190 = _3111;
        19:
            _3190 = _3117;
        20:
            _3190 = _3123;
        21:
            _3190 = _3129;
        22:
            _3190 = _3135;
        23:
            _3190 = _3141;
        24:
            _3190 = _3147;
        25:
            _3190 = _3153;
        26:
            _3190 = _3159;
        27:
            _3190 = _3165;
        28:
            _3190 = _3171;
        29:
            _3190 = _3177;
        30:
            _3190 = _3183;
        default:
            _3190 = _3189;
        endcase
    end
    assign _39 = _3190;
    assign _7853 = _113 ? _1573 : _39;
    assign _7847 = _60[47:40];
    assign _7846 = _60[39:32];
    assign _7845 = _60[31:24];
    assign _7844 = _60[23:16];
    assign _7843 = _60[15:8];
    assign _3730 = 3'b111;
    assign _3731 = _3197 == _3730;
    assign _3732 = _3194 & _3731;
    assign _3729 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3733 <= _3729;
        else
            if (_3732)
                _3733 <= _58;
    end
    assign _3724 = 3'b110;
    assign _3725 = _3197 == _3724;
    assign _3726 = _3194 & _3725;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3727 <= _3729;
        else
            if (_3726)
                _3727 <= _58;
    end
    assign _3718 = 3'b101;
    assign _3719 = _3197 == _3718;
    assign _3720 = _3194 & _3719;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3721 <= _3729;
        else
            if (_3720)
                _3721 <= _58;
    end
    assign _3712 = 3'b100;
    assign _3713 = _3197 == _3712;
    assign _3714 = _3194 & _3713;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3715 <= _3729;
        else
            if (_3714)
                _3715 <= _58;
    end
    assign _3706 = 3'b011;
    assign _3707 = _3197 == _3706;
    assign _3708 = _3194 & _3707;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3709 <= _3729;
        else
            if (_3708)
                _3709 <= _58;
    end
    assign _3700 = 3'b010;
    assign _3701 = _3197 == _3700;
    assign _3702 = _3194 & _3701;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3703 <= _3729;
        else
            if (_3702)
                _3703 <= _58;
    end
    assign _3694 = 3'b001;
    assign _3695 = _3197 == _3694;
    assign _3696 = _3194 & _3695;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3697 <= _3729;
        else
            if (_3696)
                _3697 <= _58;
    end
    assign _3199 = _3197 + _3694;
    assign _3200 = _3194 ? _3199 : _3197;
    assign _40 = _3200;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3197 <= _1346;
        else
            _3197 <= _40;
    end
    assign _3689 = _3197 == _1346;
    assign _3690 = _3194 & _3689;
    assign _2897 = { _2889,
                     f_unexp_now };
    assign _2899 = f_amb_now ? _2845 : _2897;
    assign _3669 = _3559 - _3664;
    assign _3208 = 29'b00000000000000000000000000000;
    assign _3210 = 29'b00000000000000000000000000001;
    assign _3211 = ts_hi_m1_n - _3210;
    assign _3204 = ts_reg[2:0];
    assign _3206 = _3204 == _3730;
    assign _3212 = _3206 ? _3211 : ts_hi_m1_n;
    assign _41 = _3212;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            ts_hi_m1_n <= _3208;
        else
            ts_hi_m1_n <= _41;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3666 = ts_reg[31:3];
    assign _3230 = _3217 + _3694;
    assign _3226 = _3217 == _3730;
    assign _3227 = ~ _3226;
    assign _3224 = _891[0:0];
    assign _3228 = _3224 & _3227;
    assign _3231 = _3228 ? _3230 : _3217;
    assign _3221 = _891[0:0];
    assign _3222 = ~ _3221;
    assign _3219 = f_changed[0:0];
    assign _3218 = f_chg_now[0:0];
    assign _3220 = _3218 & _3219;
    assign _3223 = _3220 & _3222;
    assign _3233 = _3223 ? _3694 : _3231;
    assign _3214 = _386 == _1564;
    assign _3234 = _3214 ? _3233 : _3217;
    assign _42 = _3234;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3217 <= _1346;
        else
            _3217 <= _42;
    end
    assign _3657 = _891[0:0];
    assign _3659 = _3657 ? _3217 : _1346;
    assign _3251 = _3238 + _3694;
    assign _3247 = _3238 == _3730;
    assign _3248 = ~ _3247;
    assign _3245 = _891[1:1];
    assign _3249 = _3245 & _3248;
    assign _3252 = _3249 ? _3251 : _3238;
    assign _3242 = _891[1:1];
    assign _3243 = ~ _3242;
    assign _3240 = f_changed[1:1];
    assign _3239 = f_chg_now[1:1];
    assign _3241 = _3239 & _3240;
    assign _3244 = _3241 & _3243;
    assign _3254 = _3244 ? _3694 : _3252;
    assign _3235 = _386 == _1564;
    assign _3255 = _3235 ? _3254 : _3238;
    assign _43 = _3255;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3238 <= _1346;
        else
            _3238 <= _43;
    end
    assign _3654 = _891[1:1];
    assign _3656 = _3654 ? _3238 : _1346;
    assign _3660 = _3616 ? _3659 : _3656;
    assign _3272 = _3259 + _3694;
    assign _3268 = _3259 == _3730;
    assign _3269 = ~ _3268;
    assign _3266 = _891[2:2];
    assign _3270 = _3266 & _3269;
    assign _3273 = _3270 ? _3272 : _3259;
    assign _3263 = _891[2:2];
    assign _3264 = ~ _3263;
    assign _3261 = f_changed[2:2];
    assign _3260 = f_chg_now[2:2];
    assign _3262 = _3260 & _3261;
    assign _3265 = _3262 & _3264;
    assign _3275 = _3265 ? _3694 : _3273;
    assign _3256 = _386 == _1564;
    assign _3276 = _3256 ? _3275 : _3259;
    assign _44 = _3276;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3259 <= _1346;
        else
            _3259 <= _44;
    end
    assign _3650 = _891[2:2];
    assign _3652 = _3650 ? _3259 : _1346;
    assign _3293 = _3280 + _3694;
    assign _3289 = _3280 == _3730;
    assign _3290 = ~ _3289;
    assign _3287 = _891[3:3];
    assign _3291 = _3287 & _3290;
    assign _3294 = _3291 ? _3293 : _3280;
    assign _3284 = _891[3:3];
    assign _3285 = ~ _3284;
    assign _3282 = f_changed[3:3];
    assign _3281 = f_chg_now[3:3];
    assign _3283 = _3281 & _3282;
    assign _3286 = _3283 & _3285;
    assign _3296 = _3286 ? _3694 : _3294;
    assign _3277 = _386 == _1564;
    assign _3297 = _3277 ? _3296 : _3280;
    assign _45 = _3297;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3280 <= _1346;
        else
            _3280 <= _45;
    end
    assign _3647 = _891[3:3];
    assign _3649 = _3647 ? _3280 : _1346;
    assign _3653 = _3619 ? _3652 : _3649;
    assign _3661 = _3618 ? _3660 : _3653;
    assign _3314 = _3301 + _3694;
    assign _3310 = _3301 == _3730;
    assign _3311 = ~ _3310;
    assign _3308 = _891[4:4];
    assign _3312 = _3308 & _3311;
    assign _3315 = _3312 ? _3314 : _3301;
    assign _3305 = _891[4:4];
    assign _3306 = ~ _3305;
    assign _3303 = f_changed[4:4];
    assign _3302 = f_chg_now[4:4];
    assign _3304 = _3302 & _3303;
    assign _3307 = _3304 & _3306;
    assign _3317 = _3307 ? _3694 : _3315;
    assign _3298 = _386 == _1564;
    assign _3318 = _3298 ? _3317 : _3301;
    assign _46 = _3318;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3301 <= _1346;
        else
            _3301 <= _46;
    end
    assign _3642 = _891[4:4];
    assign _3644 = _3642 ? _3301 : _1346;
    assign _3335 = _3322 + _3694;
    assign _3331 = _3322 == _3730;
    assign _3332 = ~ _3331;
    assign _3329 = _891[5:5];
    assign _3333 = _3329 & _3332;
    assign _3336 = _3333 ? _3335 : _3322;
    assign _3326 = _891[5:5];
    assign _3327 = ~ _3326;
    assign _3324 = f_changed[5:5];
    assign _3323 = f_chg_now[5:5];
    assign _3325 = _3323 & _3324;
    assign _3328 = _3325 & _3327;
    assign _3338 = _3328 ? _3694 : _3336;
    assign _3319 = _386 == _1564;
    assign _3339 = _3319 ? _3338 : _3322;
    assign _47 = _3339;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3322 <= _1346;
        else
            _3322 <= _47;
    end
    assign _3639 = _891[5:5];
    assign _3641 = _3639 ? _3322 : _1346;
    assign _3645 = _3623 ? _3644 : _3641;
    assign _3356 = _3343 + _3694;
    assign _3352 = _3343 == _3730;
    assign _3353 = ~ _3352;
    assign _3350 = _891[6:6];
    assign _3354 = _3350 & _3353;
    assign _3357 = _3354 ? _3356 : _3343;
    assign _3347 = _891[6:6];
    assign _3348 = ~ _3347;
    assign _3345 = f_changed[6:6];
    assign _3344 = f_chg_now[6:6];
    assign _3346 = _3344 & _3345;
    assign _3349 = _3346 & _3348;
    assign _3359 = _3349 ? _3694 : _3357;
    assign _3340 = _386 == _1564;
    assign _3360 = _3340 ? _3359 : _3343;
    assign _48 = _3360;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3343 <= _1346;
        else
            _3343 <= _48;
    end
    assign _3635 = _891[6:6];
    assign _3637 = _3635 ? _3343 : _1346;
    assign _3377 = _3364 + _3694;
    assign _3373 = _3364 == _3730;
    assign _3374 = ~ _3373;
    assign _3371 = _891[7:7];
    assign _3375 = _3371 & _3374;
    assign _3378 = _3375 ? _3377 : _3364;
    assign _3368 = _891[7:7];
    assign _3369 = ~ _3368;
    assign _3366 = f_changed[7:7];
    assign _3365 = f_chg_now[7:7];
    assign _3367 = _3365 & _3366;
    assign _3370 = _3367 & _3369;
    assign _3380 = _3370 ? _3694 : _3378;
    assign _3361 = _386 == _1564;
    assign _3381 = _3361 ? _3380 : _3364;
    assign _49 = _3381;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3364 <= _1346;
        else
            _3364 <= _49;
    end
    assign _3632 = _891[7:7];
    assign _3634 = _3632 ? _3364 : _1346;
    assign _3638 = _3626 ? _3637 : _3634;
    assign _3646 = _3625 ? _3645 : _3638;
    assign _3662 = _3622 ? _3661 : _3646;
    assign _3627 = _920[7:7];
    assign _3626 = _920[6:6];
    assign _3628 = _3626 | _3627;
    assign _3624 = _920[5:5];
    assign _3623 = _920[4:4];
    assign _3625 = _3623 | _3624;
    assign _3629 = _3625 | _3628;
    assign _3620 = _920[3:3];
    assign _3619 = _920[2:2];
    assign _3621 = _3619 | _3620;
    assign _3617 = _920[1:1];
    assign _3616 = _920[0:0];
    assign _3618 = _3616 | _3617;
    assign _3622 = _3618 | _3621;
    assign _3630 = _3622 | _3629;
    assign _3663 = _3630 ? _3662 : _1346;
    assign _3400 = _3387 + _3694;
    assign _3396 = _3387 == _3730;
    assign _3397 = ~ _3396;
    assign _3394 = f_changed[0:0];
    assign _3398 = _3394 & _3397;
    assign _3401 = _3398 ? _3400 : _3387;
    assign _3391 = f_changed[0:0];
    assign _3392 = ~ _3391;
    assign _3390 = f_chg_now[0:0];
    assign _3393 = _3390 & _3392;
    assign _3403 = _3393 ? _3694 : _3401;
    assign _3384 = _386 == _1565;
    assign _3389 = _3384 ? _1346 : _3387;
    assign _3382 = _386 == _1564;
    assign _3404 = _3382 ? _3403 : _3389;
    assign _50 = _3404;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3387 <= _1346;
        else
            _3387 <= _50;
    end
    assign _3605 = f_watch[0:0];
    assign _3604 = f_changed[0:0];
    assign _3606 = _3604 & _3605;
    assign _3608 = _3606 ? _3387 : _1346;
    assign _3422 = _3409 + _3694;
    assign _3418 = _3409 == _3730;
    assign _3419 = ~ _3418;
    assign _3416 = f_changed[1:1];
    assign _3420 = _3416 & _3419;
    assign _3423 = _3420 ? _3422 : _3409;
    assign _3413 = f_changed[1:1];
    assign _3414 = ~ _3413;
    assign _3412 = f_chg_now[1:1];
    assign _3415 = _3412 & _3414;
    assign _3425 = _3415 ? _3694 : _3423;
    assign _3406 = _386 == _1565;
    assign _3411 = _3406 ? _1346 : _3409;
    assign _3405 = _386 == _1564;
    assign _3426 = _3405 ? _3425 : _3411;
    assign _51 = _3426;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3409 <= _1346;
        else
            _3409 <= _51;
    end
    assign _3600 = f_watch[1:1];
    assign _3599 = f_changed[1:1];
    assign _3601 = _3599 & _3600;
    assign _3603 = _3601 ? _3409 : _1346;
    assign _3609 = _3603 < _3608;
    assign _3610 = _3609 ? _3608 : _3603;
    assign _3444 = _3431 + _3694;
    assign _3440 = _3431 == _3730;
    assign _3441 = ~ _3440;
    assign _3438 = f_changed[2:2];
    assign _3442 = _3438 & _3441;
    assign _3445 = _3442 ? _3444 : _3431;
    assign _3435 = f_changed[2:2];
    assign _3436 = ~ _3435;
    assign _3434 = f_chg_now[2:2];
    assign _3437 = _3434 & _3436;
    assign _3447 = _3437 ? _3694 : _3445;
    assign _3428 = _386 == _1565;
    assign _3433 = _3428 ? _1346 : _3431;
    assign _3427 = _386 == _1564;
    assign _3448 = _3427 ? _3447 : _3433;
    assign _52 = _3448;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3431 <= _1346;
        else
            _3431 <= _52;
    end
    assign _3593 = f_watch[2:2];
    assign _3592 = f_changed[2:2];
    assign _3594 = _3592 & _3593;
    assign _3596 = _3594 ? _3431 : _1346;
    assign _3466 = _3453 + _3694;
    assign _3462 = _3453 == _3730;
    assign _3463 = ~ _3462;
    assign _3460 = f_changed[3:3];
    assign _3464 = _3460 & _3463;
    assign _3467 = _3464 ? _3466 : _3453;
    assign _3457 = f_changed[3:3];
    assign _3458 = ~ _3457;
    assign _3456 = f_chg_now[3:3];
    assign _3459 = _3456 & _3458;
    assign _3469 = _3459 ? _3694 : _3467;
    assign _3450 = _386 == _1565;
    assign _3455 = _3450 ? _1346 : _3453;
    assign _3449 = _386 == _1564;
    assign _3470 = _3449 ? _3469 : _3455;
    assign _53 = _3470;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3453 <= _1346;
        else
            _3453 <= _53;
    end
    assign _3588 = f_watch[3:3];
    assign _3587 = f_changed[3:3];
    assign _3589 = _3587 & _3588;
    assign _3591 = _3589 ? _3453 : _1346;
    assign _3597 = _3591 < _3596;
    assign _3598 = _3597 ? _3596 : _3591;
    assign _3611 = _3598 < _3610;
    assign _3612 = _3611 ? _3610 : _3598;
    assign _3488 = _3475 + _3694;
    assign _3484 = _3475 == _3730;
    assign _3485 = ~ _3484;
    assign _3482 = f_changed[4:4];
    assign _3486 = _3482 & _3485;
    assign _3489 = _3486 ? _3488 : _3475;
    assign _3479 = f_changed[4:4];
    assign _3480 = ~ _3479;
    assign _3478 = f_chg_now[4:4];
    assign _3481 = _3478 & _3480;
    assign _3491 = _3481 ? _3694 : _3489;
    assign _3472 = _386 == _1565;
    assign _3477 = _3472 ? _1346 : _3475;
    assign _3471 = _386 == _1564;
    assign _3492 = _3471 ? _3491 : _3477;
    assign _54 = _3492;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3475 <= _1346;
        else
            _3475 <= _54;
    end
    assign _3579 = f_watch[4:4];
    assign _3578 = f_changed[4:4];
    assign _3580 = _3578 & _3579;
    assign _3582 = _3580 ? _3475 : _1346;
    assign _3510 = _3497 + _3694;
    assign _3506 = _3497 == _3730;
    assign _3507 = ~ _3506;
    assign _3504 = f_changed[5:5];
    assign _3508 = _3504 & _3507;
    assign _3511 = _3508 ? _3510 : _3497;
    assign _3501 = f_changed[5:5];
    assign _3502 = ~ _3501;
    assign _3500 = f_chg_now[5:5];
    assign _3503 = _3500 & _3502;
    assign _3513 = _3503 ? _3694 : _3511;
    assign _3494 = _386 == _1565;
    assign _3499 = _3494 ? _1346 : _3497;
    assign _3493 = _386 == _1564;
    assign _3514 = _3493 ? _3513 : _3499;
    assign _55 = _3514;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3497 <= _1346;
        else
            _3497 <= _55;
    end
    assign _3574 = f_watch[5:5];
    assign _3573 = f_changed[5:5];
    assign _3575 = _3573 & _3574;
    assign _3577 = _3575 ? _3497 : _1346;
    assign _3583 = _3577 < _3582;
    assign _3584 = _3583 ? _3582 : _3577;
    assign _3532 = _3519 + _3694;
    assign _3528 = _3519 == _3730;
    assign _3529 = ~ _3528;
    assign _3526 = f_changed[6:6];
    assign _3530 = _3526 & _3529;
    assign _3533 = _3530 ? _3532 : _3519;
    assign _3523 = f_changed[6:6];
    assign _3524 = ~ _3523;
    assign _3522 = f_chg_now[6:6];
    assign _3525 = _3522 & _3524;
    assign _3535 = _3525 ? _3694 : _3533;
    assign _3516 = _386 == _1565;
    assign _3521 = _3516 ? _1346 : _3519;
    assign _3515 = _386 == _1564;
    assign _3536 = _3515 ? _3535 : _3521;
    assign _56 = _3536;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3519 <= _1346;
        else
            _3519 <= _56;
    end
    assign _3567 = f_watch[6:6];
    assign _3566 = f_changed[6:6];
    assign _3568 = _3566 & _3567;
    assign _3570 = _3568 ? _3519 : _1346;
    assign _3554 = _3541 + _3694;
    assign _3550 = _3541 == _3730;
    assign _3551 = ~ _3550;
    assign _3548 = f_changed[7:7];
    assign _3552 = _3548 & _3551;
    assign _3555 = _3552 ? _3554 : _3541;
    assign _3545 = f_changed[7:7];
    assign _3546 = ~ _3545;
    assign _3544 = f_chg_now[7:7];
    assign _3547 = _3544 & _3546;
    assign _3557 = _3547 ? _3694 : _3555;
    assign _3538 = _386 == _1565;
    assign _3543 = _3538 ? _1346 : _3541;
    assign _3537 = _386 == _1564;
    assign _3558 = _3537 ? _3557 : _3543;
    assign _57 = _3558;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3541 <= _1346;
        else
            _3541 <= _57;
    end
    assign _3562 = f_watch[7:7];
    assign _3561 = f_changed[7:7];
    assign _3563 = _3561 & _3562;
    assign _3565 = _3563 ? _3541 : _1346;
    assign _3571 = _3565 < _3570;
    assign _3572 = _3571 ? _3570 : _3565;
    assign _3585 = _3572 < _3584;
    assign _3586 = _3585 ? _3584 : _3572;
    assign _3613 = _3586 < _3612;
    assign _3614 = _3613 ? _3612 : _3586;
    assign _3615 = f_unexp_now ? _3614 : _1346;
    assign _3664 = f_amb_now ? _3663 : _3615;
    assign _3559 = ts_reg[2:0];
    assign _3665 = _3559 < _3664;
    assign _3668 = _3665 ? ts_hi_m1 : _3666;
    assign _3670 = { _3668,
                     _3669 };
    assign _3671 = { _3670,
                     _1493,
                     _2899,
                     _409 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3674 <= _3729;
        else
            _3674 <= _3671;
    end
    assign _58 = _3674;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3691 <= _3729;
        else
            if (_3690)
                _3691 <= _58;
    end
    assign _3684 = _3682 + _3694;
    assign _3685 = _3679 ? _3684 : _3682;
    assign _59 = _3685;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3682 <= _1346;
        else
            _3682 <= _59;
    end
    always @* begin
        case (_3682)
        0:
            _3734 = _3691;
        1:
            _3734 = _3697;
        2:
            _3734 = _3703;
        3:
            _3734 = _3709;
        4:
            _3734 = _3715;
        5:
            _3734 = _3721;
        6:
            _3734 = _3727;
        default:
            _3734 = _3733;
        endcase
    end
    assign _60 = _3734;
    assign _7842 = _60[7:0];
    assign _7841 = _1621[2:0];
    always @* begin
        case (_7841)
        0:
            _7848 = _7842;
        1:
            _7848 = _7843;
        2:
            _7848 = _7844;
        3:
            _7848 = _7845;
        4:
            _7848 = _7846;
        default:
            _7848 = _7847;
        endcase
    end
    assign _7850 = _112 ? _1573 : _7848;
    assign _7839 = _63[31:24];
    assign _7838 = _63[23:16];
    assign _7837 = _63[15:8];
    assign _62 = ram_cov_rdata;
    assign _3735 = ~ f_sweeping;
    assign _3736 = _1601 & _3735;
    assign _3738 = _3736 ? _62 : _1540;
    assign _63 = _3738;
    assign _7836 = _63[7:0];
    assign _7835 = _1621[1:0];
    always @* begin
        case (_7835)
        0:
            _7840 = _7836;
        1:
            _7840 = _7837;
        2:
            _7840 = _7838;
        default:
            _7840 = _7839;
        endcase
    end
    assign _7829 = 6'b000000;
    assign _7830 = { _7829,
                     _2071 };
    assign _7828 = { _1346,
                     _6155 };
    assign _7826 = _64[15:8];
    assign _64 = _3741;
    assign _7825 = _64[7:0];
    assign _65 = _763;
    assign _7823 = _66[23:20];
    assign _7824 = { _1700,
                     _7823 };
    assign _7821 = _66[19:12];
    assign _7819 = _66[11:8];
    assign _7820 = { _1700,
                     _7819 };
    assign _3742 = { _2107,
                     _2455 };
    assign _66 = _3742;
    assign _7817 = _66[7:0];
    assign _7816 = _73[39:32];
    assign _7815 = _73[31:24];
    assign _7814 = _73[23:16];
    assign _7813 = _73[15:8];
    assign _3778 = _3772 + _2702;
    assign _3774 = _3772 == _1571;
    assign _3775 = ~ _3774;
    assign _3766 = ~ g_rx_push_0;
    assign _3763 = _2431 == _1346;
    assign _3764 = ~ _3763;
    assign _3760 = _2140 | _803;
    assign _3757 = ~ _2394;
    assign _3758 = _3756 & _3757;
    assign _3759 = _3758 & _2144;
    assign _3761 = _3759 & _3760;
    assign _3765 = _3761 & _3764;
    assign _3767 = _3765 & _3766;
    assign _3753 = _3748 & _3752;
    assign _3768 = _3753 | _3767;
    assign _3769 = _3768 | _105;
    assign _3776 = _3769 & _3775;
    assign _3779 = _3776 ? _3778 : _3772;
    assign _3781 = _3745 ? _1573 : _3779;
    assign _67 = _3781;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3772 <= _1573;
        else
            _3772 <= _67;
    end
    assign _3820 = _3814 + _2702;
    assign _3816 = _3814 == _1571;
    assign _3817 = ~ _3816;
    assign _3808 = ~ g_rx_push;
    assign _3805 = _2046 == _1346;
    assign _3806 = ~ _3805;
    assign _3802 = _1752 | _817;
    assign _3799 = ~ _2009;
    assign _3800 = _3798 & _3799;
    assign _3801 = _3800 & _1756;
    assign _3803 = _3801 & _3802;
    assign _3807 = _3803 & _3806;
    assign _3809 = _3807 & _3808;
    assign _3752 = _3749 ? _3751 : _777;
    assign _3794 = _3791 & _3752;
    assign _3795 = _3793 | _3794;
    assign _3810 = _3795 | _3809;
    assign _3811 = _3810 | _104;
    assign _3818 = _3811 & _3817;
    assign _3821 = _3818 ? _3820 : _3814;
    assign _3823 = _3745 ? _1573 : _3821;
    assign _68 = _3823;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3814 <= _1573;
        else
            _3814 <= _68;
    end
    assign _3866 = _3860 + _2702;
    assign _3862 = _3860 == _1571;
    assign _3863 = ~ _3862;
    assign _3856 = _3853 & _777;
    assign _3857 = _3855 | _3856;
    assign _3864 = _3857 & _3863;
    assign _3867 = _3864 ? _3866 : _3860;
    assign _3869 = _3745 ? _1573 : _3867;
    assign _69 = _3869;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3860 <= _1573;
        else
            _3860 <= _69;
    end
    assign _3879 = _3873 + _2702;
    assign _3875 = _3873 == _1571;
    assign _3876 = ~ _3875;
    assign _3877 = _3870 & _3876;
    assign _3880 = _3877 ? _3879 : _3873;
    assign _3882 = _3745 ? _1573 : _3880;
    assign _70 = _3882;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3873 <= _1573;
        else
            _3873 <= _70;
    end
    assign _3911 = _3905 + _2702;
    assign _3907 = _3905 == _1571;
    assign _3908 = ~ _3907;
    assign _3909 = _3902 & _3908;
    assign _3912 = _3909 ? _3911 : _3905;
    assign _3896 = _1551[5:5];
    assign _3895 = _3893 == _1700;
    assign _3897 = _3895 ? _3896 : _1338;
    assign _3898 = _3891 ? _3897 : _1338;
    assign _71 = _3898;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3745 <= _1338;
        else
            _3745 <= _71;
    end
    assign _3914 = _3745 ? _1573 : _3912;
    assign _72 = _3914;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3905 <= _1573;
        else
            _3905 <= _72;
    end
    assign _3915 = { _3905,
                     _3873,
                     _3860,
                     _3814,
                     _3772 };
    assign _73 = _3915;
    assign _7812 = _73[7:0];
    assign _7811 = _1621[3:0];
    always @* begin
        case (_7811)
        0:
            _7832 = _7812;
        1:
            _7832 = _7813;
        2:
            _7832 = _7814;
        3:
            _7832 = _7815;
        4:
            _7832 = _7816;
        5:
            _7832 = _7817;
        6:
            _7832 = _7820;
        7:
            _7832 = _7821;
        8:
            _7832 = _7824;
        9:
            _7832 = _65;
        10:
            _7832 = _7825;
        11:
            _7832 = _7826;
        12:
            _7832 = _7828;
        13:
            _7832 = _7830;
        default:
            _7832 = _1573;
        endcase
    end
    assign _7808 = { _3000,
                     _823 };
    assign _74 = _1733;
    assign _7806 = { gnd,
                     _74 };
    assign _7805 = { _1346,
                     _2930 };
    assign _7802 = _2918[4:0];
    assign _7800 = _2918[5:5];
    assign _7803 = { _7800,
                     _2845,
                     _7802 };
    assign _7799 = 8'b01000000;
    assign _7798 = 8'b00100000;
    assign _7797 = 8'b00100100;
    assign _7796 = 8'b00000010;
    assign _3971 = 1'b1;
    assign _3933 = f_act_en & _3932;
    assign _3967 = _3933 & _3966;
    assign _3972 = _3967 ? _3971 : _3970;
    assign _3974 = _3918 ? _1338 : _3972;
    assign _75 = _3974;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3970 <= _1338;
        else
            _3970 <= _75;
    end
    assign _76 = _3970;
    assign _77 = f_sweeping;
    assign _78 = f_image_valid;
    assign _7795 = { _78,
                     _77,
                     _76,
                     _3000 };
    assign _3983 = _1621[3:0];
    assign _3985 = _3983 == _1694;
    assign _3986 = _3985 ? _1551 : _2731;
    assign _3987 = _3982 ? _3986 : _2731;
    assign _79 = _3987;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2731 <= _1573;
        else
            _2731 <= _79;
    end
    assign _3988 = _1621[3:0];
    assign _3990 = _3988 == _1697;
    assign _3991 = _3990 ? _1551 : _2734;
    assign _3992 = _3982 ? _3991 : _2734;
    assign _80 = _3992;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2734 <= _1573;
        else
            _2734 <= _80;
    end
    assign _3993 = _1621[3:0];
    assign _3995 = _3993 == _1700;
    assign _3996 = _3995 ? _1551 : _2737;
    assign _3997 = _3982 ? _3996 : _2737;
    assign _81 = _3997;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2737 <= _1573;
        else
            _2737 <= _81;
    end
    assign _7793 = _1621[3:0];
    always @* begin
        case (_7793)
        0:
            _7809 = _2737;
        1:
            _7809 = _2734;
        2:
            _7809 = _2731;
        3:
            _7809 = _7795;
        4:
            _7809 = _7796;
        5:
            _7809 = _7797;
        6:
            _7809 = _7798;
        7:
            _7809 = _7799;
        8:
            _7809 = _7460;
        9:
            _7809 = _7468;
        10:
            _7809 = _7476;
        11:
            _7809 = _7484;
        12:
            _7809 = _7803;
        13:
            _7809 = _7805;
        14:
            _7809 = _7806;
        default:
            _7809 = _7808;
        endcase
    end
    assign _7791 = _84[15:8];
    assign _4049 = _4047 ? _3694 : _4020;
    assign _4019 = f_lane0_out ? _3712 : _3700;
    assign _4020 = _4013 ? _4019 : _4016;
    assign _4050 = _2334 ? _4049 : _4020;
    assign _4052 = _3999 ? _1346 : _4050;
    assign _4054 = _3756 ? _1346 : _4052;
    assign _82 = _4054;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4016 <= _1346;
        else
            _4016 <= _82;
    end
    assign _4113 = { _803,
                     _806,
                     _809,
                     _812,
                     gnd,
                     _4016 };
    assign _4106 = _4104 ? _3694 : _4077;
    assign _4076 = f_lane1_out ? _3712 : _3700;
    assign _4077 = _4070 ? _4076 : _4073;
    assign _4107 = _1949 ? _4106 : _4077;
    assign _4109 = _4056 ? _1346 : _4107;
    assign _4111 = _3798 ? _1346 : _4109;
    assign _83 = _4111;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4073 <= _1346;
        else
            _4073 <= _83;
    end
    assign _4112 = { _817,
                     _820,
                     _830,
                     _837,
                     gnd,
                     _4073 };
    assign _4114 = { _4112,
                     _4113 };
    assign _84 = _4114;
    assign _7790 = _84[7:0];
    assign _7789 = _4120[23:16];
    assign _7788 = _4120[15:8];
    assign _4119 = 24'b000000000000000000000000;
    assign _4131 = _87[31:8];
    assign _4127 = _1621[3:0];
    assign _4129 = _4127 == _1676;
    assign _4125 = _1535 == _1346;
    assign _4123 = _1527 & _1532;
    assign _4126 = _4123 & _4125;
    assign _4130 = _4126 & _4129;
    assign _4132 = _4130 ? _4131 : _4120;
    assign _4133 = _4122 ? _4132 : _4120;
    assign _4134 = _4117 ? _4133 : _4120;
    assign _85 = _4134;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4120 <= _4119;
        else
            _4120 <= _85;
    end
    assign _7787 = _4120[7:0];
    assign _4135 = 32'b00000000000000000000000000000001;
    assign _4136 = ts_reg + _4135;
    assign _86 = _4136;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            ts_reg <= _1540;
        else
            ts_reg <= _86;
    end
    assign _87 = ts_reg;
    assign _7786 = _87[7:0];
    assign _88 = _1493;
    assign _7785 = { _2845,
                     _88 };
    assign _4209 = _4205 ? _4197 : _4208;
    assign _4211 = _3918 ? _1346 : _4209;
    assign _89 = _4211;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4208 <= _1346;
        else
            _4208 <= _89;
    end
    assign _90 = _4208;
    assign _4204 = ~ _4203;
    assign _4194 = _4142 ? _3694 : _3700;
    assign _4191 = _4166 ? _3706 : _3712;
    assign _4195 = _4158 ? _4194 : _4191;
    assign _4187 = _4175 ? _3718 : _3724;
    assign _4188 = _4180 ? _4187 : _3730;
    assign _4196 = _4171 ? _4195 : _4188;
    assign _4179 = _4178 & _3749;
    assign _4172 = _1637 | _1599;
    assign _4173 = _4172 | _4150;
    assign _4174 = _4173 | _1723;
    assign _4175 = f_sweeping & _4174;
    assign _4180 = _4175 | _4179;
    assign _4181 = _4180 | _1739;
    assign _4167 = f_image_valid & _2622;
    assign _4168 = ~ _4167;
    assign _4169 = _2607 & _4168;
    assign _4164 = _4161[1:1];
    assign _4165 = _4164 & _2527;
    assign _4219 = _1621[5:5];
    assign _4221 = _4219 == _1338;
    assign _4223 = _4221 ? _1564 : _2845;
    assign _4216 = _1621[5:5];
    assign _4218 = _4216 == _3971;
    assign _4225 = _4218 ? _1565 : _4223;
    assign _4226 = _4214 ? _4225 : _2845;
    assign _91 = _4226;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4161 <= _2845;
        else
            _4161 <= _91;
    end
    assign _4162 = _4161[0:0];
    assign _4163 = _4162 & _2501;
    assign _4166 = _4163 | _4165;
    assign _4170 = _4166 | _4169;
    assign _92 = _1489;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1557 <= _1338;
        else
            _1557 <= _92;
    end
    assign _4155 = _1489 | _1557;
    assign _4154 = _1599 & _1601;
    assign _4156 = _4154 & _4155;
    assign _4152 = ~ _1601;
    assign _4149 = _1535 == _3700;
    assign _4144 = _1519 == _1346;
    assign _4145 = _4117 & _4144;
    assign _4146 = _4145 & _1527;
    assign _4147 = _4146 & _1532;
    assign _4150 = _4147 & _4149;
    assign _1623 = 2'b11;
    assign _1622 = _1621[1:0];
    assign _1624 = _1622 == _1623;
    assign _4229 = _1624 ? _3971 : _1338;
    assign _1537 = _1535 == _3700;
    assign _1538 = _1534 & _1537;
    assign _4230 = _1538 ? _4229 : _1338;
    assign _93 = _4230;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1599 <= _1338;
        else
            _1599 <= _93;
    end
    assign _4151 = _1599 | _4150;
    assign _4153 = _4151 & _4152;
    assign _4157 = _4153 | _4156;
    assign _4141 = ~ _1601;
    assign _4140 = _1637 | _4139;
    assign _4142 = _4140 & _4141;
    assign _4158 = _4142 | _4157;
    assign _4171 = _4158 | _4170;
    assign _4182 = _4171 | _4181;
    assign _4197 = _4182 ? _4196 : _1346;
    assign _4199 = _4197 == _1346;
    assign _4200 = ~ _4199;
    assign _4205 = _4200 & _4204;
    assign _4237 = _4205 ? _3971 : _4203;
    assign _4233 = _1551[3:3];
    assign _4232 = _3893 == _1700;
    assign _4234 = _4232 ? _4233 : _1338;
    assign _4235 = _3891 ? _4234 : _1338;
    assign _94 = _4235;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3918 <= _1338;
        else
            _3918 <= _94;
    end
    assign _4239 = _3918 ? _1338 : _4237;
    assign _95 = _4239;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4203 <= _1338;
        else
            _4203 <= _95;
    end
    assign _96 = _4203;
    assign _97 = f_tx_empty;
    assign _98 = _1494;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1497 <= _1573;
        else
            _1497 <= _98;
    end
    assign _1494 = { _1493,
                     f_winner };
    assign _3900 = _1494 == _1497;
    assign _3901 = ~ _3900;
    assign _4240 = ~ _1489;
    assign _4241 = _1486 & _4240;
    assign _99 = _4241;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1489 <= _1338;
        else
            _1489 <= _99;
    end
    assign _1485 = _1484[2:2];
    assign _1486 = _1481 & _1485;
    assign _3899 = _1486 & _1489;
    assign _3902 = _3899 & _3901;
    assign _4243 = _3902 ? _3971 : _2908;
    assign _4245 = _2623 ? _1338 : _4243;
    assign _100 = _4245;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2908 <= _1338;
        else
            _2908 <= _100;
    end
    assign _101 = _2908;
    assign _3870 = _245 & _3192;
    assign _4250 = _3870 ? _3971 : _4248;
    assign _4252 = _2623 ? _1338 : _4250;
    assign _102 = _4252;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4248 <= _1338;
        else
            _4248 <= _102;
    end
    assign _103 = _4248;
    assign _4253 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4253;
    assign _104 = f_pkt_drop1;
    assign _4255 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4255;
    assign _105 = f_pkt_drop0;
    assign _4262 = _105 | _104;
    assign _4260 = _288 & _3751;
    assign _3854 = ~ _3853;
    assign _3847 = f_eng_wait & f_eng_push;
    assign _3855 = _3847 & _3854;
    assign _3792 = ~ _3791;
    assign _3788 = _3784 & _3787;
    assign _3793 = _3788 & _3792;
    assign _4257 = _3793 | _3855;
    assign _106 = _4257;
    assign _4258 = f_rx_push & _777;
    assign _4259 = _4258 | _106;
    assign _4261 = _4259 | _4260;
    assign _4263 = _4261 | _4262;
    assign _4265 = _4263 ? _3971 : _2905;
    assign _4267 = _2623 ? _1338 : _4265;
    assign _107 = _4267;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2905 <= _1338;
        else
            _2905 <= _107;
    end
    assign _108 = _2905;
    assign _7783 = { _108,
                     _103,
                     _101,
                     _97,
                     _96,
                     _90 };
    assign _4269 = _3893 == _1688;
    assign _4270 = _4269 ? _1551 : _2728;
    assign _4271 = _3891 ? _4270 : _2728;
    assign _109 = _4271;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2728 <= _1573;
        else
            _2728 <= _109;
    end
    assign _7782 = { _2845,
                     _2619 };
    assign _7780 = { _2845,
                     _2614 };
    assign _110 = f_in_fetch;
    assign _111 = _3751;
    assign _112 = _2937;
    assign _7777 = ~ _112;
    assign _113 = _2992;
    assign _7776 = ~ _113;
    assign _2869 = _500[60:60];
    assign _2870 = f_in_eval & _2869;
    assign _114 = _2870;
    assign _4281 = _2654[61:61];
    assign _4280 = _500[61:61];
    assign _4282 = _2086 ? _4281 : _4280;
    assign _4283 = f_entry_now & _4282;
    assign _4285 = _4283 ? _3971 : _2943;
    assign _4274 = _1551[2:2];
    assign _4273 = _3893 == _1700;
    assign _4275 = _4273 ? _4274 : _1338;
    assign _4276 = _3891 ? _4275 : _1338;
    assign _115 = _4276;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4279 <= _1338;
        else
            _4279 <= _115;
    end
    assign _4287 = _4279 ? _1338 : _4285;
    assign _4289 = _2623 ? _1338 : _4287;
    assign _116 = _4289;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2943 <= _1338;
        else
            _2943 <= _116;
    end
    assign _4306 = _118 + _1697;
    assign _4304 = _118 - _1697;
    assign _4307 = _3194 ? _4306 : _4304;
    assign _3678 = ~ _2937;
    assign _4295 = _1621[2:0];
    assign _4297 = _4295 == _3718;
    assign _4293 = _1535 == _3706;
    assign _4294 = _4291 & _4293;
    assign _4298 = _4294 & _4297;
    assign _4301 = _4298 ? _3971 : _1338;
    assign _117 = _4301;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3677 <= _1338;
        else
            _3677 <= _117;
    end
    assign _3679 = _3677 & _3678;
    assign _3192 = _118 == _1676;
    assign _3193 = ~ _3192;
    assign _3194 = _245 & _3193;
    assign _4302 = _3194 ^ _3679;
    assign _4308 = _4302 ? _4307 : _118;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4311 <= _1700;
        else
            _4311 <= _4308;
    end
    assign _118 = _4311;
    assign _2937 = _118 == _1700;
    assign _2938 = ~ _2937;
    assign _4315 = _1551[4:0];
    assign _4312 = _1621[3:0];
    assign _4314 = _4312 == _1661;
    assign _4316 = _4314 ? _4315 : _2930;
    assign _4317 = _3982 ? _4316 : _2930;
    assign _119 = _4317;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2930 <= _3000;
        else
            _2930 <= _119;
    end
    assign _2931 = { gnd,
                     _2930 };
    assign _2932 = _2931 < _289;
    assign _2933 = ~ _2932;
    assign _2927 = _2918[5:5];
    assign _2934 = _2927 & _2933;
    assign _4322 = _1551[4:0];
    assign _4321 = _1551[7:7];
    assign _4323 = { _4321,
                     _4322 };
    assign _4318 = _1621[3:0];
    assign _4320 = _4318 == _1664;
    assign _4324 = _4320 ? _4323 : _2918;
    assign _4325 = _3982 ? _4324 : _2918;
    assign _120 = _4325;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2918 <= _7829;
        else
            _2918 <= _120;
    end
    assign _2919 = _2918[4:0];
    assign _2921 = _2919 == _3000;
    assign _2923 = _2921 ? _3006 : _2919;
    assign _2924 = { gnd,
                     _2923 };
    assign _2925 = f_rx_rc < _2924;
    assign _2926 = ~ _2925;
    assign _2935 = _2926 | _2934;
    assign _2939 = _2935 | _2938;
    assign _2940 = _2939 | _2874;
    assign _2944 = _2940 | _2943;
    assign _121 = _2944;
    assign _4330 = f_policy == _1623;
    assign _4332 = _4330 ? _3971 : _2874;
    assign _4328 = f_policy == _2845;
    assign _4334 = _4328 ? _3971 : _4332;
    assign _4335 = f_viol_now ? _4334 : _2874;
    assign _4336 = _1481 ? _2874 : _4335;
    assign _4326 = _386 == _1565;
    assign _4337 = _4326 ? _4336 : _2874;
    assign _4339 = _2623 ? _1338 : _4337;
    assign _122 = _4339;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2874 <= _1338;
        else
            _2874 <= _122;
    end
    assign _123 = _2874;
    assign _7709 = f_entry_now ? _1565 : _386;
    assign _7705 = _7381 ? _1564 : _386;
    assign _7696 = f_policy == _1623;
    assign _7698 = _7696 ? _2845 : _386;
    assign _7695 = f_policy == _1565;
    assign _7700 = _7695 ? _1564 : _7698;
    assign _7694 = f_policy == _2845;
    assign _7702 = _7694 ? _2845 : _7700;
    assign _7703 = f_viol_now ? _7702 : _386;
    assign _1476 = f_chgmask3 & f_multi_eff;
    assign _1478 = _1476 == _1573;
    assign _1469 = _1424 == _1335;
    assign _1464 = 16'b0000000000000000;
    assign _1465 = _1424 == _1464;
    assign _1466 = _1465 & _1446;
    assign _1463 = _1386 == _1420;
    assign _1467 = _1463 | _1466;
    assign _1470 = _1385 ? _1469 : _1467;
    assign _1460 = _872[3:0];
    assign _1462 = _1460 == _1700;
    assign _1471 = _1462 | _1470;
    assign _1458 = _1424 == _1335;
    assign _1454 = _1424 == _1464;
    assign _1455 = _1454 & _1446;
    assign _1452 = _1386 == _1420;
    assign _1456 = _1452 | _1455;
    assign _1459 = _1385 ? _1458 : _1456;
    assign _1450 = _1404 == _1335;
    assign _1445 = { _1353,
                     f_adjage3 };
    assign _1446 = _1383 < _1445;
    assign _1443 = _1404 == _1464;
    assign _1447 = _1443 & _1446;
    assign _1441 = _1386 == _1401;
    assign _1448 = _1441 | _1447;
    assign _1451 = _1385 ? _1450 : _1448;
    assign _1440 = _914[104:103];
    always @* begin
        case (_1440)
        0:
            _1472 = vdd;
        1:
            _1472 = _1451;
        2:
            _1472 = _1459;
        default:
            _1472 = _1471;
        endcase
    end
    assign _1439 = ~ _845;
    assign _1473 = _1439 | _1472;
    assign _1424 = _914[57:42];
    assign _1426 = _1424 == _1335;
    assign _1419 = 17'b00000000000000000;
    assign _1414 = _1282[73:58];
    assign _1412 = _352[73:58];
    assign _1411 = _391[73:58];
    assign _1409 = f_beat_r == _3712;
    assign _1410 = f_in_fetch & _1409;
    assign _1413 = _1410 ? _1412 : _1411;
    assign _1415 = _461 ? _1414 : _1413;
    assign _1416 = { gnd,
                     _1415 };
    assign _1417 = _1416 + _1397;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1420 <= _1419;
        else
            _1420 <= _1417;
    end
    assign _1421 = _1420 < _1386;
    assign _1422 = ~ _1421;
    assign _1404 = _914[41:26];
    assign _1406 = _1404 == _1464;
    assign _1396 = 14'b00000000000000;
    assign _1397 = { _1396,
                     _1322 };
    assign _1393 = _1282[57:42];
    assign _1391 = _352[57:42];
    assign _1390 = _391[57:42];
    assign _1388 = f_beat_r == _3712;
    assign _1389 = f_in_fetch & _1388;
    assign _1392 = _1389 ? _1391 : _1390;
    assign _1394 = _461 ? _1393 : _1392;
    assign _1395 = { gnd,
                     _1394 };
    assign _1398 = _1395 + _1397;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1401 <= _1419;
        else
            _1401 <= _1398;
    end
    assign _1386 = { gnd,
                     _1383 };
    assign _1402 = _1386 < _1401;
    assign _1403 = ~ _1402;
    assign _1407 = _1403 | _1406;
    assign _1423 = _1407 & _1422;
    assign _1328 = _914[25:24];
    always @* begin
        case (_1328)
        0:
            _1383 = f_clk0;
        1:
            _1383 = _445;
        2:
            _1383 = _448;
        default:
            _1383 = _448;
        endcase
    end
    assign _1385 = _1383 == _1335;
    assign _1427 = _1385 ? _1426 : _1423;
    assign _1377 = f_changed_all & f_chgmask3;
    assign _1379 = _1377 == _1573;
    assign _1380 = ~ _1379;
    assign _1376 = f_chgmask3 == _1573;
    assign _1381 = _1376 | _1380;
    assign _1370 = _914[7:0];
    assign _1368 = _914[15:8];
    assign _1369 = _409 ^ _1368;
    assign _1371 = _1369 & _1370;
    assign _1373 = _1371 == _1573;
    assign _1374 = f_valid3 & _1373;
    assign _1382 = _1374 & _1381;
    assign _1428 = _1382 & _1427;
    assign _1438 = _1428 & _1437;
    assign _1474 = _1438 & _1473;
    assign _1475 = f_in_eval & _1474;
    assign _1479 = _1475 & _1478;
    assign f_fire3 = _1479 & _929;
    assign _894 = f_chgmask0 & f_multi_eff;
    assign _896 = _894 == _1573;
    assign _882 = _746 == _1335;
    assign _878 = _746 == _1464;
    assign _879 = _878 & _856;
    assign _876 = _453 == _742;
    assign _880 = _876 | _879;
    assign _883 = _451 ? _882 : _880;
    assign _873 = _872[3:0];
    assign _875 = _873 == _1700;
    assign _884 = _875 | _883;
    assign _868 = _746 == _1335;
    assign _864 = _746 == _1464;
    assign _865 = _864 & _856;
    assign _862 = _453 == _742;
    assign _866 = _862 | _865;
    assign _869 = _451 ? _868 : _866;
    assign _860 = _726 == _1335;
    assign _855 = { _1353,
                    f_adjage0 };
    assign _856 = _449 < _855;
    assign _850 = _726 == _1464;
    assign _857 = _850 & _856;
    assign _848 = _453 == _723;
    assign _858 = _848 | _857;
    assign _861 = _451 ? _860 : _858;
    assign _847 = _402[104:103];
    always @* begin
        case (_847)
        0:
            _885 = vdd;
        1:
            _885 = _861;
        2:
            _885 = _869;
        default:
            _885 = _884;
        endcase
    end
    assign _846 = ~ _845;
    assign _886 = _846 | _885;
    assign _746 = _402[57:42];
    assign _748 = _746 == _1335;
    assign _736 = f_shadow0[121:106];
    assign _734 = _352[121:106];
    assign _733 = _400[121:106];
    assign _731 = f_beat_r == _3694;
    assign _732 = f_in_fetch & _731;
    assign _735 = _732 ? _734 : _733;
    assign _737 = _461 ? _736 : _735;
    assign _738 = { gnd,
                    _737 };
    assign _739 = _738 + _719;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _742 <= _1419;
        else
            _742 <= _739;
    end
    assign _743 = _742 < _453;
    assign _744 = ~ _743;
    assign _726 = _402[41:26];
    assign _728 = _726 == _1464;
    assign _719 = { _1396,
                    _718 };
    assign _471 = f_shadow0[105:90];
    assign _466 = _352[105:90];
    assign _465 = _400[105:90];
    assign _463 = f_beat_r == _3694;
    assign _464 = f_in_fetch & _463;
    assign _467 = _464 ? _466 : _465;
    assign _472 = _461 ? _471 : _467;
    assign _473 = { gnd,
                    _472 };
    assign _720 = _473 + _719;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _723 <= _1419;
        else
            _723 <= _720;
    end
    assign _453 = { gnd,
                    _449 };
    assign _724 = _453 < _723;
    assign _725 = ~ _724;
    assign _729 = _725 | _728;
    assign _745 = _729 & _744;
    assign _439 = _402[25:24];
    always @* begin
        case (_439)
        0:
            _449 = f_clk0;
        1:
            _449 = _445;
        2:
            _449 = _448;
        default:
            _449 = _448;
        endcase
    end
    assign _451 = _449 == _1335;
    assign _749 = _451 ? _748 : _745;
    assign _433 = f_changed_all & f_chgmask0;
    assign _435 = _433 == _1573;
    assign _436 = ~ _435;
    assign _419 = f_chgmask0 == _1573;
    assign _437 = _419 | _436;
    assign _412 = _402[7:0];
    assign _410 = _402[15:8];
    assign _411 = _409 ^ _410;
    assign _413 = _411 & _412;
    assign _415 = _413 == _1573;
    assign _7439 = f_beat_r == _3712;
    assign _7440 = _7439 ? _352 : _391;
    assign _7431 = f_beat_r + _3694;
    assign _7433 = _2086 ? _1346 : _7431;
    assign _7427 = _7381 ? _1346 : f_beat_r;
    assign _7422 = f_policy == _1565;
    assign _7424 = _7422 ? _1346 : f_beat_r;
    assign _2892 = f_changed_all & f_watch;
    assign _2894 = _2892 == _1573;
    assign _2895 = ~ _2894;
    assign _2890 = ~ _1481;
    assign _2891 = f_in_eval & _2890;
    assign f_unexp_now = _2891 & _2895;
    assign _4343 = ~ f_amb_now;
    assign _4344 = _2889 & _4343;
    assign _4346 = _4344 ? _3971 : _4342;
    assign _4347 = _1481 ? _4342 : _4346;
    assign _4342 = f_act_en ? _1338 : _2887;
    assign _4340 = _386 == _1565;
    assign _4348 = _4340 ? _4347 : _4342;
    assign _124 = _4348;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2887 <= _1338;
        else
            _2887 <= _124;
    end
    assign _2888 = ~ _2887;
    assign _7416 = { _1353,
                     _5366 };
    assign _7412 = 16'b0000000000000001;
    assign _7413 = f_clk0 + _7412;
    assign _7409 = f_clk0 == _1335;
    assign _7410 = ~ _7409;
    assign _7411 = f_tick & _7410;
    assign _7414 = _7411 ? _7413 : f_clk0;
    assign _7406 = f_a_rst[0:0];
    assign _2635 = f_pf_got == _3706;
    assign _2636 = _2635 & f_pf_infl;
    assign _2633 = f_pf_got[2:2];
    assign _2637 = _2633 | _2636;
    assign _2085 = f_pf_loc == _1493;
    assign _4397 = _4396 ? _4392 : f_pf_loc;
    assign _125 = _4397;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pf_loc <= _7829;
        else
            f_pf_loc <= _125;
    end
    assign _4389 = _4371 ? _4350 : _4354;
    assign _4388 = _4374 ? _4359 : _4364;
    assign _4390 = _4385 ? _4389 : _4388;
    assign _4386 = _4374 | _4376;
    assign _4385 = _4371 | _4372;
    assign _4387 = _4385 | _4386;
    assign _4391 = _4387 ? _4390 : _4364;
    assign _4382 = _4353 ? _4350 : _4354;
    assign _4381 = _4362 ? _4359 : _4364;
    assign _4383 = _4378 ? _4382 : _4381;
    assign _4379 = _4362 | _4367;
    assign _4378 = _4353 | _4357;
    assign _4380 = _4378 | _4379;
    assign _4384 = _4380 ? _4383 : _4364;
    assign _1432 = _914[62:62];
    assign _1431 = _1429 == _1700;
    assign _1433 = _1431 & _1432;
    assign _1434 = _1433 & f_tx_last;
    assign _1435 = ~ _1434;
    assign _1429 = _914[61:58];
    always @* begin
        case (_1429)
        0:
            _1436 = _1435;
        1:
            _1436 = _765;
        2:
            _1436 = _769;
        3:
            _1436 = _773;
        4:
            _1436 = f_tx_empty;
        5:
            _1436 = _777;
        6:
            _1436 = f_flag6;
        7:
            _1436 = _798;
        8:
            _1436 = _803;
        9:
            _1436 = _806;
        10:
            _1436 = _809;
        11:
            _1436 = _812;
        12:
            _1436 = _817;
        13:
            _1436 = _820;
        14:
            _1436 = _834;
        default:
            _1436 = _837;
        endcase
    end
    assign _1437 = _1436 ^ _1432;
    assign _4376 = _4367 & _1437;
    assign _4374 = _4362 & _1216;
    assign _4372 = _4357 & _1050;
    assign _754 = _402[62:62];
    assign _753 = _751 == _1700;
    assign _755 = _753 & _754;
    assign _759 = _755 & f_tx_last;
    assign _760 = ~ _759;
    assign _751 = _402[61:58];
    always @* begin
        case (_751)
        0:
            _838 = _760;
        1:
            _838 = _765;
        2:
            _838 = _769;
        3:
            _838 = _773;
        4:
            _838 = f_tx_empty;
        5:
            _838 = _777;
        6:
            _838 = f_flag6;
        7:
            _838 = _798;
        8:
            _838 = _803;
        9:
            _838 = _806;
        10:
            _838 = _809;
        11:
            _838 = _812;
        12:
            _838 = _817;
        13:
            _838 = _820;
        14:
            _838 = _834;
        default:
            _838 = _837;
        endcase
    end
    assign _839 = _838 ^ _754;
    assign _4371 = _4353 & _839;
    assign _4373 = _4371 | _4372;
    assign _4375 = _4373 | _4374;
    assign _4377 = _4375 | _4376;
    assign _4392 = _4377 ? _4391 : _4384;
    assign _4393 = _4392 == f_pf_loc;
    assign _4394 = ~ _4393;
    assign _4370 = ~ f_pf_on;
    assign _4395 = _4370 | _4394;
    assign _4365 = _4364 == _1493;
    assign _4366 = ~ _4365;
    assign _4367 = f_valid3 & _4366;
    assign _4360 = _4359 == _1493;
    assign _4361 = ~ _4360;
    assign _4362 = f_valid2 & _4361;
    assign _4355 = _4354 == _1493;
    assign _4356 = ~ _4355;
    assign _4357 = f_valid1 & _4356;
    assign _4364 = _914[110:105];
    assign _4359 = _908[110:105];
    assign _4354 = _902[110:105];
    assign _1258 = f_chgmask2 & f_multi_eff;
    assign _1260 = _1258 == _1573;
    assign _1251 = _1203 == _1335;
    assign _1247 = _1203 == _1464;
    assign _1248 = _1247 & _1228;
    assign _1245 = _1116 == _1199;
    assign _1249 = _1245 | _1248;
    assign _1252 = _1115 ? _1251 : _1249;
    assign _1242 = _872[3:0];
    assign _1244 = _1242 == _1700;
    assign _1253 = _1244 | _1252;
    assign _1240 = _1203 == _1335;
    assign _1236 = _1203 == _1464;
    assign _1237 = _1236 & _1228;
    assign _1234 = _1116 == _1199;
    assign _1238 = _1234 | _1237;
    assign _1241 = _1115 ? _1240 : _1238;
    assign _1232 = _1183 == _1335;
    assign _1227 = { _1353,
                     f_adjage2 };
    assign _1228 = _1113 < _1227;
    assign _1222 = _1183 == _1464;
    assign _1229 = _1222 & _1228;
    assign _1220 = _1116 == _1180;
    assign _1230 = _1220 | _1229;
    assign _1233 = _1115 ? _1232 : _1230;
    assign _1219 = _908[104:103];
    always @* begin
        case (_1219)
        0:
            _1254 = vdd;
        1:
            _1254 = _1233;
        2:
            _1254 = _1241;
        default:
            _1254 = _1253;
        endcase
    end
    assign _1218 = ~ _845;
    assign _1255 = _1218 | _1254;
    assign _1211 = _908[62:62];
    assign _1210 = _1208 == _1700;
    assign _1212 = _1210 & _1211;
    assign _1213 = _1212 & f_tx_last;
    assign _1214 = ~ _1213;
    assign _1208 = _908[61:58];
    always @* begin
        case (_1208)
        0:
            _1215 = _1214;
        1:
            _1215 = _765;
        2:
            _1215 = _769;
        3:
            _1215 = _773;
        4:
            _1215 = f_tx_empty;
        5:
            _1215 = _777;
        6:
            _1215 = f_flag6;
        7:
            _1215 = _798;
        8:
            _1215 = _803;
        9:
            _1215 = _806;
        10:
            _1215 = _809;
        11:
            _1215 = _812;
        12:
            _1215 = _817;
        13:
            _1215 = _820;
        14:
            _1215 = _834;
        default:
            _1215 = _837;
        endcase
    end
    assign _1216 = _1215 ^ _1211;
    assign _1203 = _908[57:42];
    assign _1205 = _1203 == _1335;
    assign _1193 = f_shadow2[89:74];
    assign _1191 = _352[89:74];
    assign _1190 = _394[89:74];
    assign _1188 = f_beat_r == _3706;
    assign _1189 = f_in_fetch & _1188;
    assign _1192 = _1189 ? _1191 : _1190;
    assign _1194 = _461 ? _1193 : _1192;
    assign _1195 = { gnd,
                     _1194 };
    assign _1196 = _1195 + _1176;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1199 <= _1419;
        else
            _1199 <= _1196;
    end
    assign _1200 = _1199 < _1116;
    assign _1201 = ~ _1200;
    assign _1183 = _908[41:26];
    assign _1185 = _1183 == _1464;
    assign _1176 = { _1396,
                     _1175 };
    assign _1126 = f_shadow2[73:58];
    assign _1121 = _352[73:58];
    assign _1120 = _394[73:58];
    assign _1118 = f_beat_r == _3706;
    assign _1119 = f_in_fetch & _1118;
    assign _1122 = _1119 ? _1121 : _1120;
    assign _1127 = _461 ? _1126 : _1122;
    assign _1128 = { gnd,
                     _1127 };
    assign _1177 = _1128 + _1176;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1180 <= _1419;
        else
            _1180 <= _1177;
    end
    assign _1116 = { gnd,
                     _1113 };
    assign _1181 = _1116 < _1180;
    assign _1182 = ~ _1181;
    assign _1186 = _1182 | _1185;
    assign _1202 = _1186 & _1201;
    assign _1112 = _908[25:24];
    always @* begin
        case (_1112)
        0:
            _1113 = f_clk0;
        1:
            _1113 = _445;
        2:
            _1113 = _448;
        default:
            _1113 = _448;
        endcase
    end
    assign _1115 = _1113 == _1335;
    assign _1206 = _1115 ? _1205 : _1202;
    assign _1106 = f_changed_all & f_chgmask2;
    assign _1108 = _1106 == _1573;
    assign _1109 = ~ _1108;
    assign _1105 = f_chgmask2 == _1573;
    assign _1110 = _1105 | _1109;
    assign _1099 = _908[7:0];
    assign _1097 = _908[15:8];
    assign _1098 = _409 ^ _1097;
    assign _1100 = _1098 & _1099;
    assign _1102 = _1100 == _1573;
    assign _1103 = f_valid2 & _1102;
    assign _1111 = _1103 & _1110;
    assign _1207 = _1111 & _1206;
    assign _1217 = _1207 & _1216;
    assign _1256 = _1217 & _1255;
    assign _1257 = f_in_eval & _1256;
    assign _1261 = _1257 & _1260;
    assign f_fire2 = _1261 & _929;
    assign _1265 = f_fire2 ? _1565 : _1623;
    assign _928 = f_policy == _1564;
    assign f_valid3 = _914[111:111];
    assign _918 = f_valid3 ? f_chgmask3 : _1573;
    assign f_valid2 = _908[111:111];
    assign _912 = f_valid2 ? f_chgmask2 : _1573;
    assign _906 = f_valid1 ? f_chgmask1 : _1573;
    assign _900 = f_valid0 ? f_chgmask0 : _1573;
    assign _901 = f_watch | _900;
    assign _907 = _901 | _906;
    assign _913 = _907 | _912;
    assign f_relevant = _913 | _918;
    assign _920 = f_multi_eff & f_relevant;
    assign _922 = _920 == _1573;
    assign _923 = ~ _922;
    assign f_amb_now = f_in_eval & _923;
    assign _925 = ~ f_amb_now;
    assign _929 = _925 | _928;
    assign _892 = f_changed & f_chg_now;
    assign _4402 = f_changed & f_chg_now;
    assign _4403 = _891 | _4402;
    assign _4399 = _386 == _1565;
    assign _4401 = _4399 ? _1573 : _891;
    assign _4398 = _386 == _1564;
    assign _4404 = _4398 ? _4403 : _4401;
    assign _4406 = _2623 ? _1573 : _4404;
    assign _126 = _4406;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _891 <= _1573;
        else
            _891 <= _126;
    end
    assign f_multi_eff = _891 | _892;
    assign _1092 = f_chgmask1 & f_multi_eff;
    assign _1094 = _1092 == _1573;
    assign _1085 = _1037 == _1335;
    assign _1081 = _1037 == _1464;
    assign _1082 = _1081 & _1062;
    assign _1079 = _950 == _1033;
    assign _1083 = _1079 | _1082;
    assign _1086 = _949 ? _1085 : _1083;
    assign _870 = 16'b1010110011100001;
    assign _4411 = _872[10:10];
    assign _4410 = _872[12:12];
    assign _4412 = _4410 ^ _4411;
    assign _4409 = _872[13:13];
    assign _4413 = _4409 ^ _4412;
    assign _4408 = _872[15:15];
    assign _4414 = _4408 ^ _4413;
    assign _4407 = _872[14:0];
    assign _4415 = { _4407,
                     _4414 };
    assign _127 = _4415;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _872 <= _870;
        else
            _872 <= _127;
    end
    assign _1076 = _872[3:0];
    assign _1078 = _1076 == _1700;
    assign _1087 = _1078 | _1086;
    assign _1074 = _1037 == _1335;
    assign _1070 = _1037 == _1464;
    assign _1071 = _1070 & _1062;
    assign _1068 = _950 == _1033;
    assign _1072 = _1068 | _1071;
    assign _1075 = _949 ? _1074 : _1072;
    assign _1066 = _1017 == _1335;
    assign _1061 = { _1353,
                     f_adjage1 };
    assign _1062 = _947 < _1061;
    assign _1056 = _1017 == _1464;
    assign _1063 = _1056 & _1062;
    assign _1054 = _950 == _1014;
    assign _1064 = _1054 | _1063;
    assign _1067 = _949 ? _1066 : _1064;
    assign _1053 = _902[104:103];
    always @* begin
        case (_1053)
        0:
            _1088 = vdd;
        1:
            _1088 = _1067;
        2:
            _1088 = _1075;
        default:
            _1088 = _1087;
        endcase
    end
    assign _4416 = _1484[1:0];
    assign _4417 = _2623 ? _4416 : _843;
    assign _128 = _4417;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _843 <= _2845;
        else
            _843 <= _128;
    end
    assign _845 = _843 == _1565;
    assign _1052 = ~ _845;
    assign _1089 = _1052 | _1088;
    assign _4421 = _4104 ? _3971 : _4419;
    assign _4419 = _4070 ? _3971 : _837;
    assign _4422 = _1949 ? _4421 : _4419;
    assign _4424 = _4056 ? _1338 : _4422;
    assign _4426 = _3798 ? _1338 : _4424;
    assign _129 = _4426;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _837 <= _1338;
        else
            _837 <= _129;
    end
    assign _4930 = _4445[7:0];
    assign _4931 = _4930 == _4729;
    assign _4896 = _4445[7:0];
    assign _4897 = _4896 + _4729;
    assign _4898 = { _1573,
                     _4897 };
    assign _4892 = 16'b1010000000000001;
    assign _4890 = _4884[15:1];
    assign _4891 = { _1338,
                     _4890 };
    assign _4893 = _4891 ^ _4892;
    assign _4887 = _4884[15:1];
    assign _4888 = { _1338,
                     _4887 };
    assign _4880 = _4874[15:1];
    assign _4881 = { _1338,
                     _4880 };
    assign _4883 = _4881 ^ _4892;
    assign _4877 = _4874[15:1];
    assign _4878 = { _1338,
                     _4877 };
    assign _4870 = _4864[15:1];
    assign _4871 = { _1338,
                     _4870 };
    assign _4873 = _4871 ^ _4892;
    assign _4867 = _4864[15:1];
    assign _4868 = { _1338,
                     _4867 };
    assign _4860 = _4854[15:1];
    assign _4861 = { _1338,
                     _4860 };
    assign _4863 = _4861 ^ _4892;
    assign _4857 = _4854[15:1];
    assign _4858 = { _1338,
                     _4857 };
    assign _4850 = _4844[15:1];
    assign _4851 = { _1338,
                     _4850 };
    assign _4853 = _4851 ^ _4892;
    assign _4847 = _4844[15:1];
    assign _4848 = { _1338,
                     _4847 };
    assign _4840 = _4834[15:1];
    assign _4841 = { _1338,
                     _4840 };
    assign _4843 = _4841 ^ _4892;
    assign _4837 = _4834[15:1];
    assign _4838 = { _1338,
                     _4837 };
    assign _4830 = _4824[15:1];
    assign _4831 = { _1338,
                     _4830 };
    assign _4833 = _4831 ^ _4892;
    assign _4827 = _4824[15:1];
    assign _4828 = { _1338,
                     _4827 };
    assign _4820 = _4814[15:1];
    assign _4821 = { _1338,
                     _4820 };
    assign _4823 = _4821 ^ _4892;
    assign _4817 = _4814[15:1];
    assign _4818 = { _1338,
                     _4817 };
    assign _4813 = { _1573,
                     _4729 };
    assign _4814 = _4445 ^ _4813;
    assign _4815 = _4814[0:0];
    assign _4824 = _4815 ? _4823 : _4818;
    assign _4825 = _4824[0:0];
    assign _4834 = _4825 ? _4833 : _4828;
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
    assign _4808 = 8'b00000111;
    assign _4805 = _4800[6:0];
    assign _4807 = { _4805,
                     _1338 };
    assign _4809 = _4807 ^ _4808;
    assign _4802 = _4800[6:0];
    assign _4804 = { _4802,
                     _1338 };
    assign _4795 = _4790[6:0];
    assign _4797 = { _4795,
                     _1338 };
    assign _4799 = _4797 ^ _4808;
    assign _4792 = _4790[6:0];
    assign _4794 = { _4792,
                     _1338 };
    assign _4785 = _4780[6:0];
    assign _4787 = { _4785,
                     _1338 };
    assign _4789 = _4787 ^ _4808;
    assign _4782 = _4780[6:0];
    assign _4784 = { _4782,
                     _1338 };
    assign _4775 = _4770[6:0];
    assign _4777 = { _4775,
                     _1338 };
    assign _4779 = _4777 ^ _4808;
    assign _4772 = _4770[6:0];
    assign _4774 = { _4772,
                     _1338 };
    assign _4765 = _4760[6:0];
    assign _4767 = { _4765,
                     _1338 };
    assign _4769 = _4767 ^ _4808;
    assign _4762 = _4760[6:0];
    assign _4764 = { _4762,
                     _1338 };
    assign _4755 = _4750[6:0];
    assign _4757 = { _4755,
                     _1338 };
    assign _4759 = _4757 ^ _4808;
    assign _4752 = _4750[6:0];
    assign _4754 = { _4752,
                     _1338 };
    assign _4745 = _4740[6:0];
    assign _4747 = { _4745,
                     _1338 };
    assign _4749 = _4747 ^ _4808;
    assign _4742 = _4740[6:0];
    assign _4744 = { _4742,
                     _1338 };
    assign _4735 = _4730[6:0];
    assign _4737 = { _4735,
                     _1338 };
    assign _4739 = _4737 ^ _4808;
    assign _4732 = _4730[6:0];
    assign _4734 = { _4732,
                     _1338 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4728 <= _1573;
        else
            _4728 <= _4725;
    end
    assign _4448 = _823[2:2];
    assign _4729 = _4448 ? _4728 : f_eng_d;
    assign _4447 = _4445[7:0];
    assign _4730 = _4447 ^ _4729;
    assign _4731 = _4730[7:7];
    assign _4740 = _4731 ? _4739 : _4734;
    assign _4741 = _4740[7:7];
    assign _4750 = _4741 ? _4749 : _4744;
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
    assign _4811 = { _1573,
                     _4810 };
    assign _4441 = _4427 == _1565;
    assign _4444 = _4441 ? _1335 : _1464;
    assign _4902 = _4427 == _2845;
    assign _4904 = _4902 ? _1464 : _4444;
    assign _4900 = _4436 ? _4899 : _3741;
    assign _4905 = _4430 ? _4904 : _4900;
    assign _130 = _4905;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3741 <= _1464;
        else
            _3741 <= _130;
    end
    assign _4921 = _4436 ? _1338 : _4439;
    assign _4917 = f_w_rx_pin[2:2];
    assign _4915 = f_w_rx_op == _2845;
    assign _4916 = _1481 & _4915;
    assign _4918 = _4916 & _4917;
    assign _4913 = _4912 | _246;
    assign _4919 = _4913 | _4918;
    assign _4923 = _4919 ? _3971 : _4921;
    assign _4925 = _4430 ? _1338 : _4923;
    assign _131 = _4925;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4439 <= _1338;
        else
            _4439 <= _131;
    end
    assign _4445 = _4439 ? _4444 : _3741;
    always @* begin
        case (_4427)
        0:
            _4899 = _4445;
        1:
            _4899 = _4811;
        2:
            _4899 = _4894;
        default:
            _4899 = _4898;
        endcase
    end
    assign _4929 = _4899 == _1464;
    assign _4927 = _4427 == _1623;
    assign _4932 = _4927 ? _4931 : _4929;
    assign _4432 = f_act_en & _3932;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4435 <= _1338;
        else
            _4435 <= _4432;
    end
    assign _4431 = _823[2:2];
    assign _4436 = _4431 ? _4435 : f_eng_push;
    assign _4933 = _4436 ? _4932 : _833;
    assign _4427 = _823[1:0];
    assign _4429 = _4427 == _2845;
    assign _4430 = _2623 | _4429;
    assign _4935 = _4430 ? _1338 : _4933;
    assign _132 = _4935;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _833 <= _1338;
        else
            _833 <= _132;
    end
    assign _4950 = _4942 ^ _4949;
    assign _4958 = _4950 & _4957;
    assign _4960 = _4958 == _1464;
    assign _4937 = ~ _4936;
    assign _4961 = _4937 & _4960;
    assign _4963 = _4961 ? _3971 : _830;
    assign _4964 = _1963 ? _4963 : _830;
    assign _4965 = _4104 ? _830 : _4964;
    assign _4966 = _1949 ? _4965 : _830;
    assign _4968 = _4056 ? _1338 : _4966;
    assign _4970 = _3798 ? _1338 : _4968;
    assign _133 = _4970;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _830 <= _1338;
        else
            _830 <= _133;
    end
    assign _4974 = _1551[2:0];
    assign _4971 = _1621[3:0];
    assign _4973 = _4971 == _1655;
    assign _4975 = _4973 ? _4974 : _823;
    assign _4976 = _3982 ? _4975 : _823;
    assign _134 = _4976;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _823 <= _1346;
        else
            _823 <= _134;
    end
    assign _824 = _823[1:0];
    assign _826 = _824 == _2845;
    assign _827 = ~ _826;
    assign _834 = _827 ? _833 : _830;
    assign _4984 = _325[1:1];
    assign _4985 = ~ _4984;
    assign _4980 = _1621[4:0];
    assign _4982 = _4980 == _3108;
    assign _4977 = _1621[5:5];
    assign _4979 = _4977 == _3971;
    assign _4983 = _4979 & _4982;
    assign _4986 = _4983 & _4985;
    assign _4987 = _4986 ? _1551 : _4956;
    assign _4988 = _4214 ? _4987 : _4956;
    assign _135 = _4988;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4956 <= _1573;
        else
            _4956 <= _135;
    end
    assign _4996 = _325[1:1];
    assign _4997 = ~ _4996;
    assign _4992 = _1621[4:0];
    assign _4994 = _4992 == _3114;
    assign _4989 = _1621[5:5];
    assign _4991 = _4989 == _3971;
    assign _4995 = _4991 & _4994;
    assign _4998 = _4995 & _4997;
    assign _4999 = _4998 ? _1551 : _4953;
    assign _5000 = _4214 ? _4999 : _4953;
    assign _136 = _5000;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4953 <= _1573;
        else
            _4953 <= _136;
    end
    assign _4957 = { _4953,
                     _4956 };
    assign _5008 = _325[1:1];
    assign _5009 = ~ _5008;
    assign _5004 = _1621[4:0];
    assign _5006 = _5004 == _3096;
    assign _5001 = _1621[5:5];
    assign _5003 = _5001 == _3971;
    assign _5007 = _5003 & _5006;
    assign _5010 = _5007 & _5009;
    assign _5011 = _5010 ? _1551 : _4948;
    assign _5012 = _4214 ? _5011 : _4948;
    assign _137 = _5012;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4948 <= _1573;
        else
            _4948 <= _137;
    end
    assign _5020 = _325[1:1];
    assign _5021 = ~ _5020;
    assign _5016 = _1621[4:0];
    assign _5018 = _5016 == _3102;
    assign _5013 = _1621[5:5];
    assign _5015 = _5013 == _3971;
    assign _5019 = _5015 & _5018;
    assign _5022 = _5019 & _5021;
    assign _5023 = _5022 ? _1551 : _4945;
    assign _5024 = _4214 ? _5023 : _4945;
    assign _138 = _5024;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4945 <= _1573;
        else
            _4945 <= _138;
    end
    assign _4949 = { _4945,
                     _4948 };
    assign _5063 = g_crc_0[31:16];
    assign _5064 = _5063 ^ _4949;
    assign _5065 = _5064 & _4957;
    assign _5067 = _5065 == _1464;
    assign _5038 = _4095 == _5037;
    assign _5039 = ~ _5038;
    assign _5041 = _5031 ? _5040 : g_crc_bad;
    assign _5042 = _1963 ? _5041 : g_crc_bad;
    assign _5043 = _4104 ? g_crc_bad : _5042;
    assign _5044 = _1949 ? _5043 : g_crc_bad;
    assign _5046 = _4056 ? _1338 : _5044;
    assign _139 = _5046;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_crc_bad <= _1338;
        else
            g_crc_bad <= _139;
    end
    assign _5040 = g_crc_bad | _5039;
    assign _5057 = ~ _5040;
    assign _5055 = 6'b000001;
    assign _5056 = g_left_0 == _5055;
    assign _5058 = _5056 ? _5057 : _820;
    assign _5059 = _5031 ? _5058 : _820;
    assign _5060 = _1963 ? _5059 : _820;
    assign _5061 = _4104 ? _820 : _5060;
    assign _5062 = _1949 ? _5061 : _820;
    assign _5050 = ~ _3798;
    assign _5048 = ~ _4056;
    assign _5047 = g_rx_push & _4936;
    assign _5049 = _5047 & _5048;
    assign _5051 = _5049 & _5050;
    assign _140 = _5051;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_resid_chk <= _1338;
        else
            g_resid_chk <= _140;
    end
    assign _5068 = g_resid_chk ? _5067 : _5062;
    assign _5070 = _4056 ? _1338 : _5068;
    assign _5072 = _3798 ? _1338 : _5070;
    assign _141 = _5072;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _820 <= _1338;
        else
            _820 <= _141;
    end
    assign _5076 = _4047 ? _3971 : _5074;
    assign _5074 = _4013 ? _3971 : _812;
    assign _5077 = _2334 ? _5076 : _5074;
    assign _5079 = _3999 ? _1338 : _5077;
    assign _5081 = _3756 ? _1338 : _5079;
    assign _142 = _5081;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _812 <= _1338;
        else
            _812 <= _142;
    end
    assign _5096 = _5088 ^ _5095;
    assign _5104 = _5096 & _5103;
    assign _5106 = _5104 == _1464;
    assign _5083 = ~ _5082;
    assign _5107 = _5083 & _5106;
    assign _5109 = _5107 ? _3971 : _809;
    assign _5110 = _2348 ? _5109 : _809;
    assign _5111 = _4047 ? _809 : _5110;
    assign _5112 = _2334 ? _5111 : _809;
    assign _5114 = _3999 ? _1338 : _5112;
    assign _5116 = _3756 ? _1338 : _5114;
    assign _143 = _5116;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _809 <= _1338;
        else
            _809 <= _143;
    end
    assign _5124 = _325[0:0];
    assign _5125 = ~ _5124;
    assign _5120 = _1621[4:0];
    assign _5122 = _5120 == _3108;
    assign _5117 = _1621[5:5];
    assign _5119 = _5117 == _1338;
    assign _5123 = _5119 & _5122;
    assign _5126 = _5123 & _5125;
    assign _5127 = _5126 ? _1551 : _5102;
    assign _5128 = _4214 ? _5127 : _5102;
    assign _144 = _5128;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5102 <= _1573;
        else
            _5102 <= _144;
    end
    assign _5136 = _325[0:0];
    assign _5137 = ~ _5136;
    assign _5132 = _1621[4:0];
    assign _5134 = _5132 == _3114;
    assign _5129 = _1621[5:5];
    assign _5131 = _5129 == _1338;
    assign _5135 = _5131 & _5134;
    assign _5138 = _5135 & _5137;
    assign _5139 = _5138 ? _1551 : _5099;
    assign _5140 = _4214 ? _5139 : _5099;
    assign _145 = _5140;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5099 <= _1573;
        else
            _5099 <= _145;
    end
    assign _5103 = { _5099,
                     _5102 };
    assign _5148 = _325[0:0];
    assign _5149 = ~ _5148;
    assign _5144 = _1621[4:0];
    assign _5146 = _5144 == _3096;
    assign _5141 = _1621[5:5];
    assign _5143 = _5141 == _1338;
    assign _5147 = _5143 & _5146;
    assign _5150 = _5147 & _5149;
    assign _5151 = _5150 ? _1551 : _5094;
    assign _5152 = _4214 ? _5151 : _5094;
    assign _146 = _5152;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5094 <= _1573;
        else
            _5094 <= _146;
    end
    assign _5160 = _325[0:0];
    assign _5161 = ~ _5160;
    assign _5156 = _1621[4:0];
    assign _5158 = _5156 == _3102;
    assign _5153 = _1621[5:5];
    assign _5155 = _5153 == _1338;
    assign _5159 = _5155 & _5158;
    assign _5162 = _5159 & _5161;
    assign _5163 = _5162 ? _1551 : _5091;
    assign _5164 = _4214 ? _5163 : _5091;
    assign _147 = _5164;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5091 <= _1573;
        else
            _5091 <= _147;
    end
    assign _5095 = { _5091,
                     _5094 };
    assign _5203 = g_crc[31:16];
    assign _5204 = _5203 ^ _5095;
    assign _5205 = _5204 & _5103;
    assign _5207 = _5205 == _1464;
    assign _5178 = _4038 == _5177;
    assign _5179 = ~ _5178;
    assign _5181 = _5171 ? _5180 : g_crc_bad_0;
    assign _5182 = _2348 ? _5181 : g_crc_bad_0;
    assign _5183 = _4047 ? g_crc_bad_0 : _5182;
    assign _5184 = _2334 ? _5183 : g_crc_bad_0;
    assign _5186 = _3999 ? _1338 : _5184;
    assign _148 = _5186;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_crc_bad_0 <= _1338;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5180 = g_crc_bad_0 | _5179;
    assign _5197 = ~ _5180;
    assign _5196 = g_left == _5055;
    assign _5198 = _5196 ? _5197 : _806;
    assign _5199 = _5171 ? _5198 : _806;
    assign _5200 = _2348 ? _5199 : _806;
    assign _5201 = _4047 ? _806 : _5200;
    assign _5202 = _2334 ? _5201 : _806;
    assign _5190 = ~ _3756;
    assign _5188 = ~ _3999;
    assign _5187 = g_rx_push_0 & _5082;
    assign _5189 = _5187 & _5188;
    assign _5191 = _5189 & _5190;
    assign _149 = _5191;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_resid_chk_0 <= _1338;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5208 = g_resid_chk_0 ? _5207 : _5202;
    assign _5210 = _3999 ? _1338 : _5208;
    assign _5212 = _3756 ? _1338 : _5210;
    assign _150 = _5212;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _806 <= _1338;
        else
            _806 <= _150;
    end
    assign _5214 = _3893 == _1685;
    assign _5215 = _5214 ? _1551 : _796;
    assign _5216 = _3891 ? _5215 : _796;
    assign _151 = _5216;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _796 <= _1573;
        else
            _796 <= _151;
    end
    assign _797 = _796[6:0];
    assign _793 = f_rx_sr[7:1];
    assign _798 = _793 == _797;
    assign _791 = f_rx_sr[7:7];
    assign _789 = f_rx_sr[6:6];
    assign _787 = f_rx_sr[5:5];
    assign _785 = f_rx_sr[4:4];
    assign _783 = f_rx_sr[3:3];
    assign _781 = f_rx_sr[2:2];
    assign _779 = f_rx_sr[1:1];
    assign _778 = f_rx_sr[0:0];
    assign _780 = _778 ^ _779;
    assign _782 = _780 ^ _781;
    assign _784 = _782 ^ _783;
    assign _786 = _784 ^ _785;
    assign _788 = _786 ^ _787;
    assign _790 = _788 ^ _789;
    assign f_flag6 = _790 ^ _791;
    assign _776 = 6'b100000;
    assign _5255 = f_rx_used + _5055;
    assign _5253 = f_rx_used - _5055;
    assign _5256 = _2975 ? _5255 : _5253;
    assign _5249 = f_rx_rc - _5055;
    assign _5250 = _2994 ? _5249 : f_rx_rc;
    assign _5245 = ~ _246;
    assign _5238 = ~ f_eng_push;
    assign _5239 = _4912 & _5238;
    assign _5227 = _4912 & f_eng_push;
    assign _5226 = _5225 | _4912;
    assign _5228 = _3853 ? _5227 : _5226;
    assign _5221 = ~ _3853;
    assign _5222 = _5221 & _4912;
    assign _5229 = f_eng_wait ? _5228 : _5222;
    assign _5218 = ~ f_eng_push;
    assign _5217 = ~ f_eng_wait;
    assign _5219 = _5217 & _5218;
    assign _5220 = _246 | _5219;
    assign _5231 = _5220 ? _1338 : _5229;
    assign _152 = _5231;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5225 <= _1338;
        else
            _5225 <= _152;
    end
    assign _5240 = _5225 | _5239;
    assign _5237 = f_eng_wait & _3853;
    assign _5241 = _5237 & _5240;
    assign _5234 = ~ f_eng_push;
    assign _5235 = _5234 | _3853;
    assign _4908 = f_w_rx_pin[1:1];
    assign _4906 = ~ f_entry_now;
    assign _4907 = _3831 & _4906;
    assign _4909 = _4907 & _4908;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4912 <= _1338;
        else
            _4912 <= _4909;
    end
    assign _5232 = ~ f_eng_wait;
    assign _5233 = _5232 & _4912;
    assign _5236 = _5233 & _5235;
    assign _5242 = _5236 | _5241;
    assign _153 = _5242;
    assign _5246 = _153 & _5245;
    assign _5244 = ~ _5243;
    assign _5247 = _5244 | _5246;
    assign _5258 = _5247 ? _5257 : _5250;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5261 <= _7829;
        else
            _5261 <= _5258;
    end
    assign f_rx_rc = _5261;
    assign _2992 = f_rx_rc == _7829;
    assign _2993 = ~ _2992;
    assign _5263 = _1535 == _3718;
    assign _4290 = _1522 & _1527;
    assign _4291 = _4290 & _1532;
    assign _5264 = _4291 & _5263;
    assign _5267 = _5264 ? _3971 : _1338;
    assign _155 = _5267;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2990 <= _1338;
        else
            _2990 <= _155;
    end
    assign _2994 = _2990 & _2993;
    assign _2974 = ~ _246;
    assign _2972 = ~ _777;
    assign _5274 = ~ _5273;
    assign _5270 = f_eng_wait | f_eng_push;
    assign _5268 = _3784 | _3787;
    assign _5269 = _3748 | _5268;
    assign _5271 = _5269 | _5270;
    assign _5275 = _5271 & _5274;
    assign f_rx_push = _5275;
    assign _2973 = f_rx_push & _2972;
    assign _2975 = _2973 & _2974;
    assign _5251 = _2975 ^ _2994;
    assign _5257 = _5251 ? _5256 : f_rx_used;
    assign _5276 = _246 ? _5250 : _5257;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5279 <= _7829;
        else
            _5279 <= _5276;
    end
    assign f_rx_used = _5279;
    assign _777 = f_rx_used == _776;
    assign _773 = f_rx_sr[0:0];
    assign _5299 = f_tx_sr[7:1];
    assign _5300 = { vdd,
                     _5299 };
    assign _5295 = f_tx_sr[7:4];
    assign _5296 = { _1655,
                     _5295 };
    assign _5292 = f_tx_sr[7:2];
    assign _5293 = { _1623,
                     _5292 };
    assign _5289 = f_tx_sr[7:1];
    assign _5290 = { vdd,
                     _5289 };
    assign _2700 = f_w_rx_pin[1:0];
    assign _2693 = f_w_rx_op == _2845;
    assign _2701 = _2693 ? _2700 : _2845;
    always @* begin
        case (_2701)
        0:
            _5298 = _5290;
        1:
            _5298 = _5293;
        2:
            _5298 = _5296;
        default:
            _5298 = _1571;
        endcase
    end
    assign _5301 = f_entry_now ? _5300 : _5298;
    assign _5287 = _4725[7:7];
    assign _5286 = _4725[6:6];
    assign _5285 = _4725[5:5];
    assign _5284 = _4725[4:4];
    assign _5283 = _4725[3:3];
    assign _5282 = _4725[2:2];
    assign _5281 = _4725[1:1];
    assign _5280 = _4725[0:0];
    assign _5288 = { _5280,
                     _5281,
                     _5282,
                     _5283,
                     _5284,
                     _5285,
                     _5286,
                     _5287 };
    assign _4725 = f_tx_empty ? _1571 : _4723;
    always @* begin
        case (f_a_tx_op)
        0:
            _5302 = f_tx_sr;
        1:
            _5302 = _4725;
        2:
            _5302 = _5288;
        default:
            _5302 = _5301;
        endcase
    end
    assign _5303 = f_act_en ? _5302 : f_tx_sr;
    assign _158 = _5303;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tx_sr <= _1573;
        else
            f_tx_sr <= _158;
    end
    assign _769 = f_tx_sr[0:0];
    assign _5304 = 8'b00001000;
    assign _5308 = _3893 == _1655;
    assign _5309 = _5308 ? _1551 : _5306;
    assign _5310 = _3891 ? _5309 : _5306;
    assign _159 = _5310;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5306 <= _5304;
        else
            _5306 <= _159;
    end
    assign _5331 = _763 + _2702;
    assign _5315 = _3893 == _1658;
    assign _5316 = _5315 ? _1551 : _5313;
    assign _5317 = _3891 ? _5316 : _5313;
    assign _160 = _5317;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5313 <= _4808;
        else
            _5313 <= _160;
    end
    assign _5329 = _1484[7:7];
    assign _5332 = _5329 ? _5331 : _5313;
    assign _5328 = _763 - _2702;
    assign _5324 = _2654[30:29];
    assign _5323 = _500[30:29];
    assign _5325 = _2086 ? _5324 : _5323;
    assign _5321 = _914[99:98];
    assign _5320 = _908[99:98];
    assign _5319 = _902[99:98];
    assign _5318 = _402[99:98];
    always @* begin
        case (f_winner)
        0:
            _5322 = _5318;
        1:
            _5322 = _5319;
        2:
            _5322 = _5320;
        default:
            _5322 = _5321;
        endcase
    end
    assign _5326 = f_entry_now ? _5325 : _5322;
    always @* begin
        case (_5326)
        0:
            _5333 = _763;
        1:
            _5333 = _5328;
        2:
            _5333 = _5332;
        default:
            _5333 = _5306;
        endcase
    end
    assign _5334 = f_act_en ? _5333 : _763;
    assign _161 = _5334;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _763 <= _1573;
        else
            _763 <= _161;
    end
    assign _765 = _763 == _1573;
    assign f_tx_head_mark = _4722[8:8];
    assign _5341 = ~ f_tx_empty;
    assign _5343 = _5341 & f_tx_head_mark;
    assign _5338 = f_a_tx_op == _1565;
    assign _5336 = f_a_tx_op == _1564;
    assign _5339 = _5336 | _5338;
    assign _5340 = f_act_en & _5339;
    assign _5344 = _5340 ? _5343 : f_tx_last;
    assign _162 = _5344;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tx_last <= _1338;
        else
            f_tx_last <= _162;
    end
    assign _1045 = _902[62:62];
    assign _1044 = _1042 == _1700;
    assign _1046 = _1044 & _1045;
    assign _1047 = _1046 & f_tx_last;
    assign _1048 = ~ _1047;
    assign _1042 = _902[61:58];
    always @* begin
        case (_1042)
        0:
            _1049 = _1048;
        1:
            _1049 = _765;
        2:
            _1049 = _769;
        3:
            _1049 = _773;
        4:
            _1049 = f_tx_empty;
        5:
            _1049 = _777;
        6:
            _1049 = f_flag6;
        7:
            _1049 = _798;
        8:
            _1049 = _803;
        9:
            _1049 = _806;
        10:
            _1049 = _809;
        11:
            _1049 = _812;
        12:
            _1049 = _817;
        13:
            _1049 = _820;
        14:
            _1049 = _834;
        default:
            _1049 = _837;
        endcase
    end
    assign _1050 = _1049 ^ _1045;
    assign _1037 = _902[57:42];
    assign _1039 = _1037 == _1335;
    assign _1027 = f_shadow1[105:90];
    assign _1025 = _352[105:90];
    assign _1024 = _397[105:90];
    assign _1022 = f_beat_r == _3700;
    assign _1023 = f_in_fetch & _1022;
    assign _1026 = _1023 ? _1025 : _1024;
    assign _1028 = _461 ? _1027 : _1026;
    assign _1029 = { gnd,
                     _1028 };
    assign _1030 = _1029 + _1010;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1033 <= _1419;
        else
            _1033 <= _1030;
    end
    assign _1034 = _1033 < _950;
    assign _1035 = ~ _1034;
    assign _1017 = _902[41:26];
    assign _1019 = _1017 == _1464;
    assign _1010 = { _1396,
                     _1009 };
    assign _960 = f_shadow1[89:74];
    assign _955 = _352[89:74];
    assign _954 = _397[89:74];
    assign _952 = f_beat_r == _3700;
    assign _953 = f_in_fetch & _952;
    assign _956 = _953 ? _955 : _954;
    assign _961 = _461 ? _960 : _956;
    assign _962 = { gnd,
                    _961 };
    assign _1011 = _962 + _1010;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1014 <= _1419;
        else
            _1014 <= _1011;
    end
    assign _950 = { gnd,
                    _947 };
    assign _1015 = _950 < _1014;
    assign _1016 = ~ _1015;
    assign _1020 = _1016 | _1019;
    assign _1036 = _1020 & _1035;
    assign _5367 = { _1353,
                     _5366 };
    assign _5361 = _448 + _7412;
    assign _5357 = _448 == _1335;
    assign _5358 = ~ _5357;
    assign _5359 = f_tick & _5358;
    assign _5362 = _5359 ? _5361 : _448;
    assign _5354 = f_a_rst[2:2];
    assign _5355 = f_act_en & _5354;
    assign _5368 = _5355 ? _5367 : _5362;
    assign _5370 = _2623 ? _1464 : _5368;
    assign _163 = _5370;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _448 <= _1464;
        else
            _448 <= _163;
    end
    assign _1314 = _1284[0:0];
    assign _1316 = _1314 ? _711 : _1346;
    assign _1311 = _1284[1:1];
    assign _1313 = _1311 ? _685 : _1346;
    assign _1317 = _1313 < _1316;
    assign _1318 = _1317 ? _1316 : _1313;
    assign _1306 = _1284[2:2];
    assign _1308 = _1306 ? _657 : _1346;
    assign _1303 = _1284[3:3];
    assign _1305 = _1303 ? _631 : _1346;
    assign _1309 = _1305 < _1308;
    assign _1310 = _1309 ? _1308 : _1305;
    assign _1319 = _1310 < _1318;
    assign _1320 = _1319 ? _1318 : _1310;
    assign _1296 = _1284[4:4];
    assign _1298 = _1296 ? _601 : _1346;
    assign _1293 = _1284[5:5];
    assign _1295 = _1293 ? _575 : _1346;
    assign _1299 = _1295 < _1298;
    assign _1300 = _1299 ? _1298 : _1295;
    assign _1288 = _1284[6:6];
    assign _1290 = _1288 ? _547 : _1346;
    assign _5371 = f_pf_got[1:0];
    assign _5373 = _5371 == _1623;
    assign _5374 = f_pf_infl & _5373;
    assign _5375 = _5374 ? _352 : f_shadow3;
    assign _164 = _5375;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_shadow3 <= _1709;
        else
            f_shadow3 <= _164;
    end
    assign _1282 = f_pf_infl ? _352 : f_shadow3;
    assign _1283 = _1282[39:32];
    assign _1274 = _352[39:32];
    assign _1273 = _391[39:32];
    assign _1271 = f_beat_r == _3712;
    assign _1272 = f_in_fetch & _1271;
    assign _1275 = _1272 ? _1274 : _1273;
    assign _1284 = _461 ? _1283 : _1275;
    assign _1285 = _1284[7:7];
    assign _1287 = _1285 ? _521 : _1346;
    assign _1291 = _1287 < _1290;
    assign _1292 = _1291 ? _1290 : _1287;
    assign _1301 = _1292 < _1300;
    assign _1302 = _1301 ? _1300 : _1292;
    assign _1321 = _1302 < _1320;
    assign _1322 = _1321 ? _1320 : _1302;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_adjage3 <= _1346;
        else
            f_adjage3 <= _1322;
    end
    assign _1167 = _1137[0:0];
    assign _1169 = _1167 ? _711 : _1346;
    assign _1164 = _1137[1:1];
    assign _1166 = _1164 ? _685 : _1346;
    assign _1170 = _1166 < _1169;
    assign _1171 = _1170 ? _1169 : _1166;
    assign _1159 = _1137[2:2];
    assign _1161 = _1159 ? _657 : _1346;
    assign _1156 = _1137[3:3];
    assign _1158 = _1156 ? _631 : _1346;
    assign _1162 = _1158 < _1161;
    assign _1163 = _1162 ? _1161 : _1158;
    assign _1172 = _1163 < _1171;
    assign _1173 = _1172 ? _1171 : _1163;
    assign _1149 = _1137[4:4];
    assign _1151 = _1149 ? _601 : _1346;
    assign _1146 = _1137[5:5];
    assign _1148 = _1146 ? _575 : _1346;
    assign _1152 = _1148 < _1151;
    assign _1153 = _1152 ? _1151 : _1148;
    assign _1141 = _1137[6:6];
    assign _1143 = _1141 ? _547 : _1346;
    assign _1136 = f_shadow2[55:48];
    assign _1134 = _352[55:48];
    assign _5376 = f_pf_got[1:0];
    assign _5378 = _5376 == _1565;
    assign _5379 = f_pf_infl & _5378;
    assign _5380 = _5379 ? _352 : f_shadow2;
    assign _165 = _5380;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_shadow2 <= _1709;
        else
            f_shadow2 <= _165;
    end
    assign _5383 = f_beat_r == _3706;
    assign _5384 = _5383 ? _352 : _394;
    assign _5385 = _461 ? f_shadow2 : _5384;
    assign _5381 = _386 == _1564;
    assign _5386 = _5381 ? _5385 : _394;
    assign _166 = _5386;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _394 <= _1709;
        else
            _394 <= _166;
    end
    assign _1133 = _394[55:48];
    assign _1131 = f_beat_r == _3706;
    assign _1132 = f_in_fetch & _1131;
    assign _1135 = _1132 ? _1134 : _1133;
    assign _1137 = _461 ? _1136 : _1135;
    assign _1138 = _1137[7:7];
    assign _1140 = _1138 ? _521 : _1346;
    assign _1144 = _1140 < _1143;
    assign _1145 = _1144 ? _1143 : _1140;
    assign _1154 = _1145 < _1153;
    assign _1155 = _1154 ? _1153 : _1145;
    assign _1174 = _1155 < _1173;
    assign _1175 = _1174 ? _1173 : _1155;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_adjage2 <= _1346;
        else
            f_adjage2 <= _1175;
    end
    assign _1001 = _971[0:0];
    assign _1003 = _1001 ? _711 : _1346;
    assign _998 = _971[1:1];
    assign _1000 = _998 ? _685 : _1346;
    assign _1004 = _1000 < _1003;
    assign _1005 = _1004 ? _1003 : _1000;
    assign _993 = _971[2:2];
    assign _995 = _993 ? _657 : _1346;
    assign _990 = _971[3:3];
    assign _992 = _990 ? _631 : _1346;
    assign _996 = _992 < _995;
    assign _997 = _996 ? _995 : _992;
    assign _1006 = _997 < _1005;
    assign _1007 = _1006 ? _1005 : _997;
    assign _983 = _971[4:4];
    assign _985 = _983 ? _601 : _1346;
    assign _980 = _971[5:5];
    assign _982 = _980 ? _575 : _1346;
    assign _986 = _982 < _985;
    assign _987 = _986 ? _985 : _982;
    assign _975 = _971[6:6];
    assign _977 = _975 ? _547 : _1346;
    assign _970 = f_shadow1[71:64];
    assign _968 = _352[71:64];
    assign _5387 = f_pf_got[1:0];
    assign _5389 = _5387 == _1564;
    assign _5390 = f_pf_infl & _5389;
    assign _5391 = _5390 ? _352 : f_shadow1;
    assign _167 = _5391;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_shadow1 <= _1709;
        else
            f_shadow1 <= _167;
    end
    assign _5394 = f_beat_r == _3700;
    assign _5395 = _5394 ? _352 : _397;
    assign _5396 = _461 ? f_shadow1 : _5395;
    assign _5392 = _386 == _1564;
    assign _5397 = _5392 ? _5396 : _397;
    assign _168 = _5397;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _397 <= _1709;
        else
            _397 <= _168;
    end
    assign _967 = _397[71:64];
    assign _965 = f_beat_r == _3700;
    assign _966 = f_in_fetch & _965;
    assign _969 = _966 ? _968 : _967;
    assign _971 = _461 ? _970 : _969;
    assign _972 = _971[7:7];
    assign _974 = _972 ? _521 : _1346;
    assign _978 = _974 < _977;
    assign _979 = _978 ? _977 : _974;
    assign _988 = _979 < _987;
    assign _989 = _988 ? _987 : _979;
    assign _1008 = _989 < _1007;
    assign _1009 = _1008 ? _1007 : _989;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_adjage1 <= _1346;
        else
            f_adjage1 <= _1009;
    end
    assign _709 = { _2845,
                    f_tick };
    assign _706 = f_tage0 + _3694;
    assign _5399 = _386 == _1565;
    assign _5401 = _5399 ? _1346 : f_tage0;
    assign _5398 = _386 == _1564;
    assign _5402 = _5398 ? _710 : _5401;
    assign _169 = _5402;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage0 <= _1346;
        else
            f_tage0 <= _169;
    end
    assign _701 = f_tage0 == _3730;
    assign _702 = ~ _701;
    assign _696 = f_changed[0:0];
    assign _703 = _696 & _702;
    assign _704 = _703 & f_tick;
    assign _707 = _704 ? _706 : f_tage0;
    assign _693 = f_changed[0:0];
    assign _694 = ~ _693;
    assign _692 = f_chg_now[0:0];
    assign _695 = _692 & _694;
    assign _710 = _695 ? _709 : _707;
    assign _689 = f_changed_all[0:0];
    assign _690 = f_in_fetch & _689;
    assign _711 = _690 ? _710 : _1346;
    assign _687 = _482[0:0];
    assign _712 = _687 ? _711 : _1346;
    assign _683 = { _2845,
                    f_tick };
    assign _680 = f_tage1 + _3694;
    assign _5404 = _386 == _1565;
    assign _5406 = _5404 ? _1346 : f_tage1;
    assign _5403 = _386 == _1564;
    assign _5407 = _5403 ? _684 : _5406;
    assign _170 = _5407;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage1 <= _1346;
        else
            f_tage1 <= _170;
    end
    assign _675 = f_tage1 == _3730;
    assign _676 = ~ _675;
    assign _670 = f_changed[1:1];
    assign _677 = _670 & _676;
    assign _678 = _677 & f_tick;
    assign _681 = _678 ? _680 : f_tage1;
    assign _667 = f_changed[1:1];
    assign _668 = ~ _667;
    assign _666 = f_chg_now[1:1];
    assign _669 = _666 & _668;
    assign _684 = _669 ? _683 : _681;
    assign _663 = f_changed_all[1:1];
    assign _664 = f_in_fetch & _663;
    assign _685 = _664 ? _684 : _1346;
    assign _661 = _482[1:1];
    assign _686 = _661 ? _685 : _1346;
    assign _713 = _686 < _712;
    assign _714 = _713 ? _712 : _686;
    assign _655 = { _2845,
                    f_tick };
    assign _652 = f_tage2 + _3694;
    assign _5409 = _386 == _1565;
    assign _5411 = _5409 ? _1346 : f_tage2;
    assign _5408 = _386 == _1564;
    assign _5412 = _5408 ? _656 : _5411;
    assign _171 = _5412;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage2 <= _1346;
        else
            f_tage2 <= _171;
    end
    assign _647 = f_tage2 == _3730;
    assign _648 = ~ _647;
    assign _642 = f_changed[2:2];
    assign _649 = _642 & _648;
    assign _650 = _649 & f_tick;
    assign _653 = _650 ? _652 : f_tage2;
    assign _639 = f_changed[2:2];
    assign _640 = ~ _639;
    assign _638 = f_chg_now[2:2];
    assign _641 = _638 & _640;
    assign _656 = _641 ? _655 : _653;
    assign _635 = f_changed_all[2:2];
    assign _636 = f_in_fetch & _635;
    assign _657 = _636 ? _656 : _1346;
    assign _633 = _482[2:2];
    assign _658 = _633 ? _657 : _1346;
    assign _629 = { _2845,
                    f_tick };
    assign _626 = f_tage3 + _3694;
    assign _5414 = _386 == _1565;
    assign _5416 = _5414 ? _1346 : f_tage3;
    assign _5413 = _386 == _1564;
    assign _5417 = _5413 ? _630 : _5416;
    assign _172 = _5417;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage3 <= _1346;
        else
            f_tage3 <= _172;
    end
    assign _621 = f_tage3 == _3730;
    assign _622 = ~ _621;
    assign _616 = f_changed[3:3];
    assign _623 = _616 & _622;
    assign _624 = _623 & f_tick;
    assign _627 = _624 ? _626 : f_tage3;
    assign _613 = f_changed[3:3];
    assign _614 = ~ _613;
    assign _612 = f_chg_now[3:3];
    assign _615 = _612 & _614;
    assign _630 = _615 ? _629 : _627;
    assign _609 = f_changed_all[3:3];
    assign _610 = f_in_fetch & _609;
    assign _631 = _610 ? _630 : _1346;
    assign _607 = _482[3:3];
    assign _632 = _607 ? _631 : _1346;
    assign _659 = _632 < _658;
    assign _660 = _659 ? _658 : _632;
    assign _715 = _660 < _714;
    assign _716 = _715 ? _714 : _660;
    assign _599 = { _2845,
                    f_tick };
    assign _596 = f_tage4 + _3694;
    assign _5419 = _386 == _1565;
    assign _5421 = _5419 ? _1346 : f_tage4;
    assign _5418 = _386 == _1564;
    assign _5422 = _5418 ? _600 : _5421;
    assign _173 = _5422;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage4 <= _1346;
        else
            f_tage4 <= _173;
    end
    assign _591 = f_tage4 == _3730;
    assign _592 = ~ _591;
    assign _586 = f_changed[4:4];
    assign _593 = _586 & _592;
    assign _594 = _593 & f_tick;
    assign _597 = _594 ? _596 : f_tage4;
    assign _583 = f_changed[4:4];
    assign _584 = ~ _583;
    assign _582 = f_chg_now[4:4];
    assign _585 = _582 & _584;
    assign _600 = _585 ? _599 : _597;
    assign _579 = f_changed_all[4:4];
    assign _580 = f_in_fetch & _579;
    assign _601 = _580 ? _600 : _1346;
    assign _577 = _482[4:4];
    assign _602 = _577 ? _601 : _1346;
    assign _573 = { _2845,
                    f_tick };
    assign _570 = f_tage5 + _3694;
    assign _5424 = _386 == _1565;
    assign _5426 = _5424 ? _1346 : f_tage5;
    assign _5423 = _386 == _1564;
    assign _5427 = _5423 ? _574 : _5426;
    assign _174 = _5427;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage5 <= _1346;
        else
            f_tage5 <= _174;
    end
    assign _565 = f_tage5 == _3730;
    assign _566 = ~ _565;
    assign _560 = f_changed[5:5];
    assign _567 = _560 & _566;
    assign _568 = _567 & f_tick;
    assign _571 = _568 ? _570 : f_tage5;
    assign _557 = f_changed[5:5];
    assign _558 = ~ _557;
    assign _556 = f_chg_now[5:5];
    assign _559 = _556 & _558;
    assign _574 = _559 ? _573 : _571;
    assign _553 = f_changed_all[5:5];
    assign _554 = f_in_fetch & _553;
    assign _575 = _554 ? _574 : _1346;
    assign _551 = _482[5:5];
    assign _576 = _551 ? _575 : _1346;
    assign _603 = _576 < _602;
    assign _604 = _603 ? _602 : _576;
    assign _545 = { _2845,
                    f_tick };
    assign _542 = f_tage6 + _3694;
    assign _5429 = _386 == _1565;
    assign _5431 = _5429 ? _1346 : f_tage6;
    assign _5428 = _386 == _1564;
    assign _5432 = _5428 ? _546 : _5431;
    assign _175 = _5432;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage6 <= _1346;
        else
            f_tage6 <= _175;
    end
    assign _537 = f_tage6 == _3730;
    assign _538 = ~ _537;
    assign _532 = f_changed[6:6];
    assign _539 = _532 & _538;
    assign _540 = _539 & f_tick;
    assign _543 = _540 ? _542 : f_tage6;
    assign _529 = f_changed[6:6];
    assign _530 = ~ _529;
    assign _528 = f_chg_now[6:6];
    assign _531 = _528 & _530;
    assign _546 = _531 ? _545 : _543;
    assign _525 = f_changed_all[6:6];
    assign _526 = f_in_fetch & _525;
    assign _547 = _526 ? _546 : _1346;
    assign _523 = _482[6:6];
    assign _548 = _523 ? _547 : _1346;
    assign _519 = { _2845,
                    f_tick };
    assign _516 = f_tage7 + _3694;
    assign _5434 = _386 == _1565;
    assign _5436 = _5434 ? _1346 : f_tage7;
    assign _5433 = _386 == _1564;
    assign _5437 = _5433 ? _520 : _5436;
    assign _176 = _5437;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_tage7 <= _1346;
        else
            f_tage7 <= _176;
    end
    assign _497 = f_tage7 == _3730;
    assign _498 = ~ _497;
    assign _492 = f_changed[7:7];
    assign _499 = _492 & _498;
    assign _514 = _499 & f_tick;
    assign _517 = _514 ? _516 : f_tage7;
    assign _489 = f_changed[7:7];
    assign _490 = ~ _489;
    assign _488 = f_chg_now[7:7];
    assign _491 = _488 & _490;
    assign _520 = _491 ? _519 : _517;
    assign _485 = f_changed_all[7:7];
    assign _486 = f_in_fetch & _485;
    assign _521 = _486 ? _520 : _1346;
    assign _481 = f_shadow0[87:80];
    assign _479 = _352[87:80];
    assign _5444 = f_shadow0[63:0];
    assign _5443 = _400[63:0];
    assign _5445 = _2638 ? _5444 : _5443;
    assign _5442 = f_shadow0[127:64];
    assign _5446 = { _5442,
                     _5445 };
    assign _5440 = f_beat_r == _3694;
    assign _5441 = _5440 ? _352 : _400;
    assign _5447 = _461 ? _5446 : _5441;
    assign _5438 = _386 == _1564;
    assign _5448 = _5438 ? _5447 : _400;
    assign _177 = _5448;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _400 <= _1709;
        else
            _400 <= _177;
    end
    assign _478 = _400[87:80];
    assign _476 = f_beat_r == _3694;
    assign _477 = f_in_fetch & _476;
    assign _480 = _477 ? _479 : _478;
    assign _482 = _461 ? _481 : _480;
    assign _483 = _482[7:7];
    assign _522 = _483 ? _521 : _1346;
    assign _549 = _522 < _548;
    assign _550 = _549 ? _548 : _522;
    assign _605 = _550 < _604;
    assign _606 = _605 ? _604 : _550;
    assign _717 = _606 < _716;
    assign _718 = _717 ? _716 : _606;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_adjage0 <= _1346;
        else
            f_adjage0 <= _718;
    end
    always @* begin
        case (f_winner)
        0:
            _5364 = f_adjage0;
        1:
            _5364 = f_adjage1;
        2:
            _5364 = f_adjage2;
        default:
            _5364 = f_adjage3;
        endcase
    end
    assign _5366 = f_entry_now ? _1346 : _5364;
    assign _7345 = { _1353,
                     _5366 };
    assign _7342 = _445 + _7412;
    assign _7338 = _445 == _1335;
    assign _7339 = ~ _7338;
    assign _511 = 9'b111111111;
    assign _512 = _504 == _511;
    assign _509 = 6'b111111;
    assign _508 = _504[5:0];
    assign _510 = _508 == _509;
    assign _503 = 9'b000000000;
    assign _5449 = 9'b000000001;
    assign _5450 = _504 + _5449;
    assign _5452 = _2623 ? _503 : _5450;
    assign _178 = _5452;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _504 <= _503;
        else
            _504 <= _178;
    end
    assign _505 = _504[2:0];
    assign _507 = _505 == _3730;
    assign _501 = _500[63:62];
    always @* begin
        case (_501)
        0:
            f_tick = vdd;
        1:
            f_tick = _507;
        2:
            f_tick = _510;
        default:
            f_tick = _512;
        endcase
    end
    assign _7340 = f_tick & _7339;
    assign _7343 = _7340 ? _7342 : _445;
    assign _5458 = f_pf_got + _3694;
    assign _5459 = f_pf_infl ? _5458 : f_pf_got;
    assign _5461 = _4396 ? _1346 : _5459;
    assign _5462 = _5456 ? _1346 : _5461;
    assign _179 = _5462;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pf_got <= _1346;
        else
            f_pf_got <= _179;
    end
    assign _7330 = f_pf_got[1:0];
    assign _7332 = _7330 == _2845;
    assign _7319 = _2086 & f_fetch_rd;
    assign _2568 = f_pf_n[2:2];
    assign _2569 = ~ _2568;
    assign _2563 = ~ _2553;
    assign _2560 = f_pkt_tx_req1 | _2541;
    assign _2561 = ~ _2560;
    assign _2557 = f_pkt_tx_req0 | _2515;
    assign _2558 = ~ _2557;
    assign _7315 = f_pkt_gh & _5946;
    assign _7313 = f_pkt_g1 & _2541;
    assign _2511 = ~ _2510;
    assign _2506 = ~ _2505;
    assign _5472 = _5470 ? _3971 : _2499;
    assign _5474 = _5468 ? _1338 : _5472;
    assign _180 = _5474;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2499 <= _1338;
        else
            _2499 <= _180;
    end
    assign _2495 = ~ _2144;
    assign _2501 = _2171 | _2140;
    assign _7290 = ~ _1758;
    assign _7291 = _1756 & _7290;
    assign _7292 = _7291 | _2016;
    assign _7295 = _7292 ? _1564 : _1565;
    assign _7283 = ~ _2038;
    assign _7284 = _2030 & _7283;
    assign _7285 = _817 | _7284;
    assign _7286 = _7285 | _7275;
    assign _7288 = _7286 ? _1565 : _7282;
    assign _7269 = g_run_0 + _3694;
    assign _7266 = g_run_0 + _3694;
    assign _7262 = vdd == g_last_0;
    assign _7260 = g_run_0 == _1346;
    assign _7261 = ~ _7260;
    assign _7263 = _7261 & _7262;
    assign _7267 = _7263 ? _7266 : _3694;
    assign _7258 = _1953 == _1565;
    assign _7270 = _7258 ? _7269 : _7267;
    assign _7271 = _7270 == _1960;
    assign _7252 = g_run_0 + _3694;
    assign _7248 = gnd == g_last_0;
    assign _7246 = g_run_0 == _1346;
    assign _7247 = ~ _7246;
    assign _7249 = _7247 & _7248;
    assign _7253 = _7249 ? _7252 : _3694;
    assign _7244 = _1953 == _1565;
    assign _7255 = _7244 ? _1346 : _7253;
    assign _7256 = _7255 == _1960;
    assign _7272 = _4095 ? _7271 : _7256;
    assign _7273 = _1956 & _7272;
    assign _7274 = ~ _7273;
    assign _7240 = g_left_0 == _5055;
    assign _7238 = g_left_0 == _7829;
    assign _7241 = _5031 ? _7240 : _7238;
    assign _7233 = g_cnt_0 + _7412;
    assign _7234 = _7233 == _1983;
    assign _7231 = g_cnt_0 == _1983;
    assign _7235 = _1985 ? _7234 : _7231;
    assign _7229 = ~ _4104;
    assign _7230 = _1949 & _7229;
    assign _7236 = _7230 & _7235;
    assign _7242 = _7236 & _7241;
    assign _7275 = _7242 & _7274;
    assign _7277 = _7275 ? _1623 : _7228;
    assign _7279 = _4104 ? _2845 : _7277;
    assign _7225 = _2038 ? _7223 : _1623;
    assign _7219 = _1783 & _1781;
    assign _7221 = _7219 ? _1565 : g_mode_0;
    assign _7223 = _2018 ? _1565 : _7221;
    assign _7226 = _2030 ? _7225 : _7223;
    assign _5506 = _2038 ? _5505 : _5477;
    assign _5507 = _2030 ? _5506 : _5477;
    assign _181 = _5507;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5477 <= _1338;
        else
            _5477 <= _181;
    end
    assign _5519 = ~ _5505;
    assign _5517 = ~ f_lane1_out;
    assign _5518 = _5505 ? f_lane1_out : _5517;
    always @* begin
        case (_1784)
        0:
            _5520 = _5505;
        1:
            _5520 = _5518;
        2:
            _5520 = _5519;
        default:
            _5520 = _5505;
        endcase
    end
    assign _5521 = _2038 ? _5520 : _3971;
    assign _5522 = _2030 ? _5521 : f_lane1_out;
    assign _5514 = ~ _2029;
    assign _5511 = _1784 == _1565;
    assign _5508 = ~ _1756;
    assign _5509 = _1752 & _5508;
    assign _5512 = _5509 & _5511;
    assign _5513 = _5512 & _1948;
    assign _5515 = _5513 & _5514;
    assign _5523 = _5515 ? _5477 : _5522;
    assign _5525 = _4070 ? _3971 : _5523;
    assign _5527 = _2009 ? _3971 : _5525;
    assign _5529 = _4056 ? _3971 : _5527;
    assign _5531 = _3798 ? _3971 : _5529;
    assign _182 = _5531;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _182;
    end
    assign _4068 = _1774 == f_lane1_out;
    assign _4069 = ~ _4068;
    assign _4064 = _1784 == _1565;
    assign _4065 = ~ _4064;
    assign _4061 = ~ _1758;
    assign _4059 = _1755[6:6];
    assign _4057 = ~ _1756;
    assign _4058 = _1752 & _4057;
    assign _4060 = _4058 & _4059;
    assign _4062 = _4060 & _4061;
    assign _4066 = _4062 & _4065;
    assign _4067 = _4066 & _1948;
    assign _4070 = _4067 & _4069;
    assign _7228 = _4070 ? _2845 : _7226;
    assign _1924 = _1918 == _1464;
    assign _1921 = _1839 == _1918;
    assign _1912 = _1800[15:2];
    assign _1913 = { _2845,
                     _1912 };
    assign _1909 = _1800[15:1];
    assign _1910 = { _1338,
                     _1909 };
    assign _1914 = _1910 + _1913;
    assign _1906 = _1800[15:1];
    assign _1907 = { _1338,
                     _1906 };
    assign _1904 = _1756 & _1786;
    assign _1915 = _1904 ? _1914 : _1907;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1918 <= _1464;
        else
            _1918 <= _1915;
    end
    assign _1919 = g_ph_0 == _1918;
    assign _1903 = ~ _1902;
    assign _1920 = _1903 & _1919;
    assign _1895 = ~ g_hoff_0;
    assign _1872 = _1869[17:0];
    assign _1868 = 19'b0000000000000000000;
    assign _1866 = _1803 + _1805;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1869 <= _1868;
        else
            _1869 <= _1866;
    end
    assign _1870 = _1869[18:18];
    assign _1871 = ~ _1870;
    assign _1873 = { _1871,
                     _1872 };
    assign _1864 = _1856[17:0];
    assign _1862 = _1856[18:18];
    assign _1863 = ~ _1862;
    assign _1865 = { _1863,
                     _1864 };
    assign _1874 = _1865 < _1873;
    assign _1859 = _1856[17:0];
    assign _1854 = ~ _1834;
    assign _1853 = ~ _1852;
    assign _1855 = _1853 & _1854;
    assign _1849 = { gnd,
                     g_ph_0 };
    assign _1842 = g_ph_0 == _1464;
    assign _1843 = { _1842,
                     _1842 };
    assign _1844 = { _1843,
                     _1843 };
    assign _1845 = { _1844,
                     _1844 };
    assign _1846 = { _1845,
                     _1845 };
    assign _1847 = { _1846,
                     _1842 };
    assign _1840 = { gnd,
                     _1839 };
    assign _1848 = _1840 | _1847;
    assign _1833 = ~ _1832;
    assign _7163 = ~ g_hoff_0;
    assign _7160 = _1783 & _1781;
    assign _7161 = _7160 & _1786;
    assign _7162 = _7161 ? _1832 : g_hoff_0;
    assign _1898 = _1882 < g_ph_0;
    assign _1899 = ~ _1898;
    assign _1839 = g_ph_0 - _7412;
    assign _7146 = g_ph_0 + _7412;
    assign _7147 = _1902 ? _7146 : g_ph_0;
    assign _7148 = _1896 ? _1839 : _7147;
    assign _7150 = _1789 ? _1464 : _7148;
    assign _7152 = _7150 + _7412;
    assign _5578 = _5574 == _1419;
    assign _5570 = { gnd,
                     _1800 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5573 <= _1419;
        else
            _5573 <= _5570;
    end
    assign _5565 = 17'b00000000000000001;
    assign _5564 = { gnd,
                     _1800 };
    assign _5566 = _5564 - _5565;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5569 <= _1419;
        else
            _5569 <= _5566;
    end
    assign _5542 = _325[1:1];
    assign _5543 = ~ _5542;
    assign _5538 = _1621[4:0];
    assign _5540 = _5538 == _3012;
    assign _5535 = _1621[5:5];
    assign _5537 = _5535 == _3971;
    assign _5541 = _5537 & _5540;
    assign _5544 = _5541 & _5543;
    assign _5545 = _5544 ? _1551 : _5534;
    assign _5546 = _4214 ? _5545 : _5534;
    assign _183 = _5546;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5534 <= _1573;
        else
            _5534 <= _183;
    end
    assign _5582 = { gnd,
                     _5534 };
    assign _5584 = _5583[7:0];
    assign _5585 = _5580 ? _5584 : _5555;
    assign _5586 = _5552 ? _5585 : _5555;
    assign _5588 = _4056 ? _1573 : _5586;
    assign _184 = _5588;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5555 <= _1573;
        else
            _5555 <= _184;
    end
    assign _5581 = { gnd,
                     _5555 };
    assign _5583 = _5581 + _5582;
    assign _5589 = _5583[8:8];
    assign _5590 = _5580 ? _5589 : g_extra;
    assign _5591 = _5552 ? _5590 : g_extra;
    assign _5593 = _4056 ? _1338 : _5591;
    assign _185 = _5593;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_extra <= _1338;
        else
            g_extra <= _185;
    end
    assign _5574 = g_extra ? _5573 : _5569;
    assign _5560 = { gnd,
                     g_ph_0 };
    assign _5575 = _5560 == _5574;
    assign _5558 = ~ _1902;
    assign _5557 = ~ _1896;
    assign _5559 = _5557 & _5558;
    assign _5576 = _5559 & _5575;
    assign _5579 = _1789 ? _5578 : _5576;
    assign _5556 = ~ _1758;
    assign _5580 = _5556 & _5579;
    assign _7154 = _5580 ? _1464 : _7152;
    assign _5551 = ~ _1758;
    assign _7131 = ~ _2130;
    assign _7124 = _2536 ? _3971 : _2531;
    assign _3960 = ~ _3959;
    assign _3953 = g_bitpos_0 == _1346;
    assign _1960 = _1952[4:2];
    assign _7101 = g_run_0 + _3694;
    assign _7102 = _4095 ? _7101 : _1346;
    assign _7097 = g_run_0 + _3694;
    assign _7093 = _4095 == g_last_0;
    assign _7091 = g_run_0 == _1346;
    assign _7092 = ~ _7091;
    assign _7094 = _7092 & _7093;
    assign _7098 = _7094 ? _7097 : _3694;
    assign _7089 = _1953 == _1565;
    assign _7103 = _7089 ? _7102 : _7098;
    assign _7104 = _4104 ? _7087 : _7103;
    assign _7083 = g_run_0 + _3694;
    assign _7084 = _5505 ? _7083 : _1346;
    assign _7079 = g_run_0 + _3694;
    assign _7075 = _5505 == g_last_0;
    assign _7073 = g_run_0 == _1346;
    assign _7074 = ~ _7073;
    assign _7076 = _7074 & _7075;
    assign _7080 = _7076 ? _7079 : _3694;
    assign _7071 = _1953 == _1565;
    assign _7085 = _7071 ? _7084 : _7080;
    assign _5613 = _5612 ? _5610 : g_lim;
    assign _5614 = g_len_cap ? _5613 : g_lim;
    assign _186 = _5614;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_lim <= _1573;
        else
            g_lim <= _186;
    end
    assign _1982 = { _1573,
                     g_lim };
    assign _5622 = _325[1:1];
    assign _5623 = ~ _5622;
    assign _5618 = _1621[4:0];
    assign _5620 = _5618 == _3120;
    assign _5615 = _1621[5:5];
    assign _5617 = _5615 == _3971;
    assign _5621 = _5617 & _5620;
    assign _5624 = _5621 & _5623;
    assign _5625 = _5624 ? _1551 : _1976;
    assign _5626 = _4214 ? _5625 : _1976;
    assign _187 = _5626;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1976 <= _1573;
        else
            _1976 <= _187;
    end
    assign _5634 = _325[1:1];
    assign _5635 = ~ _5634;
    assign _5630 = _1621[4:0];
    assign _5632 = _5630 == _3126;
    assign _5627 = _1621[5:5];
    assign _5629 = _5627 == _3971;
    assign _5633 = _5629 & _5632;
    assign _5636 = _5633 & _5635;
    assign _5637 = _5636 ? _1551 : _1973;
    assign _5638 = _4214 ? _5637 : _1973;
    assign _188 = _5638;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1973 <= _1573;
        else
            _1973 <= _188;
    end
    assign _1977 = { _1973,
                     _1976 };
    assign _4941 = g_sr[14:0];
    assign _4942 = { _4941,
                     _4095 };
    assign _5639 = _1963 ? _4942 : g_sr;
    assign _5640 = _4104 ? g_sr : _5639;
    assign _5641 = _1949 ? _5640 : g_sr;
    assign _5643 = _4056 ? _1464 : _5641;
    assign _189 = _5643;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_sr <= _1464;
        else
            g_sr <= _189;
    end
    assign _5605 = g_sr[3:0];
    assign _5651 = _325[1:1];
    assign _5652 = ~ _5651;
    assign _5647 = _1621[4:0];
    assign _5649 = _5647 == _3138;
    assign _5644 = _1621[5:5];
    assign _5646 = _5644 == _3971;
    assign _5650 = _5646 & _5649;
    assign _5653 = _5650 & _5652;
    assign _5654 = _5653 ? _1551 : _5603;
    assign _5655 = _4214 ? _5654 : _5603;
    assign _190 = _5655;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5603 <= _1573;
        else
            _5603 <= _190;
    end
    assign _5604 = _5603[3:0];
    assign _5606 = _5604 < _5605;
    assign _5607 = _5606 ? _5604 : _5605;
    assign _5609 = { _1338,
                     _5607,
                     _1346 };
    assign _5599 = { _2845,
                     _1994 };
    assign _5610 = _5599 + _5609;
    assign _5611 = { _1573,
                     _5610 };
    assign _5612 = _5611 < _1977;
    assign _5681 = _5612 ? _3971 : g_len_known;
    assign _5663 = g_cnt_0[5:0];
    assign _5668 = _5663 == _5667;
    assign _5659 = g_cnt_0[15:6];
    assign _5661 = _5659 == _1350;
    assign _5657 = ~ _4936;
    assign _5656 = _1993[7:7];
    assign _5658 = _5656 & _5657;
    assign _5662 = _5658 & _5661;
    assign _5669 = _5662 & _5668;
    assign _5671 = _5669 ? _3971 : g_len_cap;
    assign _5672 = _1985 ? _5671 : g_len_cap;
    assign _5673 = _1963 ? _5672 : g_len_cap;
    assign _5674 = _4104 ? g_len_cap : _5673;
    assign _5675 = _1949 ? _5674 : g_len_cap;
    assign _5677 = g_len_cap ? _1338 : _5675;
    assign _5679 = _4056 ? _1338 : _5677;
    assign _191 = _5679;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_len_cap <= _1338;
        else
            g_len_cap <= _191;
    end
    assign _5682 = g_len_cap ? _5681 : g_len_known;
    assign _5684 = _4056 ? _1338 : _5682;
    assign _192 = _5684;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_len_known <= _1338;
        else
            g_len_known <= _192;
    end
    assign _1983 = g_len_known ? _1982 : _1977;
    assign _7063 = g_cnt_0 + _7412;
    assign _7064 = _1985 ? _7063 : _7061;
    assign _7065 = _1963 ? _7064 : _7061;
    assign _7038 = _4104 ? _7037 : _4095;
    assign _5502 = _5494[7:7];
    assign _5501 = _5494[6:6];
    assign _5500 = _5494[5:5];
    assign _5499 = _5494[4:4];
    assign _5498 = _5494[3:3];
    assign _5497 = _5494[2:2];
    assign _5496 = _5494[1:1];
    assign _5492 = _5484[7:7];
    assign _5491 = _5484[6:6];
    assign _5490 = _5484[5:5];
    assign _5489 = _5484[4:4];
    assign _5488 = _5484[3:3];
    assign _5487 = _5484[2:2];
    assign _5486 = _5484[1:1];
    assign _5688 = _2536 ? _2970 : _5687;
    assign _193 = _5688;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5687 <= _1573;
        else
            _5687 <= _193;
    end
    assign _194 = _5687;
    assign _5479 = ~ _1756;
    assign _5480 = _2014 & _5479;
    assign _5481 = _5480 ? _194 : _4723;
    assign _195 = _2531;
    assign _3958 = ~ _195;
    assign _6777 = _289 + _5055;
    assign _6775 = _289 - _5055;
    assign _6778 = _4528 ? _6777 : _6775;
    assign _3751 = _289 == _776;
    assign _4527 = ~ _3751;
    assign _4524 = ~ _3749;
    assign _5694 = _5691 ? _3971 : _1338;
    assign _196 = _5694;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4178 <= _1338;
        else
            _4178 <= _196;
    end
    assign _4525 = _4178 & _4524;
    assign _3746 = _2399 & _2144;
    assign _3747 = ~ _3746;
    assign _2436 = ~ g_rx_push_0;
    assign _2430 = g_bitpos + _3694;
    assign _2425 = ~ _2347;
    assign g_tx_bit = _2415 & _2423;
    assign _2426 = g_tx_bit & _2425;
    assign _2427 = _2426 & g_data_left;
    assign _2428 = _2383 | _2427;
    assign _2431 = _2428 ? _2430 : g_bitpos;
    assign _2433 = _2431 == _1346;
    assign _2434 = ~ _2433;
    assign _2395 = _2394 & _2144;
    assign _2435 = _2395 & _2434;
    assign _2437 = _2435 & _2436;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2440 <= _1338;
        else
            _2440 <= _2437;
    end
    assign _2388 = g_bitpos == _3730;
    assign _2375 = g_cnt[5:0];
    assign _2380 = _2375 < _2379;
    assign _2381 = ~ _2380;
    assign _2371 = g_cnt[15:6];
    assign _2373 = _2371 == _1350;
    assign _2374 = ~ _2373;
    assign _2382 = _2374 | _2381;
    assign _6760 = ~ _2146;
    assign _6761 = _2144 & _6760;
    assign _6762 = _6761 | _2401;
    assign _6765 = _6762 ? _1564 : _1565;
    assign _6753 = ~ _2423;
    assign _6754 = _2415 & _6753;
    assign _6755 = _803 | _6754;
    assign _6756 = _6755 | _6745;
    assign _6758 = _6756 ? _1565 : _6752;
    assign _6739 = g_run + _3694;
    assign _6736 = g_run + _3694;
    assign _6732 = vdd == g_last;
    assign _6730 = g_run == _1346;
    assign _6731 = ~ _6730;
    assign _6733 = _6731 & _6732;
    assign _6737 = _6733 ? _6736 : _3694;
    assign _6728 = _2338 == _1565;
    assign _6740 = _6728 ? _6739 : _6737;
    assign _6741 = _6740 == _2345;
    assign _6722 = g_run + _3694;
    assign _6718 = gnd == g_last;
    assign _6716 = g_run == _1346;
    assign _6717 = ~ _6716;
    assign _6719 = _6717 & _6718;
    assign _6723 = _6719 ? _6722 : _3694;
    assign _6714 = _2338 == _1565;
    assign _6725 = _6714 ? _1346 : _6723;
    assign _6726 = _6725 == _2345;
    assign _6742 = _4038 ? _6741 : _6726;
    assign _6743 = _2341 & _6742;
    assign _6744 = ~ _6743;
    assign _6710 = g_left == _5055;
    assign _6708 = g_left == _7829;
    assign _6711 = _5171 ? _6710 : _6708;
    assign _6703 = g_cnt + _7412;
    assign _6704 = _6703 == _2368;
    assign _6701 = g_cnt == _2368;
    assign _6705 = _2370 ? _6704 : _6701;
    assign _6699 = ~ _4047;
    assign _6700 = _2334 & _6699;
    assign _6706 = _6700 & _6705;
    assign _6712 = _6706 & _6711;
    assign _6745 = _6712 & _6744;
    assign _6747 = _6745 ? _1623 : _6698;
    assign _6749 = _4047 ? _2845 : _6747;
    assign _6695 = _2423 ? _6693 : _1623;
    assign _6689 = _2171 & _2169;
    assign _6691 = _6689 ? _1565 : g_mode;
    assign _6693 = _2403 ? _1565 : _6691;
    assign _6696 = _2415 ? _6695 : _6693;
    assign _5726 = _2423 ? _5725 : _5697;
    assign _5727 = _2415 ? _5726 : _5697;
    assign _197 = _5727;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5697 <= _1338;
        else
            _5697 <= _197;
    end
    assign _5739 = ~ _5725;
    assign _5737 = ~ f_lane0_out;
    assign _5738 = _5725 ? f_lane0_out : _5737;
    always @* begin
        case (_2172)
        0:
            _5740 = _5725;
        1:
            _5740 = _5738;
        2:
            _5740 = _5739;
        default:
            _5740 = _5725;
        endcase
    end
    assign _5741 = _2423 ? _5740 : _3971;
    assign _5742 = _2415 ? _5741 : f_lane0_out;
    assign _5734 = ~ _2414;
    assign _5731 = _2172 == _1565;
    assign _5728 = ~ _2144;
    assign _5729 = _2140 & _5728;
    assign _5732 = _5729 & _5731;
    assign _5733 = _5732 & _2333;
    assign _5735 = _5733 & _5734;
    assign _5743 = _5735 ? _5697 : _5742;
    assign _5745 = _4013 ? _3971 : _5743;
    assign _5747 = _2394 ? _3971 : _5745;
    assign _5749 = _3999 ? _3971 : _5747;
    assign _5751 = _3756 ? _3971 : _5749;
    assign _198 = _5751;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _198;
    end
    assign _4011 = _2162 == f_lane0_out;
    assign _4012 = ~ _4011;
    assign _2309 = _2303 == _1464;
    assign _2306 = _2224 == _2303;
    assign _2297 = _2188[15:2];
    assign _2298 = { _2845,
                     _2297 };
    assign _2294 = _2188[15:1];
    assign _2295 = { _1338,
                     _2294 };
    assign _2299 = _2295 + _2298;
    assign _2291 = _2188[15:1];
    assign _2292 = { _1338,
                     _2291 };
    assign _2289 = _2144 & _2174;
    assign _2300 = _2289 ? _2299 : _2292;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2303 <= _1464;
        else
            _2303 <= _2300;
    end
    assign _2304 = g_ph == _2303;
    assign _2288 = ~ _2287;
    assign _2305 = _2288 & _2304;
    assign _2280 = ~ g_hoff;
    assign _2257 = _2254[17:0];
    assign _2251 = _2191 + _2193;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2254 <= _1868;
        else
            _2254 <= _2251;
    end
    assign _2255 = _2254[18:18];
    assign _2256 = ~ _2255;
    assign _2258 = { _2256,
                     _2257 };
    assign _2249 = _2241[17:0];
    assign _2247 = _2241[18:18];
    assign _2248 = ~ _2247;
    assign _2250 = { _2248,
                     _2249 };
    assign _2259 = _2250 < _2258;
    assign _2244 = _2241[17:0];
    assign _2239 = ~ _2219;
    assign _2238 = ~ _2237;
    assign _2240 = _2238 & _2239;
    assign _2234 = { gnd,
                     g_ph };
    assign _2227 = g_ph == _1464;
    assign _2228 = { _2227,
                     _2227 };
    assign _2229 = { _2228,
                     _2228 };
    assign _2230 = { _2229,
                     _2229 };
    assign _2231 = { _2230,
                     _2230 };
    assign _2232 = { _2231,
                     _2227 };
    assign _2225 = { gnd,
                     _2224 };
    assign _2233 = _2225 | _2232;
    assign _2218 = ~ _2217;
    assign _6637 = ~ g_hoff;
    assign _6634 = _2171 & _2169;
    assign _6635 = _6634 & _2174;
    assign _6636 = _6635 ? _2217 : g_hoff;
    assign _2283 = _2267 < g_ph;
    assign _2284 = ~ _2283;
    assign _2224 = g_ph - _7412;
    assign _6620 = g_ph + _7412;
    assign _6621 = _2287 ? _6620 : g_ph;
    assign _6622 = _2281 ? _2224 : _6621;
    assign _6624 = _2177 ? _1464 : _6622;
    assign _6626 = _6624 + _7412;
    assign _5798 = _5794 == _1419;
    assign _5790 = { gnd,
                     _2188 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5793 <= _1419;
        else
            _5793 <= _5790;
    end
    assign _5784 = { gnd,
                     _2188 };
    assign _5786 = _5784 - _5565;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5789 <= _1419;
        else
            _5789 <= _5786;
    end
    assign _5762 = _325[0:0];
    assign _5763 = ~ _5762;
    assign _5758 = _1621[4:0];
    assign _5760 = _5758 == _3012;
    assign _5755 = _1621[5:5];
    assign _5757 = _5755 == _1338;
    assign _5761 = _5757 & _5760;
    assign _5764 = _5761 & _5763;
    assign _5765 = _5764 ? _1551 : _5754;
    assign _5766 = _4214 ? _5765 : _5754;
    assign _199 = _5766;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5754 <= _1573;
        else
            _5754 <= _199;
    end
    assign _5802 = { gnd,
                     _5754 };
    assign _5804 = _5803[7:0];
    assign _5805 = _5800 ? _5804 : _5775;
    assign _5806 = _5772 ? _5805 : _5775;
    assign _5808 = _3999 ? _1573 : _5806;
    assign _200 = _5808;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5775 <= _1573;
        else
            _5775 <= _200;
    end
    assign _5801 = { gnd,
                     _5775 };
    assign _5803 = _5801 + _5802;
    assign _5809 = _5803[8:8];
    assign _5810 = _5800 ? _5809 : g_extra_0;
    assign _5811 = _5772 ? _5810 : g_extra_0;
    assign _5813 = _3999 ? _1338 : _5811;
    assign _201 = _5813;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_extra_0 <= _1338;
        else
            g_extra_0 <= _201;
    end
    assign _5794 = g_extra_0 ? _5793 : _5789;
    assign _5780 = { gnd,
                     g_ph };
    assign _5795 = _5780 == _5794;
    assign _5778 = ~ _2287;
    assign _5777 = ~ _2281;
    assign _5779 = _5777 & _5778;
    assign _5796 = _5779 & _5795;
    assign _5799 = _2177 ? _5798 : _5796;
    assign _5776 = ~ _2146;
    assign _5800 = _5776 & _5799;
    assign _6628 = _5800 ? _1464 : _6626;
    assign _5771 = ~ _2146;
    assign _6617 = ~ _2478;
    assign _6610 = _2510 ? _3971 : _2505;
    assign _3944 = ~ _3943;
    assign _3937 = g_bitpos == _1346;
    assign _2345 = _2337[4:2];
    assign _6587 = g_run + _3694;
    assign _6588 = _4038 ? _6587 : _1346;
    assign _6583 = g_run + _3694;
    assign _6579 = _4038 == g_last;
    assign _6577 = g_run == _1346;
    assign _6578 = ~ _6577;
    assign _6580 = _6578 & _6579;
    assign _6584 = _6580 ? _6583 : _3694;
    assign _6575 = _2338 == _1565;
    assign _6589 = _6575 ? _6588 : _6584;
    assign _6590 = _4047 ? _6573 : _6589;
    assign _6569 = g_run + _3694;
    assign _6570 = _5725 ? _6569 : _1346;
    assign _6565 = g_run + _3694;
    assign _6561 = _5725 == g_last;
    assign _6559 = g_run == _1346;
    assign _6560 = ~ _6559;
    assign _6562 = _6560 & _6561;
    assign _6566 = _6562 ? _6565 : _3694;
    assign _6557 = _2338 == _1565;
    assign _6571 = _6557 ? _6570 : _6566;
    assign _5833 = _5832 ? _5830 : g_lim_0;
    assign _5834 = g_len_cap_0 ? _5833 : g_lim_0;
    assign _202 = _5834;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_lim_0 <= _1573;
        else
            g_lim_0 <= _202;
    end
    assign _2367 = { _1573,
                     g_lim_0 };
    assign _5842 = _325[0:0];
    assign _5843 = ~ _5842;
    assign _5838 = _1621[4:0];
    assign _5840 = _5838 == _3120;
    assign _5835 = _1621[5:5];
    assign _5837 = _5835 == _1338;
    assign _5841 = _5837 & _5840;
    assign _5844 = _5841 & _5843;
    assign _5845 = _5844 ? _1551 : _2361;
    assign _5846 = _4214 ? _5845 : _2361;
    assign _203 = _5846;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2361 <= _1573;
        else
            _2361 <= _203;
    end
    assign _5854 = _325[0:0];
    assign _5855 = ~ _5854;
    assign _5850 = _1621[4:0];
    assign _5852 = _5850 == _3126;
    assign _5847 = _1621[5:5];
    assign _5849 = _5847 == _1338;
    assign _5853 = _5849 & _5852;
    assign _5856 = _5853 & _5855;
    assign _5857 = _5856 ? _1551 : _2358;
    assign _5858 = _4214 ? _5857 : _2358;
    assign _204 = _5858;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2358 <= _1573;
        else
            _2358 <= _204;
    end
    assign _2362 = { _2358,
                     _2361 };
    assign _5087 = g_sr_0[14:0];
    assign _5088 = { _5087,
                     _4038 };
    assign _5859 = _2348 ? _5088 : g_sr_0;
    assign _5860 = _4047 ? g_sr_0 : _5859;
    assign _5861 = _2334 ? _5860 : g_sr_0;
    assign _5863 = _3999 ? _1464 : _5861;
    assign _205 = _5863;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_sr_0 <= _1464;
        else
            g_sr_0 <= _205;
    end
    assign _5825 = g_sr_0[3:0];
    assign _5871 = _325[0:0];
    assign _5872 = ~ _5871;
    assign _5867 = _1621[4:0];
    assign _5869 = _5867 == _3138;
    assign _5864 = _1621[5:5];
    assign _5866 = _5864 == _1338;
    assign _5870 = _5866 & _5869;
    assign _5873 = _5870 & _5872;
    assign _5874 = _5873 ? _1551 : _5823;
    assign _5875 = _4214 ? _5874 : _5823;
    assign _206 = _5875;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5823 <= _1573;
        else
            _5823 <= _206;
    end
    assign _5824 = _5823[3:0];
    assign _5826 = _5824 < _5825;
    assign _5827 = _5826 ? _5824 : _5825;
    assign _5829 = { _1338,
                     _5827,
                     _1346 };
    assign _2379 = _2378[5:0];
    assign _5819 = { _2845,
                     _2379 };
    assign _5830 = _5819 + _5829;
    assign _5831 = { _1573,
                     _5830 };
    assign _5832 = _5831 < _2362;
    assign _5901 = _5832 ? _3971 : g_len_known_0;
    assign _5883 = g_cnt[5:0];
    assign _5888 = _5883 == _5887;
    assign _5879 = g_cnt[15:6];
    assign _5881 = _5879 == _1350;
    assign _5877 = ~ _5082;
    assign _5876 = _2378[7:7];
    assign _5878 = _5876 & _5877;
    assign _5882 = _5878 & _5881;
    assign _5889 = _5882 & _5888;
    assign _5891 = _5889 ? _3971 : g_len_cap_0;
    assign _5892 = _2370 ? _5891 : g_len_cap_0;
    assign _5893 = _2348 ? _5892 : g_len_cap_0;
    assign _5894 = _4047 ? g_len_cap_0 : _5893;
    assign _5895 = _2334 ? _5894 : g_len_cap_0;
    assign _5897 = g_len_cap_0 ? _1338 : _5895;
    assign _5899 = _3999 ? _1338 : _5897;
    assign _207 = _5899;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_len_cap_0 <= _1338;
        else
            g_len_cap_0 <= _207;
    end
    assign _5902 = g_len_cap_0 ? _5901 : g_len_known_0;
    assign _5904 = _3999 ? _1338 : _5902;
    assign _208 = _5904;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_len_known_0 <= _1338;
        else
            g_len_known_0 <= _208;
    end
    assign _2368 = g_len_known_0 ? _2367 : _2362;
    assign _6549 = g_cnt + _7412;
    assign _6550 = _2370 ? _6549 : _6547;
    assign _6551 = _2348 ? _6550 : _6547;
    assign _6524 = _4047 ? _6523 : _4038;
    assign _5722 = _5714[7:7];
    assign _5721 = _5714[6:6];
    assign _5720 = _5714[5:5];
    assign _5719 = _5714[4:4];
    assign _5718 = _5714[3:3];
    assign _5717 = _5714[2:2];
    assign _5716 = _5714[1:1];
    assign _5712 = _5704[7:7];
    assign _5711 = _5704[6:6];
    assign _5710 = _5704[5:5];
    assign _5709 = _5704[4:4];
    assign _5708 = _5704[3:3];
    assign _5707 = _5704[2:2];
    assign _5706 = _5704[1:1];
    assign _2969 = _352[127:120];
    assign _2968 = _352[119:112];
    assign _2967 = _352[111:104];
    assign _2966 = _352[103:96];
    assign _2965 = _352[95:88];
    assign _2964 = _352[87:80];
    assign _2963 = _352[79:72];
    assign _2962 = _352[71:64];
    assign _2961 = _352[63:56];
    assign _2960 = _352[55:48];
    assign _2959 = _352[47:40];
    assign _2958 = _352[39:32];
    assign _2957 = _352[31:24];
    assign _2956 = _352[23:16];
    assign _2955 = _352[15:8];
    assign _2954 = _352[7:0];
    always @* begin
        case (_1643)
        0:
            _1653 = f_pkt_wa0;
        1:
            _1653 = f_pkt_wa1;
        2:
            _1653 = _1652;
        default:
            _1653 = _1652;
        endcase
    end
    assign _2584 = f_pkt_addr0[11:0];
    assign _5905 = f_pkt_addr0[11:0];
    assign _5906 = f_pkt_acc0 ? _5905 : f_pkt_wa0;
    assign _209 = _5906;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wa0 <= _1580;
        else
            f_pkt_wa0 <= _209;
    end
    assign _2585 = f_pkt_tx_req0 ? _2584 : f_pkt_wa0;
    assign _2581 = f_pkt_addr1[11:0];
    assign _5907 = f_pkt_addr1[11:0];
    assign _5908 = f_pkt_acc1 ? _5907 : f_pkt_wa1;
    assign _210 = _5908;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wa1 <= _1580;
        else
            f_pkt_wa1 <= _210;
    end
    assign _2582 = f_pkt_tx_req1 ? _2581 : f_pkt_wa1;
    assign _1742 = ~ f_sweeping;
    assign _5933 = 12'b000000000001;
    assign _5934 = _5918 + _5933;
    assign _5935 = _5932 ? _5934 : _5923;
    assign _5936 = _4122 ? _5935 : _5923;
    assign _5922 = _5920 + _5933;
    assign _5923 = _5915 ? _5922 : _5918;
    assign _5937 = _4117 ? _5936 : _5923;
    assign _211 = _5937;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5918 <= _1580;
        else
            _5918 <= _211;
    end
    assign _5941 = _5932 ? _5918 : _5940;
    assign _5942 = _4122 ? _5941 : _5940;
    assign _5919 = _1621[11:8];
    assign _5920 = { _5919,
                     _1551 };
    assign _5938 = _1621[11:0];
    assign _5939 = _1716 ? _5938 : _1729;
    assign _5940 = _5915 ? _5920 : _5939;
    assign _5943 = _4117 ? _5942 : _5940;
    assign _212 = _5943;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1729 <= _1580;
        else
            _1729 <= _212;
    end
    assign _1730 = { gnd,
                     _1729 };
    assign _1736 = _1730 < _1735;
    assign _1737 = _1726 & _1736;
    assign _5947 = ~ _5946;
    assign _5948 = f_pkt_gh & _5947;
    assign _213 = _5948;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2947 <= _1338;
        else
            _2947 <= _213;
    end
    assign _5962 = _1643 == _1565;
    assign _5963 = f_rmw_go & _5962;
    assign _5954 = _5932 ? _1338 : _5952;
    assign _5955 = _4122 ? _5954 : _5952;
    assign _5950 = _1716 ? _3971 : _1726;
    assign _5952 = _5915 ? _1338 : _5950;
    assign _5956 = _4117 ? _5955 : _5952;
    assign _214 = _5956;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1726 <= _1338;
        else
            _1726 <= _214;
    end
    assign _5957 = _1743 ? _1726 : _5946;
    assign _215 = _5957;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5946 <= _1338;
        else
            _5946 <= _215;
    end
    assign _5959 = ~ _5946;
    assign _2548 = f_pkt_tx_req1 | _2541;
    assign _2549 = ~ _2548;
    assign _2545 = f_pkt_tx_req0 | _2515;
    assign _2546 = ~ _2545;
    assign _2547 = _2494 & _2546;
    assign _2550 = _2547 & _2549;
    assign f_pkt_gh = _2550 & _2553;
    assign _5960 = f_pkt_gh & _5959;
    assign _5964 = _5960 | _5963;
    assign _5966 = _5964 ? _1338 : _2553;
    assign _5968 = _1743 ? _3971 : _5966;
    assign _5970 = f_spec_we ? _1338 : _5968;
    assign _216 = _5970;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2553 <= _1338;
        else
            _2553 <= _216;
    end
    assign _5971 = _2553 | _2947;
    assign _217 = _5971;
    assign _1738 = _217 | _1737;
    assign _1739 = _1723 & _1738;
    assign _1740 = ~ _1739;
    assign _5975 = _1527 ? _1338 : _5973;
    assign _5976 = _4122 ? _5975 : _5973;
    assign _5973 = _5915 ? _3971 : _5930;
    assign _5977 = _4117 ? _5976 : _5973;
    assign _218 = _5977;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5930 <= _1338;
        else
            _5930 <= _218;
    end
    assign _5931 = ~ _5930;
    assign _5926 = _1535 == _3730;
    assign _5924 = _1527 & _1532;
    assign _5927 = _5924 & _5926;
    assign _5932 = _5927 & _5931;
    assign _5984 = _5932 ? _3971 : _5982;
    assign _5985 = _4122 ? _5984 : _5982;
    assign _1715 = _1535 == _3730;
    assign _1716 = _1534 & _1715;
    assign _5980 = _1716 ? _3971 : _1338;
    assign _5914 = _1535 == _3730;
    assign _5910 = _1525 == _1565;
    assign _5911 = _1522 & _5910;
    assign _5912 = _5911 & _1532;
    assign _5915 = _5912 & _5914;
    assign _5982 = _5915 ? _3971 : _5980;
    assign _5986 = _4117 ? _5985 : _5982;
    assign _219 = _5986;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1723 <= _1338;
        else
            _1723 <= _219;
    end
    assign _1741 = _1723 & _1740;
    assign _1743 = _1741 & _1742;
    assign _5987 = _1743 ? _1729 : _1652;
    assign _220 = _5987;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1652 <= _1580;
        else
            _1652 <= _220;
    end
    assign _2540 = _2014 & _1756;
    assign _2541 = _2540 & f_pkt_wv1;
    assign _2128 = f_pkt_addr1 < _1735;
    assign _2129 = ~ _2128;
    assign _2123 = { gnd,
                     _2107 };
    assign _5995 = _325[1:1];
    assign _5996 = ~ _5995;
    assign _5991 = _1621[4:0];
    assign _5993 = _5991 == _3144;
    assign _5988 = _1621[5:5];
    assign _5990 = _5988 == _3971;
    assign _5994 = _5990 & _5993;
    assign _5997 = _5994 & _5996;
    assign _5998 = _5997 ? _1551 : _2120;
    assign _5999 = _4214 ? _5998 : _2120;
    assign _221 = _5999;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2120 <= _1573;
        else
            _2120 <= _221;
    end
    assign _6007 = _325[1:1];
    assign _6008 = ~ _6007;
    assign _6003 = _1621[4:0];
    assign _6005 = _6003 == _3150;
    assign _6000 = _1621[5:5];
    assign _6002 = _6000 == _3971;
    assign _6006 = _6002 & _6005;
    assign _6009 = _6006 & _6008;
    assign _6010 = _6009 ? _1551 : _2116;
    assign _6011 = _4214 ? _6010 : _2116;
    assign _222 = _6011;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2116 <= _1573;
        else
            _2116 <= _222;
    end
    assign _2117 = _2116[3:0];
    assign _2121 = { _2117,
                     _2120 };
    assign _2122 = { gnd,
                     _2121 };
    assign f_pkt_addr1 = _2122 + _2123;
    assign _2125 = f_pkt_addr1[12:12];
    assign _2126 = ~ _2125;
    assign _6019 = _325[1:1];
    assign _6020 = ~ _6019;
    assign _6015 = _1621[4:0];
    assign _6017 = _6015 == _3156;
    assign _6012 = _1621[5:5];
    assign _6014 = _6012 == _3971;
    assign _6018 = _6014 & _6017;
    assign _6021 = _6018 & _6020;
    assign _6022 = _6021 ? _1551 : _2111;
    assign _6023 = _4214 ? _6022 : _2111;
    assign _223 = _6023;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2111 <= _1573;
        else
            _2111 <= _223;
    end
    assign _2108 = _2013[3:0];
    assign _2112 = { _2108,
                     _2111 };
    assign _6037 = _2107 + _5933;
    assign _6034 = _2107 + _5933;
    assign _6032 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6035 = _6032 ? _6034 : _2107;
    assign _2101 = _1643 == _1564;
    assign f_pkt_wr1 = f_rmw_go & _2101;
    assign _6025 = f_pkt_wr1 ? _1338 : f_pkt_wv1;
    assign _6027 = f_pkt_acc1 ? _3971 : _6025;
    assign _6029 = f_spec_we ? _1338 : _6027;
    assign _224 = _6029;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wv1 <= _1338;
        else
            f_pkt_wv1 <= _224;
    end
    assign _2062 = ~ f_pkt_wv1;
    assign _2103 = _2062 | f_pkt_wr1;
    assign _2057 = _2014 & _1756;
    assign f_pkt_push1 = _2056 & _2057;
    assign _2104 = f_pkt_push1 & _2103;
    assign f_pkt_acc1 = _2104 & _2130;
    assign _6038 = f_pkt_acc1 ? _6037 : _6035;
    assign _6040 = _6031 ? _1580 : _6038;
    assign _225 = _6040;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2107 <= _1580;
        else
            _2107 <= _225;
    end
    assign _2113 = _2107 < _2112;
    assign _2127 = _2113 & _2126;
    assign _2130 = _2127 & _2129;
    assign _6047 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6049 = _6031 ? _1338 : _6047;
    assign _6051 = _6046 ? _1338 : _6049;
    assign _226 = _6051;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2536 <= _1338;
        else
            _2536 <= _226;
    end
    assign _2537 = ~ _2536;
    assign _2532 = ~ _2531;
    assign _6053 = _6031 ? _3971 : _2525;
    assign _6055 = _6046 ? _1338 : _6053;
    assign _227 = _6055;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2525 <= _1338;
        else
            _2525 <= _227;
    end
    assign _2521 = ~ _1756;
    assign _2522 = _2014 & _2521;
    assign _2526 = _2522 & _2525;
    assign _2528 = _2526 & _2527;
    assign _2533 = _2528 & _2532;
    assign _2538 = _2533 & _2537;
    assign f_pkt_tx_req1 = _2538 & _2130;
    assign _2542 = f_pkt_tx_req1 | _2541;
    assign _6107 = f_pkt_wr0 ? _1338 : f_pkt_wv0;
    assign _2476 = f_pkt_addr0 < _1735;
    assign _2477 = ~ _2476;
    assign _2471 = { gnd,
                     _2455 };
    assign _6063 = _325[0:0];
    assign _6064 = ~ _6063;
    assign _6059 = _1621[4:0];
    assign _6061 = _6059 == _3144;
    assign _6056 = _1621[5:5];
    assign _6058 = _6056 == _1338;
    assign _6062 = _6058 & _6061;
    assign _6065 = _6062 & _6064;
    assign _6066 = _6065 ? _1551 : _2468;
    assign _6067 = _4214 ? _6066 : _2468;
    assign _228 = _6067;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2468 <= _1573;
        else
            _2468 <= _228;
    end
    assign _6075 = _325[0:0];
    assign _6076 = ~ _6075;
    assign _6071 = _1621[4:0];
    assign _6073 = _6071 == _3150;
    assign _6068 = _1621[5:5];
    assign _6070 = _6068 == _1338;
    assign _6074 = _6070 & _6073;
    assign _6077 = _6074 & _6076;
    assign _6078 = _6077 ? _1551 : _2464;
    assign _6079 = _4214 ? _6078 : _2464;
    assign _229 = _6079;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2464 <= _1573;
        else
            _2464 <= _229;
    end
    assign _2465 = _2464[3:0];
    assign _2469 = { _2465,
                     _2468 };
    assign _2470 = { gnd,
                     _2469 };
    assign f_pkt_addr0 = _2470 + _2471;
    assign _2473 = f_pkt_addr0[12:12];
    assign _2474 = ~ _2473;
    assign _6087 = _325[0:0];
    assign _6088 = ~ _6087;
    assign _6083 = _1621[4:0];
    assign _6085 = _6083 == _3156;
    assign _6080 = _1621[5:5];
    assign _6082 = _6080 == _1338;
    assign _6086 = _6082 & _6085;
    assign _6089 = _6086 & _6088;
    assign _6090 = _6089 ? _1551 : _2459;
    assign _6091 = _4214 ? _6090 : _2459;
    assign _230 = _6091;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2459 <= _1573;
        else
            _2459 <= _230;
    end
    assign _2456 = _2398[3:0];
    assign _2460 = { _2456,
                     _2459 };
    assign _6097 = _2455 + _5933;
    assign _6094 = _2455 + _5933;
    assign _6092 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6095 = _6092 ? _6094 : _2455;
    assign _6098 = f_pkt_acc0 ? _6097 : _6095;
    assign _6100 = _5470 ? _1580 : _6098;
    assign _231 = _6100;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2455 <= _1580;
        else
            _2455 <= _231;
    end
    assign _2461 = _2455 < _2460;
    assign _2475 = _2461 & _2474;
    assign _2478 = _2475 & _2477;
    assign _6103 = f_pkt_g1 ? _1564 : _1565;
    assign _6105 = f_pkt_g0 ? _2845 : _6103;
    assign _232 = _6105;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1643 <= _2845;
        else
            _1643 <= _232;
    end
    assign _2449 = _1643 == _2845;
    assign f_pkt_wr0 = f_rmw_go & _2449;
    assign _2447 = ~ f_pkt_wv0;
    assign _2451 = _2447 | f_pkt_wr0;
    assign _2442 = _2399 & _2144;
    assign f_pkt_push0 = _2441 & _2442;
    assign _2452 = f_pkt_push0 & _2451;
    assign f_pkt_acc0 = _2452 & _2478;
    assign _6109 = f_pkt_acc0 ? _3971 : _6107;
    assign _6111 = f_spec_we ? _1338 : _6109;
    assign _233 = _6111;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pkt_wv0 <= _1338;
        else
            f_pkt_wv0 <= _233;
    end
    assign _2514 = _2399 & _2144;
    assign _2515 = _2514 & f_pkt_wv0;
    assign _2518 = f_pkt_tx_req0 | _2515;
    assign _2519 = ~ _2518;
    assign _2520 = _2494 & _2519;
    assign f_pkt_g1 = _2520 & _2542;
    assign _2583 = f_pkt_g1 ? _2582 : _1652;
    assign _2586 = f_pkt_g0 ? _2585 : _2583;
    assign _2098 = ~ _2097;
    assign f_rmw_go = _2065 & _2098;
    assign _2587 = f_rmw_go ? _1653 : _2586;
    assign _6112 = _2587[3:0];
    assign _234 = _6112;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2953 <= _1700;
        else
            _2953 <= _234;
    end
    always @* begin
        case (_2953)
        0:
            _2970 = _2954;
        1:
            _2970 = _2955;
        2:
            _2970 = _2956;
        3:
            _2970 = _2957;
        4:
            _2970 = _2958;
        5:
            _2970 = _2959;
        6:
            _2970 = _2960;
        7:
            _2970 = _2961;
        8:
            _2970 = _2962;
        9:
            _2970 = _2963;
        10:
            _2970 = _2964;
        11:
            _2970 = _2965;
        12:
            _2970 = _2966;
        13:
            _2970 = _2967;
        14:
            _2970 = _2968;
        default:
            _2970 = _2969;
        endcase
    end
    assign _6113 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6115 = _5470 ? _1338 : _6113;
    assign _6117 = _5468 ? _1338 : _6115;
    assign _235 = _6117;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2510 <= _1338;
        else
            _2510 <= _235;
    end
    assign _6121 = _2510 ? _2970 : _6120;
    assign _236 = _6121;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6120 <= _1573;
        else
            _6120 <= _236;
    end
    assign _237 = _6120;
    assign _4719 = _4531 == _3186;
    assign _4720 = _4528 & _4719;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4721 <= _503;
        else
            if (_4720)
                _4721 <= _4521;
    end
    assign _4713 = _4531 == _3180;
    assign _4714 = _4528 & _4713;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4715 <= _503;
        else
            if (_4714)
                _4715 <= _4521;
    end
    assign _4707 = _4531 == _3174;
    assign _4708 = _4528 & _4707;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4709 <= _503;
        else
            if (_4708)
                _4709 <= _4521;
    end
    assign _4701 = _4531 == _3168;
    assign _4702 = _4528 & _4701;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4703 <= _503;
        else
            if (_4702)
                _4703 <= _4521;
    end
    assign _4695 = _4531 == _3162;
    assign _4696 = _4528 & _4695;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4697 <= _503;
        else
            if (_4696)
                _4697 <= _4521;
    end
    assign _4689 = _4531 == _3156;
    assign _4690 = _4528 & _4689;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4691 <= _503;
        else
            if (_4690)
                _4691 <= _4521;
    end
    assign _4683 = _4531 == _3150;
    assign _4684 = _4528 & _4683;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4685 <= _503;
        else
            if (_4684)
                _4685 <= _4521;
    end
    assign _4677 = _4531 == _3144;
    assign _4678 = _4528 & _4677;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4679 <= _503;
        else
            if (_4678)
                _4679 <= _4521;
    end
    assign _4671 = _4531 == _3138;
    assign _4672 = _4528 & _4671;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4673 <= _503;
        else
            if (_4672)
                _4673 <= _4521;
    end
    assign _4665 = _4531 == _3132;
    assign _4666 = _4528 & _4665;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4667 <= _503;
        else
            if (_4666)
                _4667 <= _4521;
    end
    assign _4659 = _4531 == _3126;
    assign _4660 = _4528 & _4659;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4661 <= _503;
        else
            if (_4660)
                _4661 <= _4521;
    end
    assign _4653 = _4531 == _3120;
    assign _4654 = _4528 & _4653;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4655 <= _503;
        else
            if (_4654)
                _4655 <= _4521;
    end
    assign _4647 = _4531 == _3114;
    assign _4648 = _4528 & _4647;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4649 <= _503;
        else
            if (_4648)
                _4649 <= _4521;
    end
    assign _4641 = _4531 == _3108;
    assign _4642 = _4528 & _4641;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4643 <= _503;
        else
            if (_4642)
                _4643 <= _4521;
    end
    assign _4635 = _4531 == _3102;
    assign _4636 = _4528 & _4635;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4637 <= _503;
        else
            if (_4636)
                _4637 <= _4521;
    end
    assign _4629 = _4531 == _3096;
    assign _4630 = _4528 & _4629;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4631 <= _503;
        else
            if (_4630)
                _4631 <= _4521;
    end
    assign _4623 = _4531 == _3090;
    assign _4624 = _4528 & _4623;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4625 <= _503;
        else
            if (_4624)
                _4625 <= _4521;
    end
    assign _4617 = _4531 == _3084;
    assign _4618 = _4528 & _4617;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4619 <= _503;
        else
            if (_4618)
                _4619 <= _4521;
    end
    assign _4611 = _4531 == _3078;
    assign _4612 = _4528 & _4611;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4613 <= _503;
        else
            if (_4612)
                _4613 <= _4521;
    end
    assign _4605 = _4531 == _3072;
    assign _4606 = _4528 & _4605;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4607 <= _503;
        else
            if (_4606)
                _4607 <= _4521;
    end
    assign _4599 = _4531 == _3066;
    assign _4600 = _4528 & _4599;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4601 <= _503;
        else
            if (_4600)
                _4601 <= _4521;
    end
    assign _4593 = _4531 == _3060;
    assign _4594 = _4528 & _4593;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4595 <= _503;
        else
            if (_4594)
                _4595 <= _4521;
    end
    assign _4587 = _4531 == _3054;
    assign _4588 = _4528 & _4587;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4589 <= _503;
        else
            if (_4588)
                _4589 <= _4521;
    end
    assign _4581 = _4531 == _3048;
    assign _4582 = _4528 & _4581;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4583 <= _503;
        else
            if (_4582)
                _4583 <= _4521;
    end
    assign _4575 = _4531 == _3042;
    assign _4576 = _4528 & _4575;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4577 <= _503;
        else
            if (_4576)
                _4577 <= _4521;
    end
    assign _4569 = _4531 == _3036;
    assign _4570 = _4528 & _4569;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4571 <= _503;
        else
            if (_4570)
                _4571 <= _4521;
    end
    assign _4563 = _4531 == _3030;
    assign _4564 = _4528 & _4563;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4565 <= _503;
        else
            if (_4564)
                _4565 <= _4521;
    end
    assign _4557 = _4531 == _3024;
    assign _4558 = _4528 & _4557;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4559 <= _503;
        else
            if (_4558)
                _4559 <= _4521;
    end
    assign _4551 = _4531 == _3018;
    assign _4552 = _4528 & _4551;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4553 <= _503;
        else
            if (_4552)
                _4553 <= _4521;
    end
    assign _4545 = _4531 == _3012;
    assign _4546 = _4528 & _4545;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4547 <= _503;
        else
            if (_4546)
                _4547 <= _4521;
    end
    assign _4539 = _4531 == _3006;
    assign _4540 = _4528 & _4539;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4541 <= _503;
        else
            if (_4540)
                _4541 <= _4521;
    end
    assign _6123 = _4531 + _3006;
    assign _6124 = _4528 ? _6123 : _4531;
    assign _238 = _6124;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4531 <= _3000;
        else
            _4531 <= _238;
    end
    assign _4533 = _4531 == _3000;
    assign _4534 = _4528 & _4533;
    assign _6132 = _6131 ? g_byte_0 : _6129;
    assign _6130 = _6126 ? g_byte_0 : _6129;
    assign _6133 = _3791 ? _6132 : _6130;
    assign _239 = _6133;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6129 <= _1573;
        else
            _6129 <= _239;
    end
    assign _6256 = _3784 ? _6129 : g_byte_0;
    assign _6141 = _6140 ? f_eng_d : _6138;
    assign _6139 = _6135 ? f_eng_d : _6138;
    assign _6142 = _3853 ? _6141 : _6139;
    assign _6143 = _246 ? _6138 : _6142;
    assign _240 = _6143;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6138 <= _1573;
        else
            _6138 <= _240;
    end
    assign _4501 = f_rx_sr[0:0];
    assign _4503 = { _4501,
                     _1560 };
    assign _4499 = f_rx_sr[7:7];
    assign _4500 = { _1560,
                     _4499 };
    assign _4504 = f_rx_msb ? _4503 : _4500;
    assign _4494 = f_rx_sr[1:0];
    assign _4496 = { _4494,
                     _7829 };
    assign _4492 = f_rx_sr[7:6];
    assign _4493 = { _7829,
                     _4492 };
    assign _4497 = f_rx_msb ? _4496 : _4493;
    assign _4487 = f_rx_sr[2:0];
    assign _4489 = { _4487,
                     _3000 };
    assign _4485 = f_rx_sr[7:5];
    assign _4486 = { _3000,
                     _4485 };
    assign _4490 = f_rx_msb ? _4489 : _4486;
    assign _4480 = f_rx_sr[3:0];
    assign _4482 = { _4480,
                     _1700 };
    assign _4478 = f_rx_sr[7:4];
    assign _4479 = { _1700,
                     _4478 };
    assign _4483 = f_rx_msb ? _4482 : _4479;
    assign _4473 = f_rx_sr[4:0];
    assign _4475 = { _4473,
                     _1346 };
    assign _4471 = f_rx_sr[7:3];
    assign _4472 = { _1346,
                     _4471 };
    assign _4476 = f_rx_msb ? _4475 : _4472;
    assign _4466 = f_rx_sr[5:0];
    assign _4468 = { _4466,
                     _2845 };
    assign _4464 = f_rx_sr[7:2];
    assign _4465 = { _2845,
                     _4464 };
    assign _4469 = f_rx_msb ? _4468 : _4465;
    assign _4459 = f_rx_sr[6:0];
    assign _4461 = { _4459,
                     _1338 };
    assign _4457 = f_rx_sr[7:1];
    assign _4458 = { _1338,
                     _4457 };
    assign _4462 = f_rx_msb ? _4461 : _4458;
    assign _6147 = f_a_rx_op == _1565;
    assign _6149 = _6147 ? _3971 : f_rx_msb;
    assign _6145 = f_a_rx_op == _1564;
    assign _6151 = _6145 ? _1338 : _6149;
    assign _6152 = f_act_en ? _6151 : f_rx_msb;
    assign _241 = _6152;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_rx_msb <= _1338;
        else
            f_rx_msb <= _241;
    end
    assign _4455 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4450 = f_rx_n[2:0];
    assign _4451 = _1346 - _4450;
    always @* begin
        case (_4451)
        0:
            _4505 = _4455;
        1:
            _4505 = _4462;
        2:
            _4505 = _4469;
        3:
            _4505 = _4476;
        4:
            _4505 = _4483;
        5:
            _4505 = _4490;
        6:
            _4505 = _4497;
        default:
            _4505 = _4504;
        endcase
    end
    assign _6199 = _6181[3:0];
    assign _6198 = f_rx_sr[3:0];
    assign _6200 = { _6198,
                     _6199 };
    assign _6196 = _6181[1:0];
    assign _6195 = f_rx_sr[5:0];
    assign _6197 = { _6195,
                     _6196 };
    assign _6193 = _6181[0:0];
    assign _6192 = f_rx_sr[6:0];
    assign _6194 = { _6192,
                     _6193 };
    always @* begin
        case (_6160)
        0:
            _6201 = _6194;
        1:
            _6201 = _6197;
        2:
            _6201 = _6200;
        default:
            _6201 = _6181;
        endcase
    end
    assign _6189 = f_rx_sr[7:4];
    assign _6188 = _6181[3:0];
    assign _6190 = { _6188,
                     _6189 };
    assign _6186 = f_rx_sr[7:2];
    assign _6185 = _6181[1:0];
    assign _6187 = { _6185,
                     _6186 };
    assign _6183 = f_rx_sr[7:1];
    always @* begin
        case (_6160)
        0:
            _6180 = _2702;
        1:
            _6180 = _2703;
        2:
            _6180 = _2704;
        default:
            _6180 = _1571;
        endcase
    end
    assign _6173 = _6171[7:4];
    assign _6174 = { _1700,
                     _6173 };
    assign _6169 = _6167[7:2];
    assign _6170 = { _2845,
                     _6169 };
    assign _6165 = _409[7:1];
    assign _6166 = { _1338,
                     _6165 };
    assign _6163 = f_w_rx_pin[0:0];
    assign _6167 = _6163 ? _6166 : _409;
    assign _6162 = f_w_rx_pin[1:1];
    assign _6171 = _6162 ? _6170 : _6167;
    assign _6161 = f_w_rx_pin[2:2];
    assign _6175 = _6161 ? _6174 : _6171;
    assign _6181 = _6175 & _6180;
    assign _6182 = _6181[0:0];
    assign _6184 = { _6182,
                     _6183 };
    always @* begin
        case (_6160)
        0:
            _6191 = _6184;
        1:
            _6191 = _6187;
        2:
            _6191 = _6190;
        default:
            _6191 = _6181;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6202 = f_rx_sr;
        1:
            _6202 = _6191;
        2:
            _6202 = _6201;
        default:
            _6202 = f_rx_sr;
        endcase
    end
    assign _6203 = f_act_en ? _6202 : f_rx_sr;
    assign _242 = _6203;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_rx_sr <= _1573;
        else
            f_rx_sr <= _242;
    end
    assign _4506 = f_partial ? _4505 : f_rx_sr;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_eng_d <= _1573;
        else
            f_eng_d <= _4506;
    end
    assign _6140 = f_eng_wait & f_eng_push;
    assign _6246 = _6140 ? f_eng_wait : _1338;
    assign _6134 = ~ f_eng_wait;
    assign _6135 = _6134 & f_eng_push;
    assign _6244 = _6135 ? _3971 : f_eng_wait;
    assign _6233 = _6231[3:0];
    assign _6159 = _6155[4:3];
    assign _6216 = _1551[4:0];
    assign _6212 = _1621[3:0];
    assign _6214 = _6212 == _1664;
    assign _6209 = _1621[4:4];
    assign _6210 = ~ _6209;
    assign _6207 = _1621[5:5];
    assign _6205 = _1535 == _1346;
    assign _6206 = _1534 & _6205;
    assign _6208 = _6206 & _6207;
    assign _6211 = _6208 & _6210;
    assign _6215 = _6211 & _6214;
    assign _6217 = _6215 ? _6216 : _6155;
    assign _243 = _6217;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6155 <= _3000;
        else
            _6155 <= _243;
    end
    assign _6156 = _6155[2:0];
    assign _6157 = f_w_rx_pin == _6156;
    assign _6160 = _6157 ? _6159 : _2845;
    always @* begin
        case (_6160)
        0:
            _6230 = _3006;
        1:
            _6230 = _3012;
        2:
            _6230 = _3024;
        default:
            _6230 = _3048;
        endcase
    end
    assign _6225 = { gnd,
                     f_rx_n };
    assign _6231 = _6225 + _6230;
    assign _6232 = _3048 < _6231;
    assign _6235 = _6232 ? _1676 : _6233;
    assign _6221 = f_a_rx_op == _1623;
    assign _6223 = _6221 ? _1700 : f_rx_n;
    assign _6219 = f_a_rx_op == _1565;
    assign _6236 = _6219 ? _6235 : _6223;
    assign _6218 = f_a_rx_op == _1564;
    assign _6237 = _6218 ? _6235 : _6236;
    assign _6238 = f_act_en ? _6237 : f_rx_n;
    assign _244 = _6238;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_rx_n <= _1700;
        else
            f_rx_n <= _244;
    end
    assign _3840 = f_rx_n == _1700;
    assign _3841 = ~ _3840;
    assign _2698 = _914[102:100];
    assign _2697 = _908[102:100];
    assign _2696 = _902[102:100];
    assign _2695 = _402[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2695;
        1:
            f_w_rx_pin = _2696;
        2:
            f_w_rx_pin = _2697;
        default:
            f_w_rx_pin = _2698;
        endcase
    end
    assign _3833 = f_w_rx_pin[0:0];
    assign _3832 = ~ f_entry_now;
    assign f_partial = _3832 & _3833;
    assign _3835 = ~ f_partial;
    assign _3842 = _3835 | _3841;
    assign _2690 = _914[97:96];
    assign _2689 = _908[97:96];
    assign _2688 = _902[97:96];
    assign _2687 = _402[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2687;
        1:
            f_w_rx_op = _2688;
        2:
            f_w_rx_op = _2689;
        default:
            f_w_rx_op = _2690;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2845 : f_w_rx_op;
    assign _3830 = f_a_rx_op == _1623;
    assign _3831 = f_act_en & _3830;
    assign _3843 = _3831 & _3842;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_eng_push <= _1338;
        else
            f_eng_push <= _3843;
    end
    assign _3852 = f_eng_wait | f_eng_push;
    assign _3849 = _3784 | _3787;
    assign _3850 = ~ _3849;
    assign _3848 = ~ _3748;
    assign _3851 = _3848 & _3850;
    assign _3853 = _3851 & _3852;
    assign _6247 = _3853 ? _6246 : _6244;
    assign _5243 = _1484[6:6];
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6241 <= _1338;
        else
            _6241 <= f_viol_now;
    end
    assign _245 = _6241;
    assign _6242 = _245 & _5243;
    assign _246 = _6242;
    assign _6249 = _246 ? _1338 : _6247;
    assign _247 = _6249;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_eng_wait <= _1338;
        else
            f_eng_wait <= _247;
    end
    assign _6255 = f_eng_wait ? _6138 : f_eng_d;
    assign _6131 = _3784 & _3787;
    assign _6253 = _6131 ? _3784 : _1338;
    assign _3785 = _2014 & _1756;
    assign _3786 = ~ _3785;
    assign _2051 = ~ g_rx_push;
    assign _2045 = g_bitpos_0 + _3694;
    assign _2040 = ~ _1962;
    assign g_tx_bit_0 = _2030 & _2038;
    assign _2041 = g_tx_bit_0 & _2040;
    assign _2042 = _2041 & g_data_left_0;
    assign _2043 = _1998 | _2042;
    assign _2046 = _2043 ? _2045 : g_bitpos_0;
    assign _2048 = _2046 == _1346;
    assign _2049 = ~ _2048;
    assign _2010 = _2009 & _1756;
    assign _2050 = _2010 & _2049;
    assign _2052 = _2050 & _2051;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2055 <= _1338;
        else
            _2055 <= _2052;
    end
    assign _2003 = g_bitpos_0 == _3730;
    assign g_rx_push = _1998 & _2003;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_push_r <= _1338;
        else
            g_push_r <= g_rx_push;
    end
    assign _2056 = g_push_r | _2055;
    assign _3787 = _2056 & _3786;
    assign _6125 = ~ _3784;
    assign _6126 = _6125 & _3787;
    assign _6251 = _6126 ? _3971 : _3784;
    assign _6254 = _3791 ? _6253 : _6251;
    assign _248 = _6254;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _3784 <= _1338;
        else
            _3784 <= _248;
    end
    assign _3790 = _3784 | _3787;
    assign _3789 = ~ _3748;
    assign _3791 = _3789 & _3790;
    assign _6257 = _3791 ? _6256 : _6255;
    assign _6258 = _3748 ? g_byte : _6257;
    assign _249 = _6258;
    assign _250 = _249;
    assign _4520 = { gnd,
                     _250 };
    assign _6259 = _5691 ? _1551 : _4518;
    assign _251 = _6259;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4518 <= _1573;
        else
            _4518 <= _251;
    end
    assign _6260 = _1621[15:15];
    assign _5690 = _1535 == _3712;
    assign _5691 = _1534 & _5690;
    assign _6261 = _5691 ? _6260 : _4515;
    assign _252 = _6261;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4515 <= _1338;
        else
            _4515 <= _252;
    end
    assign _4519 = { _4515,
                     _4518 };
    assign _4521 = _288 ? _4520 : _4519;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4535 <= _503;
        else
            if (_4534)
                _4535 <= _4521;
    end
    assign _6267 = _4512 + _3006;
    assign _6264 = ~ f_tx_empty;
    assign _3962 = ~ _1756;
    assign _3963 = _2014 & _3962;
    assign _3964 = ~ _3963;
    assign _3965 = _3961 & _3964;
    assign _3946 = ~ _2144;
    assign _3947 = _2399 & _3946;
    assign _3948 = ~ _3947;
    assign _3949 = _3945 & _3948;
    assign _3966 = _3949 | _3965;
    assign _3931 = f_a_tx_op == _1565;
    assign _3925 = _2654[28:27];
    assign _3924 = _500[28:27];
    assign _3926 = _2086 ? _3925 : _3924;
    assign _3922 = _914[95:94];
    assign _3921 = _908[95:94];
    assign _3920 = _902[95:94];
    assign _3919 = _402[95:94];
    always @* begin
        case (f_winner)
        0:
            _3923 = _3919;
        1:
            _3923 = _3920;
        2:
            _3923 = _3921;
        default:
            _3923 = _3922;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3926 : _3923;
    assign _3929 = f_a_tx_op == _1564;
    assign _3932 = _3929 | _3931;
    assign _6262 = f_act_en & _3932;
    assign _6263 = _6262 | _3966;
    assign _253 = _6263;
    assign _6265 = _253 & _6264;
    assign _6268 = _6265 ? _6267 : _4512;
    assign _254 = _6268;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4512 <= _3000;
        else
            _4512 <= _254;
    end
    always @* begin
        case (_4512)
        0:
            _4722 = _4535;
        1:
            _4722 = _4541;
        2:
            _4722 = _4547;
        3:
            _4722 = _4553;
        4:
            _4722 = _4559;
        5:
            _4722 = _4565;
        6:
            _4722 = _4571;
        7:
            _4722 = _4577;
        8:
            _4722 = _4583;
        9:
            _4722 = _4589;
        10:
            _4722 = _4595;
        11:
            _4722 = _4601;
        12:
            _4722 = _4607;
        13:
            _4722 = _4613;
        14:
            _4722 = _4619;
        15:
            _4722 = _4625;
        16:
            _4722 = _4631;
        17:
            _4722 = _4637;
        18:
            _4722 = _4643;
        19:
            _4722 = _4649;
        20:
            _4722 = _4655;
        21:
            _4722 = _4661;
        22:
            _4722 = _4667;
        23:
            _4722 = _4673;
        24:
            _4722 = _4679;
        25:
            _4722 = _4685;
        26:
            _4722 = _4691;
        27:
            _4722 = _4697;
        28:
            _4722 = _4703;
        29:
            _4722 = _4709;
        30:
            _4722 = _4715;
        default:
            _4722 = _4721;
        endcase
    end
    assign _4723 = _4722[7:0];
    assign _5699 = ~ _2144;
    assign _5700 = _2399 & _5699;
    assign _5701 = _5700 ? _237 : _4723;
    assign _255 = _2505;
    assign _3942 = ~ _255;
    assign _3940 = ~ _2144;
    assign _3941 = _2399 & _3940;
    assign _3943 = _3941 ? _3942 : f_tx_empty;
    assign _5703 = _3943 ? _1571 : _5701;
    assign _6275 = g_byte[7:1];
    assign _6276 = { _4038,
                     _6275 };
    assign _6273 = g_byte[6:0];
    assign _6274 = { _6273,
                     _4038 };
    assign _6277 = _5698 ? _6276 : _6274;
    assign _6278 = _2383 ? _6277 : _6272;
    assign _6279 = _2370 ? _6278 : _6272;
    assign _6280 = _2348 ? _6279 : _6272;
    assign _6281 = _4047 ? _6272 : _6280;
    assign _6269 = g_data_left ? _5704 : g_byte;
    assign _6270 = _2347 ? g_byte : _6269;
    assign _6271 = _2423 ? _6270 : g_byte;
    assign _6272 = _2415 ? _6271 : g_byte;
    assign _6282 = _2334 ? _6281 : _6272;
    assign _256 = _6282;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_byte <= _1573;
        else
            g_byte <= _256;
    end
    assign _5704 = _3938 ? _5703 : g_byte;
    assign _5705 = _5704[0:0];
    assign _5713 = { _5705,
                     _5706,
                     _5707,
                     _5708,
                     _5709,
                     _5710,
                     _5711,
                     _5712 };
    assign _5698 = _2143[5:5];
    assign _5714 = _5698 ? _5704 : _5713;
    assign _5715 = _5714[0:0];
    assign _6290 = g_bitpos + _3694;
    assign _6291 = _2383 ? _6290 : _6288;
    assign _6292 = _2370 ? _6291 : _6288;
    assign _6293 = _2348 ? _6292 : _6288;
    assign _6294 = _4047 ? _6288 : _6293;
    assign _6284 = g_bitpos + _3694;
    assign _6285 = g_data_left ? _6284 : g_bitpos;
    assign _6286 = _2347 ? g_bitpos : _6285;
    assign _6287 = _2423 ? _6286 : g_bitpos;
    assign _6288 = _2415 ? _6287 : g_bitpos;
    assign _6295 = _2334 ? _6294 : _6288;
    assign _6297 = _3999 ? _1346 : _6295;
    assign _257 = _6297;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_bitpos <= _1346;
        else
            g_bitpos <= _257;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5723 = _5715;
        1:
            _5723 = _5716;
        2:
            _5723 = _5717;
        3:
            _5723 = _5718;
        4:
            _5723 = _5719;
        5:
            _5723 = _5720;
        6:
            _5723 = _5721;
        default:
            _5723 = _5722;
        endcase
    end
    assign _5176 = _2143[7:7];
    assign _6308 = _325[0:0];
    assign _6309 = ~ _6308;
    assign _6304 = _1621[4:0];
    assign _6306 = _6304 == _3072;
    assign _6301 = _1621[5:5];
    assign _6303 = _6301 == _1338;
    assign _6307 = _6303 & _6306;
    assign _6310 = _6307 & _6309;
    assign _6311 = _6310 ? _1551 : _6300;
    assign _6312 = _4214 ? _6311 : _6300;
    assign _258 = _6312;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6300 <= _1573;
        else
            _6300 <= _258;
    end
    assign _6323 = _325[0:0];
    assign _6324 = ~ _6323;
    assign _6319 = _1621[4:0];
    assign _6321 = _6319 == _3078;
    assign _6316 = _1621[5:5];
    assign _6318 = _6316 == _1338;
    assign _6322 = _6318 & _6321;
    assign _6325 = _6322 & _6324;
    assign _6326 = _6325 ? _1551 : _6315;
    assign _6327 = _4214 ? _6326 : _6315;
    assign _259 = _6327;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6315 <= _1573;
        else
            _6315 <= _259;
    end
    assign _6338 = _325[0:0];
    assign _6339 = ~ _6338;
    assign _6334 = _1621[4:0];
    assign _6336 = _6334 == _3084;
    assign _6331 = _1621[5:5];
    assign _6333 = _6331 == _1338;
    assign _6337 = _6333 & _6336;
    assign _6340 = _6337 & _6339;
    assign _6341 = _6340 ? _1551 : _6330;
    assign _6342 = _4214 ? _6341 : _6330;
    assign _260 = _6342;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6330 <= _1573;
        else
            _6330 <= _260;
    end
    assign _6353 = _325[0:0];
    assign _6354 = ~ _6353;
    assign _6349 = _1621[4:0];
    assign _6351 = _6349 == _3090;
    assign _6346 = _1621[5:5];
    assign _6348 = _6346 == _1338;
    assign _6352 = _6348 & _6351;
    assign _6355 = _6352 & _6354;
    assign _6356 = _6355 ? _1551 : _6345;
    assign _6357 = _4214 ? _6356 : _6345;
    assign _261 = _6357;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6345 <= _1573;
        else
            _6345 <= _261;
    end
    assign _6518 = { _6345,
                     _6330,
                     _6315,
                     _6300 };
    assign _6511 = g_crc[30:0];
    assign _6513 = { _6511,
                     _1338 };
    assign _6504 = g_crc[31:31];
    assign _6505 = _4038 ^ _6504;
    assign _6507 = _6505 ? _6484 : _1540;
    assign _6501 = g_crc[30:0];
    assign _6503 = { _6501,
                     _1338 };
    assign _6508 = _6503 ^ _6507;
    assign _6365 = _325[0:0];
    assign _6366 = ~ _6365;
    assign _6361 = _1621[4:0];
    assign _6363 = _6361 == _3132;
    assign _6358 = _1621[5:5];
    assign _6360 = _6358 == _1338;
    assign _6364 = _6360 & _6363;
    assign _6367 = _6364 & _6366;
    assign _6368 = _6367 ? _1551 : _5886;
    assign _6369 = _4214 ? _6368 : _5886;
    assign _262 = _6369;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5886 <= _1573;
        else
            _5886 <= _262;
    end
    assign _5887 = _5886[5:0];
    assign _6497 = g_cnt[5:0];
    assign _6498 = _6497 < _5887;
    assign _6499 = ~ _6498;
    assign _6492 = g_cnt[15:6];
    assign _6494 = _6492 == _1350;
    assign _6495 = ~ _6494;
    assign _6377 = _325[0:0];
    assign _6378 = ~ _6377;
    assign _6373 = _1621[4:0];
    assign _6375 = _6373 == _3042;
    assign _6370 = _1621[5:5];
    assign _6372 = _6370 == _1338;
    assign _6376 = _6372 & _6375;
    assign _6379 = _6376 & _6378;
    assign _6380 = _6379 ? _1551 : _2378;
    assign _6381 = _4214 ? _6380 : _2378;
    assign _263 = _6381;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2378 <= _1573;
        else
            _2378 <= _263;
    end
    assign _5082 = _2378[6:6];
    assign _6491 = ~ _5082;
    assign _6496 = _6491 | _6495;
    assign _6500 = _6496 | _6499;
    assign _6509 = _6500 ? _6508 : _6490;
    assign _6510 = _2370 ? _6509 : _6490;
    assign _6392 = _325[0:0];
    assign _6393 = ~ _6392;
    assign _6388 = _1621[4:0];
    assign _6390 = _6388 == _3036;
    assign _6385 = _1621[5:5];
    assign _6387 = _6385 == _1338;
    assign _6391 = _6387 & _6390;
    assign _6394 = _6391 & _6393;
    assign _6395 = _6394 ? _1551 : _6384;
    assign _6396 = _4214 ? _6395 : _6384;
    assign _264 = _6396;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6384 <= _1573;
        else
            _6384 <= _264;
    end
    assign _6411 = _6384[5:0];
    assign _6406 = g_left - _5055;
    assign _6407 = _5171 ? _6406 : _6404;
    assign _6408 = _2348 ? _6407 : _6404;
    assign _6409 = _4047 ? _6404 : _6408;
    assign _6400 = g_left - _5055;
    assign _6401 = g_data_left ? g_left : _6400;
    assign _6402 = _2347 ? g_left : _6401;
    assign _6403 = _2423 ? _6402 : g_left;
    assign _6404 = _2415 ? _6403 : g_left;
    assign _6410 = _2334 ? _6409 : _6404;
    assign _6412 = _6398 ? _6411 : _6410;
    assign _6414 = _3999 ? _7829 : _6412;
    assign _265 = _6414;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_left <= _7829;
        else
            g_left <= _265;
    end
    assign _2421 = g_left == _7829;
    assign _2422 = ~ _2421;
    assign _5169 = ~ g_data_left;
    assign _5168 = _2334 & _2348;
    assign _5170 = _5168 & _5169;
    assign _5171 = _5170 & _2422;
    assign _6514 = _5171 ? _6513 : _6510;
    assign _2348 = ~ _2347;
    assign _6515 = _2348 ? _6514 : _6490;
    assign _6516 = _4047 ? _6490 : _6515;
    assign _6425 = _325[0:0];
    assign _6426 = ~ _6425;
    assign _6421 = _1621[4:0];
    assign _6423 = _6421 == _3048;
    assign _6418 = _1621[5:5];
    assign _6420 = _6418 == _1338;
    assign _6424 = _6420 & _6423;
    assign _6427 = _6424 & _6426;
    assign _6428 = _6427 ? _1551 : _6417;
    assign _6429 = _4214 ? _6428 : _6417;
    assign _266 = _6429;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6417 <= _1573;
        else
            _6417 <= _266;
    end
    assign _6440 = _325[0:0];
    assign _6441 = ~ _6440;
    assign _6436 = _1621[4:0];
    assign _6438 = _6436 == _3054;
    assign _6433 = _1621[5:5];
    assign _6435 = _6433 == _1338;
    assign _6439 = _6435 & _6438;
    assign _6442 = _6439 & _6441;
    assign _6443 = _6442 ? _1551 : _6432;
    assign _6444 = _4214 ? _6443 : _6432;
    assign _267 = _6444;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6432 <= _1573;
        else
            _6432 <= _267;
    end
    assign _6455 = _325[0:0];
    assign _6456 = ~ _6455;
    assign _6451 = _1621[4:0];
    assign _6453 = _6451 == _3060;
    assign _6448 = _1621[5:5];
    assign _6450 = _6448 == _1338;
    assign _6454 = _6450 & _6453;
    assign _6457 = _6454 & _6456;
    assign _6458 = _6457 ? _1551 : _6447;
    assign _6459 = _4214 ? _6458 : _6447;
    assign _268 = _6459;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6447 <= _1573;
        else
            _6447 <= _268;
    end
    assign _6470 = _325[0:0];
    assign _6471 = ~ _6470;
    assign _6466 = _1621[4:0];
    assign _6468 = _6466 == _3066;
    assign _6463 = _1621[5:5];
    assign _6465 = _6463 == _1338;
    assign _6469 = _6465 & _6468;
    assign _6472 = _6469 & _6471;
    assign _6473 = _6472 ? _1551 : _6462;
    assign _6474 = _4214 ? _6473 : _6462;
    assign _269 = _6474;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6462 <= _1573;
        else
            _6462 <= _269;
    end
    assign _6484 = { _6462,
                     _6447,
                     _6432,
                     _6417 };
    assign _6481 = g_crc[31:31];
    assign _6482 = _5725 ^ _6481;
    assign _6485 = _6482 ? _6484 : _1540;
    assign _6478 = g_crc[30:0];
    assign _6480 = { _6478,
                     _1338 };
    assign _6486 = _6480 ^ _6485;
    assign _6475 = g_crc[30:0];
    assign _6477 = { _6475,
                     _1338 };
    assign _6487 = g_data_left ? _6486 : _6477;
    assign _6488 = _2347 ? g_crc : _6487;
    assign _6489 = _2423 ? _6488 : g_crc;
    assign _6490 = _2415 ? _6489 : g_crc;
    assign _6517 = _2334 ? _6516 : _6490;
    assign _6519 = _3999 ? _6518 : _6517;
    assign _6521 = _3756 ? _1540 : _6519;
    assign _270 = _6521;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_crc <= _1540;
        else
            g_crc <= _270;
    end
    assign _5175 = g_crc[31:31];
    assign _5177 = _5175 ^ _5176;
    assign _5724 = g_data_left ? _5723 : _5177;
    assign _5725 = _2347 ? _4044 : _5724;
    assign _6522 = _2423 ? _5725 : g_last;
    assign _6523 = _2415 ? _6522 : g_last;
    assign _6525 = _2334 ? _6524 : _6523;
    assign _6527 = _3999 ? _3971 : _6525;
    assign _271 = _6527;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_last <= vdd;
        else
            g_last <= _271;
    end
    assign _4043 = ~ g_last;
    assign _4040 = _2338 == _1564;
    assign _4044 = _4040 ? _4043 : gnd;
    assign _6529 = _2172 == _1564;
    assign _6530 = _6529 ? _2162 : g_prev;
    assign _6531 = _2334 ? _6530 : g_prev;
    assign _6533 = _3999 ? _3971 : _6531;
    assign _272 = _6533;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_prev <= vdd;
        else
            g_prev <= _272;
    end
    assign _4037 = _2162 == g_prev;
    assign _6534 = _2261 ? _2162 : _4033;
    assign _6535 = _2334 ? _4033 : _6534;
    assign _273 = _6535;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4033 <= _1338;
        else
            _4033 <= _273;
    end
    assign _4029 = ~ _2261;
    assign _6537 = _2261 ? _3971 : _4027;
    assign _6539 = _2334 ? _1338 : _6537;
    assign _6541 = _3999 ? _1338 : _6539;
    assign _274 = _6541;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4027 <= _1338;
        else
            _4027 <= _274;
    end
    assign _4023 = ~ _2146;
    assign _4024 = _2174 & _4023;
    assign _4028 = _4024 & _4027;
    assign _4030 = _4028 & _4029;
    assign _4034 = _4030 ? _4033 : _2162;
    assign _4022 = _2172 == _1564;
    assign _4038 = _4022 ? _4037 : _4034;
    assign _4045 = _4038 == _4044;
    assign _4046 = ~ _4045;
    assign _4047 = _2347 & _4046;
    assign _6552 = _4047 ? _6547 : _6551;
    assign _6543 = g_cnt + _7412;
    assign _6544 = g_data_left ? _6543 : g_cnt;
    assign _6545 = _2347 ? g_cnt : _6544;
    assign _6546 = _2423 ? _6545 : g_cnt;
    assign _6547 = _2415 ? _6546 : g_cnt;
    assign _6553 = _2334 ? _6552 : _6547;
    assign _6555 = _3999 ? _1464 : _6553;
    assign _275 = _6555;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_cnt <= _1464;
        else
            g_cnt <= _275;
    end
    assign g_data_left = g_cnt < _2368;
    assign _2416 = _2347 | g_data_left;
    assign _2423 = _2416 | _2422;
    assign _6572 = _2423 ? _6571 : g_run;
    assign _6573 = _2415 ? _6572 : g_run;
    assign _6591 = _2334 ? _6590 : _6573;
    assign _6593 = _3999 ? _1346 : _6591;
    assign _276 = _6593;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_run <= _1346;
        else
            g_run <= _276;
    end
    assign _2346 = g_run == _2345;
    assign _6601 = _325[0:0];
    assign _6602 = ~ _6601;
    assign _6597 = _1621[4:0];
    assign _6599 = _6597 == _3030;
    assign _6594 = _1621[5:5];
    assign _6596 = _6594 == _1338;
    assign _6600 = _6596 & _6599;
    assign _6603 = _6600 & _6602;
    assign _6604 = _6603 ? _1551 : _2337;
    assign _6605 = _4214 ? _6604 : _2337;
    assign _277 = _6605;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2337 <= _1573;
        else
            _2337 <= _277;
    end
    assign _2338 = _2337[1:0];
    assign _2340 = _2338 == _2845;
    assign _2341 = ~ _2340;
    assign _2347 = _2341 & _2346;
    assign _3934 = ~ _2347;
    assign _3935 = _3934 & g_data_left;
    assign _3938 = _3935 & _3937;
    assign _2330 = ~ _2324;
    assign _2331 = _2327 & _2330;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2327 <= _1338;
        else
            _2327 <= _2324;
    end
    assign _2328 = ~ _2327;
    assign _2320 = _406[7:7];
    assign _2319 = _406[6:6];
    assign _2318 = _406[5:5];
    assign _2317 = _406[4:4];
    assign _2316 = _406[3:3];
    assign _2315 = _406[2:2];
    assign _2314 = _406[1:1];
    assign _2313 = _406[0:0];
    assign _2312 = _2149[2:0];
    always @* begin
        case (_2312)
        0:
            _2321 = _2313;
        1:
            _2321 = _2314;
        2:
            _2321 = _2315;
        3:
            _2321 = _2316;
        4:
            _2321 = _2317;
        5:
            _2321 = _2318;
        6:
            _2321 = _2319;
        default:
            _2321 = _2320;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2324 <= _1338;
        else
            _2324 <= _2321;
    end
    assign _2329 = _2324 & _2328;
    assign _2311 = _2143[2:2];
    assign _2332 = _2311 ? _2331 : _2329;
    assign _2411 = g_ph == _1464;
    assign _2286 = _2261 & _2285;
    assign _2287 = _2286 & g_hoff;
    assign _2408 = ~ _2287;
    assign _2407 = ~ _2281;
    assign _2409 = _2407 & _2408;
    assign _2412 = _2409 & _2411;
    assign _2413 = _2177 ? vdd : _2412;
    assign _2414 = _2146 ? _2332 : _2413;
    assign _2405 = ~ _2144;
    assign _2404 = _2140 | _2403;
    assign _2406 = _2404 & _2405;
    assign _2415 = _2406 & _2414;
    assign _3939 = _2415 & _3938;
    assign _3945 = _3939 & _3944;
    assign _6606 = ~ _2144;
    assign _6607 = _2399 & _6606;
    assign _6608 = _6607 & _3945;
    assign _6612 = _6608 ? _1338 : _6610;
    assign _5470 = _323 == _3694;
    assign _6614 = _5470 ? _1338 : _6612;
    assign _5466 = _323 == _3712;
    assign _5464 = _323 == _3700;
    assign _5467 = _5464 | _5466;
    assign _5468 = _5467 | _2626;
    assign _6616 = _5468 ? _1338 : _6614;
    assign _278 = _6616;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2505 <= _1338;
        else
            _2505 <= _278;
    end
    assign _6618 = _2505 | _6617;
    assign _279 = _6618;
    assign _2400 = ~ _2144;
    assign _2401 = _2399 & _2400;
    assign _2402 = _2171 & _2401;
    assign _2403 = _2402 & _279;
    assign _5768 = _2171 & _2169;
    assign _5767 = _2140 | _803;
    assign _5769 = _5767 | _5768;
    assign _5770 = _5769 | _2403;
    assign _5772 = _5770 & _5771;
    assign _6629 = _5772 ? _6628 : g_ph;
    assign _6631 = _3999 ? _1464 : _6629;
    assign _280 = _6631;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_ph <= _1464;
        else
            g_ph <= _280;
    end
    assign _2282 = g_ph < _2267;
    assign _2212 = _1819[7:7];
    assign _2211 = _1819[6:6];
    assign _2210 = _1819[5:5];
    assign _2209 = _1819[4:4];
    assign _2208 = _1819[3:3];
    assign _2207 = _1819[2:2];
    assign _2206 = _1819[1:1];
    assign _2205 = _1819[0:0];
    always @* begin
        case (_2150)
        0:
            _2213 = _2205;
        1:
            _2213 = _2206;
        2:
            _2213 = _2207;
        3:
            _2213 = _2208;
        4:
            _2213 = _2209;
        5:
            _2213 = _2210;
        6:
            _2213 = _2211;
        default:
            _2213 = _2212;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2216 <= _1338;
        else
            _2216 <= _2213;
    end
    assign _2217 = _2216 == _2162;
    assign _2236 = ~ g_hoff;
    assign _2237 = _2236 & _2217;
    assign _2285 = _2237 ? _2284 : _2282;
    assign _2276 = _2241[17:0];
    assign _2274 = _2241[18:18];
    assign _2275 = ~ _2274;
    assign _2277 = { _2275,
                     _2276 };
    assign _2272 = _2269[17:0];
    assign _2263 = _2188[15:1];
    assign _2264 = { _1338,
                     _2263 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2267 <= _1464;
        else
            _2267 <= _2264;
    end
    assign _2269 = { gnd,
                     _2267,
                     _1564 };
    assign _2270 = _2269[18:18];
    assign _2271 = ~ _2270;
    assign _2273 = { _2271,
                     _2272 };
    assign _2278 = _2273 < _2277;
    assign _6632 = _2278 | _2285;
    assign _6633 = _2261 & _6632;
    assign _6638 = _6633 ? _6637 : _6636;
    assign _6640 = _3999 ? _1338 : _6638;
    assign _281 = _6640;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_hoff <= _1338;
        else
            g_hoff <= _281;
    end
    assign _2219 = g_hoff & _2218;
    assign _2235 = _2219 ? _2234 : _2233;
    assign _2241 = { _2235,
                     _2240,
                     vdd };
    assign _2242 = _2241[18:18];
    assign _2243 = ~ _2242;
    assign _2245 = { _2243,
                     _2244 };
    assign _2200 = _2197[17:0];
    assign _2193 = { _1346,
                     _2188 };
    assign _6648 = _325[0:0];
    assign _6649 = ~ _6648;
    assign _6644 = _1621[4:0];
    assign _6646 = _6644 == _3000;
    assign _6641 = _1621[5:5];
    assign _6643 = _6641 == _1338;
    assign _6647 = _6643 & _6646;
    assign _6650 = _6647 & _6649;
    assign _6651 = _6650 ? _1551 : _2187;
    assign _6652 = _4214 ? _6651 : _2187;
    assign _282 = _6652;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2187 <= _1573;
        else
            _2187 <= _282;
    end
    assign _6660 = _325[0:0];
    assign _6661 = ~ _6660;
    assign _6656 = _1621[4:0];
    assign _6658 = _6656 == _3006;
    assign _6653 = _1621[5:5];
    assign _6655 = _6653 == _1338;
    assign _6659 = _6655 & _6658;
    assign _6662 = _6659 & _6661;
    assign _6663 = _6662 ? _1551 : _2184;
    assign _6664 = _4214 ? _6663 : _2184;
    assign _283 = _6664;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2184 <= _1573;
        else
            _2184 <= _283;
    end
    assign _2188 = { _2184,
                     _2187 };
    assign _2189 = _2188[15:1];
    assign _2191 = { _2845,
                     _2189,
                     _2845 };
    assign _2194 = _2191 - _2193;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2197 <= _1868;
        else
            _2197 <= _2194;
    end
    assign _2198 = _2197[18:18];
    assign _2199 = ~ _2198;
    assign _2201 = { _2199,
                     _2200 };
    assign _2246 = _2201 < _2245;
    assign _2260 = _2246 & _2259;
    assign _803 = g_mode == _1623;
    assign _2179 = _2140 | _803;
    assign _2178 = _2169 & _2174;
    assign _2180 = _2178 & _2179;
    assign _2261 = _2180 & _2260;
    assign _2279 = _2261 & _2278;
    assign _2281 = _2279 & _2280;
    assign _2307 = _2281 ? _2306 : _2305;
    assign _2174 = _2172 == _1565;
    assign _2175 = ~ _2174;
    assign _2171 = g_mode == _1564;
    assign _2176 = _2171 | _2175;
    assign _2168 = ~ _2146;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2165 <= _1338;
        else
            _2165 <= _2162;
    end
    assign _2158 = _406[7:7];
    assign _2157 = _406[6:6];
    assign _2156 = _406[5:5];
    assign _2155 = _406[4:4];
    assign _2154 = _406[3:3];
    assign _2153 = _406[2:2];
    assign _2152 = _406[1:1];
    assign _2151 = _406[0:0];
    assign _6672 = _325[0:0];
    assign _6673 = ~ _6672;
    assign _6668 = _1621[4:0];
    assign _6670 = _6668 == _3024;
    assign _6665 = _1621[5:5];
    assign _6667 = _6665 == _1338;
    assign _6671 = _6667 & _6670;
    assign _6674 = _6671 & _6673;
    assign _6675 = _6674 ? _1551 : _2149;
    assign _6676 = _4214 ? _6675 : _2149;
    assign _284 = _6676;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2149 <= _1573;
        else
            _2149 <= _284;
    end
    assign _2150 = _2149[5:3];
    always @* begin
        case (_2150)
        0:
            _2159 = _2151;
        1:
            _2159 = _2152;
        2:
            _2159 = _2153;
        3:
            _2159 = _2154;
        4:
            _2159 = _2155;
        5:
            _2159 = _2156;
        6:
            _2159 = _2157;
        default:
            _2159 = _2158;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2162 <= _1338;
        else
            _2162 <= _2159;
    end
    assign _2166 = _2162 ^ _2165;
    assign _2167 = _2144 & _2166;
    assign _2169 = _2167 & _2168;
    assign _2177 = _2169 & _2176;
    assign _2310 = _2177 ? _2309 : _2307;
    assign _2333 = _2146 ? _2332 : _2310;
    assign _2172 = _2143[4:3];
    assign _4007 = _2172 == _1565;
    assign _4008 = ~ _4007;
    assign _2146 = _2143[1:1];
    assign _4004 = ~ _2146;
    assign _4002 = _2143[6:6];
    assign _6684 = _325[0:0];
    assign _6685 = ~ _6684;
    assign _6680 = _1621[4:0];
    assign _6682 = _6680 == _3018;
    assign _6677 = _1621[5:5];
    assign _6679 = _6677 == _1338;
    assign _6683 = _6679 & _6682;
    assign _6686 = _6683 & _6685;
    assign _6687 = _6686 ? _1551 : _2143;
    assign _6688 = _4214 ? _6687 : _2143;
    assign _285 = _6688;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2143 <= _1573;
        else
            _2143 <= _285;
    end
    assign _2144 = _2143[0:0];
    assign _4000 = ~ _2144;
    assign _4001 = _2140 & _4000;
    assign _4003 = _4001 & _4002;
    assign _4005 = _4003 & _4004;
    assign _4009 = _4005 & _4008;
    assign _4010 = _4009 & _2333;
    assign _4013 = _4010 & _4012;
    assign _6698 = _4013 ? _2845 : _6696;
    assign _6750 = _2334 ? _6749 : _6698;
    assign _2394 = _323 == _3700;
    assign _6752 = _2394 ? _2845 : _6750;
    assign _6398 = _323 == _3706;
    assign _6759 = _6398 ? _6758 : _6752;
    assign _3999 = _323 == _3694;
    assign _6766 = _3999 ? _6765 : _6759;
    assign _3755 = _323 == _3712;
    assign _3756 = _3755 | _2626;
    assign _6768 = _3756 ? _2845 : _6766;
    assign _286 = _6768;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_mode <= _2845;
        else
            g_mode <= _286;
    end
    assign _2140 = g_mode == _1565;
    assign _2145 = _2140 & _2144;
    assign _2334 = _2145 & _2333;
    assign _2349 = _2334 & _2348;
    assign _2370 = _2349 & g_data_left;
    assign _2383 = _2370 & _2382;
    assign g_rx_push_0 = _2383 & _2388;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_push_r_0 <= _1338;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2441 = g_push_r_0 | _2440;
    assign _3748 = _2441 & _3747;
    assign _5272 = _3748 | _3791;
    assign _6770 = _3893 == _1697;
    assign _6771 = _6770 ? _1551 : _1484;
    assign _6772 = _3891 ? _6771 : _1484;
    assign _287 = _6772;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1484 <= _1573;
        else
            _1484 <= _287;
    end
    assign _3749 = _1484[3:3];
    assign _5273 = _3749 & _5272;
    assign _288 = _5273;
    assign _4526 = _288 | _4525;
    assign _4528 = _4526 & _4527;
    assign _6773 = _4528 ^ _6265;
    assign _6779 = _6773 ? _6778 : _289;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6782 <= _7829;
        else
            _6782 <= _6779;
    end
    assign _289 = _6782;
    assign f_tx_empty = _289 == _7829;
    assign _3956 = ~ _1756;
    assign _3957 = _2014 & _3956;
    assign _3959 = _3957 ? _3958 : f_tx_empty;
    assign _5483 = _3959 ? _1571 : _5481;
    assign _6789 = g_byte_0[7:1];
    assign _6790 = { _4095,
                     _6789 };
    assign _6787 = g_byte_0[6:0];
    assign _6788 = { _6787,
                     _4095 };
    assign _6791 = _5478 ? _6790 : _6788;
    assign _6792 = _1998 ? _6791 : _6786;
    assign _6793 = _1985 ? _6792 : _6786;
    assign _6794 = _1963 ? _6793 : _6786;
    assign _6795 = _4104 ? _6786 : _6794;
    assign _6783 = g_data_left_0 ? _5484 : g_byte_0;
    assign _6784 = _1962 ? g_byte_0 : _6783;
    assign _6785 = _2038 ? _6784 : g_byte_0;
    assign _6786 = _2030 ? _6785 : g_byte_0;
    assign _6796 = _1949 ? _6795 : _6786;
    assign _290 = _6796;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_byte_0 <= _1573;
        else
            g_byte_0 <= _290;
    end
    assign _5484 = _3954 ? _5483 : g_byte_0;
    assign _5485 = _5484[0:0];
    assign _5493 = { _5485,
                     _5486,
                     _5487,
                     _5488,
                     _5489,
                     _5490,
                     _5491,
                     _5492 };
    assign _5478 = _1755[5:5];
    assign _5494 = _5478 ? _5484 : _5493;
    assign _5495 = _5494[0:0];
    assign _6804 = g_bitpos_0 + _3694;
    assign _1994 = _1993[5:0];
    assign _1990 = g_cnt_0[5:0];
    assign _1995 = _1990 < _1994;
    assign _1996 = ~ _1995;
    assign _1986 = g_cnt_0[15:6];
    assign _1988 = _1986 == _1350;
    assign _1989 = ~ _1988;
    assign _1997 = _1989 | _1996;
    assign _1998 = _1985 & _1997;
    assign _6805 = _1998 ? _6804 : _6802;
    assign _6806 = _1985 ? _6805 : _6802;
    assign _6807 = _1963 ? _6806 : _6802;
    assign _6808 = _4104 ? _6802 : _6807;
    assign _6798 = g_bitpos_0 + _3694;
    assign _6799 = g_data_left_0 ? _6798 : g_bitpos_0;
    assign _6800 = _1962 ? g_bitpos_0 : _6799;
    assign _6801 = _2038 ? _6800 : g_bitpos_0;
    assign _6802 = _2030 ? _6801 : g_bitpos_0;
    assign _6809 = _1949 ? _6808 : _6802;
    assign _6811 = _4056 ? _1346 : _6809;
    assign _291 = _6811;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_bitpos_0 <= _1346;
        else
            g_bitpos_0 <= _291;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5503 = _5495;
        1:
            _5503 = _5496;
        2:
            _5503 = _5497;
        3:
            _5503 = _5498;
        4:
            _5503 = _5499;
        5:
            _5503 = _5500;
        6:
            _5503 = _5501;
        default:
            _5503 = _5502;
        endcase
    end
    assign _5036 = _1755[7:7];
    assign _6822 = _325[1:1];
    assign _6823 = ~ _6822;
    assign _6818 = _1621[4:0];
    assign _6820 = _6818 == _3072;
    assign _6815 = _1621[5:5];
    assign _6817 = _6815 == _3971;
    assign _6821 = _6817 & _6820;
    assign _6824 = _6821 & _6823;
    assign _6825 = _6824 ? _1551 : _6814;
    assign _6826 = _4214 ? _6825 : _6814;
    assign _292 = _6826;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6814 <= _1573;
        else
            _6814 <= _292;
    end
    assign _6837 = _325[1:1];
    assign _6838 = ~ _6837;
    assign _6833 = _1621[4:0];
    assign _6835 = _6833 == _3078;
    assign _6830 = _1621[5:5];
    assign _6832 = _6830 == _3971;
    assign _6836 = _6832 & _6835;
    assign _6839 = _6836 & _6838;
    assign _6840 = _6839 ? _1551 : _6829;
    assign _6841 = _4214 ? _6840 : _6829;
    assign _293 = _6841;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6829 <= _1573;
        else
            _6829 <= _293;
    end
    assign _6852 = _325[1:1];
    assign _6853 = ~ _6852;
    assign _6848 = _1621[4:0];
    assign _6850 = _6848 == _3084;
    assign _6845 = _1621[5:5];
    assign _6847 = _6845 == _3971;
    assign _6851 = _6847 & _6850;
    assign _6854 = _6851 & _6853;
    assign _6855 = _6854 ? _1551 : _6844;
    assign _6856 = _4214 ? _6855 : _6844;
    assign _294 = _6856;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6844 <= _1573;
        else
            _6844 <= _294;
    end
    assign _6867 = _325[1:1];
    assign _6868 = ~ _6867;
    assign _6863 = _1621[4:0];
    assign _6865 = _6863 == _3090;
    assign _6860 = _1621[5:5];
    assign _6862 = _6860 == _3971;
    assign _6866 = _6862 & _6865;
    assign _6869 = _6866 & _6868;
    assign _6870 = _6869 ? _1551 : _6859;
    assign _6871 = _4214 ? _6870 : _6859;
    assign _295 = _6871;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6859 <= _1573;
        else
            _6859 <= _295;
    end
    assign _7032 = { _6859,
                     _6844,
                     _6829,
                     _6814 };
    assign _7025 = g_crc_0[30:0];
    assign _7027 = { _7025,
                     _1338 };
    assign _7018 = g_crc_0[31:31];
    assign _7019 = _4095 ^ _7018;
    assign _7021 = _7019 ? _6998 : _1540;
    assign _7015 = g_crc_0[30:0];
    assign _7017 = { _7015,
                     _1338 };
    assign _7022 = _7017 ^ _7021;
    assign _6879 = _325[1:1];
    assign _6880 = ~ _6879;
    assign _6875 = _1621[4:0];
    assign _6877 = _6875 == _3132;
    assign _6872 = _1621[5:5];
    assign _6874 = _6872 == _3971;
    assign _6878 = _6874 & _6877;
    assign _6881 = _6878 & _6880;
    assign _6882 = _6881 ? _1551 : _5666;
    assign _6883 = _4214 ? _6882 : _5666;
    assign _296 = _6883;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _5666 <= _1573;
        else
            _5666 <= _296;
    end
    assign _5667 = _5666[5:0];
    assign _7011 = g_cnt_0[5:0];
    assign _7012 = _7011 < _5667;
    assign _7013 = ~ _7012;
    assign _7006 = g_cnt_0[15:6];
    assign _7008 = _7006 == _1350;
    assign _7009 = ~ _7008;
    assign _6891 = _325[1:1];
    assign _6892 = ~ _6891;
    assign _6887 = _1621[4:0];
    assign _6889 = _6887 == _3042;
    assign _6884 = _1621[5:5];
    assign _6886 = _6884 == _3971;
    assign _6890 = _6886 & _6889;
    assign _6893 = _6890 & _6892;
    assign _6894 = _6893 ? _1551 : _1993;
    assign _6895 = _4214 ? _6894 : _1993;
    assign _297 = _6895;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1993 <= _1573;
        else
            _1993 <= _297;
    end
    assign _4936 = _1993[6:6];
    assign _7005 = ~ _4936;
    assign _7010 = _7005 | _7009;
    assign _7014 = _7010 | _7013;
    assign _7023 = _7014 ? _7022 : _7004;
    assign _1964 = _1949 & _1963;
    assign _1985 = _1964 & g_data_left_0;
    assign _7024 = _1985 ? _7023 : _7004;
    assign _6906 = _325[1:1];
    assign _6907 = ~ _6906;
    assign _6902 = _1621[4:0];
    assign _6904 = _6902 == _3036;
    assign _6899 = _1621[5:5];
    assign _6901 = _6899 == _3971;
    assign _6905 = _6901 & _6904;
    assign _6908 = _6905 & _6907;
    assign _6909 = _6908 ? _1551 : _6898;
    assign _6910 = _4214 ? _6909 : _6898;
    assign _298 = _6910;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6898 <= _1573;
        else
            _6898 <= _298;
    end
    assign _6925 = _6898[5:0];
    assign _6920 = g_left_0 - _5055;
    assign _6921 = _5031 ? _6920 : _6918;
    assign _6922 = _1963 ? _6921 : _6918;
    assign _6923 = _4104 ? _6918 : _6922;
    assign _6914 = g_left_0 - _5055;
    assign _6915 = g_data_left_0 ? g_left_0 : _6914;
    assign _6916 = _1962 ? g_left_0 : _6915;
    assign _6917 = _2038 ? _6916 : g_left_0;
    assign _6918 = _2030 ? _6917 : g_left_0;
    assign _6924 = _1949 ? _6923 : _6918;
    assign _6926 = _6912 ? _6925 : _6924;
    assign _6928 = _4056 ? _7829 : _6926;
    assign _299 = _6928;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_left_0 <= _7829;
        else
            g_left_0 <= _299;
    end
    assign _2036 = g_left_0 == _7829;
    assign _2037 = ~ _2036;
    assign _5029 = ~ g_data_left_0;
    assign _5028 = _1949 & _1963;
    assign _5030 = _5028 & _5029;
    assign _5031 = _5030 & _2037;
    assign _7028 = _5031 ? _7027 : _7024;
    assign _1963 = ~ _1962;
    assign _7029 = _1963 ? _7028 : _7004;
    assign _7030 = _4104 ? _7004 : _7029;
    assign _6939 = _325[1:1];
    assign _6940 = ~ _6939;
    assign _6935 = _1621[4:0];
    assign _6937 = _6935 == _3048;
    assign _6932 = _1621[5:5];
    assign _6934 = _6932 == _3971;
    assign _6938 = _6934 & _6937;
    assign _6941 = _6938 & _6940;
    assign _6942 = _6941 ? _1551 : _6931;
    assign _6943 = _4214 ? _6942 : _6931;
    assign _300 = _6943;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6931 <= _1573;
        else
            _6931 <= _300;
    end
    assign _6954 = _325[1:1];
    assign _6955 = ~ _6954;
    assign _6950 = _1621[4:0];
    assign _6952 = _6950 == _3054;
    assign _6947 = _1621[5:5];
    assign _6949 = _6947 == _3971;
    assign _6953 = _6949 & _6952;
    assign _6956 = _6953 & _6955;
    assign _6957 = _6956 ? _1551 : _6946;
    assign _6958 = _4214 ? _6957 : _6946;
    assign _301 = _6958;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6946 <= _1573;
        else
            _6946 <= _301;
    end
    assign _6969 = _325[1:1];
    assign _6970 = ~ _6969;
    assign _6965 = _1621[4:0];
    assign _6967 = _6965 == _3060;
    assign _6962 = _1621[5:5];
    assign _6964 = _6962 == _3971;
    assign _6968 = _6964 & _6967;
    assign _6971 = _6968 & _6970;
    assign _6972 = _6971 ? _1551 : _6961;
    assign _6973 = _4214 ? _6972 : _6961;
    assign _302 = _6973;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6961 <= _1573;
        else
            _6961 <= _302;
    end
    assign _6984 = _325[1:1];
    assign _6985 = ~ _6984;
    assign _6980 = _1621[4:0];
    assign _6982 = _6980 == _3066;
    assign _6977 = _1621[5:5];
    assign _6979 = _6977 == _3971;
    assign _6983 = _6979 & _6982;
    assign _6986 = _6983 & _6985;
    assign _6987 = _6986 ? _1551 : _6976;
    assign _6988 = _4214 ? _6987 : _6976;
    assign _303 = _6988;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _6976 <= _1573;
        else
            _6976 <= _303;
    end
    assign _6998 = { _6976,
                     _6961,
                     _6946,
                     _6931 };
    assign _6995 = g_crc_0[31:31];
    assign _6996 = _5505 ^ _6995;
    assign _6999 = _6996 ? _6998 : _1540;
    assign _6992 = g_crc_0[30:0];
    assign _6994 = { _6992,
                     _1338 };
    assign _7000 = _6994 ^ _6999;
    assign _6989 = g_crc_0[30:0];
    assign _6991 = { _6989,
                     _1338 };
    assign _7001 = g_data_left_0 ? _7000 : _6991;
    assign _7002 = _1962 ? g_crc_0 : _7001;
    assign _7003 = _2038 ? _7002 : g_crc_0;
    assign _7004 = _2030 ? _7003 : g_crc_0;
    assign _7031 = _1949 ? _7030 : _7004;
    assign _7033 = _4056 ? _7032 : _7031;
    assign _7035 = _3798 ? _1540 : _7033;
    assign _304 = _7035;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_crc_0 <= _1540;
        else
            g_crc_0 <= _304;
    end
    assign _5035 = g_crc_0[31:31];
    assign _5037 = _5035 ^ _5036;
    assign _5504 = g_data_left_0 ? _5503 : _5037;
    assign _5505 = _1962 ? _4101 : _5504;
    assign _7036 = _2038 ? _5505 : g_last_0;
    assign _7037 = _2030 ? _7036 : g_last_0;
    assign _7039 = _1949 ? _7038 : _7037;
    assign _7041 = _4056 ? _3971 : _7039;
    assign _305 = _7041;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_last_0 <= vdd;
        else
            g_last_0 <= _305;
    end
    assign _4100 = ~ g_last_0;
    assign _4097 = _1953 == _1564;
    assign _4101 = _4097 ? _4100 : gnd;
    assign _7043 = _1784 == _1564;
    assign _7044 = _7043 ? _1774 : g_prev_0;
    assign _7045 = _1949 ? _7044 : g_prev_0;
    assign _7047 = _4056 ? _3971 : _7045;
    assign _306 = _7047;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _306;
    end
    assign _4094 = _1774 == g_prev_0;
    assign _7048 = _1876 ? _1774 : _4090;
    assign _7049 = _1949 ? _4090 : _7048;
    assign _307 = _7049;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4090 <= _1338;
        else
            _4090 <= _307;
    end
    assign _4086 = ~ _1876;
    assign _7051 = _1876 ? _3971 : _4084;
    assign _7053 = _1949 ? _1338 : _7051;
    assign _7055 = _4056 ? _1338 : _7053;
    assign _308 = _7055;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4084 <= _1338;
        else
            _4084 <= _308;
    end
    assign _4080 = ~ _1758;
    assign _4081 = _1786 & _4080;
    assign _4085 = _4081 & _4084;
    assign _4087 = _4085 & _4086;
    assign _4091 = _4087 ? _4090 : _1774;
    assign _4079 = _1784 == _1564;
    assign _4095 = _4079 ? _4094 : _4091;
    assign _4102 = _4095 == _4101;
    assign _4103 = ~ _4102;
    assign _4104 = _1962 & _4103;
    assign _7066 = _4104 ? _7061 : _7065;
    assign _7057 = g_cnt_0 + _7412;
    assign _7058 = g_data_left_0 ? _7057 : g_cnt_0;
    assign _7059 = _1962 ? g_cnt_0 : _7058;
    assign _7060 = _2038 ? _7059 : g_cnt_0;
    assign _7061 = _2030 ? _7060 : g_cnt_0;
    assign _7067 = _1949 ? _7066 : _7061;
    assign _7069 = _4056 ? _1464 : _7067;
    assign _309 = _7069;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_cnt_0 <= _1464;
        else
            g_cnt_0 <= _309;
    end
    assign g_data_left_0 = g_cnt_0 < _1983;
    assign _2031 = _1962 | g_data_left_0;
    assign _2038 = _2031 | _2037;
    assign _7086 = _2038 ? _7085 : g_run_0;
    assign _7087 = _2030 ? _7086 : g_run_0;
    assign _7105 = _1949 ? _7104 : _7087;
    assign _7107 = _4056 ? _1346 : _7105;
    assign _310 = _7107;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_run_0 <= _1346;
        else
            g_run_0 <= _310;
    end
    assign _1961 = g_run_0 == _1960;
    assign _7115 = _325[1:1];
    assign _7116 = ~ _7115;
    assign _7111 = _1621[4:0];
    assign _7113 = _7111 == _3030;
    assign _7108 = _1621[5:5];
    assign _7110 = _7108 == _3971;
    assign _7114 = _7110 & _7113;
    assign _7117 = _7114 & _7116;
    assign _7118 = _7117 ? _1551 : _1952;
    assign _7119 = _4214 ? _7118 : _1952;
    assign _311 = _7119;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1952 <= _1573;
        else
            _1952 <= _311;
    end
    assign _1953 = _1952[1:0];
    assign _1955 = _1953 == _2845;
    assign _1956 = ~ _1955;
    assign _1962 = _1956 & _1961;
    assign _3950 = ~ _1962;
    assign _3951 = _3950 & g_data_left_0;
    assign _3954 = _3951 & _3953;
    assign _1945 = ~ _1939;
    assign _1946 = _1942 & _1945;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1942 <= _1338;
        else
            _1942 <= _1939;
    end
    assign _1943 = ~ _1942;
    assign _1935 = _406[7:7];
    assign _1934 = _406[6:6];
    assign _1933 = _406[5:5];
    assign _1932 = _406[4:4];
    assign _1931 = _406[3:3];
    assign _1930 = _406[2:2];
    assign _1929 = _406[1:1];
    assign _1928 = _406[0:0];
    assign _1927 = _1761[2:0];
    always @* begin
        case (_1927)
        0:
            _1936 = _1928;
        1:
            _1936 = _1929;
        2:
            _1936 = _1930;
        3:
            _1936 = _1931;
        4:
            _1936 = _1932;
        5:
            _1936 = _1933;
        6:
            _1936 = _1934;
        default:
            _1936 = _1935;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1939 <= _1338;
        else
            _1939 <= _1936;
    end
    assign _1944 = _1939 & _1943;
    assign _1926 = _1755[2:2];
    assign _1947 = _1926 ? _1946 : _1944;
    assign _2026 = g_ph_0 == _1464;
    assign _1901 = _1876 & _1900;
    assign _1902 = _1901 & g_hoff_0;
    assign _2023 = ~ _1902;
    assign _2022 = ~ _1896;
    assign _2024 = _2022 & _2023;
    assign _2027 = _2024 & _2026;
    assign _2028 = _1789 ? vdd : _2027;
    assign _2029 = _1758 ? _1947 : _2028;
    assign _2020 = ~ _1756;
    assign _2019 = _1752 | _2018;
    assign _2021 = _2019 & _2020;
    assign _2030 = _2021 & _2029;
    assign _3955 = _2030 & _3954;
    assign _3961 = _3955 & _3960;
    assign _7120 = ~ _1756;
    assign _7121 = _2014 & _7120;
    assign _7122 = _7121 & _3961;
    assign _7126 = _7122 ? _1338 : _7124;
    assign _6031 = _323 == _3718;
    assign _7128 = _6031 ? _1338 : _7126;
    assign _6044 = _323 == _3712;
    assign _6042 = _323 == _3724;
    assign _6045 = _6042 | _6044;
    assign _6046 = _6045 | _2626;
    assign _7130 = _6046 ? _1338 : _7128;
    assign _312 = _7130;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2531 <= _1338;
        else
            _2531 <= _312;
    end
    assign _7132 = _2531 | _7131;
    assign _313 = _7132;
    assign _2015 = ~ _1756;
    assign _7140 = _325[1:1];
    assign _7141 = ~ _7140;
    assign _7136 = _1621[4:0];
    assign _7138 = _7136 == _3162;
    assign _7133 = _1621[5:5];
    assign _7135 = _7133 == _3971;
    assign _7139 = _7135 & _7138;
    assign _7142 = _7139 & _7141;
    assign _7143 = _7142 ? _1551 : _2013;
    assign _7144 = _4214 ? _7143 : _2013;
    assign _314 = _7144;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2013 <= _1573;
        else
            _2013 <= _314;
    end
    assign _2014 = _2013[7:7];
    assign _2016 = _2014 & _2015;
    assign _2017 = _1783 & _2016;
    assign _2018 = _2017 & _313;
    assign _5548 = _1783 & _1781;
    assign _5547 = _1752 | _817;
    assign _5549 = _5547 | _5548;
    assign _5550 = _5549 | _2018;
    assign _5552 = _5550 & _5551;
    assign _7155 = _5552 ? _7154 : g_ph_0;
    assign _7157 = _4056 ? _1464 : _7155;
    assign _315 = _7157;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_ph_0 <= _1464;
        else
            g_ph_0 <= _315;
    end
    assign _1897 = g_ph_0 < _1882;
    assign _1827 = _1819[7:7];
    assign _1826 = _1819[6:6];
    assign _1825 = _1819[5:5];
    assign _1824 = _1819[4:4];
    assign _1823 = _1819[3:3];
    assign _1822 = _1819[2:2];
    assign _1821 = _1819[1:1];
    assign _317 = pins_hn;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1819 <= _1573;
        else
            _1819 <= _317;
    end
    assign _1820 = _1819[0:0];
    always @* begin
        case (_1762)
        0:
            _1828 = _1820;
        1:
            _1828 = _1821;
        2:
            _1828 = _1822;
        3:
            _1828 = _1823;
        4:
            _1828 = _1824;
        5:
            _1828 = _1825;
        6:
            _1828 = _1826;
        default:
            _1828 = _1827;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1831 <= _1338;
        else
            _1831 <= _1828;
    end
    assign _1832 = _1831 == _1774;
    assign _1851 = ~ g_hoff_0;
    assign _1852 = _1851 & _1832;
    assign _1900 = _1852 ? _1899 : _1897;
    assign _1891 = _1856[17:0];
    assign _1889 = _1856[18:18];
    assign _1890 = ~ _1889;
    assign _1892 = { _1890,
                     _1891 };
    assign _1887 = _1884[17:0];
    assign _1878 = _1800[15:1];
    assign _1879 = { _1338,
                     _1878 };
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1882 <= _1464;
        else
            _1882 <= _1879;
    end
    assign _1884 = { gnd,
                     _1882,
                     _1564 };
    assign _1885 = _1884[18:18];
    assign _1886 = ~ _1885;
    assign _1888 = { _1886,
                     _1887 };
    assign _1893 = _1888 < _1892;
    assign _7158 = _1893 | _1900;
    assign _7159 = _1876 & _7158;
    assign _7164 = _7159 ? _7163 : _7162;
    assign _7166 = _4056 ? _1338 : _7164;
    assign _318 = _7166;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_hoff_0 <= _1338;
        else
            g_hoff_0 <= _318;
    end
    assign _1834 = g_hoff_0 & _1833;
    assign _1850 = _1834 ? _1849 : _1848;
    assign _1856 = { _1850,
                     _1855,
                     vdd };
    assign _1857 = _1856[18:18];
    assign _1858 = ~ _1857;
    assign _1860 = { _1858,
                     _1859 };
    assign _1812 = _1809[17:0];
    assign _1805 = { _1346,
                     _1800 };
    assign _7174 = _325[1:1];
    assign _7175 = ~ _7174;
    assign _7170 = _1621[4:0];
    assign _7172 = _7170 == _3000;
    assign _7167 = _1621[5:5];
    assign _7169 = _7167 == _3971;
    assign _7173 = _7169 & _7172;
    assign _7176 = _7173 & _7175;
    assign _7177 = _7176 ? _1551 : _1799;
    assign _7178 = _4214 ? _7177 : _1799;
    assign _319 = _7178;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1799 <= _1573;
        else
            _1799 <= _319;
    end
    assign _7186 = _325[1:1];
    assign _7187 = ~ _7186;
    assign _7182 = _1621[4:0];
    assign _7184 = _7182 == _3006;
    assign _7179 = _1621[5:5];
    assign _7181 = _7179 == _3971;
    assign _7185 = _7181 & _7184;
    assign _7188 = _7185 & _7187;
    assign _7189 = _7188 ? _1551 : _1796;
    assign _7190 = _4214 ? _7189 : _1796;
    assign _320 = _7190;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1796 <= _1573;
        else
            _1796 <= _320;
    end
    assign _1800 = { _1796,
                     _1799 };
    assign _1801 = _1800[15:1];
    assign _1803 = { _2845,
                     _1801,
                     _2845 };
    assign _1806 = _1803 - _1805;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1809 <= _1868;
        else
            _1809 <= _1806;
    end
    assign _1810 = _1809[18:18];
    assign _1811 = ~ _1810;
    assign _1813 = { _1811,
                     _1812 };
    assign _1861 = _1813 < _1860;
    assign _1875 = _1861 & _1874;
    assign _817 = g_mode_0 == _1623;
    assign _1791 = _1752 | _817;
    assign _1790 = _1781 & _1786;
    assign _1792 = _1790 & _1791;
    assign _1876 = _1792 & _1875;
    assign _1894 = _1876 & _1893;
    assign _1896 = _1894 & _1895;
    assign _1922 = _1896 ? _1921 : _1920;
    assign _1784 = _1755[4:3];
    assign _1786 = _1784 == _1565;
    assign _1787 = ~ _1786;
    assign _1788 = _1783 | _1787;
    assign _1780 = ~ _1758;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1777 <= _1338;
        else
            _1777 <= _1774;
    end
    assign _1770 = _406[7:7];
    assign _1769 = _406[6:6];
    assign _1768 = _406[5:5];
    assign _1767 = _406[4:4];
    assign _1766 = _406[3:3];
    assign _1765 = _406[2:2];
    assign _1764 = _406[1:1];
    assign _1763 = _406[0:0];
    assign _7198 = _325[1:1];
    assign _7199 = ~ _7198;
    assign _7194 = _1621[4:0];
    assign _7196 = _7194 == _3024;
    assign _7191 = _1621[5:5];
    assign _7193 = _7191 == _3971;
    assign _7197 = _7193 & _7196;
    assign _7200 = _7197 & _7199;
    assign _7201 = _7200 ? _1551 : _1761;
    assign _7202 = _4214 ? _7201 : _1761;
    assign _321 = _7202;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1761 <= _1573;
        else
            _1761 <= _321;
    end
    assign _1762 = _1761[5:3];
    always @* begin
        case (_1762)
        0:
            _1771 = _1763;
        1:
            _1771 = _1764;
        2:
            _1771 = _1765;
        3:
            _1771 = _1766;
        4:
            _1771 = _1767;
        5:
            _1771 = _1768;
        6:
            _1771 = _1769;
        default:
            _1771 = _1770;
        endcase
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1774 <= _1338;
        else
            _1774 <= _1771;
    end
    assign _1778 = _1774 ^ _1777;
    assign _1779 = _1756 & _1778;
    assign _1781 = _1779 & _1780;
    assign _1789 = _1781 & _1788;
    assign _1925 = _1789 ? _1924 : _1922;
    assign _1758 = _1755[1:1];
    assign _1948 = _1758 ? _1947 : _1925;
    assign _7210 = _325[1:1];
    assign _7211 = ~ _7210;
    assign _7206 = _1621[4:0];
    assign _7208 = _7206 == _3018;
    assign _7203 = _1621[5:5];
    assign _7205 = _7203 == _3971;
    assign _7209 = _7205 & _7208;
    assign _7212 = _7209 & _7211;
    assign _7213 = _7212 ? _1551 : _1755;
    assign _7214 = _4214 ? _7213 : _1755;
    assign _322 = _7214;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1755 <= _1573;
        else
            _1755 <= _322;
    end
    assign _1756 = _1755[0:0];
    assign _1752 = g_mode_0 == _1565;
    assign _1757 = _1752 & _1756;
    assign _1949 = _1757 & _1948;
    assign _7280 = _1949 ? _7279 : _7228;
    assign _2009 = _323 == _3724;
    assign _7282 = _2009 ? _2845 : _7280;
    assign _6912 = _323 == _3730;
    assign _7289 = _6912 ? _7288 : _7282;
    assign _4056 = _323 == _3718;
    assign _7296 = _4056 ? _7295 : _7289;
    assign _2682 = _914[90:88];
    assign _2681 = _908[90:88];
    assign _2680 = _902[90:88];
    assign _2679 = _402[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2679;
        1:
            f_w_tx_pin = _2680;
        2:
            f_w_tx_pin = _2681;
        default:
            f_w_tx_pin = _2682;
        endcase
    end
    assign _2675 = _914[87:87];
    assign _2674 = _908[87:87];
    assign _2673 = _902[87:87];
    assign _2672 = _402[87:87];
    always @* begin
        case (f_winner)
        0:
            _2676 = _2672;
        1:
            _2676 = _2673;
        2:
            _2676 = _2674;
        default:
            _2676 = _2675;
        endcase
    end
    assign _7215 = ~ _2676;
    assign _7216 = _1481 & _7215;
    assign _7218 = _7216 ? f_w_tx_pin : _1346;
    assign _323 = _7218;
    assign _3797 = _323 == _3712;
    assign _3798 = _3797 | _2626;
    assign _7298 = _3798 ? _2845 : _7296;
    assign _324 = _7298;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            g_mode_0 <= _2845;
        else
            g_mode_0 <= _324;
    end
    assign _1783 = g_mode_0 == _1564;
    assign _2527 = _1783 | _1752;
    assign _7299 = { _2527,
                     _2501 };
    assign _325 = _7299;
    assign _7307 = _325[0:0];
    assign _7308 = ~ _7307;
    assign _7303 = _1621[4:0];
    assign _7305 = _7303 == _3162;
    assign _7300 = _1621[5:5];
    assign _7302 = _7300 == _1338;
    assign _7306 = _7302 & _7305;
    assign _7309 = _7306 & _7308;
    assign _7310 = _7309 ? _1551 : _2398;
    assign _4213 = _1535 == _3724;
    assign _4214 = _1534 & _4213;
    assign _7311 = _4214 ? _7310 : _2398;
    assign _326 = _7311;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2398 <= _1573;
        else
            _2398 <= _326;
    end
    assign _2399 = _2398[7:7];
    assign _2496 = _2399 & _2495;
    assign _2500 = _2496 & _2499;
    assign _2502 = _2500 & _2501;
    assign _2507 = _2502 & _2506;
    assign _2512 = _2507 & _2511;
    assign f_pkt_tx_req0 = _2512 & _2478;
    assign _2516 = f_pkt_tx_req0 | _2515;
    assign f_pkt_g0 = _2494 & _2516;
    assign _7312 = f_pkt_g0 & _2515;
    assign _7314 = _7312 | _7313;
    assign _7316 = _7314 | _7315;
    assign _7318 = f_spec_we ? _1338 : _7316;
    assign _327 = _7318;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2065 <= _1338;
        else
            _2065 <= _327;
    end
    assign _2493 = ~ _2065;
    assign _7322 = f_pf_n + _3694;
    assign _7323 = _7320 ? _7322 : f_pf_n;
    assign _7325 = _4396 ? _1346 : _7323;
    assign _7326 = _5456 ? _1346 : _7325;
    assign _328 = _7326;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pf_n <= _1346;
        else
            f_pf_n <= _328;
    end
    assign _2092 = f_pf_n[2:2];
    assign _2093 = ~ _2092;
    assign _2088 = f_beat_r < _3712;
    assign _2094 = _2086 ? _2093 : _2088;
    assign f_fetch_rd = f_in_fetch & _2094;
    assign _2096 = f_fetch_rd | f_sweeping;
    assign _2097 = _2096 | f_store_we;
    assign _2492 = ~ _2097;
    assign _2494 = _2492 & _2493;
    assign _2559 = _2494 & _2558;
    assign _2562 = _2559 & _2561;
    assign _2564 = _2562 & _2563;
    assign _2565 = _2564 & f_in_eval;
    assign _2566 = _2565 & _2072;
    assign _2567 = _2566 & f_pf_on;
    assign _2570 = _2567 & _2569;
    assign _7320 = _2570 | _7319;
    assign _7328 = _4396 ? _1338 : _7320;
    assign _7329 = _5456 ? _1338 : _7328;
    assign _329 = _7329;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pf_infl <= _1338;
        else
            f_pf_infl <= _329;
    end
    assign _7333 = f_pf_infl & _7332;
    assign _7334 = _7333 ? _352 : f_shadow0;
    assign _330 = _7334;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_shadow0 <= _1709;
        else
            f_shadow0 <= _330;
    end
    assign _2654 = f_shadow0[63:0];
    assign _5351 = _2654[26:24];
    assign _5350 = _500[26:24];
    assign _5352 = _2086 ? _5351 : _5350;
    assign _5348 = _914[93:91];
    assign _5347 = _908[93:91];
    assign _5346 = _902[93:91];
    assign _5345 = _402[93:91];
    always @* begin
        case (f_winner)
        0:
            _5349 = _5345;
        1:
            _5349 = _5346;
        2:
            _5349 = _5347;
        default:
            _5349 = _5348;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5352 : _5349;
    assign _7335 = f_a_rst[1:1];
    assign _7336 = f_act_en & _7335;
    assign _7346 = _7336 ? _7345 : _7343;
    assign _7348 = _2623 ? _1464 : _7346;
    assign _331 = _7348;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _445 <= _1464;
        else
            _445 <= _331;
    end
    assign _946 = _902[25:24];
    always @* begin
        case (_946)
        0:
            _947 = f_clk0;
        1:
            _947 = _445;
        2:
            _947 = _448;
        default:
            _947 = _448;
        endcase
    end
    assign _949 = _947 == _1335;
    assign _1040 = _949 ? _1039 : _1036;
    assign _428 = { f_in_eval,
                    f_in_eval };
    assign _429 = { _428,
                    _428 };
    assign _430 = { _429,
                    _429 };
    assign _914 = f_rec[511:400];
    assign f_chgmask3 = _914[23:16];
    assign _908 = f_rec[399:288];
    assign f_chgmask2 = _908[23:16];
    assign f_chgmask0 = _402[23:16];
    always @* begin
        case (f_winner)
        0:
            _7355 = f_chgmask0;
        1:
            _7355 = f_chgmask1;
        2:
            _7355 = f_chgmask2;
        default:
            _7355 = f_chgmask3;
        endcase
    end
    assign _7356 = _1481 ? _7355 : _1573;
    assign _7357 = ~ _7356;
    assign f_watch = _500[57:50];
    assign _7352 = ~ f_watch;
    assign _7353 = f_changed_all & _7352;
    assign _7358 = _7353 & _7357;
    assign _7349 = _2071[0:0];
    assign _7350 = f_in_eval & _7349;
    assign _7359 = _7350 ? _7358 : _1573;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7362 <= _1573;
        else
            _7362 <= _7359;
    end
    assign f_kept = _7362;
    assign _431 = f_kept & _430;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _425 <= _1573;
        else
            _425 <= _409;
    end
    assign f_chg_now = _409 ^ _425;
    assign _7364 = _386 == _1565;
    assign _7366 = _7364 ? _1573 : f_changed;
    assign _7363 = _386 == _1564;
    assign _7367 = _7363 ? f_changed_all : _7366;
    assign _7369 = _2623 ? _1573 : _7367;
    assign _333 = _7369;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_changed <= _1573;
        else
            f_changed <= _333;
    end
    assign _427 = f_changed | f_chg_now;
    assign f_changed_all = _427 | _431;
    assign _940 = f_changed_all & f_chgmask1;
    assign _942 = _940 == _1573;
    assign _943 = ~ _942;
    assign f_chgmask1 = _902[23:16];
    assign _939 = f_chgmask1 == _1573;
    assign _944 = _939 | _943;
    assign _933 = _902[7:0];
    assign _931 = _902[15:8];
    assign _335 = pins_in;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _406 <= _1573;
        else
            _406 <= _335;
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _409 <= _1573;
        else
            _409 <= _406;
    end
    assign _932 = _409 ^ _931;
    assign _934 = _932 & _933;
    assign _936 = _934 == _1573;
    assign _902 = f_rec[287:176];
    assign f_valid1 = _902[111:111];
    assign _937 = f_valid1 & _936;
    assign _945 = _937 & _944;
    assign _1041 = _945 & _1040;
    assign _1051 = _1041 & _1050;
    assign _1090 = _1051 & _1089;
    assign _1091 = f_in_eval & _1090;
    assign _1095 = _1091 & _1094;
    assign f_fire1 = _1095 & _929;
    assign _1267 = f_fire1 ? _1564 : _1265;
    assign f_winner = f_fire0 ? _2845 : _1267;
    always @* begin
        case (f_winner)
        0:
            _7379 = _4350;
        1:
            _7379 = _4354;
        2:
            _7379 = _4359;
        default:
            _7379 = _4364;
        endcase
    end
    assign _7380 = _7379 == _1493;
    assign _7381 = ~ _7380;
    assign _7382 = _7381 ? _7379 : _1493;
    assign _7373 = _2623 ? _2619 : _7372;
    assign _336 = _7373;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7372 <= _7829;
        else
            _7372 <= _336;
    end
    assign f_policy = _500[59:58];
    assign _7376 = f_policy == _1565;
    assign _7377 = _7376 ? _7372 : _1493;
    assign _7378 = f_viol_now ? _7377 : _1493;
    assign _7383 = _1481 ? _7382 : _7378;
    assign _7374 = _386 == _1565;
    assign _7384 = _7374 ? _7383 : _1493;
    assign _7385 = _2623 ? _2614 : _7384;
    assign _337 = _7385;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1493 <= _7829;
        else
            _1493 <= _337;
    end
    assign _4350 = _402[110:105];
    assign _4351 = _4350 == _1493;
    assign _4352 = ~ _4351;
    assign _4353 = f_valid0 & _4352;
    assign _4358 = _4353 | _4357;
    assign _4363 = _4358 | _4362;
    assign _4368 = _4363 | _4367;
    assign _4349 = f_in_eval & _2072;
    assign _4369 = _4349 & _4368;
    assign _4396 = _4369 & _4395;
    assign _7387 = _4396 ? _3971 : f_pf_on;
    assign _5454 = ~ _2086;
    assign _5455 = f_in_fetch & _5454;
    assign _5453 = _2623 | _2638;
    assign _5456 = _5453 | _5455;
    assign _7389 = _5456 ? _1338 : _7387;
    assign _338 = _7389;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_pf_on <= _1338;
        else
            f_pf_on <= _338;
    end
    assign _7390 = ~ _2638;
    assign _7391 = _2086 & _7390;
    assign _339 = _7391;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2075 <= _1338;
        else
            _2075 <= _339;
    end
    assign _7404 = _1551[1:0];
    assign _7400 = _1621[3:0];
    assign _7402 = _7400 == _1661;
    assign _7397 = _1621[4:4];
    assign _7398 = ~ _7397;
    assign _7395 = _1621[5:5];
    assign _7393 = _1535 == _1346;
    assign _7394 = _1534 & _7393;
    assign _7396 = _7394 & _7395;
    assign _7399 = _7396 & _7398;
    assign _7403 = _7399 & _7402;
    assign _7405 = _7403 ? _7404 : _2071;
    assign _340 = _7405;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2071 <= _2845;
        else
            _2071 <= _340;
    end
    assign _2072 = _2071[1:1];
    assign _2076 = _2072 | _2075;
    assign _2067 = f_beat_r == _1346;
    assign _2068 = f_in_fetch & _2067;
    assign _2077 = _2068 & _2076;
    assign _2081 = _2077 & f_pf_on;
    assign _2086 = _2081 & _2085;
    assign _2638 = _2086 & _2637;
    assign _2628 = f_beat_r == _3712;
    assign _2629 = f_in_fetch & _2628;
    assign f_entry_now = _2629 | _2638;
    assign f_act_en = f_entry_now | _1481;
    assign _7407 = f_act_en & _7406;
    assign _7417 = _7407 ? _7416 : _7414;
    assign _7419 = _2623 ? _1464 : _7417;
    assign _341 = _7419;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_clk0 <= _1464;
        else
            f_clk0 <= _341;
    end
    assign _2881 = _500[33:32];
    always @* begin
        case (_2881)
        0:
            _2882 = f_clk0;
        1:
            _2882 = _445;
        2:
            _2882 = _448;
        default:
            _2882 = _448;
        endcase
    end
    assign _2880 = _500[49:34];
    assign _2883 = _2880 < _2882;
    assign _500 = f_rec[63:0];
    assign _2878 = _500[31:31];
    assign _2876 = ~ _1481;
    assign _2877 = f_in_eval & _2876;
    assign _2879 = _2877 & _2878;
    assign _2884 = _2879 & _2883;
    assign _2889 = _2884 & _2888;
    assign _2911 = _2889 | f_unexp_now;
    assign f_viol_now = _2911 | f_amb_now;
    assign _7425 = f_viol_now ? _7424 : f_beat_r;
    assign _7428 = _1481 ? _7427 : _7425;
    assign _7421 = _386 == _1565;
    assign _7429 = _7421 ? _7428 : f_beat_r;
    assign _7420 = _386 == _1564;
    assign _7434 = _7420 ? _7433 : _7429;
    assign _7436 = _2623 ? _1346 : _7434;
    assign _342 = _7436;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_beat_r <= _1346;
        else
            f_beat_r <= _342;
    end
    assign _460 = f_beat_r == _1346;
    assign f_in_fetch = _386 == _1564;
    assign _461 = f_in_fetch & _460;
    assign _7441 = _461 ? _1282 : _7440;
    assign _7437 = _386 == _1564;
    assign _7442 = _7437 ? _7441 : _391;
    assign _343 = _7442;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _391 <= _1709;
        else
            _391 <= _343;
    end
    assign f_rec = { _391,
                     _394,
                     _397,
                     _400 };
    assign _402 = f_rec[175:64];
    assign f_valid0 = _402[111:111];
    assign _416 = f_valid0 & _415;
    assign _438 = _416 & _437;
    assign _750 = _438 & _749;
    assign _840 = _750 & _839;
    assign _887 = _840 & _886;
    assign f_in_eval = _386 == _1565;
    assign _888 = f_in_eval & _887;
    assign _897 = _888 & _896;
    assign f_fire0 = _897 & _929;
    assign _1366 = f_fire0 | f_fire1;
    assign _1367 = _1366 | f_fire2;
    assign _1481 = _1367 | f_fire3;
    assign _7706 = _1481 ? _7705 : _7703;
    assign _7691 = _386 == _1623;
    assign _7693 = _7691 ? _2845 : _386;
    assign _7689 = _386 == _1565;
    assign _7707 = _7689 ? _7706 : _7693;
    assign _7688 = _386 == _1564;
    assign _7710 = _7688 ? _7709 : _7707;
    assign _7445 = _1551[1:1];
    assign _7444 = _3893 == _1700;
    assign _7446 = _7444 ? _7445 : _1338;
    assign _7447 = _3891 ? _7446 : _1338;
    assign _344 = _7447;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2626 <= _1338;
        else
            _2626 <= _344;
    end
    assign _7712 = _2626 ? _2845 : _7710;
    assign _7450 = _1551[5:0];
    assign _7449 = _3893 == _1691;
    assign _7451 = _7449 ? _7450 : _2619;
    assign _7452 = _3891 ? _7451 : _2619;
    assign _345 = _7452;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2619 <= _7829;
        else
            _2619 <= _345;
    end
    assign _2620 = { gnd,
                     _2619 };
    assign _2621 = _2620 < _1733;
    assign _7455 = _1551[5:0];
    assign _7454 = _3893 == _1694;
    assign _7456 = _7454 ? _7455 : _2614;
    assign _7457 = _3891 ? _7456 : _2614;
    assign _346 = _7457;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2614 <= _7829;
        else
            _2614 <= _346;
    end
    assign gnd = 1'b0;
    assign _2615 = { gnd,
                     _2614 };
    assign _2616 = _2615 < _1733;
    assign _2622 = _2616 & _2621;
    assign _7464 = _7463 ? _1551 : _7460;
    assign _7465 = _3982 ? _7464 : _7460;
    assign _347 = _7465;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7460 <= _1573;
        else
            _7460 <= _347;
    end
    assign _7472 = _7471 ? _1551 : _7468;
    assign _7473 = _3982 ? _7472 : _7468;
    assign _348 = _7473;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7468 <= _1573;
        else
            _7468 <= _348;
    end
    assign _7480 = _7479 ? _1551 : _7476;
    assign _7481 = _3982 ? _7480 : _7476;
    assign _349 = _7481;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7476 <= _1573;
        else
            _7476 <= _349;
    end
    assign _7488 = _7487 ? _1551 : _7484;
    assign _7489 = _3982 ? _7488 : _7484;
    assign _350 = _7489;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7484 <= _1573;
        else
            _7484 <= _350;
    end
    assign _7677 = { _7484,
                     _7476,
                     _7468,
                     _7460 };
    assign _7675 = 32'b11111111111111111111111111111111;
    assign _7604 = 32'b11101101101110001000001100100000;
    assign _7602 = _7596[31:1];
    assign _7603 = { _1338,
                     _7602 };
    assign _7605 = _7603 ^ _7604;
    assign _7599 = _7596[31:1];
    assign _7600 = { _1338,
                     _7599 };
    assign _7592 = _7586[31:1];
    assign _7593 = { _1338,
                     _7592 };
    assign _7595 = _7593 ^ _7604;
    assign _7589 = _7586[31:1];
    assign _7590 = { _1338,
                     _7589 };
    assign _7582 = _7576[31:1];
    assign _7583 = { _1338,
                     _7582 };
    assign _7585 = _7583 ^ _7604;
    assign _7579 = _7576[31:1];
    assign _7580 = { _1338,
                     _7579 };
    assign _7572 = _7566[31:1];
    assign _7573 = { _1338,
                     _7572 };
    assign _7575 = _7573 ^ _7604;
    assign _7569 = _7566[31:1];
    assign _7570 = { _1338,
                     _7569 };
    assign _7562 = _7556[31:1];
    assign _7563 = { _1338,
                     _7562 };
    assign _7565 = _7563 ^ _7604;
    assign _7559 = _7556[31:1];
    assign _7560 = { _1338,
                     _7559 };
    assign _7552 = _7546[31:1];
    assign _7553 = { _1338,
                     _7552 };
    assign _7555 = _7553 ^ _7604;
    assign _7549 = _7546[31:1];
    assign _7550 = { _1338,
                     _7549 };
    assign _7542 = _7536[31:1];
    assign _7543 = { _1338,
                     _7542 };
    assign _7545 = _7543 ^ _7604;
    assign _7539 = _7536[31:1];
    assign _7540 = { _1338,
                     _7539 };
    assign _7532 = _7526[31:1];
    assign _7533 = { _1338,
                     _7532 };
    assign _7535 = _7533 ^ _7604;
    assign _7529 = _7526[31:1];
    assign _7530 = { _1338,
                     _7529 };
    assign _7523 = _352[127:120];
    assign _7522 = _352[119:112];
    assign _7521 = _352[111:104];
    assign _7520 = _352[103:96];
    assign _7519 = _352[95:88];
    assign _7518 = _352[87:80];
    assign _7517 = _352[79:72];
    assign _7516 = _352[71:64];
    assign _7515 = _352[63:56];
    assign _7514 = _352[55:48];
    assign _7513 = _352[47:40];
    assign _7512 = _352[39:32];
    assign _7511 = _352[31:24];
    assign _7510 = _352[23:16];
    assign _7509 = _352[15:8];
    assign _352 = ram_rec_rdata;
    assign _7508 = _352[7:0];
    assign _7505 = f_sw_cnt[3:0];
    assign _7507 = _7505 - _1697;
    always @* begin
        case (_7507)
        0:
            _7524 = _7508;
        1:
            _7524 = _7509;
        2:
            _7524 = _7510;
        3:
            _7524 = _7511;
        4:
            _7524 = _7512;
        5:
            _7524 = _7513;
        6:
            _7524 = _7514;
        7:
            _7524 = _7515;
        8:
            _7524 = _7516;
        9:
            _7524 = _7517;
        10:
            _7524 = _7518;
        11:
            _7524 = _7519;
        12:
            _7524 = _7520;
        13:
            _7524 = _7521;
        14:
            _7524 = _7522;
        default:
            _7524 = _7523;
        endcase
    end
    assign _7525 = { _4119,
                     _7524 };
    assign _7502 = f_sw_cnt == _1353;
    assign _7503 = ~ _7502;
    assign _7607 = _7503 ? _7606 : _7500;
    assign _7500 = _7495 ? _7675 : _7498;
    assign _7608 = f_sweeping ? _7607 : _7500;
    assign _353 = _7608;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7498 <= _7675;
        else
            _7498 <= _353;
    end
    assign _7526 = _7498 ^ _7525;
    assign _7527 = _7526[0:0];
    assign _7536 = _7527 ? _7535 : _7530;
    assign _7537 = _7536[0:0];
    assign _7546 = _7537 ? _7545 : _7540;
    assign _7547 = _7546[0:0];
    assign _7556 = _7547 ? _7555 : _7550;
    assign _7557 = _7556[0:0];
    assign _7566 = _7557 ? _7565 : _7560;
    assign _7567 = _7566[0:0];
    assign _7576 = _7567 ? _7575 : _7570;
    assign _7577 = _7576[0:0];
    assign _7586 = _7577 ? _7585 : _7580;
    assign _7587 = _7586[0:0];
    assign _7596 = _7587 ? _7595 : _7590;
    assign _7597 = _7596[0:0];
    assign _7606 = _7597 ? _7605 : _7600;
    assign _7676 = _7606 ^ _7675;
    assign f_sw_match = _7676 == _7677;
    assign _7679 = f_sw_last ? f_sw_match : _7674;
    assign _7681 = _7662 ? _1338 : _7679;
    assign _1639 = ~ f_sweeping;
    assign _1638 = _1637 & _1601;
    assign f_store_we = _1638 & _1639;
    assign _7669 = f_store_we | _7659;
    assign _7670 = _7669 | f_spec_we;
    assign _7672 = _7670 ? _1338 : f_image_valid;
    assign _7674 = _7495 ? _1338 : _7672;
    assign _1731 = 7'b1000000;
    assign _7621 = _1731 < _7611;
    assign _7615 = _1551[6:0];
    assign _7616 = _7614 ? _7615 : _7611;
    assign _7617 = _3982 ? _7616 : _7611;
    assign _354 = _7617;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7611 <= _1560;
        else
            _7611 <= _354;
    end
    assign _7619 = _7611 == _1560;
    assign _7622 = _7619 | _7621;
    assign _7624 = _7622 ? _1731 : _7611;
    assign _7625 = f_spec_we ? _7624 : _1733;
    assign _355 = _7625;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1733 <= _1731;
        else
            _1733 <= _355;
    end
    assign _1735 = { _1733,
                     _7829 };
    assign _7628 = 13'b0000000000001;
    assign _7629 = f_sw_cnt + _7628;
    assign _7627 = _7495 ? _1353 : f_sw_cnt;
    assign _7630 = f_sweeping ? _7629 : _7627;
    assign _356 = _7630;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_sw_cnt <= _1353;
        else
            f_sw_cnt <= _356;
    end
    assign f_sw_last = f_sw_cnt == _1735;
    assign _7665 = f_sw_last ? _1338 : _7655;
    assign _7612 = _1621[3:0];
    assign _7614 = _7612 == _1658;
    assign _7633 = _7614 ? _3971 : _1338;
    assign _7634 = _3982 ? _7633 : _1338;
    assign _357 = _7634;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _4139 <= _1338;
        else
            _4139 <= _357;
    end
    assign f_spec_we = _4139 & _1601;
    assign _7461 = _1621[3:0];
    assign _7463 = _7461 == _1676;
    assign _7637 = _7463 ? _3971 : _1338;
    assign _7469 = _1621[3:0];
    assign _7471 = _7469 == _1673;
    assign _7639 = _7471 ? _3971 : _7637;
    assign _7477 = _1621[3:0];
    assign _7479 = _7477 == _1670;
    assign _7641 = _7479 ? _3971 : _7639;
    assign _7485 = _1621[3:0];
    assign _7487 = _7485 == _1667;
    assign _7643 = _7487 ? _3971 : _7641;
    assign _3981 = _1621[4:4];
    assign _3978 = _1621[5:5];
    assign _3979 = ~ _3978;
    assign _3976 = _1535 == _1346;
    assign _3977 = _1534 & _3976;
    assign _3980 = _3977 & _3979;
    assign _3982 = _3980 & _3981;
    assign _7644 = _3982 ? _7643 : _1338;
    assign _358 = _7644;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7659 <= _1338;
        else
            _7659 <= _358;
    end
    assign _2575 = _1621[3:0];
    assign _2577 = _2575 == _1655;
    assign _7647 = _2577 ? _3971 : _1338;
    assign _1706 = _1535 == _3694;
    assign _1707 = _1534 & _1706;
    assign _7648 = _1707 ? _7647 : _1338;
    assign _359 = _7648;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1637 <= _1338;
        else
            _1637 <= _359;
    end
    assign _7656 = _2607 | _1637;
    assign _7660 = _7656 | _7659;
    assign _7661 = _7660 | f_spec_we;
    assign _7662 = f_sweeping & _7661;
    assign _7667 = _7662 ? _1338 : _7665;
    assign _7494 = ~ f_sweeping;
    assign _7651 = _1551[4:4];
    assign _7650 = _3893 == _1700;
    assign _7652 = _7650 ? _7651 : _1338;
    assign _7653 = _3891 ? _7652 : _1338;
    assign _360 = _7653;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7492 <= _1338;
        else
            _7492 <= _360;
    end
    assign _7493 = _7492 & _1601;
    assign _7495 = _7493 & _7494;
    assign _7655 = _7495 ? _3971 : f_sweeping;
    assign _7668 = f_sweeping ? _7667 : _7655;
    assign _361 = _7668;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_sweeping <= _1338;
        else
            f_sweeping <= _361;
    end
    assign _7682 = f_sweeping ? _7681 : _7674;
    assign _362 = _7682;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            f_image_valid <= _1338;
        else
            f_image_valid <= _362;
    end
    assign _7685 = _1551[0:0];
    assign _3893 = _1621[3:0];
    assign _7684 = _3893 == _1700;
    assign _7686 = _7684 ? _7685 : _1338;
    assign _3889 = _1621[4:4];
    assign _3890 = ~ _3889;
    assign _3886 = _1621[5:5];
    assign _3887 = ~ _3886;
    assign _3884 = _1535 == _1346;
    assign _1533 = ~ _1532;
    assign _1528 = _1522 & _1527;
    assign _1534 = _1528 & _1533;
    assign _3885 = _1534 & _3884;
    assign _3888 = _3885 & _3887;
    assign _3891 = _3888 & _3890;
    assign _7687 = _3891 ? _7686 : _1338;
    assign _363 = _7687;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _2607 <= _1338;
        else
            _2607 <= _363;
    end
    assign _2611 = _2607 & f_image_valid;
    assign _2623 = _2611 & _2622;
    assign _7714 = _2623 ? _1564 : _7712;
    assign _364 = _7714;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _386 <= _2845;
        else
            _386 <= _364;
    end
    assign _1601 = _386 == _2845;
    assign _2871 = ~ _1601;
    assign _365 = _2871;
    assign _7778 = { _365,
                     _123,
                     _121,
                     _114,
                     _7776,
                     _7777,
                     _111,
                     _110 };
    assign _7775 = _1621[3:0];
    always @* begin
        case (_7775)
        0:
            _7792 = _7778;
        1:
            _7792 = _1484;
        2:
            _7792 = _7780;
        3:
            _7792 = _7782;
        4:
            _7792 = _2728;
        5:
            _7792 = _796;
        6:
            _7792 = _7783;
        7:
            _7792 = _7785;
        8:
            _7792 = _7786;
        9:
            _7792 = _7787;
        10:
            _7792 = _7788;
        11:
            _7792 = _7789;
        12:
            _7792 = _7790;
        13:
            _7792 = _7791;
        14:
            _7792 = _5313;
        default:
            _7792 = _5306;
        endcase
    end
    assign _7774 = _1621[4:4];
    assign _7810 = _7774 ? _7809 : _7792;
    assign _7733 = _1621[15:3];
    assign _7735 = { _7733,
                     _1346 };
    assign _7732 = _1621 + _7412;
    assign _7727 = _1621[2:0];
    assign _7729 = _7727 == _3718;
    assign _7726 = _1535 == _3706;
    assign _7730 = _7726 & _7729;
    assign _7736 = _7730 ? _7735 : _7732;
    assign _7722 = _1621[15:8];
    assign _7723 = { _7722,
                     _1551 };
    assign _7719 = _1621[7:0];
    assign _7720 = { _1551,
                     _7719 };
    assign _7718 = _1525 == _1564;
    assign _7721 = _7718 ? _7720 : _1621;
    assign _7716 = _1525 == _1565;
    assign _7724 = _7716 ? _7723 : _7721;
    assign _7737 = _1527 ? _7736 : _7724;
    assign _7738 = _1522 ? _7737 : _1621;
    assign _366 = _7738;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1621 <= _1464;
        else
            _1621 <= _366;
    end
    assign _7773 = _1621[5:5];
    assign _7833 = _7773 ? _7832 : _7810;
    assign _1535 = _1531[2:0];
    always @* begin
        case (_1535)
        0:
            _7857 = _7833;
        1:
            _7857 = _1573;
        2:
            _7857 = _7840;
        3:
            _7857 = _7850;
        4:
            _7857 = _1573;
        5:
            _7857 = _7853;
        6:
            _7857 = _1573;
        default:
            _7857 = _7856;
        endcase
    end
    assign _368 = mosi;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1547 <= _1338;
        else
            _1547 <= _368;
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1550 <= _1338;
        else
            _1550 <= _1547;
    end
    assign _7739 = _1551[6:0];
    assign _7740 = _1516 ? _7739 : _1544;
    assign _369 = _7740;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1544 <= _1560;
        else
            _1544 <= _369;
    end
    assign _1551 = { _1544,
                     _1550 };
    assign _7746 = _1525 == _2845;
    assign _7747 = _7746 ? _1551 : _1531;
    assign _7748 = _1522 ? _7747 : _1531;
    assign _7750 = _7744 ? _1573 : _7748;
    assign _370 = _7750;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1531 <= _1573;
        else
            _1531 <= _370;
    end
    assign _1532 = _1531[7:7];
    assign _7755 = _1525 + _1564;
    assign _7752 = _1525 == _1623;
    assign _7753 = ~ _7752;
    assign _7756 = _7753 ? _7755 : _1525;
    assign _1521 = _1519 == _3730;
    assign _1522 = _1516 & _1521;
    assign _7757 = _1522 ? _7756 : _1525;
    assign _7759 = _7744 ? _2845 : _7757;
    assign _371 = _7759;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1525 <= _2845;
        else
            _1525 <= _371;
    end
    assign _1527 = _1525 == _1623;
    assign _7771 = _1527 & _1532;
    assign _7858 = _7771 ? _7857 : _1573;
    assign _7768 = _7767[6:0];
    assign _7770 = { _7768,
                     _1338 };
    assign _7761 = _1519 + _3694;
    assign _1515 = ~ _1514;
    assign _1511 = _1504 & _1510;
    assign _1516 = _1511 & _1515;
    assign _7762 = _1516 ? _7761 : _1519;
    assign _7764 = _7744 ? _1346 : _7762;
    assign _372 = _7764;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1519 <= _1346;
        else
            _1519 <= _372;
    end
    assign _4122 = _1519 == _1346;
    assign _7859 = _4122 ? _7858 : _7770;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1514 <= _1338;
        else
            _1514 <= _1510;
    end
    assign _374 = sck;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1507 <= _1338;
        else
            _1507 <= _374;
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1510 <= _1338;
        else
            _1510 <= _1507;
    end
    assign _4115 = ~ _1510;
    assign _4116 = _1504 & _4115;
    assign _4117 = _4116 & _1514;
    assign _7860 = _4117 ? _7859 : _7767;
    assign _7743 = ~ _1503;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7742 <= vdd;
        else
            _7742 <= _1503;
    end
    assign _7744 = _7742 & _7743;
    assign _7864 = _7744 ? _7863 : _7860;
    assign _375 = _7864;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _7767 <= _1573;
        else
            _7767 <= _375;
    end
    assign _7865 = _7767[7:7];
    assign vdd = 1'b1;
    assign _377 = clear;
    assign _379 = clock;
    assign _381 = cs_n;
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1501 <= vdd;
        else
            _1501 <= _381;
    end
    always @(posedge _379 or posedge _377) begin
        if (_377)
            _1503 <= vdd;
        else
            _1503 <= _1501;
    end
    assign _1504 = ~ _1503;
    assign _7866 = _1504 & _7865;
    assign miso = _7866;
    assign irq = _2944;
    assign viol = _2915;
    assign entry = f_in_fetch;
    assign dbg = _2910;
    assign pins_out = _2858;
    assign pins_oe = _2821;
    assign ram_rec_addr = _2604;
    assign ram_rec_re = _2571;
    assign ram_rec_we = _2490;
    assign ram_rec_wdata = _2489;
    assign ram_rec_bm = _1704;
    assign ram_cov_addr = _1634;
    assign ram_cov_re = _1615;
    assign ram_cov_we = _1612;
    assign ram_cov_wdata = _1596;

endmodule
