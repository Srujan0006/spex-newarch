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

    wire [11:0] _1743;
    wire _1740;
    wire _1741;
    wire [11:0] _1742;
    wire _1744;
    wire [11:0] _1745;
    wire [11:0] _1746;
    wire [11:0] _1732;
    wire [11:0] _1514;
    wire [11:0] _1511;
    wire [12:0] _1508;
    wire [9:0] _1505;
    wire [12:0] _1506;
    wire [12:0] _1507;
    wire [2:0] _1501;
    reg [2:0] _1481;
    wire [2:0] _1;
    reg [2:0] _1502;
    wire [12:0] _1503;
    wire [12:0] _1488;
    wire [12:0] _1487;
    wire [15:0] _1482;
    wire _1486;
    wire [12:0] _1489;
    wire [12:0] _2;
    reg [12:0] _1498;
    wire _1504;
    wire [12:0] _1509;
    wire [12:0] _1495;
    wire _1510;
    wire [11:0] _1513;
    wire _1493;
    wire [15:0] _1490;
    wire _1491;
    wire _3;
    reg _1494;
    wire [11:0] _1515;
    wire [11:0] _4;
    reg [11:0] _1733;
    wire [11:0] _1518;
    reg [1:0] _1484;
    reg [15:0] _1485;
    wire [15:0] _1516;
    wire _1517;
    wire [11:0] _1520;
    wire [11:0] _5;
    reg [11:0] _1730;
    wire _1734;
    wire _1735;
    wire [11:0] _1736;
    wire [11:0] _1727;
    wire _1737;
    wire [11:0] _1738;
    wire [7:0] _1725;
    wire _1726;
    wire [11:0] _1739;
    wire [7:0] _1723;
    wire [7:0] _1722;
    wire [1:0] _1717;
    wire [1:0] _1716;
    wire _1650;
    wire _1645;
    wire _1651;
    wire _6;
    reg _1715;
    wire [1:0] _1718;
    wire [6:0] _1712;
    wire [8:0] _1719;
    wire [7:0] _1710;
    wire [8:0] _1711;
    wire [8:0] _1720;
    wire _1721;
    wire [7:0] _1724;
    wire [31:0] _1747;
    wire [31:0] _1692;
    wire [23:0] _1704;
    wire [31:0] _1705;
    wire [31:0] _1706;
    wire [31:0] _7;
    reg [31:0] _1693;
    wire [31:0] _1748;
    wire _1764;
    wire _1762;
    wire _1757;
    wire _1755;
    wire _1754;
    wire _1756;
    wire _1758;
    wire f_host_cov_we;
    wire _1766;
    wire _1765;
    wire _1767;
    wire [7:0] _11;
    reg [7:0] _1785;
    wire [7:0] _1777;
    wire [7:0] _1778;
    wire [7:0] _1779;
    wire [7:0] _12;
    reg [7:0] _1770;
    wire [7:0] _1780;
    wire [7:0] _1781;
    wire [7:0] _1782;
    wire [7:0] _1786;
    wire [127:0] _1791;
    wire [119:0] _1793;
    wire [127:0] _1794;
    wire [127:0] _1795;
    wire [127:0] _14;
    reg [127:0] _1792;
    wire [7:0] _2643;
    wire [3:0] _2641;
    wire [3:0] _2640;
    wire _2642;
    wire [7:0] _2644;
    wire [7:0] _2638;
    wire [3:0] _2636;
    wire [3:0] _2635;
    wire _2637;
    wire [7:0] _2639;
    wire [7:0] _2633;
    wire [3:0] _2631;
    wire [3:0] _2630;
    wire _2632;
    wire [7:0] _2634;
    wire [7:0] _2628;
    wire [3:0] _2626;
    wire [3:0] _2625;
    wire _2627;
    wire [7:0] _2629;
    wire [7:0] _2623;
    wire [3:0] _2621;
    wire [3:0] _2620;
    wire _2622;
    wire [7:0] _2624;
    wire [7:0] _2618;
    wire [3:0] _2616;
    wire [3:0] _2615;
    wire _2617;
    wire [7:0] _2619;
    wire [7:0] _2613;
    wire [3:0] _2611;
    wire [3:0] _2610;
    wire _2612;
    wire [7:0] _2614;
    wire [7:0] _2608;
    wire [3:0] _2606;
    wire [3:0] _2605;
    wire _2607;
    wire [7:0] _2609;
    wire [7:0] _2603;
    wire [3:0] _2601;
    wire [3:0] _2600;
    wire _2602;
    wire [7:0] _2604;
    wire [7:0] _2598;
    wire [3:0] _2596;
    wire [3:0] _2595;
    wire _2597;
    wire [7:0] _2599;
    wire [7:0] _2593;
    wire [3:0] _2591;
    wire [3:0] _2590;
    wire _2592;
    wire [7:0] _2594;
    wire [7:0] _2588;
    wire [3:0] _2586;
    wire [3:0] _2585;
    wire _2587;
    wire [7:0] _2589;
    wire [7:0] _2583;
    wire [3:0] _2581;
    wire [3:0] _2580;
    wire _2582;
    wire [7:0] _2584;
    wire [7:0] _2578;
    wire [3:0] _2576;
    wire [3:0] _2575;
    wire _2577;
    wire [7:0] _2579;
    wire [7:0] _2573;
    wire [3:0] _2571;
    wire [3:0] _2570;
    wire _2572;
    wire [7:0] _2574;
    wire [7:0] _1802;
    wire [7:0] _15;
    reg [7:0] _1801;
    wire [7:0] _1829;
    wire [7:0] _16;
    reg [7:0] _1828;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2205;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2553;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2568;
    wire [7:0] _2567;
    wire [3:0] _2565;
    wire [3:0] _2564;
    wire _2566;
    wire [7:0] _2569;
    wire [127:0] _2645;
    wire [127:0] _2646;
    wire _2647;
    wire _2701;
    wire _2712;
    wire _2648;
    wire _2713;
    wire _2728;
    wire [1:0] _2756;
    wire [1:0] _2755;
    wire [1:0] _2757;
    wire [2:0] f_beat;
    wire [1:0] _2759;
    wire [7:0] _2760;
    wire [7:0] _2753;
    wire [7:0] _2735;
    wire [7:0] _2736;
    wire [7:0] _2737;
    wire [7:0] _24;
    reg [7:0] _2731;
    wire [1:0] _2746;
    wire [7:0] _2747;
    wire [7:0] _2745;
    wire [7:0] _2748;
    wire [7:0] _2749;
    wire [7:0] _2754;
    wire [7:0] _2761;
    wire [7:0] _2858;
    wire [7:0] _2859;
    wire [7:0] _2860;
    wire [7:0] _2861;
    wire [7:0] _2862;
    wire [3:0] _2913;
    wire [3:0] _2879;
    wire [1:0] _2865;
    wire [3:0] _2869;
    wire [3:0] _2864;
    wire [1:0] _2863;
    reg [3:0] _2914;
    wire _8433;
    wire _8432;
    wire [7:0] _8434;
    wire [7:0] _2975;
    wire [7:0] _32;
    reg [7:0] _2954;
    wire [7:0] _33;
    wire [7:0] _8427;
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
    wire _3011;
    wire _3012;
    reg [7:0] _3013;
    wire [4:0] _3004;
    wire [4:0] _2986;
    wire [4:0] _2987;
    wire [4:0] _2981;
    wire [4:0] _2982;
    wire [4:0] _2988;
    reg [4:0] _2991;
    wire [4:0] _34;
    wire _3005;
    wire _3006;
    reg [7:0] _3007;
    wire [4:0] _3000;
    wire [4:0] _3001;
    wire [4:0] _35;
    reg [4:0] _2985;
    reg [7:0] _3194;
    wire [7:0] _36;
    wire [7:0] _8424;
    wire [7:0] _8418;
    wire [7:0] _8417;
    wire [7:0] _8416;
    wire [7:0] _8415;
    wire [7:0] _8414;
    wire [2:0] _3260;
    wire _3261;
    wire _3262;
    wire [47:0] _3259;
    reg [47:0] _3263;
    wire [2:0] _3254;
    wire _3255;
    wire _3256;
    reg [47:0] _3257;
    wire [2:0] _3248;
    wire _3249;
    wire _3250;
    reg [47:0] _3251;
    wire [2:0] _3242;
    wire _3243;
    wire _3244;
    reg [47:0] _3245;
    wire [2:0] _3236;
    wire _3237;
    wire _3238;
    reg [47:0] _3239;
    wire [2:0] _3230;
    wire _3231;
    wire _3232;
    reg [47:0] _3233;
    wire [2:0] _3224;
    wire _3225;
    wire _3226;
    reg [47:0] _3227;
    wire [2:0] _3203;
    wire [2:0] _3204;
    wire [2:0] _37;
    reg [2:0] _3201;
    wire _3219;
    wire _3220;
    reg [47:0] _3221;
    wire [2:0] _3214;
    wire [2:0] _3215;
    wire [2:0] _38;
    reg [2:0] _3212;
    reg [47:0] _3264;
    wire [47:0] _39;
    wire [7:0] _8413;
    wire [2:0] _8412;
    reg [7:0] _8419;
    wire [7:0] _8421;
    wire [7:0] _8410;
    wire [7:0] _8409;
    wire [7:0] _8408;
    wire [31:0] _41;
    wire _3265;
    wire _3266;
    wire [31:0] _3268;
    wire [31:0] _42;
    wire [7:0] _8407;
    wire [1:0] _8406;
    reg [7:0] _8411;
    wire _3453;
    wire _3454;
    wire _3451;
    wire _3455;
    reg [7:0] _3445;
    wire [7:0] _3436;
    wire [7:0] _3437;
    wire [7:0] _3317;
    wire [7:0] _3316;
    wire [7:0] _3318;
    wire [7:0] _3314;
    wire [7:0] _3313;
    wire [7:0] _3312;
    wire [7:0] _3311;
    reg [7:0] _3315;
    wire [7:0] _3319;
    wire [7:0] _3320;
    wire [7:0] _3309;
    wire [7:0] _3310;
    wire [7:0] _3321;
    wire [7:0] _3371;
    wire [7:0] _3372;
    wire [7:0] _3374;
    wire [7:0] _3376;
    wire [7:0] _43;
    reg [7:0] f_poe;
    wire [7:0] _3438;
    reg [7:0] _3441;
    wire [7:0] _3431;
    wire _2855;
    wire _2854;
    wire _2852;
    wire _2853;
    wire _2851;
    wire _2850;
    wire _2849;
    wire [2:0] _2848;
    reg _2856;
    wire _2846;
    wire _2845;
    wire _2843;
    wire _2844;
    wire _2842;
    wire _2841;
    wire _2840;
    wire [2:0] _2839;
    reg _2847;
    wire _2837;
    wire _2836;
    wire _2834;
    wire _2835;
    wire _2833;
    wire _2832;
    wire _2831;
    wire [2:0] _2830;
    reg _2838;
    wire _2828;
    wire _2827;
    wire _2825;
    wire _2826;
    wire _2824;
    wire _2823;
    wire _2822;
    wire [2:0] _2821;
    reg _2829;
    wire _2819;
    wire _2818;
    wire _2816;
    wire _2817;
    wire _2815;
    wire _2814;
    wire _2813;
    wire [2:0] _2812;
    reg _2820;
    wire _2810;
    wire _2809;
    wire _2807;
    wire _2808;
    wire _2806;
    wire _2805;
    wire _2804;
    wire [2:0] _2803;
    reg _2811;
    wire _2801;
    wire _2800;
    wire _2798;
    wire _2799;
    wire _2797;
    wire _2796;
    wire _2795;
    wire [2:0] _2794;
    reg _2802;
    wire _2792;
    wire _2791;
    wire _2787;
    wire _2788;
    wire _2786;
    wire _2785;
    wire [3:0] _3403;
    wire [7:0] _3405;
    wire [1:0] _3400;
    wire [5:0] _3399;
    wire [7:0] _3401;
    wire [6:0] _3395;
    wire [7:0] _3397;
    wire _3394;
    wire [7:0] _3398;
    wire _3393;
    wire [7:0] _3402;
    wire _3392;
    wire [7:0] _3406;
    wire [7:0] _3407;
    wire [3:0] _3366;
    wire [7:0] _3368;
    wire [5:0] _3362;
    wire [7:0] _3364;
    wire [6:0] _3358;
    wire [7:0] _3360;
    wire [7:0] _3355;
    wire [7:0] _3354;
    wire [7:0] _3353;
    reg [7:0] _3357;
    wire _3337;
    wire [7:0] _3361;
    wire _3336;
    wire [7:0] _3365;
    wire _3335;
    wire [7:0] _3369;
    wire _3322;
    wire f_a_tx_en;
    wire [7:0] _3370;
    wire [7:0] _3390;
    wire [7:0] _3385;
    wire [7:0] _3384;
    wire [7:0] _3386;
    wire [7:0] _3382;
    wire [7:0] _3381;
    wire [7:0] _3380;
    wire [7:0] _3379;
    reg [7:0] _3383;
    wire [7:0] _3387;
    wire [7:0] _3388;
    wire [7:0] _3306;
    wire [7:0] _3305;
    wire [7:0] _3307;
    wire [7:0] _3303;
    wire [7:0] _3302;
    wire [7:0] _3301;
    wire [7:0] _3300;
    reg [7:0] _3304;
    wire [7:0] f_a_mask;
    wire [7:0] _3377;
    wire [7:0] _3378;
    wire [7:0] _3389;
    wire [7:0] _3391;
    wire [7:0] _3408;
    wire _3297;
    wire f_drive;
    wire _3299;
    wire [7:0] _3409;
    wire [7:0] _3411;
    wire [7:0] _44;
    reg [7:0] f_pout;
    wire _2782;
    wire [23:0] _2777;
    wire [2:0] _2778;
    reg _2793;
    wire [7:0] _2857;
    wire [7:0] _45;
    wire [7:0] _3432;
    reg [7:0] _3435;
    wire [7:0] _3442;
    wire [7:0] _3446;
    wire _3448;
    wire _3449;
    wire _3428;
    wire _3429;
    wire [1:0] _3425;
    wire _3426;
    wire _3430;
    wire _3422;
    wire [5:0] _3420;
    wire _3421;
    wire _3423;
    wire _3419;
    wire _3424;
    wire [3:0] f_trip_now;
    wire [3:0] _3457;
    wire [3:0] _3459;
    wire [3:0] _46;
    reg [3:0] _3417;
    wire [3:0] _47;
    wire [7:0] _8400;
    wire [7:0] _8398;
    wire [7:0] _8397;
    wire [7:0] _8396;
    wire [31:0] _4107;
    wire _4105;
    wire [31:0] _4108;
    wire _4097;
    wire [31:0] _4100;
    wire _4089;
    wire [31:0] _4092;
    wire _4081;
    wire [31:0] _4084;
    wire _4073;
    wire [31:0] _4076;
    wire _4065;
    wire [31:0] _4068;
    wire _4057;
    wire [31:0] _4060;
    wire _4049;
    wire [31:0] _4052;
    wire _4041;
    wire [31:0] _4044;
    wire _4033;
    wire [31:0] _4036;
    wire _4025;
    wire [31:0] _4028;
    wire _4017;
    wire [31:0] _4020;
    wire _4009;
    wire [31:0] _4012;
    wire _4001;
    wire [31:0] _4004;
    wire _3993;
    wire [31:0] _3996;
    wire _3985;
    wire [31:0] _3988;
    wire _3977;
    wire [31:0] _3980;
    wire _3969;
    wire [31:0] _3972;
    wire _3961;
    wire [31:0] _3964;
    wire _3953;
    wire [31:0] _3956;
    wire [7:0] _3945;
    wire [2:0] _3928;
    wire [28:0] _3467;
    wire [28:0] _3469;
    wire [28:0] _3470;
    wire [2:0] _3463;
    wire _3465;
    wire [28:0] _3471;
    wire [28:0] _48;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3925;
    wire [2:0] _3489;
    wire _3485;
    wire _3486;
    wire _3483;
    wire _3487;
    wire [2:0] _3490;
    wire _3480;
    wire _3481;
    wire _3478;
    wire _3477;
    wire _3479;
    wire _3482;
    wire [2:0] _3492;
    wire _3473;
    wire [2:0] _3493;
    wire [2:0] _49;
    reg [2:0] _3476;
    wire _3916;
    wire [2:0] _3918;
    wire [2:0] _3510;
    wire _3506;
    wire _3507;
    wire _3504;
    wire _3508;
    wire [2:0] _3511;
    wire _3501;
    wire _3502;
    wire _3499;
    wire _3498;
    wire _3500;
    wire _3503;
    wire [2:0] _3513;
    wire _3494;
    wire [2:0] _3514;
    wire [2:0] _50;
    reg [2:0] _3497;
    wire _3913;
    wire [2:0] _3915;
    wire [2:0] _3919;
    wire [2:0] _3531;
    wire _3527;
    wire _3528;
    wire _3525;
    wire _3529;
    wire [2:0] _3532;
    wire _3522;
    wire _3523;
    wire _3520;
    wire _3519;
    wire _3521;
    wire _3524;
    wire [2:0] _3534;
    wire _3515;
    wire [2:0] _3535;
    wire [2:0] _51;
    reg [2:0] _3518;
    wire _3909;
    wire [2:0] _3911;
    wire [2:0] _3552;
    wire _3548;
    wire _3549;
    wire _3546;
    wire _3550;
    wire [2:0] _3553;
    wire _3543;
    wire _3544;
    wire _3541;
    wire _3540;
    wire _3542;
    wire _3545;
    wire [2:0] _3555;
    wire _3536;
    wire [2:0] _3556;
    wire [2:0] _52;
    reg [2:0] _3539;
    wire _3906;
    wire [2:0] _3908;
    wire [2:0] _3912;
    wire [2:0] _3920;
    wire [2:0] _3573;
    wire _3569;
    wire _3570;
    wire _3567;
    wire _3571;
    wire [2:0] _3574;
    wire _3564;
    wire _3565;
    wire _3562;
    wire _3561;
    wire _3563;
    wire _3566;
    wire [2:0] _3576;
    wire _3557;
    wire [2:0] _3577;
    wire [2:0] _53;
    reg [2:0] _3560;
    wire _3901;
    wire [2:0] _3903;
    wire [2:0] _3594;
    wire _3590;
    wire _3591;
    wire _3588;
    wire _3592;
    wire [2:0] _3595;
    wire _3585;
    wire _3586;
    wire _3583;
    wire _3582;
    wire _3584;
    wire _3587;
    wire [2:0] _3597;
    wire _3578;
    wire [2:0] _3598;
    wire [2:0] _54;
    reg [2:0] _3581;
    wire _3898;
    wire [2:0] _3900;
    wire [2:0] _3904;
    wire [2:0] _3615;
    wire _3611;
    wire _3612;
    wire _3609;
    wire _3613;
    wire [2:0] _3616;
    wire _3606;
    wire _3607;
    wire _3604;
    wire _3603;
    wire _3605;
    wire _3608;
    wire [2:0] _3618;
    wire _3599;
    wire [2:0] _3619;
    wire [2:0] _55;
    reg [2:0] _3602;
    wire _3894;
    wire [2:0] _3896;
    wire [2:0] _3636;
    wire _3632;
    wire _3633;
    wire _3630;
    wire _3634;
    wire [2:0] _3637;
    wire _3627;
    wire _3628;
    wire _3625;
    wire _3624;
    wire _3626;
    wire _3629;
    wire [2:0] _3639;
    wire _3620;
    wire [2:0] _3640;
    wire [2:0] _56;
    reg [2:0] _3623;
    wire _3891;
    wire [2:0] _3893;
    wire [2:0] _3897;
    wire [2:0] _3905;
    wire [2:0] _3921;
    wire _3886;
    wire _3885;
    wire _3887;
    wire _3883;
    wire _3882;
    wire _3884;
    wire _3888;
    wire _3879;
    wire _3878;
    wire _3880;
    wire _3876;
    wire _3875;
    wire _3877;
    wire _3881;
    wire _3889;
    wire [2:0] _3922;
    wire [2:0] _3659;
    wire _3655;
    wire _3656;
    wire _3653;
    wire _3657;
    wire [2:0] _3660;
    wire _3650;
    wire _3651;
    wire _3649;
    wire _3652;
    wire [2:0] _3662;
    wire _3643;
    wire [2:0] _3648;
    wire _3641;
    wire [2:0] _3663;
    wire [2:0] _57;
    reg [2:0] _3646;
    wire _3864;
    wire _3863;
    wire _3865;
    wire [2:0] _3867;
    wire [2:0] _3681;
    wire _3677;
    wire _3678;
    wire _3675;
    wire _3679;
    wire [2:0] _3682;
    wire _3672;
    wire _3673;
    wire _3671;
    wire _3674;
    wire [2:0] _3684;
    wire _3665;
    wire [2:0] _3670;
    wire _3664;
    wire [2:0] _3685;
    wire [2:0] _58;
    reg [2:0] _3668;
    wire _3859;
    wire _3858;
    wire _3860;
    wire [2:0] _3862;
    wire _3868;
    wire [2:0] _3869;
    wire [2:0] _3703;
    wire _3699;
    wire _3700;
    wire _3697;
    wire _3701;
    wire [2:0] _3704;
    wire _3694;
    wire _3695;
    wire _3693;
    wire _3696;
    wire [2:0] _3706;
    wire _3687;
    wire [2:0] _3692;
    wire _3686;
    wire [2:0] _3707;
    wire [2:0] _59;
    reg [2:0] _3690;
    wire _3852;
    wire _3851;
    wire _3853;
    wire [2:0] _3855;
    wire [2:0] _3725;
    wire _3721;
    wire _3722;
    wire _3719;
    wire _3723;
    wire [2:0] _3726;
    wire _3716;
    wire _3717;
    wire _3715;
    wire _3718;
    wire [2:0] _3728;
    wire _3709;
    wire [2:0] _3714;
    wire _3708;
    wire [2:0] _3729;
    wire [2:0] _60;
    reg [2:0] _3712;
    wire _3847;
    wire _3846;
    wire _3848;
    wire [2:0] _3850;
    wire _3856;
    wire [2:0] _3857;
    wire _3870;
    wire [2:0] _3871;
    wire [2:0] _3747;
    wire _3743;
    wire _3744;
    wire _3741;
    wire _3745;
    wire [2:0] _3748;
    wire _3738;
    wire _3739;
    wire _3737;
    wire _3740;
    wire [2:0] _3750;
    wire _3731;
    wire [2:0] _3736;
    wire _3730;
    wire [2:0] _3751;
    wire [2:0] _61;
    reg [2:0] _3734;
    wire _3838;
    wire _3837;
    wire _3839;
    wire [2:0] _3841;
    wire [2:0] _3769;
    wire _3765;
    wire _3766;
    wire _3763;
    wire _3767;
    wire [2:0] _3770;
    wire _3760;
    wire _3761;
    wire _3759;
    wire _3762;
    wire [2:0] _3772;
    wire _3753;
    wire [2:0] _3758;
    wire _3752;
    wire [2:0] _3773;
    wire [2:0] _62;
    reg [2:0] _3756;
    wire _3833;
    wire _3832;
    wire _3834;
    wire [2:0] _3836;
    wire _3842;
    wire [2:0] _3843;
    wire [2:0] _3791;
    wire _3787;
    wire _3788;
    wire _3785;
    wire _3789;
    wire [2:0] _3792;
    wire _3782;
    wire _3783;
    wire _3781;
    wire _3784;
    wire [2:0] _3794;
    wire _3775;
    wire [2:0] _3780;
    wire _3774;
    wire [2:0] _3795;
    wire [2:0] _63;
    reg [2:0] _3778;
    wire _3826;
    wire _3825;
    wire _3827;
    wire [2:0] _3829;
    wire [2:0] _3813;
    wire _3809;
    wire _3810;
    wire _3807;
    wire _3811;
    wire [2:0] _3814;
    wire _3804;
    wire _3805;
    wire _3803;
    wire _3806;
    wire [2:0] _3816;
    wire _3797;
    wire [2:0] _3802;
    wire _3796;
    wire [2:0] _3817;
    wire [2:0] _64;
    reg [2:0] _3800;
    wire _3821;
    wire _3820;
    wire _3822;
    wire [2:0] _3824;
    wire _3830;
    wire [2:0] _3831;
    wire _3844;
    wire [2:0] _3845;
    wire _3872;
    wire [2:0] _3873;
    wire [2:0] _3874;
    wire [2:0] _3923;
    wire [2:0] _3818;
    wire _3924;
    wire [28:0] _3927;
    wire [31:0] _3929;
    wire [47:0] _3930;
    reg [47:0] _3933;
    wire [47:0] _65;
    wire [5:0] _3944;
    wire [1:0] _3942;
    reg [1:0] _2868;
    wire [1:0] _3943;
    wire [1:0] _2901;
    wire [1:0] _2903;
    reg [1:0] _2906;
    wire [19:0] _3946;
    wire [31:0] _3948;
    wire [31:0] _3949;
    wire [30:0] _3950;
    wire [31:0] _3952;
    wire [31:0] _3957;
    wire [30:0] _3958;
    wire [31:0] _3960;
    wire [31:0] _3965;
    wire [30:0] _3966;
    wire [31:0] _3968;
    wire [31:0] _3973;
    wire [30:0] _3974;
    wire [31:0] _3976;
    wire [31:0] _3981;
    wire [30:0] _3982;
    wire [31:0] _3984;
    wire [31:0] _3989;
    wire [30:0] _3990;
    wire [31:0] _3992;
    wire [31:0] _3997;
    wire [30:0] _3998;
    wire [31:0] _4000;
    wire [31:0] _4005;
    wire [30:0] _4006;
    wire [31:0] _4008;
    wire [31:0] _4013;
    wire [30:0] _4014;
    wire [31:0] _4016;
    wire [31:0] _4021;
    wire [30:0] _4022;
    wire [31:0] _4024;
    wire [31:0] _4029;
    wire [30:0] _4030;
    wire [31:0] _4032;
    wire [31:0] _4037;
    wire [30:0] _4038;
    wire [31:0] _4040;
    wire [31:0] _4045;
    wire [30:0] _4046;
    wire [31:0] _4048;
    wire [31:0] _4053;
    wire [30:0] _4054;
    wire [31:0] _4056;
    wire [31:0] _4061;
    wire [30:0] _4062;
    wire [31:0] _4064;
    wire [31:0] _4069;
    wire [30:0] _4070;
    wire [31:0] _4072;
    wire [31:0] _4077;
    wire [30:0] _4078;
    wire [31:0] _4080;
    wire [31:0] _4085;
    wire [30:0] _4086;
    wire [31:0] _4088;
    wire [31:0] _4093;
    wire [30:0] _4094;
    wire [31:0] _4096;
    wire [31:0] _4101;
    wire [30:0] _4102;
    wire [31:0] _4104;
    wire [31:0] _4109;
    reg _2919;
    reg _2872;
    wire _3938;
    wire [31:0] _4110;
    reg _3936;
    wire _3937;
    wire [31:0] _4112;
    wire [31:0] _66;
    reg [31:0] _3941;
    wire [31:0] _67;
    wire [7:0] _8395;
    wire [2:0] _8394;
    reg [7:0] _8402;
    wire [7:0] _8392;
    wire [7:0] _8390;
    wire [7:0] _8388;
    wire [7:0] _8386;
    wire [7:0] _8384;
    wire [7:0] _8382;
    wire [7:0] _8380;
    wire [7:0] _8378;
    wire [2:0] _8376;
    reg [7:0] _8393;
    wire _8375;
    wire [7:0] _8403;
    wire [7:0] _8371;
    wire [7:0] _8369;
    wire [7:0] _8367;
    wire [15:0] _68;
    wire [7:0] _8366;
    wire [7:0] _69;
    wire [3:0] _8364;
    wire [7:0] _8365;
    wire [7:0] _8362;
    wire [3:0] _8360;
    wire [7:0] _8361;
    wire [23:0] _4116;
    wire [23:0] _70;
    wire [7:0] _8358;
    wire [7:0] _8357;
    wire [7:0] _8356;
    wire [7:0] _8355;
    wire [7:0] _8354;
    wire [7:0] _4152;
    wire _4148;
    wire _4149;
    wire _4140;
    wire _4137;
    wire _4138;
    wire _4134;
    wire _4131;
    wire _4132;
    wire _4133;
    wire _4135;
    wire _4139;
    wire _4141;
    wire _4127;
    wire _4142;
    wire _4143;
    wire _4150;
    wire [7:0] _4153;
    wire [7:0] _4155;
    wire [7:0] _71;
    reg [7:0] _4146;
    wire [7:0] _4194;
    wire _4190;
    wire _4191;
    wire _4182;
    wire _4179;
    wire _4180;
    wire _4176;
    wire _4173;
    wire _4174;
    wire _4175;
    wire _4177;
    wire _4181;
    wire _4183;
    wire _4126;
    wire _4168;
    wire _4169;
    wire _4184;
    wire _4185;
    wire _4192;
    wire [7:0] _4195;
    wire [7:0] _4197;
    wire [7:0] _72;
    reg [7:0] _4188;
    wire [7:0] _4240;
    wire _4236;
    wire _4237;
    wire _4230;
    wire _4231;
    wire _4238;
    wire [7:0] _4241;
    wire [7:0] _4243;
    wire [7:0] _73;
    reg [7:0] _4234;
    wire [7:0] _4253;
    wire _4249;
    wire _4250;
    wire _4251;
    wire [7:0] _4254;
    wire [7:0] _4256;
    wire [7:0] _74;
    reg [7:0] _4247;
    wire [7:0] _4285;
    wire _4281;
    wire _4282;
    wire _4283;
    wire [7:0] _4286;
    wire _4270;
    wire _4269;
    wire _4271;
    wire _4272;
    wire _75;
    reg _4119;
    wire [7:0] _4288;
    wire [7:0] _76;
    reg [7:0] _4279;
    wire [39:0] _4289;
    wire [39:0] _77;
    wire [7:0] _8353;
    wire [3:0] _8352;
    reg [7:0] _8373;
    wire [7:0] _8349;
    wire [6:0] _78;
    wire [7:0] _8347;
    wire [7:0] _8346;
    wire [4:0] _8343;
    wire _8341;
    wire [7:0] _8344;
    wire [7:0] _8340;
    wire [7:0] _8339;
    wire [7:0] _8338;
    wire [7:0] _8337;
    wire _4333;
    wire _4322;
    wire _4327;
    wire _4311;
    wire _4316;
    wire _4328;
    wire _4304;
    wire _4305;
    wire _4329;
    wire _4334;
    wire _4336;
    wire _79;
    reg _4332;
    wire _80;
    wire _4337;
    wire _4353;
    wire _4358;
    wire _4360;
    wire _81;
    reg _4356;
    wire _82;
    wire _83;
    wire _84;
    wire [7:0] _8336;
    wire [3:0] _4369;
    wire _4371;
    wire [7:0] _4372;
    wire [7:0] _4373;
    wire [7:0] _85;
    reg [7:0] _2770;
    wire [3:0] _4374;
    wire _4376;
    wire [7:0] _4377;
    wire [7:0] _4378;
    wire [7:0] _86;
    reg [7:0] _2773;
    wire [3:0] _4379;
    wire _4381;
    wire [7:0] _4382;
    wire [7:0] _4383;
    wire [7:0] _87;
    reg [7:0] _2776;
    wire [3:0] _8334;
    reg [7:0] _8350;
    wire [7:0] _8332;
    wire [2:0] _4435;
    wire [2:0] _4405;
    wire [2:0] _4406;
    wire [2:0] _4436;
    wire [2:0] _4438;
    wire [2:0] _4440;
    wire [2:0] _88;
    reg [2:0] _4402;
    wire [7:0] _4499;
    wire [2:0] _4492;
    wire [2:0] _4462;
    wire [2:0] _4463;
    wire [2:0] _4493;
    wire [2:0] _4495;
    wire [2:0] _4497;
    wire [2:0] _89;
    reg [2:0] _4459;
    wire [7:0] _4498;
    wire [15:0] _4500;
    wire [15:0] _90;
    wire [7:0] _8331;
    wire [7:0] _8330;
    wire [7:0] _8329;
    wire [23:0] _4505;
    wire [23:0] _4517;
    wire [3:0] _4513;
    wire _4515;
    wire _4511;
    wire _4509;
    wire _4512;
    wire _4516;
    wire [23:0] _4518;
    wire [23:0] _4519;
    wire [23:0] _4520;
    wire [23:0] _91;
    reg [23:0] _4506;
    wire [7:0] _8328;
    wire [31:0] _4521;
    wire [31:0] _4522;
    wire [31:0] _92;
    reg [31:0] ts_reg;
    wire [31:0] _93;
    wire [7:0] _8327;
    wire [5:0] _94;
    wire [7:0] _8326;
    wire [2:0] _4595;
    wire [2:0] _4597;
    wire [2:0] _95;
    reg [2:0] _4594;
    wire [2:0] _96;
    wire _4590;
    wire [2:0] _4580;
    wire [2:0] _4577;
    wire [2:0] _4581;
    wire [2:0] _4573;
    wire [2:0] _4574;
    wire [2:0] _4582;
    wire _4565;
    wire _4558;
    wire _4559;
    wire _4560;
    wire _4561;
    wire _4566;
    wire _4567;
    wire _4553;
    wire _4554;
    wire _4555;
    wire _4550;
    wire _4551;
    wire _4605;
    wire _4607;
    wire [1:0] _4609;
    wire _4602;
    wire _4604;
    wire [1:0] _4611;
    wire [1:0] _4612;
    wire [1:0] _97;
    reg [1:0] _4547;
    wire _4548;
    wire _4549;
    wire _4552;
    wire _4556;
    wire _98;
    reg _1709;
    wire _4541;
    wire _4540;
    wire _4542;
    wire _4538;
    wire _4535;
    wire _4530;
    wire _4531;
    wire _4532;
    wire _4533;
    wire _4536;
    wire [1:0] _1774;
    wire _1776;
    wire _4615;
    wire _1689;
    wire _1690;
    wire _4616;
    wire _99;
    reg _1751;
    wire _4537;
    wire _4539;
    wire _4543;
    wire _4527;
    wire _4526;
    wire _4528;
    wire _4544;
    wire _4557;
    wire _4568;
    wire [2:0] _4583;
    wire _4585;
    wire _4586;
    wire _4591;
    wire _4623;
    wire _4619;
    wire _4618;
    wire _4620;
    wire _4621;
    wire _100;
    reg _3414;
    wire _4625;
    wire _101;
    reg _4589;
    wire _102;
    wire _103;
    wire [7:0] _104;
    reg [7:0] _1649;
    wire [7:0] _1646;
    wire _4274;
    wire _4275;
    wire _4626;
    wire _4627;
    wire _105;
    reg _1644;
    wire _1640;
    wire _1641;
    wire _4273;
    wire _4276;
    wire _4629;
    wire _4631;
    wire _106;
    reg _2912;
    wire _107;
    wire _4244;
    wire _4636;
    wire _4638;
    wire _108;
    reg _4634;
    wire _109;
    wire _4639;
    wire f_pkt_drop1;
    wire _110;
    wire _4641;
    wire f_pkt_drop0;
    wire _111;
    wire _4648;
    wire _4646;
    wire _4228;
    wire _4221;
    wire _4229;
    wire _4166;
    wire _4162;
    wire _4167;
    wire _4643;
    wire _112;
    wire _4644;
    wire _4645;
    wire _4647;
    wire _4649;
    wire _4651;
    wire _4653;
    wire _113;
    reg _2909;
    wire _114;
    wire [7:0] _8324;
    wire _4655;
    wire [7:0] _4656;
    wire [7:0] _4657;
    wire [7:0] _115;
    reg [7:0] _2767;
    wire [7:0] _8323;
    wire [7:0] _8321;
    wire _116;
    wire _117;
    wire _118;
    wire _8318;
    wire _119;
    wire _8317;
    wire _2873;
    wire _2874;
    wire _120;
    wire _4667;
    wire _4666;
    wire _4668;
    wire _4669;
    wire _4671;
    wire _4660;
    wire _4659;
    wire _4661;
    wire _4662;
    wire _121;
    reg _4665;
    wire _4673;
    wire _4675;
    wire _122;
    reg _2947;
    wire [3:0] _4692;
    wire [3:0] _4690;
    wire [3:0] _4693;
    wire _3208;
    wire [2:0] _4681;
    wire _4683;
    wire _4679;
    wire _4680;
    wire _4684;
    wire _4687;
    wire _123;
    reg _3207;
    wire _3209;
    wire _3196;
    wire _3197;
    wire _3198;
    wire _4688;
    wire [3:0] _4694;
    reg [3:0] _4697;
    wire [3:0] _124;
    wire _2941;
    wire _2942;
    wire [4:0] _4701;
    wire [3:0] _4698;
    wire _4700;
    wire [4:0] _4702;
    wire [4:0] _4703;
    wire [4:0] _125;
    reg [4:0] _2934;
    wire [5:0] _2935;
    wire _2936;
    wire _2937;
    wire _2931;
    wire _2938;
    wire [5:0] _2921;
    wire [4:0] _4708;
    wire _4707;
    wire [5:0] _4709;
    wire [3:0] _4704;
    wire _4706;
    wire [5:0] _4710;
    wire [5:0] _4711;
    wire [5:0] _126;
    reg [5:0] _2922;
    wire [4:0] _2923;
    wire _2925;
    wire [4:0] _2927;
    wire [5:0] _2928;
    wire _2929;
    wire _2930;
    wire _2939;
    wire _2943;
    wire _2944;
    wire _2948;
    wire _127;
    wire _4716;
    wire _4718;
    wire _4714;
    wire _4720;
    wire _4721;
    wire _4722;
    wire _4712;
    wire _4723;
    wire _4725;
    wire _128;
    reg _2878;
    wire _129;
    wire [1:0] _8247;
    wire [1:0] _8243;
    wire _8234;
    wire [1:0] _8236;
    wire _8233;
    wire [1:0] _8238;
    wire _8232;
    wire [1:0] _8240;
    wire [1:0] _8241;
    wire [7:0] _1631;
    wire _1633;
    wire _1624;
    wire [15:0] _1619;
    wire _1620;
    wire _1621;
    wire _1618;
    wire _1622;
    wire _1625;
    wire [3:0] _1615;
    wire _1617;
    wire _1626;
    wire _1613;
    wire _1609;
    wire _1610;
    wire _1607;
    wire _1611;
    wire _1614;
    wire _1605;
    wire [15:0] _1600;
    wire _1601;
    wire _1598;
    wire _1602;
    wire _1596;
    wire _1603;
    wire _1606;
    wire [1:0] _1595;
    reg _1627;
    wire _1594;
    wire _1628;
    wire [15:0] _1579;
    wire _1581;
    wire [16:0] _1574;
    wire [15:0] _1569;
    wire [15:0] _1567;
    wire [15:0] _1566;
    wire _1564;
    wire _1565;
    wire [15:0] _1568;
    wire [15:0] _1570;
    wire [16:0] _1571;
    wire [16:0] _1572;
    reg [16:0] _1575;
    wire _1576;
    wire _1577;
    wire [15:0] _1559;
    wire _1561;
    wire [13:0] _1551;
    wire [16:0] _1552;
    wire [15:0] _1548;
    wire [15:0] _1546;
    wire [15:0] _1545;
    wire _1543;
    wire _1544;
    wire [15:0] _1547;
    wire [15:0] _1549;
    wire [16:0] _1550;
    wire [16:0] _1553;
    reg [16:0] _1556;
    wire [16:0] _1541;
    wire _1557;
    wire _1558;
    wire _1562;
    wire _1578;
    wire [1:0] _1483;
    reg [15:0] _1538;
    wire _1540;
    wire _1582;
    wire [7:0] _1532;
    wire _1534;
    wire _1535;
    wire _1531;
    wire _1536;
    wire [7:0] _1525;
    wire [7:0] _1523;
    wire [7:0] _1524;
    wire [7:0] _1526;
    wire _1528;
    wire _1529;
    wire _1537;
    wire _1583;
    wire _1593;
    wire _1629;
    wire _1630;
    wire _1634;
    wire f_fire3;
    wire [7:0] _1052;
    wire _1054;
    wire _1040;
    wire _1036;
    wire _1037;
    wire _1034;
    wire _1038;
    wire _1041;
    wire [3:0] _1031;
    wire _1033;
    wire _1042;
    wire _1026;
    wire _1022;
    wire _1023;
    wire _1020;
    wire _1024;
    wire _1027;
    wire _1018;
    wire [15:0] _1013;
    wire _1014;
    wire _1008;
    wire _1015;
    wire _1006;
    wire _1016;
    wire _1019;
    wire [1:0] _1005;
    reg _1043;
    wire _1004;
    wire _1044;
    wire [15:0] _880;
    wire _882;
    wire [15:0] _870;
    wire [15:0] _868;
    wire [15:0] _867;
    wire _865;
    wire _866;
    wire [15:0] _869;
    wire [15:0] _871;
    wire [16:0] _872;
    wire [16:0] _873;
    reg [16:0] _876;
    wire _877;
    wire _878;
    wire [15:0] _860;
    wire _862;
    wire [16:0] _853;
    wire [15:0] _488;
    wire [15:0] _483;
    wire [15:0] _482;
    wire _480;
    wire _481;
    wire [15:0] _484;
    wire [15:0] _489;
    wire [16:0] _490;
    wire [16:0] _854;
    reg [16:0] _857;
    wire [16:0] _470;
    wire _858;
    wire _859;
    wire _863;
    wire _879;
    wire [1:0] _456;
    reg [15:0] _466;
    wire _468;
    wire _883;
    wire [7:0] _450;
    wire _452;
    wire _453;
    wire _436;
    wire _454;
    wire [7:0] _429;
    wire [7:0] _427;
    wire [7:0] _428;
    wire [7:0] _430;
    wire _432;
    wire _7977;
    wire [127:0] _7978;
    wire [2:0] _7969;
    wire [2:0] _7971;
    wire [2:0] _7965;
    wire _7960;
    wire [2:0] _7962;
    wire [7:0] _2896;
    wire _2898;
    wire _2899;
    wire _2894;
    wire _2895;
    wire f_unexp_now;
    wire _4729;
    wire _4730;
    wire _4732;
    wire _4733;
    wire _4728;
    wire _4726;
    wire _4734;
    wire _130;
    reg _2891;
    wire _2892;
    wire [15:0] _7954;
    wire _7950;
    wire [14:0] _7949;
    wire [15:0] _7951;
    wire [15:0] _7946;
    wire [15:0] _7947;
    wire _7943;
    wire _7944;
    wire _7945;
    wire [15:0] _7948;
    wire _7940;
    wire _7941;
    wire [15:0] _7952;
    wire _7938;
    wire _545;
    wire _549;
    wire _543;
    wire _550;
    wire _538;
    wire [5:0] _4783;
    wire [5:0] _131;
    reg [5:0] f_pf_loc;
    wire [5:0] _4775;
    wire [5:0] _4774;
    wire [5:0] _4776;
    wire _4772;
    wire _4771;
    wire _4773;
    wire [5:0] _4777;
    wire [5:0] _4768;
    wire [5:0] _4767;
    wire [5:0] _4769;
    wire _4765;
    wire _4764;
    wire _4766;
    wire [5:0] _4770;
    wire _1587;
    wire _1586;
    wire _1588;
    wire _1589;
    wire _1590;
    wire [3:0] _1584;
    reg _1591;
    wire _1592;
    wire _4762;
    wire _4760;
    wire _4758;
    wire _888;
    wire _887;
    wire _889;
    wire _893;
    wire _894;
    wire [3:0] _885;
    reg _996;
    wire _997;
    wire _4757;
    wire _4759;
    wire _4761;
    wire _4763;
    wire [5:0] _4778;
    wire _4779;
    wire _4780;
    wire _4756;
    wire _4781;
    wire _4751;
    wire _4752;
    wire _4753;
    wire _4746;
    wire _4747;
    wire _4748;
    wire _4741;
    wire _4742;
    wire _4743;
    wire [5:0] _4750;
    wire [5:0] _4745;
    wire [5:0] _4740;
    wire [7:0] _1416;
    wire _1418;
    wire _1409;
    wire _1405;
    wire _1406;
    wire _1403;
    wire _1407;
    wire _1410;
    wire [3:0] _1400;
    wire _1402;
    wire _1411;
    wire _1398;
    wire _1394;
    wire _1395;
    wire _1392;
    wire _1396;
    wire _1399;
    wire _1390;
    wire [15:0] _1385;
    wire _1386;
    wire _1380;
    wire _1387;
    wire _1378;
    wire _1388;
    wire _1391;
    wire [1:0] _1377;
    reg _1412;
    wire _1376;
    wire _1413;
    wire _1369;
    wire _1368;
    wire _1370;
    wire _1371;
    wire _1372;
    wire [3:0] _1366;
    reg _1373;
    wire _1374;
    wire [15:0] _1361;
    wire _1363;
    wire [15:0] _1351;
    wire [15:0] _1349;
    wire [15:0] _1348;
    wire _1346;
    wire _1347;
    wire [15:0] _1350;
    wire [15:0] _1352;
    wire [16:0] _1353;
    wire [16:0] _1354;
    reg [16:0] _1357;
    wire _1358;
    wire _1359;
    wire [15:0] _1341;
    wire _1343;
    wire [16:0] _1334;
    wire [15:0] _1284;
    wire [15:0] _1279;
    wire [15:0] _1278;
    wire _1276;
    wire _1277;
    wire [15:0] _1280;
    wire [15:0] _1285;
    wire [16:0] _1286;
    wire [16:0] _1335;
    reg [16:0] _1338;
    wire [16:0] _1274;
    wire _1339;
    wire _1340;
    wire _1344;
    wire _1360;
    wire [1:0] _1270;
    reg [15:0] _1271;
    wire _1273;
    wire _1364;
    wire [7:0] _1264;
    wire _1266;
    wire _1267;
    wire _1263;
    wire _1268;
    wire [7:0] _1257;
    wire [7:0] _1255;
    wire [7:0] _1256;
    wire [7:0] _1258;
    wire _1260;
    wire _1261;
    wire _1269;
    wire _1365;
    wire _1375;
    wire _1414;
    wire _1415;
    wire _1419;
    wire f_fire2;
    wire [1:0] _1423;
    wire _1086;
    wire f_valid3;
    wire [7:0] _1076;
    wire f_valid2;
    wire [7:0] _1070;
    wire [7:0] _1064;
    wire [7:0] _1058;
    wire [7:0] _1059;
    wire [7:0] _1065;
    wire [7:0] _1071;
    wire [7:0] f_relevant;
    wire [7:0] _1078;
    wire _1080;
    wire _1081;
    wire f_amb_now;
    wire _1083;
    wire _1087;
    wire [7:0] _1050;
    wire [7:0] _4788;
    wire [7:0] _4789;
    wire _4785;
    wire [7:0] _4787;
    wire _4784;
    wire [7:0] _4790;
    wire [7:0] _4792;
    wire [7:0] _132;
    reg [7:0] _1049;
    wire [7:0] f_multi_eff;
    wire [7:0] _1250;
    wire _1252;
    wire _1243;
    wire _1239;
    wire _1240;
    wire _1237;
    wire _1241;
    wire _1244;
    wire [15:0] _1028;
    wire _4797;
    wire _4796;
    wire _4798;
    wire _4795;
    wire _4799;
    wire _4794;
    wire _4800;
    wire [14:0] _4793;
    wire [15:0] _4801;
    wire [15:0] _133;
    reg [15:0] _1030;
    wire [3:0] _1234;
    wire _1236;
    wire _1245;
    wire _1232;
    wire _1228;
    wire _1229;
    wire _1226;
    wire _1230;
    wire _1233;
    wire _1224;
    wire [15:0] _1219;
    wire _1220;
    wire _1214;
    wire _1221;
    wire _1212;
    wire _1222;
    wire _1225;
    wire [1:0] _1211;
    reg _1246;
    wire [1:0] _4802;
    wire [1:0] _4803;
    wire [1:0] _134;
    reg [1:0] _1001;
    wire _1003;
    wire _1210;
    wire _1247;
    wire _4807;
    wire _4805;
    wire _4808;
    wire _4810;
    wire _4812;
    wire _135;
    reg _995;
    wire [7:0] _5316;
    wire _5317;
    wire [7:0] _5282;
    wire [7:0] _5283;
    wire [15:0] _5284;
    wire [15:0] _5278;
    wire [14:0] _5276;
    wire [15:0] _5277;
    wire [15:0] _5279;
    wire [14:0] _5273;
    wire [15:0] _5274;
    wire [14:0] _5266;
    wire [15:0] _5267;
    wire [15:0] _5269;
    wire [14:0] _5263;
    wire [15:0] _5264;
    wire [14:0] _5256;
    wire [15:0] _5257;
    wire [15:0] _5259;
    wire [14:0] _5253;
    wire [15:0] _5254;
    wire [14:0] _5246;
    wire [15:0] _5247;
    wire [15:0] _5249;
    wire [14:0] _5243;
    wire [15:0] _5244;
    wire [14:0] _5236;
    wire [15:0] _5237;
    wire [15:0] _5239;
    wire [14:0] _5233;
    wire [15:0] _5234;
    wire [14:0] _5226;
    wire [15:0] _5227;
    wire [15:0] _5229;
    wire [14:0] _5223;
    wire [15:0] _5224;
    wire [14:0] _5216;
    wire [15:0] _5217;
    wire [15:0] _5219;
    wire [14:0] _5213;
    wire [15:0] _5214;
    wire [14:0] _5206;
    wire [15:0] _5207;
    wire [15:0] _5209;
    wire [14:0] _5203;
    wire [15:0] _5204;
    wire [15:0] _5199;
    wire [15:0] _5200;
    wire _5201;
    wire [15:0] _5210;
    wire _5211;
    wire [15:0] _5220;
    wire _5221;
    wire [15:0] _5230;
    wire _5231;
    wire [15:0] _5240;
    wire _5241;
    wire [15:0] _5250;
    wire _5251;
    wire [15:0] _5260;
    wire _5261;
    wire [15:0] _5270;
    wire _5271;
    wire [15:0] _5280;
    wire [7:0] _5194;
    wire [6:0] _5191;
    wire [7:0] _5193;
    wire [7:0] _5195;
    wire [6:0] _5188;
    wire [7:0] _5190;
    wire [6:0] _5181;
    wire [7:0] _5183;
    wire [7:0] _5185;
    wire [6:0] _5178;
    wire [7:0] _5180;
    wire [6:0] _5171;
    wire [7:0] _5173;
    wire [7:0] _5175;
    wire [6:0] _5168;
    wire [7:0] _5170;
    wire [6:0] _5161;
    wire [7:0] _5163;
    wire [7:0] _5165;
    wire [6:0] _5158;
    wire [7:0] _5160;
    wire [6:0] _5151;
    wire [7:0] _5153;
    wire [7:0] _5155;
    wire [6:0] _5148;
    wire [7:0] _5150;
    wire [6:0] _5141;
    wire [7:0] _5143;
    wire [7:0] _5145;
    wire [6:0] _5138;
    wire [7:0] _5140;
    wire [6:0] _5131;
    wire [7:0] _5133;
    wire [7:0] _5135;
    wire [6:0] _5128;
    wire [7:0] _5130;
    wire [6:0] _5121;
    wire [7:0] _5123;
    wire [7:0] _5125;
    wire [6:0] _5118;
    wire [7:0] _5120;
    reg [7:0] _5114;
    wire _4834;
    wire [7:0] _5115;
    wire [7:0] _4833;
    wire [7:0] _5116;
    wire _5117;
    wire [7:0] _5126;
    wire _5127;
    wire [7:0] _5136;
    wire _5137;
    wire [7:0] _5146;
    wire _5147;
    wire [7:0] _5156;
    wire _5157;
    wire [7:0] _5166;
    wire _5167;
    wire [7:0] _5176;
    wire _5177;
    wire [7:0] _5186;
    wire _5187;
    wire [7:0] _5196;
    wire [15:0] _5197;
    wire _4827;
    wire [15:0] _4830;
    wire _5288;
    wire [15:0] _5290;
    wire [15:0] _5286;
    wire [15:0] _5291;
    wire [15:0] _136;
    reg [15:0] _4115;
    wire _5307;
    wire _5303;
    wire _5301;
    wire _5302;
    wire _5304;
    wire _5299;
    wire _5305;
    wire _5309;
    wire _5311;
    wire _137;
    reg _4825;
    wire [15:0] _4831;
    reg [15:0] _5285;
    wire _5315;
    wire _5313;
    wire _5318;
    wire _4818;
    reg _4821;
    wire _4817;
    wire _4822;
    wire _5319;
    wire [1:0] _4813;
    wire _4815;
    wire _4816;
    wire _5321;
    wire _138;
    reg _991;
    wire [15:0] _5336;
    wire [15:0] _5344;
    wire _5346;
    wire _5323;
    wire _5347;
    wire _5349;
    wire _5350;
    wire _5351;
    wire _5352;
    wire _5354;
    wire _5356;
    wire _139;
    reg _988;
    wire [2:0] _5360;
    wire [3:0] _5357;
    wire _5359;
    wire [2:0] _5361;
    wire [2:0] _5362;
    wire [2:0] _140;
    reg [2:0] _981;
    wire [1:0] _982;
    wire _984;
    wire _985;
    wire _992;
    wire _5370;
    wire _5371;
    wire [4:0] _5366;
    wire _5368;
    wire _5363;
    wire _5365;
    wire _5369;
    wire _5372;
    wire [7:0] _5373;
    wire [7:0] _5374;
    wire [7:0] _141;
    reg [7:0] _5342;
    wire _5382;
    wire _5383;
    wire [4:0] _5378;
    wire _5380;
    wire _5375;
    wire _5377;
    wire _5381;
    wire _5384;
    wire [7:0] _5385;
    wire [7:0] _5386;
    wire [7:0] _142;
    reg [7:0] _5339;
    wire [15:0] _5343;
    wire _5394;
    wire _5395;
    wire [4:0] _5390;
    wire _5392;
    wire _5387;
    wire _5389;
    wire _5393;
    wire _5396;
    wire [7:0] _5397;
    wire [7:0] _5398;
    wire [7:0] _143;
    reg [7:0] _5334;
    wire _5406;
    wire _5407;
    wire [4:0] _5402;
    wire _5404;
    wire _5399;
    wire _5401;
    wire _5405;
    wire _5408;
    wire [7:0] _5409;
    wire [7:0] _5410;
    wire [7:0] _144;
    reg [7:0] _5331;
    wire [15:0] _5335;
    wire [15:0] _5449;
    wire [15:0] _5450;
    wire [15:0] _5451;
    wire _5453;
    wire _5424;
    wire _5425;
    wire _5427;
    wire _5428;
    wire _5429;
    wire _5430;
    wire _5432;
    wire _145;
    reg g_crc_bad;
    wire _5426;
    wire _5443;
    wire [5:0] _5441;
    wire _5442;
    wire _5444;
    wire _5445;
    wire _5446;
    wire _5447;
    wire _5448;
    wire _5436;
    wire _5434;
    wire _5433;
    wire _5435;
    wire _5437;
    wire _146;
    reg g_resid_chk;
    wire _5454;
    wire _5456;
    wire _5458;
    wire _147;
    reg _978;
    wire _5462;
    wire _5460;
    wire _5463;
    wire _5465;
    wire _5467;
    wire _148;
    reg _970;
    wire [15:0] _5482;
    wire [15:0] _5490;
    wire _5492;
    wire _5469;
    wire _5493;
    wire _5495;
    wire _5496;
    wire _5497;
    wire _5498;
    wire _5500;
    wire _5502;
    wire _149;
    reg _967;
    wire _5510;
    wire _5511;
    wire [4:0] _5506;
    wire _5508;
    wire _5503;
    wire _5505;
    wire _5509;
    wire _5512;
    wire [7:0] _5513;
    wire [7:0] _5514;
    wire [7:0] _150;
    reg [7:0] _5488;
    wire _5522;
    wire _5523;
    wire [4:0] _5518;
    wire _5520;
    wire _5515;
    wire _5517;
    wire _5521;
    wire _5524;
    wire [7:0] _5525;
    wire [7:0] _5526;
    wire [7:0] _151;
    reg [7:0] _5485;
    wire [15:0] _5489;
    wire _5534;
    wire _5535;
    wire [4:0] _5530;
    wire _5532;
    wire _5527;
    wire _5529;
    wire _5533;
    wire _5536;
    wire [7:0] _5537;
    wire [7:0] _5538;
    wire [7:0] _152;
    reg [7:0] _5480;
    wire _5546;
    wire _5547;
    wire [4:0] _5542;
    wire _5544;
    wire _5539;
    wire _5541;
    wire _5545;
    wire _5548;
    wire [7:0] _5549;
    wire [7:0] _5550;
    wire [7:0] _153;
    reg [7:0] _5477;
    wire [15:0] _5481;
    wire [15:0] _5589;
    wire [15:0] _5590;
    wire [15:0] _5591;
    wire _5593;
    wire _5564;
    wire _5565;
    wire _5567;
    wire _5568;
    wire _5569;
    wire _5570;
    wire _5572;
    wire _154;
    reg g_crc_bad_0;
    wire _5566;
    wire _5583;
    wire _5582;
    wire _5584;
    wire _5585;
    wire _5586;
    wire _5587;
    wire _5588;
    wire _5576;
    wire _5574;
    wire _5573;
    wire _5575;
    wire _5577;
    wire _155;
    reg g_resid_chk_0;
    wire _5594;
    wire _5596;
    wire _5598;
    wire _156;
    reg _964;
    wire _5600;
    wire [7:0] _5601;
    wire [7:0] _5602;
    wire [7:0] _157;
    reg [7:0] _954;
    wire [6:0] _955;
    wire [6:0] _951;
    wire _956;
    wire _947;
    wire _945;
    wire _943;
    wire _941;
    wire _939;
    wire _937;
    wire _935;
    wire _5617;
    wire _5615;
    wire _5618;
    wire _5619;
    wire [7:0] _5695;
    wire [7:0] _5697;
    wire [7:0] _158;
    reg [7:0] _933;
    wire _934;
    wire _936;
    wire _938;
    wire _940;
    wire _942;
    wire _944;
    wire _946;
    wire _948;
    wire _5609;
    wire _5608;
    wire _5610;
    wire _5605;
    wire _5604;
    wire _5606;
    wire _5611;
    wire _5612;
    wire _5613;
    wire _5699;
    wire _159;
    reg _930;
    wire _949;
    wire _926;
    wire _924;
    wire _922;
    wire _920;
    wire _918;
    wire _916;
    wire _914;
    wire _913;
    wire _915;
    wire _917;
    wire _919;
    wire _921;
    wire _923;
    wire _925;
    wire _927;
    wire _912;
    wire f_flag6;
    wire [5:0] _5738;
    wire [5:0] _5736;
    wire [5:0] _5739;
    wire [5:0] _5732;
    wire [5:0] _5733;
    wire _5728;
    wire _5721;
    wire _5722;
    wire _5710;
    wire _5709;
    wire _5711;
    wire _5704;
    wire _5705;
    wire _5712;
    wire _5701;
    wire _5700;
    wire _5702;
    wire _5703;
    wire _5714;
    wire _160;
    reg _5708;
    wire _5723;
    wire _5720;
    wire _5724;
    wire _5717;
    wire _5718;
    wire _5294;
    wire _5292;
    wire _5293;
    wire _5295;
    reg _5298;
    wire _5715;
    wire _5716;
    wire _5719;
    wire _5725;
    wire _161;
    wire _5729;
    wire _5727;
    wire _5730;
    wire [5:0] _5741;
    reg [5:0] _5744;
    wire [5:0] f_rx_rc;
    wire _2996;
    wire _2997;
    wire _5746;
    wire _4676;
    wire _4677;
    wire _5747;
    wire _5750;
    wire _163;
    reg _2994;
    wire _2998;
    wire _2978;
    wire _2976;
    wire _5757;
    wire _5753;
    wire _5751;
    wire _5752;
    wire _5754;
    wire _5758;
    wire f_rx_push;
    wire _2977;
    wire _2979;
    wire _5734;
    wire [5:0] _5740;
    wire [5:0] _5759;
    reg [5:0] _5762;
    wire [5:0] f_rx_used;
    wire _911;
    wire _907;
    wire [6:0] _5782;
    wire [7:0] _5783;
    wire [3:0] _5778;
    wire [7:0] _5779;
    wire [5:0] _5775;
    wire [7:0] _5776;
    wire [6:0] _5772;
    wire [7:0] _5773;
    wire [1:0] _3351;
    wire _3344;
    wire [1:0] _3352;
    reg [7:0] _5781;
    wire [7:0] _5784;
    wire _5770;
    wire _5769;
    wire _5768;
    wire _5767;
    wire _5766;
    wire _5765;
    wire _5764;
    wire _5763;
    wire [7:0] _5771;
    wire [7:0] _5111;
    reg [7:0] _5785;
    wire [7:0] _5786;
    wire [7:0] _166;
    reg [7:0] f_tx_sr;
    wire _903;
    wire [7:0] _5787;
    wire _5791;
    wire [7:0] _5792;
    wire [7:0] _5793;
    wire [7:0] _167;
    reg [7:0] _5789;
    wire [7:0] _5814;
    wire _5798;
    wire [7:0] _5799;
    wire [7:0] _5800;
    wire [7:0] _168;
    reg [7:0] _5796;
    wire _5812;
    wire [7:0] _5815;
    wire [7:0] _5811;
    wire [1:0] _5807;
    wire [1:0] _5806;
    wire [1:0] _5808;
    wire [1:0] _5804;
    wire [1:0] _5803;
    wire [1:0] _5802;
    wire [1:0] _5801;
    reg [1:0] _5805;
    wire [1:0] _5809;
    reg [7:0] _5816;
    wire [7:0] _5817;
    wire [7:0] _169;
    reg [7:0] _897;
    wire _899;
    wire f_tx_head_mark;
    wire _5824;
    wire _5826;
    wire _5821;
    wire _5819;
    wire _5822;
    wire _5823;
    wire _5827;
    wire _170;
    reg f_tx_last;
    wire _1203;
    wire _1202;
    wire _1204;
    wire _1205;
    wire _1206;
    wire [3:0] _1200;
    reg _1207;
    wire _1208;
    wire [15:0] _1195;
    wire _1197;
    wire [15:0] _1185;
    wire [15:0] _1183;
    wire [15:0] _1182;
    wire _1180;
    wire _1181;
    wire [15:0] _1184;
    wire [15:0] _1186;
    wire [16:0] _1187;
    wire [16:0] _1188;
    reg [16:0] _1191;
    wire _1192;
    wire _1193;
    wire [15:0] _1175;
    wire _1177;
    wire [16:0] _1168;
    wire [15:0] _1118;
    wire [15:0] _1113;
    wire [15:0] _1112;
    wire _1110;
    wire _1111;
    wire [15:0] _1114;
    wire [15:0] _1119;
    wire [16:0] _1120;
    wire [16:0] _1169;
    reg [16:0] _1172;
    wire [16:0] _1108;
    wire _1173;
    wire _1174;
    wire _1178;
    wire _1194;
    wire [15:0] _5859;
    wire _5852;
    wire [15:0] _5853;
    wire [15:0] _5849;
    wire _5845;
    wire _5846;
    wire _5847;
    wire [15:0] _5850;
    wire _5842;
    wire _5843;
    wire [15:0] _5854;
    wire _5837;
    wire _5838;
    wire [15:0] _5860;
    wire [15:0] _5862;
    wire [15:0] _171;
    reg [15:0] _465;
    wire _1469;
    wire [2:0] _1471;
    wire _1466;
    wire [2:0] _1468;
    wire _1472;
    wire [2:0] _1473;
    wire _1461;
    wire [2:0] _1463;
    wire _1458;
    wire [2:0] _1460;
    wire _1464;
    wire [2:0] _1465;
    wire _1474;
    wire [2:0] _1475;
    wire _1451;
    wire [2:0] _1453;
    wire _1448;
    wire [2:0] _1450;
    wire _1454;
    wire [2:0] _1455;
    wire _1443;
    wire [2:0] _1445;
    wire [1:0] _5863;
    wire _5865;
    wire _5866;
    wire [127:0] _5867;
    wire [127:0] _172;
    reg [127:0] f_shadow3;
    wire [127:0] _1437;
    wire [7:0] _1438;
    wire [7:0] _1432;
    wire [7:0] _1431;
    wire _1429;
    wire _1430;
    wire [7:0] _1433;
    wire [7:0] _1439;
    wire _1440;
    wire [2:0] _1442;
    wire _1446;
    wire [2:0] _1447;
    wire _1456;
    wire [2:0] _1457;
    wire _1476;
    wire [2:0] _1477;
    reg [2:0] f_adjage3;
    wire _1325;
    wire [2:0] _1327;
    wire _1322;
    wire [2:0] _1324;
    wire _1328;
    wire [2:0] _1329;
    wire _1317;
    wire [2:0] _1319;
    wire _1314;
    wire [2:0] _1316;
    wire _1320;
    wire [2:0] _1321;
    wire _1330;
    wire [2:0] _1331;
    wire _1307;
    wire [2:0] _1309;
    wire _1304;
    wire [2:0] _1306;
    wire _1310;
    wire [2:0] _1311;
    wire _1299;
    wire [2:0] _1301;
    wire [7:0] _1294;
    wire [7:0] _1292;
    wire [1:0] _5868;
    wire _5870;
    wire _5871;
    wire [127:0] _5872;
    wire [127:0] _173;
    reg [127:0] f_shadow2;
    wire _5875;
    wire [127:0] _5876;
    wire [127:0] _5877;
    wire _5873;
    wire [127:0] _5878;
    wire [127:0] _174;
    reg [127:0] _411;
    wire [7:0] _1291;
    wire _1289;
    wire _1290;
    wire [7:0] _1293;
    wire [7:0] _1295;
    wire _1296;
    wire [2:0] _1298;
    wire _1302;
    wire [2:0] _1303;
    wire _1312;
    wire [2:0] _1313;
    wire _1332;
    wire [2:0] _1333;
    reg [2:0] f_adjage2;
    wire _1159;
    wire [2:0] _1161;
    wire _1156;
    wire [2:0] _1158;
    wire _1162;
    wire [2:0] _1163;
    wire _1151;
    wire [2:0] _1153;
    wire _1148;
    wire [2:0] _1150;
    wire _1154;
    wire [2:0] _1155;
    wire _1164;
    wire [2:0] _1165;
    wire _1141;
    wire [2:0] _1143;
    wire _1138;
    wire [2:0] _1140;
    wire _1144;
    wire [2:0] _1145;
    wire _1133;
    wire [2:0] _1135;
    wire [7:0] _1128;
    wire [7:0] _1126;
    wire [1:0] _5879;
    wire _5881;
    wire _5882;
    wire [127:0] _5883;
    wire [127:0] _175;
    reg [127:0] f_shadow1;
    wire _5886;
    wire [127:0] _5887;
    wire [127:0] _5888;
    wire _5884;
    wire [127:0] _5889;
    wire [127:0] _176;
    reg [127:0] _414;
    wire [7:0] _1125;
    wire _1123;
    wire _1124;
    wire [7:0] _1127;
    wire [7:0] _1129;
    wire _1130;
    wire [2:0] _1132;
    wire _1136;
    wire [2:0] _1137;
    wire _1146;
    wire [2:0] _1147;
    wire _1166;
    wire [2:0] _1167;
    reg [2:0] f_adjage1;
    wire _842;
    wire [2:0] _843;
    wire [2:0] _839;
    wire [2:0] _836;
    wire _5891;
    wire [2:0] _5893;
    wire _5890;
    wire [2:0] _5894;
    wire [2:0] _177;
    reg [2:0] f_tage0;
    wire _831;
    wire _832;
    wire _826;
    wire _833;
    wire _834;
    wire [2:0] _837;
    wire _823;
    wire _824;
    wire _822;
    wire _825;
    wire [2:0] _840;
    wire _819;
    wire _818;
    wire _820;
    wire _821;
    wire [2:0] _844;
    wire _815;
    wire _816;
    wire [2:0] _845;
    wire _813;
    wire [2:0] _846;
    wire _808;
    wire [2:0] _809;
    wire [2:0] _805;
    wire [2:0] _802;
    wire _5896;
    wire [2:0] _5898;
    wire _5895;
    wire [2:0] _5899;
    wire [2:0] _178;
    reg [2:0] f_tage1;
    wire _797;
    wire _798;
    wire _792;
    wire _799;
    wire _800;
    wire [2:0] _803;
    wire _789;
    wire _790;
    wire _788;
    wire _791;
    wire [2:0] _806;
    wire _785;
    wire _784;
    wire _786;
    wire _787;
    wire [2:0] _810;
    wire _781;
    wire _782;
    wire [2:0] _811;
    wire _779;
    wire [2:0] _812;
    wire _847;
    wire [2:0] _848;
    wire _772;
    wire [2:0] _773;
    wire [2:0] _769;
    wire [2:0] _766;
    wire _5901;
    wire [2:0] _5903;
    wire _5900;
    wire [2:0] _5904;
    wire [2:0] _179;
    reg [2:0] f_tage2;
    wire _761;
    wire _762;
    wire _756;
    wire _763;
    wire _764;
    wire [2:0] _767;
    wire _753;
    wire _754;
    wire _752;
    wire _755;
    wire [2:0] _770;
    wire _749;
    wire _748;
    wire _750;
    wire _751;
    wire [2:0] _774;
    wire _745;
    wire _746;
    wire [2:0] _775;
    wire _743;
    wire [2:0] _776;
    wire _738;
    wire [2:0] _739;
    wire [2:0] _735;
    wire [2:0] _732;
    wire _5906;
    wire [2:0] _5908;
    wire _5905;
    wire [2:0] _5909;
    wire [2:0] _180;
    reg [2:0] f_tage3;
    wire _727;
    wire _728;
    wire _722;
    wire _729;
    wire _730;
    wire [2:0] _733;
    wire _719;
    wire _720;
    wire _718;
    wire _721;
    wire [2:0] _736;
    wire _715;
    wire _714;
    wire _716;
    wire _717;
    wire [2:0] _740;
    wire _711;
    wire _712;
    wire [2:0] _741;
    wire _709;
    wire [2:0] _742;
    wire _777;
    wire [2:0] _778;
    wire _849;
    wire [2:0] _850;
    wire _700;
    wire [2:0] _701;
    wire [2:0] _697;
    wire [2:0] _694;
    wire _5911;
    wire [2:0] _5913;
    wire _5910;
    wire [2:0] _5914;
    wire [2:0] _181;
    reg [2:0] f_tage4;
    wire _689;
    wire _690;
    wire _684;
    wire _691;
    wire _692;
    wire [2:0] _695;
    wire _681;
    wire _682;
    wire _680;
    wire _683;
    wire [2:0] _698;
    wire _677;
    wire _676;
    wire _678;
    wire _679;
    wire [2:0] _702;
    wire _673;
    wire _674;
    wire [2:0] _703;
    wire _671;
    wire [2:0] _704;
    wire _666;
    wire [2:0] _667;
    wire [2:0] _663;
    wire [2:0] _660;
    wire _5916;
    wire [2:0] _5918;
    wire _5915;
    wire [2:0] _5919;
    wire [2:0] _182;
    reg [2:0] f_tage5;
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
    wire _642;
    wire _644;
    wire _645;
    wire [2:0] _668;
    wire _639;
    wire _640;
    wire [2:0] _669;
    wire _637;
    wire [2:0] _670;
    wire _705;
    wire [2:0] _706;
    wire _630;
    wire [2:0] _631;
    wire [2:0] _627;
    wire [2:0] _624;
    wire _5921;
    wire [2:0] _5923;
    wire _5920;
    wire [2:0] _5924;
    wire [2:0] _183;
    reg [2:0] f_tage6;
    wire _619;
    wire _620;
    wire _614;
    wire _621;
    wire _622;
    wire [2:0] _625;
    wire _611;
    wire _612;
    wire _610;
    wire _613;
    wire [2:0] _628;
    wire _607;
    wire _606;
    wire _608;
    wire _609;
    wire [2:0] _632;
    wire _603;
    wire _604;
    wire [2:0] _633;
    wire _601;
    wire [2:0] _634;
    wire _596;
    wire [2:0] _597;
    wire [2:0] _593;
    wire [2:0] _590;
    wire _5926;
    wire [2:0] _5928;
    wire _5925;
    wire [2:0] _5929;
    wire [2:0] _184;
    reg [2:0] f_tage7;
    wire _573;
    wire _574;
    wire _568;
    wire _575;
    wire _588;
    wire [2:0] _591;
    wire _565;
    wire _566;
    wire _564;
    wire _567;
    wire [2:0] _594;
    wire _561;
    wire _560;
    wire _562;
    wire _563;
    wire [2:0] _598;
    wire _502;
    wire _503;
    wire [2:0] _599;
    wire [7:0] _498;
    wire [7:0] _496;
    wire [63:0] _5936;
    wire [63:0] _5935;
    wire [63:0] _5937;
    wire [63:0] _5934;
    wire [127:0] _5938;
    wire _5932;
    wire [127:0] _5933;
    wire [127:0] _5939;
    wire _5930;
    wire [127:0] _5940;
    wire [127:0] _185;
    reg [127:0] _417;
    wire [7:0] _495;
    wire _493;
    wire _494;
    wire [7:0] _497;
    wire [7:0] _499;
    wire _500;
    wire [2:0] _600;
    wire _635;
    wire [2:0] _636;
    wire _707;
    wire [2:0] _708;
    wire _851;
    wire [2:0] _852;
    reg [2:0] f_adjage0;
    reg [2:0] _5856;
    wire [2:0] _5858;
    wire [15:0] _7877;
    wire _7873;
    wire [15:0] _7874;
    wire [15:0] _7870;
    wire _7866;
    wire _7867;
    wire [8:0] _585;
    wire _586;
    wire [5:0] _583;
    wire [5:0] _582;
    wire _584;
    wire [8:0] _577;
    wire [8:0] _5941;
    wire [8:0] _5942;
    wire [8:0] _5944;
    wire [8:0] _186;
    reg [8:0] _578;
    wire [2:0] _579;
    wire _581;
    reg f_tick;
    wire _7868;
    wire [15:0] _7871;
    wire [2:0] _5946;
    wire [2:0] _5947;
    wire [2:0] _5949;
    wire [2:0] _187;
    reg [2:0] f_ent_rst;
    wire _7863;
    wire [1:0] _554;
    wire _556;
    wire _557;
    wire _552;
    wire _558;
    wire [1:0] _514;
    wire _516;
    wire _517;
    wire _511;
    wire _508;
    wire _509;
    wire _512;
    wire _518;
    wire f_pre_fix;
    wire _7864;
    wire [15:0] _7875;
    wire [2:0] _5955;
    wire [2:0] _5956;
    wire [2:0] _5958;
    wire [2:0] _5959;
    wire [2:0] _188;
    reg [2:0] f_pf_got;
    wire [1:0] _7856;
    wire _7858;
    wire _7845;
    wire _2725;
    wire _2726;
    wire _2720;
    wire _2717;
    wire _2718;
    wire _2714;
    wire _2715;
    wire _7841;
    wire _7839;
    wire _2668;
    wire _2663;
    wire _5969;
    wire _5971;
    wire _189;
    reg _2656;
    wire _2652;
    wire _2658;
    wire _7816;
    wire _7817;
    wire _7818;
    wire [1:0] _7821;
    wire _7809;
    wire _7810;
    wire _7811;
    wire _7812;
    wire [1:0] _7814;
    wire [2:0] _7795;
    wire [2:0] _7792;
    wire _7788;
    wire _7786;
    wire _7787;
    wire _7789;
    wire [2:0] _7793;
    wire _7784;
    wire [2:0] _7796;
    wire _7797;
    wire [2:0] _7778;
    wire _7774;
    wire _7772;
    wire _7773;
    wire _7775;
    wire [2:0] _7779;
    wire _7770;
    wire [2:0] _7781;
    wire _7782;
    wire _7798;
    wire _7799;
    wire _7800;
    wire _7766;
    wire _7764;
    wire _7767;
    wire [15:0] _7759;
    wire _7760;
    wire _7757;
    wire _7761;
    wire _7755;
    wire _7756;
    wire _7762;
    wire _7768;
    wire _7801;
    wire [1:0] _7803;
    wire [1:0] _7805;
    wire [1:0] _7751;
    wire _7745;
    wire [1:0] _7747;
    wire [1:0] _7749;
    wire [1:0] _7752;
    wire _6003;
    wire _6004;
    wire _190;
    reg _5974;
    wire _6016;
    wire _6014;
    wire _6015;
    reg _6017;
    wire _6018;
    wire _6019;
    wire _6011;
    wire _6008;
    wire _6005;
    wire _6006;
    wire _6009;
    wire _6010;
    wire _6012;
    wire _6020;
    wire _6022;
    wire _6024;
    wire _6026;
    wire _6028;
    wire _191;
    reg f_lane1_out;
    wire _4454;
    wire _4455;
    wire _4450;
    wire _4451;
    wire _4447;
    wire _4445;
    wire _4443;
    wire _4444;
    wire _4446;
    wire _4448;
    wire _4452;
    wire _4453;
    wire _4456;
    wire [1:0] _7754;
    wire _2006;
    wire _2003;
    wire [13:0] _1994;
    wire [15:0] _1995;
    wire [14:0] _1991;
    wire [15:0] _1992;
    wire [15:0] _1996;
    wire [14:0] _1988;
    wire [15:0] _1989;
    wire _1986;
    wire [15:0] _1997;
    reg [15:0] _2000;
    wire _2001;
    wire _1985;
    wire _2002;
    wire _1977;
    wire [17:0] _1954;
    wire [18:0] _1950;
    wire [18:0] _1948;
    reg [18:0] _1951;
    wire _1952;
    wire _1953;
    wire [18:0] _1955;
    wire [17:0] _1946;
    wire _1944;
    wire _1945;
    wire [18:0] _1947;
    wire _1956;
    wire [17:0] _1941;
    wire _1936;
    wire _1935;
    wire _1937;
    wire [16:0] _1931;
    wire _1924;
    wire [1:0] _1925;
    wire [3:0] _1926;
    wire [7:0] _1927;
    wire [15:0] _1928;
    wire [16:0] _1929;
    wire [16:0] _1922;
    wire [16:0] _1930;
    wire _1915;
    wire _7689;
    wire _7686;
    wire _7687;
    wire _7688;
    wire _1980;
    wire _1981;
    wire [15:0] _1921;
    wire [15:0] _7672;
    wire [15:0] _7673;
    wire [15:0] _7674;
    wire [15:0] _7676;
    wire [15:0] _7678;
    wire _6075;
    wire [16:0] _6067;
    reg [16:0] _6070;
    wire [16:0] _6062;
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
    wire [7:0] _192;
    reg [7:0] _6031;
    wire [8:0] _6079;
    wire [7:0] _6081;
    wire [7:0] _6082;
    wire [7:0] _6083;
    wire [7:0] _6085;
    wire [7:0] _193;
    reg [7:0] _6052;
    wire [8:0] _6078;
    wire [8:0] _6080;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _6090;
    wire _194;
    reg g_extra;
    wire [16:0] _6071;
    wire [16:0] _6057;
    wire _6072;
    wire _6055;
    wire _6054;
    wire _6056;
    wire _6073;
    wire _6076;
    wire _6053;
    wire _6077;
    wire [15:0] _7680;
    wire _6048;
    wire _7657;
    wire _7650;
    wire _4346;
    wire _4320;
    wire [2:0] _2042;
    wire [2:0] _7627;
    wire [2:0] _7628;
    wire [2:0] _7623;
    wire _7619;
    wire _7617;
    wire _7618;
    wire _7620;
    wire [2:0] _7624;
    wire _7615;
    wire [2:0] _7629;
    wire [2:0] _7630;
    wire [2:0] _7609;
    wire [2:0] _7610;
    wire [2:0] _7605;
    wire _7601;
    wire _7599;
    wire _7600;
    wire _7602;
    wire [2:0] _7606;
    wire _7597;
    wire [2:0] _7611;
    wire [7:0] _6110;
    wire [7:0] _6111;
    wire [7:0] _195;
    reg [7:0] g_lim;
    wire [15:0] _2064;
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
    wire [7:0] _196;
    reg [7:0] _2058;
    wire _6131;
    wire _6132;
    wire [4:0] _6127;
    wire _6129;
    wire _6124;
    wire _6126;
    wire _6130;
    wire _6133;
    wire [7:0] _6134;
    wire [7:0] _6135;
    wire [7:0] _197;
    reg [7:0] _2055;
    wire [15:0] _2059;
    wire [14:0] _5327;
    wire [15:0] _5328;
    wire [15:0] _6136;
    wire [15:0] _6137;
    wire [15:0] _6138;
    wire [15:0] _6140;
    wire [15:0] _198;
    reg [15:0] g_sr;
    wire [3:0] _6102;
    wire _6148;
    wire _6149;
    wire [4:0] _6144;
    wire _6146;
    wire _6141;
    wire _6143;
    wire _6147;
    wire _6150;
    wire [7:0] _6151;
    wire [7:0] _6152;
    wire [7:0] _199;
    reg [7:0] _6100;
    wire [3:0] _6101;
    wire _6103;
    wire [3:0] _6104;
    wire [7:0] _6106;
    wire [7:0] _6096;
    wire [7:0] _6107;
    wire [15:0] _6108;
    wire _6109;
    wire _6178;
    wire [5:0] _6160;
    wire _6165;
    wire [9:0] _6156;
    wire _6158;
    wire _6154;
    wire _6153;
    wire _6155;
    wire _6159;
    wire _6166;
    wire _6168;
    wire _6169;
    wire _6170;
    wire _6171;
    wire _6172;
    wire _6174;
    wire _6176;
    wire _200;
    reg g_len_cap;
    wire _6179;
    wire _6181;
    wire _201;
    reg g_len_known;
    wire [15:0] _2065;
    wire [15:0] _7589;
    wire [15:0] _7590;
    wire [15:0] _7591;
    wire _7564;
    wire _5999;
    wire _5998;
    wire _5997;
    wire _5996;
    wire _5995;
    wire _5994;
    wire _5993;
    wire _5989;
    wire _5988;
    wire _5987;
    wire _5986;
    wire _5985;
    wire _5984;
    wire _5983;
    wire [7:0] _6185;
    wire [7:0] _202;
    reg [7:0] _6184;
    wire [7:0] _203;
    wire _5976;
    wire _5977;
    wire [7:0] _5978;
    wire _204;
    wire _4325;
    wire [5:0] _7303;
    wire [5:0] _7301;
    wire [5:0] _7304;
    wire _4125;
    wire _4913;
    wire _4910;
    wire _6191;
    wire _205;
    reg _4564;
    wire _4911;
    wire _4120;
    wire _4121;
    wire _2506;
    wire [2:0] _2500;
    wire _2495;
    wire g_tx_bit;
    wire _2496;
    wire _2497;
    wire _2498;
    wire [2:0] _2501;
    wire _2503;
    wire _2504;
    wire _2465;
    wire _2505;
    wire _2507;
    reg _2510;
    wire _2458;
    wire [5:0] _2445;
    wire _2450;
    wire _2451;
    wire [9:0] _2441;
    wire _2443;
    wire _2444;
    wire _2452;
    wire _7286;
    wire _7287;
    wire _7288;
    wire [1:0] _7291;
    wire _7279;
    wire _7280;
    wire _7281;
    wire _7282;
    wire [1:0] _7284;
    wire [2:0] _7265;
    wire [2:0] _7262;
    wire _7258;
    wire _7256;
    wire _7257;
    wire _7259;
    wire [2:0] _7263;
    wire _7254;
    wire [2:0] _7266;
    wire _7267;
    wire [2:0] _7248;
    wire _7244;
    wire _7242;
    wire _7243;
    wire _7245;
    wire [2:0] _7249;
    wire _7240;
    wire [2:0] _7251;
    wire _7252;
    wire _7268;
    wire _7269;
    wire _7270;
    wire _7236;
    wire _7234;
    wire _7237;
    wire [15:0] _7229;
    wire _7230;
    wire _7227;
    wire _7231;
    wire _7225;
    wire _7226;
    wire _7232;
    wire _7238;
    wire _7271;
    wire [1:0] _7273;
    wire [1:0] _7275;
    wire [1:0] _7221;
    wire _7215;
    wire [1:0] _7217;
    wire [1:0] _7219;
    wire [1:0] _7222;
    wire _6223;
    wire _6224;
    wire _206;
    reg _6194;
    wire _6236;
    wire _6234;
    wire _6235;
    reg _6237;
    wire _6238;
    wire _6239;
    wire _6231;
    wire _6228;
    wire _6225;
    wire _6226;
    wire _6229;
    wire _6230;
    wire _6232;
    wire _6240;
    wire _6242;
    wire _6244;
    wire _6246;
    wire _6248;
    wire _207;
    reg f_lane0_out;
    wire _4397;
    wire _4398;
    wire _2379;
    wire _2376;
    wire [13:0] _2367;
    wire [15:0] _2368;
    wire [14:0] _2364;
    wire [15:0] _2365;
    wire [15:0] _2369;
    wire [14:0] _2361;
    wire [15:0] _2362;
    wire _2359;
    wire [15:0] _2370;
    reg [15:0] _2373;
    wire _2374;
    wire _2358;
    wire _2375;
    wire _2350;
    wire [17:0] _2327;
    wire [18:0] _2321;
    reg [18:0] _2324;
    wire _2325;
    wire _2326;
    wire [18:0] _2328;
    wire [17:0] _2319;
    wire _2317;
    wire _2318;
    wire [18:0] _2320;
    wire _2329;
    wire [17:0] _2314;
    wire _2309;
    wire _2308;
    wire _2310;
    wire [16:0] _2304;
    wire _2297;
    wire [1:0] _2298;
    wire [3:0] _2299;
    wire [7:0] _2300;
    wire [15:0] _2301;
    wire [16:0] _2302;
    wire [16:0] _2295;
    wire [16:0] _2303;
    wire _2288;
    wire _7163;
    wire _7160;
    wire _7161;
    wire _7162;
    wire _2353;
    wire _2354;
    wire [15:0] _2294;
    wire [15:0] _7146;
    wire [15:0] _7147;
    wire [15:0] _7148;
    wire [15:0] _7150;
    wire [15:0] _7152;
    wire _6295;
    wire [16:0] _6287;
    reg [16:0] _6290;
    wire [16:0] _6281;
    wire [16:0] _6283;
    reg [16:0] _6286;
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
    wire [7:0] _208;
    reg [7:0] _6251;
    wire [8:0] _6299;
    wire [7:0] _6301;
    wire [7:0] _6302;
    wire [7:0] _6303;
    wire [7:0] _6305;
    wire [7:0] _209;
    reg [7:0] _6272;
    wire [8:0] _6298;
    wire [8:0] _6300;
    wire _6306;
    wire _6307;
    wire _6308;
    wire _6310;
    wire _210;
    reg g_extra_0;
    wire [16:0] _6291;
    wire [16:0] _6277;
    wire _6292;
    wire _6275;
    wire _6274;
    wire _6276;
    wire _6293;
    wire _6296;
    wire _6273;
    wire _6297;
    wire [15:0] _7154;
    wire _6268;
    wire _7143;
    wire _7136;
    wire _4339;
    wire _4309;
    wire [2:0] _2415;
    wire [2:0] _7113;
    wire [2:0] _7114;
    wire [2:0] _7109;
    wire _7105;
    wire _7103;
    wire _7104;
    wire _7106;
    wire [2:0] _7110;
    wire _7101;
    wire [2:0] _7115;
    wire [2:0] _7116;
    wire [2:0] _7095;
    wire [2:0] _7096;
    wire [2:0] _7091;
    wire _7087;
    wire _7085;
    wire _7086;
    wire _7088;
    wire [2:0] _7092;
    wire _7083;
    wire [2:0] _7097;
    wire [7:0] _6330;
    wire [7:0] _6331;
    wire [7:0] _211;
    reg [7:0] g_lim_0;
    wire [15:0] _2437;
    wire _6339;
    wire _6340;
    wire [4:0] _6335;
    wire _6337;
    wire _6332;
    wire _6334;
    wire _6338;
    wire _6341;
    wire [7:0] _6342;
    wire [7:0] _6343;
    wire [7:0] _212;
    reg [7:0] _2431;
    wire _6351;
    wire _6352;
    wire [4:0] _6347;
    wire _6349;
    wire _6344;
    wire _6346;
    wire _6350;
    wire _6353;
    wire [7:0] _6354;
    wire [7:0] _6355;
    wire [7:0] _213;
    reg [7:0] _2428;
    wire [15:0] _2432;
    wire [14:0] _5473;
    wire [15:0] _5474;
    wire [15:0] _6356;
    wire [15:0] _6357;
    wire [15:0] _6358;
    wire [15:0] _6360;
    wire [15:0] _214;
    reg [15:0] g_sr_0;
    wire [3:0] _6322;
    wire _6368;
    wire _6369;
    wire [4:0] _6364;
    wire _6366;
    wire _6361;
    wire _6363;
    wire _6367;
    wire _6370;
    wire [7:0] _6371;
    wire [7:0] _6372;
    wire [7:0] _215;
    reg [7:0] _6320;
    wire [3:0] _6321;
    wire _6323;
    wire [3:0] _6324;
    wire [7:0] _6326;
    wire [5:0] _2449;
    wire [7:0] _6316;
    wire [7:0] _6327;
    wire [15:0] _6328;
    wire _6329;
    wire _6398;
    wire [5:0] _6380;
    wire _6385;
    wire [9:0] _6376;
    wire _6378;
    wire _6374;
    wire _6373;
    wire _6375;
    wire _6379;
    wire _6386;
    wire _6388;
    wire _6389;
    wire _6390;
    wire _6391;
    wire _6392;
    wire _6394;
    wire _6396;
    wire _216;
    reg g_len_cap_0;
    wire _6399;
    wire _6401;
    wire _217;
    reg g_len_known_0;
    wire [15:0] _2438;
    wire [15:0] _7075;
    wire [15:0] _7076;
    wire [15:0] _7077;
    wire _7050;
    wire _6219;
    wire _6218;
    wire _6217;
    wire _6216;
    wire _6215;
    wire _6214;
    wire _6213;
    wire _6209;
    wire _6208;
    wire _6207;
    wire _6206;
    wire _6205;
    wire _6204;
    wire _6203;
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
    wire [7:0] _2963;
    wire [7:0] _2962;
    wire [7:0] _2961;
    wire [7:0] _2960;
    wire [7:0] _2959;
    wire [7:0] _2958;
    reg [11:0] _2563;
    wire [11:0] _2741;
    wire [11:0] _6402;
    wire [11:0] _6403;
    wire [11:0] _218;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2742;
    wire [11:0] _2738;
    wire [11:0] _6404;
    wire [11:0] _6405;
    wire [11:0] _219;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2739;
    wire _1824;
    wire [11:0] _6430;
    wire [11:0] _6431;
    wire [11:0] _6432;
    wire [11:0] _6433;
    wire [11:0] _6419;
    wire [11:0] _6420;
    wire [11:0] _6434;
    wire [11:0] _220;
    reg [11:0] _6415;
    wire [11:0] _6438;
    wire [11:0] _6439;
    wire [3:0] _6416;
    wire [11:0] _6417;
    wire [11:0] _6435;
    wire [11:0] _6436;
    wire [11:0] _6437;
    wire [11:0] _6440;
    wire [11:0] _221;
    reg [11:0] _1811;
    wire [12:0] _1812;
    wire _1818;
    wire _1819;
    wire _6444;
    wire _6445;
    wire _222;
    reg _2951;
    wire _6459;
    wire _6460;
    wire _6451;
    wire _6452;
    wire _6447;
    wire _6449;
    wire _6453;
    wire _223;
    reg _1808;
    wire _6454;
    wire _224;
    reg _6443;
    wire _6456;
    wire _2705;
    wire _2706;
    wire _2702;
    wire _2703;
    wire _2704;
    wire _2707;
    wire f_pkt_gh;
    wire _6457;
    wire _6461;
    wire _6463;
    wire _6465;
    wire _6467;
    wire _225;
    reg _2710;
    wire _6468;
    wire _226;
    wire _1820;
    wire _1821;
    wire _1822;
    wire _6472;
    wire _6473;
    wire _6470;
    wire _6474;
    wire _227;
    reg _6427;
    wire _6428;
    wire _6423;
    wire _6421;
    wire _6424;
    wire _6429;
    wire _6481;
    wire _6482;
    wire _1797;
    wire _1798;
    wire _6477;
    wire _6411;
    wire _6407;
    wire _6408;
    wire _6409;
    wire _6412;
    wire _6479;
    wire _6483;
    wire _228;
    reg _1805;
    wire _1823;
    wire _1825;
    wire [11:0] _6484;
    wire [11:0] _229;
    reg [11:0] _2562;
    wire _2697;
    wire _2698;
    wire _2198;
    wire _2199;
    wire [12:0] _2193;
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
    wire [7:0] _230;
    reg [7:0] _2190;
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
    wire [7:0] _231;
    reg [7:0] _2186;
    wire [3:0] _2187;
    wire [11:0] _2191;
    wire [12:0] _2192;
    wire [12:0] f_pkt_addr1;
    wire _2195;
    wire _2196;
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
    wire [7:0] _232;
    reg [7:0] _2181;
    wire [3:0] _2178;
    wire [11:0] _2182;
    wire [11:0] _6534;
    wire [11:0] _6531;
    wire _6529;
    wire [11:0] _6532;
    wire _2171;
    wire f_pkt_wr1;
    wire _6522;
    wire _6524;
    wire _6526;
    wire _233;
    reg f_pkt_wv1;
    wire _2144;
    wire _2173;
    wire _2139;
    wire f_pkt_push1;
    wire _2174;
    wire f_pkt_acc1;
    wire [11:0] _6535;
    wire [11:0] _6537;
    wire [11:0] _234;
    reg [11:0] _2177;
    wire _2183;
    wire _2197;
    wire _2200;
    wire _6544;
    wire _6546;
    wire _6548;
    wire _235;
    reg _2693;
    wire _2694;
    wire _2689;
    wire _6550;
    wire _6552;
    wire _236;
    reg _2682;
    wire _2678;
    wire _2679;
    wire _2683;
    wire _2685;
    wire _2690;
    wire _2695;
    wire f_pkt_tx_req1;
    wire _2699;
    wire _6604;
    wire _2546;
    wire _2547;
    wire [12:0] _2541;
    wire _6560;
    wire _6561;
    wire [4:0] _6556;
    wire _6558;
    wire _6553;
    wire _6555;
    wire _6559;
    wire _6562;
    wire [7:0] _6563;
    wire [7:0] _6564;
    wire [7:0] _237;
    reg [7:0] _2538;
    wire _6572;
    wire _6573;
    wire [4:0] _6568;
    wire _6570;
    wire _6565;
    wire _6567;
    wire _6571;
    wire _6574;
    wire [7:0] _6575;
    wire [7:0] _6576;
    wire [7:0] _238;
    reg [7:0] _2534;
    wire [3:0] _2535;
    wire [11:0] _2539;
    wire [12:0] _2540;
    wire [12:0] f_pkt_addr0;
    wire _2543;
    wire _2544;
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
    wire [7:0] _239;
    reg [7:0] _2529;
    wire [3:0] _2526;
    wire [11:0] _2530;
    wire [11:0] _6594;
    wire [11:0] _6591;
    wire _6589;
    wire [11:0] _6592;
    wire [11:0] _6595;
    wire [11:0] _6597;
    wire [11:0] _240;
    reg [11:0] _2525;
    wire _2531;
    wire _2545;
    wire _2548;
    wire [1:0] _6600;
    wire [1:0] _6602;
    wire [1:0] _241;
    reg [1:0] _2169;
    wire _2519;
    wire f_pkt_wr0;
    wire _2517;
    wire _2521;
    wire _2512;
    wire f_pkt_push0;
    wire _2522;
    wire f_pkt_acc0;
    wire _6606;
    wire _6608;
    wire _242;
    reg f_pkt_wv0;
    wire _2671;
    wire _2672;
    wire _2675;
    wire _2676;
    wire _2677;
    wire f_pkt_g1;
    wire [11:0] _2740;
    wire [11:0] _2743;
    wire _2165;
    wire f_rmw_go;
    wire [11:0] _2744;
    wire [3:0] _6609;
    wire [3:0] _243;
    reg [3:0] _2957;
    reg [7:0] _2974;
    wire _6610;
    wire _6612;
    wire _6614;
    wire _244;
    reg _2667;
    wire [7:0] _6618;
    wire [7:0] _245;
    reg [7:0] _6617;
    wire [7:0] _246;
    wire _5105;
    wire _5106;
    reg [8:0] _5107;
    wire _5099;
    wire _5100;
    reg [8:0] _5101;
    wire _5093;
    wire _5094;
    reg [8:0] _5095;
    wire _5087;
    wire _5088;
    reg [8:0] _5089;
    wire _5081;
    wire _5082;
    reg [8:0] _5083;
    wire _5075;
    wire _5076;
    reg [8:0] _5077;
    wire _5069;
    wire _5070;
    reg [8:0] _5071;
    wire _5063;
    wire _5064;
    reg [8:0] _5065;
    wire _5057;
    wire _5058;
    reg [8:0] _5059;
    wire _5051;
    wire _5052;
    reg [8:0] _5053;
    wire _5045;
    wire _5046;
    reg [8:0] _5047;
    wire _5039;
    wire _5040;
    reg [8:0] _5041;
    wire _5033;
    wire _5034;
    reg [8:0] _5035;
    wire _5027;
    wire _5028;
    reg [8:0] _5029;
    wire _5021;
    wire _5022;
    reg [8:0] _5023;
    wire _5015;
    wire _5016;
    reg [8:0] _5017;
    wire _5009;
    wire _5010;
    reg [8:0] _5011;
    wire _5003;
    wire _5004;
    reg [8:0] _5005;
    wire _4997;
    wire _4998;
    reg [8:0] _4999;
    wire _4991;
    wire _4992;
    reg [8:0] _4993;
    wire _4985;
    wire _4986;
    reg [8:0] _4987;
    wire _4979;
    wire _4980;
    reg [8:0] _4981;
    wire _4973;
    wire _4974;
    reg [8:0] _4975;
    wire _4967;
    wire _4968;
    reg [8:0] _4969;
    wire _4961;
    wire _4962;
    reg [8:0] _4963;
    wire _4955;
    wire _4956;
    reg [8:0] _4957;
    wire _4949;
    wire _4950;
    reg [8:0] _4951;
    wire _4943;
    wire _4944;
    reg [8:0] _4945;
    wire _4937;
    wire _4938;
    reg [8:0] _4939;
    wire _4931;
    wire _4932;
    reg [8:0] _4933;
    wire _4925;
    wire _4926;
    reg [8:0] _4927;
    wire [4:0] _6620;
    wire [4:0] _6621;
    wire [4:0] _247;
    reg [4:0] _4917;
    wire _4919;
    wire _4920;
    wire [7:0] _6629;
    wire [7:0] _6627;
    wire [7:0] _6630;
    wire [7:0] _248;
    reg [7:0] _6626;
    wire [7:0] _6782;
    wire [7:0] _6638;
    wire [7:0] _6636;
    wire [7:0] _6639;
    wire [7:0] _6640;
    wire [7:0] _249;
    reg [7:0] _6635;
    wire _4887;
    wire [7:0] _4889;
    wire _4885;
    wire [7:0] _4886;
    wire [7:0] _4890;
    wire [1:0] _4880;
    wire [7:0] _4882;
    wire [1:0] _4878;
    wire [7:0] _4879;
    wire [7:0] _4883;
    wire [2:0] _4873;
    wire [7:0] _4875;
    wire [2:0] _4871;
    wire [7:0] _4872;
    wire [7:0] _4876;
    wire [3:0] _4866;
    wire [7:0] _4868;
    wire [3:0] _4864;
    wire [7:0] _4865;
    wire [7:0] _4869;
    wire [4:0] _4859;
    wire [7:0] _4861;
    wire [4:0] _4857;
    wire [7:0] _4858;
    wire [7:0] _4862;
    wire [5:0] _4852;
    wire [7:0] _4854;
    wire [5:0] _4850;
    wire [7:0] _4851;
    wire [7:0] _4855;
    wire [6:0] _4845;
    wire [7:0] _4847;
    wire [6:0] _4843;
    wire [7:0] _4844;
    wire [7:0] _4848;
    wire _6644;
    wire _6646;
    wire _6642;
    wire _6648;
    wire _6649;
    wire _250;
    reg f_rx_msb;
    wire [7:0] _4841;
    wire [2:0] _4836;
    wire [2:0] _4837;
    reg [7:0] _4891;
    wire [3:0] _6667;
    wire [3:0] _6666;
    wire [7:0] _6668;
    wire [1:0] _6664;
    wire [5:0] _6663;
    wire [7:0] _6665;
    wire _6661;
    wire [6:0] _6660;
    wire [7:0] _6662;
    reg [7:0] _6669;
    wire [3:0] _6657;
    wire [3:0] _6656;
    wire [7:0] _6658;
    wire [5:0] _6654;
    wire [1:0] _6653;
    wire [7:0] _6655;
    wire [6:0] _6651;
    reg [7:0] _5693;
    wire [3:0] _5673;
    wire [7:0] _5674;
    wire [5:0] _5669;
    wire [7:0] _5670;
    wire [6:0] _5665;
    wire [7:0] _5666;
    wire _5659;
    wire [1:0] _5660;
    wire [3:0] _5661;
    wire [7:0] _5662;
    wire [7:0] _5663;
    wire _5658;
    wire [7:0] _5667;
    wire _5657;
    wire [7:0] _5671;
    wire _5656;
    wire [7:0] _5675;
    wire [7:0] _5694;
    wire _6650;
    wire [7:0] _6652;
    reg [7:0] _6659;
    reg [7:0] _6670;
    wire [7:0] _6671;
    wire [7:0] _251;
    reg [7:0] f_rx_sr;
    wire [7:0] _4892;
    reg [7:0] f_eng_d;
    wire _6637;
    wire _6772;
    wire _6631;
    wire _6632;
    wire _6770;
    wire [3:0] _6759;
    wire [1:0] _5686;
    wire [4:0] _6684;
    wire [3:0] _6680;
    wire _6682;
    wire _6677;
    wire _6678;
    wire _6675;
    wire _6673;
    wire _6674;
    wire _6676;
    wire _6679;
    wire _6683;
    wire [4:0] _6685;
    wire [4:0] _252;
    reg [4:0] _5682;
    wire [2:0] _5683;
    wire [2:0] _5655;
    wire _5684;
    wire [1:0] _5687;
    wire [4:0] _5653;
    wire [4:0] _5652;
    wire [4:0] _5651;
    wire [4:0] _5650;
    wire [4:0] _5649;
    wire [4:0] _5648;
    wire [4:0] _5647;
    wire [4:0] _6699;
    wire [2:0] _6696;
    wire _6698;
    wire [4:0] _6700;
    wire [4:0] _6701;
    wire [4:0] _253;
    reg [4:0] _5644;
    wire [4:0] _6705;
    wire [2:0] _6702;
    wire _6704;
    wire [4:0] _6706;
    wire [4:0] _6707;
    wire [4:0] _254;
    reg [4:0] _5641;
    wire [4:0] _6711;
    wire [2:0] _6708;
    wire _6710;
    wire [4:0] _6712;
    wire [4:0] _6713;
    wire [4:0] _255;
    reg [4:0] _5638;
    wire [4:0] _6717;
    wire [2:0] _6714;
    wire _6716;
    wire [4:0] _6718;
    wire [4:0] _6719;
    wire [4:0] _256;
    reg [4:0] _5635;
    wire [4:0] _6723;
    wire [2:0] _6720;
    wire _6722;
    wire [4:0] _6724;
    wire [4:0] _6725;
    wire [4:0] _257;
    reg [4:0] _5632;
    wire [4:0] _6729;
    wire [2:0] _6726;
    wire _6728;
    wire [4:0] _6730;
    wire [4:0] _6731;
    wire [4:0] _258;
    reg [4:0] _5629;
    wire [4:0] _6735;
    wire [2:0] _6732;
    wire _6734;
    wire [4:0] _6736;
    wire [4:0] _6737;
    wire [4:0] _259;
    reg [4:0] _5626;
    wire [4:0] _6741;
    wire [2:0] _6738;
    wire _6740;
    wire [4:0] _6742;
    wire _6693;
    wire _6694;
    wire _6691;
    wire _6689;
    wire _6687;
    wire _6688;
    wire _6690;
    wire _6692;
    wire _6695;
    wire [4:0] _6743;
    wire [4:0] _260;
    reg [4:0] _5623;
    wire [39:0] _5645;
    wire [4:0] _5646;
    reg [4:0] _5654;
    wire [1:0] _5676;
    wire _5678;
    wire _5679;
    wire [1:0] _5688;
    reg [4:0] _6756;
    wire [4:0] _6751;
    wire [4:0] _6757;
    wire _6758;
    wire [3:0] _6761;
    wire _6747;
    wire [3:0] _6749;
    wire _6745;
    wire [3:0] _6762;
    wire _6744;
    wire [3:0] _6763;
    wire [3:0] _6764;
    wire [3:0] _261;
    reg [3:0] f_rx_n;
    wire _4214;
    wire _4215;
    wire [2:0] _3349;
    wire [2:0] _3348;
    wire [2:0] _3347;
    wire [2:0] _3346;
    reg [2:0] f_w_rx_pin;
    wire _4207;
    wire _4206;
    wire f_partial;
    wire _4209;
    wire _4216;
    wire [1:0] _3341;
    wire [1:0] _3340;
    wire [1:0] _3339;
    wire [1:0] _3338;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4204;
    wire _4205;
    wire _4217;
    reg f_eng_push;
    wire _4226;
    wire _4223;
    wire _4224;
    wire _4222;
    wire _4225;
    wire _4227;
    wire _6773;
    wire _5726;
    reg _6767;
    wire _262;
    wire _6768;
    wire _263;
    wire _6775;
    wire _264;
    reg f_eng_wait;
    wire [7:0] _6781;
    wire _6628;
    wire _6779;
    wire _4159;
    wire _4160;
    wire _2133;
    wire [2:0] _2127;
    wire _2122;
    wire g_tx_bit_0;
    wire _2123;
    wire _2124;
    wire _2125;
    wire [2:0] _2128;
    wire _2130;
    wire _2131;
    wire _2092;
    wire _2132;
    wire _2134;
    reg _2137;
    wire _2085;
    wire g_rx_push;
    reg g_push_r;
    wire _2138;
    wire _4161;
    wire _6622;
    wire _6623;
    wire _6777;
    wire _6780;
    wire _265;
    reg _4158;
    wire _4164;
    wire _4163;
    wire _4165;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _266;
    wire [7:0] _267;
    wire [8:0] _4906;
    wire [7:0] _6785;
    wire [7:0] _268;
    reg [7:0] _4904;
    wire _6786;
    wire _6187;
    wire _6188;
    wire _6787;
    wire _269;
    reg _4901;
    wire [8:0] _4905;
    wire [8:0] _4907;
    reg [8:0] _4921;
    wire [4:0] _6793;
    wire _6790;
    wire _4348;
    wire _4349;
    wire _4350;
    wire _4351;
    wire _4341;
    wire _4342;
    wire _4343;
    wire _4344;
    wire _4352;
    wire _4302;
    wire [1:0] _4296;
    wire [1:0] _4295;
    wire [1:0] _4297;
    wire [1:0] _4293;
    wire [1:0] _4292;
    wire [1:0] _4291;
    wire [1:0] _4290;
    reg [1:0] _4294;
    wire [1:0] f_a_tx_op;
    wire _4300;
    wire _4303;
    wire _6788;
    wire _6789;
    wire _270;
    wire _6791;
    wire [4:0] _6794;
    wire [4:0] _271;
    reg [4:0] _4898;
    reg [8:0] _5108;
    wire [7:0] _5109;
    wire _6196;
    wire _6197;
    wire [7:0] _6198;
    wire _272;
    wire _4314;
    wire _4312;
    wire _4313;
    wire _4315;
    wire [7:0] _6200;
    wire [6:0] _6801;
    wire [7:0] _6802;
    wire [6:0] _6799;
    wire [7:0] _6800;
    wire [7:0] _6803;
    wire [7:0] _6804;
    wire [7:0] _6805;
    wire [7:0] _6806;
    wire [7:0] _6807;
    wire [7:0] _6795;
    wire [7:0] _6796;
    wire [7:0] _6797;
    wire [7:0] _6798;
    wire [7:0] _6808;
    wire [7:0] _273;
    reg [7:0] g_byte;
    wire [7:0] _6201;
    wire _6202;
    wire [7:0] _6210;
    wire _6195;
    wire [7:0] _6211;
    wire _6212;
    wire [2:0] _6816;
    wire [2:0] _6817;
    wire [2:0] _6818;
    wire [2:0] _6819;
    wire [2:0] _6820;
    wire [2:0] _6810;
    wire [2:0] _6811;
    wire [2:0] _6812;
    wire [2:0] _6813;
    wire [2:0] _6814;
    wire [2:0] _6821;
    wire [2:0] _6823;
    wire [2:0] _274;
    reg [2:0] g_bitpos;
    reg _6220;
    wire _5562;
    wire _6834;
    wire _6835;
    wire [4:0] _6830;
    wire _6832;
    wire _6827;
    wire _6829;
    wire _6833;
    wire _6836;
    wire [7:0] _6837;
    wire [7:0] _6838;
    wire [7:0] _275;
    reg [7:0] _6826;
    wire _6849;
    wire _6850;
    wire [4:0] _6845;
    wire _6847;
    wire _6842;
    wire _6844;
    wire _6848;
    wire _6851;
    wire [7:0] _6852;
    wire [7:0] _6853;
    wire [7:0] _276;
    reg [7:0] _6841;
    wire _6864;
    wire _6865;
    wire [4:0] _6860;
    wire _6862;
    wire _6857;
    wire _6859;
    wire _6863;
    wire _6866;
    wire [7:0] _6867;
    wire [7:0] _6868;
    wire [7:0] _277;
    reg [7:0] _6856;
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
    wire [7:0] _278;
    reg [7:0] _6871;
    wire [31:0] _7044;
    wire [30:0] _7037;
    wire [31:0] _7039;
    wire _7030;
    wire _7031;
    wire [31:0] _7033;
    wire [30:0] _7027;
    wire [31:0] _7029;
    wire [31:0] _7034;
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
    wire [7:0] _279;
    reg [7:0] _6383;
    wire [5:0] _6384;
    wire [5:0] _7023;
    wire _7024;
    wire _7025;
    wire [9:0] _7018;
    wire _7020;
    wire _7021;
    wire _6903;
    wire _6904;
    wire [4:0] _6899;
    wire _6901;
    wire _6896;
    wire _6898;
    wire _6902;
    wire _6905;
    wire [7:0] _6906;
    wire [7:0] _6907;
    wire [7:0] _280;
    reg [7:0] _2448;
    wire _5468;
    wire _7017;
    wire _7022;
    wire _7026;
    wire [31:0] _7035;
    wire [31:0] _7036;
    wire _6918;
    wire _6919;
    wire [4:0] _6914;
    wire _6916;
    wire _6911;
    wire _6913;
    wire _6917;
    wire _6920;
    wire [7:0] _6921;
    wire [7:0] _6922;
    wire [7:0] _281;
    reg [7:0] _6910;
    wire [5:0] _6937;
    wire [5:0] _6932;
    wire [5:0] _6933;
    wire [5:0] _6934;
    wire [5:0] _6935;
    wire [5:0] _6926;
    wire [5:0] _6927;
    wire [5:0] _6928;
    wire [5:0] _6929;
    wire [5:0] _6930;
    wire [5:0] _6936;
    wire [5:0] _6938;
    wire [5:0] _6940;
    wire [5:0] _282;
    reg [5:0] g_left;
    wire _2491;
    wire _2492;
    wire _5555;
    wire _5554;
    wire _5556;
    wire _5557;
    wire [31:0] _7040;
    wire _2418;
    wire [31:0] _7041;
    wire [31:0] _7042;
    wire _6951;
    wire _6952;
    wire [4:0] _6947;
    wire _6949;
    wire _6944;
    wire _6946;
    wire _6950;
    wire _6953;
    wire [7:0] _6954;
    wire [7:0] _6955;
    wire [7:0] _283;
    reg [7:0] _6943;
    wire _6966;
    wire _6967;
    wire [4:0] _6962;
    wire _6964;
    wire _6959;
    wire _6961;
    wire _6965;
    wire _6968;
    wire [7:0] _6969;
    wire [7:0] _6970;
    wire [7:0] _284;
    reg [7:0] _6958;
    wire _6981;
    wire _6982;
    wire [4:0] _6977;
    wire _6979;
    wire _6974;
    wire _6976;
    wire _6980;
    wire _6983;
    wire [7:0] _6984;
    wire [7:0] _6985;
    wire [7:0] _285;
    reg [7:0] _6973;
    wire _6996;
    wire _6997;
    wire [4:0] _6992;
    wire _6994;
    wire _6989;
    wire _6991;
    wire _6995;
    wire _6998;
    wire [7:0] _6999;
    wire [7:0] _7000;
    wire [7:0] _286;
    reg [7:0] _6988;
    wire [31:0] _7010;
    wire _7007;
    wire _7008;
    wire [31:0] _7011;
    wire [30:0] _7004;
    wire [31:0] _7006;
    wire [31:0] _7012;
    wire [30:0] _7001;
    wire [31:0] _7003;
    wire [31:0] _7013;
    wire [31:0] _7014;
    wire [31:0] _7015;
    wire [31:0] _7016;
    wire [31:0] _7043;
    wire [31:0] _7045;
    wire [31:0] _7047;
    wire [31:0] _287;
    reg [31:0] g_crc;
    wire _5561;
    wire _5563;
    wire _6221;
    wire _6222;
    wire _7048;
    wire _7049;
    wire _7051;
    wire _7053;
    wire _288;
    reg g_last;
    wire _4429;
    wire _4426;
    wire _4430;
    wire _7055;
    wire _7056;
    wire _7057;
    wire _7059;
    wire _289;
    reg g_prev;
    wire _4423;
    wire _7060;
    wire _7061;
    wire _290;
    reg _4419;
    wire _4415;
    wire _7063;
    wire _7065;
    wire _7067;
    wire _291;
    reg _4413;
    wire _4409;
    wire _4410;
    wire _4414;
    wire _4416;
    wire _4420;
    wire _4408;
    wire _4424;
    wire _4431;
    wire _4432;
    wire _4433;
    wire [15:0] _7078;
    wire [15:0] _7069;
    wire [15:0] _7070;
    wire [15:0] _7071;
    wire [15:0] _7072;
    wire [15:0] _7073;
    wire [15:0] _7079;
    wire [15:0] _7081;
    wire [15:0] _292;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2486;
    wire _2493;
    wire [2:0] _7098;
    wire [2:0] _7099;
    wire [2:0] _7117;
    wire [2:0] _7119;
    wire [2:0] _293;
    reg [2:0] g_run;
    wire _2416;
    wire _7127;
    wire _7128;
    wire [4:0] _7123;
    wire _7125;
    wire _7120;
    wire _7122;
    wire _7126;
    wire _7129;
    wire [7:0] _7130;
    wire [7:0] _7131;
    wire [7:0] _294;
    reg [7:0] _2407;
    wire [1:0] _2408;
    wire _2410;
    wire _2411;
    wire _2417;
    wire _4306;
    wire _4307;
    wire _4310;
    wire _2400;
    wire _2401;
    reg _2397;
    wire _2398;
    wire _2390;
    wire _2389;
    wire _2388;
    wire _2387;
    wire _2386;
    wire _2385;
    wire _2384;
    wire _2383;
    wire [2:0] _2382;
    reg _2391;
    reg _2394;
    wire _2399;
    wire _2381;
    wire _2402;
    wire _2481;
    wire _2356;
    wire _2357;
    wire _2478;
    wire _2477;
    wire _2479;
    wire _2482;
    wire _2483;
    wire _2484;
    wire _2475;
    wire _2474;
    wire _2476;
    wire _2485;
    wire _4338;
    wire _4340;
    wire _7132;
    wire _7133;
    wire _7134;
    wire _7138;
    wire _5967;
    wire _7140;
    wire _5963;
    wire _5961;
    wire _5964;
    wire _5965;
    wire _7142;
    wire _295;
    reg _2662;
    wire _7144;
    wire _296;
    wire _2470;
    wire _2471;
    wire _2472;
    wire _2473;
    wire _6265;
    wire _6264;
    wire _6266;
    wire _6267;
    wire _6269;
    wire [15:0] _7155;
    wire [15:0] _7157;
    wire [15:0] _297;
    reg [15:0] g_ph;
    wire _2352;
    wire _2282;
    wire _2281;
    wire _2280;
    wire _2279;
    wire _2278;
    wire _2277;
    wire _2276;
    wire _2275;
    reg _2283;
    reg _2286;
    wire _2287;
    wire _2306;
    wire _2307;
    wire _2355;
    wire [17:0] _2346;
    wire _2344;
    wire _2345;
    wire [18:0] _2347;
    wire [17:0] _2342;
    wire [14:0] _2333;
    wire [15:0] _2334;
    reg [15:0] _2337;
    wire [18:0] _2339;
    wire _2340;
    wire _2341;
    wire [18:0] _2343;
    wire _2348;
    wire _7158;
    wire _7159;
    wire _7164;
    wire _7166;
    wire _298;
    reg g_hoff;
    wire _2289;
    wire [16:0] _2305;
    wire [18:0] _2311;
    wire _2312;
    wire _2313;
    wire [18:0] _2315;
    wire [17:0] _2270;
    wire [18:0] _2263;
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
    wire [7:0] _299;
    reg [7:0] _2257;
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
    wire [7:0] _300;
    reg [7:0] _2254;
    wire [15:0] _2258;
    wire [14:0] _2259;
    wire [18:0] _2261;
    wire [18:0] _2264;
    reg [18:0] _2267;
    wire _2268;
    wire _2269;
    wire [18:0] _2271;
    wire _2316;
    wire _2330;
    wire _961;
    wire _2249;
    wire _2248;
    wire _2250;
    wire _2331;
    wire _2349;
    wire _2351;
    wire _2377;
    wire _2244;
    wire _2245;
    wire _2241;
    wire _2246;
    wire _2238;
    reg _2235;
    wire _2228;
    wire _2227;
    wire _2226;
    wire _2225;
    wire _2224;
    wire _2223;
    wire _2222;
    wire _2221;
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
    wire [7:0] _301;
    reg [7:0] _2219;
    wire [2:0] _2220;
    reg _2229;
    reg _2232;
    wire _2236;
    wire _2237;
    wire _2239;
    wire _2247;
    wire _2380;
    wire _2403;
    wire [1:0] _2242;
    wire _4393;
    wire _4394;
    wire _2216;
    wire _4390;
    wire _4388;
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
    wire [7:0] _302;
    reg [7:0] _2213;
    wire _2214;
    wire _4386;
    wire _4387;
    wire _4389;
    wire _4391;
    wire _4395;
    wire _4396;
    wire _4399;
    wire [1:0] _7224;
    wire [1:0] _7276;
    wire _2464;
    wire [1:0] _7278;
    wire _6924;
    wire [1:0] _7285;
    wire _4385;
    wire [1:0] _7292;
    wire _4129;
    wire _4130;
    wire [1:0] _7294;
    wire [1:0] _303;
    reg [1:0] g_mode;
    wire _2210;
    wire _2215;
    wire _2404;
    wire _2419;
    wire _2440;
    wire _2453;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2511;
    wire _4122;
    wire _5755;
    wire _7296;
    wire [7:0] _7297;
    wire [7:0] _7298;
    wire [7:0] _304;
    reg [7:0] _1639;
    wire _4123;
    wire _5756;
    wire _305;
    wire _4912;
    wire _4914;
    wire _7299;
    wire [5:0] _7305;
    reg [5:0] _7308;
    wire [5:0] _306;
    wire f_tx_empty;
    wire _4323;
    wire _4324;
    wire _4326;
    wire [7:0] _5980;
    wire [6:0] _7315;
    wire [7:0] _7316;
    wire [6:0] _7313;
    wire [7:0] _7314;
    wire [7:0] _7317;
    wire [7:0] _7318;
    wire [7:0] _7319;
    wire [7:0] _7320;
    wire [7:0] _7321;
    wire [7:0] _7309;
    wire [7:0] _7310;
    wire [7:0] _7311;
    wire [7:0] _7312;
    wire [7:0] _7322;
    wire [7:0] _307;
    reg [7:0] g_byte_0;
    wire [7:0] _5981;
    wire _5982;
    wire [7:0] _5990;
    wire _5975;
    wire [7:0] _5991;
    wire _5992;
    wire [2:0] _7330;
    wire [5:0] _2076;
    wire [5:0] _2072;
    wire _2077;
    wire _2078;
    wire [9:0] _2068;
    wire _2070;
    wire _2071;
    wire _2079;
    wire _2080;
    wire [2:0] _7331;
    wire [2:0] _7332;
    wire [2:0] _7333;
    wire [2:0] _7334;
    wire [2:0] _7324;
    wire [2:0] _7325;
    wire [2:0] _7326;
    wire [2:0] _7327;
    wire [2:0] _7328;
    wire [2:0] _7335;
    wire [2:0] _7337;
    wire [2:0] _308;
    reg [2:0] g_bitpos_0;
    reg _6000;
    wire _5422;
    wire _7348;
    wire _7349;
    wire [4:0] _7344;
    wire _7346;
    wire _7341;
    wire _7343;
    wire _7347;
    wire _7350;
    wire [7:0] _7351;
    wire [7:0] _7352;
    wire [7:0] _309;
    reg [7:0] _7340;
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
    wire [7:0] _310;
    reg [7:0] _7355;
    wire _7378;
    wire _7379;
    wire [4:0] _7374;
    wire _7376;
    wire _7371;
    wire _7373;
    wire _7377;
    wire _7380;
    wire [7:0] _7381;
    wire [7:0] _7382;
    wire [7:0] _311;
    reg [7:0] _7370;
    wire _7393;
    wire _7394;
    wire [4:0] _7389;
    wire _7391;
    wire _7386;
    wire _7388;
    wire _7392;
    wire _7395;
    wire [7:0] _7396;
    wire [7:0] _7397;
    wire [7:0] _312;
    reg [7:0] _7385;
    wire [31:0] _7558;
    wire [30:0] _7551;
    wire [31:0] _7553;
    wire _7544;
    wire _7545;
    wire [31:0] _7547;
    wire [30:0] _7541;
    wire [31:0] _7543;
    wire [31:0] _7548;
    wire _7405;
    wire _7406;
    wire [4:0] _7401;
    wire _7403;
    wire _7398;
    wire _7400;
    wire _7404;
    wire _7407;
    wire [7:0] _7408;
    wire [7:0] _7409;
    wire [7:0] _313;
    reg [7:0] _6163;
    wire [5:0] _6164;
    wire [5:0] _7537;
    wire _7538;
    wire _7539;
    wire [9:0] _7532;
    wire _7534;
    wire _7535;
    wire _7417;
    wire _7418;
    wire [4:0] _7413;
    wire _7415;
    wire _7410;
    wire _7412;
    wire _7416;
    wire _7419;
    wire [7:0] _7420;
    wire [7:0] _7421;
    wire [7:0] _314;
    reg [7:0] _2075;
    wire _5322;
    wire _7531;
    wire _7536;
    wire _7540;
    wire [31:0] _7549;
    wire _2046;
    wire _2067;
    wire [31:0] _7550;
    wire _7432;
    wire _7433;
    wire [4:0] _7428;
    wire _7430;
    wire _7425;
    wire _7427;
    wire _7431;
    wire _7434;
    wire [7:0] _7435;
    wire [7:0] _7436;
    wire [7:0] _315;
    reg [7:0] _7424;
    wire [5:0] _7451;
    wire [5:0] _7446;
    wire [5:0] _7447;
    wire [5:0] _7448;
    wire [5:0] _7449;
    wire [5:0] _7440;
    wire [5:0] _7441;
    wire [5:0] _7442;
    wire [5:0] _7443;
    wire [5:0] _7444;
    wire [5:0] _7450;
    wire [5:0] _7452;
    wire [5:0] _7454;
    wire [5:0] _316;
    reg [5:0] g_left_0;
    wire _2118;
    wire _2119;
    wire _5415;
    wire _5414;
    wire _5416;
    wire _5417;
    wire [31:0] _7554;
    wire _2045;
    wire [31:0] _7555;
    wire [31:0] _7556;
    wire _7465;
    wire _7466;
    wire [4:0] _7461;
    wire _7463;
    wire _7458;
    wire _7460;
    wire _7464;
    wire _7467;
    wire [7:0] _7468;
    wire [7:0] _7469;
    wire [7:0] _317;
    reg [7:0] _7457;
    wire _7480;
    wire _7481;
    wire [4:0] _7476;
    wire _7478;
    wire _7473;
    wire _7475;
    wire _7479;
    wire _7482;
    wire [7:0] _7483;
    wire [7:0] _7484;
    wire [7:0] _318;
    reg [7:0] _7472;
    wire _7495;
    wire _7496;
    wire [4:0] _7491;
    wire _7493;
    wire _7488;
    wire _7490;
    wire _7494;
    wire _7497;
    wire [7:0] _7498;
    wire [7:0] _7499;
    wire [7:0] _319;
    reg [7:0] _7487;
    wire _7510;
    wire _7511;
    wire [4:0] _7506;
    wire _7508;
    wire _7503;
    wire _7505;
    wire _7509;
    wire _7512;
    wire [7:0] _7513;
    wire [7:0] _7514;
    wire [7:0] _320;
    reg [7:0] _7502;
    wire [31:0] _7524;
    wire _7521;
    wire _7522;
    wire [31:0] _7525;
    wire [30:0] _7518;
    wire [31:0] _7520;
    wire [31:0] _7526;
    wire [30:0] _7515;
    wire [31:0] _7517;
    wire [31:0] _7527;
    wire [31:0] _7528;
    wire [31:0] _7529;
    wire [31:0] _7530;
    wire [31:0] _7557;
    wire [31:0] _7559;
    wire [31:0] _7561;
    wire [31:0] _321;
    reg [31:0] g_crc_0;
    wire _5421;
    wire _5423;
    wire _6001;
    wire _6002;
    wire _7562;
    wire _7563;
    wire _7565;
    wire _7567;
    wire _322;
    reg g_last_0;
    wire _4486;
    wire _4483;
    wire _4487;
    wire _7569;
    wire _7570;
    wire _7571;
    wire _7573;
    wire _323;
    reg g_prev_0;
    wire _4480;
    wire _7574;
    wire _7575;
    wire _324;
    reg _4476;
    wire _4472;
    wire _7577;
    wire _7579;
    wire _7581;
    wire _325;
    reg _4470;
    wire _4466;
    wire _4467;
    wire _4471;
    wire _4473;
    wire _4477;
    wire _4465;
    wire _4481;
    wire _4488;
    wire _4489;
    wire _4490;
    wire [15:0] _7592;
    wire [15:0] _7583;
    wire [15:0] _7584;
    wire [15:0] _7585;
    wire [15:0] _7586;
    wire [15:0] _7587;
    wire [15:0] _7593;
    wire [15:0] _7595;
    wire [15:0] _326;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2113;
    wire _2120;
    wire [2:0] _7612;
    wire [2:0] _7613;
    wire [2:0] _7631;
    wire [2:0] _7633;
    wire [2:0] _327;
    reg [2:0] g_run_0;
    wire _2043;
    wire _7641;
    wire _7642;
    wire [4:0] _7637;
    wire _7639;
    wire _7634;
    wire _7636;
    wire _7640;
    wire _7643;
    wire [7:0] _7644;
    wire [7:0] _7645;
    wire [7:0] _328;
    reg [7:0] _2034;
    wire [1:0] _2035;
    wire _2037;
    wire _2038;
    wire _2044;
    wire _4317;
    wire _4318;
    wire _4321;
    wire _2027;
    wire _2028;
    reg _2024;
    wire _2025;
    wire _2017;
    wire _2016;
    wire _2015;
    wire _2014;
    wire _2013;
    wire _2012;
    wire _2011;
    wire _2010;
    wire [2:0] _2009;
    reg _2018;
    reg _2021;
    wire _2026;
    wire _2008;
    wire _2029;
    wire _2108;
    wire _1983;
    wire _1984;
    wire _2105;
    wire _2104;
    wire _2106;
    wire _2109;
    wire _2110;
    wire _2111;
    wire _2102;
    wire _2101;
    wire _2103;
    wire _2112;
    wire _4345;
    wire _4347;
    wire _7646;
    wire _7647;
    wire _7648;
    wire _7652;
    wire _6528;
    wire _7654;
    wire _6541;
    wire _6539;
    wire _6542;
    wire _6543;
    wire _7656;
    wire _329;
    reg _2688;
    wire _7658;
    wire _330;
    wire _2097;
    wire _7666;
    wire _7667;
    wire [4:0] _7662;
    wire _7664;
    wire _7659;
    wire _7661;
    wire _7665;
    wire _7668;
    wire [7:0] _7669;
    wire [7:0] _7670;
    wire [7:0] _331;
    reg [7:0] _2095;
    wire _2096;
    wire _2098;
    wire _2099;
    wire _2100;
    wire _6045;
    wire _6044;
    wire _6046;
    wire _6047;
    wire _6049;
    wire [15:0] _7681;
    wire [15:0] _7683;
    wire [15:0] _332;
    reg [15:0] g_ph_0;
    wire _1979;
    wire _1909;
    wire _1908;
    wire _1907;
    wire _1906;
    wire _1905;
    wire _1904;
    wire _1903;
    wire [7:0] _334;
    reg [7:0] _1901;
    wire _1902;
    reg _1910;
    reg _1913;
    wire _1914;
    wire _1933;
    wire _1934;
    wire _1982;
    wire [17:0] _1973;
    wire _1971;
    wire _1972;
    wire [18:0] _1974;
    wire [17:0] _1969;
    wire [14:0] _1960;
    wire [15:0] _1961;
    reg [15:0] _1964;
    wire [18:0] _1966;
    wire _1967;
    wire _1968;
    wire [18:0] _1970;
    wire _1975;
    wire _7684;
    wire _7685;
    wire _7690;
    wire _7692;
    wire _335;
    reg g_hoff_0;
    wire _1916;
    wire [16:0] _1932;
    wire [18:0] _1938;
    wire _1939;
    wire _1940;
    wire [18:0] _1942;
    wire [17:0] _1894;
    wire [18:0] _1887;
    wire _7700;
    wire _7701;
    wire [4:0] _7696;
    wire _7698;
    wire _7693;
    wire _7695;
    wire _7699;
    wire _7702;
    wire [7:0] _7703;
    wire [7:0] _7704;
    wire [7:0] _336;
    reg [7:0] _1881;
    wire _7712;
    wire _7713;
    wire [4:0] _7708;
    wire _7710;
    wire _7705;
    wire _7707;
    wire _7711;
    wire _7714;
    wire [7:0] _7715;
    wire [7:0] _7716;
    wire [7:0] _337;
    reg [7:0] _1878;
    wire [15:0] _1882;
    wire [14:0] _1883;
    wire [18:0] _1885;
    wire [18:0] _1888;
    reg [18:0] _1891;
    wire _1892;
    wire _1893;
    wire [18:0] _1895;
    wire _1943;
    wire _1957;
    wire _975;
    wire _1873;
    wire _1872;
    wire _1874;
    wire _1958;
    wire _1976;
    wire _1978;
    wire _2004;
    wire [1:0] _1866;
    wire _1868;
    wire _1869;
    wire _1870;
    wire _1862;
    reg _1859;
    wire _1852;
    wire _1851;
    wire _1850;
    wire _1849;
    wire _1848;
    wire _1847;
    wire _1846;
    wire _1845;
    wire _7724;
    wire _7725;
    wire [4:0] _7720;
    wire _7722;
    wire _7717;
    wire _7719;
    wire _7723;
    wire _7726;
    wire [7:0] _7727;
    wire [7:0] _7728;
    wire [7:0] _338;
    reg [7:0] _1843;
    wire [2:0] _1844;
    reg _1853;
    reg _1856;
    wire _1860;
    wire _1861;
    wire _1863;
    wire _1871;
    wire _2007;
    wire _1840;
    wire _2030;
    wire _7736;
    wire _7737;
    wire [4:0] _7732;
    wire _7734;
    wire _7729;
    wire _7731;
    wire _7735;
    wire _7738;
    wire [7:0] _7739;
    wire [7:0] _7740;
    wire [7:0] _339;
    reg [7:0] _1837;
    wire _1838;
    wire _1834;
    wire _1839;
    wire _2031;
    wire [1:0] _7806;
    wire _2091;
    wire [1:0] _7808;
    wire _7438;
    wire [1:0] _7815;
    wire _4442;
    wire [1:0] _7822;
    wire [2:0] _3333;
    wire [2:0] _3332;
    wire [2:0] _3331;
    wire [2:0] _3330;
    reg [2:0] f_w_tx_pin;
    wire _3326;
    wire _3325;
    wire _3324;
    wire _3323;
    reg _3327;
    wire _7741;
    wire _7742;
    wire [2:0] _7744;
    wire [2:0] _340;
    wire _4171;
    wire _4172;
    wire [1:0] _7824;
    wire [1:0] _341;
    reg [1:0] g_mode_0;
    wire _1865;
    wire _2684;
    wire [1:0] _7825;
    wire [1:0] _342;
    wire _7833;
    wire _7834;
    wire [4:0] _7829;
    wire _7831;
    wire _7826;
    wire _7828;
    wire _7832;
    wire _7835;
    wire [7:0] _7836;
    wire _4599;
    wire _4600;
    wire [7:0] _7837;
    wire [7:0] _343;
    reg [7:0] _2468;
    wire _2469;
    wire _2653;
    wire _2657;
    wire _2659;
    wire _2664;
    wire _2669;
    wire f_pkt_tx_req0;
    wire _2673;
    wire f_pkt_g0;
    wire _7838;
    wire _7840;
    wire _7842;
    wire _7844;
    wire _344;
    reg _2147;
    wire _2650;
    wire [2:0] _7848;
    wire [2:0] _7849;
    wire [2:0] _7851;
    wire [2:0] _7852;
    wire [2:0] _345;
    reg [2:0] f_pf_n;
    wire _2153;
    wire _2154;
    wire _2149;
    wire _2155;
    wire f_fetch_rd;
    wire _2157;
    wire _2164;
    wire _2649;
    wire _2651;
    wire _2716;
    wire _2719;
    wire _2721;
    wire _2722;
    wire _2723;
    wire _2724;
    wire _2727;
    wire _7846;
    wire _7854;
    wire _7855;
    wire _346;
    reg f_pf_infl;
    wire _7859;
    wire [127:0] _7860;
    wire [127:0] _347;
    reg [127:0] f_shadow0;
    wire [63:0] _553;
    wire [2:0] _5834;
    wire [2:0] _5833;
    wire [2:0] _5835;
    wire [2:0] _5831;
    wire [2:0] _5830;
    wire [2:0] _5829;
    wire [2:0] _5828;
    reg [2:0] _5832;
    wire [2:0] f_a_rst;
    wire _7861;
    wire _7862;
    wire [15:0] _7878;
    wire [15:0] _7880;
    wire [15:0] _348;
    reg [15:0] _462;
    wire [1:0] _1104;
    reg [15:0] _1105;
    wire _1107;
    wire _1198;
    wire [1:0] _445;
    wire [3:0] _446;
    wire [7:0] _447;
    wire [111:0] _1072;
    wire [7:0] f_chgmask3;
    wire [111:0] _1066;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7887;
    wire [7:0] _7888;
    wire [7:0] _7889;
    wire [7:0] f_watch;
    wire [7:0] _7884;
    wire [7:0] _7885;
    wire [7:0] _7890;
    wire _7881;
    wire _7882;
    wire [7:0] _7891;
    reg [7:0] _7894;
    wire [7:0] f_kept;
    wire [7:0] _448;
    reg [7:0] _442;
    wire [7:0] f_chg_now;
    wire _7896;
    wire [7:0] _7898;
    wire _7895;
    wire [7:0] _7899;
    wire [7:0] _7901;
    wire [7:0] _350;
    reg [7:0] f_changed;
    wire [7:0] _444;
    wire [7:0] f_changed_all;
    wire [7:0] _1098;
    wire _1100;
    wire _1101;
    wire [7:0] f_chgmask1;
    wire _1097;
    wire _1102;
    wire [7:0] _1091;
    wire [7:0] _1089;
    wire [7:0] _352;
    reg [7:0] _423;
    reg [7:0] f_pins_s;
    wire [7:0] _1090;
    wire [7:0] _1092;
    wire _1094;
    wire [111:0] _1060;
    wire f_valid1;
    wire _1095;
    wire _1103;
    wire _1199;
    wire _1209;
    wire _1248;
    wire _1249;
    wire _1253;
    wire f_fire1;
    wire [1:0] _1425;
    wire [1:0] f_winner;
    reg [5:0] _7911;
    wire _7912;
    wire _7913;
    wire [5:0] _7914;
    wire [5:0] _7905;
    wire [5:0] _353;
    reg [5:0] _7904;
    wire [1:0] f_policy;
    wire _7908;
    wire [5:0] _7909;
    wire [5:0] _7910;
    wire [5:0] _7915;
    wire _7906;
    wire [5:0] _7916;
    wire [5:0] _7917;
    wire [5:0] _354;
    reg [5:0] _537;
    wire [5:0] _4736;
    wire _4737;
    wire _4738;
    wire _4739;
    wire _4744;
    wire _4749;
    wire _4754;
    wire _4735;
    wire _4755;
    wire _4782;
    wire _7919;
    wire _5951;
    wire _5952;
    wire _5950;
    wire _5953;
    wire _7921;
    wire _355;
    reg f_pf_on;
    wire _7922;
    wire _7923;
    wire _356;
    reg _525;
    wire [4:0] _7936;
    wire [3:0] _7932;
    wire _7934;
    wire _7929;
    wire _7930;
    wire _7927;
    wire _7925;
    wire _7926;
    wire _7928;
    wire _7931;
    wire _7935;
    wire [4:0] _7937;
    wire [4:0] _357;
    reg [4:0] _507;
    wire _522;
    wire _526;
    wire _520;
    wire _521;
    wire _527;
    wire _531;
    wire _539;
    wire _551;
    wire _3292;
    wire _3293;
    wire f_entry_now;
    wire f_act_en;
    wire _7939;
    wire [15:0] _7955;
    wire [15:0] _7957;
    wire [15:0] _358;
    reg [15:0] f_clk0;
    wire [1:0] _2885;
    reg [15:0] _2886;
    wire [15:0] _2884;
    wire _2887;
    wire [63:0] _513;
    wire _2882;
    wire _2880;
    wire _2881;
    wire _2883;
    wire _2888;
    wire _2893;
    wire _2915;
    wire f_viol_now;
    wire [2:0] _7963;
    wire [2:0] _7966;
    wire _7959;
    wire [2:0] _7967;
    wire _7958;
    wire [2:0] _7972;
    wire [2:0] _7974;
    wire [2:0] _359;
    reg [2:0] f_beat_r;
    wire _477;
    wire f_in_fetch;
    wire _478;
    wire [127:0] _7979;
    wire _7975;
    wire [127:0] _7980;
    wire [127:0] _360;
    reg [127:0] _408;
    wire [511:0] f_rec;
    wire [111:0] _419;
    wire f_valid0;
    wire _433;
    wire _455;
    wire _884;
    wire _998;
    wire _1045;
    wire f_in_eval;
    wire _1046;
    wire _1055;
    wire f_fire0;
    wire _1521;
    wire _1522;
    wire _1636;
    wire [1:0] _8244;
    wire _8229;
    wire [1:0] _8231;
    wire _8227;
    wire [1:0] _8245;
    wire _8226;
    wire [1:0] _8248;
    wire _7983;
    wire _7982;
    wire _7984;
    wire _7985;
    wire _361;
    reg _3290;
    wire [1:0] _8250;
    wire [5:0] _7988;
    wire _7987;
    wire [5:0] _7989;
    wire [5:0] _7990;
    wire [5:0] _362;
    reg [5:0] _3283;
    wire [6:0] _3284;
    wire _3285;
    wire [5:0] _7993;
    wire _7992;
    wire [5:0] _7994;
    wire [5:0] _7995;
    wire [5:0] _363;
    reg [5:0] _3278;
    wire gnd;
    wire [6:0] _3279;
    wire _3280;
    wire _3286;
    wire [7:0] _8002;
    wire [7:0] _8003;
    wire [7:0] _364;
    reg [7:0] _7998;
    wire [7:0] _8010;
    wire [7:0] _8011;
    wire [7:0] _365;
    reg [7:0] _8006;
    wire [7:0] _8018;
    wire [7:0] _8019;
    wire [7:0] _366;
    reg [7:0] _8014;
    wire [7:0] _8026;
    wire [7:0] _8027;
    wire [7:0] _367;
    reg [7:0] _8022;
    wire [31:0] _8215;
    wire [31:0] _8213;
    wire [31:0] _8142;
    wire [30:0] _8140;
    wire [31:0] _8141;
    wire [31:0] _8143;
    wire [30:0] _8137;
    wire [31:0] _8138;
    wire [30:0] _8130;
    wire [31:0] _8131;
    wire [31:0] _8133;
    wire [30:0] _8127;
    wire [31:0] _8128;
    wire [30:0] _8120;
    wire [31:0] _8121;
    wire [31:0] _8123;
    wire [30:0] _8117;
    wire [31:0] _8118;
    wire [30:0] _8110;
    wire [31:0] _8111;
    wire [31:0] _8113;
    wire [30:0] _8107;
    wire [31:0] _8108;
    wire [30:0] _8100;
    wire [31:0] _8101;
    wire [31:0] _8103;
    wire [30:0] _8097;
    wire [31:0] _8098;
    wire [30:0] _8090;
    wire [31:0] _8091;
    wire [31:0] _8093;
    wire [30:0] _8087;
    wire [31:0] _8088;
    wire [30:0] _8080;
    wire [31:0] _8081;
    wire [31:0] _8083;
    wire [30:0] _8077;
    wire [31:0] _8078;
    wire [30:0] _8070;
    wire [31:0] _8071;
    wire [31:0] _8073;
    wire [30:0] _8067;
    wire [31:0] _8068;
    wire [7:0] _8061;
    wire [7:0] _8060;
    wire [7:0] _8059;
    wire [7:0] _8058;
    wire [7:0] _8057;
    wire [7:0] _8056;
    wire [7:0] _8055;
    wire [7:0] _8054;
    wire [7:0] _8053;
    wire [7:0] _8052;
    wire [7:0] _8051;
    wire [7:0] _8050;
    wire [7:0] _8049;
    wire [7:0] _8048;
    wire [7:0] _8047;
    wire [127:0] _369;
    wire [7:0] _8046;
    wire [3:0] _8043;
    wire [3:0] _8045;
    reg [7:0] _8062;
    wire [31:0] _8063;
    wire _8040;
    wire _8041;
    wire [31:0] _8145;
    wire [31:0] _8038;
    wire [31:0] _8146;
    wire [31:0] _370;
    reg [31:0] _8036;
    wire [31:0] _8064;
    wire _8065;
    wire [31:0] _8074;
    wire _8075;
    wire [31:0] _8084;
    wire _8085;
    wire [31:0] _8094;
    wire _8095;
    wire [31:0] _8104;
    wire _8105;
    wire [31:0] _8114;
    wire _8115;
    wire [31:0] _8124;
    wire _8125;
    wire [31:0] _8134;
    wire _8135;
    wire [31:0] _8144;
    wire [31:0] _8214;
    wire f_sw_match;
    wire _8217;
    wire _8219;
    wire _2162;
    wire _2161;
    wire f_store_we;
    wire _8207;
    wire _8208;
    wire _8210;
    wire _8212;
    wire [6:0] _1813;
    wire _8159;
    wire [6:0] _8153;
    wire [6:0] _8154;
    wire [6:0] _8155;
    wire [6:0] _371;
    reg [6:0] _8149;
    wire _8157;
    wire _8160;
    wire [6:0] _8162;
    wire [6:0] _8163;
    wire [6:0] _372;
    reg [6:0] _1815;
    wire [12:0] _1817;
    wire [12:0] _8166;
    wire [12:0] _8167;
    wire [12:0] _8165;
    wire [12:0] _8168;
    wire [12:0] _373;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8203;
    wire [3:0] _8150;
    wire _8152;
    wire _8171;
    wire _8172;
    wire _374;
    reg _4525;
    wire f_spec_we;
    wire [3:0] _7999;
    wire _8001;
    wire _8175;
    wire [3:0] _8007;
    wire _8009;
    wire _8177;
    wire [3:0] _8015;
    wire _8017;
    wire _8179;
    wire [3:0] _8023;
    wire _8025;
    wire _8181;
    wire _4367;
    wire _4364;
    wire _4365;
    wire _4362;
    wire _4363;
    wire _4366;
    wire _4368;
    wire _8182;
    wire _375;
    reg _8197;
    wire [3:0] _2732;
    wire _2734;
    wire _8185;
    wire _1788;
    wire _1789;
    wire _8186;
    wire _376;
    reg _2160;
    wire _8194;
    wire _8198;
    wire _8199;
    wire _8200;
    wire _8205;
    wire _8032;
    wire _8189;
    wire _8188;
    wire _8190;
    wire _8191;
    wire _377;
    reg _8030;
    wire _8031;
    wire _8033;
    wire _8193;
    wire _8206;
    wire _378;
    reg f_sweeping;
    wire _8220;
    wire _379;
    reg f_image_valid;
    wire _8223;
    wire [3:0] _4267;
    wire _8222;
    wire _8224;
    wire _4263;
    wire _4264;
    wire _4260;
    wire _4261;
    wire _4258;
    wire _1685;
    wire _1680;
    wire _1686;
    wire _4259;
    wire _4262;
    wire _4265;
    wire _8225;
    wire _380;
    reg _3271;
    wire _3275;
    wire _3287;
    wire [1:0] _8252;
    wire [1:0] _381;
    reg [1:0] _403;
    wire _1753;
    wire _2875;
    wire _382;
    wire [7:0] _8319;
    wire [3:0] _8316;
    reg [7:0] _8333;
    wire _8315;
    wire [7:0] _8351;
    wire _8314;
    wire [7:0] _8374;
    wire _8312;
    wire [12:0] _8271;
    wire [15:0] _8273;
    wire [15:0] _8270;
    wire [2:0] _8265;
    wire _8267;
    wire _8264;
    wire _8268;
    wire [15:0] _8274;
    wire [7:0] _8260;
    wire [15:0] _8261;
    wire [7:0] _8257;
    wire [15:0] _8258;
    wire _8256;
    wire [15:0] _8259;
    wire _8254;
    wire [15:0] _8262;
    wire [15:0] _8275;
    wire [15:0] _8276;
    wire [15:0] _383;
    reg [15:0] _1773;
    wire _8311;
    wire _8313;
    wire [7:0] _8404;
    wire [2:0] _1687;
    reg [7:0] _8428;
    wire _385;
    reg _1699;
    reg _1702;
    wire [6:0] _8277;
    wire [6:0] _8278;
    wire [6:0] _386;
    reg [6:0] _1696;
    wire [7:0] _1703;
    wire _8284;
    wire [7:0] _8285;
    wire [7:0] _8286;
    wire [7:0] _8288;
    wire [7:0] _387;
    reg [7:0] _1683;
    wire _1684;
    wire [1:0] _8293;
    wire _8290;
    wire _8291;
    wire [1:0] _8294;
    wire _1673;
    wire _1674;
    wire [1:0] _8295;
    wire [1:0] _8297;
    wire [1:0] _388;
    reg [1:0] _1677;
    wire _1679;
    wire _8309;
    wire [7:0] _8429;
    wire [6:0] _8306;
    wire [7:0] _8308;
    wire [2:0] _8299;
    wire _1667;
    wire _1663;
    wire _1668;
    wire [2:0] _8300;
    wire [2:0] _8302;
    wire [2:0] _389;
    reg [2:0] _1671;
    wire _4508;
    wire [7:0] _8430;
    reg _1666;
    wire _391;
    reg _1659;
    reg _1662;
    wire _4501;
    wire _4502;
    wire _4503;
    wire [7:0] _8431;
    wire _8281;
    reg _8280;
    wire _8282;
    wire [7:0] _8435;
    wire [7:0] _392;
    reg [7:0] _8305;
    wire _8436;
    wire vdd;
    wire _394;
    wire _396;
    wire _398;
    reg _1653;
    reg _1655;
    wire _1656;
    wire _8437;
    assign _1743 = _41[11:0];
    assign _1740 = _1733 < _1730;
    assign _1741 = _1715 & _1740;
    assign _1742 = _1741 ? _1730 : _1733;
    assign _1744 = _1742 < _1743;
    assign _1745 = _1744 ? _1743 : _1742;
    assign _1746 = _1726 ? _1742 : _1745;
    assign _1732 = 12'b000000000000;
    assign _1514 = 12'b111111111111;
    assign _1511 = _1509[11:0];
    assign _1508 = 13'b0000000000000;
    assign _1505 = 10'b0000000000;
    assign _1506 = { _1505,
                     _1502 };
    assign _1507 = _1498 - _1506;
    assign _1501 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1481 = f_adjage0;
        1:
            _1481 = f_adjage1;
        2:
            _1481 = f_adjage2;
        default:
            _1481 = f_adjage3;
        endcase
    end
    assign _1 = _1481;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1502 <= _1501;
        else
            _1502 <= _1;
    end
    assign _1503 = { _1505,
                     _1502 };
    assign _1488 = 13'b1111111111111;
    assign _1487 = _1485[12:0];
    assign _1482 = 16'b0001111111111111;
    assign _1486 = _1482 < _1485;
    assign _1489 = _1486 ? _1488 : _1487;
    assign _2 = _1489;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1498 <= _1508;
        else
            _1498 <= _2;
    end
    assign _1504 = _1498 < _1503;
    assign _1509 = _1504 ? _1508 : _1507;
    assign _1495 = 13'b0111111111111;
    assign _1510 = _1495 < _1509;
    assign _1513 = _1510 ? _1514 : _1511;
    assign _1493 = 1'b0;
    assign _1490 = 16'b1111111111111111;
    assign _1491 = _1485 == _1490;
    assign _3 = _1491;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1494 <= _1493;
        else
            _1494 <= _3;
    end
    assign _1515 = _1494 ? _1514 : _1513;
    assign _4 = _1515;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1733 <= _1732;
        else
            _1733 <= _4;
    end
    assign _1518 = _1485[11:0];
    always @* begin
        case (f_winner)
        0:
            _1484 = _456;
        1:
            _1484 = _1104;
        2:
            _1484 = _1270;
        default:
            _1484 = _1483;
        endcase
    end
    always @* begin
        case (_1484)
        0:
            _1485 = f_clk0;
        1:
            _1485 = _462;
        2:
            _1485 = _465;
        default:
            _1485 = _465;
        endcase
    end
    assign _1516 = 16'b0000111111111111;
    assign _1517 = _1516 < _1485;
    assign _1520 = _1517 ? _1514 : _1518;
    assign _5 = _1520;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1730 <= _1732;
        else
            _1730 <= _5;
    end
    assign _1734 = _1730 < _1733;
    assign _1735 = _1715 & _1734;
    assign _1736 = _1735 ? _1730 : _1733;
    assign _1727 = _41[23:12];
    assign _1737 = _1727 < _1736;
    assign _1738 = _1737 ? _1727 : _1736;
    assign _1725 = 8'b00000000;
    assign _1726 = _1710 == _1725;
    assign _1739 = _1726 ? _1736 : _1738;
    assign _1723 = 8'b11111111;
    assign _1722 = _1720[7:0];
    assign _1717 = 2'b10;
    assign _1716 = 2'b01;
    assign _1650 = _1646 == _1649;
    assign _1645 = _1641 & _1644;
    assign _1651 = _1645 & _1650;
    assign _6 = _1651;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1715 <= _1493;
        else
            _1715 <= _6;
    end
    assign _1718 = _1715 ? _1717 : _1716;
    assign _1712 = 7'b0000000;
    assign _1719 = { _1712,
                     _1718 };
    assign _1710 = _41[31:24];
    assign _1711 = { gnd,
                     _1710 };
    assign _1720 = _1711 + _1719;
    assign _1721 = _1720[8:8];
    assign _1724 = _1721 ? _1723 : _1722;
    assign _1747 = { _1724,
                     _1739,
                     _1746 };
    assign _1692 = 32'b00000000000000000000000000000000;
    assign _1704 = _1693[31:8];
    assign _1705 = { _1703,
                     _1704 };
    assign _1706 = _1690 ? _1705 : _1693;
    assign _7 = _1706;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1693 <= _1692;
        else
            _1693 <= _7;
    end
    assign _1748 = _1709 ? _1747 : _1693;
    assign _1764 = _1709 | f_host_cov_we;
    assign _1762 = ~ f_sweeping;
    assign _1757 = ~ _1644;
    assign _1755 = ~ _1709;
    assign _1754 = _1751 & _1753;
    assign _1756 = _1754 & _1755;
    assign _1758 = _1756 & _1757;
    assign f_host_cov_we = _1758 & _1762;
    assign _1766 = ~ f_host_cov_we;
    assign _1765 = ~ _1709;
    assign _1767 = _1765 & _1766;
    assign _11 = _1649;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1785 <= _1725;
        else
            _1785 <= _11;
    end
    assign _1777 = _1773[9:2];
    assign _1778 = _1776 ? _1777 : _1770;
    assign _1779 = _1690 ? _1778 : _1770;
    assign _12 = _1779;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1770 <= _1725;
        else
            _1770 <= _12;
    end
    assign _1780 = _1773[9:2];
    assign _1781 = _1751 ? _1770 : _1780;
    assign _1782 = _1644 ? _1649 : _1781;
    assign _1786 = _1709 ? _1785 : _1782;
    assign _1791 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1793 = _1792[127:8];
    assign _1794 = { _1703,
                     _1793 };
    assign _1795 = _1789 ? _1794 : _1792;
    assign _14 = _1795;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1792 <= _1791;
        else
            _1792 <= _14;
    end
    assign _2643 = _369[7:0];
    assign _2641 = 4'b0000;
    assign _2640 = _2563[3:0];
    assign _2642 = _2640 == _2641;
    assign _2644 = _2642 ? _2568 : _2643;
    assign _2638 = _369[15:8];
    assign _2636 = 4'b0001;
    assign _2635 = _2563[3:0];
    assign _2637 = _2635 == _2636;
    assign _2639 = _2637 ? _2568 : _2638;
    assign _2633 = _369[23:16];
    assign _2631 = 4'b0010;
    assign _2630 = _2563[3:0];
    assign _2632 = _2630 == _2631;
    assign _2634 = _2632 ? _2568 : _2633;
    assign _2628 = _369[31:24];
    assign _2626 = 4'b0011;
    assign _2625 = _2563[3:0];
    assign _2627 = _2625 == _2626;
    assign _2629 = _2627 ? _2568 : _2628;
    assign _2623 = _369[39:32];
    assign _2621 = 4'b0100;
    assign _2620 = _2563[3:0];
    assign _2622 = _2620 == _2621;
    assign _2624 = _2622 ? _2568 : _2623;
    assign _2618 = _369[47:40];
    assign _2616 = 4'b0101;
    assign _2615 = _2563[3:0];
    assign _2617 = _2615 == _2616;
    assign _2619 = _2617 ? _2568 : _2618;
    assign _2613 = _369[55:48];
    assign _2611 = 4'b0110;
    assign _2610 = _2563[3:0];
    assign _2612 = _2610 == _2611;
    assign _2614 = _2612 ? _2568 : _2613;
    assign _2608 = _369[63:56];
    assign _2606 = 4'b0111;
    assign _2605 = _2563[3:0];
    assign _2607 = _2605 == _2606;
    assign _2609 = _2607 ? _2568 : _2608;
    assign _2603 = _369[71:64];
    assign _2601 = 4'b1000;
    assign _2600 = _2563[3:0];
    assign _2602 = _2600 == _2601;
    assign _2604 = _2602 ? _2568 : _2603;
    assign _2598 = _369[79:72];
    assign _2596 = 4'b1001;
    assign _2595 = _2563[3:0];
    assign _2597 = _2595 == _2596;
    assign _2599 = _2597 ? _2568 : _2598;
    assign _2593 = _369[87:80];
    assign _2591 = 4'b1010;
    assign _2590 = _2563[3:0];
    assign _2592 = _2590 == _2591;
    assign _2594 = _2592 ? _2568 : _2593;
    assign _2588 = _369[95:88];
    assign _2586 = 4'b1011;
    assign _2585 = _2563[3:0];
    assign _2587 = _2585 == _2586;
    assign _2589 = _2587 ? _2568 : _2588;
    assign _2583 = _369[103:96];
    assign _2581 = 4'b1100;
    assign _2580 = _2563[3:0];
    assign _2582 = _2580 == _2581;
    assign _2584 = _2582 ? _2568 : _2583;
    assign _2578 = _369[111:104];
    assign _2576 = 4'b1101;
    assign _2575 = _2563[3:0];
    assign _2577 = _2575 == _2576;
    assign _2579 = _2577 ? _2568 : _2578;
    assign _2573 = _369[119:112];
    assign _2571 = 4'b1110;
    assign _2570 = _2563[3:0];
    assign _2572 = _2570 == _2571;
    assign _2574 = _2572 ? _2568 : _2573;
    assign _1802 = _1798 ? _1703 : _1801;
    assign _15 = _1802;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1801 <= _1725;
        else
            _1801 <= _15;
    end
    assign _1829 = _1825 ? _1801 : _1828;
    assign _16 = _1829;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1828 <= _1725;
        else
            _1828 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2205 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2205;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wd1 <= _1725;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2553 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2553;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wd0 <= _1725;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_2169)
        0:
            _2568 = f_pkt_wd0;
        1:
            _2568 = f_pkt_wd1;
        2:
            _2568 = _1828;
        default:
            _2568 = _1828;
        endcase
    end
    assign _2567 = _369[127:120];
    assign _2565 = 4'b1111;
    assign _2564 = _2563[3:0];
    assign _2566 = _2564 == _2565;
    assign _2569 = _2566 ? _2568 : _2567;
    assign _2645 = { _2569,
                     _2574,
                     _2579,
                     _2584,
                     _2589,
                     _2594,
                     _2599,
                     _2604,
                     _2609,
                     _2614,
                     _2619,
                     _2624,
                     _2629,
                     _2634,
                     _2639,
                     _2644 };
    assign _2646 = f_store_we ? _1792 : _2645;
    assign _2647 = f_store_we | f_rmw_go;
    assign _2701 = f_pkt_g0 | f_pkt_g1;
    assign _2712 = _2701 | f_pkt_gh;
    assign _2648 = f_fetch_rd | f_sweeping;
    assign _2713 = _2648 | _2712;
    assign _2728 = _2713 | _2727;
    assign _2756 = f_pf_n[1:0];
    assign _2755 = f_beat_r[1:0];
    assign _2757 = _539 ? _2756 : _2755;
    assign f_beat = { gnd,
                      _2757 };
    assign _2759 = f_beat[1:0];
    assign _2760 = { _537,
                     _2759 };
    assign _2753 = f_sw_cnt[11:4];
    assign _2735 = _1773[11:4];
    assign _2736 = _2734 ? _2735 : _2731;
    assign _2737 = _1789 ? _2736 : _2731;
    assign _24 = _2737;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2731 <= _1725;
        else
            _2731 <= _24;
    end
    assign _2746 = f_pf_n[1:0];
    assign _2747 = { f_pf_loc,
                     _2746 };
    assign _2745 = _2744[11:4];
    assign _2748 = _2727 ? _2747 : _2745;
    assign _2749 = f_store_we ? _2731 : _2748;
    assign _2754 = f_sweeping ? _2753 : _2749;
    assign _2761 = f_fetch_rd ? _2760 : _2754;
    assign _2858 = _2767 & _2857;
    assign _2859 = ~ _2858;
    assign _2860 = f_poe & _2859;
    assign _2861 = ~ _2767;
    assign _2862 = _2857 & _2861;
    assign _2913 = { _2906,
                     _2909,
                     _2912 };
    assign _2879 = { _2872,
                     _2874,
                     _2875,
                     _2878 };
    assign _2865 = _537[5:4];
    assign _2869 = { _2865,
                     _2868 };
    assign _2864 = _537[3:0];
    assign _2863 = _1639[5:4];
    always @* begin
        case (_2863)
        0:
            _2914 = _2864;
        1:
            _2914 = _2869;
        2:
            _2914 = _2879;
        default:
            _2914 = _2913;
        endcase
    end
    assign _8433 = ~ _118;
    assign _8432 = ~ _119;
    assign _8434 = { _382,
                     _129,
                     _127,
                     _120,
                     _8432,
                     _8433,
                     _117,
                     _116 };
    assign _2975 = _2951 ? _2974 : _2954;
    assign _32 = _2975;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2954 <= _1725;
        else
            _2954 <= _32;
    end
    assign _33 = _2954;
    assign _8427 = _6427 ? _1725 : _33;
    assign _3190 = 5'b11111;
    assign _3191 = _34 == _3190;
    assign _3192 = _2979 & _3191;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3193 <= _1725;
        else
            if (_3192)
                _3193 <= _266;
    end
    assign _3184 = 5'b11110;
    assign _3185 = _34 == _3184;
    assign _3186 = _2979 & _3185;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3187 <= _1725;
        else
            if (_3186)
                _3187 <= _266;
    end
    assign _3178 = 5'b11101;
    assign _3179 = _34 == _3178;
    assign _3180 = _2979 & _3179;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3181 <= _1725;
        else
            if (_3180)
                _3181 <= _266;
    end
    assign _3172 = 5'b11100;
    assign _3173 = _34 == _3172;
    assign _3174 = _2979 & _3173;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3175 <= _1725;
        else
            if (_3174)
                _3175 <= _266;
    end
    assign _3166 = 5'b11011;
    assign _3167 = _34 == _3166;
    assign _3168 = _2979 & _3167;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3169 <= _1725;
        else
            if (_3168)
                _3169 <= _266;
    end
    assign _3160 = 5'b11010;
    assign _3161 = _34 == _3160;
    assign _3162 = _2979 & _3161;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3163 <= _1725;
        else
            if (_3162)
                _3163 <= _266;
    end
    assign _3154 = 5'b11001;
    assign _3155 = _34 == _3154;
    assign _3156 = _2979 & _3155;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3157 <= _1725;
        else
            if (_3156)
                _3157 <= _266;
    end
    assign _3148 = 5'b11000;
    assign _3149 = _34 == _3148;
    assign _3150 = _2979 & _3149;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3151 <= _1725;
        else
            if (_3150)
                _3151 <= _266;
    end
    assign _3142 = 5'b10111;
    assign _3143 = _34 == _3142;
    assign _3144 = _2979 & _3143;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3145 <= _1725;
        else
            if (_3144)
                _3145 <= _266;
    end
    assign _3136 = 5'b10110;
    assign _3137 = _34 == _3136;
    assign _3138 = _2979 & _3137;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3139 <= _1725;
        else
            if (_3138)
                _3139 <= _266;
    end
    assign _3130 = 5'b10101;
    assign _3131 = _34 == _3130;
    assign _3132 = _2979 & _3131;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3133 <= _1725;
        else
            if (_3132)
                _3133 <= _266;
    end
    assign _3124 = 5'b10100;
    assign _3125 = _34 == _3124;
    assign _3126 = _2979 & _3125;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3127 <= _1725;
        else
            if (_3126)
                _3127 <= _266;
    end
    assign _3118 = 5'b10011;
    assign _3119 = _34 == _3118;
    assign _3120 = _2979 & _3119;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3121 <= _1725;
        else
            if (_3120)
                _3121 <= _266;
    end
    assign _3112 = 5'b10010;
    assign _3113 = _34 == _3112;
    assign _3114 = _2979 & _3113;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3115 <= _1725;
        else
            if (_3114)
                _3115 <= _266;
    end
    assign _3106 = 5'b10001;
    assign _3107 = _34 == _3106;
    assign _3108 = _2979 & _3107;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3109 <= _1725;
        else
            if (_3108)
                _3109 <= _266;
    end
    assign _3100 = 5'b10000;
    assign _3101 = _34 == _3100;
    assign _3102 = _2979 & _3101;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3103 <= _1725;
        else
            if (_3102)
                _3103 <= _266;
    end
    assign _3094 = 5'b01111;
    assign _3095 = _34 == _3094;
    assign _3096 = _2979 & _3095;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3097 <= _1725;
        else
            if (_3096)
                _3097 <= _266;
    end
    assign _3088 = 5'b01110;
    assign _3089 = _34 == _3088;
    assign _3090 = _2979 & _3089;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3091 <= _1725;
        else
            if (_3090)
                _3091 <= _266;
    end
    assign _3082 = 5'b01101;
    assign _3083 = _34 == _3082;
    assign _3084 = _2979 & _3083;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3085 <= _1725;
        else
            if (_3084)
                _3085 <= _266;
    end
    assign _3076 = 5'b01100;
    assign _3077 = _34 == _3076;
    assign _3078 = _2979 & _3077;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3079 <= _1725;
        else
            if (_3078)
                _3079 <= _266;
    end
    assign _3070 = 5'b01011;
    assign _3071 = _34 == _3070;
    assign _3072 = _2979 & _3071;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3073 <= _1725;
        else
            if (_3072)
                _3073 <= _266;
    end
    assign _3064 = 5'b01010;
    assign _3065 = _34 == _3064;
    assign _3066 = _2979 & _3065;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3067 <= _1725;
        else
            if (_3066)
                _3067 <= _266;
    end
    assign _3058 = 5'b01001;
    assign _3059 = _34 == _3058;
    assign _3060 = _2979 & _3059;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3061 <= _1725;
        else
            if (_3060)
                _3061 <= _266;
    end
    assign _3052 = 5'b01000;
    assign _3053 = _34 == _3052;
    assign _3054 = _2979 & _3053;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3055 <= _1725;
        else
            if (_3054)
                _3055 <= _266;
    end
    assign _3046 = 5'b00111;
    assign _3047 = _34 == _3046;
    assign _3048 = _2979 & _3047;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3049 <= _1725;
        else
            if (_3048)
                _3049 <= _266;
    end
    assign _3040 = 5'b00110;
    assign _3041 = _34 == _3040;
    assign _3042 = _2979 & _3041;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3043 <= _1725;
        else
            if (_3042)
                _3043 <= _266;
    end
    assign _3034 = 5'b00101;
    assign _3035 = _34 == _3034;
    assign _3036 = _2979 & _3035;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3037 <= _1725;
        else
            if (_3036)
                _3037 <= _266;
    end
    assign _3028 = 5'b00100;
    assign _3029 = _34 == _3028;
    assign _3030 = _2979 & _3029;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3031 <= _1725;
        else
            if (_3030)
                _3031 <= _266;
    end
    assign _3022 = 5'b00011;
    assign _3023 = _34 == _3022;
    assign _3024 = _2979 & _3023;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3025 <= _1725;
        else
            if (_3024)
                _3025 <= _266;
    end
    assign _3016 = 5'b00010;
    assign _3017 = _34 == _3016;
    assign _3018 = _2979 & _3017;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3019 <= _1725;
        else
            if (_3018)
                _3019 <= _266;
    end
    assign _3010 = 5'b00001;
    assign _3011 = _34 == _3010;
    assign _3012 = _2979 & _3011;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3013 <= _1725;
        else
            if (_3012)
                _3013 <= _266;
    end
    assign _3004 = 5'b00000;
    assign _2986 = f_rx_rc[4:0];
    assign _2987 = _2985 + _2986;
    assign _2981 = _34 + _3010;
    assign _2982 = _2979 ? _2981 : _34;
    assign _2988 = _263 ? _2987 : _2982;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2991 <= _3004;
        else
            _2991 <= _2988;
    end
    assign _34 = _2991;
    assign _3005 = _34 == _3004;
    assign _3006 = _2979 & _3005;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3007 <= _1725;
        else
            if (_3006)
                _3007 <= _266;
    end
    assign _3000 = _2985 + _3010;
    assign _3001 = _2998 ? _3000 : _2985;
    assign _35 = _3001;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2985 <= _3004;
        else
            _2985 <= _35;
    end
    always @* begin
        case (_2985)
        0:
            _3194 = _3007;
        1:
            _3194 = _3013;
        2:
            _3194 = _3019;
        3:
            _3194 = _3025;
        4:
            _3194 = _3031;
        5:
            _3194 = _3037;
        6:
            _3194 = _3043;
        7:
            _3194 = _3049;
        8:
            _3194 = _3055;
        9:
            _3194 = _3061;
        10:
            _3194 = _3067;
        11:
            _3194 = _3073;
        12:
            _3194 = _3079;
        13:
            _3194 = _3085;
        14:
            _3194 = _3091;
        15:
            _3194 = _3097;
        16:
            _3194 = _3103;
        17:
            _3194 = _3109;
        18:
            _3194 = _3115;
        19:
            _3194 = _3121;
        20:
            _3194 = _3127;
        21:
            _3194 = _3133;
        22:
            _3194 = _3139;
        23:
            _3194 = _3145;
        24:
            _3194 = _3151;
        25:
            _3194 = _3157;
        26:
            _3194 = _3163;
        27:
            _3194 = _3169;
        28:
            _3194 = _3175;
        29:
            _3194 = _3181;
        30:
            _3194 = _3187;
        default:
            _3194 = _3193;
        endcase
    end
    assign _36 = _3194;
    assign _8424 = _119 ? _1725 : _36;
    assign _8418 = _39[47:40];
    assign _8417 = _39[39:32];
    assign _8416 = _39[31:24];
    assign _8415 = _39[23:16];
    assign _8414 = _39[15:8];
    assign _3260 = 3'b111;
    assign _3261 = _3201 == _3260;
    assign _3262 = _3198 & _3261;
    assign _3259 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3263 <= _3259;
        else
            if (_3262)
                _3263 <= _65;
    end
    assign _3254 = 3'b110;
    assign _3255 = _3201 == _3254;
    assign _3256 = _3198 & _3255;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3257 <= _3259;
        else
            if (_3256)
                _3257 <= _65;
    end
    assign _3248 = 3'b101;
    assign _3249 = _3201 == _3248;
    assign _3250 = _3198 & _3249;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3251 <= _3259;
        else
            if (_3250)
                _3251 <= _65;
    end
    assign _3242 = 3'b100;
    assign _3243 = _3201 == _3242;
    assign _3244 = _3198 & _3243;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3245 <= _3259;
        else
            if (_3244)
                _3245 <= _65;
    end
    assign _3236 = 3'b011;
    assign _3237 = _3201 == _3236;
    assign _3238 = _3198 & _3237;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3239 <= _3259;
        else
            if (_3238)
                _3239 <= _65;
    end
    assign _3230 = 3'b010;
    assign _3231 = _3201 == _3230;
    assign _3232 = _3198 & _3231;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3233 <= _3259;
        else
            if (_3232)
                _3233 <= _65;
    end
    assign _3224 = 3'b001;
    assign _3225 = _3201 == _3224;
    assign _3226 = _3198 & _3225;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3227 <= _3259;
        else
            if (_3226)
                _3227 <= _65;
    end
    assign _3203 = _3201 + _3224;
    assign _3204 = _3198 ? _3203 : _3201;
    assign _37 = _3204;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3201 <= _1501;
        else
            _3201 <= _37;
    end
    assign _3219 = _3201 == _1501;
    assign _3220 = _3198 & _3219;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3221 <= _3259;
        else
            if (_3220)
                _3221 <= _65;
    end
    assign _3214 = _3212 + _3224;
    assign _3215 = _3209 ? _3214 : _3212;
    assign _38 = _3215;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3212 <= _1501;
        else
            _3212 <= _38;
    end
    always @* begin
        case (_3212)
        0:
            _3264 = _3221;
        1:
            _3264 = _3227;
        2:
            _3264 = _3233;
        3:
            _3264 = _3239;
        4:
            _3264 = _3245;
        5:
            _3264 = _3251;
        6:
            _3264 = _3257;
        default:
            _3264 = _3263;
        endcase
    end
    assign _39 = _3264;
    assign _8413 = _39[7:0];
    assign _8412 = _1773[2:0];
    always @* begin
        case (_8412)
        0:
            _8419 = _8413;
        1:
            _8419 = _8414;
        2:
            _8419 = _8415;
        3:
            _8419 = _8416;
        4:
            _8419 = _8417;
        default:
            _8419 = _8418;
        endcase
    end
    assign _8421 = _118 ? _1725 : _8419;
    assign _8410 = _42[31:24];
    assign _8409 = _42[23:16];
    assign _8408 = _42[15:8];
    assign _41 = ram_cov_rdata;
    assign _3265 = ~ f_sweeping;
    assign _3266 = _1753 & _3265;
    assign _3268 = _3266 ? _41 : _1692;
    assign _42 = _3268;
    assign _8407 = _42[7:0];
    assign _8406 = _1773[1:0];
    always @* begin
        case (_8406)
        0:
            _8411 = _8407;
        1:
            _8411 = _8408;
        2:
            _8411 = _8409;
        default:
            _8411 = _8410;
        endcase
    end
    assign _3453 = f_poe == _1725;
    assign _3454 = ~ _3453;
    assign _3451 = _1001 == _1716;
    assign _3455 = _3451 & _3454;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3445 <= _1725;
        else
            _3445 <= _2767;
    end
    assign _3436 = _2767 & _45;
    assign _3437 = ~ _3436;
    assign _3317 = _553[23:16];
    assign _3316 = _513[23:16];
    assign _3318 = _539 ? _3317 : _3316;
    assign _3314 = _1072[86:79];
    assign _3313 = _1066[86:79];
    assign _3312 = _1060[86:79];
    assign _3311 = _419[86:79];
    always @* begin
        case (f_winner)
        0:
            _3315 = _3311;
        1:
            _3315 = _3312;
        2:
            _3315 = _3313;
        default:
            _3315 = _3314;
        endcase
    end
    assign _3319 = f_entry_now ? _3318 : _3315;
    assign _3320 = _3319 & f_a_mask;
    assign _3309 = ~ f_a_mask;
    assign _3310 = f_poe & _3309;
    assign _3321 = _3310 | _3320;
    assign _3371 = _3321 | _3370;
    assign _3372 = _3299 ? _3371 : f_poe;
    assign _3374 = _3290 ? _1725 : _3372;
    assign _3376 = _3287 ? _1725 : _3374;
    assign _43 = _3376;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_poe <= _1725;
        else
            f_poe <= _43;
    end
    assign _3438 = f_poe & _3437;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3441 <= _1725;
        else
            _3441 <= _3438;
    end
    assign _3431 = ~ _2767;
    assign _2855 = f_lane1_out & _2849;
    assign _2854 = ~ f_lane1_out;
    assign _2852 = ~ f_lane0_out;
    assign _2853 = _2852 & _2849;
    assign _2851 = f_lane0_out & _2849;
    assign _2850 = ~ f_lane0_out;
    assign _2849 = f_pout[0:0];
    assign _2848 = _2777[2:0];
    always @* begin
        case (_2848)
        0:
            _2856 = _2849;
        1:
            _2856 = f_lane0_out;
        2:
            _2856 = _2850;
        3:
            _2856 = _2851;
        4:
            _2856 = _2853;
        5:
            _2856 = f_lane1_out;
        6:
            _2856 = _2854;
        default:
            _2856 = _2855;
        endcase
    end
    assign _2846 = f_lane1_out & _2840;
    assign _2845 = ~ f_lane1_out;
    assign _2843 = ~ f_lane0_out;
    assign _2844 = _2843 & _2840;
    assign _2842 = f_lane0_out & _2840;
    assign _2841 = ~ f_lane0_out;
    assign _2840 = f_pout[1:1];
    assign _2839 = _2777[5:3];
    always @* begin
        case (_2839)
        0:
            _2847 = _2840;
        1:
            _2847 = f_lane0_out;
        2:
            _2847 = _2841;
        3:
            _2847 = _2842;
        4:
            _2847 = _2844;
        5:
            _2847 = f_lane1_out;
        6:
            _2847 = _2845;
        default:
            _2847 = _2846;
        endcase
    end
    assign _2837 = f_lane1_out & _2831;
    assign _2836 = ~ f_lane1_out;
    assign _2834 = ~ f_lane0_out;
    assign _2835 = _2834 & _2831;
    assign _2833 = f_lane0_out & _2831;
    assign _2832 = ~ f_lane0_out;
    assign _2831 = f_pout[2:2];
    assign _2830 = _2777[8:6];
    always @* begin
        case (_2830)
        0:
            _2838 = _2831;
        1:
            _2838 = f_lane0_out;
        2:
            _2838 = _2832;
        3:
            _2838 = _2833;
        4:
            _2838 = _2835;
        5:
            _2838 = f_lane1_out;
        6:
            _2838 = _2836;
        default:
            _2838 = _2837;
        endcase
    end
    assign _2828 = f_lane1_out & _2822;
    assign _2827 = ~ f_lane1_out;
    assign _2825 = ~ f_lane0_out;
    assign _2826 = _2825 & _2822;
    assign _2824 = f_lane0_out & _2822;
    assign _2823 = ~ f_lane0_out;
    assign _2822 = f_pout[3:3];
    assign _2821 = _2777[11:9];
    always @* begin
        case (_2821)
        0:
            _2829 = _2822;
        1:
            _2829 = f_lane0_out;
        2:
            _2829 = _2823;
        3:
            _2829 = _2824;
        4:
            _2829 = _2826;
        5:
            _2829 = f_lane1_out;
        6:
            _2829 = _2827;
        default:
            _2829 = _2828;
        endcase
    end
    assign _2819 = f_lane1_out & _2813;
    assign _2818 = ~ f_lane1_out;
    assign _2816 = ~ f_lane0_out;
    assign _2817 = _2816 & _2813;
    assign _2815 = f_lane0_out & _2813;
    assign _2814 = ~ f_lane0_out;
    assign _2813 = f_pout[4:4];
    assign _2812 = _2777[14:12];
    always @* begin
        case (_2812)
        0:
            _2820 = _2813;
        1:
            _2820 = f_lane0_out;
        2:
            _2820 = _2814;
        3:
            _2820 = _2815;
        4:
            _2820 = _2817;
        5:
            _2820 = f_lane1_out;
        6:
            _2820 = _2818;
        default:
            _2820 = _2819;
        endcase
    end
    assign _2810 = f_lane1_out & _2804;
    assign _2809 = ~ f_lane1_out;
    assign _2807 = ~ f_lane0_out;
    assign _2808 = _2807 & _2804;
    assign _2806 = f_lane0_out & _2804;
    assign _2805 = ~ f_lane0_out;
    assign _2804 = f_pout[5:5];
    assign _2803 = _2777[17:15];
    always @* begin
        case (_2803)
        0:
            _2811 = _2804;
        1:
            _2811 = f_lane0_out;
        2:
            _2811 = _2805;
        3:
            _2811 = _2806;
        4:
            _2811 = _2808;
        5:
            _2811 = f_lane1_out;
        6:
            _2811 = _2809;
        default:
            _2811 = _2810;
        endcase
    end
    assign _2801 = f_lane1_out & _2795;
    assign _2800 = ~ f_lane1_out;
    assign _2798 = ~ f_lane0_out;
    assign _2799 = _2798 & _2795;
    assign _2797 = f_lane0_out & _2795;
    assign _2796 = ~ f_lane0_out;
    assign _2795 = f_pout[6:6];
    assign _2794 = _2777[20:18];
    always @* begin
        case (_2794)
        0:
            _2802 = _2795;
        1:
            _2802 = f_lane0_out;
        2:
            _2802 = _2796;
        3:
            _2802 = _2797;
        4:
            _2802 = _2799;
        5:
            _2802 = f_lane1_out;
        6:
            _2802 = _2800;
        default:
            _2802 = _2801;
        endcase
    end
    assign _2792 = f_lane1_out & _2782;
    assign _2791 = ~ f_lane1_out;
    assign _2787 = ~ f_lane0_out;
    assign _2788 = _2787 & _2782;
    assign _2786 = f_lane0_out & _2782;
    assign _2785 = ~ f_lane0_out;
    assign _3403 = _3402[3:0];
    assign _3405 = { _3403,
                     _2641 };
    assign _3400 = 2'b00;
    assign _3399 = _3398[5:0];
    assign _3401 = { _3399,
                     _3400 };
    assign _3395 = f_tx_sr[6:0];
    assign _3397 = { _3395,
                     _1493 };
    assign _3394 = f_w_tx_pin[0:0];
    assign _3398 = _3394 ? _3397 : f_tx_sr;
    assign _3393 = f_w_tx_pin[1:1];
    assign _3402 = _3393 ? _3401 : _3398;
    assign _3392 = f_w_tx_pin[2:2];
    assign _3406 = _3392 ? _3405 : _3402;
    assign _3407 = _3406 & _3370;
    assign _3366 = _3365[3:0];
    assign _3368 = { _3366,
                     _2641 };
    assign _3362 = _3361[5:0];
    assign _3364 = { _3362,
                     _3400 };
    assign _3358 = _3357[6:0];
    assign _3360 = { _3358,
                     _1493 };
    assign _3355 = 8'b00001111;
    assign _3354 = 8'b00000011;
    assign _3353 = 8'b00000001;
    always @* begin
        case (_3352)
        0:
            _3357 = _3353;
        1:
            _3357 = _3354;
        2:
            _3357 = _3355;
        default:
            _3357 = _1723;
        endcase
    end
    assign _3337 = f_w_tx_pin[0:0];
    assign _3361 = _3337 ? _3360 : _3357;
    assign _3336 = f_w_tx_pin[1:1];
    assign _3365 = _3336 ? _3364 : _3361;
    assign _3335 = f_w_tx_pin[2:2];
    assign _3369 = _3335 ? _3368 : _3365;
    assign _3322 = ~ f_entry_now;
    assign f_a_tx_en = _3322 & _3327;
    assign _3370 = f_a_tx_en ? _3369 : _1725;
    assign _3390 = ~ _3370;
    assign _3385 = _553[15:8];
    assign _3384 = _513[15:8];
    assign _3386 = _539 ? _3385 : _3384;
    assign _3382 = _1072[78:71];
    assign _3381 = _1066[78:71];
    assign _3380 = _1060[78:71];
    assign _3379 = _419[78:71];
    always @* begin
        case (f_winner)
        0:
            _3383 = _3379;
        1:
            _3383 = _3380;
        2:
            _3383 = _3381;
        default:
            _3383 = _3382;
        endcase
    end
    assign _3387 = f_entry_now ? _3386 : _3383;
    assign _3388 = _3387 & f_a_mask;
    assign _3306 = _553[7:0];
    assign _3305 = _513[7:0];
    assign _3307 = _539 ? _3306 : _3305;
    assign _3303 = _1072[70:63];
    assign _3302 = _1066[70:63];
    assign _3301 = _1060[70:63];
    assign _3300 = _419[70:63];
    always @* begin
        case (f_winner)
        0:
            _3304 = _3300;
        1:
            _3304 = _3301;
        2:
            _3304 = _3302;
        default:
            _3304 = _3303;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3307 : _3304;
    assign _3377 = ~ f_a_mask;
    assign _3378 = f_pout & _3377;
    assign _3389 = _3378 | _3388;
    assign _3391 = _3389 & _3390;
    assign _3408 = _3391 | _3407;
    assign _3297 = _1001 == _3400;
    assign f_drive = _3297 | _1003;
    assign _3299 = f_act_en & f_drive;
    assign _3409 = _3299 ? _3408 : f_pout;
    assign _3411 = _3287 ? _1725 : _3409;
    assign _44 = _3411;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pout <= _1725;
        else
            f_pout <= _44;
    end
    assign _2782 = f_pout[7:7];
    assign _2777 = { _2770,
                     _2773,
                     _2776 };
    assign _2778 = _2777[23:21];
    always @* begin
        case (_2778)
        0:
            _2793 = _2782;
        1:
            _2793 = f_lane0_out;
        2:
            _2793 = _2785;
        3:
            _2793 = _2786;
        4:
            _2793 = _2788;
        5:
            _2793 = f_lane1_out;
        6:
            _2793 = _2791;
        default:
            _2793 = _2792;
        endcase
    end
    assign _2857 = { _2793,
                     _2802,
                     _2811,
                     _2820,
                     _2829,
                     _2838,
                     _2847,
                     _2856 };
    assign _45 = _2857;
    assign _3432 = _45 & _3431;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3435 <= _1725;
        else
            _3435 <= _3432;
    end
    assign _3442 = _3435 & _3441;
    assign _3446 = _3442 & _3445;
    assign _3448 = _3446 == _1725;
    assign _3449 = ~ _3448;
    assign _3428 = _3242 < f_beat_r;
    assign _3429 = f_in_fetch & _3428;
    assign _3425 = 2'b11;
    assign _3426 = _403 == _3425;
    assign _3430 = _3426 | _3429;
    assign _3422 = f_rx_used < f_rx_rc;
    assign _3420 = 6'b100000;
    assign _3421 = _3420 < f_rx_used;
    assign _3423 = _3421 | _3422;
    assign _3419 = _3420 < _306;
    assign _3424 = _3419 | _3423;
    assign f_trip_now = { _3424,
                          _3430,
                          _3449,
                          _3455 };
    assign _3457 = _3417 | f_trip_now;
    assign _3459 = _3414 ? _2641 : _3457;
    assign _46 = _3459;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3417 <= _2641;
        else
            _3417 <= _46;
    end
    assign _47 = _3417;
    assign _8400 = { _2641,
                     _47 };
    assign _8398 = _67[31:24];
    assign _8397 = _67[23:16];
    assign _8396 = _67[15:8];
    assign _4107 = 32'b00000000010000000000000000000111;
    assign _4105 = _4101[31:31];
    assign _4108 = _4105 ? _4107 : _1692;
    assign _4097 = _4093[31:31];
    assign _4100 = _4097 ? _4107 : _1692;
    assign _4089 = _4085[31:31];
    assign _4092 = _4089 ? _4107 : _1692;
    assign _4081 = _4077[31:31];
    assign _4084 = _4081 ? _4107 : _1692;
    assign _4073 = _4069[31:31];
    assign _4076 = _4073 ? _4107 : _1692;
    assign _4065 = _4061[31:31];
    assign _4068 = _4065 ? _4107 : _1692;
    assign _4057 = _4053[31:31];
    assign _4060 = _4057 ? _4107 : _1692;
    assign _4049 = _4045[31:31];
    assign _4052 = _4049 ? _4107 : _1692;
    assign _4041 = _4037[31:31];
    assign _4044 = _4041 ? _4107 : _1692;
    assign _4033 = _4029[31:31];
    assign _4036 = _4033 ? _4107 : _1692;
    assign _4025 = _4021[31:31];
    assign _4028 = _4025 ? _4107 : _1692;
    assign _4017 = _4013[31:31];
    assign _4020 = _4017 ? _4107 : _1692;
    assign _4009 = _4005[31:31];
    assign _4012 = _4009 ? _4107 : _1692;
    assign _4001 = _3997[31:31];
    assign _4004 = _4001 ? _4107 : _1692;
    assign _3993 = _3989[31:31];
    assign _3996 = _3993 ? _4107 : _1692;
    assign _3985 = _3981[31:31];
    assign _3988 = _3985 ? _4107 : _1692;
    assign _3977 = _3973[31:31];
    assign _3980 = _3977 ? _4107 : _1692;
    assign _3969 = _3965[31:31];
    assign _3972 = _3969 ? _4107 : _1692;
    assign _3961 = _3957[31:31];
    assign _3964 = _3961 ? _4107 : _1692;
    assign _3953 = _3949[31:31];
    assign _3956 = _3953 ? _4107 : _1692;
    assign _3945 = _65[7:0];
    assign _3928 = _3818 - _3923;
    assign _3467 = 29'b00000000000000000000000000000;
    assign _3469 = 29'b00000000000000000000000000001;
    assign _3470 = ts_hi_m1_n - _3469;
    assign _3463 = ts_reg[2:0];
    assign _3465 = _3463 == _3260;
    assign _3471 = _3465 ? _3470 : ts_hi_m1_n;
    assign _48 = _3471;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            ts_hi_m1_n <= _3467;
        else
            ts_hi_m1_n <= _48;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3925 = ts_reg[31:3];
    assign _3489 = _3476 + _3224;
    assign _3485 = _3476 == _3260;
    assign _3486 = ~ _3485;
    assign _3483 = _1049[0:0];
    assign _3487 = _3483 & _3486;
    assign _3490 = _3487 ? _3489 : _3476;
    assign _3480 = _1049[0:0];
    assign _3481 = ~ _3480;
    assign _3478 = f_changed[0:0];
    assign _3477 = f_chg_now[0:0];
    assign _3479 = _3477 & _3478;
    assign _3482 = _3479 & _3481;
    assign _3492 = _3482 ? _3224 : _3490;
    assign _3473 = _403 == _1716;
    assign _3493 = _3473 ? _3492 : _3476;
    assign _49 = _3493;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3476 <= _1501;
        else
            _3476 <= _49;
    end
    assign _3916 = _1049[0:0];
    assign _3918 = _3916 ? _3476 : _1501;
    assign _3510 = _3497 + _3224;
    assign _3506 = _3497 == _3260;
    assign _3507 = ~ _3506;
    assign _3504 = _1049[1:1];
    assign _3508 = _3504 & _3507;
    assign _3511 = _3508 ? _3510 : _3497;
    assign _3501 = _1049[1:1];
    assign _3502 = ~ _3501;
    assign _3499 = f_changed[1:1];
    assign _3498 = f_chg_now[1:1];
    assign _3500 = _3498 & _3499;
    assign _3503 = _3500 & _3502;
    assign _3513 = _3503 ? _3224 : _3511;
    assign _3494 = _403 == _1716;
    assign _3514 = _3494 ? _3513 : _3497;
    assign _50 = _3514;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3497 <= _1501;
        else
            _3497 <= _50;
    end
    assign _3913 = _1049[1:1];
    assign _3915 = _3913 ? _3497 : _1501;
    assign _3919 = _3875 ? _3918 : _3915;
    assign _3531 = _3518 + _3224;
    assign _3527 = _3518 == _3260;
    assign _3528 = ~ _3527;
    assign _3525 = _1049[2:2];
    assign _3529 = _3525 & _3528;
    assign _3532 = _3529 ? _3531 : _3518;
    assign _3522 = _1049[2:2];
    assign _3523 = ~ _3522;
    assign _3520 = f_changed[2:2];
    assign _3519 = f_chg_now[2:2];
    assign _3521 = _3519 & _3520;
    assign _3524 = _3521 & _3523;
    assign _3534 = _3524 ? _3224 : _3532;
    assign _3515 = _403 == _1716;
    assign _3535 = _3515 ? _3534 : _3518;
    assign _51 = _3535;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3518 <= _1501;
        else
            _3518 <= _51;
    end
    assign _3909 = _1049[2:2];
    assign _3911 = _3909 ? _3518 : _1501;
    assign _3552 = _3539 + _3224;
    assign _3548 = _3539 == _3260;
    assign _3549 = ~ _3548;
    assign _3546 = _1049[3:3];
    assign _3550 = _3546 & _3549;
    assign _3553 = _3550 ? _3552 : _3539;
    assign _3543 = _1049[3:3];
    assign _3544 = ~ _3543;
    assign _3541 = f_changed[3:3];
    assign _3540 = f_chg_now[3:3];
    assign _3542 = _3540 & _3541;
    assign _3545 = _3542 & _3544;
    assign _3555 = _3545 ? _3224 : _3553;
    assign _3536 = _403 == _1716;
    assign _3556 = _3536 ? _3555 : _3539;
    assign _52 = _3556;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3539 <= _1501;
        else
            _3539 <= _52;
    end
    assign _3906 = _1049[3:3];
    assign _3908 = _3906 ? _3539 : _1501;
    assign _3912 = _3878 ? _3911 : _3908;
    assign _3920 = _3877 ? _3919 : _3912;
    assign _3573 = _3560 + _3224;
    assign _3569 = _3560 == _3260;
    assign _3570 = ~ _3569;
    assign _3567 = _1049[4:4];
    assign _3571 = _3567 & _3570;
    assign _3574 = _3571 ? _3573 : _3560;
    assign _3564 = _1049[4:4];
    assign _3565 = ~ _3564;
    assign _3562 = f_changed[4:4];
    assign _3561 = f_chg_now[4:4];
    assign _3563 = _3561 & _3562;
    assign _3566 = _3563 & _3565;
    assign _3576 = _3566 ? _3224 : _3574;
    assign _3557 = _403 == _1716;
    assign _3577 = _3557 ? _3576 : _3560;
    assign _53 = _3577;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3560 <= _1501;
        else
            _3560 <= _53;
    end
    assign _3901 = _1049[4:4];
    assign _3903 = _3901 ? _3560 : _1501;
    assign _3594 = _3581 + _3224;
    assign _3590 = _3581 == _3260;
    assign _3591 = ~ _3590;
    assign _3588 = _1049[5:5];
    assign _3592 = _3588 & _3591;
    assign _3595 = _3592 ? _3594 : _3581;
    assign _3585 = _1049[5:5];
    assign _3586 = ~ _3585;
    assign _3583 = f_changed[5:5];
    assign _3582 = f_chg_now[5:5];
    assign _3584 = _3582 & _3583;
    assign _3587 = _3584 & _3586;
    assign _3597 = _3587 ? _3224 : _3595;
    assign _3578 = _403 == _1716;
    assign _3598 = _3578 ? _3597 : _3581;
    assign _54 = _3598;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3581 <= _1501;
        else
            _3581 <= _54;
    end
    assign _3898 = _1049[5:5];
    assign _3900 = _3898 ? _3581 : _1501;
    assign _3904 = _3882 ? _3903 : _3900;
    assign _3615 = _3602 + _3224;
    assign _3611 = _3602 == _3260;
    assign _3612 = ~ _3611;
    assign _3609 = _1049[6:6];
    assign _3613 = _3609 & _3612;
    assign _3616 = _3613 ? _3615 : _3602;
    assign _3606 = _1049[6:6];
    assign _3607 = ~ _3606;
    assign _3604 = f_changed[6:6];
    assign _3603 = f_chg_now[6:6];
    assign _3605 = _3603 & _3604;
    assign _3608 = _3605 & _3607;
    assign _3618 = _3608 ? _3224 : _3616;
    assign _3599 = _403 == _1716;
    assign _3619 = _3599 ? _3618 : _3602;
    assign _55 = _3619;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3602 <= _1501;
        else
            _3602 <= _55;
    end
    assign _3894 = _1049[6:6];
    assign _3896 = _3894 ? _3602 : _1501;
    assign _3636 = _3623 + _3224;
    assign _3632 = _3623 == _3260;
    assign _3633 = ~ _3632;
    assign _3630 = _1049[7:7];
    assign _3634 = _3630 & _3633;
    assign _3637 = _3634 ? _3636 : _3623;
    assign _3627 = _1049[7:7];
    assign _3628 = ~ _3627;
    assign _3625 = f_changed[7:7];
    assign _3624 = f_chg_now[7:7];
    assign _3626 = _3624 & _3625;
    assign _3629 = _3626 & _3628;
    assign _3639 = _3629 ? _3224 : _3637;
    assign _3620 = _403 == _1716;
    assign _3640 = _3620 ? _3639 : _3623;
    assign _56 = _3640;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3623 <= _1501;
        else
            _3623 <= _56;
    end
    assign _3891 = _1049[7:7];
    assign _3893 = _3891 ? _3623 : _1501;
    assign _3897 = _3885 ? _3896 : _3893;
    assign _3905 = _3884 ? _3904 : _3897;
    assign _3921 = _3881 ? _3920 : _3905;
    assign _3886 = _1078[7:7];
    assign _3885 = _1078[6:6];
    assign _3887 = _3885 | _3886;
    assign _3883 = _1078[5:5];
    assign _3882 = _1078[4:4];
    assign _3884 = _3882 | _3883;
    assign _3888 = _3884 | _3887;
    assign _3879 = _1078[3:3];
    assign _3878 = _1078[2:2];
    assign _3880 = _3878 | _3879;
    assign _3876 = _1078[1:1];
    assign _3875 = _1078[0:0];
    assign _3877 = _3875 | _3876;
    assign _3881 = _3877 | _3880;
    assign _3889 = _3881 | _3888;
    assign _3922 = _3889 ? _3921 : _1501;
    assign _3659 = _3646 + _3224;
    assign _3655 = _3646 == _3260;
    assign _3656 = ~ _3655;
    assign _3653 = f_changed[0:0];
    assign _3657 = _3653 & _3656;
    assign _3660 = _3657 ? _3659 : _3646;
    assign _3650 = f_changed[0:0];
    assign _3651 = ~ _3650;
    assign _3649 = f_chg_now[0:0];
    assign _3652 = _3649 & _3651;
    assign _3662 = _3652 ? _3224 : _3660;
    assign _3643 = _403 == _1717;
    assign _3648 = _3643 ? _1501 : _3646;
    assign _3641 = _403 == _1716;
    assign _3663 = _3641 ? _3662 : _3648;
    assign _57 = _3663;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3646 <= _1501;
        else
            _3646 <= _57;
    end
    assign _3864 = f_watch[0:0];
    assign _3863 = f_changed[0:0];
    assign _3865 = _3863 & _3864;
    assign _3867 = _3865 ? _3646 : _1501;
    assign _3681 = _3668 + _3224;
    assign _3677 = _3668 == _3260;
    assign _3678 = ~ _3677;
    assign _3675 = f_changed[1:1];
    assign _3679 = _3675 & _3678;
    assign _3682 = _3679 ? _3681 : _3668;
    assign _3672 = f_changed[1:1];
    assign _3673 = ~ _3672;
    assign _3671 = f_chg_now[1:1];
    assign _3674 = _3671 & _3673;
    assign _3684 = _3674 ? _3224 : _3682;
    assign _3665 = _403 == _1717;
    assign _3670 = _3665 ? _1501 : _3668;
    assign _3664 = _403 == _1716;
    assign _3685 = _3664 ? _3684 : _3670;
    assign _58 = _3685;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3668 <= _1501;
        else
            _3668 <= _58;
    end
    assign _3859 = f_watch[1:1];
    assign _3858 = f_changed[1:1];
    assign _3860 = _3858 & _3859;
    assign _3862 = _3860 ? _3668 : _1501;
    assign _3868 = _3862 < _3867;
    assign _3869 = _3868 ? _3867 : _3862;
    assign _3703 = _3690 + _3224;
    assign _3699 = _3690 == _3260;
    assign _3700 = ~ _3699;
    assign _3697 = f_changed[2:2];
    assign _3701 = _3697 & _3700;
    assign _3704 = _3701 ? _3703 : _3690;
    assign _3694 = f_changed[2:2];
    assign _3695 = ~ _3694;
    assign _3693 = f_chg_now[2:2];
    assign _3696 = _3693 & _3695;
    assign _3706 = _3696 ? _3224 : _3704;
    assign _3687 = _403 == _1717;
    assign _3692 = _3687 ? _1501 : _3690;
    assign _3686 = _403 == _1716;
    assign _3707 = _3686 ? _3706 : _3692;
    assign _59 = _3707;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3690 <= _1501;
        else
            _3690 <= _59;
    end
    assign _3852 = f_watch[2:2];
    assign _3851 = f_changed[2:2];
    assign _3853 = _3851 & _3852;
    assign _3855 = _3853 ? _3690 : _1501;
    assign _3725 = _3712 + _3224;
    assign _3721 = _3712 == _3260;
    assign _3722 = ~ _3721;
    assign _3719 = f_changed[3:3];
    assign _3723 = _3719 & _3722;
    assign _3726 = _3723 ? _3725 : _3712;
    assign _3716 = f_changed[3:3];
    assign _3717 = ~ _3716;
    assign _3715 = f_chg_now[3:3];
    assign _3718 = _3715 & _3717;
    assign _3728 = _3718 ? _3224 : _3726;
    assign _3709 = _403 == _1717;
    assign _3714 = _3709 ? _1501 : _3712;
    assign _3708 = _403 == _1716;
    assign _3729 = _3708 ? _3728 : _3714;
    assign _60 = _3729;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3712 <= _1501;
        else
            _3712 <= _60;
    end
    assign _3847 = f_watch[3:3];
    assign _3846 = f_changed[3:3];
    assign _3848 = _3846 & _3847;
    assign _3850 = _3848 ? _3712 : _1501;
    assign _3856 = _3850 < _3855;
    assign _3857 = _3856 ? _3855 : _3850;
    assign _3870 = _3857 < _3869;
    assign _3871 = _3870 ? _3869 : _3857;
    assign _3747 = _3734 + _3224;
    assign _3743 = _3734 == _3260;
    assign _3744 = ~ _3743;
    assign _3741 = f_changed[4:4];
    assign _3745 = _3741 & _3744;
    assign _3748 = _3745 ? _3747 : _3734;
    assign _3738 = f_changed[4:4];
    assign _3739 = ~ _3738;
    assign _3737 = f_chg_now[4:4];
    assign _3740 = _3737 & _3739;
    assign _3750 = _3740 ? _3224 : _3748;
    assign _3731 = _403 == _1717;
    assign _3736 = _3731 ? _1501 : _3734;
    assign _3730 = _403 == _1716;
    assign _3751 = _3730 ? _3750 : _3736;
    assign _61 = _3751;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3734 <= _1501;
        else
            _3734 <= _61;
    end
    assign _3838 = f_watch[4:4];
    assign _3837 = f_changed[4:4];
    assign _3839 = _3837 & _3838;
    assign _3841 = _3839 ? _3734 : _1501;
    assign _3769 = _3756 + _3224;
    assign _3765 = _3756 == _3260;
    assign _3766 = ~ _3765;
    assign _3763 = f_changed[5:5];
    assign _3767 = _3763 & _3766;
    assign _3770 = _3767 ? _3769 : _3756;
    assign _3760 = f_changed[5:5];
    assign _3761 = ~ _3760;
    assign _3759 = f_chg_now[5:5];
    assign _3762 = _3759 & _3761;
    assign _3772 = _3762 ? _3224 : _3770;
    assign _3753 = _403 == _1717;
    assign _3758 = _3753 ? _1501 : _3756;
    assign _3752 = _403 == _1716;
    assign _3773 = _3752 ? _3772 : _3758;
    assign _62 = _3773;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3756 <= _1501;
        else
            _3756 <= _62;
    end
    assign _3833 = f_watch[5:5];
    assign _3832 = f_changed[5:5];
    assign _3834 = _3832 & _3833;
    assign _3836 = _3834 ? _3756 : _1501;
    assign _3842 = _3836 < _3841;
    assign _3843 = _3842 ? _3841 : _3836;
    assign _3791 = _3778 + _3224;
    assign _3787 = _3778 == _3260;
    assign _3788 = ~ _3787;
    assign _3785 = f_changed[6:6];
    assign _3789 = _3785 & _3788;
    assign _3792 = _3789 ? _3791 : _3778;
    assign _3782 = f_changed[6:6];
    assign _3783 = ~ _3782;
    assign _3781 = f_chg_now[6:6];
    assign _3784 = _3781 & _3783;
    assign _3794 = _3784 ? _3224 : _3792;
    assign _3775 = _403 == _1717;
    assign _3780 = _3775 ? _1501 : _3778;
    assign _3774 = _403 == _1716;
    assign _3795 = _3774 ? _3794 : _3780;
    assign _63 = _3795;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3778 <= _1501;
        else
            _3778 <= _63;
    end
    assign _3826 = f_watch[6:6];
    assign _3825 = f_changed[6:6];
    assign _3827 = _3825 & _3826;
    assign _3829 = _3827 ? _3778 : _1501;
    assign _3813 = _3800 + _3224;
    assign _3809 = _3800 == _3260;
    assign _3810 = ~ _3809;
    assign _3807 = f_changed[7:7];
    assign _3811 = _3807 & _3810;
    assign _3814 = _3811 ? _3813 : _3800;
    assign _3804 = f_changed[7:7];
    assign _3805 = ~ _3804;
    assign _3803 = f_chg_now[7:7];
    assign _3806 = _3803 & _3805;
    assign _3816 = _3806 ? _3224 : _3814;
    assign _3797 = _403 == _1717;
    assign _3802 = _3797 ? _1501 : _3800;
    assign _3796 = _403 == _1716;
    assign _3817 = _3796 ? _3816 : _3802;
    assign _64 = _3817;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3800 <= _1501;
        else
            _3800 <= _64;
    end
    assign _3821 = f_watch[7:7];
    assign _3820 = f_changed[7:7];
    assign _3822 = _3820 & _3821;
    assign _3824 = _3822 ? _3800 : _1501;
    assign _3830 = _3824 < _3829;
    assign _3831 = _3830 ? _3829 : _3824;
    assign _3844 = _3831 < _3843;
    assign _3845 = _3844 ? _3843 : _3831;
    assign _3872 = _3845 < _3871;
    assign _3873 = _3872 ? _3871 : _3845;
    assign _3874 = f_unexp_now ? _3873 : _1501;
    assign _3923 = f_amb_now ? _3922 : _3874;
    assign _3818 = ts_reg[2:0];
    assign _3924 = _3818 < _3923;
    assign _3927 = _3924 ? ts_hi_m1 : _3925;
    assign _3929 = { _3927,
                     _3928 };
    assign _3930 = { _3929,
                     _537,
                     _2903,
                     f_pins_s };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3933 <= _3259;
        else
            _3933 <= _3930;
    end
    assign _65 = _3933;
    assign _3944 = _65[15:10];
    assign _3942 = { _2872,
                     _2872 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2868 <= _3400;
        else
            _2868 <= f_winner;
    end
    assign _3943 = _2868 & _3942;
    assign _2901 = { _2893,
                     f_unexp_now };
    assign _2903 = f_amb_now ? _3400 : _2901;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2906 <= _3400;
        else
            _2906 <= _2903;
    end
    assign _3946 = { _2872,
                     _2919,
                     _2906,
                     _3943,
                     _3944,
                     _3945 };
    assign _3948 = { _3946,
                     _1732 };
    assign _3949 = _3941 ^ _3948;
    assign _3950 = _3949[30:0];
    assign _3952 = { _3950,
                     _1493 };
    assign _3957 = _3952 ^ _3956;
    assign _3958 = _3957[30:0];
    assign _3960 = { _3958,
                     _1493 };
    assign _3965 = _3960 ^ _3964;
    assign _3966 = _3965[30:0];
    assign _3968 = { _3966,
                     _1493 };
    assign _3973 = _3968 ^ _3972;
    assign _3974 = _3973[30:0];
    assign _3976 = { _3974,
                     _1493 };
    assign _3981 = _3976 ^ _3980;
    assign _3982 = _3981[30:0];
    assign _3984 = { _3982,
                     _1493 };
    assign _3989 = _3984 ^ _3988;
    assign _3990 = _3989[30:0];
    assign _3992 = { _3990,
                     _1493 };
    assign _3997 = _3992 ^ _3996;
    assign _3998 = _3997[30:0];
    assign _4000 = { _3998,
                     _1493 };
    assign _4005 = _4000 ^ _4004;
    assign _4006 = _4005[30:0];
    assign _4008 = { _4006,
                     _1493 };
    assign _4013 = _4008 ^ _4012;
    assign _4014 = _4013[30:0];
    assign _4016 = { _4014,
                     _1493 };
    assign _4021 = _4016 ^ _4020;
    assign _4022 = _4021[30:0];
    assign _4024 = { _4022,
                     _1493 };
    assign _4029 = _4024 ^ _4028;
    assign _4030 = _4029[30:0];
    assign _4032 = { _4030,
                     _1493 };
    assign _4037 = _4032 ^ _4036;
    assign _4038 = _4037[30:0];
    assign _4040 = { _4038,
                     _1493 };
    assign _4045 = _4040 ^ _4044;
    assign _4046 = _4045[30:0];
    assign _4048 = { _4046,
                     _1493 };
    assign _4053 = _4048 ^ _4052;
    assign _4054 = _4053[30:0];
    assign _4056 = { _4054,
                     _1493 };
    assign _4061 = _4056 ^ _4060;
    assign _4062 = _4061[30:0];
    assign _4064 = { _4062,
                     _1493 };
    assign _4069 = _4064 ^ _4068;
    assign _4070 = _4069[30:0];
    assign _4072 = { _4070,
                     _1493 };
    assign _4077 = _4072 ^ _4076;
    assign _4078 = _4077[30:0];
    assign _4080 = { _4078,
                     _1493 };
    assign _4085 = _4080 ^ _4084;
    assign _4086 = _4085[30:0];
    assign _4088 = { _4086,
                     _1493 };
    assign _4093 = _4088 ^ _4092;
    assign _4094 = _4093[30:0];
    assign _4096 = { _4094,
                     _1493 };
    assign _4101 = _4096 ^ _4100;
    assign _4102 = _4101[30:0];
    assign _4104 = { _4102,
                     _1493 };
    assign _4109 = _4104 ^ _4108;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2919 <= _1493;
        else
            _2919 <= f_viol_now;
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2872 <= _1493;
        else
            _2872 <= _1636;
    end
    assign _3938 = _2872 | _2919;
    assign _4110 = _3938 ? _4109 : _3941;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3936 <= _1493;
        else
            _3936 <= _3287;
    end
    assign _3937 = _3287 | _3936;
    assign _4112 = _3937 ? _1692 : _4110;
    assign _66 = _4112;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3941 <= _1692;
        else
            _3941 <= _66;
    end
    assign _67 = _3941;
    assign _8395 = _67[7:0];
    assign _8394 = _1773[2:0];
    always @* begin
        case (_8394)
        0:
            _8402 = _8395;
        1:
            _8402 = _8396;
        2:
            _8402 = _8397;
        3:
            _8402 = _8398;
        4:
            _8402 = _8400;
        default:
            _8402 = _1725;
        endcase
    end
    assign _8392 = { _1501,
                     _5623 };
    assign _8390 = { _1501,
                     _5626 };
    assign _8388 = { _1501,
                     _5629 };
    assign _8386 = { _1501,
                     _5632 };
    assign _8384 = { _1501,
                     _5635 };
    assign _8382 = { _1501,
                     _5638 };
    assign _8380 = { _1501,
                     _5641 };
    assign _8378 = { _1501,
                     _5644 };
    assign _8376 = _1773[2:0];
    always @* begin
        case (_8376)
        0:
            _8393 = _8378;
        1:
            _8393 = _8380;
        2:
            _8393 = _8382;
        3:
            _8393 = _8384;
        4:
            _8393 = _8386;
        5:
            _8393 = _8388;
        6:
            _8393 = _8390;
        default:
            _8393 = _8392;
        endcase
    end
    assign _8375 = _1773[3:3];
    assign _8403 = _8375 ? _8402 : _8393;
    assign _8371 = { _1501,
                     _507 };
    assign _8369 = { _1501,
                     _5682 };
    assign _8367 = _68[15:8];
    assign _68 = _4115;
    assign _8366 = _68[7:0];
    assign _69 = _897;
    assign _8364 = _70[23:20];
    assign _8365 = { _2641,
                     _8364 };
    assign _8362 = _70[19:12];
    assign _8360 = _70[11:8];
    assign _8361 = { _2641,
                     _8360 };
    assign _4116 = { _2177,
                     _2525 };
    assign _70 = _4116;
    assign _8358 = _70[7:0];
    assign _8357 = _77[39:32];
    assign _8356 = _77[31:24];
    assign _8355 = _77[23:16];
    assign _8354 = _77[15:8];
    assign _4152 = _4146 + _3353;
    assign _4148 = _4146 == _1723;
    assign _4149 = ~ _4148;
    assign _4140 = ~ g_rx_push_0;
    assign _4137 = _2501 == _1501;
    assign _4138 = ~ _4137;
    assign _4134 = _2210 | _961;
    assign _4131 = ~ _2464;
    assign _4132 = _4130 & _4131;
    assign _4133 = _4132 & _2214;
    assign _4135 = _4133 & _4134;
    assign _4139 = _4135 & _4138;
    assign _4141 = _4139 & _4140;
    assign _4127 = _4122 & _4126;
    assign _4142 = _4127 | _4141;
    assign _4143 = _4142 | _111;
    assign _4150 = _4143 & _4149;
    assign _4153 = _4150 ? _4152 : _4146;
    assign _4155 = _4119 ? _1725 : _4153;
    assign _71 = _4155;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4146 <= _1725;
        else
            _4146 <= _71;
    end
    assign _4194 = _4188 + _3353;
    assign _4190 = _4188 == _1723;
    assign _4191 = ~ _4190;
    assign _4182 = ~ g_rx_push;
    assign _4179 = _2128 == _1501;
    assign _4180 = ~ _4179;
    assign _4176 = _1834 | _975;
    assign _4173 = ~ _2091;
    assign _4174 = _4172 & _4173;
    assign _4175 = _4174 & _1838;
    assign _4177 = _4175 & _4176;
    assign _4181 = _4177 & _4180;
    assign _4183 = _4181 & _4182;
    assign _4126 = _4123 ? _4125 : _911;
    assign _4168 = _4165 & _4126;
    assign _4169 = _4167 | _4168;
    assign _4184 = _4169 | _4183;
    assign _4185 = _4184 | _110;
    assign _4192 = _4185 & _4191;
    assign _4195 = _4192 ? _4194 : _4188;
    assign _4197 = _4119 ? _1725 : _4195;
    assign _72 = _4197;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4188 <= _1725;
        else
            _4188 <= _72;
    end
    assign _4240 = _4234 + _3353;
    assign _4236 = _4234 == _1723;
    assign _4237 = ~ _4236;
    assign _4230 = _4227 & _911;
    assign _4231 = _4229 | _4230;
    assign _4238 = _4231 & _4237;
    assign _4241 = _4238 ? _4240 : _4234;
    assign _4243 = _4119 ? _1725 : _4241;
    assign _73 = _4243;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4234 <= _1725;
        else
            _4234 <= _73;
    end
    assign _4253 = _4247 + _3353;
    assign _4249 = _4247 == _1723;
    assign _4250 = ~ _4249;
    assign _4251 = _4244 & _4250;
    assign _4254 = _4251 ? _4253 : _4247;
    assign _4256 = _4119 ? _1725 : _4254;
    assign _74 = _4256;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4247 <= _1725;
        else
            _4247 <= _74;
    end
    assign _4285 = _4279 + _3353;
    assign _4281 = _4279 == _1723;
    assign _4282 = ~ _4281;
    assign _4283 = _4276 & _4282;
    assign _4286 = _4283 ? _4285 : _4279;
    assign _4270 = _1703[5:5];
    assign _4269 = _4267 == _2641;
    assign _4271 = _4269 ? _4270 : _1493;
    assign _4272 = _4265 ? _4271 : _1493;
    assign _75 = _4272;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4119 <= _1493;
        else
            _4119 <= _75;
    end
    assign _4288 = _4119 ? _1725 : _4286;
    assign _76 = _4288;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4279 <= _1725;
        else
            _4279 <= _76;
    end
    assign _4289 = { _4279,
                     _4247,
                     _4234,
                     _4188,
                     _4146 };
    assign _77 = _4289;
    assign _8353 = _77[7:0];
    assign _8352 = _1773[3:0];
    always @* begin
        case (_8352)
        0:
            _8373 = _8353;
        1:
            _8373 = _8354;
        2:
            _8373 = _8355;
        3:
            _8373 = _8356;
        4:
            _8373 = _8357;
        5:
            _8373 = _8358;
        6:
            _8373 = _8361;
        7:
            _8373 = _8362;
        8:
            _8373 = _8365;
        9:
            _8373 = _69;
        10:
            _8373 = _8366;
        11:
            _8373 = _8367;
        12:
            _8373 = _8369;
        13:
            _8373 = _8371;
        default:
            _8373 = _1725;
        endcase
    end
    assign _8349 = { _3004,
                     _981 };
    assign _78 = _1815;
    assign _8347 = { gnd,
                     _78 };
    assign _8346 = { _1501,
                     _2934 };
    assign _8343 = _2922[4:0];
    assign _8341 = _2922[5:5];
    assign _8344 = { _8341,
                     _3400,
                     _8343 };
    assign _8340 = 8'b01000000;
    assign _8339 = 8'b00100000;
    assign _8338 = 8'b00100100;
    assign _8337 = 8'b00000010;
    assign _4333 = 1'b1;
    assign _4322 = _2112 & _4321;
    assign _4327 = _4322 & _4326;
    assign _4311 = _2485 & _4310;
    assign _4316 = _4311 & _4315;
    assign _4328 = _4316 | _4327;
    assign _4304 = f_act_en & _4303;
    assign _4305 = _4304 & f_tx_empty;
    assign _4329 = _4305 | _4328;
    assign _4334 = _4329 ? _4333 : _4332;
    assign _4336 = _3414 ? _1493 : _4334;
    assign _79 = _4336;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4332 <= _1493;
        else
            _4332 <= _79;
    end
    assign _80 = _4332;
    assign _4337 = f_act_en & _4303;
    assign _4353 = _4337 & _4352;
    assign _4358 = _4353 ? _4333 : _4356;
    assign _4360 = _3414 ? _1493 : _4358;
    assign _81 = _4360;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4356 <= _1493;
        else
            _4356 <= _81;
    end
    assign _82 = _4356;
    assign _83 = f_sweeping;
    assign _84 = f_image_valid;
    assign _8336 = { _84,
                     _83,
                     _82,
                     _80,
                     _2641 };
    assign _4369 = _1773[3:0];
    assign _4371 = _4369 == _2631;
    assign _4372 = _4371 ? _1703 : _2770;
    assign _4373 = _4368 ? _4372 : _2770;
    assign _85 = _4373;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2770 <= _1725;
        else
            _2770 <= _85;
    end
    assign _4374 = _1773[3:0];
    assign _4376 = _4374 == _2636;
    assign _4377 = _4376 ? _1703 : _2773;
    assign _4378 = _4368 ? _4377 : _2773;
    assign _86 = _4378;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2773 <= _1725;
        else
            _2773 <= _86;
    end
    assign _4379 = _1773[3:0];
    assign _4381 = _4379 == _2641;
    assign _4382 = _4381 ? _1703 : _2776;
    assign _4383 = _4368 ? _4382 : _2776;
    assign _87 = _4383;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2776 <= _1725;
        else
            _2776 <= _87;
    end
    assign _8334 = _1773[3:0];
    always @* begin
        case (_8334)
        0:
            _8350 = _2776;
        1:
            _8350 = _2773;
        2:
            _8350 = _2770;
        3:
            _8350 = _8336;
        4:
            _8350 = _8337;
        5:
            _8350 = _8338;
        6:
            _8350 = _8339;
        7:
            _8350 = _8340;
        8:
            _8350 = _7998;
        9:
            _8350 = _8006;
        10:
            _8350 = _8014;
        11:
            _8350 = _8022;
        12:
            _8350 = _8344;
        13:
            _8350 = _8346;
        14:
            _8350 = _8347;
        default:
            _8350 = _8349;
        endcase
    end
    assign _8332 = _90[15:8];
    assign _4435 = _4433 ? _3224 : _4406;
    assign _4405 = f_lane0_out ? _3242 : _3230;
    assign _4406 = _4399 ? _4405 : _4402;
    assign _4436 = _2404 ? _4435 : _4406;
    assign _4438 = _4385 ? _1501 : _4436;
    assign _4440 = _4130 ? _1501 : _4438;
    assign _88 = _4440;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4402 <= _1501;
        else
            _4402 <= _88;
    end
    assign _4499 = { _961,
                     _964,
                     _967,
                     _970,
                     gnd,
                     _4402 };
    assign _4492 = _4490 ? _3224 : _4463;
    assign _4462 = f_lane1_out ? _3242 : _3230;
    assign _4463 = _4456 ? _4462 : _4459;
    assign _4493 = _2031 ? _4492 : _4463;
    assign _4495 = _4442 ? _1501 : _4493;
    assign _4497 = _4172 ? _1501 : _4495;
    assign _89 = _4497;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4459 <= _1501;
        else
            _4459 <= _89;
    end
    assign _4498 = { _975,
                     _978,
                     _988,
                     _995,
                     gnd,
                     _4459 };
    assign _4500 = { _4498,
                     _4499 };
    assign _90 = _4500;
    assign _8331 = _90[7:0];
    assign _8330 = _4506[23:16];
    assign _8329 = _4506[15:8];
    assign _4505 = 24'b000000000000000000000000;
    assign _4517 = _93[31:8];
    assign _4513 = _1773[3:0];
    assign _4515 = _4513 == _2601;
    assign _4511 = _1687 == _1501;
    assign _4509 = _1679 & _1684;
    assign _4512 = _4509 & _4511;
    assign _4516 = _4512 & _4515;
    assign _4518 = _4516 ? _4517 : _4506;
    assign _4519 = _4508 ? _4518 : _4506;
    assign _4520 = _4503 ? _4519 : _4506;
    assign _91 = _4520;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4506 <= _4505;
        else
            _4506 <= _91;
    end
    assign _8328 = _4506[7:0];
    assign _4521 = 32'b00000000000000000000000000000001;
    assign _4522 = ts_reg + _4521;
    assign _92 = _4522;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            ts_reg <= _1692;
        else
            ts_reg <= _92;
    end
    assign _93 = ts_reg;
    assign _8327 = _93[7:0];
    assign _94 = _537;
    assign _8326 = { _3400,
                     _94 };
    assign _4595 = _4591 ? _4583 : _4594;
    assign _4597 = _3414 ? _1501 : _4595;
    assign _95 = _4597;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4594 <= _1501;
        else
            _4594 <= _95;
    end
    assign _96 = _4594;
    assign _4590 = ~ _4589;
    assign _4580 = _4528 ? _3224 : _3230;
    assign _4577 = _4552 ? _3236 : _3242;
    assign _4581 = _4544 ? _4580 : _4577;
    assign _4573 = _4561 ? _3248 : _3254;
    assign _4574 = _4566 ? _4573 : _3260;
    assign _4582 = _4557 ? _4581 : _4574;
    assign _4565 = _4564 & _4123;
    assign _4558 = _2160 | _1751;
    assign _4559 = _4558 | _4536;
    assign _4560 = _4559 | _1805;
    assign _4561 = f_sweeping & _4560;
    assign _4566 = _4561 | _4565;
    assign _4567 = _4566 | _1821;
    assign _4553 = f_image_valid & _3286;
    assign _4554 = ~ _4553;
    assign _4555 = _3271 & _4554;
    assign _4550 = _4547[1:1];
    assign _4551 = _4550 & _2684;
    assign _4605 = _1773[5:5];
    assign _4607 = _4605 == _1493;
    assign _4609 = _4607 ? _1716 : _3400;
    assign _4602 = _1773[5:5];
    assign _4604 = _4602 == _4333;
    assign _4611 = _4604 ? _1717 : _4609;
    assign _4612 = _4600 ? _4611 : _3400;
    assign _97 = _4612;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4547 <= _3400;
        else
            _4547 <= _97;
    end
    assign _4548 = _4547[0:0];
    assign _4549 = _4548 & _2658;
    assign _4552 = _4549 | _4551;
    assign _4556 = _4552 | _4555;
    assign _98 = _1644;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1709 <= _1493;
        else
            _1709 <= _98;
    end
    assign _4541 = _1644 | _1709;
    assign _4540 = _1751 & _1753;
    assign _4542 = _4540 & _4541;
    assign _4538 = ~ _1753;
    assign _4535 = _1687 == _3230;
    assign _4530 = _1671 == _1501;
    assign _4531 = _4503 & _4530;
    assign _4532 = _4531 & _1679;
    assign _4533 = _4532 & _1684;
    assign _4536 = _4533 & _4535;
    assign _1774 = _1773[1:0];
    assign _1776 = _1774 == _3425;
    assign _4615 = _1776 ? _4333 : _1493;
    assign _1689 = _1687 == _3230;
    assign _1690 = _1686 & _1689;
    assign _4616 = _1690 ? _4615 : _1493;
    assign _99 = _4616;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1751 <= _1493;
        else
            _1751 <= _99;
    end
    assign _4537 = _1751 | _4536;
    assign _4539 = _4537 & _4538;
    assign _4543 = _4539 | _4542;
    assign _4527 = ~ _1753;
    assign _4526 = _2160 | _4525;
    assign _4528 = _4526 & _4527;
    assign _4544 = _4528 | _4543;
    assign _4557 = _4544 | _4556;
    assign _4568 = _4557 | _4567;
    assign _4583 = _4568 ? _4582 : _1501;
    assign _4585 = _4583 == _1501;
    assign _4586 = ~ _4585;
    assign _4591 = _4586 & _4590;
    assign _4623 = _4591 ? _4333 : _4589;
    assign _4619 = _1703[3:3];
    assign _4618 = _4267 == _2641;
    assign _4620 = _4618 ? _4619 : _1493;
    assign _4621 = _4265 ? _4620 : _1493;
    assign _100 = _4621;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3414 <= _1493;
        else
            _3414 <= _100;
    end
    assign _4625 = _3414 ? _1493 : _4623;
    assign _101 = _4625;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4589 <= _1493;
        else
            _4589 <= _101;
    end
    assign _102 = _4589;
    assign _103 = f_tx_empty;
    assign _104 = _1646;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1649 <= _1725;
        else
            _1649 <= _104;
    end
    assign _1646 = { _537,
                     f_winner };
    assign _4274 = _1646 == _1649;
    assign _4275 = ~ _4274;
    assign _4626 = ~ _1644;
    assign _4627 = _1641 & _4626;
    assign _105 = _4627;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1644 <= _1493;
        else
            _1644 <= _105;
    end
    assign _1640 = _1639[2:2];
    assign _1641 = _1636 & _1640;
    assign _4273 = _1641 & _1644;
    assign _4276 = _4273 & _4275;
    assign _4629 = _4276 ? _4333 : _2912;
    assign _4631 = _3287 ? _1493 : _4629;
    assign _106 = _4631;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2912 <= _1493;
        else
            _2912 <= _106;
    end
    assign _107 = _2912;
    assign _4244 = _262 & _3196;
    assign _4636 = _4244 ? _4333 : _4634;
    assign _4638 = _3287 ? _1493 : _4636;
    assign _108 = _4638;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4634 <= _1493;
        else
            _4634 <= _108;
    end
    assign _109 = _4634;
    assign _4639 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4639;
    assign _110 = f_pkt_drop1;
    assign _4641 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4641;
    assign _111 = f_pkt_drop0;
    assign _4648 = _111 | _110;
    assign _4646 = _305 & _4125;
    assign _4228 = ~ _4227;
    assign _4221 = f_eng_wait & f_eng_push;
    assign _4229 = _4221 & _4228;
    assign _4166 = ~ _4165;
    assign _4162 = _4158 & _4161;
    assign _4167 = _4162 & _4166;
    assign _4643 = _4167 | _4229;
    assign _112 = _4643;
    assign _4644 = f_rx_push & _911;
    assign _4645 = _4644 | _112;
    assign _4647 = _4645 | _4646;
    assign _4649 = _4647 | _4648;
    assign _4651 = _4649 ? _4333 : _2909;
    assign _4653 = _3287 ? _1493 : _4651;
    assign _113 = _4653;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2909 <= _1493;
        else
            _2909 <= _113;
    end
    assign _114 = _2909;
    assign _8324 = { _114,
                     _109,
                     _107,
                     _103,
                     _102,
                     _96 };
    assign _4655 = _4267 == _2621;
    assign _4656 = _4655 ? _1703 : _2767;
    assign _4657 = _4265 ? _4656 : _2767;
    assign _115 = _4657;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2767 <= _1725;
        else
            _2767 <= _115;
    end
    assign _8323 = { _3400,
                     _3283 };
    assign _8321 = { _3400,
                     _3278 };
    assign _116 = f_in_fetch;
    assign _117 = _4125;
    assign _118 = _2941;
    assign _8318 = ~ _118;
    assign _119 = _2996;
    assign _8317 = ~ _119;
    assign _2873 = _513[60:60];
    assign _2874 = f_in_eval & _2873;
    assign _120 = _2874;
    assign _4667 = _553[61:61];
    assign _4666 = _513[61:61];
    assign _4668 = _539 ? _4667 : _4666;
    assign _4669 = f_entry_now & _4668;
    assign _4671 = _4669 ? _4333 : _2947;
    assign _4660 = _1703[2:2];
    assign _4659 = _4267 == _2641;
    assign _4661 = _4659 ? _4660 : _1493;
    assign _4662 = _4265 ? _4661 : _1493;
    assign _121 = _4662;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4665 <= _1493;
        else
            _4665 <= _121;
    end
    assign _4673 = _4665 ? _1493 : _4671;
    assign _4675 = _3287 ? _1493 : _4673;
    assign _122 = _4675;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2947 <= _1493;
        else
            _2947 <= _122;
    end
    assign _4692 = _124 + _2636;
    assign _4690 = _124 - _2636;
    assign _4693 = _3198 ? _4692 : _4690;
    assign _3208 = ~ _2941;
    assign _4681 = _1773[2:0];
    assign _4683 = _4681 == _3248;
    assign _4679 = _1687 == _3236;
    assign _4680 = _4677 & _4679;
    assign _4684 = _4680 & _4683;
    assign _4687 = _4684 ? _4333 : _1493;
    assign _123 = _4687;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3207 <= _1493;
        else
            _3207 <= _123;
    end
    assign _3209 = _3207 & _3208;
    assign _3196 = _124 == _2601;
    assign _3197 = ~ _3196;
    assign _3198 = _262 & _3197;
    assign _4688 = _3198 ^ _3209;
    assign _4694 = _4688 ? _4693 : _124;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4697 <= _2641;
        else
            _4697 <= _4694;
    end
    assign _124 = _4697;
    assign _2941 = _124 == _2641;
    assign _2942 = ~ _2941;
    assign _4701 = _1703[4:0];
    assign _4698 = _1773[3:0];
    assign _4700 = _4698 == _2576;
    assign _4702 = _4700 ? _4701 : _2934;
    assign _4703 = _4368 ? _4702 : _2934;
    assign _125 = _4703;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2934 <= _3004;
        else
            _2934 <= _125;
    end
    assign _2935 = { gnd,
                     _2934 };
    assign _2936 = _2935 < _306;
    assign _2937 = ~ _2936;
    assign _2931 = _2922[5:5];
    assign _2938 = _2931 & _2937;
    assign _2921 = 6'b000000;
    assign _4708 = _1703[4:0];
    assign _4707 = _1703[7:7];
    assign _4709 = { _4707,
                     _4708 };
    assign _4704 = _1773[3:0];
    assign _4706 = _4704 == _2581;
    assign _4710 = _4706 ? _4709 : _2922;
    assign _4711 = _4368 ? _4710 : _2922;
    assign _126 = _4711;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2922 <= _2921;
        else
            _2922 <= _126;
    end
    assign _2923 = _2922[4:0];
    assign _2925 = _2923 == _3004;
    assign _2927 = _2925 ? _3010 : _2923;
    assign _2928 = { gnd,
                     _2927 };
    assign _2929 = f_rx_rc < _2928;
    assign _2930 = ~ _2929;
    assign _2939 = _2930 | _2938;
    assign _2943 = _2939 | _2942;
    assign _2944 = _2943 | _2878;
    assign _2948 = _2944 | _2947;
    assign _127 = _2948;
    assign _4716 = f_policy == _3425;
    assign _4718 = _4716 ? _4333 : _2878;
    assign _4714 = f_policy == _3400;
    assign _4720 = _4714 ? _4333 : _4718;
    assign _4721 = f_viol_now ? _4720 : _2878;
    assign _4722 = _1636 ? _2878 : _4721;
    assign _4712 = _403 == _1717;
    assign _4723 = _4712 ? _4722 : _2878;
    assign _4725 = _3287 ? _1493 : _4723;
    assign _128 = _4725;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2878 <= _1493;
        else
            _2878 <= _128;
    end
    assign _129 = _2878;
    assign _8247 = f_entry_now ? _1717 : _403;
    assign _8243 = _7913 ? _1716 : _403;
    assign _8234 = f_policy == _3425;
    assign _8236 = _8234 ? _3400 : _403;
    assign _8233 = f_policy == _1717;
    assign _8238 = _8233 ? _1716 : _8236;
    assign _8232 = f_policy == _3400;
    assign _8240 = _8232 ? _3400 : _8238;
    assign _8241 = f_viol_now ? _8240 : _403;
    assign _1631 = f_chgmask3 & f_multi_eff;
    assign _1633 = _1631 == _1725;
    assign _1624 = _1579 == _1490;
    assign _1619 = 16'b0000000000000000;
    assign _1620 = _1579 == _1619;
    assign _1621 = _1620 & _1601;
    assign _1618 = _1541 == _1575;
    assign _1622 = _1618 | _1621;
    assign _1625 = _1540 ? _1624 : _1622;
    assign _1615 = _1030[3:0];
    assign _1617 = _1615 == _2641;
    assign _1626 = _1617 | _1625;
    assign _1613 = _1579 == _1490;
    assign _1609 = _1579 == _1619;
    assign _1610 = _1609 & _1601;
    assign _1607 = _1541 == _1575;
    assign _1611 = _1607 | _1610;
    assign _1614 = _1540 ? _1613 : _1611;
    assign _1605 = _1559 == _1490;
    assign _1600 = { _1508,
                     f_adjage3 };
    assign _1601 = _1538 < _1600;
    assign _1598 = _1559 == _1619;
    assign _1602 = _1598 & _1601;
    assign _1596 = _1541 == _1556;
    assign _1603 = _1596 | _1602;
    assign _1606 = _1540 ? _1605 : _1603;
    assign _1595 = _1072[104:103];
    always @* begin
        case (_1595)
        0:
            _1627 = vdd;
        1:
            _1627 = _1606;
        2:
            _1627 = _1614;
        default:
            _1627 = _1626;
        endcase
    end
    assign _1594 = ~ _1003;
    assign _1628 = _1594 | _1627;
    assign _1579 = _1072[57:42];
    assign _1581 = _1579 == _1490;
    assign _1574 = 17'b00000000000000000;
    assign _1569 = _1437[73:58];
    assign _1567 = _369[73:58];
    assign _1566 = _408[73:58];
    assign _1564 = f_beat_r == _3242;
    assign _1565 = f_in_fetch & _1564;
    assign _1568 = _1565 ? _1567 : _1566;
    assign _1570 = _478 ? _1569 : _1568;
    assign _1571 = { gnd,
                     _1570 };
    assign _1572 = _1571 + _1552;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1575 <= _1574;
        else
            _1575 <= _1572;
    end
    assign _1576 = _1575 < _1541;
    assign _1577 = ~ _1576;
    assign _1559 = _1072[41:26];
    assign _1561 = _1559 == _1619;
    assign _1551 = 14'b00000000000000;
    assign _1552 = { _1551,
                     _1477 };
    assign _1548 = _1437[57:42];
    assign _1546 = _369[57:42];
    assign _1545 = _408[57:42];
    assign _1543 = f_beat_r == _3242;
    assign _1544 = f_in_fetch & _1543;
    assign _1547 = _1544 ? _1546 : _1545;
    assign _1549 = _478 ? _1548 : _1547;
    assign _1550 = { gnd,
                     _1549 };
    assign _1553 = _1550 + _1552;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1556 <= _1574;
        else
            _1556 <= _1553;
    end
    assign _1541 = { gnd,
                     _1538 };
    assign _1557 = _1541 < _1556;
    assign _1558 = ~ _1557;
    assign _1562 = _1558 | _1561;
    assign _1578 = _1562 & _1577;
    assign _1483 = _1072[25:24];
    always @* begin
        case (_1483)
        0:
            _1538 = f_clk0;
        1:
            _1538 = _462;
        2:
            _1538 = _465;
        default:
            _1538 = _465;
        endcase
    end
    assign _1540 = _1538 == _1490;
    assign _1582 = _1540 ? _1581 : _1578;
    assign _1532 = f_changed_all & f_chgmask3;
    assign _1534 = _1532 == _1725;
    assign _1535 = ~ _1534;
    assign _1531 = f_chgmask3 == _1725;
    assign _1536 = _1531 | _1535;
    assign _1525 = _1072[7:0];
    assign _1523 = _1072[15:8];
    assign _1524 = f_pins_s ^ _1523;
    assign _1526 = _1524 & _1525;
    assign _1528 = _1526 == _1725;
    assign _1529 = f_valid3 & _1528;
    assign _1537 = _1529 & _1536;
    assign _1583 = _1537 & _1582;
    assign _1593 = _1583 & _1592;
    assign _1629 = _1593 & _1628;
    assign _1630 = f_in_eval & _1629;
    assign _1634 = _1630 & _1633;
    assign f_fire3 = _1634 & _1087;
    assign _1052 = f_chgmask0 & f_multi_eff;
    assign _1054 = _1052 == _1725;
    assign _1040 = _880 == _1490;
    assign _1036 = _880 == _1619;
    assign _1037 = _1036 & _1014;
    assign _1034 = _470 == _876;
    assign _1038 = _1034 | _1037;
    assign _1041 = _468 ? _1040 : _1038;
    assign _1031 = _1030[3:0];
    assign _1033 = _1031 == _2641;
    assign _1042 = _1033 | _1041;
    assign _1026 = _880 == _1490;
    assign _1022 = _880 == _1619;
    assign _1023 = _1022 & _1014;
    assign _1020 = _470 == _876;
    assign _1024 = _1020 | _1023;
    assign _1027 = _468 ? _1026 : _1024;
    assign _1018 = _860 == _1490;
    assign _1013 = { _1508,
                     f_adjage0 };
    assign _1014 = _466 < _1013;
    assign _1008 = _860 == _1619;
    assign _1015 = _1008 & _1014;
    assign _1006 = _470 == _857;
    assign _1016 = _1006 | _1015;
    assign _1019 = _468 ? _1018 : _1016;
    assign _1005 = _419[104:103];
    always @* begin
        case (_1005)
        0:
            _1043 = vdd;
        1:
            _1043 = _1019;
        2:
            _1043 = _1027;
        default:
            _1043 = _1042;
        endcase
    end
    assign _1004 = ~ _1003;
    assign _1044 = _1004 | _1043;
    assign _880 = _419[57:42];
    assign _882 = _880 == _1490;
    assign _870 = f_shadow0[121:106];
    assign _868 = _369[121:106];
    assign _867 = _417[121:106];
    assign _865 = f_beat_r == _3224;
    assign _866 = f_in_fetch & _865;
    assign _869 = _866 ? _868 : _867;
    assign _871 = _478 ? _870 : _869;
    assign _872 = { gnd,
                    _871 };
    assign _873 = _872 + _853;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _876 <= _1574;
        else
            _876 <= _873;
    end
    assign _877 = _876 < _470;
    assign _878 = ~ _877;
    assign _860 = _419[41:26];
    assign _862 = _860 == _1619;
    assign _853 = { _1551,
                    _852 };
    assign _488 = f_shadow0[105:90];
    assign _483 = _369[105:90];
    assign _482 = _417[105:90];
    assign _480 = f_beat_r == _3224;
    assign _481 = f_in_fetch & _480;
    assign _484 = _481 ? _483 : _482;
    assign _489 = _478 ? _488 : _484;
    assign _490 = { gnd,
                    _489 };
    assign _854 = _490 + _853;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _857 <= _1574;
        else
            _857 <= _854;
    end
    assign _470 = { gnd,
                    _466 };
    assign _858 = _470 < _857;
    assign _859 = ~ _858;
    assign _863 = _859 | _862;
    assign _879 = _863 & _878;
    assign _456 = _419[25:24];
    always @* begin
        case (_456)
        0:
            _466 = f_clk0;
        1:
            _466 = _462;
        2:
            _466 = _465;
        default:
            _466 = _465;
        endcase
    end
    assign _468 = _466 == _1490;
    assign _883 = _468 ? _882 : _879;
    assign _450 = f_changed_all & f_chgmask0;
    assign _452 = _450 == _1725;
    assign _453 = ~ _452;
    assign _436 = f_chgmask0 == _1725;
    assign _454 = _436 | _453;
    assign _429 = _419[7:0];
    assign _427 = _419[15:8];
    assign _428 = f_pins_s ^ _427;
    assign _430 = _428 & _429;
    assign _432 = _430 == _1725;
    assign _7977 = f_beat_r == _3242;
    assign _7978 = _7977 ? _369 : _408;
    assign _7969 = f_beat_r + _3224;
    assign _7971 = _539 ? _1501 : _7969;
    assign _7965 = _7913 ? _1501 : f_beat_r;
    assign _7960 = f_policy == _1717;
    assign _7962 = _7960 ? _1501 : f_beat_r;
    assign _2896 = f_changed_all & f_watch;
    assign _2898 = _2896 == _1725;
    assign _2899 = ~ _2898;
    assign _2894 = ~ _1636;
    assign _2895 = f_in_eval & _2894;
    assign f_unexp_now = _2895 & _2899;
    assign _4729 = ~ f_amb_now;
    assign _4730 = _2893 & _4729;
    assign _4732 = _4730 ? _4333 : _4728;
    assign _4733 = _1636 ? _4728 : _4732;
    assign _4728 = f_act_en ? _1493 : _2891;
    assign _4726 = _403 == _1717;
    assign _4734 = _4726 ? _4733 : _4728;
    assign _130 = _4734;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2891 <= _1493;
        else
            _2891 <= _130;
    end
    assign _2892 = ~ _2891;
    assign _7954 = { _1508,
                     _5858 };
    assign _7950 = _518 & f_tick;
    assign _7949 = 15'b000000000000000;
    assign _7951 = { _7949,
                     _7950 };
    assign _7946 = 16'b0000000000000001;
    assign _7947 = f_clk0 + _7946;
    assign _7943 = f_clk0 == _1490;
    assign _7944 = ~ _7943;
    assign _7945 = f_tick & _7944;
    assign _7948 = _7945 ? _7947 : f_clk0;
    assign _7940 = f_ent_rst[0:0];
    assign _7941 = f_pre_fix & _7940;
    assign _7952 = _7941 ? _7951 : _7948;
    assign _7938 = f_a_rst[0:0];
    assign _545 = f_pf_got == _3236;
    assign _549 = _545 & f_pf_infl;
    assign _543 = f_pf_got[2:2];
    assign _550 = _543 | _549;
    assign _538 = f_pf_loc == _537;
    assign _4783 = _4782 ? _4778 : f_pf_loc;
    assign _131 = _4783;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pf_loc <= _2921;
        else
            f_pf_loc <= _131;
    end
    assign _4775 = _4757 ? _4736 : _4740;
    assign _4774 = _4760 ? _4745 : _4750;
    assign _4776 = _4771 ? _4775 : _4774;
    assign _4772 = _4760 | _4762;
    assign _4771 = _4757 | _4758;
    assign _4773 = _4771 | _4772;
    assign _4777 = _4773 ? _4776 : _4750;
    assign _4768 = _4739 ? _4736 : _4740;
    assign _4767 = _4748 ? _4745 : _4750;
    assign _4769 = _4764 ? _4768 : _4767;
    assign _4765 = _4748 | _4753;
    assign _4764 = _4739 | _4743;
    assign _4766 = _4764 | _4765;
    assign _4770 = _4766 ? _4769 : _4750;
    assign _1587 = _1072[62:62];
    assign _1586 = _1584 == _2641;
    assign _1588 = _1586 & _1587;
    assign _1589 = _1588 & f_tx_last;
    assign _1590 = ~ _1589;
    assign _1584 = _1072[61:58];
    always @* begin
        case (_1584)
        0:
            _1591 = _1590;
        1:
            _1591 = _899;
        2:
            _1591 = _903;
        3:
            _1591 = _907;
        4:
            _1591 = f_tx_empty;
        5:
            _1591 = _911;
        6:
            _1591 = f_flag6;
        7:
            _1591 = _956;
        8:
            _1591 = _961;
        9:
            _1591 = _964;
        10:
            _1591 = _967;
        11:
            _1591 = _970;
        12:
            _1591 = _975;
        13:
            _1591 = _978;
        14:
            _1591 = _992;
        default:
            _1591 = _995;
        endcase
    end
    assign _1592 = _1591 ^ _1587;
    assign _4762 = _4753 & _1592;
    assign _4760 = _4748 & _1374;
    assign _4758 = _4743 & _1208;
    assign _888 = _419[62:62];
    assign _887 = _885 == _2641;
    assign _889 = _887 & _888;
    assign _893 = _889 & f_tx_last;
    assign _894 = ~ _893;
    assign _885 = _419[61:58];
    always @* begin
        case (_885)
        0:
            _996 = _894;
        1:
            _996 = _899;
        2:
            _996 = _903;
        3:
            _996 = _907;
        4:
            _996 = f_tx_empty;
        5:
            _996 = _911;
        6:
            _996 = f_flag6;
        7:
            _996 = _956;
        8:
            _996 = _961;
        9:
            _996 = _964;
        10:
            _996 = _967;
        11:
            _996 = _970;
        12:
            _996 = _975;
        13:
            _996 = _978;
        14:
            _996 = _992;
        default:
            _996 = _995;
        endcase
    end
    assign _997 = _996 ^ _888;
    assign _4757 = _4739 & _997;
    assign _4759 = _4757 | _4758;
    assign _4761 = _4759 | _4760;
    assign _4763 = _4761 | _4762;
    assign _4778 = _4763 ? _4777 : _4770;
    assign _4779 = _4778 == f_pf_loc;
    assign _4780 = ~ _4779;
    assign _4756 = ~ f_pf_on;
    assign _4781 = _4756 | _4780;
    assign _4751 = _4750 == _537;
    assign _4752 = ~ _4751;
    assign _4753 = f_valid3 & _4752;
    assign _4746 = _4745 == _537;
    assign _4747 = ~ _4746;
    assign _4748 = f_valid2 & _4747;
    assign _4741 = _4740 == _537;
    assign _4742 = ~ _4741;
    assign _4743 = f_valid1 & _4742;
    assign _4750 = _1072[110:105];
    assign _4745 = _1066[110:105];
    assign _4740 = _1060[110:105];
    assign _1416 = f_chgmask2 & f_multi_eff;
    assign _1418 = _1416 == _1725;
    assign _1409 = _1361 == _1490;
    assign _1405 = _1361 == _1619;
    assign _1406 = _1405 & _1386;
    assign _1403 = _1274 == _1357;
    assign _1407 = _1403 | _1406;
    assign _1410 = _1273 ? _1409 : _1407;
    assign _1400 = _1030[3:0];
    assign _1402 = _1400 == _2641;
    assign _1411 = _1402 | _1410;
    assign _1398 = _1361 == _1490;
    assign _1394 = _1361 == _1619;
    assign _1395 = _1394 & _1386;
    assign _1392 = _1274 == _1357;
    assign _1396 = _1392 | _1395;
    assign _1399 = _1273 ? _1398 : _1396;
    assign _1390 = _1341 == _1490;
    assign _1385 = { _1508,
                     f_adjage2 };
    assign _1386 = _1271 < _1385;
    assign _1380 = _1341 == _1619;
    assign _1387 = _1380 & _1386;
    assign _1378 = _1274 == _1338;
    assign _1388 = _1378 | _1387;
    assign _1391 = _1273 ? _1390 : _1388;
    assign _1377 = _1066[104:103];
    always @* begin
        case (_1377)
        0:
            _1412 = vdd;
        1:
            _1412 = _1391;
        2:
            _1412 = _1399;
        default:
            _1412 = _1411;
        endcase
    end
    assign _1376 = ~ _1003;
    assign _1413 = _1376 | _1412;
    assign _1369 = _1066[62:62];
    assign _1368 = _1366 == _2641;
    assign _1370 = _1368 & _1369;
    assign _1371 = _1370 & f_tx_last;
    assign _1372 = ~ _1371;
    assign _1366 = _1066[61:58];
    always @* begin
        case (_1366)
        0:
            _1373 = _1372;
        1:
            _1373 = _899;
        2:
            _1373 = _903;
        3:
            _1373 = _907;
        4:
            _1373 = f_tx_empty;
        5:
            _1373 = _911;
        6:
            _1373 = f_flag6;
        7:
            _1373 = _956;
        8:
            _1373 = _961;
        9:
            _1373 = _964;
        10:
            _1373 = _967;
        11:
            _1373 = _970;
        12:
            _1373 = _975;
        13:
            _1373 = _978;
        14:
            _1373 = _992;
        default:
            _1373 = _995;
        endcase
    end
    assign _1374 = _1373 ^ _1369;
    assign _1361 = _1066[57:42];
    assign _1363 = _1361 == _1490;
    assign _1351 = f_shadow2[89:74];
    assign _1349 = _369[89:74];
    assign _1348 = _411[89:74];
    assign _1346 = f_beat_r == _3236;
    assign _1347 = f_in_fetch & _1346;
    assign _1350 = _1347 ? _1349 : _1348;
    assign _1352 = _478 ? _1351 : _1350;
    assign _1353 = { gnd,
                     _1352 };
    assign _1354 = _1353 + _1334;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1357 <= _1574;
        else
            _1357 <= _1354;
    end
    assign _1358 = _1357 < _1274;
    assign _1359 = ~ _1358;
    assign _1341 = _1066[41:26];
    assign _1343 = _1341 == _1619;
    assign _1334 = { _1551,
                     _1333 };
    assign _1284 = f_shadow2[73:58];
    assign _1279 = _369[73:58];
    assign _1278 = _411[73:58];
    assign _1276 = f_beat_r == _3236;
    assign _1277 = f_in_fetch & _1276;
    assign _1280 = _1277 ? _1279 : _1278;
    assign _1285 = _478 ? _1284 : _1280;
    assign _1286 = { gnd,
                     _1285 };
    assign _1335 = _1286 + _1334;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1338 <= _1574;
        else
            _1338 <= _1335;
    end
    assign _1274 = { gnd,
                     _1271 };
    assign _1339 = _1274 < _1338;
    assign _1340 = ~ _1339;
    assign _1344 = _1340 | _1343;
    assign _1360 = _1344 & _1359;
    assign _1270 = _1066[25:24];
    always @* begin
        case (_1270)
        0:
            _1271 = f_clk0;
        1:
            _1271 = _462;
        2:
            _1271 = _465;
        default:
            _1271 = _465;
        endcase
    end
    assign _1273 = _1271 == _1490;
    assign _1364 = _1273 ? _1363 : _1360;
    assign _1264 = f_changed_all & f_chgmask2;
    assign _1266 = _1264 == _1725;
    assign _1267 = ~ _1266;
    assign _1263 = f_chgmask2 == _1725;
    assign _1268 = _1263 | _1267;
    assign _1257 = _1066[7:0];
    assign _1255 = _1066[15:8];
    assign _1256 = f_pins_s ^ _1255;
    assign _1258 = _1256 & _1257;
    assign _1260 = _1258 == _1725;
    assign _1261 = f_valid2 & _1260;
    assign _1269 = _1261 & _1268;
    assign _1365 = _1269 & _1364;
    assign _1375 = _1365 & _1374;
    assign _1414 = _1375 & _1413;
    assign _1415 = f_in_eval & _1414;
    assign _1419 = _1415 & _1418;
    assign f_fire2 = _1419 & _1087;
    assign _1423 = f_fire2 ? _1717 : _3425;
    assign _1086 = f_policy == _1716;
    assign f_valid3 = _1072[111:111];
    assign _1076 = f_valid3 ? f_chgmask3 : _1725;
    assign f_valid2 = _1066[111:111];
    assign _1070 = f_valid2 ? f_chgmask2 : _1725;
    assign _1064 = f_valid1 ? f_chgmask1 : _1725;
    assign _1058 = f_valid0 ? f_chgmask0 : _1725;
    assign _1059 = f_watch | _1058;
    assign _1065 = _1059 | _1064;
    assign _1071 = _1065 | _1070;
    assign f_relevant = _1071 | _1076;
    assign _1078 = f_multi_eff & f_relevant;
    assign _1080 = _1078 == _1725;
    assign _1081 = ~ _1080;
    assign f_amb_now = f_in_eval & _1081;
    assign _1083 = ~ f_amb_now;
    assign _1087 = _1083 | _1086;
    assign _1050 = f_changed & f_chg_now;
    assign _4788 = f_changed & f_chg_now;
    assign _4789 = _1049 | _4788;
    assign _4785 = _403 == _1717;
    assign _4787 = _4785 ? _1725 : _1049;
    assign _4784 = _403 == _1716;
    assign _4790 = _4784 ? _4789 : _4787;
    assign _4792 = _3287 ? _1725 : _4790;
    assign _132 = _4792;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1049 <= _1725;
        else
            _1049 <= _132;
    end
    assign f_multi_eff = _1049 | _1050;
    assign _1250 = f_chgmask1 & f_multi_eff;
    assign _1252 = _1250 == _1725;
    assign _1243 = _1195 == _1490;
    assign _1239 = _1195 == _1619;
    assign _1240 = _1239 & _1220;
    assign _1237 = _1108 == _1191;
    assign _1241 = _1237 | _1240;
    assign _1244 = _1107 ? _1243 : _1241;
    assign _1028 = 16'b1010110011100001;
    assign _4797 = _1030[10:10];
    assign _4796 = _1030[12:12];
    assign _4798 = _4796 ^ _4797;
    assign _4795 = _1030[13:13];
    assign _4799 = _4795 ^ _4798;
    assign _4794 = _1030[15:15];
    assign _4800 = _4794 ^ _4799;
    assign _4793 = _1030[14:0];
    assign _4801 = { _4793,
                     _4800 };
    assign _133 = _4801;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1030 <= _1028;
        else
            _1030 <= _133;
    end
    assign _1234 = _1030[3:0];
    assign _1236 = _1234 == _2641;
    assign _1245 = _1236 | _1244;
    assign _1232 = _1195 == _1490;
    assign _1228 = _1195 == _1619;
    assign _1229 = _1228 & _1220;
    assign _1226 = _1108 == _1191;
    assign _1230 = _1226 | _1229;
    assign _1233 = _1107 ? _1232 : _1230;
    assign _1224 = _1175 == _1490;
    assign _1219 = { _1508,
                     f_adjage1 };
    assign _1220 = _1105 < _1219;
    assign _1214 = _1175 == _1619;
    assign _1221 = _1214 & _1220;
    assign _1212 = _1108 == _1172;
    assign _1222 = _1212 | _1221;
    assign _1225 = _1107 ? _1224 : _1222;
    assign _1211 = _1060[104:103];
    always @* begin
        case (_1211)
        0:
            _1246 = vdd;
        1:
            _1246 = _1225;
        2:
            _1246 = _1233;
        default:
            _1246 = _1245;
        endcase
    end
    assign _4802 = _1639[1:0];
    assign _4803 = _3287 ? _4802 : _1001;
    assign _134 = _4803;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1001 <= _3400;
        else
            _1001 <= _134;
    end
    assign _1003 = _1001 == _1717;
    assign _1210 = ~ _1003;
    assign _1247 = _1210 | _1246;
    assign _4807 = _4490 ? _4333 : _4805;
    assign _4805 = _4456 ? _4333 : _995;
    assign _4808 = _2031 ? _4807 : _4805;
    assign _4810 = _4442 ? _1493 : _4808;
    assign _4812 = _4172 ? _1493 : _4810;
    assign _135 = _4812;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _995 <= _1493;
        else
            _995 <= _135;
    end
    assign _5316 = _4831[7:0];
    assign _5317 = _5316 == _5115;
    assign _5282 = _4831[7:0];
    assign _5283 = _5282 + _5115;
    assign _5284 = { _1725,
                     _5283 };
    assign _5278 = 16'b1010000000000001;
    assign _5276 = _5270[15:1];
    assign _5277 = { _1493,
                     _5276 };
    assign _5279 = _5277 ^ _5278;
    assign _5273 = _5270[15:1];
    assign _5274 = { _1493,
                     _5273 };
    assign _5266 = _5260[15:1];
    assign _5267 = { _1493,
                     _5266 };
    assign _5269 = _5267 ^ _5278;
    assign _5263 = _5260[15:1];
    assign _5264 = { _1493,
                     _5263 };
    assign _5256 = _5250[15:1];
    assign _5257 = { _1493,
                     _5256 };
    assign _5259 = _5257 ^ _5278;
    assign _5253 = _5250[15:1];
    assign _5254 = { _1493,
                     _5253 };
    assign _5246 = _5240[15:1];
    assign _5247 = { _1493,
                     _5246 };
    assign _5249 = _5247 ^ _5278;
    assign _5243 = _5240[15:1];
    assign _5244 = { _1493,
                     _5243 };
    assign _5236 = _5230[15:1];
    assign _5237 = { _1493,
                     _5236 };
    assign _5239 = _5237 ^ _5278;
    assign _5233 = _5230[15:1];
    assign _5234 = { _1493,
                     _5233 };
    assign _5226 = _5220[15:1];
    assign _5227 = { _1493,
                     _5226 };
    assign _5229 = _5227 ^ _5278;
    assign _5223 = _5220[15:1];
    assign _5224 = { _1493,
                     _5223 };
    assign _5216 = _5210[15:1];
    assign _5217 = { _1493,
                     _5216 };
    assign _5219 = _5217 ^ _5278;
    assign _5213 = _5210[15:1];
    assign _5214 = { _1493,
                     _5213 };
    assign _5206 = _5200[15:1];
    assign _5207 = { _1493,
                     _5206 };
    assign _5209 = _5207 ^ _5278;
    assign _5203 = _5200[15:1];
    assign _5204 = { _1493,
                     _5203 };
    assign _5199 = { _1725,
                     _5115 };
    assign _5200 = _4831 ^ _5199;
    assign _5201 = _5200[0:0];
    assign _5210 = _5201 ? _5209 : _5204;
    assign _5211 = _5210[0:0];
    assign _5220 = _5211 ? _5219 : _5214;
    assign _5221 = _5220[0:0];
    assign _5230 = _5221 ? _5229 : _5224;
    assign _5231 = _5230[0:0];
    assign _5240 = _5231 ? _5239 : _5234;
    assign _5241 = _5240[0:0];
    assign _5250 = _5241 ? _5249 : _5244;
    assign _5251 = _5250[0:0];
    assign _5260 = _5251 ? _5259 : _5254;
    assign _5261 = _5260[0:0];
    assign _5270 = _5261 ? _5269 : _5264;
    assign _5271 = _5270[0:0];
    assign _5280 = _5271 ? _5279 : _5274;
    assign _5194 = 8'b00000111;
    assign _5191 = _5186[6:0];
    assign _5193 = { _5191,
                     _1493 };
    assign _5195 = _5193 ^ _5194;
    assign _5188 = _5186[6:0];
    assign _5190 = { _5188,
                     _1493 };
    assign _5181 = _5176[6:0];
    assign _5183 = { _5181,
                     _1493 };
    assign _5185 = _5183 ^ _5194;
    assign _5178 = _5176[6:0];
    assign _5180 = { _5178,
                     _1493 };
    assign _5171 = _5166[6:0];
    assign _5173 = { _5171,
                     _1493 };
    assign _5175 = _5173 ^ _5194;
    assign _5168 = _5166[6:0];
    assign _5170 = { _5168,
                     _1493 };
    assign _5161 = _5156[6:0];
    assign _5163 = { _5161,
                     _1493 };
    assign _5165 = _5163 ^ _5194;
    assign _5158 = _5156[6:0];
    assign _5160 = { _5158,
                     _1493 };
    assign _5151 = _5146[6:0];
    assign _5153 = { _5151,
                     _1493 };
    assign _5155 = _5153 ^ _5194;
    assign _5148 = _5146[6:0];
    assign _5150 = { _5148,
                     _1493 };
    assign _5141 = _5136[6:0];
    assign _5143 = { _5141,
                     _1493 };
    assign _5145 = _5143 ^ _5194;
    assign _5138 = _5136[6:0];
    assign _5140 = { _5138,
                     _1493 };
    assign _5131 = _5126[6:0];
    assign _5133 = { _5131,
                     _1493 };
    assign _5135 = _5133 ^ _5194;
    assign _5128 = _5126[6:0];
    assign _5130 = { _5128,
                     _1493 };
    assign _5121 = _5116[6:0];
    assign _5123 = { _5121,
                     _1493 };
    assign _5125 = _5123 ^ _5194;
    assign _5118 = _5116[6:0];
    assign _5120 = { _5118,
                     _1493 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5114 <= _1725;
        else
            _5114 <= _5111;
    end
    assign _4834 = _981[2:2];
    assign _5115 = _4834 ? _5114 : f_eng_d;
    assign _4833 = _4831[7:0];
    assign _5116 = _4833 ^ _5115;
    assign _5117 = _5116[7:7];
    assign _5126 = _5117 ? _5125 : _5120;
    assign _5127 = _5126[7:7];
    assign _5136 = _5127 ? _5135 : _5130;
    assign _5137 = _5136[7:7];
    assign _5146 = _5137 ? _5145 : _5140;
    assign _5147 = _5146[7:7];
    assign _5156 = _5147 ? _5155 : _5150;
    assign _5157 = _5156[7:7];
    assign _5166 = _5157 ? _5165 : _5160;
    assign _5167 = _5166[7:7];
    assign _5176 = _5167 ? _5175 : _5170;
    assign _5177 = _5176[7:7];
    assign _5186 = _5177 ? _5185 : _5180;
    assign _5187 = _5186[7:7];
    assign _5196 = _5187 ? _5195 : _5190;
    assign _5197 = { _1725,
                     _5196 };
    assign _4827 = _4813 == _1717;
    assign _4830 = _4827 ? _1490 : _1619;
    assign _5288 = _4813 == _3400;
    assign _5290 = _5288 ? _1619 : _4830;
    assign _5286 = _4822 ? _5285 : _4115;
    assign _5291 = _4816 ? _5290 : _5286;
    assign _136 = _5291;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4115 <= _1619;
        else
            _4115 <= _136;
    end
    assign _5307 = _4822 ? _1493 : _4825;
    assign _5303 = f_w_rx_pin[2:2];
    assign _5301 = f_w_rx_op == _3400;
    assign _5302 = _1636 & _5301;
    assign _5304 = _5302 & _5303;
    assign _5299 = _5298 | _263;
    assign _5305 = _5299 | _5304;
    assign _5309 = _5305 ? _4333 : _5307;
    assign _5311 = _4816 ? _1493 : _5309;
    assign _137 = _5311;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4825 <= _1493;
        else
            _4825 <= _137;
    end
    assign _4831 = _4825 ? _4830 : _4115;
    always @* begin
        case (_4813)
        0:
            _5285 = _4831;
        1:
            _5285 = _5197;
        2:
            _5285 = _5280;
        default:
            _5285 = _5284;
        endcase
    end
    assign _5315 = _5285 == _1619;
    assign _5313 = _4813 == _3425;
    assign _5318 = _5313 ? _5317 : _5315;
    assign _4818 = f_act_en & _4303;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4821 <= _1493;
        else
            _4821 <= _4818;
    end
    assign _4817 = _981[2:2];
    assign _4822 = _4817 ? _4821 : f_eng_push;
    assign _5319 = _4822 ? _5318 : _991;
    assign _4813 = _981[1:0];
    assign _4815 = _4813 == _3400;
    assign _4816 = _3287 | _4815;
    assign _5321 = _4816 ? _1493 : _5319;
    assign _138 = _5321;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _991 <= _1493;
        else
            _991 <= _138;
    end
    assign _5336 = _5328 ^ _5335;
    assign _5344 = _5336 & _5343;
    assign _5346 = _5344 == _1619;
    assign _5323 = ~ _5322;
    assign _5347 = _5323 & _5346;
    assign _5349 = _5347 ? _4333 : _988;
    assign _5350 = _2045 ? _5349 : _988;
    assign _5351 = _4490 ? _988 : _5350;
    assign _5352 = _2031 ? _5351 : _988;
    assign _5354 = _4442 ? _1493 : _5352;
    assign _5356 = _4172 ? _1493 : _5354;
    assign _139 = _5356;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _988 <= _1493;
        else
            _988 <= _139;
    end
    assign _5360 = _1703[2:0];
    assign _5357 = _1773[3:0];
    assign _5359 = _5357 == _2565;
    assign _5361 = _5359 ? _5360 : _981;
    assign _5362 = _4368 ? _5361 : _981;
    assign _140 = _5362;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _981 <= _1501;
        else
            _981 <= _140;
    end
    assign _982 = _981[1:0];
    assign _984 = _982 == _3400;
    assign _985 = ~ _984;
    assign _992 = _985 ? _991 : _988;
    assign _5370 = _342[1:1];
    assign _5371 = ~ _5370;
    assign _5366 = _1773[4:0];
    assign _5368 = _5366 == _3112;
    assign _5363 = _1773[5:5];
    assign _5365 = _5363 == _4333;
    assign _5369 = _5365 & _5368;
    assign _5372 = _5369 & _5371;
    assign _5373 = _5372 ? _1703 : _5342;
    assign _5374 = _4600 ? _5373 : _5342;
    assign _141 = _5374;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5342 <= _1725;
        else
            _5342 <= _141;
    end
    assign _5382 = _342[1:1];
    assign _5383 = ~ _5382;
    assign _5378 = _1773[4:0];
    assign _5380 = _5378 == _3118;
    assign _5375 = _1773[5:5];
    assign _5377 = _5375 == _4333;
    assign _5381 = _5377 & _5380;
    assign _5384 = _5381 & _5383;
    assign _5385 = _5384 ? _1703 : _5339;
    assign _5386 = _4600 ? _5385 : _5339;
    assign _142 = _5386;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5339 <= _1725;
        else
            _5339 <= _142;
    end
    assign _5343 = { _5339,
                     _5342 };
    assign _5394 = _342[1:1];
    assign _5395 = ~ _5394;
    assign _5390 = _1773[4:0];
    assign _5392 = _5390 == _3100;
    assign _5387 = _1773[5:5];
    assign _5389 = _5387 == _4333;
    assign _5393 = _5389 & _5392;
    assign _5396 = _5393 & _5395;
    assign _5397 = _5396 ? _1703 : _5334;
    assign _5398 = _4600 ? _5397 : _5334;
    assign _143 = _5398;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5334 <= _1725;
        else
            _5334 <= _143;
    end
    assign _5406 = _342[1:1];
    assign _5407 = ~ _5406;
    assign _5402 = _1773[4:0];
    assign _5404 = _5402 == _3106;
    assign _5399 = _1773[5:5];
    assign _5401 = _5399 == _4333;
    assign _5405 = _5401 & _5404;
    assign _5408 = _5405 & _5407;
    assign _5409 = _5408 ? _1703 : _5331;
    assign _5410 = _4600 ? _5409 : _5331;
    assign _144 = _5410;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5331 <= _1725;
        else
            _5331 <= _144;
    end
    assign _5335 = { _5331,
                     _5334 };
    assign _5449 = g_crc_0[31:16];
    assign _5450 = _5449 ^ _5335;
    assign _5451 = _5450 & _5343;
    assign _5453 = _5451 == _1619;
    assign _5424 = _4481 == _5423;
    assign _5425 = ~ _5424;
    assign _5427 = _5417 ? _5426 : g_crc_bad;
    assign _5428 = _2045 ? _5427 : g_crc_bad;
    assign _5429 = _4490 ? g_crc_bad : _5428;
    assign _5430 = _2031 ? _5429 : g_crc_bad;
    assign _5432 = _4442 ? _1493 : _5430;
    assign _145 = _5432;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_crc_bad <= _1493;
        else
            g_crc_bad <= _145;
    end
    assign _5426 = g_crc_bad | _5425;
    assign _5443 = ~ _5426;
    assign _5441 = 6'b000001;
    assign _5442 = g_left_0 == _5441;
    assign _5444 = _5442 ? _5443 : _978;
    assign _5445 = _5417 ? _5444 : _978;
    assign _5446 = _2045 ? _5445 : _978;
    assign _5447 = _4490 ? _978 : _5446;
    assign _5448 = _2031 ? _5447 : _978;
    assign _5436 = ~ _4172;
    assign _5434 = ~ _4442;
    assign _5433 = g_rx_push & _5322;
    assign _5435 = _5433 & _5434;
    assign _5437 = _5435 & _5436;
    assign _146 = _5437;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_resid_chk <= _1493;
        else
            g_resid_chk <= _146;
    end
    assign _5454 = g_resid_chk ? _5453 : _5448;
    assign _5456 = _4442 ? _1493 : _5454;
    assign _5458 = _4172 ? _1493 : _5456;
    assign _147 = _5458;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _978 <= _1493;
        else
            _978 <= _147;
    end
    assign _5462 = _4433 ? _4333 : _5460;
    assign _5460 = _4399 ? _4333 : _970;
    assign _5463 = _2404 ? _5462 : _5460;
    assign _5465 = _4385 ? _1493 : _5463;
    assign _5467 = _4130 ? _1493 : _5465;
    assign _148 = _5467;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _970 <= _1493;
        else
            _970 <= _148;
    end
    assign _5482 = _5474 ^ _5481;
    assign _5490 = _5482 & _5489;
    assign _5492 = _5490 == _1619;
    assign _5469 = ~ _5468;
    assign _5493 = _5469 & _5492;
    assign _5495 = _5493 ? _4333 : _967;
    assign _5496 = _2418 ? _5495 : _967;
    assign _5497 = _4433 ? _967 : _5496;
    assign _5498 = _2404 ? _5497 : _967;
    assign _5500 = _4385 ? _1493 : _5498;
    assign _5502 = _4130 ? _1493 : _5500;
    assign _149 = _5502;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _967 <= _1493;
        else
            _967 <= _149;
    end
    assign _5510 = _342[0:0];
    assign _5511 = ~ _5510;
    assign _5506 = _1773[4:0];
    assign _5508 = _5506 == _3112;
    assign _5503 = _1773[5:5];
    assign _5505 = _5503 == _1493;
    assign _5509 = _5505 & _5508;
    assign _5512 = _5509 & _5511;
    assign _5513 = _5512 ? _1703 : _5488;
    assign _5514 = _4600 ? _5513 : _5488;
    assign _150 = _5514;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5488 <= _1725;
        else
            _5488 <= _150;
    end
    assign _5522 = _342[0:0];
    assign _5523 = ~ _5522;
    assign _5518 = _1773[4:0];
    assign _5520 = _5518 == _3118;
    assign _5515 = _1773[5:5];
    assign _5517 = _5515 == _1493;
    assign _5521 = _5517 & _5520;
    assign _5524 = _5521 & _5523;
    assign _5525 = _5524 ? _1703 : _5485;
    assign _5526 = _4600 ? _5525 : _5485;
    assign _151 = _5526;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5485 <= _1725;
        else
            _5485 <= _151;
    end
    assign _5489 = { _5485,
                     _5488 };
    assign _5534 = _342[0:0];
    assign _5535 = ~ _5534;
    assign _5530 = _1773[4:0];
    assign _5532 = _5530 == _3100;
    assign _5527 = _1773[5:5];
    assign _5529 = _5527 == _1493;
    assign _5533 = _5529 & _5532;
    assign _5536 = _5533 & _5535;
    assign _5537 = _5536 ? _1703 : _5480;
    assign _5538 = _4600 ? _5537 : _5480;
    assign _152 = _5538;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5480 <= _1725;
        else
            _5480 <= _152;
    end
    assign _5546 = _342[0:0];
    assign _5547 = ~ _5546;
    assign _5542 = _1773[4:0];
    assign _5544 = _5542 == _3106;
    assign _5539 = _1773[5:5];
    assign _5541 = _5539 == _1493;
    assign _5545 = _5541 & _5544;
    assign _5548 = _5545 & _5547;
    assign _5549 = _5548 ? _1703 : _5477;
    assign _5550 = _4600 ? _5549 : _5477;
    assign _153 = _5550;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5477 <= _1725;
        else
            _5477 <= _153;
    end
    assign _5481 = { _5477,
                     _5480 };
    assign _5589 = g_crc[31:16];
    assign _5590 = _5589 ^ _5481;
    assign _5591 = _5590 & _5489;
    assign _5593 = _5591 == _1619;
    assign _5564 = _4424 == _5563;
    assign _5565 = ~ _5564;
    assign _5567 = _5557 ? _5566 : g_crc_bad_0;
    assign _5568 = _2418 ? _5567 : g_crc_bad_0;
    assign _5569 = _4433 ? g_crc_bad_0 : _5568;
    assign _5570 = _2404 ? _5569 : g_crc_bad_0;
    assign _5572 = _4385 ? _1493 : _5570;
    assign _154 = _5572;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_crc_bad_0 <= _1493;
        else
            g_crc_bad_0 <= _154;
    end
    assign _5566 = g_crc_bad_0 | _5565;
    assign _5583 = ~ _5566;
    assign _5582 = g_left == _5441;
    assign _5584 = _5582 ? _5583 : _964;
    assign _5585 = _5557 ? _5584 : _964;
    assign _5586 = _2418 ? _5585 : _964;
    assign _5587 = _4433 ? _964 : _5586;
    assign _5588 = _2404 ? _5587 : _964;
    assign _5576 = ~ _4130;
    assign _5574 = ~ _4385;
    assign _5573 = g_rx_push_0 & _5468;
    assign _5575 = _5573 & _5574;
    assign _5577 = _5575 & _5576;
    assign _155 = _5577;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_resid_chk_0 <= _1493;
        else
            g_resid_chk_0 <= _155;
    end
    assign _5594 = g_resid_chk_0 ? _5593 : _5588;
    assign _5596 = _4385 ? _1493 : _5594;
    assign _5598 = _4130 ? _1493 : _5596;
    assign _156 = _5598;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _964 <= _1493;
        else
            _964 <= _156;
    end
    assign _5600 = _4267 == _2616;
    assign _5601 = _5600 ? _1703 : _954;
    assign _5602 = _4265 ? _5601 : _954;
    assign _157 = _5602;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _954 <= _1725;
        else
            _954 <= _157;
    end
    assign _955 = _954[6:0];
    assign _951 = f_rx_sr[7:1];
    assign _956 = _951 == _955;
    assign _947 = _933[7:7];
    assign _945 = _933[6:6];
    assign _943 = _933[5:5];
    assign _941 = _933[4:4];
    assign _939 = _933[3:3];
    assign _937 = _933[2:2];
    assign _935 = _933[1:1];
    assign _5617 = f_w_rx_op == _1717;
    assign _5615 = f_w_rx_op == _1716;
    assign _5618 = _5615 | _5617;
    assign _5619 = _1636 & _5618;
    assign _5695 = _5619 ? _5694 : _1725;
    assign _5697 = _5613 ? _1725 : _5695;
    assign _158 = _5697;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _933 <= _1725;
        else
            _933 <= _158;
    end
    assign _934 = _933[0:0];
    assign _936 = _934 ^ _935;
    assign _938 = _936 ^ _937;
    assign _940 = _938 ^ _939;
    assign _942 = _940 ^ _941;
    assign _944 = _942 ^ _943;
    assign _946 = _944 ^ _945;
    assign _948 = _946 ^ _947;
    assign _5609 = f_w_rx_pin[1:1];
    assign _5608 = f_w_rx_op == _3425;
    assign _5610 = _5608 & _5609;
    assign _5605 = f_w_rx_pin[2:2];
    assign _5604 = f_w_rx_op == _3400;
    assign _5606 = _5604 & _5605;
    assign _5611 = _5606 | _5610;
    assign _5612 = _1636 & _5611;
    assign _5613 = _3287 | _5612;
    assign _5699 = _5613 ? _1493 : _949;
    assign _159 = _5699;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _930 <= _1493;
        else
            _930 <= _159;
    end
    assign _949 = _930 ^ _948;
    assign _926 = f_rx_sr[7:7];
    assign _924 = f_rx_sr[6:6];
    assign _922 = f_rx_sr[5:5];
    assign _920 = f_rx_sr[4:4];
    assign _918 = f_rx_sr[3:3];
    assign _916 = f_rx_sr[2:2];
    assign _914 = f_rx_sr[1:1];
    assign _913 = f_rx_sr[0:0];
    assign _915 = _913 ^ _914;
    assign _917 = _915 ^ _916;
    assign _919 = _917 ^ _918;
    assign _921 = _919 ^ _920;
    assign _923 = _921 ^ _922;
    assign _925 = _923 ^ _924;
    assign _927 = _925 ^ _926;
    assign _912 = _507[3:3];
    assign f_flag6 = _912 ? _949 : _927;
    assign _5738 = f_rx_used + _5441;
    assign _5736 = f_rx_used - _5441;
    assign _5739 = _2979 ? _5738 : _5736;
    assign _5732 = f_rx_rc - _5441;
    assign _5733 = _2998 ? _5732 : f_rx_rc;
    assign _5728 = ~ _263;
    assign _5721 = ~ f_eng_push;
    assign _5722 = _5298 & _5721;
    assign _5710 = _5298 & f_eng_push;
    assign _5709 = _5708 | _5298;
    assign _5711 = _4227 ? _5710 : _5709;
    assign _5704 = ~ _4227;
    assign _5705 = _5704 & _5298;
    assign _5712 = f_eng_wait ? _5711 : _5705;
    assign _5701 = ~ f_eng_push;
    assign _5700 = ~ f_eng_wait;
    assign _5702 = _5700 & _5701;
    assign _5703 = _263 | _5702;
    assign _5714 = _5703 ? _1493 : _5712;
    assign _160 = _5714;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5708 <= _1493;
        else
            _5708 <= _160;
    end
    assign _5723 = _5708 | _5722;
    assign _5720 = f_eng_wait & _4227;
    assign _5724 = _5720 & _5723;
    assign _5717 = ~ f_eng_push;
    assign _5718 = _5717 | _4227;
    assign _5294 = f_w_rx_pin[1:1];
    assign _5292 = ~ f_entry_now;
    assign _5293 = _4205 & _5292;
    assign _5295 = _5293 & _5294;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5298 <= _1493;
        else
            _5298 <= _5295;
    end
    assign _5715 = ~ f_eng_wait;
    assign _5716 = _5715 & _5298;
    assign _5719 = _5716 & _5718;
    assign _5725 = _5719 | _5724;
    assign _161 = _5725;
    assign _5729 = _161 & _5728;
    assign _5727 = ~ _5726;
    assign _5730 = _5727 | _5729;
    assign _5741 = _5730 ? _5740 : _5733;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5744 <= _2921;
        else
            _5744 <= _5741;
    end
    assign f_rx_rc = _5744;
    assign _2996 = f_rx_rc == _2921;
    assign _2997 = ~ _2996;
    assign _5746 = _1687 == _3248;
    assign _4676 = _1674 & _1679;
    assign _4677 = _4676 & _1684;
    assign _5747 = _4677 & _5746;
    assign _5750 = _5747 ? _4333 : _1493;
    assign _163 = _5750;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2994 <= _1493;
        else
            _2994 <= _163;
    end
    assign _2998 = _2994 & _2997;
    assign _2978 = ~ _263;
    assign _2976 = ~ _911;
    assign _5757 = ~ _5756;
    assign _5753 = f_eng_wait | f_eng_push;
    assign _5751 = _4158 | _4161;
    assign _5752 = _4122 | _5751;
    assign _5754 = _5752 | _5753;
    assign _5758 = _5754 & _5757;
    assign f_rx_push = _5758;
    assign _2977 = f_rx_push & _2976;
    assign _2979 = _2977 & _2978;
    assign _5734 = _2979 ^ _2998;
    assign _5740 = _5734 ? _5739 : f_rx_used;
    assign _5759 = _263 ? _5733 : _5740;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5762 <= _2921;
        else
            _5762 <= _5759;
    end
    assign f_rx_used = _5762;
    assign _911 = f_rx_used == _3420;
    assign _907 = f_rx_sr[0:0];
    assign _5782 = f_tx_sr[7:1];
    assign _5783 = { vdd,
                     _5782 };
    assign _5778 = f_tx_sr[7:4];
    assign _5779 = { _2565,
                     _5778 };
    assign _5775 = f_tx_sr[7:2];
    assign _5776 = { _3425,
                     _5775 };
    assign _5772 = f_tx_sr[7:1];
    assign _5773 = { vdd,
                     _5772 };
    assign _3351 = f_w_rx_pin[1:0];
    assign _3344 = f_w_rx_op == _3400;
    assign _3352 = _3344 ? _3351 : _3400;
    always @* begin
        case (_3352)
        0:
            _5781 = _5773;
        1:
            _5781 = _5776;
        2:
            _5781 = _5779;
        default:
            _5781 = _1723;
        endcase
    end
    assign _5784 = f_entry_now ? _5783 : _5781;
    assign _5770 = _5111[7:7];
    assign _5769 = _5111[6:6];
    assign _5768 = _5111[5:5];
    assign _5767 = _5111[4:4];
    assign _5766 = _5111[3:3];
    assign _5765 = _5111[2:2];
    assign _5764 = _5111[1:1];
    assign _5763 = _5111[0:0];
    assign _5771 = { _5763,
                     _5764,
                     _5765,
                     _5766,
                     _5767,
                     _5768,
                     _5769,
                     _5770 };
    assign _5111 = f_tx_empty ? _1723 : _5109;
    always @* begin
        case (f_a_tx_op)
        0:
            _5785 = f_tx_sr;
        1:
            _5785 = _5111;
        2:
            _5785 = _5771;
        default:
            _5785 = _5784;
        endcase
    end
    assign _5786 = f_act_en ? _5785 : f_tx_sr;
    assign _166 = _5786;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tx_sr <= _1725;
        else
            f_tx_sr <= _166;
    end
    assign _903 = f_tx_sr[0:0];
    assign _5787 = 8'b00001000;
    assign _5791 = _4267 == _2565;
    assign _5792 = _5791 ? _1703 : _5789;
    assign _5793 = _4265 ? _5792 : _5789;
    assign _167 = _5793;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5789 <= _5787;
        else
            _5789 <= _167;
    end
    assign _5814 = _897 + _3353;
    assign _5798 = _4267 == _2571;
    assign _5799 = _5798 ? _1703 : _5796;
    assign _5800 = _4265 ? _5799 : _5796;
    assign _168 = _5800;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5796 <= _5194;
        else
            _5796 <= _168;
    end
    assign _5812 = _1639[7:7];
    assign _5815 = _5812 ? _5814 : _5796;
    assign _5811 = _897 - _3353;
    assign _5807 = _553[30:29];
    assign _5806 = _513[30:29];
    assign _5808 = _539 ? _5807 : _5806;
    assign _5804 = _1072[99:98];
    assign _5803 = _1066[99:98];
    assign _5802 = _1060[99:98];
    assign _5801 = _419[99:98];
    always @* begin
        case (f_winner)
        0:
            _5805 = _5801;
        1:
            _5805 = _5802;
        2:
            _5805 = _5803;
        default:
            _5805 = _5804;
        endcase
    end
    assign _5809 = f_entry_now ? _5808 : _5805;
    always @* begin
        case (_5809)
        0:
            _5816 = _897;
        1:
            _5816 = _5811;
        2:
            _5816 = _5815;
        default:
            _5816 = _5789;
        endcase
    end
    assign _5817 = f_act_en ? _5816 : _897;
    assign _169 = _5817;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _897 <= _1725;
        else
            _897 <= _169;
    end
    assign _899 = _897 == _1725;
    assign f_tx_head_mark = _5108[8:8];
    assign _5824 = ~ f_tx_empty;
    assign _5826 = _5824 & f_tx_head_mark;
    assign _5821 = f_a_tx_op == _1717;
    assign _5819 = f_a_tx_op == _1716;
    assign _5822 = _5819 | _5821;
    assign _5823 = f_act_en & _5822;
    assign _5827 = _5823 ? _5826 : f_tx_last;
    assign _170 = _5827;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tx_last <= _1493;
        else
            f_tx_last <= _170;
    end
    assign _1203 = _1060[62:62];
    assign _1202 = _1200 == _2641;
    assign _1204 = _1202 & _1203;
    assign _1205 = _1204 & f_tx_last;
    assign _1206 = ~ _1205;
    assign _1200 = _1060[61:58];
    always @* begin
        case (_1200)
        0:
            _1207 = _1206;
        1:
            _1207 = _899;
        2:
            _1207 = _903;
        3:
            _1207 = _907;
        4:
            _1207 = f_tx_empty;
        5:
            _1207 = _911;
        6:
            _1207 = f_flag6;
        7:
            _1207 = _956;
        8:
            _1207 = _961;
        9:
            _1207 = _964;
        10:
            _1207 = _967;
        11:
            _1207 = _970;
        12:
            _1207 = _975;
        13:
            _1207 = _978;
        14:
            _1207 = _992;
        default:
            _1207 = _995;
        endcase
    end
    assign _1208 = _1207 ^ _1203;
    assign _1195 = _1060[57:42];
    assign _1197 = _1195 == _1490;
    assign _1185 = f_shadow1[105:90];
    assign _1183 = _369[105:90];
    assign _1182 = _414[105:90];
    assign _1180 = f_beat_r == _3230;
    assign _1181 = f_in_fetch & _1180;
    assign _1184 = _1181 ? _1183 : _1182;
    assign _1186 = _478 ? _1185 : _1184;
    assign _1187 = { gnd,
                     _1186 };
    assign _1188 = _1187 + _1168;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1191 <= _1574;
        else
            _1191 <= _1188;
    end
    assign _1192 = _1191 < _1108;
    assign _1193 = ~ _1192;
    assign _1175 = _1060[41:26];
    assign _1177 = _1175 == _1619;
    assign _1168 = { _1551,
                     _1167 };
    assign _1118 = f_shadow1[89:74];
    assign _1113 = _369[89:74];
    assign _1112 = _414[89:74];
    assign _1110 = f_beat_r == _3230;
    assign _1111 = f_in_fetch & _1110;
    assign _1114 = _1111 ? _1113 : _1112;
    assign _1119 = _478 ? _1118 : _1114;
    assign _1120 = { gnd,
                     _1119 };
    assign _1169 = _1120 + _1168;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1172 <= _1574;
        else
            _1172 <= _1169;
    end
    assign _1108 = { gnd,
                     _1105 };
    assign _1173 = _1108 < _1172;
    assign _1174 = ~ _1173;
    assign _1178 = _1174 | _1177;
    assign _1194 = _1178 & _1193;
    assign _5859 = { _1508,
                     _5858 };
    assign _5852 = _518 & f_tick;
    assign _5853 = { _7949,
                     _5852 };
    assign _5849 = _465 + _7946;
    assign _5845 = _465 == _1490;
    assign _5846 = ~ _5845;
    assign _5847 = f_tick & _5846;
    assign _5850 = _5847 ? _5849 : _465;
    assign _5842 = f_ent_rst[2:2];
    assign _5843 = f_pre_fix & _5842;
    assign _5854 = _5843 ? _5853 : _5850;
    assign _5837 = f_a_rst[2:2];
    assign _5838 = f_act_en & _5837;
    assign _5860 = _5838 ? _5859 : _5854;
    assign _5862 = _3287 ? _1619 : _5860;
    assign _171 = _5862;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _465 <= _1619;
        else
            _465 <= _171;
    end
    assign _1469 = _1439[0:0];
    assign _1471 = _1469 ? _845 : _1501;
    assign _1466 = _1439[1:1];
    assign _1468 = _1466 ? _811 : _1501;
    assign _1472 = _1468 < _1471;
    assign _1473 = _1472 ? _1471 : _1468;
    assign _1461 = _1439[2:2];
    assign _1463 = _1461 ? _775 : _1501;
    assign _1458 = _1439[3:3];
    assign _1460 = _1458 ? _741 : _1501;
    assign _1464 = _1460 < _1463;
    assign _1465 = _1464 ? _1463 : _1460;
    assign _1474 = _1465 < _1473;
    assign _1475 = _1474 ? _1473 : _1465;
    assign _1451 = _1439[4:4];
    assign _1453 = _1451 ? _703 : _1501;
    assign _1448 = _1439[5:5];
    assign _1450 = _1448 ? _669 : _1501;
    assign _1454 = _1450 < _1453;
    assign _1455 = _1454 ? _1453 : _1450;
    assign _1443 = _1439[6:6];
    assign _1445 = _1443 ? _633 : _1501;
    assign _5863 = f_pf_got[1:0];
    assign _5865 = _5863 == _3425;
    assign _5866 = f_pf_infl & _5865;
    assign _5867 = _5866 ? _369 : f_shadow3;
    assign _172 = _5867;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_shadow3 <= _1791;
        else
            f_shadow3 <= _172;
    end
    assign _1437 = f_pf_infl ? _369 : f_shadow3;
    assign _1438 = _1437[39:32];
    assign _1432 = _369[39:32];
    assign _1431 = _408[39:32];
    assign _1429 = f_beat_r == _3242;
    assign _1430 = f_in_fetch & _1429;
    assign _1433 = _1430 ? _1432 : _1431;
    assign _1439 = _478 ? _1438 : _1433;
    assign _1440 = _1439[7:7];
    assign _1442 = _1440 ? _599 : _1501;
    assign _1446 = _1442 < _1445;
    assign _1447 = _1446 ? _1445 : _1442;
    assign _1456 = _1447 < _1455;
    assign _1457 = _1456 ? _1455 : _1447;
    assign _1476 = _1457 < _1475;
    assign _1477 = _1476 ? _1475 : _1457;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_adjage3 <= _1501;
        else
            f_adjage3 <= _1477;
    end
    assign _1325 = _1295[0:0];
    assign _1327 = _1325 ? _845 : _1501;
    assign _1322 = _1295[1:1];
    assign _1324 = _1322 ? _811 : _1501;
    assign _1328 = _1324 < _1327;
    assign _1329 = _1328 ? _1327 : _1324;
    assign _1317 = _1295[2:2];
    assign _1319 = _1317 ? _775 : _1501;
    assign _1314 = _1295[3:3];
    assign _1316 = _1314 ? _741 : _1501;
    assign _1320 = _1316 < _1319;
    assign _1321 = _1320 ? _1319 : _1316;
    assign _1330 = _1321 < _1329;
    assign _1331 = _1330 ? _1329 : _1321;
    assign _1307 = _1295[4:4];
    assign _1309 = _1307 ? _703 : _1501;
    assign _1304 = _1295[5:5];
    assign _1306 = _1304 ? _669 : _1501;
    assign _1310 = _1306 < _1309;
    assign _1311 = _1310 ? _1309 : _1306;
    assign _1299 = _1295[6:6];
    assign _1301 = _1299 ? _633 : _1501;
    assign _1294 = f_shadow2[55:48];
    assign _1292 = _369[55:48];
    assign _5868 = f_pf_got[1:0];
    assign _5870 = _5868 == _1717;
    assign _5871 = f_pf_infl & _5870;
    assign _5872 = _5871 ? _369 : f_shadow2;
    assign _173 = _5872;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_shadow2 <= _1791;
        else
            f_shadow2 <= _173;
    end
    assign _5875 = f_beat_r == _3236;
    assign _5876 = _5875 ? _369 : _411;
    assign _5877 = _478 ? f_shadow2 : _5876;
    assign _5873 = _403 == _1716;
    assign _5878 = _5873 ? _5877 : _411;
    assign _174 = _5878;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _411 <= _1791;
        else
            _411 <= _174;
    end
    assign _1291 = _411[55:48];
    assign _1289 = f_beat_r == _3236;
    assign _1290 = f_in_fetch & _1289;
    assign _1293 = _1290 ? _1292 : _1291;
    assign _1295 = _478 ? _1294 : _1293;
    assign _1296 = _1295[7:7];
    assign _1298 = _1296 ? _599 : _1501;
    assign _1302 = _1298 < _1301;
    assign _1303 = _1302 ? _1301 : _1298;
    assign _1312 = _1303 < _1311;
    assign _1313 = _1312 ? _1311 : _1303;
    assign _1332 = _1313 < _1331;
    assign _1333 = _1332 ? _1331 : _1313;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_adjage2 <= _1501;
        else
            f_adjage2 <= _1333;
    end
    assign _1159 = _1129[0:0];
    assign _1161 = _1159 ? _845 : _1501;
    assign _1156 = _1129[1:1];
    assign _1158 = _1156 ? _811 : _1501;
    assign _1162 = _1158 < _1161;
    assign _1163 = _1162 ? _1161 : _1158;
    assign _1151 = _1129[2:2];
    assign _1153 = _1151 ? _775 : _1501;
    assign _1148 = _1129[3:3];
    assign _1150 = _1148 ? _741 : _1501;
    assign _1154 = _1150 < _1153;
    assign _1155 = _1154 ? _1153 : _1150;
    assign _1164 = _1155 < _1163;
    assign _1165 = _1164 ? _1163 : _1155;
    assign _1141 = _1129[4:4];
    assign _1143 = _1141 ? _703 : _1501;
    assign _1138 = _1129[5:5];
    assign _1140 = _1138 ? _669 : _1501;
    assign _1144 = _1140 < _1143;
    assign _1145 = _1144 ? _1143 : _1140;
    assign _1133 = _1129[6:6];
    assign _1135 = _1133 ? _633 : _1501;
    assign _1128 = f_shadow1[71:64];
    assign _1126 = _369[71:64];
    assign _5879 = f_pf_got[1:0];
    assign _5881 = _5879 == _1716;
    assign _5882 = f_pf_infl & _5881;
    assign _5883 = _5882 ? _369 : f_shadow1;
    assign _175 = _5883;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_shadow1 <= _1791;
        else
            f_shadow1 <= _175;
    end
    assign _5886 = f_beat_r == _3230;
    assign _5887 = _5886 ? _369 : _414;
    assign _5888 = _478 ? f_shadow1 : _5887;
    assign _5884 = _403 == _1716;
    assign _5889 = _5884 ? _5888 : _414;
    assign _176 = _5889;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _414 <= _1791;
        else
            _414 <= _176;
    end
    assign _1125 = _414[71:64];
    assign _1123 = f_beat_r == _3230;
    assign _1124 = f_in_fetch & _1123;
    assign _1127 = _1124 ? _1126 : _1125;
    assign _1129 = _478 ? _1128 : _1127;
    assign _1130 = _1129[7:7];
    assign _1132 = _1130 ? _599 : _1501;
    assign _1136 = _1132 < _1135;
    assign _1137 = _1136 ? _1135 : _1132;
    assign _1146 = _1137 < _1145;
    assign _1147 = _1146 ? _1145 : _1137;
    assign _1166 = _1147 < _1165;
    assign _1167 = _1166 ? _1165 : _1147;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_adjage1 <= _1501;
        else
            f_adjage1 <= _1167;
    end
    assign _842 = _518 & f_tick;
    assign _843 = { _3400,
                    _842 };
    assign _839 = { _3400,
                    f_tick };
    assign _836 = f_tage0 + _3224;
    assign _5891 = _403 == _1717;
    assign _5893 = _5891 ? _1501 : f_tage0;
    assign _5890 = _403 == _1716;
    assign _5894 = _5890 ? _844 : _5893;
    assign _177 = _5894;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage0 <= _1501;
        else
            f_tage0 <= _177;
    end
    assign _831 = f_tage0 == _3260;
    assign _832 = ~ _831;
    assign _826 = f_changed[0:0];
    assign _833 = _826 & _832;
    assign _834 = _833 & f_tick;
    assign _837 = _834 ? _836 : f_tage0;
    assign _823 = f_changed[0:0];
    assign _824 = ~ _823;
    assign _822 = f_chg_now[0:0];
    assign _825 = _822 & _824;
    assign _840 = _825 ? _839 : _837;
    assign _819 = f_changed[0:0];
    assign _818 = f_chg_now[0:0];
    assign _820 = _818 | _819;
    assign _821 = f_pre_fix & _820;
    assign _844 = _821 ? _843 : _840;
    assign _815 = f_changed_all[0:0];
    assign _816 = f_in_fetch & _815;
    assign _845 = _816 ? _844 : _1501;
    assign _813 = _499[0:0];
    assign _846 = _813 ? _845 : _1501;
    assign _808 = _518 & f_tick;
    assign _809 = { _3400,
                    _808 };
    assign _805 = { _3400,
                    f_tick };
    assign _802 = f_tage1 + _3224;
    assign _5896 = _403 == _1717;
    assign _5898 = _5896 ? _1501 : f_tage1;
    assign _5895 = _403 == _1716;
    assign _5899 = _5895 ? _810 : _5898;
    assign _178 = _5899;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage1 <= _1501;
        else
            f_tage1 <= _178;
    end
    assign _797 = f_tage1 == _3260;
    assign _798 = ~ _797;
    assign _792 = f_changed[1:1];
    assign _799 = _792 & _798;
    assign _800 = _799 & f_tick;
    assign _803 = _800 ? _802 : f_tage1;
    assign _789 = f_changed[1:1];
    assign _790 = ~ _789;
    assign _788 = f_chg_now[1:1];
    assign _791 = _788 & _790;
    assign _806 = _791 ? _805 : _803;
    assign _785 = f_changed[1:1];
    assign _784 = f_chg_now[1:1];
    assign _786 = _784 | _785;
    assign _787 = f_pre_fix & _786;
    assign _810 = _787 ? _809 : _806;
    assign _781 = f_changed_all[1:1];
    assign _782 = f_in_fetch & _781;
    assign _811 = _782 ? _810 : _1501;
    assign _779 = _499[1:1];
    assign _812 = _779 ? _811 : _1501;
    assign _847 = _812 < _846;
    assign _848 = _847 ? _846 : _812;
    assign _772 = _518 & f_tick;
    assign _773 = { _3400,
                    _772 };
    assign _769 = { _3400,
                    f_tick };
    assign _766 = f_tage2 + _3224;
    assign _5901 = _403 == _1717;
    assign _5903 = _5901 ? _1501 : f_tage2;
    assign _5900 = _403 == _1716;
    assign _5904 = _5900 ? _774 : _5903;
    assign _179 = _5904;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage2 <= _1501;
        else
            f_tage2 <= _179;
    end
    assign _761 = f_tage2 == _3260;
    assign _762 = ~ _761;
    assign _756 = f_changed[2:2];
    assign _763 = _756 & _762;
    assign _764 = _763 & f_tick;
    assign _767 = _764 ? _766 : f_tage2;
    assign _753 = f_changed[2:2];
    assign _754 = ~ _753;
    assign _752 = f_chg_now[2:2];
    assign _755 = _752 & _754;
    assign _770 = _755 ? _769 : _767;
    assign _749 = f_changed[2:2];
    assign _748 = f_chg_now[2:2];
    assign _750 = _748 | _749;
    assign _751 = f_pre_fix & _750;
    assign _774 = _751 ? _773 : _770;
    assign _745 = f_changed_all[2:2];
    assign _746 = f_in_fetch & _745;
    assign _775 = _746 ? _774 : _1501;
    assign _743 = _499[2:2];
    assign _776 = _743 ? _775 : _1501;
    assign _738 = _518 & f_tick;
    assign _739 = { _3400,
                    _738 };
    assign _735 = { _3400,
                    f_tick };
    assign _732 = f_tage3 + _3224;
    assign _5906 = _403 == _1717;
    assign _5908 = _5906 ? _1501 : f_tage3;
    assign _5905 = _403 == _1716;
    assign _5909 = _5905 ? _740 : _5908;
    assign _180 = _5909;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage3 <= _1501;
        else
            f_tage3 <= _180;
    end
    assign _727 = f_tage3 == _3260;
    assign _728 = ~ _727;
    assign _722 = f_changed[3:3];
    assign _729 = _722 & _728;
    assign _730 = _729 & f_tick;
    assign _733 = _730 ? _732 : f_tage3;
    assign _719 = f_changed[3:3];
    assign _720 = ~ _719;
    assign _718 = f_chg_now[3:3];
    assign _721 = _718 & _720;
    assign _736 = _721 ? _735 : _733;
    assign _715 = f_changed[3:3];
    assign _714 = f_chg_now[3:3];
    assign _716 = _714 | _715;
    assign _717 = f_pre_fix & _716;
    assign _740 = _717 ? _739 : _736;
    assign _711 = f_changed_all[3:3];
    assign _712 = f_in_fetch & _711;
    assign _741 = _712 ? _740 : _1501;
    assign _709 = _499[3:3];
    assign _742 = _709 ? _741 : _1501;
    assign _777 = _742 < _776;
    assign _778 = _777 ? _776 : _742;
    assign _849 = _778 < _848;
    assign _850 = _849 ? _848 : _778;
    assign _700 = _518 & f_tick;
    assign _701 = { _3400,
                    _700 };
    assign _697 = { _3400,
                    f_tick };
    assign _694 = f_tage4 + _3224;
    assign _5911 = _403 == _1717;
    assign _5913 = _5911 ? _1501 : f_tage4;
    assign _5910 = _403 == _1716;
    assign _5914 = _5910 ? _702 : _5913;
    assign _181 = _5914;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage4 <= _1501;
        else
            f_tage4 <= _181;
    end
    assign _689 = f_tage4 == _3260;
    assign _690 = ~ _689;
    assign _684 = f_changed[4:4];
    assign _691 = _684 & _690;
    assign _692 = _691 & f_tick;
    assign _695 = _692 ? _694 : f_tage4;
    assign _681 = f_changed[4:4];
    assign _682 = ~ _681;
    assign _680 = f_chg_now[4:4];
    assign _683 = _680 & _682;
    assign _698 = _683 ? _697 : _695;
    assign _677 = f_changed[4:4];
    assign _676 = f_chg_now[4:4];
    assign _678 = _676 | _677;
    assign _679 = f_pre_fix & _678;
    assign _702 = _679 ? _701 : _698;
    assign _673 = f_changed_all[4:4];
    assign _674 = f_in_fetch & _673;
    assign _703 = _674 ? _702 : _1501;
    assign _671 = _499[4:4];
    assign _704 = _671 ? _703 : _1501;
    assign _666 = _518 & f_tick;
    assign _667 = { _3400,
                    _666 };
    assign _663 = { _3400,
                    f_tick };
    assign _660 = f_tage5 + _3224;
    assign _5916 = _403 == _1717;
    assign _5918 = _5916 ? _1501 : f_tage5;
    assign _5915 = _403 == _1716;
    assign _5919 = _5915 ? _668 : _5918;
    assign _182 = _5919;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage5 <= _1501;
        else
            f_tage5 <= _182;
    end
    assign _655 = f_tage5 == _3260;
    assign _656 = ~ _655;
    assign _650 = f_changed[5:5];
    assign _657 = _650 & _656;
    assign _658 = _657 & f_tick;
    assign _661 = _658 ? _660 : f_tage5;
    assign _647 = f_changed[5:5];
    assign _648 = ~ _647;
    assign _646 = f_chg_now[5:5];
    assign _649 = _646 & _648;
    assign _664 = _649 ? _663 : _661;
    assign _643 = f_changed[5:5];
    assign _642 = f_chg_now[5:5];
    assign _644 = _642 | _643;
    assign _645 = f_pre_fix & _644;
    assign _668 = _645 ? _667 : _664;
    assign _639 = f_changed_all[5:5];
    assign _640 = f_in_fetch & _639;
    assign _669 = _640 ? _668 : _1501;
    assign _637 = _499[5:5];
    assign _670 = _637 ? _669 : _1501;
    assign _705 = _670 < _704;
    assign _706 = _705 ? _704 : _670;
    assign _630 = _518 & f_tick;
    assign _631 = { _3400,
                    _630 };
    assign _627 = { _3400,
                    f_tick };
    assign _624 = f_tage6 + _3224;
    assign _5921 = _403 == _1717;
    assign _5923 = _5921 ? _1501 : f_tage6;
    assign _5920 = _403 == _1716;
    assign _5924 = _5920 ? _632 : _5923;
    assign _183 = _5924;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage6 <= _1501;
        else
            f_tage6 <= _183;
    end
    assign _619 = f_tage6 == _3260;
    assign _620 = ~ _619;
    assign _614 = f_changed[6:6];
    assign _621 = _614 & _620;
    assign _622 = _621 & f_tick;
    assign _625 = _622 ? _624 : f_tage6;
    assign _611 = f_changed[6:6];
    assign _612 = ~ _611;
    assign _610 = f_chg_now[6:6];
    assign _613 = _610 & _612;
    assign _628 = _613 ? _627 : _625;
    assign _607 = f_changed[6:6];
    assign _606 = f_chg_now[6:6];
    assign _608 = _606 | _607;
    assign _609 = f_pre_fix & _608;
    assign _632 = _609 ? _631 : _628;
    assign _603 = f_changed_all[6:6];
    assign _604 = f_in_fetch & _603;
    assign _633 = _604 ? _632 : _1501;
    assign _601 = _499[6:6];
    assign _634 = _601 ? _633 : _1501;
    assign _596 = _518 & f_tick;
    assign _597 = { _3400,
                    _596 };
    assign _593 = { _3400,
                    f_tick };
    assign _590 = f_tage7 + _3224;
    assign _5926 = _403 == _1717;
    assign _5928 = _5926 ? _1501 : f_tage7;
    assign _5925 = _403 == _1716;
    assign _5929 = _5925 ? _598 : _5928;
    assign _184 = _5929;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_tage7 <= _1501;
        else
            f_tage7 <= _184;
    end
    assign _573 = f_tage7 == _3260;
    assign _574 = ~ _573;
    assign _568 = f_changed[7:7];
    assign _575 = _568 & _574;
    assign _588 = _575 & f_tick;
    assign _591 = _588 ? _590 : f_tage7;
    assign _565 = f_changed[7:7];
    assign _566 = ~ _565;
    assign _564 = f_chg_now[7:7];
    assign _567 = _564 & _566;
    assign _594 = _567 ? _593 : _591;
    assign _561 = f_changed[7:7];
    assign _560 = f_chg_now[7:7];
    assign _562 = _560 | _561;
    assign _563 = f_pre_fix & _562;
    assign _598 = _563 ? _597 : _594;
    assign _502 = f_changed_all[7:7];
    assign _503 = f_in_fetch & _502;
    assign _599 = _503 ? _598 : _1501;
    assign _498 = f_shadow0[87:80];
    assign _496 = _369[87:80];
    assign _5936 = f_shadow0[63:0];
    assign _5935 = _417[63:0];
    assign _5937 = _551 ? _5936 : _5935;
    assign _5934 = f_shadow0[127:64];
    assign _5938 = { _5934,
                     _5937 };
    assign _5932 = f_beat_r == _3224;
    assign _5933 = _5932 ? _369 : _417;
    assign _5939 = _478 ? _5938 : _5933;
    assign _5930 = _403 == _1716;
    assign _5940 = _5930 ? _5939 : _417;
    assign _185 = _5940;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _417 <= _1791;
        else
            _417 <= _185;
    end
    assign _495 = _417[87:80];
    assign _493 = f_beat_r == _3224;
    assign _494 = f_in_fetch & _493;
    assign _497 = _494 ? _496 : _495;
    assign _499 = _478 ? _498 : _497;
    assign _500 = _499[7:7];
    assign _600 = _500 ? _599 : _1501;
    assign _635 = _600 < _634;
    assign _636 = _635 ? _634 : _600;
    assign _707 = _636 < _706;
    assign _708 = _707 ? _706 : _636;
    assign _851 = _708 < _850;
    assign _852 = _851 ? _850 : _708;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_adjage0 <= _1501;
        else
            f_adjage0 <= _852;
    end
    always @* begin
        case (f_winner)
        0:
            _5856 = f_adjage0;
        1:
            _5856 = f_adjage1;
        2:
            _5856 = f_adjage2;
        default:
            _5856 = f_adjage3;
        endcase
    end
    assign _5858 = f_entry_now ? _1501 : _5856;
    assign _7877 = { _1508,
                     _5858 };
    assign _7873 = _518 & f_tick;
    assign _7874 = { _7949,
                     _7873 };
    assign _7870 = _462 + _7946;
    assign _7866 = _462 == _1490;
    assign _7867 = ~ _7866;
    assign _585 = 9'b111111111;
    assign _586 = _578 == _585;
    assign _583 = 6'b111111;
    assign _582 = _578[5:0];
    assign _584 = _582 == _583;
    assign _577 = 9'b000000000;
    assign _5941 = 9'b000000001;
    assign _5942 = _578 + _5941;
    assign _5944 = _3287 ? _577 : _5942;
    assign _186 = _5944;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _578 <= _577;
        else
            _578 <= _186;
    end
    assign _579 = _578[2:0];
    assign _581 = _579 == _3260;
    always @* begin
        case (_514)
        0:
            f_tick = vdd;
        1:
            f_tick = _581;
        2:
            f_tick = _584;
        default:
            f_tick = _586;
        endcase
    end
    assign _7868 = f_tick & _7867;
    assign _7871 = _7868 ? _7870 : _462;
    assign _5946 = _1636 ? _5832 : _1501;
    assign _5947 = f_in_eval ? _5946 : f_ent_rst;
    assign _5949 = _3287 ? _3260 : _5947;
    assign _187 = _5949;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_ent_rst <= _1501;
        else
            f_ent_rst <= _187;
    end
    assign _7863 = f_ent_rst[1:1];
    assign _554 = _553[63:62];
    assign _556 = _554 == _3400;
    assign _557 = ~ _556;
    assign _552 = _508 & _551;
    assign _558 = _552 & _557;
    assign _514 = _513[63:62];
    assign _516 = _514 == _3400;
    assign _517 = ~ _516;
    assign _511 = f_beat_r == _3230;
    assign _508 = _507[4:4];
    assign _509 = _508 & f_in_fetch;
    assign _512 = _509 & _511;
    assign _518 = _512 & _517;
    assign f_pre_fix = _518 | _558;
    assign _7864 = f_pre_fix & _7863;
    assign _7875 = _7864 ? _7874 : _7871;
    assign _5955 = f_pf_got + _3224;
    assign _5956 = f_pf_infl ? _5955 : f_pf_got;
    assign _5958 = _4782 ? _1501 : _5956;
    assign _5959 = _5953 ? _1501 : _5958;
    assign _188 = _5959;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pf_got <= _1501;
        else
            f_pf_got <= _188;
    end
    assign _7856 = f_pf_got[1:0];
    assign _7858 = _7856 == _3400;
    assign _7845 = _539 & f_fetch_rd;
    assign _2725 = f_pf_n[2:2];
    assign _2726 = ~ _2725;
    assign _2720 = ~ _2710;
    assign _2717 = f_pkt_tx_req1 | _2698;
    assign _2718 = ~ _2717;
    assign _2714 = f_pkt_tx_req0 | _2672;
    assign _2715 = ~ _2714;
    assign _7841 = f_pkt_gh & _6443;
    assign _7839 = f_pkt_g1 & _2698;
    assign _2668 = ~ _2667;
    assign _2663 = ~ _2662;
    assign _5969 = _5967 ? _4333 : _2656;
    assign _5971 = _5965 ? _1493 : _5969;
    assign _189 = _5971;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2656 <= _1493;
        else
            _2656 <= _189;
    end
    assign _2652 = ~ _2214;
    assign _2658 = _2241 | _2210;
    assign _7816 = ~ _1840;
    assign _7817 = _1838 & _7816;
    assign _7818 = _7817 | _2098;
    assign _7821 = _7818 ? _1716 : _1717;
    assign _7809 = ~ _2120;
    assign _7810 = _2112 & _7809;
    assign _7811 = _975 | _7810;
    assign _7812 = _7811 | _7801;
    assign _7814 = _7812 ? _1717 : _7808;
    assign _7795 = g_run_0 + _3224;
    assign _7792 = g_run_0 + _3224;
    assign _7788 = vdd == g_last_0;
    assign _7786 = g_run_0 == _1501;
    assign _7787 = ~ _7786;
    assign _7789 = _7787 & _7788;
    assign _7793 = _7789 ? _7792 : _3224;
    assign _7784 = _2035 == _1717;
    assign _7796 = _7784 ? _7795 : _7793;
    assign _7797 = _7796 == _2042;
    assign _7778 = g_run_0 + _3224;
    assign _7774 = gnd == g_last_0;
    assign _7772 = g_run_0 == _1501;
    assign _7773 = ~ _7772;
    assign _7775 = _7773 & _7774;
    assign _7779 = _7775 ? _7778 : _3224;
    assign _7770 = _2035 == _1717;
    assign _7781 = _7770 ? _1501 : _7779;
    assign _7782 = _7781 == _2042;
    assign _7798 = _4481 ? _7797 : _7782;
    assign _7799 = _2038 & _7798;
    assign _7800 = ~ _7799;
    assign _7766 = g_left_0 == _5441;
    assign _7764 = g_left_0 == _2921;
    assign _7767 = _5417 ? _7766 : _7764;
    assign _7759 = g_cnt_0 + _7946;
    assign _7760 = _7759 == _2065;
    assign _7757 = g_cnt_0 == _2065;
    assign _7761 = _2067 ? _7760 : _7757;
    assign _7755 = ~ _4490;
    assign _7756 = _2031 & _7755;
    assign _7762 = _7756 & _7761;
    assign _7768 = _7762 & _7767;
    assign _7801 = _7768 & _7800;
    assign _7803 = _7801 ? _3425 : _7754;
    assign _7805 = _4490 ? _3400 : _7803;
    assign _7751 = _2120 ? _7749 : _3425;
    assign _7745 = _1865 & _1863;
    assign _7747 = _7745 ? _1717 : g_mode_0;
    assign _7749 = _2100 ? _1717 : _7747;
    assign _7752 = _2112 ? _7751 : _7749;
    assign _6003 = _2120 ? _6002 : _5974;
    assign _6004 = _2112 ? _6003 : _5974;
    assign _190 = _6004;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5974 <= _1493;
        else
            _5974 <= _190;
    end
    assign _6016 = ~ _6002;
    assign _6014 = ~ f_lane1_out;
    assign _6015 = _6002 ? f_lane1_out : _6014;
    always @* begin
        case (_1866)
        0:
            _6017 = _6002;
        1:
            _6017 = _6015;
        2:
            _6017 = _6016;
        default:
            _6017 = _6002;
        endcase
    end
    assign _6018 = _2120 ? _6017 : _4333;
    assign _6019 = _2112 ? _6018 : f_lane1_out;
    assign _6011 = ~ _2111;
    assign _6008 = _1866 == _1717;
    assign _6005 = ~ _1838;
    assign _6006 = _1834 & _6005;
    assign _6009 = _6006 & _6008;
    assign _6010 = _6009 & _2030;
    assign _6012 = _6010 & _6011;
    assign _6020 = _6012 ? _5974 : _6019;
    assign _6022 = _4456 ? _4333 : _6020;
    assign _6024 = _2091 ? _4333 : _6022;
    assign _6026 = _4442 ? _4333 : _6024;
    assign _6028 = _4172 ? _4333 : _6026;
    assign _191 = _6028;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _191;
    end
    assign _4454 = _1856 == f_lane1_out;
    assign _4455 = ~ _4454;
    assign _4450 = _1866 == _1717;
    assign _4451 = ~ _4450;
    assign _4447 = ~ _1840;
    assign _4445 = _1837[6:6];
    assign _4443 = ~ _1838;
    assign _4444 = _1834 & _4443;
    assign _4446 = _4444 & _4445;
    assign _4448 = _4446 & _4447;
    assign _4452 = _4448 & _4451;
    assign _4453 = _4452 & _2030;
    assign _4456 = _4453 & _4455;
    assign _7754 = _4456 ? _3400 : _7752;
    assign _2006 = _2000 == _1619;
    assign _2003 = _1921 == _2000;
    assign _1994 = _1882[15:2];
    assign _1995 = { _3400,
                     _1994 };
    assign _1991 = _1882[15:1];
    assign _1992 = { _1493,
                     _1991 };
    assign _1996 = _1992 + _1995;
    assign _1988 = _1882[15:1];
    assign _1989 = { _1493,
                     _1988 };
    assign _1986 = _1838 & _1868;
    assign _1997 = _1986 ? _1996 : _1989;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2000 <= _1619;
        else
            _2000 <= _1997;
    end
    assign _2001 = g_ph_0 == _2000;
    assign _1985 = ~ _1984;
    assign _2002 = _1985 & _2001;
    assign _1977 = ~ g_hoff_0;
    assign _1954 = _1951[17:0];
    assign _1950 = 19'b0000000000000000000;
    assign _1948 = _1885 + _1887;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1951 <= _1950;
        else
            _1951 <= _1948;
    end
    assign _1952 = _1951[18:18];
    assign _1953 = ~ _1952;
    assign _1955 = { _1953,
                     _1954 };
    assign _1946 = _1938[17:0];
    assign _1944 = _1938[18:18];
    assign _1945 = ~ _1944;
    assign _1947 = { _1945,
                     _1946 };
    assign _1956 = _1947 < _1955;
    assign _1941 = _1938[17:0];
    assign _1936 = ~ _1916;
    assign _1935 = ~ _1934;
    assign _1937 = _1935 & _1936;
    assign _1931 = { gnd,
                     g_ph_0 };
    assign _1924 = g_ph_0 == _1619;
    assign _1925 = { _1924,
                     _1924 };
    assign _1926 = { _1925,
                     _1925 };
    assign _1927 = { _1926,
                     _1926 };
    assign _1928 = { _1927,
                     _1927 };
    assign _1929 = { _1928,
                     _1924 };
    assign _1922 = { gnd,
                     _1921 };
    assign _1930 = _1922 | _1929;
    assign _1915 = ~ _1914;
    assign _7689 = ~ g_hoff_0;
    assign _7686 = _1865 & _1863;
    assign _7687 = _7686 & _1868;
    assign _7688 = _7687 ? _1914 : g_hoff_0;
    assign _1980 = _1964 < g_ph_0;
    assign _1981 = ~ _1980;
    assign _1921 = g_ph_0 - _7946;
    assign _7672 = g_ph_0 + _7946;
    assign _7673 = _1984 ? _7672 : g_ph_0;
    assign _7674 = _1978 ? _1921 : _7673;
    assign _7676 = _1871 ? _1619 : _7674;
    assign _7678 = _7676 + _7946;
    assign _6075 = _6071 == _1574;
    assign _6067 = { gnd,
                     _1882 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6070 <= _1574;
        else
            _6070 <= _6067;
    end
    assign _6062 = 17'b00000000000000001;
    assign _6061 = { gnd,
                     _1882 };
    assign _6063 = _6061 - _6062;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6066 <= _1574;
        else
            _6066 <= _6063;
    end
    assign _6039 = _342[1:1];
    assign _6040 = ~ _6039;
    assign _6035 = _1773[4:0];
    assign _6037 = _6035 == _3016;
    assign _6032 = _1773[5:5];
    assign _6034 = _6032 == _4333;
    assign _6038 = _6034 & _6037;
    assign _6041 = _6038 & _6040;
    assign _6042 = _6041 ? _1703 : _6031;
    assign _6043 = _4600 ? _6042 : _6031;
    assign _192 = _6043;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6031 <= _1725;
        else
            _6031 <= _192;
    end
    assign _6079 = { gnd,
                     _6031 };
    assign _6081 = _6080[7:0];
    assign _6082 = _6077 ? _6081 : _6052;
    assign _6083 = _6049 ? _6082 : _6052;
    assign _6085 = _4442 ? _1725 : _6083;
    assign _193 = _6085;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6052 <= _1725;
        else
            _6052 <= _193;
    end
    assign _6078 = { gnd,
                     _6052 };
    assign _6080 = _6078 + _6079;
    assign _6086 = _6080[8:8];
    assign _6087 = _6077 ? _6086 : g_extra;
    assign _6088 = _6049 ? _6087 : g_extra;
    assign _6090 = _4442 ? _1493 : _6088;
    assign _194 = _6090;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_extra <= _1493;
        else
            g_extra <= _194;
    end
    assign _6071 = g_extra ? _6070 : _6066;
    assign _6057 = { gnd,
                     g_ph_0 };
    assign _6072 = _6057 == _6071;
    assign _6055 = ~ _1984;
    assign _6054 = ~ _1978;
    assign _6056 = _6054 & _6055;
    assign _6073 = _6056 & _6072;
    assign _6076 = _1871 ? _6075 : _6073;
    assign _6053 = ~ _1840;
    assign _6077 = _6053 & _6076;
    assign _7680 = _6077 ? _1619 : _7678;
    assign _6048 = ~ _1840;
    assign _7657 = ~ _2200;
    assign _7650 = _2693 ? _4333 : _2688;
    assign _4346 = ~ _4326;
    assign _4320 = g_bitpos_0 == _1501;
    assign _2042 = _2034[4:2];
    assign _7627 = g_run_0 + _3224;
    assign _7628 = _4481 ? _7627 : _1501;
    assign _7623 = g_run_0 + _3224;
    assign _7619 = _4481 == g_last_0;
    assign _7617 = g_run_0 == _1501;
    assign _7618 = ~ _7617;
    assign _7620 = _7618 & _7619;
    assign _7624 = _7620 ? _7623 : _3224;
    assign _7615 = _2035 == _1717;
    assign _7629 = _7615 ? _7628 : _7624;
    assign _7630 = _4490 ? _7613 : _7629;
    assign _7609 = g_run_0 + _3224;
    assign _7610 = _6002 ? _7609 : _1501;
    assign _7605 = g_run_0 + _3224;
    assign _7601 = _6002 == g_last_0;
    assign _7599 = g_run_0 == _1501;
    assign _7600 = ~ _7599;
    assign _7602 = _7600 & _7601;
    assign _7606 = _7602 ? _7605 : _3224;
    assign _7597 = _2035 == _1717;
    assign _7611 = _7597 ? _7610 : _7606;
    assign _6110 = _6109 ? _6107 : g_lim;
    assign _6111 = g_len_cap ? _6110 : g_lim;
    assign _195 = _6111;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_lim <= _1725;
        else
            g_lim <= _195;
    end
    assign _2064 = { _1725,
                     g_lim };
    assign _6119 = _342[1:1];
    assign _6120 = ~ _6119;
    assign _6115 = _1773[4:0];
    assign _6117 = _6115 == _3124;
    assign _6112 = _1773[5:5];
    assign _6114 = _6112 == _4333;
    assign _6118 = _6114 & _6117;
    assign _6121 = _6118 & _6120;
    assign _6122 = _6121 ? _1703 : _2058;
    assign _6123 = _4600 ? _6122 : _2058;
    assign _196 = _6123;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2058 <= _1725;
        else
            _2058 <= _196;
    end
    assign _6131 = _342[1:1];
    assign _6132 = ~ _6131;
    assign _6127 = _1773[4:0];
    assign _6129 = _6127 == _3130;
    assign _6124 = _1773[5:5];
    assign _6126 = _6124 == _4333;
    assign _6130 = _6126 & _6129;
    assign _6133 = _6130 & _6132;
    assign _6134 = _6133 ? _1703 : _2055;
    assign _6135 = _4600 ? _6134 : _2055;
    assign _197 = _6135;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2055 <= _1725;
        else
            _2055 <= _197;
    end
    assign _2059 = { _2055,
                     _2058 };
    assign _5327 = g_sr[14:0];
    assign _5328 = { _5327,
                     _4481 };
    assign _6136 = _2045 ? _5328 : g_sr;
    assign _6137 = _4490 ? g_sr : _6136;
    assign _6138 = _2031 ? _6137 : g_sr;
    assign _6140 = _4442 ? _1619 : _6138;
    assign _198 = _6140;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_sr <= _1619;
        else
            g_sr <= _198;
    end
    assign _6102 = g_sr[3:0];
    assign _6148 = _342[1:1];
    assign _6149 = ~ _6148;
    assign _6144 = _1773[4:0];
    assign _6146 = _6144 == _3142;
    assign _6141 = _1773[5:5];
    assign _6143 = _6141 == _4333;
    assign _6147 = _6143 & _6146;
    assign _6150 = _6147 & _6149;
    assign _6151 = _6150 ? _1703 : _6100;
    assign _6152 = _4600 ? _6151 : _6100;
    assign _199 = _6152;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6100 <= _1725;
        else
            _6100 <= _199;
    end
    assign _6101 = _6100[3:0];
    assign _6103 = _6101 < _6102;
    assign _6104 = _6103 ? _6101 : _6102;
    assign _6106 = { _1493,
                     _6104,
                     _1501 };
    assign _6096 = { _3400,
                     _2076 };
    assign _6107 = _6096 + _6106;
    assign _6108 = { _1725,
                     _6107 };
    assign _6109 = _6108 < _2059;
    assign _6178 = _6109 ? _4333 : g_len_known;
    assign _6160 = g_cnt_0[5:0];
    assign _6165 = _6160 == _6164;
    assign _6156 = g_cnt_0[15:6];
    assign _6158 = _6156 == _1505;
    assign _6154 = ~ _5322;
    assign _6153 = _2075[7:7];
    assign _6155 = _6153 & _6154;
    assign _6159 = _6155 & _6158;
    assign _6166 = _6159 & _6165;
    assign _6168 = _6166 ? _4333 : g_len_cap;
    assign _6169 = _2067 ? _6168 : g_len_cap;
    assign _6170 = _2045 ? _6169 : g_len_cap;
    assign _6171 = _4490 ? g_len_cap : _6170;
    assign _6172 = _2031 ? _6171 : g_len_cap;
    assign _6174 = g_len_cap ? _1493 : _6172;
    assign _6176 = _4442 ? _1493 : _6174;
    assign _200 = _6176;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_len_cap <= _1493;
        else
            g_len_cap <= _200;
    end
    assign _6179 = g_len_cap ? _6178 : g_len_known;
    assign _6181 = _4442 ? _1493 : _6179;
    assign _201 = _6181;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_len_known <= _1493;
        else
            g_len_known <= _201;
    end
    assign _2065 = g_len_known ? _2064 : _2059;
    assign _7589 = g_cnt_0 + _7946;
    assign _7590 = _2067 ? _7589 : _7587;
    assign _7591 = _2045 ? _7590 : _7587;
    assign _7564 = _4490 ? _7563 : _4481;
    assign _5999 = _5991[7:7];
    assign _5998 = _5991[6:6];
    assign _5997 = _5991[5:5];
    assign _5996 = _5991[4:4];
    assign _5995 = _5991[3:3];
    assign _5994 = _5991[2:2];
    assign _5993 = _5991[1:1];
    assign _5989 = _5981[7:7];
    assign _5988 = _5981[6:6];
    assign _5987 = _5981[5:5];
    assign _5986 = _5981[4:4];
    assign _5985 = _5981[3:3];
    assign _5984 = _5981[2:2];
    assign _5983 = _5981[1:1];
    assign _6185 = _2693 ? _2974 : _6184;
    assign _202 = _6185;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6184 <= _1725;
        else
            _6184 <= _202;
    end
    assign _203 = _6184;
    assign _5976 = ~ _1838;
    assign _5977 = _2096 & _5976;
    assign _5978 = _5977 ? _203 : _5109;
    assign _204 = _2688;
    assign _4325 = ~ _204;
    assign _7303 = _306 + _5441;
    assign _7301 = _306 - _5441;
    assign _7304 = _4914 ? _7303 : _7301;
    assign _4125 = _306 == _3420;
    assign _4913 = ~ _4125;
    assign _4910 = ~ _4123;
    assign _6191 = _6188 ? _4333 : _1493;
    assign _205 = _6191;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4564 <= _1493;
        else
            _4564 <= _205;
    end
    assign _4911 = _4564 & _4910;
    assign _4120 = _2469 & _2214;
    assign _4121 = ~ _4120;
    assign _2506 = ~ g_rx_push_0;
    assign _2500 = g_bitpos + _3224;
    assign _2495 = ~ _2417;
    assign g_tx_bit = _2485 & _2493;
    assign _2496 = g_tx_bit & _2495;
    assign _2497 = _2496 & g_data_left;
    assign _2498 = _2453 | _2497;
    assign _2501 = _2498 ? _2500 : g_bitpos;
    assign _2503 = _2501 == _1501;
    assign _2504 = ~ _2503;
    assign _2465 = _2464 & _2214;
    assign _2505 = _2465 & _2504;
    assign _2507 = _2505 & _2506;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2510 <= _1493;
        else
            _2510 <= _2507;
    end
    assign _2458 = g_bitpos == _3260;
    assign _2445 = g_cnt[5:0];
    assign _2450 = _2445 < _2449;
    assign _2451 = ~ _2450;
    assign _2441 = g_cnt[15:6];
    assign _2443 = _2441 == _1505;
    assign _2444 = ~ _2443;
    assign _2452 = _2444 | _2451;
    assign _7286 = ~ _2216;
    assign _7287 = _2214 & _7286;
    assign _7288 = _7287 | _2471;
    assign _7291 = _7288 ? _1716 : _1717;
    assign _7279 = ~ _2493;
    assign _7280 = _2485 & _7279;
    assign _7281 = _961 | _7280;
    assign _7282 = _7281 | _7271;
    assign _7284 = _7282 ? _1717 : _7278;
    assign _7265 = g_run + _3224;
    assign _7262 = g_run + _3224;
    assign _7258 = vdd == g_last;
    assign _7256 = g_run == _1501;
    assign _7257 = ~ _7256;
    assign _7259 = _7257 & _7258;
    assign _7263 = _7259 ? _7262 : _3224;
    assign _7254 = _2408 == _1717;
    assign _7266 = _7254 ? _7265 : _7263;
    assign _7267 = _7266 == _2415;
    assign _7248 = g_run + _3224;
    assign _7244 = gnd == g_last;
    assign _7242 = g_run == _1501;
    assign _7243 = ~ _7242;
    assign _7245 = _7243 & _7244;
    assign _7249 = _7245 ? _7248 : _3224;
    assign _7240 = _2408 == _1717;
    assign _7251 = _7240 ? _1501 : _7249;
    assign _7252 = _7251 == _2415;
    assign _7268 = _4424 ? _7267 : _7252;
    assign _7269 = _2411 & _7268;
    assign _7270 = ~ _7269;
    assign _7236 = g_left == _5441;
    assign _7234 = g_left == _2921;
    assign _7237 = _5557 ? _7236 : _7234;
    assign _7229 = g_cnt + _7946;
    assign _7230 = _7229 == _2438;
    assign _7227 = g_cnt == _2438;
    assign _7231 = _2440 ? _7230 : _7227;
    assign _7225 = ~ _4433;
    assign _7226 = _2404 & _7225;
    assign _7232 = _7226 & _7231;
    assign _7238 = _7232 & _7237;
    assign _7271 = _7238 & _7270;
    assign _7273 = _7271 ? _3425 : _7224;
    assign _7275 = _4433 ? _3400 : _7273;
    assign _7221 = _2493 ? _7219 : _3425;
    assign _7215 = _2241 & _2239;
    assign _7217 = _7215 ? _1717 : g_mode;
    assign _7219 = _2473 ? _1717 : _7217;
    assign _7222 = _2485 ? _7221 : _7219;
    assign _6223 = _2493 ? _6222 : _6194;
    assign _6224 = _2485 ? _6223 : _6194;
    assign _206 = _6224;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6194 <= _1493;
        else
            _6194 <= _206;
    end
    assign _6236 = ~ _6222;
    assign _6234 = ~ f_lane0_out;
    assign _6235 = _6222 ? f_lane0_out : _6234;
    always @* begin
        case (_2242)
        0:
            _6237 = _6222;
        1:
            _6237 = _6235;
        2:
            _6237 = _6236;
        default:
            _6237 = _6222;
        endcase
    end
    assign _6238 = _2493 ? _6237 : _4333;
    assign _6239 = _2485 ? _6238 : f_lane0_out;
    assign _6231 = ~ _2484;
    assign _6228 = _2242 == _1717;
    assign _6225 = ~ _2214;
    assign _6226 = _2210 & _6225;
    assign _6229 = _6226 & _6228;
    assign _6230 = _6229 & _2403;
    assign _6232 = _6230 & _6231;
    assign _6240 = _6232 ? _6194 : _6239;
    assign _6242 = _4399 ? _4333 : _6240;
    assign _6244 = _2464 ? _4333 : _6242;
    assign _6246 = _4385 ? _4333 : _6244;
    assign _6248 = _4130 ? _4333 : _6246;
    assign _207 = _6248;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _207;
    end
    assign _4397 = _2232 == f_lane0_out;
    assign _4398 = ~ _4397;
    assign _2379 = _2373 == _1619;
    assign _2376 = _2294 == _2373;
    assign _2367 = _2258[15:2];
    assign _2368 = { _3400,
                     _2367 };
    assign _2364 = _2258[15:1];
    assign _2365 = { _1493,
                     _2364 };
    assign _2369 = _2365 + _2368;
    assign _2361 = _2258[15:1];
    assign _2362 = { _1493,
                     _2361 };
    assign _2359 = _2214 & _2244;
    assign _2370 = _2359 ? _2369 : _2362;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2373 <= _1619;
        else
            _2373 <= _2370;
    end
    assign _2374 = g_ph == _2373;
    assign _2358 = ~ _2357;
    assign _2375 = _2358 & _2374;
    assign _2350 = ~ g_hoff;
    assign _2327 = _2324[17:0];
    assign _2321 = _2261 + _2263;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2324 <= _1950;
        else
            _2324 <= _2321;
    end
    assign _2325 = _2324[18:18];
    assign _2326 = ~ _2325;
    assign _2328 = { _2326,
                     _2327 };
    assign _2319 = _2311[17:0];
    assign _2317 = _2311[18:18];
    assign _2318 = ~ _2317;
    assign _2320 = { _2318,
                     _2319 };
    assign _2329 = _2320 < _2328;
    assign _2314 = _2311[17:0];
    assign _2309 = ~ _2289;
    assign _2308 = ~ _2307;
    assign _2310 = _2308 & _2309;
    assign _2304 = { gnd,
                     g_ph };
    assign _2297 = g_ph == _1619;
    assign _2298 = { _2297,
                     _2297 };
    assign _2299 = { _2298,
                     _2298 };
    assign _2300 = { _2299,
                     _2299 };
    assign _2301 = { _2300,
                     _2300 };
    assign _2302 = { _2301,
                     _2297 };
    assign _2295 = { gnd,
                     _2294 };
    assign _2303 = _2295 | _2302;
    assign _2288 = ~ _2287;
    assign _7163 = ~ g_hoff;
    assign _7160 = _2241 & _2239;
    assign _7161 = _7160 & _2244;
    assign _7162 = _7161 ? _2287 : g_hoff;
    assign _2353 = _2337 < g_ph;
    assign _2354 = ~ _2353;
    assign _2294 = g_ph - _7946;
    assign _7146 = g_ph + _7946;
    assign _7147 = _2357 ? _7146 : g_ph;
    assign _7148 = _2351 ? _2294 : _7147;
    assign _7150 = _2247 ? _1619 : _7148;
    assign _7152 = _7150 + _7946;
    assign _6295 = _6291 == _1574;
    assign _6287 = { gnd,
                     _2258 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6290 <= _1574;
        else
            _6290 <= _6287;
    end
    assign _6281 = { gnd,
                     _2258 };
    assign _6283 = _6281 - _6062;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6286 <= _1574;
        else
            _6286 <= _6283;
    end
    assign _6259 = _342[0:0];
    assign _6260 = ~ _6259;
    assign _6255 = _1773[4:0];
    assign _6257 = _6255 == _3016;
    assign _6252 = _1773[5:5];
    assign _6254 = _6252 == _1493;
    assign _6258 = _6254 & _6257;
    assign _6261 = _6258 & _6260;
    assign _6262 = _6261 ? _1703 : _6251;
    assign _6263 = _4600 ? _6262 : _6251;
    assign _208 = _6263;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6251 <= _1725;
        else
            _6251 <= _208;
    end
    assign _6299 = { gnd,
                     _6251 };
    assign _6301 = _6300[7:0];
    assign _6302 = _6297 ? _6301 : _6272;
    assign _6303 = _6269 ? _6302 : _6272;
    assign _6305 = _4385 ? _1725 : _6303;
    assign _209 = _6305;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6272 <= _1725;
        else
            _6272 <= _209;
    end
    assign _6298 = { gnd,
                     _6272 };
    assign _6300 = _6298 + _6299;
    assign _6306 = _6300[8:8];
    assign _6307 = _6297 ? _6306 : g_extra_0;
    assign _6308 = _6269 ? _6307 : g_extra_0;
    assign _6310 = _4385 ? _1493 : _6308;
    assign _210 = _6310;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_extra_0 <= _1493;
        else
            g_extra_0 <= _210;
    end
    assign _6291 = g_extra_0 ? _6290 : _6286;
    assign _6277 = { gnd,
                     g_ph };
    assign _6292 = _6277 == _6291;
    assign _6275 = ~ _2357;
    assign _6274 = ~ _2351;
    assign _6276 = _6274 & _6275;
    assign _6293 = _6276 & _6292;
    assign _6296 = _2247 ? _6295 : _6293;
    assign _6273 = ~ _2216;
    assign _6297 = _6273 & _6296;
    assign _7154 = _6297 ? _1619 : _7152;
    assign _6268 = ~ _2216;
    assign _7143 = ~ _2548;
    assign _7136 = _2667 ? _4333 : _2662;
    assign _4339 = ~ _4315;
    assign _4309 = g_bitpos == _1501;
    assign _2415 = _2407[4:2];
    assign _7113 = g_run + _3224;
    assign _7114 = _4424 ? _7113 : _1501;
    assign _7109 = g_run + _3224;
    assign _7105 = _4424 == g_last;
    assign _7103 = g_run == _1501;
    assign _7104 = ~ _7103;
    assign _7106 = _7104 & _7105;
    assign _7110 = _7106 ? _7109 : _3224;
    assign _7101 = _2408 == _1717;
    assign _7115 = _7101 ? _7114 : _7110;
    assign _7116 = _4433 ? _7099 : _7115;
    assign _7095 = g_run + _3224;
    assign _7096 = _6222 ? _7095 : _1501;
    assign _7091 = g_run + _3224;
    assign _7087 = _6222 == g_last;
    assign _7085 = g_run == _1501;
    assign _7086 = ~ _7085;
    assign _7088 = _7086 & _7087;
    assign _7092 = _7088 ? _7091 : _3224;
    assign _7083 = _2408 == _1717;
    assign _7097 = _7083 ? _7096 : _7092;
    assign _6330 = _6329 ? _6327 : g_lim_0;
    assign _6331 = g_len_cap_0 ? _6330 : g_lim_0;
    assign _211 = _6331;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_lim_0 <= _1725;
        else
            g_lim_0 <= _211;
    end
    assign _2437 = { _1725,
                     g_lim_0 };
    assign _6339 = _342[0:0];
    assign _6340 = ~ _6339;
    assign _6335 = _1773[4:0];
    assign _6337 = _6335 == _3124;
    assign _6332 = _1773[5:5];
    assign _6334 = _6332 == _1493;
    assign _6338 = _6334 & _6337;
    assign _6341 = _6338 & _6340;
    assign _6342 = _6341 ? _1703 : _2431;
    assign _6343 = _4600 ? _6342 : _2431;
    assign _212 = _6343;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2431 <= _1725;
        else
            _2431 <= _212;
    end
    assign _6351 = _342[0:0];
    assign _6352 = ~ _6351;
    assign _6347 = _1773[4:0];
    assign _6349 = _6347 == _3130;
    assign _6344 = _1773[5:5];
    assign _6346 = _6344 == _1493;
    assign _6350 = _6346 & _6349;
    assign _6353 = _6350 & _6352;
    assign _6354 = _6353 ? _1703 : _2428;
    assign _6355 = _4600 ? _6354 : _2428;
    assign _213 = _6355;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2428 <= _1725;
        else
            _2428 <= _213;
    end
    assign _2432 = { _2428,
                     _2431 };
    assign _5473 = g_sr_0[14:0];
    assign _5474 = { _5473,
                     _4424 };
    assign _6356 = _2418 ? _5474 : g_sr_0;
    assign _6357 = _4433 ? g_sr_0 : _6356;
    assign _6358 = _2404 ? _6357 : g_sr_0;
    assign _6360 = _4385 ? _1619 : _6358;
    assign _214 = _6360;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_sr_0 <= _1619;
        else
            g_sr_0 <= _214;
    end
    assign _6322 = g_sr_0[3:0];
    assign _6368 = _342[0:0];
    assign _6369 = ~ _6368;
    assign _6364 = _1773[4:0];
    assign _6366 = _6364 == _3142;
    assign _6361 = _1773[5:5];
    assign _6363 = _6361 == _1493;
    assign _6367 = _6363 & _6366;
    assign _6370 = _6367 & _6369;
    assign _6371 = _6370 ? _1703 : _6320;
    assign _6372 = _4600 ? _6371 : _6320;
    assign _215 = _6372;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6320 <= _1725;
        else
            _6320 <= _215;
    end
    assign _6321 = _6320[3:0];
    assign _6323 = _6321 < _6322;
    assign _6324 = _6323 ? _6321 : _6322;
    assign _6326 = { _1493,
                     _6324,
                     _1501 };
    assign _2449 = _2448[5:0];
    assign _6316 = { _3400,
                     _2449 };
    assign _6327 = _6316 + _6326;
    assign _6328 = { _1725,
                     _6327 };
    assign _6329 = _6328 < _2432;
    assign _6398 = _6329 ? _4333 : g_len_known_0;
    assign _6380 = g_cnt[5:0];
    assign _6385 = _6380 == _6384;
    assign _6376 = g_cnt[15:6];
    assign _6378 = _6376 == _1505;
    assign _6374 = ~ _5468;
    assign _6373 = _2448[7:7];
    assign _6375 = _6373 & _6374;
    assign _6379 = _6375 & _6378;
    assign _6386 = _6379 & _6385;
    assign _6388 = _6386 ? _4333 : g_len_cap_0;
    assign _6389 = _2440 ? _6388 : g_len_cap_0;
    assign _6390 = _2418 ? _6389 : g_len_cap_0;
    assign _6391 = _4433 ? g_len_cap_0 : _6390;
    assign _6392 = _2404 ? _6391 : g_len_cap_0;
    assign _6394 = g_len_cap_0 ? _1493 : _6392;
    assign _6396 = _4385 ? _1493 : _6394;
    assign _216 = _6396;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_len_cap_0 <= _1493;
        else
            g_len_cap_0 <= _216;
    end
    assign _6399 = g_len_cap_0 ? _6398 : g_len_known_0;
    assign _6401 = _4385 ? _1493 : _6399;
    assign _217 = _6401;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_len_known_0 <= _1493;
        else
            g_len_known_0 <= _217;
    end
    assign _2438 = g_len_known_0 ? _2437 : _2432;
    assign _7075 = g_cnt + _7946;
    assign _7076 = _2440 ? _7075 : _7073;
    assign _7077 = _2418 ? _7076 : _7073;
    assign _7050 = _4433 ? _7049 : _4424;
    assign _6219 = _6211[7:7];
    assign _6218 = _6211[6:6];
    assign _6217 = _6211[5:5];
    assign _6216 = _6211[4:4];
    assign _6215 = _6211[3:3];
    assign _6214 = _6211[2:2];
    assign _6213 = _6211[1:1];
    assign _6209 = _6201[7:7];
    assign _6208 = _6201[6:6];
    assign _6207 = _6201[5:5];
    assign _6206 = _6201[4:4];
    assign _6205 = _6201[3:3];
    assign _6204 = _6201[2:2];
    assign _6203 = _6201[1:1];
    assign _2973 = _369[127:120];
    assign _2972 = _369[119:112];
    assign _2971 = _369[111:104];
    assign _2970 = _369[103:96];
    assign _2969 = _369[95:88];
    assign _2968 = _369[87:80];
    assign _2967 = _369[79:72];
    assign _2966 = _369[71:64];
    assign _2965 = _369[63:56];
    assign _2964 = _369[55:48];
    assign _2963 = _369[47:40];
    assign _2962 = _369[39:32];
    assign _2961 = _369[31:24];
    assign _2960 = _369[23:16];
    assign _2959 = _369[15:8];
    assign _2958 = _369[7:0];
    always @* begin
        case (_2169)
        0:
            _2563 = f_pkt_wa0;
        1:
            _2563 = f_pkt_wa1;
        2:
            _2563 = _2562;
        default:
            _2563 = _2562;
        endcase
    end
    assign _2741 = f_pkt_addr0[11:0];
    assign _6402 = f_pkt_addr0[11:0];
    assign _6403 = f_pkt_acc0 ? _6402 : f_pkt_wa0;
    assign _218 = _6403;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wa0 <= _1732;
        else
            f_pkt_wa0 <= _218;
    end
    assign _2742 = f_pkt_tx_req0 ? _2741 : f_pkt_wa0;
    assign _2738 = f_pkt_addr1[11:0];
    assign _6404 = f_pkt_addr1[11:0];
    assign _6405 = f_pkt_acc1 ? _6404 : f_pkt_wa1;
    assign _219 = _6405;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wa1 <= _1732;
        else
            f_pkt_wa1 <= _219;
    end
    assign _2739 = f_pkt_tx_req1 ? _2738 : f_pkt_wa1;
    assign _1824 = ~ f_sweeping;
    assign _6430 = 12'b000000000001;
    assign _6431 = _6415 + _6430;
    assign _6432 = _6429 ? _6431 : _6420;
    assign _6433 = _4508 ? _6432 : _6420;
    assign _6419 = _6417 + _6430;
    assign _6420 = _6412 ? _6419 : _6415;
    assign _6434 = _4503 ? _6433 : _6420;
    assign _220 = _6434;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6415 <= _1732;
        else
            _6415 <= _220;
    end
    assign _6438 = _6429 ? _6415 : _6437;
    assign _6439 = _4508 ? _6438 : _6437;
    assign _6416 = _1773[11:8];
    assign _6417 = { _6416,
                     _1703 };
    assign _6435 = _1773[11:0];
    assign _6436 = _1798 ? _6435 : _1811;
    assign _6437 = _6412 ? _6417 : _6436;
    assign _6440 = _4503 ? _6439 : _6437;
    assign _221 = _6440;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1811 <= _1732;
        else
            _1811 <= _221;
    end
    assign _1812 = { gnd,
                     _1811 };
    assign _1818 = _1812 < _1817;
    assign _1819 = _1808 & _1818;
    assign _6444 = ~ _6443;
    assign _6445 = f_pkt_gh & _6444;
    assign _222 = _6445;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2951 <= _1493;
        else
            _2951 <= _222;
    end
    assign _6459 = _2169 == _1717;
    assign _6460 = f_rmw_go & _6459;
    assign _6451 = _6429 ? _1493 : _6449;
    assign _6452 = _4508 ? _6451 : _6449;
    assign _6447 = _1798 ? _4333 : _1808;
    assign _6449 = _6412 ? _1493 : _6447;
    assign _6453 = _4503 ? _6452 : _6449;
    assign _223 = _6453;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1808 <= _1493;
        else
            _1808 <= _223;
    end
    assign _6454 = _1825 ? _1808 : _6443;
    assign _224 = _6454;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6443 <= _1493;
        else
            _6443 <= _224;
    end
    assign _6456 = ~ _6443;
    assign _2705 = f_pkt_tx_req1 | _2698;
    assign _2706 = ~ _2705;
    assign _2702 = f_pkt_tx_req0 | _2672;
    assign _2703 = ~ _2702;
    assign _2704 = _2651 & _2703;
    assign _2707 = _2704 & _2706;
    assign f_pkt_gh = _2707 & _2710;
    assign _6457 = f_pkt_gh & _6456;
    assign _6461 = _6457 | _6460;
    assign _6463 = _6461 ? _1493 : _2710;
    assign _6465 = _1825 ? _4333 : _6463;
    assign _6467 = f_spec_we ? _1493 : _6465;
    assign _225 = _6467;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2710 <= _1493;
        else
            _2710 <= _225;
    end
    assign _6468 = _2710 | _2951;
    assign _226 = _6468;
    assign _1820 = _226 | _1819;
    assign _1821 = _1805 & _1820;
    assign _1822 = ~ _1821;
    assign _6472 = _1679 ? _1493 : _6470;
    assign _6473 = _4508 ? _6472 : _6470;
    assign _6470 = _6412 ? _4333 : _6427;
    assign _6474 = _4503 ? _6473 : _6470;
    assign _227 = _6474;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6427 <= _1493;
        else
            _6427 <= _227;
    end
    assign _6428 = ~ _6427;
    assign _6423 = _1687 == _3260;
    assign _6421 = _1679 & _1684;
    assign _6424 = _6421 & _6423;
    assign _6429 = _6424 & _6428;
    assign _6481 = _6429 ? _4333 : _6479;
    assign _6482 = _4508 ? _6481 : _6479;
    assign _1797 = _1687 == _3260;
    assign _1798 = _1686 & _1797;
    assign _6477 = _1798 ? _4333 : _1493;
    assign _6411 = _1687 == _3260;
    assign _6407 = _1677 == _1717;
    assign _6408 = _1674 & _6407;
    assign _6409 = _6408 & _1684;
    assign _6412 = _6409 & _6411;
    assign _6479 = _6412 ? _4333 : _6477;
    assign _6483 = _4503 ? _6482 : _6479;
    assign _228 = _6483;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1805 <= _1493;
        else
            _1805 <= _228;
    end
    assign _1823 = _1805 & _1822;
    assign _1825 = _1823 & _1824;
    assign _6484 = _1825 ? _1811 : _2562;
    assign _229 = _6484;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2562 <= _1732;
        else
            _2562 <= _229;
    end
    assign _2697 = _2096 & _1838;
    assign _2698 = _2697 & f_pkt_wv1;
    assign _2198 = f_pkt_addr1 < _1817;
    assign _2199 = ~ _2198;
    assign _2193 = { gnd,
                     _2177 };
    assign _6492 = _342[1:1];
    assign _6493 = ~ _6492;
    assign _6488 = _1773[4:0];
    assign _6490 = _6488 == _3148;
    assign _6485 = _1773[5:5];
    assign _6487 = _6485 == _4333;
    assign _6491 = _6487 & _6490;
    assign _6494 = _6491 & _6493;
    assign _6495 = _6494 ? _1703 : _2190;
    assign _6496 = _4600 ? _6495 : _2190;
    assign _230 = _6496;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2190 <= _1725;
        else
            _2190 <= _230;
    end
    assign _6504 = _342[1:1];
    assign _6505 = ~ _6504;
    assign _6500 = _1773[4:0];
    assign _6502 = _6500 == _3154;
    assign _6497 = _1773[5:5];
    assign _6499 = _6497 == _4333;
    assign _6503 = _6499 & _6502;
    assign _6506 = _6503 & _6505;
    assign _6507 = _6506 ? _1703 : _2186;
    assign _6508 = _4600 ? _6507 : _2186;
    assign _231 = _6508;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2186 <= _1725;
        else
            _2186 <= _231;
    end
    assign _2187 = _2186[3:0];
    assign _2191 = { _2187,
                     _2190 };
    assign _2192 = { gnd,
                     _2191 };
    assign f_pkt_addr1 = _2192 + _2193;
    assign _2195 = f_pkt_addr1[12:12];
    assign _2196 = ~ _2195;
    assign _6516 = _342[1:1];
    assign _6517 = ~ _6516;
    assign _6512 = _1773[4:0];
    assign _6514 = _6512 == _3160;
    assign _6509 = _1773[5:5];
    assign _6511 = _6509 == _4333;
    assign _6515 = _6511 & _6514;
    assign _6518 = _6515 & _6517;
    assign _6519 = _6518 ? _1703 : _2181;
    assign _6520 = _4600 ? _6519 : _2181;
    assign _232 = _6520;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2181 <= _1725;
        else
            _2181 <= _232;
    end
    assign _2178 = _2095[3:0];
    assign _2182 = { _2178,
                     _2181 };
    assign _6534 = _2177 + _6430;
    assign _6531 = _2177 + _6430;
    assign _6529 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6532 = _6529 ? _6531 : _2177;
    assign _2171 = _2169 == _1716;
    assign f_pkt_wr1 = f_rmw_go & _2171;
    assign _6522 = f_pkt_wr1 ? _1493 : f_pkt_wv1;
    assign _6524 = f_pkt_acc1 ? _4333 : _6522;
    assign _6526 = f_spec_we ? _1493 : _6524;
    assign _233 = _6526;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wv1 <= _1493;
        else
            f_pkt_wv1 <= _233;
    end
    assign _2144 = ~ f_pkt_wv1;
    assign _2173 = _2144 | f_pkt_wr1;
    assign _2139 = _2096 & _1838;
    assign f_pkt_push1 = _2138 & _2139;
    assign _2174 = f_pkt_push1 & _2173;
    assign f_pkt_acc1 = _2174 & _2200;
    assign _6535 = f_pkt_acc1 ? _6534 : _6532;
    assign _6537 = _6528 ? _1732 : _6535;
    assign _234 = _6537;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2177 <= _1732;
        else
            _2177 <= _234;
    end
    assign _2183 = _2177 < _2182;
    assign _2197 = _2183 & _2196;
    assign _2200 = _2197 & _2199;
    assign _6544 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6546 = _6528 ? _1493 : _6544;
    assign _6548 = _6543 ? _1493 : _6546;
    assign _235 = _6548;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2693 <= _1493;
        else
            _2693 <= _235;
    end
    assign _2694 = ~ _2693;
    assign _2689 = ~ _2688;
    assign _6550 = _6528 ? _4333 : _2682;
    assign _6552 = _6543 ? _1493 : _6550;
    assign _236 = _6552;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2682 <= _1493;
        else
            _2682 <= _236;
    end
    assign _2678 = ~ _1838;
    assign _2679 = _2096 & _2678;
    assign _2683 = _2679 & _2682;
    assign _2685 = _2683 & _2684;
    assign _2690 = _2685 & _2689;
    assign _2695 = _2690 & _2694;
    assign f_pkt_tx_req1 = _2695 & _2200;
    assign _2699 = f_pkt_tx_req1 | _2698;
    assign _6604 = f_pkt_wr0 ? _1493 : f_pkt_wv0;
    assign _2546 = f_pkt_addr0 < _1817;
    assign _2547 = ~ _2546;
    assign _2541 = { gnd,
                     _2525 };
    assign _6560 = _342[0:0];
    assign _6561 = ~ _6560;
    assign _6556 = _1773[4:0];
    assign _6558 = _6556 == _3148;
    assign _6553 = _1773[5:5];
    assign _6555 = _6553 == _1493;
    assign _6559 = _6555 & _6558;
    assign _6562 = _6559 & _6561;
    assign _6563 = _6562 ? _1703 : _2538;
    assign _6564 = _4600 ? _6563 : _2538;
    assign _237 = _6564;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2538 <= _1725;
        else
            _2538 <= _237;
    end
    assign _6572 = _342[0:0];
    assign _6573 = ~ _6572;
    assign _6568 = _1773[4:0];
    assign _6570 = _6568 == _3154;
    assign _6565 = _1773[5:5];
    assign _6567 = _6565 == _1493;
    assign _6571 = _6567 & _6570;
    assign _6574 = _6571 & _6573;
    assign _6575 = _6574 ? _1703 : _2534;
    assign _6576 = _4600 ? _6575 : _2534;
    assign _238 = _6576;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2534 <= _1725;
        else
            _2534 <= _238;
    end
    assign _2535 = _2534[3:0];
    assign _2539 = { _2535,
                     _2538 };
    assign _2540 = { gnd,
                     _2539 };
    assign f_pkt_addr0 = _2540 + _2541;
    assign _2543 = f_pkt_addr0[12:12];
    assign _2544 = ~ _2543;
    assign _6584 = _342[0:0];
    assign _6585 = ~ _6584;
    assign _6580 = _1773[4:0];
    assign _6582 = _6580 == _3160;
    assign _6577 = _1773[5:5];
    assign _6579 = _6577 == _1493;
    assign _6583 = _6579 & _6582;
    assign _6586 = _6583 & _6585;
    assign _6587 = _6586 ? _1703 : _2529;
    assign _6588 = _4600 ? _6587 : _2529;
    assign _239 = _6588;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2529 <= _1725;
        else
            _2529 <= _239;
    end
    assign _2526 = _2468[3:0];
    assign _2530 = { _2526,
                     _2529 };
    assign _6594 = _2525 + _6430;
    assign _6591 = _2525 + _6430;
    assign _6589 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6592 = _6589 ? _6591 : _2525;
    assign _6595 = f_pkt_acc0 ? _6594 : _6592;
    assign _6597 = _5967 ? _1732 : _6595;
    assign _240 = _6597;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2525 <= _1732;
        else
            _2525 <= _240;
    end
    assign _2531 = _2525 < _2530;
    assign _2545 = _2531 & _2544;
    assign _2548 = _2545 & _2547;
    assign _6600 = f_pkt_g1 ? _1716 : _1717;
    assign _6602 = f_pkt_g0 ? _3400 : _6600;
    assign _241 = _6602;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2169 <= _3400;
        else
            _2169 <= _241;
    end
    assign _2519 = _2169 == _3400;
    assign f_pkt_wr0 = f_rmw_go & _2519;
    assign _2517 = ~ f_pkt_wv0;
    assign _2521 = _2517 | f_pkt_wr0;
    assign _2512 = _2469 & _2214;
    assign f_pkt_push0 = _2511 & _2512;
    assign _2522 = f_pkt_push0 & _2521;
    assign f_pkt_acc0 = _2522 & _2548;
    assign _6606 = f_pkt_acc0 ? _4333 : _6604;
    assign _6608 = f_spec_we ? _1493 : _6606;
    assign _242 = _6608;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pkt_wv0 <= _1493;
        else
            f_pkt_wv0 <= _242;
    end
    assign _2671 = _2469 & _2214;
    assign _2672 = _2671 & f_pkt_wv0;
    assign _2675 = f_pkt_tx_req0 | _2672;
    assign _2676 = ~ _2675;
    assign _2677 = _2651 & _2676;
    assign f_pkt_g1 = _2677 & _2699;
    assign _2740 = f_pkt_g1 ? _2739 : _2562;
    assign _2743 = f_pkt_g0 ? _2742 : _2740;
    assign _2165 = ~ _2164;
    assign f_rmw_go = _2147 & _2165;
    assign _2744 = f_rmw_go ? _2563 : _2743;
    assign _6609 = _2744[3:0];
    assign _243 = _6609;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2957 <= _2641;
        else
            _2957 <= _243;
    end
    always @* begin
        case (_2957)
        0:
            _2974 = _2958;
        1:
            _2974 = _2959;
        2:
            _2974 = _2960;
        3:
            _2974 = _2961;
        4:
            _2974 = _2962;
        5:
            _2974 = _2963;
        6:
            _2974 = _2964;
        7:
            _2974 = _2965;
        8:
            _2974 = _2966;
        9:
            _2974 = _2967;
        10:
            _2974 = _2968;
        11:
            _2974 = _2969;
        12:
            _2974 = _2970;
        13:
            _2974 = _2971;
        14:
            _2974 = _2972;
        default:
            _2974 = _2973;
        endcase
    end
    assign _6610 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6612 = _5967 ? _1493 : _6610;
    assign _6614 = _5965 ? _1493 : _6612;
    assign _244 = _6614;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2667 <= _1493;
        else
            _2667 <= _244;
    end
    assign _6618 = _2667 ? _2974 : _6617;
    assign _245 = _6618;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6617 <= _1725;
        else
            _6617 <= _245;
    end
    assign _246 = _6617;
    assign _5105 = _4917 == _3190;
    assign _5106 = _4914 & _5105;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5107 <= _577;
        else
            if (_5106)
                _5107 <= _4907;
    end
    assign _5099 = _4917 == _3184;
    assign _5100 = _4914 & _5099;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5101 <= _577;
        else
            if (_5100)
                _5101 <= _4907;
    end
    assign _5093 = _4917 == _3178;
    assign _5094 = _4914 & _5093;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5095 <= _577;
        else
            if (_5094)
                _5095 <= _4907;
    end
    assign _5087 = _4917 == _3172;
    assign _5088 = _4914 & _5087;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5089 <= _577;
        else
            if (_5088)
                _5089 <= _4907;
    end
    assign _5081 = _4917 == _3166;
    assign _5082 = _4914 & _5081;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5083 <= _577;
        else
            if (_5082)
                _5083 <= _4907;
    end
    assign _5075 = _4917 == _3160;
    assign _5076 = _4914 & _5075;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5077 <= _577;
        else
            if (_5076)
                _5077 <= _4907;
    end
    assign _5069 = _4917 == _3154;
    assign _5070 = _4914 & _5069;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5071 <= _577;
        else
            if (_5070)
                _5071 <= _4907;
    end
    assign _5063 = _4917 == _3148;
    assign _5064 = _4914 & _5063;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5065 <= _577;
        else
            if (_5064)
                _5065 <= _4907;
    end
    assign _5057 = _4917 == _3142;
    assign _5058 = _4914 & _5057;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5059 <= _577;
        else
            if (_5058)
                _5059 <= _4907;
    end
    assign _5051 = _4917 == _3136;
    assign _5052 = _4914 & _5051;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5053 <= _577;
        else
            if (_5052)
                _5053 <= _4907;
    end
    assign _5045 = _4917 == _3130;
    assign _5046 = _4914 & _5045;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5047 <= _577;
        else
            if (_5046)
                _5047 <= _4907;
    end
    assign _5039 = _4917 == _3124;
    assign _5040 = _4914 & _5039;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5041 <= _577;
        else
            if (_5040)
                _5041 <= _4907;
    end
    assign _5033 = _4917 == _3118;
    assign _5034 = _4914 & _5033;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5035 <= _577;
        else
            if (_5034)
                _5035 <= _4907;
    end
    assign _5027 = _4917 == _3112;
    assign _5028 = _4914 & _5027;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5029 <= _577;
        else
            if (_5028)
                _5029 <= _4907;
    end
    assign _5021 = _4917 == _3106;
    assign _5022 = _4914 & _5021;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5023 <= _577;
        else
            if (_5022)
                _5023 <= _4907;
    end
    assign _5015 = _4917 == _3100;
    assign _5016 = _4914 & _5015;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5017 <= _577;
        else
            if (_5016)
                _5017 <= _4907;
    end
    assign _5009 = _4917 == _3094;
    assign _5010 = _4914 & _5009;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5011 <= _577;
        else
            if (_5010)
                _5011 <= _4907;
    end
    assign _5003 = _4917 == _3088;
    assign _5004 = _4914 & _5003;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5005 <= _577;
        else
            if (_5004)
                _5005 <= _4907;
    end
    assign _4997 = _4917 == _3082;
    assign _4998 = _4914 & _4997;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4999 <= _577;
        else
            if (_4998)
                _4999 <= _4907;
    end
    assign _4991 = _4917 == _3076;
    assign _4992 = _4914 & _4991;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4993 <= _577;
        else
            if (_4992)
                _4993 <= _4907;
    end
    assign _4985 = _4917 == _3070;
    assign _4986 = _4914 & _4985;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4987 <= _577;
        else
            if (_4986)
                _4987 <= _4907;
    end
    assign _4979 = _4917 == _3064;
    assign _4980 = _4914 & _4979;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4981 <= _577;
        else
            if (_4980)
                _4981 <= _4907;
    end
    assign _4973 = _4917 == _3058;
    assign _4974 = _4914 & _4973;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4975 <= _577;
        else
            if (_4974)
                _4975 <= _4907;
    end
    assign _4967 = _4917 == _3052;
    assign _4968 = _4914 & _4967;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4969 <= _577;
        else
            if (_4968)
                _4969 <= _4907;
    end
    assign _4961 = _4917 == _3046;
    assign _4962 = _4914 & _4961;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4963 <= _577;
        else
            if (_4962)
                _4963 <= _4907;
    end
    assign _4955 = _4917 == _3040;
    assign _4956 = _4914 & _4955;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4957 <= _577;
        else
            if (_4956)
                _4957 <= _4907;
    end
    assign _4949 = _4917 == _3034;
    assign _4950 = _4914 & _4949;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4951 <= _577;
        else
            if (_4950)
                _4951 <= _4907;
    end
    assign _4943 = _4917 == _3028;
    assign _4944 = _4914 & _4943;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4945 <= _577;
        else
            if (_4944)
                _4945 <= _4907;
    end
    assign _4937 = _4917 == _3022;
    assign _4938 = _4914 & _4937;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4939 <= _577;
        else
            if (_4938)
                _4939 <= _4907;
    end
    assign _4931 = _4917 == _3016;
    assign _4932 = _4914 & _4931;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4933 <= _577;
        else
            if (_4932)
                _4933 <= _4907;
    end
    assign _4925 = _4917 == _3010;
    assign _4926 = _4914 & _4925;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4927 <= _577;
        else
            if (_4926)
                _4927 <= _4907;
    end
    assign _6620 = _4917 + _3010;
    assign _6621 = _4914 ? _6620 : _4917;
    assign _247 = _6621;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4917 <= _3004;
        else
            _4917 <= _247;
    end
    assign _4919 = _4917 == _3004;
    assign _4920 = _4914 & _4919;
    assign _6629 = _6628 ? g_byte_0 : _6626;
    assign _6627 = _6623 ? g_byte_0 : _6626;
    assign _6630 = _4165 ? _6629 : _6627;
    assign _248 = _6630;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6626 <= _1725;
        else
            _6626 <= _248;
    end
    assign _6782 = _4158 ? _6626 : g_byte_0;
    assign _6638 = _6637 ? f_eng_d : _6635;
    assign _6636 = _6632 ? f_eng_d : _6635;
    assign _6639 = _4227 ? _6638 : _6636;
    assign _6640 = _263 ? _6635 : _6639;
    assign _249 = _6640;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6635 <= _1725;
        else
            _6635 <= _249;
    end
    assign _4887 = f_rx_sr[0:0];
    assign _4889 = { _4887,
                     _1712 };
    assign _4885 = f_rx_sr[7:7];
    assign _4886 = { _1712,
                     _4885 };
    assign _4890 = f_rx_msb ? _4889 : _4886;
    assign _4880 = f_rx_sr[1:0];
    assign _4882 = { _4880,
                     _2921 };
    assign _4878 = f_rx_sr[7:6];
    assign _4879 = { _2921,
                     _4878 };
    assign _4883 = f_rx_msb ? _4882 : _4879;
    assign _4873 = f_rx_sr[2:0];
    assign _4875 = { _4873,
                     _3004 };
    assign _4871 = f_rx_sr[7:5];
    assign _4872 = { _3004,
                     _4871 };
    assign _4876 = f_rx_msb ? _4875 : _4872;
    assign _4866 = f_rx_sr[3:0];
    assign _4868 = { _4866,
                     _2641 };
    assign _4864 = f_rx_sr[7:4];
    assign _4865 = { _2641,
                     _4864 };
    assign _4869 = f_rx_msb ? _4868 : _4865;
    assign _4859 = f_rx_sr[4:0];
    assign _4861 = { _4859,
                     _1501 };
    assign _4857 = f_rx_sr[7:3];
    assign _4858 = { _1501,
                     _4857 };
    assign _4862 = f_rx_msb ? _4861 : _4858;
    assign _4852 = f_rx_sr[5:0];
    assign _4854 = { _4852,
                     _3400 };
    assign _4850 = f_rx_sr[7:2];
    assign _4851 = { _3400,
                     _4850 };
    assign _4855 = f_rx_msb ? _4854 : _4851;
    assign _4845 = f_rx_sr[6:0];
    assign _4847 = { _4845,
                     _1493 };
    assign _4843 = f_rx_sr[7:1];
    assign _4844 = { _1493,
                     _4843 };
    assign _4848 = f_rx_msb ? _4847 : _4844;
    assign _6644 = f_a_rx_op == _1717;
    assign _6646 = _6644 ? _4333 : f_rx_msb;
    assign _6642 = f_a_rx_op == _1716;
    assign _6648 = _6642 ? _1493 : _6646;
    assign _6649 = f_act_en ? _6648 : f_rx_msb;
    assign _250 = _6649;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_rx_msb <= _1493;
        else
            f_rx_msb <= _250;
    end
    assign _4841 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4836 = f_rx_n[2:0];
    assign _4837 = _1501 - _4836;
    always @* begin
        case (_4837)
        0:
            _4891 = _4841;
        1:
            _4891 = _4848;
        2:
            _4891 = _4855;
        3:
            _4891 = _4862;
        4:
            _4891 = _4869;
        5:
            _4891 = _4876;
        6:
            _4891 = _4883;
        default:
            _4891 = _4890;
        endcase
    end
    assign _6667 = _5694[3:0];
    assign _6666 = f_rx_sr[3:0];
    assign _6668 = { _6666,
                     _6667 };
    assign _6664 = _5694[1:0];
    assign _6663 = f_rx_sr[5:0];
    assign _6665 = { _6663,
                     _6664 };
    assign _6661 = _5694[0:0];
    assign _6660 = f_rx_sr[6:0];
    assign _6662 = { _6660,
                     _6661 };
    always @* begin
        case (_5688)
        0:
            _6669 = _6662;
        1:
            _6669 = _6665;
        2:
            _6669 = _6668;
        default:
            _6669 = _5694;
        endcase
    end
    assign _6657 = f_rx_sr[7:4];
    assign _6656 = _5694[3:0];
    assign _6658 = { _6656,
                     _6657 };
    assign _6654 = f_rx_sr[7:2];
    assign _6653 = _5694[1:0];
    assign _6655 = { _6653,
                     _6654 };
    assign _6651 = f_rx_sr[7:1];
    always @* begin
        case (_5688)
        0:
            _5693 = _3353;
        1:
            _5693 = _3354;
        2:
            _5693 = _3355;
        default:
            _5693 = _1723;
        endcase
    end
    assign _5673 = _5671[7:4];
    assign _5674 = { _2641,
                     _5673 };
    assign _5669 = _5667[7:2];
    assign _5670 = { _3400,
                     _5669 };
    assign _5665 = _5663[7:1];
    assign _5666 = { _1493,
                     _5665 };
    assign _5659 = _507[2:2];
    assign _5660 = { _5659,
                     _5659 };
    assign _5661 = { _5660,
                     _5660 };
    assign _5662 = { _5661,
                     _5661 };
    assign _5663 = f_pins_s ^ _5662;
    assign _5658 = _5655[0:0];
    assign _5667 = _5658 ? _5666 : _5663;
    assign _5657 = _5655[1:1];
    assign _5671 = _5657 ? _5670 : _5667;
    assign _5656 = _5655[2:2];
    assign _5675 = _5656 ? _5674 : _5671;
    assign _5694 = _5675 & _5693;
    assign _6650 = _5694[0:0];
    assign _6652 = { _6650,
                     _6651 };
    always @* begin
        case (_5688)
        0:
            _6659 = _6652;
        1:
            _6659 = _6655;
        2:
            _6659 = _6658;
        default:
            _6659 = _5694;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6670 = f_rx_sr;
        1:
            _6670 = _6659;
        2:
            _6670 = _6669;
        default:
            _6670 = f_rx_sr;
        endcase
    end
    assign _6671 = f_act_en ? _6670 : f_rx_sr;
    assign _251 = _6671;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_rx_sr <= _1725;
        else
            f_rx_sr <= _251;
    end
    assign _4892 = f_partial ? _4891 : f_rx_sr;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_eng_d <= _1725;
        else
            f_eng_d <= _4892;
    end
    assign _6637 = f_eng_wait & f_eng_push;
    assign _6772 = _6637 ? f_eng_wait : _1493;
    assign _6631 = ~ f_eng_wait;
    assign _6632 = _6631 & f_eng_push;
    assign _6770 = _6632 ? _4333 : f_eng_wait;
    assign _6759 = _6757[3:0];
    assign _5686 = _5682[4:3];
    assign _6684 = _1703[4:0];
    assign _6680 = _1773[3:0];
    assign _6682 = _6680 == _2581;
    assign _6677 = _1773[4:4];
    assign _6678 = ~ _6677;
    assign _6675 = _1773[5:5];
    assign _6673 = _1687 == _1501;
    assign _6674 = _1686 & _6673;
    assign _6676 = _6674 & _6675;
    assign _6679 = _6676 & _6678;
    assign _6683 = _6679 & _6682;
    assign _6685 = _6683 ? _6684 : _5682;
    assign _252 = _6685;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5682 <= _3004;
        else
            _5682 <= _252;
    end
    assign _5683 = _5682[2:0];
    assign _5655 = _5654[2:0];
    assign _5684 = _5655 == _5683;
    assign _5687 = _5684 ? _5686 : _3400;
    assign _5653 = _5645[39:35];
    assign _5652 = _5645[34:30];
    assign _5651 = _5645[29:25];
    assign _5650 = _5645[24:20];
    assign _5649 = _5645[19:15];
    assign _5648 = _5645[14:10];
    assign _5647 = _5645[9:5];
    assign _6699 = _1703[4:0];
    assign _6696 = _1773[2:0];
    assign _6698 = _6696 == _1501;
    assign _6700 = _6698 ? _6699 : _5644;
    assign _6701 = _6695 ? _6700 : _5644;
    assign _253 = _6701;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5644 <= _3004;
        else
            _5644 <= _253;
    end
    assign _6705 = _1703[4:0];
    assign _6702 = _1773[2:0];
    assign _6704 = _6702 == _3224;
    assign _6706 = _6704 ? _6705 : _5641;
    assign _6707 = _6695 ? _6706 : _5641;
    assign _254 = _6707;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5641 <= _3010;
        else
            _5641 <= _254;
    end
    assign _6711 = _1703[4:0];
    assign _6708 = _1773[2:0];
    assign _6710 = _6708 == _3230;
    assign _6712 = _6710 ? _6711 : _5638;
    assign _6713 = _6695 ? _6712 : _5638;
    assign _255 = _6713;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5638 <= _3016;
        else
            _5638 <= _255;
    end
    assign _6717 = _1703[4:0];
    assign _6714 = _1773[2:0];
    assign _6716 = _6714 == _3236;
    assign _6718 = _6716 ? _6717 : _5635;
    assign _6719 = _6695 ? _6718 : _5635;
    assign _256 = _6719;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5635 <= _3022;
        else
            _5635 <= _256;
    end
    assign _6723 = _1703[4:0];
    assign _6720 = _1773[2:0];
    assign _6722 = _6720 == _3242;
    assign _6724 = _6722 ? _6723 : _5632;
    assign _6725 = _6695 ? _6724 : _5632;
    assign _257 = _6725;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5632 <= _3028;
        else
            _5632 <= _257;
    end
    assign _6729 = _1703[4:0];
    assign _6726 = _1773[2:0];
    assign _6728 = _6726 == _3248;
    assign _6730 = _6728 ? _6729 : _5629;
    assign _6731 = _6695 ? _6730 : _5629;
    assign _258 = _6731;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5629 <= _3034;
        else
            _5629 <= _258;
    end
    assign _6735 = _1703[4:0];
    assign _6732 = _1773[2:0];
    assign _6734 = _6732 == _3254;
    assign _6736 = _6734 ? _6735 : _5626;
    assign _6737 = _6695 ? _6736 : _5626;
    assign _259 = _6737;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5626 <= _3040;
        else
            _5626 <= _259;
    end
    assign _6741 = _1703[4:0];
    assign _6738 = _1773[2:0];
    assign _6740 = _6738 == _3260;
    assign _6742 = _6740 ? _6741 : _5623;
    assign _6693 = _1773[3:3];
    assign _6694 = ~ _6693;
    assign _6691 = _1773[4:4];
    assign _6689 = _1773[5:5];
    assign _6687 = _1687 == _1501;
    assign _6688 = _1686 & _6687;
    assign _6690 = _6688 & _6689;
    assign _6692 = _6690 & _6691;
    assign _6695 = _6692 & _6694;
    assign _6743 = _6695 ? _6742 : _5623;
    assign _260 = _6743;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _5623 <= _3046;
        else
            _5623 <= _260;
    end
    assign _5645 = { _5623,
                     _5626,
                     _5629,
                     _5632,
                     _5635,
                     _5638,
                     _5641,
                     _5644 };
    assign _5646 = _5645[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5654 = _5646;
        1:
            _5654 = _5647;
        2:
            _5654 = _5648;
        3:
            _5654 = _5649;
        4:
            _5654 = _5650;
        5:
            _5654 = _5651;
        6:
            _5654 = _5652;
        default:
            _5654 = _5653;
        endcase
    end
    assign _5676 = _5654[4:3];
    assign _5678 = _5676 == _3400;
    assign _5679 = ~ _5678;
    assign _5688 = _5679 ? _5676 : _5687;
    always @* begin
        case (_5688)
        0:
            _6756 = _3010;
        1:
            _6756 = _3016;
        2:
            _6756 = _3028;
        default:
            _6756 = _3052;
        endcase
    end
    assign _6751 = { gnd,
                     f_rx_n };
    assign _6757 = _6751 + _6756;
    assign _6758 = _3052 < _6757;
    assign _6761 = _6758 ? _2601 : _6759;
    assign _6747 = f_a_rx_op == _3425;
    assign _6749 = _6747 ? _2641 : f_rx_n;
    assign _6745 = f_a_rx_op == _1717;
    assign _6762 = _6745 ? _6761 : _6749;
    assign _6744 = f_a_rx_op == _1716;
    assign _6763 = _6744 ? _6761 : _6762;
    assign _6764 = f_act_en ? _6763 : f_rx_n;
    assign _261 = _6764;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_rx_n <= _2641;
        else
            f_rx_n <= _261;
    end
    assign _4214 = f_rx_n == _2641;
    assign _4215 = ~ _4214;
    assign _3349 = _1072[102:100];
    assign _3348 = _1066[102:100];
    assign _3347 = _1060[102:100];
    assign _3346 = _419[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3346;
        1:
            f_w_rx_pin = _3347;
        2:
            f_w_rx_pin = _3348;
        default:
            f_w_rx_pin = _3349;
        endcase
    end
    assign _4207 = f_w_rx_pin[0:0];
    assign _4206 = ~ f_entry_now;
    assign f_partial = _4206 & _4207;
    assign _4209 = ~ f_partial;
    assign _4216 = _4209 | _4215;
    assign _3341 = _1072[97:96];
    assign _3340 = _1066[97:96];
    assign _3339 = _1060[97:96];
    assign _3338 = _419[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3338;
        1:
            f_w_rx_op = _3339;
        2:
            f_w_rx_op = _3340;
        default:
            f_w_rx_op = _3341;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3400 : f_w_rx_op;
    assign _4204 = f_a_rx_op == _3425;
    assign _4205 = f_act_en & _4204;
    assign _4217 = _4205 & _4216;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_eng_push <= _1493;
        else
            f_eng_push <= _4217;
    end
    assign _4226 = f_eng_wait | f_eng_push;
    assign _4223 = _4158 | _4161;
    assign _4224 = ~ _4223;
    assign _4222 = ~ _4122;
    assign _4225 = _4222 & _4224;
    assign _4227 = _4225 & _4226;
    assign _6773 = _4227 ? _6772 : _6770;
    assign _5726 = _1639[6:6];
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6767 <= _1493;
        else
            _6767 <= f_viol_now;
    end
    assign _262 = _6767;
    assign _6768 = _262 & _5726;
    assign _263 = _6768;
    assign _6775 = _263 ? _1493 : _6773;
    assign _264 = _6775;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_eng_wait <= _1493;
        else
            f_eng_wait <= _264;
    end
    assign _6781 = f_eng_wait ? _6635 : f_eng_d;
    assign _6628 = _4158 & _4161;
    assign _6779 = _6628 ? _4158 : _1493;
    assign _4159 = _2096 & _1838;
    assign _4160 = ~ _4159;
    assign _2133 = ~ g_rx_push;
    assign _2127 = g_bitpos_0 + _3224;
    assign _2122 = ~ _2044;
    assign g_tx_bit_0 = _2112 & _2120;
    assign _2123 = g_tx_bit_0 & _2122;
    assign _2124 = _2123 & g_data_left_0;
    assign _2125 = _2080 | _2124;
    assign _2128 = _2125 ? _2127 : g_bitpos_0;
    assign _2130 = _2128 == _1501;
    assign _2131 = ~ _2130;
    assign _2092 = _2091 & _1838;
    assign _2132 = _2092 & _2131;
    assign _2134 = _2132 & _2133;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2137 <= _1493;
        else
            _2137 <= _2134;
    end
    assign _2085 = g_bitpos_0 == _3260;
    assign g_rx_push = _2080 & _2085;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_push_r <= _1493;
        else
            g_push_r <= g_rx_push;
    end
    assign _2138 = g_push_r | _2137;
    assign _4161 = _2138 & _4160;
    assign _6622 = ~ _4158;
    assign _6623 = _6622 & _4161;
    assign _6777 = _6623 ? _4333 : _4158;
    assign _6780 = _4165 ? _6779 : _6777;
    assign _265 = _6780;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4158 <= _1493;
        else
            _4158 <= _265;
    end
    assign _4164 = _4158 | _4161;
    assign _4163 = ~ _4122;
    assign _4165 = _4163 & _4164;
    assign _6783 = _4165 ? _6782 : _6781;
    assign _6784 = _4122 ? g_byte : _6783;
    assign _266 = _6784;
    assign _267 = _266;
    assign _4906 = { gnd,
                     _267 };
    assign _6785 = _6188 ? _1703 : _4904;
    assign _268 = _6785;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4904 <= _1725;
        else
            _4904 <= _268;
    end
    assign _6786 = _1773[15:15];
    assign _6187 = _1687 == _3242;
    assign _6188 = _1686 & _6187;
    assign _6787 = _6188 ? _6786 : _4901;
    assign _269 = _6787;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4901 <= _1493;
        else
            _4901 <= _269;
    end
    assign _4905 = { _4901,
                     _4904 };
    assign _4907 = _305 ? _4906 : _4905;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4921 <= _577;
        else
            if (_4920)
                _4921 <= _4907;
    end
    assign _6793 = _4898 + _3010;
    assign _6790 = ~ f_tx_empty;
    assign _4348 = ~ _1838;
    assign _4349 = _2096 & _4348;
    assign _4350 = ~ _4349;
    assign _4351 = _4347 & _4350;
    assign _4341 = ~ _2214;
    assign _4342 = _2469 & _4341;
    assign _4343 = ~ _4342;
    assign _4344 = _4340 & _4343;
    assign _4352 = _4344 | _4351;
    assign _4302 = f_a_tx_op == _1717;
    assign _4296 = _553[28:27];
    assign _4295 = _513[28:27];
    assign _4297 = _539 ? _4296 : _4295;
    assign _4293 = _1072[95:94];
    assign _4292 = _1066[95:94];
    assign _4291 = _1060[95:94];
    assign _4290 = _419[95:94];
    always @* begin
        case (f_winner)
        0:
            _4294 = _4290;
        1:
            _4294 = _4291;
        2:
            _4294 = _4292;
        default:
            _4294 = _4293;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4297 : _4294;
    assign _4300 = f_a_tx_op == _1716;
    assign _4303 = _4300 | _4302;
    assign _6788 = f_act_en & _4303;
    assign _6789 = _6788 | _4352;
    assign _270 = _6789;
    assign _6791 = _270 & _6790;
    assign _6794 = _6791 ? _6793 : _4898;
    assign _271 = _6794;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4898 <= _3004;
        else
            _4898 <= _271;
    end
    always @* begin
        case (_4898)
        0:
            _5108 = _4921;
        1:
            _5108 = _4927;
        2:
            _5108 = _4933;
        3:
            _5108 = _4939;
        4:
            _5108 = _4945;
        5:
            _5108 = _4951;
        6:
            _5108 = _4957;
        7:
            _5108 = _4963;
        8:
            _5108 = _4969;
        9:
            _5108 = _4975;
        10:
            _5108 = _4981;
        11:
            _5108 = _4987;
        12:
            _5108 = _4993;
        13:
            _5108 = _4999;
        14:
            _5108 = _5005;
        15:
            _5108 = _5011;
        16:
            _5108 = _5017;
        17:
            _5108 = _5023;
        18:
            _5108 = _5029;
        19:
            _5108 = _5035;
        20:
            _5108 = _5041;
        21:
            _5108 = _5047;
        22:
            _5108 = _5053;
        23:
            _5108 = _5059;
        24:
            _5108 = _5065;
        25:
            _5108 = _5071;
        26:
            _5108 = _5077;
        27:
            _5108 = _5083;
        28:
            _5108 = _5089;
        29:
            _5108 = _5095;
        30:
            _5108 = _5101;
        default:
            _5108 = _5107;
        endcase
    end
    assign _5109 = _5108[7:0];
    assign _6196 = ~ _2214;
    assign _6197 = _2469 & _6196;
    assign _6198 = _6197 ? _246 : _5109;
    assign _272 = _2662;
    assign _4314 = ~ _272;
    assign _4312 = ~ _2214;
    assign _4313 = _2469 & _4312;
    assign _4315 = _4313 ? _4314 : f_tx_empty;
    assign _6200 = _4315 ? _1723 : _6198;
    assign _6801 = g_byte[7:1];
    assign _6802 = { _4424,
                     _6801 };
    assign _6799 = g_byte[6:0];
    assign _6800 = { _6799,
                     _4424 };
    assign _6803 = _6195 ? _6802 : _6800;
    assign _6804 = _2453 ? _6803 : _6798;
    assign _6805 = _2440 ? _6804 : _6798;
    assign _6806 = _2418 ? _6805 : _6798;
    assign _6807 = _4433 ? _6798 : _6806;
    assign _6795 = g_data_left ? _6201 : g_byte;
    assign _6796 = _2417 ? g_byte : _6795;
    assign _6797 = _2493 ? _6796 : g_byte;
    assign _6798 = _2485 ? _6797 : g_byte;
    assign _6808 = _2404 ? _6807 : _6798;
    assign _273 = _6808;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_byte <= _1725;
        else
            g_byte <= _273;
    end
    assign _6201 = _4310 ? _6200 : g_byte;
    assign _6202 = _6201[0:0];
    assign _6210 = { _6202,
                     _6203,
                     _6204,
                     _6205,
                     _6206,
                     _6207,
                     _6208,
                     _6209 };
    assign _6195 = _2213[5:5];
    assign _6211 = _6195 ? _6201 : _6210;
    assign _6212 = _6211[0:0];
    assign _6816 = g_bitpos + _3224;
    assign _6817 = _2453 ? _6816 : _6814;
    assign _6818 = _2440 ? _6817 : _6814;
    assign _6819 = _2418 ? _6818 : _6814;
    assign _6820 = _4433 ? _6814 : _6819;
    assign _6810 = g_bitpos + _3224;
    assign _6811 = g_data_left ? _6810 : g_bitpos;
    assign _6812 = _2417 ? g_bitpos : _6811;
    assign _6813 = _2493 ? _6812 : g_bitpos;
    assign _6814 = _2485 ? _6813 : g_bitpos;
    assign _6821 = _2404 ? _6820 : _6814;
    assign _6823 = _4385 ? _1501 : _6821;
    assign _274 = _6823;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_bitpos <= _1501;
        else
            g_bitpos <= _274;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6220 = _6212;
        1:
            _6220 = _6213;
        2:
            _6220 = _6214;
        3:
            _6220 = _6215;
        4:
            _6220 = _6216;
        5:
            _6220 = _6217;
        6:
            _6220 = _6218;
        default:
            _6220 = _6219;
        endcase
    end
    assign _5562 = _2213[7:7];
    assign _6834 = _342[0:0];
    assign _6835 = ~ _6834;
    assign _6830 = _1773[4:0];
    assign _6832 = _6830 == _3076;
    assign _6827 = _1773[5:5];
    assign _6829 = _6827 == _1493;
    assign _6833 = _6829 & _6832;
    assign _6836 = _6833 & _6835;
    assign _6837 = _6836 ? _1703 : _6826;
    assign _6838 = _4600 ? _6837 : _6826;
    assign _275 = _6838;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6826 <= _1725;
        else
            _6826 <= _275;
    end
    assign _6849 = _342[0:0];
    assign _6850 = ~ _6849;
    assign _6845 = _1773[4:0];
    assign _6847 = _6845 == _3082;
    assign _6842 = _1773[5:5];
    assign _6844 = _6842 == _1493;
    assign _6848 = _6844 & _6847;
    assign _6851 = _6848 & _6850;
    assign _6852 = _6851 ? _1703 : _6841;
    assign _6853 = _4600 ? _6852 : _6841;
    assign _276 = _6853;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6841 <= _1725;
        else
            _6841 <= _276;
    end
    assign _6864 = _342[0:0];
    assign _6865 = ~ _6864;
    assign _6860 = _1773[4:0];
    assign _6862 = _6860 == _3088;
    assign _6857 = _1773[5:5];
    assign _6859 = _6857 == _1493;
    assign _6863 = _6859 & _6862;
    assign _6866 = _6863 & _6865;
    assign _6867 = _6866 ? _1703 : _6856;
    assign _6868 = _4600 ? _6867 : _6856;
    assign _277 = _6868;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6856 <= _1725;
        else
            _6856 <= _277;
    end
    assign _6879 = _342[0:0];
    assign _6880 = ~ _6879;
    assign _6875 = _1773[4:0];
    assign _6877 = _6875 == _3094;
    assign _6872 = _1773[5:5];
    assign _6874 = _6872 == _1493;
    assign _6878 = _6874 & _6877;
    assign _6881 = _6878 & _6880;
    assign _6882 = _6881 ? _1703 : _6871;
    assign _6883 = _4600 ? _6882 : _6871;
    assign _278 = _6883;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6871 <= _1725;
        else
            _6871 <= _278;
    end
    assign _7044 = { _6871,
                     _6856,
                     _6841,
                     _6826 };
    assign _7037 = g_crc[30:0];
    assign _7039 = { _7037,
                     _1493 };
    assign _7030 = g_crc[31:31];
    assign _7031 = _4424 ^ _7030;
    assign _7033 = _7031 ? _7010 : _1692;
    assign _7027 = g_crc[30:0];
    assign _7029 = { _7027,
                     _1493 };
    assign _7034 = _7029 ^ _7033;
    assign _6891 = _342[0:0];
    assign _6892 = ~ _6891;
    assign _6887 = _1773[4:0];
    assign _6889 = _6887 == _3136;
    assign _6884 = _1773[5:5];
    assign _6886 = _6884 == _1493;
    assign _6890 = _6886 & _6889;
    assign _6893 = _6890 & _6892;
    assign _6894 = _6893 ? _1703 : _6383;
    assign _6895 = _4600 ? _6894 : _6383;
    assign _279 = _6895;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6383 <= _1725;
        else
            _6383 <= _279;
    end
    assign _6384 = _6383[5:0];
    assign _7023 = g_cnt[5:0];
    assign _7024 = _7023 < _6384;
    assign _7025 = ~ _7024;
    assign _7018 = g_cnt[15:6];
    assign _7020 = _7018 == _1505;
    assign _7021 = ~ _7020;
    assign _6903 = _342[0:0];
    assign _6904 = ~ _6903;
    assign _6899 = _1773[4:0];
    assign _6901 = _6899 == _3046;
    assign _6896 = _1773[5:5];
    assign _6898 = _6896 == _1493;
    assign _6902 = _6898 & _6901;
    assign _6905 = _6902 & _6904;
    assign _6906 = _6905 ? _1703 : _2448;
    assign _6907 = _4600 ? _6906 : _2448;
    assign _280 = _6907;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2448 <= _1725;
        else
            _2448 <= _280;
    end
    assign _5468 = _2448[6:6];
    assign _7017 = ~ _5468;
    assign _7022 = _7017 | _7021;
    assign _7026 = _7022 | _7025;
    assign _7035 = _7026 ? _7034 : _7016;
    assign _7036 = _2440 ? _7035 : _7016;
    assign _6918 = _342[0:0];
    assign _6919 = ~ _6918;
    assign _6914 = _1773[4:0];
    assign _6916 = _6914 == _3040;
    assign _6911 = _1773[5:5];
    assign _6913 = _6911 == _1493;
    assign _6917 = _6913 & _6916;
    assign _6920 = _6917 & _6919;
    assign _6921 = _6920 ? _1703 : _6910;
    assign _6922 = _4600 ? _6921 : _6910;
    assign _281 = _6922;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6910 <= _1725;
        else
            _6910 <= _281;
    end
    assign _6937 = _6910[5:0];
    assign _6932 = g_left - _5441;
    assign _6933 = _5557 ? _6932 : _6930;
    assign _6934 = _2418 ? _6933 : _6930;
    assign _6935 = _4433 ? _6930 : _6934;
    assign _6926 = g_left - _5441;
    assign _6927 = g_data_left ? g_left : _6926;
    assign _6928 = _2417 ? g_left : _6927;
    assign _6929 = _2493 ? _6928 : g_left;
    assign _6930 = _2485 ? _6929 : g_left;
    assign _6936 = _2404 ? _6935 : _6930;
    assign _6938 = _6924 ? _6937 : _6936;
    assign _6940 = _4385 ? _2921 : _6938;
    assign _282 = _6940;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_left <= _2921;
        else
            g_left <= _282;
    end
    assign _2491 = g_left == _2921;
    assign _2492 = ~ _2491;
    assign _5555 = ~ g_data_left;
    assign _5554 = _2404 & _2418;
    assign _5556 = _5554 & _5555;
    assign _5557 = _5556 & _2492;
    assign _7040 = _5557 ? _7039 : _7036;
    assign _2418 = ~ _2417;
    assign _7041 = _2418 ? _7040 : _7016;
    assign _7042 = _4433 ? _7016 : _7041;
    assign _6951 = _342[0:0];
    assign _6952 = ~ _6951;
    assign _6947 = _1773[4:0];
    assign _6949 = _6947 == _3052;
    assign _6944 = _1773[5:5];
    assign _6946 = _6944 == _1493;
    assign _6950 = _6946 & _6949;
    assign _6953 = _6950 & _6952;
    assign _6954 = _6953 ? _1703 : _6943;
    assign _6955 = _4600 ? _6954 : _6943;
    assign _283 = _6955;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6943 <= _1725;
        else
            _6943 <= _283;
    end
    assign _6966 = _342[0:0];
    assign _6967 = ~ _6966;
    assign _6962 = _1773[4:0];
    assign _6964 = _6962 == _3058;
    assign _6959 = _1773[5:5];
    assign _6961 = _6959 == _1493;
    assign _6965 = _6961 & _6964;
    assign _6968 = _6965 & _6967;
    assign _6969 = _6968 ? _1703 : _6958;
    assign _6970 = _4600 ? _6969 : _6958;
    assign _284 = _6970;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6958 <= _1725;
        else
            _6958 <= _284;
    end
    assign _6981 = _342[0:0];
    assign _6982 = ~ _6981;
    assign _6977 = _1773[4:0];
    assign _6979 = _6977 == _3064;
    assign _6974 = _1773[5:5];
    assign _6976 = _6974 == _1493;
    assign _6980 = _6976 & _6979;
    assign _6983 = _6980 & _6982;
    assign _6984 = _6983 ? _1703 : _6973;
    assign _6985 = _4600 ? _6984 : _6973;
    assign _285 = _6985;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6973 <= _1725;
        else
            _6973 <= _285;
    end
    assign _6996 = _342[0:0];
    assign _6997 = ~ _6996;
    assign _6992 = _1773[4:0];
    assign _6994 = _6992 == _3070;
    assign _6989 = _1773[5:5];
    assign _6991 = _6989 == _1493;
    assign _6995 = _6991 & _6994;
    assign _6998 = _6995 & _6997;
    assign _6999 = _6998 ? _1703 : _6988;
    assign _7000 = _4600 ? _6999 : _6988;
    assign _286 = _7000;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6988 <= _1725;
        else
            _6988 <= _286;
    end
    assign _7010 = { _6988,
                     _6973,
                     _6958,
                     _6943 };
    assign _7007 = g_crc[31:31];
    assign _7008 = _6222 ^ _7007;
    assign _7011 = _7008 ? _7010 : _1692;
    assign _7004 = g_crc[30:0];
    assign _7006 = { _7004,
                     _1493 };
    assign _7012 = _7006 ^ _7011;
    assign _7001 = g_crc[30:0];
    assign _7003 = { _7001,
                     _1493 };
    assign _7013 = g_data_left ? _7012 : _7003;
    assign _7014 = _2417 ? g_crc : _7013;
    assign _7015 = _2493 ? _7014 : g_crc;
    assign _7016 = _2485 ? _7015 : g_crc;
    assign _7043 = _2404 ? _7042 : _7016;
    assign _7045 = _4385 ? _7044 : _7043;
    assign _7047 = _4130 ? _1692 : _7045;
    assign _287 = _7047;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_crc <= _1692;
        else
            g_crc <= _287;
    end
    assign _5561 = g_crc[31:31];
    assign _5563 = _5561 ^ _5562;
    assign _6221 = g_data_left ? _6220 : _5563;
    assign _6222 = _2417 ? _4430 : _6221;
    assign _7048 = _2493 ? _6222 : g_last;
    assign _7049 = _2485 ? _7048 : g_last;
    assign _7051 = _2404 ? _7050 : _7049;
    assign _7053 = _4385 ? _4333 : _7051;
    assign _288 = _7053;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_last <= vdd;
        else
            g_last <= _288;
    end
    assign _4429 = ~ g_last;
    assign _4426 = _2408 == _1716;
    assign _4430 = _4426 ? _4429 : gnd;
    assign _7055 = _2242 == _1716;
    assign _7056 = _7055 ? _2232 : g_prev;
    assign _7057 = _2404 ? _7056 : g_prev;
    assign _7059 = _4385 ? _4333 : _7057;
    assign _289 = _7059;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_prev <= vdd;
        else
            g_prev <= _289;
    end
    assign _4423 = _2232 == g_prev;
    assign _7060 = _2331 ? _2232 : _4419;
    assign _7061 = _2404 ? _4419 : _7060;
    assign _290 = _7061;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4419 <= _1493;
        else
            _4419 <= _290;
    end
    assign _4415 = ~ _2331;
    assign _7063 = _2331 ? _4333 : _4413;
    assign _7065 = _2404 ? _1493 : _7063;
    assign _7067 = _4385 ? _1493 : _7065;
    assign _291 = _7067;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4413 <= _1493;
        else
            _4413 <= _291;
    end
    assign _4409 = ~ _2216;
    assign _4410 = _2244 & _4409;
    assign _4414 = _4410 & _4413;
    assign _4416 = _4414 & _4415;
    assign _4420 = _4416 ? _4419 : _2232;
    assign _4408 = _2242 == _1716;
    assign _4424 = _4408 ? _4423 : _4420;
    assign _4431 = _4424 == _4430;
    assign _4432 = ~ _4431;
    assign _4433 = _2417 & _4432;
    assign _7078 = _4433 ? _7073 : _7077;
    assign _7069 = g_cnt + _7946;
    assign _7070 = g_data_left ? _7069 : g_cnt;
    assign _7071 = _2417 ? g_cnt : _7070;
    assign _7072 = _2493 ? _7071 : g_cnt;
    assign _7073 = _2485 ? _7072 : g_cnt;
    assign _7079 = _2404 ? _7078 : _7073;
    assign _7081 = _4385 ? _1619 : _7079;
    assign _292 = _7081;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_cnt <= _1619;
        else
            g_cnt <= _292;
    end
    assign g_data_left = g_cnt < _2438;
    assign _2486 = _2417 | g_data_left;
    assign _2493 = _2486 | _2492;
    assign _7098 = _2493 ? _7097 : g_run;
    assign _7099 = _2485 ? _7098 : g_run;
    assign _7117 = _2404 ? _7116 : _7099;
    assign _7119 = _4385 ? _1501 : _7117;
    assign _293 = _7119;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_run <= _1501;
        else
            g_run <= _293;
    end
    assign _2416 = g_run == _2415;
    assign _7127 = _342[0:0];
    assign _7128 = ~ _7127;
    assign _7123 = _1773[4:0];
    assign _7125 = _7123 == _3034;
    assign _7120 = _1773[5:5];
    assign _7122 = _7120 == _1493;
    assign _7126 = _7122 & _7125;
    assign _7129 = _7126 & _7128;
    assign _7130 = _7129 ? _1703 : _2407;
    assign _7131 = _4600 ? _7130 : _2407;
    assign _294 = _7131;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2407 <= _1725;
        else
            _2407 <= _294;
    end
    assign _2408 = _2407[1:0];
    assign _2410 = _2408 == _3400;
    assign _2411 = ~ _2410;
    assign _2417 = _2411 & _2416;
    assign _4306 = ~ _2417;
    assign _4307 = _4306 & g_data_left;
    assign _4310 = _4307 & _4309;
    assign _2400 = ~ _2394;
    assign _2401 = _2397 & _2400;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2397 <= _1493;
        else
            _2397 <= _2394;
    end
    assign _2398 = ~ _2397;
    assign _2390 = _423[7:7];
    assign _2389 = _423[6:6];
    assign _2388 = _423[5:5];
    assign _2387 = _423[4:4];
    assign _2386 = _423[3:3];
    assign _2385 = _423[2:2];
    assign _2384 = _423[1:1];
    assign _2383 = _423[0:0];
    assign _2382 = _2219[2:0];
    always @* begin
        case (_2382)
        0:
            _2391 = _2383;
        1:
            _2391 = _2384;
        2:
            _2391 = _2385;
        3:
            _2391 = _2386;
        4:
            _2391 = _2387;
        5:
            _2391 = _2388;
        6:
            _2391 = _2389;
        default:
            _2391 = _2390;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2394 <= _1493;
        else
            _2394 <= _2391;
    end
    assign _2399 = _2394 & _2398;
    assign _2381 = _2213[2:2];
    assign _2402 = _2381 ? _2401 : _2399;
    assign _2481 = g_ph == _1619;
    assign _2356 = _2331 & _2355;
    assign _2357 = _2356 & g_hoff;
    assign _2478 = ~ _2357;
    assign _2477 = ~ _2351;
    assign _2479 = _2477 & _2478;
    assign _2482 = _2479 & _2481;
    assign _2483 = _2247 ? vdd : _2482;
    assign _2484 = _2216 ? _2402 : _2483;
    assign _2475 = ~ _2214;
    assign _2474 = _2210 | _2473;
    assign _2476 = _2474 & _2475;
    assign _2485 = _2476 & _2484;
    assign _4338 = _2485 & _4310;
    assign _4340 = _4338 & _4339;
    assign _7132 = ~ _2214;
    assign _7133 = _2469 & _7132;
    assign _7134 = _7133 & _4340;
    assign _7138 = _7134 ? _1493 : _7136;
    assign _5967 = _340 == _3224;
    assign _7140 = _5967 ? _1493 : _7138;
    assign _5963 = _340 == _3242;
    assign _5961 = _340 == _3230;
    assign _5964 = _5961 | _5963;
    assign _5965 = _5964 | _3290;
    assign _7142 = _5965 ? _1493 : _7140;
    assign _295 = _7142;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2662 <= _1493;
        else
            _2662 <= _295;
    end
    assign _7144 = _2662 | _7143;
    assign _296 = _7144;
    assign _2470 = ~ _2214;
    assign _2471 = _2469 & _2470;
    assign _2472 = _2241 & _2471;
    assign _2473 = _2472 & _296;
    assign _6265 = _2241 & _2239;
    assign _6264 = _2210 | _961;
    assign _6266 = _6264 | _6265;
    assign _6267 = _6266 | _2473;
    assign _6269 = _6267 & _6268;
    assign _7155 = _6269 ? _7154 : g_ph;
    assign _7157 = _4385 ? _1619 : _7155;
    assign _297 = _7157;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_ph <= _1619;
        else
            g_ph <= _297;
    end
    assign _2352 = g_ph < _2337;
    assign _2282 = _1901[7:7];
    assign _2281 = _1901[6:6];
    assign _2280 = _1901[5:5];
    assign _2279 = _1901[4:4];
    assign _2278 = _1901[3:3];
    assign _2277 = _1901[2:2];
    assign _2276 = _1901[1:1];
    assign _2275 = _1901[0:0];
    always @* begin
        case (_2220)
        0:
            _2283 = _2275;
        1:
            _2283 = _2276;
        2:
            _2283 = _2277;
        3:
            _2283 = _2278;
        4:
            _2283 = _2279;
        5:
            _2283 = _2280;
        6:
            _2283 = _2281;
        default:
            _2283 = _2282;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2286 <= _1493;
        else
            _2286 <= _2283;
    end
    assign _2287 = _2286 == _2232;
    assign _2306 = ~ g_hoff;
    assign _2307 = _2306 & _2287;
    assign _2355 = _2307 ? _2354 : _2352;
    assign _2346 = _2311[17:0];
    assign _2344 = _2311[18:18];
    assign _2345 = ~ _2344;
    assign _2347 = { _2345,
                     _2346 };
    assign _2342 = _2339[17:0];
    assign _2333 = _2258[15:1];
    assign _2334 = { _1493,
                     _2333 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2337 <= _1619;
        else
            _2337 <= _2334;
    end
    assign _2339 = { gnd,
                     _2337,
                     _1716 };
    assign _2340 = _2339[18:18];
    assign _2341 = ~ _2340;
    assign _2343 = { _2341,
                     _2342 };
    assign _2348 = _2343 < _2347;
    assign _7158 = _2348 | _2355;
    assign _7159 = _2331 & _7158;
    assign _7164 = _7159 ? _7163 : _7162;
    assign _7166 = _4385 ? _1493 : _7164;
    assign _298 = _7166;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_hoff <= _1493;
        else
            g_hoff <= _298;
    end
    assign _2289 = g_hoff & _2288;
    assign _2305 = _2289 ? _2304 : _2303;
    assign _2311 = { _2305,
                     _2310,
                     vdd };
    assign _2312 = _2311[18:18];
    assign _2313 = ~ _2312;
    assign _2315 = { _2313,
                     _2314 };
    assign _2270 = _2267[17:0];
    assign _2263 = { _1501,
                     _2258 };
    assign _7174 = _342[0:0];
    assign _7175 = ~ _7174;
    assign _7170 = _1773[4:0];
    assign _7172 = _7170 == _3004;
    assign _7167 = _1773[5:5];
    assign _7169 = _7167 == _1493;
    assign _7173 = _7169 & _7172;
    assign _7176 = _7173 & _7175;
    assign _7177 = _7176 ? _1703 : _2257;
    assign _7178 = _4600 ? _7177 : _2257;
    assign _299 = _7178;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2257 <= _1725;
        else
            _2257 <= _299;
    end
    assign _7186 = _342[0:0];
    assign _7187 = ~ _7186;
    assign _7182 = _1773[4:0];
    assign _7184 = _7182 == _3010;
    assign _7179 = _1773[5:5];
    assign _7181 = _7179 == _1493;
    assign _7185 = _7181 & _7184;
    assign _7188 = _7185 & _7187;
    assign _7189 = _7188 ? _1703 : _2254;
    assign _7190 = _4600 ? _7189 : _2254;
    assign _300 = _7190;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2254 <= _1725;
        else
            _2254 <= _300;
    end
    assign _2258 = { _2254,
                     _2257 };
    assign _2259 = _2258[15:1];
    assign _2261 = { _3400,
                     _2259,
                     _3400 };
    assign _2264 = _2261 - _2263;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2267 <= _1950;
        else
            _2267 <= _2264;
    end
    assign _2268 = _2267[18:18];
    assign _2269 = ~ _2268;
    assign _2271 = { _2269,
                     _2270 };
    assign _2316 = _2271 < _2315;
    assign _2330 = _2316 & _2329;
    assign _961 = g_mode == _3425;
    assign _2249 = _2210 | _961;
    assign _2248 = _2239 & _2244;
    assign _2250 = _2248 & _2249;
    assign _2331 = _2250 & _2330;
    assign _2349 = _2331 & _2348;
    assign _2351 = _2349 & _2350;
    assign _2377 = _2351 ? _2376 : _2375;
    assign _2244 = _2242 == _1717;
    assign _2245 = ~ _2244;
    assign _2241 = g_mode == _1716;
    assign _2246 = _2241 | _2245;
    assign _2238 = ~ _2216;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2235 <= _1493;
        else
            _2235 <= _2232;
    end
    assign _2228 = _423[7:7];
    assign _2227 = _423[6:6];
    assign _2226 = _423[5:5];
    assign _2225 = _423[4:4];
    assign _2224 = _423[3:3];
    assign _2223 = _423[2:2];
    assign _2222 = _423[1:1];
    assign _2221 = _423[0:0];
    assign _7198 = _342[0:0];
    assign _7199 = ~ _7198;
    assign _7194 = _1773[4:0];
    assign _7196 = _7194 == _3028;
    assign _7191 = _1773[5:5];
    assign _7193 = _7191 == _1493;
    assign _7197 = _7193 & _7196;
    assign _7200 = _7197 & _7199;
    assign _7201 = _7200 ? _1703 : _2219;
    assign _7202 = _4600 ? _7201 : _2219;
    assign _301 = _7202;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2219 <= _1725;
        else
            _2219 <= _301;
    end
    assign _2220 = _2219[5:3];
    always @* begin
        case (_2220)
        0:
            _2229 = _2221;
        1:
            _2229 = _2222;
        2:
            _2229 = _2223;
        3:
            _2229 = _2224;
        4:
            _2229 = _2225;
        5:
            _2229 = _2226;
        6:
            _2229 = _2227;
        default:
            _2229 = _2228;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2232 <= _1493;
        else
            _2232 <= _2229;
    end
    assign _2236 = _2232 ^ _2235;
    assign _2237 = _2214 & _2236;
    assign _2239 = _2237 & _2238;
    assign _2247 = _2239 & _2246;
    assign _2380 = _2247 ? _2379 : _2377;
    assign _2403 = _2216 ? _2402 : _2380;
    assign _2242 = _2213[4:3];
    assign _4393 = _2242 == _1717;
    assign _4394 = ~ _4393;
    assign _2216 = _2213[1:1];
    assign _4390 = ~ _2216;
    assign _4388 = _2213[6:6];
    assign _7210 = _342[0:0];
    assign _7211 = ~ _7210;
    assign _7206 = _1773[4:0];
    assign _7208 = _7206 == _3022;
    assign _7203 = _1773[5:5];
    assign _7205 = _7203 == _1493;
    assign _7209 = _7205 & _7208;
    assign _7212 = _7209 & _7211;
    assign _7213 = _7212 ? _1703 : _2213;
    assign _7214 = _4600 ? _7213 : _2213;
    assign _302 = _7214;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2213 <= _1725;
        else
            _2213 <= _302;
    end
    assign _2214 = _2213[0:0];
    assign _4386 = ~ _2214;
    assign _4387 = _2210 & _4386;
    assign _4389 = _4387 & _4388;
    assign _4391 = _4389 & _4390;
    assign _4395 = _4391 & _4394;
    assign _4396 = _4395 & _2403;
    assign _4399 = _4396 & _4398;
    assign _7224 = _4399 ? _3400 : _7222;
    assign _7276 = _2404 ? _7275 : _7224;
    assign _2464 = _340 == _3230;
    assign _7278 = _2464 ? _3400 : _7276;
    assign _6924 = _340 == _3236;
    assign _7285 = _6924 ? _7284 : _7278;
    assign _4385 = _340 == _3224;
    assign _7292 = _4385 ? _7291 : _7285;
    assign _4129 = _340 == _3242;
    assign _4130 = _4129 | _3290;
    assign _7294 = _4130 ? _3400 : _7292;
    assign _303 = _7294;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_mode <= _3400;
        else
            g_mode <= _303;
    end
    assign _2210 = g_mode == _1717;
    assign _2215 = _2210 & _2214;
    assign _2404 = _2215 & _2403;
    assign _2419 = _2404 & _2418;
    assign _2440 = _2419 & g_data_left;
    assign _2453 = _2440 & _2452;
    assign g_rx_push_0 = _2453 & _2458;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_push_r_0 <= _1493;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2511 = g_push_r_0 | _2510;
    assign _4122 = _2511 & _4121;
    assign _5755 = _4122 | _4165;
    assign _7296 = _4267 == _2636;
    assign _7297 = _7296 ? _1703 : _1639;
    assign _7298 = _4265 ? _7297 : _1639;
    assign _304 = _7298;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1639 <= _1725;
        else
            _1639 <= _304;
    end
    assign _4123 = _1639[3:3];
    assign _5756 = _4123 & _5755;
    assign _305 = _5756;
    assign _4912 = _305 | _4911;
    assign _4914 = _4912 & _4913;
    assign _7299 = _4914 ^ _6791;
    assign _7305 = _7299 ? _7304 : _306;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7308 <= _2921;
        else
            _7308 <= _7305;
    end
    assign _306 = _7308;
    assign f_tx_empty = _306 == _2921;
    assign _4323 = ~ _1838;
    assign _4324 = _2096 & _4323;
    assign _4326 = _4324 ? _4325 : f_tx_empty;
    assign _5980 = _4326 ? _1723 : _5978;
    assign _7315 = g_byte_0[7:1];
    assign _7316 = { _4481,
                     _7315 };
    assign _7313 = g_byte_0[6:0];
    assign _7314 = { _7313,
                     _4481 };
    assign _7317 = _5975 ? _7316 : _7314;
    assign _7318 = _2080 ? _7317 : _7312;
    assign _7319 = _2067 ? _7318 : _7312;
    assign _7320 = _2045 ? _7319 : _7312;
    assign _7321 = _4490 ? _7312 : _7320;
    assign _7309 = g_data_left_0 ? _5981 : g_byte_0;
    assign _7310 = _2044 ? g_byte_0 : _7309;
    assign _7311 = _2120 ? _7310 : g_byte_0;
    assign _7312 = _2112 ? _7311 : g_byte_0;
    assign _7322 = _2031 ? _7321 : _7312;
    assign _307 = _7322;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_byte_0 <= _1725;
        else
            g_byte_0 <= _307;
    end
    assign _5981 = _4321 ? _5980 : g_byte_0;
    assign _5982 = _5981[0:0];
    assign _5990 = { _5982,
                     _5983,
                     _5984,
                     _5985,
                     _5986,
                     _5987,
                     _5988,
                     _5989 };
    assign _5975 = _1837[5:5];
    assign _5991 = _5975 ? _5981 : _5990;
    assign _5992 = _5991[0:0];
    assign _7330 = g_bitpos_0 + _3224;
    assign _2076 = _2075[5:0];
    assign _2072 = g_cnt_0[5:0];
    assign _2077 = _2072 < _2076;
    assign _2078 = ~ _2077;
    assign _2068 = g_cnt_0[15:6];
    assign _2070 = _2068 == _1505;
    assign _2071 = ~ _2070;
    assign _2079 = _2071 | _2078;
    assign _2080 = _2067 & _2079;
    assign _7331 = _2080 ? _7330 : _7328;
    assign _7332 = _2067 ? _7331 : _7328;
    assign _7333 = _2045 ? _7332 : _7328;
    assign _7334 = _4490 ? _7328 : _7333;
    assign _7324 = g_bitpos_0 + _3224;
    assign _7325 = g_data_left_0 ? _7324 : g_bitpos_0;
    assign _7326 = _2044 ? g_bitpos_0 : _7325;
    assign _7327 = _2120 ? _7326 : g_bitpos_0;
    assign _7328 = _2112 ? _7327 : g_bitpos_0;
    assign _7335 = _2031 ? _7334 : _7328;
    assign _7337 = _4442 ? _1501 : _7335;
    assign _308 = _7337;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_bitpos_0 <= _1501;
        else
            g_bitpos_0 <= _308;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _6000 = _5992;
        1:
            _6000 = _5993;
        2:
            _6000 = _5994;
        3:
            _6000 = _5995;
        4:
            _6000 = _5996;
        5:
            _6000 = _5997;
        6:
            _6000 = _5998;
        default:
            _6000 = _5999;
        endcase
    end
    assign _5422 = _1837[7:7];
    assign _7348 = _342[1:1];
    assign _7349 = ~ _7348;
    assign _7344 = _1773[4:0];
    assign _7346 = _7344 == _3076;
    assign _7341 = _1773[5:5];
    assign _7343 = _7341 == _4333;
    assign _7347 = _7343 & _7346;
    assign _7350 = _7347 & _7349;
    assign _7351 = _7350 ? _1703 : _7340;
    assign _7352 = _4600 ? _7351 : _7340;
    assign _309 = _7352;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7340 <= _1725;
        else
            _7340 <= _309;
    end
    assign _7363 = _342[1:1];
    assign _7364 = ~ _7363;
    assign _7359 = _1773[4:0];
    assign _7361 = _7359 == _3082;
    assign _7356 = _1773[5:5];
    assign _7358 = _7356 == _4333;
    assign _7362 = _7358 & _7361;
    assign _7365 = _7362 & _7364;
    assign _7366 = _7365 ? _1703 : _7355;
    assign _7367 = _4600 ? _7366 : _7355;
    assign _310 = _7367;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7355 <= _1725;
        else
            _7355 <= _310;
    end
    assign _7378 = _342[1:1];
    assign _7379 = ~ _7378;
    assign _7374 = _1773[4:0];
    assign _7376 = _7374 == _3088;
    assign _7371 = _1773[5:5];
    assign _7373 = _7371 == _4333;
    assign _7377 = _7373 & _7376;
    assign _7380 = _7377 & _7379;
    assign _7381 = _7380 ? _1703 : _7370;
    assign _7382 = _4600 ? _7381 : _7370;
    assign _311 = _7382;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7370 <= _1725;
        else
            _7370 <= _311;
    end
    assign _7393 = _342[1:1];
    assign _7394 = ~ _7393;
    assign _7389 = _1773[4:0];
    assign _7391 = _7389 == _3094;
    assign _7386 = _1773[5:5];
    assign _7388 = _7386 == _4333;
    assign _7392 = _7388 & _7391;
    assign _7395 = _7392 & _7394;
    assign _7396 = _7395 ? _1703 : _7385;
    assign _7397 = _4600 ? _7396 : _7385;
    assign _312 = _7397;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7385 <= _1725;
        else
            _7385 <= _312;
    end
    assign _7558 = { _7385,
                     _7370,
                     _7355,
                     _7340 };
    assign _7551 = g_crc_0[30:0];
    assign _7553 = { _7551,
                     _1493 };
    assign _7544 = g_crc_0[31:31];
    assign _7545 = _4481 ^ _7544;
    assign _7547 = _7545 ? _7524 : _1692;
    assign _7541 = g_crc_0[30:0];
    assign _7543 = { _7541,
                     _1493 };
    assign _7548 = _7543 ^ _7547;
    assign _7405 = _342[1:1];
    assign _7406 = ~ _7405;
    assign _7401 = _1773[4:0];
    assign _7403 = _7401 == _3136;
    assign _7398 = _1773[5:5];
    assign _7400 = _7398 == _4333;
    assign _7404 = _7400 & _7403;
    assign _7407 = _7404 & _7406;
    assign _7408 = _7407 ? _1703 : _6163;
    assign _7409 = _4600 ? _7408 : _6163;
    assign _313 = _7409;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _6163 <= _1725;
        else
            _6163 <= _313;
    end
    assign _6164 = _6163[5:0];
    assign _7537 = g_cnt_0[5:0];
    assign _7538 = _7537 < _6164;
    assign _7539 = ~ _7538;
    assign _7532 = g_cnt_0[15:6];
    assign _7534 = _7532 == _1505;
    assign _7535 = ~ _7534;
    assign _7417 = _342[1:1];
    assign _7418 = ~ _7417;
    assign _7413 = _1773[4:0];
    assign _7415 = _7413 == _3046;
    assign _7410 = _1773[5:5];
    assign _7412 = _7410 == _4333;
    assign _7416 = _7412 & _7415;
    assign _7419 = _7416 & _7418;
    assign _7420 = _7419 ? _1703 : _2075;
    assign _7421 = _4600 ? _7420 : _2075;
    assign _314 = _7421;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2075 <= _1725;
        else
            _2075 <= _314;
    end
    assign _5322 = _2075[6:6];
    assign _7531 = ~ _5322;
    assign _7536 = _7531 | _7535;
    assign _7540 = _7536 | _7539;
    assign _7549 = _7540 ? _7548 : _7530;
    assign _2046 = _2031 & _2045;
    assign _2067 = _2046 & g_data_left_0;
    assign _7550 = _2067 ? _7549 : _7530;
    assign _7432 = _342[1:1];
    assign _7433 = ~ _7432;
    assign _7428 = _1773[4:0];
    assign _7430 = _7428 == _3040;
    assign _7425 = _1773[5:5];
    assign _7427 = _7425 == _4333;
    assign _7431 = _7427 & _7430;
    assign _7434 = _7431 & _7433;
    assign _7435 = _7434 ? _1703 : _7424;
    assign _7436 = _4600 ? _7435 : _7424;
    assign _315 = _7436;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7424 <= _1725;
        else
            _7424 <= _315;
    end
    assign _7451 = _7424[5:0];
    assign _7446 = g_left_0 - _5441;
    assign _7447 = _5417 ? _7446 : _7444;
    assign _7448 = _2045 ? _7447 : _7444;
    assign _7449 = _4490 ? _7444 : _7448;
    assign _7440 = g_left_0 - _5441;
    assign _7441 = g_data_left_0 ? g_left_0 : _7440;
    assign _7442 = _2044 ? g_left_0 : _7441;
    assign _7443 = _2120 ? _7442 : g_left_0;
    assign _7444 = _2112 ? _7443 : g_left_0;
    assign _7450 = _2031 ? _7449 : _7444;
    assign _7452 = _7438 ? _7451 : _7450;
    assign _7454 = _4442 ? _2921 : _7452;
    assign _316 = _7454;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_left_0 <= _2921;
        else
            g_left_0 <= _316;
    end
    assign _2118 = g_left_0 == _2921;
    assign _2119 = ~ _2118;
    assign _5415 = ~ g_data_left_0;
    assign _5414 = _2031 & _2045;
    assign _5416 = _5414 & _5415;
    assign _5417 = _5416 & _2119;
    assign _7554 = _5417 ? _7553 : _7550;
    assign _2045 = ~ _2044;
    assign _7555 = _2045 ? _7554 : _7530;
    assign _7556 = _4490 ? _7530 : _7555;
    assign _7465 = _342[1:1];
    assign _7466 = ~ _7465;
    assign _7461 = _1773[4:0];
    assign _7463 = _7461 == _3052;
    assign _7458 = _1773[5:5];
    assign _7460 = _7458 == _4333;
    assign _7464 = _7460 & _7463;
    assign _7467 = _7464 & _7466;
    assign _7468 = _7467 ? _1703 : _7457;
    assign _7469 = _4600 ? _7468 : _7457;
    assign _317 = _7469;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7457 <= _1725;
        else
            _7457 <= _317;
    end
    assign _7480 = _342[1:1];
    assign _7481 = ~ _7480;
    assign _7476 = _1773[4:0];
    assign _7478 = _7476 == _3058;
    assign _7473 = _1773[5:5];
    assign _7475 = _7473 == _4333;
    assign _7479 = _7475 & _7478;
    assign _7482 = _7479 & _7481;
    assign _7483 = _7482 ? _1703 : _7472;
    assign _7484 = _4600 ? _7483 : _7472;
    assign _318 = _7484;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7472 <= _1725;
        else
            _7472 <= _318;
    end
    assign _7495 = _342[1:1];
    assign _7496 = ~ _7495;
    assign _7491 = _1773[4:0];
    assign _7493 = _7491 == _3064;
    assign _7488 = _1773[5:5];
    assign _7490 = _7488 == _4333;
    assign _7494 = _7490 & _7493;
    assign _7497 = _7494 & _7496;
    assign _7498 = _7497 ? _1703 : _7487;
    assign _7499 = _4600 ? _7498 : _7487;
    assign _319 = _7499;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7487 <= _1725;
        else
            _7487 <= _319;
    end
    assign _7510 = _342[1:1];
    assign _7511 = ~ _7510;
    assign _7506 = _1773[4:0];
    assign _7508 = _7506 == _3070;
    assign _7503 = _1773[5:5];
    assign _7505 = _7503 == _4333;
    assign _7509 = _7505 & _7508;
    assign _7512 = _7509 & _7511;
    assign _7513 = _7512 ? _1703 : _7502;
    assign _7514 = _4600 ? _7513 : _7502;
    assign _320 = _7514;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7502 <= _1725;
        else
            _7502 <= _320;
    end
    assign _7524 = { _7502,
                     _7487,
                     _7472,
                     _7457 };
    assign _7521 = g_crc_0[31:31];
    assign _7522 = _6002 ^ _7521;
    assign _7525 = _7522 ? _7524 : _1692;
    assign _7518 = g_crc_0[30:0];
    assign _7520 = { _7518,
                     _1493 };
    assign _7526 = _7520 ^ _7525;
    assign _7515 = g_crc_0[30:0];
    assign _7517 = { _7515,
                     _1493 };
    assign _7527 = g_data_left_0 ? _7526 : _7517;
    assign _7528 = _2044 ? g_crc_0 : _7527;
    assign _7529 = _2120 ? _7528 : g_crc_0;
    assign _7530 = _2112 ? _7529 : g_crc_0;
    assign _7557 = _2031 ? _7556 : _7530;
    assign _7559 = _4442 ? _7558 : _7557;
    assign _7561 = _4172 ? _1692 : _7559;
    assign _321 = _7561;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_crc_0 <= _1692;
        else
            g_crc_0 <= _321;
    end
    assign _5421 = g_crc_0[31:31];
    assign _5423 = _5421 ^ _5422;
    assign _6001 = g_data_left_0 ? _6000 : _5423;
    assign _6002 = _2044 ? _4487 : _6001;
    assign _7562 = _2120 ? _6002 : g_last_0;
    assign _7563 = _2112 ? _7562 : g_last_0;
    assign _7565 = _2031 ? _7564 : _7563;
    assign _7567 = _4442 ? _4333 : _7565;
    assign _322 = _7567;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_last_0 <= vdd;
        else
            g_last_0 <= _322;
    end
    assign _4486 = ~ g_last_0;
    assign _4483 = _2035 == _1716;
    assign _4487 = _4483 ? _4486 : gnd;
    assign _7569 = _1866 == _1716;
    assign _7570 = _7569 ? _1856 : g_prev_0;
    assign _7571 = _2031 ? _7570 : g_prev_0;
    assign _7573 = _4442 ? _4333 : _7571;
    assign _323 = _7573;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _323;
    end
    assign _4480 = _1856 == g_prev_0;
    assign _7574 = _1958 ? _1856 : _4476;
    assign _7575 = _2031 ? _4476 : _7574;
    assign _324 = _7575;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4476 <= _1493;
        else
            _4476 <= _324;
    end
    assign _4472 = ~ _1958;
    assign _7577 = _1958 ? _4333 : _4470;
    assign _7579 = _2031 ? _1493 : _7577;
    assign _7581 = _4442 ? _1493 : _7579;
    assign _325 = _7581;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4470 <= _1493;
        else
            _4470 <= _325;
    end
    assign _4466 = ~ _1840;
    assign _4467 = _1868 & _4466;
    assign _4471 = _4467 & _4470;
    assign _4473 = _4471 & _4472;
    assign _4477 = _4473 ? _4476 : _1856;
    assign _4465 = _1866 == _1716;
    assign _4481 = _4465 ? _4480 : _4477;
    assign _4488 = _4481 == _4487;
    assign _4489 = ~ _4488;
    assign _4490 = _2044 & _4489;
    assign _7592 = _4490 ? _7587 : _7591;
    assign _7583 = g_cnt_0 + _7946;
    assign _7584 = g_data_left_0 ? _7583 : g_cnt_0;
    assign _7585 = _2044 ? g_cnt_0 : _7584;
    assign _7586 = _2120 ? _7585 : g_cnt_0;
    assign _7587 = _2112 ? _7586 : g_cnt_0;
    assign _7593 = _2031 ? _7592 : _7587;
    assign _7595 = _4442 ? _1619 : _7593;
    assign _326 = _7595;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_cnt_0 <= _1619;
        else
            g_cnt_0 <= _326;
    end
    assign g_data_left_0 = g_cnt_0 < _2065;
    assign _2113 = _2044 | g_data_left_0;
    assign _2120 = _2113 | _2119;
    assign _7612 = _2120 ? _7611 : g_run_0;
    assign _7613 = _2112 ? _7612 : g_run_0;
    assign _7631 = _2031 ? _7630 : _7613;
    assign _7633 = _4442 ? _1501 : _7631;
    assign _327 = _7633;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_run_0 <= _1501;
        else
            g_run_0 <= _327;
    end
    assign _2043 = g_run_0 == _2042;
    assign _7641 = _342[1:1];
    assign _7642 = ~ _7641;
    assign _7637 = _1773[4:0];
    assign _7639 = _7637 == _3034;
    assign _7634 = _1773[5:5];
    assign _7636 = _7634 == _4333;
    assign _7640 = _7636 & _7639;
    assign _7643 = _7640 & _7642;
    assign _7644 = _7643 ? _1703 : _2034;
    assign _7645 = _4600 ? _7644 : _2034;
    assign _328 = _7645;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2034 <= _1725;
        else
            _2034 <= _328;
    end
    assign _2035 = _2034[1:0];
    assign _2037 = _2035 == _3400;
    assign _2038 = ~ _2037;
    assign _2044 = _2038 & _2043;
    assign _4317 = ~ _2044;
    assign _4318 = _4317 & g_data_left_0;
    assign _4321 = _4318 & _4320;
    assign _2027 = ~ _2021;
    assign _2028 = _2024 & _2027;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2024 <= _1493;
        else
            _2024 <= _2021;
    end
    assign _2025 = ~ _2024;
    assign _2017 = _423[7:7];
    assign _2016 = _423[6:6];
    assign _2015 = _423[5:5];
    assign _2014 = _423[4:4];
    assign _2013 = _423[3:3];
    assign _2012 = _423[2:2];
    assign _2011 = _423[1:1];
    assign _2010 = _423[0:0];
    assign _2009 = _1843[2:0];
    always @* begin
        case (_2009)
        0:
            _2018 = _2010;
        1:
            _2018 = _2011;
        2:
            _2018 = _2012;
        3:
            _2018 = _2013;
        4:
            _2018 = _2014;
        5:
            _2018 = _2015;
        6:
            _2018 = _2016;
        default:
            _2018 = _2017;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2021 <= _1493;
        else
            _2021 <= _2018;
    end
    assign _2026 = _2021 & _2025;
    assign _2008 = _1837[2:2];
    assign _2029 = _2008 ? _2028 : _2026;
    assign _2108 = g_ph_0 == _1619;
    assign _1983 = _1958 & _1982;
    assign _1984 = _1983 & g_hoff_0;
    assign _2105 = ~ _1984;
    assign _2104 = ~ _1978;
    assign _2106 = _2104 & _2105;
    assign _2109 = _2106 & _2108;
    assign _2110 = _1871 ? vdd : _2109;
    assign _2111 = _1840 ? _2029 : _2110;
    assign _2102 = ~ _1838;
    assign _2101 = _1834 | _2100;
    assign _2103 = _2101 & _2102;
    assign _2112 = _2103 & _2111;
    assign _4345 = _2112 & _4321;
    assign _4347 = _4345 & _4346;
    assign _7646 = ~ _1838;
    assign _7647 = _2096 & _7646;
    assign _7648 = _7647 & _4347;
    assign _7652 = _7648 ? _1493 : _7650;
    assign _6528 = _340 == _3248;
    assign _7654 = _6528 ? _1493 : _7652;
    assign _6541 = _340 == _3242;
    assign _6539 = _340 == _3254;
    assign _6542 = _6539 | _6541;
    assign _6543 = _6542 | _3290;
    assign _7656 = _6543 ? _1493 : _7654;
    assign _329 = _7656;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2688 <= _1493;
        else
            _2688 <= _329;
    end
    assign _7658 = _2688 | _7657;
    assign _330 = _7658;
    assign _2097 = ~ _1838;
    assign _7666 = _342[1:1];
    assign _7667 = ~ _7666;
    assign _7662 = _1773[4:0];
    assign _7664 = _7662 == _3166;
    assign _7659 = _1773[5:5];
    assign _7661 = _7659 == _4333;
    assign _7665 = _7661 & _7664;
    assign _7668 = _7665 & _7667;
    assign _7669 = _7668 ? _1703 : _2095;
    assign _7670 = _4600 ? _7669 : _2095;
    assign _331 = _7670;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2095 <= _1725;
        else
            _2095 <= _331;
    end
    assign _2096 = _2095[7:7];
    assign _2098 = _2096 & _2097;
    assign _2099 = _1865 & _2098;
    assign _2100 = _2099 & _330;
    assign _6045 = _1865 & _1863;
    assign _6044 = _1834 | _975;
    assign _6046 = _6044 | _6045;
    assign _6047 = _6046 | _2100;
    assign _6049 = _6047 & _6048;
    assign _7681 = _6049 ? _7680 : g_ph_0;
    assign _7683 = _4442 ? _1619 : _7681;
    assign _332 = _7683;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_ph_0 <= _1619;
        else
            g_ph_0 <= _332;
    end
    assign _1979 = g_ph_0 < _1964;
    assign _1909 = _1901[7:7];
    assign _1908 = _1901[6:6];
    assign _1907 = _1901[5:5];
    assign _1906 = _1901[4:4];
    assign _1905 = _1901[3:3];
    assign _1904 = _1901[2:2];
    assign _1903 = _1901[1:1];
    assign _334 = pins_hn;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1901 <= _1725;
        else
            _1901 <= _334;
    end
    assign _1902 = _1901[0:0];
    always @* begin
        case (_1844)
        0:
            _1910 = _1902;
        1:
            _1910 = _1903;
        2:
            _1910 = _1904;
        3:
            _1910 = _1905;
        4:
            _1910 = _1906;
        5:
            _1910 = _1907;
        6:
            _1910 = _1908;
        default:
            _1910 = _1909;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1913 <= _1493;
        else
            _1913 <= _1910;
    end
    assign _1914 = _1913 == _1856;
    assign _1933 = ~ g_hoff_0;
    assign _1934 = _1933 & _1914;
    assign _1982 = _1934 ? _1981 : _1979;
    assign _1973 = _1938[17:0];
    assign _1971 = _1938[18:18];
    assign _1972 = ~ _1971;
    assign _1974 = { _1972,
                     _1973 };
    assign _1969 = _1966[17:0];
    assign _1960 = _1882[15:1];
    assign _1961 = { _1493,
                     _1960 };
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1964 <= _1619;
        else
            _1964 <= _1961;
    end
    assign _1966 = { gnd,
                     _1964,
                     _1716 };
    assign _1967 = _1966[18:18];
    assign _1968 = ~ _1967;
    assign _1970 = { _1968,
                     _1969 };
    assign _1975 = _1970 < _1974;
    assign _7684 = _1975 | _1982;
    assign _7685 = _1958 & _7684;
    assign _7690 = _7685 ? _7689 : _7688;
    assign _7692 = _4442 ? _1493 : _7690;
    assign _335 = _7692;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_hoff_0 <= _1493;
        else
            g_hoff_0 <= _335;
    end
    assign _1916 = g_hoff_0 & _1915;
    assign _1932 = _1916 ? _1931 : _1930;
    assign _1938 = { _1932,
                     _1937,
                     vdd };
    assign _1939 = _1938[18:18];
    assign _1940 = ~ _1939;
    assign _1942 = { _1940,
                     _1941 };
    assign _1894 = _1891[17:0];
    assign _1887 = { _1501,
                     _1882 };
    assign _7700 = _342[1:1];
    assign _7701 = ~ _7700;
    assign _7696 = _1773[4:0];
    assign _7698 = _7696 == _3004;
    assign _7693 = _1773[5:5];
    assign _7695 = _7693 == _4333;
    assign _7699 = _7695 & _7698;
    assign _7702 = _7699 & _7701;
    assign _7703 = _7702 ? _1703 : _1881;
    assign _7704 = _4600 ? _7703 : _1881;
    assign _336 = _7704;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1881 <= _1725;
        else
            _1881 <= _336;
    end
    assign _7712 = _342[1:1];
    assign _7713 = ~ _7712;
    assign _7708 = _1773[4:0];
    assign _7710 = _7708 == _3010;
    assign _7705 = _1773[5:5];
    assign _7707 = _7705 == _4333;
    assign _7711 = _7707 & _7710;
    assign _7714 = _7711 & _7713;
    assign _7715 = _7714 ? _1703 : _1878;
    assign _7716 = _4600 ? _7715 : _1878;
    assign _337 = _7716;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1878 <= _1725;
        else
            _1878 <= _337;
    end
    assign _1882 = { _1878,
                     _1881 };
    assign _1883 = _1882[15:1];
    assign _1885 = { _3400,
                     _1883,
                     _3400 };
    assign _1888 = _1885 - _1887;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1891 <= _1950;
        else
            _1891 <= _1888;
    end
    assign _1892 = _1891[18:18];
    assign _1893 = ~ _1892;
    assign _1895 = { _1893,
                     _1894 };
    assign _1943 = _1895 < _1942;
    assign _1957 = _1943 & _1956;
    assign _975 = g_mode_0 == _3425;
    assign _1873 = _1834 | _975;
    assign _1872 = _1863 & _1868;
    assign _1874 = _1872 & _1873;
    assign _1958 = _1874 & _1957;
    assign _1976 = _1958 & _1975;
    assign _1978 = _1976 & _1977;
    assign _2004 = _1978 ? _2003 : _2002;
    assign _1866 = _1837[4:3];
    assign _1868 = _1866 == _1717;
    assign _1869 = ~ _1868;
    assign _1870 = _1865 | _1869;
    assign _1862 = ~ _1840;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1859 <= _1493;
        else
            _1859 <= _1856;
    end
    assign _1852 = _423[7:7];
    assign _1851 = _423[6:6];
    assign _1850 = _423[5:5];
    assign _1849 = _423[4:4];
    assign _1848 = _423[3:3];
    assign _1847 = _423[2:2];
    assign _1846 = _423[1:1];
    assign _1845 = _423[0:0];
    assign _7724 = _342[1:1];
    assign _7725 = ~ _7724;
    assign _7720 = _1773[4:0];
    assign _7722 = _7720 == _3028;
    assign _7717 = _1773[5:5];
    assign _7719 = _7717 == _4333;
    assign _7723 = _7719 & _7722;
    assign _7726 = _7723 & _7725;
    assign _7727 = _7726 ? _1703 : _1843;
    assign _7728 = _4600 ? _7727 : _1843;
    assign _338 = _7728;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1843 <= _1725;
        else
            _1843 <= _338;
    end
    assign _1844 = _1843[5:3];
    always @* begin
        case (_1844)
        0:
            _1853 = _1845;
        1:
            _1853 = _1846;
        2:
            _1853 = _1847;
        3:
            _1853 = _1848;
        4:
            _1853 = _1849;
        5:
            _1853 = _1850;
        6:
            _1853 = _1851;
        default:
            _1853 = _1852;
        endcase
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1856 <= _1493;
        else
            _1856 <= _1853;
    end
    assign _1860 = _1856 ^ _1859;
    assign _1861 = _1838 & _1860;
    assign _1863 = _1861 & _1862;
    assign _1871 = _1863 & _1870;
    assign _2007 = _1871 ? _2006 : _2004;
    assign _1840 = _1837[1:1];
    assign _2030 = _1840 ? _2029 : _2007;
    assign _7736 = _342[1:1];
    assign _7737 = ~ _7736;
    assign _7732 = _1773[4:0];
    assign _7734 = _7732 == _3022;
    assign _7729 = _1773[5:5];
    assign _7731 = _7729 == _4333;
    assign _7735 = _7731 & _7734;
    assign _7738 = _7735 & _7737;
    assign _7739 = _7738 ? _1703 : _1837;
    assign _7740 = _4600 ? _7739 : _1837;
    assign _339 = _7740;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1837 <= _1725;
        else
            _1837 <= _339;
    end
    assign _1838 = _1837[0:0];
    assign _1834 = g_mode_0 == _1717;
    assign _1839 = _1834 & _1838;
    assign _2031 = _1839 & _2030;
    assign _7806 = _2031 ? _7805 : _7754;
    assign _2091 = _340 == _3254;
    assign _7808 = _2091 ? _3400 : _7806;
    assign _7438 = _340 == _3260;
    assign _7815 = _7438 ? _7814 : _7808;
    assign _4442 = _340 == _3248;
    assign _7822 = _4442 ? _7821 : _7815;
    assign _3333 = _1072[90:88];
    assign _3332 = _1066[90:88];
    assign _3331 = _1060[90:88];
    assign _3330 = _419[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3330;
        1:
            f_w_tx_pin = _3331;
        2:
            f_w_tx_pin = _3332;
        default:
            f_w_tx_pin = _3333;
        endcase
    end
    assign _3326 = _1072[87:87];
    assign _3325 = _1066[87:87];
    assign _3324 = _1060[87:87];
    assign _3323 = _419[87:87];
    always @* begin
        case (f_winner)
        0:
            _3327 = _3323;
        1:
            _3327 = _3324;
        2:
            _3327 = _3325;
        default:
            _3327 = _3326;
        endcase
    end
    assign _7741 = ~ _3327;
    assign _7742 = _1636 & _7741;
    assign _7744 = _7742 ? f_w_tx_pin : _1501;
    assign _340 = _7744;
    assign _4171 = _340 == _3242;
    assign _4172 = _4171 | _3290;
    assign _7824 = _4172 ? _3400 : _7822;
    assign _341 = _7824;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            g_mode_0 <= _3400;
        else
            g_mode_0 <= _341;
    end
    assign _1865 = g_mode_0 == _1716;
    assign _2684 = _1865 | _1834;
    assign _7825 = { _2684,
                     _2658 };
    assign _342 = _7825;
    assign _7833 = _342[0:0];
    assign _7834 = ~ _7833;
    assign _7829 = _1773[4:0];
    assign _7831 = _7829 == _3166;
    assign _7826 = _1773[5:5];
    assign _7828 = _7826 == _1493;
    assign _7832 = _7828 & _7831;
    assign _7835 = _7832 & _7834;
    assign _7836 = _7835 ? _1703 : _2468;
    assign _4599 = _1687 == _3254;
    assign _4600 = _1686 & _4599;
    assign _7837 = _4600 ? _7836 : _2468;
    assign _343 = _7837;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2468 <= _1725;
        else
            _2468 <= _343;
    end
    assign _2469 = _2468[7:7];
    assign _2653 = _2469 & _2652;
    assign _2657 = _2653 & _2656;
    assign _2659 = _2657 & _2658;
    assign _2664 = _2659 & _2663;
    assign _2669 = _2664 & _2668;
    assign f_pkt_tx_req0 = _2669 & _2548;
    assign _2673 = f_pkt_tx_req0 | _2672;
    assign f_pkt_g0 = _2651 & _2673;
    assign _7838 = f_pkt_g0 & _2672;
    assign _7840 = _7838 | _7839;
    assign _7842 = _7840 | _7841;
    assign _7844 = f_spec_we ? _1493 : _7842;
    assign _344 = _7844;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2147 <= _1493;
        else
            _2147 <= _344;
    end
    assign _2650 = ~ _2147;
    assign _7848 = f_pf_n + _3224;
    assign _7849 = _7846 ? _7848 : f_pf_n;
    assign _7851 = _4782 ? _1501 : _7849;
    assign _7852 = _5953 ? _1501 : _7851;
    assign _345 = _7852;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pf_n <= _1501;
        else
            f_pf_n <= _345;
    end
    assign _2153 = f_pf_n[2:2];
    assign _2154 = ~ _2153;
    assign _2149 = f_beat_r < _3242;
    assign _2155 = _539 ? _2154 : _2149;
    assign f_fetch_rd = f_in_fetch & _2155;
    assign _2157 = f_fetch_rd | f_sweeping;
    assign _2164 = _2157 | f_store_we;
    assign _2649 = ~ _2164;
    assign _2651 = _2649 & _2650;
    assign _2716 = _2651 & _2715;
    assign _2719 = _2716 & _2718;
    assign _2721 = _2719 & _2720;
    assign _2722 = _2721 & f_in_eval;
    assign _2723 = _2722 & _522;
    assign _2724 = _2723 & f_pf_on;
    assign _2727 = _2724 & _2726;
    assign _7846 = _2727 | _7845;
    assign _7854 = _4782 ? _1493 : _7846;
    assign _7855 = _5953 ? _1493 : _7854;
    assign _346 = _7855;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pf_infl <= _1493;
        else
            f_pf_infl <= _346;
    end
    assign _7859 = f_pf_infl & _7858;
    assign _7860 = _7859 ? _369 : f_shadow0;
    assign _347 = _7860;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_shadow0 <= _1791;
        else
            f_shadow0 <= _347;
    end
    assign _553 = f_shadow0[63:0];
    assign _5834 = _553[26:24];
    assign _5833 = _513[26:24];
    assign _5835 = _539 ? _5834 : _5833;
    assign _5831 = _1072[93:91];
    assign _5830 = _1066[93:91];
    assign _5829 = _1060[93:91];
    assign _5828 = _419[93:91];
    always @* begin
        case (f_winner)
        0:
            _5832 = _5828;
        1:
            _5832 = _5829;
        2:
            _5832 = _5830;
        default:
            _5832 = _5831;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5835 : _5832;
    assign _7861 = f_a_rst[1:1];
    assign _7862 = f_act_en & _7861;
    assign _7878 = _7862 ? _7877 : _7875;
    assign _7880 = _3287 ? _1619 : _7878;
    assign _348 = _7880;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _462 <= _1619;
        else
            _462 <= _348;
    end
    assign _1104 = _1060[25:24];
    always @* begin
        case (_1104)
        0:
            _1105 = f_clk0;
        1:
            _1105 = _462;
        2:
            _1105 = _465;
        default:
            _1105 = _465;
        endcase
    end
    assign _1107 = _1105 == _1490;
    assign _1198 = _1107 ? _1197 : _1194;
    assign _445 = { f_in_eval,
                    f_in_eval };
    assign _446 = { _445,
                    _445 };
    assign _447 = { _446,
                    _446 };
    assign _1072 = f_rec[511:400];
    assign f_chgmask3 = _1072[23:16];
    assign _1066 = f_rec[399:288];
    assign f_chgmask2 = _1066[23:16];
    assign f_chgmask0 = _419[23:16];
    always @* begin
        case (f_winner)
        0:
            _7887 = f_chgmask0;
        1:
            _7887 = f_chgmask1;
        2:
            _7887 = f_chgmask2;
        default:
            _7887 = f_chgmask3;
        endcase
    end
    assign _7888 = _1636 ? _7887 : _1725;
    assign _7889 = ~ _7888;
    assign f_watch = _513[57:50];
    assign _7884 = ~ f_watch;
    assign _7885 = f_changed_all & _7884;
    assign _7890 = _7885 & _7889;
    assign _7881 = _507[0:0];
    assign _7882 = f_in_eval & _7881;
    assign _7891 = _7882 ? _7890 : _1725;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7894 <= _1725;
        else
            _7894 <= _7891;
    end
    assign f_kept = _7894;
    assign _448 = f_kept & _447;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _442 <= _1725;
        else
            _442 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _442;
    assign _7896 = _403 == _1717;
    assign _7898 = _7896 ? _1725 : f_changed;
    assign _7895 = _403 == _1716;
    assign _7899 = _7895 ? f_changed_all : _7898;
    assign _7901 = _3287 ? _1725 : _7899;
    assign _350 = _7901;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_changed <= _1725;
        else
            f_changed <= _350;
    end
    assign _444 = f_changed | f_chg_now;
    assign f_changed_all = _444 | _448;
    assign _1098 = f_changed_all & f_chgmask1;
    assign _1100 = _1098 == _1725;
    assign _1101 = ~ _1100;
    assign f_chgmask1 = _1060[23:16];
    assign _1097 = f_chgmask1 == _1725;
    assign _1102 = _1097 | _1101;
    assign _1091 = _1060[7:0];
    assign _1089 = _1060[15:8];
    assign _352 = pins_in;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _423 <= _1725;
        else
            _423 <= _352;
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pins_s <= _1725;
        else
            f_pins_s <= _423;
    end
    assign _1090 = f_pins_s ^ _1089;
    assign _1092 = _1090 & _1091;
    assign _1094 = _1092 == _1725;
    assign _1060 = f_rec[287:176];
    assign f_valid1 = _1060[111:111];
    assign _1095 = f_valid1 & _1094;
    assign _1103 = _1095 & _1102;
    assign _1199 = _1103 & _1198;
    assign _1209 = _1199 & _1208;
    assign _1248 = _1209 & _1247;
    assign _1249 = f_in_eval & _1248;
    assign _1253 = _1249 & _1252;
    assign f_fire1 = _1253 & _1087;
    assign _1425 = f_fire1 ? _1716 : _1423;
    assign f_winner = f_fire0 ? _3400 : _1425;
    always @* begin
        case (f_winner)
        0:
            _7911 = _4736;
        1:
            _7911 = _4740;
        2:
            _7911 = _4745;
        default:
            _7911 = _4750;
        endcase
    end
    assign _7912 = _7911 == _537;
    assign _7913 = ~ _7912;
    assign _7914 = _7913 ? _7911 : _537;
    assign _7905 = _3287 ? _3283 : _7904;
    assign _353 = _7905;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7904 <= _2921;
        else
            _7904 <= _353;
    end
    assign f_policy = _513[59:58];
    assign _7908 = f_policy == _1717;
    assign _7909 = _7908 ? _7904 : _537;
    assign _7910 = f_viol_now ? _7909 : _537;
    assign _7915 = _1636 ? _7914 : _7910;
    assign _7906 = _403 == _1717;
    assign _7916 = _7906 ? _7915 : _537;
    assign _7917 = _3287 ? _3278 : _7916;
    assign _354 = _7917;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _537 <= _2921;
        else
            _537 <= _354;
    end
    assign _4736 = _419[110:105];
    assign _4737 = _4736 == _537;
    assign _4738 = ~ _4737;
    assign _4739 = f_valid0 & _4738;
    assign _4744 = _4739 | _4743;
    assign _4749 = _4744 | _4748;
    assign _4754 = _4749 | _4753;
    assign _4735 = f_in_eval & _522;
    assign _4755 = _4735 & _4754;
    assign _4782 = _4755 & _4781;
    assign _7919 = _4782 ? _4333 : f_pf_on;
    assign _5951 = ~ _539;
    assign _5952 = f_in_fetch & _5951;
    assign _5950 = _3287 | _551;
    assign _5953 = _5950 | _5952;
    assign _7921 = _5953 ? _1493 : _7919;
    assign _355 = _7921;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_pf_on <= _1493;
        else
            f_pf_on <= _355;
    end
    assign _7922 = ~ _551;
    assign _7923 = _539 & _7922;
    assign _356 = _7923;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _525 <= _1493;
        else
            _525 <= _356;
    end
    assign _7936 = _1703[4:0];
    assign _7932 = _1773[3:0];
    assign _7934 = _7932 == _2576;
    assign _7929 = _1773[4:4];
    assign _7930 = ~ _7929;
    assign _7927 = _1773[5:5];
    assign _7925 = _1687 == _1501;
    assign _7926 = _1686 & _7925;
    assign _7928 = _7926 & _7927;
    assign _7931 = _7928 & _7930;
    assign _7935 = _7931 & _7934;
    assign _7937 = _7935 ? _7936 : _507;
    assign _357 = _7937;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _507 <= _3004;
        else
            _507 <= _357;
    end
    assign _522 = _507[1:1];
    assign _526 = _522 | _525;
    assign _520 = f_beat_r == _1501;
    assign _521 = f_in_fetch & _520;
    assign _527 = _521 & _526;
    assign _531 = _527 & f_pf_on;
    assign _539 = _531 & _538;
    assign _551 = _539 & _550;
    assign _3292 = f_beat_r == _3242;
    assign _3293 = f_in_fetch & _3292;
    assign f_entry_now = _3293 | _551;
    assign f_act_en = f_entry_now | _1636;
    assign _7939 = f_act_en & _7938;
    assign _7955 = _7939 ? _7954 : _7952;
    assign _7957 = _3287 ? _1619 : _7955;
    assign _358 = _7957;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_clk0 <= _1619;
        else
            f_clk0 <= _358;
    end
    assign _2885 = _513[33:32];
    always @* begin
        case (_2885)
        0:
            _2886 = f_clk0;
        1:
            _2886 = _462;
        2:
            _2886 = _465;
        default:
            _2886 = _465;
        endcase
    end
    assign _2884 = _513[49:34];
    assign _2887 = _2884 < _2886;
    assign _513 = f_rec[63:0];
    assign _2882 = _513[31:31];
    assign _2880 = ~ _1636;
    assign _2881 = f_in_eval & _2880;
    assign _2883 = _2881 & _2882;
    assign _2888 = _2883 & _2887;
    assign _2893 = _2888 & _2892;
    assign _2915 = _2893 | f_unexp_now;
    assign f_viol_now = _2915 | f_amb_now;
    assign _7963 = f_viol_now ? _7962 : f_beat_r;
    assign _7966 = _1636 ? _7965 : _7963;
    assign _7959 = _403 == _1717;
    assign _7967 = _7959 ? _7966 : f_beat_r;
    assign _7958 = _403 == _1716;
    assign _7972 = _7958 ? _7971 : _7967;
    assign _7974 = _3287 ? _1501 : _7972;
    assign _359 = _7974;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_beat_r <= _1501;
        else
            f_beat_r <= _359;
    end
    assign _477 = f_beat_r == _1501;
    assign f_in_fetch = _403 == _1716;
    assign _478 = f_in_fetch & _477;
    assign _7979 = _478 ? _1437 : _7978;
    assign _7975 = _403 == _1716;
    assign _7980 = _7975 ? _7979 : _408;
    assign _360 = _7980;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _408 <= _1791;
        else
            _408 <= _360;
    end
    assign f_rec = { _408,
                     _411,
                     _414,
                     _417 };
    assign _419 = f_rec[175:64];
    assign f_valid0 = _419[111:111];
    assign _433 = f_valid0 & _432;
    assign _455 = _433 & _454;
    assign _884 = _455 & _883;
    assign _998 = _884 & _997;
    assign _1045 = _998 & _1044;
    assign f_in_eval = _403 == _1717;
    assign _1046 = f_in_eval & _1045;
    assign _1055 = _1046 & _1054;
    assign f_fire0 = _1055 & _1087;
    assign _1521 = f_fire0 | f_fire1;
    assign _1522 = _1521 | f_fire2;
    assign _1636 = _1522 | f_fire3;
    assign _8244 = _1636 ? _8243 : _8241;
    assign _8229 = _403 == _3425;
    assign _8231 = _8229 ? _3400 : _403;
    assign _8227 = _403 == _1717;
    assign _8245 = _8227 ? _8244 : _8231;
    assign _8226 = _403 == _1716;
    assign _8248 = _8226 ? _8247 : _8245;
    assign _7983 = _1703[1:1];
    assign _7982 = _4267 == _2641;
    assign _7984 = _7982 ? _7983 : _1493;
    assign _7985 = _4265 ? _7984 : _1493;
    assign _361 = _7985;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3290 <= _1493;
        else
            _3290 <= _361;
    end
    assign _8250 = _3290 ? _3400 : _8248;
    assign _7988 = _1703[5:0];
    assign _7987 = _4267 == _2626;
    assign _7989 = _7987 ? _7988 : _3283;
    assign _7990 = _4265 ? _7989 : _3283;
    assign _362 = _7990;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3283 <= _2921;
        else
            _3283 <= _362;
    end
    assign _3284 = { gnd,
                     _3283 };
    assign _3285 = _3284 < _1815;
    assign _7993 = _1703[5:0];
    assign _7992 = _4267 == _2631;
    assign _7994 = _7992 ? _7993 : _3278;
    assign _7995 = _4265 ? _7994 : _3278;
    assign _363 = _7995;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3278 <= _2921;
        else
            _3278 <= _363;
    end
    assign gnd = 1'b0;
    assign _3279 = { gnd,
                     _3278 };
    assign _3280 = _3279 < _1815;
    assign _3286 = _3280 & _3285;
    assign _8002 = _8001 ? _1703 : _7998;
    assign _8003 = _4368 ? _8002 : _7998;
    assign _364 = _8003;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _7998 <= _1725;
        else
            _7998 <= _364;
    end
    assign _8010 = _8009 ? _1703 : _8006;
    assign _8011 = _4368 ? _8010 : _8006;
    assign _365 = _8011;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8006 <= _1725;
        else
            _8006 <= _365;
    end
    assign _8018 = _8017 ? _1703 : _8014;
    assign _8019 = _4368 ? _8018 : _8014;
    assign _366 = _8019;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8014 <= _1725;
        else
            _8014 <= _366;
    end
    assign _8026 = _8025 ? _1703 : _8022;
    assign _8027 = _4368 ? _8026 : _8022;
    assign _367 = _8027;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8022 <= _1725;
        else
            _8022 <= _367;
    end
    assign _8215 = { _8022,
                     _8014,
                     _8006,
                     _7998 };
    assign _8213 = 32'b11111111111111111111111111111111;
    assign _8142 = 32'b11101101101110001000001100100000;
    assign _8140 = _8134[31:1];
    assign _8141 = { _1493,
                     _8140 };
    assign _8143 = _8141 ^ _8142;
    assign _8137 = _8134[31:1];
    assign _8138 = { _1493,
                     _8137 };
    assign _8130 = _8124[31:1];
    assign _8131 = { _1493,
                     _8130 };
    assign _8133 = _8131 ^ _8142;
    assign _8127 = _8124[31:1];
    assign _8128 = { _1493,
                     _8127 };
    assign _8120 = _8114[31:1];
    assign _8121 = { _1493,
                     _8120 };
    assign _8123 = _8121 ^ _8142;
    assign _8117 = _8114[31:1];
    assign _8118 = { _1493,
                     _8117 };
    assign _8110 = _8104[31:1];
    assign _8111 = { _1493,
                     _8110 };
    assign _8113 = _8111 ^ _8142;
    assign _8107 = _8104[31:1];
    assign _8108 = { _1493,
                     _8107 };
    assign _8100 = _8094[31:1];
    assign _8101 = { _1493,
                     _8100 };
    assign _8103 = _8101 ^ _8142;
    assign _8097 = _8094[31:1];
    assign _8098 = { _1493,
                     _8097 };
    assign _8090 = _8084[31:1];
    assign _8091 = { _1493,
                     _8090 };
    assign _8093 = _8091 ^ _8142;
    assign _8087 = _8084[31:1];
    assign _8088 = { _1493,
                     _8087 };
    assign _8080 = _8074[31:1];
    assign _8081 = { _1493,
                     _8080 };
    assign _8083 = _8081 ^ _8142;
    assign _8077 = _8074[31:1];
    assign _8078 = { _1493,
                     _8077 };
    assign _8070 = _8064[31:1];
    assign _8071 = { _1493,
                     _8070 };
    assign _8073 = _8071 ^ _8142;
    assign _8067 = _8064[31:1];
    assign _8068 = { _1493,
                     _8067 };
    assign _8061 = _369[127:120];
    assign _8060 = _369[119:112];
    assign _8059 = _369[111:104];
    assign _8058 = _369[103:96];
    assign _8057 = _369[95:88];
    assign _8056 = _369[87:80];
    assign _8055 = _369[79:72];
    assign _8054 = _369[71:64];
    assign _8053 = _369[63:56];
    assign _8052 = _369[55:48];
    assign _8051 = _369[47:40];
    assign _8050 = _369[39:32];
    assign _8049 = _369[31:24];
    assign _8048 = _369[23:16];
    assign _8047 = _369[15:8];
    assign _369 = ram_rec_rdata;
    assign _8046 = _369[7:0];
    assign _8043 = f_sw_cnt[3:0];
    assign _8045 = _8043 - _2636;
    always @* begin
        case (_8045)
        0:
            _8062 = _8046;
        1:
            _8062 = _8047;
        2:
            _8062 = _8048;
        3:
            _8062 = _8049;
        4:
            _8062 = _8050;
        5:
            _8062 = _8051;
        6:
            _8062 = _8052;
        7:
            _8062 = _8053;
        8:
            _8062 = _8054;
        9:
            _8062 = _8055;
        10:
            _8062 = _8056;
        11:
            _8062 = _8057;
        12:
            _8062 = _8058;
        13:
            _8062 = _8059;
        14:
            _8062 = _8060;
        default:
            _8062 = _8061;
        endcase
    end
    assign _8063 = { _4505,
                     _8062 };
    assign _8040 = f_sw_cnt == _1508;
    assign _8041 = ~ _8040;
    assign _8145 = _8041 ? _8144 : _8038;
    assign _8038 = _8033 ? _8213 : _8036;
    assign _8146 = f_sweeping ? _8145 : _8038;
    assign _370 = _8146;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8036 <= _8213;
        else
            _8036 <= _370;
    end
    assign _8064 = _8036 ^ _8063;
    assign _8065 = _8064[0:0];
    assign _8074 = _8065 ? _8073 : _8068;
    assign _8075 = _8074[0:0];
    assign _8084 = _8075 ? _8083 : _8078;
    assign _8085 = _8084[0:0];
    assign _8094 = _8085 ? _8093 : _8088;
    assign _8095 = _8094[0:0];
    assign _8104 = _8095 ? _8103 : _8098;
    assign _8105 = _8104[0:0];
    assign _8114 = _8105 ? _8113 : _8108;
    assign _8115 = _8114[0:0];
    assign _8124 = _8115 ? _8123 : _8118;
    assign _8125 = _8124[0:0];
    assign _8134 = _8125 ? _8133 : _8128;
    assign _8135 = _8134[0:0];
    assign _8144 = _8135 ? _8143 : _8138;
    assign _8214 = _8144 ^ _8213;
    assign f_sw_match = _8214 == _8215;
    assign _8217 = f_sw_last ? f_sw_match : _8212;
    assign _8219 = _8200 ? _1493 : _8217;
    assign _2162 = ~ f_sweeping;
    assign _2161 = _2160 & _1753;
    assign f_store_we = _2161 & _2162;
    assign _8207 = f_store_we | _8197;
    assign _8208 = _8207 | f_spec_we;
    assign _8210 = _8208 ? _1493 : f_image_valid;
    assign _8212 = _8033 ? _1493 : _8210;
    assign _1813 = 7'b1000000;
    assign _8159 = _1813 < _8149;
    assign _8153 = _1703[6:0];
    assign _8154 = _8152 ? _8153 : _8149;
    assign _8155 = _4368 ? _8154 : _8149;
    assign _371 = _8155;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8149 <= _1712;
        else
            _8149 <= _371;
    end
    assign _8157 = _8149 == _1712;
    assign _8160 = _8157 | _8159;
    assign _8162 = _8160 ? _1813 : _8149;
    assign _8163 = f_spec_we ? _8162 : _1815;
    assign _372 = _8163;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1815 <= _1813;
        else
            _1815 <= _372;
    end
    assign _1817 = { _1815,
                     _2921 };
    assign _8166 = 13'b0000000000001;
    assign _8167 = f_sw_cnt + _8166;
    assign _8165 = _8033 ? _1508 : f_sw_cnt;
    assign _8168 = f_sweeping ? _8167 : _8165;
    assign _373 = _8168;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_sw_cnt <= _1508;
        else
            f_sw_cnt <= _373;
    end
    assign f_sw_last = f_sw_cnt == _1817;
    assign _8203 = f_sw_last ? _1493 : _8193;
    assign _8150 = _1773[3:0];
    assign _8152 = _8150 == _2571;
    assign _8171 = _8152 ? _4333 : _1493;
    assign _8172 = _4368 ? _8171 : _1493;
    assign _374 = _8172;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _4525 <= _1493;
        else
            _4525 <= _374;
    end
    assign f_spec_we = _4525 & _1753;
    assign _7999 = _1773[3:0];
    assign _8001 = _7999 == _2601;
    assign _8175 = _8001 ? _4333 : _1493;
    assign _8007 = _1773[3:0];
    assign _8009 = _8007 == _2596;
    assign _8177 = _8009 ? _4333 : _8175;
    assign _8015 = _1773[3:0];
    assign _8017 = _8015 == _2591;
    assign _8179 = _8017 ? _4333 : _8177;
    assign _8023 = _1773[3:0];
    assign _8025 = _8023 == _2586;
    assign _8181 = _8025 ? _4333 : _8179;
    assign _4367 = _1773[4:4];
    assign _4364 = _1773[5:5];
    assign _4365 = ~ _4364;
    assign _4362 = _1687 == _1501;
    assign _4363 = _1686 & _4362;
    assign _4366 = _4363 & _4365;
    assign _4368 = _4366 & _4367;
    assign _8182 = _4368 ? _8181 : _1493;
    assign _375 = _8182;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8197 <= _1493;
        else
            _8197 <= _375;
    end
    assign _2732 = _1773[3:0];
    assign _2734 = _2732 == _2565;
    assign _8185 = _2734 ? _4333 : _1493;
    assign _1788 = _1687 == _3224;
    assign _1789 = _1686 & _1788;
    assign _8186 = _1789 ? _8185 : _1493;
    assign _376 = _8186;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _2160 <= _1493;
        else
            _2160 <= _376;
    end
    assign _8194 = _3271 | _2160;
    assign _8198 = _8194 | _8197;
    assign _8199 = _8198 | f_spec_we;
    assign _8200 = f_sweeping & _8199;
    assign _8205 = _8200 ? _1493 : _8203;
    assign _8032 = ~ f_sweeping;
    assign _8189 = _1703[4:4];
    assign _8188 = _4267 == _2641;
    assign _8190 = _8188 ? _8189 : _1493;
    assign _8191 = _4265 ? _8190 : _1493;
    assign _377 = _8191;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8030 <= _1493;
        else
            _8030 <= _377;
    end
    assign _8031 = _8030 & _1753;
    assign _8033 = _8031 & _8032;
    assign _8193 = _8033 ? _4333 : f_sweeping;
    assign _8206 = f_sweeping ? _8205 : _8193;
    assign _378 = _8206;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_sweeping <= _1493;
        else
            f_sweeping <= _378;
    end
    assign _8220 = f_sweeping ? _8219 : _8212;
    assign _379 = _8220;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            f_image_valid <= _1493;
        else
            f_image_valid <= _379;
    end
    assign _8223 = _1703[0:0];
    assign _4267 = _1773[3:0];
    assign _8222 = _4267 == _2641;
    assign _8224 = _8222 ? _8223 : _1493;
    assign _4263 = _1773[4:4];
    assign _4264 = ~ _4263;
    assign _4260 = _1773[5:5];
    assign _4261 = ~ _4260;
    assign _4258 = _1687 == _1501;
    assign _1685 = ~ _1684;
    assign _1680 = _1674 & _1679;
    assign _1686 = _1680 & _1685;
    assign _4259 = _1686 & _4258;
    assign _4262 = _4259 & _4261;
    assign _4265 = _4262 & _4264;
    assign _8225 = _4265 ? _8224 : _1493;
    assign _380 = _8225;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _3271 <= _1493;
        else
            _3271 <= _380;
    end
    assign _3275 = _3271 & f_image_valid;
    assign _3287 = _3275 & _3286;
    assign _8252 = _3287 ? _1716 : _8250;
    assign _381 = _8252;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _403 <= _3400;
        else
            _403 <= _381;
    end
    assign _1753 = _403 == _3400;
    assign _2875 = ~ _1753;
    assign _382 = _2875;
    assign _8319 = { _382,
                     _129,
                     _127,
                     _120,
                     _8317,
                     _8318,
                     _117,
                     _116 };
    assign _8316 = _1773[3:0];
    always @* begin
        case (_8316)
        0:
            _8333 = _8319;
        1:
            _8333 = _1639;
        2:
            _8333 = _8321;
        3:
            _8333 = _8323;
        4:
            _8333 = _2767;
        5:
            _8333 = _954;
        6:
            _8333 = _8324;
        7:
            _8333 = _8326;
        8:
            _8333 = _8327;
        9:
            _8333 = _8328;
        10:
            _8333 = _8329;
        11:
            _8333 = _8330;
        12:
            _8333 = _8331;
        13:
            _8333 = _8332;
        14:
            _8333 = _5796;
        default:
            _8333 = _5789;
        endcase
    end
    assign _8315 = _1773[4:4];
    assign _8351 = _8315 ? _8350 : _8333;
    assign _8314 = _1773[5:5];
    assign _8374 = _8314 ? _8373 : _8351;
    assign _8312 = _1773[4:4];
    assign _8271 = _1773[15:3];
    assign _8273 = { _8271,
                     _1501 };
    assign _8270 = _1773 + _7946;
    assign _8265 = _1773[2:0];
    assign _8267 = _8265 == _3248;
    assign _8264 = _1687 == _3236;
    assign _8268 = _8264 & _8267;
    assign _8274 = _8268 ? _8273 : _8270;
    assign _8260 = _1773[15:8];
    assign _8261 = { _8260,
                     _1703 };
    assign _8257 = _1773[7:0];
    assign _8258 = { _1703,
                     _8257 };
    assign _8256 = _1677 == _1716;
    assign _8259 = _8256 ? _8258 : _1773;
    assign _8254 = _1677 == _1717;
    assign _8262 = _8254 ? _8261 : _8259;
    assign _8275 = _1679 ? _8274 : _8262;
    assign _8276 = _1674 ? _8275 : _1773;
    assign _383 = _8276;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1773 <= _1619;
        else
            _1773 <= _383;
    end
    assign _8311 = _1773[5:5];
    assign _8313 = _8311 & _8312;
    assign _8404 = _8313 ? _8403 : _8374;
    assign _1687 = _1683[2:0];
    always @* begin
        case (_1687)
        0:
            _8428 = _8404;
        1:
            _8428 = _1725;
        2:
            _8428 = _8411;
        3:
            _8428 = _8421;
        4:
            _8428 = _1725;
        5:
            _8428 = _8424;
        6:
            _8428 = _1725;
        default:
            _8428 = _8427;
        endcase
    end
    assign _385 = mosi;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1699 <= _1493;
        else
            _1699 <= _385;
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1702 <= _1493;
        else
            _1702 <= _1699;
    end
    assign _8277 = _1703[6:0];
    assign _8278 = _1668 ? _8277 : _1696;
    assign _386 = _8278;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1696 <= _1712;
        else
            _1696 <= _386;
    end
    assign _1703 = { _1696,
                     _1702 };
    assign _8284 = _1677 == _3400;
    assign _8285 = _8284 ? _1703 : _1683;
    assign _8286 = _1674 ? _8285 : _1683;
    assign _8288 = _8282 ? _1725 : _8286;
    assign _387 = _8288;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1683 <= _1725;
        else
            _1683 <= _387;
    end
    assign _1684 = _1683[7:7];
    assign _8293 = _1677 + _1716;
    assign _8290 = _1677 == _3425;
    assign _8291 = ~ _8290;
    assign _8294 = _8291 ? _8293 : _1677;
    assign _1673 = _1671 == _3260;
    assign _1674 = _1668 & _1673;
    assign _8295 = _1674 ? _8294 : _1677;
    assign _8297 = _8282 ? _3400 : _8295;
    assign _388 = _8297;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1677 <= _3400;
        else
            _1677 <= _388;
    end
    assign _1679 = _1677 == _3425;
    assign _8309 = _1679 & _1684;
    assign _8429 = _8309 ? _8428 : _1725;
    assign _8306 = _8305[6:0];
    assign _8308 = { _8306,
                     _1493 };
    assign _8299 = _1671 + _3224;
    assign _1667 = ~ _1666;
    assign _1663 = _1656 & _1662;
    assign _1668 = _1663 & _1667;
    assign _8300 = _1668 ? _8299 : _1671;
    assign _8302 = _8282 ? _1501 : _8300;
    assign _389 = _8302;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1671 <= _1501;
        else
            _1671 <= _389;
    end
    assign _4508 = _1671 == _1501;
    assign _8430 = _4508 ? _8429 : _8308;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1666 <= _1493;
        else
            _1666 <= _1662;
    end
    assign _391 = sck;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1659 <= _1493;
        else
            _1659 <= _391;
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1662 <= _1493;
        else
            _1662 <= _1659;
    end
    assign _4501 = ~ _1662;
    assign _4502 = _1656 & _4501;
    assign _4503 = _4502 & _1666;
    assign _8431 = _4503 ? _8430 : _8305;
    assign _8281 = ~ _1655;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8280 <= vdd;
        else
            _8280 <= _1655;
    end
    assign _8282 = _8280 & _8281;
    assign _8435 = _8282 ? _8434 : _8431;
    assign _392 = _8435;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _8305 <= _1725;
        else
            _8305 <= _392;
    end
    assign _8436 = _8305[7:7];
    assign vdd = 1'b1;
    assign _394 = clear;
    assign _396 = clock;
    assign _398 = cs_n;
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1653 <= vdd;
        else
            _1653 <= _398;
    end
    always @(posedge _396 or posedge _394) begin
        if (_394)
            _1655 <= vdd;
        else
            _1655 <= _1653;
    end
    assign _1656 = ~ _1655;
    assign _8437 = _1656 & _8436;
    assign miso = _8437;
    assign irq = _2948;
    assign viol = _2919;
    assign entry = f_in_fetch;
    assign dbg = _2914;
    assign pins_out = _2862;
    assign pins_oe = _2860;
    assign ram_rec_addr = _2761;
    assign ram_rec_re = _2728;
    assign ram_rec_we = _2647;
    assign ram_rec_wdata = _2646;
    assign ram_cov_addr = _1786;
    assign ram_cov_re = _1767;
    assign ram_cov_we = _1764;
    assign ram_cov_wdata = _1748;

endmodule
