module spex_chip (
    ram_cov_rdata,
    pins_hn,
    ram_rec_rdata,
    pins_in,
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
    input [127:0] ram_rec_rdata;
    input [7:0] pins_in;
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

    wire [23:0] _487;
    wire [23:0] _490;
    wire [23:0] _491;
    wire [23:0] _1;
    reg [23:0] _488;
    wire [31:0] _1770;
    wire [11:0] _1764;
    wire _1761;
    wire _1762;
    wire [11:0] _1763;
    wire _1765;
    wire [11:0] _1766;
    wire [11:0] _1767;
    wire [11:0] _1753;
    wire [11:0] _1531;
    wire [11:0] _1528;
    wire [12:0] _1525;
    wire [9:0] _1522;
    wire [12:0] _1523;
    wire [12:0] _1524;
    wire [2:0] _1518;
    reg [2:0] _1498;
    wire [2:0] _2;
    reg [2:0] _1519;
    wire [12:0] _1520;
    wire [12:0] _1505;
    wire [12:0] _1504;
    wire [15:0] _1499;
    wire _1503;
    wire [12:0] _1506;
    wire [12:0] _3;
    reg [12:0] _1515;
    wire _1521;
    wire [12:0] _1526;
    wire [12:0] _1512;
    wire _1527;
    wire [11:0] _1530;
    wire _1510;
    wire [15:0] _1507;
    wire _1508;
    wire _4;
    reg _1511;
    wire [11:0] _1532;
    wire [11:0] _5;
    reg [11:0] _1754;
    wire [11:0] _1535;
    reg [1:0] _1501;
    reg [15:0] _1502;
    wire [15:0] _1533;
    wire _1534;
    wire [11:0] _1537;
    wire [11:0] _6;
    reg [11:0] _1751;
    wire _1755;
    wire _1756;
    wire [11:0] _1757;
    wire [11:0] _1748;
    wire _1758;
    wire [11:0] _1759;
    wire [7:0] _1746;
    wire _1747;
    wire [11:0] _1760;
    wire [7:0] _1744;
    wire [7:0] _1743;
    wire [1:0] _1738;
    wire [1:0] _1737;
    wire _1668;
    wire _1660;
    wire _1669;
    wire _7;
    reg _1736;
    wire [1:0] _1739;
    wire [6:0] _1733;
    wire [8:0] _1740;
    wire [7:0] _1731;
    wire [8:0] _1732;
    wire [8:0] _1741;
    wire _1742;
    wire [7:0] _1745;
    wire [31:0] _1768;
    wire [31:0] _1710;
    wire [23:0] _1722;
    wire [31:0] _1723;
    wire [31:0] _1724;
    wire [31:0] _8;
    reg [31:0] _1711;
    wire [31:0] _1769;
    wire [31:0] _1771;
    wire _1787;
    wire _1788;
    wire _1792;
    wire _1785;
    wire _1780;
    wire _1778;
    wire _1776;
    wire _1775;
    wire _1777;
    wire _1779;
    wire _1781;
    wire f_host_cov_we;
    wire _1790;
    wire _1789;
    wire _1791;
    wire _1793;
    wire [7:0] _12;
    reg [7:0] _1818;
    wire [7:0] _13;
    reg [7:0] _1814;
    wire [7:0] _1806;
    wire [7:0] _1807;
    wire [7:0] _1808;
    wire [7:0] _14;
    reg [7:0] _1799;
    wire [7:0] _1809;
    wire [7:0] _1810;
    wire [7:0] _1811;
    wire [7:0] _1815;
    wire [7:0] _1819;
    wire _2074;
    wire _2073;
    wire _2072;
    wire _2071;
    wire _2070;
    wire _2069;
    wire _2068;
    wire _2066;
    wire _2067;
    wire _2064;
    wire _2065;
    wire _2062;
    wire _2063;
    wire _2060;
    wire _2061;
    wire _2057;
    wire _2058;
    wire _2059;
    wire _2054;
    wire _2055;
    wire _2056;
    wire _2050;
    wire _2051;
    wire _2052;
    wire _2053;
    wire _2046;
    wire _2047;
    wire _2048;
    wire _2049;
    wire _2042;
    wire _2041;
    wire _2043;
    wire _2040;
    wire _2044;
    wire [3:0] _2037;
    wire [3:0] _2033;
    wire [3:0] _2038;
    wire _2039;
    wire _2045;
    wire [15:0] _2075;
    wire [7:0] _2082;
    wire [7:0] _17;
    reg [7:0] _2081;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2435;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2782;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2820;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _2827;
    wire [7:0] _23;
    reg [7:0] _2826;
    wire [7:0] _2849;
    wire [7:0] _24;
    reg [7:0] _2848;
    wire [7:0] _2850;
    wire [7:0] _2851;
    wire [7:0] _2852;
    wire [7:0] _2853;
    wire [15:0] _2854;
    wire [31:0] _2855;
    wire [63:0] _2856;
    wire [127:0] _2857;
    wire _2875;
    wire _2873;
    wire _2859;
    wire _2858;
    wire _2860;
    wire _2861;
    wire _2874;
    wire _2883;
    wire _2877;
    wire _2881;
    wire _2882;
    wire _2884;
    wire _2876;
    wire _2885;
    wire [1:0] _2896;
    wire [7:0] _2897;
    wire [7:0] _2894;
    wire [11:0] _2886;
    wire [11:0] _2887;
    wire [11:0] _28;
    reg [11:0] _2036;
    wire [7:0] _2889;
    wire [7:0] _2888;
    wire [7:0] _2890;
    wire [7:0] _2895;
    wire [7:0] _2898;
    wire [7:0] _3032;
    wire [7:0] _3033;
    wire [7:0] _3034;
    wire [7:0] _3035;
    wire [7:0] _3036;
    wire [3:0] _3087;
    wire [3:0] _3053;
    wire [1:0] _3039;
    wire [3:0] _3043;
    wire [3:0] _3038;
    wire [1:0] _3037;
    reg [3:0] _3088;
    wire _8823;
    wire _8822;
    wire [7:0] _8824;
    wire [7:0] _3149;
    wire [7:0] _36;
    reg [7:0] _3128;
    wire [7:0] _37;
    wire [7:0] _8817;
    wire [4:0] _3364;
    wire _3365;
    wire _3366;
    reg [7:0] _3367;
    wire [4:0] _3358;
    wire _3359;
    wire _3360;
    reg [7:0] _3361;
    wire [4:0] _3352;
    wire _3353;
    wire _3354;
    reg [7:0] _3355;
    wire [4:0] _3346;
    wire _3347;
    wire _3348;
    reg [7:0] _3349;
    wire [4:0] _3340;
    wire _3341;
    wire _3342;
    reg [7:0] _3343;
    wire [4:0] _3334;
    wire _3335;
    wire _3336;
    reg [7:0] _3337;
    wire [4:0] _3328;
    wire _3329;
    wire _3330;
    reg [7:0] _3331;
    wire [4:0] _3322;
    wire _3323;
    wire _3324;
    reg [7:0] _3325;
    wire [4:0] _3316;
    wire _3317;
    wire _3318;
    reg [7:0] _3319;
    wire [4:0] _3310;
    wire _3311;
    wire _3312;
    reg [7:0] _3313;
    wire [4:0] _3304;
    wire _3305;
    wire _3306;
    reg [7:0] _3307;
    wire [4:0] _3298;
    wire _3299;
    wire _3300;
    reg [7:0] _3301;
    wire [4:0] _3292;
    wire _3293;
    wire _3294;
    reg [7:0] _3295;
    wire [4:0] _3286;
    wire _3287;
    wire _3288;
    reg [7:0] _3289;
    wire [4:0] _3280;
    wire _3281;
    wire _3282;
    reg [7:0] _3283;
    wire [4:0] _3274;
    wire _3275;
    wire _3276;
    reg [7:0] _3277;
    wire [4:0] _3268;
    wire _3269;
    wire _3270;
    reg [7:0] _3271;
    wire [4:0] _3262;
    wire _3263;
    wire _3264;
    reg [7:0] _3265;
    wire [4:0] _3256;
    wire _3257;
    wire _3258;
    reg [7:0] _3259;
    wire [4:0] _3250;
    wire _3251;
    wire _3252;
    reg [7:0] _3253;
    wire [4:0] _3244;
    wire _3245;
    wire _3246;
    reg [7:0] _3247;
    wire [4:0] _3238;
    wire _3239;
    wire _3240;
    reg [7:0] _3241;
    wire [4:0] _3232;
    wire _3233;
    wire _3234;
    reg [7:0] _3235;
    wire [4:0] _3226;
    wire _3227;
    wire _3228;
    reg [7:0] _3229;
    wire [4:0] _3220;
    wire _3221;
    wire _3222;
    reg [7:0] _3223;
    wire [4:0] _3214;
    wire _3215;
    wire _3216;
    reg [7:0] _3217;
    wire [4:0] _3208;
    wire _3209;
    wire _3210;
    reg [7:0] _3211;
    wire [4:0] _3202;
    wire _3203;
    wire _3204;
    reg [7:0] _3205;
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
    wire [4:0] _3160;
    wire [4:0] _3161;
    wire [4:0] _3155;
    wire [4:0] _3156;
    wire [4:0] _3162;
    reg [4:0] _3165;
    wire [4:0] _38;
    wire _3179;
    wire _3180;
    reg [7:0] _3181;
    wire [4:0] _3174;
    wire [4:0] _3175;
    wire [4:0] _39;
    reg [4:0] _3159;
    reg [7:0] _3368;
    wire [7:0] _40;
    wire [7:0] _8814;
    wire [7:0] _8808;
    wire [7:0] _8807;
    wire [7:0] _8806;
    wire [7:0] _8805;
    wire [7:0] _8804;
    wire [1:0] _3410;
    wire _3411;
    wire _3412;
    wire [47:0] _3409;
    reg [47:0] _3413;
    wire _3405;
    wire _3406;
    reg [47:0] _3407;
    wire _3399;
    wire _3400;
    reg [47:0] _3401;
    wire [1:0] _3392;
    wire [1:0] _3377;
    wire [1:0] _3378;
    wire [1:0] _41;
    reg [1:0] _3375;
    wire _3393;
    wire _3394;
    reg [47:0] _3395;
    wire [1:0] _3388;
    wire [1:0] _3389;
    wire [1:0] _42;
    reg [1:0] _3386;
    reg [47:0] _3414;
    wire [47:0] _43;
    wire [7:0] _8803;
    wire [2:0] _8802;
    reg [7:0] _8809;
    wire [7:0] _8811;
    wire [7:0] _8800;
    wire [7:0] _8799;
    wire [7:0] _8798;
    wire [31:0] _45;
    wire _3415;
    wire _3416;
    wire [31:0] _3418;
    wire [31:0] _46;
    wire [7:0] _8797;
    wire [1:0] _8796;
    reg [7:0] _8801;
    wire [3:0] _3647;
    wire _3684;
    wire _3685;
    wire _3682;
    wire _3686;
    reg [7:0] _3676;
    wire [7:0] _3667;
    wire [7:0] _3668;
    wire [7:0] _3467;
    wire [7:0] _3465;
    wire [7:0] _3464;
    wire [7:0] _3463;
    wire [7:0] _3462;
    reg [7:0] _3466;
    wire [7:0] _3468;
    wire [7:0] _3469;
    wire [7:0] _3460;
    wire [7:0] _3461;
    wire [7:0] _3470;
    wire [7:0] _3510;
    wire [7:0] _3511;
    wire [7:0] _3513;
    wire [7:0] _3515;
    wire [7:0] _47;
    reg [7:0] f_poe;
    wire [7:0] _3669;
    reg [7:0] _3672;
    wire [7:0] _3662;
    reg _3029;
    wire _3027;
    wire _3026;
    wire _3024;
    wire _3025;
    wire _3023;
    wire _3022;
    wire _3021;
    wire [2:0] _3020;
    reg _3028;
    wire _3019;
    wire _3030;
    reg _3017;
    wire _3015;
    wire _3014;
    wire _3012;
    wire _3013;
    wire _3011;
    wire _3010;
    wire _3009;
    wire [2:0] _3008;
    reg _3016;
    wire _3007;
    wire _3018;
    reg _3005;
    wire _3003;
    wire _3002;
    wire _3000;
    wire _3001;
    wire _2999;
    wire _2998;
    wire _2997;
    wire [2:0] _2996;
    reg _3004;
    wire _2995;
    wire _3006;
    reg _2993;
    wire _2991;
    wire _2990;
    wire _2988;
    wire _2989;
    wire _2987;
    wire _2986;
    wire _2985;
    wire [2:0] _2984;
    reg _2992;
    wire _2983;
    wire _2994;
    reg _2981;
    wire _2979;
    wire _2978;
    wire _2976;
    wire _2977;
    wire _2975;
    wire _2974;
    wire _2973;
    wire [2:0] _2972;
    reg _2980;
    wire _2971;
    wire _2982;
    reg _2969;
    wire _2967;
    wire _2966;
    wire _2964;
    wire _2965;
    wire _2963;
    wire _2962;
    wire _2961;
    wire [2:0] _2960;
    reg _2968;
    wire _2959;
    wire _2970;
    reg _2957;
    wire _2955;
    wire _2954;
    wire _2952;
    wire _2953;
    wire _2951;
    wire _2950;
    wire _2949;
    wire [2:0] _2948;
    reg _2956;
    wire _2947;
    wire _2958;
    wire _3553;
    wire _3550;
    wire _3551;
    wire _3552;
    wire _3554;
    wire _3556;
    wire _48;
    reg _2943;
    wire _2940;
    wire f_lane1_ck;
    wire _3594;
    wire _3591;
    wire _3592;
    wire _3593;
    wire _3595;
    wire _3597;
    wire _49;
    reg _2938;
    wire _2935;
    wire f_lane0_ck;
    reg _2945;
    wire _2933;
    wire _2932;
    wire _2928;
    wire _2929;
    wire _2927;
    wire _2926;
    wire [3:0] _3622;
    wire [7:0] _3624;
    wire [5:0] _3618;
    wire [7:0] _3620;
    wire [6:0] _3614;
    wire [7:0] _3616;
    wire _3613;
    wire [7:0] _3617;
    wire _3612;
    wire [7:0] _3621;
    wire _3611;
    wire [7:0] _3625;
    wire [7:0] _3626;
    wire [3:0] _3505;
    wire [7:0] _3507;
    wire [5:0] _3501;
    wire [7:0] _3503;
    wire [6:0] _3497;
    wire [7:0] _3499;
    wire [7:0] _3494;
    wire [7:0] _3493;
    wire [7:0] _3492;
    reg [7:0] _3496;
    wire _3486;
    wire [7:0] _3500;
    wire _3485;
    wire [7:0] _3504;
    wire _3484;
    wire [7:0] _3508;
    wire _3471;
    wire f_a_tx_en;
    wire [7:0] _3509;
    wire [7:0] _3609;
    wire [7:0] _3605;
    wire [7:0] _3603;
    wire [7:0] _3602;
    wire [7:0] _3601;
    wire [7:0] _3600;
    reg [7:0] _3604;
    wire [7:0] _3606;
    wire [7:0] _3607;
    wire [7:0] _3458;
    wire [7:0] _3456;
    wire [7:0] _3455;
    wire [7:0] _3454;
    wire [7:0] _3453;
    reg [7:0] _3457;
    wire [7:0] f_a_mask;
    wire [7:0] _3598;
    wire [7:0] _3599;
    wire [7:0] _3608;
    wire [7:0] _3610;
    wire [7:0] _3627;
    wire _3450;
    wire f_drive;
    wire _3452;
    wire [7:0] _3628;
    wire [7:0] _3630;
    wire [7:0] _50;
    reg [7:0] f_pout;
    wire _2923;
    wire [23:0] _2918;
    wire [2:0] _2919;
    reg _2934;
    wire [5:0] _3639;
    wire [5:0] _3638;
    wire _3640;
    wire _3641;
    wire [7:0] _3642;
    wire [7:0] _51;
    reg [7:0] _2907;
    wire _2908;
    wire _2946;
    wire [7:0] _3031;
    wire [7:0] _52;
    wire [7:0] _3663;
    reg [7:0] _3666;
    wire [7:0] _3673;
    wire [7:0] _3677;
    wire _3679;
    wire _3680;
    wire [2:0] _3658;
    wire _3659;
    wire _3660;
    wire _3657;
    wire _3661;
    wire _3653;
    wire [5:0] _3651;
    wire _3652;
    wire _3654;
    wire _3650;
    wire _3655;
    wire [3:0] f_trip_now;
    wire [3:0] _3688;
    wire [3:0] _3690;
    wire [3:0] _53;
    reg [3:0] trip_r;
    wire [3:0] _54;
    wire _3694;
    wire _3695;
    wire _3696;
    wire _3698;
    wire _55;
    reg _3693;
    wire _56;
    wire _57;
    wire [7:0] _8790;
    wire [7:0] _8788;
    wire [7:0] _8787;
    wire [7:0] _8786;
    wire [31:0] _4346;
    wire _4344;
    wire [31:0] _4347;
    wire _4336;
    wire [31:0] _4339;
    wire _4328;
    wire [31:0] _4331;
    wire _4320;
    wire [31:0] _4323;
    wire _4312;
    wire [31:0] _4315;
    wire _4304;
    wire [31:0] _4307;
    wire _4296;
    wire [31:0] _4299;
    wire _4288;
    wire [31:0] _4291;
    wire _4280;
    wire [31:0] _4283;
    wire _4272;
    wire [31:0] _4275;
    wire _4264;
    wire [31:0] _4267;
    wire _4256;
    wire [31:0] _4259;
    wire _4248;
    wire [31:0] _4251;
    wire _4240;
    wire [31:0] _4243;
    wire _4232;
    wire [31:0] _4235;
    wire _4224;
    wire [31:0] _4227;
    wire _4216;
    wire [31:0] _4219;
    wire _4208;
    wire [31:0] _4211;
    wire _4200;
    wire [31:0] _4203;
    wire _4192;
    wire [31:0] _4195;
    wire [7:0] _4184;
    wire [2:0] _4167;
    wire [28:0] _3706;
    wire [28:0] _3708;
    wire [28:0] _3709;
    wire [2:0] _3703;
    wire [2:0] _3702;
    wire _3704;
    wire [28:0] _3710;
    wire [28:0] _58;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4164;
    wire [2:0] _3730;
    wire [2:0] _3728;
    wire _3724;
    wire _3725;
    wire _3722;
    wire _3726;
    wire [2:0] _3729;
    wire _3719;
    wire _3720;
    wire _3717;
    wire _3716;
    wire _3718;
    wire _3721;
    wire [2:0] _3731;
    wire _3712;
    wire [2:0] _3732;
    wire [2:0] _59;
    reg [2:0] _3715;
    wire _4155;
    wire [2:0] _4157;
    wire [2:0] _3749;
    wire _3745;
    wire _3746;
    wire _3743;
    wire _3747;
    wire [2:0] _3750;
    wire _3740;
    wire _3741;
    wire _3738;
    wire _3737;
    wire _3739;
    wire _3742;
    wire [2:0] _3752;
    wire _3733;
    wire [2:0] _3753;
    wire [2:0] _60;
    reg [2:0] _3736;
    wire _4152;
    wire [2:0] _4154;
    wire [2:0] _4158;
    wire [2:0] _3770;
    wire _3766;
    wire _3767;
    wire _3764;
    wire _3768;
    wire [2:0] _3771;
    wire _3761;
    wire _3762;
    wire _3759;
    wire _3758;
    wire _3760;
    wire _3763;
    wire [2:0] _3773;
    wire _3754;
    wire [2:0] _3774;
    wire [2:0] _61;
    reg [2:0] _3757;
    wire _4148;
    wire [2:0] _4150;
    wire [2:0] _3791;
    wire _3787;
    wire _3788;
    wire _3785;
    wire _3789;
    wire [2:0] _3792;
    wire _3782;
    wire _3783;
    wire _3780;
    wire _3779;
    wire _3781;
    wire _3784;
    wire [2:0] _3794;
    wire _3775;
    wire [2:0] _3795;
    wire [2:0] _62;
    reg [2:0] _3778;
    wire _4145;
    wire [2:0] _4147;
    wire [2:0] _4151;
    wire [2:0] _4159;
    wire [2:0] _3812;
    wire _3808;
    wire _3809;
    wire _3806;
    wire _3810;
    wire [2:0] _3813;
    wire _3803;
    wire _3804;
    wire _3801;
    wire _3800;
    wire _3802;
    wire _3805;
    wire [2:0] _3815;
    wire _3796;
    wire [2:0] _3816;
    wire [2:0] _63;
    reg [2:0] _3799;
    wire _4140;
    wire [2:0] _4142;
    wire [2:0] _3833;
    wire _3829;
    wire _3830;
    wire _3827;
    wire _3831;
    wire [2:0] _3834;
    wire _3824;
    wire _3825;
    wire _3822;
    wire _3821;
    wire _3823;
    wire _3826;
    wire [2:0] _3836;
    wire _3817;
    wire [2:0] _3837;
    wire [2:0] _64;
    reg [2:0] _3820;
    wire _4137;
    wire [2:0] _4139;
    wire [2:0] _4143;
    wire [2:0] _3854;
    wire _3850;
    wire _3851;
    wire _3848;
    wire _3852;
    wire [2:0] _3855;
    wire _3845;
    wire _3846;
    wire _3843;
    wire _3842;
    wire _3844;
    wire _3847;
    wire [2:0] _3857;
    wire _3838;
    wire [2:0] _3858;
    wire [2:0] _65;
    reg [2:0] _3841;
    wire _4133;
    wire [2:0] _4135;
    wire [2:0] _3875;
    wire _3871;
    wire _3872;
    wire _3869;
    wire _3873;
    wire [2:0] _3876;
    wire _3866;
    wire _3867;
    wire _3864;
    wire _3863;
    wire _3865;
    wire _3868;
    wire [2:0] _3878;
    wire _3859;
    wire [2:0] _3879;
    wire [2:0] _66;
    reg [2:0] _3862;
    wire _4130;
    wire [2:0] _4132;
    wire [2:0] _4136;
    wire [2:0] _4144;
    wire [2:0] _4160;
    wire _4125;
    wire _4124;
    wire _4126;
    wire _4122;
    wire _4121;
    wire _4123;
    wire _4127;
    wire _4118;
    wire _4117;
    wire _4119;
    wire _4115;
    wire _4114;
    wire _4116;
    wire _4120;
    wire _4128;
    wire [2:0] _4161;
    wire [2:0] _3898;
    wire _3894;
    wire _3895;
    wire _3892;
    wire _3896;
    wire [2:0] _3899;
    wire _3889;
    wire _3890;
    wire _3888;
    wire _3891;
    wire [2:0] _3901;
    wire _3882;
    wire [2:0] _3887;
    wire _3880;
    wire [2:0] _3902;
    wire [2:0] _67;
    reg [2:0] _3885;
    wire _4103;
    wire _4102;
    wire _4104;
    wire [2:0] _4106;
    wire [2:0] _3920;
    wire _3916;
    wire _3917;
    wire _3914;
    wire _3918;
    wire [2:0] _3921;
    wire _3911;
    wire _3912;
    wire _3910;
    wire _3913;
    wire [2:0] _3923;
    wire _3904;
    wire [2:0] _3909;
    wire _3903;
    wire [2:0] _3924;
    wire [2:0] _68;
    reg [2:0] _3907;
    wire _4098;
    wire _4097;
    wire _4099;
    wire [2:0] _4101;
    wire _4107;
    wire [2:0] _4108;
    wire [2:0] _3942;
    wire _3938;
    wire _3939;
    wire _3936;
    wire _3940;
    wire [2:0] _3943;
    wire _3933;
    wire _3934;
    wire _3932;
    wire _3935;
    wire [2:0] _3945;
    wire _3926;
    wire [2:0] _3931;
    wire _3925;
    wire [2:0] _3946;
    wire [2:0] _69;
    reg [2:0] _3929;
    wire _4091;
    wire _4090;
    wire _4092;
    wire [2:0] _4094;
    wire [2:0] _3964;
    wire _3960;
    wire _3961;
    wire _3958;
    wire _3962;
    wire [2:0] _3965;
    wire _3955;
    wire _3956;
    wire _3954;
    wire _3957;
    wire [2:0] _3967;
    wire _3948;
    wire [2:0] _3953;
    wire _3947;
    wire [2:0] _3968;
    wire [2:0] _70;
    reg [2:0] _3951;
    wire _4086;
    wire _4085;
    wire _4087;
    wire [2:0] _4089;
    wire _4095;
    wire [2:0] _4096;
    wire _4109;
    wire [2:0] _4110;
    wire [2:0] _3986;
    wire _3982;
    wire _3983;
    wire _3980;
    wire _3984;
    wire [2:0] _3987;
    wire _3977;
    wire _3978;
    wire _3976;
    wire _3979;
    wire [2:0] _3989;
    wire _3970;
    wire [2:0] _3975;
    wire _3969;
    wire [2:0] _3990;
    wire [2:0] _71;
    reg [2:0] _3973;
    wire _4077;
    wire _4076;
    wire _4078;
    wire [2:0] _4080;
    wire [2:0] _4008;
    wire _4004;
    wire _4005;
    wire _4002;
    wire _4006;
    wire [2:0] _4009;
    wire _3999;
    wire _4000;
    wire _3998;
    wire _4001;
    wire [2:0] _4011;
    wire _3992;
    wire [2:0] _3997;
    wire _3991;
    wire [2:0] _4012;
    wire [2:0] _72;
    reg [2:0] _3995;
    wire _4072;
    wire _4071;
    wire _4073;
    wire [2:0] _4075;
    wire _4081;
    wire [2:0] _4082;
    wire [2:0] _4030;
    wire _4026;
    wire _4027;
    wire _4024;
    wire _4028;
    wire [2:0] _4031;
    wire _4021;
    wire _4022;
    wire _4020;
    wire _4023;
    wire [2:0] _4033;
    wire _4014;
    wire [2:0] _4019;
    wire _4013;
    wire [2:0] _4034;
    wire [2:0] _73;
    reg [2:0] _4017;
    wire _4065;
    wire _4064;
    wire _4066;
    wire [2:0] _4068;
    wire [2:0] _4052;
    wire _4048;
    wire _4049;
    wire _4046;
    wire _4050;
    wire [2:0] _4053;
    wire _4043;
    wire _4044;
    wire _4042;
    wire _4045;
    wire [2:0] _4055;
    wire _4036;
    wire [2:0] _4041;
    wire _4035;
    wire [2:0] _4056;
    wire [2:0] _74;
    reg [2:0] _4039;
    wire _4060;
    wire _4059;
    wire _4061;
    wire [2:0] _4063;
    wire _4069;
    wire [2:0] _4070;
    wire _4083;
    wire [2:0] _4084;
    wire _4111;
    wire [2:0] _4112;
    wire [2:0] _4113;
    wire [2:0] _4162;
    wire [2:0] _4057;
    wire _4163;
    wire [28:0] _4166;
    wire [31:0] _4168;
    wire [47:0] _4169;
    reg [47:0] _4172;
    wire [47:0] _75;
    wire [5:0] _4183;
    wire [1:0] _4181;
    reg [1:0] _3042;
    wire [1:0] _4182;
    wire [1:0] _3075;
    wire [1:0] _3077;
    reg [1:0] _3080;
    wire [19:0] _4185;
    wire [31:0] _4187;
    wire [31:0] _4188;
    wire [30:0] _4189;
    wire [31:0] _4191;
    wire [31:0] _4196;
    wire [30:0] _4197;
    wire [31:0] _4199;
    wire [31:0] _4204;
    wire [30:0] _4205;
    wire [31:0] _4207;
    wire [31:0] _4212;
    wire [30:0] _4213;
    wire [31:0] _4215;
    wire [31:0] _4220;
    wire [30:0] _4221;
    wire [31:0] _4223;
    wire [31:0] _4228;
    wire [30:0] _4229;
    wire [31:0] _4231;
    wire [31:0] _4236;
    wire [30:0] _4237;
    wire [31:0] _4239;
    wire [31:0] _4244;
    wire [30:0] _4245;
    wire [31:0] _4247;
    wire [31:0] _4252;
    wire [30:0] _4253;
    wire [31:0] _4255;
    wire [31:0] _4260;
    wire [30:0] _4261;
    wire [31:0] _4263;
    wire [31:0] _4268;
    wire [30:0] _4269;
    wire [31:0] _4271;
    wire [31:0] _4276;
    wire [30:0] _4277;
    wire [31:0] _4279;
    wire [31:0] _4284;
    wire [30:0] _4285;
    wire [31:0] _4287;
    wire [31:0] _4292;
    wire [30:0] _4293;
    wire [31:0] _4295;
    wire [31:0] _4300;
    wire [30:0] _4301;
    wire [31:0] _4303;
    wire [31:0] _4308;
    wire [30:0] _4309;
    wire [31:0] _4311;
    wire [31:0] _4316;
    wire [30:0] _4317;
    wire [31:0] _4319;
    wire [31:0] _4324;
    wire [30:0] _4325;
    wire [31:0] _4327;
    wire [31:0] _4332;
    wire [30:0] _4333;
    wire [31:0] _4335;
    wire [31:0] _4340;
    wire [30:0] _4341;
    wire [31:0] _4343;
    wire [31:0] _4348;
    reg _3093;
    reg _3046;
    wire _4177;
    wire [31:0] _4349;
    reg _4175;
    wire _4176;
    wire [31:0] _4351;
    wire [31:0] _76;
    reg [31:0] _4180;
    wire [31:0] _77;
    wire [7:0] _8785;
    wire [2:0] _8784;
    reg [7:0] _8791;
    wire [7:0] _8782;
    wire [7:0] _8780;
    wire [7:0] _8778;
    wire [7:0] _8776;
    wire [7:0] _8774;
    wire [7:0] _8772;
    wire [7:0] _8770;
    wire [7:0] _8768;
    wire [2:0] _8766;
    reg [7:0] _8783;
    wire _8765;
    wire [7:0] _8792;
    wire [7:0] _78;
    wire [7:0] _8762;
    wire [7:0] _8760;
    wire [15:0] _79;
    wire [7:0] _8759;
    wire [7:0] _80;
    wire [3:0] _8757;
    wire [7:0] _8758;
    wire [7:0] _8755;
    wire [3:0] _8753;
    wire [7:0] _8754;
    wire [23:0] _4355;
    wire [23:0] _81;
    wire [7:0] _8751;
    wire [7:0] _8750;
    wire [7:0] _8749;
    wire [7:0] _8748;
    wire [7:0] _8747;
    wire [7:0] _4388;
    wire _4384;
    wire _4385;
    wire _4376;
    wire _4373;
    wire _4374;
    wire _4370;
    wire _4367;
    wire _4368;
    wire _4369;
    wire _4371;
    wire _4375;
    wire _4377;
    wire _4366;
    wire _4378;
    wire _4379;
    wire _4386;
    wire [7:0] _4389;
    wire [7:0] _4391;
    wire [7:0] _82;
    reg [7:0] _4382;
    wire [7:0] _4427;
    wire _4423;
    wire _4424;
    wire _4415;
    wire _4412;
    wire _4413;
    wire _4409;
    wire _4406;
    wire _4407;
    wire _4408;
    wire _4410;
    wire _4414;
    wire _4416;
    wire _4365;
    wire _4404;
    wire _4405;
    wire _4417;
    wire _4418;
    wire _4425;
    wire [7:0] _4428;
    wire [7:0] _4430;
    wire [7:0] _83;
    reg [7:0] _4421;
    wire [7:0] _4475;
    wire _4471;
    wire _4472;
    wire _4465;
    wire _4466;
    wire _4473;
    wire [7:0] _4476;
    wire [7:0] _4478;
    wire [7:0] _84;
    reg [7:0] _4469;
    wire [7:0] _4488;
    wire _4484;
    wire _4485;
    wire _4486;
    wire [7:0] _4489;
    wire [7:0] _4491;
    wire [7:0] _85;
    reg [7:0] _4482;
    wire [7:0] _4521;
    wire _4517;
    wire _4518;
    wire _4512;
    wire _4519;
    wire [7:0] _4522;
    wire _4502;
    wire _4501;
    wire _4503;
    wire _4504;
    wire _86;
    reg _4358;
    wire [7:0] _4524;
    wire [7:0] _87;
    reg [7:0] _4515;
    wire [39:0] _4525;
    wire [39:0] _88;
    wire [7:0] _8746;
    wire [3:0] _8745;
    reg [7:0] _8763;
    wire [7:0] _8742;
    wire [6:0] _89;
    wire [7:0] _8740;
    wire [7:0] _8739;
    wire [4:0] _8736;
    wire _8734;
    wire [7:0] _8737;
    wire [7:0] _8733;
    wire [7:0] _8732;
    wire [7:0] _8731;
    wire [7:0] _8730;
    wire _4574;
    wire _4579;
    wire _4563;
    wire _4568;
    wire _4580;
    wire _4557;
    wire _4581;
    wire _4586;
    wire _4588;
    wire _90;
    reg _4584;
    wire _91;
    wire _4604;
    wire _4609;
    wire _4611;
    wire _92;
    reg _4607;
    wire _93;
    wire _94;
    wire _95;
    wire [7:0] _8729;
    wire [3:0] _4618;
    wire [3:0] _4617;
    wire _4619;
    wire [7:0] _4620;
    wire [7:0] _4621;
    wire [7:0] _96;
    reg [7:0] _2911;
    wire [3:0] _4623;
    wire [3:0] _4622;
    wire _4624;
    wire [7:0] _4625;
    wire [7:0] _4626;
    wire [7:0] _97;
    reg [7:0] _2914;
    wire [3:0] _4627;
    wire _4629;
    wire [7:0] _4630;
    wire [7:0] _4631;
    wire [7:0] _98;
    reg [7:0] _2917;
    wire [3:0] _8727;
    reg [7:0] _8743;
    wire [7:0] _8725;
    wire [2:0] _4667;
    wire [2:0] _4635;
    wire [2:0] _4637;
    wire [2:0] _4638;
    wire [2:0] _4668;
    wire [2:0] _4670;
    wire [2:0] _4672;
    wire [2:0] _99;
    reg [2:0] _4634;
    wire [7:0] _4715;
    wire [2:0] _4708;
    wire [2:0] _4678;
    wire [2:0] _4679;
    wire [2:0] _4709;
    wire [2:0] _4711;
    wire [2:0] _4713;
    wire [2:0] _100;
    reg [2:0] _4675;
    wire [7:0] _4714;
    wire [15:0] _4716;
    wire [15:0] _101;
    wire [7:0] _8724;
    wire [7:0] _8723;
    wire [7:0] _8722;
    wire [23:0] _4732;
    wire [15:0] _4729;
    wire _4730;
    wire _4727;
    wire _4725;
    wire _4728;
    wire _4731;
    wire [23:0] _4733;
    wire [23:0] _4734;
    wire [23:0] _4735;
    wire [23:0] _102;
    reg [23:0] _4722;
    wire [7:0] _8721;
    wire [31:0] _4736;
    wire [31:0] _4737;
    wire [31:0] _103;
    reg [31:0] ts_reg;
    wire [31:0] _104;
    wire [7:0] _8720;
    wire [5:0] _105;
    wire [7:0] _8719;
    wire [2:0] _4820;
    wire [2:0] _4822;
    wire [2:0] _106;
    reg [2:0] _4819;
    wire [2:0] _107;
    wire _4815;
    wire [2:0] _4805;
    wire [2:0] _4801;
    wire [2:0] _4802;
    wire [2:0] _4806;
    wire [2:0] _4797;
    wire [2:0] _4796;
    wire [2:0] _4798;
    wire [2:0] _4799;
    wire [2:0] _4807;
    wire _4790;
    wire _4783;
    wire _4784;
    wire _4785;
    wire _4786;
    wire _4791;
    wire _4792;
    wire _4776;
    wire _4777;
    wire _4775;
    wire _4778;
    wire _4779;
    wire _4780;
    wire _4772;
    wire _4773;
    wire _4830;
    wire _4832;
    wire [1:0] _4834;
    wire _4827;
    wire _4829;
    wire [1:0] _4836;
    wire [1:0] _4837;
    wire [1:0] _108;
    reg [1:0] _4769;
    wire _4770;
    wire _4771;
    wire _4774;
    wire _4781;
    wire _109;
    reg f_tw_v;
    wire _4763;
    wire _4764;
    wire _110;
    reg _1730;
    wire _4760;
    wire _4759;
    wire _4761;
    wire _4757;
    wire _4754;
    wire _4749;
    wire _4750;
    wire _4751;
    wire _4752;
    wire _4755;
    wire [1:0] _1803;
    wire _1805;
    wire _4840;
    wire _1707;
    wire _1708;
    wire _4841;
    wire _111;
    reg _1774;
    wire _4756;
    wire _4758;
    wire _4762;
    wire _4765;
    wire _4746;
    wire [15:0] _4844;
    wire _4845;
    wire [15:0] _4842;
    wire _4843;
    wire _4846;
    wire _4847;
    wire _4850;
    wire _112;
    reg _4744;
    wire _4741;
    wire _4745;
    wire _4747;
    wire _4766;
    wire _4782;
    wire _4793;
    wire [2:0] _4808;
    wire _4810;
    wire _4811;
    wire _4816;
    wire _4857;
    wire _4853;
    wire _4852;
    wire _4854;
    wire _4855;
    wire _113;
    reg _3645;
    wire _4859;
    wire _114;
    reg _4814;
    wire _115;
    wire _116;
    wire _4510;
    wire [7:0] _4861;
    wire [7:0] _4862;
    wire [7:0] _4864;
    wire [7:0] _117;
    reg [7:0] _1796;
    wire _4871;
    wire _4873;
    wire _483;
    wire _479;
    wire _484;
    wire [23:0] _472;
    wire [23:0] _4867;
    wire [23:0] _4866;
    wire [23:0] _4868;
    wire [23:0] _4869;
    wire [23:0] _118;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _473;
    wire _468;
    wire _474;
    wire _475;
    wire _485;
    wire _4874;
    wire _4876;
    wire _119;
    reg tr_full;
    wire [3:0] _4883;
    wire [3:0] _4882;
    wire _4884;
    wire _4879;
    wire _4880;
    wire _4877;
    wire _4878;
    wire _4881;
    wire _4885;
    wire [7:0] _4886;
    wire [7:0] _120;
    reg [7:0] _462;
    wire [7:0] _463;
    wire _465;
    wire _466;
    wire _4888;
    wire _4890;
    wire _121;
    reg f_tr_first;
    wire _448;
    wire _443;
    wire _444;
    wire _449;
    wire _467;
    wire _4509;
    wire _4511;
    wire [7:0] _122;
    reg [7:0] _1667;
    wire [7:0] _1664;
    wire _4506;
    wire _4507;
    wire _4891;
    wire _4892;
    wire _123;
    reg _1659;
    wire _4893;
    wire _124;
    reg f_tr_on;
    wire _1655;
    wire _1654;
    wire _1656;
    wire _4505;
    wire _4508;
    wire _4894;
    wire _4896;
    wire _4898;
    wire _125;
    reg _3086;
    wire _126;
    wire _4479;
    wire _4903;
    wire _4905;
    wire _127;
    reg _4901;
    wire _128;
    wire _4906;
    wire f_pkt_drop1;
    wire _129;
    wire _4908;
    wire f_pkt_drop0;
    wire _130;
    wire _4915;
    wire _4913;
    wire _4463;
    wire _4456;
    wire _4464;
    wire _4402;
    wire _4398;
    wire _4403;
    wire _4910;
    wire _131;
    wire _4911;
    wire _4912;
    wire _4914;
    wire _4916;
    wire _4918;
    wire _4920;
    wire _132;
    reg _3083;
    wire _133;
    wire [7:0] _8717;
    wire [3:0] _4921;
    wire _4922;
    wire [7:0] _4923;
    wire [7:0] _4924;
    wire [7:0] _134;
    reg [7:0] _2904;
    wire [7:0] _8716;
    wire [7:0] _8714;
    wire _135;
    wire _136;
    wire _137;
    wire _8711;
    wire _138;
    wire _8710;
    wire _3047;
    wire _3048;
    wire _139;
    wire _4933;
    wire _4934;
    wire _4936;
    wire _4927;
    wire _4926;
    wire _4928;
    wire _4929;
    wire _140;
    reg _4932;
    wire _4938;
    wire _4940;
    wire _141;
    reg _3121;
    wire [2:0] _4957;
    wire [2:0] _4955;
    wire [2:0] _4958;
    wire _3382;
    wire [2:0] _4946;
    wire _4948;
    wire _4944;
    wire _4945;
    wire _4949;
    wire _4952;
    wire _142;
    reg _3381;
    wire _3383;
    wire _3370;
    wire _3371;
    wire _3372;
    wire _4953;
    wire [2:0] _4959;
    reg [2:0] _4962;
    wire [2:0] _143;
    wire _3115;
    wire _3116;
    wire [4:0] _4966;
    wire [3:0] _4964;
    wire [3:0] _4963;
    wire _4965;
    wire [4:0] _4967;
    wire [4:0] _4968;
    wire [4:0] _144;
    reg [4:0] _3108;
    wire [5:0] _3109;
    wire _3110;
    wire _3111;
    wire _3105;
    wire _3112;
    wire [5:0] _3095;
    wire [4:0] _4973;
    wire _4972;
    wire [5:0] _4974;
    wire [3:0] _4970;
    wire [3:0] _4969;
    wire _4971;
    wire [5:0] _4975;
    wire [5:0] _4976;
    wire [5:0] _145;
    reg [5:0] _3096;
    wire [4:0] _3097;
    wire _3099;
    wire [4:0] _3101;
    wire [5:0] _3102;
    wire _3103;
    wire _3104;
    wire _3113;
    wire _3117;
    wire _3118;
    wire _3122;
    wire _146;
    wire _4981;
    wire _4983;
    wire _4979;
    wire _4985;
    wire _4986;
    wire _4987;
    wire _4977;
    wire _4988;
    wire _4990;
    wire _147;
    reg _3052;
    wire _148;
    wire [7:0] _8712;
    wire [3:0] _8709;
    reg [7:0] _8726;
    wire _8708;
    wire [7:0] _8744;
    wire _8707;
    wire [7:0] _8764;
    wire _8705;
    wire _8704;
    wire _8706;
    wire [7:0] _8793;
    wire [3:0] _8700;
    wire [1:0] _8698;
    wire [7:0] _8701;
    wire [3:0] _5001;
    wire [3:0] _4996;
    wire _4997;
    wire _4998;
    wire _4999;
    wire [3:0] _5002;
    wire [3:0] _5004;
    wire [3:0] _149;
    reg [3:0] _4995;
    wire [3:0] _150;
    wire _4991;
    wire f_tb_lost;
    wire _8620;
    wire _8621;
    wire _8622;
    wire _8627;
    wire _1653;
    wire _3438;
    wire _3439;
    wire _3440;
    wire [6:0] _3434;
    wire _3435;
    wire [6:0] _3429;
    wire _3430;
    wire _3436;
    wire [7:0] _5011;
    wire [7:0] _5012;
    wire [7:0] _151;
    reg [7:0] _5007;
    wire [7:0] _5019;
    wire [7:0] _5020;
    wire [7:0] _152;
    reg [7:0] _5015;
    wire [7:0] _5027;
    wire [7:0] _5028;
    wire [7:0] _153;
    reg [7:0] _5023;
    wire [7:0] _5035;
    wire [7:0] _5036;
    wire [7:0] _154;
    reg [7:0] _5031;
    wire [31:0] _8609;
    wire [31:0] _8607;
    wire [31:0] _5151;
    wire [30:0] _5149;
    wire [31:0] _5150;
    wire [31:0] _5152;
    wire [30:0] _5146;
    wire [31:0] _5147;
    wire [30:0] _5139;
    wire [31:0] _5140;
    wire [31:0] _5142;
    wire [30:0] _5136;
    wire [31:0] _5137;
    wire [30:0] _5129;
    wire [31:0] _5130;
    wire [31:0] _5132;
    wire [30:0] _5126;
    wire [31:0] _5127;
    wire [30:0] _5119;
    wire [31:0] _5120;
    wire [31:0] _5122;
    wire [30:0] _5116;
    wire [31:0] _5117;
    wire [30:0] _5109;
    wire [31:0] _5110;
    wire [31:0] _5112;
    wire [30:0] _5106;
    wire [31:0] _5107;
    wire [30:0] _5099;
    wire [31:0] _5100;
    wire [31:0] _5102;
    wire [30:0] _5096;
    wire [31:0] _5097;
    wire [30:0] _5089;
    wire [31:0] _5090;
    wire [31:0] _5092;
    wire [30:0] _5086;
    wire [31:0] _5087;
    wire [30:0] _5079;
    wire [31:0] _5080;
    wire [31:0] _5082;
    wire [30:0] _5076;
    wire [31:0] _5077;
    wire [7:0] _5070;
    wire [7:0] _5069;
    wire [7:0] _5068;
    wire [7:0] _5067;
    wire [7:0] _5066;
    wire [7:0] _5065;
    wire [7:0] _5064;
    wire [7:0] _5063;
    wire [7:0] _5062;
    wire [7:0] _5061;
    wire [7:0] _5060;
    wire [7:0] _5059;
    wire [7:0] _5058;
    wire [7:0] _5057;
    wire [7:0] _5056;
    wire [7:0] _5055;
    wire [3:0] _5052;
    wire [3:0] _5054;
    reg [7:0] _5071;
    wire [31:0] _5072;
    wire _5049;
    wire _5050;
    wire [31:0] _5154;
    wire [31:0] _5047;
    wire [31:0] _5155;
    wire [31:0] _155;
    reg [31:0] _5045;
    wire [31:0] _5073;
    wire _5074;
    wire [31:0] _5083;
    wire _5084;
    wire [31:0] _5093;
    wire _5094;
    wire [31:0] _5103;
    wire _5104;
    wire [31:0] _5113;
    wire _5114;
    wire [31:0] _5123;
    wire _5124;
    wire [31:0] _5133;
    wire _5134;
    wire [31:0] _5143;
    wire _5144;
    wire [31:0] _5153;
    wire [31:0] _8608;
    wire f_sw_match;
    wire _8611;
    wire _8613;
    wire _8601;
    wire _8602;
    wire _8604;
    wire _8606;
    wire [12:0] _5158;
    wire [12:0] _5159;
    wire [12:0] _5157;
    wire [12:0] _5160;
    wire [12:0] _156;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8597;
    wire [3:0] _5009;
    wire [3:0] _5008;
    wire _5010;
    wire _5163;
    wire [3:0] _5017;
    wire [3:0] _5016;
    wire _5018;
    wire _5165;
    wire [3:0] _5025;
    wire [3:0] _5024;
    wire _5026;
    wire _5167;
    wire [3:0] _5033;
    wire [3:0] _5032;
    wire _5034;
    wire _5169;
    wire _5170;
    wire _157;
    reg _8591;
    wire _8588;
    wire _8592;
    wire _8593;
    wire _8594;
    wire _8599;
    wire _5041;
    wire [1:0] _8575;
    wire [1:0] _8571;
    wire _8562;
    wire [1:0] _8564;
    wire _8561;
    wire [1:0] _8566;
    wire _8560;
    wire [1:0] _8568;
    wire [1:0] _8569;
    wire [7:0] _1644;
    wire _1646;
    wire _1637;
    wire [15:0] _1632;
    wire _1633;
    wire _1634;
    wire _1631;
    wire _1635;
    wire _1638;
    wire [3:0] _1628;
    wire _1630;
    wire _1639;
    wire _1626;
    wire _1622;
    wire _1623;
    wire _1620;
    wire _1624;
    wire _1627;
    wire _1618;
    wire [15:0] _1613;
    wire _1614;
    wire _1611;
    wire _1615;
    wire _1609;
    wire _1616;
    wire _1619;
    wire [1:0] _1608;
    reg _1640;
    wire _1607;
    wire _1641;
    wire _1600;
    wire _1599;
    wire _1601;
    wire _1602;
    wire _1603;
    wire [3:0] _1597;
    reg _1604;
    wire _1605;
    wire [15:0] _1592;
    wire _1594;
    wire [16:0] _1587;
    wire [15:0] _1582;
    wire [15:0] _1581;
    wire _1579;
    wire _1580;
    wire [15:0] _1583;
    wire [16:0] _1584;
    wire [16:0] _1585;
    reg [16:0] _1588;
    wire _1589;
    wire _1590;
    wire [15:0] _1574;
    wire _1576;
    wire [13:0] _1566;
    wire [16:0] _1567;
    wire [15:0] _1563;
    wire [15:0] _1562;
    wire _1560;
    wire _1561;
    wire [15:0] _1564;
    wire [16:0] _1565;
    wire [16:0] _1568;
    reg [16:0] _1571;
    wire [16:0] _1558;
    wire _1572;
    wire _1573;
    wire _1577;
    wire _1591;
    wire [1:0] _1500;
    reg [15:0] _1555;
    wire _1557;
    wire _1595;
    wire [7:0] _1549;
    wire _1551;
    wire _1552;
    wire _1548;
    wire _1553;
    wire [7:0] _1542;
    wire [7:0] _1540;
    wire [7:0] _1541;
    wire [7:0] _1543;
    wire _1545;
    wire _1546;
    wire _1554;
    wire _1596;
    wire _1606;
    wire _1642;
    wire _1643;
    wire _1647;
    wire f_fire3;
    wire [7:0] _1093;
    wire _1095;
    wire _1081;
    wire _1077;
    wire _1078;
    wire _1075;
    wire _1079;
    wire _1082;
    wire [3:0] _1072;
    wire _1074;
    wire _1083;
    wire _1067;
    wire _1063;
    wire _1064;
    wire _1061;
    wire _1065;
    wire _1068;
    wire _1059;
    wire [15:0] _1054;
    wire _1055;
    wire _1049;
    wire _1056;
    wire _1047;
    wire _1057;
    wire _1060;
    wire [1:0] _1046;
    reg _1084;
    wire _1045;
    wire _1085;
    wire _902;
    wire _901;
    wire _903;
    wire _907;
    wire _908;
    wire [3:0] _899;
    reg _1037;
    wire _1038;
    wire [15:0] _894;
    wire _896;
    wire [15:0] _884;
    wire [15:0] _883;
    wire _881;
    wire _882;
    wire [15:0] _885;
    wire [16:0] _886;
    wire [16:0] _887;
    reg [16:0] _890;
    wire _891;
    wire _892;
    wire [15:0] _876;
    wire _878;
    wire [16:0] _869;
    wire [15:0] _558;
    wire [15:0] _557;
    wire _555;
    wire _556;
    wire [15:0] _559;
    wire [16:0] _560;
    wire [16:0] _870;
    reg [16:0] _873;
    wire [16:0] _548;
    wire _874;
    wire _875;
    wire _879;
    wire _893;
    wire [1:0] _534;
    reg [15:0] _544;
    wire _546;
    wire _897;
    wire [7:0] _528;
    wire _530;
    wire _531;
    wire _518;
    wire _532;
    wire [7:0] _511;
    wire [7:0] _509;
    wire [7:0] _510;
    wire [7:0] _512;
    wire _514;
    wire [127:0] _495;
    wire [2:0] _8540;
    wire [5:0] _5173;
    wire _5172;
    wire [5:0] _5174;
    wire [5:0] _5175;
    wire [5:0] _158;
    reg [5:0] _3428;
    wire [5:0] _5197;
    wire [5:0] _5178;
    wire [3:0] _5176;
    wire _5177;
    wire [5:0] _5179;
    wire [5:0] _5180;
    wire [5:0] _159;
    reg [5:0] _3433;
    wire [5:0] _5184;
    wire [5:0] _160;
    reg [5:0] _5183;
    wire _5187;
    wire [5:0] _5188;
    wire [5:0] _5189;
    wire [5:0] _5198;
    wire _5185;
    wire [5:0] _5199;
    wire [5:0] _5200;
    wire [5:0] _161;
    reg [5:0] _1663;
    wire [5:0] _5193;
    wire [5:0] _5192;
    wire [5:0] _5191;
    wire [5:0] _5190;
    reg [5:0] _5194;
    wire _5195;
    wire _5196;
    wire [2:0] _8536;
    wire _8531;
    wire [2:0] _8533;
    wire [7:0] _3070;
    wire _3072;
    wire _3073;
    wire _3068;
    wire _3069;
    wire f_unexp_now;
    wire _5204;
    wire _5205;
    wire _5207;
    wire _5208;
    wire _5203;
    wire _5201;
    wire _5209;
    wire _162;
    reg _3065;
    wire _3066;
    wire [15:0] _8525;
    wire _8521;
    wire [14:0] _8520;
    wire [15:0] _8522;
    wire [15:0] _8517;
    wire [15:0] _8518;
    wire _8514;
    wire _8515;
    wire _8516;
    wire [15:0] _8519;
    wire _8511;
    wire _8512;
    wire [15:0] _8523;
    wire [2:0] _8364;
    wire [2:0] _8362;
    wire [2:0] _8361;
    wire [2:0] _8360;
    wire [2:0] _8359;
    wire [7:0] _1439;
    wire _1441;
    wire _1432;
    wire _1428;
    wire _1429;
    wire _1426;
    wire _1430;
    wire _1433;
    wire [3:0] _1423;
    wire _1425;
    wire _1434;
    wire _1421;
    wire _1417;
    wire _1418;
    wire _1415;
    wire _1419;
    wire _1422;
    wire _1413;
    wire [15:0] _1408;
    wire _1409;
    wire _1403;
    wire _1410;
    wire _1401;
    wire _1411;
    wire _1414;
    wire [1:0] _1400;
    reg _1435;
    wire _1399;
    wire _1436;
    wire _1392;
    wire _1391;
    wire _1393;
    wire _1394;
    wire _1395;
    wire [3:0] _1389;
    reg _1396;
    wire _1397;
    wire [15:0] _1384;
    wire _1386;
    wire [15:0] _1374;
    wire [15:0] _1373;
    wire _1371;
    wire _1372;
    wire [15:0] _1375;
    wire [16:0] _1376;
    wire [16:0] _1377;
    reg [16:0] _1380;
    wire _1381;
    wire _1382;
    wire [15:0] _1366;
    wire _1368;
    wire [16:0] _1359;
    wire [15:0] _1311;
    wire [15:0] _1310;
    wire _1308;
    wire _1309;
    wire [15:0] _1312;
    wire [16:0] _1313;
    wire [16:0] _1360;
    reg [16:0] _1363;
    wire [16:0] _1306;
    wire _1364;
    wire _1365;
    wire _1369;
    wire _1383;
    wire [1:0] _1302;
    reg [15:0] _1303;
    wire _1305;
    wire _1387;
    wire [7:0] _1296;
    wire _1298;
    wire _1299;
    wire _1295;
    wire _1300;
    wire [7:0] _1289;
    wire [7:0] _1287;
    wire [7:0] _1288;
    wire [7:0] _1290;
    wire _1292;
    wire _1293;
    wire _1301;
    wire _1388;
    wire _1398;
    wire _1437;
    wire _1438;
    wire _1442;
    wire f_fire2;
    wire [1:0] _1446;
    wire _1127;
    wire f_valid3;
    wire [7:0] _1117;
    wire f_valid2;
    wire [7:0] _1111;
    wire [7:0] _1105;
    wire [7:0] _1099;
    wire [7:0] _1100;
    wire [7:0] _1106;
    wire [7:0] _1112;
    wire [7:0] f_relevant;
    wire [7:0] _1119;
    wire _1121;
    wire _1122;
    wire f_amb_now;
    wire _1124;
    wire _1128;
    wire [7:0] _1091;
    wire [7:0] _5214;
    wire [7:0] _5215;
    wire _5211;
    wire [7:0] _5213;
    wire _5210;
    wire [7:0] _5216;
    wire [7:0] _5218;
    wire [7:0] _163;
    reg [7:0] _1090;
    wire [7:0] f_multi_eff;
    wire [7:0] _1282;
    wire _1284;
    wire _1275;
    wire _1271;
    wire _1272;
    wire _1269;
    wire _1273;
    wire _1276;
    wire [15:0] _1069;
    wire _5223;
    wire _5222;
    wire _5224;
    wire _5221;
    wire _5225;
    wire _5220;
    wire _5226;
    wire [14:0] _5219;
    wire [15:0] _5227;
    wire [15:0] _164;
    reg [15:0] _1071;
    wire [3:0] _1266;
    wire _1268;
    wire _1277;
    wire _1264;
    wire _1260;
    wire _1261;
    wire _1258;
    wire _1262;
    wire _1265;
    wire _1256;
    wire [15:0] _1251;
    wire _1252;
    wire _1246;
    wire _1253;
    wire _1244;
    wire _1254;
    wire _1257;
    wire [1:0] _1243;
    reg _1278;
    wire [1:0] _5228;
    wire [1:0] _5229;
    wire [1:0] _165;
    reg [1:0] _1042;
    wire _1044;
    wire _1242;
    wire _1279;
    wire [5:0] _5231;
    wire [5:0] _5230;
    wire _5232;
    wire _5233;
    wire [7:0] _5234;
    wire [7:0] _166;
    reg [7:0] _1031;
    wire [7:0] _1032;
    wire [7:0] _1033;
    wire _1035;
    wire _5238;
    wire _5236;
    wire _5239;
    wire _5241;
    wire _5243;
    wire _167;
    reg _1028;
    wire f_flag15;
    wire [7:0] _5759;
    wire _5760;
    wire [7:0] _5725;
    wire [7:0] _5726;
    wire [15:0] _5727;
    wire [15:0] _5721;
    wire [14:0] _5719;
    wire [15:0] _5720;
    wire [15:0] _5722;
    wire [14:0] _5716;
    wire [15:0] _5717;
    wire [14:0] _5709;
    wire [15:0] _5710;
    wire [15:0] _5712;
    wire [14:0] _5706;
    wire [15:0] _5707;
    wire [14:0] _5699;
    wire [15:0] _5700;
    wire [15:0] _5702;
    wire [14:0] _5696;
    wire [15:0] _5697;
    wire [14:0] _5689;
    wire [15:0] _5690;
    wire [15:0] _5692;
    wire [14:0] _5686;
    wire [15:0] _5687;
    wire [14:0] _5679;
    wire [15:0] _5680;
    wire [15:0] _5682;
    wire [14:0] _5676;
    wire [15:0] _5677;
    wire [14:0] _5669;
    wire [15:0] _5670;
    wire [15:0] _5672;
    wire [14:0] _5666;
    wire [15:0] _5667;
    wire [14:0] _5659;
    wire [15:0] _5660;
    wire [15:0] _5662;
    wire [14:0] _5656;
    wire [15:0] _5657;
    wire [14:0] _5649;
    wire [15:0] _5650;
    wire [15:0] _5652;
    wire [14:0] _5646;
    wire [15:0] _5647;
    wire [15:0] _5642;
    wire [15:0] _5643;
    wire _5644;
    wire [15:0] _5653;
    wire _5654;
    wire [15:0] _5663;
    wire _5664;
    wire [15:0] _5673;
    wire _5674;
    wire [15:0] _5683;
    wire _5684;
    wire [15:0] _5693;
    wire _5694;
    wire [15:0] _5703;
    wire _5704;
    wire [15:0] _5713;
    wire _5714;
    wire [15:0] _5723;
    wire [7:0] _5637;
    wire [6:0] _5634;
    wire [7:0] _5636;
    wire [7:0] _5638;
    wire [6:0] _5631;
    wire [7:0] _5633;
    wire [6:0] _5624;
    wire [7:0] _5626;
    wire [7:0] _5628;
    wire [6:0] _5621;
    wire [7:0] _5623;
    wire [6:0] _5614;
    wire [7:0] _5616;
    wire [7:0] _5618;
    wire [6:0] _5611;
    wire [7:0] _5613;
    wire [6:0] _5604;
    wire [7:0] _5606;
    wire [7:0] _5608;
    wire [6:0] _5601;
    wire [7:0] _5603;
    wire [6:0] _5594;
    wire [7:0] _5596;
    wire [7:0] _5598;
    wire [6:0] _5591;
    wire [7:0] _5593;
    wire [6:0] _5584;
    wire [7:0] _5586;
    wire [7:0] _5588;
    wire [6:0] _5581;
    wire [7:0] _5583;
    wire [6:0] _5574;
    wire [7:0] _5576;
    wire [7:0] _5578;
    wire [6:0] _5571;
    wire [7:0] _5573;
    wire [6:0] _5564;
    wire [7:0] _5566;
    wire [7:0] _5568;
    wire [6:0] _5561;
    wire [7:0] _5563;
    reg [7:0] _5557;
    wire _5265;
    wire [7:0] _5558;
    wire [7:0] _5264;
    wire [7:0] _5559;
    wire _5560;
    wire [7:0] _5569;
    wire _5570;
    wire [7:0] _5579;
    wire _5580;
    wire [7:0] _5589;
    wire _5590;
    wire [7:0] _5599;
    wire _5600;
    wire [7:0] _5609;
    wire _5610;
    wire [7:0] _5619;
    wire _5620;
    wire [7:0] _5629;
    wire _5630;
    wire [7:0] _5639;
    wire [15:0] _5640;
    wire _5258;
    wire [15:0] _5261;
    wire _5731;
    wire [15:0] _5733;
    wire [15:0] _5729;
    wire [15:0] _5734;
    wire [15:0] _168;
    reg [15:0] _4354;
    wire _5750;
    wire _5746;
    wire _5744;
    wire _5745;
    wire _5747;
    wire _5742;
    wire _5748;
    wire _5752;
    wire _5754;
    wire _169;
    reg _5256;
    wire [15:0] _5262;
    reg [15:0] _5728;
    wire _5758;
    wire _5756;
    wire _5761;
    wire _5249;
    reg _5252;
    wire _5248;
    wire _5253;
    wire _5762;
    wire [1:0] _5244;
    wire _5246;
    wire _5247;
    wire _5764;
    wire _170;
    reg _1024;
    wire _5793;
    wire _5794;
    wire _5795;
    wire _5796;
    wire _5798;
    wire _5800;
    wire _171;
    reg _1021;
    wire [2:0] _5804;
    wire [3:0] _5801;
    wire _5803;
    wire [2:0] _5805;
    wire [2:0] _5806;
    wire [2:0] _172;
    reg [2:0] _1014;
    wire [1:0] _1015;
    wire _1017;
    wire _1018;
    wire _1025;
    wire [7:0] _5807;
    wire [7:0] _5809;
    wire [7:0] _173;
    reg [7:0] f_prev_rx;
    wire [7:0] _1006;
    wire [7:0] _1007;
    wire [7:0] _1008;
    wire _1010;
    wire [31:0] _5855;
    wire _5856;
    wire [15:0] _5850;
    wire [15:0] _5851;
    wire [15:0] _5852;
    wire _5854;
    wire _5857;
    wire _5825;
    wire _5826;
    wire _5828;
    wire _5829;
    wire _5830;
    wire _5831;
    wire _5833;
    wire _174;
    reg g_crc_bad;
    wire _5827;
    wire _5844;
    wire [5:0] _5842;
    wire _5843;
    wire _5845;
    wire _5846;
    wire _5847;
    wire _5848;
    wire _5849;
    wire _5837;
    wire _5835;
    wire _5834;
    wire _5836;
    wire _5838;
    wire _175;
    reg g_resid_chk;
    wire _5858;
    wire _5860;
    wire _5862;
    wire _176;
    reg _1002;
    wire f_flag13;
    wire _5866;
    wire _5864;
    wire _5867;
    wire _5869;
    wire _5871;
    wire _177;
    reg _994;
    wire _5900;
    wire _5901;
    wire _5902;
    wire _5903;
    wire _5905;
    wire _5907;
    wire _178;
    reg _991;
    wire _5954;
    wire [15:0] _5948;
    wire [15:0] _5949;
    wire [15:0] _5950;
    wire _5952;
    wire _5955;
    wire _5923;
    wire _5924;
    wire _5926;
    wire _5927;
    wire _5928;
    wire _5929;
    wire _5931;
    wire _179;
    reg g_crc_bad_0;
    wire _5925;
    wire _5942;
    wire _5941;
    wire _5943;
    wire _5944;
    wire _5945;
    wire _5946;
    wire _5947;
    wire _5935;
    wire _5933;
    wire _5932;
    wire _5934;
    wire _5936;
    wire _180;
    reg g_resid_chk_0;
    wire _5956;
    wire _5958;
    wire _5960;
    wire _181;
    reg _988;
    wire [5:0] _5962;
    wire [5:0] _5961;
    wire _5963;
    wire _5964;
    wire [7:0] _5965;
    wire [7:0] _182;
    reg [7:0] _976;
    wire [7:0] _973;
    wire [7:0] _977;
    wire [3:0] _5966;
    wire _5967;
    wire [7:0] _5968;
    wire [7:0] _5969;
    wire [7:0] _183;
    reg [7:0] _968;
    wire [6:0] _969;
    wire [7:0] _970;
    wire _965;
    wire [7:0] _971;
    wire [7:0] _972;
    wire [7:0] _978;
    wire f_match_a;
    wire _961;
    wire _959;
    wire _957;
    wire _955;
    wire _953;
    wire _951;
    wire _949;
    wire _5986;
    wire _5984;
    wire _5987;
    wire _5988;
    wire [7:0] _6064;
    wire [7:0] _6066;
    wire [7:0] _184;
    reg [7:0] _947;
    wire _948;
    wire _950;
    wire _952;
    wire _954;
    wire _956;
    wire _958;
    wire _960;
    wire _962;
    wire _5978;
    wire _5976;
    wire _5975;
    wire _5977;
    wire _5979;
    wire _5972;
    wire _5971;
    wire _5973;
    wire _5980;
    wire _5981;
    wire _5982;
    wire _6068;
    wire _185;
    reg _944;
    wire _963;
    wire _940;
    wire _938;
    wire _936;
    wire _934;
    wire _932;
    wire _930;
    wire _928;
    wire _927;
    wire _929;
    wire _931;
    wire _933;
    wire _935;
    wire _937;
    wire _939;
    wire _941;
    wire _926;
    wire f_flag6;
    wire [5:0] _6107;
    wire [5:0] _6105;
    wire [5:0] _6108;
    wire [5:0] _6101;
    wire [5:0] _6102;
    wire _6097;
    wire _6090;
    wire _6091;
    wire _6079;
    wire _6078;
    wire _6080;
    wire _6073;
    wire _6074;
    wire _6081;
    wire _6070;
    wire _6069;
    wire _6071;
    wire _6072;
    wire _6083;
    wire _186;
    reg _6077;
    wire _6092;
    wire _6089;
    wire _6093;
    wire _6086;
    wire _6087;
    wire _5737;
    wire _5735;
    wire _5736;
    wire _5738;
    reg _5741;
    wire _6084;
    wire _6085;
    wire _6088;
    wire _6094;
    wire _187;
    wire _6098;
    wire _6096;
    wire _6099;
    wire [5:0] _6110;
    reg [5:0] _6113;
    wire [5:0] f_rx_rc;
    wire _3170;
    wire _3171;
    wire _6115;
    wire _4941;
    wire _4942;
    wire _6116;
    wire _6119;
    wire _189;
    reg _3168;
    wire _3172;
    wire _3152;
    wire _3150;
    wire _6126;
    wire _6122;
    wire _6120;
    wire _6121;
    wire _6123;
    wire _6127;
    wire f_rx_push;
    wire _3151;
    wire _3153;
    wire _6103;
    wire [5:0] _6109;
    wire [5:0] _6128;
    reg [5:0] _6131;
    wire [5:0] f_rx_used;
    wire _925;
    wire _921;
    wire [6:0] _6189;
    wire [7:0] _6190;
    wire [3:0] _6185;
    wire [7:0] _6186;
    wire [5:0] _6182;
    wire [7:0] _6183;
    wire [6:0] _6179;
    wire [7:0] _6180;
    wire [1:0] _3490;
    wire _3488;
    wire [1:0] _3491;
    reg [7:0] _6188;
    wire [7:0] _6191;
    wire _6177;
    wire _6176;
    wire _6175;
    wire _6174;
    wire _6173;
    wire _6172;
    wire _6171;
    wire _6170;
    wire [7:0] _6178;
    wire _6147;
    wire _6149;
    wire _6151;
    wire _192;
    reg f_tb_ok;
    wire _5549;
    wire [1:0] _5550;
    wire [3:0] _5551;
    wire [7:0] _5552;
    wire _6164;
    wire _6166;
    wire _6168;
    wire _193;
    reg f_tb_infl;
    wire [7:0] _6169;
    wire [7:0] _194;
    reg [7:0] f_tb_q;
    wire [7:0] _5553;
    wire [7:0] _5542;
    wire [7:0] _5554;
    reg [7:0] _6192;
    wire [7:0] _6193;
    wire [7:0] _195;
    reg [7:0] f_tx_sr;
    wire _917;
    wire [7:0] _6194;
    wire _6198;
    wire [7:0] _6199;
    wire [7:0] _6200;
    wire [7:0] _196;
    reg [7:0] _6196;
    wire [7:0] _6219;
    wire _6205;
    wire [7:0] _6206;
    wire [7:0] _6207;
    wire [7:0] _197;
    reg [7:0] _6203;
    wire _6217;
    wire [7:0] _6220;
    wire [7:0] _6216;
    wire [1:0] _6213;
    wire [1:0] _6211;
    wire [1:0] _6210;
    wire [1:0] _6209;
    wire [1:0] _6208;
    reg [1:0] _6212;
    wire [1:0] _6214;
    reg [7:0] _6221;
    wire [7:0] _6222;
    wire [7:0] _198;
    reg [7:0] _911;
    wire _913;
    wire f_tx_head_mark;
    wire [5:0] _8332;
    wire [5:0] _8330;
    wire [5:0] _8333;
    wire _4364;
    wire _5344;
    wire _5341;
    wire _6228;
    wire _199;
    reg _4789;
    wire _5342;
    wire _4359;
    wire _4360;
    wire _2419;
    wire [2:0] _2413;
    wire _2408;
    wire g_tx_bit;
    wire _2409;
    wire _2410;
    wire _2411;
    wire [2:0] _2414;
    wire _2416;
    wire _2417;
    wire _2379;
    wire _2378;
    wire _2380;
    wire _2418;
    wire _2420;
    reg _2423;
    wire _2370;
    wire _2371;
    wire _2365;
    wire [5:0] _2352;
    wire _2357;
    wire _2358;
    wire [9:0] _2348;
    wire _2350;
    wire _2351;
    wire _2359;
    wire _2325;
    wire _8315;
    wire _8316;
    wire _8317;
    wire [1:0] _8320;
    wire _8308;
    wire _8309;
    wire _8310;
    wire _8311;
    wire [1:0] _8313;
    wire [2:0] _8294;
    wire [2:0] _8291;
    wire _8287;
    wire _8285;
    wire _8286;
    wire _8288;
    wire [2:0] _8292;
    wire _8283;
    wire [2:0] _8295;
    wire _8296;
    wire [2:0] _8277;
    wire _8273;
    wire _8271;
    wire _8272;
    wire _8274;
    wire [2:0] _8278;
    wire _8269;
    wire [2:0] _8280;
    wire _8281;
    wire _8297;
    wire _8298;
    wire _8299;
    wire _8265;
    wire _8263;
    wire _8266;
    wire [15:0] _8258;
    wire _8259;
    wire _8256;
    wire _8260;
    wire _8254;
    wire _8252;
    wire _8253;
    wire _8255;
    wire _8261;
    wire _8267;
    wire _8300;
    wire [1:0] _8302;
    wire [1:0] _8304;
    wire [1:0] _8248;
    wire _8242;
    wire [1:0] _8244;
    wire [1:0] _8246;
    wire [1:0] _8249;
    wire _6260;
    wire _6261;
    wire _200;
    reg _6231;
    wire _6273;
    wire _6271;
    wire _6272;
    reg _6274;
    wire _6275;
    wire _6276;
    wire _6268;
    wire _6265;
    wire _6262;
    wire _6263;
    wire _6266;
    wire _6267;
    wire _6269;
    wire _6277;
    wire _6279;
    wire _6281;
    wire _6283;
    wire _6285;
    wire _201;
    reg f_lane0_out;
    wire _3568;
    wire _3569;
    wire _3564;
    wire _3565;
    wire _3561;
    wire _3559;
    wire _8216;
    wire _8217;
    wire _8218;
    wire [1:0] _8221;
    wire _8209;
    wire _8210;
    wire _8211;
    wire _8212;
    wire [1:0] _8214;
    wire [2:0] _8195;
    wire [2:0] _8192;
    wire _8188;
    wire _8186;
    wire _8187;
    wire _8189;
    wire [2:0] _8193;
    wire _8184;
    wire [2:0] _8196;
    wire _8197;
    wire [2:0] _8178;
    wire _8174;
    wire _8172;
    wire _8173;
    wire _8175;
    wire [2:0] _8179;
    wire _8170;
    wire [2:0] _8181;
    wire _8182;
    wire _8198;
    wire _8199;
    wire _8200;
    wire _8166;
    wire _8164;
    wire _8167;
    wire [15:0] _8159;
    wire _8160;
    wire _8157;
    wire _8161;
    wire _8155;
    wire _8153;
    wire _8154;
    wire _8156;
    wire _8162;
    wire _8168;
    wire _8201;
    wire [1:0] _8203;
    wire [1:0] _8205;
    wire [1:0] _8149;
    wire _8143;
    wire [1:0] _8145;
    wire [1:0] _8147;
    wire [1:0] _8150;
    wire [1:0] _8152;
    wire _2616;
    wire _2613;
    wire [13:0] _2604;
    wire [15:0] _2605;
    wire [14:0] _2601;
    wire [15:0] _2602;
    wire [15:0] _2606;
    wire [14:0] _2598;
    wire [15:0] _2599;
    wire _2596;
    wire [15:0] _2607;
    reg [15:0] _2610;
    wire _2611;
    wire _2595;
    wire _2612;
    wire _2614;
    wire _2617;
    wire _8099;
    wire _8097;
    wire _8095;
    wire _8096;
    wire _8098;
    wire _8100;
    wire _8093;
    wire _8094;
    wire _8101;
    wire _8102;
    wire _4704;
    wire _4705;
    wire [2:0] _2664;
    wire [2:0] _8072;
    wire [2:0] _8073;
    wire [2:0] _8068;
    wire _8064;
    wire _8062;
    wire _8063;
    wire _8065;
    wire [2:0] _8069;
    wire _8060;
    wire [2:0] _8074;
    wire [2:0] _8075;
    wire [2:0] _8054;
    wire [2:0] _8055;
    wire [2:0] _8050;
    wire _8046;
    wire _8044;
    wire _8045;
    wire _8047;
    wire [2:0] _8051;
    wire _8042;
    wire [2:0] _8056;
    wire [2:0] _8057;
    wire _2733;
    wire _8027;
    wire _1966;
    wire _1860;
    wire _7630;
    wire _4590;
    wire _2302;
    wire _2301;
    wire _2300;
    wire _2299;
    wire _2298;
    wire _2297;
    wire _2296;
    wire _3548;
    wire _3541;
    wire _6520;
    wire _6317;
    wire _6318;
    wire _202;
    reg _6288;
    wire _6507;
    wire _6505;
    wire _6506;
    wire _6321;
    wire _6319;
    wire _6320;
    wire _6322;
    wire _6324;
    wire _203;
    reg g_last;
    wire _4702;
    wire _4699;
    wire _4703;
    wire _6313;
    wire _6312;
    wire _6311;
    wire _6310;
    wire _6309;
    wire _6308;
    wire _6307;
    wire _6303;
    wire _6302;
    wire _6301;
    wire _6300;
    wire _6299;
    wire _6298;
    wire _6297;
    wire _6296;
    wire [7:0] _6304;
    wire [7:0] _6305;
    wire _6306;
    reg _6314;
    wire _5823;
    wire _6335;
    wire _6336;
    wire [4:0] _6331;
    wire _6333;
    wire _6328;
    wire _6330;
    wire _6334;
    wire _6337;
    wire [7:0] _6338;
    wire [7:0] _6339;
    wire [7:0] _204;
    reg [7:0] _6327;
    wire _6350;
    wire _6351;
    wire [4:0] _6346;
    wire _6348;
    wire _6343;
    wire _6345;
    wire _6349;
    wire _6352;
    wire [7:0] _6353;
    wire [7:0] _6354;
    wire [7:0] _205;
    reg [7:0] _6342;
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
    wire [7:0] _206;
    reg [7:0] _6357;
    wire _6380;
    wire _6381;
    wire [4:0] _6376;
    wire _6378;
    wire _6373;
    wire _6375;
    wire _6379;
    wire _6382;
    wire [7:0] _6383;
    wire [7:0] _6384;
    wire [7:0] _207;
    reg [7:0] _6372;
    wire [31:0] _6492;
    wire [30:0] _6485;
    wire [31:0] _6487;
    wire _6478;
    wire _6479;
    wire [31:0] _6481;
    wire [30:0] _6475;
    wire [31:0] _6477;
    wire [31:0] _6482;
    wire [5:0] _6467;
    wire _6472;
    wire _6473;
    wire [9:0] _6462;
    wire _6464;
    wire _6465;
    wire _6461;
    wire _6466;
    wire _6474;
    wire [31:0] _6483;
    wire [31:0] _6484;
    wire [31:0] _6488;
    wire [31:0] _6489;
    wire [31:0] _6490;
    wire _6395;
    wire _6396;
    wire [4:0] _6391;
    wire _6393;
    wire _6388;
    wire _6390;
    wire _6394;
    wire _6397;
    wire [7:0] _6398;
    wire [7:0] _6399;
    wire [7:0] _208;
    reg [7:0] _6387;
    wire _6410;
    wire _6411;
    wire [4:0] _6406;
    wire _6408;
    wire _6403;
    wire _6405;
    wire _6409;
    wire _6412;
    wire [7:0] _6413;
    wire [7:0] _6414;
    wire [7:0] _209;
    reg [7:0] _6402;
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
    wire [7:0] _210;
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
    wire [7:0] _211;
    reg [7:0] _6432;
    wire [31:0] _6454;
    wire _6451;
    wire _6452;
    wire [31:0] _6455;
    wire [30:0] _6448;
    wire [31:0] _6450;
    wire [31:0] _6456;
    wire [30:0] _6445;
    wire [31:0] _6447;
    wire [31:0] _6457;
    wire [31:0] _6458;
    wire [31:0] _6459;
    wire [31:0] _6460;
    wire [31:0] _6491;
    wire [31:0] _6493;
    wire [31:0] _6495;
    wire [31:0] _212;
    reg [31:0] g_crc;
    wire _5822;
    wire _5824;
    wire _6315;
    wire _6316;
    reg _6508;
    wire _6509;
    wire _6510;
    wire _2649;
    wire _2648;
    wire _2647;
    wire _2646;
    wire _2645;
    wire _2644;
    wire _2643;
    wire _2642;
    wire [2:0] _2641;
    reg f_samp1;
    wire _2638;
    wire _2639;
    reg _2635;
    wire _2636;
    wire _2628;
    wire _2627;
    wire _2626;
    wire _2625;
    wire _2624;
    wire _2623;
    wire _2622;
    wire _2621;
    wire [2:0] _2620;
    reg _2629;
    reg _2632;
    wire _2637;
    wire _2619;
    wire _2640;
    wire _2651;
    wire _2740;
    wire _2737;
    wire _2736;
    wire _2738;
    wire _2741;
    wire _2742;
    wire _2735;
    wire _2743;
    wire _2744;
    wire _6502;
    wire _6499;
    wire _6496;
    wire _6497;
    wire _6500;
    wire _6501;
    wire _6503;
    wire _6511;
    wire _6513;
    wire _6515;
    wire _6517;
    wire _6519;
    wire _213;
    reg f_lane1_out;
    wire _3527;
    wire _3528;
    wire _3523;
    wire _3524;
    wire _3520;
    wire _3518;
    wire _3516;
    wire _3517;
    wire _3519;
    wire _3521;
    wire _3525;
    wire _3526;
    wire _3529;
    wire _3530;
    wire _3531;
    wire _3535;
    wire _6522;
    wire _214;
    reg g_ck_slot;
    wire _3539;
    wire _3537;
    wire _3536;
    wire _3538;
    wire _3540;
    wire _3542;
    wire _3546;
    wire _3547;
    wire f_strobe1;
    wire _3589;
    wire _2266;
    wire _2263;
    wire [13:0] _2254;
    wire [15:0] _2255;
    wire [14:0] _2251;
    wire [15:0] _2252;
    wire [15:0] _2256;
    wire [14:0] _2248;
    wire [15:0] _2249;
    wire _2246;
    wire [15:0] _2257;
    reg [15:0] _2260;
    wire _2261;
    wire _2245;
    wire _2262;
    wire _2264;
    wire _2267;
    wire _2126;
    wire _2268;
    wire _2305;
    wire _3582;
    wire _6523;
    wire _3571;
    wire _3572;
    wire _3576;
    wire _6525;
    wire _215;
    reg g_ck_slot_0;
    wire _3580;
    wire _3578;
    wire _3577;
    wire _3579;
    wire _3581;
    wire _3583;
    wire _3587;
    wire _3588;
    wire f_strobe0;
    wire _6526;
    wire _216;
    wire [6:0] _6540;
    wire [7:0] _6541;
    wire _6535;
    wire _6536;
    wire _6537;
    wire _6531;
    wire _6532;
    wire _6533;
    wire _6538;
    wire _6528;
    wire _6529;
    wire _6539;
    wire _217;
    wire [7:0] _6543;
    wire [7:0] _218;
    reg [7:0] f_strobes;
    wire _2295;
    wire [2:0] _2291;
    reg f_samp0;
    wire _2288;
    wire _2289;
    reg _2285;
    wire _2286;
    wire _2278;
    wire _2277;
    wire _2276;
    wire _2275;
    wire _2274;
    wire _2273;
    wire _2272;
    wire _2271;
    wire [2:0] _2270;
    reg _2279;
    reg _2282;
    wire _2287;
    wire _2269;
    wire _2290;
    wire _2304;
    wire _2393;
    wire _2390;
    wire _2389;
    wire _2391;
    wire _2394;
    wire _2395;
    wire _7520;
    wire _7518;
    wire _7516;
    wire _7517;
    wire _7519;
    wire _7521;
    wire _7514;
    wire _7515;
    wire _7522;
    wire _7523;
    wire _4663;
    wire _4664;
    wire [2:0] _2317;
    wire [2:0] _7493;
    wire [2:0] _7494;
    wire [2:0] _7489;
    wire _7485;
    wire _7483;
    wire _7484;
    wire _7486;
    wire [2:0] _7490;
    wire _7481;
    wire [2:0] _7495;
    wire [2:0] _7496;
    wire [2:0] _7475;
    wire [2:0] _7476;
    wire [2:0] _7471;
    wire _6546;
    wire _6544;
    wire _6545;
    wire _6547;
    wire _6549;
    wire _219;
    reg g_last_0;
    wire _4661;
    wire _4658;
    wire _4662;
    wire _6256;
    wire _6255;
    wire _6254;
    wire _6253;
    wire _6252;
    wire _6251;
    wire _6250;
    wire _6246;
    wire _6245;
    wire _6244;
    wire _6243;
    wire _6242;
    wire _6241;
    wire _6240;
    wire _6558;
    wire _6560;
    wire _6562;
    wire _220;
    reg _1859;
    wire [7:0] _6566;
    wire [7:0] _221;
    reg [7:0] _6565;
    wire [7:0] _222;
    wire _5536;
    wire _5537;
    wire [8:0] _5534;
    reg [8:0] _5538;
    wire _5530;
    wire _5531;
    reg [8:0] _5532;
    wire _5524;
    wire _5525;
    reg [8:0] _5526;
    wire _5518;
    wire _5519;
    reg [8:0] _5520;
    wire _5512;
    wire _5513;
    reg [8:0] _5514;
    wire _5506;
    wire _5507;
    reg [8:0] _5508;
    wire _5500;
    wire _5501;
    reg [8:0] _5502;
    wire _5494;
    wire _5495;
    reg [8:0] _5496;
    wire _5488;
    wire _5489;
    reg [8:0] _5490;
    wire _5482;
    wire _5483;
    reg [8:0] _5484;
    wire _5476;
    wire _5477;
    reg [8:0] _5478;
    wire _5470;
    wire _5471;
    reg [8:0] _5472;
    wire _5464;
    wire _5465;
    reg [8:0] _5466;
    wire _5458;
    wire _5459;
    reg [8:0] _5460;
    wire _5452;
    wire _5453;
    reg [8:0] _5454;
    wire _5446;
    wire _5447;
    reg [8:0] _5448;
    wire _5440;
    wire _5441;
    reg [8:0] _5442;
    wire _5434;
    wire _5435;
    reg [8:0] _5436;
    wire _5428;
    wire _5429;
    reg [8:0] _5430;
    wire _5422;
    wire _5423;
    reg [8:0] _5424;
    wire _5416;
    wire _5417;
    reg [8:0] _5418;
    wire _5410;
    wire _5411;
    reg [8:0] _5412;
    wire _5404;
    wire _5405;
    reg [8:0] _5406;
    wire _5398;
    wire _5399;
    reg [8:0] _5400;
    wire _5392;
    wire _5393;
    reg [8:0] _5394;
    wire _5386;
    wire _5387;
    reg [8:0] _5388;
    wire _5380;
    wire _5381;
    reg [8:0] _5382;
    wire _5374;
    wire _5375;
    reg [8:0] _5376;
    wire _5368;
    wire _5369;
    reg [8:0] _5370;
    wire _5362;
    wire _5363;
    reg [8:0] _5364;
    wire _5356;
    wire _5357;
    reg [8:0] _5358;
    wire [4:0] _6568;
    wire [4:0] _6569;
    wire [4:0] _223;
    reg [4:0] _5348;
    wire _5350;
    wire _5351;
    wire [7:0] _6577;
    wire [7:0] _6575;
    wire [7:0] _6578;
    wire [7:0] _224;
    reg [7:0] _6574;
    wire [6:0] _6757;
    wire [7:0] _6758;
    wire [6:0] _6755;
    wire [7:0] _6756;
    wire _6289;
    wire [7:0] _6759;
    wire [7:0] _6760;
    wire [7:0] _6761;
    wire [7:0] _6762;
    wire [7:0] _6763;
    wire [7:0] _3147;
    wire [7:0] _3146;
    wire [7:0] _3145;
    wire [7:0] _3144;
    wire [7:0] _3143;
    wire [7:0] _3142;
    wire [7:0] _3141;
    wire [7:0] _3140;
    wire [7:0] _3139;
    wire [7:0] _3138;
    wire [7:0] _3137;
    wire [7:0] _3136;
    wire [7:0] _3135;
    wire [7:0] _3134;
    wire [7:0] _3133;
    wire [7:0] _3132;
    wire [11:0] _2030;
    wire [11:0] _6579;
    wire [11:0] _6580;
    wire [11:0] _225;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2031;
    wire [11:0] _2024;
    wire [11:0] _6581;
    wire [11:0] _6582;
    wire [11:0] _226;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2025;
    wire [11:0] _6583;
    wire [11:0] _227;
    reg [11:0] f_tb_wa;
    wire [11:0] _2019;
    wire _2844;
    wire [11:0] _6608;
    wire [11:0] _6609;
    wire [11:0] _6610;
    wire [11:0] _6611;
    wire [11:0] _6597;
    wire [11:0] _6598;
    wire [11:0] _6612;
    wire [11:0] _228;
    reg [11:0] _6593;
    wire [11:0] _6616;
    wire [11:0] _6617;
    wire [3:0] _6594;
    wire [11:0] _6595;
    wire [11:0] _6613;
    wire [11:0] _6614;
    wire [11:0] _6615;
    wire [11:0] _6618;
    wire [11:0] _229;
    reg [11:0] _2836;
    wire [12:0] _2837;
    wire _2838;
    wire _2839;
    wire _6624;
    wire _6625;
    wire _6620;
    wire _6622;
    wire _6626;
    wire _230;
    reg _2833;
    wire _6627;
    wire _231;
    reg _2872;
    wire _6628;
    wire _6629;
    wire _232;
    reg _3125;
    wire _2864;
    wire _2862;
    wire _2863;
    wire _2865;
    wire f_pkt_gh;
    wire _6632;
    wire _6634;
    wire _6636;
    wire _233;
    reg f_pkt_host_v;
    wire _6637;
    wire _234;
    wire _2840;
    wire _2841;
    wire _2842;
    wire _6641;
    wire _6642;
    wire _6639;
    wire _6643;
    wire _235;
    reg _6605;
    wire _6606;
    wire _6601;
    wire _6599;
    wire _6602;
    wire _6607;
    wire _6650;
    wire _6651;
    wire _2822;
    wire _2823;
    wire _6646;
    wire _6589;
    wire _6585;
    wire _6586;
    wire _6587;
    wire _6590;
    wire _6648;
    wire _6652;
    wire _236;
    reg _2830;
    wire _2843;
    wire _2845;
    wire [11:0] _6653;
    wire [11:0] _237;
    reg [11:0] _1977;
    wire _2878;
    wire _2879;
    wire f_tb_rd;
    wire _6655;
    wire _6657;
    wire _6158;
    wire [1:0] f_policy;
    wire _6156;
    wire _6159;
    wire _6160;
    wire _6152;
    wire _6153;
    wire _6154;
    wire _6161;
    wire _6162;
    wire _6659;
    wire _6660;
    wire _238;
    reg f_tb_rv;
    wire _6741;
    wire _1957;
    wire _1958;
    wire [12:0] _1952;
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
    wire [7:0] _239;
    reg [7:0] _1949;
    wire _6680;
    wire _6681;
    wire [4:0] _6676;
    wire _6678;
    wire _6673;
    wire _6675;
    wire _6679;
    wire _6682;
    wire [7:0] _6683;
    wire [7:0] _6684;
    wire [7:0] _240;
    reg [7:0] _1945;
    wire [3:0] _1946;
    wire [11:0] _1950;
    wire [12:0] _1951;
    wire [12:0] f_pkt_addr1;
    wire _1954;
    wire _1955;
    wire _6692;
    wire _6693;
    wire [4:0] _6688;
    wire _6690;
    wire _6685;
    wire _6687;
    wire _6691;
    wire _6694;
    wire [7:0] _6695;
    wire [7:0] _6696;
    wire [7:0] _241;
    reg [7:0] _1940;
    wire [3:0] _1937;
    wire [11:0] _1941;
    wire [11:0] _6710;
    wire [11:0] _6707;
    wire _6705;
    wire [11:0] _6708;
    wire _1961;
    wire _1965;
    wire f_pkt_wr1;
    wire _6698;
    wire _6700;
    wire _6702;
    wire _242;
    reg f_pkt_wv1;
    wire _2774;
    wire _2776;
    wire _2772;
    wire f_pkt_push1;
    wire _2777;
    wire f_pkt_acc1;
    wire [11:0] _6711;
    wire [11:0] _6713;
    wire [11:0] _243;
    reg [11:0] _1936;
    wire _1942;
    wire _1956;
    wire _1959;
    wire _1932;
    wire _1927;
    wire _6721;
    wire _6723;
    wire _244;
    reg _1916;
    wire _1912;
    wire _1913;
    wire _1917;
    wire _1923;
    wire _1928;
    wire _1933;
    wire f_pkt_tx_req1;
    wire _2811;
    wire _2812;
    wire _2808;
    wire _2809;
    wire _2810;
    wire _2813;
    wire f_tb_wr;
    wire _2807;
    wire _2815;
    wire _2009;
    wire _2010;
    wire [3:0] _2005;
    wire _2006;
    wire _2007;
    wire [3:0] _2002;
    wire _2003;
    wire _2004;
    wire _2000;
    wire _2001;
    wire _1997;
    wire _1998;
    wire _1994;
    wire _1995;
    wire [3:0] _1989;
    wire _1991;
    wire _1992;
    wire [10:0] _2012;
    wire [10:0] _1984;
    wire [2:0] _6726;
    wire [10:0] _6727;
    wire [10:0] _6724;
    wire [10:0] _6725;
    wire [10:0] _6728;
    wire [10:0] _6730;
    wire [1:0] _6136;
    wire _6138;
    wire f_tb_addr;
    wire [1:0] _6132;
    wire _6134;
    wire f_tb_home;
    wire _6140;
    wire _6141;
    wire _6142;
    wire [10:0] _6731;
    wire [10:0] _6733;
    wire [10:0] _245;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2013;
    wire [11:0] _2014;
    wire _6737;
    wire _6735;
    wire _6736;
    wire _6738;
    wire [7:0] _6739;
    wire [7:0] _246;
    reg [7:0] _1980;
    wire [11:0] _1982;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2803;
    wire _2804;
    wire _2805;
    wire _2800;
    wire _2801;
    wire _2802;
    wire _2806;
    wire f_tb_acc;
    wire _6743;
    wire _6745;
    wire _247;
    reg f_tb_wv;
    wire _1974;
    wire [11:0] _2020;
    wire [11:0] _2026;
    wire [11:0] _2032;
    wire [3:0] _6746;
    wire [3:0] _248;
    reg [3:0] _3131;
    reg [7:0] _3148;
    wire [7:0] _6750;
    wire [7:0] _249;
    reg [7:0] _6749;
    wire [7:0] _250;
    wire _6290;
    wire _6291;
    wire [7:0] _6292;
    wire [7:0] _6294;
    wire [7:0] _6295;
    wire [7:0] _6751;
    wire [7:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6754;
    wire [7:0] _6764;
    wire [7:0] _251;
    reg [7:0] g_byte;
    wire [7:0] _6910;
    wire [7:0] _6772;
    wire [7:0] _6770;
    wire [7:0] _6773;
    wire [7:0] _6774;
    wire [7:0] _252;
    reg [7:0] _6769;
    wire _5318;
    wire [7:0] _5320;
    wire _5316;
    wire [7:0] _5317;
    wire [7:0] _5321;
    wire [1:0] _5311;
    wire [7:0] _5313;
    wire [1:0] _5309;
    wire [7:0] _5310;
    wire [7:0] _5314;
    wire [2:0] _5304;
    wire [7:0] _5306;
    wire [2:0] _5302;
    wire [7:0] _5303;
    wire [7:0] _5307;
    wire [3:0] _5297;
    wire [7:0] _5299;
    wire [3:0] _5295;
    wire [7:0] _5296;
    wire [7:0] _5300;
    wire [4:0] _5290;
    wire [7:0] _5292;
    wire [4:0] _5288;
    wire [7:0] _5289;
    wire [7:0] _5293;
    wire [5:0] _5283;
    wire [7:0] _5285;
    wire [5:0] _5281;
    wire [7:0] _5282;
    wire [7:0] _5286;
    wire [6:0] _5276;
    wire [7:0] _5278;
    wire [6:0] _5274;
    wire [7:0] _5275;
    wire [7:0] _5279;
    wire _6778;
    wire _6780;
    wire _6776;
    wire _6782;
    wire _6783;
    wire _253;
    reg f_rx_msb;
    wire [7:0] _5272;
    wire [2:0] _5267;
    wire [2:0] _5268;
    reg [7:0] _5322;
    wire [3:0] _6801;
    wire [3:0] _6800;
    wire [7:0] _6802;
    wire [1:0] _6798;
    wire [5:0] _6797;
    wire [7:0] _6799;
    wire _6795;
    wire [6:0] _6794;
    wire [7:0] _6796;
    reg [7:0] _6803;
    wire [3:0] _6791;
    wire [3:0] _6790;
    wire [7:0] _6792;
    wire [5:0] _6788;
    wire [1:0] _6787;
    wire [7:0] _6789;
    wire [6:0] _6785;
    reg [7:0] _6062;
    wire [3:0] _6042;
    wire [7:0] _6043;
    wire [5:0] _6038;
    wire [7:0] _6039;
    wire [6:0] _6034;
    wire [7:0] _6035;
    wire _6028;
    wire [1:0] _6029;
    wire [3:0] _6030;
    wire [7:0] _6031;
    wire [7:0] _6032;
    wire _6027;
    wire [7:0] _6036;
    wire _6026;
    wire [7:0] _6040;
    wire _6025;
    wire [7:0] _6044;
    wire [7:0] _6063;
    wire _6784;
    wire [7:0] _6786;
    reg [7:0] _6793;
    reg [7:0] _6804;
    wire [7:0] _6805;
    wire [7:0] _254;
    reg [7:0] f_rx_sr;
    wire [7:0] _5323;
    reg [7:0] f_eng_d;
    wire _6771;
    wire _6900;
    wire _6765;
    wire _6766;
    wire _6898;
    wire [3:0] _6887;
    wire [1:0] _6055;
    wire [4:0] _6815;
    wire [3:0] _6811;
    wire _6813;
    wire _6808;
    wire _6809;
    wire _6806;
    wire _6807;
    wire _6810;
    wire _6814;
    wire [4:0] _6816;
    wire [4:0] _255;
    reg [4:0] _6051;
    wire [2:0] _6052;
    wire [2:0] _6024;
    wire _6053;
    wire [1:0] _6056;
    wire [4:0] _6022;
    wire [4:0] _6021;
    wire [4:0] _6020;
    wire [4:0] _6019;
    wire [4:0] _6018;
    wire [4:0] _6017;
    wire [4:0] _6016;
    wire [4:0] _6827;
    wire [2:0] _6824;
    wire _6826;
    wire [4:0] _6828;
    wire [4:0] _6829;
    wire [4:0] _256;
    reg [4:0] _6013;
    wire [4:0] _6833;
    wire [2:0] _6830;
    wire _6832;
    wire [4:0] _6834;
    wire [4:0] _6835;
    wire [4:0] _257;
    reg [4:0] _6010;
    wire [4:0] _6839;
    wire [2:0] _6836;
    wire _6838;
    wire [4:0] _6840;
    wire [4:0] _6841;
    wire [4:0] _258;
    reg [4:0] _6007;
    wire [4:0] _6845;
    wire [2:0] _6842;
    wire _6844;
    wire [4:0] _6846;
    wire [4:0] _6847;
    wire [4:0] _259;
    reg [4:0] _6004;
    wire [4:0] _6851;
    wire [2:0] _6848;
    wire _6850;
    wire [4:0] _6852;
    wire [4:0] _6853;
    wire [4:0] _260;
    reg [4:0] _6001;
    wire [4:0] _6857;
    wire [2:0] _6854;
    wire _6856;
    wire [4:0] _6858;
    wire [4:0] _6859;
    wire [4:0] _261;
    reg [4:0] _5998;
    wire [4:0] _6863;
    wire [2:0] _6860;
    wire _6862;
    wire [4:0] _6864;
    wire [4:0] _6865;
    wire [4:0] _262;
    reg [4:0] _5995;
    wire [4:0] _6869;
    wire [2:0] _6866;
    wire _6868;
    wire [4:0] _6870;
    wire _6821;
    wire _6822;
    wire _6819;
    wire _6817;
    wire _6818;
    wire _6820;
    wire _6823;
    wire [4:0] _6871;
    wire [4:0] _263;
    reg [4:0] _5992;
    wire [39:0] _6014;
    wire [4:0] _6015;
    reg [4:0] _6023;
    wire [1:0] _6045;
    wire _6047;
    wire _6048;
    wire [1:0] _6057;
    reg [4:0] _6884;
    wire [4:0] _6879;
    wire [4:0] _6885;
    wire _6886;
    wire [3:0] _6889;
    wire _6875;
    wire [3:0] _6877;
    wire _6873;
    wire [3:0] _6890;
    wire _6872;
    wire [3:0] _6891;
    wire [3:0] _6892;
    wire [3:0] _264;
    reg [3:0] f_rx_n;
    wire _4449;
    wire _4450;
    wire _4442;
    wire _4441;
    wire f_partial;
    wire _4444;
    wire _4451;
    wire _2797;
    wire _2789;
    wire _2790;
    wire _2798;
    wire f_tb_store;
    wire _4439;
    wire [1:0] f_a_rx_op;
    wire _4437;
    wire _4438;
    wire _4440;
    wire _4452;
    reg f_eng_push;
    wire _4461;
    wire _4458;
    wire _4459;
    wire _4457;
    wire _4460;
    wire _4462;
    wire _6901;
    wire _6095;
    reg _6895;
    wire _265;
    wire _6896;
    wire _266;
    wire _6903;
    wire _267;
    reg f_eng_wait;
    wire [7:0] _6909;
    wire _6576;
    wire _6907;
    wire _4395;
    wire _4396;
    wire _2766;
    wire [2:0] _2760;
    wire _2755;
    wire g_tx_bit_0;
    wire _2756;
    wire _2757;
    wire _2758;
    wire [2:0] _2761;
    wire _2763;
    wire _2764;
    wire _2726;
    wire _2725;
    wire _2727;
    wire _2765;
    wire _2767;
    reg _2770;
    wire _2717;
    wire _2718;
    wire _2712;
    wire g_rx_push;
    wire _2719;
    reg g_push_r;
    wire _2771;
    wire _4397;
    wire _6570;
    wire _6571;
    wire _6905;
    wire _6908;
    wire _268;
    reg _4394;
    wire _4400;
    wire _4399;
    wire _4401;
    wire [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _269;
    wire [7:0] _270;
    wire [8:0] _5337;
    wire [7:0] _6913;
    wire [7:0] _271;
    reg [7:0] _5335;
    wire _6914;
    wire _6224;
    wire _6225;
    wire _6915;
    wire _272;
    reg _5332;
    wire [8:0] _5336;
    wire [8:0] _5338;
    reg [8:0] _5352;
    wire [4:0] _6920;
    wire _6917;
    wire _4599;
    wire _4600;
    wire _4601;
    wire _4602;
    wire _4592;
    wire _4593;
    wire _4594;
    wire _4595;
    wire _4603;
    wire _4555;
    wire _4536;
    wire _4534;
    wire _4537;
    wire _4538;
    wire _4556;
    wire _6916;
    wire _273;
    wire _6918;
    wire [4:0] _6921;
    wire [4:0] _274;
    reg [4:0] _5329;
    reg [8:0] _5539;
    wire [7:0] _5540;
    wire _6233;
    wire _6234;
    wire [7:0] _6235;
    wire _275;
    wire _4566;
    wire _4564;
    wire _4565;
    wire _4567;
    wire [7:0] _6237;
    wire [6:0] _6928;
    wire [7:0] _6929;
    wire [6:0] _6926;
    wire [7:0] _6927;
    wire [7:0] _6930;
    wire [7:0] _6931;
    wire [7:0] _6932;
    wire [7:0] _6933;
    wire [7:0] _6934;
    wire [7:0] _6922;
    wire [7:0] _6923;
    wire [7:0] _6924;
    wire [7:0] _6925;
    wire [7:0] _6935;
    wire [7:0] _276;
    reg [7:0] g_byte_0;
    wire _4561;
    wire _4558;
    wire _4559;
    wire _4562;
    wire [7:0] _6238;
    wire _6239;
    wire [7:0] _6247;
    wire _6232;
    wire [7:0] _6248;
    wire _6249;
    wire [2:0] _6943;
    wire [2:0] _6944;
    wire [2:0] _6945;
    wire [2:0] _6946;
    wire [2:0] _6947;
    wire [2:0] _6937;
    wire [2:0] _6938;
    wire [2:0] _6939;
    wire [2:0] _6940;
    wire [2:0] _6941;
    wire [2:0] _6948;
    wire [2:0] _6950;
    wire [2:0] _277;
    reg [2:0] g_bitpos;
    reg _6257;
    wire _5921;
    wire _6961;
    wire _6962;
    wire [4:0] _6957;
    wire _6959;
    wire _6954;
    wire _6956;
    wire _6960;
    wire _6963;
    wire [7:0] _6964;
    wire [7:0] _6965;
    wire [7:0] _278;
    reg [7:0] _6953;
    wire _6976;
    wire _6977;
    wire [4:0] _6972;
    wire _6974;
    wire _6969;
    wire _6971;
    wire _6975;
    wire _6978;
    wire [7:0] _6979;
    wire [7:0] _6980;
    wire [7:0] _279;
    reg [7:0] _6968;
    wire _6991;
    wire _6992;
    wire [4:0] _6987;
    wire _6989;
    wire _6984;
    wire _6986;
    wire _6990;
    wire _6993;
    wire [7:0] _6994;
    wire [7:0] _6995;
    wire [7:0] _280;
    reg [7:0] _6983;
    wire _7006;
    wire _7007;
    wire [4:0] _7002;
    wire _7004;
    wire _6999;
    wire _7001;
    wire _7005;
    wire _7008;
    wire [7:0] _7009;
    wire [7:0] _7010;
    wire [7:0] _281;
    reg [7:0] _6998;
    wire [31:0] _7118;
    wire [30:0] _7111;
    wire [31:0] _7113;
    wire _7104;
    wire _7105;
    wire [31:0] _7107;
    wire [30:0] _7101;
    wire [31:0] _7103;
    wire [31:0] _7108;
    wire [5:0] _7093;
    wire _7098;
    wire _7099;
    wire [9:0] _7088;
    wire _7090;
    wire _7091;
    wire _7087;
    wire _7092;
    wire _7100;
    wire [31:0] _7109;
    wire [31:0] _7110;
    wire [31:0] _7114;
    wire [31:0] _7115;
    wire [31:0] _7116;
    wire _7021;
    wire _7022;
    wire [4:0] _7017;
    wire _7019;
    wire _7014;
    wire _7016;
    wire _7020;
    wire _7023;
    wire [7:0] _7024;
    wire [7:0] _7025;
    wire [7:0] _282;
    reg [7:0] _7013;
    wire _7036;
    wire _7037;
    wire [4:0] _7032;
    wire _7034;
    wire _7029;
    wire _7031;
    wire _7035;
    wire _7038;
    wire [7:0] _7039;
    wire [7:0] _7040;
    wire [7:0] _283;
    reg [7:0] _7028;
    wire _7051;
    wire _7052;
    wire [4:0] _7047;
    wire _7049;
    wire _7044;
    wire _7046;
    wire _7050;
    wire _7053;
    wire [7:0] _7054;
    wire [7:0] _7055;
    wire [7:0] _284;
    reg [7:0] _7043;
    wire _7066;
    wire _7067;
    wire [4:0] _7062;
    wire _7064;
    wire _7059;
    wire _7061;
    wire _7065;
    wire _7068;
    wire [7:0] _7069;
    wire [7:0] _7070;
    wire [7:0] _285;
    reg [7:0] _7058;
    wire [31:0] _7080;
    wire _7077;
    wire _7078;
    wire [31:0] _7081;
    wire [30:0] _7074;
    wire [31:0] _7076;
    wire [31:0] _7082;
    wire [30:0] _7071;
    wire [31:0] _7073;
    wire [31:0] _7083;
    wire [31:0] _7084;
    wire [31:0] _7085;
    wire [31:0] _7086;
    wire [31:0] _7117;
    wire [31:0] _7119;
    wire [31:0] _7121;
    wire [31:0] _286;
    reg [31:0] g_crc_0;
    wire _5920;
    wire _5922;
    wire _6258;
    wire _6259;
    wire _7467;
    wire _7465;
    wire _7466;
    wire _7468;
    wire [2:0] _7472;
    wire _7463;
    wire [2:0] _7477;
    wire _7132;
    wire _7133;
    wire [4:0] _7128;
    wire _7130;
    wire _7125;
    wire _7127;
    wire _7131;
    wire _7134;
    wire [7:0] _7135;
    wire [7:0] _7136;
    wire [7:0] _287;
    reg [7:0] _7124;
    wire [5:0] _7206;
    wire [5:0] _7201;
    wire _5914;
    wire _2369;
    wire _7190;
    wire _7144;
    wire _7145;
    wire [4:0] _7140;
    wire _7142;
    wire _7137;
    wire _7139;
    wire _7143;
    wire _7146;
    wire [7:0] _7147;
    wire [7:0] _7148;
    wire [7:0] _288;
    reg [7:0] _5893;
    wire _7156;
    wire _7157;
    wire [4:0] _7152;
    wire _7154;
    wire _7149;
    wire _7151;
    wire _7155;
    wire _7158;
    wire [7:0] _7159;
    wire [7:0] _7160;
    wire [7:0] _289;
    reg [7:0] _5890;
    wire [15:0] _5894;
    wire _7168;
    wire _7169;
    wire [4:0] _7164;
    wire _7166;
    wire _7161;
    wire _7163;
    wire _7167;
    wire _7170;
    wire [7:0] _7171;
    wire [7:0] _7172;
    wire [7:0] _290;
    reg [7:0] _5885;
    wire _7180;
    wire _7181;
    wire [4:0] _7176;
    wire _7178;
    wire _7173;
    wire _7175;
    wire _7179;
    wire _7182;
    wire [7:0] _7183;
    wire [7:0] _7184;
    wire [7:0] _291;
    reg [7:0] _5882;
    wire [15:0] _5886;
    wire [15:0] _5887;
    wire [15:0] _5895;
    wire _5897;
    wire _5873;
    wire _5874;
    wire _5898;
    wire _7186;
    wire _7187;
    wire _7188;
    wire _7189;
    wire _7191;
    wire _292;
    reg g_hunt;
    wire _5912;
    wire _5911;
    wire _5913;
    wire _5915;
    wire _5916;
    wire [5:0] _7202;
    wire [5:0] _7203;
    wire [5:0] _7204;
    wire [5:0] _7195;
    wire [5:0] _7196;
    wire [5:0] _7197;
    wire [5:0] _7198;
    wire [5:0] _7199;
    wire [5:0] _7205;
    wire [5:0] _7207;
    wire [5:0] _7209;
    wire [5:0] _293;
    reg [5:0] g_left;
    wire _2404;
    wire _2405;
    wire [7:0] _7229;
    wire [7:0] _7230;
    wire [7:0] _294;
    reg [7:0] g_lim;
    wire [15:0] _2344;
    wire _7238;
    wire _7239;
    wire [4:0] _7234;
    wire _7236;
    wire _7231;
    wire _7233;
    wire _7237;
    wire _7240;
    wire [7:0] _7241;
    wire [7:0] _7242;
    wire [7:0] _295;
    reg [7:0] _2338;
    wire _7250;
    wire _7251;
    wire [4:0] _7246;
    wire _7248;
    wire _7243;
    wire _7245;
    wire _7249;
    wire _7252;
    wire [7:0] _7253;
    wire [7:0] _7254;
    wire [7:0] _296;
    reg [7:0] _2335;
    wire [15:0] _2339;
    wire _7256;
    wire _7257;
    wire _7258;
    wire _7260;
    wire _297;
    reg g_prev;
    wire _4655;
    wire _7262;
    wire _7263;
    wire _298;
    reg _4651;
    wire _4647;
    wire _2217;
    wire [17:0] _2212;
    wire [18:0] _2208;
    wire [18:0] _2206;
    reg [18:0] _2209;
    wire _2210;
    wire _2211;
    wire [18:0] _2213;
    wire [17:0] _2204;
    wire _2202;
    wire _2203;
    wire [18:0] _2205;
    wire _2214;
    wire [17:0] _2199;
    wire _2194;
    wire _2193;
    wire _2195;
    wire [16:0] _2189;
    wire _2182;
    wire [1:0] _2183;
    wire [3:0] _2184;
    wire [7:0] _2185;
    wire [15:0] _2186;
    wire [16:0] _2187;
    wire [16:0] _2180;
    wire [16:0] _2188;
    wire _2173;
    wire _7347;
    wire _7344;
    wire _7345;
    wire _7346;
    wire _2240;
    wire _2241;
    wire [15:0] _2179;
    wire [15:0] _7329;
    wire [15:0] _7330;
    wire [15:0] _7331;
    wire [15:0] _7333;
    wire [15:0] _7334;
    wire [15:0] _7336;
    wire _7312;
    wire [16:0] _7304;
    reg [16:0] _7307;
    wire [16:0] _7299;
    wire [16:0] _7298;
    wire [16:0] _7300;
    reg [16:0] _7303;
    wire _7274;
    wire _7275;
    wire [4:0] _7270;
    wire _7272;
    wire _7267;
    wire _7269;
    wire _7273;
    wire _7276;
    wire [7:0] _7277;
    wire [7:0] _7278;
    wire [7:0] _299;
    reg [7:0] _7266;
    wire [8:0] _7316;
    wire [7:0] _7318;
    wire [7:0] _7319;
    wire [7:0] _7320;
    wire [7:0] _7322;
    wire [7:0] _300;
    reg [7:0] _7287;
    wire [8:0] _7315;
    wire [8:0] _7317;
    wire _7323;
    wire _7324;
    wire _7325;
    wire _7327;
    wire _301;
    reg g_extra;
    wire [16:0] _7308;
    wire [16:0] _7294;
    wire _7309;
    wire _2243;
    wire _2244;
    wire _7292;
    wire _2237;
    wire _2236;
    wire _2238;
    wire _7291;
    wire _7293;
    wire _7310;
    wire _2127;
    wire _2128;
    wire _2129;
    wire _7313;
    wire _7289;
    wire _7288;
    wire _7290;
    wire _7314;
    wire [15:0] _7338;
    wire _7283;
    wire _7280;
    wire _7279;
    wire _7281;
    wire _7282;
    wire _7284;
    wire [15:0] _7339;
    wire [15:0] _7341;
    wire [15:0] _302;
    reg [15:0] g_ph;
    wire _2239;
    wire _2167;
    wire _2166;
    wire _2165;
    wire _2164;
    wire _2163;
    wire _2162;
    wire _2161;
    wire _2160;
    reg _2168;
    reg _2171;
    wire _2172;
    wire _2191;
    wire _2192;
    wire _2242;
    wire [17:0] _2233;
    wire _2231;
    wire _2232;
    wire [18:0] _2234;
    wire [17:0] _2229;
    wire [14:0] _2220;
    wire [15:0] _2221;
    reg [15:0] _2224;
    wire [18:0] _2226;
    wire _2227;
    wire _2228;
    wire [18:0] _2230;
    wire _2235;
    wire _7342;
    wire _7343;
    wire _7348;
    wire _7349;
    wire _7351;
    wire _303;
    reg g_hoff;
    wire _2174;
    wire [16:0] _2190;
    wire [18:0] _2196;
    wire _2197;
    wire _2198;
    wire [18:0] _2200;
    wire [17:0] _2152;
    wire [18:0] _2145;
    wire _7359;
    wire _7360;
    wire [4:0] _7355;
    wire _7357;
    wire _7352;
    wire _7354;
    wire _7358;
    wire _7361;
    wire [7:0] _7362;
    wire [7:0] _7363;
    wire [7:0] _304;
    reg [7:0] _2139;
    wire _7371;
    wire _7372;
    wire [4:0] _7367;
    wire _7369;
    wire _7364;
    wire _7366;
    wire _7370;
    wire _7373;
    wire [7:0] _7374;
    wire [7:0] _7375;
    wire [7:0] _305;
    reg [7:0] _2136;
    wire [15:0] _2140;
    wire [14:0] _2141;
    wire [18:0] _2143;
    wire [18:0] _2146;
    reg [18:0] _2149;
    wire _2150;
    wire _2151;
    wire [18:0] _2153;
    wire _2201;
    wire _2215;
    wire _985;
    wire _2131;
    wire _2130;
    wire _2132;
    wire _2216;
    wire _2218;
    wire _7261;
    wire _7377;
    wire _7379;
    wire _7381;
    wire _306;
    reg _4645;
    wire _4641;
    wire _4642;
    wire _4646;
    wire _4648;
    wire _4652;
    wire _4640;
    wire _4656;
    wire [14:0] _5878;
    wire [15:0] _5879;
    wire [15:0] _7382;
    wire [15:0] _7383;
    wire [15:0] _7384;
    wire [15:0] _7386;
    wire [15:0] _307;
    reg [15:0] g_sr;
    wire [3:0] _7221;
    wire _7394;
    wire _7395;
    wire [4:0] _7390;
    wire _7392;
    wire _7387;
    wire _7389;
    wire _7393;
    wire _7396;
    wire [7:0] _7397;
    wire [7:0] _7398;
    wire [7:0] _308;
    reg [7:0] _7219;
    wire [3:0] _7220;
    wire _7222;
    wire [3:0] _7223;
    wire [7:0] _7225;
    wire [5:0] _2356;
    wire [7:0] _7215;
    wire [7:0] _7226;
    wire [15:0] _7227;
    wire _7228;
    wire _7444;
    wire _7406;
    wire _7407;
    wire [4:0] _7402;
    wire _7404;
    wire _7399;
    wire _7401;
    wire _7405;
    wire _7408;
    wire [7:0] _7409;
    wire [7:0] _7410;
    wire [7:0] _309;
    reg [7:0] _7096;
    wire [5:0] _7097;
    wire [5:0] _7430;
    wire _7431;
    wire [9:0] _7426;
    wire _7428;
    wire _5872;
    wire _7424;
    wire _7418;
    wire _7419;
    wire [4:0] _7414;
    wire _7416;
    wire _7411;
    wire _7413;
    wire _7417;
    wire _7420;
    wire [7:0] _7421;
    wire [7:0] _7422;
    wire [7:0] _310;
    reg [7:0] _2355;
    wire _7423;
    wire _7425;
    wire _7429;
    wire _7432;
    wire _7434;
    wire _7435;
    wire _7436;
    wire _7437;
    wire _7438;
    wire _7440;
    wire _7442;
    wire _311;
    reg g_len_cap;
    wire _7445;
    wire _7447;
    wire _312;
    reg g_len_known;
    wire [15:0] _2345;
    wire [15:0] _7455;
    wire [15:0] _7456;
    wire _2320;
    wire [15:0] _7457;
    wire [15:0] _7458;
    wire [15:0] _7449;
    wire [15:0] _7450;
    wire [15:0] _7451;
    wire [15:0] _7452;
    wire [15:0] _7453;
    wire [15:0] _7459;
    wire [15:0] _7461;
    wire [15:0] _313;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2399;
    wire _2406;
    wire [2:0] _7478;
    wire [2:0] _7479;
    wire [2:0] _7497;
    wire [2:0] _7499;
    wire [2:0] _314;
    reg [2:0] g_run;
    wire _2318;
    wire _7507;
    wire _7508;
    wire [4:0] _7503;
    wire _7505;
    wire _7500;
    wire _7502;
    wire _7506;
    wire _7509;
    wire [7:0] _7510;
    wire [7:0] _7511;
    wire [7:0] _315;
    reg [7:0] _2309;
    wire [1:0] _2310;
    wire _2312;
    wire _2313;
    wire _2319;
    wire _4665;
    wire _7524;
    wire _7513;
    wire _7525;
    wire _7527;
    wire _316;
    reg g_slip;
    wire [1:0] _2117;
    wire _2119;
    wire _2115;
    reg _2112;
    wire _2105;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _7535;
    wire _7536;
    wire [4:0] _7531;
    wire _7533;
    wire _7528;
    wire _7530;
    wire _7534;
    wire _7537;
    wire [7:0] _7538;
    wire [7:0] _7539;
    wire [7:0] _317;
    reg [7:0] _2096;
    wire [2:0] _2097;
    reg _2106;
    reg _2109;
    wire _2113;
    wire _2114;
    wire _2116;
    wire _2120;
    wire _2121;
    wire _2125;
    wire _2388;
    wire _2396;
    wire _7547;
    wire _7548;
    wire [4:0] _7543;
    wire _7545;
    wire _7540;
    wire _7542;
    wire _7546;
    wire _7549;
    wire [7:0] _7550;
    wire [7:0] _7551;
    wire [7:0] _318;
    reg [7:0] _2090;
    wire _2091;
    wire _2092;
    wire _2087;
    wire _2093;
    wire _2397;
    wire _2386;
    wire [6:0] _1885;
    wire _7564;
    wire [6:0] _7558;
    wire [6:0] _7559;
    wire [6:0] _7560;
    wire [6:0] _319;
    reg [6:0] _7554;
    wire _7562;
    wire _7565;
    wire [6:0] _7567;
    wire [6:0] _7568;
    wire [6:0] _320;
    reg [6:0] _1887;
    wire [12:0] _1889;
    wire _1890;
    wire _1891;
    wire [12:0] _1880;
    wire _7576;
    wire _7577;
    wire [4:0] _7572;
    wire _7574;
    wire _7569;
    wire _7571;
    wire _7575;
    wire _7578;
    wire [7:0] _7579;
    wire [7:0] _7580;
    wire [7:0] _321;
    reg [7:0] _1877;
    wire _7588;
    wire _7589;
    wire [4:0] _7584;
    wire _7586;
    wire _7581;
    wire _7583;
    wire _7587;
    wire _7590;
    wire [7:0] _7591;
    wire [7:0] _7592;
    wire [7:0] _322;
    reg [7:0] _1873;
    wire [3:0] _1874;
    wire [11:0] _1878;
    wire [12:0] _1879;
    wire [12:0] f_pkt_addr0;
    wire _1882;
    wire _1883;
    wire _7600;
    wire _7601;
    wire [4:0] _7596;
    wire _7598;
    wire _7593;
    wire _7595;
    wire _7599;
    wire _7602;
    wire [7:0] _7603;
    wire [7:0] _7604;
    wire [7:0] _323;
    reg [7:0] _1868;
    wire [3:0] _1865;
    wire [11:0] _1869;
    wire [11:0] _7620;
    wire [11:0] _7617;
    wire _7615;
    wire [11:0] _7618;
    wire _1894;
    wire _1898;
    wire _1899;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _7610;
    wire _7612;
    wire [3:0] _7555;
    wire _7557;
    wire _7607;
    wire _4615;
    wire _4612;
    wire _4613;
    wire _4614;
    wire _4616;
    wire _7608;
    wire _324;
    reg _4740;
    wire f_spec_we;
    wire _7614;
    wire _325;
    reg f_pkt_wv0;
    wire _2427;
    wire _2429;
    wire _2425;
    wire f_pkt_push0;
    wire _2430;
    wire f_pkt_acc0;
    wire [11:0] _7621;
    wire [11:0] _7623;
    wire [11:0] _326;
    reg [11:0] _1864;
    wire _1870;
    wire _1884;
    wire _1892;
    wire _7624;
    wire _7625;
    wire _327;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2384;
    wire _2385;
    wire _2387;
    wire _2398;
    wire _4589;
    wire _4591;
    wire _7626;
    wire _7627;
    wire _7628;
    wire _7632;
    wire _7634;
    wire _7636;
    wire _328;
    reg _1854;
    wire _1855;
    wire _1847;
    wire _1850;
    wire _6557;
    wire _7638;
    wire _6553;
    wire _6551;
    wire _6554;
    wire _6555;
    wire _7640;
    wire _329;
    reg _1844;
    wire _1840;
    wire _7648;
    wire _7649;
    wire [4:0] _7644;
    wire _7646;
    wire _7641;
    wire _7643;
    wire _7647;
    wire _7650;
    wire [7:0] _7651;
    wire [7:0] _7652;
    wire [7:0] _330;
    reg [7:0] _1834;
    wire _1835;
    wire _1841;
    wire _1845;
    wire _1851;
    wire _1856;
    wire _1861;
    wire f_pkt_tx_req0;
    wire _1901;
    wire _1902;
    wire _1824;
    wire _2077;
    wire _2078;
    wire _7655;
    wire _331;
    reg _1822;
    wire _1823;
    wire f_store_we;
    wire _1827;
    wire f_fetch_rd;
    wire _1829;
    wire _1830;
    wire _1831;
    wire _1903;
    wire f_pkt_g1;
    wire _7656;
    wire _7658;
    wire _7660;
    wire _332;
    reg _1931;
    wire _8020;
    wire _333;
    wire _4577;
    wire _4575;
    wire _4576;
    wire _4578;
    wire _4597;
    wire [2:0] _7668;
    wire [5:0] _2699;
    wire _2704;
    wire _2705;
    wire [9:0] _2695;
    wire _2697;
    wire _2698;
    wire _2706;
    wire _2707;
    wire [2:0] _7669;
    wire [2:0] _7670;
    wire [2:0] _7671;
    wire [2:0] _7672;
    wire [2:0] _7662;
    wire [2:0] _7663;
    wire [2:0] _7664;
    wire [2:0] _7665;
    wire [2:0] _7666;
    wire [2:0] _7673;
    wire [2:0] _7675;
    wire [2:0] _334;
    reg [2:0] g_bitpos_0;
    wire _4572;
    wire [7:0] _7695;
    wire [7:0] _7696;
    wire [7:0] _335;
    reg [7:0] g_lim_0;
    wire [15:0] _2691;
    wire _7704;
    wire _7705;
    wire [4:0] _7700;
    wire _7702;
    wire _7697;
    wire _7699;
    wire _7703;
    wire _7706;
    wire [7:0] _7707;
    wire [7:0] _7708;
    wire [7:0] _336;
    reg [7:0] _2685;
    wire _7716;
    wire _7717;
    wire [4:0] _7712;
    wire _7714;
    wire _7709;
    wire _7711;
    wire _7715;
    wire _7718;
    wire [7:0] _7719;
    wire [7:0] _7720;
    wire [7:0] _337;
    reg [7:0] _2682;
    wire [15:0] _2686;
    wire [3:0] _7687;
    wire _7728;
    wire _7729;
    wire [4:0] _7724;
    wire _7726;
    wire _7721;
    wire _7723;
    wire _7727;
    wire _7730;
    wire [7:0] _7731;
    wire [7:0] _7732;
    wire [7:0] _338;
    reg [7:0] _7685;
    wire [3:0] _7686;
    wire _7688;
    wire [3:0] _7689;
    wire [7:0] _7691;
    wire [5:0] _2703;
    wire [7:0] _7681;
    wire [7:0] _7692;
    wire [15:0] _7693;
    wire _7694;
    wire _7766;
    wire _7740;
    wire _7741;
    wire [4:0] _7736;
    wire _7738;
    wire _7733;
    wire _7735;
    wire _7739;
    wire _7742;
    wire [7:0] _7743;
    wire [7:0] _7744;
    wire [7:0] _339;
    reg [7:0] _6470;
    wire [5:0] _6471;
    wire [5:0] _7752;
    wire _7753;
    wire [9:0] _7748;
    wire _7750;
    wire _7746;
    wire _7745;
    wire _7747;
    wire _7751;
    wire _7754;
    wire _7756;
    wire _7757;
    wire _7758;
    wire _7759;
    wire _7760;
    wire _7762;
    wire _7764;
    wire _340;
    reg g_len_cap_0;
    wire _7767;
    wire _7769;
    wire _341;
    reg g_len_known_0;
    wire [15:0] _2692;
    wire [15:0] _8009;
    wire _2672;
    wire _2668;
    wire _2673;
    wire _2694;
    wire [15:0] _8010;
    wire [15:0] _8011;
    wire [15:0] _8012;
    wire [15:0] _8003;
    wire [15:0] _8004;
    wire [15:0] _8005;
    wire _7780;
    wire _7781;
    wire [4:0] _7776;
    wire _7778;
    wire _7773;
    wire _7775;
    wire _7779;
    wire _7782;
    wire [7:0] _7783;
    wire [7:0] _7784;
    wire [7:0] _342;
    reg [7:0] _7772;
    wire [5:0] _7998;
    wire [5:0] _7993;
    wire _5816;
    wire _2716;
    wire _7982;
    wire _7792;
    wire _7793;
    wire [4:0] _7788;
    wire _7790;
    wire _7785;
    wire _7787;
    wire _7791;
    wire _7794;
    wire [7:0] _7795;
    wire [7:0] _7796;
    wire [7:0] _343;
    reg [7:0] _5786;
    wire _7804;
    wire _7805;
    wire [4:0] _7800;
    wire _7802;
    wire _7797;
    wire _7799;
    wire _7803;
    wire _7806;
    wire [7:0] _7807;
    wire [7:0] _7808;
    wire [7:0] _344;
    reg [7:0] _5783;
    wire [15:0] _5787;
    wire _7816;
    wire _7817;
    wire [4:0] _7812;
    wire _7814;
    wire _7809;
    wire _7811;
    wire _7815;
    wire _7818;
    wire [7:0] _7819;
    wire [7:0] _7820;
    wire [7:0] _345;
    reg [7:0] _5778;
    wire _7828;
    wire _7829;
    wire [4:0] _7824;
    wire _7826;
    wire _7821;
    wire _7823;
    wire _7827;
    wire _7830;
    wire [7:0] _7831;
    wire [7:0] _7832;
    wire [7:0] _346;
    reg [7:0] _5775;
    wire [15:0] _5779;
    wire _7834;
    wire _7835;
    wire _7836;
    wire _7838;
    wire _347;
    reg g_prev_0;
    wire _4696;
    wire _7840;
    wire _7841;
    wire _348;
    reg _4692;
    wire _4688;
    wire _2567;
    wire [17:0] _2562;
    wire [18:0] _2556;
    reg [18:0] _2559;
    wire _2560;
    wire _2561;
    wire [18:0] _2563;
    wire [17:0] _2554;
    wire _2552;
    wire _2553;
    wire [18:0] _2555;
    wire _2564;
    wire [17:0] _2549;
    wire _2544;
    wire _2543;
    wire _2545;
    wire [16:0] _2539;
    wire _2532;
    wire [1:0] _2533;
    wire [3:0] _2534;
    wire [7:0] _2535;
    wire [15:0] _2536;
    wire [16:0] _2537;
    wire [16:0] _2530;
    wire [16:0] _2538;
    wire _2523;
    wire _7925;
    wire _7922;
    wire _7923;
    wire _7924;
    wire _2590;
    wire _2591;
    wire [15:0] _2529;
    wire [15:0] _7907;
    wire [15:0] _7908;
    wire [15:0] _7909;
    wire [15:0] _7911;
    wire [15:0] _7912;
    wire [15:0] _7914;
    wire _7890;
    wire [16:0] _7882;
    reg [16:0] _7885;
    wire [16:0] _7876;
    wire [16:0] _7878;
    reg [16:0] _7881;
    wire _7852;
    wire _7853;
    wire [4:0] _7848;
    wire _7850;
    wire _7845;
    wire _7847;
    wire _7851;
    wire _7854;
    wire [7:0] _7855;
    wire [7:0] _7856;
    wire [7:0] _349;
    reg [7:0] _7844;
    wire [8:0] _7894;
    wire [7:0] _7896;
    wire [7:0] _7897;
    wire [7:0] _7898;
    wire [7:0] _7900;
    wire [7:0] _350;
    reg [7:0] _7865;
    wire [8:0] _7893;
    wire [8:0] _7895;
    wire _7901;
    wire _7902;
    wire _7903;
    wire _7905;
    wire _351;
    reg g_extra_0;
    wire [16:0] _7886;
    wire [16:0] _7872;
    wire _7887;
    wire _2593;
    wire _2594;
    wire _7870;
    wire _2587;
    wire _2586;
    wire _2588;
    wire _7869;
    wire _7871;
    wire _7888;
    wire _2480;
    wire _2481;
    wire _2482;
    wire _7891;
    wire _7867;
    wire _7866;
    wire _7868;
    wire _7892;
    wire [15:0] _7916;
    wire _7861;
    wire _7858;
    wire _7857;
    wire _7859;
    wire _7860;
    wire _7862;
    wire [15:0] _7917;
    wire [15:0] _7919;
    wire [15:0] _352;
    reg [15:0] g_ph_0;
    wire _2589;
    wire _2517;
    wire _2516;
    wire _2515;
    wire _2514;
    wire _2513;
    wire _2512;
    wire _2511;
    wire [7:0] _354;
    reg [7:0] _2159;
    wire _2510;
    reg _2518;
    reg _2521;
    wire _2522;
    wire _2541;
    wire _2542;
    wire _2592;
    wire [17:0] _2583;
    wire _2581;
    wire _2582;
    wire [18:0] _2584;
    wire [17:0] _2579;
    wire [14:0] _2570;
    wire [15:0] _2571;
    reg [15:0] _2574;
    wire [18:0] _2576;
    wire _2577;
    wire _2578;
    wire [18:0] _2580;
    wire _2585;
    wire _7920;
    wire _7921;
    wire _7926;
    wire _7927;
    wire _7929;
    wire _355;
    reg g_hoff_0;
    wire _2524;
    wire [16:0] _2540;
    wire [18:0] _2546;
    wire _2547;
    wire _2548;
    wire [18:0] _2550;
    wire [17:0] _2505;
    wire [18:0] _2498;
    wire _7937;
    wire _7938;
    wire [4:0] _7933;
    wire _7935;
    wire _7930;
    wire _7932;
    wire _7936;
    wire _7939;
    wire [7:0] _7940;
    wire [7:0] _7941;
    wire [7:0] _356;
    reg [7:0] _2492;
    wire _7949;
    wire _7950;
    wire [4:0] _7945;
    wire _7947;
    wire _7942;
    wire _7944;
    wire _7948;
    wire _7951;
    wire [7:0] _7952;
    wire [7:0] _7953;
    wire [7:0] _357;
    reg [7:0] _2489;
    wire [15:0] _2493;
    wire [14:0] _2494;
    wire [18:0] _2496;
    wire [18:0] _2499;
    reg [18:0] _2502;
    wire _2503;
    wire _2504;
    wire [18:0] _2506;
    wire _2551;
    wire _2565;
    wire _999;
    wire _2484;
    wire _2483;
    wire _2485;
    wire _2566;
    wire _2568;
    wire _7839;
    wire _7955;
    wire _7957;
    wire _7959;
    wire _358;
    reg _4686;
    wire _4682;
    wire _4683;
    wire _4687;
    wire _4689;
    wire _4693;
    wire _4681;
    wire _4697;
    wire [15:0] _7960;
    wire [15:0] _7961;
    wire [15:0] _7962;
    wire [15:0] _7964;
    wire [15:0] _359;
    reg [15:0] g_sr_0;
    wire [14:0] _5771;
    wire [15:0] _5772;
    wire [15:0] _5780;
    wire [15:0] _5788;
    wire _5790;
    wire _7972;
    wire _7973;
    wire [4:0] _7968;
    wire _7970;
    wire _7965;
    wire _7967;
    wire _7971;
    wire _7974;
    wire [7:0] _7975;
    wire [7:0] _7976;
    wire [7:0] _360;
    reg [7:0] _2702;
    wire _5765;
    wire _5766;
    wire _5767;
    wire _5791;
    wire _7978;
    wire _7979;
    wire _7980;
    wire _7981;
    wire _7983;
    wire _361;
    reg g_hunt_0;
    wire _5814;
    wire _5813;
    wire _5815;
    wire _5817;
    wire _5818;
    wire [5:0] _7994;
    wire _2667;
    wire [5:0] _7995;
    wire [5:0] _7996;
    wire [5:0] _7987;
    wire [5:0] _7988;
    wire [5:0] _7989;
    wire [5:0] _7990;
    wire [5:0] _7991;
    wire [5:0] _7997;
    wire [5:0] _7999;
    wire [5:0] _8001;
    wire [5:0] _362;
    reg [5:0] g_left_0;
    wire _2751;
    wire _2752;
    wire _2746;
    wire _2753;
    wire [15:0] _8006;
    wire [15:0] _8007;
    wire [15:0] _8013;
    wire [15:0] _8015;
    wire [15:0] _363;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4569;
    wire _4570;
    wire _4573;
    wire _4596;
    wire _4598;
    wire _8016;
    wire _8017;
    wire _8018;
    wire _8022;
    wire _6704;
    wire _8024;
    wire _6717;
    wire _6715;
    wire _6718;
    wire _6719;
    wire _8026;
    wire _364;
    reg _1926;
    wire _8028;
    wire _365;
    wire _2728;
    wire _8036;
    wire _8037;
    wire [4:0] _8032;
    wire _8034;
    wire _8029;
    wire _8031;
    wire _8035;
    wire _8038;
    wire [7:0] _8039;
    wire [7:0] _8040;
    wire [7:0] _366;
    reg [7:0] _1906;
    wire _1907;
    wire _2729;
    wire _2730;
    wire _2731;
    wire _2732;
    wire _2734;
    wire _2745;
    wire [2:0] _8058;
    wire [2:0] _8076;
    wire [2:0] _8078;
    wire [2:0] _367;
    reg [2:0] g_run_0;
    wire _2665;
    wire _8086;
    wire _8087;
    wire [4:0] _8082;
    wire _8084;
    wire _8079;
    wire _8081;
    wire _8085;
    wire _8088;
    wire [7:0] _8089;
    wire [7:0] _8090;
    wire [7:0] _368;
    reg [7:0] _2656;
    wire [1:0] _2657;
    wire _2659;
    wire _2660;
    wire _2666;
    wire _4706;
    wire _8103;
    wire _8092;
    wire _8104;
    wire _8106;
    wire _369;
    reg g_slip_0;
    wire [1:0] _2470;
    wire _2472;
    wire _2468;
    reg _2465;
    wire _2458;
    wire _2457;
    wire _2456;
    wire _2455;
    wire _2454;
    wire _2453;
    wire _2452;
    wire _2451;
    wire _8114;
    wire _8115;
    wire [4:0] _8110;
    wire _8112;
    wire _8107;
    wire _8109;
    wire _8113;
    wire _8116;
    wire [7:0] _8117;
    wire [7:0] _8118;
    wire [7:0] _370;
    reg [7:0] _2449;
    wire [2:0] _2450;
    reg _2459;
    reg _2462;
    wire _2466;
    wire _2467;
    wire _2469;
    wire _2473;
    wire _2474;
    wire _2478;
    wire _2479;
    wire _2618;
    wire _8126;
    wire _8127;
    wire [4:0] _8122;
    wire _8124;
    wire _8119;
    wire _8121;
    wire _8125;
    wire _8128;
    wire [7:0] _8129;
    wire [7:0] _8130;
    wire [7:0] _371;
    reg [7:0] _2443;
    wire _2444;
    wire _2445;
    wire _2440;
    wire _2446;
    wire _2652;
    wire _8138;
    wire _8139;
    wire [4:0] _8134;
    wire _8136;
    wire _8131;
    wire _8133;
    wire _8137;
    wire _8140;
    wire [7:0] _8141;
    wire [7:0] _8142;
    wire [7:0] _372;
    reg [7:0] _1910;
    wire _1911;
    wire _1921;
    wire _2439;
    wire _2653;
    wire [1:0] _8206;
    wire _2724;
    wire [1:0] _8208;
    wire _7985;
    wire [1:0] _8215;
    wire _2715;
    wire [1:0] _8222;
    wire _3533;
    wire _3534;
    wire [1:0] _8224;
    wire [1:0] _373;
    reg [1:0] g_mode;
    wire _1919;
    wire _1922;
    wire [1:0] _8225;
    wire [1:0] _374;
    wire _8233;
    wire _8234;
    wire [4:0] _8229;
    wire _8231;
    wire _8226;
    wire _8228;
    wire _8232;
    wire _8235;
    wire [7:0] _8236;
    wire _4824;
    wire _4825;
    wire [7:0] _8237;
    wire [7:0] _375;
    reg [7:0] _1838;
    wire _1839;
    wire _3557;
    wire _3558;
    wire _3560;
    wire _3562;
    wire _3566;
    wire _3567;
    wire _3570;
    wire [1:0] _8251;
    wire [1:0] _8305;
    wire _2377;
    wire [1:0] _8307;
    wire _7193;
    wire [1:0] _8314;
    wire _2368;
    wire [1:0] _8321;
    wire [2:0] _3482;
    wire [2:0] _3481;
    wire [2:0] _3480;
    wire [2:0] _3479;
    reg [2:0] f_w_tx_pin;
    wire _8238;
    wire _8239;
    wire [2:0] _8241;
    wire [2:0] f_lane_cmd;
    wire _3574;
    wire _3575;
    wire [1:0] _8323;
    wire [1:0] _377;
    reg [1:0] g_mode_0;
    wire _1849;
    wire _2086;
    wire _2306;
    wire _2321;
    wire _2326;
    wire _2347;
    wire _2360;
    wire g_rx_push_0;
    wire _2372;
    reg g_push_r_0;
    wire _2424;
    wire _4361;
    wire _6124;
    wire _8325;
    wire [7:0] _8326;
    wire [7:0] _8327;
    wire [7:0] _378;
    reg [7:0] _1652;
    wire _4362;
    wire _6125;
    wire _379;
    wire _5343;
    wire _5345;
    wire _8328;
    wire [5:0] _8334;
    reg [5:0] _8337;
    wire [5:0] _380;
    wire f_tx_empty;
    wire _8354;
    wire _4552;
    wire _4550;
    wire _4553;
    wire [2:0] _2787;
    wire [2:0] _2786;
    wire [2:0] _2785;
    wire [2:0] _2784;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _4545;
    wire _4547;
    wire _3475;
    wire _3474;
    wire _3473;
    wire _3472;
    reg _3476;
    wire _4543;
    wire [1:0] _2794;
    wire [1:0] _2793;
    wire [1:0] _2792;
    wire [1:0] _2791;
    reg [1:0] f_w_rx_op;
    wire _4541;
    wire [3:0] _8344;
    wire [1:0] _8343;
    wire [5:0] _8345;
    wire _3049;
    wire _381;
    wire _8341;
    wire _8339;
    wire _8340;
    wire _8342;
    wire [5:0] _8346;
    wire [5:0] _382;
    reg [5:0] _1988;
    wire _2783;
    wire _4539;
    wire _4542;
    wire _4544;
    wire _4548;
    wire f_tb_load;
    wire _8353;
    wire _8355;
    wire _8357;
    wire _8350;
    wire [1:0] _4531;
    wire [1:0] _4529;
    wire [1:0] _4528;
    wire [1:0] _4527;
    wire [1:0] _4526;
    reg [1:0] _4530;
    wire [1:0] f_a_tx_op;
    wire _8348;
    wire _8351;
    wire _8352;
    wire _8358;
    wire _383;
    reg f_tx_last;
    wire _1235;
    wire _1234;
    wire _1236;
    wire _1237;
    wire _1238;
    wire [3:0] _1232;
    reg _1239;
    wire _1240;
    wire [15:0] _1227;
    wire _1229;
    wire [15:0] _1217;
    wire [15:0] _1216;
    wire _1214;
    wire _1215;
    wire [15:0] _1218;
    wire [16:0] _1219;
    wire [16:0] _1220;
    reg [16:0] _1223;
    wire _1224;
    wire _1225;
    wire [15:0] _1209;
    wire _1211;
    wire [16:0] _1202;
    wire [15:0] _1154;
    wire [15:0] _1153;
    wire _1151;
    wire _1152;
    wire [15:0] _1155;
    wire [16:0] _1156;
    wire [16:0] _1203;
    reg [16:0] _1206;
    wire gnd;
    wire [16:0] _1149;
    wire _1207;
    wire _1208;
    wire _1212;
    wire _1226;
    wire [15:0] _8388;
    wire _8381;
    wire [15:0] _8382;
    wire [15:0] _8378;
    wire _8374;
    wire _8375;
    wire _8376;
    wire [15:0] _8379;
    wire _8371;
    wire _8372;
    wire [15:0] _8383;
    wire _8366;
    wire _8367;
    wire [15:0] _8389;
    wire [15:0] _8391;
    wire [15:0] _384;
    reg [15:0] _543;
    wire _1486;
    wire [2:0] _1488;
    wire _1483;
    wire [2:0] _1485;
    wire _1489;
    wire [2:0] _1490;
    wire _1478;
    wire [2:0] _1480;
    wire _1475;
    wire [2:0] _1477;
    wire _1481;
    wire [2:0] _1482;
    wire _1491;
    wire [2:0] _1492;
    wire _1468;
    wire [2:0] _1470;
    wire _1465;
    wire [2:0] _1467;
    wire _1471;
    wire [2:0] _1472;
    wire _1460;
    wire [2:0] _1462;
    wire [7:0] _1455;
    wire [7:0] _1454;
    wire _1452;
    wire _1453;
    wire [7:0] _1456;
    wire _1457;
    wire [2:0] _1459;
    wire _1463;
    wire [2:0] _1464;
    wire _1473;
    wire [2:0] _1474;
    wire _1493;
    wire [2:0] _1494;
    reg [2:0] f_adjage3;
    wire _1350;
    wire [2:0] _1352;
    wire _1347;
    wire [2:0] _1349;
    wire _1353;
    wire [2:0] _1354;
    wire _1342;
    wire [2:0] _1344;
    wire _1339;
    wire [2:0] _1341;
    wire _1345;
    wire [2:0] _1346;
    wire _1355;
    wire [2:0] _1356;
    wire _1332;
    wire [2:0] _1334;
    wire _1329;
    wire [2:0] _1331;
    wire _1335;
    wire [2:0] _1336;
    wire _1324;
    wire [2:0] _1326;
    wire [7:0] _1319;
    wire _8394;
    wire [127:0] _8395;
    wire _8392;
    wire [127:0] _8396;
    wire [127:0] _385;
    reg [127:0] _499;
    wire [7:0] _1318;
    wire _1316;
    wire _1317;
    wire [7:0] _1320;
    wire _1321;
    wire [2:0] _1323;
    wire _1327;
    wire [2:0] _1328;
    wire _1337;
    wire [2:0] _1338;
    wire _1357;
    wire [2:0] _1358;
    reg [2:0] f_adjage2;
    wire _1193;
    wire [2:0] _1195;
    wire _1190;
    wire [2:0] _1192;
    wire _1196;
    wire [2:0] _1197;
    wire _1185;
    wire [2:0] _1187;
    wire _1182;
    wire [2:0] _1184;
    wire _1188;
    wire [2:0] _1189;
    wire _1198;
    wire [2:0] _1199;
    wire _1175;
    wire [2:0] _1177;
    wire _1172;
    wire [2:0] _1174;
    wire _1178;
    wire [2:0] _1179;
    wire _1167;
    wire [2:0] _1169;
    wire [7:0] _1162;
    wire _8399;
    wire [127:0] _8400;
    wire _8397;
    wire [127:0] _8401;
    wire [127:0] _386;
    reg [127:0] _502;
    wire [7:0] _1161;
    wire _1159;
    wire _1160;
    wire [7:0] _1163;
    wire _1164;
    wire [2:0] _1166;
    wire _1170;
    wire [2:0] _1171;
    wire _1180;
    wire [2:0] _1181;
    wire _1200;
    wire [2:0] _1201;
    reg [2:0] f_adjage1;
    wire [2:0] _859;
    wire [2:0] _856;
    wire [2:0] _853;
    wire _8403;
    wire [2:0] _8405;
    wire _8402;
    wire [2:0] _8406;
    wire [2:0] _387;
    reg [2:0] f_tage0;
    wire _848;
    wire _849;
    wire _843;
    wire _850;
    wire _851;
    wire [2:0] _854;
    wire _840;
    wire _841;
    wire _839;
    wire _842;
    wire [2:0] _857;
    wire _836;
    wire _835;
    wire _837;
    wire _838;
    wire [2:0] _860;
    wire _832;
    wire _833;
    wire [2:0] _861;
    wire _830;
    wire [2:0] _862;
    wire [2:0] _826;
    wire [2:0] _823;
    wire [2:0] _820;
    wire _8408;
    wire [2:0] _8410;
    wire _8407;
    wire [2:0] _8411;
    wire [2:0] _388;
    reg [2:0] f_tage1;
    wire _815;
    wire _816;
    wire _810;
    wire _817;
    wire _818;
    wire [2:0] _821;
    wire _807;
    wire _808;
    wire _806;
    wire _809;
    wire [2:0] _824;
    wire _803;
    wire _802;
    wire _804;
    wire _805;
    wire [2:0] _827;
    wire _799;
    wire _800;
    wire [2:0] _828;
    wire _797;
    wire [2:0] _829;
    wire _863;
    wire [2:0] _864;
    wire [2:0] _791;
    wire [2:0] _788;
    wire [2:0] _785;
    wire _8413;
    wire [2:0] _8415;
    wire _8412;
    wire [2:0] _8416;
    wire [2:0] _389;
    reg [2:0] f_tage2;
    wire _780;
    wire _781;
    wire _775;
    wire _782;
    wire _783;
    wire [2:0] _786;
    wire _772;
    wire _773;
    wire _771;
    wire _774;
    wire [2:0] _789;
    wire _768;
    wire _767;
    wire _769;
    wire _770;
    wire [2:0] _792;
    wire _764;
    wire _765;
    wire [2:0] _793;
    wire _762;
    wire [2:0] _794;
    wire [2:0] _758;
    wire [2:0] _755;
    wire [2:0] _752;
    wire _8418;
    wire [2:0] _8420;
    wire _8417;
    wire [2:0] _8421;
    wire [2:0] _390;
    reg [2:0] f_tage3;
    wire _747;
    wire _748;
    wire _742;
    wire _749;
    wire _750;
    wire [2:0] _753;
    wire _739;
    wire _740;
    wire _738;
    wire _741;
    wire [2:0] _756;
    wire _735;
    wire _734;
    wire _736;
    wire _737;
    wire [2:0] _759;
    wire _731;
    wire _732;
    wire [2:0] _760;
    wire _729;
    wire [2:0] _761;
    wire _795;
    wire [2:0] _796;
    wire _865;
    wire [2:0] _866;
    wire [2:0] _721;
    wire [2:0] _718;
    wire [2:0] _715;
    wire _8423;
    wire [2:0] _8425;
    wire _8422;
    wire [2:0] _8426;
    wire [2:0] _391;
    reg [2:0] f_tage4;
    wire _710;
    wire _711;
    wire _705;
    wire _712;
    wire _713;
    wire [2:0] _716;
    wire _702;
    wire _703;
    wire _701;
    wire _704;
    wire [2:0] _719;
    wire _698;
    wire _697;
    wire _699;
    wire _700;
    wire [2:0] _722;
    wire _694;
    wire _695;
    wire [2:0] _723;
    wire _692;
    wire [2:0] _724;
    wire [2:0] _688;
    wire [2:0] _685;
    wire [2:0] _682;
    wire _8428;
    wire [2:0] _8430;
    wire _8427;
    wire [2:0] _8431;
    wire [2:0] _392;
    reg [2:0] f_tage5;
    wire _677;
    wire _678;
    wire _672;
    wire _679;
    wire _680;
    wire [2:0] _683;
    wire _669;
    wire _670;
    wire _668;
    wire _671;
    wire [2:0] _686;
    wire _665;
    wire _664;
    wire _666;
    wire _667;
    wire [2:0] _689;
    wire _661;
    wire _662;
    wire [2:0] _690;
    wire _659;
    wire [2:0] _691;
    wire _725;
    wire [2:0] _726;
    wire [2:0] _653;
    wire [2:0] _650;
    wire [2:0] _647;
    wire _8433;
    wire [2:0] _8435;
    wire _8432;
    wire [2:0] _8436;
    wire [2:0] _393;
    reg [2:0] f_tage6;
    wire _642;
    wire _643;
    wire _637;
    wire _644;
    wire _645;
    wire [2:0] _648;
    wire _634;
    wire _635;
    wire _633;
    wire _636;
    wire [2:0] _651;
    wire _630;
    wire _629;
    wire _631;
    wire _632;
    wire [2:0] _654;
    wire _626;
    wire _627;
    wire [2:0] _655;
    wire _624;
    wire [2:0] _656;
    wire [2:0] _620;
    wire [2:0] _617;
    wire [2:0] _614;
    wire _8438;
    wire [2:0] _8440;
    wire _8437;
    wire [2:0] _8441;
    wire [2:0] _394;
    reg [2:0] f_tage7;
    wire _597;
    wire _598;
    wire _592;
    wire _599;
    wire _612;
    wire [2:0] _615;
    wire _589;
    wire _590;
    wire _588;
    wire _591;
    wire [2:0] _618;
    wire _585;
    wire _584;
    wire _586;
    wire _587;
    wire [2:0] _621;
    wire _570;
    wire _571;
    wire [2:0] _622;
    wire [7:0] _566;
    wire [127:0] _396;
    wire _8444;
    wire [127:0] _8445;
    wire _8442;
    wire [127:0] _8446;
    wire [127:0] _397;
    reg [127:0] _505;
    wire [7:0] _565;
    wire _563;
    wire _564;
    wire [7:0] _567;
    wire _568;
    wire [2:0] _623;
    wire _657;
    wire [2:0] _658;
    wire _727;
    wire [2:0] _728;
    wire _867;
    wire [2:0] _868;
    reg [2:0] f_adjage0;
    reg [2:0] _8385;
    wire [2:0] _8387;
    wire [15:0] _8472;
    wire _8468;
    wire [15:0] _8469;
    wire [15:0] _8465;
    wire _8461;
    wire _8462;
    wire [8:0] _609;
    wire _610;
    wire [5:0] _606;
    wire _608;
    wire [8:0] _8447;
    wire [8:0] _8448;
    wire [8:0] _8450;
    wire [8:0] _398;
    reg [8:0] _602;
    wire [2:0] _603;
    wire _605;
    reg f_tick;
    wire _8463;
    wire [15:0] _8466;
    wire [2:0] _8452;
    wire [2:0] _8453;
    wire [2:0] _8455;
    wire [2:0] _399;
    reg [2:0] f_ent_rst;
    wire _8458;
    wire [1:0] _579;
    wire _581;
    wire _582;
    wire _576;
    wire _573;
    wire _574;
    wire _577;
    wire f_pre_fix;
    wire _8459;
    wire [15:0] _8470;
    wire _8456;
    wire _8457;
    wire [15:0] _8473;
    wire [15:0] _8475;
    wire [15:0] _400;
    reg [15:0] _540;
    wire [1:0] _1145;
    reg [15:0] _1146;
    wire _1148;
    wire _1230;
    wire [1:0] _523;
    wire [3:0] _524;
    wire [7:0] _525;
    wire [111:0] _1113;
    wire [7:0] f_chgmask3;
    wire [111:0] _1107;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8494;
    wire [7:0] _8495;
    wire [7:0] _8496;
    wire [7:0] f_watch;
    wire [7:0] _8491;
    wire [7:0] _8492;
    wire [7:0] _8497;
    wire [7:0] _8485;
    wire [7:0] _8486;
    wire [3:0] _8481;
    wire _8483;
    wire _8478;
    wire _8479;
    wire _8476;
    wire _8477;
    wire _8480;
    wire _8484;
    wire [7:0] _8487;
    wire [7:0] _401;
    reg [7:0] _482;
    wire _8488;
    wire _8489;
    wire [7:0] _8498;
    reg [7:0] _8501;
    wire [7:0] f_kept;
    wire [7:0] _526;
    reg [7:0] _458;
    wire [7:0] f_chg_now;
    wire _8503;
    wire [7:0] _8505;
    wire _8502;
    wire [7:0] _8506;
    wire [7:0] _8508;
    wire [7:0] _403;
    reg [7:0] f_changed;
    wire [7:0] _522;
    wire [7:0] f_changed_all;
    wire [7:0] _1139;
    wire _1141;
    wire _1142;
    wire [7:0] f_chgmask1;
    wire _1138;
    wire _1143;
    wire [7:0] _1132;
    wire [7:0] _1130;
    wire [7:0] _405;
    reg [7:0] _452;
    reg [7:0] f_pins_s;
    wire [7:0] _1131;
    wire [7:0] _1133;
    wire _1135;
    wire [111:0] _1101;
    wire f_valid1;
    wire _1136;
    wire _1144;
    wire _1231;
    wire _1241;
    wire _1280;
    wire _1281;
    wire _1285;
    wire f_fire1;
    wire [1:0] _1448;
    wire [1:0] f_winner;
    reg [2:0] _8363;
    wire [2:0] f_a_rst;
    wire _8509;
    wire _3446;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8510;
    wire [15:0] _8526;
    wire [15:0] _8528;
    wire [15:0] _406;
    reg [15:0] f_clk0;
    wire [1:0] _3059;
    reg [15:0] _3060;
    wire [15:0] _3058;
    wire _3061;
    wire [63:0] _578;
    wire _3056;
    wire _3054;
    wire _3055;
    wire _3057;
    wire _3062;
    wire _3067;
    wire _3089;
    wire f_viol_now;
    wire [2:0] _8534;
    wire [2:0] _8537;
    wire _8530;
    wire [2:0] _8538;
    wire _8529;
    wire [2:0] _8541;
    wire [2:0] _8543;
    wire [2:0] _407;
    reg [2:0] f_beat;
    wire _8546;
    wire [127:0] _8547;
    wire _8544;
    wire [127:0] _8548;
    wire [127:0] _408;
    reg [127:0] _496;
    wire [511:0] f_rec;
    wire [111:0] _507;
    wire f_valid0;
    wire _515;
    wire _533;
    wire _898;
    wire _1039;
    wire _1086;
    wire f_in_eval;
    wire _1087;
    wire _1096;
    wire f_fire0;
    wire _1538;
    wire _1539;
    wire _1649;
    wire [1:0] _8572;
    wire _8557;
    wire [1:0] _8559;
    wire _8555;
    wire [1:0] _8573;
    wire _8554;
    wire [1:0] _8576;
    wire _8551;
    wire _8550;
    wire _8552;
    wire _8553;
    wire _409;
    reg _3444;
    wire [1:0] _8578;
    wire [1:0] _8580;
    wire [1:0] _410;
    reg [1:0] _440;
    wire _442;
    wire _8583;
    wire _8582;
    wire _8584;
    wire _8585;
    wire _411;
    reg _5039;
    wire _5040;
    wire _5042;
    wire _8587;
    wire _8600;
    wire _412;
    reg f_sweeping;
    wire _8614;
    wire _413;
    reg f_image_valid;
    wire _8617;
    wire [3:0] _4499;
    wire _8616;
    wire _8618;
    wire _4495;
    wire _4496;
    wire _4492;
    wire _4493;
    wire _3632;
    wire _1703;
    wire _1698;
    wire _1704;
    wire _3633;
    wire _3637;
    wire _4494;
    wire _4497;
    wire _8619;
    wire _414;
    reg _3421;
    wire _3425;
    wire _3437;
    wire f_start_ok;
    wire _8629;
    wire _415;
    reg _8625;
    wire _416;
    wire [7:0] _8696;
    wire [15:0] _8692;
    wire _8693;
    wire [7:0] _8697;
    wire _8691;
    wire [7:0] _8702;
    wire _8689;
    wire [7:0] _8703;
    wire [12:0] _8648;
    wire [15:0] _8650;
    wire [15:0] _8647;
    wire [2:0] _8642;
    wire _8644;
    wire _8641;
    wire _8645;
    wire [15:0] _8651;
    wire [7:0] _8637;
    wire [15:0] _8638;
    wire [7:0] _8634;
    wire [15:0] _8635;
    wire _8633;
    wire [15:0] _8636;
    wire _8631;
    wire [15:0] _8639;
    wire [15:0] _8652;
    wire [15:0] _8653;
    wire [15:0] _417;
    reg [15:0] _1802;
    wire [9:0] _3634;
    wire _3636;
    wire [7:0] _8794;
    wire [2:0] _1705;
    reg [7:0] _8818;
    wire _419;
    reg _1717;
    reg _1720;
    wire [6:0] _8654;
    wire [6:0] _8655;
    wire [6:0] _420;
    reg [6:0] _1714;
    wire [7:0] _1721;
    wire _8661;
    wire [7:0] _8662;
    wire [7:0] _8663;
    wire [7:0] _8665;
    wire [7:0] _421;
    reg [7:0] _1701;
    wire _1702;
    wire [1:0] _8670;
    wire _8667;
    wire _8668;
    wire [1:0] _8671;
    wire _1691;
    wire _1692;
    wire [1:0] _8672;
    wire [1:0] _8674;
    wire [1:0] _422;
    reg [1:0] _1695;
    wire _1697;
    wire _8686;
    wire [7:0] _8819;
    wire [6:0] _8683;
    wire [7:0] _8685;
    wire [2:0] _8676;
    wire _1685;
    wire _1681;
    wire _1686;
    wire [2:0] _8677;
    wire [2:0] _8679;
    wire [2:0] _423;
    reg [2:0] _1689;
    wire _4724;
    wire [7:0] _8820;
    reg _1684;
    wire _425;
    reg _1677;
    reg _1680;
    wire _4717;
    wire _4718;
    wire _4719;
    wire [7:0] _8821;
    wire _8658;
    reg _8657;
    wire _8659;
    wire [7:0] _8825;
    wire [7:0] _426;
    reg [7:0] _8682;
    wire _8826;
    wire vdd;
    wire _428;
    wire _430;
    wire _432;
    reg _1671;
    reg _1673;
    wire _1674;
    wire _8827;
    assign _487 = 24'b000000000000000000000000;
    assign _490 = f_tr_first ? _487 : f_tr_gap;
    assign _491 = _485 ? _490 : _488;
    assign _1 = _491;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _488 <= _487;
        else
            _488 <= _1;
    end
    assign _1770 = { _488,
                     _458 };
    assign _1764 = _45[11:0];
    assign _1761 = _1754 < _1751;
    assign _1762 = _1736 & _1761;
    assign _1763 = _1762 ? _1751 : _1754;
    assign _1765 = _1763 < _1764;
    assign _1766 = _1765 ? _1764 : _1763;
    assign _1767 = _1747 ? _1763 : _1766;
    assign _1753 = 12'b000000000000;
    assign _1531 = 12'b111111111111;
    assign _1528 = _1526[11:0];
    assign _1525 = 13'b0000000000000;
    assign _1522 = 10'b0000000000;
    assign _1523 = { _1522,
                     _1519 };
    assign _1524 = _1515 - _1523;
    assign _1518 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1498 = f_adjage0;
        1:
            _1498 = f_adjage1;
        2:
            _1498 = f_adjage2;
        default:
            _1498 = f_adjage3;
        endcase
    end
    assign _2 = _1498;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1519 <= _1518;
        else
            _1519 <= _2;
    end
    assign _1520 = { _1522,
                     _1519 };
    assign _1505 = 13'b1111111111111;
    assign _1504 = _1502[12:0];
    assign _1499 = 16'b0001111111111111;
    assign _1503 = _1499 < _1502;
    assign _1506 = _1503 ? _1505 : _1504;
    assign _3 = _1506;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1515 <= _1525;
        else
            _1515 <= _3;
    end
    assign _1521 = _1515 < _1520;
    assign _1526 = _1521 ? _1525 : _1524;
    assign _1512 = 13'b0111111111111;
    assign _1527 = _1512 < _1526;
    assign _1530 = _1527 ? _1531 : _1528;
    assign _1510 = 1'b0;
    assign _1507 = 16'b1111111111111111;
    assign _1508 = _1502 == _1507;
    assign _4 = _1508;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1511 <= _1510;
        else
            _1511 <= _4;
    end
    assign _1532 = _1511 ? _1531 : _1530;
    assign _5 = _1532;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1754 <= _1753;
        else
            _1754 <= _5;
    end
    assign _1535 = _1502[11:0];
    always @* begin
        case (f_winner)
        0:
            _1501 = _534;
        1:
            _1501 = _1145;
        2:
            _1501 = _1302;
        default:
            _1501 = _1500;
        endcase
    end
    always @* begin
        case (_1501)
        0:
            _1502 = f_clk0;
        1:
            _1502 = _540;
        2:
            _1502 = _543;
        default:
            _1502 = _543;
        endcase
    end
    assign _1533 = 16'b0000111111111111;
    assign _1534 = _1533 < _1502;
    assign _1537 = _1534 ? _1531 : _1535;
    assign _6 = _1537;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1751 <= _1753;
        else
            _1751 <= _6;
    end
    assign _1755 = _1751 < _1754;
    assign _1756 = _1736 & _1755;
    assign _1757 = _1756 ? _1751 : _1754;
    assign _1748 = _45[23:12];
    assign _1758 = _1748 < _1757;
    assign _1759 = _1758 ? _1748 : _1757;
    assign _1746 = 8'b00000000;
    assign _1747 = _1731 == _1746;
    assign _1760 = _1747 ? _1757 : _1759;
    assign _1744 = 8'b11111111;
    assign _1743 = _1741[7:0];
    assign _1738 = 2'b10;
    assign _1737 = 2'b01;
    assign _1668 = _1664 == _1667;
    assign _1660 = _1656 & _1659;
    assign _1669 = _1660 & _1668;
    assign _7 = _1669;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1736 <= _1510;
        else
            _1736 <= _7;
    end
    assign _1739 = _1736 ? _1738 : _1737;
    assign _1733 = 7'b0000000;
    assign _1740 = { _1733,
                     _1739 };
    assign _1731 = _45[31:24];
    assign _1732 = { gnd,
                     _1731 };
    assign _1741 = _1732 + _1740;
    assign _1742 = _1741[8:8];
    assign _1745 = _1742 ? _1744 : _1743;
    assign _1768 = { _1745,
                     _1760,
                     _1767 };
    assign _1710 = 32'b00000000000000000000000000000000;
    assign _1722 = _1711[31:8];
    assign _1723 = { _1721,
                     _1722 };
    assign _1724 = _1708 ? _1723 : _1711;
    assign _8 = _1724;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1711 <= _1710;
        else
            _1711 <= _8;
    end
    assign _1769 = _1730 ? _1768 : _1711;
    assign _1771 = f_tw_v ? _1770 : _1769;
    assign _1787 = _1730 | f_host_cov_we;
    assign _1788 = _1787 | f_tw_v;
    assign _1792 = ~ f_tw_v;
    assign _1785 = ~ f_sweeping;
    assign _1780 = ~ f_tw_v;
    assign _1778 = ~ _1659;
    assign _1776 = ~ _1730;
    assign _1775 = _1774 & _442;
    assign _1777 = _1775 & _1776;
    assign _1779 = _1777 & _1778;
    assign _1781 = _1779 & _1780;
    assign f_host_cov_we = _1781 & _1785;
    assign _1790 = ~ f_host_cov_we;
    assign _1789 = ~ _1730;
    assign _1791 = _1789 & _1790;
    assign _1793 = _1791 & _1792;
    assign _12 = _1796;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1818 <= _1746;
        else
            _1818 <= _12;
    end
    assign _13 = _1667;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1814 <= _1746;
        else
            _1814 <= _13;
    end
    assign _1806 = _1802[9:2];
    assign _1807 = _1805 ? _1806 : _1799;
    assign _1808 = _1708 ? _1807 : _1799;
    assign _14 = _1808;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1799 <= _1746;
        else
            _1799 <= _14;
    end
    assign _1809 = _1802[9:2];
    assign _1810 = _1774 ? _1799 : _1809;
    assign _1811 = _1659 ? _1667 : _1810;
    assign _1815 = _1730 ? _1814 : _1811;
    assign _1819 = f_tw_v ? _1818 : _1815;
    assign _2074 = _2066 & _2064;
    assign _2073 = _2066 & _2062;
    assign _2072 = _2066 & _2060;
    assign _2071 = _2066 & _2058;
    assign _2070 = _2066 & _2055;
    assign _2069 = _2066 & _2052;
    assign _2068 = _2066 & _2048;
    assign _2066 = ~ _2039;
    assign _2067 = _2066 & _2044;
    assign _2064 = _2057 & _2054;
    assign _2065 = _2039 & _2064;
    assign _2062 = _2057 & _2051;
    assign _2063 = _2039 & _2062;
    assign _2060 = _2057 & _2047;
    assign _2061 = _2039 & _2060;
    assign _2057 = ~ _2040;
    assign _2058 = _2057 & _2043;
    assign _2059 = _2039 & _2058;
    assign _2054 = _2050 & _2046;
    assign _2055 = _2040 & _2054;
    assign _2056 = _2039 & _2055;
    assign _2050 = ~ _2041;
    assign _2051 = _2050 & _2042;
    assign _2052 = _2040 & _2051;
    assign _2053 = _2039 & _2052;
    assign _2046 = ~ _2042;
    assign _2047 = _2041 & _2046;
    assign _2048 = _2040 & _2047;
    assign _2049 = _2039 & _2048;
    assign _2042 = _2038[0:0];
    assign _2041 = _2038[1:1];
    assign _2043 = _2041 & _2042;
    assign _2040 = _2038[2:2];
    assign _2044 = _2040 & _2043;
    assign _2037 = _2036[3:0];
    assign _2033 = _2032[3:0];
    assign _2038 = f_store_we ? _2037 : _2033;
    assign _2039 = _2038[3:3];
    assign _2045 = _2039 & _2044;
    assign _2075 = { _2045,
                     _2049,
                     _2053,
                     _2056,
                     _2059,
                     _2061,
                     _2063,
                     _2065,
                     _2067,
                     _2068,
                     _2069,
                     _2070,
                     _2071,
                     _2072,
                     _2073,
                     _2074 };
    assign _2082 = _2078 ? _1721 : _2081;
    assign _17 = _2082;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2081 <= _1746;
        else
            _2081 <= _17;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2435 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2435;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wd0 <= _1746;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2782 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _2782;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wd1 <= _1746;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2820 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _2820;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_w <= _1746;
        else
            f_tb_w <= _22;
    end
    assign _2827 = _2823 ? _1721 : _2826;
    assign _23 = _2827;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2826 <= _1746;
        else
            _2826 <= _23;
    end
    assign _2849 = _2845 ? _2826 : _2848;
    assign _24 = _2849;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2848 <= _1746;
        else
            _2848 <= _24;
    end
    assign _2850 = f_tb_wv ? f_tb_w : _2848;
    assign _2851 = f_pkt_g1 ? f_pkt_wd1 : _2850;
    assign _2852 = f_pkt_g0 ? f_pkt_wd0 : _2851;
    assign _2853 = f_store_we ? _2081 : _2852;
    assign _2854 = { _2853,
                     _2853 };
    assign _2855 = { _2854,
                     _2854 };
    assign _2856 = { _2855,
                     _2855 };
    assign _2857 = { _2856,
                     _2856 };
    assign _2875 = f_store_we | _2874;
    assign _2873 = f_pkt_gh & _2872;
    assign _2859 = f_pkt_g1 & _1965;
    assign _2858 = f_pkt_g0 & _1898;
    assign _2860 = _2858 | _2859;
    assign _2861 = _2860 | f_tb_wr;
    assign _2874 = _2861 | _2873;
    assign _2883 = ~ _2874;
    assign _2877 = f_pkt_g0 | f_pkt_g1;
    assign _2881 = _2877 | f_tb_rd;
    assign _2882 = _2881 | f_pkt_gh;
    assign _2884 = _2882 & _2883;
    assign _2876 = f_fetch_rd | f_sweeping;
    assign _2885 = _2876 | _2884;
    assign _2896 = f_beat[1:0];
    assign _2897 = { _1663,
                     _2896 };
    assign _2894 = f_sw_cnt[11:4];
    assign _2886 = _1802[11:0];
    assign _2887 = _2078 ? _2886 : _2036;
    assign _28 = _2887;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2036 <= _1753;
        else
            _2036 <= _28;
    end
    assign _2889 = _2036[11:4];
    assign _2888 = _2032[11:4];
    assign _2890 = f_store_we ? _2889 : _2888;
    assign _2895 = f_sweeping ? _2894 : _2890;
    assign _2898 = f_fetch_rd ? _2897 : _2895;
    assign _3032 = _2904 & _3031;
    assign _3033 = ~ _3032;
    assign _3034 = f_poe & _3033;
    assign _3035 = ~ _2904;
    assign _3036 = _3031 & _3035;
    assign _3087 = { _3080,
                     _3083,
                     _3086 };
    assign _3053 = { _3046,
                     _3048,
                     _3049,
                     _3052 };
    assign _3039 = _1663[5:4];
    assign _3043 = { _3039,
                     _3042 };
    assign _3038 = _1663[3:0];
    assign _3037 = _1652[5:4];
    always @* begin
        case (_3037)
        0:
            _3088 = _3038;
        1:
            _3088 = _3043;
        2:
            _3088 = _3053;
        default:
            _3088 = _3087;
        endcase
    end
    assign _8823 = ~ _137;
    assign _8822 = ~ _138;
    assign _8824 = { _381,
                     _148,
                     _146,
                     _139,
                     _8822,
                     _8823,
                     _136,
                     _135 };
    assign _3149 = _3125 ? _3148 : _3128;
    assign _36 = _3149;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3128 <= _1746;
        else
            _3128 <= _36;
    end
    assign _37 = _3128;
    assign _8817 = _6605 ? _1746 : _37;
    assign _3364 = 5'b11111;
    assign _3365 = _38 == _3364;
    assign _3366 = _3153 & _3365;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3367 <= _1746;
        else
            if (_3366)
                _3367 <= _269;
    end
    assign _3358 = 5'b11110;
    assign _3359 = _38 == _3358;
    assign _3360 = _3153 & _3359;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3361 <= _1746;
        else
            if (_3360)
                _3361 <= _269;
    end
    assign _3352 = 5'b11101;
    assign _3353 = _38 == _3352;
    assign _3354 = _3153 & _3353;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3355 <= _1746;
        else
            if (_3354)
                _3355 <= _269;
    end
    assign _3346 = 5'b11100;
    assign _3347 = _38 == _3346;
    assign _3348 = _3153 & _3347;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3349 <= _1746;
        else
            if (_3348)
                _3349 <= _269;
    end
    assign _3340 = 5'b11011;
    assign _3341 = _38 == _3340;
    assign _3342 = _3153 & _3341;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3343 <= _1746;
        else
            if (_3342)
                _3343 <= _269;
    end
    assign _3334 = 5'b11010;
    assign _3335 = _38 == _3334;
    assign _3336 = _3153 & _3335;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3337 <= _1746;
        else
            if (_3336)
                _3337 <= _269;
    end
    assign _3328 = 5'b11001;
    assign _3329 = _38 == _3328;
    assign _3330 = _3153 & _3329;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3331 <= _1746;
        else
            if (_3330)
                _3331 <= _269;
    end
    assign _3322 = 5'b11000;
    assign _3323 = _38 == _3322;
    assign _3324 = _3153 & _3323;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3325 <= _1746;
        else
            if (_3324)
                _3325 <= _269;
    end
    assign _3316 = 5'b10111;
    assign _3317 = _38 == _3316;
    assign _3318 = _3153 & _3317;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3319 <= _1746;
        else
            if (_3318)
                _3319 <= _269;
    end
    assign _3310 = 5'b10110;
    assign _3311 = _38 == _3310;
    assign _3312 = _3153 & _3311;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3313 <= _1746;
        else
            if (_3312)
                _3313 <= _269;
    end
    assign _3304 = 5'b10101;
    assign _3305 = _38 == _3304;
    assign _3306 = _3153 & _3305;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3307 <= _1746;
        else
            if (_3306)
                _3307 <= _269;
    end
    assign _3298 = 5'b10100;
    assign _3299 = _38 == _3298;
    assign _3300 = _3153 & _3299;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3301 <= _1746;
        else
            if (_3300)
                _3301 <= _269;
    end
    assign _3292 = 5'b10011;
    assign _3293 = _38 == _3292;
    assign _3294 = _3153 & _3293;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3295 <= _1746;
        else
            if (_3294)
                _3295 <= _269;
    end
    assign _3286 = 5'b10010;
    assign _3287 = _38 == _3286;
    assign _3288 = _3153 & _3287;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3289 <= _1746;
        else
            if (_3288)
                _3289 <= _269;
    end
    assign _3280 = 5'b10001;
    assign _3281 = _38 == _3280;
    assign _3282 = _3153 & _3281;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3283 <= _1746;
        else
            if (_3282)
                _3283 <= _269;
    end
    assign _3274 = 5'b10000;
    assign _3275 = _38 == _3274;
    assign _3276 = _3153 & _3275;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3277 <= _1746;
        else
            if (_3276)
                _3277 <= _269;
    end
    assign _3268 = 5'b01111;
    assign _3269 = _38 == _3268;
    assign _3270 = _3153 & _3269;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3271 <= _1746;
        else
            if (_3270)
                _3271 <= _269;
    end
    assign _3262 = 5'b01110;
    assign _3263 = _38 == _3262;
    assign _3264 = _3153 & _3263;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3265 <= _1746;
        else
            if (_3264)
                _3265 <= _269;
    end
    assign _3256 = 5'b01101;
    assign _3257 = _38 == _3256;
    assign _3258 = _3153 & _3257;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3259 <= _1746;
        else
            if (_3258)
                _3259 <= _269;
    end
    assign _3250 = 5'b01100;
    assign _3251 = _38 == _3250;
    assign _3252 = _3153 & _3251;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3253 <= _1746;
        else
            if (_3252)
                _3253 <= _269;
    end
    assign _3244 = 5'b01011;
    assign _3245 = _38 == _3244;
    assign _3246 = _3153 & _3245;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3247 <= _1746;
        else
            if (_3246)
                _3247 <= _269;
    end
    assign _3238 = 5'b01010;
    assign _3239 = _38 == _3238;
    assign _3240 = _3153 & _3239;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3241 <= _1746;
        else
            if (_3240)
                _3241 <= _269;
    end
    assign _3232 = 5'b01001;
    assign _3233 = _38 == _3232;
    assign _3234 = _3153 & _3233;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3235 <= _1746;
        else
            if (_3234)
                _3235 <= _269;
    end
    assign _3226 = 5'b01000;
    assign _3227 = _38 == _3226;
    assign _3228 = _3153 & _3227;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3229 <= _1746;
        else
            if (_3228)
                _3229 <= _269;
    end
    assign _3220 = 5'b00111;
    assign _3221 = _38 == _3220;
    assign _3222 = _3153 & _3221;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3223 <= _1746;
        else
            if (_3222)
                _3223 <= _269;
    end
    assign _3214 = 5'b00110;
    assign _3215 = _38 == _3214;
    assign _3216 = _3153 & _3215;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3217 <= _1746;
        else
            if (_3216)
                _3217 <= _269;
    end
    assign _3208 = 5'b00101;
    assign _3209 = _38 == _3208;
    assign _3210 = _3153 & _3209;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3211 <= _1746;
        else
            if (_3210)
                _3211 <= _269;
    end
    assign _3202 = 5'b00100;
    assign _3203 = _38 == _3202;
    assign _3204 = _3153 & _3203;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3205 <= _1746;
        else
            if (_3204)
                _3205 <= _269;
    end
    assign _3196 = 5'b00011;
    assign _3197 = _38 == _3196;
    assign _3198 = _3153 & _3197;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3199 <= _1746;
        else
            if (_3198)
                _3199 <= _269;
    end
    assign _3190 = 5'b00010;
    assign _3191 = _38 == _3190;
    assign _3192 = _3153 & _3191;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3193 <= _1746;
        else
            if (_3192)
                _3193 <= _269;
    end
    assign _3184 = 5'b00001;
    assign _3185 = _38 == _3184;
    assign _3186 = _3153 & _3185;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3187 <= _1746;
        else
            if (_3186)
                _3187 <= _269;
    end
    assign _3178 = 5'b00000;
    assign _3160 = f_rx_rc[4:0];
    assign _3161 = _3159 + _3160;
    assign _3155 = _38 + _3184;
    assign _3156 = _3153 ? _3155 : _38;
    assign _3162 = _266 ? _3161 : _3156;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3165 <= _3178;
        else
            _3165 <= _3162;
    end
    assign _38 = _3165;
    assign _3179 = _38 == _3178;
    assign _3180 = _3153 & _3179;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3181 <= _1746;
        else
            if (_3180)
                _3181 <= _269;
    end
    assign _3174 = _3159 + _3184;
    assign _3175 = _3172 ? _3174 : _3159;
    assign _39 = _3175;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3159 <= _3178;
        else
            _3159 <= _39;
    end
    always @* begin
        case (_3159)
        0:
            _3368 = _3181;
        1:
            _3368 = _3187;
        2:
            _3368 = _3193;
        3:
            _3368 = _3199;
        4:
            _3368 = _3205;
        5:
            _3368 = _3211;
        6:
            _3368 = _3217;
        7:
            _3368 = _3223;
        8:
            _3368 = _3229;
        9:
            _3368 = _3235;
        10:
            _3368 = _3241;
        11:
            _3368 = _3247;
        12:
            _3368 = _3253;
        13:
            _3368 = _3259;
        14:
            _3368 = _3265;
        15:
            _3368 = _3271;
        16:
            _3368 = _3277;
        17:
            _3368 = _3283;
        18:
            _3368 = _3289;
        19:
            _3368 = _3295;
        20:
            _3368 = _3301;
        21:
            _3368 = _3307;
        22:
            _3368 = _3313;
        23:
            _3368 = _3319;
        24:
            _3368 = _3325;
        25:
            _3368 = _3331;
        26:
            _3368 = _3337;
        27:
            _3368 = _3343;
        28:
            _3368 = _3349;
        29:
            _3368 = _3355;
        30:
            _3368 = _3361;
        default:
            _3368 = _3367;
        endcase
    end
    assign _40 = _3368;
    assign _8814 = _138 ? _1746 : _40;
    assign _8808 = _43[47:40];
    assign _8807 = _43[39:32];
    assign _8806 = _43[31:24];
    assign _8805 = _43[23:16];
    assign _8804 = _43[15:8];
    assign _3410 = 2'b11;
    assign _3411 = _3375 == _3410;
    assign _3412 = _3372 & _3411;
    assign _3409 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3413 <= _3409;
        else
            if (_3412)
                _3413 <= _75;
    end
    assign _3405 = _3375 == _1738;
    assign _3406 = _3372 & _3405;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3407 <= _3409;
        else
            if (_3406)
                _3407 <= _75;
    end
    assign _3399 = _3375 == _1737;
    assign _3400 = _3372 & _3399;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3401 <= _3409;
        else
            if (_3400)
                _3401 <= _75;
    end
    assign _3392 = 2'b00;
    assign _3377 = _3375 + _1737;
    assign _3378 = _3372 ? _3377 : _3375;
    assign _41 = _3378;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3375 <= _3392;
        else
            _3375 <= _41;
    end
    assign _3393 = _3375 == _3392;
    assign _3394 = _3372 & _3393;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3395 <= _3409;
        else
            if (_3394)
                _3395 <= _75;
    end
    assign _3388 = _3386 + _1737;
    assign _3389 = _3383 ? _3388 : _3386;
    assign _42 = _3389;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3386 <= _3392;
        else
            _3386 <= _42;
    end
    always @* begin
        case (_3386)
        0:
            _3414 = _3395;
        1:
            _3414 = _3401;
        2:
            _3414 = _3407;
        default:
            _3414 = _3413;
        endcase
    end
    assign _43 = _3414;
    assign _8803 = _43[7:0];
    assign _8802 = _1802[2:0];
    always @* begin
        case (_8802)
        0:
            _8809 = _8803;
        1:
            _8809 = _8804;
        2:
            _8809 = _8805;
        3:
            _8809 = _8806;
        4:
            _8809 = _8807;
        default:
            _8809 = _8808;
        endcase
    end
    assign _8811 = _137 ? _1746 : _8809;
    assign _8800 = _46[31:24];
    assign _8799 = _46[23:16];
    assign _8798 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _3415 = ~ f_sweeping;
    assign _3416 = _442 & _3415;
    assign _3418 = _3416 ? _45 : _1710;
    assign _46 = _3418;
    assign _8797 = _46[7:0];
    assign _8796 = _1802[1:0];
    always @* begin
        case (_8796)
        0:
            _8801 = _8797;
        1:
            _8801 = _8798;
        2:
            _8801 = _8799;
        default:
            _8801 = _8800;
        endcase
    end
    assign _3647 = 4'b0000;
    assign _3684 = f_poe == _1746;
    assign _3685 = ~ _3684;
    assign _3682 = _1042 == _1737;
    assign _3686 = _3682 & _3685;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3676 <= _1746;
        else
            _3676 <= _2904;
    end
    assign _3667 = _2904 & _52;
    assign _3668 = ~ _3667;
    assign _3467 = _578[23:16];
    assign _3465 = _1113[86:79];
    assign _3464 = _1107[86:79];
    assign _3463 = _1101[86:79];
    assign _3462 = _507[86:79];
    always @* begin
        case (f_winner)
        0:
            _3466 = _3462;
        1:
            _3466 = _3463;
        2:
            _3466 = _3464;
        default:
            _3466 = _3465;
        endcase
    end
    assign _3468 = f_entry_now ? _3467 : _3466;
    assign _3469 = _3468 & f_a_mask;
    assign _3460 = ~ f_a_mask;
    assign _3461 = f_poe & _3460;
    assign _3470 = _3461 | _3469;
    assign _3510 = _3470 | _3509;
    assign _3511 = _3452 ? _3510 : f_poe;
    assign _3513 = _3444 ? _1746 : _3511;
    assign _3515 = f_start_ok ? _1746 : _3513;
    assign _47 = _3515;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_poe <= _1746;
        else
            f_poe <= _47;
    end
    assign _3669 = f_poe & _3668;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3672 <= _1746;
        else
            _3672 <= _3669;
    end
    assign _3662 = ~ _2904;
    always @* begin
        case (_3020)
        0:
            _3029 = f_lane0_ck;
        1:
            _3029 = f_lane1_ck;
        default:
            _3029 = _3021;
        endcase
    end
    assign _3027 = f_lane1_out & _3021;
    assign _3026 = ~ f_lane1_out;
    assign _3024 = ~ f_lane0_out;
    assign _3025 = _3024 & _3021;
    assign _3023 = f_lane0_out & _3021;
    assign _3022 = ~ f_lane0_out;
    assign _3021 = f_pout[0:0];
    assign _3020 = _2918[2:0];
    always @* begin
        case (_3020)
        0:
            _3028 = _3021;
        1:
            _3028 = f_lane0_out;
        2:
            _3028 = _3022;
        3:
            _3028 = _3023;
        4:
            _3028 = _3025;
        5:
            _3028 = f_lane1_out;
        6:
            _3028 = _3026;
        default:
            _3028 = _3027;
        endcase
    end
    assign _3019 = _2907[0:0];
    assign _3030 = _3019 ? _3029 : _3028;
    always @* begin
        case (_3008)
        0:
            _3017 = f_lane0_ck;
        1:
            _3017 = f_lane1_ck;
        default:
            _3017 = _3009;
        endcase
    end
    assign _3015 = f_lane1_out & _3009;
    assign _3014 = ~ f_lane1_out;
    assign _3012 = ~ f_lane0_out;
    assign _3013 = _3012 & _3009;
    assign _3011 = f_lane0_out & _3009;
    assign _3010 = ~ f_lane0_out;
    assign _3009 = f_pout[1:1];
    assign _3008 = _2918[5:3];
    always @* begin
        case (_3008)
        0:
            _3016 = _3009;
        1:
            _3016 = f_lane0_out;
        2:
            _3016 = _3010;
        3:
            _3016 = _3011;
        4:
            _3016 = _3013;
        5:
            _3016 = f_lane1_out;
        6:
            _3016 = _3014;
        default:
            _3016 = _3015;
        endcase
    end
    assign _3007 = _2907[1:1];
    assign _3018 = _3007 ? _3017 : _3016;
    always @* begin
        case (_2996)
        0:
            _3005 = f_lane0_ck;
        1:
            _3005 = f_lane1_ck;
        default:
            _3005 = _2997;
        endcase
    end
    assign _3003 = f_lane1_out & _2997;
    assign _3002 = ~ f_lane1_out;
    assign _3000 = ~ f_lane0_out;
    assign _3001 = _3000 & _2997;
    assign _2999 = f_lane0_out & _2997;
    assign _2998 = ~ f_lane0_out;
    assign _2997 = f_pout[2:2];
    assign _2996 = _2918[8:6];
    always @* begin
        case (_2996)
        0:
            _3004 = _2997;
        1:
            _3004 = f_lane0_out;
        2:
            _3004 = _2998;
        3:
            _3004 = _2999;
        4:
            _3004 = _3001;
        5:
            _3004 = f_lane1_out;
        6:
            _3004 = _3002;
        default:
            _3004 = _3003;
        endcase
    end
    assign _2995 = _2907[2:2];
    assign _3006 = _2995 ? _3005 : _3004;
    always @* begin
        case (_2984)
        0:
            _2993 = f_lane0_ck;
        1:
            _2993 = f_lane1_ck;
        default:
            _2993 = _2985;
        endcase
    end
    assign _2991 = f_lane1_out & _2985;
    assign _2990 = ~ f_lane1_out;
    assign _2988 = ~ f_lane0_out;
    assign _2989 = _2988 & _2985;
    assign _2987 = f_lane0_out & _2985;
    assign _2986 = ~ f_lane0_out;
    assign _2985 = f_pout[3:3];
    assign _2984 = _2918[11:9];
    always @* begin
        case (_2984)
        0:
            _2992 = _2985;
        1:
            _2992 = f_lane0_out;
        2:
            _2992 = _2986;
        3:
            _2992 = _2987;
        4:
            _2992 = _2989;
        5:
            _2992 = f_lane1_out;
        6:
            _2992 = _2990;
        default:
            _2992 = _2991;
        endcase
    end
    assign _2983 = _2907[3:3];
    assign _2994 = _2983 ? _2993 : _2992;
    always @* begin
        case (_2972)
        0:
            _2981 = f_lane0_ck;
        1:
            _2981 = f_lane1_ck;
        default:
            _2981 = _2973;
        endcase
    end
    assign _2979 = f_lane1_out & _2973;
    assign _2978 = ~ f_lane1_out;
    assign _2976 = ~ f_lane0_out;
    assign _2977 = _2976 & _2973;
    assign _2975 = f_lane0_out & _2973;
    assign _2974 = ~ f_lane0_out;
    assign _2973 = f_pout[4:4];
    assign _2972 = _2918[14:12];
    always @* begin
        case (_2972)
        0:
            _2980 = _2973;
        1:
            _2980 = f_lane0_out;
        2:
            _2980 = _2974;
        3:
            _2980 = _2975;
        4:
            _2980 = _2977;
        5:
            _2980 = f_lane1_out;
        6:
            _2980 = _2978;
        default:
            _2980 = _2979;
        endcase
    end
    assign _2971 = _2907[4:4];
    assign _2982 = _2971 ? _2981 : _2980;
    always @* begin
        case (_2960)
        0:
            _2969 = f_lane0_ck;
        1:
            _2969 = f_lane1_ck;
        default:
            _2969 = _2961;
        endcase
    end
    assign _2967 = f_lane1_out & _2961;
    assign _2966 = ~ f_lane1_out;
    assign _2964 = ~ f_lane0_out;
    assign _2965 = _2964 & _2961;
    assign _2963 = f_lane0_out & _2961;
    assign _2962 = ~ f_lane0_out;
    assign _2961 = f_pout[5:5];
    assign _2960 = _2918[17:15];
    always @* begin
        case (_2960)
        0:
            _2968 = _2961;
        1:
            _2968 = f_lane0_out;
        2:
            _2968 = _2962;
        3:
            _2968 = _2963;
        4:
            _2968 = _2965;
        5:
            _2968 = f_lane1_out;
        6:
            _2968 = _2966;
        default:
            _2968 = _2967;
        endcase
    end
    assign _2959 = _2907[5:5];
    assign _2970 = _2959 ? _2969 : _2968;
    always @* begin
        case (_2948)
        0:
            _2957 = f_lane0_ck;
        1:
            _2957 = f_lane1_ck;
        default:
            _2957 = _2949;
        endcase
    end
    assign _2955 = f_lane1_out & _2949;
    assign _2954 = ~ f_lane1_out;
    assign _2952 = ~ f_lane0_out;
    assign _2953 = _2952 & _2949;
    assign _2951 = f_lane0_out & _2949;
    assign _2950 = ~ f_lane0_out;
    assign _2949 = f_pout[6:6];
    assign _2948 = _2918[20:18];
    always @* begin
        case (_2948)
        0:
            _2956 = _2949;
        1:
            _2956 = f_lane0_out;
        2:
            _2956 = _2950;
        3:
            _2956 = _2951;
        4:
            _2956 = _2953;
        5:
            _2956 = f_lane1_out;
        6:
            _2956 = _2954;
        default:
            _2956 = _2955;
        endcase
    end
    assign _2947 = _2907[6:6];
    assign _2958 = _2947 ? _2957 : _2956;
    assign _3553 = _2753 & _3550;
    assign _3550 = _2443[2:2];
    assign _3551 = ~ _3550;
    assign _3552 = f_strobe1 ? _3551 : _2943;
    assign _3554 = _3541 ? _3553 : _3552;
    assign _3556 = _3535 ? _1510 : _3554;
    assign _48 = _3556;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2943 <= _1510;
        else
            _2943 <= _48;
    end
    assign _2940 = _2443[1:1];
    assign f_lane1_ck = _2940 ^ _2943;
    assign _3594 = _2406 & _3591;
    assign _3591 = _2090[2:2];
    assign _3592 = ~ _3591;
    assign _3593 = f_strobe0 ? _3592 : _2938;
    assign _3595 = _3582 ? _3594 : _3593;
    assign _3597 = _3576 ? _1510 : _3595;
    assign _49 = _3597;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2938 <= _1510;
        else
            _2938 <= _49;
    end
    assign _2935 = _2090[1:1];
    assign f_lane0_ck = _2935 ^ _2938;
    always @* begin
        case (_2919)
        0:
            _2945 = f_lane0_ck;
        1:
            _2945 = f_lane1_ck;
        default:
            _2945 = _2923;
        endcase
    end
    assign _2933 = f_lane1_out & _2923;
    assign _2932 = ~ f_lane1_out;
    assign _2928 = ~ f_lane0_out;
    assign _2929 = _2928 & _2923;
    assign _2927 = f_lane0_out & _2923;
    assign _2926 = ~ f_lane0_out;
    assign _3622 = _3621[3:0];
    assign _3624 = { _3622,
                     _3647 };
    assign _3618 = _3617[5:0];
    assign _3620 = { _3618,
                     _3392 };
    assign _3614 = f_tx_sr[6:0];
    assign _3616 = { _3614,
                     _1510 };
    assign _3613 = f_w_tx_pin[0:0];
    assign _3617 = _3613 ? _3616 : f_tx_sr;
    assign _3612 = f_w_tx_pin[1:1];
    assign _3621 = _3612 ? _3620 : _3617;
    assign _3611 = f_w_tx_pin[2:2];
    assign _3625 = _3611 ? _3624 : _3621;
    assign _3626 = _3625 & _3509;
    assign _3505 = _3504[3:0];
    assign _3507 = { _3505,
                     _3647 };
    assign _3501 = _3500[5:0];
    assign _3503 = { _3501,
                     _3392 };
    assign _3497 = _3496[6:0];
    assign _3499 = { _3497,
                     _1510 };
    assign _3494 = 8'b00001111;
    assign _3493 = 8'b00000011;
    assign _3492 = 8'b00000001;
    always @* begin
        case (_3491)
        0:
            _3496 = _3492;
        1:
            _3496 = _3493;
        2:
            _3496 = _3494;
        default:
            _3496 = _1744;
        endcase
    end
    assign _3486 = f_w_tx_pin[0:0];
    assign _3500 = _3486 ? _3499 : _3496;
    assign _3485 = f_w_tx_pin[1:1];
    assign _3504 = _3485 ? _3503 : _3500;
    assign _3484 = f_w_tx_pin[2:2];
    assign _3508 = _3484 ? _3507 : _3504;
    assign _3471 = ~ f_entry_now;
    assign f_a_tx_en = _3471 & _3476;
    assign _3509 = f_a_tx_en ? _3508 : _1746;
    assign _3609 = ~ _3509;
    assign _3605 = _578[15:8];
    assign _3603 = _1113[78:71];
    assign _3602 = _1107[78:71];
    assign _3601 = _1101[78:71];
    assign _3600 = _507[78:71];
    always @* begin
        case (f_winner)
        0:
            _3604 = _3600;
        1:
            _3604 = _3601;
        2:
            _3604 = _3602;
        default:
            _3604 = _3603;
        endcase
    end
    assign _3606 = f_entry_now ? _3605 : _3604;
    assign _3607 = _3606 & f_a_mask;
    assign _3458 = _578[7:0];
    assign _3456 = _1113[70:63];
    assign _3455 = _1107[70:63];
    assign _3454 = _1101[70:63];
    assign _3453 = _507[70:63];
    always @* begin
        case (f_winner)
        0:
            _3457 = _3453;
        1:
            _3457 = _3454;
        2:
            _3457 = _3455;
        default:
            _3457 = _3456;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3458 : _3457;
    assign _3598 = ~ f_a_mask;
    assign _3599 = f_pout & _3598;
    assign _3608 = _3599 | _3607;
    assign _3610 = _3608 & _3609;
    assign _3627 = _3610 | _3626;
    assign _3450 = _1042 == _3392;
    assign f_drive = _3450 | _1044;
    assign _3452 = f_act_en & f_drive;
    assign _3628 = _3452 ? _3627 : f_pout;
    assign _3630 = f_start_ok ? _1746 : _3628;
    assign _50 = _3630;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pout <= _1746;
        else
            f_pout <= _50;
    end
    assign _2923 = f_pout[7:7];
    assign _2918 = { _2911,
                     _2914,
                     _2917 };
    assign _2919 = _2918[23:21];
    always @* begin
        case (_2919)
        0:
            _2934 = _2923;
        1:
            _2934 = f_lane0_out;
        2:
            _2934 = _2926;
        3:
            _2934 = _2927;
        4:
            _2934 = _2929;
        5:
            _2934 = f_lane1_out;
        6:
            _2934 = _2932;
        default:
            _2934 = _2933;
        endcase
    end
    assign _3639 = 6'b111110;
    assign _3638 = _1802[5:0];
    assign _3640 = _3638 == _3639;
    assign _3641 = _3637 & _3640;
    assign _3642 = _3641 ? _1721 : _2907;
    assign _51 = _3642;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2907 <= _1746;
        else
            _2907 <= _51;
    end
    assign _2908 = _2907[7:7];
    assign _2946 = _2908 ? _2945 : _2934;
    assign _3031 = { _2946,
                     _2958,
                     _2970,
                     _2982,
                     _2994,
                     _3006,
                     _3018,
                     _3030 };
    assign _52 = _3031;
    assign _3663 = _52 & _3662;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3666 <= _1746;
        else
            _3666 <= _3663;
    end
    assign _3673 = _3666 & _3672;
    assign _3677 = _3673 & _3676;
    assign _3679 = _3677 == _1746;
    assign _3680 = ~ _3679;
    assign _3658 = 3'b100;
    assign _3659 = _3658 < f_beat;
    assign _3660 = f_in_fetch & _3659;
    assign _3657 = _440 == _3410;
    assign _3661 = _3657 | _3660;
    assign _3653 = f_rx_used < f_rx_rc;
    assign _3651 = 6'b100000;
    assign _3652 = _3651 < f_rx_used;
    assign _3654 = _3652 | _3653;
    assign _3650 = _3651 < _380;
    assign _3655 = _3650 | _3654;
    assign f_trip_now = { _3655,
                          _3661,
                          _3680,
                          _3686 };
    assign _3688 = trip_r | f_trip_now;
    assign _3690 = _3645 ? _3647 : _3688;
    assign _53 = _3690;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            trip_r <= _3647;
        else
            trip_r <= _53;
    end
    assign _54 = trip_r;
    assign _3694 = 1'b1;
    assign _3695 = tr_full ? _3694 : _3693;
    assign _3696 = _485 ? _3695 : _3693;
    assign _3698 = f_start_ok ? _1510 : _3696;
    assign _55 = _3698;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3693 <= _1510;
        else
            _3693 <= _55;
    end
    assign _56 = _3693;
    assign _57 = tr_full;
    assign _8790 = { _57,
                     _56,
                     _3392,
                     _54 };
    assign _8788 = _77[31:24];
    assign _8787 = _77[23:16];
    assign _8786 = _77[15:8];
    assign _4346 = 32'b00000000010000000000000000000111;
    assign _4344 = _4340[31:31];
    assign _4347 = _4344 ? _4346 : _1710;
    assign _4336 = _4332[31:31];
    assign _4339 = _4336 ? _4346 : _1710;
    assign _4328 = _4324[31:31];
    assign _4331 = _4328 ? _4346 : _1710;
    assign _4320 = _4316[31:31];
    assign _4323 = _4320 ? _4346 : _1710;
    assign _4312 = _4308[31:31];
    assign _4315 = _4312 ? _4346 : _1710;
    assign _4304 = _4300[31:31];
    assign _4307 = _4304 ? _4346 : _1710;
    assign _4296 = _4292[31:31];
    assign _4299 = _4296 ? _4346 : _1710;
    assign _4288 = _4284[31:31];
    assign _4291 = _4288 ? _4346 : _1710;
    assign _4280 = _4276[31:31];
    assign _4283 = _4280 ? _4346 : _1710;
    assign _4272 = _4268[31:31];
    assign _4275 = _4272 ? _4346 : _1710;
    assign _4264 = _4260[31:31];
    assign _4267 = _4264 ? _4346 : _1710;
    assign _4256 = _4252[31:31];
    assign _4259 = _4256 ? _4346 : _1710;
    assign _4248 = _4244[31:31];
    assign _4251 = _4248 ? _4346 : _1710;
    assign _4240 = _4236[31:31];
    assign _4243 = _4240 ? _4346 : _1710;
    assign _4232 = _4228[31:31];
    assign _4235 = _4232 ? _4346 : _1710;
    assign _4224 = _4220[31:31];
    assign _4227 = _4224 ? _4346 : _1710;
    assign _4216 = _4212[31:31];
    assign _4219 = _4216 ? _4346 : _1710;
    assign _4208 = _4204[31:31];
    assign _4211 = _4208 ? _4346 : _1710;
    assign _4200 = _4196[31:31];
    assign _4203 = _4200 ? _4346 : _1710;
    assign _4192 = _4188[31:31];
    assign _4195 = _4192 ? _4346 : _1710;
    assign _4184 = _75[7:0];
    assign _4167 = _4057 - _4162;
    assign _3706 = 29'b00000000000000000000000000000;
    assign _3708 = 29'b00000000000000000000000000001;
    assign _3709 = ts_hi_m1_n - _3708;
    assign _3703 = 3'b111;
    assign _3702 = ts_reg[2:0];
    assign _3704 = _3702 == _3703;
    assign _3710 = _3704 ? _3709 : ts_hi_m1_n;
    assign _58 = _3710;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            ts_hi_m1_n <= _3706;
        else
            ts_hi_m1_n <= _58;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4164 = ts_reg[31:3];
    assign _3730 = 3'b001;
    assign _3728 = _3715 + _3730;
    assign _3724 = _3715 == _3703;
    assign _3725 = ~ _3724;
    assign _3722 = _1090[0:0];
    assign _3726 = _3722 & _3725;
    assign _3729 = _3726 ? _3728 : _3715;
    assign _3719 = _1090[0:0];
    assign _3720 = ~ _3719;
    assign _3717 = f_changed[0:0];
    assign _3716 = f_chg_now[0:0];
    assign _3718 = _3716 & _3717;
    assign _3721 = _3718 & _3720;
    assign _3731 = _3721 ? _3730 : _3729;
    assign _3712 = _440 == _1737;
    assign _3732 = _3712 ? _3731 : _3715;
    assign _59 = _3732;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3715 <= _1518;
        else
            _3715 <= _59;
    end
    assign _4155 = _1090[0:0];
    assign _4157 = _4155 ? _3715 : _1518;
    assign _3749 = _3736 + _3730;
    assign _3745 = _3736 == _3703;
    assign _3746 = ~ _3745;
    assign _3743 = _1090[1:1];
    assign _3747 = _3743 & _3746;
    assign _3750 = _3747 ? _3749 : _3736;
    assign _3740 = _1090[1:1];
    assign _3741 = ~ _3740;
    assign _3738 = f_changed[1:1];
    assign _3737 = f_chg_now[1:1];
    assign _3739 = _3737 & _3738;
    assign _3742 = _3739 & _3741;
    assign _3752 = _3742 ? _3730 : _3750;
    assign _3733 = _440 == _1737;
    assign _3753 = _3733 ? _3752 : _3736;
    assign _60 = _3753;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3736 <= _1518;
        else
            _3736 <= _60;
    end
    assign _4152 = _1090[1:1];
    assign _4154 = _4152 ? _3736 : _1518;
    assign _4158 = _4114 ? _4157 : _4154;
    assign _3770 = _3757 + _3730;
    assign _3766 = _3757 == _3703;
    assign _3767 = ~ _3766;
    assign _3764 = _1090[2:2];
    assign _3768 = _3764 & _3767;
    assign _3771 = _3768 ? _3770 : _3757;
    assign _3761 = _1090[2:2];
    assign _3762 = ~ _3761;
    assign _3759 = f_changed[2:2];
    assign _3758 = f_chg_now[2:2];
    assign _3760 = _3758 & _3759;
    assign _3763 = _3760 & _3762;
    assign _3773 = _3763 ? _3730 : _3771;
    assign _3754 = _440 == _1737;
    assign _3774 = _3754 ? _3773 : _3757;
    assign _61 = _3774;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3757 <= _1518;
        else
            _3757 <= _61;
    end
    assign _4148 = _1090[2:2];
    assign _4150 = _4148 ? _3757 : _1518;
    assign _3791 = _3778 + _3730;
    assign _3787 = _3778 == _3703;
    assign _3788 = ~ _3787;
    assign _3785 = _1090[3:3];
    assign _3789 = _3785 & _3788;
    assign _3792 = _3789 ? _3791 : _3778;
    assign _3782 = _1090[3:3];
    assign _3783 = ~ _3782;
    assign _3780 = f_changed[3:3];
    assign _3779 = f_chg_now[3:3];
    assign _3781 = _3779 & _3780;
    assign _3784 = _3781 & _3783;
    assign _3794 = _3784 ? _3730 : _3792;
    assign _3775 = _440 == _1737;
    assign _3795 = _3775 ? _3794 : _3778;
    assign _62 = _3795;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3778 <= _1518;
        else
            _3778 <= _62;
    end
    assign _4145 = _1090[3:3];
    assign _4147 = _4145 ? _3778 : _1518;
    assign _4151 = _4117 ? _4150 : _4147;
    assign _4159 = _4116 ? _4158 : _4151;
    assign _3812 = _3799 + _3730;
    assign _3808 = _3799 == _3703;
    assign _3809 = ~ _3808;
    assign _3806 = _1090[4:4];
    assign _3810 = _3806 & _3809;
    assign _3813 = _3810 ? _3812 : _3799;
    assign _3803 = _1090[4:4];
    assign _3804 = ~ _3803;
    assign _3801 = f_changed[4:4];
    assign _3800 = f_chg_now[4:4];
    assign _3802 = _3800 & _3801;
    assign _3805 = _3802 & _3804;
    assign _3815 = _3805 ? _3730 : _3813;
    assign _3796 = _440 == _1737;
    assign _3816 = _3796 ? _3815 : _3799;
    assign _63 = _3816;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3799 <= _1518;
        else
            _3799 <= _63;
    end
    assign _4140 = _1090[4:4];
    assign _4142 = _4140 ? _3799 : _1518;
    assign _3833 = _3820 + _3730;
    assign _3829 = _3820 == _3703;
    assign _3830 = ~ _3829;
    assign _3827 = _1090[5:5];
    assign _3831 = _3827 & _3830;
    assign _3834 = _3831 ? _3833 : _3820;
    assign _3824 = _1090[5:5];
    assign _3825 = ~ _3824;
    assign _3822 = f_changed[5:5];
    assign _3821 = f_chg_now[5:5];
    assign _3823 = _3821 & _3822;
    assign _3826 = _3823 & _3825;
    assign _3836 = _3826 ? _3730 : _3834;
    assign _3817 = _440 == _1737;
    assign _3837 = _3817 ? _3836 : _3820;
    assign _64 = _3837;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3820 <= _1518;
        else
            _3820 <= _64;
    end
    assign _4137 = _1090[5:5];
    assign _4139 = _4137 ? _3820 : _1518;
    assign _4143 = _4121 ? _4142 : _4139;
    assign _3854 = _3841 + _3730;
    assign _3850 = _3841 == _3703;
    assign _3851 = ~ _3850;
    assign _3848 = _1090[6:6];
    assign _3852 = _3848 & _3851;
    assign _3855 = _3852 ? _3854 : _3841;
    assign _3845 = _1090[6:6];
    assign _3846 = ~ _3845;
    assign _3843 = f_changed[6:6];
    assign _3842 = f_chg_now[6:6];
    assign _3844 = _3842 & _3843;
    assign _3847 = _3844 & _3846;
    assign _3857 = _3847 ? _3730 : _3855;
    assign _3838 = _440 == _1737;
    assign _3858 = _3838 ? _3857 : _3841;
    assign _65 = _3858;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3841 <= _1518;
        else
            _3841 <= _65;
    end
    assign _4133 = _1090[6:6];
    assign _4135 = _4133 ? _3841 : _1518;
    assign _3875 = _3862 + _3730;
    assign _3871 = _3862 == _3703;
    assign _3872 = ~ _3871;
    assign _3869 = _1090[7:7];
    assign _3873 = _3869 & _3872;
    assign _3876 = _3873 ? _3875 : _3862;
    assign _3866 = _1090[7:7];
    assign _3867 = ~ _3866;
    assign _3864 = f_changed[7:7];
    assign _3863 = f_chg_now[7:7];
    assign _3865 = _3863 & _3864;
    assign _3868 = _3865 & _3867;
    assign _3878 = _3868 ? _3730 : _3876;
    assign _3859 = _440 == _1737;
    assign _3879 = _3859 ? _3878 : _3862;
    assign _66 = _3879;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3862 <= _1518;
        else
            _3862 <= _66;
    end
    assign _4130 = _1090[7:7];
    assign _4132 = _4130 ? _3862 : _1518;
    assign _4136 = _4124 ? _4135 : _4132;
    assign _4144 = _4123 ? _4143 : _4136;
    assign _4160 = _4120 ? _4159 : _4144;
    assign _4125 = _1119[7:7];
    assign _4124 = _1119[6:6];
    assign _4126 = _4124 | _4125;
    assign _4122 = _1119[5:5];
    assign _4121 = _1119[4:4];
    assign _4123 = _4121 | _4122;
    assign _4127 = _4123 | _4126;
    assign _4118 = _1119[3:3];
    assign _4117 = _1119[2:2];
    assign _4119 = _4117 | _4118;
    assign _4115 = _1119[1:1];
    assign _4114 = _1119[0:0];
    assign _4116 = _4114 | _4115;
    assign _4120 = _4116 | _4119;
    assign _4128 = _4120 | _4127;
    assign _4161 = _4128 ? _4160 : _1518;
    assign _3898 = _3885 + _3730;
    assign _3894 = _3885 == _3703;
    assign _3895 = ~ _3894;
    assign _3892 = f_changed[0:0];
    assign _3896 = _3892 & _3895;
    assign _3899 = _3896 ? _3898 : _3885;
    assign _3889 = f_changed[0:0];
    assign _3890 = ~ _3889;
    assign _3888 = f_chg_now[0:0];
    assign _3891 = _3888 & _3890;
    assign _3901 = _3891 ? _3730 : _3899;
    assign _3882 = _440 == _1738;
    assign _3887 = _3882 ? _1518 : _3885;
    assign _3880 = _440 == _1737;
    assign _3902 = _3880 ? _3901 : _3887;
    assign _67 = _3902;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3885 <= _1518;
        else
            _3885 <= _67;
    end
    assign _4103 = f_watch[0:0];
    assign _4102 = f_changed[0:0];
    assign _4104 = _4102 & _4103;
    assign _4106 = _4104 ? _3885 : _1518;
    assign _3920 = _3907 + _3730;
    assign _3916 = _3907 == _3703;
    assign _3917 = ~ _3916;
    assign _3914 = f_changed[1:1];
    assign _3918 = _3914 & _3917;
    assign _3921 = _3918 ? _3920 : _3907;
    assign _3911 = f_changed[1:1];
    assign _3912 = ~ _3911;
    assign _3910 = f_chg_now[1:1];
    assign _3913 = _3910 & _3912;
    assign _3923 = _3913 ? _3730 : _3921;
    assign _3904 = _440 == _1738;
    assign _3909 = _3904 ? _1518 : _3907;
    assign _3903 = _440 == _1737;
    assign _3924 = _3903 ? _3923 : _3909;
    assign _68 = _3924;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3907 <= _1518;
        else
            _3907 <= _68;
    end
    assign _4098 = f_watch[1:1];
    assign _4097 = f_changed[1:1];
    assign _4099 = _4097 & _4098;
    assign _4101 = _4099 ? _3907 : _1518;
    assign _4107 = _4101 < _4106;
    assign _4108 = _4107 ? _4106 : _4101;
    assign _3942 = _3929 + _3730;
    assign _3938 = _3929 == _3703;
    assign _3939 = ~ _3938;
    assign _3936 = f_changed[2:2];
    assign _3940 = _3936 & _3939;
    assign _3943 = _3940 ? _3942 : _3929;
    assign _3933 = f_changed[2:2];
    assign _3934 = ~ _3933;
    assign _3932 = f_chg_now[2:2];
    assign _3935 = _3932 & _3934;
    assign _3945 = _3935 ? _3730 : _3943;
    assign _3926 = _440 == _1738;
    assign _3931 = _3926 ? _1518 : _3929;
    assign _3925 = _440 == _1737;
    assign _3946 = _3925 ? _3945 : _3931;
    assign _69 = _3946;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3929 <= _1518;
        else
            _3929 <= _69;
    end
    assign _4091 = f_watch[2:2];
    assign _4090 = f_changed[2:2];
    assign _4092 = _4090 & _4091;
    assign _4094 = _4092 ? _3929 : _1518;
    assign _3964 = _3951 + _3730;
    assign _3960 = _3951 == _3703;
    assign _3961 = ~ _3960;
    assign _3958 = f_changed[3:3];
    assign _3962 = _3958 & _3961;
    assign _3965 = _3962 ? _3964 : _3951;
    assign _3955 = f_changed[3:3];
    assign _3956 = ~ _3955;
    assign _3954 = f_chg_now[3:3];
    assign _3957 = _3954 & _3956;
    assign _3967 = _3957 ? _3730 : _3965;
    assign _3948 = _440 == _1738;
    assign _3953 = _3948 ? _1518 : _3951;
    assign _3947 = _440 == _1737;
    assign _3968 = _3947 ? _3967 : _3953;
    assign _70 = _3968;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3951 <= _1518;
        else
            _3951 <= _70;
    end
    assign _4086 = f_watch[3:3];
    assign _4085 = f_changed[3:3];
    assign _4087 = _4085 & _4086;
    assign _4089 = _4087 ? _3951 : _1518;
    assign _4095 = _4089 < _4094;
    assign _4096 = _4095 ? _4094 : _4089;
    assign _4109 = _4096 < _4108;
    assign _4110 = _4109 ? _4108 : _4096;
    assign _3986 = _3973 + _3730;
    assign _3982 = _3973 == _3703;
    assign _3983 = ~ _3982;
    assign _3980 = f_changed[4:4];
    assign _3984 = _3980 & _3983;
    assign _3987 = _3984 ? _3986 : _3973;
    assign _3977 = f_changed[4:4];
    assign _3978 = ~ _3977;
    assign _3976 = f_chg_now[4:4];
    assign _3979 = _3976 & _3978;
    assign _3989 = _3979 ? _3730 : _3987;
    assign _3970 = _440 == _1738;
    assign _3975 = _3970 ? _1518 : _3973;
    assign _3969 = _440 == _1737;
    assign _3990 = _3969 ? _3989 : _3975;
    assign _71 = _3990;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3973 <= _1518;
        else
            _3973 <= _71;
    end
    assign _4077 = f_watch[4:4];
    assign _4076 = f_changed[4:4];
    assign _4078 = _4076 & _4077;
    assign _4080 = _4078 ? _3973 : _1518;
    assign _4008 = _3995 + _3730;
    assign _4004 = _3995 == _3703;
    assign _4005 = ~ _4004;
    assign _4002 = f_changed[5:5];
    assign _4006 = _4002 & _4005;
    assign _4009 = _4006 ? _4008 : _3995;
    assign _3999 = f_changed[5:5];
    assign _4000 = ~ _3999;
    assign _3998 = f_chg_now[5:5];
    assign _4001 = _3998 & _4000;
    assign _4011 = _4001 ? _3730 : _4009;
    assign _3992 = _440 == _1738;
    assign _3997 = _3992 ? _1518 : _3995;
    assign _3991 = _440 == _1737;
    assign _4012 = _3991 ? _4011 : _3997;
    assign _72 = _4012;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3995 <= _1518;
        else
            _3995 <= _72;
    end
    assign _4072 = f_watch[5:5];
    assign _4071 = f_changed[5:5];
    assign _4073 = _4071 & _4072;
    assign _4075 = _4073 ? _3995 : _1518;
    assign _4081 = _4075 < _4080;
    assign _4082 = _4081 ? _4080 : _4075;
    assign _4030 = _4017 + _3730;
    assign _4026 = _4017 == _3703;
    assign _4027 = ~ _4026;
    assign _4024 = f_changed[6:6];
    assign _4028 = _4024 & _4027;
    assign _4031 = _4028 ? _4030 : _4017;
    assign _4021 = f_changed[6:6];
    assign _4022 = ~ _4021;
    assign _4020 = f_chg_now[6:6];
    assign _4023 = _4020 & _4022;
    assign _4033 = _4023 ? _3730 : _4031;
    assign _4014 = _440 == _1738;
    assign _4019 = _4014 ? _1518 : _4017;
    assign _4013 = _440 == _1737;
    assign _4034 = _4013 ? _4033 : _4019;
    assign _73 = _4034;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4017 <= _1518;
        else
            _4017 <= _73;
    end
    assign _4065 = f_watch[6:6];
    assign _4064 = f_changed[6:6];
    assign _4066 = _4064 & _4065;
    assign _4068 = _4066 ? _4017 : _1518;
    assign _4052 = _4039 + _3730;
    assign _4048 = _4039 == _3703;
    assign _4049 = ~ _4048;
    assign _4046 = f_changed[7:7];
    assign _4050 = _4046 & _4049;
    assign _4053 = _4050 ? _4052 : _4039;
    assign _4043 = f_changed[7:7];
    assign _4044 = ~ _4043;
    assign _4042 = f_chg_now[7:7];
    assign _4045 = _4042 & _4044;
    assign _4055 = _4045 ? _3730 : _4053;
    assign _4036 = _440 == _1738;
    assign _4041 = _4036 ? _1518 : _4039;
    assign _4035 = _440 == _1737;
    assign _4056 = _4035 ? _4055 : _4041;
    assign _74 = _4056;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4039 <= _1518;
        else
            _4039 <= _74;
    end
    assign _4060 = f_watch[7:7];
    assign _4059 = f_changed[7:7];
    assign _4061 = _4059 & _4060;
    assign _4063 = _4061 ? _4039 : _1518;
    assign _4069 = _4063 < _4068;
    assign _4070 = _4069 ? _4068 : _4063;
    assign _4083 = _4070 < _4082;
    assign _4084 = _4083 ? _4082 : _4070;
    assign _4111 = _4084 < _4110;
    assign _4112 = _4111 ? _4110 : _4084;
    assign _4113 = f_unexp_now ? _4112 : _1518;
    assign _4162 = f_amb_now ? _4161 : _4113;
    assign _4057 = ts_reg[2:0];
    assign _4163 = _4057 < _4162;
    assign _4166 = _4163 ? ts_hi_m1 : _4164;
    assign _4168 = { _4166,
                     _4167 };
    assign _4169 = { _4168,
                     _1663,
                     _3077,
                     f_pins_s };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4172 <= _3409;
        else
            _4172 <= _4169;
    end
    assign _75 = _4172;
    assign _4183 = _75[15:10];
    assign _4181 = { _3046,
                     _3046 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3042 <= _3392;
        else
            _3042 <= f_winner;
    end
    assign _4182 = _3042 & _4181;
    assign _3075 = { _3067,
                     f_unexp_now };
    assign _3077 = f_amb_now ? _3392 : _3075;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3080 <= _3392;
        else
            _3080 <= _3077;
    end
    assign _4185 = { _3046,
                     _3093,
                     _3080,
                     _4182,
                     _4183,
                     _4184 };
    assign _4187 = { _4185,
                     _1753 };
    assign _4188 = _4180 ^ _4187;
    assign _4189 = _4188[30:0];
    assign _4191 = { _4189,
                     _1510 };
    assign _4196 = _4191 ^ _4195;
    assign _4197 = _4196[30:0];
    assign _4199 = { _4197,
                     _1510 };
    assign _4204 = _4199 ^ _4203;
    assign _4205 = _4204[30:0];
    assign _4207 = { _4205,
                     _1510 };
    assign _4212 = _4207 ^ _4211;
    assign _4213 = _4212[30:0];
    assign _4215 = { _4213,
                     _1510 };
    assign _4220 = _4215 ^ _4219;
    assign _4221 = _4220[30:0];
    assign _4223 = { _4221,
                     _1510 };
    assign _4228 = _4223 ^ _4227;
    assign _4229 = _4228[30:0];
    assign _4231 = { _4229,
                     _1510 };
    assign _4236 = _4231 ^ _4235;
    assign _4237 = _4236[30:0];
    assign _4239 = { _4237,
                     _1510 };
    assign _4244 = _4239 ^ _4243;
    assign _4245 = _4244[30:0];
    assign _4247 = { _4245,
                     _1510 };
    assign _4252 = _4247 ^ _4251;
    assign _4253 = _4252[30:0];
    assign _4255 = { _4253,
                     _1510 };
    assign _4260 = _4255 ^ _4259;
    assign _4261 = _4260[30:0];
    assign _4263 = { _4261,
                     _1510 };
    assign _4268 = _4263 ^ _4267;
    assign _4269 = _4268[30:0];
    assign _4271 = { _4269,
                     _1510 };
    assign _4276 = _4271 ^ _4275;
    assign _4277 = _4276[30:0];
    assign _4279 = { _4277,
                     _1510 };
    assign _4284 = _4279 ^ _4283;
    assign _4285 = _4284[30:0];
    assign _4287 = { _4285,
                     _1510 };
    assign _4292 = _4287 ^ _4291;
    assign _4293 = _4292[30:0];
    assign _4295 = { _4293,
                     _1510 };
    assign _4300 = _4295 ^ _4299;
    assign _4301 = _4300[30:0];
    assign _4303 = { _4301,
                     _1510 };
    assign _4308 = _4303 ^ _4307;
    assign _4309 = _4308[30:0];
    assign _4311 = { _4309,
                     _1510 };
    assign _4316 = _4311 ^ _4315;
    assign _4317 = _4316[30:0];
    assign _4319 = { _4317,
                     _1510 };
    assign _4324 = _4319 ^ _4323;
    assign _4325 = _4324[30:0];
    assign _4327 = { _4325,
                     _1510 };
    assign _4332 = _4327 ^ _4331;
    assign _4333 = _4332[30:0];
    assign _4335 = { _4333,
                     _1510 };
    assign _4340 = _4335 ^ _4339;
    assign _4341 = _4340[30:0];
    assign _4343 = { _4341,
                     _1510 };
    assign _4348 = _4343 ^ _4347;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3093 <= _1510;
        else
            _3093 <= f_viol_now;
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3046 <= _1510;
        else
            _3046 <= _1649;
    end
    assign _4177 = _3046 | _3093;
    assign _4349 = _4177 ? _4348 : _4180;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4175 <= _1510;
        else
            _4175 <= f_start_ok;
    end
    assign _4176 = f_start_ok | _4175;
    assign _4351 = _4176 ? _1710 : _4349;
    assign _76 = _4351;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4180 <= _1710;
        else
            _4180 <= _76;
    end
    assign _77 = _4180;
    assign _8785 = _77[7:0];
    assign _8784 = _1802[2:0];
    always @* begin
        case (_8784)
        0:
            _8791 = _8785;
        1:
            _8791 = _8786;
        2:
            _8791 = _8787;
        3:
            _8791 = _8788;
        4:
            _8791 = _8790;
        5:
            _8791 = _1031;
        6:
            _8791 = _2907;
        default:
            _8791 = _976;
        endcase
    end
    assign _8782 = { _1518,
                     _5992 };
    assign _8780 = { _1518,
                     _5995 };
    assign _8778 = { _1518,
                     _5998 };
    assign _8776 = { _1518,
                     _6001 };
    assign _8774 = { _1518,
                     _6004 };
    assign _8772 = { _1518,
                     _6007 };
    assign _8770 = { _1518,
                     _6010 };
    assign _8768 = { _1518,
                     _6013 };
    assign _8766 = _1802[2:0];
    always @* begin
        case (_8766)
        0:
            _8783 = _8768;
        1:
            _8783 = _8770;
        2:
            _8783 = _8772;
        3:
            _8783 = _8774;
        4:
            _8783 = _8776;
        5:
            _8783 = _8778;
        6:
            _8783 = _8780;
        default:
            _8783 = _8782;
        endcase
    end
    assign _8765 = _1802[3:3];
    assign _8792 = _8765 ? _8791 : _8783;
    assign _78 = _1796;
    assign _8762 = { _1518,
                     _6051 };
    assign _8760 = _79[15:8];
    assign _79 = _4354;
    assign _8759 = _79[7:0];
    assign _80 = _911;
    assign _8757 = _81[23:20];
    assign _8758 = { _3647,
                     _8757 };
    assign _8755 = _81[19:12];
    assign _8753 = _81[11:8];
    assign _8754 = { _3647,
                     _8753 };
    assign _4355 = { _1936,
                     _1864 };
    assign _81 = _4355;
    assign _8751 = _81[7:0];
    assign _8750 = _88[39:32];
    assign _8749 = _88[31:24];
    assign _8748 = _88[23:16];
    assign _8747 = _88[15:8];
    assign _4388 = _4382 + _3492;
    assign _4384 = _4382 == _1744;
    assign _4385 = ~ _4384;
    assign _4376 = ~ g_rx_push_0;
    assign _4373 = _2414 == _1518;
    assign _4374 = ~ _4373;
    assign _4370 = _1849 | _985;
    assign _4367 = ~ _2377;
    assign _4368 = _3575 & _4367;
    assign _4369 = _4368 & _1839;
    assign _4371 = _4369 & _4370;
    assign _4375 = _4371 & _4374;
    assign _4377 = _4375 & _4376;
    assign _4366 = _4361 & _4365;
    assign _4378 = _4366 | _4377;
    assign _4379 = _4378 | _130;
    assign _4386 = _4379 & _4385;
    assign _4389 = _4386 ? _4388 : _4382;
    assign _4391 = _4358 ? _1746 : _4389;
    assign _82 = _4391;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4382 <= _1746;
        else
            _4382 <= _82;
    end
    assign _4427 = _4421 + _3492;
    assign _4423 = _4421 == _1744;
    assign _4424 = ~ _4423;
    assign _4415 = ~ g_rx_push;
    assign _4412 = _2761 == _1518;
    assign _4413 = ~ _4412;
    assign _4409 = _1921 | _999;
    assign _4406 = ~ _2724;
    assign _4407 = _3534 & _4406;
    assign _4408 = _4407 & _1911;
    assign _4410 = _4408 & _4409;
    assign _4414 = _4410 & _4413;
    assign _4416 = _4414 & _4415;
    assign _4365 = _4362 ? _4364 : _925;
    assign _4404 = _4401 & _4365;
    assign _4405 = _4403 | _4404;
    assign _4417 = _4405 | _4416;
    assign _4418 = _4417 | _129;
    assign _4425 = _4418 & _4424;
    assign _4428 = _4425 ? _4427 : _4421;
    assign _4430 = _4358 ? _1746 : _4428;
    assign _83 = _4430;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4421 <= _1746;
        else
            _4421 <= _83;
    end
    assign _4475 = _4469 + _3492;
    assign _4471 = _4469 == _1744;
    assign _4472 = ~ _4471;
    assign _4465 = _4462 & _925;
    assign _4466 = _4464 | _4465;
    assign _4473 = _4466 & _4472;
    assign _4476 = _4473 ? _4475 : _4469;
    assign _4478 = _4358 ? _1746 : _4476;
    assign _84 = _4478;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4469 <= _1746;
        else
            _4469 <= _84;
    end
    assign _4488 = _4482 + _3492;
    assign _4484 = _4482 == _1744;
    assign _4485 = ~ _4484;
    assign _4486 = _4479 & _4485;
    assign _4489 = _4486 ? _4488 : _4482;
    assign _4491 = _4358 ? _1746 : _4489;
    assign _85 = _4491;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4482 <= _1746;
        else
            _4482 <= _85;
    end
    assign _4521 = _4515 + _3492;
    assign _4517 = _4515 == _1744;
    assign _4518 = ~ _4517;
    assign _4512 = _4508 | _4511;
    assign _4519 = _4512 & _4518;
    assign _4522 = _4519 ? _4521 : _4515;
    assign _4502 = _1721[5:5];
    assign _4501 = _4499 == _3647;
    assign _4503 = _4501 ? _4502 : _1510;
    assign _4504 = _4497 ? _4503 : _1510;
    assign _86 = _4504;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4358 <= _1510;
        else
            _4358 <= _86;
    end
    assign _4524 = _4358 ? _1746 : _4522;
    assign _87 = _4524;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4515 <= _1746;
        else
            _4515 <= _87;
    end
    assign _4525 = { _4515,
                     _4482,
                     _4469,
                     _4421,
                     _4382 };
    assign _88 = _4525;
    assign _8746 = _88[7:0];
    assign _8745 = _1802[3:0];
    always @* begin
        case (_8745)
        0:
            _8763 = _8746;
        1:
            _8763 = _8747;
        2:
            _8763 = _8748;
        3:
            _8763 = _8749;
        4:
            _8763 = _8750;
        5:
            _8763 = _8751;
        6:
            _8763 = _8754;
        7:
            _8763 = _8755;
        8:
            _8763 = _8758;
        9:
            _8763 = _80;
        10:
            _8763 = _8759;
        11:
            _8763 = _8760;
        12:
            _8763 = _8762;
        13:
            _8763 = _482;
        14:
            _8763 = _462;
        default:
            _8763 = _78;
        endcase
    end
    assign _8742 = { _3178,
                     _1014 };
    assign _89 = _1887;
    assign _8740 = { gnd,
                     _89 };
    assign _8739 = { _1518,
                     _3108 };
    assign _8736 = _3096[4:0];
    assign _8734 = _3096[5:5];
    assign _8737 = { _8734,
                     _3392,
                     _8736 };
    assign _8733 = 8'b01000000;
    assign _8732 = 8'b00100000;
    assign _8731 = 8'b00100100;
    assign _8730 = 8'b00000100;
    assign _4574 = _2745 & _4573;
    assign _4579 = _4574 & _4578;
    assign _4563 = _2398 & _4562;
    assign _4568 = _4563 & _4567;
    assign _4580 = _4568 | _4579;
    assign _4557 = _4556 & f_tx_empty;
    assign _4581 = _4557 | _4580;
    assign _4586 = _4581 ? _3694 : _4584;
    assign _4588 = _3645 ? _1510 : _4586;
    assign _90 = _4588;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4584 <= _1510;
        else
            _4584 <= _90;
    end
    assign _91 = _4584;
    assign _4604 = _4556 & _4603;
    assign _4609 = _4604 ? _3694 : _4607;
    assign _4611 = _3645 ? _1510 : _4609;
    assign _92 = _4611;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4607 <= _1510;
        else
            _4607 <= _92;
    end
    assign _93 = _4607;
    assign _94 = f_sweeping;
    assign _95 = f_image_valid;
    assign _8729 = { _95,
                     _94,
                     _93,
                     _91,
                     _3647 };
    assign _4618 = 4'b0010;
    assign _4617 = _1802[3:0];
    assign _4619 = _4617 == _4618;
    assign _4620 = _4619 ? _1721 : _2911;
    assign _4621 = _4616 ? _4620 : _2911;
    assign _96 = _4621;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2911 <= _1746;
        else
            _2911 <= _96;
    end
    assign _4623 = 4'b0001;
    assign _4622 = _1802[3:0];
    assign _4624 = _4622 == _4623;
    assign _4625 = _4624 ? _1721 : _2914;
    assign _4626 = _4616 ? _4625 : _2914;
    assign _97 = _4626;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2914 <= _1746;
        else
            _2914 <= _97;
    end
    assign _4627 = _1802[3:0];
    assign _4629 = _4627 == _3647;
    assign _4630 = _4629 ? _1721 : _2917;
    assign _4631 = _4616 ? _4630 : _2917;
    assign _98 = _4631;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2917 <= _1746;
        else
            _2917 <= _98;
    end
    assign _8727 = _1802[3:0];
    always @* begin
        case (_8727)
        0:
            _8743 = _2917;
        1:
            _8743 = _2914;
        2:
            _8743 = _2911;
        3:
            _8743 = _8729;
        4:
            _8743 = _8730;
        5:
            _8743 = _8731;
        6:
            _8743 = _8732;
        7:
            _8743 = _8733;
        8:
            _8743 = _5007;
        9:
            _8743 = _5015;
        10:
            _8743 = _5023;
        11:
            _8743 = _5031;
        12:
            _8743 = _8737;
        13:
            _8743 = _8739;
        14:
            _8743 = _8740;
        default:
            _8743 = _8742;
        endcase
    end
    assign _8725 = _101[15:8];
    assign _4667 = _4665 ? _3730 : _4638;
    assign _4635 = 3'b010;
    assign _4637 = f_lane0_out ? _3658 : _4635;
    assign _4638 = _3570 ? _4637 : _4634;
    assign _4668 = _2306 ? _4667 : _4638;
    assign _4670 = _2368 ? _1518 : _4668;
    assign _4672 = _3575 ? _1518 : _4670;
    assign _99 = _4672;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4634 <= _1518;
        else
            _4634 <= _99;
    end
    assign _4715 = { _985,
                     _988,
                     _991,
                     _994,
                     gnd,
                     _4634 };
    assign _4708 = _4706 ? _3730 : _4679;
    assign _4678 = f_lane1_out ? _3658 : _4635;
    assign _4679 = _3529 ? _4678 : _4675;
    assign _4709 = _2653 ? _4708 : _4679;
    assign _4711 = _2715 ? _1518 : _4709;
    assign _4713 = _3534 ? _1518 : _4711;
    assign _100 = _4713;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4675 <= _1518;
        else
            _4675 <= _100;
    end
    assign _4714 = { _999,
                     _1002,
                     _1021,
                     _1028,
                     gnd,
                     _4675 };
    assign _4716 = { _4714,
                     _4715 };
    assign _101 = _4716;
    assign _8724 = _101[7:0];
    assign _8723 = _4722[23:16];
    assign _8722 = _4722[15:8];
    assign _4732 = _104[31:8];
    assign _4729 = 16'b0000000000001000;
    assign _4730 = _1802 == _4729;
    assign _4727 = _1705 == _1518;
    assign _4725 = _1697 & _1702;
    assign _4728 = _4725 & _4727;
    assign _4731 = _4728 & _4730;
    assign _4733 = _4731 ? _4732 : _4722;
    assign _4734 = _4724 ? _4733 : _4722;
    assign _4735 = _4719 ? _4734 : _4722;
    assign _102 = _4735;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4722 <= _487;
        else
            _4722 <= _102;
    end
    assign _8721 = _4722[7:0];
    assign _4736 = 32'b00000000000000000000000000000001;
    assign _4737 = ts_reg + _4736;
    assign _103 = _4737;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            ts_reg <= _1710;
        else
            ts_reg <= _103;
    end
    assign _104 = ts_reg;
    assign _8720 = _104[7:0];
    assign _105 = _1663;
    assign _8719 = { _3392,
                     _105 };
    assign _4820 = _4816 ? _4808 : _4819;
    assign _4822 = _3645 ? _1518 : _4820;
    assign _106 = _4822;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4819 <= _1518;
        else
            _4819 <= _106;
    end
    assign _107 = _4819;
    assign _4815 = ~ _4814;
    assign _4805 = _4747 ? _3730 : _4635;
    assign _4801 = 3'b011;
    assign _4802 = _4774 ? _4801 : _3658;
    assign _4806 = _4766 ? _4805 : _4802;
    assign _4797 = 3'b101;
    assign _4796 = 3'b110;
    assign _4798 = _4786 ? _4797 : _4796;
    assign _4799 = _4791 ? _4798 : _3703;
    assign _4807 = _4782 ? _4806 : _4799;
    assign _4790 = _4789 & _4362;
    assign _4783 = _1822 | _1774;
    assign _4784 = _4783 | _4755;
    assign _4785 = _4784 | _2830;
    assign _4786 = f_sweeping & _4785;
    assign _4791 = _4786 | _4790;
    assign _4792 = _4791 | _2841;
    assign _4776 = _3438 & _1653;
    assign _4777 = ~ _4776;
    assign _4775 = f_image_valid & _3436;
    assign _4778 = _4775 & _4777;
    assign _4779 = ~ _4778;
    assign _4780 = _3421 & _4779;
    assign _4772 = _4769[1:1];
    assign _4773 = _4772 & _1922;
    assign _4830 = _1802[5:5];
    assign _4832 = _4830 == _1510;
    assign _4834 = _4832 ? _1737 : _3392;
    assign _4827 = _1802[5:5];
    assign _4829 = _4827 == _3694;
    assign _4836 = _4829 ? _1738 : _4834;
    assign _4837 = _4825 ? _4836 : _3392;
    assign _108 = _4837;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4769 <= _3392;
        else
            _4769 <= _108;
    end
    assign _4770 = _4769[0:0];
    assign _4771 = _4770 & _1850;
    assign _4774 = _4771 | _4773;
    assign _4781 = _4774 | _4780;
    assign _109 = _485;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tw_v <= _1510;
        else
            f_tw_v <= _109;
    end
    assign _4763 = _1774 | _4755;
    assign _4764 = _4763 & f_tw_v;
    assign _110 = _1659;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1730 <= _1510;
        else
            _1730 <= _110;
    end
    assign _4760 = _1659 | _1730;
    assign _4759 = _1774 & _442;
    assign _4761 = _4759 & _4760;
    assign _4757 = ~ _442;
    assign _4754 = _1705 == _4635;
    assign _4749 = _1689 == _1518;
    assign _4750 = _4719 & _4749;
    assign _4751 = _4750 & _1697;
    assign _4752 = _4751 & _1702;
    assign _4755 = _4752 & _4754;
    assign _1803 = _1802[1:0];
    assign _1805 = _1803 == _3410;
    assign _4840 = _1805 ? _3694 : _1510;
    assign _1707 = _1705 == _4635;
    assign _1708 = _1704 & _1707;
    assign _4841 = _1708 ? _4840 : _1510;
    assign _111 = _4841;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1774 <= _1510;
        else
            _1774 <= _111;
    end
    assign _4756 = _1774 | _4755;
    assign _4758 = _4756 & _4757;
    assign _4762 = _4758 | _4761;
    assign _4765 = _4762 | _4764;
    assign _4746 = ~ _442;
    assign _4844 = 16'b0000000001001001;
    assign _4845 = _1802 == _4844;
    assign _4842 = 16'b0000000001001000;
    assign _4843 = _1802 == _4842;
    assign _4846 = _4843 | _4845;
    assign _4847 = _3633 & _4846;
    assign _4850 = _4847 ? _3694 : _1510;
    assign _112 = _4850;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4744 <= _1510;
        else
            _4744 <= _112;
    end
    assign _4741 = _1822 | _4740;
    assign _4745 = _4741 | _4744;
    assign _4747 = _4745 & _4746;
    assign _4766 = _4747 | _4765;
    assign _4782 = _4766 | _4781;
    assign _4793 = _4782 | _4792;
    assign _4808 = _4793 ? _4807 : _1518;
    assign _4810 = _4808 == _1518;
    assign _4811 = ~ _4810;
    assign _4816 = _4811 & _4815;
    assign _4857 = _4816 ? _3694 : _4814;
    assign _4853 = _1721[3:3];
    assign _4852 = _4499 == _3647;
    assign _4854 = _4852 ? _4853 : _1510;
    assign _4855 = _4497 ? _4854 : _1510;
    assign _113 = _4855;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3645 <= _1510;
        else
            _3645 <= _113;
    end
    assign _4859 = _3645 ? _1510 : _4857;
    assign _114 = _4859;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4814 <= _1510;
        else
            _4814 <= _114;
    end
    assign _115 = _4814;
    assign _116 = f_tx_empty;
    assign _4510 = ~ _483;
    assign _4861 = _1796 + _3492;
    assign _4862 = _485 ? _4861 : _1796;
    assign _4864 = f_start_ok ? _1746 : _4862;
    assign _117 = _4864;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1796 <= _1746;
        else
            _1796 <= _117;
    end
    assign _4871 = _1796 == _1744;
    assign _4873 = _4871 ? _3694 : tr_full;
    assign _483 = _482[6:6];
    assign _479 = ~ tr_full;
    assign _484 = _479 | _483;
    assign _472 = 24'b111111111111111111111111;
    assign _4867 = 24'b000000000000000000000001;
    assign _4866 = f_tr_gap + _4867;
    assign _4868 = _475 ? _4867 : _4866;
    assign _4869 = _444 ? _4868 : f_tr_gap;
    assign _118 = _4869;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tr_gap <= _487;
        else
            f_tr_gap <= _118;
    end
    assign _473 = f_tr_gap == _472;
    assign _468 = f_tr_first | _467;
    assign _474 = _468 | _473;
    assign _475 = _444 & _474;
    assign _485 = _475 & _484;
    assign _4874 = _485 ? _4873 : tr_full;
    assign _4876 = f_start_ok ? _1510 : _4874;
    assign _119 = _4876;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            tr_full <= _1510;
        else
            tr_full <= _119;
    end
    assign _4883 = 4'b1110;
    assign _4882 = _1802[3:0];
    assign _4884 = _4882 == _4883;
    assign _4879 = _1802[4:4];
    assign _4880 = ~ _4879;
    assign _4877 = _1802[5:5];
    assign _4878 = _3637 & _4877;
    assign _4881 = _4878 & _4880;
    assign _4885 = _4881 & _4884;
    assign _4886 = _4885 ? _1721 : _462;
    assign _120 = _4886;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _462 <= _1744;
        else
            _462 <= _120;
    end
    assign _463 = f_chg_now & _462;
    assign _465 = _463 == _1746;
    assign _466 = ~ _465;
    assign _4888 = _444 ? _1510 : f_tr_first;
    assign _4890 = f_start_ok ? _3694 : _4888;
    assign _121 = _4890;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tr_first <= _1510;
        else
            f_tr_first <= _121;
    end
    assign _448 = ~ f_tr_first;
    assign _443 = ~ _442;
    assign _444 = f_tr_on & _443;
    assign _449 = _444 & _448;
    assign _467 = _449 & _466;
    assign _4509 = _467 & tr_full;
    assign _4511 = _4509 & _4510;
    assign _122 = _1664;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1667 <= _1746;
        else
            _1667 <= _122;
    end
    assign _1664 = { _1663,
                     f_winner };
    assign _4506 = _1664 == _1667;
    assign _4507 = ~ _4506;
    assign _4891 = ~ _1659;
    assign _4892 = _1656 & _4891;
    assign _123 = _4892;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1659 <= _1510;
        else
            _1659 <= _123;
    end
    assign _4893 = f_start_ok ? _3438 : f_tr_on;
    assign _124 = _4893;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tr_on <= _1510;
        else
            f_tr_on <= _124;
    end
    assign _1655 = ~ f_tr_on;
    assign _1654 = _1649 & _1653;
    assign _1656 = _1654 & _1655;
    assign _4505 = _1656 & _1659;
    assign _4508 = _4505 & _4507;
    assign _4894 = _4508 | _4511;
    assign _4896 = _4894 ? _3694 : _3086;
    assign _4898 = f_start_ok ? _1510 : _4896;
    assign _125 = _4898;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3086 <= _1510;
        else
            _3086 <= _125;
    end
    assign _126 = _3086;
    assign _4479 = _265 & _3370;
    assign _4903 = _4479 ? _3694 : _4901;
    assign _4905 = f_start_ok ? _1510 : _4903;
    assign _127 = _4905;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4901 <= _1510;
        else
            _4901 <= _127;
    end
    assign _128 = _4901;
    assign _4906 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4906;
    assign _129 = f_pkt_drop1;
    assign _4908 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4908;
    assign _130 = f_pkt_drop0;
    assign _4915 = _130 | _129;
    assign _4913 = _379 & _4364;
    assign _4463 = ~ _4462;
    assign _4456 = f_eng_wait & f_eng_push;
    assign _4464 = _4456 & _4463;
    assign _4402 = ~ _4401;
    assign _4398 = _4394 & _4397;
    assign _4403 = _4398 & _4402;
    assign _4910 = _4403 | _4464;
    assign _131 = _4910;
    assign _4911 = f_rx_push & _925;
    assign _4912 = _4911 | _131;
    assign _4914 = _4912 | _4913;
    assign _4916 = _4914 | _4915;
    assign _4918 = _4916 ? _3694 : _3083;
    assign _4920 = f_start_ok ? _1510 : _4918;
    assign _132 = _4920;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3083 <= _1510;
        else
            _3083 <= _132;
    end
    assign _133 = _3083;
    assign _8717 = { _133,
                     _128,
                     _126,
                     _116,
                     _115,
                     _107 };
    assign _4921 = 4'b0100;
    assign _4922 = _4499 == _4921;
    assign _4923 = _4922 ? _1721 : _2904;
    assign _4924 = _4497 ? _4923 : _2904;
    assign _134 = _4924;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2904 <= _1746;
        else
            _2904 <= _134;
    end
    assign _8716 = { _3392,
                     _3433 };
    assign _8714 = { _3392,
                     _3428 };
    assign _135 = f_in_fetch;
    assign _136 = _4364;
    assign _137 = _3115;
    assign _8711 = ~ _137;
    assign _138 = _3170;
    assign _8710 = ~ _138;
    assign _3047 = _578[60:60];
    assign _3048 = f_in_eval & _3047;
    assign _139 = _3048;
    assign _4933 = _578[61:61];
    assign _4934 = f_entry_now & _4933;
    assign _4936 = _4934 ? _3694 : _3121;
    assign _4927 = _1721[2:2];
    assign _4926 = _4499 == _3647;
    assign _4928 = _4926 ? _4927 : _1510;
    assign _4929 = _4497 ? _4928 : _1510;
    assign _140 = _4929;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4932 <= _1510;
        else
            _4932 <= _140;
    end
    assign _4938 = _4932 ? _1510 : _4936;
    assign _4940 = f_start_ok ? _1510 : _4938;
    assign _141 = _4940;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3121 <= _1510;
        else
            _3121 <= _141;
    end
    assign _4957 = _143 + _3730;
    assign _4955 = _143 - _3730;
    assign _4958 = _3372 ? _4957 : _4955;
    assign _3382 = ~ _3115;
    assign _4946 = _1802[2:0];
    assign _4948 = _4946 == _4797;
    assign _4944 = _1705 == _4801;
    assign _4945 = _4942 & _4944;
    assign _4949 = _4945 & _4948;
    assign _4952 = _4949 ? _3694 : _1510;
    assign _142 = _4952;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3381 <= _1510;
        else
            _3381 <= _142;
    end
    assign _3383 = _3381 & _3382;
    assign _3370 = _143 == _3658;
    assign _3371 = ~ _3370;
    assign _3372 = _265 & _3371;
    assign _4953 = _3372 ^ _3383;
    assign _4959 = _4953 ? _4958 : _143;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4962 <= _1518;
        else
            _4962 <= _4959;
    end
    assign _143 = _4962;
    assign _3115 = _143 == _1518;
    assign _3116 = ~ _3115;
    assign _4966 = _1721[4:0];
    assign _4964 = 4'b1101;
    assign _4963 = _1802[3:0];
    assign _4965 = _4963 == _4964;
    assign _4967 = _4965 ? _4966 : _3108;
    assign _4968 = _4616 ? _4967 : _3108;
    assign _144 = _4968;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3108 <= _3178;
        else
            _3108 <= _144;
    end
    assign _3109 = { gnd,
                     _3108 };
    assign _3110 = _3109 < _380;
    assign _3111 = ~ _3110;
    assign _3105 = _3096[5:5];
    assign _3112 = _3105 & _3111;
    assign _3095 = 6'b000000;
    assign _4973 = _1721[4:0];
    assign _4972 = _1721[7:7];
    assign _4974 = { _4972,
                     _4973 };
    assign _4970 = 4'b1100;
    assign _4969 = _1802[3:0];
    assign _4971 = _4969 == _4970;
    assign _4975 = _4971 ? _4974 : _3096;
    assign _4976 = _4616 ? _4975 : _3096;
    assign _145 = _4976;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3096 <= _3095;
        else
            _3096 <= _145;
    end
    assign _3097 = _3096[4:0];
    assign _3099 = _3097 == _3178;
    assign _3101 = _3099 ? _3184 : _3097;
    assign _3102 = { gnd,
                     _3101 };
    assign _3103 = f_rx_rc < _3102;
    assign _3104 = ~ _3103;
    assign _3113 = _3104 | _3112;
    assign _3117 = _3113 | _3116;
    assign _3118 = _3117 | _3052;
    assign _3122 = _3118 | _3121;
    assign _146 = _3122;
    assign _4981 = f_policy == _3410;
    assign _4983 = _4981 ? _3694 : _3052;
    assign _4979 = f_policy == _3392;
    assign _4985 = _4979 ? _3694 : _4983;
    assign _4986 = f_viol_now ? _4985 : _3052;
    assign _4987 = _1649 ? _3052 : _4986;
    assign _4977 = _440 == _1738;
    assign _4988 = _4977 ? _4987 : _3052;
    assign _4990 = f_start_ok ? _1510 : _4988;
    assign _147 = _4990;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3052 <= _1510;
        else
            _3052 <= _147;
    end
    assign _148 = _3052;
    assign _8712 = { _381,
                     _148,
                     _146,
                     _139,
                     _8710,
                     _8711,
                     _136,
                     _135 };
    assign _8709 = _1802[3:0];
    always @* begin
        case (_8709)
        0:
            _8726 = _8712;
        1:
            _8726 = _1652;
        2:
            _8726 = _8714;
        3:
            _8726 = _8716;
        4:
            _8726 = _2904;
        5:
            _8726 = _968;
        6:
            _8726 = _8717;
        7:
            _8726 = _8719;
        8:
            _8726 = _8720;
        9:
            _8726 = _8721;
        10:
            _8726 = _8722;
        11:
            _8726 = _8723;
        12:
            _8726 = _8724;
        13:
            _8726 = _8725;
        14:
            _8726 = _6203;
        default:
            _8726 = _6196;
        endcase
    end
    assign _8708 = _1802[4:4];
    assign _8744 = _8708 ? _8743 : _8726;
    assign _8707 = _1802[5:5];
    assign _8764 = _8707 ? _8763 : _8744;
    assign _8705 = _1802[4:4];
    assign _8704 = _1802[5:5];
    assign _8706 = _8704 & _8705;
    assign _8793 = _8706 ? _8792 : _8764;
    assign _8700 = _1988[3:0];
    assign _8698 = _1988[5:4];
    assign _8701 = { _8698,
                     _3392,
                     _8700 };
    assign _5001 = _4995 + _4623;
    assign _4996 = 4'b1111;
    assign _4997 = _4995 == _4996;
    assign _4998 = ~ _4997;
    assign _4999 = f_tb_lost & _4998;
    assign _5002 = _4999 ? _5001 : _4995;
    assign _5004 = f_start_ok ? _3647 : _5002;
    assign _149 = _5004;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4995 <= _3647;
        else
            _4995 <= _149;
    end
    assign _150 = _4995;
    assign _4991 = ~ f_tb_acc;
    assign f_tb_lost = _2802 & _4991;
    assign _8620 = ~ f_tb_ok;
    assign _8621 = f_tb_load & _8620;
    assign _8622 = _8621 | f_tb_lost;
    assign _8627 = _8622 ? _3694 : _8625;
    assign _1653 = _1652[2:2];
    assign _3438 = _482[5:5];
    assign _3439 = _3438 & _1653;
    assign _3440 = ~ _3439;
    assign _3434 = { gnd,
                     _3433 };
    assign _3435 = _3434 < _1887;
    assign _3429 = { gnd,
                     _3428 };
    assign _3430 = _3429 < _1887;
    assign _3436 = _3430 & _3435;
    assign _5011 = _5010 ? _1721 : _5007;
    assign _5012 = _4616 ? _5011 : _5007;
    assign _151 = _5012;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5007 <= _1746;
        else
            _5007 <= _151;
    end
    assign _5019 = _5018 ? _1721 : _5015;
    assign _5020 = _4616 ? _5019 : _5015;
    assign _152 = _5020;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5015 <= _1746;
        else
            _5015 <= _152;
    end
    assign _5027 = _5026 ? _1721 : _5023;
    assign _5028 = _4616 ? _5027 : _5023;
    assign _153 = _5028;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5023 <= _1746;
        else
            _5023 <= _153;
    end
    assign _5035 = _5034 ? _1721 : _5031;
    assign _5036 = _4616 ? _5035 : _5031;
    assign _154 = _5036;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5031 <= _1746;
        else
            _5031 <= _154;
    end
    assign _8609 = { _5031,
                     _5023,
                     _5015,
                     _5007 };
    assign _8607 = 32'b11111111111111111111111111111111;
    assign _5151 = 32'b11101101101110001000001100100000;
    assign _5149 = _5143[31:1];
    assign _5150 = { _1510,
                     _5149 };
    assign _5152 = _5150 ^ _5151;
    assign _5146 = _5143[31:1];
    assign _5147 = { _1510,
                     _5146 };
    assign _5139 = _5133[31:1];
    assign _5140 = { _1510,
                     _5139 };
    assign _5142 = _5140 ^ _5151;
    assign _5136 = _5133[31:1];
    assign _5137 = { _1510,
                     _5136 };
    assign _5129 = _5123[31:1];
    assign _5130 = { _1510,
                     _5129 };
    assign _5132 = _5130 ^ _5151;
    assign _5126 = _5123[31:1];
    assign _5127 = { _1510,
                     _5126 };
    assign _5119 = _5113[31:1];
    assign _5120 = { _1510,
                     _5119 };
    assign _5122 = _5120 ^ _5151;
    assign _5116 = _5113[31:1];
    assign _5117 = { _1510,
                     _5116 };
    assign _5109 = _5103[31:1];
    assign _5110 = { _1510,
                     _5109 };
    assign _5112 = _5110 ^ _5151;
    assign _5106 = _5103[31:1];
    assign _5107 = { _1510,
                     _5106 };
    assign _5099 = _5093[31:1];
    assign _5100 = { _1510,
                     _5099 };
    assign _5102 = _5100 ^ _5151;
    assign _5096 = _5093[31:1];
    assign _5097 = { _1510,
                     _5096 };
    assign _5089 = _5083[31:1];
    assign _5090 = { _1510,
                     _5089 };
    assign _5092 = _5090 ^ _5151;
    assign _5086 = _5083[31:1];
    assign _5087 = { _1510,
                     _5086 };
    assign _5079 = _5073[31:1];
    assign _5080 = { _1510,
                     _5079 };
    assign _5082 = _5080 ^ _5151;
    assign _5076 = _5073[31:1];
    assign _5077 = { _1510,
                     _5076 };
    assign _5070 = _396[127:120];
    assign _5069 = _396[119:112];
    assign _5068 = _396[111:104];
    assign _5067 = _396[103:96];
    assign _5066 = _396[95:88];
    assign _5065 = _396[87:80];
    assign _5064 = _396[79:72];
    assign _5063 = _396[71:64];
    assign _5062 = _396[63:56];
    assign _5061 = _396[55:48];
    assign _5060 = _396[47:40];
    assign _5059 = _396[39:32];
    assign _5058 = _396[31:24];
    assign _5057 = _396[23:16];
    assign _5056 = _396[15:8];
    assign _5055 = _396[7:0];
    assign _5052 = f_sw_cnt[3:0];
    assign _5054 = _5052 - _4623;
    always @* begin
        case (_5054)
        0:
            _5071 = _5055;
        1:
            _5071 = _5056;
        2:
            _5071 = _5057;
        3:
            _5071 = _5058;
        4:
            _5071 = _5059;
        5:
            _5071 = _5060;
        6:
            _5071 = _5061;
        7:
            _5071 = _5062;
        8:
            _5071 = _5063;
        9:
            _5071 = _5064;
        10:
            _5071 = _5065;
        11:
            _5071 = _5066;
        12:
            _5071 = _5067;
        13:
            _5071 = _5068;
        14:
            _5071 = _5069;
        default:
            _5071 = _5070;
        endcase
    end
    assign _5072 = { _487,
                     _5071 };
    assign _5049 = f_sw_cnt == _1525;
    assign _5050 = ~ _5049;
    assign _5154 = _5050 ? _5153 : _5047;
    assign _5047 = _5042 ? _8607 : _5045;
    assign _5155 = f_sweeping ? _5154 : _5047;
    assign _155 = _5155;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5045 <= _8607;
        else
            _5045 <= _155;
    end
    assign _5073 = _5045 ^ _5072;
    assign _5074 = _5073[0:0];
    assign _5083 = _5074 ? _5082 : _5077;
    assign _5084 = _5083[0:0];
    assign _5093 = _5084 ? _5092 : _5087;
    assign _5094 = _5093[0:0];
    assign _5103 = _5094 ? _5102 : _5097;
    assign _5104 = _5103[0:0];
    assign _5113 = _5104 ? _5112 : _5107;
    assign _5114 = _5113[0:0];
    assign _5123 = _5114 ? _5122 : _5117;
    assign _5124 = _5123[0:0];
    assign _5133 = _5124 ? _5132 : _5127;
    assign _5134 = _5133[0:0];
    assign _5143 = _5134 ? _5142 : _5137;
    assign _5144 = _5143[0:0];
    assign _5153 = _5144 ? _5152 : _5147;
    assign _8608 = _5153 ^ _8607;
    assign f_sw_match = _8608 == _8609;
    assign _8611 = f_sw_last ? f_sw_match : _8606;
    assign _8613 = _8594 ? _1510 : _8611;
    assign _8601 = f_store_we | _8591;
    assign _8602 = _8601 | f_spec_we;
    assign _8604 = _8602 ? _1510 : f_image_valid;
    assign _8606 = _5042 ? _1510 : _8604;
    assign _5158 = 13'b0000000000001;
    assign _5159 = f_sw_cnt + _5158;
    assign _5157 = _5042 ? _1525 : f_sw_cnt;
    assign _5160 = f_sweeping ? _5159 : _5157;
    assign _156 = _5160;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_sw_cnt <= _1525;
        else
            f_sw_cnt <= _156;
    end
    assign f_sw_last = f_sw_cnt == _1889;
    assign _8597 = f_sw_last ? _1510 : _8587;
    assign _5009 = 4'b1000;
    assign _5008 = _1802[3:0];
    assign _5010 = _5008 == _5009;
    assign _5163 = _5010 ? _3694 : _1510;
    assign _5017 = 4'b1001;
    assign _5016 = _1802[3:0];
    assign _5018 = _5016 == _5017;
    assign _5165 = _5018 ? _3694 : _5163;
    assign _5025 = 4'b1010;
    assign _5024 = _1802[3:0];
    assign _5026 = _5024 == _5025;
    assign _5167 = _5026 ? _3694 : _5165;
    assign _5033 = 4'b1011;
    assign _5032 = _1802[3:0];
    assign _5034 = _5032 == _5033;
    assign _5169 = _5034 ? _3694 : _5167;
    assign _5170 = _4616 ? _5169 : _1510;
    assign _157 = _5170;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8591 <= _1510;
        else
            _8591 <= _157;
    end
    assign _8588 = _3421 | _1822;
    assign _8592 = _8588 | _8591;
    assign _8593 = _8592 | f_spec_we;
    assign _8594 = f_sweeping & _8593;
    assign _8599 = _8594 ? _1510 : _8597;
    assign _5041 = ~ f_sweeping;
    assign _8575 = f_entry_now ? _1738 : _440;
    assign _8571 = _5196 ? _1737 : _440;
    assign _8562 = f_policy == _3410;
    assign _8564 = _8562 ? _3392 : _440;
    assign _8561 = f_policy == _1738;
    assign _8566 = _8561 ? _1737 : _8564;
    assign _8560 = f_policy == _3392;
    assign _8568 = _8560 ? _3392 : _8566;
    assign _8569 = f_viol_now ? _8568 : _440;
    assign _1644 = f_chgmask3 & f_multi_eff;
    assign _1646 = _1644 == _1746;
    assign _1637 = _1592 == _1507;
    assign _1632 = 16'b0000000000000000;
    assign _1633 = _1592 == _1632;
    assign _1634 = _1633 & _1614;
    assign _1631 = _1558 == _1588;
    assign _1635 = _1631 | _1634;
    assign _1638 = _1557 ? _1637 : _1635;
    assign _1628 = _1071[3:0];
    assign _1630 = _1628 == _3647;
    assign _1639 = _1630 | _1638;
    assign _1626 = _1592 == _1507;
    assign _1622 = _1592 == _1632;
    assign _1623 = _1622 & _1614;
    assign _1620 = _1558 == _1588;
    assign _1624 = _1620 | _1623;
    assign _1627 = _1557 ? _1626 : _1624;
    assign _1618 = _1574 == _1507;
    assign _1613 = { _1525,
                     f_adjage3 };
    assign _1614 = _1555 < _1613;
    assign _1611 = _1574 == _1632;
    assign _1615 = _1611 & _1614;
    assign _1609 = _1558 == _1571;
    assign _1616 = _1609 | _1615;
    assign _1619 = _1557 ? _1618 : _1616;
    assign _1608 = _1113[104:103];
    always @* begin
        case (_1608)
        0:
            _1640 = vdd;
        1:
            _1640 = _1619;
        2:
            _1640 = _1627;
        default:
            _1640 = _1639;
        endcase
    end
    assign _1607 = ~ _1044;
    assign _1641 = _1607 | _1640;
    assign _1600 = _1113[62:62];
    assign _1599 = _1597 == _3647;
    assign _1601 = _1599 & _1600;
    assign _1602 = _1601 & f_tx_last;
    assign _1603 = ~ _1602;
    assign _1597 = _1113[61:58];
    always @* begin
        case (_1597)
        0:
            _1604 = _1603;
        1:
            _1604 = _913;
        2:
            _1604 = _917;
        3:
            _1604 = _921;
        4:
            _1604 = f_tx_empty;
        5:
            _1604 = _925;
        6:
            _1604 = f_flag6;
        7:
            _1604 = f_match_a;
        8:
            _1604 = _985;
        9:
            _1604 = _988;
        10:
            _1604 = _991;
        11:
            _1604 = _994;
        12:
            _1604 = _999;
        13:
            _1604 = f_flag13;
        14:
            _1604 = _1025;
        default:
            _1604 = f_flag15;
        endcase
    end
    assign _1605 = _1604 ^ _1600;
    assign _1592 = _1113[57:42];
    assign _1594 = _1592 == _1507;
    assign _1587 = 17'b00000000000000000;
    assign _1582 = _396[73:58];
    assign _1581 = _496[73:58];
    assign _1579 = f_beat == _3658;
    assign _1580 = f_in_fetch & _1579;
    assign _1583 = _1580 ? _1582 : _1581;
    assign _1584 = { gnd,
                     _1583 };
    assign _1585 = _1584 + _1567;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1588 <= _1587;
        else
            _1588 <= _1585;
    end
    assign _1589 = _1588 < _1558;
    assign _1590 = ~ _1589;
    assign _1574 = _1113[41:26];
    assign _1576 = _1574 == _1632;
    assign _1566 = 14'b00000000000000;
    assign _1567 = { _1566,
                     _1494 };
    assign _1563 = _396[57:42];
    assign _1562 = _496[57:42];
    assign _1560 = f_beat == _3658;
    assign _1561 = f_in_fetch & _1560;
    assign _1564 = _1561 ? _1563 : _1562;
    assign _1565 = { gnd,
                     _1564 };
    assign _1568 = _1565 + _1567;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1571 <= _1587;
        else
            _1571 <= _1568;
    end
    assign _1558 = { gnd,
                     _1555 };
    assign _1572 = _1558 < _1571;
    assign _1573 = ~ _1572;
    assign _1577 = _1573 | _1576;
    assign _1591 = _1577 & _1590;
    assign _1500 = _1113[25:24];
    always @* begin
        case (_1500)
        0:
            _1555 = f_clk0;
        1:
            _1555 = _540;
        2:
            _1555 = _543;
        default:
            _1555 = _543;
        endcase
    end
    assign _1557 = _1555 == _1507;
    assign _1595 = _1557 ? _1594 : _1591;
    assign _1549 = f_changed_all & f_chgmask3;
    assign _1551 = _1549 == _1746;
    assign _1552 = ~ _1551;
    assign _1548 = f_chgmask3 == _1746;
    assign _1553 = _1548 | _1552;
    assign _1542 = _1113[7:0];
    assign _1540 = _1113[15:8];
    assign _1541 = f_pins_s ^ _1540;
    assign _1543 = _1541 & _1542;
    assign _1545 = _1543 == _1746;
    assign _1546 = f_valid3 & _1545;
    assign _1554 = _1546 & _1553;
    assign _1596 = _1554 & _1595;
    assign _1606 = _1596 & _1605;
    assign _1642 = _1606 & _1641;
    assign _1643 = f_in_eval & _1642;
    assign _1647 = _1643 & _1646;
    assign f_fire3 = _1647 & _1128;
    assign _1093 = f_chgmask0 & f_multi_eff;
    assign _1095 = _1093 == _1746;
    assign _1081 = _894 == _1507;
    assign _1077 = _894 == _1632;
    assign _1078 = _1077 & _1055;
    assign _1075 = _548 == _890;
    assign _1079 = _1075 | _1078;
    assign _1082 = _546 ? _1081 : _1079;
    assign _1072 = _1071[3:0];
    assign _1074 = _1072 == _3647;
    assign _1083 = _1074 | _1082;
    assign _1067 = _894 == _1507;
    assign _1063 = _894 == _1632;
    assign _1064 = _1063 & _1055;
    assign _1061 = _548 == _890;
    assign _1065 = _1061 | _1064;
    assign _1068 = _546 ? _1067 : _1065;
    assign _1059 = _876 == _1507;
    assign _1054 = { _1525,
                     f_adjage0 };
    assign _1055 = _544 < _1054;
    assign _1049 = _876 == _1632;
    assign _1056 = _1049 & _1055;
    assign _1047 = _548 == _873;
    assign _1057 = _1047 | _1056;
    assign _1060 = _546 ? _1059 : _1057;
    assign _1046 = _507[104:103];
    always @* begin
        case (_1046)
        0:
            _1084 = vdd;
        1:
            _1084 = _1060;
        2:
            _1084 = _1068;
        default:
            _1084 = _1083;
        endcase
    end
    assign _1045 = ~ _1044;
    assign _1085 = _1045 | _1084;
    assign _902 = _507[62:62];
    assign _901 = _899 == _3647;
    assign _903 = _901 & _902;
    assign _907 = _903 & f_tx_last;
    assign _908 = ~ _907;
    assign _899 = _507[61:58];
    always @* begin
        case (_899)
        0:
            _1037 = _908;
        1:
            _1037 = _913;
        2:
            _1037 = _917;
        3:
            _1037 = _921;
        4:
            _1037 = f_tx_empty;
        5:
            _1037 = _925;
        6:
            _1037 = f_flag6;
        7:
            _1037 = f_match_a;
        8:
            _1037 = _985;
        9:
            _1037 = _988;
        10:
            _1037 = _991;
        11:
            _1037 = _994;
        12:
            _1037 = _999;
        13:
            _1037 = f_flag13;
        14:
            _1037 = _1025;
        default:
            _1037 = f_flag15;
        endcase
    end
    assign _1038 = _1037 ^ _902;
    assign _894 = _507[57:42];
    assign _896 = _894 == _1507;
    assign _884 = _396[121:106];
    assign _883 = _505[121:106];
    assign _881 = f_beat == _3730;
    assign _882 = f_in_fetch & _881;
    assign _885 = _882 ? _884 : _883;
    assign _886 = { gnd,
                    _885 };
    assign _887 = _886 + _869;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _890 <= _1587;
        else
            _890 <= _887;
    end
    assign _891 = _890 < _548;
    assign _892 = ~ _891;
    assign _876 = _507[41:26];
    assign _878 = _876 == _1632;
    assign _869 = { _1566,
                    _868 };
    assign _558 = _396[105:90];
    assign _557 = _505[105:90];
    assign _555 = f_beat == _3730;
    assign _556 = f_in_fetch & _555;
    assign _559 = _556 ? _558 : _557;
    assign _560 = { gnd,
                    _559 };
    assign _870 = _560 + _869;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _873 <= _1587;
        else
            _873 <= _870;
    end
    assign _548 = { gnd,
                    _544 };
    assign _874 = _548 < _873;
    assign _875 = ~ _874;
    assign _879 = _875 | _878;
    assign _893 = _879 & _892;
    assign _534 = _507[25:24];
    always @* begin
        case (_534)
        0:
            _544 = f_clk0;
        1:
            _544 = _540;
        2:
            _544 = _543;
        default:
            _544 = _543;
        endcase
    end
    assign _546 = _544 == _1507;
    assign _897 = _546 ? _896 : _893;
    assign _528 = f_changed_all & f_chgmask0;
    assign _530 = _528 == _1746;
    assign _531 = ~ _530;
    assign _518 = f_chgmask0 == _1746;
    assign _532 = _518 | _531;
    assign _511 = _507[7:0];
    assign _509 = _507[15:8];
    assign _510 = f_pins_s ^ _509;
    assign _512 = _510 & _511;
    assign _514 = _512 == _1746;
    assign _495 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _8540 = f_beat + _3730;
    assign _5173 = _1721[5:0];
    assign _5172 = _4499 == _4618;
    assign _5174 = _5172 ? _5173 : _3428;
    assign _5175 = _4497 ? _5174 : _3428;
    assign _158 = _5175;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3428 <= _3095;
        else
            _3428 <= _158;
    end
    assign _5197 = _5196 ? _5194 : _1663;
    assign _5178 = _1721[5:0];
    assign _5176 = 4'b0011;
    assign _5177 = _4499 == _5176;
    assign _5179 = _5177 ? _5178 : _3433;
    assign _5180 = _4497 ? _5179 : _3433;
    assign _159 = _5180;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3433 <= _3095;
        else
            _3433 <= _159;
    end
    assign _5184 = f_start_ok ? _3433 : _5183;
    assign _160 = _5184;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5183 <= _3095;
        else
            _5183 <= _160;
    end
    assign _5187 = f_policy == _1738;
    assign _5188 = _5187 ? _5183 : _1663;
    assign _5189 = f_viol_now ? _5188 : _1663;
    assign _5198 = _1649 ? _5197 : _5189;
    assign _5185 = _440 == _1738;
    assign _5199 = _5185 ? _5198 : _1663;
    assign _5200 = f_start_ok ? _3428 : _5199;
    assign _161 = _5200;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1663 <= _3095;
        else
            _1663 <= _161;
    end
    assign _5193 = _1113[110:105];
    assign _5192 = _1107[110:105];
    assign _5191 = _1101[110:105];
    assign _5190 = _507[110:105];
    always @* begin
        case (f_winner)
        0:
            _5194 = _5190;
        1:
            _5194 = _5191;
        2:
            _5194 = _5192;
        default:
            _5194 = _5193;
        endcase
    end
    assign _5195 = _5194 == _1663;
    assign _5196 = ~ _5195;
    assign _8536 = _5196 ? _1518 : f_beat;
    assign _8531 = f_policy == _1738;
    assign _8533 = _8531 ? _1518 : f_beat;
    assign _3070 = f_changed_all & f_watch;
    assign _3072 = _3070 == _1746;
    assign _3073 = ~ _3072;
    assign _3068 = ~ _1649;
    assign _3069 = f_in_eval & _3068;
    assign f_unexp_now = _3069 & _3073;
    assign _5204 = ~ f_amb_now;
    assign _5205 = _3067 & _5204;
    assign _5207 = _5205 ? _3694 : _5203;
    assign _5208 = _1649 ? _5203 : _5207;
    assign _5203 = f_act_en ? _1510 : _3065;
    assign _5201 = _440 == _1738;
    assign _5209 = _5201 ? _5208 : _5203;
    assign _162 = _5209;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3065 <= _1510;
        else
            _3065 <= _162;
    end
    assign _3066 = ~ _3065;
    assign _8525 = { _1525,
                     _8387 };
    assign _8521 = f_pre_fix & f_tick;
    assign _8520 = 15'b000000000000000;
    assign _8522 = { _8520,
                     _8521 };
    assign _8517 = 16'b0000000000000001;
    assign _8518 = f_clk0 + _8517;
    assign _8514 = f_clk0 == _1507;
    assign _8515 = ~ _8514;
    assign _8516 = f_tick & _8515;
    assign _8519 = _8516 ? _8518 : f_clk0;
    assign _8511 = f_ent_rst[0:0];
    assign _8512 = f_pre_fix & _8511;
    assign _8523 = _8512 ? _8522 : _8519;
    assign _8364 = _578[26:24];
    assign _8362 = _1113[93:91];
    assign _8361 = _1107[93:91];
    assign _8360 = _1101[93:91];
    assign _8359 = _507[93:91];
    assign _1439 = f_chgmask2 & f_multi_eff;
    assign _1441 = _1439 == _1746;
    assign _1432 = _1384 == _1507;
    assign _1428 = _1384 == _1632;
    assign _1429 = _1428 & _1409;
    assign _1426 = _1306 == _1380;
    assign _1430 = _1426 | _1429;
    assign _1433 = _1305 ? _1432 : _1430;
    assign _1423 = _1071[3:0];
    assign _1425 = _1423 == _3647;
    assign _1434 = _1425 | _1433;
    assign _1421 = _1384 == _1507;
    assign _1417 = _1384 == _1632;
    assign _1418 = _1417 & _1409;
    assign _1415 = _1306 == _1380;
    assign _1419 = _1415 | _1418;
    assign _1422 = _1305 ? _1421 : _1419;
    assign _1413 = _1366 == _1507;
    assign _1408 = { _1525,
                     f_adjage2 };
    assign _1409 = _1303 < _1408;
    assign _1403 = _1366 == _1632;
    assign _1410 = _1403 & _1409;
    assign _1401 = _1306 == _1363;
    assign _1411 = _1401 | _1410;
    assign _1414 = _1305 ? _1413 : _1411;
    assign _1400 = _1107[104:103];
    always @* begin
        case (_1400)
        0:
            _1435 = vdd;
        1:
            _1435 = _1414;
        2:
            _1435 = _1422;
        default:
            _1435 = _1434;
        endcase
    end
    assign _1399 = ~ _1044;
    assign _1436 = _1399 | _1435;
    assign _1392 = _1107[62:62];
    assign _1391 = _1389 == _3647;
    assign _1393 = _1391 & _1392;
    assign _1394 = _1393 & f_tx_last;
    assign _1395 = ~ _1394;
    assign _1389 = _1107[61:58];
    always @* begin
        case (_1389)
        0:
            _1396 = _1395;
        1:
            _1396 = _913;
        2:
            _1396 = _917;
        3:
            _1396 = _921;
        4:
            _1396 = f_tx_empty;
        5:
            _1396 = _925;
        6:
            _1396 = f_flag6;
        7:
            _1396 = f_match_a;
        8:
            _1396 = _985;
        9:
            _1396 = _988;
        10:
            _1396 = _991;
        11:
            _1396 = _994;
        12:
            _1396 = _999;
        13:
            _1396 = f_flag13;
        14:
            _1396 = _1025;
        default:
            _1396 = f_flag15;
        endcase
    end
    assign _1397 = _1396 ^ _1392;
    assign _1384 = _1107[57:42];
    assign _1386 = _1384 == _1507;
    assign _1374 = _396[89:74];
    assign _1373 = _499[89:74];
    assign _1371 = f_beat == _4801;
    assign _1372 = f_in_fetch & _1371;
    assign _1375 = _1372 ? _1374 : _1373;
    assign _1376 = { gnd,
                     _1375 };
    assign _1377 = _1376 + _1359;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1380 <= _1587;
        else
            _1380 <= _1377;
    end
    assign _1381 = _1380 < _1306;
    assign _1382 = ~ _1381;
    assign _1366 = _1107[41:26];
    assign _1368 = _1366 == _1632;
    assign _1359 = { _1566,
                     _1358 };
    assign _1311 = _396[73:58];
    assign _1310 = _499[73:58];
    assign _1308 = f_beat == _4801;
    assign _1309 = f_in_fetch & _1308;
    assign _1312 = _1309 ? _1311 : _1310;
    assign _1313 = { gnd,
                     _1312 };
    assign _1360 = _1313 + _1359;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1363 <= _1587;
        else
            _1363 <= _1360;
    end
    assign _1306 = { gnd,
                     _1303 };
    assign _1364 = _1306 < _1363;
    assign _1365 = ~ _1364;
    assign _1369 = _1365 | _1368;
    assign _1383 = _1369 & _1382;
    assign _1302 = _1107[25:24];
    always @* begin
        case (_1302)
        0:
            _1303 = f_clk0;
        1:
            _1303 = _540;
        2:
            _1303 = _543;
        default:
            _1303 = _543;
        endcase
    end
    assign _1305 = _1303 == _1507;
    assign _1387 = _1305 ? _1386 : _1383;
    assign _1296 = f_changed_all & f_chgmask2;
    assign _1298 = _1296 == _1746;
    assign _1299 = ~ _1298;
    assign _1295 = f_chgmask2 == _1746;
    assign _1300 = _1295 | _1299;
    assign _1289 = _1107[7:0];
    assign _1287 = _1107[15:8];
    assign _1288 = f_pins_s ^ _1287;
    assign _1290 = _1288 & _1289;
    assign _1292 = _1290 == _1746;
    assign _1293 = f_valid2 & _1292;
    assign _1301 = _1293 & _1300;
    assign _1388 = _1301 & _1387;
    assign _1398 = _1388 & _1397;
    assign _1437 = _1398 & _1436;
    assign _1438 = f_in_eval & _1437;
    assign _1442 = _1438 & _1441;
    assign f_fire2 = _1442 & _1128;
    assign _1446 = f_fire2 ? _1738 : _3410;
    assign _1127 = f_policy == _1737;
    assign f_valid3 = _1113[111:111];
    assign _1117 = f_valid3 ? f_chgmask3 : _1746;
    assign f_valid2 = _1107[111:111];
    assign _1111 = f_valid2 ? f_chgmask2 : _1746;
    assign _1105 = f_valid1 ? f_chgmask1 : _1746;
    assign _1099 = f_valid0 ? f_chgmask0 : _1746;
    assign _1100 = f_watch | _1099;
    assign _1106 = _1100 | _1105;
    assign _1112 = _1106 | _1111;
    assign f_relevant = _1112 | _1117;
    assign _1119 = f_multi_eff & f_relevant;
    assign _1121 = _1119 == _1746;
    assign _1122 = ~ _1121;
    assign f_amb_now = f_in_eval & _1122;
    assign _1124 = ~ f_amb_now;
    assign _1128 = _1124 | _1127;
    assign _1091 = f_changed & f_chg_now;
    assign _5214 = f_changed & f_chg_now;
    assign _5215 = _1090 | _5214;
    assign _5211 = _440 == _1738;
    assign _5213 = _5211 ? _1746 : _1090;
    assign _5210 = _440 == _1737;
    assign _5216 = _5210 ? _5215 : _5213;
    assign _5218 = f_start_ok ? _1746 : _5216;
    assign _163 = _5218;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1090 <= _1746;
        else
            _1090 <= _163;
    end
    assign f_multi_eff = _1090 | _1091;
    assign _1282 = f_chgmask1 & f_multi_eff;
    assign _1284 = _1282 == _1746;
    assign _1275 = _1227 == _1507;
    assign _1271 = _1227 == _1632;
    assign _1272 = _1271 & _1252;
    assign _1269 = _1149 == _1223;
    assign _1273 = _1269 | _1272;
    assign _1276 = _1148 ? _1275 : _1273;
    assign _1069 = 16'b1010110011100001;
    assign _5223 = _1071[10:10];
    assign _5222 = _1071[12:12];
    assign _5224 = _5222 ^ _5223;
    assign _5221 = _1071[13:13];
    assign _5225 = _5221 ^ _5224;
    assign _5220 = _1071[15:15];
    assign _5226 = _5220 ^ _5225;
    assign _5219 = _1071[14:0];
    assign _5227 = { _5219,
                     _5226 };
    assign _164 = _5227;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1071 <= _1069;
        else
            _1071 <= _164;
    end
    assign _1266 = _1071[3:0];
    assign _1268 = _1266 == _3647;
    assign _1277 = _1268 | _1276;
    assign _1264 = _1227 == _1507;
    assign _1260 = _1227 == _1632;
    assign _1261 = _1260 & _1252;
    assign _1258 = _1149 == _1223;
    assign _1262 = _1258 | _1261;
    assign _1265 = _1148 ? _1264 : _1262;
    assign _1256 = _1209 == _1507;
    assign _1251 = { _1525,
                     f_adjage1 };
    assign _1252 = _1146 < _1251;
    assign _1246 = _1209 == _1632;
    assign _1253 = _1246 & _1252;
    assign _1244 = _1149 == _1206;
    assign _1254 = _1244 | _1253;
    assign _1257 = _1148 ? _1256 : _1254;
    assign _1243 = _1101[104:103];
    always @* begin
        case (_1243)
        0:
            _1278 = vdd;
        1:
            _1278 = _1257;
        2:
            _1278 = _1265;
        default:
            _1278 = _1277;
        endcase
    end
    assign _5228 = _1652[1:0];
    assign _5229 = f_start_ok ? _5228 : _1042;
    assign _165 = _5229;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1042 <= _3392;
        else
            _1042 <= _165;
    end
    assign _1044 = _1042 == _1738;
    assign _1242 = ~ _1044;
    assign _1279 = _1242 | _1278;
    assign _5231 = 6'b111101;
    assign _5230 = _1802[5:0];
    assign _5232 = _5230 == _5231;
    assign _5233 = _3637 & _5232;
    assign _5234 = _5233 ? _1721 : _1031;
    assign _166 = _5234;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1031 <= _1746;
        else
            _1031 <= _166;
    end
    assign _1032 = f_rx_sr ^ _1031;
    assign _1033 = _1032 & _976;
    assign _1035 = _1033 == _1746;
    assign _5238 = _4706 ? _3694 : _5236;
    assign _5236 = _3529 ? _3694 : _1028;
    assign _5239 = _2653 ? _5238 : _5236;
    assign _5241 = _2715 ? _1510 : _5239;
    assign _5243 = _3534 ? _1510 : _5241;
    assign _167 = _5243;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1028 <= _1510;
        else
            _1028 <= _167;
    end
    assign f_flag15 = _965 ? _1035 : _1028;
    assign _5759 = _5262[7:0];
    assign _5760 = _5759 == _5558;
    assign _5725 = _5262[7:0];
    assign _5726 = _5725 + _5558;
    assign _5727 = { _1746,
                     _5726 };
    assign _5721 = 16'b1010000000000001;
    assign _5719 = _5713[15:1];
    assign _5720 = { _1510,
                     _5719 };
    assign _5722 = _5720 ^ _5721;
    assign _5716 = _5713[15:1];
    assign _5717 = { _1510,
                     _5716 };
    assign _5709 = _5703[15:1];
    assign _5710 = { _1510,
                     _5709 };
    assign _5712 = _5710 ^ _5721;
    assign _5706 = _5703[15:1];
    assign _5707 = { _1510,
                     _5706 };
    assign _5699 = _5693[15:1];
    assign _5700 = { _1510,
                     _5699 };
    assign _5702 = _5700 ^ _5721;
    assign _5696 = _5693[15:1];
    assign _5697 = { _1510,
                     _5696 };
    assign _5689 = _5683[15:1];
    assign _5690 = { _1510,
                     _5689 };
    assign _5692 = _5690 ^ _5721;
    assign _5686 = _5683[15:1];
    assign _5687 = { _1510,
                     _5686 };
    assign _5679 = _5673[15:1];
    assign _5680 = { _1510,
                     _5679 };
    assign _5682 = _5680 ^ _5721;
    assign _5676 = _5673[15:1];
    assign _5677 = { _1510,
                     _5676 };
    assign _5669 = _5663[15:1];
    assign _5670 = { _1510,
                     _5669 };
    assign _5672 = _5670 ^ _5721;
    assign _5666 = _5663[15:1];
    assign _5667 = { _1510,
                     _5666 };
    assign _5659 = _5653[15:1];
    assign _5660 = { _1510,
                     _5659 };
    assign _5662 = _5660 ^ _5721;
    assign _5656 = _5653[15:1];
    assign _5657 = { _1510,
                     _5656 };
    assign _5649 = _5643[15:1];
    assign _5650 = { _1510,
                     _5649 };
    assign _5652 = _5650 ^ _5721;
    assign _5646 = _5643[15:1];
    assign _5647 = { _1510,
                     _5646 };
    assign _5642 = { _1746,
                     _5558 };
    assign _5643 = _5262 ^ _5642;
    assign _5644 = _5643[0:0];
    assign _5653 = _5644 ? _5652 : _5647;
    assign _5654 = _5653[0:0];
    assign _5663 = _5654 ? _5662 : _5657;
    assign _5664 = _5663[0:0];
    assign _5673 = _5664 ? _5672 : _5667;
    assign _5674 = _5673[0:0];
    assign _5683 = _5674 ? _5682 : _5677;
    assign _5684 = _5683[0:0];
    assign _5693 = _5684 ? _5692 : _5687;
    assign _5694 = _5693[0:0];
    assign _5703 = _5694 ? _5702 : _5697;
    assign _5704 = _5703[0:0];
    assign _5713 = _5704 ? _5712 : _5707;
    assign _5714 = _5713[0:0];
    assign _5723 = _5714 ? _5722 : _5717;
    assign _5637 = 8'b00000111;
    assign _5634 = _5629[6:0];
    assign _5636 = { _5634,
                     _1510 };
    assign _5638 = _5636 ^ _5637;
    assign _5631 = _5629[6:0];
    assign _5633 = { _5631,
                     _1510 };
    assign _5624 = _5619[6:0];
    assign _5626 = { _5624,
                     _1510 };
    assign _5628 = _5626 ^ _5637;
    assign _5621 = _5619[6:0];
    assign _5623 = { _5621,
                     _1510 };
    assign _5614 = _5609[6:0];
    assign _5616 = { _5614,
                     _1510 };
    assign _5618 = _5616 ^ _5637;
    assign _5611 = _5609[6:0];
    assign _5613 = { _5611,
                     _1510 };
    assign _5604 = _5599[6:0];
    assign _5606 = { _5604,
                     _1510 };
    assign _5608 = _5606 ^ _5637;
    assign _5601 = _5599[6:0];
    assign _5603 = { _5601,
                     _1510 };
    assign _5594 = _5589[6:0];
    assign _5596 = { _5594,
                     _1510 };
    assign _5598 = _5596 ^ _5637;
    assign _5591 = _5589[6:0];
    assign _5593 = { _5591,
                     _1510 };
    assign _5584 = _5579[6:0];
    assign _5586 = { _5584,
                     _1510 };
    assign _5588 = _5586 ^ _5637;
    assign _5581 = _5579[6:0];
    assign _5583 = { _5581,
                     _1510 };
    assign _5574 = _5569[6:0];
    assign _5576 = { _5574,
                     _1510 };
    assign _5578 = _5576 ^ _5637;
    assign _5571 = _5569[6:0];
    assign _5573 = { _5571,
                     _1510 };
    assign _5564 = _5559[6:0];
    assign _5566 = { _5564,
                     _1510 };
    assign _5568 = _5566 ^ _5637;
    assign _5561 = _5559[6:0];
    assign _5563 = { _5561,
                     _1510 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5557 <= _1746;
        else
            _5557 <= _5554;
    end
    assign _5265 = _1014[2:2];
    assign _5558 = _5265 ? _5557 : f_eng_d;
    assign _5264 = _5262[7:0];
    assign _5559 = _5264 ^ _5558;
    assign _5560 = _5559[7:7];
    assign _5569 = _5560 ? _5568 : _5563;
    assign _5570 = _5569[7:7];
    assign _5579 = _5570 ? _5578 : _5573;
    assign _5580 = _5579[7:7];
    assign _5589 = _5580 ? _5588 : _5583;
    assign _5590 = _5589[7:7];
    assign _5599 = _5590 ? _5598 : _5593;
    assign _5600 = _5599[7:7];
    assign _5609 = _5600 ? _5608 : _5603;
    assign _5610 = _5609[7:7];
    assign _5619 = _5610 ? _5618 : _5613;
    assign _5620 = _5619[7:7];
    assign _5629 = _5620 ? _5628 : _5623;
    assign _5630 = _5629[7:7];
    assign _5639 = _5630 ? _5638 : _5633;
    assign _5640 = { _1746,
                     _5639 };
    assign _5258 = _5244 == _1738;
    assign _5261 = _5258 ? _1507 : _1632;
    assign _5731 = _5244 == _3392;
    assign _5733 = _5731 ? _1632 : _5261;
    assign _5729 = _5253 ? _5728 : _4354;
    assign _5734 = _5247 ? _5733 : _5729;
    assign _168 = _5734;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4354 <= _1632;
        else
            _4354 <= _168;
    end
    assign _5750 = _5253 ? _1510 : _5256;
    assign _5746 = f_w_rx_pin[2:2];
    assign _5744 = f_w_rx_op == _3392;
    assign _5745 = _1649 & _5744;
    assign _5747 = _5745 & _5746;
    assign _5742 = _5741 | _266;
    assign _5748 = _5742 | _5747;
    assign _5752 = _5748 ? _3694 : _5750;
    assign _5754 = _5247 ? _1510 : _5752;
    assign _169 = _5754;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5256 <= _1510;
        else
            _5256 <= _169;
    end
    assign _5262 = _5256 ? _5261 : _4354;
    always @* begin
        case (_5244)
        0:
            _5728 = _5262;
        1:
            _5728 = _5640;
        2:
            _5728 = _5723;
        default:
            _5728 = _5727;
        endcase
    end
    assign _5758 = _5728 == _1632;
    assign _5756 = _5244 == _3410;
    assign _5761 = _5756 ? _5760 : _5758;
    assign _5249 = f_act_en & _4537;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5252 <= _1510;
        else
            _5252 <= _5249;
    end
    assign _5248 = _1014[2:2];
    assign _5253 = _5248 ? _5252 : f_eng_push;
    assign _5762 = _5253 ? _5761 : _1024;
    assign _5244 = _1014[1:0];
    assign _5246 = _5244 == _3392;
    assign _5247 = f_start_ok | _5246;
    assign _5764 = _5247 ? _1510 : _5762;
    assign _170 = _5764;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1024 <= _1510;
        else
            _1024 <= _170;
    end
    assign _5793 = _5791 ? _3694 : _1021;
    assign _5794 = _2667 ? _5793 : _1021;
    assign _5795 = _4706 ? _1021 : _5794;
    assign _5796 = _2653 ? _5795 : _1021;
    assign _5798 = _2715 ? _1510 : _5796;
    assign _5800 = _3534 ? _1510 : _5798;
    assign _171 = _5800;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1021 <= _1510;
        else
            _1021 <= _171;
    end
    assign _5804 = _1721[2:0];
    assign _5801 = _1802[3:0];
    assign _5803 = _5801 == _4996;
    assign _5805 = _5803 ? _5804 : _1014;
    assign _5806 = _4616 ? _5805 : _1014;
    assign _172 = _5806;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1014 <= _1518;
        else
            _1014 <= _172;
    end
    assign _1015 = _1014[1:0];
    assign _1017 = _1015 == _3392;
    assign _1018 = ~ _1017;
    assign _1025 = _1018 ? _1024 : _1021;
    assign _5807 = _4452 ? _5323 : f_prev_rx;
    assign _5809 = f_start_ok ? _1746 : _5807;
    assign _173 = _5809;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_prev_rx <= _1746;
        else
            f_prev_rx <= _173;
    end
    assign _1006 = ~ f_prev_rx;
    assign _1007 = f_rx_sr ^ _1006;
    assign _1008 = _1007 & _976;
    assign _1010 = _1008 == _1746;
    assign _5855 = 32'b11000111000001001101110101111011;
    assign _5856 = g_crc == _5855;
    assign _5850 = g_crc[31:16];
    assign _5851 = _5850 ^ _5779;
    assign _5852 = _5851 & _5787;
    assign _5854 = _5852 == _1632;
    assign _5857 = _2716 ? _5856 : _5854;
    assign _5825 = _4697 == _5824;
    assign _5826 = ~ _5825;
    assign _5828 = _5818 ? _5827 : g_crc_bad;
    assign _5829 = _2667 ? _5828 : g_crc_bad;
    assign _5830 = _4706 ? g_crc_bad : _5829;
    assign _5831 = _2653 ? _5830 : g_crc_bad;
    assign _5833 = _2715 ? _1510 : _5831;
    assign _174 = _5833;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_crc_bad <= _1510;
        else
            g_crc_bad <= _174;
    end
    assign _5827 = g_crc_bad | _5826;
    assign _5844 = ~ _5827;
    assign _5842 = 6'b000001;
    assign _5843 = g_left_0 == _5842;
    assign _5845 = _5843 ? _5844 : _1002;
    assign _5846 = _5818 ? _5845 : _1002;
    assign _5847 = _2667 ? _5846 : _1002;
    assign _5848 = _4706 ? _1002 : _5847;
    assign _5849 = _2653 ? _5848 : _1002;
    assign _5837 = ~ _3534;
    assign _5835 = ~ _2715;
    assign _5834 = g_rx_push & _5765;
    assign _5836 = _5834 & _5835;
    assign _5838 = _5836 & _5837;
    assign _175 = _5838;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_resid_chk <= _1510;
        else
            g_resid_chk <= _175;
    end
    assign _5858 = g_resid_chk ? _5857 : _5849;
    assign _5860 = _2715 ? _1510 : _5858;
    assign _5862 = _3534 ? _1510 : _5860;
    assign _176 = _5862;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1002 <= _1510;
        else
            _1002 <= _176;
    end
    assign f_flag13 = _965 ? _1010 : _1002;
    assign _5866 = _4665 ? _3694 : _5864;
    assign _5864 = _3570 ? _3694 : _994;
    assign _5867 = _2306 ? _5866 : _5864;
    assign _5869 = _2368 ? _1510 : _5867;
    assign _5871 = _3575 ? _1510 : _5869;
    assign _177 = _5871;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _994 <= _1510;
        else
            _994 <= _177;
    end
    assign _5900 = _5898 ? _3694 : _991;
    assign _5901 = _2320 ? _5900 : _991;
    assign _5902 = _4665 ? _991 : _5901;
    assign _5903 = _2306 ? _5902 : _991;
    assign _5905 = _2368 ? _1510 : _5903;
    assign _5907 = _3575 ? _1510 : _5905;
    assign _178 = _5907;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _991 <= _1510;
        else
            _991 <= _178;
    end
    assign _5954 = g_crc_0 == _5855;
    assign _5948 = g_crc_0[31:16];
    assign _5949 = _5948 ^ _5886;
    assign _5950 = _5949 & _5894;
    assign _5952 = _5950 == _1632;
    assign _5955 = _2369 ? _5954 : _5952;
    assign _5923 = _4656 == _5922;
    assign _5924 = ~ _5923;
    assign _5926 = _5916 ? _5925 : g_crc_bad_0;
    assign _5927 = _2320 ? _5926 : g_crc_bad_0;
    assign _5928 = _4665 ? g_crc_bad_0 : _5927;
    assign _5929 = _2306 ? _5928 : g_crc_bad_0;
    assign _5931 = _2368 ? _1510 : _5929;
    assign _179 = _5931;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_crc_bad_0 <= _1510;
        else
            g_crc_bad_0 <= _179;
    end
    assign _5925 = g_crc_bad_0 | _5924;
    assign _5942 = ~ _5925;
    assign _5941 = g_left == _5842;
    assign _5943 = _5941 ? _5942 : _988;
    assign _5944 = _5916 ? _5943 : _988;
    assign _5945 = _2320 ? _5944 : _988;
    assign _5946 = _4665 ? _988 : _5945;
    assign _5947 = _2306 ? _5946 : _988;
    assign _5935 = ~ _3575;
    assign _5933 = ~ _2368;
    assign _5932 = g_rx_push_0 & _5872;
    assign _5934 = _5932 & _5933;
    assign _5936 = _5934 & _5935;
    assign _180 = _5936;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_resid_chk_0 <= _1510;
        else
            g_resid_chk_0 <= _180;
    end
    assign _5956 = g_resid_chk_0 ? _5955 : _5947;
    assign _5958 = _2368 ? _1510 : _5956;
    assign _5960 = _3575 ? _1510 : _5958;
    assign _181 = _5960;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _988 <= _1510;
        else
            _988 <= _181;
    end
    assign _5962 = 6'b111111;
    assign _5961 = _1802[5:0];
    assign _5963 = _5961 == _5962;
    assign _5964 = _3637 & _5963;
    assign _5965 = _5964 ? _1721 : _976;
    assign _182 = _5965;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _976 <= _1744;
        else
            _976 <= _182;
    end
    assign _973 = 8'b11111110;
    assign _977 = _965 ? _976 : _973;
    assign _5966 = 4'b0101;
    assign _5967 = _4499 == _5966;
    assign _5968 = _5967 ? _1721 : _968;
    assign _5969 = _4497 ? _5968 : _968;
    assign _183 = _5969;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _968 <= _1746;
        else
            _968 <= _183;
    end
    assign _969 = _968[6:0];
    assign _970 = { _969,
                    gnd };
    assign _965 = _482[7:7];
    assign _971 = _965 ? _968 : _970;
    assign _972 = f_rx_sr ^ _971;
    assign _978 = _972 & _977;
    assign f_match_a = _978 == _1746;
    assign _961 = _947[7:7];
    assign _959 = _947[6:6];
    assign _957 = _947[5:5];
    assign _955 = _947[4:4];
    assign _953 = _947[3:3];
    assign _951 = _947[2:2];
    assign _949 = _947[1:1];
    assign _5986 = f_w_rx_op == _1738;
    assign _5984 = f_w_rx_op == _1737;
    assign _5987 = _5984 | _5986;
    assign _5988 = _1649 & _5987;
    assign _6064 = _5988 ? _6063 : _1746;
    assign _6066 = _5982 ? _1746 : _6064;
    assign _184 = _6066;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _947 <= _1746;
        else
            _947 <= _184;
    end
    assign _948 = _947[0:0];
    assign _950 = _948 ^ _949;
    assign _952 = _950 ^ _951;
    assign _954 = _952 ^ _953;
    assign _956 = _954 ^ _955;
    assign _958 = _956 ^ _957;
    assign _960 = _958 ^ _959;
    assign _962 = _960 ^ _961;
    assign _5978 = ~ _2798;
    assign _5976 = f_w_rx_pin[1:1];
    assign _5975 = f_w_rx_op == _3410;
    assign _5977 = _5975 & _5976;
    assign _5979 = _5977 & _5978;
    assign _5972 = f_w_rx_pin[2:2];
    assign _5971 = f_w_rx_op == _3392;
    assign _5973 = _5971 & _5972;
    assign _5980 = _5973 | _5979;
    assign _5981 = _1649 & _5980;
    assign _5982 = f_start_ok | _5981;
    assign _6068 = _5982 ? _1510 : _963;
    assign _185 = _6068;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _944 <= _1510;
        else
            _944 <= _185;
    end
    assign _963 = _944 ^ _962;
    assign _940 = f_rx_sr[7:7];
    assign _938 = f_rx_sr[6:6];
    assign _936 = f_rx_sr[5:5];
    assign _934 = f_rx_sr[4:4];
    assign _932 = f_rx_sr[3:3];
    assign _930 = f_rx_sr[2:2];
    assign _928 = f_rx_sr[1:1];
    assign _927 = f_rx_sr[0:0];
    assign _929 = _927 ^ _928;
    assign _931 = _929 ^ _930;
    assign _933 = _931 ^ _932;
    assign _935 = _933 ^ _934;
    assign _937 = _935 ^ _936;
    assign _939 = _937 ^ _938;
    assign _941 = _939 ^ _940;
    assign _926 = _482[3:3];
    assign f_flag6 = _926 ? _963 : _941;
    assign _6107 = f_rx_used + _5842;
    assign _6105 = f_rx_used - _5842;
    assign _6108 = _3153 ? _6107 : _6105;
    assign _6101 = f_rx_rc - _5842;
    assign _6102 = _3172 ? _6101 : f_rx_rc;
    assign _6097 = ~ _266;
    assign _6090 = ~ f_eng_push;
    assign _6091 = _5741 & _6090;
    assign _6079 = _5741 & f_eng_push;
    assign _6078 = _6077 | _5741;
    assign _6080 = _4462 ? _6079 : _6078;
    assign _6073 = ~ _4462;
    assign _6074 = _6073 & _5741;
    assign _6081 = f_eng_wait ? _6080 : _6074;
    assign _6070 = ~ f_eng_push;
    assign _6069 = ~ f_eng_wait;
    assign _6071 = _6069 & _6070;
    assign _6072 = _266 | _6071;
    assign _6083 = _6072 ? _1510 : _6081;
    assign _186 = _6083;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6077 <= _1510;
        else
            _6077 <= _186;
    end
    assign _6092 = _6077 | _6091;
    assign _6089 = f_eng_wait & _4462;
    assign _6093 = _6089 & _6092;
    assign _6086 = ~ f_eng_push;
    assign _6087 = _6086 | _4462;
    assign _5737 = f_w_rx_pin[1:1];
    assign _5735 = ~ f_entry_now;
    assign _5736 = _4440 & _5735;
    assign _5738 = _5736 & _5737;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5741 <= _1510;
        else
            _5741 <= _5738;
    end
    assign _6084 = ~ f_eng_wait;
    assign _6085 = _6084 & _5741;
    assign _6088 = _6085 & _6087;
    assign _6094 = _6088 | _6093;
    assign _187 = _6094;
    assign _6098 = _187 & _6097;
    assign _6096 = ~ _6095;
    assign _6099 = _6096 | _6098;
    assign _6110 = _6099 ? _6109 : _6102;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6113 <= _3095;
        else
            _6113 <= _6110;
    end
    assign f_rx_rc = _6113;
    assign _3170 = f_rx_rc == _3095;
    assign _3171 = ~ _3170;
    assign _6115 = _1705 == _4797;
    assign _4941 = _1692 & _1697;
    assign _4942 = _4941 & _1702;
    assign _6116 = _4942 & _6115;
    assign _6119 = _6116 ? _3694 : _1510;
    assign _189 = _6119;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3168 <= _1510;
        else
            _3168 <= _189;
    end
    assign _3172 = _3168 & _3171;
    assign _3152 = ~ _266;
    assign _3150 = ~ _925;
    assign _6126 = ~ _6125;
    assign _6122 = f_eng_wait | f_eng_push;
    assign _6120 = _4394 | _4397;
    assign _6121 = _4361 | _6120;
    assign _6123 = _6121 | _6122;
    assign _6127 = _6123 & _6126;
    assign f_rx_push = _6127;
    assign _3151 = f_rx_push & _3150;
    assign _3153 = _3151 & _3152;
    assign _6103 = _3153 ^ _3172;
    assign _6109 = _6103 ? _6108 : f_rx_used;
    assign _6128 = _266 ? _6102 : _6109;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6131 <= _3095;
        else
            _6131 <= _6128;
    end
    assign f_rx_used = _6131;
    assign _925 = f_rx_used == _3651;
    assign _921 = f_rx_sr[0:0];
    assign _6189 = f_tx_sr[7:1];
    assign _6190 = { vdd,
                     _6189 };
    assign _6185 = f_tx_sr[7:4];
    assign _6186 = { _4996,
                     _6185 };
    assign _6182 = f_tx_sr[7:2];
    assign _6183 = { _3410,
                     _6182 };
    assign _6179 = f_tx_sr[7:1];
    assign _6180 = { vdd,
                     _6179 };
    assign _3490 = f_w_rx_pin[1:0];
    assign _3488 = f_w_rx_op == _3392;
    assign _3491 = _3488 ? _3490 : _3392;
    always @* begin
        case (_3491)
        0:
            _6188 = _6180;
        1:
            _6188 = _6183;
        2:
            _6188 = _6186;
        default:
            _6188 = _1744;
        endcase
    end
    assign _6191 = f_entry_now ? _6190 : _6188;
    assign _6177 = _5554[7:7];
    assign _6176 = _5554[6:6];
    assign _6175 = _5554[5:5];
    assign _6174 = _5554[4:4];
    assign _6173 = _5554[3:3];
    assign _6172 = _5554[2:2];
    assign _6171 = _5554[1:1];
    assign _6170 = _5554[0:0];
    assign _6178 = { _6170,
                     _6171,
                     _6172,
                     _6173,
                     _6174,
                     _6175,
                     _6176,
                     _6177 };
    assign _6147 = f_tb_infl ? _3694 : f_tb_ok;
    assign _6149 = _6142 ? _1510 : _6147;
    assign _6151 = f_start_ok ? _1510 : _6149;
    assign _192 = _6151;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_ok <= _1510;
        else
            f_tb_ok <= _192;
    end
    assign _5549 = ~ f_tb_ok;
    assign _5550 = { _5549,
                     _5549 };
    assign _5551 = { _5550,
                     _5550 };
    assign _5552 = { _5551,
                     _5551 };
    assign _6164 = _6142 ? _1510 : f_tb_rd;
    assign _6166 = _6162 ? _1510 : _6164;
    assign _6168 = f_start_ok ? _1510 : _6166;
    assign _193 = _6168;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_infl <= _1510;
        else
            f_tb_infl <= _193;
    end
    assign _6169 = f_tb_infl ? _3148 : f_tb_q;
    assign _194 = _6169;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_q <= _1746;
        else
            f_tb_q <= _194;
    end
    assign _5553 = f_tb_q | _5552;
    assign _5542 = f_tx_empty ? _1744 : _5540;
    assign _5554 = f_tb_load ? _5553 : _5542;
    always @* begin
        case (f_a_tx_op)
        0:
            _6192 = f_tx_sr;
        1:
            _6192 = _5554;
        2:
            _6192 = _6178;
        default:
            _6192 = _6191;
        endcase
    end
    assign _6193 = f_act_en ? _6192 : f_tx_sr;
    assign _195 = _6193;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tx_sr <= _1746;
        else
            f_tx_sr <= _195;
    end
    assign _917 = f_tx_sr[0:0];
    assign _6194 = 8'b00001000;
    assign _6198 = _4499 == _4996;
    assign _6199 = _6198 ? _1721 : _6196;
    assign _6200 = _4497 ? _6199 : _6196;
    assign _196 = _6200;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6196 <= _6194;
        else
            _6196 <= _196;
    end
    assign _6219 = _911 + _3492;
    assign _6205 = _4499 == _4883;
    assign _6206 = _6205 ? _1721 : _6203;
    assign _6207 = _4497 ? _6206 : _6203;
    assign _197 = _6207;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6203 <= _5637;
        else
            _6203 <= _197;
    end
    assign _6217 = _1652[7:7];
    assign _6220 = _6217 ? _6219 : _6203;
    assign _6216 = _911 - _3492;
    assign _6213 = _578[30:29];
    assign _6211 = _1113[99:98];
    assign _6210 = _1107[99:98];
    assign _6209 = _1101[99:98];
    assign _6208 = _507[99:98];
    always @* begin
        case (f_winner)
        0:
            _6212 = _6208;
        1:
            _6212 = _6209;
        2:
            _6212 = _6210;
        default:
            _6212 = _6211;
        endcase
    end
    assign _6214 = f_entry_now ? _6213 : _6212;
    always @* begin
        case (_6214)
        0:
            _6221 = _911;
        1:
            _6221 = _6216;
        2:
            _6221 = _6220;
        default:
            _6221 = _6196;
        endcase
    end
    assign _6222 = f_act_en ? _6221 : _911;
    assign _198 = _6222;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _911 <= _1746;
        else
            _911 <= _198;
    end
    assign _913 = _911 == _1746;
    assign f_tx_head_mark = _5539[8:8];
    assign _8332 = _380 + _5842;
    assign _8330 = _380 - _5842;
    assign _8333 = _5345 ? _8332 : _8330;
    assign _4364 = _380 == _3651;
    assign _5344 = ~ _4364;
    assign _5341 = ~ _4362;
    assign _6228 = _6225 ? _3694 : _1510;
    assign _199 = _6228;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4789 <= _1510;
        else
            _4789 <= _199;
    end
    assign _5342 = _4789 & _5341;
    assign _4359 = _1835 & _1839;
    assign _4360 = ~ _4359;
    assign _2419 = ~ g_rx_push_0;
    assign _2413 = g_bitpos + _3730;
    assign _2408 = ~ _2319;
    assign g_tx_bit = _2398 & _2406;
    assign _2409 = g_tx_bit & _2408;
    assign _2410 = _2409 & g_data_left;
    assign _2411 = _2360 | _2410;
    assign _2414 = _2411 ? _2413 : g_bitpos;
    assign _2416 = _2414 == _1518;
    assign _2417 = ~ _2416;
    assign _2379 = ~ _2369;
    assign _2378 = _2377 & _1839;
    assign _2380 = _2378 & _2379;
    assign _2418 = _2380 & _2417;
    assign _2420 = _2418 & _2419;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2423 <= _1510;
        else
            _2423 <= _2420;
    end
    assign _2370 = _2368 & _2369;
    assign _2371 = ~ _2370;
    assign _2365 = g_bitpos == _3703;
    assign _2352 = g_cnt[5:0];
    assign _2357 = _2352 < _2356;
    assign _2358 = ~ _2357;
    assign _2348 = g_cnt[15:6];
    assign _2350 = _2348 == _1522;
    assign _2351 = ~ _2350;
    assign _2359 = _2351 | _2358;
    assign _2325 = ~ g_hunt;
    assign _8315 = ~ _2093;
    assign _8316 = _1839 & _8315;
    assign _8317 = _8316 | _2382;
    assign _8320 = _8317 ? _1737 : _1738;
    assign _8308 = ~ _2406;
    assign _8309 = _2398 & _8308;
    assign _8310 = _985 | _8309;
    assign _8311 = _8310 | _8300;
    assign _8313 = _8311 ? _1738 : _8307;
    assign _8294 = g_run + _3730;
    assign _8291 = g_run + _3730;
    assign _8287 = vdd == g_last_0;
    assign _8285 = g_run == _1518;
    assign _8286 = ~ _8285;
    assign _8288 = _8286 & _8287;
    assign _8292 = _8288 ? _8291 : _3730;
    assign _8283 = _2310 == _1738;
    assign _8295 = _8283 ? _8294 : _8292;
    assign _8296 = _8295 == _2317;
    assign _8277 = g_run + _3730;
    assign _8273 = gnd == g_last_0;
    assign _8271 = g_run == _1518;
    assign _8272 = ~ _8271;
    assign _8274 = _8272 & _8273;
    assign _8278 = _8274 ? _8277 : _3730;
    assign _8269 = _2310 == _1738;
    assign _8280 = _8269 ? _1518 : _8278;
    assign _8281 = _8280 == _2317;
    assign _8297 = _4656 ? _8296 : _8281;
    assign _8298 = _2313 & _8297;
    assign _8299 = ~ _8298;
    assign _8265 = g_left == _5842;
    assign _8263 = g_left == _3095;
    assign _8266 = _5916 ? _8265 : _8263;
    assign _8258 = g_cnt + _8517;
    assign _8259 = _8258 == _2345;
    assign _8256 = g_cnt == _2345;
    assign _8260 = _2347 ? _8259 : _8256;
    assign _8254 = ~ _4665;
    assign _8252 = ~ g_hunt;
    assign _8253 = _2306 & _8252;
    assign _8255 = _8253 & _8254;
    assign _8261 = _8255 & _8260;
    assign _8267 = _8261 & _8266;
    assign _8300 = _8267 & _8299;
    assign _8302 = _8300 ? _3410 : _8251;
    assign _8304 = _4665 ? _3392 : _8302;
    assign _8248 = _2406 ? _8246 : _3410;
    assign _8242 = _1847 & _2116;
    assign _8244 = _8242 ? _1738 : g_mode_0;
    assign _8246 = _2384 ? _1738 : _8244;
    assign _8249 = _2398 ? _8248 : _8246;
    assign _6260 = _2406 ? _6259 : _6231;
    assign _6261 = _2398 ? _6260 : _6231;
    assign _200 = _6261;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6231 <= _1510;
        else
            _6231 <= _200;
    end
    assign _6273 = ~ _6259;
    assign _6271 = ~ f_lane0_out;
    assign _6272 = _6259 ? f_lane0_out : _6271;
    always @* begin
        case (_2117)
        0:
            _6274 = _6259;
        1:
            _6274 = _6272;
        2:
            _6274 = _6273;
        default:
            _6274 = _6259;
        endcase
    end
    assign _6275 = _2406 ? _6274 : _3694;
    assign _6276 = _2398 ? _6275 : f_lane0_out;
    assign _6268 = ~ _2397;
    assign _6265 = _2117 == _1738;
    assign _6262 = ~ _1839;
    assign _6263 = _1849 & _6262;
    assign _6266 = _6263 & _6265;
    assign _6267 = _6266 & _2305;
    assign _6269 = _6267 & _6268;
    assign _6277 = _6269 ? _6231 : _6276;
    assign _6279 = _3570 ? _3694 : _6277;
    assign _6281 = _2377 ? _3694 : _6279;
    assign _6283 = _2368 ? _3694 : _6281;
    assign _6285 = _3575 ? _3694 : _6283;
    assign _201 = _6285;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _3568 = _2109 == f_lane0_out;
    assign _3569 = ~ _3568;
    assign _3564 = _2117 == _1738;
    assign _3565 = ~ _3564;
    assign _3561 = ~ _2087;
    assign _3559 = _1838[6:6];
    assign _8216 = ~ _2446;
    assign _8217 = _1911 & _8216;
    assign _8218 = _8217 | _2729;
    assign _8221 = _8218 ? _1737 : _1738;
    assign _8209 = ~ _2753;
    assign _8210 = _2745 & _8209;
    assign _8211 = _999 | _8210;
    assign _8212 = _8211 | _8201;
    assign _8214 = _8212 ? _1738 : _8208;
    assign _8195 = g_run_0 + _3730;
    assign _8192 = g_run_0 + _3730;
    assign _8188 = vdd == g_last;
    assign _8186 = g_run_0 == _1518;
    assign _8187 = ~ _8186;
    assign _8189 = _8187 & _8188;
    assign _8193 = _8189 ? _8192 : _3730;
    assign _8184 = _2657 == _1738;
    assign _8196 = _8184 ? _8195 : _8193;
    assign _8197 = _8196 == _2664;
    assign _8178 = g_run_0 + _3730;
    assign _8174 = gnd == g_last;
    assign _8172 = g_run_0 == _1518;
    assign _8173 = ~ _8172;
    assign _8175 = _8173 & _8174;
    assign _8179 = _8175 ? _8178 : _3730;
    assign _8170 = _2657 == _1738;
    assign _8181 = _8170 ? _1518 : _8179;
    assign _8182 = _8181 == _2664;
    assign _8198 = _4697 ? _8197 : _8182;
    assign _8199 = _2660 & _8198;
    assign _8200 = ~ _8199;
    assign _8166 = g_left_0 == _5842;
    assign _8164 = g_left_0 == _3095;
    assign _8167 = _5818 ? _8166 : _8164;
    assign _8159 = g_cnt_0 + _8517;
    assign _8160 = _8159 == _2692;
    assign _8157 = g_cnt_0 == _2692;
    assign _8161 = _2694 ? _8160 : _8157;
    assign _8155 = ~ _4706;
    assign _8153 = ~ g_hunt_0;
    assign _8154 = _2653 & _8153;
    assign _8156 = _8154 & _8155;
    assign _8162 = _8156 & _8161;
    assign _8168 = _8162 & _8167;
    assign _8201 = _8168 & _8200;
    assign _8203 = _8201 ? _3410 : _8152;
    assign _8205 = _4706 ? _3392 : _8203;
    assign _8149 = _2753 ? _8147 : _3410;
    assign _8143 = _1919 & _2469;
    assign _8145 = _8143 ? _1738 : g_mode;
    assign _8147 = _2731 ? _1738 : _8145;
    assign _8150 = _2745 ? _8149 : _8147;
    assign _8152 = _3529 ? _3392 : _8150;
    assign _2616 = _2610 == _1632;
    assign _2613 = _2529 == _2610;
    assign _2604 = _2493[15:2];
    assign _2605 = { _3392,
                     _2604 };
    assign _2601 = _2493[15:1];
    assign _2602 = { _1510,
                     _2601 };
    assign _2606 = _2602 + _2605;
    assign _2598 = _2493[15:1];
    assign _2599 = { _1510,
                     _2598 };
    assign _2596 = _1911 & _2472;
    assign _2607 = _2596 ? _2606 : _2599;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2610 <= _1632;
        else
            _2610 <= _2607;
    end
    assign _2611 = g_ph_0 == _2610;
    assign _2595 = ~ _2594;
    assign _2612 = _2595 & _2611;
    assign _2614 = _2588 ? _2613 : _2612;
    assign _2617 = _2482 ? _2616 : _2614;
    assign _8099 = ~ _2568;
    assign _8097 = ~ _4686;
    assign _8095 = ~ _2446;
    assign _8096 = _2472 & _8095;
    assign _8098 = _8096 & _8097;
    assign _8100 = _8098 & _8099;
    assign _8093 = ~ _5790;
    assign _8094 = g_hunt_0 & _8093;
    assign _8101 = _8094 & _8100;
    assign _8102 = _2667 ? _8101 : _8092;
    assign _4704 = _4697 == _4703;
    assign _4705 = ~ _4704;
    assign _2664 = _2656[4:2];
    assign _8072 = g_run_0 + _3730;
    assign _8073 = _4697 ? _8072 : _1518;
    assign _8068 = g_run_0 + _3730;
    assign _8064 = _4697 == g_last;
    assign _8062 = g_run_0 == _1518;
    assign _8063 = ~ _8062;
    assign _8065 = _8063 & _8064;
    assign _8069 = _8065 ? _8068 : _3730;
    assign _8060 = _2657 == _1738;
    assign _8074 = _8060 ? _8073 : _8069;
    assign _8075 = _4706 ? _8058 : _8074;
    assign _8054 = g_run_0 + _3730;
    assign _8055 = _6316 ? _8054 : _1518;
    assign _8050 = g_run_0 + _3730;
    assign _8046 = _6316 == g_last;
    assign _8044 = g_run_0 == _1518;
    assign _8045 = ~ _8044;
    assign _8047 = _8045 & _8046;
    assign _8051 = _8047 ? _8050 : _3730;
    assign _8042 = _2657 == _1738;
    assign _8056 = _8042 ? _8055 : _8051;
    assign _8057 = _2753 ? _8056 : g_run_0;
    assign _2733 = ~ _1911;
    assign _8027 = ~ _1959;
    assign _1966 = f_pkt_tx_req1 | _1965;
    assign _1860 = ~ _1859;
    assign _7630 = _1859 ? _3694 : _1854;
    assign _4590 = ~ _4567;
    assign _2302 = f_strobes[7:7];
    assign _2301 = f_strobes[6:6];
    assign _2300 = f_strobes[5:5];
    assign _2299 = f_strobes[4:4];
    assign _2298 = f_strobes[3:3];
    assign _2297 = f_strobes[2:2];
    assign _2296 = f_strobes[1:1];
    assign _3548 = ~ _2744;
    assign _3541 = _2745 & _3540;
    assign _6520 = _3541 ? _2753 : g_ck_slot;
    assign _6317 = _2753 ? _6316 : _6288;
    assign _6318 = _2745 ? _6317 : _6288;
    assign _202 = _6318;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6288 <= _1510;
        else
            _6288 <= _202;
    end
    assign _6507 = ~ _6316;
    assign _6505 = ~ f_lane1_out;
    assign _6506 = _6316 ? f_lane1_out : _6505;
    assign _6321 = _4706 ? _6320 : _4697;
    assign _6319 = _2753 ? _6316 : g_last;
    assign _6320 = _2745 ? _6319 : g_last;
    assign _6322 = _2653 ? _6321 : _6320;
    assign _6324 = _2715 ? _3694 : _6322;
    assign _203 = _6324;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_last <= vdd;
        else
            g_last <= _203;
    end
    assign _4702 = ~ g_last;
    assign _4699 = _2657 == _1737;
    assign _4703 = _4699 ? _4702 : gnd;
    assign _6313 = _6305[7:7];
    assign _6312 = _6305[6:6];
    assign _6311 = _6305[5:5];
    assign _6310 = _6305[4:4];
    assign _6309 = _6305[3:3];
    assign _6308 = _6305[2:2];
    assign _6307 = _6305[1:1];
    assign _6303 = _6295[7:7];
    assign _6302 = _6295[6:6];
    assign _6301 = _6295[5:5];
    assign _6300 = _6295[4:4];
    assign _6299 = _6295[3:3];
    assign _6298 = _6295[2:2];
    assign _6297 = _6295[1:1];
    assign _6296 = _6295[0:0];
    assign _6304 = { _6296,
                     _6297,
                     _6298,
                     _6299,
                     _6300,
                     _6301,
                     _6302,
                     _6303 };
    assign _6305 = _6289 ? _6295 : _6304;
    assign _6306 = _6305[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6314 = _6306;
        1:
            _6314 = _6307;
        2:
            _6314 = _6308;
        3:
            _6314 = _6309;
        4:
            _6314 = _6310;
        5:
            _6314 = _6311;
        6:
            _6314 = _6312;
        default:
            _6314 = _6313;
        endcase
    end
    assign _5823 = _1910[7:7];
    assign _6335 = _374[1:1];
    assign _6336 = ~ _6335;
    assign _6331 = _1802[4:0];
    assign _6333 = _6331 == _3250;
    assign _6328 = _1802[5:5];
    assign _6330 = _6328 == _3694;
    assign _6334 = _6330 & _6333;
    assign _6337 = _6334 & _6336;
    assign _6338 = _6337 ? _1721 : _6327;
    assign _6339 = _4825 ? _6338 : _6327;
    assign _204 = _6339;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6327 <= _1746;
        else
            _6327 <= _204;
    end
    assign _6350 = _374[1:1];
    assign _6351 = ~ _6350;
    assign _6346 = _1802[4:0];
    assign _6348 = _6346 == _3256;
    assign _6343 = _1802[5:5];
    assign _6345 = _6343 == _3694;
    assign _6349 = _6345 & _6348;
    assign _6352 = _6349 & _6351;
    assign _6353 = _6352 ? _1721 : _6342;
    assign _6354 = _4825 ? _6353 : _6342;
    assign _205 = _6354;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6342 <= _1746;
        else
            _6342 <= _205;
    end
    assign _6365 = _374[1:1];
    assign _6366 = ~ _6365;
    assign _6361 = _1802[4:0];
    assign _6363 = _6361 == _3262;
    assign _6358 = _1802[5:5];
    assign _6360 = _6358 == _3694;
    assign _6364 = _6360 & _6363;
    assign _6367 = _6364 & _6366;
    assign _6368 = _6367 ? _1721 : _6357;
    assign _6369 = _4825 ? _6368 : _6357;
    assign _206 = _6369;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6357 <= _1746;
        else
            _6357 <= _206;
    end
    assign _6380 = _374[1:1];
    assign _6381 = ~ _6380;
    assign _6376 = _1802[4:0];
    assign _6378 = _6376 == _3268;
    assign _6373 = _1802[5:5];
    assign _6375 = _6373 == _3694;
    assign _6379 = _6375 & _6378;
    assign _6382 = _6379 & _6381;
    assign _6383 = _6382 ? _1721 : _6372;
    assign _6384 = _4825 ? _6383 : _6372;
    assign _207 = _6384;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6372 <= _1746;
        else
            _6372 <= _207;
    end
    assign _6492 = { _6372,
                     _6357,
                     _6342,
                     _6327 };
    assign _6485 = g_crc[30:0];
    assign _6487 = { _6485,
                     _1510 };
    assign _6478 = g_crc[31:31];
    assign _6479 = _4697 ^ _6478;
    assign _6481 = _6479 ? _6454 : _1710;
    assign _6475 = g_crc[30:0];
    assign _6477 = { _6475,
                     _1510 };
    assign _6482 = _6477 ^ _6481;
    assign _6467 = g_cnt_0[5:0];
    assign _6472 = _6467 < _6471;
    assign _6473 = ~ _6472;
    assign _6462 = g_cnt_0[15:6];
    assign _6464 = _6462 == _1522;
    assign _6465 = ~ _6464;
    assign _6461 = ~ _5765;
    assign _6466 = _6461 | _6465;
    assign _6474 = _6466 | _6473;
    assign _6483 = _6474 ? _6482 : _6460;
    assign _6484 = _2694 ? _6483 : _6460;
    assign _6488 = _5818 ? _6487 : _6484;
    assign _6489 = _2667 ? _6488 : _6460;
    assign _6490 = _4706 ? _6460 : _6489;
    assign _6395 = _374[1:1];
    assign _6396 = ~ _6395;
    assign _6391 = _1802[4:0];
    assign _6393 = _6391 == _3226;
    assign _6388 = _1802[5:5];
    assign _6390 = _6388 == _3694;
    assign _6394 = _6390 & _6393;
    assign _6397 = _6394 & _6396;
    assign _6398 = _6397 ? _1721 : _6387;
    assign _6399 = _4825 ? _6398 : _6387;
    assign _208 = _6399;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6387 <= _1746;
        else
            _6387 <= _208;
    end
    assign _6410 = _374[1:1];
    assign _6411 = ~ _6410;
    assign _6406 = _1802[4:0];
    assign _6408 = _6406 == _3232;
    assign _6403 = _1802[5:5];
    assign _6405 = _6403 == _3694;
    assign _6409 = _6405 & _6408;
    assign _6412 = _6409 & _6411;
    assign _6413 = _6412 ? _1721 : _6402;
    assign _6414 = _4825 ? _6413 : _6402;
    assign _209 = _6414;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6402 <= _1746;
        else
            _6402 <= _209;
    end
    assign _6425 = _374[1:1];
    assign _6426 = ~ _6425;
    assign _6421 = _1802[4:0];
    assign _6423 = _6421 == _3238;
    assign _6418 = _1802[5:5];
    assign _6420 = _6418 == _3694;
    assign _6424 = _6420 & _6423;
    assign _6427 = _6424 & _6426;
    assign _6428 = _6427 ? _1721 : _6417;
    assign _6429 = _4825 ? _6428 : _6417;
    assign _210 = _6429;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6417 <= _1746;
        else
            _6417 <= _210;
    end
    assign _6440 = _374[1:1];
    assign _6441 = ~ _6440;
    assign _6436 = _1802[4:0];
    assign _6438 = _6436 == _3244;
    assign _6433 = _1802[5:5];
    assign _6435 = _6433 == _3694;
    assign _6439 = _6435 & _6438;
    assign _6442 = _6439 & _6441;
    assign _6443 = _6442 ? _1721 : _6432;
    assign _6444 = _4825 ? _6443 : _6432;
    assign _211 = _6444;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6432 <= _1746;
        else
            _6432 <= _211;
    end
    assign _6454 = { _6432,
                     _6417,
                     _6402,
                     _6387 };
    assign _6451 = g_crc[31:31];
    assign _6452 = _6316 ^ _6451;
    assign _6455 = _6452 ? _6454 : _1710;
    assign _6448 = g_crc[30:0];
    assign _6450 = { _6448,
                     _1510 };
    assign _6456 = _6450 ^ _6455;
    assign _6445 = g_crc[30:0];
    assign _6447 = { _6445,
                     _1510 };
    assign _6457 = g_data_left_0 ? _6456 : _6447;
    assign _6458 = _2666 ? g_crc : _6457;
    assign _6459 = _2753 ? _6458 : g_crc;
    assign _6460 = _2745 ? _6459 : g_crc;
    assign _6491 = _2653 ? _6490 : _6460;
    assign _6493 = _2715 ? _6492 : _6491;
    assign _6495 = _3534 ? _1710 : _6493;
    assign _212 = _6495;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_crc <= _1710;
        else
            g_crc <= _212;
    end
    assign _5822 = g_crc[31:31];
    assign _5824 = _5822 ^ _5823;
    assign _6315 = g_data_left_0 ? _6314 : _5824;
    assign _6316 = _2666 ? _4703 : _6315;
    always @* begin
        case (_2470)
        0:
            _6508 = _6316;
        1:
            _6508 = _6506;
        2:
            _6508 = _6507;
        default:
            _6508 = _6316;
        endcase
    end
    assign _6509 = _2753 ? _6508 : _3694;
    assign _6510 = _2745 ? _6509 : f_lane1_out;
    assign _2649 = f_strobes[7:7];
    assign _2648 = f_strobes[6:6];
    assign _2647 = f_strobes[5:5];
    assign _2646 = f_strobes[4:4];
    assign _2645 = f_strobes[3:3];
    assign _2644 = f_strobes[2:2];
    assign _2643 = f_strobes[1:1];
    assign _2642 = f_strobes[0:0];
    assign _2641 = _2443[6:4];
    always @* begin
        case (_2641)
        0:
            f_samp1 = _2642;
        1:
            f_samp1 = _2643;
        2:
            f_samp1 = _2644;
        3:
            f_samp1 = _2645;
        4:
            f_samp1 = _2646;
        5:
            f_samp1 = _2647;
        6:
            f_samp1 = _2648;
        default:
            f_samp1 = _2649;
        endcase
    end
    assign _2638 = ~ _2632;
    assign _2639 = _2635 & _2638;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2635 <= _1510;
        else
            _2635 <= _2632;
    end
    assign _2636 = ~ _2635;
    assign _2628 = _452[7:7];
    assign _2627 = _452[6:6];
    assign _2626 = _452[5:5];
    assign _2625 = _452[4:4];
    assign _2624 = _452[3:3];
    assign _2623 = _452[2:2];
    assign _2622 = _452[1:1];
    assign _2621 = _452[0:0];
    assign _2620 = _2449[2:0];
    always @* begin
        case (_2620)
        0:
            _2629 = _2621;
        1:
            _2629 = _2622;
        2:
            _2629 = _2623;
        3:
            _2629 = _2624;
        4:
            _2629 = _2625;
        5:
            _2629 = _2626;
        6:
            _2629 = _2627;
        default:
            _2629 = _2628;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2632 <= _1510;
        else
            _2632 <= _2629;
    end
    assign _2637 = _2632 & _2636;
    assign _2619 = _1910[2:2];
    assign _2640 = _2619 ? _2639 : _2637;
    assign _2651 = _2445 ? f_samp1 : _2640;
    assign _2740 = g_ph_0 == _1632;
    assign _2737 = ~ _2594;
    assign _2736 = ~ _2588;
    assign _2738 = _2736 & _2737;
    assign _2741 = _2738 & _2740;
    assign _2742 = _2482 ? vdd : _2741;
    assign _2735 = ~ _2478;
    assign _2743 = _2735 & _2742;
    assign _2744 = _2446 ? _2651 : _2743;
    assign _6502 = ~ _2744;
    assign _6499 = _2470 == _1738;
    assign _6496 = ~ _1911;
    assign _6497 = _1921 & _6496;
    assign _6500 = _6497 & _6499;
    assign _6501 = _6500 & _2652;
    assign _6503 = _6501 & _6502;
    assign _6511 = _6503 ? _6288 : _6510;
    assign _6513 = _3529 ? _3694 : _6511;
    assign _6515 = _2724 ? _3694 : _6513;
    assign _6517 = _2715 ? _3694 : _6515;
    assign _6519 = _3534 ? _3694 : _6517;
    assign _213 = _6519;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _213;
    end
    assign _3527 = _2462 == f_lane1_out;
    assign _3528 = ~ _3527;
    assign _3523 = _2470 == _1738;
    assign _3524 = ~ _3523;
    assign _3520 = ~ _2440;
    assign _3518 = _1910[6:6];
    assign _3516 = ~ _1911;
    assign _3517 = _1921 & _3516;
    assign _3519 = _3517 & _3518;
    assign _3521 = _3519 & _3520;
    assign _3525 = _3521 & _3524;
    assign _3526 = _3525 & _2652;
    assign _3529 = _3526 & _3528;
    assign _3530 = _3529 | _2724;
    assign _3531 = _3530 | _2715;
    assign _3535 = _3531 | _3534;
    assign _6522 = _3535 ? _1510 : _6520;
    assign _214 = _6522;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_ck_slot <= _1510;
        else
            g_ck_slot <= _214;
    end
    assign _3539 = ~ _2440;
    assign _3537 = _2443[0:0];
    assign _3536 = ~ _1911;
    assign _3538 = _3536 & _3537;
    assign _3540 = _3538 & _3539;
    assign _3542 = _3540 & _1921;
    assign _3546 = _3542 & g_ck_slot;
    assign _3547 = _3546 & _2652;
    assign f_strobe1 = _3547 & _3548;
    assign _3589 = ~ _2397;
    assign _2266 = _2260 == _1632;
    assign _2263 = _2179 == _2260;
    assign _2254 = _2140[15:2];
    assign _2255 = { _3392,
                     _2254 };
    assign _2251 = _2140[15:1];
    assign _2252 = { _1510,
                     _2251 };
    assign _2256 = _2252 + _2255;
    assign _2248 = _2140[15:1];
    assign _2249 = { _1510,
                     _2248 };
    assign _2246 = _1839 & _2119;
    assign _2257 = _2246 ? _2256 : _2249;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2260 <= _1632;
        else
            _2260 <= _2257;
    end
    assign _2261 = g_ph == _2260;
    assign _2245 = ~ _2244;
    assign _2262 = _2245 & _2261;
    assign _2264 = _2238 ? _2263 : _2262;
    assign _2267 = _2129 ? _2266 : _2264;
    assign _2126 = ~ _2125;
    assign _2268 = _2126 & _2267;
    assign _2305 = _2093 ? _2304 : _2268;
    assign _3582 = _2398 & _3581;
    assign _6523 = _3582 ? _2406 : g_ck_slot_0;
    assign _3571 = _3570 | _2377;
    assign _3572 = _3571 | _2368;
    assign _3576 = _3572 | _3575;
    assign _6525 = _3576 ? _1510 : _6523;
    assign _215 = _6525;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_ck_slot_0 <= _1510;
        else
            g_ck_slot_0 <= _215;
    end
    assign _3580 = ~ _2087;
    assign _3578 = _2090[0:0];
    assign _3577 = ~ _1839;
    assign _3579 = _3577 & _3578;
    assign _3581 = _3579 & _3580;
    assign _3583 = _3581 & _1849;
    assign _3587 = _3583 & g_ck_slot_0;
    assign _3588 = _3587 & _2305;
    assign f_strobe0 = _3588 & _3589;
    assign _6526 = f_strobe0 | f_strobe1;
    assign _216 = _6526;
    assign _6540 = f_strobes[6:0];
    assign _6541 = { _6540,
                     _216 };
    assign _6535 = f_lane_cmd == _4797;
    assign _6536 = _6535 & _1911;
    assign _6537 = _6536 & _2444;
    assign _6531 = f_lane_cmd == _3730;
    assign _6532 = _6531 & _1839;
    assign _6533 = _6532 & _2091;
    assign _6538 = _6533 | _6537;
    assign _6528 = f_lane_cmd == _3658;
    assign _6529 = _6528 | _3444;
    assign _6539 = _6529 | _6538;
    assign _217 = _6539;
    assign _6543 = _217 ? _1746 : _6541;
    assign _218 = _6543;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_strobes <= _1746;
        else
            f_strobes <= _218;
    end
    assign _2295 = f_strobes[0:0];
    assign _2291 = _2090[6:4];
    always @* begin
        case (_2291)
        0:
            f_samp0 = _2295;
        1:
            f_samp0 = _2296;
        2:
            f_samp0 = _2297;
        3:
            f_samp0 = _2298;
        4:
            f_samp0 = _2299;
        5:
            f_samp0 = _2300;
        6:
            f_samp0 = _2301;
        default:
            f_samp0 = _2302;
        endcase
    end
    assign _2288 = ~ _2282;
    assign _2289 = _2285 & _2288;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2285 <= _1510;
        else
            _2285 <= _2282;
    end
    assign _2286 = ~ _2285;
    assign _2278 = _452[7:7];
    assign _2277 = _452[6:6];
    assign _2276 = _452[5:5];
    assign _2275 = _452[4:4];
    assign _2274 = _452[3:3];
    assign _2273 = _452[2:2];
    assign _2272 = _452[1:1];
    assign _2271 = _452[0:0];
    assign _2270 = _2096[2:0];
    always @* begin
        case (_2270)
        0:
            _2279 = _2271;
        1:
            _2279 = _2272;
        2:
            _2279 = _2273;
        3:
            _2279 = _2274;
        4:
            _2279 = _2275;
        5:
            _2279 = _2276;
        6:
            _2279 = _2277;
        default:
            _2279 = _2278;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2282 <= _1510;
        else
            _2282 <= _2279;
    end
    assign _2287 = _2282 & _2286;
    assign _2269 = _1838[2:2];
    assign _2290 = _2269 ? _2289 : _2287;
    assign _2304 = _2092 ? f_samp0 : _2290;
    assign _2393 = g_ph == _1632;
    assign _2390 = ~ _2244;
    assign _2389 = ~ _2238;
    assign _2391 = _2389 & _2390;
    assign _2394 = _2391 & _2393;
    assign _2395 = _2129 ? vdd : _2394;
    assign _7520 = ~ _2218;
    assign _7518 = ~ _4645;
    assign _7516 = ~ _2093;
    assign _7517 = _2119 & _7516;
    assign _7519 = _7517 & _7518;
    assign _7521 = _7519 & _7520;
    assign _7514 = ~ _5897;
    assign _7515 = g_hunt & _7514;
    assign _7522 = _7515 & _7521;
    assign _7523 = _2320 ? _7522 : _7513;
    assign _4663 = _4656 == _4662;
    assign _4664 = ~ _4663;
    assign _2317 = _2309[4:2];
    assign _7493 = g_run + _3730;
    assign _7494 = _4656 ? _7493 : _1518;
    assign _7489 = g_run + _3730;
    assign _7485 = _4656 == g_last_0;
    assign _7483 = g_run == _1518;
    assign _7484 = ~ _7483;
    assign _7486 = _7484 & _7485;
    assign _7490 = _7486 ? _7489 : _3730;
    assign _7481 = _2310 == _1738;
    assign _7495 = _7481 ? _7494 : _7490;
    assign _7496 = _4665 ? _7479 : _7495;
    assign _7475 = g_run + _3730;
    assign _7476 = _6259 ? _7475 : _1518;
    assign _7471 = g_run + _3730;
    assign _6546 = _4665 ? _6545 : _4656;
    assign _6544 = _2406 ? _6259 : g_last_0;
    assign _6545 = _2398 ? _6544 : g_last_0;
    assign _6547 = _2306 ? _6546 : _6545;
    assign _6549 = _2368 ? _3694 : _6547;
    assign _219 = _6549;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_last_0 <= vdd;
        else
            g_last_0 <= _219;
    end
    assign _4661 = ~ g_last_0;
    assign _4658 = _2310 == _1737;
    assign _4662 = _4658 ? _4661 : gnd;
    assign _6256 = _6248[7:7];
    assign _6255 = _6248[6:6];
    assign _6254 = _6248[5:5];
    assign _6253 = _6248[4:4];
    assign _6252 = _6248[3:3];
    assign _6251 = _6248[2:2];
    assign _6250 = _6248[1:1];
    assign _6246 = _6238[7:7];
    assign _6245 = _6238[6:6];
    assign _6244 = _6238[5:5];
    assign _6243 = _6238[4:4];
    assign _6242 = _6238[3:3];
    assign _6241 = _6238[2:2];
    assign _6240 = _6238[1:1];
    assign _6558 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6560 = _6557 ? _1510 : _6558;
    assign _6562 = _6555 ? _1510 : _6560;
    assign _220 = _6562;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1859 <= _1510;
        else
            _1859 <= _220;
    end
    assign _6566 = _1859 ? _3148 : _6565;
    assign _221 = _6566;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6565 <= _1746;
        else
            _6565 <= _221;
    end
    assign _222 = _6565;
    assign _5536 = _5348 == _3364;
    assign _5537 = _5345 & _5536;
    assign _5534 = 9'b000000000;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5538 <= _5534;
        else
            if (_5537)
                _5538 <= _5338;
    end
    assign _5530 = _5348 == _3358;
    assign _5531 = _5345 & _5530;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5532 <= _5534;
        else
            if (_5531)
                _5532 <= _5338;
    end
    assign _5524 = _5348 == _3352;
    assign _5525 = _5345 & _5524;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5526 <= _5534;
        else
            if (_5525)
                _5526 <= _5338;
    end
    assign _5518 = _5348 == _3346;
    assign _5519 = _5345 & _5518;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5520 <= _5534;
        else
            if (_5519)
                _5520 <= _5338;
    end
    assign _5512 = _5348 == _3340;
    assign _5513 = _5345 & _5512;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5514 <= _5534;
        else
            if (_5513)
                _5514 <= _5338;
    end
    assign _5506 = _5348 == _3334;
    assign _5507 = _5345 & _5506;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5508 <= _5534;
        else
            if (_5507)
                _5508 <= _5338;
    end
    assign _5500 = _5348 == _3328;
    assign _5501 = _5345 & _5500;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5502 <= _5534;
        else
            if (_5501)
                _5502 <= _5338;
    end
    assign _5494 = _5348 == _3322;
    assign _5495 = _5345 & _5494;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5496 <= _5534;
        else
            if (_5495)
                _5496 <= _5338;
    end
    assign _5488 = _5348 == _3316;
    assign _5489 = _5345 & _5488;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5490 <= _5534;
        else
            if (_5489)
                _5490 <= _5338;
    end
    assign _5482 = _5348 == _3310;
    assign _5483 = _5345 & _5482;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5484 <= _5534;
        else
            if (_5483)
                _5484 <= _5338;
    end
    assign _5476 = _5348 == _3304;
    assign _5477 = _5345 & _5476;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5478 <= _5534;
        else
            if (_5477)
                _5478 <= _5338;
    end
    assign _5470 = _5348 == _3298;
    assign _5471 = _5345 & _5470;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5472 <= _5534;
        else
            if (_5471)
                _5472 <= _5338;
    end
    assign _5464 = _5348 == _3292;
    assign _5465 = _5345 & _5464;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5466 <= _5534;
        else
            if (_5465)
                _5466 <= _5338;
    end
    assign _5458 = _5348 == _3286;
    assign _5459 = _5345 & _5458;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5460 <= _5534;
        else
            if (_5459)
                _5460 <= _5338;
    end
    assign _5452 = _5348 == _3280;
    assign _5453 = _5345 & _5452;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5454 <= _5534;
        else
            if (_5453)
                _5454 <= _5338;
    end
    assign _5446 = _5348 == _3274;
    assign _5447 = _5345 & _5446;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5448 <= _5534;
        else
            if (_5447)
                _5448 <= _5338;
    end
    assign _5440 = _5348 == _3268;
    assign _5441 = _5345 & _5440;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5442 <= _5534;
        else
            if (_5441)
                _5442 <= _5338;
    end
    assign _5434 = _5348 == _3262;
    assign _5435 = _5345 & _5434;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5436 <= _5534;
        else
            if (_5435)
                _5436 <= _5338;
    end
    assign _5428 = _5348 == _3256;
    assign _5429 = _5345 & _5428;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5430 <= _5534;
        else
            if (_5429)
                _5430 <= _5338;
    end
    assign _5422 = _5348 == _3250;
    assign _5423 = _5345 & _5422;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5424 <= _5534;
        else
            if (_5423)
                _5424 <= _5338;
    end
    assign _5416 = _5348 == _3244;
    assign _5417 = _5345 & _5416;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5418 <= _5534;
        else
            if (_5417)
                _5418 <= _5338;
    end
    assign _5410 = _5348 == _3238;
    assign _5411 = _5345 & _5410;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5412 <= _5534;
        else
            if (_5411)
                _5412 <= _5338;
    end
    assign _5404 = _5348 == _3232;
    assign _5405 = _5345 & _5404;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5406 <= _5534;
        else
            if (_5405)
                _5406 <= _5338;
    end
    assign _5398 = _5348 == _3226;
    assign _5399 = _5345 & _5398;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5400 <= _5534;
        else
            if (_5399)
                _5400 <= _5338;
    end
    assign _5392 = _5348 == _3220;
    assign _5393 = _5345 & _5392;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5394 <= _5534;
        else
            if (_5393)
                _5394 <= _5338;
    end
    assign _5386 = _5348 == _3214;
    assign _5387 = _5345 & _5386;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5388 <= _5534;
        else
            if (_5387)
                _5388 <= _5338;
    end
    assign _5380 = _5348 == _3208;
    assign _5381 = _5345 & _5380;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5382 <= _5534;
        else
            if (_5381)
                _5382 <= _5338;
    end
    assign _5374 = _5348 == _3202;
    assign _5375 = _5345 & _5374;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5376 <= _5534;
        else
            if (_5375)
                _5376 <= _5338;
    end
    assign _5368 = _5348 == _3196;
    assign _5369 = _5345 & _5368;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5370 <= _5534;
        else
            if (_5369)
                _5370 <= _5338;
    end
    assign _5362 = _5348 == _3190;
    assign _5363 = _5345 & _5362;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5364 <= _5534;
        else
            if (_5363)
                _5364 <= _5338;
    end
    assign _5356 = _5348 == _3184;
    assign _5357 = _5345 & _5356;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5358 <= _5534;
        else
            if (_5357)
                _5358 <= _5338;
    end
    assign _6568 = _5348 + _3184;
    assign _6569 = _5345 ? _6568 : _5348;
    assign _223 = _6569;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5348 <= _3178;
        else
            _5348 <= _223;
    end
    assign _5350 = _5348 == _3178;
    assign _5351 = _5345 & _5350;
    assign _6577 = _6576 ? g_byte : _6574;
    assign _6575 = _6571 ? g_byte : _6574;
    assign _6578 = _4401 ? _6577 : _6575;
    assign _224 = _6578;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6574 <= _1746;
        else
            _6574 <= _224;
    end
    assign _6757 = g_byte[7:1];
    assign _6758 = { _4697,
                     _6757 };
    assign _6755 = g_byte[6:0];
    assign _6756 = { _6755,
                     _4697 };
    assign _6289 = _1910[5:5];
    assign _6759 = _6289 ? _6758 : _6756;
    assign _6760 = _2707 ? _6759 : _6754;
    assign _6761 = _2694 ? _6760 : _6754;
    assign _6762 = _2667 ? _6761 : _6754;
    assign _6763 = _4706 ? _6754 : _6762;
    assign _3147 = _396[127:120];
    assign _3146 = _396[119:112];
    assign _3145 = _396[111:104];
    assign _3144 = _396[103:96];
    assign _3143 = _396[95:88];
    assign _3142 = _396[87:80];
    assign _3141 = _396[79:72];
    assign _3140 = _396[71:64];
    assign _3139 = _396[63:56];
    assign _3138 = _396[55:48];
    assign _3137 = _396[47:40];
    assign _3136 = _396[39:32];
    assign _3135 = _396[31:24];
    assign _3134 = _396[23:16];
    assign _3133 = _396[15:8];
    assign _3132 = _396[7:0];
    assign _2030 = f_pkt_addr0[11:0];
    assign _6579 = f_pkt_addr0[11:0];
    assign _6580 = f_pkt_acc0 ? _6579 : f_pkt_wa0;
    assign _225 = _6580;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wa0 <= _1753;
        else
            f_pkt_wa0 <= _225;
    end
    assign _2031 = f_pkt_tx_req0 ? _2030 : f_pkt_wa0;
    assign _2024 = f_pkt_addr1[11:0];
    assign _6581 = f_pkt_addr1[11:0];
    assign _6582 = f_pkt_acc1 ? _6581 : f_pkt_wa1;
    assign _226 = _6582;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wa1 <= _1753;
        else
            f_pkt_wa1 <= _226;
    end
    assign _2025 = f_pkt_tx_req1 ? _2024 : f_pkt_wa1;
    assign _6583 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _227 = _6583;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_wa <= _1753;
        else
            f_tb_wa <= _227;
    end
    assign _2019 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _2844 = ~ f_sweeping;
    assign _6608 = 12'b000000000001;
    assign _6609 = _6593 + _6608;
    assign _6610 = _6607 ? _6609 : _6598;
    assign _6611 = _4724 ? _6610 : _6598;
    assign _6597 = _6595 + _6608;
    assign _6598 = _6590 ? _6597 : _6593;
    assign _6612 = _4719 ? _6611 : _6598;
    assign _228 = _6612;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6593 <= _1753;
        else
            _6593 <= _228;
    end
    assign _6616 = _6607 ? _6593 : _6615;
    assign _6617 = _4724 ? _6616 : _6615;
    assign _6594 = _1802[11:8];
    assign _6595 = { _6594,
                     _1721 };
    assign _6613 = _1802[11:0];
    assign _6614 = _2823 ? _6613 : _2836;
    assign _6615 = _6590 ? _6595 : _6614;
    assign _6618 = _4719 ? _6617 : _6615;
    assign _229 = _6618;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2836 <= _1753;
        else
            _2836 <= _229;
    end
    assign _2837 = { gnd,
                     _2836 };
    assign _2838 = _2837 < _1889;
    assign _2839 = _2833 & _2838;
    assign _6624 = _6607 ? _1510 : _6622;
    assign _6625 = _4724 ? _6624 : _6622;
    assign _6620 = _2823 ? _3694 : _2833;
    assign _6622 = _6590 ? _1510 : _6620;
    assign _6626 = _4719 ? _6625 : _6622;
    assign _230 = _6626;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2833 <= _1510;
        else
            _2833 <= _230;
    end
    assign _6627 = _2845 ? _2833 : _2872;
    assign _231 = _6627;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2872 <= _1510;
        else
            _2872 <= _231;
    end
    assign _6628 = ~ _2872;
    assign _6629 = f_pkt_gh & _6628;
    assign _232 = _6629;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3125 <= _1510;
        else
            _3125 <= _232;
    end
    assign _2864 = ~ f_tb_rv;
    assign _2862 = ~ f_tb_wv;
    assign _2863 = _2813 & _2862;
    assign _2865 = _2863 & _2864;
    assign f_pkt_gh = _2865 & f_pkt_host_v;
    assign _6632 = f_pkt_gh ? _1510 : f_pkt_host_v;
    assign _6634 = _2845 ? _3694 : _6632;
    assign _6636 = f_spec_we ? _1510 : _6634;
    assign _233 = _6636;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_host_v <= _1510;
        else
            f_pkt_host_v <= _233;
    end
    assign _6637 = f_pkt_host_v | _3125;
    assign _234 = _6637;
    assign _2840 = _234 | _2839;
    assign _2841 = _2830 & _2840;
    assign _2842 = ~ _2841;
    assign _6641 = _1697 ? _1510 : _6639;
    assign _6642 = _4724 ? _6641 : _6639;
    assign _6639 = _6590 ? _3694 : _6605;
    assign _6643 = _4719 ? _6642 : _6639;
    assign _235 = _6643;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6605 <= _1510;
        else
            _6605 <= _235;
    end
    assign _6606 = ~ _6605;
    assign _6601 = _1705 == _3703;
    assign _6599 = _1697 & _1702;
    assign _6602 = _6599 & _6601;
    assign _6607 = _6602 & _6606;
    assign _6650 = _6607 ? _3694 : _6648;
    assign _6651 = _4724 ? _6650 : _6648;
    assign _2822 = _1705 == _3703;
    assign _2823 = _1704 & _2822;
    assign _6646 = _2823 ? _3694 : _1510;
    assign _6589 = _1705 == _3703;
    assign _6585 = _1695 == _1738;
    assign _6586 = _1692 & _6585;
    assign _6587 = _6586 & _1702;
    assign _6590 = _6587 & _6589;
    assign _6648 = _6590 ? _3694 : _6646;
    assign _6652 = _4719 ? _6651 : _6648;
    assign _236 = _6652;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2830 <= _1510;
        else
            _2830 <= _236;
    end
    assign _2843 = _2830 & _2842;
    assign _2845 = _2843 & _2844;
    assign _6653 = _2845 ? _2836 : _1977;
    assign _237 = _6653;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1977 <= _1753;
        else
            _1977 <= _237;
    end
    assign _2878 = ~ f_tb_wv;
    assign _2879 = _2813 & _2878;
    assign f_tb_rd = _2879 & f_tb_rv;
    assign _6655 = f_tb_rd ? _1510 : f_tb_rv;
    assign _6657 = _6142 ? _3694 : _6655;
    assign _6158 = f_policy == _1738;
    assign f_policy = _578[59:58];
    assign _6156 = f_policy == _1737;
    assign _6159 = _6156 | _6158;
    assign _6160 = ~ _6159;
    assign _6152 = ~ _1649;
    assign _6153 = f_in_eval & _6152;
    assign _6154 = _6153 & f_viol_now;
    assign _6161 = _6154 & _6160;
    assign _6162 = _3444 | _6161;
    assign _6659 = _6162 ? _1510 : _6657;
    assign _6660 = f_start_ok ? _2783 : _6659;
    assign _238 = _6660;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_rv <= _1510;
        else
            f_tb_rv <= _238;
    end
    assign _6741 = f_tb_wr ? _1510 : f_tb_wv;
    assign _1957 = f_pkt_addr1 < _1889;
    assign _1958 = ~ _1957;
    assign _1952 = { gnd,
                     _1936 };
    assign _6668 = _374[1:1];
    assign _6669 = ~ _6668;
    assign _6664 = _1802[4:0];
    assign _6666 = _6664 == _3322;
    assign _6661 = _1802[5:5];
    assign _6663 = _6661 == _3694;
    assign _6667 = _6663 & _6666;
    assign _6670 = _6667 & _6669;
    assign _6671 = _6670 ? _1721 : _1949;
    assign _6672 = _4825 ? _6671 : _1949;
    assign _239 = _6672;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1949 <= _1746;
        else
            _1949 <= _239;
    end
    assign _6680 = _374[1:1];
    assign _6681 = ~ _6680;
    assign _6676 = _1802[4:0];
    assign _6678 = _6676 == _3328;
    assign _6673 = _1802[5:5];
    assign _6675 = _6673 == _3694;
    assign _6679 = _6675 & _6678;
    assign _6682 = _6679 & _6681;
    assign _6683 = _6682 ? _1721 : _1945;
    assign _6684 = _4825 ? _6683 : _1945;
    assign _240 = _6684;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1945 <= _1746;
        else
            _1945 <= _240;
    end
    assign _1946 = _1945[3:0];
    assign _1950 = { _1946,
                     _1949 };
    assign _1951 = { gnd,
                     _1950 };
    assign f_pkt_addr1 = _1951 + _1952;
    assign _1954 = f_pkt_addr1[12:12];
    assign _1955 = ~ _1954;
    assign _6692 = _374[1:1];
    assign _6693 = ~ _6692;
    assign _6688 = _1802[4:0];
    assign _6690 = _6688 == _3334;
    assign _6685 = _1802[5:5];
    assign _6687 = _6685 == _3694;
    assign _6691 = _6687 & _6690;
    assign _6694 = _6691 & _6693;
    assign _6695 = _6694 ? _1721 : _1940;
    assign _6696 = _4825 ? _6695 : _1940;
    assign _241 = _6696;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1940 <= _1746;
        else
            _1940 <= _241;
    end
    assign _1937 = _1906[3:0];
    assign _1941 = { _1937,
                     _1940 };
    assign _6710 = _1936 + _6608;
    assign _6707 = _1936 + _6608;
    assign _6705 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6708 = _6705 ? _6707 : _1936;
    assign _1961 = _1907 & _1911;
    assign _1965 = _1961 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _1965;
    assign _6698 = f_pkt_wr1 ? _1510 : f_pkt_wv1;
    assign _6700 = f_pkt_acc1 ? _3694 : _6698;
    assign _6702 = f_spec_we ? _1510 : _6700;
    assign _242 = _6702;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wv1 <= _1510;
        else
            f_pkt_wv1 <= _242;
    end
    assign _2774 = ~ f_pkt_wv1;
    assign _2776 = _2774 | f_pkt_wr1;
    assign _2772 = _1907 & _1911;
    assign f_pkt_push1 = _2771 & _2772;
    assign _2777 = f_pkt_push1 & _2776;
    assign f_pkt_acc1 = _2777 & _1959;
    assign _6711 = f_pkt_acc1 ? _6710 : _6708;
    assign _6713 = _6704 ? _1753 : _6711;
    assign _243 = _6713;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1936 <= _1753;
        else
            _1936 <= _243;
    end
    assign _1942 = _1936 < _1941;
    assign _1956 = _1942 & _1955;
    assign _1959 = _1956 & _1958;
    assign _1932 = ~ _1931;
    assign _1927 = ~ _1926;
    assign _6721 = _6704 ? _3694 : _1916;
    assign _6723 = _6719 ? _1510 : _6721;
    assign _244 = _6723;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1916 <= _1510;
        else
            _1916 <= _244;
    end
    assign _1912 = ~ _1911;
    assign _1913 = _1907 & _1912;
    assign _1917 = _1913 & _1916;
    assign _1923 = _1917 & _1922;
    assign _1928 = _1923 & _1927;
    assign _1933 = _1928 & _1932;
    assign f_pkt_tx_req1 = _1933 & _1959;
    assign _2811 = f_pkt_tx_req1 | _1965;
    assign _2812 = ~ _2811;
    assign _2808 = f_pkt_tx_req0 | _1898;
    assign _2809 = ~ _2808;
    assign _2810 = _1831 & _2809;
    assign _2813 = _2810 & _2812;
    assign f_tb_wr = _2813 & f_tb_wv;
    assign _2807 = ~ f_tb_wv;
    assign _2815 = _2807 | f_tb_wr;
    assign _2009 = _1989 < _5966;
    assign _2010 = ~ _2009;
    assign _2005 = 4'b0110;
    assign _2006 = _1989 < _2005;
    assign _2007 = ~ _2006;
    assign _2002 = 4'b0111;
    assign _2003 = _1989 < _2002;
    assign _2004 = ~ _2003;
    assign _2000 = _1989 < _5009;
    assign _2001 = ~ _2000;
    assign _1997 = _1989 < _5017;
    assign _1998 = ~ _1997;
    assign _1994 = _1989 < _5025;
    assign _1995 = ~ _1994;
    assign _1989 = _1988[3:0];
    assign _1991 = _1989 < _5033;
    assign _1992 = ~ _1991;
    assign _2012 = { _1992,
                     _1995,
                     _1998,
                     _2001,
                     _2004,
                     _2007,
                     _2010,
                     _4996 };
    assign _1984 = 11'b00000000000;
    assign _6726 = f_tb_ptr[2:0];
    assign _6727 = { _6726,
                     f_rx_sr };
    assign _6724 = 11'b00000000001;
    assign _6725 = f_tb_ptr + _6724;
    assign _6728 = f_tb_addr ? _6727 : _6725;
    assign _6730 = f_tb_home ? _1984 : _6728;
    assign _6136 = f_w_rx_pin[1:0];
    assign _6138 = _6136 == _1738;
    assign f_tb_addr = _4544 & _6138;
    assign _6132 = f_w_rx_pin[1:0];
    assign _6134 = _6132 == _1737;
    assign f_tb_home = _4544 & _6134;
    assign _6140 = f_tb_home | f_tb_addr;
    assign _6141 = _6140 | f_tb_load;
    assign _6142 = _6141 | f_tb_store;
    assign _6731 = _6142 ? _6730 : f_tb_ptr;
    assign _6733 = f_start_ok ? _1984 : _6731;
    assign _245 = _6733;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_ptr <= _1984;
        else
            f_tb_ptr <= _245;
    end
    assign _2013 = f_tb_ptr & _2012;
    assign _2014 = { gnd,
                     _2013 };
    assign _6737 = ~ _381;
    assign _6735 = _1802 == _4842;
    assign _6736 = _3633 & _6735;
    assign _6738 = _6736 & _6737;
    assign _6739 = _6738 ? _1721 : _1980;
    assign _246 = _6739;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1980 <= _1746;
        else
            _1980 <= _246;
    end
    assign _1982 = { _1980,
                     _3647 };
    assign f_tb_addr_now = _1982 | _2014;
    assign _2803 = { gnd,
                     f_tb_addr_now };
    assign _2804 = _2803 < _1889;
    assign _2805 = ~ _2804;
    assign _2800 = _1988[4:4];
    assign _2801 = ~ _2800;
    assign _2802 = f_tb_store & _2801;
    assign _2806 = _2802 & _2805;
    assign f_tb_acc = _2806 & _2815;
    assign _6743 = f_tb_acc ? _3694 : _6741;
    assign _6745 = f_spec_we ? _1510 : _6743;
    assign _247 = _6745;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tb_wv <= _1510;
        else
            f_tb_wv <= _247;
    end
    assign _1974 = f_tb_wv | f_tb_rv;
    assign _2020 = _1974 ? _2019 : _1977;
    assign _2026 = f_pkt_g1 ? _2025 : _2020;
    assign _2032 = f_pkt_g0 ? _2031 : _2026;
    assign _6746 = _2032[3:0];
    assign _248 = _6746;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3131 <= _3647;
        else
            _3131 <= _248;
    end
    always @* begin
        case (_3131)
        0:
            _3148 = _3132;
        1:
            _3148 = _3133;
        2:
            _3148 = _3134;
        3:
            _3148 = _3135;
        4:
            _3148 = _3136;
        5:
            _3148 = _3137;
        6:
            _3148 = _3138;
        7:
            _3148 = _3139;
        8:
            _3148 = _3140;
        9:
            _3148 = _3141;
        10:
            _3148 = _3142;
        11:
            _3148 = _3143;
        12:
            _3148 = _3144;
        13:
            _3148 = _3145;
        14:
            _3148 = _3146;
        default:
            _3148 = _3147;
        endcase
    end
    assign _6750 = _1931 ? _3148 : _6749;
    assign _249 = _6750;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6749 <= _1746;
        else
            _6749 <= _249;
    end
    assign _250 = _6749;
    assign _6290 = ~ _1911;
    assign _6291 = _1907 & _6290;
    assign _6292 = _6291 ? _250 : _5540;
    assign _6294 = _4578 ? _1744 : _6292;
    assign _6295 = _4573 ? _6294 : g_byte;
    assign _6751 = g_data_left_0 ? _6295 : g_byte;
    assign _6752 = _2666 ? g_byte : _6751;
    assign _6753 = _2753 ? _6752 : g_byte;
    assign _6754 = _2745 ? _6753 : g_byte;
    assign _6764 = _2653 ? _6763 : _6754;
    assign _251 = _6764;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_byte <= _1746;
        else
            g_byte <= _251;
    end
    assign _6910 = _4394 ? _6574 : g_byte;
    assign _6772 = _6771 ? f_eng_d : _6769;
    assign _6770 = _6766 ? f_eng_d : _6769;
    assign _6773 = _4462 ? _6772 : _6770;
    assign _6774 = _266 ? _6769 : _6773;
    assign _252 = _6774;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6769 <= _1746;
        else
            _6769 <= _252;
    end
    assign _5318 = f_rx_sr[0:0];
    assign _5320 = { _5318,
                     _1733 };
    assign _5316 = f_rx_sr[7:7];
    assign _5317 = { _1733,
                     _5316 };
    assign _5321 = f_rx_msb ? _5320 : _5317;
    assign _5311 = f_rx_sr[1:0];
    assign _5313 = { _5311,
                     _3095 };
    assign _5309 = f_rx_sr[7:6];
    assign _5310 = { _3095,
                     _5309 };
    assign _5314 = f_rx_msb ? _5313 : _5310;
    assign _5304 = f_rx_sr[2:0];
    assign _5306 = { _5304,
                     _3178 };
    assign _5302 = f_rx_sr[7:5];
    assign _5303 = { _3178,
                     _5302 };
    assign _5307 = f_rx_msb ? _5306 : _5303;
    assign _5297 = f_rx_sr[3:0];
    assign _5299 = { _5297,
                     _3647 };
    assign _5295 = f_rx_sr[7:4];
    assign _5296 = { _3647,
                     _5295 };
    assign _5300 = f_rx_msb ? _5299 : _5296;
    assign _5290 = f_rx_sr[4:0];
    assign _5292 = { _5290,
                     _1518 };
    assign _5288 = f_rx_sr[7:3];
    assign _5289 = { _1518,
                     _5288 };
    assign _5293 = f_rx_msb ? _5292 : _5289;
    assign _5283 = f_rx_sr[5:0];
    assign _5285 = { _5283,
                     _3392 };
    assign _5281 = f_rx_sr[7:2];
    assign _5282 = { _3392,
                     _5281 };
    assign _5286 = f_rx_msb ? _5285 : _5282;
    assign _5276 = f_rx_sr[6:0];
    assign _5278 = { _5276,
                     _1510 };
    assign _5274 = f_rx_sr[7:1];
    assign _5275 = { _1510,
                     _5274 };
    assign _5279 = f_rx_msb ? _5278 : _5275;
    assign _6778 = f_a_rx_op == _1738;
    assign _6780 = _6778 ? _3694 : f_rx_msb;
    assign _6776 = f_a_rx_op == _1737;
    assign _6782 = _6776 ? _1510 : _6780;
    assign _6783 = f_act_en ? _6782 : f_rx_msb;
    assign _253 = _6783;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_rx_msb <= _1510;
        else
            f_rx_msb <= _253;
    end
    assign _5272 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5267 = f_rx_n[2:0];
    assign _5268 = _1518 - _5267;
    always @* begin
        case (_5268)
        0:
            _5322 = _5272;
        1:
            _5322 = _5279;
        2:
            _5322 = _5286;
        3:
            _5322 = _5293;
        4:
            _5322 = _5300;
        5:
            _5322 = _5307;
        6:
            _5322 = _5314;
        default:
            _5322 = _5321;
        endcase
    end
    assign _6801 = _6063[3:0];
    assign _6800 = f_rx_sr[3:0];
    assign _6802 = { _6800,
                     _6801 };
    assign _6798 = _6063[1:0];
    assign _6797 = f_rx_sr[5:0];
    assign _6799 = { _6797,
                     _6798 };
    assign _6795 = _6063[0:0];
    assign _6794 = f_rx_sr[6:0];
    assign _6796 = { _6794,
                     _6795 };
    always @* begin
        case (_6057)
        0:
            _6803 = _6796;
        1:
            _6803 = _6799;
        2:
            _6803 = _6802;
        default:
            _6803 = _6063;
        endcase
    end
    assign _6791 = f_rx_sr[7:4];
    assign _6790 = _6063[3:0];
    assign _6792 = { _6790,
                     _6791 };
    assign _6788 = f_rx_sr[7:2];
    assign _6787 = _6063[1:0];
    assign _6789 = { _6787,
                     _6788 };
    assign _6785 = f_rx_sr[7:1];
    always @* begin
        case (_6057)
        0:
            _6062 = _3492;
        1:
            _6062 = _3493;
        2:
            _6062 = _3494;
        default:
            _6062 = _1744;
        endcase
    end
    assign _6042 = _6040[7:4];
    assign _6043 = { _3647,
                     _6042 };
    assign _6038 = _6036[7:2];
    assign _6039 = { _3392,
                     _6038 };
    assign _6034 = _6032[7:1];
    assign _6035 = { _1510,
                     _6034 };
    assign _6028 = _482[2:2];
    assign _6029 = { _6028,
                     _6028 };
    assign _6030 = { _6029,
                     _6029 };
    assign _6031 = { _6030,
                     _6030 };
    assign _6032 = f_pins_s ^ _6031;
    assign _6027 = _6024[0:0];
    assign _6036 = _6027 ? _6035 : _6032;
    assign _6026 = _6024[1:1];
    assign _6040 = _6026 ? _6039 : _6036;
    assign _6025 = _6024[2:2];
    assign _6044 = _6025 ? _6043 : _6040;
    assign _6063 = _6044 & _6062;
    assign _6784 = _6063[0:0];
    assign _6786 = { _6784,
                     _6785 };
    always @* begin
        case (_6057)
        0:
            _6793 = _6786;
        1:
            _6793 = _6789;
        2:
            _6793 = _6792;
        default:
            _6793 = _6063;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6804 = f_rx_sr;
        1:
            _6804 = _6793;
        2:
            _6804 = _6803;
        default:
            _6804 = f_rx_sr;
        endcase
    end
    assign _6805 = f_act_en ? _6804 : f_rx_sr;
    assign _254 = _6805;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_rx_sr <= _1746;
        else
            f_rx_sr <= _254;
    end
    assign _5323 = f_partial ? _5322 : f_rx_sr;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_eng_d <= _1746;
        else
            f_eng_d <= _5323;
    end
    assign _6771 = f_eng_wait & f_eng_push;
    assign _6900 = _6771 ? f_eng_wait : _1510;
    assign _6765 = ~ f_eng_wait;
    assign _6766 = _6765 & f_eng_push;
    assign _6898 = _6766 ? _3694 : f_eng_wait;
    assign _6887 = _6885[3:0];
    assign _6055 = _6051[4:3];
    assign _6815 = _1721[4:0];
    assign _6811 = _1802[3:0];
    assign _6813 = _6811 == _4970;
    assign _6808 = _1802[4:4];
    assign _6809 = ~ _6808;
    assign _6806 = _1802[5:5];
    assign _6807 = _3637 & _6806;
    assign _6810 = _6807 & _6809;
    assign _6814 = _6810 & _6813;
    assign _6816 = _6814 ? _6815 : _6051;
    assign _255 = _6816;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6051 <= _3178;
        else
            _6051 <= _255;
    end
    assign _6052 = _6051[2:0];
    assign _6024 = _6023[2:0];
    assign _6053 = _6024 == _6052;
    assign _6056 = _6053 ? _6055 : _3392;
    assign _6022 = _6014[39:35];
    assign _6021 = _6014[34:30];
    assign _6020 = _6014[29:25];
    assign _6019 = _6014[24:20];
    assign _6018 = _6014[19:15];
    assign _6017 = _6014[14:10];
    assign _6016 = _6014[9:5];
    assign _6827 = _1721[4:0];
    assign _6824 = _1802[2:0];
    assign _6826 = _6824 == _1518;
    assign _6828 = _6826 ? _6827 : _6013;
    assign _6829 = _6823 ? _6828 : _6013;
    assign _256 = _6829;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6013 <= _3178;
        else
            _6013 <= _256;
    end
    assign _6833 = _1721[4:0];
    assign _6830 = _1802[2:0];
    assign _6832 = _6830 == _3730;
    assign _6834 = _6832 ? _6833 : _6010;
    assign _6835 = _6823 ? _6834 : _6010;
    assign _257 = _6835;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6010 <= _3184;
        else
            _6010 <= _257;
    end
    assign _6839 = _1721[4:0];
    assign _6836 = _1802[2:0];
    assign _6838 = _6836 == _4635;
    assign _6840 = _6838 ? _6839 : _6007;
    assign _6841 = _6823 ? _6840 : _6007;
    assign _258 = _6841;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6007 <= _3190;
        else
            _6007 <= _258;
    end
    assign _6845 = _1721[4:0];
    assign _6842 = _1802[2:0];
    assign _6844 = _6842 == _4801;
    assign _6846 = _6844 ? _6845 : _6004;
    assign _6847 = _6823 ? _6846 : _6004;
    assign _259 = _6847;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6004 <= _3196;
        else
            _6004 <= _259;
    end
    assign _6851 = _1721[4:0];
    assign _6848 = _1802[2:0];
    assign _6850 = _6848 == _3658;
    assign _6852 = _6850 ? _6851 : _6001;
    assign _6853 = _6823 ? _6852 : _6001;
    assign _260 = _6853;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6001 <= _3202;
        else
            _6001 <= _260;
    end
    assign _6857 = _1721[4:0];
    assign _6854 = _1802[2:0];
    assign _6856 = _6854 == _4797;
    assign _6858 = _6856 ? _6857 : _5998;
    assign _6859 = _6823 ? _6858 : _5998;
    assign _261 = _6859;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5998 <= _3208;
        else
            _5998 <= _261;
    end
    assign _6863 = _1721[4:0];
    assign _6860 = _1802[2:0];
    assign _6862 = _6860 == _4796;
    assign _6864 = _6862 ? _6863 : _5995;
    assign _6865 = _6823 ? _6864 : _5995;
    assign _262 = _6865;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5995 <= _3214;
        else
            _5995 <= _262;
    end
    assign _6869 = _1721[4:0];
    assign _6866 = _1802[2:0];
    assign _6868 = _6866 == _3703;
    assign _6870 = _6868 ? _6869 : _5992;
    assign _6821 = _1802[3:3];
    assign _6822 = ~ _6821;
    assign _6819 = _1802[4:4];
    assign _6817 = _1802[5:5];
    assign _6818 = _3637 & _6817;
    assign _6820 = _6818 & _6819;
    assign _6823 = _6820 & _6822;
    assign _6871 = _6823 ? _6870 : _5992;
    assign _263 = _6871;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5992 <= _3220;
        else
            _5992 <= _263;
    end
    assign _6014 = { _5992,
                     _5995,
                     _5998,
                     _6001,
                     _6004,
                     _6007,
                     _6010,
                     _6013 };
    assign _6015 = _6014[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6023 = _6015;
        1:
            _6023 = _6016;
        2:
            _6023 = _6017;
        3:
            _6023 = _6018;
        4:
            _6023 = _6019;
        5:
            _6023 = _6020;
        6:
            _6023 = _6021;
        default:
            _6023 = _6022;
        endcase
    end
    assign _6045 = _6023[4:3];
    assign _6047 = _6045 == _3392;
    assign _6048 = ~ _6047;
    assign _6057 = _6048 ? _6045 : _6056;
    always @* begin
        case (_6057)
        0:
            _6884 = _3184;
        1:
            _6884 = _3190;
        2:
            _6884 = _3202;
        default:
            _6884 = _3226;
        endcase
    end
    assign _6879 = { gnd,
                     f_rx_n };
    assign _6885 = _6879 + _6884;
    assign _6886 = _3226 < _6885;
    assign _6889 = _6886 ? _5009 : _6887;
    assign _6875 = f_a_rx_op == _3410;
    assign _6877 = _6875 ? _3647 : f_rx_n;
    assign _6873 = f_a_rx_op == _1738;
    assign _6890 = _6873 ? _6889 : _6877;
    assign _6872 = f_a_rx_op == _1737;
    assign _6891 = _6872 ? _6889 : _6890;
    assign _6892 = f_act_en ? _6891 : f_rx_n;
    assign _264 = _6892;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_rx_n <= _3647;
        else
            f_rx_n <= _264;
    end
    assign _4449 = f_rx_n == _3647;
    assign _4450 = ~ _4449;
    assign _4442 = f_w_rx_pin[0:0];
    assign _4441 = ~ f_entry_now;
    assign f_partial = _4441 & _4442;
    assign _4444 = ~ f_partial;
    assign _4451 = _4444 | _4450;
    assign _2797 = f_w_rx_op == _3410;
    assign _2789 = f_w_rx_pin[2:2];
    assign _2790 = _2783 & _2789;
    assign _2798 = _2790 & _2797;
    assign f_tb_store = _2798 & _1649;
    assign _4439 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3392 : f_w_rx_op;
    assign _4437 = f_a_rx_op == _3410;
    assign _4438 = f_act_en & _4437;
    assign _4440 = _4438 & _4439;
    assign _4452 = _4440 & _4451;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_eng_push <= _1510;
        else
            f_eng_push <= _4452;
    end
    assign _4461 = f_eng_wait | f_eng_push;
    assign _4458 = _4394 | _4397;
    assign _4459 = ~ _4458;
    assign _4457 = ~ _4361;
    assign _4460 = _4457 & _4459;
    assign _4462 = _4460 & _4461;
    assign _6901 = _4462 ? _6900 : _6898;
    assign _6095 = _1652[6:6];
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6895 <= _1510;
        else
            _6895 <= f_viol_now;
    end
    assign _265 = _6895;
    assign _6896 = _265 & _6095;
    assign _266 = _6896;
    assign _6903 = _266 ? _1510 : _6901;
    assign _267 = _6903;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_eng_wait <= _1510;
        else
            f_eng_wait <= _267;
    end
    assign _6909 = f_eng_wait ? _6769 : f_eng_d;
    assign _6576 = _4394 & _4397;
    assign _6907 = _6576 ? _4394 : _1510;
    assign _4395 = _1907 & _1911;
    assign _4396 = ~ _4395;
    assign _2766 = ~ g_rx_push;
    assign _2760 = g_bitpos_0 + _3730;
    assign _2755 = ~ _2666;
    assign g_tx_bit_0 = _2745 & _2753;
    assign _2756 = g_tx_bit_0 & _2755;
    assign _2757 = _2756 & g_data_left_0;
    assign _2758 = _2707 | _2757;
    assign _2761 = _2758 ? _2760 : g_bitpos_0;
    assign _2763 = _2761 == _1518;
    assign _2764 = ~ _2763;
    assign _2726 = ~ _2716;
    assign _2725 = _2724 & _1911;
    assign _2727 = _2725 & _2726;
    assign _2765 = _2727 & _2764;
    assign _2767 = _2765 & _2766;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2770 <= _1510;
        else
            _2770 <= _2767;
    end
    assign _2717 = _2715 & _2716;
    assign _2718 = ~ _2717;
    assign _2712 = g_bitpos_0 == _3703;
    assign g_rx_push = _2707 & _2712;
    assign _2719 = g_rx_push & _2718;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_push_r <= _1510;
        else
            g_push_r <= _2719;
    end
    assign _2771 = g_push_r | _2770;
    assign _4397 = _2771 & _4396;
    assign _6570 = ~ _4394;
    assign _6571 = _6570 & _4397;
    assign _6905 = _6571 ? _3694 : _4394;
    assign _6908 = _4401 ? _6907 : _6905;
    assign _268 = _6908;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4394 <= _1510;
        else
            _4394 <= _268;
    end
    assign _4400 = _4394 | _4397;
    assign _4399 = ~ _4361;
    assign _4401 = _4399 & _4400;
    assign _6911 = _4401 ? _6910 : _6909;
    assign _6912 = _4361 ? g_byte_0 : _6911;
    assign _269 = _6912;
    assign _270 = _269;
    assign _5337 = { gnd,
                     _270 };
    assign _6913 = _6225 ? _1721 : _5335;
    assign _271 = _6913;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5335 <= _1746;
        else
            _5335 <= _271;
    end
    assign _6914 = _1802[15:15];
    assign _6224 = _1705 == _3658;
    assign _6225 = _1704 & _6224;
    assign _6915 = _6225 ? _6914 : _5332;
    assign _272 = _6915;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5332 <= _1510;
        else
            _5332 <= _272;
    end
    assign _5336 = { _5332,
                     _5335 };
    assign _5338 = _379 ? _5337 : _5336;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5352 <= _5534;
        else
            if (_5351)
                _5352 <= _5338;
    end
    assign _6920 = _5329 + _3184;
    assign _6917 = ~ f_tx_empty;
    assign _4599 = ~ _1911;
    assign _4600 = _1907 & _4599;
    assign _4601 = ~ _4600;
    assign _4602 = _4598 & _4601;
    assign _4592 = ~ _1839;
    assign _4593 = _1835 & _4592;
    assign _4594 = ~ _4593;
    assign _4595 = _4591 & _4594;
    assign _4603 = _4595 | _4602;
    assign _4555 = ~ f_tb_load;
    assign _4536 = f_a_tx_op == _1738;
    assign _4534 = f_a_tx_op == _1737;
    assign _4537 = _4534 | _4536;
    assign _4538 = f_act_en & _4537;
    assign _4556 = _4538 & _4555;
    assign _6916 = _4556 | _4603;
    assign _273 = _6916;
    assign _6918 = _273 & _6917;
    assign _6921 = _6918 ? _6920 : _5329;
    assign _274 = _6921;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5329 <= _3178;
        else
            _5329 <= _274;
    end
    always @* begin
        case (_5329)
        0:
            _5539 = _5352;
        1:
            _5539 = _5358;
        2:
            _5539 = _5364;
        3:
            _5539 = _5370;
        4:
            _5539 = _5376;
        5:
            _5539 = _5382;
        6:
            _5539 = _5388;
        7:
            _5539 = _5394;
        8:
            _5539 = _5400;
        9:
            _5539 = _5406;
        10:
            _5539 = _5412;
        11:
            _5539 = _5418;
        12:
            _5539 = _5424;
        13:
            _5539 = _5430;
        14:
            _5539 = _5436;
        15:
            _5539 = _5442;
        16:
            _5539 = _5448;
        17:
            _5539 = _5454;
        18:
            _5539 = _5460;
        19:
            _5539 = _5466;
        20:
            _5539 = _5472;
        21:
            _5539 = _5478;
        22:
            _5539 = _5484;
        23:
            _5539 = _5490;
        24:
            _5539 = _5496;
        25:
            _5539 = _5502;
        26:
            _5539 = _5508;
        27:
            _5539 = _5514;
        28:
            _5539 = _5520;
        29:
            _5539 = _5526;
        30:
            _5539 = _5532;
        default:
            _5539 = _5538;
        endcase
    end
    assign _5540 = _5539[7:0];
    assign _6233 = ~ _1839;
    assign _6234 = _1835 & _6233;
    assign _6235 = _6234 ? _222 : _5540;
    assign _275 = _1854;
    assign _4566 = ~ _275;
    assign _4564 = ~ _1839;
    assign _4565 = _1835 & _4564;
    assign _4567 = _4565 ? _4566 : f_tx_empty;
    assign _6237 = _4567 ? _1744 : _6235;
    assign _6928 = g_byte_0[7:1];
    assign _6929 = { _4656,
                     _6928 };
    assign _6926 = g_byte_0[6:0];
    assign _6927 = { _6926,
                     _4656 };
    assign _6930 = _6232 ? _6929 : _6927;
    assign _6931 = _2360 ? _6930 : _6925;
    assign _6932 = _2347 ? _6931 : _6925;
    assign _6933 = _2320 ? _6932 : _6925;
    assign _6934 = _4665 ? _6925 : _6933;
    assign _6922 = g_data_left ? _6238 : g_byte_0;
    assign _6923 = _2319 ? g_byte_0 : _6922;
    assign _6924 = _2406 ? _6923 : g_byte_0;
    assign _6925 = _2398 ? _6924 : g_byte_0;
    assign _6935 = _2306 ? _6934 : _6925;
    assign _276 = _6935;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_byte_0 <= _1746;
        else
            g_byte_0 <= _276;
    end
    assign _4561 = g_bitpos == _1518;
    assign _4558 = ~ _2319;
    assign _4559 = _4558 & g_data_left;
    assign _4562 = _4559 & _4561;
    assign _6238 = _4562 ? _6237 : g_byte_0;
    assign _6239 = _6238[0:0];
    assign _6247 = { _6239,
                     _6240,
                     _6241,
                     _6242,
                     _6243,
                     _6244,
                     _6245,
                     _6246 };
    assign _6232 = _1838[5:5];
    assign _6248 = _6232 ? _6238 : _6247;
    assign _6249 = _6248[0:0];
    assign _6943 = g_bitpos + _3730;
    assign _6944 = _2360 ? _6943 : _6941;
    assign _6945 = _2347 ? _6944 : _6941;
    assign _6946 = _2320 ? _6945 : _6941;
    assign _6947 = _4665 ? _6941 : _6946;
    assign _6937 = g_bitpos + _3730;
    assign _6938 = g_data_left ? _6937 : g_bitpos;
    assign _6939 = _2319 ? g_bitpos : _6938;
    assign _6940 = _2406 ? _6939 : g_bitpos;
    assign _6941 = _2398 ? _6940 : g_bitpos;
    assign _6948 = _2306 ? _6947 : _6941;
    assign _6950 = _2368 ? _1518 : _6948;
    assign _277 = _6950;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_bitpos <= _1518;
        else
            g_bitpos <= _277;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6257 = _6249;
        1:
            _6257 = _6250;
        2:
            _6257 = _6251;
        3:
            _6257 = _6252;
        4:
            _6257 = _6253;
        5:
            _6257 = _6254;
        6:
            _6257 = _6255;
        default:
            _6257 = _6256;
        endcase
    end
    assign _5921 = _1838[7:7];
    assign _6961 = _374[0:0];
    assign _6962 = ~ _6961;
    assign _6957 = _1802[4:0];
    assign _6959 = _6957 == _3250;
    assign _6954 = _1802[5:5];
    assign _6956 = _6954 == _1510;
    assign _6960 = _6956 & _6959;
    assign _6963 = _6960 & _6962;
    assign _6964 = _6963 ? _1721 : _6953;
    assign _6965 = _4825 ? _6964 : _6953;
    assign _278 = _6965;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6953 <= _1746;
        else
            _6953 <= _278;
    end
    assign _6976 = _374[0:0];
    assign _6977 = ~ _6976;
    assign _6972 = _1802[4:0];
    assign _6974 = _6972 == _3256;
    assign _6969 = _1802[5:5];
    assign _6971 = _6969 == _1510;
    assign _6975 = _6971 & _6974;
    assign _6978 = _6975 & _6977;
    assign _6979 = _6978 ? _1721 : _6968;
    assign _6980 = _4825 ? _6979 : _6968;
    assign _279 = _6980;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6968 <= _1746;
        else
            _6968 <= _279;
    end
    assign _6991 = _374[0:0];
    assign _6992 = ~ _6991;
    assign _6987 = _1802[4:0];
    assign _6989 = _6987 == _3262;
    assign _6984 = _1802[5:5];
    assign _6986 = _6984 == _1510;
    assign _6990 = _6986 & _6989;
    assign _6993 = _6990 & _6992;
    assign _6994 = _6993 ? _1721 : _6983;
    assign _6995 = _4825 ? _6994 : _6983;
    assign _280 = _6995;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6983 <= _1746;
        else
            _6983 <= _280;
    end
    assign _7006 = _374[0:0];
    assign _7007 = ~ _7006;
    assign _7002 = _1802[4:0];
    assign _7004 = _7002 == _3268;
    assign _6999 = _1802[5:5];
    assign _7001 = _6999 == _1510;
    assign _7005 = _7001 & _7004;
    assign _7008 = _7005 & _7007;
    assign _7009 = _7008 ? _1721 : _6998;
    assign _7010 = _4825 ? _7009 : _6998;
    assign _281 = _7010;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6998 <= _1746;
        else
            _6998 <= _281;
    end
    assign _7118 = { _6998,
                     _6983,
                     _6968,
                     _6953 };
    assign _7111 = g_crc_0[30:0];
    assign _7113 = { _7111,
                     _1510 };
    assign _7104 = g_crc_0[31:31];
    assign _7105 = _4656 ^ _7104;
    assign _7107 = _7105 ? _7080 : _1710;
    assign _7101 = g_crc_0[30:0];
    assign _7103 = { _7101,
                     _1510 };
    assign _7108 = _7103 ^ _7107;
    assign _7093 = g_cnt[5:0];
    assign _7098 = _7093 < _7097;
    assign _7099 = ~ _7098;
    assign _7088 = g_cnt[15:6];
    assign _7090 = _7088 == _1522;
    assign _7091 = ~ _7090;
    assign _7087 = ~ _5872;
    assign _7092 = _7087 | _7091;
    assign _7100 = _7092 | _7099;
    assign _7109 = _7100 ? _7108 : _7086;
    assign _7110 = _2347 ? _7109 : _7086;
    assign _7114 = _5916 ? _7113 : _7110;
    assign _7115 = _2320 ? _7114 : _7086;
    assign _7116 = _4665 ? _7086 : _7115;
    assign _7021 = _374[0:0];
    assign _7022 = ~ _7021;
    assign _7017 = _1802[4:0];
    assign _7019 = _7017 == _3226;
    assign _7014 = _1802[5:5];
    assign _7016 = _7014 == _1510;
    assign _7020 = _7016 & _7019;
    assign _7023 = _7020 & _7022;
    assign _7024 = _7023 ? _1721 : _7013;
    assign _7025 = _4825 ? _7024 : _7013;
    assign _282 = _7025;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7013 <= _1746;
        else
            _7013 <= _282;
    end
    assign _7036 = _374[0:0];
    assign _7037 = ~ _7036;
    assign _7032 = _1802[4:0];
    assign _7034 = _7032 == _3232;
    assign _7029 = _1802[5:5];
    assign _7031 = _7029 == _1510;
    assign _7035 = _7031 & _7034;
    assign _7038 = _7035 & _7037;
    assign _7039 = _7038 ? _1721 : _7028;
    assign _7040 = _4825 ? _7039 : _7028;
    assign _283 = _7040;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7028 <= _1746;
        else
            _7028 <= _283;
    end
    assign _7051 = _374[0:0];
    assign _7052 = ~ _7051;
    assign _7047 = _1802[4:0];
    assign _7049 = _7047 == _3238;
    assign _7044 = _1802[5:5];
    assign _7046 = _7044 == _1510;
    assign _7050 = _7046 & _7049;
    assign _7053 = _7050 & _7052;
    assign _7054 = _7053 ? _1721 : _7043;
    assign _7055 = _4825 ? _7054 : _7043;
    assign _284 = _7055;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7043 <= _1746;
        else
            _7043 <= _284;
    end
    assign _7066 = _374[0:0];
    assign _7067 = ~ _7066;
    assign _7062 = _1802[4:0];
    assign _7064 = _7062 == _3244;
    assign _7059 = _1802[5:5];
    assign _7061 = _7059 == _1510;
    assign _7065 = _7061 & _7064;
    assign _7068 = _7065 & _7067;
    assign _7069 = _7068 ? _1721 : _7058;
    assign _7070 = _4825 ? _7069 : _7058;
    assign _285 = _7070;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7058 <= _1746;
        else
            _7058 <= _285;
    end
    assign _7080 = { _7058,
                     _7043,
                     _7028,
                     _7013 };
    assign _7077 = g_crc_0[31:31];
    assign _7078 = _6259 ^ _7077;
    assign _7081 = _7078 ? _7080 : _1710;
    assign _7074 = g_crc_0[30:0];
    assign _7076 = { _7074,
                     _1510 };
    assign _7082 = _7076 ^ _7081;
    assign _7071 = g_crc_0[30:0];
    assign _7073 = { _7071,
                     _1510 };
    assign _7083 = g_data_left ? _7082 : _7073;
    assign _7084 = _2319 ? g_crc_0 : _7083;
    assign _7085 = _2406 ? _7084 : g_crc_0;
    assign _7086 = _2398 ? _7085 : g_crc_0;
    assign _7117 = _2306 ? _7116 : _7086;
    assign _7119 = _2368 ? _7118 : _7117;
    assign _7121 = _3575 ? _1710 : _7119;
    assign _286 = _7121;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_crc_0 <= _1710;
        else
            g_crc_0 <= _286;
    end
    assign _5920 = g_crc_0[31:31];
    assign _5922 = _5920 ^ _5921;
    assign _6258 = g_data_left ? _6257 : _5922;
    assign _6259 = _2319 ? _4662 : _6258;
    assign _7467 = _6259 == g_last_0;
    assign _7465 = g_run == _1518;
    assign _7466 = ~ _7465;
    assign _7468 = _7466 & _7467;
    assign _7472 = _7468 ? _7471 : _3730;
    assign _7463 = _2310 == _1738;
    assign _7477 = _7463 ? _7476 : _7472;
    assign _7132 = _374[0:0];
    assign _7133 = ~ _7132;
    assign _7128 = _1802[4:0];
    assign _7130 = _7128 == _3214;
    assign _7125 = _1802[5:5];
    assign _7127 = _7125 == _1510;
    assign _7131 = _7127 & _7130;
    assign _7134 = _7131 & _7133;
    assign _7135 = _7134 ? _1721 : _7124;
    assign _7136 = _4825 ? _7135 : _7124;
    assign _287 = _7136;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7124 <= _1746;
        else
            _7124 <= _287;
    end
    assign _7206 = _7124[5:0];
    assign _7201 = g_left - _5842;
    assign _5914 = ~ g_data_left;
    assign _2369 = _2090[7:7];
    assign _7190 = _1839 & _2369;
    assign _7144 = _374[0:0];
    assign _7145 = ~ _7144;
    assign _7140 = _1802[4:0];
    assign _7142 = _7140 == _3286;
    assign _7137 = _1802[5:5];
    assign _7139 = _7137 == _1510;
    assign _7143 = _7139 & _7142;
    assign _7146 = _7143 & _7145;
    assign _7147 = _7146 ? _1721 : _5893;
    assign _7148 = _4825 ? _7147 : _5893;
    assign _288 = _7148;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5893 <= _1746;
        else
            _5893 <= _288;
    end
    assign _7156 = _374[0:0];
    assign _7157 = ~ _7156;
    assign _7152 = _1802[4:0];
    assign _7154 = _7152 == _3292;
    assign _7149 = _1802[5:5];
    assign _7151 = _7149 == _1510;
    assign _7155 = _7151 & _7154;
    assign _7158 = _7155 & _7157;
    assign _7159 = _7158 ? _1721 : _5890;
    assign _7160 = _4825 ? _7159 : _5890;
    assign _289 = _7160;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5890 <= _1746;
        else
            _5890 <= _289;
    end
    assign _5894 = { _5890,
                     _5893 };
    assign _7168 = _374[0:0];
    assign _7169 = ~ _7168;
    assign _7164 = _1802[4:0];
    assign _7166 = _7164 == _3274;
    assign _7161 = _1802[5:5];
    assign _7163 = _7161 == _1510;
    assign _7167 = _7163 & _7166;
    assign _7170 = _7167 & _7169;
    assign _7171 = _7170 ? _1721 : _5885;
    assign _7172 = _4825 ? _7171 : _5885;
    assign _290 = _7172;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5885 <= _1746;
        else
            _5885 <= _290;
    end
    assign _7180 = _374[0:0];
    assign _7181 = ~ _7180;
    assign _7176 = _1802[4:0];
    assign _7178 = _7176 == _3280;
    assign _7173 = _1802[5:5];
    assign _7175 = _7173 == _1510;
    assign _7179 = _7175 & _7178;
    assign _7182 = _7179 & _7181;
    assign _7183 = _7182 ? _1721 : _5882;
    assign _7184 = _4825 ? _7183 : _5882;
    assign _291 = _7184;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5882 <= _1746;
        else
            _5882 <= _291;
    end
    assign _5886 = { _5882,
                     _5885 };
    assign _5887 = _5879 ^ _5886;
    assign _5895 = _5887 & _5894;
    assign _5897 = _5895 == _1632;
    assign _5873 = ~ _5872;
    assign _5874 = _5873 | g_hunt;
    assign _5898 = _5874 & _5897;
    assign _7186 = _5898 ? _1510 : g_hunt;
    assign _7187 = _2320 ? _7186 : g_hunt;
    assign _7188 = _4665 ? g_hunt : _7187;
    assign _7189 = _2306 ? _7188 : g_hunt;
    assign _7191 = _2368 ? _7190 : _7189;
    assign _292 = _7191;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_hunt <= _1510;
        else
            g_hunt <= _292;
    end
    assign _5912 = ~ g_hunt;
    assign _5911 = _2306 & _2320;
    assign _5913 = _5911 & _5912;
    assign _5915 = _5913 & _5914;
    assign _5916 = _5915 & _2405;
    assign _7202 = _5916 ? _7201 : _7199;
    assign _7203 = _2320 ? _7202 : _7199;
    assign _7204 = _4665 ? _7199 : _7203;
    assign _7195 = g_left - _5842;
    assign _7196 = g_data_left ? g_left : _7195;
    assign _7197 = _2319 ? g_left : _7196;
    assign _7198 = _2406 ? _7197 : g_left;
    assign _7199 = _2398 ? _7198 : g_left;
    assign _7205 = _2306 ? _7204 : _7199;
    assign _7207 = _7193 ? _7206 : _7205;
    assign _7209 = _2368 ? _3095 : _7207;
    assign _293 = _7209;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_left <= _3095;
        else
            g_left <= _293;
    end
    assign _2404 = g_left == _3095;
    assign _2405 = ~ _2404;
    assign _7229 = _7228 ? _7226 : g_lim;
    assign _7230 = g_len_cap ? _7229 : g_lim;
    assign _294 = _7230;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_lim <= _1746;
        else
            g_lim <= _294;
    end
    assign _2344 = { _1746,
                     g_lim };
    assign _7238 = _374[0:0];
    assign _7239 = ~ _7238;
    assign _7234 = _1802[4:0];
    assign _7236 = _7234 == _3298;
    assign _7231 = _1802[5:5];
    assign _7233 = _7231 == _1510;
    assign _7237 = _7233 & _7236;
    assign _7240 = _7237 & _7239;
    assign _7241 = _7240 ? _1721 : _2338;
    assign _7242 = _4825 ? _7241 : _2338;
    assign _295 = _7242;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2338 <= _1746;
        else
            _2338 <= _295;
    end
    assign _7250 = _374[0:0];
    assign _7251 = ~ _7250;
    assign _7246 = _1802[4:0];
    assign _7248 = _7246 == _3304;
    assign _7243 = _1802[5:5];
    assign _7245 = _7243 == _1510;
    assign _7249 = _7245 & _7248;
    assign _7252 = _7249 & _7251;
    assign _7253 = _7252 ? _1721 : _2335;
    assign _7254 = _4825 ? _7253 : _2335;
    assign _296 = _7254;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2335 <= _1746;
        else
            _2335 <= _296;
    end
    assign _2339 = { _2335,
                     _2338 };
    assign _7256 = _2117 == _1737;
    assign _7257 = _7256 ? _2109 : g_prev;
    assign _7258 = _2306 ? _7257 : g_prev;
    assign _7260 = _2368 ? _3694 : _7258;
    assign _297 = _7260;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_prev <= vdd;
        else
            g_prev <= _297;
    end
    assign _4655 = _2109 == g_prev;
    assign _7262 = _7261 ? _2109 : _4651;
    assign _7263 = _2306 ? _4651 : _7262;
    assign _298 = _7263;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4651 <= _1510;
        else
            _4651 <= _298;
    end
    assign _4647 = ~ _2218;
    assign _2217 = ~ g_slip;
    assign _2212 = _2209[17:0];
    assign _2208 = 19'b0000000000000000000;
    assign _2206 = _2143 + _2145;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2209 <= _2208;
        else
            _2209 <= _2206;
    end
    assign _2210 = _2209[18:18];
    assign _2211 = ~ _2210;
    assign _2213 = { _2211,
                     _2212 };
    assign _2204 = _2196[17:0];
    assign _2202 = _2196[18:18];
    assign _2203 = ~ _2202;
    assign _2205 = { _2203,
                     _2204 };
    assign _2214 = _2205 < _2213;
    assign _2199 = _2196[17:0];
    assign _2194 = ~ _2174;
    assign _2193 = ~ _2192;
    assign _2195 = _2193 & _2194;
    assign _2189 = { gnd,
                     g_ph };
    assign _2182 = g_ph == _1632;
    assign _2183 = { _2182,
                     _2182 };
    assign _2184 = { _2183,
                     _2183 };
    assign _2185 = { _2184,
                     _2184 };
    assign _2186 = { _2185,
                     _2185 };
    assign _2187 = { _2186,
                     _2182 };
    assign _2180 = { gnd,
                     _2179 };
    assign _2188 = _2180 | _2187;
    assign _2173 = ~ _2172;
    assign _7347 = ~ g_hoff;
    assign _7344 = _1847 & _2116;
    assign _7345 = _7344 & _2119;
    assign _7346 = _7345 ? _2172 : g_hoff;
    assign _2240 = _2224 < g_ph;
    assign _2241 = ~ _2240;
    assign _2179 = g_ph - _8517;
    assign _7329 = g_ph + _8517;
    assign _7330 = _2244 ? _7329 : g_ph;
    assign _7331 = _2238 ? _2179 : _7330;
    assign _7333 = _2129 ? _1632 : _7331;
    assign _7334 = _2125 ? _2224 : _7333;
    assign _7336 = _7334 + _8517;
    assign _7312 = _7308 == _1587;
    assign _7304 = { gnd,
                     _2140 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7307 <= _1587;
        else
            _7307 <= _7304;
    end
    assign _7299 = 17'b00000000000000001;
    assign _7298 = { gnd,
                     _2140 };
    assign _7300 = _7298 - _7299;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7303 <= _1587;
        else
            _7303 <= _7300;
    end
    assign _7274 = _374[0:0];
    assign _7275 = ~ _7274;
    assign _7270 = _1802[4:0];
    assign _7272 = _7270 == _3190;
    assign _7267 = _1802[5:5];
    assign _7269 = _7267 == _1510;
    assign _7273 = _7269 & _7272;
    assign _7276 = _7273 & _7275;
    assign _7277 = _7276 ? _1721 : _7266;
    assign _7278 = _4825 ? _7277 : _7266;
    assign _299 = _7278;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7266 <= _1746;
        else
            _7266 <= _299;
    end
    assign _7316 = { gnd,
                     _7266 };
    assign _7318 = _7317[7:0];
    assign _7319 = _7314 ? _7318 : _7287;
    assign _7320 = _7284 ? _7319 : _7287;
    assign _7322 = _2368 ? _1746 : _7320;
    assign _300 = _7322;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7287 <= _1746;
        else
            _7287 <= _300;
    end
    assign _7315 = { gnd,
                     _7287 };
    assign _7317 = _7315 + _7316;
    assign _7323 = _7317[8:8];
    assign _7324 = _7314 ? _7323 : g_extra;
    assign _7325 = _7284 ? _7324 : g_extra;
    assign _7327 = _2368 ? _1510 : _7325;
    assign _301 = _7327;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_extra <= _1510;
        else
            g_extra <= _301;
    end
    assign _7308 = g_extra ? _7307 : _7303;
    assign _7294 = { gnd,
                     g_ph };
    assign _7309 = _7294 == _7308;
    assign _2243 = _2218 & _2242;
    assign _2244 = _2243 & g_hoff;
    assign _7292 = ~ _2244;
    assign _2237 = ~ g_hoff;
    assign _2236 = _2218 & _2235;
    assign _2238 = _2236 & _2237;
    assign _7291 = ~ _2238;
    assign _7293 = _7291 & _7292;
    assign _7310 = _7293 & _7309;
    assign _2127 = ~ _2119;
    assign _2128 = _1847 | _2127;
    assign _2129 = _2116 & _2128;
    assign _7313 = _2129 ? _7312 : _7310;
    assign _7289 = ~ _2125;
    assign _7288 = ~ _2093;
    assign _7290 = _7288 & _7289;
    assign _7314 = _7290 & _7313;
    assign _7338 = _7314 ? _1632 : _7336;
    assign _7283 = ~ _2093;
    assign _7280 = _1847 & _2116;
    assign _7279 = _1849 | _985;
    assign _7281 = _7279 | _7280;
    assign _7282 = _7281 | _2384;
    assign _7284 = _7282 & _7283;
    assign _7339 = _7284 ? _7338 : g_ph;
    assign _7341 = _2368 ? _1632 : _7339;
    assign _302 = _7341;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_ph <= _1632;
        else
            g_ph <= _302;
    end
    assign _2239 = g_ph < _2224;
    assign _2167 = _2159[7:7];
    assign _2166 = _2159[6:6];
    assign _2165 = _2159[5:5];
    assign _2164 = _2159[4:4];
    assign _2163 = _2159[3:3];
    assign _2162 = _2159[2:2];
    assign _2161 = _2159[1:1];
    assign _2160 = _2159[0:0];
    always @* begin
        case (_2097)
        0:
            _2168 = _2160;
        1:
            _2168 = _2161;
        2:
            _2168 = _2162;
        3:
            _2168 = _2163;
        4:
            _2168 = _2164;
        5:
            _2168 = _2165;
        6:
            _2168 = _2166;
        default:
            _2168 = _2167;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2171 <= _1510;
        else
            _2171 <= _2168;
    end
    assign _2172 = _2171 == _2109;
    assign _2191 = ~ g_hoff;
    assign _2192 = _2191 & _2172;
    assign _2242 = _2192 ? _2241 : _2239;
    assign _2233 = _2196[17:0];
    assign _2231 = _2196[18:18];
    assign _2232 = ~ _2231;
    assign _2234 = { _2232,
                     _2233 };
    assign _2229 = _2226[17:0];
    assign _2220 = _2140[15:1];
    assign _2221 = { _1510,
                     _2220 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2224 <= _1632;
        else
            _2224 <= _2221;
    end
    assign _2226 = { gnd,
                     _2224,
                     _1737 };
    assign _2227 = _2226[18:18];
    assign _2228 = ~ _2227;
    assign _2230 = { _2228,
                     _2229 };
    assign _2235 = _2230 < _2234;
    assign _7342 = _2235 | _2242;
    assign _7343 = _2218 & _7342;
    assign _7348 = _7343 ? _7347 : _7346;
    assign _7349 = _2125 ? _2172 : _7348;
    assign _7351 = _2368 ? _1510 : _7349;
    assign _303 = _7351;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_hoff <= _1510;
        else
            g_hoff <= _303;
    end
    assign _2174 = g_hoff & _2173;
    assign _2190 = _2174 ? _2189 : _2188;
    assign _2196 = { _2190,
                     _2195,
                     vdd };
    assign _2197 = _2196[18:18];
    assign _2198 = ~ _2197;
    assign _2200 = { _2198,
                     _2199 };
    assign _2152 = _2149[17:0];
    assign _2145 = { _1518,
                     _2140 };
    assign _7359 = _374[0:0];
    assign _7360 = ~ _7359;
    assign _7355 = _1802[4:0];
    assign _7357 = _7355 == _3178;
    assign _7352 = _1802[5:5];
    assign _7354 = _7352 == _1510;
    assign _7358 = _7354 & _7357;
    assign _7361 = _7358 & _7360;
    assign _7362 = _7361 ? _1721 : _2139;
    assign _7363 = _4825 ? _7362 : _2139;
    assign _304 = _7363;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2139 <= _1746;
        else
            _2139 <= _304;
    end
    assign _7371 = _374[0:0];
    assign _7372 = ~ _7371;
    assign _7367 = _1802[4:0];
    assign _7369 = _7367 == _3184;
    assign _7364 = _1802[5:5];
    assign _7366 = _7364 == _1510;
    assign _7370 = _7366 & _7369;
    assign _7373 = _7370 & _7372;
    assign _7374 = _7373 ? _1721 : _2136;
    assign _7375 = _4825 ? _7374 : _2136;
    assign _305 = _7375;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2136 <= _1746;
        else
            _2136 <= _305;
    end
    assign _2140 = { _2136,
                     _2139 };
    assign _2141 = _2140[15:1];
    assign _2143 = { _3392,
                     _2141,
                     _3392 };
    assign _2146 = _2143 - _2145;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2149 <= _2208;
        else
            _2149 <= _2146;
    end
    assign _2150 = _2149[18:18];
    assign _2151 = ~ _2150;
    assign _2153 = { _2151,
                     _2152 };
    assign _2201 = _2153 < _2200;
    assign _2215 = _2201 & _2214;
    assign _985 = g_mode_0 == _3410;
    assign _2131 = _1849 | _985;
    assign _2130 = _2116 & _2119;
    assign _2132 = _2130 & _2131;
    assign _2216 = _2132 & _2215;
    assign _2218 = _2216 & _2217;
    assign _7261 = _2218 | _2125;
    assign _7377 = _7261 ? _3694 : _4645;
    assign _7379 = _2306 ? _1510 : _7377;
    assign _7381 = _2368 ? _1510 : _7379;
    assign _306 = _7381;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4645 <= _1510;
        else
            _4645 <= _306;
    end
    assign _4641 = ~ _2093;
    assign _4642 = _2119 & _4641;
    assign _4646 = _4642 & _4645;
    assign _4648 = _4646 & _4647;
    assign _4652 = _4648 ? _4651 : _2109;
    assign _4640 = _2117 == _1737;
    assign _4656 = _4640 ? _4655 : _4652;
    assign _5878 = g_sr[14:0];
    assign _5879 = { _5878,
                     _4656 };
    assign _7382 = _2320 ? _5879 : g_sr;
    assign _7383 = _4665 ? g_sr : _7382;
    assign _7384 = _2306 ? _7383 : g_sr;
    assign _7386 = _2368 ? _1632 : _7384;
    assign _307 = _7386;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_sr <= _1632;
        else
            g_sr <= _307;
    end
    assign _7221 = g_sr[3:0];
    assign _7394 = _374[0:0];
    assign _7395 = ~ _7394;
    assign _7390 = _1802[4:0];
    assign _7392 = _7390 == _3316;
    assign _7387 = _1802[5:5];
    assign _7389 = _7387 == _1510;
    assign _7393 = _7389 & _7392;
    assign _7396 = _7393 & _7395;
    assign _7397 = _7396 ? _1721 : _7219;
    assign _7398 = _4825 ? _7397 : _7219;
    assign _308 = _7398;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7219 <= _1746;
        else
            _7219 <= _308;
    end
    assign _7220 = _7219[3:0];
    assign _7222 = _7220 < _7221;
    assign _7223 = _7222 ? _7220 : _7221;
    assign _7225 = { _1510,
                     _7223,
                     _1518 };
    assign _2356 = _2355[5:0];
    assign _7215 = { _3392,
                     _2356 };
    assign _7226 = _7215 + _7225;
    assign _7227 = { _1746,
                     _7226 };
    assign _7228 = _7227 < _2339;
    assign _7444 = _7228 ? _3694 : g_len_known;
    assign _7406 = _374[0:0];
    assign _7407 = ~ _7406;
    assign _7402 = _1802[4:0];
    assign _7404 = _7402 == _3310;
    assign _7399 = _1802[5:5];
    assign _7401 = _7399 == _1510;
    assign _7405 = _7401 & _7404;
    assign _7408 = _7405 & _7407;
    assign _7409 = _7408 ? _1721 : _7096;
    assign _7410 = _4825 ? _7409 : _7096;
    assign _309 = _7410;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7096 <= _1746;
        else
            _7096 <= _309;
    end
    assign _7097 = _7096[5:0];
    assign _7430 = g_cnt[5:0];
    assign _7431 = _7430 == _7097;
    assign _7426 = g_cnt[15:6];
    assign _7428 = _7426 == _1522;
    assign _5872 = _2355[6:6];
    assign _7424 = ~ _5872;
    assign _7418 = _374[0:0];
    assign _7419 = ~ _7418;
    assign _7414 = _1802[4:0];
    assign _7416 = _7414 == _3220;
    assign _7411 = _1802[5:5];
    assign _7413 = _7411 == _1510;
    assign _7417 = _7413 & _7416;
    assign _7420 = _7417 & _7419;
    assign _7421 = _7420 ? _1721 : _2355;
    assign _7422 = _4825 ? _7421 : _2355;
    assign _310 = _7422;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2355 <= _1746;
        else
            _2355 <= _310;
    end
    assign _7423 = _2355[7:7];
    assign _7425 = _7423 & _7424;
    assign _7429 = _7425 & _7428;
    assign _7432 = _7429 & _7431;
    assign _7434 = _7432 ? _3694 : g_len_cap;
    assign _7435 = _2347 ? _7434 : g_len_cap;
    assign _7436 = _2320 ? _7435 : g_len_cap;
    assign _7437 = _4665 ? g_len_cap : _7436;
    assign _7438 = _2306 ? _7437 : g_len_cap;
    assign _7440 = g_len_cap ? _1510 : _7438;
    assign _7442 = _2368 ? _1510 : _7440;
    assign _311 = _7442;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_len_cap <= _1510;
        else
            g_len_cap <= _311;
    end
    assign _7445 = g_len_cap ? _7444 : g_len_known;
    assign _7447 = _2368 ? _1510 : _7445;
    assign _312 = _7447;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_len_known <= _1510;
        else
            g_len_known <= _312;
    end
    assign _2345 = g_len_known ? _2344 : _2339;
    assign _7455 = g_cnt + _8517;
    assign _7456 = _2347 ? _7455 : _7453;
    assign _2320 = ~ _2319;
    assign _7457 = _2320 ? _7456 : _7453;
    assign _7458 = _4665 ? _7453 : _7457;
    assign _7449 = g_cnt + _8517;
    assign _7450 = g_data_left ? _7449 : g_cnt;
    assign _7451 = _2319 ? g_cnt : _7450;
    assign _7452 = _2406 ? _7451 : g_cnt;
    assign _7453 = _2398 ? _7452 : g_cnt;
    assign _7459 = _2306 ? _7458 : _7453;
    assign _7461 = _2368 ? _1632 : _7459;
    assign _313 = _7461;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_cnt <= _1632;
        else
            g_cnt <= _313;
    end
    assign g_data_left = g_cnt < _2345;
    assign _2399 = _2319 | g_data_left;
    assign _2406 = _2399 | _2405;
    assign _7478 = _2406 ? _7477 : g_run;
    assign _7479 = _2398 ? _7478 : g_run;
    assign _7497 = _2306 ? _7496 : _7479;
    assign _7499 = _2368 ? _1518 : _7497;
    assign _314 = _7499;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_run <= _1518;
        else
            g_run <= _314;
    end
    assign _2318 = g_run == _2317;
    assign _7507 = _374[0:0];
    assign _7508 = ~ _7507;
    assign _7503 = _1802[4:0];
    assign _7505 = _7503 == _3208;
    assign _7500 = _1802[5:5];
    assign _7502 = _7500 == _1510;
    assign _7506 = _7502 & _7505;
    assign _7509 = _7506 & _7508;
    assign _7510 = _7509 ? _1721 : _2309;
    assign _7511 = _4825 ? _7510 : _2309;
    assign _315 = _7511;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2309 <= _1746;
        else
            _2309 <= _315;
    end
    assign _2310 = _2309[1:0];
    assign _2312 = _2310 == _3392;
    assign _2313 = ~ _2312;
    assign _2319 = _2313 & _2318;
    assign _4665 = _2319 & _4664;
    assign _7524 = _4665 ? _7513 : _7523;
    assign _7513 = _2125 ? _1510 : g_slip;
    assign _7525 = _2306 ? _7524 : _7513;
    assign _7527 = _2368 ? _1510 : _7525;
    assign _316 = _7527;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_slip <= _1510;
        else
            g_slip <= _316;
    end
    assign _2117 = _1838[4:3];
    assign _2119 = _2117 == _1738;
    assign _2115 = ~ _2093;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2112 <= _1510;
        else
            _2112 <= _2109;
    end
    assign _2105 = _452[7:7];
    assign _2104 = _452[6:6];
    assign _2103 = _452[5:5];
    assign _2102 = _452[4:4];
    assign _2101 = _452[3:3];
    assign _2100 = _452[2:2];
    assign _2099 = _452[1:1];
    assign _2098 = _452[0:0];
    assign _7535 = _374[0:0];
    assign _7536 = ~ _7535;
    assign _7531 = _1802[4:0];
    assign _7533 = _7531 == _3202;
    assign _7528 = _1802[5:5];
    assign _7530 = _7528 == _1510;
    assign _7534 = _7530 & _7533;
    assign _7537 = _7534 & _7536;
    assign _7538 = _7537 ? _1721 : _2096;
    assign _7539 = _4825 ? _7538 : _2096;
    assign _317 = _7539;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2096 <= _1746;
        else
            _2096 <= _317;
    end
    assign _2097 = _2096[5:3];
    always @* begin
        case (_2097)
        0:
            _2106 = _2098;
        1:
            _2106 = _2099;
        2:
            _2106 = _2100;
        3:
            _2106 = _2101;
        4:
            _2106 = _2102;
        5:
            _2106 = _2103;
        6:
            _2106 = _2104;
        default:
            _2106 = _2105;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2109 <= _1510;
        else
            _2109 <= _2106;
    end
    assign _2113 = _2109 ^ _2112;
    assign _2114 = _1839 & _2113;
    assign _2116 = _2114 & _2115;
    assign _2120 = _2116 & _2119;
    assign _2121 = _2120 & _1849;
    assign _2125 = _2121 & g_slip;
    assign _2388 = ~ _2125;
    assign _2396 = _2388 & _2395;
    assign _7547 = _374[0:0];
    assign _7548 = ~ _7547;
    assign _7543 = _1802[4:0];
    assign _7545 = _7543 == _3346;
    assign _7540 = _1802[5:5];
    assign _7542 = _7540 == _1510;
    assign _7546 = _7542 & _7545;
    assign _7549 = _7546 & _7548;
    assign _7550 = _7549 ? _1721 : _2090;
    assign _7551 = _4825 ? _7550 : _2090;
    assign _318 = _7551;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2090 <= _1746;
        else
            _2090 <= _318;
    end
    assign _2091 = _2090[3:3];
    assign _2092 = _1839 & _2091;
    assign _2087 = _1838[1:1];
    assign _2093 = _2087 | _2092;
    assign _2397 = _2093 ? _2304 : _2396;
    assign _2386 = ~ _1839;
    assign _1885 = 7'b1000000;
    assign _7564 = _1885 < _7554;
    assign _7558 = _1721[6:0];
    assign _7559 = _7557 ? _7558 : _7554;
    assign _7560 = _4616 ? _7559 : _7554;
    assign _319 = _7560;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7554 <= _1733;
        else
            _7554 <= _319;
    end
    assign _7562 = _7554 == _1733;
    assign _7565 = _7562 | _7564;
    assign _7567 = _7565 ? _1885 : _7554;
    assign _7568 = f_spec_we ? _7567 : _1887;
    assign _320 = _7568;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1887 <= _1885;
        else
            _1887 <= _320;
    end
    assign _1889 = { _1887,
                     _3095 };
    assign _1890 = f_pkt_addr0 < _1889;
    assign _1891 = ~ _1890;
    assign _1880 = { gnd,
                     _1864 };
    assign _7576 = _374[0:0];
    assign _7577 = ~ _7576;
    assign _7572 = _1802[4:0];
    assign _7574 = _7572 == _3322;
    assign _7569 = _1802[5:5];
    assign _7571 = _7569 == _1510;
    assign _7575 = _7571 & _7574;
    assign _7578 = _7575 & _7577;
    assign _7579 = _7578 ? _1721 : _1877;
    assign _7580 = _4825 ? _7579 : _1877;
    assign _321 = _7580;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1877 <= _1746;
        else
            _1877 <= _321;
    end
    assign _7588 = _374[0:0];
    assign _7589 = ~ _7588;
    assign _7584 = _1802[4:0];
    assign _7586 = _7584 == _3328;
    assign _7581 = _1802[5:5];
    assign _7583 = _7581 == _1510;
    assign _7587 = _7583 & _7586;
    assign _7590 = _7587 & _7589;
    assign _7591 = _7590 ? _1721 : _1873;
    assign _7592 = _4825 ? _7591 : _1873;
    assign _322 = _7592;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1873 <= _1746;
        else
            _1873 <= _322;
    end
    assign _1874 = _1873[3:0];
    assign _1878 = { _1874,
                     _1877 };
    assign _1879 = { gnd,
                     _1878 };
    assign f_pkt_addr0 = _1879 + _1880;
    assign _1882 = f_pkt_addr0[12:12];
    assign _1883 = ~ _1882;
    assign _7600 = _374[0:0];
    assign _7601 = ~ _7600;
    assign _7596 = _1802[4:0];
    assign _7598 = _7596 == _3334;
    assign _7593 = _1802[5:5];
    assign _7595 = _7593 == _1510;
    assign _7599 = _7595 & _7598;
    assign _7602 = _7599 & _7601;
    assign _7603 = _7602 ? _1721 : _1868;
    assign _7604 = _4825 ? _7603 : _1868;
    assign _323 = _7604;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1868 <= _1746;
        else
            _1868 <= _323;
    end
    assign _1865 = _1834[3:0];
    assign _1869 = { _1865,
                     _1868 };
    assign _7620 = _1864 + _6608;
    assign _7617 = _1864 + _6608;
    assign _7615 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7618 = _7615 ? _7617 : _1864;
    assign _1894 = _1835 & _1839;
    assign _1898 = _1894 & f_pkt_wv0;
    assign _1899 = f_pkt_tx_req0 | _1898;
    assign f_pkt_g0 = _1831 & _1899;
    assign f_pkt_wr0 = f_pkt_g0 & _1898;
    assign _7610 = f_pkt_wr0 ? _1510 : f_pkt_wv0;
    assign _7612 = f_pkt_acc0 ? _3694 : _7610;
    assign _7555 = _1802[3:0];
    assign _7557 = _7555 == _4883;
    assign _7607 = _7557 ? _3694 : _1510;
    assign _4615 = _1802[4:4];
    assign _4612 = _1802[5:5];
    assign _4613 = ~ _4612;
    assign _4614 = _3637 & _4613;
    assign _4616 = _4614 & _4615;
    assign _7608 = _4616 ? _7607 : _1510;
    assign _324 = _7608;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4740 <= _1510;
        else
            _4740 <= _324;
    end
    assign f_spec_we = _4740 & _442;
    assign _7614 = f_spec_we ? _1510 : _7612;
    assign _325 = _7614;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pkt_wv0 <= _1510;
        else
            f_pkt_wv0 <= _325;
    end
    assign _2427 = ~ f_pkt_wv0;
    assign _2429 = _2427 | f_pkt_wr0;
    assign _2425 = _1835 & _1839;
    assign f_pkt_push0 = _2424 & _2425;
    assign _2430 = f_pkt_push0 & _2429;
    assign f_pkt_acc0 = _2430 & _1892;
    assign _7621 = f_pkt_acc0 ? _7620 : _7618;
    assign _7623 = _6557 ? _1753 : _7621;
    assign _326 = _7623;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1864 <= _1753;
        else
            _1864 <= _326;
    end
    assign _1870 = _1864 < _1869;
    assign _1884 = _1870 & _1883;
    assign _1892 = _1884 & _1891;
    assign _7624 = ~ _1892;
    assign _7625 = _1854 | _7624;
    assign _327 = _7625;
    assign _2381 = ~ _1839;
    assign _2382 = _1835 & _2381;
    assign _2383 = _1847 & _2382;
    assign _2384 = _2383 & _327;
    assign _2385 = _1849 | _2384;
    assign _2387 = _2385 & _2386;
    assign _2398 = _2387 & _2397;
    assign _4589 = _2398 & _4562;
    assign _4591 = _4589 & _4590;
    assign _7626 = ~ _1839;
    assign _7627 = _1835 & _7626;
    assign _7628 = _7627 & _4591;
    assign _7632 = _7628 ? _1510 : _7630;
    assign _7634 = _6557 ? _1510 : _7632;
    assign _7636 = _6555 ? _1510 : _7634;
    assign _328 = _7636;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1854 <= _1510;
        else
            _1854 <= _328;
    end
    assign _1855 = ~ _1854;
    assign _1847 = g_mode_0 == _1737;
    assign _1850 = _1847 | _1849;
    assign _6557 = f_lane_cmd == _3730;
    assign _7638 = _6557 ? _3694 : _1844;
    assign _6553 = f_lane_cmd == _3658;
    assign _6551 = f_lane_cmd == _4635;
    assign _6554 = _6551 | _6553;
    assign _6555 = _6554 | _3444;
    assign _7640 = _6555 ? _1510 : _7638;
    assign _329 = _7640;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1844 <= _1510;
        else
            _1844 <= _329;
    end
    assign _1840 = ~ _1839;
    assign _7648 = _374[0:0];
    assign _7649 = ~ _7648;
    assign _7644 = _1802[4:0];
    assign _7646 = _7644 == _3340;
    assign _7641 = _1802[5:5];
    assign _7643 = _7641 == _1510;
    assign _7647 = _7643 & _7646;
    assign _7650 = _7647 & _7649;
    assign _7651 = _7650 ? _1721 : _1834;
    assign _7652 = _4825 ? _7651 : _1834;
    assign _330 = _7652;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1834 <= _1746;
        else
            _1834 <= _330;
    end
    assign _1835 = _1834[7:7];
    assign _1841 = _1835 & _1840;
    assign _1845 = _1841 & _1844;
    assign _1851 = _1845 & _1850;
    assign _1856 = _1851 & _1855;
    assign _1861 = _1856 & _1860;
    assign f_pkt_tx_req0 = _1861 & _1892;
    assign _1901 = f_pkt_tx_req0 | _1898;
    assign _1902 = ~ _1901;
    assign _1824 = ~ f_sweeping;
    assign _2077 = _1705 == _3730;
    assign _2078 = _1704 & _2077;
    assign _7655 = _2078 ? _3694 : _1510;
    assign _331 = _7655;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1822 <= _1510;
        else
            _1822 <= _331;
    end
    assign _1823 = _1822 & _442;
    assign f_store_we = _1823 & _1824;
    assign _1827 = f_beat < _3658;
    assign f_fetch_rd = f_in_fetch & _1827;
    assign _1829 = f_fetch_rd | f_sweeping;
    assign _1830 = _1829 | f_store_we;
    assign _1831 = ~ _1830;
    assign _1903 = _1831 & _1902;
    assign f_pkt_g1 = _1903 & _1966;
    assign _7656 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7658 = _6704 ? _1510 : _7656;
    assign _7660 = _6719 ? _1510 : _7658;
    assign _332 = _7660;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1931 <= _1510;
        else
            _1931 <= _332;
    end
    assign _8020 = _1931 ? _3694 : _1926;
    assign _333 = _1926;
    assign _4577 = ~ _333;
    assign _4575 = ~ _1911;
    assign _4576 = _1907 & _4575;
    assign _4578 = _4576 ? _4577 : f_tx_empty;
    assign _4597 = ~ _4578;
    assign _7668 = g_bitpos_0 + _3730;
    assign _2699 = g_cnt_0[5:0];
    assign _2704 = _2699 < _2703;
    assign _2705 = ~ _2704;
    assign _2695 = g_cnt_0[15:6];
    assign _2697 = _2695 == _1522;
    assign _2698 = ~ _2697;
    assign _2706 = _2698 | _2705;
    assign _2707 = _2694 & _2706;
    assign _7669 = _2707 ? _7668 : _7666;
    assign _7670 = _2694 ? _7669 : _7666;
    assign _7671 = _2667 ? _7670 : _7666;
    assign _7672 = _4706 ? _7666 : _7671;
    assign _7662 = g_bitpos_0 + _3730;
    assign _7663 = g_data_left_0 ? _7662 : g_bitpos_0;
    assign _7664 = _2666 ? g_bitpos_0 : _7663;
    assign _7665 = _2753 ? _7664 : g_bitpos_0;
    assign _7666 = _2745 ? _7665 : g_bitpos_0;
    assign _7673 = _2653 ? _7672 : _7666;
    assign _7675 = _2715 ? _1518 : _7673;
    assign _334 = _7675;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_bitpos_0 <= _1518;
        else
            g_bitpos_0 <= _334;
    end
    assign _4572 = g_bitpos_0 == _1518;
    assign _7695 = _7694 ? _7692 : g_lim_0;
    assign _7696 = g_len_cap_0 ? _7695 : g_lim_0;
    assign _335 = _7696;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_lim_0 <= _1746;
        else
            g_lim_0 <= _335;
    end
    assign _2691 = { _1746,
                     g_lim_0 };
    assign _7704 = _374[1:1];
    assign _7705 = ~ _7704;
    assign _7700 = _1802[4:0];
    assign _7702 = _7700 == _3298;
    assign _7697 = _1802[5:5];
    assign _7699 = _7697 == _3694;
    assign _7703 = _7699 & _7702;
    assign _7706 = _7703 & _7705;
    assign _7707 = _7706 ? _1721 : _2685;
    assign _7708 = _4825 ? _7707 : _2685;
    assign _336 = _7708;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2685 <= _1746;
        else
            _2685 <= _336;
    end
    assign _7716 = _374[1:1];
    assign _7717 = ~ _7716;
    assign _7712 = _1802[4:0];
    assign _7714 = _7712 == _3304;
    assign _7709 = _1802[5:5];
    assign _7711 = _7709 == _3694;
    assign _7715 = _7711 & _7714;
    assign _7718 = _7715 & _7717;
    assign _7719 = _7718 ? _1721 : _2682;
    assign _7720 = _4825 ? _7719 : _2682;
    assign _337 = _7720;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2682 <= _1746;
        else
            _2682 <= _337;
    end
    assign _2686 = { _2682,
                     _2685 };
    assign _7687 = g_sr_0[3:0];
    assign _7728 = _374[1:1];
    assign _7729 = ~ _7728;
    assign _7724 = _1802[4:0];
    assign _7726 = _7724 == _3316;
    assign _7721 = _1802[5:5];
    assign _7723 = _7721 == _3694;
    assign _7727 = _7723 & _7726;
    assign _7730 = _7727 & _7729;
    assign _7731 = _7730 ? _1721 : _7685;
    assign _7732 = _4825 ? _7731 : _7685;
    assign _338 = _7732;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7685 <= _1746;
        else
            _7685 <= _338;
    end
    assign _7686 = _7685[3:0];
    assign _7688 = _7686 < _7687;
    assign _7689 = _7688 ? _7686 : _7687;
    assign _7691 = { _1510,
                     _7689,
                     _1518 };
    assign _2703 = _2702[5:0];
    assign _7681 = { _3392,
                     _2703 };
    assign _7692 = _7681 + _7691;
    assign _7693 = { _1746,
                     _7692 };
    assign _7694 = _7693 < _2686;
    assign _7766 = _7694 ? _3694 : g_len_known_0;
    assign _7740 = _374[1:1];
    assign _7741 = ~ _7740;
    assign _7736 = _1802[4:0];
    assign _7738 = _7736 == _3310;
    assign _7733 = _1802[5:5];
    assign _7735 = _7733 == _3694;
    assign _7739 = _7735 & _7738;
    assign _7742 = _7739 & _7741;
    assign _7743 = _7742 ? _1721 : _6470;
    assign _7744 = _4825 ? _7743 : _6470;
    assign _339 = _7744;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _6470 <= _1746;
        else
            _6470 <= _339;
    end
    assign _6471 = _6470[5:0];
    assign _7752 = g_cnt_0[5:0];
    assign _7753 = _7752 == _6471;
    assign _7748 = g_cnt_0[15:6];
    assign _7750 = _7748 == _1522;
    assign _7746 = ~ _5765;
    assign _7745 = _2702[7:7];
    assign _7747 = _7745 & _7746;
    assign _7751 = _7747 & _7750;
    assign _7754 = _7751 & _7753;
    assign _7756 = _7754 ? _3694 : g_len_cap_0;
    assign _7757 = _2694 ? _7756 : g_len_cap_0;
    assign _7758 = _2667 ? _7757 : g_len_cap_0;
    assign _7759 = _4706 ? g_len_cap_0 : _7758;
    assign _7760 = _2653 ? _7759 : g_len_cap_0;
    assign _7762 = g_len_cap_0 ? _1510 : _7760;
    assign _7764 = _2715 ? _1510 : _7762;
    assign _340 = _7764;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_len_cap_0 <= _1510;
        else
            g_len_cap_0 <= _340;
    end
    assign _7767 = g_len_cap_0 ? _7766 : g_len_known_0;
    assign _7769 = _2715 ? _1510 : _7767;
    assign _341 = _7769;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_len_known_0 <= _1510;
        else
            g_len_known_0 <= _341;
    end
    assign _2692 = g_len_known_0 ? _2691 : _2686;
    assign _8009 = g_cnt_0 + _8517;
    assign _2672 = ~ g_hunt_0;
    assign _2668 = _2653 & _2667;
    assign _2673 = _2668 & _2672;
    assign _2694 = _2673 & g_data_left_0;
    assign _8010 = _2694 ? _8009 : _8007;
    assign _8011 = _2667 ? _8010 : _8007;
    assign _8012 = _4706 ? _8007 : _8011;
    assign _8003 = g_cnt_0 + _8517;
    assign _8004 = g_data_left_0 ? _8003 : g_cnt_0;
    assign _8005 = _2666 ? g_cnt_0 : _8004;
    assign _7780 = _374[1:1];
    assign _7781 = ~ _7780;
    assign _7776 = _1802[4:0];
    assign _7778 = _7776 == _3214;
    assign _7773 = _1802[5:5];
    assign _7775 = _7773 == _3694;
    assign _7779 = _7775 & _7778;
    assign _7782 = _7779 & _7781;
    assign _7783 = _7782 ? _1721 : _7772;
    assign _7784 = _4825 ? _7783 : _7772;
    assign _342 = _7784;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7772 <= _1746;
        else
            _7772 <= _342;
    end
    assign _7998 = _7772[5:0];
    assign _7993 = g_left_0 - _5842;
    assign _5816 = ~ g_data_left_0;
    assign _2716 = _2443[7:7];
    assign _7982 = _1911 & _2716;
    assign _7792 = _374[1:1];
    assign _7793 = ~ _7792;
    assign _7788 = _1802[4:0];
    assign _7790 = _7788 == _3286;
    assign _7785 = _1802[5:5];
    assign _7787 = _7785 == _3694;
    assign _7791 = _7787 & _7790;
    assign _7794 = _7791 & _7793;
    assign _7795 = _7794 ? _1721 : _5786;
    assign _7796 = _4825 ? _7795 : _5786;
    assign _343 = _7796;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5786 <= _1746;
        else
            _5786 <= _343;
    end
    assign _7804 = _374[1:1];
    assign _7805 = ~ _7804;
    assign _7800 = _1802[4:0];
    assign _7802 = _7800 == _3292;
    assign _7797 = _1802[5:5];
    assign _7799 = _7797 == _3694;
    assign _7803 = _7799 & _7802;
    assign _7806 = _7803 & _7805;
    assign _7807 = _7806 ? _1721 : _5783;
    assign _7808 = _4825 ? _7807 : _5783;
    assign _344 = _7808;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5783 <= _1746;
        else
            _5783 <= _344;
    end
    assign _5787 = { _5783,
                     _5786 };
    assign _7816 = _374[1:1];
    assign _7817 = ~ _7816;
    assign _7812 = _1802[4:0];
    assign _7814 = _7812 == _3274;
    assign _7809 = _1802[5:5];
    assign _7811 = _7809 == _3694;
    assign _7815 = _7811 & _7814;
    assign _7818 = _7815 & _7817;
    assign _7819 = _7818 ? _1721 : _5778;
    assign _7820 = _4825 ? _7819 : _5778;
    assign _345 = _7820;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5778 <= _1746;
        else
            _5778 <= _345;
    end
    assign _7828 = _374[1:1];
    assign _7829 = ~ _7828;
    assign _7824 = _1802[4:0];
    assign _7826 = _7824 == _3280;
    assign _7821 = _1802[5:5];
    assign _7823 = _7821 == _3694;
    assign _7827 = _7823 & _7826;
    assign _7830 = _7827 & _7829;
    assign _7831 = _7830 ? _1721 : _5775;
    assign _7832 = _4825 ? _7831 : _5775;
    assign _346 = _7832;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5775 <= _1746;
        else
            _5775 <= _346;
    end
    assign _5779 = { _5775,
                     _5778 };
    assign _7834 = _2470 == _1737;
    assign _7835 = _7834 ? _2462 : g_prev_0;
    assign _7836 = _2653 ? _7835 : g_prev_0;
    assign _7838 = _2715 ? _3694 : _7836;
    assign _347 = _7838;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _347;
    end
    assign _4696 = _2462 == g_prev_0;
    assign _7840 = _7839 ? _2462 : _4692;
    assign _7841 = _2653 ? _4692 : _7840;
    assign _348 = _7841;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4692 <= _1510;
        else
            _4692 <= _348;
    end
    assign _4688 = ~ _2568;
    assign _2567 = ~ g_slip_0;
    assign _2562 = _2559[17:0];
    assign _2556 = _2496 + _2498;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2559 <= _2208;
        else
            _2559 <= _2556;
    end
    assign _2560 = _2559[18:18];
    assign _2561 = ~ _2560;
    assign _2563 = { _2561,
                     _2562 };
    assign _2554 = _2546[17:0];
    assign _2552 = _2546[18:18];
    assign _2553 = ~ _2552;
    assign _2555 = { _2553,
                     _2554 };
    assign _2564 = _2555 < _2563;
    assign _2549 = _2546[17:0];
    assign _2544 = ~ _2524;
    assign _2543 = ~ _2542;
    assign _2545 = _2543 & _2544;
    assign _2539 = { gnd,
                     g_ph_0 };
    assign _2532 = g_ph_0 == _1632;
    assign _2533 = { _2532,
                     _2532 };
    assign _2534 = { _2533,
                     _2533 };
    assign _2535 = { _2534,
                     _2534 };
    assign _2536 = { _2535,
                     _2535 };
    assign _2537 = { _2536,
                     _2532 };
    assign _2530 = { gnd,
                     _2529 };
    assign _2538 = _2530 | _2537;
    assign _2523 = ~ _2522;
    assign _7925 = ~ g_hoff_0;
    assign _7922 = _1919 & _2469;
    assign _7923 = _7922 & _2472;
    assign _7924 = _7923 ? _2522 : g_hoff_0;
    assign _2590 = _2574 < g_ph_0;
    assign _2591 = ~ _2590;
    assign _2529 = g_ph_0 - _8517;
    assign _7907 = g_ph_0 + _8517;
    assign _7908 = _2594 ? _7907 : g_ph_0;
    assign _7909 = _2588 ? _2529 : _7908;
    assign _7911 = _2482 ? _1632 : _7909;
    assign _7912 = _2478 ? _2574 : _7911;
    assign _7914 = _7912 + _8517;
    assign _7890 = _7886 == _1587;
    assign _7882 = { gnd,
                     _2493 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7885 <= _1587;
        else
            _7885 <= _7882;
    end
    assign _7876 = { gnd,
                     _2493 };
    assign _7878 = _7876 - _7299;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7881 <= _1587;
        else
            _7881 <= _7878;
    end
    assign _7852 = _374[1:1];
    assign _7853 = ~ _7852;
    assign _7848 = _1802[4:0];
    assign _7850 = _7848 == _3190;
    assign _7845 = _1802[5:5];
    assign _7847 = _7845 == _3694;
    assign _7851 = _7847 & _7850;
    assign _7854 = _7851 & _7853;
    assign _7855 = _7854 ? _1721 : _7844;
    assign _7856 = _4825 ? _7855 : _7844;
    assign _349 = _7856;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7844 <= _1746;
        else
            _7844 <= _349;
    end
    assign _7894 = { gnd,
                     _7844 };
    assign _7896 = _7895[7:0];
    assign _7897 = _7892 ? _7896 : _7865;
    assign _7898 = _7862 ? _7897 : _7865;
    assign _7900 = _2715 ? _1746 : _7898;
    assign _350 = _7900;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _7865 <= _1746;
        else
            _7865 <= _350;
    end
    assign _7893 = { gnd,
                     _7865 };
    assign _7895 = _7893 + _7894;
    assign _7901 = _7895[8:8];
    assign _7902 = _7892 ? _7901 : g_extra_0;
    assign _7903 = _7862 ? _7902 : g_extra_0;
    assign _7905 = _2715 ? _1510 : _7903;
    assign _351 = _7905;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_extra_0 <= _1510;
        else
            g_extra_0 <= _351;
    end
    assign _7886 = g_extra_0 ? _7885 : _7881;
    assign _7872 = { gnd,
                     g_ph_0 };
    assign _7887 = _7872 == _7886;
    assign _2593 = _2568 & _2592;
    assign _2594 = _2593 & g_hoff_0;
    assign _7870 = ~ _2594;
    assign _2587 = ~ g_hoff_0;
    assign _2586 = _2568 & _2585;
    assign _2588 = _2586 & _2587;
    assign _7869 = ~ _2588;
    assign _7871 = _7869 & _7870;
    assign _7888 = _7871 & _7887;
    assign _2480 = ~ _2472;
    assign _2481 = _1919 | _2480;
    assign _2482 = _2469 & _2481;
    assign _7891 = _2482 ? _7890 : _7888;
    assign _7867 = ~ _2478;
    assign _7866 = ~ _2446;
    assign _7868 = _7866 & _7867;
    assign _7892 = _7868 & _7891;
    assign _7916 = _7892 ? _1632 : _7914;
    assign _7861 = ~ _2446;
    assign _7858 = _1919 & _2469;
    assign _7857 = _1921 | _999;
    assign _7859 = _7857 | _7858;
    assign _7860 = _7859 | _2731;
    assign _7862 = _7860 & _7861;
    assign _7917 = _7862 ? _7916 : g_ph_0;
    assign _7919 = _2715 ? _1632 : _7917;
    assign _352 = _7919;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_ph_0 <= _1632;
        else
            g_ph_0 <= _352;
    end
    assign _2589 = g_ph_0 < _2574;
    assign _2517 = _2159[7:7];
    assign _2516 = _2159[6:6];
    assign _2515 = _2159[5:5];
    assign _2514 = _2159[4:4];
    assign _2513 = _2159[3:3];
    assign _2512 = _2159[2:2];
    assign _2511 = _2159[1:1];
    assign _354 = pins_hn;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2159 <= _1746;
        else
            _2159 <= _354;
    end
    assign _2510 = _2159[0:0];
    always @* begin
        case (_2450)
        0:
            _2518 = _2510;
        1:
            _2518 = _2511;
        2:
            _2518 = _2512;
        3:
            _2518 = _2513;
        4:
            _2518 = _2514;
        5:
            _2518 = _2515;
        6:
            _2518 = _2516;
        default:
            _2518 = _2517;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2521 <= _1510;
        else
            _2521 <= _2518;
    end
    assign _2522 = _2521 == _2462;
    assign _2541 = ~ g_hoff_0;
    assign _2542 = _2541 & _2522;
    assign _2592 = _2542 ? _2591 : _2589;
    assign _2583 = _2546[17:0];
    assign _2581 = _2546[18:18];
    assign _2582 = ~ _2581;
    assign _2584 = { _2582,
                     _2583 };
    assign _2579 = _2576[17:0];
    assign _2570 = _2493[15:1];
    assign _2571 = { _1510,
                     _2570 };
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2574 <= _1632;
        else
            _2574 <= _2571;
    end
    assign _2576 = { gnd,
                     _2574,
                     _1737 };
    assign _2577 = _2576[18:18];
    assign _2578 = ~ _2577;
    assign _2580 = { _2578,
                     _2579 };
    assign _2585 = _2580 < _2584;
    assign _7920 = _2585 | _2592;
    assign _7921 = _2568 & _7920;
    assign _7926 = _7921 ? _7925 : _7924;
    assign _7927 = _2478 ? _2522 : _7926;
    assign _7929 = _2715 ? _1510 : _7927;
    assign _355 = _7929;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_hoff_0 <= _1510;
        else
            g_hoff_0 <= _355;
    end
    assign _2524 = g_hoff_0 & _2523;
    assign _2540 = _2524 ? _2539 : _2538;
    assign _2546 = { _2540,
                     _2545,
                     vdd };
    assign _2547 = _2546[18:18];
    assign _2548 = ~ _2547;
    assign _2550 = { _2548,
                     _2549 };
    assign _2505 = _2502[17:0];
    assign _2498 = { _1518,
                     _2493 };
    assign _7937 = _374[1:1];
    assign _7938 = ~ _7937;
    assign _7933 = _1802[4:0];
    assign _7935 = _7933 == _3178;
    assign _7930 = _1802[5:5];
    assign _7932 = _7930 == _3694;
    assign _7936 = _7932 & _7935;
    assign _7939 = _7936 & _7938;
    assign _7940 = _7939 ? _1721 : _2492;
    assign _7941 = _4825 ? _7940 : _2492;
    assign _356 = _7941;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2492 <= _1746;
        else
            _2492 <= _356;
    end
    assign _7949 = _374[1:1];
    assign _7950 = ~ _7949;
    assign _7945 = _1802[4:0];
    assign _7947 = _7945 == _3184;
    assign _7942 = _1802[5:5];
    assign _7944 = _7942 == _3694;
    assign _7948 = _7944 & _7947;
    assign _7951 = _7948 & _7950;
    assign _7952 = _7951 ? _1721 : _2489;
    assign _7953 = _4825 ? _7952 : _2489;
    assign _357 = _7953;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2489 <= _1746;
        else
            _2489 <= _357;
    end
    assign _2493 = { _2489,
                     _2492 };
    assign _2494 = _2493[15:1];
    assign _2496 = { _3392,
                     _2494,
                     _3392 };
    assign _2499 = _2496 - _2498;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2502 <= _2208;
        else
            _2502 <= _2499;
    end
    assign _2503 = _2502[18:18];
    assign _2504 = ~ _2503;
    assign _2506 = { _2504,
                     _2505 };
    assign _2551 = _2506 < _2550;
    assign _2565 = _2551 & _2564;
    assign _999 = g_mode == _3410;
    assign _2484 = _1921 | _999;
    assign _2483 = _2469 & _2472;
    assign _2485 = _2483 & _2484;
    assign _2566 = _2485 & _2565;
    assign _2568 = _2566 & _2567;
    assign _7839 = _2568 | _2478;
    assign _7955 = _7839 ? _3694 : _4686;
    assign _7957 = _2653 ? _1510 : _7955;
    assign _7959 = _2715 ? _1510 : _7957;
    assign _358 = _7959;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _4686 <= _1510;
        else
            _4686 <= _358;
    end
    assign _4682 = ~ _2446;
    assign _4683 = _2472 & _4682;
    assign _4687 = _4683 & _4686;
    assign _4689 = _4687 & _4688;
    assign _4693 = _4689 ? _4692 : _2462;
    assign _4681 = _2470 == _1737;
    assign _4697 = _4681 ? _4696 : _4693;
    assign _7960 = _2667 ? _5772 : g_sr_0;
    assign _7961 = _4706 ? g_sr_0 : _7960;
    assign _7962 = _2653 ? _7961 : g_sr_0;
    assign _7964 = _2715 ? _1632 : _7962;
    assign _359 = _7964;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_sr_0 <= _1632;
        else
            g_sr_0 <= _359;
    end
    assign _5771 = g_sr_0[14:0];
    assign _5772 = { _5771,
                     _4697 };
    assign _5780 = _5772 ^ _5779;
    assign _5788 = _5780 & _5787;
    assign _5790 = _5788 == _1632;
    assign _7972 = _374[1:1];
    assign _7973 = ~ _7972;
    assign _7968 = _1802[4:0];
    assign _7970 = _7968 == _3220;
    assign _7965 = _1802[5:5];
    assign _7967 = _7965 == _3694;
    assign _7971 = _7967 & _7970;
    assign _7974 = _7971 & _7973;
    assign _7975 = _7974 ? _1721 : _2702;
    assign _7976 = _4825 ? _7975 : _2702;
    assign _360 = _7976;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2702 <= _1746;
        else
            _2702 <= _360;
    end
    assign _5765 = _2702[6:6];
    assign _5766 = ~ _5765;
    assign _5767 = _5766 | g_hunt_0;
    assign _5791 = _5767 & _5790;
    assign _7978 = _5791 ? _1510 : g_hunt_0;
    assign _7979 = _2667 ? _7978 : g_hunt_0;
    assign _7980 = _4706 ? g_hunt_0 : _7979;
    assign _7981 = _2653 ? _7980 : g_hunt_0;
    assign _7983 = _2715 ? _7982 : _7981;
    assign _361 = _7983;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_hunt_0 <= _1510;
        else
            g_hunt_0 <= _361;
    end
    assign _5814 = ~ g_hunt_0;
    assign _5813 = _2653 & _2667;
    assign _5815 = _5813 & _5814;
    assign _5817 = _5815 & _5816;
    assign _5818 = _5817 & _2752;
    assign _7994 = _5818 ? _7993 : _7991;
    assign _2667 = ~ _2666;
    assign _7995 = _2667 ? _7994 : _7991;
    assign _7996 = _4706 ? _7991 : _7995;
    assign _7987 = g_left_0 - _5842;
    assign _7988 = g_data_left_0 ? g_left_0 : _7987;
    assign _7989 = _2666 ? g_left_0 : _7988;
    assign _7990 = _2753 ? _7989 : g_left_0;
    assign _7991 = _2745 ? _7990 : g_left_0;
    assign _7997 = _2653 ? _7996 : _7991;
    assign _7999 = _7985 ? _7998 : _7997;
    assign _8001 = _2715 ? _3095 : _7999;
    assign _362 = _8001;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_left_0 <= _3095;
        else
            g_left_0 <= _362;
    end
    assign _2751 = g_left_0 == _3095;
    assign _2752 = ~ _2751;
    assign _2746 = _2666 | g_data_left_0;
    assign _2753 = _2746 | _2752;
    assign _8006 = _2753 ? _8005 : g_cnt_0;
    assign _8007 = _2745 ? _8006 : g_cnt_0;
    assign _8013 = _2653 ? _8012 : _8007;
    assign _8015 = _2715 ? _1632 : _8013;
    assign _363 = _8015;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_cnt_0 <= _1632;
        else
            g_cnt_0 <= _363;
    end
    assign g_data_left_0 = g_cnt_0 < _2692;
    assign _4569 = ~ _2666;
    assign _4570 = _4569 & g_data_left_0;
    assign _4573 = _4570 & _4572;
    assign _4596 = _2745 & _4573;
    assign _4598 = _4596 & _4597;
    assign _8016 = ~ _1911;
    assign _8017 = _1907 & _8016;
    assign _8018 = _8017 & _4598;
    assign _8022 = _8018 ? _1510 : _8020;
    assign _6704 = f_lane_cmd == _4797;
    assign _8024 = _6704 ? _1510 : _8022;
    assign _6717 = f_lane_cmd == _3658;
    assign _6715 = f_lane_cmd == _4796;
    assign _6718 = _6715 | _6717;
    assign _6719 = _6718 | _3444;
    assign _8026 = _6719 ? _1510 : _8024;
    assign _364 = _8026;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1926 <= _1510;
        else
            _1926 <= _364;
    end
    assign _8028 = _1926 | _8027;
    assign _365 = _8028;
    assign _2728 = ~ _1911;
    assign _8036 = _374[1:1];
    assign _8037 = ~ _8036;
    assign _8032 = _1802[4:0];
    assign _8034 = _8032 == _3340;
    assign _8029 = _1802[5:5];
    assign _8031 = _8029 == _3694;
    assign _8035 = _8031 & _8034;
    assign _8038 = _8035 & _8037;
    assign _8039 = _8038 ? _1721 : _1906;
    assign _8040 = _4825 ? _8039 : _1906;
    assign _366 = _8040;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1906 <= _1746;
        else
            _1906 <= _366;
    end
    assign _1907 = _1906[7:7];
    assign _2729 = _1907 & _2728;
    assign _2730 = _1919 & _2729;
    assign _2731 = _2730 & _365;
    assign _2732 = _1921 | _2731;
    assign _2734 = _2732 & _2733;
    assign _2745 = _2734 & _2744;
    assign _8058 = _2745 ? _8057 : g_run_0;
    assign _8076 = _2653 ? _8075 : _8058;
    assign _8078 = _2715 ? _1518 : _8076;
    assign _367 = _8078;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_run_0 <= _1518;
        else
            g_run_0 <= _367;
    end
    assign _2665 = g_run_0 == _2664;
    assign _8086 = _374[1:1];
    assign _8087 = ~ _8086;
    assign _8082 = _1802[4:0];
    assign _8084 = _8082 == _3208;
    assign _8079 = _1802[5:5];
    assign _8081 = _8079 == _3694;
    assign _8085 = _8081 & _8084;
    assign _8088 = _8085 & _8087;
    assign _8089 = _8088 ? _1721 : _2656;
    assign _8090 = _4825 ? _8089 : _2656;
    assign _368 = _8090;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2656 <= _1746;
        else
            _2656 <= _368;
    end
    assign _2657 = _2656[1:0];
    assign _2659 = _2657 == _3392;
    assign _2660 = ~ _2659;
    assign _2666 = _2660 & _2665;
    assign _4706 = _2666 & _4705;
    assign _8103 = _4706 ? _8092 : _8102;
    assign _8092 = _2478 ? _1510 : g_slip_0;
    assign _8104 = _2653 ? _8103 : _8092;
    assign _8106 = _2715 ? _1510 : _8104;
    assign _369 = _8106;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_slip_0 <= _1510;
        else
            g_slip_0 <= _369;
    end
    assign _2470 = _1910[4:3];
    assign _2472 = _2470 == _1738;
    assign _2468 = ~ _2446;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2465 <= _1510;
        else
            _2465 <= _2462;
    end
    assign _2458 = _452[7:7];
    assign _2457 = _452[6:6];
    assign _2456 = _452[5:5];
    assign _2455 = _452[4:4];
    assign _2454 = _452[3:3];
    assign _2453 = _452[2:2];
    assign _2452 = _452[1:1];
    assign _2451 = _452[0:0];
    assign _8114 = _374[1:1];
    assign _8115 = ~ _8114;
    assign _8110 = _1802[4:0];
    assign _8112 = _8110 == _3202;
    assign _8107 = _1802[5:5];
    assign _8109 = _8107 == _3694;
    assign _8113 = _8109 & _8112;
    assign _8116 = _8113 & _8115;
    assign _8117 = _8116 ? _1721 : _2449;
    assign _8118 = _4825 ? _8117 : _2449;
    assign _370 = _8118;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2449 <= _1746;
        else
            _2449 <= _370;
    end
    assign _2450 = _2449[5:3];
    always @* begin
        case (_2450)
        0:
            _2459 = _2451;
        1:
            _2459 = _2452;
        2:
            _2459 = _2453;
        3:
            _2459 = _2454;
        4:
            _2459 = _2455;
        5:
            _2459 = _2456;
        6:
            _2459 = _2457;
        default:
            _2459 = _2458;
        endcase
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2462 <= _1510;
        else
            _2462 <= _2459;
    end
    assign _2466 = _2462 ^ _2465;
    assign _2467 = _1911 & _2466;
    assign _2469 = _2467 & _2468;
    assign _2473 = _2469 & _2472;
    assign _2474 = _2473 & _1921;
    assign _2478 = _2474 & g_slip_0;
    assign _2479 = ~ _2478;
    assign _2618 = _2479 & _2617;
    assign _8126 = _374[1:1];
    assign _8127 = ~ _8126;
    assign _8122 = _1802[4:0];
    assign _8124 = _8122 == _3346;
    assign _8119 = _1802[5:5];
    assign _8121 = _8119 == _3694;
    assign _8125 = _8121 & _8124;
    assign _8128 = _8125 & _8127;
    assign _8129 = _8128 ? _1721 : _2443;
    assign _8130 = _4825 ? _8129 : _2443;
    assign _371 = _8130;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _2443 <= _1746;
        else
            _2443 <= _371;
    end
    assign _2444 = _2443[3:3];
    assign _2445 = _1911 & _2444;
    assign _2440 = _1910[1:1];
    assign _2446 = _2440 | _2445;
    assign _2652 = _2446 ? _2651 : _2618;
    assign _8138 = _374[1:1];
    assign _8139 = ~ _8138;
    assign _8134 = _1802[4:0];
    assign _8136 = _8134 == _3196;
    assign _8131 = _1802[5:5];
    assign _8133 = _8131 == _3694;
    assign _8137 = _8133 & _8136;
    assign _8140 = _8137 & _8139;
    assign _8141 = _8140 ? _1721 : _1910;
    assign _8142 = _4825 ? _8141 : _1910;
    assign _372 = _8142;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1910 <= _1746;
        else
            _1910 <= _372;
    end
    assign _1911 = _1910[0:0];
    assign _1921 = g_mode == _1738;
    assign _2439 = _1921 & _1911;
    assign _2653 = _2439 & _2652;
    assign _8206 = _2653 ? _8205 : _8152;
    assign _2724 = f_lane_cmd == _4796;
    assign _8208 = _2724 ? _3392 : _8206;
    assign _7985 = f_lane_cmd == _3703;
    assign _8215 = _7985 ? _8214 : _8208;
    assign _2715 = f_lane_cmd == _4797;
    assign _8222 = _2715 ? _8221 : _8215;
    assign _3533 = f_lane_cmd == _3658;
    assign _3534 = _3533 | _3444;
    assign _8224 = _3534 ? _3392 : _8222;
    assign _373 = _8224;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_mode <= _3392;
        else
            g_mode <= _373;
    end
    assign _1919 = g_mode == _1737;
    assign _1922 = _1919 | _1921;
    assign _8225 = { _1922,
                     _1850 };
    assign _374 = _8225;
    assign _8233 = _374[0:0];
    assign _8234 = ~ _8233;
    assign _8229 = _1802[4:0];
    assign _8231 = _8229 == _3196;
    assign _8226 = _1802[5:5];
    assign _8228 = _8226 == _1510;
    assign _8232 = _8228 & _8231;
    assign _8235 = _8232 & _8234;
    assign _8236 = _8235 ? _1721 : _1838;
    assign _4824 = _1705 == _4796;
    assign _4825 = _1704 & _4824;
    assign _8237 = _4825 ? _8236 : _1838;
    assign _375 = _8237;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1838 <= _1746;
        else
            _1838 <= _375;
    end
    assign _1839 = _1838[0:0];
    assign _3557 = ~ _1839;
    assign _3558 = _1849 & _3557;
    assign _3560 = _3558 & _3559;
    assign _3562 = _3560 & _3561;
    assign _3566 = _3562 & _3565;
    assign _3567 = _3566 & _2305;
    assign _3570 = _3567 & _3569;
    assign _8251 = _3570 ? _3392 : _8249;
    assign _8305 = _2306 ? _8304 : _8251;
    assign _2377 = f_lane_cmd == _4635;
    assign _8307 = _2377 ? _3392 : _8305;
    assign _7193 = f_lane_cmd == _4801;
    assign _8314 = _7193 ? _8313 : _8307;
    assign _2368 = f_lane_cmd == _3730;
    assign _8321 = _2368 ? _8320 : _8314;
    assign _3482 = _1113[90:88];
    assign _3481 = _1107[90:88];
    assign _3480 = _1101[90:88];
    assign _3479 = _507[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3479;
        1:
            f_w_tx_pin = _3480;
        2:
            f_w_tx_pin = _3481;
        default:
            f_w_tx_pin = _3482;
        endcase
    end
    assign _8238 = ~ _3476;
    assign _8239 = _1649 & _8238;
    assign _8241 = _8239 ? f_w_tx_pin : _1518;
    assign f_lane_cmd = _8241;
    assign _3574 = f_lane_cmd == _3658;
    assign _3575 = _3574 | _3444;
    assign _8323 = _3575 ? _3392 : _8321;
    assign _377 = _8323;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_mode_0 <= _3392;
        else
            g_mode_0 <= _377;
    end
    assign _1849 = g_mode_0 == _1738;
    assign _2086 = _1849 & _1839;
    assign _2306 = _2086 & _2305;
    assign _2321 = _2306 & _2320;
    assign _2326 = _2321 & _2325;
    assign _2347 = _2326 & g_data_left;
    assign _2360 = _2347 & _2359;
    assign g_rx_push_0 = _2360 & _2365;
    assign _2372 = g_rx_push_0 & _2371;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            g_push_r_0 <= _1510;
        else
            g_push_r_0 <= _2372;
    end
    assign _2424 = g_push_r_0 | _2423;
    assign _4361 = _2424 & _4360;
    assign _6124 = _4361 | _4401;
    assign _8325 = _4499 == _4623;
    assign _8326 = _8325 ? _1721 : _1652;
    assign _8327 = _4497 ? _8326 : _1652;
    assign _378 = _8327;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1652 <= _1746;
        else
            _1652 <= _378;
    end
    assign _4362 = _1652[3:3];
    assign _6125 = _4362 & _6124;
    assign _379 = _6125;
    assign _5343 = _379 | _5342;
    assign _5345 = _5343 & _5344;
    assign _8328 = _5345 ^ _6918;
    assign _8334 = _8328 ? _8333 : _380;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8337 <= _3095;
        else
            _8337 <= _8334;
    end
    assign _380 = _8337;
    assign f_tx_empty = _380 == _3095;
    assign _8354 = ~ f_tx_empty;
    assign _4552 = _4530 == _1738;
    assign _4550 = _4530 == _1737;
    assign _4553 = _4550 | _4552;
    assign _2787 = _1113[102:100];
    assign _2786 = _1107[102:100];
    assign _2785 = _1101[102:100];
    assign _2784 = _507[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2784;
        1:
            f_w_rx_pin = _2785;
        2:
            f_w_rx_pin = _2786;
        default:
            f_w_rx_pin = _2787;
        endcase
    end
    assign _4545 = f_w_rx_pin[1:0];
    assign _4547 = _4545 == _3410;
    assign _3475 = _1113[87:87];
    assign _3474 = _1107[87:87];
    assign _3473 = _1101[87:87];
    assign _3472 = _507[87:87];
    always @* begin
        case (f_winner)
        0:
            _3476 = _3472;
        1:
            _3476 = _3473;
        2:
            _3476 = _3474;
        default:
            _3476 = _3475;
        endcase
    end
    assign _4543 = ~ _3476;
    assign _2794 = _1113[97:96];
    assign _2793 = _1107[97:96];
    assign _2792 = _1101[97:96];
    assign _2791 = _507[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2791;
        1:
            f_w_rx_op = _2792;
        2:
            f_w_rx_op = _2793;
        default:
            f_w_rx_op = _2794;
        endcase
    end
    assign _4541 = f_w_rx_op == _3392;
    assign _8344 = _1721[3:0];
    assign _8343 = _1721[7:6];
    assign _8345 = { _8343,
                     _8344 };
    assign _3049 = ~ _442;
    assign _381 = _3049;
    assign _8341 = ~ _381;
    assign _8339 = _1802 == _4844;
    assign _8340 = _3633 & _8339;
    assign _8342 = _8340 & _8341;
    assign _8346 = _8342 ? _8345 : _1988;
    assign _382 = _8346;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1988 <= _3095;
        else
            _1988 <= _382;
    end
    assign _2783 = _1988[5:5];
    assign _4539 = _2783 & _1649;
    assign _4542 = _4539 & _4541;
    assign _4544 = _4542 & _4543;
    assign _4548 = _4544 & _4547;
    assign f_tb_load = _4548 & _4553;
    assign _8353 = ~ f_tb_load;
    assign _8355 = _8353 & _8354;
    assign _8357 = _8355 & f_tx_head_mark;
    assign _8350 = f_a_tx_op == _1738;
    assign _4531 = _578[28:27];
    assign _4529 = _1113[95:94];
    assign _4528 = _1107[95:94];
    assign _4527 = _1101[95:94];
    assign _4526 = _507[95:94];
    always @* begin
        case (f_winner)
        0:
            _4530 = _4526;
        1:
            _4530 = _4527;
        2:
            _4530 = _4528;
        default:
            _4530 = _4529;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4531 : _4530;
    assign _8348 = f_a_tx_op == _1737;
    assign _8351 = _8348 | _8350;
    assign _8352 = f_act_en & _8351;
    assign _8358 = _8352 ? _8357 : f_tx_last;
    assign _383 = _8358;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tx_last <= _1510;
        else
            f_tx_last <= _383;
    end
    assign _1235 = _1101[62:62];
    assign _1234 = _1232 == _3647;
    assign _1236 = _1234 & _1235;
    assign _1237 = _1236 & f_tx_last;
    assign _1238 = ~ _1237;
    assign _1232 = _1101[61:58];
    always @* begin
        case (_1232)
        0:
            _1239 = _1238;
        1:
            _1239 = _913;
        2:
            _1239 = _917;
        3:
            _1239 = _921;
        4:
            _1239 = f_tx_empty;
        5:
            _1239 = _925;
        6:
            _1239 = f_flag6;
        7:
            _1239 = f_match_a;
        8:
            _1239 = _985;
        9:
            _1239 = _988;
        10:
            _1239 = _991;
        11:
            _1239 = _994;
        12:
            _1239 = _999;
        13:
            _1239 = f_flag13;
        14:
            _1239 = _1025;
        default:
            _1239 = f_flag15;
        endcase
    end
    assign _1240 = _1239 ^ _1235;
    assign _1227 = _1101[57:42];
    assign _1229 = _1227 == _1507;
    assign _1217 = _396[105:90];
    assign _1216 = _502[105:90];
    assign _1214 = f_beat == _4635;
    assign _1215 = f_in_fetch & _1214;
    assign _1218 = _1215 ? _1217 : _1216;
    assign _1219 = { gnd,
                     _1218 };
    assign _1220 = _1219 + _1202;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1223 <= _1587;
        else
            _1223 <= _1220;
    end
    assign _1224 = _1223 < _1149;
    assign _1225 = ~ _1224;
    assign _1209 = _1101[41:26];
    assign _1211 = _1209 == _1632;
    assign _1202 = { _1566,
                     _1201 };
    assign _1154 = _396[89:74];
    assign _1153 = _502[89:74];
    assign _1151 = f_beat == _4635;
    assign _1152 = f_in_fetch & _1151;
    assign _1155 = _1152 ? _1154 : _1153;
    assign _1156 = { gnd,
                     _1155 };
    assign _1203 = _1156 + _1202;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1206 <= _1587;
        else
            _1206 <= _1203;
    end
    assign gnd = 1'b0;
    assign _1149 = { gnd,
                     _1146 };
    assign _1207 = _1149 < _1206;
    assign _1208 = ~ _1207;
    assign _1212 = _1208 | _1211;
    assign _1226 = _1212 & _1225;
    assign _8388 = { _1525,
                     _8387 };
    assign _8381 = f_pre_fix & f_tick;
    assign _8382 = { _8520,
                     _8381 };
    assign _8378 = _543 + _8517;
    assign _8374 = _543 == _1507;
    assign _8375 = ~ _8374;
    assign _8376 = f_tick & _8375;
    assign _8379 = _8376 ? _8378 : _543;
    assign _8371 = f_ent_rst[2:2];
    assign _8372 = f_pre_fix & _8371;
    assign _8383 = _8372 ? _8382 : _8379;
    assign _8366 = f_a_rst[2:2];
    assign _8367 = f_act_en & _8366;
    assign _8389 = _8367 ? _8388 : _8383;
    assign _8391 = f_start_ok ? _1632 : _8389;
    assign _384 = _8391;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _543 <= _1632;
        else
            _543 <= _384;
    end
    assign _1486 = _1456[0:0];
    assign _1488 = _1486 ? _861 : _1518;
    assign _1483 = _1456[1:1];
    assign _1485 = _1483 ? _828 : _1518;
    assign _1489 = _1485 < _1488;
    assign _1490 = _1489 ? _1488 : _1485;
    assign _1478 = _1456[2:2];
    assign _1480 = _1478 ? _793 : _1518;
    assign _1475 = _1456[3:3];
    assign _1477 = _1475 ? _760 : _1518;
    assign _1481 = _1477 < _1480;
    assign _1482 = _1481 ? _1480 : _1477;
    assign _1491 = _1482 < _1490;
    assign _1492 = _1491 ? _1490 : _1482;
    assign _1468 = _1456[4:4];
    assign _1470 = _1468 ? _723 : _1518;
    assign _1465 = _1456[5:5];
    assign _1467 = _1465 ? _690 : _1518;
    assign _1471 = _1467 < _1470;
    assign _1472 = _1471 ? _1470 : _1467;
    assign _1460 = _1456[6:6];
    assign _1462 = _1460 ? _655 : _1518;
    assign _1455 = _396[39:32];
    assign _1454 = _496[39:32];
    assign _1452 = f_beat == _3658;
    assign _1453 = f_in_fetch & _1452;
    assign _1456 = _1453 ? _1455 : _1454;
    assign _1457 = _1456[7:7];
    assign _1459 = _1457 ? _622 : _1518;
    assign _1463 = _1459 < _1462;
    assign _1464 = _1463 ? _1462 : _1459;
    assign _1473 = _1464 < _1472;
    assign _1474 = _1473 ? _1472 : _1464;
    assign _1493 = _1474 < _1492;
    assign _1494 = _1493 ? _1492 : _1474;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_adjage3 <= _1518;
        else
            f_adjage3 <= _1494;
    end
    assign _1350 = _1320[0:0];
    assign _1352 = _1350 ? _861 : _1518;
    assign _1347 = _1320[1:1];
    assign _1349 = _1347 ? _828 : _1518;
    assign _1353 = _1349 < _1352;
    assign _1354 = _1353 ? _1352 : _1349;
    assign _1342 = _1320[2:2];
    assign _1344 = _1342 ? _793 : _1518;
    assign _1339 = _1320[3:3];
    assign _1341 = _1339 ? _760 : _1518;
    assign _1345 = _1341 < _1344;
    assign _1346 = _1345 ? _1344 : _1341;
    assign _1355 = _1346 < _1354;
    assign _1356 = _1355 ? _1354 : _1346;
    assign _1332 = _1320[4:4];
    assign _1334 = _1332 ? _723 : _1518;
    assign _1329 = _1320[5:5];
    assign _1331 = _1329 ? _690 : _1518;
    assign _1335 = _1331 < _1334;
    assign _1336 = _1335 ? _1334 : _1331;
    assign _1324 = _1320[6:6];
    assign _1326 = _1324 ? _655 : _1518;
    assign _1319 = _396[55:48];
    assign _8394 = f_beat == _4801;
    assign _8395 = _8394 ? _396 : _499;
    assign _8392 = _440 == _1737;
    assign _8396 = _8392 ? _8395 : _499;
    assign _385 = _8396;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _499 <= _495;
        else
            _499 <= _385;
    end
    assign _1318 = _499[55:48];
    assign _1316 = f_beat == _4801;
    assign _1317 = f_in_fetch & _1316;
    assign _1320 = _1317 ? _1319 : _1318;
    assign _1321 = _1320[7:7];
    assign _1323 = _1321 ? _622 : _1518;
    assign _1327 = _1323 < _1326;
    assign _1328 = _1327 ? _1326 : _1323;
    assign _1337 = _1328 < _1336;
    assign _1338 = _1337 ? _1336 : _1328;
    assign _1357 = _1338 < _1356;
    assign _1358 = _1357 ? _1356 : _1338;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_adjage2 <= _1518;
        else
            f_adjage2 <= _1358;
    end
    assign _1193 = _1163[0:0];
    assign _1195 = _1193 ? _861 : _1518;
    assign _1190 = _1163[1:1];
    assign _1192 = _1190 ? _828 : _1518;
    assign _1196 = _1192 < _1195;
    assign _1197 = _1196 ? _1195 : _1192;
    assign _1185 = _1163[2:2];
    assign _1187 = _1185 ? _793 : _1518;
    assign _1182 = _1163[3:3];
    assign _1184 = _1182 ? _760 : _1518;
    assign _1188 = _1184 < _1187;
    assign _1189 = _1188 ? _1187 : _1184;
    assign _1198 = _1189 < _1197;
    assign _1199 = _1198 ? _1197 : _1189;
    assign _1175 = _1163[4:4];
    assign _1177 = _1175 ? _723 : _1518;
    assign _1172 = _1163[5:5];
    assign _1174 = _1172 ? _690 : _1518;
    assign _1178 = _1174 < _1177;
    assign _1179 = _1178 ? _1177 : _1174;
    assign _1167 = _1163[6:6];
    assign _1169 = _1167 ? _655 : _1518;
    assign _1162 = _396[71:64];
    assign _8399 = f_beat == _4635;
    assign _8400 = _8399 ? _396 : _502;
    assign _8397 = _440 == _1737;
    assign _8401 = _8397 ? _8400 : _502;
    assign _386 = _8401;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _502 <= _495;
        else
            _502 <= _386;
    end
    assign _1161 = _502[71:64];
    assign _1159 = f_beat == _4635;
    assign _1160 = f_in_fetch & _1159;
    assign _1163 = _1160 ? _1162 : _1161;
    assign _1164 = _1163[7:7];
    assign _1166 = _1164 ? _622 : _1518;
    assign _1170 = _1166 < _1169;
    assign _1171 = _1170 ? _1169 : _1166;
    assign _1180 = _1171 < _1179;
    assign _1181 = _1180 ? _1179 : _1171;
    assign _1200 = _1181 < _1199;
    assign _1201 = _1200 ? _1199 : _1181;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_adjage1 <= _1518;
        else
            f_adjage1 <= _1201;
    end
    assign _859 = { _3392,
                    f_tick };
    assign _856 = { _3392,
                    f_tick };
    assign _853 = f_tage0 + _3730;
    assign _8403 = _440 == _1738;
    assign _8405 = _8403 ? _1518 : f_tage0;
    assign _8402 = _440 == _1737;
    assign _8406 = _8402 ? _860 : _8405;
    assign _387 = _8406;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage0 <= _1518;
        else
            f_tage0 <= _387;
    end
    assign _848 = f_tage0 == _3703;
    assign _849 = ~ _848;
    assign _843 = f_changed[0:0];
    assign _850 = _843 & _849;
    assign _851 = _850 & f_tick;
    assign _854 = _851 ? _853 : f_tage0;
    assign _840 = f_changed[0:0];
    assign _841 = ~ _840;
    assign _839 = f_chg_now[0:0];
    assign _842 = _839 & _841;
    assign _857 = _842 ? _856 : _854;
    assign _836 = f_changed[0:0];
    assign _835 = f_chg_now[0:0];
    assign _837 = _835 | _836;
    assign _838 = f_pre_fix & _837;
    assign _860 = _838 ? _859 : _857;
    assign _832 = f_changed_all[0:0];
    assign _833 = f_in_fetch & _832;
    assign _861 = _833 ? _860 : _1518;
    assign _830 = _567[0:0];
    assign _862 = _830 ? _861 : _1518;
    assign _826 = { _3392,
                    f_tick };
    assign _823 = { _3392,
                    f_tick };
    assign _820 = f_tage1 + _3730;
    assign _8408 = _440 == _1738;
    assign _8410 = _8408 ? _1518 : f_tage1;
    assign _8407 = _440 == _1737;
    assign _8411 = _8407 ? _827 : _8410;
    assign _388 = _8411;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage1 <= _1518;
        else
            f_tage1 <= _388;
    end
    assign _815 = f_tage1 == _3703;
    assign _816 = ~ _815;
    assign _810 = f_changed[1:1];
    assign _817 = _810 & _816;
    assign _818 = _817 & f_tick;
    assign _821 = _818 ? _820 : f_tage1;
    assign _807 = f_changed[1:1];
    assign _808 = ~ _807;
    assign _806 = f_chg_now[1:1];
    assign _809 = _806 & _808;
    assign _824 = _809 ? _823 : _821;
    assign _803 = f_changed[1:1];
    assign _802 = f_chg_now[1:1];
    assign _804 = _802 | _803;
    assign _805 = f_pre_fix & _804;
    assign _827 = _805 ? _826 : _824;
    assign _799 = f_changed_all[1:1];
    assign _800 = f_in_fetch & _799;
    assign _828 = _800 ? _827 : _1518;
    assign _797 = _567[1:1];
    assign _829 = _797 ? _828 : _1518;
    assign _863 = _829 < _862;
    assign _864 = _863 ? _862 : _829;
    assign _791 = { _3392,
                    f_tick };
    assign _788 = { _3392,
                    f_tick };
    assign _785 = f_tage2 + _3730;
    assign _8413 = _440 == _1738;
    assign _8415 = _8413 ? _1518 : f_tage2;
    assign _8412 = _440 == _1737;
    assign _8416 = _8412 ? _792 : _8415;
    assign _389 = _8416;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage2 <= _1518;
        else
            f_tage2 <= _389;
    end
    assign _780 = f_tage2 == _3703;
    assign _781 = ~ _780;
    assign _775 = f_changed[2:2];
    assign _782 = _775 & _781;
    assign _783 = _782 & f_tick;
    assign _786 = _783 ? _785 : f_tage2;
    assign _772 = f_changed[2:2];
    assign _773 = ~ _772;
    assign _771 = f_chg_now[2:2];
    assign _774 = _771 & _773;
    assign _789 = _774 ? _788 : _786;
    assign _768 = f_changed[2:2];
    assign _767 = f_chg_now[2:2];
    assign _769 = _767 | _768;
    assign _770 = f_pre_fix & _769;
    assign _792 = _770 ? _791 : _789;
    assign _764 = f_changed_all[2:2];
    assign _765 = f_in_fetch & _764;
    assign _793 = _765 ? _792 : _1518;
    assign _762 = _567[2:2];
    assign _794 = _762 ? _793 : _1518;
    assign _758 = { _3392,
                    f_tick };
    assign _755 = { _3392,
                    f_tick };
    assign _752 = f_tage3 + _3730;
    assign _8418 = _440 == _1738;
    assign _8420 = _8418 ? _1518 : f_tage3;
    assign _8417 = _440 == _1737;
    assign _8421 = _8417 ? _759 : _8420;
    assign _390 = _8421;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage3 <= _1518;
        else
            f_tage3 <= _390;
    end
    assign _747 = f_tage3 == _3703;
    assign _748 = ~ _747;
    assign _742 = f_changed[3:3];
    assign _749 = _742 & _748;
    assign _750 = _749 & f_tick;
    assign _753 = _750 ? _752 : f_tage3;
    assign _739 = f_changed[3:3];
    assign _740 = ~ _739;
    assign _738 = f_chg_now[3:3];
    assign _741 = _738 & _740;
    assign _756 = _741 ? _755 : _753;
    assign _735 = f_changed[3:3];
    assign _734 = f_chg_now[3:3];
    assign _736 = _734 | _735;
    assign _737 = f_pre_fix & _736;
    assign _759 = _737 ? _758 : _756;
    assign _731 = f_changed_all[3:3];
    assign _732 = f_in_fetch & _731;
    assign _760 = _732 ? _759 : _1518;
    assign _729 = _567[3:3];
    assign _761 = _729 ? _760 : _1518;
    assign _795 = _761 < _794;
    assign _796 = _795 ? _794 : _761;
    assign _865 = _796 < _864;
    assign _866 = _865 ? _864 : _796;
    assign _721 = { _3392,
                    f_tick };
    assign _718 = { _3392,
                    f_tick };
    assign _715 = f_tage4 + _3730;
    assign _8423 = _440 == _1738;
    assign _8425 = _8423 ? _1518 : f_tage4;
    assign _8422 = _440 == _1737;
    assign _8426 = _8422 ? _722 : _8425;
    assign _391 = _8426;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage4 <= _1518;
        else
            f_tage4 <= _391;
    end
    assign _710 = f_tage4 == _3703;
    assign _711 = ~ _710;
    assign _705 = f_changed[4:4];
    assign _712 = _705 & _711;
    assign _713 = _712 & f_tick;
    assign _716 = _713 ? _715 : f_tage4;
    assign _702 = f_changed[4:4];
    assign _703 = ~ _702;
    assign _701 = f_chg_now[4:4];
    assign _704 = _701 & _703;
    assign _719 = _704 ? _718 : _716;
    assign _698 = f_changed[4:4];
    assign _697 = f_chg_now[4:4];
    assign _699 = _697 | _698;
    assign _700 = f_pre_fix & _699;
    assign _722 = _700 ? _721 : _719;
    assign _694 = f_changed_all[4:4];
    assign _695 = f_in_fetch & _694;
    assign _723 = _695 ? _722 : _1518;
    assign _692 = _567[4:4];
    assign _724 = _692 ? _723 : _1518;
    assign _688 = { _3392,
                    f_tick };
    assign _685 = { _3392,
                    f_tick };
    assign _682 = f_tage5 + _3730;
    assign _8428 = _440 == _1738;
    assign _8430 = _8428 ? _1518 : f_tage5;
    assign _8427 = _440 == _1737;
    assign _8431 = _8427 ? _689 : _8430;
    assign _392 = _8431;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage5 <= _1518;
        else
            f_tage5 <= _392;
    end
    assign _677 = f_tage5 == _3703;
    assign _678 = ~ _677;
    assign _672 = f_changed[5:5];
    assign _679 = _672 & _678;
    assign _680 = _679 & f_tick;
    assign _683 = _680 ? _682 : f_tage5;
    assign _669 = f_changed[5:5];
    assign _670 = ~ _669;
    assign _668 = f_chg_now[5:5];
    assign _671 = _668 & _670;
    assign _686 = _671 ? _685 : _683;
    assign _665 = f_changed[5:5];
    assign _664 = f_chg_now[5:5];
    assign _666 = _664 | _665;
    assign _667 = f_pre_fix & _666;
    assign _689 = _667 ? _688 : _686;
    assign _661 = f_changed_all[5:5];
    assign _662 = f_in_fetch & _661;
    assign _690 = _662 ? _689 : _1518;
    assign _659 = _567[5:5];
    assign _691 = _659 ? _690 : _1518;
    assign _725 = _691 < _724;
    assign _726 = _725 ? _724 : _691;
    assign _653 = { _3392,
                    f_tick };
    assign _650 = { _3392,
                    f_tick };
    assign _647 = f_tage6 + _3730;
    assign _8433 = _440 == _1738;
    assign _8435 = _8433 ? _1518 : f_tage6;
    assign _8432 = _440 == _1737;
    assign _8436 = _8432 ? _654 : _8435;
    assign _393 = _8436;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage6 <= _1518;
        else
            f_tage6 <= _393;
    end
    assign _642 = f_tage6 == _3703;
    assign _643 = ~ _642;
    assign _637 = f_changed[6:6];
    assign _644 = _637 & _643;
    assign _645 = _644 & f_tick;
    assign _648 = _645 ? _647 : f_tage6;
    assign _634 = f_changed[6:6];
    assign _635 = ~ _634;
    assign _633 = f_chg_now[6:6];
    assign _636 = _633 & _635;
    assign _651 = _636 ? _650 : _648;
    assign _630 = f_changed[6:6];
    assign _629 = f_chg_now[6:6];
    assign _631 = _629 | _630;
    assign _632 = f_pre_fix & _631;
    assign _654 = _632 ? _653 : _651;
    assign _626 = f_changed_all[6:6];
    assign _627 = f_in_fetch & _626;
    assign _655 = _627 ? _654 : _1518;
    assign _624 = _567[6:6];
    assign _656 = _624 ? _655 : _1518;
    assign _620 = { _3392,
                    f_tick };
    assign _617 = { _3392,
                    f_tick };
    assign _614 = f_tage7 + _3730;
    assign _8438 = _440 == _1738;
    assign _8440 = _8438 ? _1518 : f_tage7;
    assign _8437 = _440 == _1737;
    assign _8441 = _8437 ? _621 : _8440;
    assign _394 = _8441;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_tage7 <= _1518;
        else
            f_tage7 <= _394;
    end
    assign _597 = f_tage7 == _3703;
    assign _598 = ~ _597;
    assign _592 = f_changed[7:7];
    assign _599 = _592 & _598;
    assign _612 = _599 & f_tick;
    assign _615 = _612 ? _614 : f_tage7;
    assign _589 = f_changed[7:7];
    assign _590 = ~ _589;
    assign _588 = f_chg_now[7:7];
    assign _591 = _588 & _590;
    assign _618 = _591 ? _617 : _615;
    assign _585 = f_changed[7:7];
    assign _584 = f_chg_now[7:7];
    assign _586 = _584 | _585;
    assign _587 = f_pre_fix & _586;
    assign _621 = _587 ? _620 : _618;
    assign _570 = f_changed_all[7:7];
    assign _571 = f_in_fetch & _570;
    assign _622 = _571 ? _621 : _1518;
    assign _566 = _396[87:80];
    assign _396 = ram_rec_rdata;
    assign _8444 = f_beat == _3730;
    assign _8445 = _8444 ? _396 : _505;
    assign _8442 = _440 == _1737;
    assign _8446 = _8442 ? _8445 : _505;
    assign _397 = _8446;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _505 <= _495;
        else
            _505 <= _397;
    end
    assign _565 = _505[87:80];
    assign _563 = f_beat == _3730;
    assign _564 = f_in_fetch & _563;
    assign _567 = _564 ? _566 : _565;
    assign _568 = _567[7:7];
    assign _623 = _568 ? _622 : _1518;
    assign _657 = _623 < _656;
    assign _658 = _657 ? _656 : _623;
    assign _727 = _658 < _726;
    assign _728 = _727 ? _726 : _658;
    assign _867 = _728 < _866;
    assign _868 = _867 ? _866 : _728;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_adjage0 <= _1518;
        else
            f_adjage0 <= _868;
    end
    always @* begin
        case (f_winner)
        0:
            _8385 = f_adjage0;
        1:
            _8385 = f_adjage1;
        2:
            _8385 = f_adjage2;
        default:
            _8385 = f_adjage3;
        endcase
    end
    assign _8387 = f_entry_now ? _1518 : _8385;
    assign _8472 = { _1525,
                     _8387 };
    assign _8468 = f_pre_fix & f_tick;
    assign _8469 = { _8520,
                     _8468 };
    assign _8465 = _540 + _8517;
    assign _8461 = _540 == _1507;
    assign _8462 = ~ _8461;
    assign _609 = 9'b111111111;
    assign _610 = _602 == _609;
    assign _606 = _602[5:0];
    assign _608 = _606 == _5962;
    assign _8447 = 9'b000000001;
    assign _8448 = _602 + _8447;
    assign _8450 = f_start_ok ? _5534 : _8448;
    assign _398 = _8450;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _602 <= _5534;
        else
            _602 <= _398;
    end
    assign _603 = _602[2:0];
    assign _605 = _603 == _3703;
    always @* begin
        case (_579)
        0:
            f_tick = vdd;
        1:
            f_tick = _605;
        2:
            f_tick = _608;
        default:
            f_tick = _610;
        endcase
    end
    assign _8463 = f_tick & _8462;
    assign _8466 = _8463 ? _8465 : _540;
    assign _8452 = _1649 ? _8363 : _1518;
    assign _8453 = f_in_eval ? _8452 : f_ent_rst;
    assign _8455 = f_start_ok ? _3703 : _8453;
    assign _399 = _8455;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_ent_rst <= _1518;
        else
            f_ent_rst <= _399;
    end
    assign _8458 = f_ent_rst[1:1];
    assign _579 = _578[63:62];
    assign _581 = _579 == _3392;
    assign _582 = ~ _581;
    assign _576 = f_beat == _4635;
    assign _573 = _482[4:4];
    assign _574 = _573 & f_in_fetch;
    assign _577 = _574 & _576;
    assign f_pre_fix = _577 & _582;
    assign _8459 = f_pre_fix & _8458;
    assign _8470 = _8459 ? _8469 : _8466;
    assign _8456 = f_a_rst[1:1];
    assign _8457 = f_act_en & _8456;
    assign _8473 = _8457 ? _8472 : _8470;
    assign _8475 = f_start_ok ? _1632 : _8473;
    assign _400 = _8475;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _540 <= _1632;
        else
            _540 <= _400;
    end
    assign _1145 = _1101[25:24];
    always @* begin
        case (_1145)
        0:
            _1146 = f_clk0;
        1:
            _1146 = _540;
        2:
            _1146 = _543;
        default:
            _1146 = _543;
        endcase
    end
    assign _1148 = _1146 == _1507;
    assign _1230 = _1148 ? _1229 : _1226;
    assign _523 = { f_in_eval,
                    f_in_eval };
    assign _524 = { _523,
                    _523 };
    assign _525 = { _524,
                    _524 };
    assign _1113 = f_rec[511:400];
    assign f_chgmask3 = _1113[23:16];
    assign _1107 = f_rec[399:288];
    assign f_chgmask2 = _1107[23:16];
    assign f_chgmask0 = _507[23:16];
    always @* begin
        case (f_winner)
        0:
            _8494 = f_chgmask0;
        1:
            _8494 = f_chgmask1;
        2:
            _8494 = f_chgmask2;
        default:
            _8494 = f_chgmask3;
        endcase
    end
    assign _8495 = _1649 ? _8494 : _1746;
    assign _8496 = ~ _8495;
    assign f_watch = _578[57:50];
    assign _8491 = ~ f_watch;
    assign _8492 = f_changed_all & _8491;
    assign _8497 = _8492 & _8496;
    assign _8485 = 8'b11111101;
    assign _8486 = _1721 & _8485;
    assign _8481 = _1802[3:0];
    assign _8483 = _8481 == _4964;
    assign _8478 = _1802[4:4];
    assign _8479 = ~ _8478;
    assign _8476 = _1802[5:5];
    assign _8477 = _3637 & _8476;
    assign _8480 = _8477 & _8479;
    assign _8484 = _8480 & _8483;
    assign _8487 = _8484 ? _8486 : _482;
    assign _401 = _8487;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _482 <= _1746;
        else
            _482 <= _401;
    end
    assign _8488 = _482[0:0];
    assign _8489 = f_in_eval & _8488;
    assign _8498 = _8489 ? _8497 : _1746;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8501 <= _1746;
        else
            _8501 <= _8498;
    end
    assign f_kept = _8501;
    assign _526 = f_kept & _525;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _458 <= _1746;
        else
            _458 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _458;
    assign _8503 = _440 == _1738;
    assign _8505 = _8503 ? _1746 : f_changed;
    assign _8502 = _440 == _1737;
    assign _8506 = _8502 ? f_changed_all : _8505;
    assign _8508 = f_start_ok ? _1746 : _8506;
    assign _403 = _8508;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_changed <= _1746;
        else
            f_changed <= _403;
    end
    assign _522 = f_changed | f_chg_now;
    assign f_changed_all = _522 | _526;
    assign _1139 = f_changed_all & f_chgmask1;
    assign _1141 = _1139 == _1746;
    assign _1142 = ~ _1141;
    assign f_chgmask1 = _1101[23:16];
    assign _1138 = f_chgmask1 == _1746;
    assign _1143 = _1138 | _1142;
    assign _1132 = _1101[7:0];
    assign _1130 = _1101[15:8];
    assign _405 = pins_in;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _452 <= _1746;
        else
            _452 <= _405;
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_pins_s <= _1746;
        else
            f_pins_s <= _452;
    end
    assign _1131 = f_pins_s ^ _1130;
    assign _1133 = _1131 & _1132;
    assign _1135 = _1133 == _1746;
    assign _1101 = f_rec[287:176];
    assign f_valid1 = _1101[111:111];
    assign _1136 = f_valid1 & _1135;
    assign _1144 = _1136 & _1143;
    assign _1231 = _1144 & _1230;
    assign _1241 = _1231 & _1240;
    assign _1280 = _1241 & _1279;
    assign _1281 = f_in_eval & _1280;
    assign _1285 = _1281 & _1284;
    assign f_fire1 = _1285 & _1128;
    assign _1448 = f_fire1 ? _1737 : _1446;
    assign f_winner = f_fire0 ? _3392 : _1448;
    always @* begin
        case (f_winner)
        0:
            _8363 = _8359;
        1:
            _8363 = _8360;
        2:
            _8363 = _8361;
        default:
            _8363 = _8362;
        endcase
    end
    assign f_a_rst = f_entry_now ? _8364 : _8363;
    assign _8509 = f_a_rst[0:0];
    assign _3446 = f_beat == _3658;
    assign f_in_fetch = _440 == _1737;
    assign f_entry_now = f_in_fetch & _3446;
    assign f_act_en = f_entry_now | _1649;
    assign _8510 = f_act_en & _8509;
    assign _8526 = _8510 ? _8525 : _8523;
    assign _8528 = f_start_ok ? _1632 : _8526;
    assign _406 = _8528;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_clk0 <= _1632;
        else
            f_clk0 <= _406;
    end
    assign _3059 = _578[33:32];
    always @* begin
        case (_3059)
        0:
            _3060 = f_clk0;
        1:
            _3060 = _540;
        2:
            _3060 = _543;
        default:
            _3060 = _543;
        endcase
    end
    assign _3058 = _578[49:34];
    assign _3061 = _3058 < _3060;
    assign _578 = f_rec[63:0];
    assign _3056 = _578[31:31];
    assign _3054 = ~ _1649;
    assign _3055 = f_in_eval & _3054;
    assign _3057 = _3055 & _3056;
    assign _3062 = _3057 & _3061;
    assign _3067 = _3062 & _3066;
    assign _3089 = _3067 | f_unexp_now;
    assign f_viol_now = _3089 | f_amb_now;
    assign _8534 = f_viol_now ? _8533 : f_beat;
    assign _8537 = _1649 ? _8536 : _8534;
    assign _8530 = _440 == _1738;
    assign _8538 = _8530 ? _8537 : f_beat;
    assign _8529 = _440 == _1737;
    assign _8541 = _8529 ? _8540 : _8538;
    assign _8543 = f_start_ok ? _1518 : _8541;
    assign _407 = _8543;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_beat <= _1518;
        else
            f_beat <= _407;
    end
    assign _8546 = f_beat == _3658;
    assign _8547 = _8546 ? _396 : _496;
    assign _8544 = _440 == _1737;
    assign _8548 = _8544 ? _8547 : _496;
    assign _408 = _8548;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _496 <= _495;
        else
            _496 <= _408;
    end
    assign f_rec = { _496,
                     _499,
                     _502,
                     _505 };
    assign _507 = f_rec[175:64];
    assign f_valid0 = _507[111:111];
    assign _515 = f_valid0 & _514;
    assign _533 = _515 & _532;
    assign _898 = _533 & _897;
    assign _1039 = _898 & _1038;
    assign _1086 = _1039 & _1085;
    assign f_in_eval = _440 == _1738;
    assign _1087 = f_in_eval & _1086;
    assign _1096 = _1087 & _1095;
    assign f_fire0 = _1096 & _1128;
    assign _1538 = f_fire0 | f_fire1;
    assign _1539 = _1538 | f_fire2;
    assign _1649 = _1539 | f_fire3;
    assign _8572 = _1649 ? _8571 : _8569;
    assign _8557 = _440 == _3410;
    assign _8559 = _8557 ? _3392 : _440;
    assign _8555 = _440 == _1738;
    assign _8573 = _8555 ? _8572 : _8559;
    assign _8554 = _440 == _1737;
    assign _8576 = _8554 ? _8575 : _8573;
    assign _8551 = _1721[1:1];
    assign _8550 = _4499 == _3647;
    assign _8552 = _8550 ? _8551 : _1510;
    assign _8553 = _4497 ? _8552 : _1510;
    assign _409 = _8553;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3444 <= _1510;
        else
            _3444 <= _409;
    end
    assign _8578 = _3444 ? _3392 : _8576;
    assign _8580 = f_start_ok ? _1737 : _8578;
    assign _410 = _8580;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _440 <= _3392;
        else
            _440 <= _410;
    end
    assign _442 = _440 == _3392;
    assign _8583 = _1721[4:4];
    assign _8582 = _4499 == _3647;
    assign _8584 = _8582 ? _8583 : _1510;
    assign _8585 = _4497 ? _8584 : _1510;
    assign _411 = _8585;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _5039 <= _1510;
        else
            _5039 <= _411;
    end
    assign _5040 = _5039 & _442;
    assign _5042 = _5040 & _5041;
    assign _8587 = _5042 ? _3694 : f_sweeping;
    assign _8600 = f_sweeping ? _8599 : _8587;
    assign _412 = _8600;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_sweeping <= _1510;
        else
            f_sweeping <= _412;
    end
    assign _8614 = f_sweeping ? _8613 : _8606;
    assign _413 = _8614;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            f_image_valid <= _1510;
        else
            f_image_valid <= _413;
    end
    assign _8617 = _1721[0:0];
    assign _4499 = _1802[3:0];
    assign _8616 = _4499 == _3647;
    assign _8618 = _8616 ? _8617 : _1510;
    assign _4495 = _1802[4:4];
    assign _4496 = ~ _4495;
    assign _4492 = _1802[5:5];
    assign _4493 = ~ _4492;
    assign _3632 = _1705 == _1518;
    assign _1703 = ~ _1702;
    assign _1698 = _1692 & _1697;
    assign _1704 = _1698 & _1703;
    assign _3633 = _1704 & _3632;
    assign _3637 = _3633 & _3636;
    assign _4494 = _3637 & _4493;
    assign _4497 = _4494 & _4496;
    assign _8619 = _4497 ? _8618 : _1510;
    assign _414 = _8619;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _3421 <= _1510;
        else
            _3421 <= _414;
    end
    assign _3425 = _3421 & f_image_valid;
    assign _3437 = _3425 & _3436;
    assign f_start_ok = _3437 & _3440;
    assign _8629 = f_start_ok ? _1510 : _8627;
    assign _415 = _8629;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8625 <= _1510;
        else
            _8625 <= _415;
    end
    assign _416 = _8625;
    assign _8696 = { _416,
                     _1518,
                     _150 };
    assign _8692 = 16'b0000000001001010;
    assign _8693 = _1802 == _8692;
    assign _8697 = _8693 ? _8696 : _1746;
    assign _8691 = _1802 == _4844;
    assign _8702 = _8691 ? _8701 : _8697;
    assign _8689 = _1802 == _4842;
    assign _8703 = _8689 ? _1980 : _8702;
    assign _8648 = _1802[15:3];
    assign _8650 = { _8648,
                     _1518 };
    assign _8647 = _1802 + _8517;
    assign _8642 = _1802[2:0];
    assign _8644 = _8642 == _4797;
    assign _8641 = _1705 == _4801;
    assign _8645 = _8641 & _8644;
    assign _8651 = _8645 ? _8650 : _8647;
    assign _8637 = _1802[15:8];
    assign _8638 = { _8637,
                     _1721 };
    assign _8634 = _1802[7:0];
    assign _8635 = { _1721,
                     _8634 };
    assign _8633 = _1695 == _1737;
    assign _8636 = _8633 ? _8635 : _1802;
    assign _8631 = _1695 == _1738;
    assign _8639 = _8631 ? _8638 : _8636;
    assign _8652 = _1697 ? _8651 : _8639;
    assign _8653 = _1692 ? _8652 : _1802;
    assign _417 = _8653;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1802 <= _1632;
        else
            _1802 <= _417;
    end
    assign _3634 = _1802[15:6];
    assign _3636 = _3634 == _1522;
    assign _8794 = _3636 ? _8793 : _8703;
    assign _1705 = _1701[2:0];
    always @* begin
        case (_1705)
        0:
            _8818 = _8794;
        1:
            _8818 = _1746;
        2:
            _8818 = _8801;
        3:
            _8818 = _8811;
        4:
            _8818 = _1746;
        5:
            _8818 = _8814;
        6:
            _8818 = _1746;
        default:
            _8818 = _8817;
        endcase
    end
    assign _419 = mosi;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1717 <= _1510;
        else
            _1717 <= _419;
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1720 <= _1510;
        else
            _1720 <= _1717;
    end
    assign _8654 = _1721[6:0];
    assign _8655 = _1686 ? _8654 : _1714;
    assign _420 = _8655;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1714 <= _1733;
        else
            _1714 <= _420;
    end
    assign _1721 = { _1714,
                     _1720 };
    assign _8661 = _1695 == _3392;
    assign _8662 = _8661 ? _1721 : _1701;
    assign _8663 = _1692 ? _8662 : _1701;
    assign _8665 = _8659 ? _1746 : _8663;
    assign _421 = _8665;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1701 <= _1746;
        else
            _1701 <= _421;
    end
    assign _1702 = _1701[7:7];
    assign _8670 = _1695 + _1737;
    assign _8667 = _1695 == _3410;
    assign _8668 = ~ _8667;
    assign _8671 = _8668 ? _8670 : _1695;
    assign _1691 = _1689 == _3703;
    assign _1692 = _1686 & _1691;
    assign _8672 = _1692 ? _8671 : _1695;
    assign _8674 = _8659 ? _3392 : _8672;
    assign _422 = _8674;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1695 <= _3392;
        else
            _1695 <= _422;
    end
    assign _1697 = _1695 == _3410;
    assign _8686 = _1697 & _1702;
    assign _8819 = _8686 ? _8818 : _1746;
    assign _8683 = _8682[6:0];
    assign _8685 = { _8683,
                     _1510 };
    assign _8676 = _1689 + _3730;
    assign _1685 = ~ _1684;
    assign _1681 = _1674 & _1680;
    assign _1686 = _1681 & _1685;
    assign _8677 = _1686 ? _8676 : _1689;
    assign _8679 = _8659 ? _1518 : _8677;
    assign _423 = _8679;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1689 <= _1518;
        else
            _1689 <= _423;
    end
    assign _4724 = _1689 == _1518;
    assign _8820 = _4724 ? _8819 : _8685;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1684 <= _1510;
        else
            _1684 <= _1680;
    end
    assign _425 = sck;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1677 <= _1510;
        else
            _1677 <= _425;
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1680 <= _1510;
        else
            _1680 <= _1677;
    end
    assign _4717 = ~ _1680;
    assign _4718 = _1674 & _4717;
    assign _4719 = _4718 & _1684;
    assign _8821 = _4719 ? _8820 : _8682;
    assign _8658 = ~ _1673;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8657 <= vdd;
        else
            _8657 <= _1673;
    end
    assign _8659 = _8657 & _8658;
    assign _8825 = _8659 ? _8824 : _8821;
    assign _426 = _8825;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _8682 <= _1746;
        else
            _8682 <= _426;
    end
    assign _8826 = _8682[7:7];
    assign vdd = 1'b1;
    assign _428 = clear;
    assign _430 = clock;
    assign _432 = cs_n;
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1671 <= vdd;
        else
            _1671 <= _432;
    end
    always @(posedge _430 or posedge _428) begin
        if (_428)
            _1673 <= vdd;
        else
            _1673 <= _1671;
    end
    assign _1674 = ~ _1673;
    assign _8827 = _1674 & _8826;
    assign tr_gap = f_tr_gap;
    assign miso = _8827;
    assign irq = _3122;
    assign viol = _3093;
    assign entry = f_in_fetch;
    assign dbg = _3088;
    assign pins_out = _3036;
    assign pins_oe = _3034;
    assign ram_rec_addr = _2898;
    assign ram_rec_re = _2885;
    assign ram_rec_we = _2875;
    assign ram_rec_wdata = _2857;
    assign ram_rec_bm = _2075;
    assign ram_cov_addr = _1819;
    assign ram_cov_re = _1793;
    assign ram_cov_we = _1788;
    assign ram_cov_wdata = _1771;

endmodule
