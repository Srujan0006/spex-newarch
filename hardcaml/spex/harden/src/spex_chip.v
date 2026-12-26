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

    wire [23:0] _577;
    wire [23:0] _580;
    wire [23:0] _581;
    wire [23:0] _1;
    reg [23:0] _578;
    wire [31:0] _1911;
    wire [11:0] _1905;
    wire _1902;
    wire _1903;
    wire [11:0] _1904;
    wire _1906;
    wire [11:0] _1907;
    wire [11:0] _1908;
    wire [11:0] _1894;
    wire [11:0] _1671;
    wire [11:0] _1668;
    wire [12:0] _1665;
    wire [9:0] _1662;
    wire [12:0] _1663;
    wire [12:0] _1664;
    wire [2:0] _1658;
    wire [2:0] _1633;
    wire [2:0] _1634;
    wire [2:0] _2;
    reg [2:0] _1659;
    wire [12:0] _1660;
    wire [12:0] _1643;
    wire [12:0] _1641;
    wire [12:0] _1640;
    wire [15:0] _1635;
    wire _1639;
    wire [12:0] _1642;
    wire [12:0] _1644;
    wire [12:0] _3;
    reg [12:0] _1655;
    wire _1661;
    wire [12:0] _1666;
    wire [12:0] _1652;
    wire _1667;
    wire [11:0] _1670;
    wire _1650;
    wire _1647;
    wire [15:0] _1645;
    wire _1646;
    wire _1648;
    wire _4;
    reg _1651;
    wire [11:0] _1672;
    wire [11:0] _5;
    reg [11:0] _1895;
    wire [11:0] _1675;
    wire [15:0] _1673;
    wire _1674;
    wire [11:0] _1677;
    wire [11:0] _6;
    reg [11:0] _1892;
    wire _1896;
    wire _1897;
    wire [11:0] _1898;
    wire [11:0] _1889;
    wire _1899;
    wire [11:0] _1900;
    wire [7:0] _1887;
    wire _1888;
    wire [11:0] _1901;
    wire [7:0] _1885;
    wire [7:0] _1884;
    wire [1:0] _1879;
    wire [1:0] _1878;
    wire _7;
    reg f_s2_two;
    wire [1:0] _1880;
    wire [6:0] _1874;
    wire [8:0] _1881;
    wire [7:0] _1872;
    wire [8:0] _1873;
    wire [8:0] _1882;
    wire _1883;
    wire [7:0] _1886;
    wire [31:0] _1909;
    wire [31:0] _1851;
    wire [23:0] _1863;
    wire [31:0] _1864;
    wire [31:0] _1865;
    wire [31:0] _8;
    reg [31:0] _1852;
    wire [31:0] _1910;
    wire [31:0] _1912;
    wire _1930;
    wire _1931;
    wire _1935;
    wire _1928;
    wire _1923;
    wire _1921;
    wire _1919;
    wire _1917;
    wire _1916;
    wire _1918;
    wire _1920;
    wire _1922;
    wire _1924;
    wire f_host_cov_we;
    wire _1933;
    wire _1932;
    wire _1934;
    wire _1936;
    wire [7:0] _12;
    reg [7:0] _1961;
    wire [7:0] _13;
    reg [7:0] f_s2_addr;
    wire [7:0] _1949;
    wire [7:0] _1950;
    wire [7:0] _1951;
    wire [7:0] _14;
    reg [7:0] _1942;
    wire [7:0] _1952;
    wire [7:0] _1953;
    wire [7:0] _1954;
    wire [7:0] _1958;
    wire [7:0] _1962;
    wire _2217;
    wire _2216;
    wire _2215;
    wire _2214;
    wire _2213;
    wire _2212;
    wire _2211;
    wire _2209;
    wire _2210;
    wire _2207;
    wire _2208;
    wire _2205;
    wire _2206;
    wire _2203;
    wire _2204;
    wire _2200;
    wire _2201;
    wire _2202;
    wire _2197;
    wire _2198;
    wire _2199;
    wire _2193;
    wire _2194;
    wire _2195;
    wire _2196;
    wire _2189;
    wire _2190;
    wire _2191;
    wire _2192;
    wire _2185;
    wire _2184;
    wire _2186;
    wire _2183;
    wire _2187;
    wire [3:0] _2180;
    wire [3:0] _2176;
    wire [3:0] _2181;
    wire _2182;
    wire _2188;
    wire [15:0] _2218;
    wire [7:0] _2225;
    wire [7:0] _17;
    reg [7:0] _2224;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2588;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2945;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2988;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _2995;
    wire [7:0] _23;
    reg [7:0] _2994;
    wire [7:0] _3017;
    wire [7:0] _24;
    reg [7:0] _3016;
    wire [7:0] _3018;
    wire [7:0] _3019;
    wire [7:0] _3020;
    wire [7:0] _3021;
    wire [15:0] _3022;
    wire [31:0] _3023;
    wire [63:0] _3024;
    wire [127:0] _3025;
    wire _3043;
    wire _3041;
    wire _3027;
    wire _3026;
    wire _3028;
    wire _3029;
    wire _3042;
    wire _3051;
    wire _3045;
    wire _3049;
    wire _3050;
    wire _3052;
    wire _3044;
    wire _3053;
    wire [1:0] _3064;
    wire [7:0] _3065;
    wire [7:0] _3062;
    wire [11:0] _3054;
    wire [11:0] _3055;
    wire [11:0] _28;
    reg [11:0] _2179;
    wire [7:0] _3057;
    wire [7:0] _3056;
    wire [7:0] _3058;
    wire [7:0] _3063;
    wire [7:0] _3066;
    wire [7:0] _3213;
    wire [7:0] _3214;
    wire [7:0] _3215;
    wire [7:0] _3216;
    wire [7:0] _3217;
    wire [3:0] _3290;
    wire [3:0] _3259;
    wire [1:0] _3224;
    wire [3:0] _3228;
    wire [3:0] _3223;
    wire [1:0] _3218;
    reg [3:0] _3291;
    wire _9921;
    wire _9920;
    wire [7:0] _9922;
    wire [7:0] _3357;
    wire [7:0] _36;
    reg [7:0] _3336;
    wire [7:0] _37;
    wire [7:0] _9915;
    wire [4:0] _3572;
    wire _3573;
    wire _3574;
    reg [7:0] _3575;
    wire [4:0] _3566;
    wire _3567;
    wire _3568;
    reg [7:0] _3569;
    wire [4:0] _3560;
    wire _3561;
    wire _3562;
    reg [7:0] _3563;
    wire [4:0] _3554;
    wire _3555;
    wire _3556;
    reg [7:0] _3557;
    wire [4:0] _3548;
    wire _3549;
    wire _3550;
    reg [7:0] _3551;
    wire [4:0] _3542;
    wire _3543;
    wire _3544;
    reg [7:0] _3545;
    wire [4:0] _3536;
    wire _3537;
    wire _3538;
    reg [7:0] _3539;
    wire [4:0] _3530;
    wire _3531;
    wire _3532;
    reg [7:0] _3533;
    wire [4:0] _3524;
    wire _3525;
    wire _3526;
    reg [7:0] _3527;
    wire [4:0] _3518;
    wire _3519;
    wire _3520;
    reg [7:0] _3521;
    wire [4:0] _3512;
    wire _3513;
    wire _3514;
    reg [7:0] _3515;
    wire [4:0] _3506;
    wire _3507;
    wire _3508;
    reg [7:0] _3509;
    wire [4:0] _3500;
    wire _3501;
    wire _3502;
    reg [7:0] _3503;
    wire [4:0] _3494;
    wire _3495;
    wire _3496;
    reg [7:0] _3497;
    wire [4:0] _3488;
    wire _3489;
    wire _3490;
    reg [7:0] _3491;
    wire [4:0] _3482;
    wire _3483;
    wire _3484;
    reg [7:0] _3485;
    wire [4:0] _3476;
    wire _3477;
    wire _3478;
    reg [7:0] _3479;
    wire [4:0] _3470;
    wire _3471;
    wire _3472;
    reg [7:0] _3473;
    wire [4:0] _3464;
    wire _3465;
    wire _3466;
    reg [7:0] _3467;
    wire [4:0] _3458;
    wire _3459;
    wire _3460;
    reg [7:0] _3461;
    wire [4:0] _3452;
    wire _3453;
    wire _3454;
    reg [7:0] _3455;
    wire [4:0] _3446;
    wire _3447;
    wire _3448;
    reg [7:0] _3449;
    wire [4:0] _3440;
    wire _3441;
    wire _3442;
    reg [7:0] _3443;
    wire [4:0] _3434;
    wire _3435;
    wire _3436;
    reg [7:0] _3437;
    wire [4:0] _3428;
    wire _3429;
    wire _3430;
    reg [7:0] _3431;
    wire [4:0] _3422;
    wire _3423;
    wire _3424;
    reg [7:0] _3425;
    wire [4:0] _3416;
    wire _3417;
    wire _3418;
    reg [7:0] _3419;
    wire [4:0] _3410;
    wire _3411;
    wire _3412;
    reg [7:0] _3413;
    wire [4:0] _3404;
    wire _3405;
    wire _3406;
    reg [7:0] _3407;
    wire [4:0] _3398;
    wire _3399;
    wire _3400;
    reg [7:0] _3401;
    wire [4:0] _3392;
    wire _3393;
    wire _3394;
    reg [7:0] _3395;
    wire [4:0] _3386;
    wire [4:0] _3368;
    wire [4:0] _3369;
    wire [4:0] _3363;
    wire [4:0] _3364;
    wire [4:0] _3370;
    reg [4:0] _3373;
    wire [4:0] _38;
    wire _3387;
    wire _3388;
    reg [7:0] _3389;
    wire [4:0] _3382;
    wire [4:0] _3383;
    wire [4:0] _39;
    reg [4:0] _3367;
    reg [7:0] _3576;
    wire [7:0] _40;
    wire [7:0] _9912;
    wire [7:0] _9906;
    wire [7:0] _9905;
    wire [7:0] _9904;
    wire [7:0] _9903;
    wire [7:0] _9902;
    wire [1:0] _3618;
    wire _3619;
    wire _3620;
    wire [47:0] _3617;
    reg [47:0] _3621;
    wire _3613;
    wire _3614;
    reg [47:0] _3615;
    wire _3607;
    wire _3608;
    reg [47:0] _3609;
    wire [1:0] _3600;
    wire [1:0] _3585;
    wire [1:0] _3586;
    wire [1:0] _41;
    reg [1:0] _3583;
    wire _3601;
    wire _3602;
    reg [47:0] _3603;
    wire [1:0] _3596;
    wire [1:0] _3597;
    wire [1:0] _42;
    reg [1:0] _3594;
    reg [47:0] _3622;
    wire [47:0] _43;
    wire [7:0] _9901;
    wire [2:0] _9900;
    reg [7:0] _9907;
    wire [7:0] _9909;
    wire [7:0] _9898;
    wire [7:0] _9897;
    wire [7:0] _9896;
    wire [31:0] _45;
    wire _3623;
    wire _3624;
    wire [31:0] _3626;
    wire [31:0] _46;
    wire [7:0] _9895;
    wire [1:0] _9894;
    reg [7:0] _9899;
    wire [3:0] _3947;
    wire _3984;
    wire _3985;
    wire _3982;
    wire _3986;
    reg [7:0] _3976;
    wire [7:0] _3967;
    wire [7:0] _3968;
    wire [7:0] _3075;
    wire [7:0] _3076;
    wire [7:0] _3729;
    wire [7:0] _3727;
    wire [7:0] _3726;
    wire [7:0] _3725;
    wire [7:0] _3724;
    reg [7:0] _3728;
    wire [7:0] _3730;
    wire [7:0] _3731;
    wire [7:0] _3722;
    wire [7:0] _3723;
    wire [7:0] _3732;
    wire [7:0] _3773;
    wire _3629;
    reg [7:0] _3630;
    wire [7:0] _47;
    wire [7:0] _3631;
    wire [7:0] _48;
    wire [7:0] _3774;
    wire [7:0] _3776;
    wire [7:0] _3778;
    wire [7:0] _49;
    reg [7:0] _3781;
    wire [7:0] _50;
    wire [1:0] _3070;
    wire [3:0] _3071;
    wire [7:0] _3072;
    wire [7:0] _3073;
    wire [7:0] _3074;
    wire [7:0] f_poe;
    wire [7:0] _3969;
    reg [7:0] _3972;
    wire [7:0] _3962;
    reg _3210;
    wire _3208;
    wire _3207;
    wire _3205;
    wire _3206;
    wire _3204;
    wire _3203;
    wire _3202;
    wire [2:0] _3201;
    reg _3209;
    wire _3200;
    wire _3211;
    reg _3198;
    wire _3196;
    wire _3195;
    wire _3193;
    wire _3194;
    wire _3192;
    wire _3191;
    wire _3190;
    wire [2:0] _3189;
    reg _3197;
    wire _3188;
    wire _3199;
    reg _3186;
    wire _3184;
    wire _3183;
    wire _3181;
    wire _3182;
    wire _3180;
    wire _3179;
    wire _3178;
    wire [2:0] _3177;
    reg _3185;
    wire _3176;
    wire _3187;
    reg _3174;
    wire _3172;
    wire _3171;
    wire _3169;
    wire _3170;
    wire _3168;
    wire _3167;
    wire _3166;
    wire [2:0] _3165;
    reg _3173;
    wire _3164;
    wire _3175;
    reg _3162;
    wire _3160;
    wire _3159;
    wire _3157;
    wire _3158;
    wire _3156;
    wire _3155;
    wire _3154;
    wire [2:0] _3153;
    reg _3161;
    wire _3152;
    wire _3163;
    reg _3150;
    wire _3148;
    wire _3147;
    wire _3145;
    wire _3146;
    wire _3144;
    wire _3143;
    wire _3142;
    wire [2:0] _3141;
    reg _3149;
    wire _3140;
    wire _3151;
    reg _3138;
    wire _3136;
    wire _3135;
    wire _3133;
    wire _3134;
    wire _3132;
    wire _3131;
    wire _3130;
    wire [2:0] _3129;
    reg _3137;
    wire _3128;
    wire _3139;
    wire _3832;
    wire _3829;
    wire _3830;
    wire _3831;
    wire _3833;
    wire _3835;
    wire _51;
    reg _3124;
    wire _3121;
    wire f_lane1_ck;
    wire _3886;
    wire _3883;
    wire _3884;
    wire _3885;
    wire _3887;
    wire _3889;
    wire _52;
    reg _3119;
    wire _3116;
    wire f_lane0_ck;
    reg _3126;
    wire _3114;
    wire _3113;
    wire _3109;
    wire _3110;
    wire _3108;
    wire _3107;
    wire [7:0] _3101;
    wire [7:0] _3102;
    wire [3:0] _3919;
    wire [7:0] _3921;
    wire [5:0] _3915;
    wire [7:0] _3917;
    wire [6:0] _3911;
    wire [7:0] _3913;
    wire _3910;
    wire [7:0] _3914;
    wire _3909;
    wire [7:0] _3918;
    wire _3908;
    wire [7:0] _3922;
    wire [7:0] _3923;
    wire [7:0] _3772;
    wire [7:0] _3906;
    wire [7:0] _3902;
    wire [7:0] _3900;
    wire [7:0] _3899;
    wire [7:0] _3898;
    wire [7:0] _3897;
    reg [7:0] _3901;
    wire [7:0] _3903;
    wire [7:0] _3904;
    wire [7:0] f_a_mask;
    wire [7:0] _3895;
    wire [7:0] _3896;
    wire [7:0] _3905;
    wire [7:0] _3907;
    wire [7:0] _3924;
    wire _3892;
    reg [7:0] _3893;
    wire [7:0] _53;
    wire [7:0] _3894;
    wire [7:0] _54;
    wire _3704;
    wire [7:0] _3925;
    wire [7:0] _3927;
    wire [7:0] _55;
    reg [7:0] _3930;
    wire [7:0] _56;
    wire [1:0] _3096;
    wire [3:0] _3097;
    wire [7:0] _3098;
    wire [7:0] _3099;
    wire [7:0] _3100;
    wire [7:0] f_pout;
    wire _3104;
    wire [23:0] _3094;
    wire [2:0] _3095;
    reg _3115;
    wire [5:0] _3939;
    wire [5:0] _3938;
    wire _3940;
    wire _3941;
    wire [7:0] _3942;
    wire [7:0] _57;
    reg [7:0] _3083;
    wire _3084;
    wire _3127;
    wire [7:0] _3212;
    wire [7:0] _58;
    wire [7:0] _3963;
    reg [7:0] _3966;
    wire [7:0] _3973;
    wire [7:0] _3977;
    wire _3979;
    wire _3980;
    wire [2:0] _3958;
    wire _3959;
    wire _3960;
    wire _3957;
    wire _3961;
    wire _3953;
    wire [5:0] _3951;
    wire _3952;
    wire _3954;
    wire _3950;
    wire _3955;
    wire [3:0] f_trip_now;
    wire [3:0] _3988;
    wire [3:0] _3990;
    wire [3:0] _59;
    reg [3:0] trip_r;
    wire [3:0] _60;
    wire _3994;
    wire _3995;
    wire _3996;
    wire _3998;
    wire _61;
    reg _3993;
    wire _62;
    wire _63;
    wire [7:0] _9888;
    wire [7:0] _9886;
    wire [7:0] _9885;
    wire [7:0] _9884;
    wire [31:0] _4713;
    wire _4711;
    wire [31:0] _4714;
    wire _4703;
    wire [31:0] _4706;
    wire _4695;
    wire [31:0] _4698;
    wire _4687;
    wire [31:0] _4690;
    wire _4679;
    wire [31:0] _4682;
    wire _4671;
    wire [31:0] _4674;
    wire _4663;
    wire [31:0] _4666;
    wire _4655;
    wire [31:0] _4658;
    wire _4647;
    wire [31:0] _4650;
    wire _4639;
    wire [31:0] _4642;
    wire _4631;
    wire [31:0] _4634;
    wire _4623;
    wire [31:0] _4626;
    wire _4615;
    wire [31:0] _4618;
    wire _4607;
    wire [31:0] _4610;
    wire _4599;
    wire [31:0] _4602;
    wire _4591;
    wire [31:0] _4594;
    wire _4583;
    wire [31:0] _4586;
    wire _4575;
    wire [31:0] _4578;
    wire _4567;
    wire [31:0] _4570;
    wire _4559;
    wire [31:0] _4562;
    wire [7:0] _4551;
    wire [3:0] _4534;
    wire [27:0] _4006;
    wire [27:0] _4008;
    wire [27:0] _4009;
    wire [3:0] _4003;
    wire [3:0] _4002;
    wire _4004;
    wire [27:0] _4010;
    wire [27:0] _64;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4531;
    wire [3:0] _4528;
    reg [2:0] _4035;
    wire [2:0] _4027;
    wire [2:0] _4025;
    wire [2:0] _4020;
    wire _4021;
    wire _4022;
    wire _4019;
    wire _4023;
    wire [2:0] _4026;
    wire _4016;
    wire _4017;
    wire _4014;
    wire _4013;
    wire _4015;
    wire _4018;
    wire [2:0] _4028;
    wire _4012;
    wire [2:0] _4029;
    wire [2:0] _65;
    reg [2:0] _4032;
    wire [2:0] _4036;
    wire [2:0] _66;
    wire _4519;
    wire [2:0] _4521;
    reg [2:0] _4060;
    wire [2:0] _4050;
    wire _4046;
    wire _4047;
    wire _4044;
    wire _4048;
    wire [2:0] _4051;
    wire _4041;
    wire _4042;
    wire _4039;
    wire _4038;
    wire _4040;
    wire _4043;
    wire [2:0] _4053;
    wire _4037;
    wire [2:0] _4054;
    wire [2:0] _67;
    reg [2:0] _4057;
    wire [2:0] _4061;
    wire [2:0] _68;
    wire _4516;
    wire [2:0] _4518;
    wire [2:0] _4522;
    reg [2:0] _4085;
    wire [2:0] _4075;
    wire _4071;
    wire _4072;
    wire _4069;
    wire _4073;
    wire [2:0] _4076;
    wire _4066;
    wire _4067;
    wire _4064;
    wire _4063;
    wire _4065;
    wire _4068;
    wire [2:0] _4078;
    wire _4062;
    wire [2:0] _4079;
    wire [2:0] _69;
    reg [2:0] _4082;
    wire [2:0] _4086;
    wire [2:0] _70;
    wire _4512;
    wire [2:0] _4514;
    reg [2:0] _4110;
    wire [2:0] _4100;
    wire _4096;
    wire _4097;
    wire _4094;
    wire _4098;
    wire [2:0] _4101;
    wire _4091;
    wire _4092;
    wire _4089;
    wire _4088;
    wire _4090;
    wire _4093;
    wire [2:0] _4103;
    wire _4087;
    wire [2:0] _4104;
    wire [2:0] _71;
    reg [2:0] _4107;
    wire [2:0] _4111;
    wire [2:0] _72;
    wire _4509;
    wire [2:0] _4511;
    wire [2:0] _4515;
    wire [2:0] _4523;
    reg [2:0] _4135;
    wire [2:0] _4125;
    wire _4121;
    wire _4122;
    wire _4119;
    wire _4123;
    wire [2:0] _4126;
    wire _4116;
    wire _4117;
    wire _4114;
    wire _4113;
    wire _4115;
    wire _4118;
    wire [2:0] _4128;
    wire _4112;
    wire [2:0] _4129;
    wire [2:0] _73;
    reg [2:0] _4132;
    wire [2:0] _4136;
    wire [2:0] _74;
    wire _4504;
    wire [2:0] _4506;
    reg [2:0] _4160;
    wire [2:0] _4150;
    wire _4146;
    wire _4147;
    wire _4144;
    wire _4148;
    wire [2:0] _4151;
    wire _4141;
    wire _4142;
    wire _4139;
    wire _4138;
    wire _4140;
    wire _4143;
    wire [2:0] _4153;
    wire _4137;
    wire [2:0] _4154;
    wire [2:0] _75;
    reg [2:0] _4157;
    wire [2:0] _4161;
    wire [2:0] _76;
    wire _4501;
    wire [2:0] _4503;
    wire [2:0] _4507;
    reg [2:0] _4185;
    wire [2:0] _4175;
    wire _4171;
    wire _4172;
    wire _4169;
    wire _4173;
    wire [2:0] _4176;
    wire _4166;
    wire _4167;
    wire _4164;
    wire _4163;
    wire _4165;
    wire _4168;
    wire [2:0] _4178;
    wire _4162;
    wire [2:0] _4179;
    wire [2:0] _77;
    reg [2:0] _4182;
    wire [2:0] _4186;
    wire [2:0] _78;
    wire _4497;
    wire [2:0] _4499;
    reg [2:0] _4210;
    wire [2:0] _4200;
    wire _4196;
    wire _4197;
    wire _4194;
    wire _4198;
    wire [2:0] _4201;
    wire _4191;
    wire _4192;
    wire _4189;
    wire _4188;
    wire _4190;
    wire _4193;
    wire [2:0] _4203;
    wire _4187;
    wire [2:0] _4204;
    wire [2:0] _79;
    reg [2:0] _4207;
    wire [2:0] _4211;
    wire [2:0] _80;
    wire _4494;
    wire [2:0] _4496;
    wire [2:0] _4500;
    wire [2:0] _4508;
    wire [2:0] _4524;
    wire _4489;
    wire _4488;
    wire _4490;
    wire _4486;
    wire _4485;
    wire _4487;
    wire _4491;
    wire _4482;
    wire _4481;
    wire _4483;
    wire _4479;
    wire _4478;
    wire _4480;
    wire _4484;
    wire _4492;
    wire [2:0] _4525;
    reg [2:0] _4237;
    wire [2:0] _4227;
    wire _4223;
    wire _4224;
    wire _4221;
    wire _4225;
    wire [2:0] _4228;
    wire _4218;
    wire _4219;
    wire _4217;
    wire _4220;
    wire [2:0] _4230;
    wire _4214;
    wire [2:0] _4216;
    wire _4212;
    wire [2:0] _4231;
    wire [2:0] _81;
    reg [2:0] _4234;
    wire [2:0] _4238;
    wire [2:0] _82;
    wire _4467;
    wire _4466;
    wire _4468;
    wire [2:0] _4470;
    reg [2:0] _4263;
    wire [2:0] _4253;
    wire _4249;
    wire _4250;
    wire _4247;
    wire _4251;
    wire [2:0] _4254;
    wire _4244;
    wire _4245;
    wire _4243;
    wire _4246;
    wire [2:0] _4256;
    wire _4240;
    wire [2:0] _4242;
    wire _4239;
    wire [2:0] _4257;
    wire [2:0] _83;
    reg [2:0] _4260;
    wire [2:0] _4264;
    wire [2:0] _84;
    wire _4462;
    wire _4461;
    wire _4463;
    wire [2:0] _4465;
    wire _4471;
    wire [2:0] _4472;
    reg [2:0] _4289;
    wire [2:0] _4279;
    wire _4275;
    wire _4276;
    wire _4273;
    wire _4277;
    wire [2:0] _4280;
    wire _4270;
    wire _4271;
    wire _4269;
    wire _4272;
    wire [2:0] _4282;
    wire _4266;
    wire [2:0] _4268;
    wire _4265;
    wire [2:0] _4283;
    wire [2:0] _85;
    reg [2:0] _4286;
    wire [2:0] _4290;
    wire [2:0] _86;
    wire _4455;
    wire _4454;
    wire _4456;
    wire [2:0] _4458;
    reg [2:0] _4315;
    wire [2:0] _4305;
    wire _4301;
    wire _4302;
    wire _4299;
    wire _4303;
    wire [2:0] _4306;
    wire _4296;
    wire _4297;
    wire _4295;
    wire _4298;
    wire [2:0] _4308;
    wire _4292;
    wire [2:0] _4294;
    wire _4291;
    wire [2:0] _4309;
    wire [2:0] _87;
    reg [2:0] _4312;
    wire [2:0] _4316;
    wire [2:0] _88;
    wire _4450;
    wire _4449;
    wire _4451;
    wire [2:0] _4453;
    wire _4459;
    wire [2:0] _4460;
    wire _4473;
    wire [2:0] _4474;
    reg [2:0] _4341;
    wire [2:0] _4331;
    wire _4327;
    wire _4328;
    wire _4325;
    wire _4329;
    wire [2:0] _4332;
    wire _4322;
    wire _4323;
    wire _4321;
    wire _4324;
    wire [2:0] _4334;
    wire _4318;
    wire [2:0] _4320;
    wire _4317;
    wire [2:0] _4335;
    wire [2:0] _89;
    reg [2:0] _4338;
    wire [2:0] _4342;
    wire [2:0] _90;
    wire _4441;
    wire _4440;
    wire _4442;
    wire [2:0] _4444;
    reg [2:0] _4367;
    wire [2:0] _4357;
    wire _4353;
    wire _4354;
    wire _4351;
    wire _4355;
    wire [2:0] _4358;
    wire _4348;
    wire _4349;
    wire _4347;
    wire _4350;
    wire [2:0] _4360;
    wire _4344;
    wire [2:0] _4346;
    wire _4343;
    wire [2:0] _4361;
    wire [2:0] _91;
    reg [2:0] _4364;
    wire [2:0] _4368;
    wire [2:0] _92;
    wire _4436;
    wire _4435;
    wire _4437;
    wire [2:0] _4439;
    wire _4445;
    wire [2:0] _4446;
    reg [2:0] _4393;
    wire [2:0] _4383;
    wire _4379;
    wire _4380;
    wire _4377;
    wire _4381;
    wire [2:0] _4384;
    wire _4374;
    wire _4375;
    wire _4373;
    wire _4376;
    wire [2:0] _4386;
    wire _4370;
    wire [2:0] _4372;
    wire _4369;
    wire [2:0] _4387;
    wire [2:0] _93;
    reg [2:0] _4390;
    wire [2:0] _4394;
    wire [2:0] _94;
    wire _4429;
    wire _4428;
    wire _4430;
    wire [2:0] _4432;
    reg [2:0] _4419;
    wire [2:0] _4409;
    wire _4405;
    wire _4406;
    wire _4403;
    wire _4407;
    wire [2:0] _4410;
    wire _4400;
    wire _4401;
    wire _4399;
    wire _4402;
    wire [2:0] _4412;
    wire _4396;
    wire [2:0] _4398;
    wire _4395;
    wire [2:0] _4413;
    wire [2:0] _95;
    reg [2:0] _4416;
    wire [2:0] _4420;
    wire [2:0] _96;
    wire _4424;
    wire _4423;
    wire _4425;
    wire [2:0] _4427;
    wire _4433;
    wire [2:0] _4434;
    wire _4447;
    wire [2:0] _4448;
    wire _4475;
    wire [2:0] _4476;
    wire [2:0] _4477;
    wire [2:0] _4526;
    wire [3:0] _4527;
    wire [3:0] _4529;
    wire [3:0] _4421;
    wire _4530;
    wire [27:0] _4533;
    wire [31:0] _4535;
    wire [47:0] _4536;
    reg [47:0] _4539;
    wire [47:0] _97;
    wire [5:0] _4550;
    wire [1:0] _4548;
    reg [1:0] _3227;
    wire [1:0] _4549;
    wire [1:0] _3278;
    wire [1:0] _3280;
    reg [1:0] _3283;
    wire [19:0] _4552;
    wire [31:0] _4554;
    wire [31:0] _4555;
    wire [30:0] _4556;
    wire [31:0] _4558;
    wire [31:0] _4563;
    wire [30:0] _4564;
    wire [31:0] _4566;
    wire [31:0] _4571;
    wire [30:0] _4572;
    wire [31:0] _4574;
    wire [31:0] _4579;
    wire [30:0] _4580;
    wire [31:0] _4582;
    wire [31:0] _4587;
    wire [30:0] _4588;
    wire [31:0] _4590;
    wire [31:0] _4595;
    wire [30:0] _4596;
    wire [31:0] _4598;
    wire [31:0] _4603;
    wire [30:0] _4604;
    wire [31:0] _4606;
    wire [31:0] _4611;
    wire [30:0] _4612;
    wire [31:0] _4614;
    wire [31:0] _4619;
    wire [30:0] _4620;
    wire [31:0] _4622;
    wire [31:0] _4627;
    wire [30:0] _4628;
    wire [31:0] _4630;
    wire [31:0] _4635;
    wire [30:0] _4636;
    wire [31:0] _4638;
    wire [31:0] _4643;
    wire [30:0] _4644;
    wire [31:0] _4646;
    wire [31:0] _4651;
    wire [30:0] _4652;
    wire [31:0] _4654;
    wire [31:0] _4659;
    wire [30:0] _4660;
    wire [31:0] _4662;
    wire [31:0] _4667;
    wire [30:0] _4668;
    wire [31:0] _4670;
    wire [31:0] _4675;
    wire [30:0] _4676;
    wire [31:0] _4678;
    wire [31:0] _4683;
    wire [30:0] _4684;
    wire [31:0] _4686;
    wire [31:0] _4691;
    wire [30:0] _4692;
    wire [31:0] _4694;
    wire [31:0] _4699;
    wire [30:0] _4700;
    wire [31:0] _4702;
    wire [31:0] _4707;
    wire [30:0] _4708;
    wire [31:0] _4710;
    wire [31:0] _4715;
    reg _3299;
    reg _3231;
    wire _4544;
    wire [31:0] _4716;
    reg _4542;
    wire _4543;
    wire [31:0] _4718;
    wire [31:0] _98;
    reg [31:0] _4547;
    wire [31:0] _99;
    wire [7:0] _9883;
    wire [2:0] _9882;
    reg [7:0] _9889;
    wire [7:0] _9880;
    wire [7:0] _9878;
    wire [7:0] _9876;
    wire [7:0] _9874;
    wire [7:0] _9872;
    wire [7:0] _9870;
    wire [7:0] _9868;
    wire [7:0] _9866;
    wire [2:0] _9864;
    reg [7:0] _9881;
    wire _9863;
    wire [7:0] _9890;
    wire [7:0] _100;
    wire [7:0] _9860;
    wire [7:0] _9858;
    wire [15:0] _101;
    wire [7:0] _9857;
    wire [7:0] _4725;
    wire [7:0] _102;
    wire [3:0] _9855;
    wire [7:0] _9856;
    wire [7:0] _9853;
    wire [3:0] _9851;
    wire [7:0] _9852;
    wire [23:0] _4726;
    wire [23:0] _103;
    wire [7:0] _9849;
    wire [7:0] _9848;
    wire [7:0] _9847;
    wire [7:0] _9846;
    wire [7:0] _9845;
    wire [7:0] _4770;
    wire [7:0] _4771;
    wire _4767;
    wire _4768;
    wire _4759;
    wire _4756;
    wire _4757;
    wire _4753;
    wire _4750;
    wire _4751;
    wire _4752;
    wire _4754;
    wire _4758;
    wire _4760;
    wire _4749;
    wire _4761;
    wire _4762;
    wire _4769;
    wire [7:0] _4772;
    wire [7:0] _4774;
    wire [7:0] _104;
    reg [7:0] _4765;
    wire [7:0] _4822;
    wire _4818;
    wire _4819;
    wire _4810;
    wire _4807;
    wire _4808;
    wire _4804;
    wire _4801;
    wire _4802;
    wire _4803;
    wire _4805;
    wire _4809;
    wire _4811;
    wire _4748;
    wire _4799;
    wire _4800;
    wire _4812;
    wire _4813;
    wire _4820;
    wire [7:0] _4823;
    wire [7:0] _4825;
    wire [7:0] _105;
    reg [7:0] _4816;
    wire [7:0] _4868;
    wire _4864;
    wire _4865;
    wire _4858;
    wire _4859;
    wire _4866;
    wire [7:0] _4869;
    wire [7:0] _4871;
    wire [7:0] _106;
    reg [7:0] _4862;
    wire [7:0] _4881;
    wire _4877;
    wire _4878;
    wire _4879;
    wire [7:0] _4882;
    wire [7:0] _4884;
    wire [7:0] _107;
    reg [7:0] _4875;
    wire [7:0] _4921;
    wire _4917;
    wire _4918;
    wire _4912;
    wire _4919;
    wire [7:0] _4922;
    wire _4895;
    wire _4894;
    wire _4896;
    wire _4897;
    wire _108;
    reg _4729;
    wire [7:0] _4924;
    wire [7:0] _109;
    reg [7:0] _4915;
    wire [39:0] _4925;
    wire [39:0] _110;
    wire [7:0] _9844;
    wire [3:0] _9843;
    reg [7:0] _9861;
    wire [7:0] _9840;
    wire [6:0] _111;
    wire [7:0] _9838;
    wire [7:0] _9837;
    wire [4:0] _9834;
    wire _9832;
    wire [7:0] _9835;
    wire [7:0] _9831;
    wire [7:0] _9830;
    wire [7:0] _9829;
    wire [7:0] _9828;
    wire _4995;
    wire _4958;
    wire _4996;
    wire _5001;
    wire _5003;
    wire _112;
    reg _4999;
    wire _113;
    wire _5019;
    wire _5024;
    wire _5026;
    wire _114;
    reg _5022;
    wire _115;
    wire _116;
    wire _117;
    wire [7:0] _9827;
    wire [3:0] _5033;
    wire [3:0] _5032;
    wire _5034;
    wire [7:0] _5035;
    wire [7:0] _5036;
    wire [7:0] _118;
    reg [7:0] _3087;
    wire [3:0] _5038;
    wire [3:0] _5037;
    wire _5039;
    wire [7:0] _5040;
    wire [7:0] _5041;
    wire [7:0] _119;
    reg [7:0] _3090;
    wire [3:0] _5042;
    wire _5044;
    wire [7:0] _5045;
    wire [7:0] _5046;
    wire [7:0] _120;
    reg [7:0] _3093;
    wire [3:0] _9825;
    reg [7:0] _9841;
    wire [7:0] _9823;
    wire [2:0] _5082;
    wire [2:0] _5050;
    wire [2:0] _5052;
    wire [2:0] _5053;
    wire [2:0] _5083;
    wire [2:0] _5085;
    wire [2:0] _5087;
    wire [2:0] _121;
    reg [2:0] _5049;
    wire [7:0] _5130;
    wire [2:0] _5123;
    wire [2:0] _5093;
    wire [2:0] _5094;
    wire [2:0] _5124;
    wire [2:0] _5126;
    wire [2:0] _5128;
    wire [2:0] _122;
    reg [2:0] _5090;
    wire [7:0] _5129;
    wire [15:0] _5131;
    wire [15:0] _123;
    wire [7:0] _9822;
    wire [7:0] _9821;
    wire [7:0] _9820;
    wire [23:0] _5147;
    wire [15:0] _5144;
    wire _5145;
    wire _5142;
    wire _5140;
    wire _5143;
    wire _5146;
    wire [23:0] _5148;
    wire [23:0] _5149;
    wire [23:0] _5150;
    wire [23:0] _124;
    reg [23:0] _5137;
    wire [7:0] _9819;
    wire [31:0] _5151;
    wire [31:0] _5152;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [31:0] _126;
    wire [7:0] _9818;
    wire [5:0] _3222;
    wire [5:0] _127;
    wire [7:0] _9817;
    wire [2:0] _5240;
    wire [2:0] _5242;
    wire [2:0] _128;
    reg [2:0] _5239;
    wire [2:0] _129;
    wire _5235;
    wire [2:0] _5225;
    wire [2:0] _5221;
    wire [2:0] _5222;
    wire [2:0] _5226;
    wire [2:0] _5217;
    wire [2:0] _5216;
    wire [2:0] _5218;
    wire [2:0] _5219;
    wire [2:0] _5227;
    wire _5210;
    wire _5203;
    wire _5204;
    wire _5205;
    wire _5206;
    wire _5211;
    wire _5212;
    wire _5196;
    wire _5197;
    wire _5195;
    wire _5198;
    wire _5199;
    wire _5200;
    wire _5192;
    wire _5193;
    wire _5250;
    wire _5252;
    wire [1:0] _5254;
    wire _5247;
    wire _5249;
    wire [1:0] _5256;
    wire [1:0] _5257;
    wire [1:0] _130;
    reg [1:0] _5189;
    wire _5190;
    wire _5191;
    wire _5194;
    wire _5201;
    wire _131;
    reg f_tw_v;
    wire _5183;
    wire _5184;
    wire _132;
    reg f_s2_v;
    wire _5179;
    wire _5180;
    wire _5178;
    wire _5181;
    wire _5176;
    wire _5173;
    wire _5168;
    wire _5169;
    wire _5170;
    wire _5171;
    wire _5174;
    wire [1:0] _1946;
    wire _1948;
    wire _5260;
    wire _1848;
    wire _1849;
    wire _5261;
    wire _133;
    reg _1915;
    wire _5175;
    wire _5177;
    wire _5182;
    wire _5185;
    wire _5165;
    wire [15:0] _5267;
    wire _5268;
    wire [15:0] _5264;
    wire _5265;
    wire [15:0] _5262;
    wire _5263;
    wire _5266;
    wire _5269;
    wire _5270;
    wire _5273;
    wire _134;
    reg _5163;
    wire [15:0] _5276;
    wire _5277;
    wire [15:0] _5274;
    wire _5275;
    wire _5278;
    wire _5279;
    wire _5282;
    wire _135;
    reg _5159;
    wire _5156;
    wire _5160;
    wire _5164;
    wire _5166;
    wire _5186;
    wire _5202;
    wire _5213;
    wire [2:0] _5228;
    wire _5230;
    wire _5231;
    wire _5236;
    wire _5284;
    wire _5286;
    wire _136;
    reg _5234;
    wire _137;
    wire _138;
    wire _5340;
    wire _4910;
    wire [7:0] _5288;
    wire [7:0] _5289;
    wire [7:0] _5291;
    wire [7:0] _139;
    reg [7:0] _1939;
    wire _5298;
    wire _5300;
    wire _573;
    wire _569;
    wire _574;
    wire [23:0] _562;
    wire [23:0] _5294;
    wire [23:0] _5293;
    wire [23:0] _5295;
    wire [23:0] _5296;
    wire [23:0] _140;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _563;
    wire _558;
    wire _564;
    wire _565;
    wire _575;
    wire _5301;
    wire _5303;
    wire _141;
    reg tr_full;
    wire [3:0] _5310;
    wire [3:0] _5309;
    wire _5311;
    wire _5306;
    wire _5307;
    wire _5304;
    wire _5305;
    wire _5308;
    wire _5312;
    wire [7:0] _5313;
    wire [7:0] _142;
    reg [7:0] _552;
    wire [7:0] _549;
    wire [7:0] _553;
    wire _555;
    wire _556;
    wire _5315;
    wire _5317;
    wire _143;
    reg f_tr_first;
    wire _538;
    wire _533;
    wire _534;
    wire _539;
    wire _557;
    wire _4909;
    wire _4911;
    wire _4907;
    wire _4900;
    wire [24:0] _1631;
    reg [2:0] _1629;
    wire _5324;
    wire [12:0] _5320;
    reg [1:0] _1637;
    reg [15:0] _1638;
    wire _5319;
    wire [12:0] _5322;
    wire [24:0] _5325;
    wire [24:0] _5326;
    wire [24:0] _144;
    reg [24:0] f_wt_d;
    wire [7:0] _5327;
    wire [7:0] _5328;
    wire [7:0] _145;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _1809;
    wire _5333;
    wire _5329;
    wire _5330;
    wire _588;
    wire _589;
    wire _4904;
    wire _4905;
    wire _4902;
    wire _4903;
    wire _4906;
    wire _5331;
    wire _146;
    reg f_wt_v;
    wire _5332;
    wire _5334;
    wire _147;
    reg f_s1_v;
    wire _1804;
    wire _1810;
    wire _4898;
    wire _5335;
    wire _148;
    reg f_tr_on;
    wire _1802;
    wire _1801;
    wire f_cov_fire;
    wire _4899;
    wire _4901;
    wire f_cov_drop;
    wire _5336;
    wire _5338;
    wire _5341;
    wire _149;
    reg _3289;
    wire _150;
    wire _5348;
    wire _4872;
    wire _5346;
    wire _5349;
    wire _151;
    reg _5344;
    wire _152;
    wire _5364;
    wire _5350;
    wire f_pkt_drop1;
    wire _153;
    wire _5352;
    wire f_pkt_drop0;
    wire _154;
    wire _5359;
    wire _5357;
    wire _4856;
    wire _4849;
    wire _4857;
    wire _4797;
    wire _4793;
    wire _4798;
    wire _5354;
    wire _155;
    wire _5355;
    wire _5356;
    wire _5358;
    wire _5360;
    wire _5362;
    wire _5365;
    wire _156;
    reg _3286;
    wire _157;
    wire [7:0] _9815;
    wire [3:0] _5366;
    wire _5367;
    wire [7:0] _5368;
    wire [7:0] _5369;
    wire [7:0] _158;
    reg [7:0] _3080;
    wire [7:0] _9814;
    wire [7:0] _9812;
    wire [1:0] _3292;
    wire _3294;
    wire _159;
    wire _160;
    wire _161;
    wire _9809;
    wire _162;
    wire _9808;
    wire [127:0] _3250;
    wire [127:0] _3246;
    wire [127:0] _3242;
    wire [127:0] _3238;
    wire [511:0] _3251;
    wire [63:0] _3252;
    wire _3253;
    wire [1:0] _3232;
    wire _3234;
    wire _3254;
    wire _163;
    wire _5385;
    wire _5378;
    wire _5379;
    wire _5381;
    wire _5372;
    wire _5371;
    wire _5373;
    wire _5374;
    wire _164;
    reg _5377;
    wire _5383;
    wire _5386;
    wire _165;
    reg _3329;
    wire _3325;
    wire [2:0] _5403;
    wire [2:0] _5401;
    wire [2:0] _5404;
    wire _3590;
    wire [2:0] _5392;
    wire _5394;
    wire _5390;
    wire _5391;
    wire _5395;
    wire _5398;
    wire _166;
    reg _3589;
    wire _3591;
    wire _3578;
    wire _3579;
    wire _3580;
    wire _5399;
    wire [2:0] _5405;
    reg [2:0] _5408;
    wire [2:0] _167;
    wire _3321;
    wire _3322;
    wire [4:0] _5412;
    wire [3:0] _5410;
    wire [3:0] _5409;
    wire _5411;
    wire [4:0] _5413;
    wire [4:0] _5414;
    wire [4:0] _168;
    reg [4:0] _3314;
    wire [5:0] _3315;
    wire _3316;
    wire _3317;
    wire _3311;
    wire _3318;
    wire [5:0] _3301;
    wire [4:0] _5419;
    wire _5418;
    wire [5:0] _5420;
    wire [3:0] _5416;
    wire [3:0] _5415;
    wire _5417;
    wire [5:0] _5421;
    wire [5:0] _5422;
    wire [5:0] _169;
    reg [5:0] _3302;
    wire [4:0] _3303;
    wire _3305;
    wire [4:0] _3307;
    wire [5:0] _3308;
    wire _3309;
    wire _3310;
    wire _3319;
    wire _3323;
    wire _3324;
    wire _3326;
    wire _3330;
    wire _170;
    wire _171;
    wire [1:0] _3255;
    wire _3257;
    wire _3258;
    wire _172;
    wire [7:0] _9810;
    wire [3:0] _9807;
    reg [7:0] _9824;
    wire _9806;
    wire [7:0] _9842;
    wire _9805;
    wire [7:0] _9862;
    wire _9803;
    wire _9802;
    wire _9804;
    wire [7:0] _9891;
    wire [3:0] _9798;
    wire [1:0] _9796;
    wire [7:0] _9799;
    wire [3:0] _5434;
    wire _5430;
    wire _5431;
    wire _5432;
    wire [3:0] _5435;
    wire [3:0] _5437;
    wire [3:0] _173;
    reg [3:0] _5428;
    wire [3:0] _174;
    wire _5424;
    wire f_tb_lost;
    wire _5442;
    wire _5438;
    wire _5443;
    wire _5444;
    wire _5449;
    wire _5451;
    wire _175;
    reg _5447;
    wire _176;
    wire [7:0] _9794;
    wire [2:0] _9789;
    wire [3:0] _5663;
    wire [3:0] _5661;
    wire [3:0] _5664;
    wire [3:0] _5658;
    wire [3:0] _5656;
    wire [3:0] _5659;
    wire [3:0] _5665;
    wire [3:0] _5652;
    wire [3:0] _5650;
    wire [3:0] _5653;
    wire _5645;
    wire [3:0] _5647;
    wire _5642;
    wire [3:0] _5644;
    wire [3:0] _5648;
    wire [3:0] _5654;
    wire [3:0] _5666;
    wire _5638;
    wire [3:0] _5640;
    wire _5635;
    wire [3:0] _5637;
    wire [3:0] _5641;
    wire [3:0] _5667;
    wire [3:0] _5668;
    wire [3:0] _5670;
    wire [3:0] _177;
    reg [3:0] _5634;
    wire [3:0] _178;
    wire _9787;
    wire _5630;
    wire _5618;
    wire _5617;
    wire _5619;
    wire _5620;
    wire _5621;
    wire _5613;
    wire _5612;
    wire _5614;
    wire _5615;
    wire _5616;
    wire _5622;
    wire _5623;
    wire _5609;
    wire _5610;
    wire _5611;
    wire _5624;
    wire _5603;
    wire _5602;
    wire _5604;
    wire _5605;
    wire _5606;
    wire _5607;
    wire _5598;
    wire _5599;
    wire _5600;
    wire _4982;
    wire _4994;
    wire _5601;
    wire _5608;
    wire _5625;
    wire _5588;
    wire _5587;
    wire _5589;
    wire _5590;
    wire _5591;
    wire _5583;
    wire _5582;
    wire _5584;
    wire _5585;
    wire _5586;
    wire _5592;
    wire _5593;
    wire _5579;
    wire _5580;
    wire _5581;
    wire _5594;
    wire _5573;
    wire _5572;
    wire _5574;
    wire _5575;
    wire _5576;
    wire _5577;
    wire _5568;
    wire _5569;
    wire _5570;
    wire _4964;
    wire _4976;
    wire _5571;
    wire _5578;
    wire _5595;
    wire _5563;
    wire _5561;
    wire _5564;
    wire _5565;
    wire _5559;
    wire _5560;
    wire _5566;
    wire _5541;
    wire _5542;
    wire _5543;
    wire _5544;
    wire _5545;
    wire _5539;
    wire _5540;
    wire _5546;
    wire _5531;
    wire _5532;
    wire _5533;
    wire _5534;
    wire _5535;
    wire _5529;
    wire _5530;
    wire _5536;
    wire _5522;
    wire _5523;
    wire _5524;
    wire _5525;
    wire _5526;
    wire _5520;
    wire _5521;
    wire _5527;
    wire _5537;
    wire _5547;
    wire _5567;
    wire _5596;
    wire _5509;
    wire _5510;
    wire _5511;
    wire _5512;
    wire _5513;
    wire _5507;
    wire _5508;
    wire _5514;
    wire _5499;
    wire _5500;
    wire _5501;
    wire _5502;
    wire _5503;
    wire _5497;
    wire _5498;
    wire _5504;
    wire _5490;
    wire _5491;
    wire _5492;
    wire _5493;
    wire _5494;
    wire _5488;
    wire _5489;
    wire _5495;
    wire _5505;
    wire _5515;
    wire _5481;
    wire _5482;
    wire _5483;
    wire _5484;
    wire _5485;
    wire _5475;
    wire _5476;
    wire _5477;
    wire _5478;
    wire _5479;
    wire _5473;
    wire _5474;
    wire _5480;
    wire _5486;
    wire _5516;
    wire _5469;
    wire _5470;
    wire _5466;
    wire _5467;
    wire _5471;
    wire _5517;
    wire _5463;
    wire _5461;
    wire _5460;
    wire _5462;
    wire _5464;
    wire [1:0] _3715;
    wire [3:0] _3716;
    wire [7:0] _3717;
    wire [7:0] _3718;
    wire [1:0] _3712;
    wire [3:0] _3713;
    wire [7:0] _3714;
    wire [7:0] _3719;
    wire [7:0] _3720;
    wire [7:0] _5454;
    wire [3:0] _3767;
    wire [7:0] _3769;
    wire [5:0] _3763;
    wire [7:0] _3765;
    wire [6:0] _3759;
    wire [7:0] _3761;
    wire [7:0] _3756;
    wire [7:0] _3755;
    reg [7:0] _3758;
    wire _3748;
    wire [7:0] _3762;
    wire _3747;
    wire [7:0] _3766;
    wire _3746;
    wire [7:0] _3770;
    wire _3733;
    wire f_a_tx_en;
    wire [7:0] _3771;
    wire [7:0] _3710;
    wire [7:0] _3708;
    wire [7:0] _3707;
    wire [7:0] _3706;
    wire [7:0] _3705;
    reg [7:0] _3709;
    wire [7:0] _3711;
    wire [7:0] _5453;
    wire [7:0] _5455;
    wire _5457;
    wire _5458;
    wire _3702;
    wire f_drive;
    wire _5452;
    wire _5459;
    wire _5465;
    wire _5518;
    wire _5597;
    wire _5626;
    wire _5631;
    wire _5677;
    wire _5673;
    wire _5672;
    wire _5674;
    wire _5675;
    wire _179;
    reg _3945;
    wire _5679;
    wire _180;
    reg _5629;
    wire _181;
    wire [7:0] _9790;
    wire [5:0] _5683;
    wire [1:0] _5680;
    wire [3:0] _5681;
    wire [5:0] _5682;
    wire [5:0] _5684;
    wire [5:0] _182;
    wire [7:0] _9786;
    wire [1:0] _5685;
    wire _5687;
    wire _5688;
    wire _183;
    wire [127:0] _5696;
    wire [127:0] _5695;
    wire [127:0] _5694;
    wire [127:0] _5693;
    wire [511:0] _5697;
    wire [63:0] _5698;
    wire _5699;
    wire [1:0] _5689;
    wire _5691;
    wire _5692;
    wire _5700;
    wire _184;
    wire _5710;
    wire _5712;
    wire _5708;
    wire _5714;
    wire _5715;
    wire _5716;
    wire _5703;
    reg _5704;
    wire _185;
    wire _5705;
    wire _186;
    wire _5706;
    wire _5717;
    wire _5719;
    wire _187;
    reg _5722;
    wire _188;
    wire _5723;
    wire _189;
    wire [1:0] _5724;
    wire _5726;
    wire _5727;
    wire _5728;
    wire _190;
    wire [7:0] _9784;
    wire [7:0] _9782;
    wire [7:0] _9780;
    wire [7:0] _9778;
    wire _5732;
    wire _5730;
    wire _5731;
    wire _5733;
    wire [7:0] _5734;
    wire [7:0] _191;
    reg [7:0] _3069;
    wire [1:0] _9775;
    wire [1:0] _9701;
    wire [2:0] _9700;
    wire [4:0] _9702;
    wire _530;
    wire _525;
    wire _531;
    reg [1:0] _9692;
    wire [1:0] _9684;
    wire [1:0] _9680;
    wire _9671;
    wire [1:0] _9673;
    wire _9670;
    wire [1:0] _9675;
    wire _9669;
    wire [1:0] _9677;
    wire [1:0] _9678;
    wire [1:0] _9681;
    wire _9666;
    wire [1:0] _9668;
    wire _9664;
    wire [1:0] _9682;
    wire _9663;
    wire [1:0] _9685;
    wire _9387;
    wire _9385;
    wire _9388;
    wire _9389;
    wire [7:0] _1791;
    wire _1793;
    wire _1784;
    wire [15:0] _1779;
    wire _1780;
    wire _1781;
    wire _1778;
    wire _1782;
    wire _1785;
    wire _1777;
    wire _1786;
    wire _1774;
    wire _1770;
    wire _1771;
    wire _1768;
    wire _1772;
    wire _1775;
    wire _1766;
    wire [15:0] _1761;
    wire _1762;
    wire _1759;
    wire _1763;
    wire _1757;
    wire _1764;
    wire _1767;
    wire [1:0] _1756;
    reg _1787;
    wire _1755;
    wire _1788;
    wire _1748;
    wire _1747;
    wire _1749;
    wire _1750;
    wire _1751;
    wire [3:0] _1745;
    reg _1752;
    wire _1753;
    wire [15:0] _1740;
    wire _1742;
    wire [16:0] _1734;
    reg [16:0] _1735;
    wire [15:0] _1726;
    wire [15:0] _1725;
    wire _1723;
    wire _1724;
    wire [15:0] _1727;
    wire [16:0] _1728;
    wire [16:0] _1729;
    reg [16:0] _1732;
    wire [16:0] _1736;
    wire _1737;
    wire _1738;
    wire [15:0] _1718;
    wire _1720;
    reg [16:0] _1714;
    wire [13:0] _1706;
    wire [16:0] _1707;
    wire [15:0] _1703;
    wire [15:0] _1702;
    wire _1700;
    wire _1701;
    wire [15:0] _1704;
    wire [16:0] _1705;
    wire [16:0] _1708;
    reg [16:0] _1711;
    wire [16:0] _1715;
    wire [16:0] _1698;
    wire _1716;
    wire _1717;
    wire _1721;
    wire _1739;
    wire [1:0] _1636;
    reg [15:0] _1695;
    wire _1697;
    wire _1743;
    wire [7:0] _1689;
    wire _1691;
    wire _1692;
    wire _1688;
    wire _1693;
    wire [7:0] _1682;
    wire [7:0] _1680;
    wire [7:0] _1681;
    wire [7:0] _1683;
    wire _1685;
    wire _1686;
    wire _1694;
    wire _1744;
    wire _1754;
    wire _1789;
    wire _1790;
    wire _1794;
    wire f_fire3;
    wire [7:0] _1198;
    wire _1200;
    wire _1189;
    wire _1185;
    wire _1186;
    wire _1183;
    wire _1187;
    wire _1190;
    wire _1182;
    wire _1191;
    wire _1171;
    wire _1167;
    wire _1168;
    wire _1165;
    wire _1169;
    wire _1172;
    wire _1163;
    wire [15:0] _1158;
    wire _1159;
    wire _1149;
    wire _1160;
    wire _1147;
    wire _1161;
    wire _1164;
    wire [1:0] _1146;
    reg _1192;
    wire _1145;
    wire _1193;
    wire _963;
    wire _962;
    wire _964;
    wire _965;
    wire _966;
    wire [3:0] _960;
    reg _1140;
    wire _1141;
    wire [15:0] _955;
    wire _957;
    reg [16:0] _950;
    wire [15:0] _941;
    wire [15:0] _940;
    wire _938;
    wire _939;
    wire [15:0] _942;
    wire [16:0] _943;
    wire [16:0] _944;
    reg [16:0] _947;
    wire [16:0] _951;
    wire _952;
    wire _953;
    wire [15:0] _933;
    wire _935;
    reg [16:0] _929;
    wire [16:0] _922;
    wire [15:0] _638;
    wire [15:0] _633;
    wire _631;
    wire _632;
    wire [15:0] _639;
    wire [16:0] _640;
    wire [16:0] _923;
    reg [16:0] _926;
    wire [16:0] _930;
    wire [16:0] _627;
    wire _931;
    wire _932;
    wire _936;
    wire _954;
    wire [1:0] _622;
    reg [15:0] _623;
    wire _625;
    wire _958;
    wire [7:0] _616;
    wire _618;
    wire _619;
    wire _604;
    wire _620;
    wire [7:0] _597;
    wire [7:0] _595;
    wire [7:0] _596;
    wire [7:0] _598;
    wire _600;
    wire [127:0] _9378;
    reg [127:0] _9379;
    reg [2:0] _9370;
    wire [2:0] _9361;
    reg [5:0] _5763;
    wire [5:0] _5759;
    wire [5:0] _5756;
    reg [5:0] _5742;
    wire [5:0] _5735;
    wire [5:0] _5736;
    wire [5:0] _192;
    reg [5:0] _5739;
    wire [5:0] _5743;
    wire [5:0] _193;
    wire _5746;
    wire [5:0] _5747;
    wire [5:0] _5748;
    wire [5:0] _5757;
    wire _5744;
    wire [5:0] _5758;
    wire [5:0] _5760;
    wire [5:0] _194;
    reg [5:0] _3221;
    wire [5:0] _5764;
    wire [5:0] _195;
    wire [5:0] _5752;
    wire [5:0] _5751;
    wire [5:0] _5750;
    wire [5:0] _5749;
    reg [5:0] _5753;
    wire _5754;
    wire _5755;
    wire [2:0] _9357;
    wire _9352;
    wire [2:0] _9354;
    wire [7:0] _3273;
    wire _3275;
    wire _3276;
    wire _3271;
    wire _3272;
    wire f_unexp_now;
    reg _5779;
    wire _5768;
    wire _5769;
    wire _5771;
    wire _5772;
    wire _5767;
    wire _5765;
    wire _5773;
    wire _196;
    reg _5776;
    wire _5780;
    wire _197;
    wire _3269;
    reg [15:0] _9348;
    wire [15:0] _9339;
    wire _9335;
    wire [14:0] _9334;
    wire [15:0] _9336;
    wire [15:0] _9331;
    wire [15:0] _9332;
    wire _9328;
    wire _9329;
    wire _9330;
    wire [15:0] _9333;
    wire _9325;
    wire _9326;
    wire [15:0] _9337;
    wire [2:0] _9086;
    wire [2:0] _9084;
    wire [2:0] _9083;
    wire [2:0] _9082;
    wire [2:0] _9081;
    wire [7:0] _1566;
    wire _1568;
    wire _1559;
    wire _1555;
    wire _1556;
    wire _1553;
    wire _1557;
    wire _1560;
    wire _1552;
    wire _1561;
    wire _1549;
    wire _1545;
    wire _1546;
    wire _1543;
    wire _1547;
    wire _1550;
    wire _1541;
    wire [15:0] _1536;
    wire _1537;
    wire _1527;
    wire _1538;
    wire _1525;
    wire _1539;
    wire _1542;
    wire [1:0] _1524;
    reg _1562;
    wire _1523;
    wire _1563;
    wire _1516;
    wire _1515;
    wire _1517;
    wire _1518;
    wire _1519;
    wire [3:0] _1513;
    reg _1520;
    wire _1521;
    wire [15:0] _1508;
    wire _1510;
    reg [16:0] _1503;
    wire [15:0] _1494;
    wire [15:0] _1493;
    wire _1491;
    wire _1492;
    wire [15:0] _1495;
    wire [16:0] _1496;
    wire [16:0] _1497;
    reg [16:0] _1500;
    wire [16:0] _1504;
    wire _1505;
    wire _1506;
    wire [15:0] _1486;
    wire _1488;
    reg [16:0] _1482;
    wire [16:0] _1475;
    wire [15:0] _1427;
    wire [15:0] _1426;
    wire _1424;
    wire _1425;
    wire [15:0] _1428;
    wire [16:0] _1429;
    wire [16:0] _1476;
    reg [16:0] _1479;
    wire [16:0] _1483;
    wire [16:0] _1422;
    wire _1484;
    wire _1485;
    wire _1489;
    wire _1507;
    wire [1:0] _1418;
    reg [15:0] _1419;
    wire _1421;
    wire _1511;
    wire [7:0] _1412;
    wire _1414;
    wire _1415;
    wire _1411;
    wire _1416;
    wire [7:0] _1405;
    wire [7:0] _1403;
    wire [7:0] _1404;
    wire [7:0] _1406;
    wire _1408;
    wire _1409;
    wire _1417;
    wire _1512;
    wire _1522;
    wire _1564;
    wire _1565;
    wire _1569;
    wire f_fire2;
    wire [1:0] _1573;
    wire [1:0] f_policy;
    wire _1232;
    wire f_valid3;
    wire [7:0] _1222;
    wire f_valid2;
    wire [7:0] _1216;
    wire [7:0] _1210;
    wire [7:0] _1204;
    wire [7:0] _1205;
    wire [7:0] _1211;
    wire [7:0] _1217;
    wire [7:0] f_relevant;
    wire [7:0] _1224;
    wire _1226;
    wire _1227;
    wire f_amb_now;
    wire _1229;
    wire _1233;
    wire [7:0] _1196;
    reg [7:0] _5795;
    wire [7:0] _5785;
    wire [7:0] _5786;
    wire _5782;
    wire [7:0] _5784;
    wire _5781;
    wire [7:0] _5787;
    wire [7:0] _5789;
    wire [7:0] _198;
    reg [7:0] _5792;
    wire [7:0] _5796;
    wire [7:0] _199;
    wire [7:0] f_multi_eff;
    wire [7:0] _1398;
    wire _1400;
    wire _1391;
    wire _1387;
    wire _1388;
    wire _1385;
    wire _1389;
    wire _1392;
    wire [3:0] _1178;
    wire [3:0] _1177;
    wire [3:0] _1179;
    wire [15:0] _1173;
    wire _5801;
    wire _5800;
    wire _5802;
    wire _5799;
    wire _5803;
    wire _5798;
    wire _5804;
    wire [14:0] _5797;
    wire [15:0] _5805;
    wire [15:0] _200;
    reg [15:0] _1175;
    wire [3:0] _1176;
    wire [3:0] _1180;
    wire _1384;
    wire _1393;
    wire _1381;
    wire _1377;
    wire _1378;
    wire _1375;
    wire _1379;
    wire _1382;
    wire _1373;
    wire [15:0] _1368;
    wire _1369;
    wire _1359;
    wire _1370;
    wire _1357;
    wire _1371;
    wire _1374;
    wire [1:0] _1356;
    reg _1394;
    reg [1:0] _5808;
    wire [1:0] _201;
    wire _5815;
    wire [1:0] _5810;
    wire [1:0] _5809;
    wire [1:0] _5811;
    wire [1:0] _5812;
    wire [1:0] _202;
    reg [1:0] _5816;
    wire [1:0] _203;
    wire [1:0] _5817;
    wire [1:0] _204;
    wire _1144;
    wire _1355;
    wire _1395;
    wire [5:0] _5819;
    wire [5:0] _5818;
    wire _5820;
    wire _5821;
    wire [7:0] _5822;
    wire [7:0] _205;
    reg [7:0] _1134;
    wire [7:0] _1135;
    wire [7:0] _1136;
    wire _1138;
    wire _1127;
    wire _1128;
    wire _1129;
    wire _1130;
    wire _5826;
    wire _5824;
    wire _5827;
    wire _5829;
    wire _5831;
    wire _206;
    reg _1126;
    wire _1131;
    wire f_flag15;
    wire [7:0] _6356;
    wire _6357;
    wire [7:0] _6314;
    wire [7:0] _6315;
    wire [15:0] _6316;
    wire [15:0] _6310;
    wire [14:0] _6308;
    wire [15:0] _6309;
    wire [15:0] _6311;
    wire [14:0] _6305;
    wire [15:0] _6306;
    wire [14:0] _6298;
    wire [15:0] _6299;
    wire [15:0] _6301;
    wire [14:0] _6295;
    wire [15:0] _6296;
    wire [14:0] _6288;
    wire [15:0] _6289;
    wire [15:0] _6291;
    wire [14:0] _6285;
    wire [15:0] _6286;
    wire [14:0] _6278;
    wire [15:0] _6279;
    wire [15:0] _6281;
    wire [14:0] _6275;
    wire [15:0] _6276;
    wire [14:0] _6268;
    wire [15:0] _6269;
    wire [15:0] _6271;
    wire [14:0] _6265;
    wire [15:0] _6266;
    wire [14:0] _6258;
    wire [15:0] _6259;
    wire [15:0] _6261;
    wire [14:0] _6255;
    wire [15:0] _6256;
    wire [14:0] _6248;
    wire [15:0] _6249;
    wire [15:0] _6251;
    wire [14:0] _6245;
    wire [15:0] _6246;
    wire [14:0] _6238;
    wire [15:0] _6239;
    wire [15:0] _6241;
    wire [14:0] _6235;
    wire [15:0] _6236;
    wire [15:0] _6231;
    wire [15:0] _6232;
    wire _6233;
    wire [15:0] _6242;
    wire _6243;
    wire [15:0] _6252;
    wire _6253;
    wire [15:0] _6262;
    wire _6263;
    wire [15:0] _6272;
    wire _6273;
    wire [15:0] _6282;
    wire _6283;
    wire [15:0] _6292;
    wire _6293;
    wire [15:0] _6302;
    wire _6303;
    wire [15:0] _6312;
    wire [7:0] _6226;
    wire [6:0] _6223;
    wire [7:0] _6225;
    wire [7:0] _6227;
    wire [6:0] _6220;
    wire [7:0] _6222;
    wire [6:0] _6213;
    wire [7:0] _6215;
    wire [7:0] _6217;
    wire [6:0] _6210;
    wire [7:0] _6212;
    wire [6:0] _6203;
    wire [7:0] _6205;
    wire [7:0] _6207;
    wire [6:0] _6200;
    wire [7:0] _6202;
    wire [6:0] _6193;
    wire [7:0] _6195;
    wire [7:0] _6197;
    wire [6:0] _6190;
    wire [7:0] _6192;
    wire [6:0] _6183;
    wire [7:0] _6185;
    wire [7:0] _6187;
    wire [6:0] _6180;
    wire [7:0] _6182;
    wire [6:0] _6173;
    wire [7:0] _6175;
    wire [7:0] _6177;
    wire [6:0] _6170;
    wire [7:0] _6172;
    wire [6:0] _6163;
    wire [7:0] _6165;
    wire [7:0] _6167;
    wire [6:0] _6160;
    wire [7:0] _6162;
    wire [6:0] _6153;
    wire [7:0] _6155;
    wire [7:0] _6157;
    wire [6:0] _6150;
    wire [7:0] _6152;
    reg [7:0] _6146;
    wire _5859;
    wire [7:0] _6147;
    wire [7:0] _5858;
    wire [7:0] _6148;
    wire _6149;
    wire [7:0] _6158;
    wire _6159;
    wire [7:0] _6168;
    wire _6169;
    wire [7:0] _6178;
    wire _6179;
    wire [7:0] _6188;
    wire _6189;
    wire [7:0] _6198;
    wire _6199;
    wire [7:0] _6208;
    wire _6209;
    wire [7:0] _6218;
    wire _6219;
    wire [7:0] _6228;
    wire [15:0] _6229;
    wire _5852;
    wire [15:0] _5855;
    wire _6320;
    wire [15:0] _6322;
    wire [15:0] _6318;
    wire [15:0] _6323;
    wire [15:0] _207;
    reg [15:0] _4721;
    wire _6347;
    wire _6343;
    wire _6341;
    wire _6339;
    wire _6342;
    wire _6344;
    reg _6336;
    wire _6333;
    wire _6337;
    wire _6328;
    reg _6331;
    wire _6338;
    wire _6345;
    wire _6349;
    wire _6351;
    wire _208;
    reg _5850;
    wire [15:0] _5856;
    reg [15:0] _6317;
    wire _6355;
    wire _6353;
    wire _6358;
    wire _5842;
    wire _5843;
    reg _5846;
    wire _5838;
    reg _5841;
    wire _5837;
    wire _5847;
    wire _6359;
    wire [1:0] _5833;
    wire _5835;
    wire _1118;
    wire _1119;
    wire _1120;
    wire _1121;
    wire _5832;
    wire _5836;
    wire _6361;
    wire _209;
    reg _1117;
    wire _1122;
    wire _1110;
    wire _1111;
    wire _1112;
    wire _1113;
    wire _6390;
    wire _6391;
    wire _6392;
    wire _6393;
    wire _6395;
    wire _6397;
    wire _210;
    reg _1109;
    wire _1114;
    wire [2:0] _6401;
    wire [3:0] _6398;
    wire _6400;
    wire [2:0] _6402;
    wire [2:0] _6403;
    wire [2:0] _211;
    reg [2:0] _1102;
    wire [1:0] _1103;
    wire _1105;
    wire _1106;
    wire _1123;
    reg [7:0] _6412;
    wire [7:0] _6404;
    wire [7:0] _6406;
    wire [7:0] _212;
    reg [7:0] _6409;
    wire [7:0] _6413;
    wire [7:0] f_prev_rx;
    wire [7:0] _1094;
    wire [7:0] _1095;
    wire [7:0] _1096;
    wire _1098;
    wire _1089;
    wire _1090;
    wire _1091;
    wire _1092;
    wire [31:0] _6459;
    wire _6460;
    wire [15:0] _6454;
    wire [15:0] _6455;
    wire [15:0] _6456;
    wire _6458;
    wire _6461;
    wire _6429;
    wire _6430;
    wire _6432;
    wire _6433;
    wire _6434;
    wire _6435;
    wire _6437;
    wire _214;
    reg g_crc_bad;
    wire _6431;
    wire _6448;
    wire [5:0] _6446;
    wire _6447;
    wire _6449;
    wire _6450;
    wire _6451;
    wire _6452;
    wire _6453;
    wire _6441;
    wire _6439;
    wire _6438;
    wire _6440;
    wire _6442;
    wire _215;
    reg g_resid_chk;
    wire _6462;
    wire _6464;
    wire _6466;
    wire _216;
    reg _1088;
    wire _1093;
    wire f_flag13;
    wire _1081;
    wire _1082;
    wire _1083;
    wire _1084;
    wire _1085;
    wire _1071;
    wire _1072;
    wire _1073;
    wire _1074;
    wire _6470;
    wire _6468;
    wire _6471;
    wire _6473;
    wire _6475;
    wire _217;
    reg _1070;
    wire _1075;
    wire _1063;
    wire _1064;
    wire _1065;
    wire _1066;
    wire _6504;
    wire _6505;
    wire _6506;
    wire _6507;
    wire _6509;
    wire _6511;
    wire _218;
    reg _1062;
    wire _1067;
    wire _1055;
    wire _1056;
    wire _1057;
    wire _1058;
    wire _6558;
    wire [15:0] _6552;
    wire [15:0] _6553;
    wire [15:0] _6554;
    wire _6556;
    wire _6559;
    wire _6527;
    wire _6528;
    wire _6530;
    wire _6531;
    wire _6532;
    wire _6533;
    wire _6535;
    wire _219;
    reg g_crc_bad_0;
    wire _6529;
    wire _6546;
    wire _6545;
    wire _6547;
    wire _6548;
    wire _6549;
    wire _6550;
    wire _6551;
    wire _6539;
    wire _6537;
    wire _6536;
    wire _6538;
    wire _6540;
    wire _220;
    reg g_resid_chk_0;
    wire _6560;
    wire _6562;
    wire _6564;
    wire _221;
    reg _1054;
    wire _1059;
    wire _1047;
    wire _1048;
    wire _1049;
    wire _1050;
    wire _1051;
    wire [5:0] _6566;
    wire [5:0] _6565;
    wire _6567;
    wire _6568;
    wire [7:0] _6569;
    wire [7:0] _222;
    reg [7:0] _1037;
    wire [7:0] _1034;
    wire [7:0] _1038;
    wire [3:0] _6570;
    wire _6571;
    wire [7:0] _6572;
    wire [7:0] _6573;
    wire [7:0] _223;
    reg [7:0] _1029;
    wire [6:0] _1030;
    wire [7:0] _1031;
    wire _1026;
    wire [7:0] _1032;
    wire [7:0] _1033;
    wire [7:0] _1039;
    wire f_match_a;
    wire _1022;
    wire _1020;
    wire _1018;
    wire _1016;
    wire _1014;
    wire _1012;
    wire _1010;
    reg [7:0] _6676;
    wire _6590;
    wire _6588;
    wire _6591;
    wire _6592;
    wire [7:0] _6668;
    wire [7:0] _6670;
    wire [7:0] _224;
    reg [7:0] _6673;
    wire [7:0] _6677;
    wire [7:0] _225;
    wire _1009;
    wire _1011;
    wire _1013;
    wire _1015;
    wire _1017;
    wire _1019;
    wire _1021;
    wire _1023;
    reg _6685;
    wire _6582;
    wire _6580;
    wire _6579;
    wire _6581;
    wire _6583;
    wire _6576;
    wire _6575;
    wire _6577;
    wire _6584;
    wire _6585;
    wire _6586;
    wire _6679;
    wire _226;
    reg _6682;
    wire _6686;
    wire _227;
    wire _1024;
    wire _1007;
    wire _1005;
    wire _1003;
    wire _1001;
    wire _999;
    wire _997;
    wire _995;
    wire _994;
    wire _996;
    wire _998;
    wire _1000;
    wire _1002;
    wire _1004;
    wire _1006;
    wire _1008;
    wire _993;
    wire f_flag6;
    wire [5:0] _6728;
    wire [5:0] _6726;
    wire [5:0] _6729;
    wire [5:0] _6722;
    wire [5:0] _6723;
    wire _6718;
    wire _6712;
    wire _6713;
    wire _6701;
    wire _6700;
    wire _6702;
    wire _6691;
    wire _6696;
    wire _6703;
    wire _6688;
    wire _6687;
    wire _6689;
    wire _6690;
    wire _6705;
    wire _228;
    reg _6699;
    wire _6714;
    wire _6711;
    wire _6715;
    wire _6708;
    wire _6709;
    wire _6326;
    wire _6324;
    wire _6325;
    wire _6327;
    wire _6692;
    reg _6695;
    wire _6706;
    wire _6707;
    wire _6710;
    wire _6716;
    wire _229;
    wire _6719;
    wire _6717;
    wire _6720;
    wire [5:0] _6731;
    reg [5:0] _6734;
    wire [5:0] f_rx_rc;
    wire _3378;
    wire _3379;
    wire _6736;
    wire _5387;
    wire _5388;
    wire _6737;
    wire _6740;
    wire _231;
    reg _3376;
    wire _3380;
    wire _3360;
    wire _3358;
    wire _6747;
    wire _6743;
    wire _6741;
    wire _6742;
    wire _6744;
    wire _6748;
    wire f_rx_push;
    wire _3359;
    wire _3361;
    wire _6724;
    wire [5:0] _6730;
    wire [5:0] _6749;
    reg [5:0] _6752;
    wire [5:0] f_rx_used;
    wire _987;
    wire _992;
    wire _970;
    reg [7:0] _6801;
    wire [6:0] _6791;
    wire [7:0] _6792;
    wire [3:0] _6787;
    wire [7:0] _6788;
    wire [5:0] _6784;
    wire [7:0] _6785;
    wire [6:0] _6781;
    wire [7:0] _6782;
    wire [1:0] _3752;
    wire _3750;
    wire [1:0] _3753;
    reg [7:0] _6790;
    wire [7:0] _6793;
    wire _6779;
    wire _6778;
    wire _6777;
    wire _6776;
    wire _6775;
    wire _6774;
    wire _6773;
    wire _6772;
    wire [7:0] _6780;
    wire _6758;
    wire _6760;
    wire _6762;
    wire _234;
    reg f_tb_ok;
    wire _6137;
    wire _6138;
    wire [1:0] _6139;
    wire [3:0] _6140;
    wire [7:0] _6141;
    wire _6766;
    wire _6768;
    wire _6770;
    wire _235;
    reg f_tb_infl;
    wire [7:0] _6771;
    wire [7:0] _236;
    reg [7:0] f_tb_q;
    wire [7:0] _6142;
    wire [7:0] _6133;
    wire [7:0] _6143;
    reg [7:0] _6794;
    wire [7:0] _6795;
    wire [7:0] _237;
    reg [7:0] _6798;
    wire [7:0] _6802;
    wire [7:0] f_tx_sr;
    wire _969;
    reg [7:0] _6834;
    wire [7:0] _6803;
    wire _6807;
    wire [7:0] _6808;
    wire [7:0] _6809;
    wire [7:0] _239;
    reg [7:0] _6805;
    wire [7:0] _6828;
    wire _6814;
    wire [7:0] _6815;
    wire [7:0] _6816;
    wire [7:0] _240;
    reg [7:0] _6812;
    wire _6826;
    wire [7:0] _6829;
    wire [7:0] _6825;
    wire [1:0] _6822;
    wire [1:0] _6820;
    wire [1:0] _6819;
    wire [1:0] _6818;
    wire [1:0] _6817;
    reg [1:0] _6821;
    wire [1:0] _6823;
    reg [7:0] _6830;
    wire [7:0] _6831;
    wire [7:0] _241;
    reg [7:0] _4724;
    wire [7:0] _6835;
    wire [7:0] _242;
    wire _968;
    reg _9079;
    wire f_tx_head_mark;
    wire [8:0] _9070;
    wire _9071;
    wire _984;
    wire [5:0] _9045;
    wire [5:0] _9043;
    wire [5:0] _9046;
    wire _4747;
    wire _5935;
    wire _5932;
    wire _6841;
    wire _243;
    reg _5209;
    wire _5933;
    wire _4740;
    wire _4739;
    wire _4741;
    wire _4742;
    wire _4743;
    wire _4735;
    wire _4734;
    wire _4736;
    wire _4737;
    wire _4738;
    wire _4744;
    wire _4730;
    wire _4731;
    wire _2572;
    wire [2:0] _2566;
    wire _2561;
    wire g_tx_bit;
    wire _2562;
    wire _2563;
    wire _2564;
    wire [2:0] _2567;
    wire _2569;
    wire _2570;
    wire _2532;
    wire _2531;
    wire _2533;
    wire _2571;
    wire _2573;
    reg _2576;
    wire _2518;
    wire _2519;
    wire _2508;
    wire [5:0] _2495;
    wire _2500;
    wire _2501;
    wire [9:0] _2491;
    wire _2493;
    wire _2494;
    wire _2502;
    wire _2468;
    wire _9032;
    wire _9033;
    wire _9034;
    wire [1:0] _9037;
    wire _9025;
    wire _9026;
    wire _9027;
    wire _9028;
    wire [1:0] _9030;
    wire [2:0] _9011;
    wire [2:0] _9008;
    wire _9004;
    wire _9002;
    wire _9003;
    wire _9005;
    wire [2:0] _9009;
    wire _9000;
    wire [2:0] _9012;
    wire _9013;
    wire [2:0] _8994;
    wire _8990;
    wire _8988;
    wire _8989;
    wire _8991;
    wire [2:0] _8995;
    wire _8986;
    wire [2:0] _8997;
    wire _8998;
    wire _9014;
    wire _9015;
    wire _9016;
    wire _8982;
    wire _8980;
    wire _8983;
    wire [15:0] _8975;
    wire _8976;
    wire _8973;
    wire _8977;
    wire _8971;
    wire _8969;
    wire _8970;
    wire _8972;
    wire _8978;
    wire _8984;
    wire _9017;
    wire [1:0] _9019;
    wire [1:0] _9021;
    wire [1:0] _8965;
    wire _8959;
    wire [1:0] _8961;
    wire [1:0] _8963;
    wire [1:0] _8966;
    wire _6873;
    wire _6874;
    wire _244;
    reg _6844;
    wire _6886;
    wire _6884;
    wire _6885;
    reg _6887;
    wire _6888;
    wire _6889;
    wire _6881;
    wire _6878;
    wire _6875;
    wire _6876;
    wire _6879;
    wire _6880;
    wire _6882;
    wire _6890;
    wire _6892;
    wire _6894;
    wire _6896;
    wire _6898;
    wire _245;
    reg f_lane0_out;
    wire _3847;
    wire _3848;
    wire _3843;
    wire _3844;
    wire _3840;
    wire _3838;
    wire _8926;
    wire _8927;
    wire _8928;
    wire [1:0] _8931;
    wire _8919;
    wire _8920;
    wire _8921;
    wire _8922;
    wire [1:0] _8924;
    wire [2:0] _8905;
    wire [2:0] _8902;
    wire _8898;
    wire _8896;
    wire _8897;
    wire _8899;
    wire [2:0] _8903;
    wire _8894;
    wire [2:0] _8906;
    wire _8907;
    wire [2:0] _8888;
    wire _8884;
    wire _8882;
    wire _8883;
    wire _8885;
    wire [2:0] _8889;
    wire _8880;
    wire [2:0] _8891;
    wire _8892;
    wire _8908;
    wire _8909;
    wire _8910;
    wire _8876;
    wire _8874;
    wire _8877;
    wire [15:0] _8869;
    wire _8870;
    wire _8867;
    wire _8871;
    wire _8865;
    wire _8863;
    wire _8864;
    wire _8866;
    wire _8872;
    wire _8878;
    wire _8911;
    wire [1:0] _8913;
    wire [1:0] _8915;
    wire [1:0] _8859;
    wire _8853;
    wire [1:0] _8855;
    wire [1:0] _8857;
    wire [1:0] _8860;
    wire [1:0] _8862;
    wire _2769;
    wire _2766;
    wire [13:0] _2757;
    wire [15:0] _2758;
    wire [14:0] _2754;
    wire [15:0] _2755;
    wire [15:0] _2759;
    wire [14:0] _2751;
    wire [15:0] _2752;
    wire _2749;
    wire [15:0] _2760;
    reg [15:0] _2763;
    wire _2764;
    wire _2748;
    wire _2765;
    wire _2767;
    wire _2770;
    wire _8809;
    wire _8807;
    wire _8805;
    wire _8806;
    wire _8808;
    wire _8810;
    wire _8803;
    wire _8804;
    wire _8811;
    wire _8812;
    wire _5119;
    wire _5120;
    wire [2:0] _2817;
    wire [2:0] _8782;
    wire [2:0] _8783;
    wire [2:0] _8778;
    wire _8774;
    wire _8772;
    wire _8773;
    wire _8775;
    wire [2:0] _8779;
    wire _8770;
    wire [2:0] _8784;
    wire [2:0] _8785;
    wire [2:0] _8764;
    wire [2:0] _8765;
    wire [2:0] _8760;
    wire _8756;
    wire _8754;
    wire _8755;
    wire _8757;
    wire [2:0] _8761;
    wire _8752;
    wire [2:0] _8766;
    wire [2:0] _8767;
    wire _2896;
    wire _8737;
    wire _2109;
    wire _2003;
    wire _8338;
    wire _5005;
    wire _2445;
    wire _2444;
    wire _2443;
    wire _2442;
    wire _2441;
    wire _2440;
    wire _2439;
    wire _3827;
    wire _3820;
    wire _7133;
    wire _6930;
    wire _6931;
    wire _246;
    reg _6901;
    wire _7120;
    wire _7118;
    wire _7119;
    wire _6934;
    wire _6932;
    wire _6933;
    wire _6935;
    wire _6937;
    wire _247;
    reg g_last;
    wire _5117;
    wire _5114;
    wire _5118;
    wire _6926;
    wire _6925;
    wire _6924;
    wire _6923;
    wire _6922;
    wire _6921;
    wire _6920;
    wire _6916;
    wire _6915;
    wire _6914;
    wire _6913;
    wire _6912;
    wire _6911;
    wire _6910;
    wire _6909;
    wire [7:0] _6917;
    wire [7:0] _6918;
    wire _6919;
    reg _6927;
    wire _6427;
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
    wire [7:0] _248;
    reg [7:0] _6940;
    wire _6963;
    wire _6964;
    wire [4:0] _6959;
    wire _6961;
    wire _6956;
    wire _6958;
    wire _6962;
    wire _6965;
    wire [7:0] _6966;
    wire [7:0] _6967;
    wire [7:0] _249;
    reg [7:0] _6955;
    wire _6978;
    wire _6979;
    wire [4:0] _6974;
    wire _6976;
    wire _6971;
    wire _6973;
    wire _6977;
    wire _6980;
    wire [7:0] _6981;
    wire [7:0] _6982;
    wire [7:0] _250;
    reg [7:0] _6970;
    wire _6993;
    wire _6994;
    wire [4:0] _6989;
    wire _6991;
    wire _6986;
    wire _6988;
    wire _6992;
    wire _6995;
    wire [7:0] _6996;
    wire [7:0] _6997;
    wire [7:0] _251;
    reg [7:0] _6985;
    wire [31:0] _7105;
    wire [30:0] _7098;
    wire [31:0] _7100;
    wire _7091;
    wire _7092;
    wire [31:0] _7094;
    wire [30:0] _7088;
    wire [31:0] _7090;
    wire [31:0] _7095;
    wire [5:0] _7080;
    wire _7085;
    wire _7086;
    wire [9:0] _7075;
    wire _7077;
    wire _7078;
    wire _7074;
    wire _7079;
    wire _7087;
    wire [31:0] _7096;
    wire [31:0] _7097;
    wire [31:0] _7101;
    wire [31:0] _7102;
    wire [31:0] _7103;
    wire _7008;
    wire _7009;
    wire [4:0] _7004;
    wire _7006;
    wire _7001;
    wire _7003;
    wire _7007;
    wire _7010;
    wire [7:0] _7011;
    wire [7:0] _7012;
    wire [7:0] _252;
    reg [7:0] _7000;
    wire _7023;
    wire _7024;
    wire [4:0] _7019;
    wire _7021;
    wire _7016;
    wire _7018;
    wire _7022;
    wire _7025;
    wire [7:0] _7026;
    wire [7:0] _7027;
    wire [7:0] _253;
    reg [7:0] _7015;
    wire _7038;
    wire _7039;
    wire [4:0] _7034;
    wire _7036;
    wire _7031;
    wire _7033;
    wire _7037;
    wire _7040;
    wire [7:0] _7041;
    wire [7:0] _7042;
    wire [7:0] _254;
    reg [7:0] _7030;
    wire _7053;
    wire _7054;
    wire [4:0] _7049;
    wire _7051;
    wire _7046;
    wire _7048;
    wire _7052;
    wire _7055;
    wire [7:0] _7056;
    wire [7:0] _7057;
    wire [7:0] _255;
    reg [7:0] _7045;
    wire [31:0] _7067;
    wire _7064;
    wire _7065;
    wire [31:0] _7068;
    wire [30:0] _7061;
    wire [31:0] _7063;
    wire [31:0] _7069;
    wire [30:0] _7058;
    wire [31:0] _7060;
    wire [31:0] _7070;
    wire [31:0] _7071;
    wire [31:0] _7072;
    wire [31:0] _7073;
    wire [31:0] _7104;
    wire [31:0] _7106;
    wire [31:0] _7108;
    wire [31:0] _256;
    reg [31:0] g_crc;
    wire _6426;
    wire _6428;
    wire _6928;
    wire _6929;
    reg _7121;
    wire _7122;
    wire _7123;
    wire _2802;
    wire _2801;
    wire _2800;
    wire _2799;
    wire _2798;
    wire _2797;
    wire _2796;
    wire _2795;
    wire [2:0] _2794;
    reg f_samp1;
    wire _2791;
    wire _2792;
    reg _2788;
    wire _2789;
    wire _2781;
    wire _2780;
    wire _2779;
    wire _2778;
    wire _2777;
    wire _2776;
    wire _2775;
    wire _2774;
    wire [2:0] _2773;
    reg _2782;
    reg _2785;
    wire _2790;
    wire _2772;
    wire _2793;
    wire _2804;
    wire _2903;
    wire _2900;
    wire _2899;
    wire _2901;
    wire _2904;
    wire _2905;
    wire _2898;
    wire _2906;
    wire _2907;
    wire _7115;
    wire _7112;
    wire _7109;
    wire _7110;
    wire _7113;
    wire _7114;
    wire _7116;
    wire _7124;
    wire _7126;
    wire _7128;
    wire _7130;
    wire _7132;
    wire _257;
    reg f_lane1_out;
    wire _3793;
    wire _3794;
    wire _3789;
    wire _3790;
    wire _3786;
    wire _3784;
    wire _3782;
    wire _3783;
    wire _3785;
    wire _3787;
    wire _3791;
    wire _3792;
    wire _3795;
    wire _3796;
    wire _3797;
    wire _3814;
    wire _7135;
    wire _258;
    reg g_ck_slot;
    wire _3818;
    wire _3816;
    wire _3815;
    wire _3817;
    wire _3819;
    wire _3821;
    wire _3825;
    wire _3826;
    wire f_strobe1;
    wire _3881;
    wire _2409;
    wire _2406;
    wire [13:0] _2397;
    wire [15:0] _2398;
    wire [14:0] _2394;
    wire [15:0] _2395;
    wire [15:0] _2399;
    wire [14:0] _2391;
    wire [15:0] _2392;
    wire _2389;
    wire [15:0] _2400;
    reg [15:0] _2403;
    wire _2404;
    wire _2388;
    wire _2405;
    wire _2407;
    wire _2410;
    wire _2269;
    wire _2411;
    wire _2448;
    wire _3874;
    wire _7136;
    wire _3850;
    wire _3851;
    wire _3868;
    wire _7138;
    wire _259;
    reg g_ck_slot_0;
    wire _3872;
    wire _3870;
    wire _3869;
    wire _3871;
    wire _3873;
    wire _3875;
    wire _3879;
    wire _3880;
    wire f_strobe0;
    wire _7139;
    wire _260;
    wire [6:0] _7193;
    wire [7:0] _7194;
    wire _7187;
    wire _7182;
    wire _7183;
    wire _7184;
    wire _7185;
    wire _7188;
    wire _7189;
    wire _7190;
    wire _7178;
    wire _7173;
    wire _7174;
    wire _7175;
    wire _7176;
    wire _7179;
    wire _7180;
    wire _7181;
    wire _7191;
    wire _7164;
    wire _7165;
    wire _7166;
    wire _7167;
    wire _7168;
    wire _7169;
    wire _7170;
    wire _7161;
    wire _7156;
    wire _7157;
    wire _7158;
    wire _7159;
    wire _7162;
    wire _7163;
    wire _7171;
    wire _7148;
    wire _7149;
    wire _7150;
    wire _7151;
    wire _7152;
    wire _7153;
    wire _7154;
    wire _7145;
    wire _7140;
    wire _7141;
    wire _7142;
    wire _7143;
    wire _7146;
    wire _7147;
    wire _7155;
    wire _7172;
    wire _7192;
    wire _261;
    wire [7:0] _7196;
    wire [7:0] _262;
    reg [7:0] f_strobes;
    wire _2438;
    wire [2:0] _2434;
    reg f_samp0;
    wire _2431;
    wire _2432;
    reg _2428;
    wire _2429;
    wire _2421;
    wire _2420;
    wire _2419;
    wire _2418;
    wire _2417;
    wire _2416;
    wire _2415;
    wire _2414;
    wire [2:0] _2413;
    reg _2422;
    reg _2425;
    wire _2430;
    wire _2412;
    wire _2433;
    wire _2447;
    wire _2546;
    wire _2543;
    wire _2542;
    wire _2544;
    wire _2547;
    wire _2548;
    wire _8249;
    wire _8247;
    wire _8245;
    wire _8246;
    wire _8248;
    wire _8250;
    wire _8243;
    wire _8244;
    wire _8251;
    wire _8252;
    wire _5078;
    wire _5079;
    wire [2:0] _2460;
    wire [2:0] _8222;
    wire [2:0] _8223;
    wire [2:0] _8218;
    wire _8214;
    wire _8212;
    wire _8213;
    wire _8215;
    wire [2:0] _8219;
    wire _8210;
    wire [2:0] _8224;
    wire [2:0] _8225;
    wire [2:0] _8204;
    wire [2:0] _8205;
    wire [2:0] _8200;
    wire _7199;
    wire _7197;
    wire _7198;
    wire _7200;
    wire _7202;
    wire _263;
    reg g_last_0;
    wire _5076;
    wire _5073;
    wire _5077;
    wire _6869;
    wire _6868;
    wire _6867;
    wire _6866;
    wire _6865;
    wire _6864;
    wire _6863;
    wire _6859;
    wire _6858;
    wire _6857;
    wire _6856;
    wire _6855;
    wire _6854;
    wire _6853;
    wire _7234;
    wire _7236;
    wire _7238;
    wire _264;
    reg _2002;
    wire [7:0] _7242;
    wire [7:0] _265;
    reg [7:0] _7241;
    wire [7:0] _266;
    wire _6127;
    wire _6128;
    wire [8:0] _6125;
    reg [8:0] _6129;
    wire _6121;
    wire _6122;
    reg [8:0] _6123;
    wire _6115;
    wire _6116;
    reg [8:0] _6117;
    wire _6109;
    wire _6110;
    reg [8:0] _6111;
    wire _6103;
    wire _6104;
    reg [8:0] _6105;
    wire _6097;
    wire _6098;
    reg [8:0] _6099;
    wire _6091;
    wire _6092;
    reg [8:0] _6093;
    wire _6085;
    wire _6086;
    reg [8:0] _6087;
    wire _6079;
    wire _6080;
    reg [8:0] _6081;
    wire _6073;
    wire _6074;
    reg [8:0] _6075;
    wire _6067;
    wire _6068;
    reg [8:0] _6069;
    wire _6061;
    wire _6062;
    reg [8:0] _6063;
    wire _6055;
    wire _6056;
    reg [8:0] _6057;
    wire _6049;
    wire _6050;
    reg [8:0] _6051;
    wire _6043;
    wire _6044;
    reg [8:0] _6045;
    wire _6037;
    wire _6038;
    reg [8:0] _6039;
    wire _6031;
    wire _6032;
    reg [8:0] _6033;
    wire _6025;
    wire _6026;
    reg [8:0] _6027;
    wire _6019;
    wire _6020;
    reg [8:0] _6021;
    wire _6013;
    wire _6014;
    reg [8:0] _6015;
    wire _6007;
    wire _6008;
    reg [8:0] _6009;
    wire _6001;
    wire _6002;
    reg [8:0] _6003;
    wire _5995;
    wire _5996;
    reg [8:0] _5997;
    wire _5989;
    wire _5990;
    reg [8:0] _5991;
    wire _5983;
    wire _5984;
    reg [8:0] _5985;
    wire _5977;
    wire _5978;
    reg [8:0] _5979;
    wire _5971;
    wire _5972;
    reg [8:0] _5973;
    wire _5965;
    wire _5966;
    reg [8:0] _5967;
    wire _5959;
    wire _5960;
    reg [8:0] _5961;
    wire _5953;
    wire _5954;
    reg [8:0] _5955;
    wire _5947;
    wire _5948;
    reg [8:0] _5949;
    wire [4:0] _7244;
    wire [4:0] _7245;
    wire [4:0] _267;
    reg [4:0] _5939;
    wire _5941;
    wire _5942;
    wire [7:0] _7253;
    wire [7:0] _7251;
    wire [7:0] _7254;
    wire [7:0] _268;
    reg [7:0] _7250;
    wire [6:0] _7456;
    wire [7:0] _7457;
    wire [6:0] _7454;
    wire [7:0] _7455;
    wire _6902;
    wire [7:0] _7458;
    wire [7:0] _7459;
    wire [7:0] _7460;
    wire [7:0] _7461;
    wire [7:0] _7462;
    wire [7:0] _3355;
    wire [7:0] _3354;
    wire [7:0] _3353;
    wire [7:0] _3352;
    wire [7:0] _3351;
    wire [7:0] _3350;
    wire [7:0] _3349;
    wire [7:0] _3348;
    wire [7:0] _3347;
    wire [7:0] _3346;
    wire [7:0] _3345;
    wire [7:0] _3344;
    wire [7:0] _3343;
    wire [7:0] _3342;
    wire [7:0] _3341;
    wire [7:0] _3340;
    wire [11:0] _2173;
    wire [11:0] _7255;
    wire [11:0] _7256;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2174;
    wire [11:0] _2167;
    wire [11:0] _7257;
    wire [11:0] _7258;
    wire [11:0] _270;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2168;
    wire [11:0] _7259;
    wire [11:0] _271;
    reg [11:0] f_tb_wa;
    wire [11:0] _2162;
    wire _3012;
    wire [11:0] _7284;
    wire [11:0] _7285;
    wire [11:0] _7286;
    wire [11:0] _7287;
    wire [11:0] _7273;
    wire [11:0] _7274;
    wire [11:0] _7288;
    wire [11:0] _272;
    reg [11:0] _7269;
    wire [11:0] _7292;
    wire [11:0] _7293;
    wire [3:0] _7270;
    wire [11:0] _7271;
    wire [11:0] _7289;
    wire [11:0] _7290;
    wire [11:0] _7291;
    wire [11:0] _7294;
    wire [11:0] _273;
    reg [11:0] _3004;
    wire [12:0] _3005;
    wire _3006;
    wire _3007;
    wire _7300;
    wire _7301;
    wire _7296;
    wire _7298;
    wire _7302;
    wire _274;
    reg _3001;
    wire _7303;
    wire _275;
    reg _3040;
    wire _7304;
    wire _7305;
    wire _276;
    reg _3333;
    wire _3032;
    wire _3030;
    wire _3031;
    wire _3033;
    wire f_pkt_gh;
    wire _7308;
    wire _7310;
    wire _7312;
    wire _277;
    reg f_pkt_host_v;
    wire _7313;
    wire _278;
    wire _3008;
    wire _3009;
    wire _3010;
    wire _7317;
    wire _7318;
    wire _7315;
    wire _7319;
    wire _279;
    reg _7281;
    wire _7282;
    wire _7277;
    wire _7275;
    wire _7278;
    wire _7283;
    wire _7326;
    wire _7327;
    wire _2990;
    wire _2991;
    wire _7322;
    wire _7265;
    wire _7261;
    wire _7262;
    wire _7263;
    wire _7266;
    wire _7324;
    wire _7328;
    wire _280;
    reg _2998;
    wire _3011;
    wire _3013;
    wire [11:0] _7329;
    wire [11:0] _281;
    reg [11:0] _2120;
    wire _3046;
    wire _3047;
    wire f_tb_rd;
    wire _7331;
    wire _7333;
    wire _6763;
    wire _6764;
    wire _7335;
    wire _7336;
    wire _282;
    reg f_tb_rv;
    wire _7440;
    wire _2100;
    wire _2101;
    wire [12:0] _2095;
    wire _7344;
    wire _7345;
    wire [4:0] _7340;
    wire _7342;
    wire _7337;
    wire _7339;
    wire _7343;
    wire _7346;
    wire [7:0] _7347;
    wire [7:0] _7348;
    wire [7:0] _283;
    reg [7:0] _2092;
    wire _7356;
    wire _7357;
    wire [4:0] _7352;
    wire _7354;
    wire _7349;
    wire _7351;
    wire _7355;
    wire _7358;
    wire [7:0] _7359;
    wire [7:0] _7360;
    wire [7:0] _284;
    reg [7:0] _2088;
    wire [3:0] _2089;
    wire [11:0] _2093;
    wire [12:0] _2094;
    wire [12:0] f_pkt_addr1;
    wire _2097;
    wire _2098;
    wire _7368;
    wire _7369;
    wire [4:0] _7364;
    wire _7366;
    wire _7361;
    wire _7363;
    wire _7367;
    wire _7370;
    wire [7:0] _7371;
    wire [7:0] _7372;
    wire [7:0] _285;
    reg [7:0] _2083;
    wire [3:0] _2080;
    wire [11:0] _2084;
    wire [11:0] _7391;
    wire [11:0] _7388;
    wire _7386;
    wire [11:0] _7389;
    wire _2104;
    wire _2108;
    wire f_pkt_wr1;
    wire _7374;
    wire _7376;
    wire _7378;
    wire _286;
    reg f_pkt_wv1;
    wire _2937;
    wire _2939;
    wire _2935;
    wire f_pkt_push1;
    wire _2940;
    wire f_pkt_acc1;
    wire [11:0] _7392;
    wire [11:0] _7394;
    wire [11:0] _287;
    reg [11:0] _2079;
    wire _2085;
    wire _2099;
    wire _2102;
    wire _2075;
    wire _2070;
    wire _7420;
    wire _7422;
    wire _288;
    reg _2059;
    wire _2055;
    wire _2056;
    wire _2060;
    wire _2066;
    wire _2071;
    wire _2076;
    wire f_pkt_tx_req1;
    wire _2979;
    wire _2980;
    wire _2976;
    wire _2977;
    wire _2978;
    wire _2981;
    wire f_tb_wr;
    wire _2975;
    wire _2983;
    wire _2152;
    wire _2153;
    wire [3:0] _2148;
    wire _2149;
    wire _2150;
    wire [3:0] _2145;
    wire _2146;
    wire _2147;
    wire [3:0] _2142;
    wire _2143;
    wire _2144;
    wire [3:0] _2139;
    wire _2140;
    wire _2141;
    wire [3:0] _2136;
    wire _2137;
    wire _2138;
    wire [3:0] _2133;
    wire [3:0] _2132;
    wire _2134;
    wire _2135;
    wire [10:0] _2155;
    wire [10:0] _2127;
    wire [2:0] _7425;
    wire [10:0] _7426;
    wire [10:0] _7423;
    wire [10:0] _7424;
    wire [10:0] _7427;
    wire [10:0] _7429;
    wire [1:0] _5552;
    wire _5554;
    wire f_tb_addr;
    wire [1:0] _5548;
    wire _5550;
    wire f_tb_home;
    wire _5556;
    wire _5557;
    wire _5558;
    wire _6753;
    wire [10:0] _7430;
    wire _5423;
    wire [10:0] _7432;
    wire [10:0] _289;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2156;
    wire [11:0] _2157;
    wire _7436;
    wire _7434;
    wire _7435;
    wire _7437;
    wire [7:0] _7438;
    wire [7:0] _290;
    reg [7:0] _2123;
    wire [11:0] _2125;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2971;
    wire _2972;
    wire _2973;
    wire _2968;
    wire _2969;
    wire _2963;
    wire _2964;
    wire _2965;
    wire _2966;
    wire _2967;
    wire _2970;
    wire _2974;
    wire f_tb_acc;
    wire _7442;
    wire _7444;
    wire _291;
    reg f_tb_wv;
    wire _2117;
    wire [11:0] _2163;
    wire [11:0] _2169;
    wire [11:0] _2175;
    wire [3:0] _7445;
    wire [3:0] _292;
    reg [3:0] _3339;
    reg [7:0] _3356;
    wire [7:0] _7449;
    wire [7:0] _293;
    reg [7:0] _7448;
    wire [7:0] _294;
    wire _6903;
    wire _6904;
    wire [7:0] _6905;
    wire [7:0] _6907;
    wire [7:0] _6908;
    wire [7:0] _7450;
    wire [7:0] _7451;
    wire [7:0] _7452;
    wire [7:0] _7453;
    wire [7:0] _7463;
    wire [7:0] _295;
    reg [7:0] g_byte;
    wire [7:0] _7634;
    wire [7:0] _7471;
    wire [7:0] _7469;
    wire [7:0] _7472;
    wire [7:0] _7473;
    wire [7:0] _296;
    reg [7:0] _7468;
    wire _5909;
    wire [7:0] _5911;
    wire _5907;
    wire [7:0] _5908;
    wire [7:0] _5912;
    wire [1:0] _5902;
    wire [7:0] _5904;
    wire [1:0] _5900;
    wire [7:0] _5901;
    wire [7:0] _5905;
    wire [2:0] _5895;
    wire [7:0] _5897;
    wire [2:0] _5893;
    wire [7:0] _5894;
    wire [7:0] _5898;
    wire [3:0] _5888;
    wire [7:0] _5890;
    wire [3:0] _5886;
    wire [7:0] _5887;
    wire [7:0] _5891;
    wire [4:0] _5881;
    wire [7:0] _5883;
    wire [4:0] _5879;
    wire [7:0] _5880;
    wire [7:0] _5884;
    wire [5:0] _5874;
    wire [7:0] _5876;
    wire [5:0] _5872;
    wire [7:0] _5873;
    wire [7:0] _5877;
    wire [6:0] _5867;
    wire [7:0] _5869;
    wire [6:0] _5865;
    wire [7:0] _5866;
    wire [7:0] _5870;
    reg _7488;
    wire _7477;
    wire _7479;
    wire _7475;
    wire _7481;
    wire _7482;
    wire _297;
    reg _7485;
    wire _7489;
    wire f_rx_msb;
    wire [7:0] _5863;
    wire [2:0] _5861;
    wire [2:0] _5862;
    reg [7:0] _5913;
    reg [7:0] _7517;
    wire [3:0] _7507;
    wire [3:0] _7506;
    wire [7:0] _7508;
    wire [1:0] _7504;
    wire [5:0] _7503;
    wire [7:0] _7505;
    wire _7501;
    wire [6:0] _7500;
    wire [7:0] _7502;
    reg [7:0] _7509;
    wire [3:0] _7497;
    wire [3:0] _7496;
    wire [7:0] _7498;
    wire [5:0] _7494;
    wire [1:0] _7493;
    wire [7:0] _7495;
    wire [6:0] _7491;
    reg [7:0] _6666;
    wire [3:0] _6646;
    wire [7:0] _6647;
    wire [5:0] _6642;
    wire [7:0] _6643;
    wire [6:0] _6638;
    wire [7:0] _6639;
    wire _6632;
    wire [1:0] _6633;
    wire [3:0] _6634;
    wire [7:0] _6635;
    wire [7:0] _6636;
    wire _6631;
    wire [7:0] _6640;
    wire _6630;
    wire [7:0] _6644;
    wire _6629;
    wire [7:0] _6648;
    wire [7:0] _6667;
    wire _7490;
    wire [7:0] _7492;
    reg [7:0] _7499;
    reg [7:0] _7510;
    wire [7:0] _7511;
    wire [7:0] _299;
    reg [7:0] _7514;
    wire [7:0] _7518;
    wire [7:0] f_rx_sr;
    wire [7:0] _5914;
    reg [7:0] f_eng_d;
    wire _7470;
    wire _7624;
    wire _7464;
    wire _7465;
    wire _7622;
    reg [3:0] _7611;
    wire [3:0] _7600;
    wire [1:0] _6659;
    wire [4:0] _7528;
    wire [3:0] _7524;
    wire _7526;
    wire _7521;
    wire _7522;
    wire _7519;
    wire _7520;
    wire _7523;
    wire _7527;
    wire [4:0] _7529;
    wire [4:0] _301;
    reg [4:0] _6655;
    wire [2:0] _6656;
    wire [2:0] _6628;
    wire _6657;
    wire [1:0] _6660;
    wire [4:0] _6626;
    wire [4:0] _6625;
    wire [4:0] _6624;
    wire [4:0] _6623;
    wire [4:0] _6622;
    wire [4:0] _6621;
    wire [4:0] _6620;
    wire [4:0] _7540;
    wire [2:0] _7537;
    wire _7539;
    wire [4:0] _7541;
    wire [4:0] _7542;
    wire [4:0] _302;
    reg [4:0] _6617;
    wire [4:0] _7546;
    wire [2:0] _7543;
    wire _7545;
    wire [4:0] _7547;
    wire [4:0] _7548;
    wire [4:0] _303;
    reg [4:0] _6614;
    wire [4:0] _7552;
    wire [2:0] _7549;
    wire _7551;
    wire [4:0] _7553;
    wire [4:0] _7554;
    wire [4:0] _304;
    reg [4:0] _6611;
    wire [4:0] _7558;
    wire [2:0] _7555;
    wire _7557;
    wire [4:0] _7559;
    wire [4:0] _7560;
    wire [4:0] _305;
    reg [4:0] _6608;
    wire [4:0] _7564;
    wire [2:0] _7561;
    wire _7563;
    wire [4:0] _7565;
    wire [4:0] _7566;
    wire [4:0] _306;
    reg [4:0] _6605;
    wire [4:0] _7570;
    wire [2:0] _7567;
    wire _7569;
    wire [4:0] _7571;
    wire [4:0] _7572;
    wire [4:0] _307;
    reg [4:0] _6602;
    wire [4:0] _7576;
    wire [2:0] _7573;
    wire _7575;
    wire [4:0] _7577;
    wire [4:0] _7578;
    wire [4:0] _308;
    reg [4:0] _6599;
    wire [4:0] _7582;
    wire [2:0] _7579;
    wire _7581;
    wire [4:0] _7583;
    wire _7534;
    wire _7535;
    wire _7532;
    wire _7530;
    wire _7531;
    wire _7533;
    wire _7536;
    wire [4:0] _7584;
    wire [4:0] _309;
    reg [4:0] _6596;
    wire [39:0] _6618;
    wire [4:0] _6619;
    reg [4:0] _6627;
    wire [1:0] _6649;
    wire _6651;
    wire _6652;
    wire [1:0] _6661;
    reg [4:0] _7597;
    wire [4:0] _7592;
    wire [4:0] _7598;
    wire _7599;
    wire [3:0] _7602;
    wire _7588;
    wire [3:0] _7590;
    wire _7586;
    wire [3:0] _7603;
    wire _7585;
    wire [3:0] _7604;
    wire [3:0] _7605;
    wire [3:0] _310;
    reg [3:0] _7608;
    wire [3:0] _7612;
    wire [3:0] f_rx_n;
    wire _4841;
    wire _4842;
    wire _4837;
    wire _4836;
    wire f_partial;
    wire _4839;
    wire _4843;
    wire _2960;
    wire _2952;
    wire _2953;
    wire _2961;
    wire f_tb_store;
    wire _4834;
    wire [1:0] f_a_rx_op;
    wire _4832;
    wire _4833;
    wire _4835;
    wire _4844;
    wire _4845;
    reg f_eng_push;
    wire _4854;
    wire _4851;
    wire _4852;
    wire _4850;
    wire _4853;
    wire _4855;
    wire _7625;
    wire _988;
    wire _989;
    wire _990;
    wire _991;
    reg _7619;
    wire _6332;
    reg _7615;
    wire _312;
    wire _7616;
    wire _7620;
    wire _313;
    wire _7627;
    wire _314;
    reg f_eng_wait;
    wire [7:0] _7633;
    wire _7252;
    wire _7631;
    wire _4787;
    wire _4786;
    wire _4788;
    wire _4789;
    wire _4790;
    wire _4782;
    wire _4781;
    wire _4783;
    wire _4784;
    wire _4785;
    wire _4791;
    wire _4778;
    wire _4779;
    wire _2929;
    wire [2:0] _2923;
    wire _2918;
    wire g_tx_bit_0;
    wire _2919;
    wire _2920;
    wire _2921;
    wire [2:0] _2924;
    wire _2926;
    wire _2927;
    wire _2889;
    wire _2888;
    wire _2890;
    wire _2928;
    wire _2930;
    reg _2933;
    wire _2875;
    wire _2876;
    wire _2865;
    wire g_rx_push;
    wire _2877;
    reg g_push_r;
    wire _2934;
    wire _4780;
    wire _4792;
    wire _7246;
    wire _7247;
    wire _7629;
    wire _7632;
    wire _315;
    reg _4777;
    wire _4795;
    wire _4794;
    wire _4796;
    wire [7:0] _7635;
    wire [7:0] _7636;
    wire [7:0] _316;
    wire [7:0] _317;
    wire [8:0] _5928;
    wire [7:0] _7637;
    wire [7:0] _318;
    reg [7:0] _5926;
    wire _7638;
    wire _6837;
    wire _6838;
    wire _7639;
    wire _319;
    reg _5923;
    wire [8:0] _5927;
    wire [8:0] _5929;
    reg [8:0] _5943;
    wire [4:0] _7644;
    wire _7641;
    wire _5014;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5007;
    wire _5008;
    wire _5009;
    wire _5010;
    wire _5018;
    wire _976;
    wire _981;
    wire _982;
    wire _983;
    wire _4955;
    wire _4936;
    wire _4934;
    wire _4937;
    wire _4938;
    wire _4956;
    wire _4957;
    wire _7640;
    wire _320;
    wire _7642;
    wire [4:0] _7645;
    wire [4:0] _321;
    reg [4:0] _5920;
    reg [8:0] _6130;
    wire [7:0] _6131;
    wire _6846;
    wire _6847;
    wire [7:0] _6848;
    wire _322;
    wire _4974;
    wire _4968;
    wire _4967;
    wire _4969;
    wire _4970;
    wire _4971;
    wire _4972;
    wire _4973;
    wire _4965;
    wire _4966;
    wire _4975;
    wire [7:0] _6850;
    wire [6:0] _7652;
    wire [7:0] _7653;
    wire [6:0] _7650;
    wire [7:0] _7651;
    wire [7:0] _7654;
    wire [7:0] _7655;
    wire [7:0] _7656;
    wire [7:0] _7657;
    wire [7:0] _7658;
    wire [7:0] _7646;
    wire [7:0] _7647;
    wire [7:0] _7648;
    wire [7:0] _7649;
    wire [7:0] _7659;
    wire [7:0] _323;
    reg [7:0] g_byte_0;
    wire _4962;
    wire _4959;
    wire _4960;
    wire _4963;
    wire [7:0] _6851;
    wire _6852;
    wire [7:0] _6860;
    wire _6845;
    wire [7:0] _6861;
    wire _6862;
    wire [2:0] _7667;
    wire [2:0] _7668;
    wire [2:0] _7669;
    wire [2:0] _7670;
    wire [2:0] _7671;
    wire [2:0] _7661;
    wire [2:0] _7662;
    wire [2:0] _7663;
    wire [2:0] _7664;
    wire [2:0] _7665;
    wire [2:0] _7672;
    wire [2:0] _7674;
    wire [2:0] _324;
    reg [2:0] g_bitpos;
    reg _6870;
    wire _6525;
    wire _7685;
    wire _7686;
    wire [4:0] _7681;
    wire _7683;
    wire _7678;
    wire _7680;
    wire _7684;
    wire _7687;
    wire [7:0] _7688;
    wire [7:0] _7689;
    wire [7:0] _325;
    reg [7:0] _7677;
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
    wire [7:0] _326;
    reg [7:0] _7692;
    wire _7715;
    wire _7716;
    wire [4:0] _7711;
    wire _7713;
    wire _7708;
    wire _7710;
    wire _7714;
    wire _7717;
    wire [7:0] _7718;
    wire [7:0] _7719;
    wire [7:0] _327;
    reg [7:0] _7707;
    wire _7730;
    wire _7731;
    wire [4:0] _7726;
    wire _7728;
    wire _7723;
    wire _7725;
    wire _7729;
    wire _7732;
    wire [7:0] _7733;
    wire [7:0] _7734;
    wire [7:0] _328;
    reg [7:0] _7722;
    wire [31:0] _7842;
    wire [30:0] _7835;
    wire [31:0] _7837;
    wire _7828;
    wire _7829;
    wire [31:0] _7831;
    wire [30:0] _7825;
    wire [31:0] _7827;
    wire [31:0] _7832;
    wire [5:0] _7817;
    wire _7822;
    wire _7823;
    wire [9:0] _7812;
    wire _7814;
    wire _7815;
    wire _7811;
    wire _7816;
    wire _7824;
    wire [31:0] _7833;
    wire [31:0] _7834;
    wire [31:0] _7838;
    wire [31:0] _7839;
    wire [31:0] _7840;
    wire _7745;
    wire _7746;
    wire [4:0] _7741;
    wire _7743;
    wire _7738;
    wire _7740;
    wire _7744;
    wire _7747;
    wire [7:0] _7748;
    wire [7:0] _7749;
    wire [7:0] _329;
    reg [7:0] _7737;
    wire _7760;
    wire _7761;
    wire [4:0] _7756;
    wire _7758;
    wire _7753;
    wire _7755;
    wire _7759;
    wire _7762;
    wire [7:0] _7763;
    wire [7:0] _7764;
    wire [7:0] _330;
    reg [7:0] _7752;
    wire _7775;
    wire _7776;
    wire [4:0] _7771;
    wire _7773;
    wire _7768;
    wire _7770;
    wire _7774;
    wire _7777;
    wire [7:0] _7778;
    wire [7:0] _7779;
    wire [7:0] _331;
    reg [7:0] _7767;
    wire _7790;
    wire _7791;
    wire [4:0] _7786;
    wire _7788;
    wire _7783;
    wire _7785;
    wire _7789;
    wire _7792;
    wire [7:0] _7793;
    wire [7:0] _7794;
    wire [7:0] _332;
    reg [7:0] _7782;
    wire [31:0] _7804;
    wire _7801;
    wire _7802;
    wire [31:0] _7805;
    wire [30:0] _7798;
    wire [31:0] _7800;
    wire [31:0] _7806;
    wire [30:0] _7795;
    wire [31:0] _7797;
    wire [31:0] _7807;
    wire [31:0] _7808;
    wire [31:0] _7809;
    wire [31:0] _7810;
    wire [31:0] _7841;
    wire [31:0] _7843;
    wire [31:0] _7845;
    wire [31:0] _333;
    reg [31:0] g_crc_0;
    wire _6524;
    wire _6526;
    wire _6871;
    wire _6872;
    wire _8196;
    wire _8194;
    wire _8195;
    wire _8197;
    wire [2:0] _8201;
    wire _8192;
    wire [2:0] _8206;
    wire _7856;
    wire _7857;
    wire [4:0] _7852;
    wire _7854;
    wire _7849;
    wire _7851;
    wire _7855;
    wire _7858;
    wire [7:0] _7859;
    wire [7:0] _7860;
    wire [7:0] _334;
    reg [7:0] _7848;
    wire [5:0] _7935;
    wire [5:0] _7930;
    wire _6518;
    wire _2517;
    wire _7914;
    wire _7868;
    wire _7869;
    wire [4:0] _7864;
    wire _7866;
    wire _7861;
    wire _7863;
    wire _7867;
    wire _7870;
    wire [7:0] _7871;
    wire [7:0] _7872;
    wire [7:0] _335;
    reg [7:0] _6497;
    wire _7880;
    wire _7881;
    wire [4:0] _7876;
    wire _7878;
    wire _7873;
    wire _7875;
    wire _7879;
    wire _7882;
    wire [7:0] _7883;
    wire [7:0] _7884;
    wire [7:0] _336;
    reg [7:0] _6494;
    wire [15:0] _6498;
    wire _7892;
    wire _7893;
    wire [4:0] _7888;
    wire _7890;
    wire _7885;
    wire _7887;
    wire _7891;
    wire _7894;
    wire [7:0] _7895;
    wire [7:0] _7896;
    wire [7:0] _337;
    reg [7:0] _6489;
    wire _7904;
    wire _7905;
    wire [4:0] _7900;
    wire _7902;
    wire _7897;
    wire _7899;
    wire _7903;
    wire _7906;
    wire [7:0] _7907;
    wire [7:0] _7908;
    wire [7:0] _338;
    reg [7:0] _6486;
    wire [15:0] _6490;
    wire [15:0] _6491;
    wire [15:0] _6499;
    wire _6501;
    wire _6477;
    wire _6478;
    wire _6502;
    wire _7910;
    wire _7911;
    wire _7912;
    wire _7913;
    wire _7915;
    wire _339;
    reg g_hunt;
    wire _6516;
    wire _6515;
    wire _6517;
    wire _6519;
    wire _6520;
    wire [5:0] _7931;
    wire [5:0] _7932;
    wire [5:0] _7933;
    wire [5:0] _7924;
    wire [5:0] _7925;
    wire [5:0] _7926;
    wire [5:0] _7927;
    wire [5:0] _7928;
    wire [5:0] _7934;
    wire [5:0] _7936;
    wire [5:0] _7938;
    wire [5:0] _340;
    reg [5:0] g_left;
    wire _2557;
    wire _2558;
    wire [7:0] _7958;
    wire [7:0] _7959;
    wire [7:0] _341;
    reg [7:0] g_lim;
    wire [15:0] _2487;
    wire _7967;
    wire _7968;
    wire [4:0] _7963;
    wire _7965;
    wire _7960;
    wire _7962;
    wire _7966;
    wire _7969;
    wire [7:0] _7970;
    wire [7:0] _7971;
    wire [7:0] _342;
    reg [7:0] _2481;
    wire _7979;
    wire _7980;
    wire [4:0] _7975;
    wire _7977;
    wire _7972;
    wire _7974;
    wire _7978;
    wire _7981;
    wire [7:0] _7982;
    wire [7:0] _7983;
    wire [7:0] _343;
    reg [7:0] _2478;
    wire [15:0] _2482;
    wire _7985;
    wire _7986;
    wire _7987;
    wire _7989;
    wire _344;
    reg g_prev;
    wire _5070;
    wire _7991;
    wire _7992;
    wire _345;
    reg _5066;
    wire _5062;
    wire _2360;
    wire [17:0] _2355;
    wire [18:0] _2351;
    wire [18:0] _2349;
    reg [18:0] _2352;
    wire _2353;
    wire _2354;
    wire [18:0] _2356;
    wire [17:0] _2347;
    wire _2345;
    wire _2346;
    wire [18:0] _2348;
    wire _2357;
    wire [17:0] _2342;
    wire _2337;
    wire _2336;
    wire _2338;
    wire [16:0] _2332;
    wire _2325;
    wire [1:0] _2326;
    wire [3:0] _2327;
    wire [7:0] _2328;
    wire [15:0] _2329;
    wire [16:0] _2330;
    wire [16:0] _2323;
    wire [16:0] _2331;
    wire _2316;
    wire _8076;
    wire _8073;
    wire _8074;
    wire _8075;
    wire _2383;
    wire _2384;
    wire [15:0] _2322;
    wire [15:0] _8058;
    wire [15:0] _8059;
    wire [15:0] _8060;
    wire [15:0] _8062;
    wire [15:0] _8063;
    wire [15:0] _8065;
    wire _8041;
    wire [16:0] _8033;
    reg [16:0] _8036;
    wire [16:0] _8028;
    wire [16:0] _8027;
    wire [16:0] _8029;
    reg [16:0] _8032;
    wire _8003;
    wire _8004;
    wire [4:0] _7999;
    wire _8001;
    wire _7996;
    wire _7998;
    wire _8002;
    wire _8005;
    wire [7:0] _8006;
    wire [7:0] _8007;
    wire [7:0] _346;
    reg [7:0] _7995;
    wire [8:0] _8045;
    wire [7:0] _8047;
    wire [7:0] _8048;
    wire [7:0] _8049;
    wire [7:0] _8051;
    wire [7:0] _347;
    reg [7:0] _8016;
    wire [8:0] _8044;
    wire [8:0] _8046;
    wire _8052;
    wire _8053;
    wire _8054;
    wire _8056;
    wire _348;
    reg g_extra;
    wire [16:0] _8037;
    wire [16:0] _8023;
    wire _8038;
    wire _2386;
    wire _2387;
    wire _8021;
    wire _2380;
    wire _2379;
    wire _2381;
    wire _8020;
    wire _8022;
    wire _8039;
    wire _2270;
    wire _2271;
    wire _2272;
    wire _8042;
    wire _8018;
    wire _8017;
    wire _8019;
    wire _8043;
    wire [15:0] _8067;
    wire _8012;
    wire _8009;
    wire _8008;
    wire _8010;
    wire _8011;
    wire _8013;
    wire [15:0] _8068;
    wire [15:0] _8070;
    wire [15:0] _349;
    reg [15:0] g_ph;
    wire _2382;
    wire _2310;
    wire _2309;
    wire _2308;
    wire _2307;
    wire _2306;
    wire _2305;
    wire _2304;
    wire _2303;
    reg _2311;
    reg _2314;
    wire _2315;
    wire _2334;
    wire _2335;
    wire _2385;
    wire [17:0] _2376;
    wire _2374;
    wire _2375;
    wire [18:0] _2377;
    wire [17:0] _2372;
    wire [14:0] _2363;
    wire [15:0] _2364;
    reg [15:0] _2367;
    wire [18:0] _2369;
    wire _2370;
    wire _2371;
    wire [18:0] _2373;
    wire _2378;
    wire _8071;
    wire _8072;
    wire _8077;
    wire _8078;
    wire _8080;
    wire _350;
    reg g_hoff;
    wire _2317;
    wire [16:0] _2333;
    wire [18:0] _2339;
    wire _2340;
    wire _2341;
    wire [18:0] _2343;
    wire [17:0] _2295;
    wire [18:0] _2288;
    wire _8088;
    wire _8089;
    wire [4:0] _8084;
    wire _8086;
    wire _8081;
    wire _8083;
    wire _8087;
    wire _8090;
    wire [7:0] _8091;
    wire [7:0] _8092;
    wire [7:0] _351;
    reg [7:0] _2282;
    wire _8100;
    wire _8101;
    wire [4:0] _8096;
    wire _8098;
    wire _8093;
    wire _8095;
    wire _8099;
    wire _8102;
    wire [7:0] _8103;
    wire [7:0] _8104;
    wire [7:0] _352;
    reg [7:0] _2279;
    wire [15:0] _2283;
    wire [14:0] _2284;
    wire [18:0] _2286;
    wire [18:0] _2289;
    reg [18:0] _2292;
    wire _2293;
    wire _2294;
    wire [18:0] _2296;
    wire _2344;
    wire _2358;
    wire _1046;
    wire _2274;
    wire _2273;
    wire _2275;
    wire _2359;
    wire _2361;
    wire _7990;
    wire _8106;
    wire _8108;
    wire _8110;
    wire _353;
    reg _5060;
    wire _5056;
    wire _5057;
    wire _5061;
    wire _5063;
    wire _5067;
    wire _5055;
    wire _5071;
    wire [14:0] _6482;
    wire [15:0] _6483;
    wire [15:0] _8111;
    wire [15:0] _8112;
    wire [15:0] _8113;
    wire [15:0] _8115;
    wire [15:0] _354;
    reg [15:0] g_sr;
    wire [3:0] _7950;
    wire _8123;
    wire _8124;
    wire [4:0] _8119;
    wire _8121;
    wire _8116;
    wire _8118;
    wire _8122;
    wire _8125;
    wire [7:0] _8126;
    wire [7:0] _8127;
    wire [7:0] _355;
    reg [7:0] _7948;
    wire [3:0] _7949;
    wire _7951;
    wire [3:0] _7952;
    wire [7:0] _7954;
    wire [5:0] _2499;
    wire [7:0] _7944;
    wire [7:0] _7955;
    wire [15:0] _7956;
    wire _7957;
    wire _8173;
    wire _8135;
    wire _8136;
    wire [4:0] _8131;
    wire _8133;
    wire _8128;
    wire _8130;
    wire _8134;
    wire _8137;
    wire [7:0] _8138;
    wire [7:0] _8139;
    wire [7:0] _356;
    reg [7:0] _7820;
    wire [5:0] _7821;
    wire [5:0] _8159;
    wire _8160;
    wire [9:0] _8155;
    wire _8157;
    wire _6476;
    wire _8153;
    wire _8147;
    wire _8148;
    wire [4:0] _8143;
    wire _8145;
    wire _8140;
    wire _8142;
    wire _8146;
    wire _8149;
    wire [7:0] _8150;
    wire [7:0] _8151;
    wire [7:0] _357;
    reg [7:0] _2498;
    wire _8152;
    wire _8154;
    wire _8158;
    wire _8161;
    wire _8163;
    wire _8164;
    wire _8165;
    wire _8166;
    wire _8167;
    wire _8169;
    wire _8171;
    wire _358;
    reg g_len_cap;
    wire _8174;
    wire _8176;
    wire _359;
    reg g_len_known;
    wire [15:0] _2488;
    wire [15:0] _8184;
    wire [15:0] _8185;
    wire _2463;
    wire [15:0] _8186;
    wire [15:0] _8187;
    wire [15:0] _8178;
    wire [15:0] _8179;
    wire [15:0] _8180;
    wire [15:0] _8181;
    wire [15:0] _8182;
    wire [15:0] _8188;
    wire [15:0] _8190;
    wire [15:0] _360;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2552;
    wire _2559;
    wire [2:0] _8207;
    wire [2:0] _8208;
    wire [2:0] _8226;
    wire [2:0] _8228;
    wire [2:0] _361;
    reg [2:0] g_run;
    wire _2461;
    wire _8236;
    wire _8237;
    wire [4:0] _8232;
    wire _8234;
    wire _8229;
    wire _8231;
    wire _8235;
    wire _8238;
    wire [7:0] _8239;
    wire [7:0] _8240;
    wire [7:0] _362;
    reg [7:0] _2452;
    wire [1:0] _2453;
    wire _2455;
    wire _2456;
    wire _2462;
    wire _5080;
    wire _8253;
    wire _8242;
    wire _8254;
    wire _8256;
    wire _363;
    reg g_slip;
    wire [1:0] _2260;
    wire _2262;
    wire _2258;
    reg _2255;
    wire _2248;
    wire _2247;
    wire _2246;
    wire _2245;
    wire _2244;
    wire _2243;
    wire _2242;
    wire _2241;
    wire _8264;
    wire _8265;
    wire [4:0] _8260;
    wire _8262;
    wire _8257;
    wire _8259;
    wire _8263;
    wire _8266;
    wire [7:0] _8267;
    wire [7:0] _8268;
    wire [7:0] _364;
    reg [7:0] _2239;
    wire [2:0] _2240;
    reg _2249;
    reg _2252;
    wire _2256;
    wire _2257;
    wire _2259;
    wire _2263;
    wire _2264;
    wire _2268;
    wire _2541;
    wire _2549;
    wire _8276;
    wire _8277;
    wire [4:0] _8272;
    wire _8274;
    wire _8269;
    wire _8271;
    wire _8275;
    wire _8278;
    wire [7:0] _8279;
    wire [7:0] _8280;
    wire [7:0] _365;
    reg [7:0] _2233;
    wire _2234;
    wire _2235;
    wire _2230;
    wire _2236;
    wire _2550;
    wire _2539;
    wire _2033;
    wire _2034;
    wire [12:0] _2023;
    wire _8288;
    wire _8289;
    wire [4:0] _8284;
    wire _8286;
    wire _8281;
    wire _8283;
    wire _8287;
    wire _8290;
    wire [7:0] _8291;
    wire [7:0] _8292;
    wire [7:0] _366;
    reg [7:0] _2020;
    wire _8300;
    wire _8301;
    wire [4:0] _8296;
    wire _8298;
    wire _8293;
    wire _8295;
    wire _8299;
    wire _8302;
    wire [7:0] _8303;
    wire [7:0] _8304;
    wire [7:0] _367;
    reg [7:0] _2016;
    wire [3:0] _2017;
    wire [11:0] _2021;
    wire [12:0] _2022;
    wire [12:0] f_pkt_addr0;
    wire _2025;
    wire _2026;
    wire _8312;
    wire _8313;
    wire [4:0] _8308;
    wire _8310;
    wire _8305;
    wire _8307;
    wire _8311;
    wire _8314;
    wire [7:0] _8315;
    wire [7:0] _8316;
    wire [7:0] _368;
    reg [7:0] _2011;
    wire [3:0] _2008;
    wire [11:0] _2012;
    wire [11:0] _8328;
    wire [11:0] _8325;
    wire _8323;
    wire [11:0] _8326;
    wire _2037;
    wire _2041;
    wire _2042;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _8318;
    wire _8320;
    wire _8322;
    wire _369;
    reg f_pkt_wv0;
    wire _2580;
    wire _2582;
    wire _2578;
    wire f_pkt_push0;
    wire _2583;
    wire f_pkt_acc0;
    wire [11:0] _8329;
    wire [11:0] _8331;
    wire [11:0] _370;
    reg [11:0] _2007;
    wire _2013;
    wire _2027;
    wire _2035;
    wire _8332;
    wire _8333;
    wire _371;
    wire _2534;
    wire _2535;
    wire _2536;
    wire _2537;
    wire _2538;
    wire _2540;
    wire _2551;
    wire _5004;
    wire _5006;
    wire _8334;
    wire _8335;
    wire _8336;
    wire _8340;
    wire _8342;
    wire _8344;
    wire _372;
    reg _1997;
    wire _1998;
    wire _1990;
    wire _1993;
    wire _7232;
    wire _7227;
    wire _7228;
    wire _7229;
    wire _7230;
    wire _7233;
    wire _8346;
    wire _7218;
    wire _7219;
    wire _7220;
    wire _7221;
    wire _7222;
    wire _7223;
    wire _7224;
    wire _7215;
    wire _7210;
    wire _7211;
    wire _7212;
    wire _7213;
    wire _7216;
    wire _7217;
    wire _7225;
    wire _7208;
    wire _7203;
    wire _7204;
    wire _7205;
    wire _7206;
    wire _7209;
    wire _7226;
    wire _8348;
    wire _373;
    reg _1987;
    wire _1983;
    wire _8356;
    wire _8357;
    wire [4:0] _8352;
    wire _8354;
    wire _8349;
    wire _8351;
    wire _8355;
    wire _8358;
    wire [7:0] _8359;
    wire [7:0] _8360;
    wire [7:0] _374;
    reg [7:0] _1977;
    wire _1978;
    wire _1984;
    wire _1988;
    wire _1994;
    wire _1999;
    wire _2004;
    wire f_pkt_tx_req0;
    wire _2044;
    wire _2045;
    wire _1970;
    wire f_fetch_rd;
    wire _1972;
    wire _1973;
    wire _1974;
    wire _2046;
    wire f_pkt_g1;
    wire _8361;
    wire _8363;
    wire _8365;
    wire _375;
    reg _2074;
    wire _8730;
    wire _376;
    wire _4992;
    wire _4986;
    wire _4985;
    wire _4987;
    wire _4988;
    wire _4989;
    wire _4990;
    wire _4991;
    wire _4983;
    wire _4984;
    wire _4993;
    wire _5012;
    wire [2:0] _8373;
    wire [5:0] _2852;
    wire _2857;
    wire _2858;
    wire [9:0] _2848;
    wire _2850;
    wire _2851;
    wire _2859;
    wire _2860;
    wire [2:0] _8374;
    wire [2:0] _8375;
    wire [2:0] _8376;
    wire [2:0] _8377;
    wire [2:0] _8367;
    wire [2:0] _8368;
    wire [2:0] _8369;
    wire [2:0] _8370;
    wire [2:0] _8371;
    wire [2:0] _8378;
    wire [2:0] _8380;
    wire [2:0] _377;
    reg [2:0] g_bitpos_0;
    wire _4980;
    wire [7:0] _8400;
    wire [7:0] _8401;
    wire [7:0] _378;
    reg [7:0] g_lim_0;
    wire [15:0] _2844;
    wire _8409;
    wire _8410;
    wire [4:0] _8405;
    wire _8407;
    wire _8402;
    wire _8404;
    wire _8408;
    wire _8411;
    wire [7:0] _8412;
    wire [7:0] _8413;
    wire [7:0] _379;
    reg [7:0] _2838;
    wire _8421;
    wire _8422;
    wire [4:0] _8417;
    wire _8419;
    wire _8414;
    wire _8416;
    wire _8420;
    wire _8423;
    wire [7:0] _8424;
    wire [7:0] _8425;
    wire [7:0] _380;
    reg [7:0] _2835;
    wire [15:0] _2839;
    wire [3:0] _8392;
    wire _8433;
    wire _8434;
    wire [4:0] _8429;
    wire _8431;
    wire _8426;
    wire _8428;
    wire _8432;
    wire _8435;
    wire [7:0] _8436;
    wire [7:0] _8437;
    wire [7:0] _381;
    reg [7:0] _8390;
    wire [3:0] _8391;
    wire _8393;
    wire [3:0] _8394;
    wire [7:0] _8396;
    wire [5:0] _2856;
    wire [7:0] _8386;
    wire [7:0] _8397;
    wire [15:0] _8398;
    wire _8399;
    wire _8471;
    wire _8445;
    wire _8446;
    wire [4:0] _8441;
    wire _8443;
    wire _8438;
    wire _8440;
    wire _8444;
    wire _8447;
    wire [7:0] _8448;
    wire [7:0] _8449;
    wire [7:0] _382;
    reg [7:0] _7083;
    wire [5:0] _7084;
    wire [5:0] _8457;
    wire _8458;
    wire [9:0] _8453;
    wire _8455;
    wire _8451;
    wire _8450;
    wire _8452;
    wire _8456;
    wire _8459;
    wire _8461;
    wire _8462;
    wire _8463;
    wire _8464;
    wire _8465;
    wire _8467;
    wire _8469;
    wire _383;
    reg g_len_cap_0;
    wire _8472;
    wire _8474;
    wire _384;
    reg g_len_known_0;
    wire [15:0] _2845;
    wire [15:0] _8719;
    wire _2825;
    wire _2821;
    wire _2826;
    wire _2847;
    wire [15:0] _8720;
    wire [15:0] _8721;
    wire [15:0] _8722;
    wire [15:0] _8713;
    wire [15:0] _8714;
    wire [15:0] _8715;
    wire _8485;
    wire _8486;
    wire [4:0] _8481;
    wire _8483;
    wire _8478;
    wire _8480;
    wire _8484;
    wire _8487;
    wire [7:0] _8488;
    wire [7:0] _8489;
    wire [7:0] _385;
    reg [7:0] _8477;
    wire [5:0] _8708;
    wire [5:0] _8703;
    wire _6420;
    wire _2874;
    wire _8687;
    wire _8497;
    wire _8498;
    wire [4:0] _8493;
    wire _8495;
    wire _8490;
    wire _8492;
    wire _8496;
    wire _8499;
    wire [7:0] _8500;
    wire [7:0] _8501;
    wire [7:0] _386;
    reg [7:0] _6383;
    wire _8509;
    wire _8510;
    wire [4:0] _8505;
    wire _8507;
    wire _8502;
    wire _8504;
    wire _8508;
    wire _8511;
    wire [7:0] _8512;
    wire [7:0] _8513;
    wire [7:0] _387;
    reg [7:0] _6380;
    wire [15:0] _6384;
    wire _8521;
    wire _8522;
    wire [4:0] _8517;
    wire _8519;
    wire _8514;
    wire _8516;
    wire _8520;
    wire _8523;
    wire [7:0] _8524;
    wire [7:0] _8525;
    wire [7:0] _388;
    reg [7:0] _6375;
    wire _8533;
    wire _8534;
    wire [4:0] _8529;
    wire _8531;
    wire _8526;
    wire _8528;
    wire _8532;
    wire _8535;
    wire [7:0] _8536;
    wire [7:0] _8537;
    wire [7:0] _389;
    reg [7:0] _6372;
    wire [15:0] _6376;
    wire _8539;
    wire _8540;
    wire _8541;
    wire _8543;
    wire _390;
    reg g_prev_0;
    wire _5111;
    wire _8545;
    wire _8546;
    wire _391;
    reg _5107;
    wire _5103;
    wire _2720;
    wire [17:0] _2715;
    wire [18:0] _2709;
    reg [18:0] _2712;
    wire _2713;
    wire _2714;
    wire [18:0] _2716;
    wire [17:0] _2707;
    wire _2705;
    wire _2706;
    wire [18:0] _2708;
    wire _2717;
    wire [17:0] _2702;
    wire _2697;
    wire _2696;
    wire _2698;
    wire [16:0] _2692;
    wire _2685;
    wire [1:0] _2686;
    wire [3:0] _2687;
    wire [7:0] _2688;
    wire [15:0] _2689;
    wire [16:0] _2690;
    wire [16:0] _2683;
    wire [16:0] _2691;
    wire _2676;
    wire _8630;
    wire _8627;
    wire _8628;
    wire _8629;
    wire _2743;
    wire _2744;
    wire [15:0] _2682;
    wire [15:0] _8612;
    wire [15:0] _8613;
    wire [15:0] _8614;
    wire [15:0] _8616;
    wire [15:0] _8617;
    wire [15:0] _8619;
    wire _8595;
    wire [16:0] _8587;
    reg [16:0] _8590;
    wire [16:0] _8581;
    wire [16:0] _8583;
    reg [16:0] _8586;
    wire _8557;
    wire _8558;
    wire [4:0] _8553;
    wire _8555;
    wire _8550;
    wire _8552;
    wire _8556;
    wire _8559;
    wire [7:0] _8560;
    wire [7:0] _8561;
    wire [7:0] _392;
    reg [7:0] _8549;
    wire [8:0] _8599;
    wire [7:0] _8601;
    wire [7:0] _8602;
    wire [7:0] _8603;
    wire [7:0] _8605;
    wire [7:0] _393;
    reg [7:0] _8570;
    wire [8:0] _8598;
    wire [8:0] _8600;
    wire _8606;
    wire _8607;
    wire _8608;
    wire _8610;
    wire _394;
    reg g_extra_0;
    wire [16:0] _8591;
    wire [16:0] _8577;
    wire _8592;
    wire _2746;
    wire _2747;
    wire _8575;
    wire _2740;
    wire _2739;
    wire _2741;
    wire _8574;
    wire _8576;
    wire _8593;
    wire _2633;
    wire _2634;
    wire _2635;
    wire _8596;
    wire _8572;
    wire _8571;
    wire _8573;
    wire _8597;
    wire [15:0] _8621;
    wire _8566;
    wire _8563;
    wire _8562;
    wire _8564;
    wire _8565;
    wire _8567;
    wire [15:0] _8622;
    wire [15:0] _8624;
    wire [15:0] _395;
    reg [15:0] g_ph_0;
    wire _2742;
    wire _2670;
    wire _2669;
    wire _2668;
    wire _2667;
    wire _2666;
    wire _2665;
    wire _2664;
    wire [7:0] _397;
    reg [7:0] _2302;
    wire _2663;
    reg _2671;
    reg _2674;
    wire _2675;
    wire _2694;
    wire _2695;
    wire _2745;
    wire [17:0] _2736;
    wire _2734;
    wire _2735;
    wire [18:0] _2737;
    wire [17:0] _2732;
    wire [14:0] _2723;
    wire [15:0] _2724;
    reg [15:0] _2727;
    wire [18:0] _2729;
    wire _2730;
    wire _2731;
    wire [18:0] _2733;
    wire _2738;
    wire _8625;
    wire _8626;
    wire _8631;
    wire _8632;
    wire _8634;
    wire _398;
    reg g_hoff_0;
    wire _2677;
    wire [16:0] _2693;
    wire [18:0] _2699;
    wire _2700;
    wire _2701;
    wire [18:0] _2703;
    wire [17:0] _2658;
    wire [18:0] _2651;
    wire _8642;
    wire _8643;
    wire [4:0] _8638;
    wire _8640;
    wire _8635;
    wire _8637;
    wire _8641;
    wire _8644;
    wire [7:0] _8645;
    wire [7:0] _8646;
    wire [7:0] _399;
    reg [7:0] _2645;
    wire _8654;
    wire _8655;
    wire [4:0] _8650;
    wire _8652;
    wire _8647;
    wire _8649;
    wire _8653;
    wire _8656;
    wire [7:0] _8657;
    wire [7:0] _8658;
    wire [7:0] _400;
    reg [7:0] _2642;
    wire [15:0] _2646;
    wire [14:0] _2647;
    wire [18:0] _2649;
    wire [18:0] _2652;
    reg [18:0] _2655;
    wire _2656;
    wire _2657;
    wire [18:0] _2659;
    wire _2704;
    wire _2718;
    wire _1080;
    wire _2637;
    wire _2636;
    wire _2638;
    wire _2719;
    wire _2721;
    wire _8544;
    wire _8660;
    wire _8662;
    wire _8664;
    wire _401;
    reg _5101;
    wire _5097;
    wire _5098;
    wire _5102;
    wire _5104;
    wire _5108;
    wire _5096;
    wire _5112;
    wire [15:0] _8665;
    wire [15:0] _8666;
    wire [15:0] _8667;
    wire [15:0] _8669;
    wire [15:0] _402;
    reg [15:0] g_sr_0;
    wire [14:0] _6368;
    wire [15:0] _6369;
    wire [15:0] _6377;
    wire [15:0] _6385;
    wire _6387;
    wire _8677;
    wire _8678;
    wire [4:0] _8673;
    wire _8675;
    wire _8670;
    wire _8672;
    wire _8676;
    wire _8679;
    wire [7:0] _8680;
    wire [7:0] _8681;
    wire [7:0] _403;
    reg [7:0] _2855;
    wire _6362;
    wire _6363;
    wire _6364;
    wire _6388;
    wire _8683;
    wire _8684;
    wire _8685;
    wire _8686;
    wire _8688;
    wire _404;
    reg g_hunt_0;
    wire _6418;
    wire _6417;
    wire _6419;
    wire _6421;
    wire _6422;
    wire [5:0] _8704;
    wire _2820;
    wire [5:0] _8705;
    wire [5:0] _8706;
    wire [5:0] _8697;
    wire [5:0] _8698;
    wire [5:0] _8699;
    wire [5:0] _8700;
    wire [5:0] _8701;
    wire [5:0] _8707;
    wire [5:0] _8709;
    wire [5:0] _8711;
    wire [5:0] _405;
    reg [5:0] g_left_0;
    wire _2914;
    wire _2915;
    wire _2909;
    wire _2916;
    wire [15:0] _8716;
    wire [15:0] _8717;
    wire [15:0] _8723;
    wire [15:0] _8725;
    wire [15:0] _406;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4977;
    wire _4978;
    wire _4981;
    wire _5011;
    wire _5013;
    wire _8726;
    wire _8727;
    wire _8728;
    wire _8732;
    wire _7384;
    wire _7379;
    wire _7380;
    wire _7381;
    wire _7382;
    wire _7385;
    wire _8734;
    wire _7410;
    wire _7411;
    wire _7412;
    wire _7413;
    wire _7414;
    wire _7415;
    wire _7416;
    wire _7407;
    wire _7402;
    wire _7403;
    wire _7404;
    wire _7405;
    wire _7408;
    wire _7409;
    wire _7417;
    wire _7400;
    wire _7395;
    wire _7396;
    wire _7397;
    wire _7398;
    wire _7401;
    wire _7418;
    wire _8736;
    wire _407;
    reg _2069;
    wire _8738;
    wire _408;
    wire _2891;
    wire _8746;
    wire _8747;
    wire [4:0] _8742;
    wire _8744;
    wire _8739;
    wire _8741;
    wire _8745;
    wire _8748;
    wire [7:0] _8749;
    wire [7:0] _8750;
    wire [7:0] _409;
    reg [7:0] _2049;
    wire _2050;
    wire _2892;
    wire _2893;
    wire _2894;
    wire _2895;
    wire _2897;
    wire _2908;
    wire [2:0] _8768;
    wire [2:0] _8786;
    wire [2:0] _8788;
    wire [2:0] _410;
    reg [2:0] g_run_0;
    wire _2818;
    wire _8796;
    wire _8797;
    wire [4:0] _8792;
    wire _8794;
    wire _8789;
    wire _8791;
    wire _8795;
    wire _8798;
    wire [7:0] _8799;
    wire [7:0] _8800;
    wire [7:0] _411;
    reg [7:0] _2809;
    wire [1:0] _2810;
    wire _2812;
    wire _2813;
    wire _2819;
    wire _5121;
    wire _8813;
    wire _8802;
    wire _8814;
    wire _8816;
    wire _412;
    reg g_slip_0;
    wire [1:0] _2623;
    wire _2625;
    wire _2621;
    reg _2618;
    wire _2611;
    wire _2610;
    wire _2609;
    wire _2608;
    wire _2607;
    wire _2606;
    wire _2605;
    wire _2604;
    wire _8824;
    wire _8825;
    wire [4:0] _8820;
    wire _8822;
    wire _8817;
    wire _8819;
    wire _8823;
    wire _8826;
    wire [7:0] _8827;
    wire [7:0] _8828;
    wire [7:0] _413;
    reg [7:0] _2602;
    wire [2:0] _2603;
    reg _2612;
    reg _2615;
    wire _2619;
    wire _2620;
    wire _2622;
    wire _2626;
    wire _2627;
    wire _2631;
    wire _2632;
    wire _2771;
    wire _8836;
    wire _8837;
    wire [4:0] _8832;
    wire _8834;
    wire _8829;
    wire _8831;
    wire _8835;
    wire _8838;
    wire [7:0] _8839;
    wire [7:0] _8840;
    wire [7:0] _414;
    reg [7:0] _2596;
    wire _2597;
    wire _2598;
    wire _2593;
    wire _2599;
    wire _2805;
    wire _8848;
    wire _8849;
    wire [4:0] _8844;
    wire _8846;
    wire _8841;
    wire _8843;
    wire _8847;
    wire _8850;
    wire [7:0] _8851;
    wire [7:0] _8852;
    wire [7:0] _415;
    reg [7:0] _2053;
    wire _2054;
    wire _2064;
    wire _2592;
    wire _2806;
    wire [1:0] _8916;
    wire _2886;
    wire _2881;
    wire _2882;
    wire _2883;
    wire _2884;
    wire _2887;
    wire [1:0] _8918;
    wire _8694;
    wire _8689;
    wire _8690;
    wire _8691;
    wire _8692;
    wire _8695;
    wire [1:0] _8925;
    wire _2872;
    wire _2867;
    wire _2868;
    wire _2869;
    wire _2870;
    wire _2873;
    wire [1:0] _8932;
    wire _3806;
    wire _3807;
    wire _3808;
    wire _3809;
    wire _3810;
    wire _3811;
    wire _3812;
    wire _3803;
    wire _3798;
    wire _3799;
    wire _3800;
    wire _3801;
    wire _3804;
    wire _3805;
    wire _3813;
    wire [1:0] _8934;
    wire [1:0] _416;
    reg [1:0] g_mode;
    wire _2062;
    wire _2065;
    wire [1:0] _8935;
    wire [1:0] _417;
    wire _8943;
    wire _8944;
    wire [4:0] _8939;
    wire _8941;
    wire _8936;
    wire _8938;
    wire _8942;
    wire _8945;
    wire [7:0] _8946;
    wire _5244;
    wire _5245;
    wire [7:0] _8947;
    wire [7:0] _418;
    reg [7:0] _1981;
    wire _1982;
    wire _3836;
    wire _3837;
    wire _3839;
    wire _3841;
    wire _3845;
    wire _3846;
    wire _3849;
    wire [1:0] _8968;
    wire [1:0] _9022;
    wire _2529;
    wire _2524;
    wire _2525;
    wire _2526;
    wire _2527;
    wire _2530;
    wire [1:0] _9024;
    wire _7921;
    wire _7916;
    wire _7917;
    wire _7918;
    wire _7919;
    wire _7922;
    wire [1:0] _9031;
    wire _2515;
    wire _2510;
    wire _2511;
    wire _2512;
    wire _2513;
    wire _2516;
    wire [1:0] _9038;
    wire _3860;
    wire _3861;
    wire _3862;
    wire _3863;
    wire _3864;
    wire _3694;
    wire _3865;
    wire _3866;
    wire [2:0] _3744;
    wire [2:0] _3743;
    wire [2:0] _3742;
    wire [2:0] _3741;
    reg [2:0] f_w_tx_pin;
    wire _8948;
    wire _8949;
    wire [2:0] _8951;
    wire [2:0] f_lane_cmd;
    wire _3857;
    wire [5:0] _8957;
    wire _8955;
    wire _8953;
    wire _8954;
    wire _8956;
    wire [5:0] _8958;
    wire [5:0] _420;
    reg [5:0] _975;
    wire _3852;
    wire _3853;
    wire _3854;
    wire _3855;
    wire _3858;
    wire _3859;
    wire _3867;
    wire [1:0] _9040;
    wire [1:0] _421;
    reg [1:0] g_mode_0;
    wire _1992;
    wire _2229;
    wire _2449;
    wire _2464;
    wire _2469;
    wire _2490;
    wire _2503;
    wire g_rx_push_0;
    wire _2520;
    reg g_push_r_0;
    wire _2577;
    wire _4732;
    wire _4745;
    wire _6745;
    wire _4733;
    wire _6746;
    wire _422;
    wire _5934;
    wire _5936;
    wire _9041;
    wire [5:0] _9047;
    reg [5:0] _9050;
    wire [5:0] _423;
    wire f_tx_empty;
    wire _985;
    wire _9067;
    wire _4952;
    wire _4950;
    wire _4953;
    wire [2:0] _2950;
    wire [2:0] _2949;
    wire [2:0] _2948;
    wire [2:0] _2947;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _4945;
    wire _4947;
    wire _3737;
    wire _3736;
    wire _3735;
    wire _3734;
    reg _3738;
    wire _4943;
    wire [1:0] _2957;
    wire [1:0] _2956;
    wire [1:0] _2955;
    wire [1:0] _2954;
    reg [1:0] f_w_rx_op;
    wire _4941;
    wire [3:0] _9057;
    wire [1:0] _9056;
    wire [5:0] _9058;
    wire _9054;
    wire _9052;
    wire _9053;
    wire _9055;
    wire [5:0] _9059;
    wire [5:0] _424;
    reg [5:0] _2131;
    wire _2946;
    wire _4939;
    wire _4942;
    wire _4944;
    wire _4948;
    wire f_tb_load;
    wire _9066;
    wire _9068;
    wire _9072;
    wire _9063;
    wire [1:0] _4931;
    wire [1:0] _4929;
    wire [1:0] _4928;
    wire [1:0] _4927;
    wire [1:0] _4926;
    reg [1:0] _4930;
    wire [1:0] f_a_tx_op;
    wire _9061;
    wire _9064;
    wire _9065;
    wire _9073;
    wire _425;
    reg _9076;
    wire _9080;
    wire f_tx_last;
    wire _1348;
    wire _1347;
    wire _1349;
    wire _1350;
    wire _1351;
    wire [3:0] _1345;
    reg _1352;
    wire _1353;
    wire [15:0] _1340;
    wire _1342;
    reg [16:0] _1335;
    wire [15:0] _1326;
    wire [15:0] _1325;
    wire _1323;
    wire _1324;
    wire [15:0] _1327;
    wire [16:0] _1328;
    wire [16:0] _1329;
    reg [16:0] _1332;
    wire [16:0] _1336;
    wire _1337;
    wire _1338;
    wire [15:0] _1318;
    wire _1320;
    reg [16:0] _1314;
    wire [16:0] _1307;
    wire [15:0] _1259;
    wire [15:0] _1258;
    wire _1256;
    wire _1257;
    wire [15:0] _1260;
    wire [16:0] _1261;
    wire [16:0] _1308;
    reg [16:0] _1311;
    wire [16:0] _1315;
    wire [16:0] _1254;
    wire _1316;
    wire _1317;
    wire _1321;
    wire _1339;
    reg [15:0] _9116;
    wire [15:0] _9107;
    wire _9100;
    wire [15:0] _9101;
    wire [15:0] _9097;
    wire _9093;
    wire _9094;
    wire _9095;
    wire [15:0] _9098;
    wire _9090;
    wire _9091;
    wire [15:0] _9102;
    wire _9088;
    wire _9089;
    wire [15:0] _9108;
    wire [15:0] _9110;
    wire [15:0] _427;
    reg [15:0] _9113;
    wire [15:0] _9117;
    wire [15:0] _428;
    reg [15:0] _9289;
    reg [2:0] _1627;
    wire _1613;
    wire [2:0] _1615;
    wire _1610;
    wire [2:0] _1612;
    wire _1616;
    wire [2:0] _1617;
    wire _1605;
    wire [2:0] _1607;
    wire _1602;
    wire [2:0] _1604;
    wire _1608;
    wire [2:0] _1609;
    wire _1618;
    wire [2:0] _1619;
    wire _1595;
    wire [2:0] _1597;
    wire _1592;
    wire [2:0] _1594;
    wire _1598;
    wire [2:0] _1599;
    wire _1587;
    wire [2:0] _1589;
    wire [7:0] _1582;
    wire [7:0] _1581;
    wire _1579;
    wire _1580;
    wire [7:0] _1583;
    wire _1584;
    wire [2:0] _1586;
    wire _1590;
    wire [2:0] _1591;
    wire _1600;
    wire [2:0] _1601;
    wire _1620;
    wire [2:0] _1621;
    reg [2:0] _1624;
    wire [2:0] f_adjage3;
    reg [2:0] _1534;
    wire _1466;
    wire [2:0] _1468;
    wire _1463;
    wire [2:0] _1465;
    wire _1469;
    wire [2:0] _1470;
    wire _1458;
    wire [2:0] _1460;
    wire _1455;
    wire [2:0] _1457;
    wire _1461;
    wire [2:0] _1462;
    wire _1471;
    wire [2:0] _1472;
    wire _1448;
    wire [2:0] _1450;
    wire _1445;
    wire [2:0] _1447;
    wire _1451;
    wire [2:0] _1452;
    wire _1440;
    wire [2:0] _1442;
    wire [7:0] _1435;
    reg [127:0] _9125;
    wire _9120;
    wire [127:0] _9121;
    wire _9118;
    wire [127:0] _9122;
    wire [127:0] _429;
    reg [127:0] _3241;
    wire [127:0] _9126;
    wire [127:0] _430;
    wire [7:0] _1434;
    wire _1432;
    wire _1433;
    wire [7:0] _1436;
    wire _1437;
    wire [2:0] _1439;
    wire _1443;
    wire [2:0] _1444;
    wire _1453;
    wire [2:0] _1454;
    wire _1473;
    wire [2:0] _1474;
    reg [2:0] _1531;
    wire [2:0] f_adjage2;
    reg [2:0] _1366;
    wire _1298;
    wire [2:0] _1300;
    wire _1295;
    wire [2:0] _1297;
    wire _1301;
    wire [2:0] _1302;
    wire _1290;
    wire [2:0] _1292;
    wire _1287;
    wire [2:0] _1289;
    wire _1293;
    wire [2:0] _1294;
    wire _1303;
    wire [2:0] _1304;
    wire _1280;
    wire [2:0] _1282;
    wire _1277;
    wire [2:0] _1279;
    wire _1283;
    wire [2:0] _1284;
    wire _1272;
    wire [2:0] _1274;
    wire [7:0] _1267;
    reg [127:0] _9134;
    wire _9129;
    wire [127:0] _9130;
    wire _9127;
    wire [127:0] _9131;
    wire [127:0] _431;
    reg [127:0] _3245;
    wire [127:0] _9135;
    wire [127:0] _432;
    wire [7:0] _1266;
    wire _1264;
    wire _1265;
    wire [7:0] _1268;
    wire _1269;
    wire [2:0] _1271;
    wire _1275;
    wire [2:0] _1276;
    wire _1285;
    wire [2:0] _1286;
    wire _1305;
    wire [2:0] _1306;
    reg [2:0] _1363;
    wire [2:0] f_adjage1;
    reg [2:0] _1156;
    wire [2:0] _912;
    wire [2:0] _909;
    wire [2:0] _906;
    reg [2:0] _9146;
    wire _9137;
    wire [2:0] _9139;
    wire _9136;
    wire [2:0] _9140;
    wire [2:0] _433;
    reg [2:0] _9143;
    wire [2:0] _9147;
    wire [2:0] f_tage0;
    wire _901;
    wire _902;
    wire _899;
    wire _903;
    wire _904;
    wire [2:0] _907;
    wire _896;
    wire _897;
    wire _895;
    wire _898;
    wire [2:0] _910;
    wire _892;
    wire _891;
    wire _893;
    wire _894;
    wire [2:0] _913;
    wire _888;
    wire _889;
    wire [2:0] _914;
    wire _886;
    wire [2:0] _915;
    wire [2:0] _882;
    wire [2:0] _879;
    wire [2:0] _876;
    reg [2:0] _9158;
    wire _9149;
    wire [2:0] _9151;
    wire _9148;
    wire [2:0] _9152;
    wire [2:0] _435;
    reg [2:0] _9155;
    wire [2:0] _9159;
    wire [2:0] f_tage1;
    wire _871;
    wire _872;
    wire _869;
    wire _873;
    wire _874;
    wire [2:0] _877;
    wire _866;
    wire _867;
    wire _865;
    wire _868;
    wire [2:0] _880;
    wire _862;
    wire _861;
    wire _863;
    wire _864;
    wire [2:0] _883;
    wire _858;
    wire _859;
    wire [2:0] _884;
    wire _856;
    wire [2:0] _885;
    wire _916;
    wire [2:0] _917;
    wire [2:0] _850;
    wire [2:0] _847;
    wire [2:0] _844;
    reg [2:0] _9170;
    wire _9161;
    wire [2:0] _9163;
    wire _9160;
    wire [2:0] _9164;
    wire [2:0] _437;
    reg [2:0] _9167;
    wire [2:0] _9171;
    wire [2:0] f_tage2;
    wire _839;
    wire _840;
    wire _837;
    wire _841;
    wire _842;
    wire [2:0] _845;
    wire _834;
    wire _835;
    wire _833;
    wire _836;
    wire [2:0] _848;
    wire _830;
    wire _829;
    wire _831;
    wire _832;
    wire [2:0] _851;
    wire _826;
    wire _827;
    wire [2:0] _852;
    wire _824;
    wire [2:0] _853;
    wire [2:0] _820;
    wire [2:0] _817;
    wire [2:0] _814;
    reg [2:0] _9182;
    wire _9173;
    wire [2:0] _9175;
    wire _9172;
    wire [2:0] _9176;
    wire [2:0] _439;
    reg [2:0] _9179;
    wire [2:0] _9183;
    wire [2:0] f_tage3;
    wire _809;
    wire _810;
    wire _807;
    wire _811;
    wire _812;
    wire [2:0] _815;
    wire _804;
    wire _805;
    wire _803;
    wire _806;
    wire [2:0] _818;
    wire _800;
    wire _799;
    wire _801;
    wire _802;
    wire [2:0] _821;
    wire _796;
    wire _797;
    wire [2:0] _822;
    wire _794;
    wire [2:0] _823;
    wire _854;
    wire [2:0] _855;
    wire _918;
    wire [2:0] _919;
    wire [2:0] _786;
    wire [2:0] _783;
    wire [2:0] _780;
    reg [2:0] _9194;
    wire _9185;
    wire [2:0] _9187;
    wire _9184;
    wire [2:0] _9188;
    wire [2:0] _441;
    reg [2:0] _9191;
    wire [2:0] _9195;
    wire [2:0] f_tage4;
    wire _775;
    wire _776;
    wire _773;
    wire _777;
    wire _778;
    wire [2:0] _781;
    wire _770;
    wire _771;
    wire _769;
    wire _772;
    wire [2:0] _784;
    wire _766;
    wire _765;
    wire _767;
    wire _768;
    wire [2:0] _787;
    wire _762;
    wire _763;
    wire [2:0] _788;
    wire _760;
    wire [2:0] _789;
    wire [2:0] _756;
    wire [2:0] _753;
    wire [2:0] _750;
    reg [2:0] _9206;
    wire _9197;
    wire [2:0] _9199;
    wire _9196;
    wire [2:0] _9200;
    wire [2:0] _443;
    reg [2:0] _9203;
    wire [2:0] _9207;
    wire [2:0] f_tage5;
    wire _745;
    wire _746;
    wire _743;
    wire _747;
    wire _748;
    wire [2:0] _751;
    wire _740;
    wire _741;
    wire _739;
    wire _742;
    wire [2:0] _754;
    wire _736;
    wire _735;
    wire _737;
    wire _738;
    wire [2:0] _757;
    wire _732;
    wire _733;
    wire [2:0] _758;
    wire _730;
    wire [2:0] _759;
    wire _790;
    wire [2:0] _791;
    wire [2:0] _724;
    wire [2:0] _721;
    wire [2:0] _718;
    reg [2:0] _9218;
    wire _9209;
    wire [2:0] _9211;
    wire _9208;
    wire [2:0] _9212;
    wire [2:0] _445;
    reg [2:0] _9215;
    wire [2:0] _9219;
    wire [2:0] f_tage6;
    wire _713;
    wire _714;
    wire _711;
    wire _715;
    wire _716;
    wire [2:0] _719;
    wire _708;
    wire _709;
    wire _707;
    wire _710;
    wire [2:0] _722;
    wire _704;
    wire _703;
    wire _705;
    wire _706;
    wire [2:0] _725;
    wire _700;
    wire _701;
    wire [2:0] _726;
    wire _698;
    wire [2:0] _727;
    wire [2:0] _694;
    wire [2:0] _691;
    wire [2:0] _688;
    reg [2:0] _9230;
    wire _9221;
    wire [2:0] _9223;
    wire _9220;
    wire [2:0] _9224;
    wire [2:0] _447;
    reg [2:0] _9227;
    wire [2:0] _9231;
    wire [2:0] f_tage7;
    wire _674;
    wire _675;
    wire _672;
    wire _676;
    wire _686;
    wire [2:0] _689;
    wire _669;
    wire _670;
    wire _668;
    wire _671;
    wire [2:0] _692;
    wire _665;
    wire _664;
    wire _666;
    wire _667;
    wire [2:0] _695;
    wire _650;
    wire _651;
    wire [2:0] _696;
    wire [7:0] _646;
    reg [127:0] _9239;
    reg [127:0] _636;
    wire [127:0] _637;
    wire _9234;
    wire [127:0] _9235;
    wire _9232;
    wire [127:0] _9236;
    wire [127:0] _449;
    reg [127:0] _3249;
    wire [127:0] _9240;
    wire [127:0] _450;
    wire [7:0] _645;
    wire _643;
    wire _644;
    wire [7:0] _647;
    wire _648;
    wire [2:0] _697;
    wire _728;
    wire [2:0] _729;
    wire _792;
    wire [2:0] _793;
    wire _920;
    wire [2:0] _921;
    reg [2:0] _1153;
    wire [2:0] f_adjage0;
    reg [2:0] _9104;
    wire [2:0] _9106;
    wire [15:0] _9280;
    wire _9276;
    wire [15:0] _9277;
    wire [15:0] _9273;
    wire _9269;
    wire _9270;
    wire [8:0] _683;
    wire _684;
    wire [5:0] _680;
    wire _682;
    reg [8:0] _9250;
    wire [8:0] _9241;
    wire [8:0] _9242;
    wire [8:0] _9244;
    wire [8:0] _451;
    reg [8:0] _9247;
    wire [8:0] _9251;
    wire [8:0] _452;
    wire [2:0] _677;
    wire _679;
    reg f_tick;
    wire _9271;
    wire [15:0] _9274;
    reg [2:0] _9262;
    wire [2:0] _9253;
    wire [2:0] _9254;
    wire [2:0] _9256;
    wire [2:0] _453;
    reg [2:0] _9259;
    wire [2:0] _9263;
    wire [2:0] f_ent_rst;
    wire _9266;
    wire [1:0] _659;
    wire _661;
    wire _662;
    wire _656;
    wire _653;
    wire _654;
    wire _657;
    wire f_pre_fix;
    wire _9267;
    wire [15:0] _9278;
    wire _9264;
    wire _9265;
    wire [15:0] _9281;
    wire [15:0] _9283;
    wire [15:0] _455;
    reg [15:0] _9286;
    wire [15:0] _9290;
    wire [15:0] _456;
    wire [1:0] _1250;
    reg [15:0] _1251;
    wire _1253;
    wire _1343;
    wire [1:0] _611;
    wire [3:0] _612;
    wire [7:0] _613;
    reg [7:0] _9307;
    wire [111:0] _1218;
    wire [7:0] f_chgmask3;
    wire [111:0] _1212;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _9297;
    wire [7:0] _9298;
    wire [7:0] _9299;
    wire [7:0] f_watch;
    wire [7:0] _9294;
    wire [7:0] _9295;
    wire [7:0] _9300;
    wire _9291;
    wire _9292;
    wire [7:0] _9301;
    reg [7:0] _9304;
    wire [7:0] _9308;
    wire [7:0] f_kept;
    wire [7:0] _614;
    reg [7:0] _607;
    reg [7:0] _548;
    wire [7:0] _608;
    wire [7:0] f_chg_now;
    reg [7:0] _9321;
    wire _9310;
    wire [7:0] _9312;
    wire _9309;
    wire [7:0] _9313;
    wire [7:0] _9315;
    wire [7:0] _458;
    reg [7:0] _9318;
    wire [7:0] _9322;
    wire [7:0] f_changed;
    wire [7:0] _610;
    wire [7:0] f_changed_all;
    wire [7:0] _1244;
    wire _1246;
    wire _1247;
    wire [7:0] f_chgmask1;
    wire _1243;
    wire _1248;
    wire [7:0] _1237;
    wire [7:0] _1235;
    wire [7:0] _461;
    reg [7:0] _542;
    reg [7:0] f_pins_s;
    wire [7:0] _1236;
    wire [7:0] _1238;
    wire _1240;
    wire [111:0] _1206;
    wire f_valid1;
    wire _1241;
    wire _1249;
    wire _1344;
    wire _1354;
    wire _1396;
    wire _1397;
    wire _1401;
    wire f_fire1;
    wire [1:0] _1575;
    wire [1:0] f_winner;
    reg [2:0] _9085;
    wire [2:0] f_a_rst;
    wire _9323;
    wire _3698;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9324;
    wire [15:0] _9340;
    wire [15:0] _9342;
    wire [15:0] _462;
    reg [15:0] _9345;
    wire [15:0] _9349;
    wire [15:0] f_clk0;
    wire [1:0] _3265;
    reg [15:0] _3266;
    wire [15:0] _3264;
    wire _3267;
    wire [63:0] _658;
    wire _3262;
    wire _3260;
    wire _3261;
    wire _3263;
    wire _3268;
    wire _3270;
    wire _3295;
    wire f_viol_now;
    wire [2:0] _9355;
    wire [2:0] _9358;
    wire _9351;
    wire [2:0] _9359;
    wire _9350;
    wire [2:0] _9362;
    wire [2:0] _9364;
    wire [2:0] _464;
    reg [2:0] _9367;
    wire [2:0] _9371;
    wire [2:0] f_beat;
    wire _9374;
    wire [127:0] _9375;
    wire _9372;
    wire [127:0] _9376;
    wire [127:0] _466;
    reg [127:0] _3237;
    wire [127:0] _9380;
    wire [127:0] _467;
    wire [511:0] f_rec;
    wire [111:0] _593;
    wire f_valid0;
    wire _601;
    wire _621;
    wire _959;
    wire _1142;
    wire _1194;
    wire _1195;
    wire _1201;
    wire f_fire0;
    wire _1678;
    wire _1679;
    wire _1796;
    wire _9381;
    wire f_in_eval;
    wire _9382;
    wire _9383;
    wire _9390;
    wire _468;
    reg _3692;
    wire _3693;
    wire _3695;
    reg _3687;
    wire _3688;
    wire _9393;
    wire _9392;
    wire _9394;
    wire _9395;
    wire _469;
    reg _3684;
    wire _3689;
    wire f_stop_me;
    wire [1:0] _9687;
    wire _3676;
    reg _3679;
    wire _3680;
    wire _3670;
    reg _3673;
    wire _9397;
    wire [7:0] _9398;
    wire [7:0] _9399;
    wire [7:0] _470;
    reg [7:0] _1799;
    wire _1800;
    wire [7:0] _9409;
    wire [7:0] _9410;
    wire [3:0] _9405;
    wire _9407;
    wire _9402;
    wire _9403;
    wire _9400;
    wire _9401;
    wire _9404;
    wire _9408;
    wire [7:0] _9411;
    wire [7:0] _471;
    reg [7:0] _572;
    wire _3666;
    wire _3667;
    wire _3668;
    wire [5:0] _9415;
    wire [15:0] _9412;
    wire _9413;
    wire _9414;
    wire [5:0] _9416;
    wire [5:0] _472;
    reg [5:0] _3659;
    wire [6:0] _3660;
    wire _3661;
    wire [5:0] _9420;
    wire [15:0] _9417;
    wire _9418;
    wire _9419;
    wire [5:0] _9421;
    wire [5:0] _473;
    reg [5:0] _3654;
    wire [6:0] _3655;
    wire _3656;
    wire _3662;
    wire _3651;
    wire _3663;
    wire [5:0] _9424;
    wire [3:0] _9422;
    wire _9423;
    wire [5:0] _9425;
    wire [5:0] _9426;
    wire [5:0] _474;
    reg [5:0] _3647;
    wire [6:0] _3648;
    wire _3649;
    wire [5:0] _9429;
    wire _9428;
    wire [5:0] _9430;
    wire [5:0] _9431;
    wire [5:0] _475;
    reg [5:0] _3642;
    wire gnd;
    wire [6:0] _3643;
    wire _3644;
    wire _3650;
    wire _3664;
    wire [7:0] _9438;
    wire [7:0] _9439;
    wire [7:0] _476;
    reg [7:0] _9434;
    wire [7:0] _9446;
    wire [7:0] _9447;
    wire [7:0] _477;
    reg [7:0] _9442;
    wire [7:0] _9454;
    wire [7:0] _9455;
    wire [7:0] _478;
    reg [7:0] _9450;
    wire [7:0] _9462;
    wire [7:0] _9463;
    wire [7:0] _479;
    reg [7:0] _9458;
    wire [31:0] _9650;
    wire [31:0] _9648;
    wire [31:0] _9578;
    wire [30:0] _9576;
    wire [31:0] _9577;
    wire [31:0] _9579;
    wire [30:0] _9573;
    wire [31:0] _9574;
    wire [30:0] _9566;
    wire [31:0] _9567;
    wire [31:0] _9569;
    wire [30:0] _9563;
    wire [31:0] _9564;
    wire [30:0] _9556;
    wire [31:0] _9557;
    wire [31:0] _9559;
    wire [30:0] _9553;
    wire [31:0] _9554;
    wire [30:0] _9546;
    wire [31:0] _9547;
    wire [31:0] _9549;
    wire [30:0] _9543;
    wire [31:0] _9544;
    wire [30:0] _9536;
    wire [31:0] _9537;
    wire [31:0] _9539;
    wire [30:0] _9533;
    wire [31:0] _9534;
    wire [30:0] _9526;
    wire [31:0] _9527;
    wire [31:0] _9529;
    wire [30:0] _9523;
    wire [31:0] _9524;
    wire [30:0] _9516;
    wire [31:0] _9517;
    wire [31:0] _9519;
    wire [30:0] _9513;
    wire [31:0] _9514;
    wire [30:0] _9506;
    wire [31:0] _9507;
    wire [31:0] _9509;
    wire [30:0] _9503;
    wire [31:0] _9504;
    wire [7:0] _9497;
    wire [7:0] _9496;
    wire [7:0] _9495;
    wire [7:0] _9494;
    wire [7:0] _9493;
    wire [7:0] _9492;
    wire [7:0] _9491;
    wire [7:0] _9490;
    wire [7:0] _9489;
    wire [7:0] _9488;
    wire [7:0] _9487;
    wire [7:0] _9486;
    wire [7:0] _9485;
    wire [7:0] _9484;
    wire [7:0] _9483;
    wire [127:0] _481;
    wire [7:0] _9482;
    wire [3:0] _9479;
    wire [3:0] _9481;
    reg [7:0] _9498;
    wire [31:0] _9499;
    wire _9476;
    wire _9477;
    wire [31:0] _9581;
    wire [31:0] _9474;
    wire [31:0] _9582;
    wire [31:0] _482;
    reg [31:0] _9472;
    wire [31:0] _9500;
    wire _9501;
    wire [31:0] _9510;
    wire _9511;
    wire [31:0] _9520;
    wire _9521;
    wire [31:0] _9530;
    wire _9531;
    wire [31:0] _9540;
    wire _9541;
    wire [31:0] _9550;
    wire _9551;
    wire [31:0] _9560;
    wire _9561;
    wire [31:0] _9570;
    wire _9571;
    wire [31:0] _9580;
    wire [31:0] _9649;
    wire f_sw_match;
    wire _9652;
    wire _9654;
    wire _1967;
    wire _1966;
    wire f_store_we;
    wire _9642;
    wire _9643;
    wire _9645;
    wire _9647;
    wire [6:0] _2028;
    wire _9595;
    wire [6:0] _9589;
    wire [6:0] _9590;
    wire [6:0] _9591;
    wire [6:0] _483;
    reg [6:0] _9585;
    wire _9593;
    wire _9596;
    wire [6:0] _9598;
    wire [6:0] _9599;
    wire [6:0] _484;
    reg [6:0] _2030;
    wire [12:0] _2032;
    wire [12:0] _9602;
    wire [12:0] _9603;
    wire [12:0] _9601;
    wire [12:0] _9604;
    wire [12:0] _485;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _9638;
    wire [3:0] _9586;
    wire _9588;
    wire _9607;
    wire _9608;
    wire _486;
    reg _5155;
    wire f_spec_we;
    wire [3:0] _9435;
    wire _9437;
    wire _9611;
    wire [3:0] _9443;
    wire _9445;
    wire _9613;
    wire [3:0] _9451;
    wire _9453;
    wire _9615;
    wire [3:0] _9459;
    wire _9461;
    wire _9617;
    wire _5030;
    wire _5027;
    wire _5028;
    wire _5029;
    wire _5031;
    wire _9618;
    wire _487;
    reg _9632;
    wire _2220;
    wire _2221;
    wire _9621;
    wire _488;
    reg _1965;
    wire _9629;
    wire _9633;
    wire _9634;
    wire _9635;
    wire _9640;
    wire _9468;
    wire _9624;
    wire _9623;
    wire _9625;
    wire _9626;
    wire _489;
    reg _9466;
    wire _9467;
    wire _9469;
    wire _9628;
    wire _9641;
    wire _490;
    reg f_sweeping;
    wire _9655;
    wire _491;
    reg f_image_valid;
    wire _9658;
    wire [3:0] _4892;
    wire _9657;
    wire _9659;
    wire _4888;
    wire _4889;
    wire _4885;
    wire _4886;
    wire _3937;
    wire _4887;
    wire _4890;
    wire _9660;
    wire _492;
    reg _3635;
    wire _3639;
    wire _3665;
    wire _3669;
    wire _3674;
    wire _9661;
    wire _9662;
    wire _493;
    reg _979;
    wire f_slot;
    wire _3632;
    wire _3675;
    wire f_start_ok;
    wire [1:0] _9689;
    wire [1:0] _494;
    reg [1:0] _528;
    wire _524;
    wire [1:0] _9693;
    wire [1:0] _495;
    wire _520;
    wire _532;
    wire _9694;
    wire _496;
    wire _9698;
    wire _9696;
    wire _3932;
    wire _1844;
    wire _1839;
    wire _1845;
    wire _3933;
    wire _9697;
    wire _9699;
    wire [4:0] _9703;
    wire [4:0] _497;
    reg [4:0] _523;
    wire [2:0] _9773;
    wire [7:0] _9776;
    wire [2:0] _9772;
    reg [7:0] _9791;
    wire [12:0] _9769;
    wire [12:0] _9768;
    wire _9770;
    wire [7:0] _9792;
    wire [15:0] _9766;
    wire _9767;
    wire [7:0] _9795;
    wire _9765;
    wire [7:0] _9800;
    wire _9763;
    wire [7:0] _9801;
    wire [12:0] _9722;
    wire [15:0] _9724;
    wire [15:0] _9721;
    wire [2:0] _9716;
    wire _9718;
    wire _9715;
    wire _9719;
    wire [15:0] _9725;
    wire [7:0] _9711;
    wire [15:0] _9712;
    wire [7:0] _9708;
    wire [15:0] _9709;
    wire _9707;
    wire [15:0] _9710;
    wire _9705;
    wire [15:0] _9713;
    wire [15:0] _9726;
    wire [15:0] _9727;
    wire [15:0] _498;
    reg [15:0] _1945;
    wire [9:0] _3934;
    wire _3936;
    wire [7:0] _9892;
    wire [2:0] _1846;
    reg [7:0] _9916;
    wire _500;
    reg _1858;
    reg _1861;
    wire [6:0] _9728;
    wire [6:0] _9729;
    wire [6:0] _501;
    reg [6:0] _1855;
    wire [7:0] _1862;
    wire _9735;
    wire [7:0] _9736;
    wire [7:0] _9737;
    wire [7:0] _9739;
    wire [7:0] _502;
    reg [7:0] _1842;
    wire _1843;
    wire [1:0] _9744;
    wire _9741;
    wire _9742;
    wire [1:0] _9745;
    wire _1832;
    wire _1833;
    wire [1:0] _9746;
    wire [1:0] _9748;
    wire [1:0] _503;
    reg [1:0] _1836;
    wire _1838;
    wire _9760;
    wire [7:0] _9917;
    wire [6:0] _9757;
    wire [7:0] _9759;
    wire [2:0] _9750;
    wire _1826;
    wire _1822;
    wire _1827;
    wire [2:0] _9751;
    wire [2:0] _9753;
    wire [2:0] _504;
    reg [2:0] _1830;
    wire _5139;
    wire [7:0] _9918;
    reg _1825;
    wire _506;
    reg _1818;
    reg _1821;
    wire _5132;
    wire _5133;
    wire _5134;
    wire [7:0] _9919;
    wire _9732;
    reg _9731;
    wire _9733;
    wire [7:0] _9923;
    wire [7:0] _507;
    reg [7:0] _9756;
    wire _9924;
    wire vdd;
    wire _509;
    wire _511;
    wire _513;
    reg _1812;
    reg _1814;
    wire _1815;
    wire _9925;
    assign _577 = 24'b000000000000000000000000;
    assign _580 = f_tr_first ? _577 : f_tr_gap;
    assign _581 = _575 ? _580 : _578;
    assign _1 = _581;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _578 <= _577;
        else
            _578 <= _1;
    end
    assign _1911 = { _578,
                     _548 };
    assign _1905 = _45[11:0];
    assign _1902 = _1895 < _1892;
    assign _1903 = f_s2_two & _1902;
    assign _1904 = _1903 ? _1892 : _1895;
    assign _1906 = _1904 < _1905;
    assign _1907 = _1906 ? _1905 : _1904;
    assign _1908 = _1888 ? _1904 : _1907;
    assign _1894 = 12'b000000000000;
    assign _1671 = 12'b111111111111;
    assign _1668 = _1666[11:0];
    assign _1665 = 13'b0000000000000;
    assign _1662 = 10'b0000000000;
    assign _1663 = { _1662,
                     _1659 };
    assign _1664 = _1655 - _1663;
    assign _1658 = 3'b000;
    assign _1633 = f_wt_d[2:0];
    assign _1634 = _589 ? _1633 : _1629;
    assign _2 = _1634;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1659 <= _1658;
        else
            _1659 <= _2;
    end
    assign _1660 = { _1662,
                     _1659 };
    assign _1643 = f_wt_d[16:4];
    assign _1641 = 13'b1111111111111;
    assign _1640 = _1638[12:0];
    assign _1635 = 16'b0001111111111111;
    assign _1639 = _1635 < _1638;
    assign _1642 = _1639 ? _1641 : _1640;
    assign _1644 = _589 ? _1643 : _1642;
    assign _3 = _1644;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1655 <= _1665;
        else
            _1655 <= _3;
    end
    assign _1661 = _1655 < _1660;
    assign _1666 = _1661 ? _1665 : _1664;
    assign _1652 = 13'b0111111111111;
    assign _1667 = _1652 < _1666;
    assign _1670 = _1667 ? _1671 : _1668;
    assign _1650 = 1'b0;
    assign _1647 = f_wt_d[3:3];
    assign _1645 = 16'b1111111111111111;
    assign _1646 = _1638 == _1645;
    assign _1648 = _589 ? _1647 : _1646;
    assign _4 = _1648;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1651 <= _1650;
        else
            _1651 <= _4;
    end
    assign _1672 = _1651 ? _1671 : _1670;
    assign _5 = _1672;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1895 <= _1894;
        else
            _1895 <= _5;
    end
    assign _1675 = _1638[11:0];
    assign _1673 = 16'b0000111111111111;
    assign _1674 = _1673 < _1638;
    assign _1677 = _1674 ? _1671 : _1675;
    assign _6 = _1677;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1892 <= _1894;
        else
            _1892 <= _6;
    end
    assign _1896 = _1892 < _1895;
    assign _1897 = f_s2_two & _1896;
    assign _1898 = _1897 ? _1892 : _1895;
    assign _1889 = _45[23:12];
    assign _1899 = _1889 < _1898;
    assign _1900 = _1899 ? _1889 : _1898;
    assign _1887 = 8'b00000000;
    assign _1888 = _1872 == _1887;
    assign _1901 = _1888 ? _1898 : _1900;
    assign _1885 = 8'b11111111;
    assign _1884 = _1882[7:0];
    assign _1879 = 2'b10;
    assign _1878 = 2'b01;
    assign _7 = _1810;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_two <= _1650;
        else
            f_s2_two <= _7;
    end
    assign _1880 = f_s2_two ? _1879 : _1878;
    assign _1874 = 7'b0000000;
    assign _1881 = { _1874,
                     _1880 };
    assign _1872 = _45[31:24];
    assign _1873 = { gnd,
                     _1872 };
    assign _1882 = _1873 + _1881;
    assign _1883 = _1882[8:8];
    assign _1886 = _1883 ? _1885 : _1884;
    assign _1909 = { _1886,
                     _1901,
                     _1908 };
    assign _1851 = 32'b00000000000000000000000000000000;
    assign _1863 = _1852[31:8];
    assign _1864 = { _1862,
                     _1863 };
    assign _1865 = _1849 ? _1864 : _1852;
    assign _8 = _1865;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1852 <= _1851;
        else
            _1852 <= _8;
    end
    assign _1910 = f_s2_v ? _1909 : _1852;
    assign _1912 = f_tw_v ? _1911 : _1910;
    assign _1930 = f_s2_v | f_host_cov_we;
    assign _1931 = _1930 | f_tw_v;
    assign _1935 = ~ f_tw_v;
    assign _1928 = ~ f_sweeping;
    assign _1923 = ~ f_tw_v;
    assign _1921 = ~ f_wt_v;
    assign _1919 = ~ f_s1_v;
    assign _1917 = ~ f_s2_v;
    assign _1916 = _1915 & _532;
    assign _1918 = _1916 & _1917;
    assign _1920 = _1918 & _1919;
    assign _1922 = _1920 & _1921;
    assign _1924 = _1922 & _1923;
    assign f_host_cov_we = _1924 & _1928;
    assign _1933 = ~ f_host_cov_we;
    assign _1932 = ~ f_s2_v;
    assign _1934 = _1932 & _1933;
    assign _1936 = _1934 & _1935;
    assign _12 = _1939;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1961 <= _1887;
        else
            _1961 <= _12;
    end
    assign _13 = f_s1_addr;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_addr <= _1887;
        else
            f_s2_addr <= _13;
    end
    assign _1949 = _1945[9:2];
    assign _1950 = _1948 ? _1949 : _1942;
    assign _1951 = _1849 ? _1950 : _1942;
    assign _14 = _1951;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1942 <= _1887;
        else
            _1942 <= _14;
    end
    assign _1952 = _1945[9:2];
    assign _1953 = _1915 ? _1942 : _1952;
    assign _1954 = f_s1_v ? f_s1_addr : _1953;
    assign _1958 = f_s2_v ? f_s2_addr : _1954;
    assign _1962 = f_tw_v ? _1961 : _1958;
    assign _2217 = _2209 & _2207;
    assign _2216 = _2209 & _2205;
    assign _2215 = _2209 & _2203;
    assign _2214 = _2209 & _2201;
    assign _2213 = _2209 & _2198;
    assign _2212 = _2209 & _2195;
    assign _2211 = _2209 & _2191;
    assign _2209 = ~ _2182;
    assign _2210 = _2209 & _2187;
    assign _2207 = _2200 & _2197;
    assign _2208 = _2182 & _2207;
    assign _2205 = _2200 & _2194;
    assign _2206 = _2182 & _2205;
    assign _2203 = _2200 & _2190;
    assign _2204 = _2182 & _2203;
    assign _2200 = ~ _2183;
    assign _2201 = _2200 & _2186;
    assign _2202 = _2182 & _2201;
    assign _2197 = _2193 & _2189;
    assign _2198 = _2183 & _2197;
    assign _2199 = _2182 & _2198;
    assign _2193 = ~ _2184;
    assign _2194 = _2193 & _2185;
    assign _2195 = _2183 & _2194;
    assign _2196 = _2182 & _2195;
    assign _2189 = ~ _2185;
    assign _2190 = _2184 & _2189;
    assign _2191 = _2183 & _2190;
    assign _2192 = _2182 & _2191;
    assign _2185 = _2181[0:0];
    assign _2184 = _2181[1:1];
    assign _2186 = _2184 & _2185;
    assign _2183 = _2181[2:2];
    assign _2187 = _2183 & _2186;
    assign _2180 = _2179[3:0];
    assign _2176 = _2175[3:0];
    assign _2181 = f_store_we ? _2180 : _2176;
    assign _2182 = _2181[3:3];
    assign _2188 = _2182 & _2187;
    assign _2218 = { _2188,
                     _2192,
                     _2196,
                     _2199,
                     _2202,
                     _2204,
                     _2206,
                     _2208,
                     _2210,
                     _2211,
                     _2212,
                     _2213,
                     _2214,
                     _2215,
                     _2216,
                     _2217 };
    assign _2225 = _2221 ? _1862 : _2224;
    assign _17 = _2225;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2224 <= _1887;
        else
            _2224 <= _17;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2588 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2588;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wd0 <= _1887;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2945 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _2945;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wd1 <= _1887;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2988 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _2988;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_w <= _1887;
        else
            f_tb_w <= _22;
    end
    assign _2995 = _2991 ? _1862 : _2994;
    assign _23 = _2995;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2994 <= _1887;
        else
            _2994 <= _23;
    end
    assign _3017 = _3013 ? _2994 : _3016;
    assign _24 = _3017;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3016 <= _1887;
        else
            _3016 <= _24;
    end
    assign _3018 = f_tb_wv ? f_tb_w : _3016;
    assign _3019 = f_pkt_g1 ? f_pkt_wd1 : _3018;
    assign _3020 = f_pkt_g0 ? f_pkt_wd0 : _3019;
    assign _3021 = f_store_we ? _2224 : _3020;
    assign _3022 = { _3021,
                     _3021 };
    assign _3023 = { _3022,
                     _3022 };
    assign _3024 = { _3023,
                     _3023 };
    assign _3025 = { _3024,
                     _3024 };
    assign _3043 = f_store_we | _3042;
    assign _3041 = f_pkt_gh & _3040;
    assign _3027 = f_pkt_g1 & _2108;
    assign _3026 = f_pkt_g0 & _2041;
    assign _3028 = _3026 | _3027;
    assign _3029 = _3028 | f_tb_wr;
    assign _3042 = _3029 | _3041;
    assign _3051 = ~ _3042;
    assign _3045 = f_pkt_g0 | f_pkt_g1;
    assign _3049 = _3045 | f_tb_rd;
    assign _3050 = _3049 | f_pkt_gh;
    assign _3052 = _3050 & _3051;
    assign _3044 = f_fetch_rd | f_sweeping;
    assign _3053 = _3044 | _3052;
    assign _3064 = f_beat[1:0];
    assign _3065 = { _195,
                     _3064 };
    assign _3062 = f_sw_cnt[11:4];
    assign _3054 = _1945[11:0];
    assign _3055 = _2221 ? _3054 : _2179;
    assign _28 = _3055;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2179 <= _1894;
        else
            _2179 <= _28;
    end
    assign _3057 = _2179[11:4];
    assign _3056 = _2175[11:4];
    assign _3058 = f_store_we ? _3057 : _3056;
    assign _3063 = f_sweeping ? _3062 : _3058;
    assign _3066 = f_fetch_rd ? _3065 : _3063;
    assign _3213 = _3080 & _3212;
    assign _3214 = ~ _3213;
    assign _3215 = f_poe & _3214;
    assign _3216 = ~ _3080;
    assign _3217 = _3212 & _3216;
    assign _3290 = { _3283,
                     _3286,
                     _3289 };
    assign _3259 = { _3231,
                     _3254,
                     _3258,
                     _185 };
    assign _3224 = _3222[5:4];
    assign _3228 = { _3224,
                     _3227 };
    assign _3223 = _3222[3:0];
    assign _3218 = _1799[5:4];
    always @* begin
        case (_3218)
        0:
            _3291 = _3223;
        1:
            _3291 = _3228;
        2:
            _3291 = _3259;
        default:
            _3291 = _3290;
        endcase
    end
    assign _9921 = ~ _161;
    assign _9920 = ~ _162;
    assign _9922 = { _172,
                     _171,
                     _170,
                     _163,
                     _9920,
                     _9921,
                     _160,
                     _159 };
    assign _3357 = _3333 ? _3356 : _3336;
    assign _36 = _3357;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3336 <= _1887;
        else
            _3336 <= _36;
    end
    assign _37 = _3336;
    assign _9915 = _7281 ? _1887 : _37;
    assign _3572 = 5'b11111;
    assign _3573 = _38 == _3572;
    assign _3574 = _3361 & _3573;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3575 <= _1887;
        else
            if (_3574)
                _3575 <= _316;
    end
    assign _3566 = 5'b11110;
    assign _3567 = _38 == _3566;
    assign _3568 = _3361 & _3567;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3569 <= _1887;
        else
            if (_3568)
                _3569 <= _316;
    end
    assign _3560 = 5'b11101;
    assign _3561 = _38 == _3560;
    assign _3562 = _3361 & _3561;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3563 <= _1887;
        else
            if (_3562)
                _3563 <= _316;
    end
    assign _3554 = 5'b11100;
    assign _3555 = _38 == _3554;
    assign _3556 = _3361 & _3555;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3557 <= _1887;
        else
            if (_3556)
                _3557 <= _316;
    end
    assign _3548 = 5'b11011;
    assign _3549 = _38 == _3548;
    assign _3550 = _3361 & _3549;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3551 <= _1887;
        else
            if (_3550)
                _3551 <= _316;
    end
    assign _3542 = 5'b11010;
    assign _3543 = _38 == _3542;
    assign _3544 = _3361 & _3543;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3545 <= _1887;
        else
            if (_3544)
                _3545 <= _316;
    end
    assign _3536 = 5'b11001;
    assign _3537 = _38 == _3536;
    assign _3538 = _3361 & _3537;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3539 <= _1887;
        else
            if (_3538)
                _3539 <= _316;
    end
    assign _3530 = 5'b11000;
    assign _3531 = _38 == _3530;
    assign _3532 = _3361 & _3531;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3533 <= _1887;
        else
            if (_3532)
                _3533 <= _316;
    end
    assign _3524 = 5'b10111;
    assign _3525 = _38 == _3524;
    assign _3526 = _3361 & _3525;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3527 <= _1887;
        else
            if (_3526)
                _3527 <= _316;
    end
    assign _3518 = 5'b10110;
    assign _3519 = _38 == _3518;
    assign _3520 = _3361 & _3519;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3521 <= _1887;
        else
            if (_3520)
                _3521 <= _316;
    end
    assign _3512 = 5'b10101;
    assign _3513 = _38 == _3512;
    assign _3514 = _3361 & _3513;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3515 <= _1887;
        else
            if (_3514)
                _3515 <= _316;
    end
    assign _3506 = 5'b10100;
    assign _3507 = _38 == _3506;
    assign _3508 = _3361 & _3507;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3509 <= _1887;
        else
            if (_3508)
                _3509 <= _316;
    end
    assign _3500 = 5'b10011;
    assign _3501 = _38 == _3500;
    assign _3502 = _3361 & _3501;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3503 <= _1887;
        else
            if (_3502)
                _3503 <= _316;
    end
    assign _3494 = 5'b10010;
    assign _3495 = _38 == _3494;
    assign _3496 = _3361 & _3495;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3497 <= _1887;
        else
            if (_3496)
                _3497 <= _316;
    end
    assign _3488 = 5'b10001;
    assign _3489 = _38 == _3488;
    assign _3490 = _3361 & _3489;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3491 <= _1887;
        else
            if (_3490)
                _3491 <= _316;
    end
    assign _3482 = 5'b10000;
    assign _3483 = _38 == _3482;
    assign _3484 = _3361 & _3483;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3485 <= _1887;
        else
            if (_3484)
                _3485 <= _316;
    end
    assign _3476 = 5'b01111;
    assign _3477 = _38 == _3476;
    assign _3478 = _3361 & _3477;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3479 <= _1887;
        else
            if (_3478)
                _3479 <= _316;
    end
    assign _3470 = 5'b01110;
    assign _3471 = _38 == _3470;
    assign _3472 = _3361 & _3471;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3473 <= _1887;
        else
            if (_3472)
                _3473 <= _316;
    end
    assign _3464 = 5'b01101;
    assign _3465 = _38 == _3464;
    assign _3466 = _3361 & _3465;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3467 <= _1887;
        else
            if (_3466)
                _3467 <= _316;
    end
    assign _3458 = 5'b01100;
    assign _3459 = _38 == _3458;
    assign _3460 = _3361 & _3459;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3461 <= _1887;
        else
            if (_3460)
                _3461 <= _316;
    end
    assign _3452 = 5'b01011;
    assign _3453 = _38 == _3452;
    assign _3454 = _3361 & _3453;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3455 <= _1887;
        else
            if (_3454)
                _3455 <= _316;
    end
    assign _3446 = 5'b01010;
    assign _3447 = _38 == _3446;
    assign _3448 = _3361 & _3447;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3449 <= _1887;
        else
            if (_3448)
                _3449 <= _316;
    end
    assign _3440 = 5'b01001;
    assign _3441 = _38 == _3440;
    assign _3442 = _3361 & _3441;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3443 <= _1887;
        else
            if (_3442)
                _3443 <= _316;
    end
    assign _3434 = 5'b01000;
    assign _3435 = _38 == _3434;
    assign _3436 = _3361 & _3435;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3437 <= _1887;
        else
            if (_3436)
                _3437 <= _316;
    end
    assign _3428 = 5'b00111;
    assign _3429 = _38 == _3428;
    assign _3430 = _3361 & _3429;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3431 <= _1887;
        else
            if (_3430)
                _3431 <= _316;
    end
    assign _3422 = 5'b00110;
    assign _3423 = _38 == _3422;
    assign _3424 = _3361 & _3423;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3425 <= _1887;
        else
            if (_3424)
                _3425 <= _316;
    end
    assign _3416 = 5'b00101;
    assign _3417 = _38 == _3416;
    assign _3418 = _3361 & _3417;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3419 <= _1887;
        else
            if (_3418)
                _3419 <= _316;
    end
    assign _3410 = 5'b00100;
    assign _3411 = _38 == _3410;
    assign _3412 = _3361 & _3411;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3413 <= _1887;
        else
            if (_3412)
                _3413 <= _316;
    end
    assign _3404 = 5'b00011;
    assign _3405 = _38 == _3404;
    assign _3406 = _3361 & _3405;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3407 <= _1887;
        else
            if (_3406)
                _3407 <= _316;
    end
    assign _3398 = 5'b00010;
    assign _3399 = _38 == _3398;
    assign _3400 = _3361 & _3399;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3401 <= _1887;
        else
            if (_3400)
                _3401 <= _316;
    end
    assign _3392 = 5'b00001;
    assign _3393 = _38 == _3392;
    assign _3394 = _3361 & _3393;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3395 <= _1887;
        else
            if (_3394)
                _3395 <= _316;
    end
    assign _3386 = 5'b00000;
    assign _3368 = f_rx_rc[4:0];
    assign _3369 = _3367 + _3368;
    assign _3363 = _38 + _3392;
    assign _3364 = _3361 ? _3363 : _38;
    assign _3370 = _313 ? _3369 : _3364;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3373 <= _3386;
        else
            _3373 <= _3370;
    end
    assign _38 = _3373;
    assign _3387 = _38 == _3386;
    assign _3388 = _3361 & _3387;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3389 <= _1887;
        else
            if (_3388)
                _3389 <= _316;
    end
    assign _3382 = _3367 + _3392;
    assign _3383 = _3380 ? _3382 : _3367;
    assign _39 = _3383;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3367 <= _3386;
        else
            _3367 <= _39;
    end
    always @* begin
        case (_3367)
        0:
            _3576 = _3389;
        1:
            _3576 = _3395;
        2:
            _3576 = _3401;
        3:
            _3576 = _3407;
        4:
            _3576 = _3413;
        5:
            _3576 = _3419;
        6:
            _3576 = _3425;
        7:
            _3576 = _3431;
        8:
            _3576 = _3437;
        9:
            _3576 = _3443;
        10:
            _3576 = _3449;
        11:
            _3576 = _3455;
        12:
            _3576 = _3461;
        13:
            _3576 = _3467;
        14:
            _3576 = _3473;
        15:
            _3576 = _3479;
        16:
            _3576 = _3485;
        17:
            _3576 = _3491;
        18:
            _3576 = _3497;
        19:
            _3576 = _3503;
        20:
            _3576 = _3509;
        21:
            _3576 = _3515;
        22:
            _3576 = _3521;
        23:
            _3576 = _3527;
        24:
            _3576 = _3533;
        25:
            _3576 = _3539;
        26:
            _3576 = _3545;
        27:
            _3576 = _3551;
        28:
            _3576 = _3557;
        29:
            _3576 = _3563;
        30:
            _3576 = _3569;
        default:
            _3576 = _3575;
        endcase
    end
    assign _40 = _3576;
    assign _9912 = _162 ? _1887 : _40;
    assign _9906 = _43[47:40];
    assign _9905 = _43[39:32];
    assign _9904 = _43[31:24];
    assign _9903 = _43[23:16];
    assign _9902 = _43[15:8];
    assign _3618 = 2'b11;
    assign _3619 = _3583 == _3618;
    assign _3620 = _3580 & _3619;
    assign _3617 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3621 <= _3617;
        else
            if (_3620)
                _3621 <= _97;
    end
    assign _3613 = _3583 == _1879;
    assign _3614 = _3580 & _3613;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3615 <= _3617;
        else
            if (_3614)
                _3615 <= _97;
    end
    assign _3607 = _3583 == _1878;
    assign _3608 = _3580 & _3607;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3609 <= _3617;
        else
            if (_3608)
                _3609 <= _97;
    end
    assign _3600 = 2'b00;
    assign _3585 = _3583 + _1878;
    assign _3586 = _3580 ? _3585 : _3583;
    assign _41 = _3586;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3583 <= _3600;
        else
            _3583 <= _41;
    end
    assign _3601 = _3583 == _3600;
    assign _3602 = _3580 & _3601;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3603 <= _3617;
        else
            if (_3602)
                _3603 <= _97;
    end
    assign _3596 = _3594 + _1878;
    assign _3597 = _3591 ? _3596 : _3594;
    assign _42 = _3597;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3594 <= _3600;
        else
            _3594 <= _42;
    end
    always @* begin
        case (_3594)
        0:
            _3622 = _3603;
        1:
            _3622 = _3609;
        2:
            _3622 = _3615;
        default:
            _3622 = _3621;
        endcase
    end
    assign _43 = _3622;
    assign _9901 = _43[7:0];
    assign _9900 = _1945[2:0];
    always @* begin
        case (_9900)
        0:
            _9907 = _9901;
        1:
            _9907 = _9902;
        2:
            _9907 = _9903;
        3:
            _9907 = _9904;
        4:
            _9907 = _9905;
        default:
            _9907 = _9906;
        endcase
    end
    assign _9909 = _161 ? _1887 : _9907;
    assign _9898 = _46[31:24];
    assign _9897 = _46[23:16];
    assign _9896 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _3623 = ~ f_sweeping;
    assign _3624 = _532 & _3623;
    assign _3626 = _3624 ? _45 : _1851;
    assign _46 = _3626;
    assign _9895 = _46[7:0];
    assign _9894 = _1945[1:0];
    always @* begin
        case (_9894)
        0:
            _9899 = _9895;
        1:
            _9899 = _9896;
        2:
            _9899 = _9897;
        default:
            _9899 = _9898;
        endcase
    end
    assign _3947 = 4'b0000;
    assign _3984 = _48 == _1887;
    assign _3985 = ~ _3984;
    assign _3982 = _204 == _1878;
    assign _3986 = _3982 & _3985;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3976 <= _1887;
        else
            _3976 <= _3080;
    end
    assign _3967 = _3080 & _58;
    assign _3968 = ~ _3967;
    assign _3075 = ~ _3073;
    assign _3076 = _3075 & _47;
    assign _3729 = _658[23:16];
    assign _3727 = _1218[86:79];
    assign _3726 = _1212[86:79];
    assign _3725 = _1206[86:79];
    assign _3724 = _593[86:79];
    always @* begin
        case (f_winner)
        0:
            _3728 = _3724;
        1:
            _3728 = _3725;
        2:
            _3728 = _3726;
        default:
            _3728 = _3727;
        endcase
    end
    assign _3730 = f_entry_now ? _3729 : _3728;
    assign _3731 = _3730 & f_a_mask;
    assign _3722 = ~ f_a_mask;
    assign _3723 = _48 & _3722;
    assign _3732 = _3723 | _3731;
    assign _3773 = _3732 | _3772;
    assign _3629 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3630 <= _1887;
        else
            if (_3629)
                _3630 <= _49;
    end
    assign _47 = _3630;
    assign _3631 = f_slot ? _50 : _47;
    assign _48 = _3631;
    assign _3774 = _3704 ? _3773 : _48;
    assign _3776 = f_stop_me ? _1887 : _3774;
    assign _3778 = f_start_ok ? _1887 : _3776;
    assign _49 = _3778;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3781 <= _1887;
        else
            if (f_slot)
                _3781 <= _49;
    end
    assign _50 = _3781;
    assign _3070 = { _524,
                     _524 };
    assign _3071 = { _3070,
                     _3070 };
    assign _3072 = { _3071,
                     _3071 };
    assign _3073 = _3069 & _3072;
    assign _3074 = _3073 & _50;
    assign f_poe = _3074 | _3076;
    assign _3969 = f_poe & _3968;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3972 <= _1887;
        else
            _3972 <= _3969;
    end
    assign _3962 = ~ _3080;
    always @* begin
        case (_3201)
        0:
            _3210 = f_lane0_ck;
        1:
            _3210 = f_lane1_ck;
        default:
            _3210 = _3202;
        endcase
    end
    assign _3208 = f_lane1_out & _3202;
    assign _3207 = ~ f_lane1_out;
    assign _3205 = ~ f_lane0_out;
    assign _3206 = _3205 & _3202;
    assign _3204 = f_lane0_out & _3202;
    assign _3203 = ~ f_lane0_out;
    assign _3202 = f_pout[0:0];
    assign _3201 = _3094[2:0];
    always @* begin
        case (_3201)
        0:
            _3209 = _3202;
        1:
            _3209 = f_lane0_out;
        2:
            _3209 = _3203;
        3:
            _3209 = _3204;
        4:
            _3209 = _3206;
        5:
            _3209 = f_lane1_out;
        6:
            _3209 = _3207;
        default:
            _3209 = _3208;
        endcase
    end
    assign _3200 = _3083[0:0];
    assign _3211 = _3200 ? _3210 : _3209;
    always @* begin
        case (_3189)
        0:
            _3198 = f_lane0_ck;
        1:
            _3198 = f_lane1_ck;
        default:
            _3198 = _3190;
        endcase
    end
    assign _3196 = f_lane1_out & _3190;
    assign _3195 = ~ f_lane1_out;
    assign _3193 = ~ f_lane0_out;
    assign _3194 = _3193 & _3190;
    assign _3192 = f_lane0_out & _3190;
    assign _3191 = ~ f_lane0_out;
    assign _3190 = f_pout[1:1];
    assign _3189 = _3094[5:3];
    always @* begin
        case (_3189)
        0:
            _3197 = _3190;
        1:
            _3197 = f_lane0_out;
        2:
            _3197 = _3191;
        3:
            _3197 = _3192;
        4:
            _3197 = _3194;
        5:
            _3197 = f_lane1_out;
        6:
            _3197 = _3195;
        default:
            _3197 = _3196;
        endcase
    end
    assign _3188 = _3083[1:1];
    assign _3199 = _3188 ? _3198 : _3197;
    always @* begin
        case (_3177)
        0:
            _3186 = f_lane0_ck;
        1:
            _3186 = f_lane1_ck;
        default:
            _3186 = _3178;
        endcase
    end
    assign _3184 = f_lane1_out & _3178;
    assign _3183 = ~ f_lane1_out;
    assign _3181 = ~ f_lane0_out;
    assign _3182 = _3181 & _3178;
    assign _3180 = f_lane0_out & _3178;
    assign _3179 = ~ f_lane0_out;
    assign _3178 = f_pout[2:2];
    assign _3177 = _3094[8:6];
    always @* begin
        case (_3177)
        0:
            _3185 = _3178;
        1:
            _3185 = f_lane0_out;
        2:
            _3185 = _3179;
        3:
            _3185 = _3180;
        4:
            _3185 = _3182;
        5:
            _3185 = f_lane1_out;
        6:
            _3185 = _3183;
        default:
            _3185 = _3184;
        endcase
    end
    assign _3176 = _3083[2:2];
    assign _3187 = _3176 ? _3186 : _3185;
    always @* begin
        case (_3165)
        0:
            _3174 = f_lane0_ck;
        1:
            _3174 = f_lane1_ck;
        default:
            _3174 = _3166;
        endcase
    end
    assign _3172 = f_lane1_out & _3166;
    assign _3171 = ~ f_lane1_out;
    assign _3169 = ~ f_lane0_out;
    assign _3170 = _3169 & _3166;
    assign _3168 = f_lane0_out & _3166;
    assign _3167 = ~ f_lane0_out;
    assign _3166 = f_pout[3:3];
    assign _3165 = _3094[11:9];
    always @* begin
        case (_3165)
        0:
            _3173 = _3166;
        1:
            _3173 = f_lane0_out;
        2:
            _3173 = _3167;
        3:
            _3173 = _3168;
        4:
            _3173 = _3170;
        5:
            _3173 = f_lane1_out;
        6:
            _3173 = _3171;
        default:
            _3173 = _3172;
        endcase
    end
    assign _3164 = _3083[3:3];
    assign _3175 = _3164 ? _3174 : _3173;
    always @* begin
        case (_3153)
        0:
            _3162 = f_lane0_ck;
        1:
            _3162 = f_lane1_ck;
        default:
            _3162 = _3154;
        endcase
    end
    assign _3160 = f_lane1_out & _3154;
    assign _3159 = ~ f_lane1_out;
    assign _3157 = ~ f_lane0_out;
    assign _3158 = _3157 & _3154;
    assign _3156 = f_lane0_out & _3154;
    assign _3155 = ~ f_lane0_out;
    assign _3154 = f_pout[4:4];
    assign _3153 = _3094[14:12];
    always @* begin
        case (_3153)
        0:
            _3161 = _3154;
        1:
            _3161 = f_lane0_out;
        2:
            _3161 = _3155;
        3:
            _3161 = _3156;
        4:
            _3161 = _3158;
        5:
            _3161 = f_lane1_out;
        6:
            _3161 = _3159;
        default:
            _3161 = _3160;
        endcase
    end
    assign _3152 = _3083[4:4];
    assign _3163 = _3152 ? _3162 : _3161;
    always @* begin
        case (_3141)
        0:
            _3150 = f_lane0_ck;
        1:
            _3150 = f_lane1_ck;
        default:
            _3150 = _3142;
        endcase
    end
    assign _3148 = f_lane1_out & _3142;
    assign _3147 = ~ f_lane1_out;
    assign _3145 = ~ f_lane0_out;
    assign _3146 = _3145 & _3142;
    assign _3144 = f_lane0_out & _3142;
    assign _3143 = ~ f_lane0_out;
    assign _3142 = f_pout[5:5];
    assign _3141 = _3094[17:15];
    always @* begin
        case (_3141)
        0:
            _3149 = _3142;
        1:
            _3149 = f_lane0_out;
        2:
            _3149 = _3143;
        3:
            _3149 = _3144;
        4:
            _3149 = _3146;
        5:
            _3149 = f_lane1_out;
        6:
            _3149 = _3147;
        default:
            _3149 = _3148;
        endcase
    end
    assign _3140 = _3083[5:5];
    assign _3151 = _3140 ? _3150 : _3149;
    always @* begin
        case (_3129)
        0:
            _3138 = f_lane0_ck;
        1:
            _3138 = f_lane1_ck;
        default:
            _3138 = _3130;
        endcase
    end
    assign _3136 = f_lane1_out & _3130;
    assign _3135 = ~ f_lane1_out;
    assign _3133 = ~ f_lane0_out;
    assign _3134 = _3133 & _3130;
    assign _3132 = f_lane0_out & _3130;
    assign _3131 = ~ f_lane0_out;
    assign _3130 = f_pout[6:6];
    assign _3129 = _3094[20:18];
    always @* begin
        case (_3129)
        0:
            _3137 = _3130;
        1:
            _3137 = f_lane0_out;
        2:
            _3137 = _3131;
        3:
            _3137 = _3132;
        4:
            _3137 = _3134;
        5:
            _3137 = f_lane1_out;
        6:
            _3137 = _3135;
        default:
            _3137 = _3136;
        endcase
    end
    assign _3128 = _3083[6:6];
    assign _3139 = _3128 ? _3138 : _3137;
    assign _3832 = _2916 & _3829;
    assign _3829 = _2596[2:2];
    assign _3830 = ~ _3829;
    assign _3831 = f_strobe1 ? _3830 : _3124;
    assign _3833 = _3820 ? _3832 : _3831;
    assign _3835 = _3814 ? _1650 : _3833;
    assign _51 = _3835;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3124 <= _1650;
        else
            _3124 <= _51;
    end
    assign _3121 = _2596[1:1];
    assign f_lane1_ck = _3121 ^ _3124;
    assign _3886 = _2559 & _3883;
    assign _3883 = _2233[2:2];
    assign _3884 = ~ _3883;
    assign _3885 = f_strobe0 ? _3884 : _3119;
    assign _3887 = _3874 ? _3886 : _3885;
    assign _3889 = _3868 ? _1650 : _3887;
    assign _52 = _3889;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3119 <= _1650;
        else
            _3119 <= _52;
    end
    assign _3116 = _2233[1:1];
    assign f_lane0_ck = _3116 ^ _3119;
    always @* begin
        case (_3095)
        0:
            _3126 = f_lane0_ck;
        1:
            _3126 = f_lane1_ck;
        default:
            _3126 = _3104;
        endcase
    end
    assign _3114 = f_lane1_out & _3104;
    assign _3113 = ~ f_lane1_out;
    assign _3109 = ~ f_lane0_out;
    assign _3110 = _3109 & _3104;
    assign _3108 = f_lane0_out & _3104;
    assign _3107 = ~ f_lane0_out;
    assign _3101 = ~ _3099;
    assign _3102 = _3101 & _53;
    assign _3919 = _3918[3:0];
    assign _3921 = { _3919,
                     _3947 };
    assign _3915 = _3914[5:0];
    assign _3917 = { _3915,
                     _3600 };
    assign _3911 = f_tx_sr[6:0];
    assign _3913 = { _3911,
                     _1650 };
    assign _3910 = f_w_tx_pin[0:0];
    assign _3914 = _3910 ? _3913 : f_tx_sr;
    assign _3909 = f_w_tx_pin[1:1];
    assign _3918 = _3909 ? _3917 : _3914;
    assign _3908 = f_w_tx_pin[2:2];
    assign _3922 = _3908 ? _3921 : _3918;
    assign _3923 = _3922 & _3772;
    assign _3772 = _3771 & _3720;
    assign _3906 = ~ _3772;
    assign _3902 = _658[15:8];
    assign _3900 = _1218[78:71];
    assign _3899 = _1212[78:71];
    assign _3898 = _1206[78:71];
    assign _3897 = _593[78:71];
    always @* begin
        case (f_winner)
        0:
            _3901 = _3897;
        1:
            _3901 = _3898;
        2:
            _3901 = _3899;
        default:
            _3901 = _3900;
        endcase
    end
    assign _3903 = f_entry_now ? _3902 : _3901;
    assign _3904 = _3903 & f_a_mask;
    assign f_a_mask = _3711 & _3720;
    assign _3895 = ~ f_a_mask;
    assign _3896 = _54 & _3895;
    assign _3905 = _3896 | _3904;
    assign _3907 = _3905 & _3906;
    assign _3924 = _3907 | _3923;
    assign _3892 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3893 <= _1887;
        else
            if (_3892)
                _3893 <= _55;
    end
    assign _53 = _3893;
    assign _3894 = f_slot ? _56 : _53;
    assign _54 = _3894;
    assign _3704 = f_act_en & f_drive;
    assign _3925 = _3704 ? _3924 : _54;
    assign _3927 = f_start_ok ? _1887 : _3925;
    assign _55 = _3927;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3930 <= _1887;
        else
            if (f_slot)
                _3930 <= _55;
    end
    assign _56 = _3930;
    assign _3096 = { _524,
                     _524 };
    assign _3097 = { _3096,
                     _3096 };
    assign _3098 = { _3097,
                     _3097 };
    assign _3099 = _3069 & _3098;
    assign _3100 = _3099 & _56;
    assign f_pout = _3100 | _3102;
    assign _3104 = f_pout[7:7];
    assign _3094 = { _3087,
                     _3090,
                     _3093 };
    assign _3095 = _3094[23:21];
    always @* begin
        case (_3095)
        0:
            _3115 = _3104;
        1:
            _3115 = f_lane0_out;
        2:
            _3115 = _3107;
        3:
            _3115 = _3108;
        4:
            _3115 = _3110;
        5:
            _3115 = f_lane1_out;
        6:
            _3115 = _3113;
        default:
            _3115 = _3114;
        endcase
    end
    assign _3939 = 6'b111110;
    assign _3938 = _1945[5:0];
    assign _3940 = _3938 == _3939;
    assign _3941 = _3937 & _3940;
    assign _3942 = _3941 ? _1862 : _3083;
    assign _57 = _3942;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3083 <= _1887;
        else
            _3083 <= _57;
    end
    assign _3084 = _3083[7:7];
    assign _3127 = _3084 ? _3126 : _3115;
    assign _3212 = { _3127,
                     _3139,
                     _3151,
                     _3163,
                     _3175,
                     _3187,
                     _3199,
                     _3211 };
    assign _58 = _3212;
    assign _3963 = _58 & _3962;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3966 <= _1887;
        else
            _3966 <= _3963;
    end
    assign _3973 = _3966 & _3972;
    assign _3977 = _3973 & _3976;
    assign _3979 = _3977 == _1887;
    assign _3980 = ~ _3979;
    assign _3958 = 3'b100;
    assign _3959 = _3958 < f_beat;
    assign _3960 = f_in_fetch & _3959;
    assign _3957 = _495 == _3618;
    assign _3961 = _3957 | _3960;
    assign _3953 = f_rx_used < f_rx_rc;
    assign _3951 = 6'b100000;
    assign _3952 = _3951 < f_rx_used;
    assign _3954 = _3952 | _3953;
    assign _3950 = _3951 < _423;
    assign _3955 = _3950 | _3954;
    assign f_trip_now = { _3955,
                          _3961,
                          _3980,
                          _3986 };
    assign _3988 = trip_r | f_trip_now;
    assign _3990 = _3945 ? _3947 : _3988;
    assign _59 = _3990;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            trip_r <= _3947;
        else
            trip_r <= _59;
    end
    assign _60 = trip_r;
    assign _3994 = 1'b1;
    assign _3995 = tr_full ? _3994 : _3993;
    assign _3996 = _575 ? _3995 : _3993;
    assign _3998 = _3675 ? _1650 : _3996;
    assign _61 = _3998;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3993 <= _1650;
        else
            _3993 <= _61;
    end
    assign _62 = _3993;
    assign _63 = tr_full;
    assign _9888 = { _63,
                     _62,
                     _3600,
                     _60 };
    assign _9886 = _99[31:24];
    assign _9885 = _99[23:16];
    assign _9884 = _99[15:8];
    assign _4713 = 32'b00000000010000000000000000000111;
    assign _4711 = _4707[31:31];
    assign _4714 = _4711 ? _4713 : _1851;
    assign _4703 = _4699[31:31];
    assign _4706 = _4703 ? _4713 : _1851;
    assign _4695 = _4691[31:31];
    assign _4698 = _4695 ? _4713 : _1851;
    assign _4687 = _4683[31:31];
    assign _4690 = _4687 ? _4713 : _1851;
    assign _4679 = _4675[31:31];
    assign _4682 = _4679 ? _4713 : _1851;
    assign _4671 = _4667[31:31];
    assign _4674 = _4671 ? _4713 : _1851;
    assign _4663 = _4659[31:31];
    assign _4666 = _4663 ? _4713 : _1851;
    assign _4655 = _4651[31:31];
    assign _4658 = _4655 ? _4713 : _1851;
    assign _4647 = _4643[31:31];
    assign _4650 = _4647 ? _4713 : _1851;
    assign _4639 = _4635[31:31];
    assign _4642 = _4639 ? _4713 : _1851;
    assign _4631 = _4627[31:31];
    assign _4634 = _4631 ? _4713 : _1851;
    assign _4623 = _4619[31:31];
    assign _4626 = _4623 ? _4713 : _1851;
    assign _4615 = _4611[31:31];
    assign _4618 = _4615 ? _4713 : _1851;
    assign _4607 = _4603[31:31];
    assign _4610 = _4607 ? _4713 : _1851;
    assign _4599 = _4595[31:31];
    assign _4602 = _4599 ? _4713 : _1851;
    assign _4591 = _4587[31:31];
    assign _4594 = _4591 ? _4713 : _1851;
    assign _4583 = _4579[31:31];
    assign _4586 = _4583 ? _4713 : _1851;
    assign _4575 = _4571[31:31];
    assign _4578 = _4575 ? _4713 : _1851;
    assign _4567 = _4563[31:31];
    assign _4570 = _4567 ? _4713 : _1851;
    assign _4559 = _4555[31:31];
    assign _4562 = _4559 ? _4713 : _1851;
    assign _4551 = _97[7:0];
    assign _4534 = _4421 - _4529;
    assign _4006 = 28'b0000000000000000000000000000;
    assign _4008 = 28'b0000000000000000000000000001;
    assign _4009 = ts_hi_m1_n - _4008;
    assign _4003 = 4'b1111;
    assign _4002 = ts_reg[3:0];
    assign _4004 = _4002 == _4003;
    assign _4010 = _4004 ? _4009 : ts_hi_m1_n;
    assign _64 = _4010;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            ts_hi_m1_n <= _4006;
        else
            ts_hi_m1_n <= _64;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4531 = ts_reg[31:4];
    assign _4528 = { _4526,
                     gnd };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4035 <= _1658;
        else
            _4035 <= _4032;
    end
    assign _4027 = 3'b001;
    assign _4025 = _66 + _4027;
    assign _4020 = 3'b111;
    assign _4021 = _66 == _4020;
    assign _4022 = ~ _4021;
    assign _4019 = _199[0:0];
    assign _4023 = _4019 & _4022;
    assign _4026 = _4023 ? _4025 : _66;
    assign _4016 = _199[0:0];
    assign _4017 = ~ _4016;
    assign _4014 = f_changed[0:0];
    assign _4013 = f_chg_now[0:0];
    assign _4015 = _4013 & _4014;
    assign _4018 = _4015 & _4017;
    assign _4028 = _4018 ? _4027 : _4026;
    assign _4012 = _495 == _1878;
    assign _4029 = _4012 ? _4028 : _66;
    assign _65 = _4029;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4032 <= _1658;
        else
            _4032 <= _65;
    end
    assign _4036 = _524 ? _4035 : _4032;
    assign _66 = _4036;
    assign _4519 = _199[0:0];
    assign _4521 = _4519 ? _66 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4060 <= _1658;
        else
            _4060 <= _4057;
    end
    assign _4050 = _68 + _4027;
    assign _4046 = _68 == _4020;
    assign _4047 = ~ _4046;
    assign _4044 = _199[1:1];
    assign _4048 = _4044 & _4047;
    assign _4051 = _4048 ? _4050 : _68;
    assign _4041 = _199[1:1];
    assign _4042 = ~ _4041;
    assign _4039 = f_changed[1:1];
    assign _4038 = f_chg_now[1:1];
    assign _4040 = _4038 & _4039;
    assign _4043 = _4040 & _4042;
    assign _4053 = _4043 ? _4027 : _4051;
    assign _4037 = _495 == _1878;
    assign _4054 = _4037 ? _4053 : _68;
    assign _67 = _4054;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4057 <= _1658;
        else
            _4057 <= _67;
    end
    assign _4061 = _524 ? _4060 : _4057;
    assign _68 = _4061;
    assign _4516 = _199[1:1];
    assign _4518 = _4516 ? _68 : _1658;
    assign _4522 = _4478 ? _4521 : _4518;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4085 <= _1658;
        else
            _4085 <= _4082;
    end
    assign _4075 = _70 + _4027;
    assign _4071 = _70 == _4020;
    assign _4072 = ~ _4071;
    assign _4069 = _199[2:2];
    assign _4073 = _4069 & _4072;
    assign _4076 = _4073 ? _4075 : _70;
    assign _4066 = _199[2:2];
    assign _4067 = ~ _4066;
    assign _4064 = f_changed[2:2];
    assign _4063 = f_chg_now[2:2];
    assign _4065 = _4063 & _4064;
    assign _4068 = _4065 & _4067;
    assign _4078 = _4068 ? _4027 : _4076;
    assign _4062 = _495 == _1878;
    assign _4079 = _4062 ? _4078 : _70;
    assign _69 = _4079;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4082 <= _1658;
        else
            _4082 <= _69;
    end
    assign _4086 = _524 ? _4085 : _4082;
    assign _70 = _4086;
    assign _4512 = _199[2:2];
    assign _4514 = _4512 ? _70 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4110 <= _1658;
        else
            _4110 <= _4107;
    end
    assign _4100 = _72 + _4027;
    assign _4096 = _72 == _4020;
    assign _4097 = ~ _4096;
    assign _4094 = _199[3:3];
    assign _4098 = _4094 & _4097;
    assign _4101 = _4098 ? _4100 : _72;
    assign _4091 = _199[3:3];
    assign _4092 = ~ _4091;
    assign _4089 = f_changed[3:3];
    assign _4088 = f_chg_now[3:3];
    assign _4090 = _4088 & _4089;
    assign _4093 = _4090 & _4092;
    assign _4103 = _4093 ? _4027 : _4101;
    assign _4087 = _495 == _1878;
    assign _4104 = _4087 ? _4103 : _72;
    assign _71 = _4104;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4107 <= _1658;
        else
            _4107 <= _71;
    end
    assign _4111 = _524 ? _4110 : _4107;
    assign _72 = _4111;
    assign _4509 = _199[3:3];
    assign _4511 = _4509 ? _72 : _1658;
    assign _4515 = _4481 ? _4514 : _4511;
    assign _4523 = _4480 ? _4522 : _4515;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4135 <= _1658;
        else
            _4135 <= _4132;
    end
    assign _4125 = _74 + _4027;
    assign _4121 = _74 == _4020;
    assign _4122 = ~ _4121;
    assign _4119 = _199[4:4];
    assign _4123 = _4119 & _4122;
    assign _4126 = _4123 ? _4125 : _74;
    assign _4116 = _199[4:4];
    assign _4117 = ~ _4116;
    assign _4114 = f_changed[4:4];
    assign _4113 = f_chg_now[4:4];
    assign _4115 = _4113 & _4114;
    assign _4118 = _4115 & _4117;
    assign _4128 = _4118 ? _4027 : _4126;
    assign _4112 = _495 == _1878;
    assign _4129 = _4112 ? _4128 : _74;
    assign _73 = _4129;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4132 <= _1658;
        else
            _4132 <= _73;
    end
    assign _4136 = _524 ? _4135 : _4132;
    assign _74 = _4136;
    assign _4504 = _199[4:4];
    assign _4506 = _4504 ? _74 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4160 <= _1658;
        else
            _4160 <= _4157;
    end
    assign _4150 = _76 + _4027;
    assign _4146 = _76 == _4020;
    assign _4147 = ~ _4146;
    assign _4144 = _199[5:5];
    assign _4148 = _4144 & _4147;
    assign _4151 = _4148 ? _4150 : _76;
    assign _4141 = _199[5:5];
    assign _4142 = ~ _4141;
    assign _4139 = f_changed[5:5];
    assign _4138 = f_chg_now[5:5];
    assign _4140 = _4138 & _4139;
    assign _4143 = _4140 & _4142;
    assign _4153 = _4143 ? _4027 : _4151;
    assign _4137 = _495 == _1878;
    assign _4154 = _4137 ? _4153 : _76;
    assign _75 = _4154;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4157 <= _1658;
        else
            _4157 <= _75;
    end
    assign _4161 = _524 ? _4160 : _4157;
    assign _76 = _4161;
    assign _4501 = _199[5:5];
    assign _4503 = _4501 ? _76 : _1658;
    assign _4507 = _4485 ? _4506 : _4503;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4185 <= _1658;
        else
            _4185 <= _4182;
    end
    assign _4175 = _78 + _4027;
    assign _4171 = _78 == _4020;
    assign _4172 = ~ _4171;
    assign _4169 = _199[6:6];
    assign _4173 = _4169 & _4172;
    assign _4176 = _4173 ? _4175 : _78;
    assign _4166 = _199[6:6];
    assign _4167 = ~ _4166;
    assign _4164 = f_changed[6:6];
    assign _4163 = f_chg_now[6:6];
    assign _4165 = _4163 & _4164;
    assign _4168 = _4165 & _4167;
    assign _4178 = _4168 ? _4027 : _4176;
    assign _4162 = _495 == _1878;
    assign _4179 = _4162 ? _4178 : _78;
    assign _77 = _4179;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4182 <= _1658;
        else
            _4182 <= _77;
    end
    assign _4186 = _524 ? _4185 : _4182;
    assign _78 = _4186;
    assign _4497 = _199[6:6];
    assign _4499 = _4497 ? _78 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4210 <= _1658;
        else
            _4210 <= _4207;
    end
    assign _4200 = _80 + _4027;
    assign _4196 = _80 == _4020;
    assign _4197 = ~ _4196;
    assign _4194 = _199[7:7];
    assign _4198 = _4194 & _4197;
    assign _4201 = _4198 ? _4200 : _80;
    assign _4191 = _199[7:7];
    assign _4192 = ~ _4191;
    assign _4189 = f_changed[7:7];
    assign _4188 = f_chg_now[7:7];
    assign _4190 = _4188 & _4189;
    assign _4193 = _4190 & _4192;
    assign _4203 = _4193 ? _4027 : _4201;
    assign _4187 = _495 == _1878;
    assign _4204 = _4187 ? _4203 : _80;
    assign _79 = _4204;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4207 <= _1658;
        else
            _4207 <= _79;
    end
    assign _4211 = _524 ? _4210 : _4207;
    assign _80 = _4211;
    assign _4494 = _199[7:7];
    assign _4496 = _4494 ? _80 : _1658;
    assign _4500 = _4488 ? _4499 : _4496;
    assign _4508 = _4487 ? _4507 : _4500;
    assign _4524 = _4484 ? _4523 : _4508;
    assign _4489 = _1224[7:7];
    assign _4488 = _1224[6:6];
    assign _4490 = _4488 | _4489;
    assign _4486 = _1224[5:5];
    assign _4485 = _1224[4:4];
    assign _4487 = _4485 | _4486;
    assign _4491 = _4487 | _4490;
    assign _4482 = _1224[3:3];
    assign _4481 = _1224[2:2];
    assign _4483 = _4481 | _4482;
    assign _4479 = _1224[1:1];
    assign _4478 = _1224[0:0];
    assign _4480 = _4478 | _4479;
    assign _4484 = _4480 | _4483;
    assign _4492 = _4484 | _4491;
    assign _4525 = _4492 ? _4524 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4237 <= _1658;
        else
            _4237 <= _4234;
    end
    assign _4227 = _82 + _4027;
    assign _4223 = _82 == _4020;
    assign _4224 = ~ _4223;
    assign _4221 = f_changed[0:0];
    assign _4225 = _4221 & _4224;
    assign _4228 = _4225 ? _4227 : _82;
    assign _4218 = f_changed[0:0];
    assign _4219 = ~ _4218;
    assign _4217 = f_chg_now[0:0];
    assign _4220 = _4217 & _4219;
    assign _4230 = _4220 ? _4027 : _4228;
    assign _4214 = _495 == _1879;
    assign _4216 = _4214 ? _1658 : _82;
    assign _4212 = _495 == _1878;
    assign _4231 = _4212 ? _4230 : _4216;
    assign _81 = _4231;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4234 <= _1658;
        else
            _4234 <= _81;
    end
    assign _4238 = _524 ? _4237 : _4234;
    assign _82 = _4238;
    assign _4467 = f_watch[0:0];
    assign _4466 = f_changed[0:0];
    assign _4468 = _4466 & _4467;
    assign _4470 = _4468 ? _82 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4263 <= _1658;
        else
            _4263 <= _4260;
    end
    assign _4253 = _84 + _4027;
    assign _4249 = _84 == _4020;
    assign _4250 = ~ _4249;
    assign _4247 = f_changed[1:1];
    assign _4251 = _4247 & _4250;
    assign _4254 = _4251 ? _4253 : _84;
    assign _4244 = f_changed[1:1];
    assign _4245 = ~ _4244;
    assign _4243 = f_chg_now[1:1];
    assign _4246 = _4243 & _4245;
    assign _4256 = _4246 ? _4027 : _4254;
    assign _4240 = _495 == _1879;
    assign _4242 = _4240 ? _1658 : _84;
    assign _4239 = _495 == _1878;
    assign _4257 = _4239 ? _4256 : _4242;
    assign _83 = _4257;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4260 <= _1658;
        else
            _4260 <= _83;
    end
    assign _4264 = _524 ? _4263 : _4260;
    assign _84 = _4264;
    assign _4462 = f_watch[1:1];
    assign _4461 = f_changed[1:1];
    assign _4463 = _4461 & _4462;
    assign _4465 = _4463 ? _84 : _1658;
    assign _4471 = _4465 < _4470;
    assign _4472 = _4471 ? _4470 : _4465;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4289 <= _1658;
        else
            _4289 <= _4286;
    end
    assign _4279 = _86 + _4027;
    assign _4275 = _86 == _4020;
    assign _4276 = ~ _4275;
    assign _4273 = f_changed[2:2];
    assign _4277 = _4273 & _4276;
    assign _4280 = _4277 ? _4279 : _86;
    assign _4270 = f_changed[2:2];
    assign _4271 = ~ _4270;
    assign _4269 = f_chg_now[2:2];
    assign _4272 = _4269 & _4271;
    assign _4282 = _4272 ? _4027 : _4280;
    assign _4266 = _495 == _1879;
    assign _4268 = _4266 ? _1658 : _86;
    assign _4265 = _495 == _1878;
    assign _4283 = _4265 ? _4282 : _4268;
    assign _85 = _4283;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4286 <= _1658;
        else
            _4286 <= _85;
    end
    assign _4290 = _524 ? _4289 : _4286;
    assign _86 = _4290;
    assign _4455 = f_watch[2:2];
    assign _4454 = f_changed[2:2];
    assign _4456 = _4454 & _4455;
    assign _4458 = _4456 ? _86 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4315 <= _1658;
        else
            _4315 <= _4312;
    end
    assign _4305 = _88 + _4027;
    assign _4301 = _88 == _4020;
    assign _4302 = ~ _4301;
    assign _4299 = f_changed[3:3];
    assign _4303 = _4299 & _4302;
    assign _4306 = _4303 ? _4305 : _88;
    assign _4296 = f_changed[3:3];
    assign _4297 = ~ _4296;
    assign _4295 = f_chg_now[3:3];
    assign _4298 = _4295 & _4297;
    assign _4308 = _4298 ? _4027 : _4306;
    assign _4292 = _495 == _1879;
    assign _4294 = _4292 ? _1658 : _88;
    assign _4291 = _495 == _1878;
    assign _4309 = _4291 ? _4308 : _4294;
    assign _87 = _4309;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4312 <= _1658;
        else
            _4312 <= _87;
    end
    assign _4316 = _524 ? _4315 : _4312;
    assign _88 = _4316;
    assign _4450 = f_watch[3:3];
    assign _4449 = f_changed[3:3];
    assign _4451 = _4449 & _4450;
    assign _4453 = _4451 ? _88 : _1658;
    assign _4459 = _4453 < _4458;
    assign _4460 = _4459 ? _4458 : _4453;
    assign _4473 = _4460 < _4472;
    assign _4474 = _4473 ? _4472 : _4460;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4341 <= _1658;
        else
            _4341 <= _4338;
    end
    assign _4331 = _90 + _4027;
    assign _4327 = _90 == _4020;
    assign _4328 = ~ _4327;
    assign _4325 = f_changed[4:4];
    assign _4329 = _4325 & _4328;
    assign _4332 = _4329 ? _4331 : _90;
    assign _4322 = f_changed[4:4];
    assign _4323 = ~ _4322;
    assign _4321 = f_chg_now[4:4];
    assign _4324 = _4321 & _4323;
    assign _4334 = _4324 ? _4027 : _4332;
    assign _4318 = _495 == _1879;
    assign _4320 = _4318 ? _1658 : _90;
    assign _4317 = _495 == _1878;
    assign _4335 = _4317 ? _4334 : _4320;
    assign _89 = _4335;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4338 <= _1658;
        else
            _4338 <= _89;
    end
    assign _4342 = _524 ? _4341 : _4338;
    assign _90 = _4342;
    assign _4441 = f_watch[4:4];
    assign _4440 = f_changed[4:4];
    assign _4442 = _4440 & _4441;
    assign _4444 = _4442 ? _90 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4367 <= _1658;
        else
            _4367 <= _4364;
    end
    assign _4357 = _92 + _4027;
    assign _4353 = _92 == _4020;
    assign _4354 = ~ _4353;
    assign _4351 = f_changed[5:5];
    assign _4355 = _4351 & _4354;
    assign _4358 = _4355 ? _4357 : _92;
    assign _4348 = f_changed[5:5];
    assign _4349 = ~ _4348;
    assign _4347 = f_chg_now[5:5];
    assign _4350 = _4347 & _4349;
    assign _4360 = _4350 ? _4027 : _4358;
    assign _4344 = _495 == _1879;
    assign _4346 = _4344 ? _1658 : _92;
    assign _4343 = _495 == _1878;
    assign _4361 = _4343 ? _4360 : _4346;
    assign _91 = _4361;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4364 <= _1658;
        else
            _4364 <= _91;
    end
    assign _4368 = _524 ? _4367 : _4364;
    assign _92 = _4368;
    assign _4436 = f_watch[5:5];
    assign _4435 = f_changed[5:5];
    assign _4437 = _4435 & _4436;
    assign _4439 = _4437 ? _92 : _1658;
    assign _4445 = _4439 < _4444;
    assign _4446 = _4445 ? _4444 : _4439;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4393 <= _1658;
        else
            _4393 <= _4390;
    end
    assign _4383 = _94 + _4027;
    assign _4379 = _94 == _4020;
    assign _4380 = ~ _4379;
    assign _4377 = f_changed[6:6];
    assign _4381 = _4377 & _4380;
    assign _4384 = _4381 ? _4383 : _94;
    assign _4374 = f_changed[6:6];
    assign _4375 = ~ _4374;
    assign _4373 = f_chg_now[6:6];
    assign _4376 = _4373 & _4375;
    assign _4386 = _4376 ? _4027 : _4384;
    assign _4370 = _495 == _1879;
    assign _4372 = _4370 ? _1658 : _94;
    assign _4369 = _495 == _1878;
    assign _4387 = _4369 ? _4386 : _4372;
    assign _93 = _4387;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4390 <= _1658;
        else
            _4390 <= _93;
    end
    assign _4394 = _524 ? _4393 : _4390;
    assign _94 = _4394;
    assign _4429 = f_watch[6:6];
    assign _4428 = f_changed[6:6];
    assign _4430 = _4428 & _4429;
    assign _4432 = _4430 ? _94 : _1658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4419 <= _1658;
        else
            _4419 <= _4416;
    end
    assign _4409 = _96 + _4027;
    assign _4405 = _96 == _4020;
    assign _4406 = ~ _4405;
    assign _4403 = f_changed[7:7];
    assign _4407 = _4403 & _4406;
    assign _4410 = _4407 ? _4409 : _96;
    assign _4400 = f_changed[7:7];
    assign _4401 = ~ _4400;
    assign _4399 = f_chg_now[7:7];
    assign _4402 = _4399 & _4401;
    assign _4412 = _4402 ? _4027 : _4410;
    assign _4396 = _495 == _1879;
    assign _4398 = _4396 ? _1658 : _96;
    assign _4395 = _495 == _1878;
    assign _4413 = _4395 ? _4412 : _4398;
    assign _95 = _4413;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4416 <= _1658;
        else
            _4416 <= _95;
    end
    assign _4420 = _524 ? _4419 : _4416;
    assign _96 = _4420;
    assign _4424 = f_watch[7:7];
    assign _4423 = f_changed[7:7];
    assign _4425 = _4423 & _4424;
    assign _4427 = _4425 ? _96 : _1658;
    assign _4433 = _4427 < _4432;
    assign _4434 = _4433 ? _4432 : _4427;
    assign _4447 = _4434 < _4446;
    assign _4448 = _4447 ? _4446 : _4434;
    assign _4475 = _4448 < _4474;
    assign _4476 = _4475 ? _4474 : _4448;
    assign _4477 = f_unexp_now ? _4476 : _1658;
    assign _4526 = f_amb_now ? _4525 : _4477;
    assign _4527 = { gnd,
                     _4526 };
    assign _4529 = _524 ? _4528 : _4527;
    assign _4421 = ts_reg[3:0];
    assign _4530 = _4421 < _4529;
    assign _4533 = _4530 ? ts_hi_m1 : _4531;
    assign _4535 = { _4533,
                     _4534 };
    assign _4536 = { _4535,
                     _195,
                     _3280,
                     f_pins_s };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4539 <= _3617;
        else
            _4539 <= _4536;
    end
    assign _97 = _4539;
    assign _4550 = _97[15:10];
    assign _4548 = { _3231,
                     _3231 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3227 <= _3600;
        else
            _3227 <= f_winner;
    end
    assign _4549 = _3227 & _4548;
    assign _3278 = { _3270,
                     f_unexp_now };
    assign _3280 = f_amb_now ? _3600 : _3278;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3283 <= _3600;
        else
            _3283 <= _3280;
    end
    assign _4552 = { _3231,
                     _3299,
                     _3283,
                     _4549,
                     _4550,
                     _4551 };
    assign _4554 = { _4552,
                     _1894 };
    assign _4555 = _4547 ^ _4554;
    assign _4556 = _4555[30:0];
    assign _4558 = { _4556,
                     _1650 };
    assign _4563 = _4558 ^ _4562;
    assign _4564 = _4563[30:0];
    assign _4566 = { _4564,
                     _1650 };
    assign _4571 = _4566 ^ _4570;
    assign _4572 = _4571[30:0];
    assign _4574 = { _4572,
                     _1650 };
    assign _4579 = _4574 ^ _4578;
    assign _4580 = _4579[30:0];
    assign _4582 = { _4580,
                     _1650 };
    assign _4587 = _4582 ^ _4586;
    assign _4588 = _4587[30:0];
    assign _4590 = { _4588,
                     _1650 };
    assign _4595 = _4590 ^ _4594;
    assign _4596 = _4595[30:0];
    assign _4598 = { _4596,
                     _1650 };
    assign _4603 = _4598 ^ _4602;
    assign _4604 = _4603[30:0];
    assign _4606 = { _4604,
                     _1650 };
    assign _4611 = _4606 ^ _4610;
    assign _4612 = _4611[30:0];
    assign _4614 = { _4612,
                     _1650 };
    assign _4619 = _4614 ^ _4618;
    assign _4620 = _4619[30:0];
    assign _4622 = { _4620,
                     _1650 };
    assign _4627 = _4622 ^ _4626;
    assign _4628 = _4627[30:0];
    assign _4630 = { _4628,
                     _1650 };
    assign _4635 = _4630 ^ _4634;
    assign _4636 = _4635[30:0];
    assign _4638 = { _4636,
                     _1650 };
    assign _4643 = _4638 ^ _4642;
    assign _4644 = _4643[30:0];
    assign _4646 = { _4644,
                     _1650 };
    assign _4651 = _4646 ^ _4650;
    assign _4652 = _4651[30:0];
    assign _4654 = { _4652,
                     _1650 };
    assign _4659 = _4654 ^ _4658;
    assign _4660 = _4659[30:0];
    assign _4662 = { _4660,
                     _1650 };
    assign _4667 = _4662 ^ _4666;
    assign _4668 = _4667[30:0];
    assign _4670 = { _4668,
                     _1650 };
    assign _4675 = _4670 ^ _4674;
    assign _4676 = _4675[30:0];
    assign _4678 = { _4676,
                     _1650 };
    assign _4683 = _4678 ^ _4682;
    assign _4684 = _4683[30:0];
    assign _4686 = { _4684,
                     _1650 };
    assign _4691 = _4686 ^ _4690;
    assign _4692 = _4691[30:0];
    assign _4694 = { _4692,
                     _1650 };
    assign _4699 = _4694 ^ _4698;
    assign _4700 = _4699[30:0];
    assign _4702 = { _4700,
                     _1650 };
    assign _4707 = _4702 ^ _4706;
    assign _4708 = _4707[30:0];
    assign _4710 = { _4708,
                     _1650 };
    assign _4715 = _4710 ^ _4714;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3299 <= _1650;
        else
            _3299 <= f_viol_now;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3231 <= _1650;
        else
            _3231 <= _1796;
    end
    assign _4544 = _3231 | _3299;
    assign _4716 = _4544 ? _4715 : _4547;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4542 <= _1650;
        else
            _4542 <= f_start_ok;
    end
    assign _4543 = f_start_ok | _4542;
    assign _4718 = _4543 ? _1851 : _4716;
    assign _98 = _4718;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4547 <= _1851;
        else
            _4547 <= _98;
    end
    assign _99 = _4547;
    assign _9883 = _99[7:0];
    assign _9882 = _1945[2:0];
    always @* begin
        case (_9882)
        0:
            _9889 = _9883;
        1:
            _9889 = _9884;
        2:
            _9889 = _9885;
        3:
            _9889 = _9886;
        4:
            _9889 = _9888;
        5:
            _9889 = _1134;
        6:
            _9889 = _3083;
        default:
            _9889 = _1037;
        endcase
    end
    assign _9880 = { _1658,
                     _6596 };
    assign _9878 = { _1658,
                     _6599 };
    assign _9876 = { _1658,
                     _6602 };
    assign _9874 = { _1658,
                     _6605 };
    assign _9872 = { _1658,
                     _6608 };
    assign _9870 = { _1658,
                     _6611 };
    assign _9868 = { _1658,
                     _6614 };
    assign _9866 = { _1658,
                     _6617 };
    assign _9864 = _1945[2:0];
    always @* begin
        case (_9864)
        0:
            _9881 = _9866;
        1:
            _9881 = _9868;
        2:
            _9881 = _9870;
        3:
            _9881 = _9872;
        4:
            _9881 = _9874;
        5:
            _9881 = _9876;
        6:
            _9881 = _9878;
        default:
            _9881 = _9880;
        endcase
    end
    assign _9863 = _1945[3:3];
    assign _9890 = _9863 ? _9889 : _9881;
    assign _100 = _1939;
    assign _9860 = { _1658,
                     _6655 };
    assign _9858 = _101[15:8];
    assign _101 = _4721;
    assign _9857 = _101[7:0];
    assign _4725 = f_slot ? _4724 : _242;
    assign _102 = _4725;
    assign _9855 = _103[23:20];
    assign _9856 = { _3947,
                     _9855 };
    assign _9853 = _103[19:12];
    assign _9851 = _103[11:8];
    assign _9852 = { _3947,
                     _9851 };
    assign _4726 = { _2079,
                     _2007 };
    assign _103 = _4726;
    assign _9849 = _103[7:0];
    assign _9848 = _110[39:32];
    assign _9847 = _110[31:24];
    assign _9846 = _110[23:16];
    assign _9845 = _110[15:8];
    assign _4770 = 8'b00000001;
    assign _4771 = _4765 + _4770;
    assign _4767 = _4765 == _1885;
    assign _4768 = ~ _4767;
    assign _4759 = ~ g_rx_push_0;
    assign _4756 = _2567 == _1658;
    assign _4757 = ~ _4756;
    assign _4753 = _1992 | _1046;
    assign _4750 = ~ _2530;
    assign _4751 = _3867 & _4750;
    assign _4752 = _4751 & _1982;
    assign _4754 = _4752 & _4753;
    assign _4758 = _4754 & _4757;
    assign _4760 = _4758 & _4759;
    assign _4749 = _4745 & _4748;
    assign _4761 = _4749 | _4760;
    assign _4762 = _4761 | _154;
    assign _4769 = _4762 & _4768;
    assign _4772 = _4769 ? _4771 : _4765;
    assign _4774 = _4729 ? _1887 : _4772;
    assign _104 = _4774;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4765 <= _1887;
        else
            _4765 <= _104;
    end
    assign _4822 = _4816 + _4770;
    assign _4818 = _4816 == _1885;
    assign _4819 = ~ _4818;
    assign _4810 = ~ g_rx_push;
    assign _4807 = _2924 == _1658;
    assign _4808 = ~ _4807;
    assign _4804 = _2064 | _1080;
    assign _4801 = ~ _2887;
    assign _4802 = _3813 & _4801;
    assign _4803 = _4802 & _2054;
    assign _4805 = _4803 & _4804;
    assign _4809 = _4805 & _4808;
    assign _4811 = _4809 & _4810;
    assign _4748 = _4733 ? _4747 : _987;
    assign _4799 = _4796 & _4748;
    assign _4800 = _4798 | _4799;
    assign _4812 = _4800 | _4811;
    assign _4813 = _4812 | _153;
    assign _4820 = _4813 & _4819;
    assign _4823 = _4820 ? _4822 : _4816;
    assign _4825 = _4729 ? _1887 : _4823;
    assign _105 = _4825;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4816 <= _1887;
        else
            _4816 <= _105;
    end
    assign _4868 = _4862 + _4770;
    assign _4864 = _4862 == _1885;
    assign _4865 = ~ _4864;
    assign _4858 = _4855 & _987;
    assign _4859 = _4857 | _4858;
    assign _4866 = _4859 & _4865;
    assign _4869 = _4866 ? _4868 : _4862;
    assign _4871 = _4729 ? _1887 : _4869;
    assign _106 = _4871;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4862 <= _1887;
        else
            _4862 <= _106;
    end
    assign _4881 = _4875 + _4770;
    assign _4877 = _4875 == _1885;
    assign _4878 = ~ _4877;
    assign _4879 = _4872 & _4878;
    assign _4882 = _4879 ? _4881 : _4875;
    assign _4884 = _4729 ? _1887 : _4882;
    assign _107 = _4884;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4875 <= _1887;
        else
            _4875 <= _107;
    end
    assign _4921 = _4915 + _4770;
    assign _4917 = _4915 == _1885;
    assign _4918 = ~ _4917;
    assign _4912 = f_cov_drop | _4911;
    assign _4919 = _4912 & _4918;
    assign _4922 = _4919 ? _4921 : _4915;
    assign _4895 = _1862[5:5];
    assign _4894 = _4892 == _3947;
    assign _4896 = _4894 ? _4895 : _1650;
    assign _4897 = _4890 ? _4896 : _1650;
    assign _108 = _4897;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4729 <= _1650;
        else
            _4729 <= _108;
    end
    assign _4924 = _4729 ? _1887 : _4922;
    assign _109 = _4924;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4915 <= _1887;
        else
            _4915 <= _109;
    end
    assign _4925 = { _4915,
                     _4875,
                     _4862,
                     _4816,
                     _4765 };
    assign _110 = _4925;
    assign _9844 = _110[7:0];
    assign _9843 = _1945[3:0];
    always @* begin
        case (_9843)
        0:
            _9861 = _9844;
        1:
            _9861 = _9845;
        2:
            _9861 = _9846;
        3:
            _9861 = _9847;
        4:
            _9861 = _9848;
        5:
            _9861 = _9849;
        6:
            _9861 = _9852;
        7:
            _9861 = _9853;
        8:
            _9861 = _9856;
        9:
            _9861 = _102;
        10:
            _9861 = _9857;
        11:
            _9861 = _9858;
        12:
            _9861 = _9860;
        13:
            _9861 = _572;
        14:
            _9861 = _552;
        default:
            _9861 = _100;
        endcase
    end
    assign _9840 = { _3386,
                     _1102 };
    assign _111 = _2030;
    assign _9838 = { gnd,
                     _111 };
    assign _9837 = { _1658,
                     _3314 };
    assign _9834 = _3302[4:0];
    assign _9832 = _3302[5:5];
    assign _9835 = { _9832,
                     _3600,
                     _9834 };
    assign _9831 = 8'b01000000;
    assign _9830 = 8'b00100000;
    assign _9829 = 8'b00100100;
    assign _9828 = 8'b00000100;
    assign _4995 = _4976 | _4994;
    assign _4958 = _4957 & f_tx_empty;
    assign _4996 = _4958 | _4995;
    assign _5001 = _4996 ? _3994 : _4999;
    assign _5003 = _3945 ? _1650 : _5001;
    assign _112 = _5003;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4999 <= _1650;
        else
            _4999 <= _112;
    end
    assign _113 = _4999;
    assign _5019 = _4957 & _5018;
    assign _5024 = _5019 ? _3994 : _5022;
    assign _5026 = _3945 ? _1650 : _5024;
    assign _114 = _5026;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5022 <= _1650;
        else
            _5022 <= _114;
    end
    assign _115 = _5022;
    assign _116 = f_sweeping;
    assign _117 = f_image_valid;
    assign _9827 = { _117,
                     _116,
                     _115,
                     _113,
                     _3947 };
    assign _5033 = 4'b0010;
    assign _5032 = _1945[3:0];
    assign _5034 = _5032 == _5033;
    assign _5035 = _5034 ? _1862 : _3087;
    assign _5036 = _5031 ? _5035 : _3087;
    assign _118 = _5036;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3087 <= _1887;
        else
            _3087 <= _118;
    end
    assign _5038 = 4'b0001;
    assign _5037 = _1945[3:0];
    assign _5039 = _5037 == _5038;
    assign _5040 = _5039 ? _1862 : _3090;
    assign _5041 = _5031 ? _5040 : _3090;
    assign _119 = _5041;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3090 <= _1887;
        else
            _3090 <= _119;
    end
    assign _5042 = _1945[3:0];
    assign _5044 = _5042 == _3947;
    assign _5045 = _5044 ? _1862 : _3093;
    assign _5046 = _5031 ? _5045 : _3093;
    assign _120 = _5046;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3093 <= _1887;
        else
            _3093 <= _120;
    end
    assign _9825 = _1945[3:0];
    always @* begin
        case (_9825)
        0:
            _9841 = _3093;
        1:
            _9841 = _3090;
        2:
            _9841 = _3087;
        3:
            _9841 = _9827;
        4:
            _9841 = _9828;
        5:
            _9841 = _9829;
        6:
            _9841 = _9830;
        7:
            _9841 = _9831;
        8:
            _9841 = _9434;
        9:
            _9841 = _9442;
        10:
            _9841 = _9450;
        11:
            _9841 = _9458;
        12:
            _9841 = _9835;
        13:
            _9841 = _9837;
        14:
            _9841 = _9838;
        default:
            _9841 = _9840;
        endcase
    end
    assign _9823 = _123[15:8];
    assign _5082 = _5080 ? _4027 : _5053;
    assign _5050 = 3'b010;
    assign _5052 = f_lane0_out ? _3958 : _5050;
    assign _5053 = _3849 ? _5052 : _5049;
    assign _5083 = _2449 ? _5082 : _5053;
    assign _5085 = _2516 ? _1658 : _5083;
    assign _5087 = _3867 ? _1658 : _5085;
    assign _121 = _5087;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5049 <= _1658;
        else
            _5049 <= _121;
    end
    assign _5130 = { _1046,
                     _1054,
                     _1062,
                     _1070,
                     gnd,
                     _5049 };
    assign _5123 = _5121 ? _4027 : _5094;
    assign _5093 = f_lane1_out ? _3958 : _5050;
    assign _5094 = _3795 ? _5093 : _5090;
    assign _5124 = _2806 ? _5123 : _5094;
    assign _5126 = _2873 ? _1658 : _5124;
    assign _5128 = _3813 ? _1658 : _5126;
    assign _122 = _5128;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5090 <= _1658;
        else
            _5090 <= _122;
    end
    assign _5129 = { _1080,
                     _1088,
                     _1109,
                     _1126,
                     gnd,
                     _5090 };
    assign _5131 = { _5129,
                     _5130 };
    assign _123 = _5131;
    assign _9822 = _123[7:0];
    assign _9821 = _5137[23:16];
    assign _9820 = _5137[15:8];
    assign _5147 = _126[31:8];
    assign _5144 = 16'b0000000000001000;
    assign _5145 = _1945 == _5144;
    assign _5142 = _1846 == _1658;
    assign _5140 = _1838 & _1843;
    assign _5143 = _5140 & _5142;
    assign _5146 = _5143 & _5145;
    assign _5148 = _5146 ? _5147 : _5137;
    assign _5149 = _5139 ? _5148 : _5137;
    assign _5150 = _5134 ? _5149 : _5137;
    assign _124 = _5150;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5137 <= _577;
        else
            _5137 <= _124;
    end
    assign _9819 = _5137[7:0];
    assign _5151 = 32'b00000000000000000000000000000001;
    assign _5152 = ts_reg + _5151;
    assign _125 = _5152;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            ts_reg <= _1851;
        else
            ts_reg <= _125;
    end
    assign _126 = ts_reg;
    assign _9818 = _126[7:0];
    assign _3222 = f_slot ? _3221 : _195;
    assign _127 = _3222;
    assign _9817 = { _3600,
                     _127 };
    assign _5240 = _5236 ? _5228 : _5239;
    assign _5242 = _3945 ? _1658 : _5240;
    assign _128 = _5242;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5239 <= _1658;
        else
            _5239 <= _128;
    end
    assign _129 = _5239;
    assign _5235 = ~ _5234;
    assign _5225 = _5166 ? _4027 : _5050;
    assign _5221 = 3'b011;
    assign _5222 = _5194 ? _5221 : _3958;
    assign _5226 = _5186 ? _5225 : _5222;
    assign _5217 = 3'b101;
    assign _5216 = 3'b110;
    assign _5218 = _5206 ? _5217 : _5216;
    assign _5219 = _5211 ? _5218 : _4020;
    assign _5227 = _5202 ? _5226 : _5219;
    assign _5210 = _5209 & _4733;
    assign _5203 = _1965 | _1915;
    assign _5204 = _5203 | _5174;
    assign _5205 = _5204 | _2998;
    assign _5206 = f_sweeping & _5205;
    assign _5211 = _5206 | _5210;
    assign _5212 = _5211 | _3009;
    assign _5196 = _3666 & _1800;
    assign _5197 = ~ _5196;
    assign _5195 = f_image_valid & _3664;
    assign _5198 = _5195 & _5197;
    assign _5199 = ~ _5198;
    assign _5200 = _3635 & _5199;
    assign _5192 = _5189[1:1];
    assign _5193 = _5192 & _2065;
    assign _5250 = _1945[5:5];
    assign _5252 = _5250 == _1650;
    assign _5254 = _5252 ? _1878 : _3600;
    assign _5247 = _1945[5:5];
    assign _5249 = _5247 == _3994;
    assign _5256 = _5249 ? _1879 : _5254;
    assign _5257 = _5245 ? _5256 : _3600;
    assign _130 = _5257;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5189 <= _3600;
        else
            _5189 <= _130;
    end
    assign _5190 = _5189[0:0];
    assign _5191 = _5190 & _1993;
    assign _5194 = _5191 | _5193;
    assign _5201 = _5194 | _5200;
    assign _131 = _575;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tw_v <= _1650;
        else
            f_tw_v <= _131;
    end
    assign _5183 = _1915 | _5174;
    assign _5184 = _5183 & f_tw_v;
    assign _132 = f_s1_v;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_v <= _1650;
        else
            f_s2_v <= _132;
    end
    assign _5179 = f_s1_v | f_s2_v;
    assign _5180 = _5179 | f_wt_v;
    assign _5178 = _1915 & _532;
    assign _5181 = _5178 & _5180;
    assign _5176 = ~ _532;
    assign _5173 = _1846 == _5050;
    assign _5168 = _1830 == _1658;
    assign _5169 = _5134 & _5168;
    assign _5170 = _5169 & _1838;
    assign _5171 = _5170 & _1843;
    assign _5174 = _5171 & _5173;
    assign _1946 = _1945[1:0];
    assign _1948 = _1946 == _3618;
    assign _5260 = _1948 ? _3994 : _1650;
    assign _1848 = _1846 == _5050;
    assign _1849 = _1845 & _1848;
    assign _5261 = _1849 ? _5260 : _1650;
    assign _133 = _5261;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1915 <= _1650;
        else
            _1915 <= _133;
    end
    assign _5175 = _1915 | _5174;
    assign _5177 = _5175 & _5176;
    assign _5182 = _5177 | _5181;
    assign _5185 = _5182 | _5184;
    assign _5165 = ~ _532;
    assign _5267 = 16'b0000000001010010;
    assign _5268 = _1945 == _5267;
    assign _5264 = 16'b0000000001010001;
    assign _5265 = _1945 == _5264;
    assign _5262 = 16'b0000000001010000;
    assign _5263 = _1945 == _5262;
    assign _5266 = _5263 | _5265;
    assign _5269 = _5266 | _5268;
    assign _5270 = _3933 & _5269;
    assign _5273 = _5270 ? _3994 : _1650;
    assign _134 = _5273;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5163 <= _1650;
        else
            _5163 <= _134;
    end
    assign _5276 = 16'b0000000001001001;
    assign _5277 = _1945 == _5276;
    assign _5274 = 16'b0000000001001000;
    assign _5275 = _1945 == _5274;
    assign _5278 = _5275 | _5277;
    assign _5279 = _3933 & _5278;
    assign _5282 = _5279 ? _3994 : _1650;
    assign _135 = _5282;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5159 <= _1650;
        else
            _5159 <= _135;
    end
    assign _5156 = _1965 | _5155;
    assign _5160 = _5156 | _5159;
    assign _5164 = _5160 | _5163;
    assign _5166 = _5164 & _5165;
    assign _5186 = _5166 | _5185;
    assign _5202 = _5186 | _5201;
    assign _5213 = _5202 | _5212;
    assign _5228 = _5213 ? _5227 : _1658;
    assign _5230 = _5228 == _1658;
    assign _5231 = ~ _5230;
    assign _5236 = _5231 & _5235;
    assign _5284 = _5236 ? _3994 : _5234;
    assign _5286 = _3945 ? _1650 : _5284;
    assign _136 = _5286;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5234 <= _1650;
        else
            _5234 <= _136;
    end
    assign _137 = _5234;
    assign _138 = f_tx_empty;
    assign _5340 = _3675 ? _1650 : _5338;
    assign _4910 = ~ _573;
    assign _5288 = _1939 + _4770;
    assign _5289 = _575 ? _5288 : _1939;
    assign _5291 = _3675 ? _1887 : _5289;
    assign _139 = _5291;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1939 <= _1887;
        else
            _1939 <= _139;
    end
    assign _5298 = _1939 == _1885;
    assign _5300 = _5298 ? _3994 : tr_full;
    assign _573 = _572[6:6];
    assign _569 = ~ tr_full;
    assign _574 = _569 | _573;
    assign _562 = 24'b111111111111111111111111;
    assign _5294 = 24'b000000000000000000000001;
    assign _5293 = f_tr_gap + _5294;
    assign _5295 = _565 ? _5294 : _5293;
    assign _5296 = _534 ? _5295 : f_tr_gap;
    assign _140 = _5296;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tr_gap <= _577;
        else
            f_tr_gap <= _140;
    end
    assign _563 = f_tr_gap == _562;
    assign _558 = f_tr_first | _557;
    assign _564 = _558 | _563;
    assign _565 = _534 & _564;
    assign _575 = _565 & _574;
    assign _5301 = _575 ? _5300 : tr_full;
    assign _5303 = _3675 ? _1650 : _5301;
    assign _141 = _5303;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            tr_full <= _1650;
        else
            tr_full <= _141;
    end
    assign _5310 = 4'b1110;
    assign _5309 = _1945[3:0];
    assign _5311 = _5309 == _5310;
    assign _5306 = _1945[4:4];
    assign _5307 = ~ _5306;
    assign _5304 = _1945[5:5];
    assign _5305 = _3937 & _5304;
    assign _5308 = _5305 & _5307;
    assign _5312 = _5308 & _5311;
    assign _5313 = _5312 ? _1862 : _552;
    assign _142 = _5313;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _552 <= _1885;
        else
            _552 <= _142;
    end
    assign _549 = f_pins_s ^ _548;
    assign _553 = _549 & _552;
    assign _555 = _553 == _1887;
    assign _556 = ~ _555;
    assign _5315 = _534 ? _1650 : f_tr_first;
    assign _5317 = _3675 ? _3994 : _5315;
    assign _143 = _5317;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tr_first <= _1650;
        else
            f_tr_first <= _143;
    end
    assign _538 = ~ f_tr_first;
    assign _533 = ~ _532;
    assign _534 = f_tr_on & _533;
    assign _539 = _534 & _538;
    assign _557 = _539 & _556;
    assign _4909 = _557 & tr_full;
    assign _4911 = _4909 & _4910;
    assign _4907 = ~ _4906;
    assign _4900 = f_s1_v | f_wt_v;
    assign _1631 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1629 = f_adjage0;
        1:
            _1629 = f_adjage1;
        2:
            _1629 = f_adjage2;
        default:
            _1629 = f_adjage3;
        endcase
    end
    assign _5324 = _1638 == _1645;
    assign _5320 = _1638[12:0];
    always @* begin
        case (f_winner)
        0:
            _1637 = _622;
        1:
            _1637 = _1250;
        2:
            _1637 = _1418;
        default:
            _1637 = _1636;
        endcase
    end
    always @* begin
        case (_1637)
        0:
            _1638 = f_clk0;
        1:
            _1638 = _456;
        2:
            _1638 = _428;
        default:
            _1638 = _428;
        endcase
    end
    assign _5319 = _1635 < _1638;
    assign _5322 = _5319 ? _1641 : _5320;
    assign _5325 = { f_cov_addr,
                     _5322,
                     _5324,
                     _1629 };
    assign _5326 = _4906 ? _5325 : f_wt_d;
    assign _144 = _5326;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_wt_d <= _1631;
        else
            f_wt_d <= _144;
    end
    assign _5327 = f_wt_d[24:17];
    assign _5328 = _589 ? _5327 : f_cov_addr;
    assign _145 = _5328;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s1_addr <= _1887;
        else
            f_s1_addr <= _145;
    end
    assign f_cov_addr = { _195,
                          f_winner };
    assign _1809 = f_cov_addr == f_s1_addr;
    assign _5333 = ~ f_s1_v;
    assign _5329 = ~ _589;
    assign _5330 = f_wt_v & _5329;
    assign _588 = ~ f_s1_v;
    assign _589 = f_wt_v & _588;
    assign _4904 = ~ f_wt_v;
    assign _4905 = _4904 | _589;
    assign _4902 = _523[2:2];
    assign _4903 = _4901 & _4902;
    assign _4906 = _4903 & _4905;
    assign _5331 = _4906 | _5330;
    assign _146 = _5331;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_wt_v <= _1650;
        else
            f_wt_v <= _146;
    end
    assign _5332 = f_cov_fire | f_wt_v;
    assign _5334 = _5332 & _5333;
    assign _147 = _5334;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s1_v <= _1650;
        else
            f_s1_v <= _147;
    end
    assign _1804 = f_cov_fire & f_s1_v;
    assign _1810 = _1804 & _1809;
    assign _4898 = ~ _1810;
    assign _5335 = _3675 ? _3666 : f_tr_on;
    assign _148 = _5335;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tr_on <= _1650;
        else
            f_tr_on <= _148;
    end
    assign _1802 = ~ f_tr_on;
    assign _1801 = _1796 & _1800;
    assign f_cov_fire = _1801 & _1802;
    assign _4899 = f_cov_fire & _4898;
    assign _4901 = _4899 & _4900;
    assign f_cov_drop = _4901 & _4907;
    assign _5336 = f_cov_drop | _4911;
    assign _5338 = _5336 ? _3994 : _3289;
    assign _5341 = f_start_ok ? _5340 : _5338;
    assign _149 = _5341;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3289 <= _1650;
        else
            _3289 <= _149;
    end
    assign _150 = _3289;
    assign _5348 = _3675 ? _1650 : _5346;
    assign _4872 = _312 & _3578;
    assign _5346 = _4872 ? _3994 : _5344;
    assign _5349 = f_start_ok ? _5348 : _5346;
    assign _151 = _5349;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5344 <= _1650;
        else
            _5344 <= _151;
    end
    assign _152 = _5344;
    assign _5364 = _3675 ? _1650 : _5362;
    assign _5350 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _5350;
    assign _153 = f_pkt_drop1;
    assign _5352 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _5352;
    assign _154 = f_pkt_drop0;
    assign _5359 = _154 | _153;
    assign _5357 = _422 & _4747;
    assign _4856 = ~ _4855;
    assign _4849 = f_eng_wait & f_eng_push;
    assign _4857 = _4849 & _4856;
    assign _4797 = ~ _4796;
    assign _4793 = _4777 & _4792;
    assign _4798 = _4793 & _4797;
    assign _5354 = _4798 | _4857;
    assign _155 = _5354;
    assign _5355 = f_rx_push & _987;
    assign _5356 = _5355 | _155;
    assign _5358 = _5356 | _5357;
    assign _5360 = _5358 | _5359;
    assign _5362 = _5360 ? _3994 : _3286;
    assign _5365 = f_start_ok ? _5364 : _5362;
    assign _156 = _5365;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3286 <= _1650;
        else
            _3286 <= _156;
    end
    assign _157 = _3286;
    assign _9815 = { _157,
                     _152,
                     _150,
                     _138,
                     _137,
                     _129 };
    assign _5366 = 4'b0100;
    assign _5367 = _4892 == _5366;
    assign _5368 = _5367 ? _1862 : _3080;
    assign _5369 = _4890 ? _5368 : _3080;
    assign _158 = _5369;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3080 <= _1887;
        else
            _3080 <= _158;
    end
    assign _9814 = { _3600,
                     _3647 };
    assign _9812 = { _3600,
                     _3642 };
    assign _3292 = f_slot ? _528 : _495;
    assign _3294 = _3292 == _1878;
    assign _159 = _3294;
    assign _160 = _4747;
    assign _161 = _3321;
    assign _9809 = ~ _161;
    assign _162 = _3378;
    assign _9808 = ~ _162;
    assign _3250 = f_slot ? _3249 : _450;
    assign _3246 = f_slot ? _3245 : _432;
    assign _3242 = f_slot ? _3241 : _430;
    assign _3238 = f_slot ? _3237 : _467;
    assign _3251 = { _3238,
                     _3242,
                     _3246,
                     _3250 };
    assign _3252 = _3251[63:0];
    assign _3253 = _3252[60:60];
    assign _3232 = f_slot ? _528 : _495;
    assign _3234 = _3232 == _1879;
    assign _3254 = _3234 & _3253;
    assign _163 = _3254;
    assign _5385 = _3675 ? _1650 : _5383;
    assign _5378 = _658[61:61];
    assign _5379 = f_entry_now & _5378;
    assign _5381 = _5379 ? _3994 : _3329;
    assign _5372 = _1862[2:2];
    assign _5371 = _4892 == _3947;
    assign _5373 = _5371 ? _5372 : _1650;
    assign _5374 = _4890 ? _5373 : _1650;
    assign _164 = _5374;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5377 <= _1650;
        else
            _5377 <= _164;
    end
    assign _5383 = _5377 ? _1650 : _5381;
    assign _5386 = f_start_ok ? _5385 : _5383;
    assign _165 = _5386;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3329 <= _1650;
        else
            _3329 <= _165;
    end
    assign _3325 = _524 & _188;
    assign _5403 = _167 + _4027;
    assign _5401 = _167 - _4027;
    assign _5404 = _3580 ? _5403 : _5401;
    assign _3590 = ~ _3321;
    assign _5392 = _1945[2:0];
    assign _5394 = _5392 == _5217;
    assign _5390 = _1846 == _5221;
    assign _5391 = _5388 & _5390;
    assign _5395 = _5391 & _5394;
    assign _5398 = _5395 ? _3994 : _1650;
    assign _166 = _5398;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3589 <= _1650;
        else
            _3589 <= _166;
    end
    assign _3591 = _3589 & _3590;
    assign _3578 = _167 == _3958;
    assign _3579 = ~ _3578;
    assign _3580 = _312 & _3579;
    assign _5399 = _3580 ^ _3591;
    assign _5405 = _5399 ? _5404 : _167;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5408 <= _1658;
        else
            _5408 <= _5405;
    end
    assign _167 = _5408;
    assign _3321 = _167 == _1658;
    assign _3322 = ~ _3321;
    assign _5412 = _1862[4:0];
    assign _5410 = 4'b1101;
    assign _5409 = _1945[3:0];
    assign _5411 = _5409 == _5410;
    assign _5413 = _5411 ? _5412 : _3314;
    assign _5414 = _5031 ? _5413 : _3314;
    assign _168 = _5414;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3314 <= _3386;
        else
            _3314 <= _168;
    end
    assign _3315 = { gnd,
                     _3314 };
    assign _3316 = _3315 < _423;
    assign _3317 = ~ _3316;
    assign _3311 = _3302[5:5];
    assign _3318 = _3311 & _3317;
    assign _3301 = 6'b000000;
    assign _5419 = _1862[4:0];
    assign _5418 = _1862[7:7];
    assign _5420 = { _5418,
                     _5419 };
    assign _5416 = 4'b1100;
    assign _5415 = _1945[3:0];
    assign _5417 = _5415 == _5416;
    assign _5421 = _5417 ? _5420 : _3302;
    assign _5422 = _5031 ? _5421 : _3302;
    assign _169 = _5422;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3302 <= _3301;
        else
            _3302 <= _169;
    end
    assign _3303 = _3302[4:0];
    assign _3305 = _3303 == _3386;
    assign _3307 = _3305 ? _3392 : _3303;
    assign _3308 = { gnd,
                     _3307 };
    assign _3309 = f_rx_rc < _3308;
    assign _3310 = ~ _3309;
    assign _3319 = _3310 | _3318;
    assign _3323 = _3319 | _3322;
    assign _3324 = _3323 | _185;
    assign _3326 = _3324 | _3325;
    assign _3330 = _3326 | _3329;
    assign _170 = _3330;
    assign _171 = _185;
    assign _3255 = f_slot ? _528 : _495;
    assign _3257 = _3255 == _3600;
    assign _3258 = ~ _3257;
    assign _172 = _3258;
    assign _9810 = { _172,
                     _171,
                     _170,
                     _163,
                     _9808,
                     _9809,
                     _160,
                     _159 };
    assign _9807 = _1945[3:0];
    always @* begin
        case (_9807)
        0:
            _9824 = _9810;
        1:
            _9824 = _1799;
        2:
            _9824 = _9812;
        3:
            _9824 = _9814;
        4:
            _9824 = _3080;
        5:
            _9824 = _1029;
        6:
            _9824 = _9815;
        7:
            _9824 = _9817;
        8:
            _9824 = _9818;
        9:
            _9824 = _9819;
        10:
            _9824 = _9820;
        11:
            _9824 = _9821;
        12:
            _9824 = _9822;
        13:
            _9824 = _9823;
        14:
            _9824 = _6812;
        default:
            _9824 = _6805;
        endcase
    end
    assign _9806 = _1945[4:4];
    assign _9842 = _9806 ? _9841 : _9824;
    assign _9805 = _1945[5:5];
    assign _9862 = _9805 ? _9861 : _9842;
    assign _9803 = _1945[4:4];
    assign _9802 = _1945[5:5];
    assign _9804 = _9802 & _9803;
    assign _9891 = _9804 ? _9890 : _9862;
    assign _9798 = _2131[3:0];
    assign _9796 = _2131[5:4];
    assign _9799 = { _9796,
                     _3600,
                     _9798 };
    assign _5434 = _5428 + _5038;
    assign _5430 = _5428 == _4003;
    assign _5431 = ~ _5430;
    assign _5432 = f_tb_lost & _5431;
    assign _5435 = _5432 ? _5434 : _5428;
    assign _5437 = _5423 ? _3947 : _5435;
    assign _173 = _5437;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5428 <= _3947;
        else
            _5428 <= _173;
    end
    assign _174 = _5428;
    assign _5424 = ~ f_tb_acc;
    assign f_tb_lost = _2970 & _5424;
    assign _5442 = ~ f_tb_ok;
    assign _5438 = f_tb_load & _2966;
    assign _5443 = _5438 & _5442;
    assign _5444 = _5443 | f_tb_lost;
    assign _5449 = _5444 ? _3994 : _5447;
    assign _5451 = _5423 ? _1650 : _5449;
    assign _175 = _5451;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5447 <= _1650;
        else
            _5447 <= _175;
    end
    assign _176 = _5447;
    assign _9794 = { _176,
                     _1658,
                     _174 };
    assign _9789 = _178[2:0];
    assign _5663 = { f_slot,
                     _1658 };
    assign _5661 = { f_slot,
                     _4027 };
    assign _5664 = _5459 ? _5663 : _5661;
    assign _5658 = { f_slot,
                     _5050 };
    assign _5656 = { f_slot,
                     _5221 };
    assign _5659 = _5471 ? _5658 : _5656;
    assign _5665 = _5465 ? _5664 : _5659;
    assign _5652 = { f_slot,
                     _3958 };
    assign _5650 = { f_slot,
                     _5217 };
    assign _5653 = _5547 ? _5652 : _5650;
    assign _5645 = _975[2:2];
    assign _5647 = { _5645,
                     _4027 };
    assign _5642 = _975[2:2];
    assign _5644 = { _5642,
                     _5050 };
    assign _5648 = _5578 ? _5647 : _5644;
    assign _5654 = _5567 ? _5653 : _5648;
    assign _5666 = _5518 ? _5665 : _5654;
    assign _5638 = _975[3:3];
    assign _5640 = { _5638,
                     _4027 };
    assign _5635 = _975[3:3];
    assign _5637 = { _5635,
                     _5050 };
    assign _5641 = _5608 ? _5640 : _5637;
    assign _5667 = _5597 ? _5666 : _5641;
    assign _5668 = _5631 ? _5667 : _5634;
    assign _5670 = _3945 ? _3947 : _5668;
    assign _177 = _5670;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5634 <= _3947;
        else
            _5634 <= _177;
    end
    assign _178 = _5634;
    assign _9787 = _178[3:3];
    assign _5630 = ~ _5629;
    assign _5618 = _975[3:3];
    assign _5617 = _975[0:0];
    assign _5619 = _5617 ^ _5618;
    assign _5620 = _524 & _5619;
    assign _5621 = ~ _5620;
    assign _5613 = _975[3:3];
    assign _5612 = _975[1:1];
    assign _5614 = _5612 ^ _5613;
    assign _5615 = _524 & _5614;
    assign _5616 = ~ _5615;
    assign _5622 = _4733 ? _5621 : _5616;
    assign _5623 = ~ _5622;
    assign _5609 = _2050 & _2054;
    assign _5610 = ~ _5609;
    assign _5611 = _2934 & _5610;
    assign _5624 = _5611 & _5623;
    assign _5603 = _975[3:3];
    assign _5602 = _975[0:0];
    assign _5604 = _5602 ^ _5603;
    assign _5605 = _524 & _5604;
    assign _5606 = ~ _5605;
    assign _5607 = ~ _5606;
    assign _5598 = ~ _2054;
    assign _5599 = _2050 & _5598;
    assign _5600 = ~ _5599;
    assign _4982 = _2908 & _4981;
    assign _4994 = _4982 & _4993;
    assign _5601 = _4994 & _5600;
    assign _5608 = _5601 & _5607;
    assign _5625 = _5608 | _5624;
    assign _5588 = _975[2:2];
    assign _5587 = _975[0:0];
    assign _5589 = _5587 ^ _5588;
    assign _5590 = _524 & _5589;
    assign _5591 = ~ _5590;
    assign _5583 = _975[2:2];
    assign _5582 = _975[1:1];
    assign _5584 = _5582 ^ _5583;
    assign _5585 = _524 & _5584;
    assign _5586 = ~ _5585;
    assign _5592 = _4733 ? _5591 : _5586;
    assign _5593 = ~ _5592;
    assign _5579 = _1978 & _1982;
    assign _5580 = ~ _5579;
    assign _5581 = _2577 & _5580;
    assign _5594 = _5581 & _5593;
    assign _5573 = _975[2:2];
    assign _5572 = _975[0:0];
    assign _5574 = _5572 ^ _5573;
    assign _5575 = _524 & _5574;
    assign _5576 = ~ _5575;
    assign _5577 = ~ _5576;
    assign _5568 = ~ _1982;
    assign _5569 = _1978 & _5568;
    assign _5570 = ~ _5569;
    assign _4964 = _2551 & _4963;
    assign _4976 = _4964 & _4975;
    assign _5571 = _4976 & _5570;
    assign _5578 = _5571 & _5577;
    assign _5595 = _5578 | _5594;
    assign _5563 = _4930 == _3618;
    assign _5561 = f_tb_home | f_tb_addr;
    assign _5564 = _5561 & _5563;
    assign _5565 = ~ _5564;
    assign _5559 = ~ _2966;
    assign _5560 = _5558 & _5559;
    assign _5566 = _5560 & _5565;
    assign _5541 = _975[3:3];
    assign _5542 = _5541 ^ f_slot;
    assign _5543 = _524 & _5542;
    assign _5544 = ~ _5543;
    assign _5545 = ~ _5544;
    assign _5539 = f_lane_cmd == _4020;
    assign _5540 = _1796 & _5539;
    assign _5546 = _5540 & _5545;
    assign _5531 = _975[3:3];
    assign _5532 = _5531 ^ f_slot;
    assign _5533 = _524 & _5532;
    assign _5534 = ~ _5533;
    assign _5535 = ~ _5534;
    assign _5529 = f_lane_cmd == _5216;
    assign _5530 = _1796 & _5529;
    assign _5536 = _5530 & _5535;
    assign _5522 = _975[3:3];
    assign _5523 = _5522 ^ f_slot;
    assign _5524 = _524 & _5523;
    assign _5525 = ~ _5524;
    assign _5526 = ~ _5525;
    assign _5520 = f_lane_cmd == _5217;
    assign _5521 = _1796 & _5520;
    assign _5527 = _5521 & _5526;
    assign _5537 = _5527 | _5536;
    assign _5547 = _5537 | _5546;
    assign _5567 = _5547 | _5566;
    assign _5596 = _5567 | _5595;
    assign _5509 = _975[2:2];
    assign _5510 = _5509 ^ f_slot;
    assign _5511 = _524 & _5510;
    assign _5512 = ~ _5511;
    assign _5513 = ~ _5512;
    assign _5507 = f_lane_cmd == _5221;
    assign _5508 = _1796 & _5507;
    assign _5514 = _5508 & _5513;
    assign _5499 = _975[2:2];
    assign _5500 = _5499 ^ f_slot;
    assign _5501 = _524 & _5500;
    assign _5502 = ~ _5501;
    assign _5503 = ~ _5502;
    assign _5497 = f_lane_cmd == _5050;
    assign _5498 = _1796 & _5497;
    assign _5504 = _5498 & _5503;
    assign _5490 = _975[2:2];
    assign _5491 = _5490 ^ f_slot;
    assign _5492 = _524 & _5491;
    assign _5493 = ~ _5492;
    assign _5494 = ~ _5493;
    assign _5488 = f_lane_cmd == _4027;
    assign _5489 = _1796 & _5488;
    assign _5495 = _5489 & _5494;
    assign _5505 = _5495 | _5504;
    assign _5515 = _5505 | _5514;
    assign _5481 = _975[2:2];
    assign _5482 = _5481 ^ f_slot;
    assign _5483 = _524 & _5482;
    assign _5484 = ~ _5483;
    assign _5485 = ~ _5484;
    assign _5475 = _975[3:3];
    assign _5476 = _5475 ^ f_slot;
    assign _5477 = _524 & _5476;
    assign _5478 = ~ _5477;
    assign _5479 = ~ _5478;
    assign _5473 = f_lane_cmd == _3958;
    assign _5474 = _1796 & _5473;
    assign _5480 = _5474 & _5479;
    assign _5486 = _5480 & _5485;
    assign _5516 = _5486 | _5515;
    assign _5469 = _204 == _1878;
    assign _5470 = ~ _5469;
    assign _5466 = ~ _991;
    assign _5467 = _4844 & _5466;
    assign _5471 = _5467 & _5470;
    assign _5517 = _5471 | _5516;
    assign _5463 = ~ _983;
    assign _5461 = ~ f_tb_load;
    assign _5460 = f_act_en & _4937;
    assign _5462 = _5460 & _5461;
    assign _5464 = _5462 & _5463;
    assign _3715 = { f_slot,
                     f_slot };
    assign _3716 = { _3715,
                     _3715 };
    assign _3717 = { _3716,
                     _3716 };
    assign _3718 = _3069 ^ _3717;
    assign _3712 = { _524,
                     _524 };
    assign _3713 = { _3712,
                     _3712 };
    assign _3714 = { _3713,
                     _3713 };
    assign _3719 = _3714 & _3718;
    assign _3720 = ~ _3719;
    assign _5454 = ~ _3720;
    assign _3767 = _3766[3:0];
    assign _3769 = { _3767,
                     _3947 };
    assign _3763 = _3762[5:0];
    assign _3765 = { _3763,
                     _3600 };
    assign _3759 = _3758[6:0];
    assign _3761 = { _3759,
                     _1650 };
    assign _3756 = 8'b00001111;
    assign _3755 = 8'b00000011;
    always @* begin
        case (_3753)
        0:
            _3758 = _4770;
        1:
            _3758 = _3755;
        2:
            _3758 = _3756;
        default:
            _3758 = _1885;
        endcase
    end
    assign _3748 = f_w_tx_pin[0:0];
    assign _3762 = _3748 ? _3761 : _3758;
    assign _3747 = f_w_tx_pin[1:1];
    assign _3766 = _3747 ? _3765 : _3762;
    assign _3746 = f_w_tx_pin[2:2];
    assign _3770 = _3746 ? _3769 : _3766;
    assign _3733 = ~ f_entry_now;
    assign f_a_tx_en = _3733 & _3738;
    assign _3771 = f_a_tx_en ? _3770 : _1887;
    assign _3710 = _658[7:0];
    assign _3708 = _1218[70:63];
    assign _3707 = _1212[70:63];
    assign _3706 = _1206[70:63];
    assign _3705 = _593[70:63];
    always @* begin
        case (f_winner)
        0:
            _3709 = _3705;
        1:
            _3709 = _3706;
        2:
            _3709 = _3707;
        default:
            _3709 = _3708;
        endcase
    end
    assign _3711 = f_entry_now ? _3710 : _3709;
    assign _5453 = _3711 | _3771;
    assign _5455 = _5453 & _5454;
    assign _5457 = _5455 == _1887;
    assign _5458 = ~ _5457;
    assign _3702 = _204 == _3600;
    assign f_drive = _3702 | _1144;
    assign _5452 = f_act_en & f_drive;
    assign _5459 = _5452 & _5458;
    assign _5465 = _5459 | _5464;
    assign _5518 = _5465 | _5517;
    assign _5597 = _5518 | _5596;
    assign _5626 = _5597 | _5625;
    assign _5631 = _5626 & _5630;
    assign _5677 = _5631 ? _3994 : _5629;
    assign _5673 = _1862[3:3];
    assign _5672 = _4892 == _3947;
    assign _5674 = _5672 ? _5673 : _1650;
    assign _5675 = _4890 ? _5674 : _1650;
    assign _179 = _5675;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3945 <= _1650;
        else
            _3945 <= _179;
    end
    assign _5679 = _3945 ? _1650 : _5677;
    assign _180 = _5679;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5629 <= _1650;
        else
            _5629 <= _180;
    end
    assign _181 = _5629;
    assign _9790 = { _181,
                     _9787,
                     _1658,
                     _9789 };
    assign _5683 = f_slot ? _195 : _3221;
    assign _5680 = { _524,
                     _524 };
    assign _5681 = { _5680,
                     _5680 };
    assign _5682 = { _5681,
                     _5680 };
    assign _5684 = _5682 & _5683;
    assign _182 = _5684;
    assign _9786 = { _3600,
                     _182 };
    assign _5685 = f_slot ? _495 : _528;
    assign _5687 = _5685 == _1878;
    assign _5688 = _524 & _5687;
    assign _183 = _5688;
    assign _5696 = f_slot ? _450 : _3249;
    assign _5695 = f_slot ? _432 : _3245;
    assign _5694 = f_slot ? _430 : _3241;
    assign _5693 = f_slot ? _467 : _3237;
    assign _5697 = { _5693,
                     _5694,
                     _5695,
                     _5696 };
    assign _5698 = _5697[63:0];
    assign _5699 = _5698[60:60];
    assign _5689 = f_slot ? _495 : _528;
    assign _5691 = _5689 == _1879;
    assign _5692 = _524 & _5691;
    assign _5700 = _5692 & _5699;
    assign _184 = _5700;
    assign _5710 = f_policy == _3618;
    assign _5712 = _5710 ? _3994 : _186;
    assign _5708 = f_policy == _3600;
    assign _5714 = _5708 ? _3994 : _5712;
    assign _5715 = f_viol_now ? _5714 : _186;
    assign _5716 = _1796 ? _186 : _5715;
    assign _5703 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5704 <= _1650;
        else
            if (_5703)
                _5704 <= _187;
    end
    assign _185 = _5704;
    assign _5705 = f_slot ? _188 : _185;
    assign _186 = _5705;
    assign _5706 = _495 == _1879;
    assign _5717 = _5706 ? _5716 : _186;
    assign _5719 = f_start_ok ? _1650 : _5717;
    assign _187 = _5719;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5722 <= _1650;
        else
            if (f_slot)
                _5722 <= _187;
    end
    assign _188 = _5722;
    assign _5723 = _524 & _188;
    assign _189 = _5723;
    assign _5724 = f_slot ? _495 : _528;
    assign _5726 = _5724 == _3600;
    assign _5727 = ~ _5726;
    assign _5728 = _524 & _5727;
    assign _190 = _5728;
    assign _9784 = { _190,
                     _189,
                     _184,
                     _183,
                     _3947 };
    assign _9782 = { _3600,
                     _3659 };
    assign _9780 = { _3600,
                     _3654 };
    assign _9778 = { _3600,
                     _975 };
    assign _5732 = ~ _496;
    assign _5730 = _1945 == _5264;
    assign _5731 = _3933 & _5730;
    assign _5733 = _5731 & _5732;
    assign _5734 = _5733 ? _1862 : _3069;
    assign _191 = _5734;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3069 <= _1887;
        else
            _3069 <= _191;
    end
    assign _9775 = _523[1:0];
    assign _9701 = _1862[1:0];
    assign _9700 = _1862[7:5];
    assign _9702 = { _9700,
                     _9701 };
    assign _530 = _528 == _3600;
    assign _525 = ~ _524;
    assign _531 = _525 | _530;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9692 <= _3600;
        else
            _9692 <= _528;
    end
    assign _9684 = f_entry_now ? _1879 : _495;
    assign _9680 = _5755 ? _1878 : _495;
    assign _9671 = f_policy == _3618;
    assign _9673 = _9671 ? _3600 : _495;
    assign _9670 = f_policy == _1879;
    assign _9675 = _9670 ? _1878 : _9673;
    assign _9669 = f_policy == _3600;
    assign _9677 = _9669 ? _3600 : _9675;
    assign _9678 = f_viol_now ? _9677 : _495;
    assign _9681 = _1796 ? _9680 : _9678;
    assign _9666 = _495 == _3618;
    assign _9668 = _9666 ? _3600 : _495;
    assign _9664 = _495 == _1879;
    assign _9682 = _9664 ? _9681 : _9668;
    assign _9663 = _495 == _1878;
    assign _9685 = _9663 ? _9684 : _9682;
    assign _9387 = f_policy == _1879;
    assign _9385 = f_policy == _1878;
    assign _9388 = _9385 | _9387;
    assign _9389 = ~ _9388;
    assign _1791 = f_chgmask3 & f_multi_eff;
    assign _1793 = _1791 == _1887;
    assign _1784 = _1740 == _1645;
    assign _1779 = 16'b0000000000000000;
    assign _1780 = _1740 == _1779;
    assign _1781 = _1780 & _1762;
    assign _1778 = _1698 == _1736;
    assign _1782 = _1778 | _1781;
    assign _1785 = _1697 ? _1784 : _1782;
    assign _1777 = _1180 == _3947;
    assign _1786 = _1777 | _1785;
    assign _1774 = _1740 == _1645;
    assign _1770 = _1740 == _1779;
    assign _1771 = _1770 & _1762;
    assign _1768 = _1698 == _1736;
    assign _1772 = _1768 | _1771;
    assign _1775 = _1697 ? _1774 : _1772;
    assign _1766 = _1718 == _1645;
    assign _1761 = { _1665,
                     f_adjage3 };
    assign _1762 = _1695 < _1761;
    assign _1759 = _1718 == _1779;
    assign _1763 = _1759 & _1762;
    assign _1757 = _1698 == _1715;
    assign _1764 = _1757 | _1763;
    assign _1767 = _1697 ? _1766 : _1764;
    assign _1756 = _1218[104:103];
    always @* begin
        case (_1756)
        0:
            _1787 = vdd;
        1:
            _1787 = _1767;
        2:
            _1787 = _1775;
        default:
            _1787 = _1786;
        endcase
    end
    assign _1755 = ~ _1144;
    assign _1788 = _1755 | _1787;
    assign _1748 = _1218[62:62];
    assign _1747 = _1745 == _3947;
    assign _1749 = _1747 & _1748;
    assign _1750 = _1749 & f_tx_last;
    assign _1751 = ~ _1750;
    assign _1745 = _1218[61:58];
    always @* begin
        case (_1745)
        0:
            _1752 = _1751;
        1:
            _1752 = _968;
        2:
            _1752 = _969;
        3:
            _1752 = _970;
        4:
            _1752 = _985;
        5:
            _1752 = _992;
        6:
            _1752 = f_flag6;
        7:
            _1752 = f_match_a;
        8:
            _1752 = _1051;
        9:
            _1752 = _1059;
        10:
            _1752 = _1067;
        11:
            _1752 = _1075;
        12:
            _1752 = _1085;
        13:
            _1752 = f_flag13;
        14:
            _1752 = _1123;
        default:
            _1752 = f_flag15;
        endcase
    end
    assign _1753 = _1752 ^ _1748;
    assign _1740 = _1218[57:42];
    assign _1742 = _1740 == _1645;
    assign _1734 = 17'b00000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1735 <= _1734;
        else
            _1735 <= _1732;
    end
    assign _1726 = _637[73:58];
    assign _1725 = _467[73:58];
    assign _1723 = f_beat == _3958;
    assign _1724 = f_in_fetch & _1723;
    assign _1727 = _1724 ? _1726 : _1725;
    assign _1728 = { gnd,
                     _1727 };
    assign _1729 = _1728 + _1707;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1732 <= _1734;
        else
            _1732 <= _1729;
    end
    assign _1736 = _524 ? _1735 : _1732;
    assign _1737 = _1736 < _1698;
    assign _1738 = ~ _1737;
    assign _1718 = _1218[41:26];
    assign _1720 = _1718 == _1779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1714 <= _1734;
        else
            _1714 <= _1711;
    end
    assign _1706 = 14'b00000000000000;
    assign _1707 = { _1706,
                     _1621 };
    assign _1703 = _637[57:42];
    assign _1702 = _467[57:42];
    assign _1700 = f_beat == _3958;
    assign _1701 = f_in_fetch & _1700;
    assign _1704 = _1701 ? _1703 : _1702;
    assign _1705 = { gnd,
                     _1704 };
    assign _1708 = _1705 + _1707;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1711 <= _1734;
        else
            _1711 <= _1708;
    end
    assign _1715 = _524 ? _1714 : _1711;
    assign _1698 = { gnd,
                     _1695 };
    assign _1716 = _1698 < _1715;
    assign _1717 = ~ _1716;
    assign _1721 = _1717 | _1720;
    assign _1739 = _1721 & _1738;
    assign _1636 = _1218[25:24];
    always @* begin
        case (_1636)
        0:
            _1695 = f_clk0;
        1:
            _1695 = _456;
        2:
            _1695 = _428;
        default:
            _1695 = _428;
        endcase
    end
    assign _1697 = _1695 == _1645;
    assign _1743 = _1697 ? _1742 : _1739;
    assign _1689 = f_changed_all & f_chgmask3;
    assign _1691 = _1689 == _1887;
    assign _1692 = ~ _1691;
    assign _1688 = f_chgmask3 == _1887;
    assign _1693 = _1688 | _1692;
    assign _1682 = _1218[7:0];
    assign _1680 = _1218[15:8];
    assign _1681 = f_pins_s ^ _1680;
    assign _1683 = _1681 & _1682;
    assign _1685 = _1683 == _1887;
    assign _1686 = f_valid3 & _1685;
    assign _1694 = _1686 & _1693;
    assign _1744 = _1694 & _1743;
    assign _1754 = _1744 & _1753;
    assign _1789 = _1754 & _1788;
    assign _1790 = f_in_eval & _1789;
    assign _1794 = _1790 & _1793;
    assign f_fire3 = _1794 & _1233;
    assign _1198 = f_chgmask0 & f_multi_eff;
    assign _1200 = _1198 == _1887;
    assign _1189 = _955 == _1645;
    assign _1185 = _955 == _1779;
    assign _1186 = _1185 & _1159;
    assign _1183 = _627 == _951;
    assign _1187 = _1183 | _1186;
    assign _1190 = _625 ? _1189 : _1187;
    assign _1182 = _1180 == _3947;
    assign _1191 = _1182 | _1190;
    assign _1171 = _955 == _1645;
    assign _1167 = _955 == _1779;
    assign _1168 = _1167 & _1159;
    assign _1165 = _627 == _951;
    assign _1169 = _1165 | _1168;
    assign _1172 = _625 ? _1171 : _1169;
    assign _1163 = _933 == _1645;
    assign _1158 = { _1665,
                     f_adjage0 };
    assign _1159 = _623 < _1158;
    assign _1149 = _933 == _1779;
    assign _1160 = _1149 & _1159;
    assign _1147 = _627 == _930;
    assign _1161 = _1147 | _1160;
    assign _1164 = _625 ? _1163 : _1161;
    assign _1146 = _593[104:103];
    always @* begin
        case (_1146)
        0:
            _1192 = vdd;
        1:
            _1192 = _1164;
        2:
            _1192 = _1172;
        default:
            _1192 = _1191;
        endcase
    end
    assign _1145 = ~ _1144;
    assign _1193 = _1145 | _1192;
    assign _963 = _593[62:62];
    assign _962 = _960 == _3947;
    assign _964 = _962 & _963;
    assign _965 = _964 & f_tx_last;
    assign _966 = ~ _965;
    assign _960 = _593[61:58];
    always @* begin
        case (_960)
        0:
            _1140 = _966;
        1:
            _1140 = _968;
        2:
            _1140 = _969;
        3:
            _1140 = _970;
        4:
            _1140 = _985;
        5:
            _1140 = _992;
        6:
            _1140 = f_flag6;
        7:
            _1140 = f_match_a;
        8:
            _1140 = _1051;
        9:
            _1140 = _1059;
        10:
            _1140 = _1067;
        11:
            _1140 = _1075;
        12:
            _1140 = _1085;
        13:
            _1140 = f_flag13;
        14:
            _1140 = _1123;
        default:
            _1140 = f_flag15;
        endcase
    end
    assign _1141 = _1140 ^ _963;
    assign _955 = _593[57:42];
    assign _957 = _955 == _1645;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _950 <= _1734;
        else
            _950 <= _947;
    end
    assign _941 = _637[121:106];
    assign _940 = _450[121:106];
    assign _938 = f_beat == _4027;
    assign _939 = f_in_fetch & _938;
    assign _942 = _939 ? _941 : _940;
    assign _943 = { gnd,
                    _942 };
    assign _944 = _943 + _922;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _947 <= _1734;
        else
            _947 <= _944;
    end
    assign _951 = _524 ? _950 : _947;
    assign _952 = _951 < _627;
    assign _953 = ~ _952;
    assign _933 = _593[41:26];
    assign _935 = _933 == _1779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _929 <= _1734;
        else
            _929 <= _926;
    end
    assign _922 = { _1706,
                    _921 };
    assign _638 = _637[105:90];
    assign _633 = _450[105:90];
    assign _631 = f_beat == _4027;
    assign _632 = f_in_fetch & _631;
    assign _639 = _632 ? _638 : _633;
    assign _640 = { gnd,
                    _639 };
    assign _923 = _640 + _922;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _926 <= _1734;
        else
            _926 <= _923;
    end
    assign _930 = _524 ? _929 : _926;
    assign _627 = { gnd,
                    _623 };
    assign _931 = _627 < _930;
    assign _932 = ~ _931;
    assign _936 = _932 | _935;
    assign _954 = _936 & _953;
    assign _622 = _593[25:24];
    always @* begin
        case (_622)
        0:
            _623 = f_clk0;
        1:
            _623 = _456;
        2:
            _623 = _428;
        default:
            _623 = _428;
        endcase
    end
    assign _625 = _623 == _1645;
    assign _958 = _625 ? _957 : _954;
    assign _616 = f_changed_all & f_chgmask0;
    assign _618 = _616 == _1887;
    assign _619 = ~ _618;
    assign _604 = f_chgmask0 == _1887;
    assign _620 = _604 | _619;
    assign _597 = _593[7:0];
    assign _595 = _593[15:8];
    assign _596 = f_pins_s ^ _595;
    assign _598 = _596 & _597;
    assign _600 = _598 == _1887;
    assign _9378 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9379 <= _9378;
        else
            _9379 <= _3237;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9370 <= _1658;
        else
            _9370 <= _9367;
    end
    assign _9361 = f_beat + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5763 <= _3301;
        else
            _5763 <= _3221;
    end
    assign _5759 = f_slot ? _3654 : _3642;
    assign _5756 = _5755 ? _5753 : _195;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5742 <= _3301;
        else
            _5742 <= _5739;
    end
    assign _5735 = f_slot ? _3659 : _3647;
    assign _5736 = f_start_ok ? _5735 : _193;
    assign _192 = _5736;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5739 <= _3301;
        else
            _5739 <= _192;
    end
    assign _5743 = _524 ? _5742 : _5739;
    assign _193 = _5743;
    assign _5746 = f_policy == _1879;
    assign _5747 = _5746 ? _193 : _195;
    assign _5748 = f_viol_now ? _5747 : _195;
    assign _5757 = _1796 ? _5756 : _5748;
    assign _5744 = _495 == _1879;
    assign _5758 = _5744 ? _5757 : _195;
    assign _5760 = f_start_ok ? _5759 : _5758;
    assign _194 = _5760;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3221 <= _3301;
        else
            _3221 <= _194;
    end
    assign _5764 = _524 ? _5763 : _3221;
    assign _195 = _5764;
    assign _5752 = _1218[110:105];
    assign _5751 = _1212[110:105];
    assign _5750 = _1206[110:105];
    assign _5749 = _593[110:105];
    always @* begin
        case (f_winner)
        0:
            _5753 = _5749;
        1:
            _5753 = _5750;
        2:
            _5753 = _5751;
        default:
            _5753 = _5752;
        endcase
    end
    assign _5754 = _5753 == _195;
    assign _5755 = ~ _5754;
    assign _9357 = _5755 ? _1658 : f_beat;
    assign _9352 = f_policy == _1879;
    assign _9354 = _9352 ? _1658 : f_beat;
    assign _3273 = f_changed_all & f_watch;
    assign _3275 = _3273 == _1887;
    assign _3276 = ~ _3275;
    assign _3271 = ~ _1796;
    assign _3272 = f_in_eval & _3271;
    assign f_unexp_now = _3272 & _3276;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5779 <= _1650;
        else
            _5779 <= _5776;
    end
    assign _5768 = ~ f_amb_now;
    assign _5769 = _3270 & _5768;
    assign _5771 = _5769 ? _3994 : _5767;
    assign _5772 = _1796 ? _5767 : _5771;
    assign _5767 = f_act_en ? _1650 : _197;
    assign _5765 = _495 == _1879;
    assign _5773 = _5765 ? _5772 : _5767;
    assign _196 = _5773;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5776 <= _1650;
        else
            _5776 <= _196;
    end
    assign _5780 = _524 ? _5779 : _5776;
    assign _197 = _5780;
    assign _3269 = ~ _197;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9348 <= _1779;
        else
            _9348 <= _9345;
    end
    assign _9339 = { _1665,
                     _9106 };
    assign _9335 = f_pre_fix & f_tick;
    assign _9334 = 15'b000000000000000;
    assign _9336 = { _9334,
                     _9335 };
    assign _9331 = 16'b0000000000000001;
    assign _9332 = f_clk0 + _9331;
    assign _9328 = f_clk0 == _1645;
    assign _9329 = ~ _9328;
    assign _9330 = f_tick & _9329;
    assign _9333 = _9330 ? _9332 : f_clk0;
    assign _9325 = f_ent_rst[0:0];
    assign _9326 = f_pre_fix & _9325;
    assign _9337 = _9326 ? _9336 : _9333;
    assign _9086 = _658[26:24];
    assign _9084 = _1218[93:91];
    assign _9083 = _1212[93:91];
    assign _9082 = _1206[93:91];
    assign _9081 = _593[93:91];
    assign _1566 = f_chgmask2 & f_multi_eff;
    assign _1568 = _1566 == _1887;
    assign _1559 = _1508 == _1645;
    assign _1555 = _1508 == _1779;
    assign _1556 = _1555 & _1537;
    assign _1553 = _1422 == _1504;
    assign _1557 = _1553 | _1556;
    assign _1560 = _1421 ? _1559 : _1557;
    assign _1552 = _1180 == _3947;
    assign _1561 = _1552 | _1560;
    assign _1549 = _1508 == _1645;
    assign _1545 = _1508 == _1779;
    assign _1546 = _1545 & _1537;
    assign _1543 = _1422 == _1504;
    assign _1547 = _1543 | _1546;
    assign _1550 = _1421 ? _1549 : _1547;
    assign _1541 = _1486 == _1645;
    assign _1536 = { _1665,
                     f_adjage2 };
    assign _1537 = _1419 < _1536;
    assign _1527 = _1486 == _1779;
    assign _1538 = _1527 & _1537;
    assign _1525 = _1422 == _1483;
    assign _1539 = _1525 | _1538;
    assign _1542 = _1421 ? _1541 : _1539;
    assign _1524 = _1212[104:103];
    always @* begin
        case (_1524)
        0:
            _1562 = vdd;
        1:
            _1562 = _1542;
        2:
            _1562 = _1550;
        default:
            _1562 = _1561;
        endcase
    end
    assign _1523 = ~ _1144;
    assign _1563 = _1523 | _1562;
    assign _1516 = _1212[62:62];
    assign _1515 = _1513 == _3947;
    assign _1517 = _1515 & _1516;
    assign _1518 = _1517 & f_tx_last;
    assign _1519 = ~ _1518;
    assign _1513 = _1212[61:58];
    always @* begin
        case (_1513)
        0:
            _1520 = _1519;
        1:
            _1520 = _968;
        2:
            _1520 = _969;
        3:
            _1520 = _970;
        4:
            _1520 = _985;
        5:
            _1520 = _992;
        6:
            _1520 = f_flag6;
        7:
            _1520 = f_match_a;
        8:
            _1520 = _1051;
        9:
            _1520 = _1059;
        10:
            _1520 = _1067;
        11:
            _1520 = _1075;
        12:
            _1520 = _1085;
        13:
            _1520 = f_flag13;
        14:
            _1520 = _1123;
        default:
            _1520 = f_flag15;
        endcase
    end
    assign _1521 = _1520 ^ _1516;
    assign _1508 = _1212[57:42];
    assign _1510 = _1508 == _1645;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1503 <= _1734;
        else
            _1503 <= _1500;
    end
    assign _1494 = _637[89:74];
    assign _1493 = _430[89:74];
    assign _1491 = f_beat == _5221;
    assign _1492 = f_in_fetch & _1491;
    assign _1495 = _1492 ? _1494 : _1493;
    assign _1496 = { gnd,
                     _1495 };
    assign _1497 = _1496 + _1475;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1500 <= _1734;
        else
            _1500 <= _1497;
    end
    assign _1504 = _524 ? _1503 : _1500;
    assign _1505 = _1504 < _1422;
    assign _1506 = ~ _1505;
    assign _1486 = _1212[41:26];
    assign _1488 = _1486 == _1779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1482 <= _1734;
        else
            _1482 <= _1479;
    end
    assign _1475 = { _1706,
                     _1474 };
    assign _1427 = _637[73:58];
    assign _1426 = _430[73:58];
    assign _1424 = f_beat == _5221;
    assign _1425 = f_in_fetch & _1424;
    assign _1428 = _1425 ? _1427 : _1426;
    assign _1429 = { gnd,
                     _1428 };
    assign _1476 = _1429 + _1475;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1479 <= _1734;
        else
            _1479 <= _1476;
    end
    assign _1483 = _524 ? _1482 : _1479;
    assign _1422 = { gnd,
                     _1419 };
    assign _1484 = _1422 < _1483;
    assign _1485 = ~ _1484;
    assign _1489 = _1485 | _1488;
    assign _1507 = _1489 & _1506;
    assign _1418 = _1212[25:24];
    always @* begin
        case (_1418)
        0:
            _1419 = f_clk0;
        1:
            _1419 = _456;
        2:
            _1419 = _428;
        default:
            _1419 = _428;
        endcase
    end
    assign _1421 = _1419 == _1645;
    assign _1511 = _1421 ? _1510 : _1507;
    assign _1412 = f_changed_all & f_chgmask2;
    assign _1414 = _1412 == _1887;
    assign _1415 = ~ _1414;
    assign _1411 = f_chgmask2 == _1887;
    assign _1416 = _1411 | _1415;
    assign _1405 = _1212[7:0];
    assign _1403 = _1212[15:8];
    assign _1404 = f_pins_s ^ _1403;
    assign _1406 = _1404 & _1405;
    assign _1408 = _1406 == _1887;
    assign _1409 = f_valid2 & _1408;
    assign _1417 = _1409 & _1416;
    assign _1512 = _1417 & _1511;
    assign _1522 = _1512 & _1521;
    assign _1564 = _1522 & _1563;
    assign _1565 = f_in_eval & _1564;
    assign _1569 = _1565 & _1568;
    assign f_fire2 = _1569 & _1233;
    assign _1573 = f_fire2 ? _1879 : _3618;
    assign f_policy = _658[59:58];
    assign _1232 = f_policy == _1878;
    assign f_valid3 = _1218[111:111];
    assign _1222 = f_valid3 ? f_chgmask3 : _1887;
    assign f_valid2 = _1212[111:111];
    assign _1216 = f_valid2 ? f_chgmask2 : _1887;
    assign _1210 = f_valid1 ? f_chgmask1 : _1887;
    assign _1204 = f_valid0 ? f_chgmask0 : _1887;
    assign _1205 = f_watch | _1204;
    assign _1211 = _1205 | _1210;
    assign _1217 = _1211 | _1216;
    assign f_relevant = _1217 | _1222;
    assign _1224 = f_multi_eff & f_relevant;
    assign _1226 = _1224 == _1887;
    assign _1227 = ~ _1226;
    assign f_amb_now = f_in_eval & _1227;
    assign _1229 = ~ f_amb_now;
    assign _1233 = _1229 | _1232;
    assign _1196 = f_changed & f_chg_now;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5795 <= _1887;
        else
            _5795 <= _5792;
    end
    assign _5785 = f_changed & f_chg_now;
    assign _5786 = _199 | _5785;
    assign _5782 = _495 == _1879;
    assign _5784 = _5782 ? _1887 : _199;
    assign _5781 = _495 == _1878;
    assign _5787 = _5781 ? _5786 : _5784;
    assign _5789 = f_start_ok ? _1887 : _5787;
    assign _198 = _5789;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5792 <= _1887;
        else
            _5792 <= _198;
    end
    assign _5796 = _524 ? _5795 : _5792;
    assign _199 = _5796;
    assign f_multi_eff = _199 | _1196;
    assign _1398 = f_chgmask1 & f_multi_eff;
    assign _1400 = _1398 == _1887;
    assign _1391 = _1340 == _1645;
    assign _1387 = _1340 == _1779;
    assign _1388 = _1387 & _1369;
    assign _1385 = _1254 == _1336;
    assign _1389 = _1385 | _1388;
    assign _1392 = _1253 ? _1391 : _1389;
    assign _1178 = _1175[7:4];
    assign _1177 = _1175[15:12];
    assign _1179 = _1177 ^ _1178;
    assign _1173 = 16'b1010110011100001;
    assign _5801 = _1175[10:10];
    assign _5800 = _1175[12:12];
    assign _5802 = _5800 ^ _5801;
    assign _5799 = _1175[13:13];
    assign _5803 = _5799 ^ _5802;
    assign _5798 = _1175[15:15];
    assign _5804 = _5798 ^ _5803;
    assign _5797 = _1175[14:0];
    assign _5805 = { _5797,
                     _5804 };
    assign _200 = _5805;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1175 <= _1173;
        else
            _1175 <= _200;
    end
    assign _1176 = _1175[3:0];
    assign _1180 = f_slot ? _1179 : _1176;
    assign _1384 = _1180 == _3947;
    assign _1393 = _1384 | _1392;
    assign _1381 = _1340 == _1645;
    assign _1377 = _1340 == _1779;
    assign _1378 = _1377 & _1369;
    assign _1375 = _1254 == _1336;
    assign _1379 = _1375 | _1378;
    assign _1382 = _1253 ? _1381 : _1379;
    assign _1373 = _1318 == _1645;
    assign _1368 = { _1665,
                     f_adjage1 };
    assign _1369 = _1251 < _1368;
    assign _1359 = _1318 == _1779;
    assign _1370 = _1359 & _1369;
    assign _1357 = _1254 == _1315;
    assign _1371 = _1357 | _1370;
    assign _1374 = _1253 ? _1373 : _1371;
    assign _1356 = _1206[104:103];
    always @* begin
        case (_1356)
        0:
            _1394 = vdd;
        1:
            _1394 = _1374;
        2:
            _1394 = _1382;
        default:
            _1394 = _1393;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5808 <= _3600;
        else
            if (f_slot)
                _5808 <= _202;
    end
    assign _201 = _5808;
    assign _5815 = ~ f_slot;
    assign _5810 = _523[1:0];
    assign _5809 = _1799[1:0];
    assign _5811 = f_slot ? _5810 : _5809;
    assign _5812 = f_start_ok ? _5811 : _204;
    assign _202 = _5812;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5816 <= _3600;
        else
            if (_5815)
                _5816 <= _202;
    end
    assign _203 = _5816;
    assign _5817 = f_slot ? _201 : _203;
    assign _204 = _5817;
    assign _1144 = _204 == _1879;
    assign _1355 = ~ _1144;
    assign _1395 = _1355 | _1394;
    assign _5819 = 6'b111101;
    assign _5818 = _1945[5:0];
    assign _5820 = _5818 == _5819;
    assign _5821 = _3937 & _5820;
    assign _5822 = _5821 ? _1862 : _1134;
    assign _205 = _5822;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1134 <= _1887;
        else
            _1134 <= _205;
    end
    assign _1135 = f_rx_sr ^ _1134;
    assign _1136 = _1135 & _1037;
    assign _1138 = _1136 == _1887;
    assign _1127 = _975[3:3];
    assign _1128 = _1127 ^ f_slot;
    assign _1129 = _524 & _1128;
    assign _1130 = ~ _1129;
    assign _5826 = _5121 ? _3994 : _5824;
    assign _5824 = _3795 ? _3994 : _1126;
    assign _5827 = _2806 ? _5826 : _5824;
    assign _5829 = _2873 ? _1650 : _5827;
    assign _5831 = _3813 ? _1650 : _5829;
    assign _206 = _5831;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1126 <= _1650;
        else
            _1126 <= _206;
    end
    assign _1131 = _1126 & _1130;
    assign f_flag15 = _1026 ? _1138 : _1131;
    assign _6356 = _5856[7:0];
    assign _6357 = _6356 == _6147;
    assign _6314 = _5856[7:0];
    assign _6315 = _6314 + _6147;
    assign _6316 = { _1887,
                     _6315 };
    assign _6310 = 16'b1010000000000001;
    assign _6308 = _6302[15:1];
    assign _6309 = { _1650,
                     _6308 };
    assign _6311 = _6309 ^ _6310;
    assign _6305 = _6302[15:1];
    assign _6306 = { _1650,
                     _6305 };
    assign _6298 = _6292[15:1];
    assign _6299 = { _1650,
                     _6298 };
    assign _6301 = _6299 ^ _6310;
    assign _6295 = _6292[15:1];
    assign _6296 = { _1650,
                     _6295 };
    assign _6288 = _6282[15:1];
    assign _6289 = { _1650,
                     _6288 };
    assign _6291 = _6289 ^ _6310;
    assign _6285 = _6282[15:1];
    assign _6286 = { _1650,
                     _6285 };
    assign _6278 = _6272[15:1];
    assign _6279 = { _1650,
                     _6278 };
    assign _6281 = _6279 ^ _6310;
    assign _6275 = _6272[15:1];
    assign _6276 = { _1650,
                     _6275 };
    assign _6268 = _6262[15:1];
    assign _6269 = { _1650,
                     _6268 };
    assign _6271 = _6269 ^ _6310;
    assign _6265 = _6262[15:1];
    assign _6266 = { _1650,
                     _6265 };
    assign _6258 = _6252[15:1];
    assign _6259 = { _1650,
                     _6258 };
    assign _6261 = _6259 ^ _6310;
    assign _6255 = _6252[15:1];
    assign _6256 = { _1650,
                     _6255 };
    assign _6248 = _6242[15:1];
    assign _6249 = { _1650,
                     _6248 };
    assign _6251 = _6249 ^ _6310;
    assign _6245 = _6242[15:1];
    assign _6246 = { _1650,
                     _6245 };
    assign _6238 = _6232[15:1];
    assign _6239 = { _1650,
                     _6238 };
    assign _6241 = _6239 ^ _6310;
    assign _6235 = _6232[15:1];
    assign _6236 = { _1650,
                     _6235 };
    assign _6231 = { _1887,
                     _6147 };
    assign _6232 = _5856 ^ _6231;
    assign _6233 = _6232[0:0];
    assign _6242 = _6233 ? _6241 : _6236;
    assign _6243 = _6242[0:0];
    assign _6252 = _6243 ? _6251 : _6246;
    assign _6253 = _6252[0:0];
    assign _6262 = _6253 ? _6261 : _6256;
    assign _6263 = _6262[0:0];
    assign _6272 = _6263 ? _6271 : _6266;
    assign _6273 = _6272[0:0];
    assign _6282 = _6273 ? _6281 : _6276;
    assign _6283 = _6282[0:0];
    assign _6292 = _6283 ? _6291 : _6286;
    assign _6293 = _6292[0:0];
    assign _6302 = _6293 ? _6301 : _6296;
    assign _6303 = _6302[0:0];
    assign _6312 = _6303 ? _6311 : _6306;
    assign _6226 = 8'b00000111;
    assign _6223 = _6218[6:0];
    assign _6225 = { _6223,
                     _1650 };
    assign _6227 = _6225 ^ _6226;
    assign _6220 = _6218[6:0];
    assign _6222 = { _6220,
                     _1650 };
    assign _6213 = _6208[6:0];
    assign _6215 = { _6213,
                     _1650 };
    assign _6217 = _6215 ^ _6226;
    assign _6210 = _6208[6:0];
    assign _6212 = { _6210,
                     _1650 };
    assign _6203 = _6198[6:0];
    assign _6205 = { _6203,
                     _1650 };
    assign _6207 = _6205 ^ _6226;
    assign _6200 = _6198[6:0];
    assign _6202 = { _6200,
                     _1650 };
    assign _6193 = _6188[6:0];
    assign _6195 = { _6193,
                     _1650 };
    assign _6197 = _6195 ^ _6226;
    assign _6190 = _6188[6:0];
    assign _6192 = { _6190,
                     _1650 };
    assign _6183 = _6178[6:0];
    assign _6185 = { _6183,
                     _1650 };
    assign _6187 = _6185 ^ _6226;
    assign _6180 = _6178[6:0];
    assign _6182 = { _6180,
                     _1650 };
    assign _6173 = _6168[6:0];
    assign _6175 = { _6173,
                     _1650 };
    assign _6177 = _6175 ^ _6226;
    assign _6170 = _6168[6:0];
    assign _6172 = { _6170,
                     _1650 };
    assign _6163 = _6158[6:0];
    assign _6165 = { _6163,
                     _1650 };
    assign _6167 = _6165 ^ _6226;
    assign _6160 = _6158[6:0];
    assign _6162 = { _6160,
                     _1650 };
    assign _6153 = _6148[6:0];
    assign _6155 = { _6153,
                     _1650 };
    assign _6157 = _6155 ^ _6226;
    assign _6150 = _6148[6:0];
    assign _6152 = { _6150,
                     _1650 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6146 <= _1887;
        else
            _6146 <= _6143;
    end
    assign _5859 = _1102[2:2];
    assign _6147 = _5859 ? _6146 : f_eng_d;
    assign _5858 = _5856[7:0];
    assign _6148 = _5858 ^ _6147;
    assign _6149 = _6148[7:7];
    assign _6158 = _6149 ? _6157 : _6152;
    assign _6159 = _6158[7:7];
    assign _6168 = _6159 ? _6167 : _6162;
    assign _6169 = _6168[7:7];
    assign _6178 = _6169 ? _6177 : _6172;
    assign _6179 = _6178[7:7];
    assign _6188 = _6179 ? _6187 : _6182;
    assign _6189 = _6188[7:7];
    assign _6198 = _6189 ? _6197 : _6192;
    assign _6199 = _6198[7:7];
    assign _6208 = _6199 ? _6207 : _6202;
    assign _6209 = _6208[7:7];
    assign _6218 = _6209 ? _6217 : _6212;
    assign _6219 = _6218[7:7];
    assign _6228 = _6219 ? _6227 : _6222;
    assign _6229 = { _1887,
                     _6228 };
    assign _5852 = _5833 == _1879;
    assign _5855 = _5852 ? _1645 : _1779;
    assign _6320 = _5833 == _3600;
    assign _6322 = _6320 ? _1779 : _5855;
    assign _6318 = _5847 ? _6317 : _4721;
    assign _6323 = _5836 ? _6322 : _6318;
    assign _207 = _6323;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4721 <= _1779;
        else
            _4721 <= _207;
    end
    assign _6347 = _5847 ? _1650 : _5850;
    assign _6343 = f_w_rx_pin[2:2];
    assign _6341 = f_w_rx_op == _3600;
    assign _6339 = _1121 & _1796;
    assign _6342 = _6339 & _6341;
    assign _6344 = _6342 & _6343;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6336 <= _1650;
        else
            _6336 <= _1121;
    end
    assign _6333 = _312 & _6332;
    assign _6337 = _6333 & _6336;
    assign _6328 = _6327 & _1121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6331 <= _1650;
        else
            _6331 <= _6328;
    end
    assign _6338 = _6331 | _6337;
    assign _6345 = _6338 | _6344;
    assign _6349 = _6345 ? _3994 : _6347;
    assign _6351 = _5836 ? _1650 : _6349;
    assign _208 = _6351;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5850 <= _1650;
        else
            _5850 <= _208;
    end
    assign _5856 = _5850 ? _5855 : _4721;
    always @* begin
        case (_5833)
        0:
            _6317 = _5856;
        1:
            _6317 = _6229;
        2:
            _6317 = _6312;
        default:
            _6317 = _6316;
        endcase
    end
    assign _6355 = _6317 == _1779;
    assign _6353 = _5833 == _3618;
    assign _6358 = _6353 ? _6357 : _6355;
    assign _5842 = f_act_en & _4937;
    assign _5843 = _5842 & _1121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5846 <= _1650;
        else
            _5846 <= _5843;
    end
    assign _5838 = _4844 & _1121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5841 <= _1650;
        else
            _5841 <= _5838;
    end
    assign _5837 = _1102[2:2];
    assign _5847 = _5837 ? _5846 : _5841;
    assign _6359 = _5847 ? _6358 : _1117;
    assign _5833 = _1102[1:0];
    assign _5835 = _5833 == _3600;
    assign _1118 = _975[5:5];
    assign _1119 = _1118 ^ f_slot;
    assign _1120 = _524 & _1119;
    assign _1121 = ~ _1120;
    assign _5832 = f_start_ok & _1121;
    assign _5836 = _5832 | _5835;
    assign _6361 = _5836 ? _1650 : _6359;
    assign _209 = _6361;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1117 <= _1650;
        else
            _1117 <= _209;
    end
    assign _1122 = _1117 & _1121;
    assign _1110 = _975[3:3];
    assign _1111 = _1110 ^ f_slot;
    assign _1112 = _524 & _1111;
    assign _1113 = ~ _1112;
    assign _6390 = _6388 ? _3994 : _1109;
    assign _6391 = _2820 ? _6390 : _1109;
    assign _6392 = _5121 ? _1109 : _6391;
    assign _6393 = _2806 ? _6392 : _1109;
    assign _6395 = _2873 ? _1650 : _6393;
    assign _6397 = _3813 ? _1650 : _6395;
    assign _210 = _6397;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1109 <= _1650;
        else
            _1109 <= _210;
    end
    assign _1114 = _1109 & _1113;
    assign _6401 = _1862[2:0];
    assign _6398 = _1945[3:0];
    assign _6400 = _6398 == _4003;
    assign _6402 = _6400 ? _6401 : _1102;
    assign _6403 = _5031 ? _6402 : _1102;
    assign _211 = _6403;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1102 <= _1658;
        else
            _1102 <= _211;
    end
    assign _1103 = _1102[1:0];
    assign _1105 = _1103 == _3600;
    assign _1106 = ~ _1105;
    assign _1123 = _1106 ? _1122 : _1114;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6412 <= _1887;
        else
            _6412 <= _6409;
    end
    assign _6404 = _4844 ? _5914 : f_prev_rx;
    assign _6406 = f_start_ok ? _1887 : _6404;
    assign _212 = _6406;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6409 <= _1887;
        else
            _6409 <= _212;
    end
    assign _6413 = _524 ? _6412 : _6409;
    assign f_prev_rx = _6413;
    assign _1094 = ~ f_prev_rx;
    assign _1095 = f_rx_sr ^ _1094;
    assign _1096 = _1095 & _1037;
    assign _1098 = _1096 == _1887;
    assign _1089 = _975[3:3];
    assign _1090 = _1089 ^ f_slot;
    assign _1091 = _524 & _1090;
    assign _1092 = ~ _1091;
    assign _6459 = 32'b11000111000001001101110101111011;
    assign _6460 = g_crc == _6459;
    assign _6454 = g_crc[31:16];
    assign _6455 = _6454 ^ _6376;
    assign _6456 = _6455 & _6384;
    assign _6458 = _6456 == _1779;
    assign _6461 = _2874 ? _6460 : _6458;
    assign _6429 = _5112 == _6428;
    assign _6430 = ~ _6429;
    assign _6432 = _6422 ? _6431 : g_crc_bad;
    assign _6433 = _2820 ? _6432 : g_crc_bad;
    assign _6434 = _5121 ? g_crc_bad : _6433;
    assign _6435 = _2806 ? _6434 : g_crc_bad;
    assign _6437 = _2873 ? _1650 : _6435;
    assign _214 = _6437;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_bad <= _1650;
        else
            g_crc_bad <= _214;
    end
    assign _6431 = g_crc_bad | _6430;
    assign _6448 = ~ _6431;
    assign _6446 = 6'b000001;
    assign _6447 = g_left_0 == _6446;
    assign _6449 = _6447 ? _6448 : _1088;
    assign _6450 = _6422 ? _6449 : _1088;
    assign _6451 = _2820 ? _6450 : _1088;
    assign _6452 = _5121 ? _1088 : _6451;
    assign _6453 = _2806 ? _6452 : _1088;
    assign _6441 = ~ _3813;
    assign _6439 = ~ _2873;
    assign _6438 = g_rx_push & _6362;
    assign _6440 = _6438 & _6439;
    assign _6442 = _6440 & _6441;
    assign _215 = _6442;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_resid_chk <= _1650;
        else
            g_resid_chk <= _215;
    end
    assign _6462 = g_resid_chk ? _6461 : _6453;
    assign _6464 = _2873 ? _1650 : _6462;
    assign _6466 = _3813 ? _1650 : _6464;
    assign _216 = _6466;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1088 <= _1650;
        else
            _1088 <= _216;
    end
    assign _1093 = _1088 & _1092;
    assign f_flag13 = _1026 ? _1098 : _1093;
    assign _1081 = _975[3:3];
    assign _1082 = _1081 ^ f_slot;
    assign _1083 = _524 & _1082;
    assign _1084 = ~ _1083;
    assign _1085 = _1080 & _1084;
    assign _1071 = _975[2:2];
    assign _1072 = _1071 ^ f_slot;
    assign _1073 = _524 & _1072;
    assign _1074 = ~ _1073;
    assign _6470 = _5080 ? _3994 : _6468;
    assign _6468 = _3849 ? _3994 : _1070;
    assign _6471 = _2449 ? _6470 : _6468;
    assign _6473 = _2516 ? _1650 : _6471;
    assign _6475 = _3867 ? _1650 : _6473;
    assign _217 = _6475;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1070 <= _1650;
        else
            _1070 <= _217;
    end
    assign _1075 = _1070 & _1074;
    assign _1063 = _975[2:2];
    assign _1064 = _1063 ^ f_slot;
    assign _1065 = _524 & _1064;
    assign _1066 = ~ _1065;
    assign _6504 = _6502 ? _3994 : _1062;
    assign _6505 = _2463 ? _6504 : _1062;
    assign _6506 = _5080 ? _1062 : _6505;
    assign _6507 = _2449 ? _6506 : _1062;
    assign _6509 = _2516 ? _1650 : _6507;
    assign _6511 = _3867 ? _1650 : _6509;
    assign _218 = _6511;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1062 <= _1650;
        else
            _1062 <= _218;
    end
    assign _1067 = _1062 & _1066;
    assign _1055 = _975[2:2];
    assign _1056 = _1055 ^ f_slot;
    assign _1057 = _524 & _1056;
    assign _1058 = ~ _1057;
    assign _6558 = g_crc_0 == _6459;
    assign _6552 = g_crc_0[31:16];
    assign _6553 = _6552 ^ _6490;
    assign _6554 = _6553 & _6498;
    assign _6556 = _6554 == _1779;
    assign _6559 = _2517 ? _6558 : _6556;
    assign _6527 = _5071 == _6526;
    assign _6528 = ~ _6527;
    assign _6530 = _6520 ? _6529 : g_crc_bad_0;
    assign _6531 = _2463 ? _6530 : g_crc_bad_0;
    assign _6532 = _5080 ? g_crc_bad_0 : _6531;
    assign _6533 = _2449 ? _6532 : g_crc_bad_0;
    assign _6535 = _2516 ? _1650 : _6533;
    assign _219 = _6535;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_bad_0 <= _1650;
        else
            g_crc_bad_0 <= _219;
    end
    assign _6529 = g_crc_bad_0 | _6528;
    assign _6546 = ~ _6529;
    assign _6545 = g_left == _6446;
    assign _6547 = _6545 ? _6546 : _1054;
    assign _6548 = _6520 ? _6547 : _1054;
    assign _6549 = _2463 ? _6548 : _1054;
    assign _6550 = _5080 ? _1054 : _6549;
    assign _6551 = _2449 ? _6550 : _1054;
    assign _6539 = ~ _3867;
    assign _6537 = ~ _2516;
    assign _6536 = g_rx_push_0 & _6476;
    assign _6538 = _6536 & _6537;
    assign _6540 = _6538 & _6539;
    assign _220 = _6540;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_resid_chk_0 <= _1650;
        else
            g_resid_chk_0 <= _220;
    end
    assign _6560 = g_resid_chk_0 ? _6559 : _6551;
    assign _6562 = _2516 ? _1650 : _6560;
    assign _6564 = _3867 ? _1650 : _6562;
    assign _221 = _6564;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1054 <= _1650;
        else
            _1054 <= _221;
    end
    assign _1059 = _1054 & _1058;
    assign _1047 = _975[2:2];
    assign _1048 = _1047 ^ f_slot;
    assign _1049 = _524 & _1048;
    assign _1050 = ~ _1049;
    assign _1051 = _1046 & _1050;
    assign _6566 = 6'b111111;
    assign _6565 = _1945[5:0];
    assign _6567 = _6565 == _6566;
    assign _6568 = _3937 & _6567;
    assign _6569 = _6568 ? _1862 : _1037;
    assign _222 = _6569;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1037 <= _1885;
        else
            _1037 <= _222;
    end
    assign _1034 = 8'b11111110;
    assign _1038 = _1026 ? _1037 : _1034;
    assign _6570 = 4'b0101;
    assign _6571 = _4892 == _6570;
    assign _6572 = _6571 ? _1862 : _1029;
    assign _6573 = _4890 ? _6572 : _1029;
    assign _223 = _6573;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1029 <= _1887;
        else
            _1029 <= _223;
    end
    assign _1030 = _1029[6:0];
    assign _1031 = { _1030,
                     gnd };
    assign _1026 = _572[7:7];
    assign _1032 = _1026 ? _1029 : _1031;
    assign _1033 = f_rx_sr ^ _1032;
    assign _1039 = _1033 & _1038;
    assign f_match_a = _1039 == _1887;
    assign _1022 = _225[7:7];
    assign _1020 = _225[6:6];
    assign _1018 = _225[5:5];
    assign _1016 = _225[4:4];
    assign _1014 = _225[3:3];
    assign _1012 = _225[2:2];
    assign _1010 = _225[1:1];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6676 <= _1887;
        else
            _6676 <= _6673;
    end
    assign _6590 = f_w_rx_op == _1879;
    assign _6588 = f_w_rx_op == _1878;
    assign _6591 = _6588 | _6590;
    assign _6592 = _1796 & _6591;
    assign _6668 = _6592 ? _6667 : _1887;
    assign _6670 = _6586 ? _1887 : _6668;
    assign _224 = _6670;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6673 <= _1887;
        else
            _6673 <= _224;
    end
    assign _6677 = _524 ? _6676 : _6673;
    assign _225 = _6677;
    assign _1009 = _225[0:0];
    assign _1011 = _1009 ^ _1010;
    assign _1013 = _1011 ^ _1012;
    assign _1015 = _1013 ^ _1014;
    assign _1017 = _1015 ^ _1016;
    assign _1019 = _1017 ^ _1018;
    assign _1021 = _1019 ^ _1020;
    assign _1023 = _1021 ^ _1022;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6685 <= _1650;
        else
            _6685 <= _6682;
    end
    assign _6582 = ~ _2961;
    assign _6580 = f_w_rx_pin[1:1];
    assign _6579 = f_w_rx_op == _3618;
    assign _6581 = _6579 & _6580;
    assign _6583 = _6581 & _6582;
    assign _6576 = f_w_rx_pin[2:2];
    assign _6575 = f_w_rx_op == _3600;
    assign _6577 = _6575 & _6576;
    assign _6584 = _6577 | _6583;
    assign _6585 = _1796 & _6584;
    assign _6586 = f_start_ok | _6585;
    assign _6679 = _6586 ? _1650 : _1024;
    assign _226 = _6679;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6682 <= _1650;
        else
            _6682 <= _226;
    end
    assign _6686 = _524 ? _6685 : _6682;
    assign _227 = _6686;
    assign _1024 = _227 ^ _1023;
    assign _1007 = f_rx_sr[7:7];
    assign _1005 = f_rx_sr[6:6];
    assign _1003 = f_rx_sr[5:5];
    assign _1001 = f_rx_sr[4:4];
    assign _999 = f_rx_sr[3:3];
    assign _997 = f_rx_sr[2:2];
    assign _995 = f_rx_sr[1:1];
    assign _994 = f_rx_sr[0:0];
    assign _996 = _994 ^ _995;
    assign _998 = _996 ^ _997;
    assign _1000 = _998 ^ _999;
    assign _1002 = _1000 ^ _1001;
    assign _1004 = _1002 ^ _1003;
    assign _1006 = _1004 ^ _1005;
    assign _1008 = _1006 ^ _1007;
    assign _993 = _572[3:3];
    assign f_flag6 = _993 ? _1024 : _1008;
    assign _6728 = f_rx_used + _6446;
    assign _6726 = f_rx_used - _6446;
    assign _6729 = _3361 ? _6728 : _6726;
    assign _6722 = f_rx_rc - _6446;
    assign _6723 = _3380 ? _6722 : f_rx_rc;
    assign _6718 = ~ _313;
    assign _6712 = ~ f_eng_push;
    assign _6713 = _6695 & _6712;
    assign _6701 = _6695 & f_eng_push;
    assign _6700 = _6699 | _6695;
    assign _6702 = _4855 ? _6701 : _6700;
    assign _6691 = ~ _4855;
    assign _6696 = _6691 & _6695;
    assign _6703 = f_eng_wait ? _6702 : _6696;
    assign _6688 = ~ f_eng_push;
    assign _6687 = ~ f_eng_wait;
    assign _6689 = _6687 & _6688;
    assign _6690 = _313 | _6689;
    assign _6705 = _6690 ? _1650 : _6703;
    assign _228 = _6705;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6699 <= _1650;
        else
            _6699 <= _228;
    end
    assign _6714 = _6699 | _6713;
    assign _6711 = f_eng_wait & _4855;
    assign _6715 = _6711 & _6714;
    assign _6708 = ~ f_eng_push;
    assign _6709 = _6708 | _4855;
    assign _6326 = f_w_rx_pin[1:1];
    assign _6324 = ~ f_entry_now;
    assign _6325 = _4835 & _6324;
    assign _6327 = _6325 & _6326;
    assign _6692 = _6327 & _991;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6695 <= _1650;
        else
            _6695 <= _6692;
    end
    assign _6706 = ~ f_eng_wait;
    assign _6707 = _6706 & _6695;
    assign _6710 = _6707 & _6709;
    assign _6716 = _6710 | _6715;
    assign _229 = _6716;
    assign _6719 = _229 & _6718;
    assign _6717 = ~ _6332;
    assign _6720 = _6717 | _6719;
    assign _6731 = _6720 ? _6730 : _6723;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6734 <= _3301;
        else
            _6734 <= _6731;
    end
    assign f_rx_rc = _6734;
    assign _3378 = f_rx_rc == _3301;
    assign _3379 = ~ _3378;
    assign _6736 = _1846 == _5217;
    assign _5387 = _1833 & _1838;
    assign _5388 = _5387 & _1843;
    assign _6737 = _5388 & _6736;
    assign _6740 = _6737 ? _3994 : _1650;
    assign _231 = _6740;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3376 <= _1650;
        else
            _3376 <= _231;
    end
    assign _3380 = _3376 & _3379;
    assign _3360 = ~ _313;
    assign _3358 = ~ _987;
    assign _6747 = ~ _6746;
    assign _6743 = f_eng_wait | f_eng_push;
    assign _6741 = _4777 | _4792;
    assign _6742 = _4745 | _6741;
    assign _6744 = _6742 | _6743;
    assign _6748 = _6744 & _6747;
    assign f_rx_push = _6748;
    assign _3359 = f_rx_push & _3358;
    assign _3361 = _3359 & _3360;
    assign _6724 = _3361 ^ _3380;
    assign _6730 = _6724 ? _6729 : f_rx_used;
    assign _6749 = _313 ? _6723 : _6730;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6752 <= _3301;
        else
            _6752 <= _6749;
    end
    assign f_rx_used = _6752;
    assign _987 = f_rx_used == _3951;
    assign _992 = _987 & _991;
    assign _970 = f_rx_sr[0:0];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6801 <= _1887;
        else
            _6801 <= _6798;
    end
    assign _6791 = f_tx_sr[7:1];
    assign _6792 = { vdd,
                     _6791 };
    assign _6787 = f_tx_sr[7:4];
    assign _6788 = { _4003,
                     _6787 };
    assign _6784 = f_tx_sr[7:2];
    assign _6785 = { _3618,
                     _6784 };
    assign _6781 = f_tx_sr[7:1];
    assign _6782 = { vdd,
                     _6781 };
    assign _3752 = f_w_rx_pin[1:0];
    assign _3750 = f_w_rx_op == _3600;
    assign _3753 = _3750 ? _3752 : _3600;
    always @* begin
        case (_3753)
        0:
            _6790 = _6782;
        1:
            _6790 = _6785;
        2:
            _6790 = _6788;
        default:
            _6790 = _1885;
        endcase
    end
    assign _6793 = f_entry_now ? _6792 : _6790;
    assign _6779 = _6143[7:7];
    assign _6778 = _6143[6:6];
    assign _6777 = _6143[5:5];
    assign _6776 = _6143[4:4];
    assign _6775 = _6143[3:3];
    assign _6774 = _6143[2:2];
    assign _6773 = _6143[1:1];
    assign _6772 = _6143[0:0];
    assign _6780 = { _6772,
                     _6773,
                     _6774,
                     _6775,
                     _6776,
                     _6777,
                     _6778,
                     _6779 };
    assign _6758 = f_tb_infl ? _3994 : f_tb_ok;
    assign _6760 = _6753 ? _1650 : _6758;
    assign _6762 = _5423 ? _1650 : _6760;
    assign _234 = _6762;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_ok <= _1650;
        else
            f_tb_ok <= _234;
    end
    assign _6137 = f_tb_ok & _2966;
    assign _6138 = ~ _6137;
    assign _6139 = { _6138,
                     _6138 };
    assign _6140 = { _6139,
                     _6139 };
    assign _6141 = { _6140,
                     _6140 };
    assign _6766 = _6753 ? _1650 : f_tb_rd;
    assign _6768 = _6764 ? _1650 : _6766;
    assign _6770 = _5423 ? _1650 : _6768;
    assign _235 = _6770;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_infl <= _1650;
        else
            f_tb_infl <= _235;
    end
    assign _6771 = f_tb_infl ? _3356 : f_tb_q;
    assign _236 = _6771;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_q <= _1887;
        else
            f_tb_q <= _236;
    end
    assign _6142 = f_tb_q | _6141;
    assign _6133 = _985 ? _1885 : _6131;
    assign _6143 = f_tb_load ? _6142 : _6133;
    always @* begin
        case (f_a_tx_op)
        0:
            _6794 = f_tx_sr;
        1:
            _6794 = _6143;
        2:
            _6794 = _6780;
        default:
            _6794 = _6793;
        endcase
    end
    assign _6795 = f_act_en ? _6794 : f_tx_sr;
    assign _237 = _6795;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6798 <= _1887;
        else
            _6798 <= _237;
    end
    assign _6802 = _524 ? _6801 : _6798;
    assign f_tx_sr = _6802;
    assign _969 = f_tx_sr[0:0];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6834 <= _1887;
        else
            _6834 <= _4724;
    end
    assign _6803 = 8'b00001000;
    assign _6807 = _4892 == _4003;
    assign _6808 = _6807 ? _1862 : _6805;
    assign _6809 = _4890 ? _6808 : _6805;
    assign _239 = _6809;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6805 <= _6803;
        else
            _6805 <= _239;
    end
    assign _6828 = _242 + _4770;
    assign _6814 = _4892 == _5310;
    assign _6815 = _6814 ? _1862 : _6812;
    assign _6816 = _4890 ? _6815 : _6812;
    assign _240 = _6816;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6812 <= _6226;
        else
            _6812 <= _240;
    end
    assign _6826 = _1799[7:7];
    assign _6829 = _6826 ? _6828 : _6812;
    assign _6825 = _242 - _4770;
    assign _6822 = _658[30:29];
    assign _6820 = _1218[99:98];
    assign _6819 = _1212[99:98];
    assign _6818 = _1206[99:98];
    assign _6817 = _593[99:98];
    always @* begin
        case (f_winner)
        0:
            _6821 = _6817;
        1:
            _6821 = _6818;
        2:
            _6821 = _6819;
        default:
            _6821 = _6820;
        endcase
    end
    assign _6823 = f_entry_now ? _6822 : _6821;
    always @* begin
        case (_6823)
        0:
            _6830 = _242;
        1:
            _6830 = _6825;
        2:
            _6830 = _6829;
        default:
            _6830 = _6805;
        endcase
    end
    assign _6831 = f_act_en ? _6830 : _242;
    assign _241 = _6831;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4724 <= _1887;
        else
            _4724 <= _241;
    end
    assign _6835 = _524 ? _6834 : _4724;
    assign _242 = _6835;
    assign _968 = _242 == _1887;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9079 <= _1650;
        else
            _9079 <= _9076;
    end
    assign f_tx_head_mark = _6130[8:8];
    assign _9070 = { f_tx_head_mark,
                     _6131 };
    assign _9071 = _9070[8:8];
    assign _984 = ~ _983;
    assign _9045 = _423 + _6446;
    assign _9043 = _423 - _6446;
    assign _9046 = _5936 ? _9045 : _9043;
    assign _4747 = _423 == _3951;
    assign _5935 = ~ _4747;
    assign _5932 = ~ _4733;
    assign _6841 = _6838 ? _3994 : _1650;
    assign _243 = _6841;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5209 <= _1650;
        else
            _5209 <= _243;
    end
    assign _5933 = _5209 & _5932;
    assign _4740 = _975[2:2];
    assign _4739 = _975[0:0];
    assign _4741 = _4739 ^ _4740;
    assign _4742 = _524 & _4741;
    assign _4743 = ~ _4742;
    assign _4735 = _975[2:2];
    assign _4734 = _975[1:1];
    assign _4736 = _4734 ^ _4735;
    assign _4737 = _524 & _4736;
    assign _4738 = ~ _4737;
    assign _4744 = _4733 ? _4743 : _4738;
    assign _4730 = _1978 & _1982;
    assign _4731 = ~ _4730;
    assign _2572 = ~ g_rx_push_0;
    assign _2566 = g_bitpos + _4027;
    assign _2561 = ~ _2462;
    assign g_tx_bit = _2551 & _2559;
    assign _2562 = g_tx_bit & _2561;
    assign _2563 = _2562 & g_data_left;
    assign _2564 = _2503 | _2563;
    assign _2567 = _2564 ? _2566 : g_bitpos;
    assign _2569 = _2567 == _1658;
    assign _2570 = ~ _2569;
    assign _2532 = ~ _2517;
    assign _2531 = _2530 & _1982;
    assign _2533 = _2531 & _2532;
    assign _2571 = _2533 & _2570;
    assign _2573 = _2571 & _2572;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2576 <= _1650;
        else
            _2576 <= _2573;
    end
    assign _2518 = _2516 & _2517;
    assign _2519 = ~ _2518;
    assign _2508 = g_bitpos == _4020;
    assign _2495 = g_cnt[5:0];
    assign _2500 = _2495 < _2499;
    assign _2501 = ~ _2500;
    assign _2491 = g_cnt[15:6];
    assign _2493 = _2491 == _1662;
    assign _2494 = ~ _2493;
    assign _2502 = _2494 | _2501;
    assign _2468 = ~ g_hunt;
    assign _9032 = ~ _2236;
    assign _9033 = _1982 & _9032;
    assign _9034 = _9033 | _2535;
    assign _9037 = _9034 ? _1878 : _1879;
    assign _9025 = ~ _2559;
    assign _9026 = _2551 & _9025;
    assign _9027 = _1046 | _9026;
    assign _9028 = _9027 | _9017;
    assign _9030 = _9028 ? _1879 : _9024;
    assign _9011 = g_run + _4027;
    assign _9008 = g_run + _4027;
    assign _9004 = vdd == g_last_0;
    assign _9002 = g_run == _1658;
    assign _9003 = ~ _9002;
    assign _9005 = _9003 & _9004;
    assign _9009 = _9005 ? _9008 : _4027;
    assign _9000 = _2453 == _1879;
    assign _9012 = _9000 ? _9011 : _9009;
    assign _9013 = _9012 == _2460;
    assign _8994 = g_run + _4027;
    assign _8990 = gnd == g_last_0;
    assign _8988 = g_run == _1658;
    assign _8989 = ~ _8988;
    assign _8991 = _8989 & _8990;
    assign _8995 = _8991 ? _8994 : _4027;
    assign _8986 = _2453 == _1879;
    assign _8997 = _8986 ? _1658 : _8995;
    assign _8998 = _8997 == _2460;
    assign _9014 = _5071 ? _9013 : _8998;
    assign _9015 = _2456 & _9014;
    assign _9016 = ~ _9015;
    assign _8982 = g_left == _6446;
    assign _8980 = g_left == _3301;
    assign _8983 = _6520 ? _8982 : _8980;
    assign _8975 = g_cnt + _9331;
    assign _8976 = _8975 == _2488;
    assign _8973 = g_cnt == _2488;
    assign _8977 = _2490 ? _8976 : _8973;
    assign _8971 = ~ _5080;
    assign _8969 = ~ g_hunt;
    assign _8970 = _2449 & _8969;
    assign _8972 = _8970 & _8971;
    assign _8978 = _8972 & _8977;
    assign _8984 = _8978 & _8983;
    assign _9017 = _8984 & _9016;
    assign _9019 = _9017 ? _3618 : _8968;
    assign _9021 = _5080 ? _3600 : _9019;
    assign _8965 = _2559 ? _8963 : _3618;
    assign _8959 = _1990 & _2259;
    assign _8961 = _8959 ? _1879 : g_mode_0;
    assign _8963 = _2537 ? _1879 : _8961;
    assign _8966 = _2551 ? _8965 : _8963;
    assign _6873 = _2559 ? _6872 : _6844;
    assign _6874 = _2551 ? _6873 : _6844;
    assign _244 = _6874;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6844 <= _1650;
        else
            _6844 <= _244;
    end
    assign _6886 = ~ _6872;
    assign _6884 = ~ f_lane0_out;
    assign _6885 = _6872 ? f_lane0_out : _6884;
    always @* begin
        case (_2260)
        0:
            _6887 = _6872;
        1:
            _6887 = _6885;
        2:
            _6887 = _6886;
        default:
            _6887 = _6872;
        endcase
    end
    assign _6888 = _2559 ? _6887 : _3994;
    assign _6889 = _2551 ? _6888 : f_lane0_out;
    assign _6881 = ~ _2550;
    assign _6878 = _2260 == _1879;
    assign _6875 = ~ _1982;
    assign _6876 = _1992 & _6875;
    assign _6879 = _6876 & _6878;
    assign _6880 = _6879 & _2448;
    assign _6882 = _6880 & _6881;
    assign _6890 = _6882 ? _6844 : _6889;
    assign _6892 = _3849 ? _3994 : _6890;
    assign _6894 = _2530 ? _3994 : _6892;
    assign _6896 = _2516 ? _3994 : _6894;
    assign _6898 = _3867 ? _3994 : _6896;
    assign _245 = _6898;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _245;
    end
    assign _3847 = _2252 == f_lane0_out;
    assign _3848 = ~ _3847;
    assign _3843 = _2260 == _1879;
    assign _3844 = ~ _3843;
    assign _3840 = ~ _2230;
    assign _3838 = _1981[6:6];
    assign _8926 = ~ _2599;
    assign _8927 = _2054 & _8926;
    assign _8928 = _8927 | _2892;
    assign _8931 = _8928 ? _1878 : _1879;
    assign _8919 = ~ _2916;
    assign _8920 = _2908 & _8919;
    assign _8921 = _1080 | _8920;
    assign _8922 = _8921 | _8911;
    assign _8924 = _8922 ? _1879 : _8918;
    assign _8905 = g_run_0 + _4027;
    assign _8902 = g_run_0 + _4027;
    assign _8898 = vdd == g_last;
    assign _8896 = g_run_0 == _1658;
    assign _8897 = ~ _8896;
    assign _8899 = _8897 & _8898;
    assign _8903 = _8899 ? _8902 : _4027;
    assign _8894 = _2810 == _1879;
    assign _8906 = _8894 ? _8905 : _8903;
    assign _8907 = _8906 == _2817;
    assign _8888 = g_run_0 + _4027;
    assign _8884 = gnd == g_last;
    assign _8882 = g_run_0 == _1658;
    assign _8883 = ~ _8882;
    assign _8885 = _8883 & _8884;
    assign _8889 = _8885 ? _8888 : _4027;
    assign _8880 = _2810 == _1879;
    assign _8891 = _8880 ? _1658 : _8889;
    assign _8892 = _8891 == _2817;
    assign _8908 = _5112 ? _8907 : _8892;
    assign _8909 = _2813 & _8908;
    assign _8910 = ~ _8909;
    assign _8876 = g_left_0 == _6446;
    assign _8874 = g_left_0 == _3301;
    assign _8877 = _6422 ? _8876 : _8874;
    assign _8869 = g_cnt_0 + _9331;
    assign _8870 = _8869 == _2845;
    assign _8867 = g_cnt_0 == _2845;
    assign _8871 = _2847 ? _8870 : _8867;
    assign _8865 = ~ _5121;
    assign _8863 = ~ g_hunt_0;
    assign _8864 = _2806 & _8863;
    assign _8866 = _8864 & _8865;
    assign _8872 = _8866 & _8871;
    assign _8878 = _8872 & _8877;
    assign _8911 = _8878 & _8910;
    assign _8913 = _8911 ? _3618 : _8862;
    assign _8915 = _5121 ? _3600 : _8913;
    assign _8859 = _2916 ? _8857 : _3618;
    assign _8853 = _2062 & _2622;
    assign _8855 = _8853 ? _1879 : g_mode;
    assign _8857 = _2894 ? _1879 : _8855;
    assign _8860 = _2908 ? _8859 : _8857;
    assign _8862 = _3795 ? _3600 : _8860;
    assign _2769 = _2763 == _1779;
    assign _2766 = _2682 == _2763;
    assign _2757 = _2646[15:2];
    assign _2758 = { _3600,
                     _2757 };
    assign _2754 = _2646[15:1];
    assign _2755 = { _1650,
                     _2754 };
    assign _2759 = _2755 + _2758;
    assign _2751 = _2646[15:1];
    assign _2752 = { _1650,
                     _2751 };
    assign _2749 = _2054 & _2625;
    assign _2760 = _2749 ? _2759 : _2752;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2763 <= _1779;
        else
            _2763 <= _2760;
    end
    assign _2764 = g_ph_0 == _2763;
    assign _2748 = ~ _2747;
    assign _2765 = _2748 & _2764;
    assign _2767 = _2741 ? _2766 : _2765;
    assign _2770 = _2635 ? _2769 : _2767;
    assign _8809 = ~ _2721;
    assign _8807 = ~ _5101;
    assign _8805 = ~ _2599;
    assign _8806 = _2625 & _8805;
    assign _8808 = _8806 & _8807;
    assign _8810 = _8808 & _8809;
    assign _8803 = ~ _6387;
    assign _8804 = g_hunt_0 & _8803;
    assign _8811 = _8804 & _8810;
    assign _8812 = _2820 ? _8811 : _8802;
    assign _5119 = _5112 == _5118;
    assign _5120 = ~ _5119;
    assign _2817 = _2809[4:2];
    assign _8782 = g_run_0 + _4027;
    assign _8783 = _5112 ? _8782 : _1658;
    assign _8778 = g_run_0 + _4027;
    assign _8774 = _5112 == g_last;
    assign _8772 = g_run_0 == _1658;
    assign _8773 = ~ _8772;
    assign _8775 = _8773 & _8774;
    assign _8779 = _8775 ? _8778 : _4027;
    assign _8770 = _2810 == _1879;
    assign _8784 = _8770 ? _8783 : _8779;
    assign _8785 = _5121 ? _8768 : _8784;
    assign _8764 = g_run_0 + _4027;
    assign _8765 = _6929 ? _8764 : _1658;
    assign _8760 = g_run_0 + _4027;
    assign _8756 = _6929 == g_last;
    assign _8754 = g_run_0 == _1658;
    assign _8755 = ~ _8754;
    assign _8757 = _8755 & _8756;
    assign _8761 = _8757 ? _8760 : _4027;
    assign _8752 = _2810 == _1879;
    assign _8766 = _8752 ? _8765 : _8761;
    assign _8767 = _2916 ? _8766 : g_run_0;
    assign _2896 = ~ _2054;
    assign _8737 = ~ _2102;
    assign _2109 = f_pkt_tx_req1 | _2108;
    assign _2003 = ~ _2002;
    assign _8338 = _2002 ? _3994 : _1997;
    assign _5005 = ~ _4975;
    assign _2445 = f_strobes[7:7];
    assign _2444 = f_strobes[6:6];
    assign _2443 = f_strobes[5:5];
    assign _2442 = f_strobes[4:4];
    assign _2441 = f_strobes[3:3];
    assign _2440 = f_strobes[2:2];
    assign _2439 = f_strobes[1:1];
    assign _3827 = ~ _2907;
    assign _3820 = _2908 & _3819;
    assign _7133 = _3820 ? _2916 : g_ck_slot;
    assign _6930 = _2916 ? _6929 : _6901;
    assign _6931 = _2908 ? _6930 : _6901;
    assign _246 = _6931;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6901 <= _1650;
        else
            _6901 <= _246;
    end
    assign _7120 = ~ _6929;
    assign _7118 = ~ f_lane1_out;
    assign _7119 = _6929 ? f_lane1_out : _7118;
    assign _6934 = _5121 ? _6933 : _5112;
    assign _6932 = _2916 ? _6929 : g_last;
    assign _6933 = _2908 ? _6932 : g_last;
    assign _6935 = _2806 ? _6934 : _6933;
    assign _6937 = _2873 ? _3994 : _6935;
    assign _247 = _6937;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_last <= vdd;
        else
            g_last <= _247;
    end
    assign _5117 = ~ g_last;
    assign _5114 = _2810 == _1878;
    assign _5118 = _5114 ? _5117 : gnd;
    assign _6926 = _6918[7:7];
    assign _6925 = _6918[6:6];
    assign _6924 = _6918[5:5];
    assign _6923 = _6918[4:4];
    assign _6922 = _6918[3:3];
    assign _6921 = _6918[2:2];
    assign _6920 = _6918[1:1];
    assign _6916 = _6908[7:7];
    assign _6915 = _6908[6:6];
    assign _6914 = _6908[5:5];
    assign _6913 = _6908[4:4];
    assign _6912 = _6908[3:3];
    assign _6911 = _6908[2:2];
    assign _6910 = _6908[1:1];
    assign _6909 = _6908[0:0];
    assign _6917 = { _6909,
                     _6910,
                     _6911,
                     _6912,
                     _6913,
                     _6914,
                     _6915,
                     _6916 };
    assign _6918 = _6902 ? _6908 : _6917;
    assign _6919 = _6918[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6927 = _6919;
        1:
            _6927 = _6920;
        2:
            _6927 = _6921;
        3:
            _6927 = _6922;
        4:
            _6927 = _6923;
        5:
            _6927 = _6924;
        6:
            _6927 = _6925;
        default:
            _6927 = _6926;
        endcase
    end
    assign _6427 = _2053[7:7];
    assign _6948 = _417[1:1];
    assign _6949 = ~ _6948;
    assign _6944 = _1945[4:0];
    assign _6946 = _6944 == _3458;
    assign _6941 = _1945[5:5];
    assign _6943 = _6941 == _3994;
    assign _6947 = _6943 & _6946;
    assign _6950 = _6947 & _6949;
    assign _6951 = _6950 ? _1862 : _6940;
    assign _6952 = _5245 ? _6951 : _6940;
    assign _248 = _6952;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6940 <= _1887;
        else
            _6940 <= _248;
    end
    assign _6963 = _417[1:1];
    assign _6964 = ~ _6963;
    assign _6959 = _1945[4:0];
    assign _6961 = _6959 == _3464;
    assign _6956 = _1945[5:5];
    assign _6958 = _6956 == _3994;
    assign _6962 = _6958 & _6961;
    assign _6965 = _6962 & _6964;
    assign _6966 = _6965 ? _1862 : _6955;
    assign _6967 = _5245 ? _6966 : _6955;
    assign _249 = _6967;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6955 <= _1887;
        else
            _6955 <= _249;
    end
    assign _6978 = _417[1:1];
    assign _6979 = ~ _6978;
    assign _6974 = _1945[4:0];
    assign _6976 = _6974 == _3470;
    assign _6971 = _1945[5:5];
    assign _6973 = _6971 == _3994;
    assign _6977 = _6973 & _6976;
    assign _6980 = _6977 & _6979;
    assign _6981 = _6980 ? _1862 : _6970;
    assign _6982 = _5245 ? _6981 : _6970;
    assign _250 = _6982;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6970 <= _1887;
        else
            _6970 <= _250;
    end
    assign _6993 = _417[1:1];
    assign _6994 = ~ _6993;
    assign _6989 = _1945[4:0];
    assign _6991 = _6989 == _3476;
    assign _6986 = _1945[5:5];
    assign _6988 = _6986 == _3994;
    assign _6992 = _6988 & _6991;
    assign _6995 = _6992 & _6994;
    assign _6996 = _6995 ? _1862 : _6985;
    assign _6997 = _5245 ? _6996 : _6985;
    assign _251 = _6997;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6985 <= _1887;
        else
            _6985 <= _251;
    end
    assign _7105 = { _6985,
                     _6970,
                     _6955,
                     _6940 };
    assign _7098 = g_crc[30:0];
    assign _7100 = { _7098,
                     _1650 };
    assign _7091 = g_crc[31:31];
    assign _7092 = _5112 ^ _7091;
    assign _7094 = _7092 ? _7067 : _1851;
    assign _7088 = g_crc[30:0];
    assign _7090 = { _7088,
                     _1650 };
    assign _7095 = _7090 ^ _7094;
    assign _7080 = g_cnt_0[5:0];
    assign _7085 = _7080 < _7084;
    assign _7086 = ~ _7085;
    assign _7075 = g_cnt_0[15:6];
    assign _7077 = _7075 == _1662;
    assign _7078 = ~ _7077;
    assign _7074 = ~ _6362;
    assign _7079 = _7074 | _7078;
    assign _7087 = _7079 | _7086;
    assign _7096 = _7087 ? _7095 : _7073;
    assign _7097 = _2847 ? _7096 : _7073;
    assign _7101 = _6422 ? _7100 : _7097;
    assign _7102 = _2820 ? _7101 : _7073;
    assign _7103 = _5121 ? _7073 : _7102;
    assign _7008 = _417[1:1];
    assign _7009 = ~ _7008;
    assign _7004 = _1945[4:0];
    assign _7006 = _7004 == _3434;
    assign _7001 = _1945[5:5];
    assign _7003 = _7001 == _3994;
    assign _7007 = _7003 & _7006;
    assign _7010 = _7007 & _7009;
    assign _7011 = _7010 ? _1862 : _7000;
    assign _7012 = _5245 ? _7011 : _7000;
    assign _252 = _7012;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7000 <= _1887;
        else
            _7000 <= _252;
    end
    assign _7023 = _417[1:1];
    assign _7024 = ~ _7023;
    assign _7019 = _1945[4:0];
    assign _7021 = _7019 == _3440;
    assign _7016 = _1945[5:5];
    assign _7018 = _7016 == _3994;
    assign _7022 = _7018 & _7021;
    assign _7025 = _7022 & _7024;
    assign _7026 = _7025 ? _1862 : _7015;
    assign _7027 = _5245 ? _7026 : _7015;
    assign _253 = _7027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7015 <= _1887;
        else
            _7015 <= _253;
    end
    assign _7038 = _417[1:1];
    assign _7039 = ~ _7038;
    assign _7034 = _1945[4:0];
    assign _7036 = _7034 == _3446;
    assign _7031 = _1945[5:5];
    assign _7033 = _7031 == _3994;
    assign _7037 = _7033 & _7036;
    assign _7040 = _7037 & _7039;
    assign _7041 = _7040 ? _1862 : _7030;
    assign _7042 = _5245 ? _7041 : _7030;
    assign _254 = _7042;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7030 <= _1887;
        else
            _7030 <= _254;
    end
    assign _7053 = _417[1:1];
    assign _7054 = ~ _7053;
    assign _7049 = _1945[4:0];
    assign _7051 = _7049 == _3452;
    assign _7046 = _1945[5:5];
    assign _7048 = _7046 == _3994;
    assign _7052 = _7048 & _7051;
    assign _7055 = _7052 & _7054;
    assign _7056 = _7055 ? _1862 : _7045;
    assign _7057 = _5245 ? _7056 : _7045;
    assign _255 = _7057;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7045 <= _1887;
        else
            _7045 <= _255;
    end
    assign _7067 = { _7045,
                     _7030,
                     _7015,
                     _7000 };
    assign _7064 = g_crc[31:31];
    assign _7065 = _6929 ^ _7064;
    assign _7068 = _7065 ? _7067 : _1851;
    assign _7061 = g_crc[30:0];
    assign _7063 = { _7061,
                     _1650 };
    assign _7069 = _7063 ^ _7068;
    assign _7058 = g_crc[30:0];
    assign _7060 = { _7058,
                     _1650 };
    assign _7070 = g_data_left_0 ? _7069 : _7060;
    assign _7071 = _2819 ? g_crc : _7070;
    assign _7072 = _2916 ? _7071 : g_crc;
    assign _7073 = _2908 ? _7072 : g_crc;
    assign _7104 = _2806 ? _7103 : _7073;
    assign _7106 = _2873 ? _7105 : _7104;
    assign _7108 = _3813 ? _1851 : _7106;
    assign _256 = _7108;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc <= _1851;
        else
            g_crc <= _256;
    end
    assign _6426 = g_crc[31:31];
    assign _6428 = _6426 ^ _6427;
    assign _6928 = g_data_left_0 ? _6927 : _6428;
    assign _6929 = _2819 ? _5118 : _6928;
    always @* begin
        case (_2623)
        0:
            _7121 = _6929;
        1:
            _7121 = _7119;
        2:
            _7121 = _7120;
        default:
            _7121 = _6929;
        endcase
    end
    assign _7122 = _2916 ? _7121 : _3994;
    assign _7123 = _2908 ? _7122 : f_lane1_out;
    assign _2802 = f_strobes[7:7];
    assign _2801 = f_strobes[6:6];
    assign _2800 = f_strobes[5:5];
    assign _2799 = f_strobes[4:4];
    assign _2798 = f_strobes[3:3];
    assign _2797 = f_strobes[2:2];
    assign _2796 = f_strobes[1:1];
    assign _2795 = f_strobes[0:0];
    assign _2794 = _2596[6:4];
    always @* begin
        case (_2794)
        0:
            f_samp1 = _2795;
        1:
            f_samp1 = _2796;
        2:
            f_samp1 = _2797;
        3:
            f_samp1 = _2798;
        4:
            f_samp1 = _2799;
        5:
            f_samp1 = _2800;
        6:
            f_samp1 = _2801;
        default:
            f_samp1 = _2802;
        endcase
    end
    assign _2791 = ~ _2785;
    assign _2792 = _2788 & _2791;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2788 <= _1650;
        else
            _2788 <= _2785;
    end
    assign _2789 = ~ _2788;
    assign _2781 = _542[7:7];
    assign _2780 = _542[6:6];
    assign _2779 = _542[5:5];
    assign _2778 = _542[4:4];
    assign _2777 = _542[3:3];
    assign _2776 = _542[2:2];
    assign _2775 = _542[1:1];
    assign _2774 = _542[0:0];
    assign _2773 = _2602[2:0];
    always @* begin
        case (_2773)
        0:
            _2782 = _2774;
        1:
            _2782 = _2775;
        2:
            _2782 = _2776;
        3:
            _2782 = _2777;
        4:
            _2782 = _2778;
        5:
            _2782 = _2779;
        6:
            _2782 = _2780;
        default:
            _2782 = _2781;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2785 <= _1650;
        else
            _2785 <= _2782;
    end
    assign _2790 = _2785 & _2789;
    assign _2772 = _2053[2:2];
    assign _2793 = _2772 ? _2792 : _2790;
    assign _2804 = _2598 ? f_samp1 : _2793;
    assign _2903 = g_ph_0 == _1779;
    assign _2900 = ~ _2747;
    assign _2899 = ~ _2741;
    assign _2901 = _2899 & _2900;
    assign _2904 = _2901 & _2903;
    assign _2905 = _2635 ? vdd : _2904;
    assign _2898 = ~ _2631;
    assign _2906 = _2898 & _2905;
    assign _2907 = _2599 ? _2804 : _2906;
    assign _7115 = ~ _2907;
    assign _7112 = _2623 == _1879;
    assign _7109 = ~ _2054;
    assign _7110 = _2064 & _7109;
    assign _7113 = _7110 & _7112;
    assign _7114 = _7113 & _2805;
    assign _7116 = _7114 & _7115;
    assign _7124 = _7116 ? _6901 : _7123;
    assign _7126 = _3795 ? _3994 : _7124;
    assign _7128 = _2887 ? _3994 : _7126;
    assign _7130 = _2873 ? _3994 : _7128;
    assign _7132 = _3813 ? _3994 : _7130;
    assign _257 = _7132;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _257;
    end
    assign _3793 = _2615 == f_lane1_out;
    assign _3794 = ~ _3793;
    assign _3789 = _2623 == _1879;
    assign _3790 = ~ _3789;
    assign _3786 = ~ _2593;
    assign _3784 = _2053[6:6];
    assign _3782 = ~ _2054;
    assign _3783 = _2064 & _3782;
    assign _3785 = _3783 & _3784;
    assign _3787 = _3785 & _3786;
    assign _3791 = _3787 & _3790;
    assign _3792 = _3791 & _2805;
    assign _3795 = _3792 & _3794;
    assign _3796 = _3795 | _2887;
    assign _3797 = _3796 | _2873;
    assign _3814 = _3797 | _3813;
    assign _7135 = _3814 ? _1650 : _7133;
    assign _258 = _7135;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ck_slot <= _1650;
        else
            g_ck_slot <= _258;
    end
    assign _3818 = ~ _2593;
    assign _3816 = _2596[0:0];
    assign _3815 = ~ _2054;
    assign _3817 = _3815 & _3816;
    assign _3819 = _3817 & _3818;
    assign _3821 = _3819 & _2064;
    assign _3825 = _3821 & g_ck_slot;
    assign _3826 = _3825 & _2805;
    assign f_strobe1 = _3826 & _3827;
    assign _3881 = ~ _2550;
    assign _2409 = _2403 == _1779;
    assign _2406 = _2322 == _2403;
    assign _2397 = _2283[15:2];
    assign _2398 = { _3600,
                     _2397 };
    assign _2394 = _2283[15:1];
    assign _2395 = { _1650,
                     _2394 };
    assign _2399 = _2395 + _2398;
    assign _2391 = _2283[15:1];
    assign _2392 = { _1650,
                     _2391 };
    assign _2389 = _1982 & _2262;
    assign _2400 = _2389 ? _2399 : _2392;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2403 <= _1779;
        else
            _2403 <= _2400;
    end
    assign _2404 = g_ph == _2403;
    assign _2388 = ~ _2387;
    assign _2405 = _2388 & _2404;
    assign _2407 = _2381 ? _2406 : _2405;
    assign _2410 = _2272 ? _2409 : _2407;
    assign _2269 = ~ _2268;
    assign _2411 = _2269 & _2410;
    assign _2448 = _2236 ? _2447 : _2411;
    assign _3874 = _2551 & _3873;
    assign _7136 = _3874 ? _2559 : g_ck_slot_0;
    assign _3850 = _3849 | _2530;
    assign _3851 = _3850 | _2516;
    assign _3868 = _3851 | _3867;
    assign _7138 = _3868 ? _1650 : _7136;
    assign _259 = _7138;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ck_slot_0 <= _1650;
        else
            g_ck_slot_0 <= _259;
    end
    assign _3872 = ~ _2230;
    assign _3870 = _2233[0:0];
    assign _3869 = ~ _1982;
    assign _3871 = _3869 & _3870;
    assign _3873 = _3871 & _3872;
    assign _3875 = _3873 & _1992;
    assign _3879 = _3875 & g_ck_slot_0;
    assign _3880 = _3879 & _2448;
    assign f_strobe0 = _3880 & _3881;
    assign _7139 = f_strobe0 | f_strobe1;
    assign _260 = _7139;
    assign _7193 = f_strobes[6:0];
    assign _7194 = { _7193,
                     _260 };
    assign _7187 = f_lane_cmd == _5217;
    assign _7182 = _975[3:3];
    assign _7183 = _7182 ^ f_slot;
    assign _7184 = _524 & _7183;
    assign _7185 = ~ _7184;
    assign _7188 = _7185 & _7187;
    assign _7189 = _7188 & _2054;
    assign _7190 = _7189 & _2597;
    assign _7178 = f_lane_cmd == _4027;
    assign _7173 = _975[2:2];
    assign _7174 = _7173 ^ f_slot;
    assign _7175 = _524 & _7174;
    assign _7176 = ~ _7175;
    assign _7179 = _7176 & _7178;
    assign _7180 = _7179 & _1982;
    assign _7181 = _7180 & _2234;
    assign _7191 = _7181 | _7190;
    assign _7164 = _975[3:3];
    assign _7165 = _7164 ^ f_slot;
    assign _7166 = _524 & _7165;
    assign _7167 = ~ _7166;
    assign _7168 = ~ _7167;
    assign _7169 = _3694 | _7168;
    assign _7170 = _3693 & _7169;
    assign _7161 = f_lane_cmd == _3958;
    assign _7156 = _975[3:3];
    assign _7157 = _7156 ^ f_slot;
    assign _7158 = _524 & _7157;
    assign _7159 = ~ _7158;
    assign _7162 = _7159 & _7161;
    assign _7163 = _7162 | _3689;
    assign _7171 = _7163 | _7170;
    assign _7148 = _975[2:2];
    assign _7149 = _7148 ^ f_slot;
    assign _7150 = _524 & _7149;
    assign _7151 = ~ _7150;
    assign _7152 = ~ _7151;
    assign _7153 = _3694 | _7152;
    assign _7154 = _3693 & _7153;
    assign _7145 = f_lane_cmd == _3958;
    assign _7140 = _975[2:2];
    assign _7141 = _7140 ^ f_slot;
    assign _7142 = _524 & _7141;
    assign _7143 = ~ _7142;
    assign _7146 = _7143 & _7145;
    assign _7147 = _7146 | _3689;
    assign _7155 = _7147 | _7154;
    assign _7172 = _7155 | _7171;
    assign _7192 = _7172 | _7191;
    assign _261 = _7192;
    assign _7196 = _261 ? _1887 : _7194;
    assign _262 = _7196;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_strobes <= _1887;
        else
            f_strobes <= _262;
    end
    assign _2438 = f_strobes[0:0];
    assign _2434 = _2233[6:4];
    always @* begin
        case (_2434)
        0:
            f_samp0 = _2438;
        1:
            f_samp0 = _2439;
        2:
            f_samp0 = _2440;
        3:
            f_samp0 = _2441;
        4:
            f_samp0 = _2442;
        5:
            f_samp0 = _2443;
        6:
            f_samp0 = _2444;
        default:
            f_samp0 = _2445;
        endcase
    end
    assign _2431 = ~ _2425;
    assign _2432 = _2428 & _2431;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2428 <= _1650;
        else
            _2428 <= _2425;
    end
    assign _2429 = ~ _2428;
    assign _2421 = _542[7:7];
    assign _2420 = _542[6:6];
    assign _2419 = _542[5:5];
    assign _2418 = _542[4:4];
    assign _2417 = _542[3:3];
    assign _2416 = _542[2:2];
    assign _2415 = _542[1:1];
    assign _2414 = _542[0:0];
    assign _2413 = _2239[2:0];
    always @* begin
        case (_2413)
        0:
            _2422 = _2414;
        1:
            _2422 = _2415;
        2:
            _2422 = _2416;
        3:
            _2422 = _2417;
        4:
            _2422 = _2418;
        5:
            _2422 = _2419;
        6:
            _2422 = _2420;
        default:
            _2422 = _2421;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2425 <= _1650;
        else
            _2425 <= _2422;
    end
    assign _2430 = _2425 & _2429;
    assign _2412 = _1981[2:2];
    assign _2433 = _2412 ? _2432 : _2430;
    assign _2447 = _2235 ? f_samp0 : _2433;
    assign _2546 = g_ph == _1779;
    assign _2543 = ~ _2387;
    assign _2542 = ~ _2381;
    assign _2544 = _2542 & _2543;
    assign _2547 = _2544 & _2546;
    assign _2548 = _2272 ? vdd : _2547;
    assign _8249 = ~ _2361;
    assign _8247 = ~ _5060;
    assign _8245 = ~ _2236;
    assign _8246 = _2262 & _8245;
    assign _8248 = _8246 & _8247;
    assign _8250 = _8248 & _8249;
    assign _8243 = ~ _6501;
    assign _8244 = g_hunt & _8243;
    assign _8251 = _8244 & _8250;
    assign _8252 = _2463 ? _8251 : _8242;
    assign _5078 = _5071 == _5077;
    assign _5079 = ~ _5078;
    assign _2460 = _2452[4:2];
    assign _8222 = g_run + _4027;
    assign _8223 = _5071 ? _8222 : _1658;
    assign _8218 = g_run + _4027;
    assign _8214 = _5071 == g_last_0;
    assign _8212 = g_run == _1658;
    assign _8213 = ~ _8212;
    assign _8215 = _8213 & _8214;
    assign _8219 = _8215 ? _8218 : _4027;
    assign _8210 = _2453 == _1879;
    assign _8224 = _8210 ? _8223 : _8219;
    assign _8225 = _5080 ? _8208 : _8224;
    assign _8204 = g_run + _4027;
    assign _8205 = _6872 ? _8204 : _1658;
    assign _8200 = g_run + _4027;
    assign _7199 = _5080 ? _7198 : _5071;
    assign _7197 = _2559 ? _6872 : g_last_0;
    assign _7198 = _2551 ? _7197 : g_last_0;
    assign _7200 = _2449 ? _7199 : _7198;
    assign _7202 = _2516 ? _3994 : _7200;
    assign _263 = _7202;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_last_0 <= vdd;
        else
            g_last_0 <= _263;
    end
    assign _5076 = ~ g_last_0;
    assign _5073 = _2453 == _1878;
    assign _5077 = _5073 ? _5076 : gnd;
    assign _6869 = _6861[7:7];
    assign _6868 = _6861[6:6];
    assign _6867 = _6861[5:5];
    assign _6866 = _6861[4:4];
    assign _6865 = _6861[3:3];
    assign _6864 = _6861[2:2];
    assign _6863 = _6861[1:1];
    assign _6859 = _6851[7:7];
    assign _6858 = _6851[6:6];
    assign _6857 = _6851[5:5];
    assign _6856 = _6851[4:4];
    assign _6855 = _6851[3:3];
    assign _6854 = _6851[2:2];
    assign _6853 = _6851[1:1];
    assign _7234 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7236 = _7233 ? _1650 : _7234;
    assign _7238 = _7226 ? _1650 : _7236;
    assign _264 = _7238;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2002 <= _1650;
        else
            _2002 <= _264;
    end
    assign _7242 = _2002 ? _3356 : _7241;
    assign _265 = _7242;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7241 <= _1887;
        else
            _7241 <= _265;
    end
    assign _266 = _7241;
    assign _6127 = _5939 == _3572;
    assign _6128 = _5936 & _6127;
    assign _6125 = 9'b000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6129 <= _6125;
        else
            if (_6128)
                _6129 <= _5929;
    end
    assign _6121 = _5939 == _3566;
    assign _6122 = _5936 & _6121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6123 <= _6125;
        else
            if (_6122)
                _6123 <= _5929;
    end
    assign _6115 = _5939 == _3560;
    assign _6116 = _5936 & _6115;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6117 <= _6125;
        else
            if (_6116)
                _6117 <= _5929;
    end
    assign _6109 = _5939 == _3554;
    assign _6110 = _5936 & _6109;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6111 <= _6125;
        else
            if (_6110)
                _6111 <= _5929;
    end
    assign _6103 = _5939 == _3548;
    assign _6104 = _5936 & _6103;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6105 <= _6125;
        else
            if (_6104)
                _6105 <= _5929;
    end
    assign _6097 = _5939 == _3542;
    assign _6098 = _5936 & _6097;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6099 <= _6125;
        else
            if (_6098)
                _6099 <= _5929;
    end
    assign _6091 = _5939 == _3536;
    assign _6092 = _5936 & _6091;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6093 <= _6125;
        else
            if (_6092)
                _6093 <= _5929;
    end
    assign _6085 = _5939 == _3530;
    assign _6086 = _5936 & _6085;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6087 <= _6125;
        else
            if (_6086)
                _6087 <= _5929;
    end
    assign _6079 = _5939 == _3524;
    assign _6080 = _5936 & _6079;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6081 <= _6125;
        else
            if (_6080)
                _6081 <= _5929;
    end
    assign _6073 = _5939 == _3518;
    assign _6074 = _5936 & _6073;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6075 <= _6125;
        else
            if (_6074)
                _6075 <= _5929;
    end
    assign _6067 = _5939 == _3512;
    assign _6068 = _5936 & _6067;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6069 <= _6125;
        else
            if (_6068)
                _6069 <= _5929;
    end
    assign _6061 = _5939 == _3506;
    assign _6062 = _5936 & _6061;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6063 <= _6125;
        else
            if (_6062)
                _6063 <= _5929;
    end
    assign _6055 = _5939 == _3500;
    assign _6056 = _5936 & _6055;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6057 <= _6125;
        else
            if (_6056)
                _6057 <= _5929;
    end
    assign _6049 = _5939 == _3494;
    assign _6050 = _5936 & _6049;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6051 <= _6125;
        else
            if (_6050)
                _6051 <= _5929;
    end
    assign _6043 = _5939 == _3488;
    assign _6044 = _5936 & _6043;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6045 <= _6125;
        else
            if (_6044)
                _6045 <= _5929;
    end
    assign _6037 = _5939 == _3482;
    assign _6038 = _5936 & _6037;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6039 <= _6125;
        else
            if (_6038)
                _6039 <= _5929;
    end
    assign _6031 = _5939 == _3476;
    assign _6032 = _5936 & _6031;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6033 <= _6125;
        else
            if (_6032)
                _6033 <= _5929;
    end
    assign _6025 = _5939 == _3470;
    assign _6026 = _5936 & _6025;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6027 <= _6125;
        else
            if (_6026)
                _6027 <= _5929;
    end
    assign _6019 = _5939 == _3464;
    assign _6020 = _5936 & _6019;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6021 <= _6125;
        else
            if (_6020)
                _6021 <= _5929;
    end
    assign _6013 = _5939 == _3458;
    assign _6014 = _5936 & _6013;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6015 <= _6125;
        else
            if (_6014)
                _6015 <= _5929;
    end
    assign _6007 = _5939 == _3452;
    assign _6008 = _5936 & _6007;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6009 <= _6125;
        else
            if (_6008)
                _6009 <= _5929;
    end
    assign _6001 = _5939 == _3446;
    assign _6002 = _5936 & _6001;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6003 <= _6125;
        else
            if (_6002)
                _6003 <= _5929;
    end
    assign _5995 = _5939 == _3440;
    assign _5996 = _5936 & _5995;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5997 <= _6125;
        else
            if (_5996)
                _5997 <= _5929;
    end
    assign _5989 = _5939 == _3434;
    assign _5990 = _5936 & _5989;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5991 <= _6125;
        else
            if (_5990)
                _5991 <= _5929;
    end
    assign _5983 = _5939 == _3428;
    assign _5984 = _5936 & _5983;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5985 <= _6125;
        else
            if (_5984)
                _5985 <= _5929;
    end
    assign _5977 = _5939 == _3422;
    assign _5978 = _5936 & _5977;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5979 <= _6125;
        else
            if (_5978)
                _5979 <= _5929;
    end
    assign _5971 = _5939 == _3416;
    assign _5972 = _5936 & _5971;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5973 <= _6125;
        else
            if (_5972)
                _5973 <= _5929;
    end
    assign _5965 = _5939 == _3410;
    assign _5966 = _5936 & _5965;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5967 <= _6125;
        else
            if (_5966)
                _5967 <= _5929;
    end
    assign _5959 = _5939 == _3404;
    assign _5960 = _5936 & _5959;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5961 <= _6125;
        else
            if (_5960)
                _5961 <= _5929;
    end
    assign _5953 = _5939 == _3398;
    assign _5954 = _5936 & _5953;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5955 <= _6125;
        else
            if (_5954)
                _5955 <= _5929;
    end
    assign _5947 = _5939 == _3392;
    assign _5948 = _5936 & _5947;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5949 <= _6125;
        else
            if (_5948)
                _5949 <= _5929;
    end
    assign _7244 = _5939 + _3392;
    assign _7245 = _5936 ? _7244 : _5939;
    assign _267 = _7245;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5939 <= _3386;
        else
            _5939 <= _267;
    end
    assign _5941 = _5939 == _3386;
    assign _5942 = _5936 & _5941;
    assign _7253 = _7252 ? g_byte : _7250;
    assign _7251 = _7247 ? g_byte : _7250;
    assign _7254 = _4796 ? _7253 : _7251;
    assign _268 = _7254;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7250 <= _1887;
        else
            _7250 <= _268;
    end
    assign _7456 = g_byte[7:1];
    assign _7457 = { _5112,
                     _7456 };
    assign _7454 = g_byte[6:0];
    assign _7455 = { _7454,
                     _5112 };
    assign _6902 = _2053[5:5];
    assign _7458 = _6902 ? _7457 : _7455;
    assign _7459 = _2860 ? _7458 : _7453;
    assign _7460 = _2847 ? _7459 : _7453;
    assign _7461 = _2820 ? _7460 : _7453;
    assign _7462 = _5121 ? _7453 : _7461;
    assign _3355 = _481[127:120];
    assign _3354 = _481[119:112];
    assign _3353 = _481[111:104];
    assign _3352 = _481[103:96];
    assign _3351 = _481[95:88];
    assign _3350 = _481[87:80];
    assign _3349 = _481[79:72];
    assign _3348 = _481[71:64];
    assign _3347 = _481[63:56];
    assign _3346 = _481[55:48];
    assign _3345 = _481[47:40];
    assign _3344 = _481[39:32];
    assign _3343 = _481[31:24];
    assign _3342 = _481[23:16];
    assign _3341 = _481[15:8];
    assign _3340 = _481[7:0];
    assign _2173 = f_pkt_addr0[11:0];
    assign _7255 = f_pkt_addr0[11:0];
    assign _7256 = f_pkt_acc0 ? _7255 : f_pkt_wa0;
    assign _269 = _7256;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wa0 <= _1894;
        else
            f_pkt_wa0 <= _269;
    end
    assign _2174 = f_pkt_tx_req0 ? _2173 : f_pkt_wa0;
    assign _2167 = f_pkt_addr1[11:0];
    assign _7257 = f_pkt_addr1[11:0];
    assign _7258 = f_pkt_acc1 ? _7257 : f_pkt_wa1;
    assign _270 = _7258;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wa1 <= _1894;
        else
            f_pkt_wa1 <= _270;
    end
    assign _2168 = f_pkt_tx_req1 ? _2167 : f_pkt_wa1;
    assign _7259 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _271 = _7259;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_wa <= _1894;
        else
            f_tb_wa <= _271;
    end
    assign _2162 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3012 = ~ f_sweeping;
    assign _7284 = 12'b000000000001;
    assign _7285 = _7269 + _7284;
    assign _7286 = _7283 ? _7285 : _7274;
    assign _7287 = _5139 ? _7286 : _7274;
    assign _7273 = _7271 + _7284;
    assign _7274 = _7266 ? _7273 : _7269;
    assign _7288 = _5134 ? _7287 : _7274;
    assign _272 = _7288;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7269 <= _1894;
        else
            _7269 <= _272;
    end
    assign _7292 = _7283 ? _7269 : _7291;
    assign _7293 = _5139 ? _7292 : _7291;
    assign _7270 = _1945[11:8];
    assign _7271 = { _7270,
                     _1862 };
    assign _7289 = _1945[11:0];
    assign _7290 = _2991 ? _7289 : _3004;
    assign _7291 = _7266 ? _7271 : _7290;
    assign _7294 = _5134 ? _7293 : _7291;
    assign _273 = _7294;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3004 <= _1894;
        else
            _3004 <= _273;
    end
    assign _3005 = { gnd,
                     _3004 };
    assign _3006 = _3005 < _2032;
    assign _3007 = _3001 & _3006;
    assign _7300 = _7283 ? _1650 : _7298;
    assign _7301 = _5139 ? _7300 : _7298;
    assign _7296 = _2991 ? _3994 : _3001;
    assign _7298 = _7266 ? _1650 : _7296;
    assign _7302 = _5134 ? _7301 : _7298;
    assign _274 = _7302;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3001 <= _1650;
        else
            _3001 <= _274;
    end
    assign _7303 = _3013 ? _3001 : _3040;
    assign _275 = _7303;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3040 <= _1650;
        else
            _3040 <= _275;
    end
    assign _7304 = ~ _3040;
    assign _7305 = f_pkt_gh & _7304;
    assign _276 = _7305;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3333 <= _1650;
        else
            _3333 <= _276;
    end
    assign _3032 = ~ f_tb_rv;
    assign _3030 = ~ f_tb_wv;
    assign _3031 = _2981 & _3030;
    assign _3033 = _3031 & _3032;
    assign f_pkt_gh = _3033 & f_pkt_host_v;
    assign _7308 = f_pkt_gh ? _1650 : f_pkt_host_v;
    assign _7310 = _3013 ? _3994 : _7308;
    assign _7312 = f_spec_we ? _1650 : _7310;
    assign _277 = _7312;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_host_v <= _1650;
        else
            f_pkt_host_v <= _277;
    end
    assign _7313 = f_pkt_host_v | _3333;
    assign _278 = _7313;
    assign _3008 = _278 | _3007;
    assign _3009 = _2998 & _3008;
    assign _3010 = ~ _3009;
    assign _7317 = _1838 ? _1650 : _7315;
    assign _7318 = _5139 ? _7317 : _7315;
    assign _7315 = _7266 ? _3994 : _7281;
    assign _7319 = _5134 ? _7318 : _7315;
    assign _279 = _7319;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7281 <= _1650;
        else
            _7281 <= _279;
    end
    assign _7282 = ~ _7281;
    assign _7277 = _1846 == _4020;
    assign _7275 = _1838 & _1843;
    assign _7278 = _7275 & _7277;
    assign _7283 = _7278 & _7282;
    assign _7326 = _7283 ? _3994 : _7324;
    assign _7327 = _5139 ? _7326 : _7324;
    assign _2990 = _1846 == _4020;
    assign _2991 = _1845 & _2990;
    assign _7322 = _2991 ? _3994 : _1650;
    assign _7265 = _1846 == _4020;
    assign _7261 = _1836 == _1879;
    assign _7262 = _1833 & _7261;
    assign _7263 = _7262 & _1843;
    assign _7266 = _7263 & _7265;
    assign _7324 = _7266 ? _3994 : _7322;
    assign _7328 = _5134 ? _7327 : _7324;
    assign _280 = _7328;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2998 <= _1650;
        else
            _2998 <= _280;
    end
    assign _3011 = _2998 & _3010;
    assign _3013 = _3011 & _3012;
    assign _7329 = _3013 ? _3004 : _2120;
    assign _281 = _7329;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2120 <= _1894;
        else
            _2120 <= _281;
    end
    assign _3046 = ~ f_tb_wv;
    assign _3047 = _2981 & _3046;
    assign f_tb_rd = _3047 & f_tb_rv;
    assign _7331 = f_tb_rd ? _1650 : f_tb_rv;
    assign _7333 = _6753 ? _3994 : _7331;
    assign _6763 = f_stop_me | _468;
    assign _6764 = _2966 & _6763;
    assign _7335 = _6764 ? _1650 : _7333;
    assign _7336 = _5423 ? _2946 : _7335;
    assign _282 = _7336;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_rv <= _1650;
        else
            f_tb_rv <= _282;
    end
    assign _7440 = f_tb_wr ? _1650 : f_tb_wv;
    assign _2100 = f_pkt_addr1 < _2032;
    assign _2101 = ~ _2100;
    assign _2095 = { gnd,
                     _2079 };
    assign _7344 = _417[1:1];
    assign _7345 = ~ _7344;
    assign _7340 = _1945[4:0];
    assign _7342 = _7340 == _3530;
    assign _7337 = _1945[5:5];
    assign _7339 = _7337 == _3994;
    assign _7343 = _7339 & _7342;
    assign _7346 = _7343 & _7345;
    assign _7347 = _7346 ? _1862 : _2092;
    assign _7348 = _5245 ? _7347 : _2092;
    assign _283 = _7348;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2092 <= _1887;
        else
            _2092 <= _283;
    end
    assign _7356 = _417[1:1];
    assign _7357 = ~ _7356;
    assign _7352 = _1945[4:0];
    assign _7354 = _7352 == _3536;
    assign _7349 = _1945[5:5];
    assign _7351 = _7349 == _3994;
    assign _7355 = _7351 & _7354;
    assign _7358 = _7355 & _7357;
    assign _7359 = _7358 ? _1862 : _2088;
    assign _7360 = _5245 ? _7359 : _2088;
    assign _284 = _7360;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2088 <= _1887;
        else
            _2088 <= _284;
    end
    assign _2089 = _2088[3:0];
    assign _2093 = { _2089,
                     _2092 };
    assign _2094 = { gnd,
                     _2093 };
    assign f_pkt_addr1 = _2094 + _2095;
    assign _2097 = f_pkt_addr1[12:12];
    assign _2098 = ~ _2097;
    assign _7368 = _417[1:1];
    assign _7369 = ~ _7368;
    assign _7364 = _1945[4:0];
    assign _7366 = _7364 == _3542;
    assign _7361 = _1945[5:5];
    assign _7363 = _7361 == _3994;
    assign _7367 = _7363 & _7366;
    assign _7370 = _7367 & _7369;
    assign _7371 = _7370 ? _1862 : _2083;
    assign _7372 = _5245 ? _7371 : _2083;
    assign _285 = _7372;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2083 <= _1887;
        else
            _2083 <= _285;
    end
    assign _2080 = _2049[3:0];
    assign _2084 = { _2080,
                     _2083 };
    assign _7391 = _2079 + _7284;
    assign _7388 = _2079 + _7284;
    assign _7386 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7389 = _7386 ? _7388 : _2079;
    assign _2104 = _2050 & _2054;
    assign _2108 = _2104 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2108;
    assign _7374 = f_pkt_wr1 ? _1650 : f_pkt_wv1;
    assign _7376 = f_pkt_acc1 ? _3994 : _7374;
    assign _7378 = f_spec_we ? _1650 : _7376;
    assign _286 = _7378;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wv1 <= _1650;
        else
            f_pkt_wv1 <= _286;
    end
    assign _2937 = ~ f_pkt_wv1;
    assign _2939 = _2937 | f_pkt_wr1;
    assign _2935 = _2050 & _2054;
    assign f_pkt_push1 = _2934 & _2935;
    assign _2940 = f_pkt_push1 & _2939;
    assign f_pkt_acc1 = _2940 & _2102;
    assign _7392 = f_pkt_acc1 ? _7391 : _7389;
    assign _7394 = _7385 ? _1894 : _7392;
    assign _287 = _7394;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2079 <= _1894;
        else
            _2079 <= _287;
    end
    assign _2085 = _2079 < _2084;
    assign _2099 = _2085 & _2098;
    assign _2102 = _2099 & _2101;
    assign _2075 = ~ _2074;
    assign _2070 = ~ _2069;
    assign _7420 = _7385 ? _3994 : _2059;
    assign _7422 = _7418 ? _1650 : _7420;
    assign _288 = _7422;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2059 <= _1650;
        else
            _2059 <= _288;
    end
    assign _2055 = ~ _2054;
    assign _2056 = _2050 & _2055;
    assign _2060 = _2056 & _2059;
    assign _2066 = _2060 & _2065;
    assign _2071 = _2066 & _2070;
    assign _2076 = _2071 & _2075;
    assign f_pkt_tx_req1 = _2076 & _2102;
    assign _2979 = f_pkt_tx_req1 | _2108;
    assign _2980 = ~ _2979;
    assign _2976 = f_pkt_tx_req0 | _2041;
    assign _2977 = ~ _2976;
    assign _2978 = _1974 & _2977;
    assign _2981 = _2978 & _2980;
    assign f_tb_wr = _2981 & f_tb_wv;
    assign _2975 = ~ f_tb_wv;
    assign _2983 = _2975 | f_tb_wr;
    assign _2152 = _2132 < _6570;
    assign _2153 = ~ _2152;
    assign _2148 = 4'b0110;
    assign _2149 = _2132 < _2148;
    assign _2150 = ~ _2149;
    assign _2145 = 4'b0111;
    assign _2146 = _2132 < _2145;
    assign _2147 = ~ _2146;
    assign _2142 = 4'b1000;
    assign _2143 = _2132 < _2142;
    assign _2144 = ~ _2143;
    assign _2139 = 4'b1001;
    assign _2140 = _2132 < _2139;
    assign _2141 = ~ _2140;
    assign _2136 = 4'b1010;
    assign _2137 = _2132 < _2136;
    assign _2138 = ~ _2137;
    assign _2133 = 4'b1011;
    assign _2132 = _2131[3:0];
    assign _2134 = _2132 < _2133;
    assign _2135 = ~ _2134;
    assign _2155 = { _2135,
                     _2138,
                     _2141,
                     _2144,
                     _2147,
                     _2150,
                     _2153,
                     _4003 };
    assign _2127 = 11'b00000000000;
    assign _7425 = f_tb_ptr[2:0];
    assign _7426 = { _7425,
                     f_rx_sr };
    assign _7423 = 11'b00000000001;
    assign _7424 = f_tb_ptr + _7423;
    assign _7427 = f_tb_addr ? _7426 : _7424;
    assign _7429 = f_tb_home ? _2127 : _7427;
    assign _5552 = f_w_rx_pin[1:0];
    assign _5554 = _5552 == _1879;
    assign f_tb_addr = _4944 & _5554;
    assign _5548 = f_w_rx_pin[1:0];
    assign _5550 = _5548 == _1878;
    assign f_tb_home = _4944 & _5550;
    assign _5556 = f_tb_home | f_tb_addr;
    assign _5557 = _5556 | f_tb_load;
    assign _5558 = _5557 | f_tb_store;
    assign _6753 = _5558 & _2966;
    assign _7430 = _6753 ? _7429 : f_tb_ptr;
    assign _5423 = f_start_ok & _2966;
    assign _7432 = _5423 ? _2127 : _7430;
    assign _289 = _7432;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_ptr <= _2127;
        else
            f_tb_ptr <= _289;
    end
    assign _2156 = f_tb_ptr & _2155;
    assign _2157 = { gnd,
                     _2156 };
    assign _7436 = ~ _496;
    assign _7434 = _1945 == _5274;
    assign _7435 = _3933 & _7434;
    assign _7437 = _7435 & _7436;
    assign _7438 = _7437 ? _1862 : _2123;
    assign _290 = _7438;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2123 <= _1887;
        else
            _2123 <= _290;
    end
    assign _2125 = { _2123,
                     _3947 };
    assign f_tb_addr_now = _2125 | _2157;
    assign _2971 = { gnd,
                     f_tb_addr_now };
    assign _2972 = _2971 < _2032;
    assign _2973 = ~ _2972;
    assign _2968 = _2131[4:4];
    assign _2969 = ~ _2968;
    assign _2963 = _975[4:4];
    assign _2964 = _2963 ^ f_slot;
    assign _2965 = _524 & _2964;
    assign _2966 = ~ _2965;
    assign _2967 = f_tb_store & _2966;
    assign _2970 = _2967 & _2969;
    assign _2974 = _2970 & _2973;
    assign f_tb_acc = _2974 & _2983;
    assign _7442 = f_tb_acc ? _3994 : _7440;
    assign _7444 = f_spec_we ? _1650 : _7442;
    assign _291 = _7444;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_wv <= _1650;
        else
            f_tb_wv <= _291;
    end
    assign _2117 = f_tb_wv | f_tb_rv;
    assign _2163 = _2117 ? _2162 : _2120;
    assign _2169 = f_pkt_g1 ? _2168 : _2163;
    assign _2175 = f_pkt_g0 ? _2174 : _2169;
    assign _7445 = _2175[3:0];
    assign _292 = _7445;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3339 <= _3947;
        else
            _3339 <= _292;
    end
    always @* begin
        case (_3339)
        0:
            _3356 = _3340;
        1:
            _3356 = _3341;
        2:
            _3356 = _3342;
        3:
            _3356 = _3343;
        4:
            _3356 = _3344;
        5:
            _3356 = _3345;
        6:
            _3356 = _3346;
        7:
            _3356 = _3347;
        8:
            _3356 = _3348;
        9:
            _3356 = _3349;
        10:
            _3356 = _3350;
        11:
            _3356 = _3351;
        12:
            _3356 = _3352;
        13:
            _3356 = _3353;
        14:
            _3356 = _3354;
        default:
            _3356 = _3355;
        endcase
    end
    assign _7449 = _2074 ? _3356 : _7448;
    assign _293 = _7449;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7448 <= _1887;
        else
            _7448 <= _293;
    end
    assign _294 = _7448;
    assign _6903 = ~ _2054;
    assign _6904 = _2050 & _6903;
    assign _6905 = _6904 ? _294 : _6131;
    assign _6907 = _4993 ? _1885 : _6905;
    assign _6908 = _4981 ? _6907 : g_byte;
    assign _7450 = g_data_left_0 ? _6908 : g_byte;
    assign _7451 = _2819 ? g_byte : _7450;
    assign _7452 = _2916 ? _7451 : g_byte;
    assign _7453 = _2908 ? _7452 : g_byte;
    assign _7463 = _2806 ? _7462 : _7453;
    assign _295 = _7463;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_byte <= _1887;
        else
            g_byte <= _295;
    end
    assign _7634 = _4777 ? _7250 : g_byte;
    assign _7471 = _7470 ? f_eng_d : _7468;
    assign _7469 = _7465 ? f_eng_d : _7468;
    assign _7472 = _4855 ? _7471 : _7469;
    assign _7473 = _313 ? _7468 : _7472;
    assign _296 = _7473;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7468 <= _1887;
        else
            _7468 <= _296;
    end
    assign _5909 = f_rx_sr[0:0];
    assign _5911 = { _5909,
                     _1874 };
    assign _5907 = f_rx_sr[7:7];
    assign _5908 = { _1874,
                     _5907 };
    assign _5912 = f_rx_msb ? _5911 : _5908;
    assign _5902 = f_rx_sr[1:0];
    assign _5904 = { _5902,
                     _3301 };
    assign _5900 = f_rx_sr[7:6];
    assign _5901 = { _3301,
                     _5900 };
    assign _5905 = f_rx_msb ? _5904 : _5901;
    assign _5895 = f_rx_sr[2:0];
    assign _5897 = { _5895,
                     _3386 };
    assign _5893 = f_rx_sr[7:5];
    assign _5894 = { _3386,
                     _5893 };
    assign _5898 = f_rx_msb ? _5897 : _5894;
    assign _5888 = f_rx_sr[3:0];
    assign _5890 = { _5888,
                     _3947 };
    assign _5886 = f_rx_sr[7:4];
    assign _5887 = { _3947,
                     _5886 };
    assign _5891 = f_rx_msb ? _5890 : _5887;
    assign _5881 = f_rx_sr[4:0];
    assign _5883 = { _5881,
                     _1658 };
    assign _5879 = f_rx_sr[7:3];
    assign _5880 = { _1658,
                     _5879 };
    assign _5884 = f_rx_msb ? _5883 : _5880;
    assign _5874 = f_rx_sr[5:0];
    assign _5876 = { _5874,
                     _3600 };
    assign _5872 = f_rx_sr[7:2];
    assign _5873 = { _3600,
                     _5872 };
    assign _5877 = f_rx_msb ? _5876 : _5873;
    assign _5867 = f_rx_sr[6:0];
    assign _5869 = { _5867,
                     _1650 };
    assign _5865 = f_rx_sr[7:1];
    assign _5866 = { _1650,
                     _5865 };
    assign _5870 = f_rx_msb ? _5869 : _5866;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7488 <= _1650;
        else
            _7488 <= _7485;
    end
    assign _7477 = f_a_rx_op == _1879;
    assign _7479 = _7477 ? _3994 : f_rx_msb;
    assign _7475 = f_a_rx_op == _1878;
    assign _7481 = _7475 ? _1650 : _7479;
    assign _7482 = f_act_en ? _7481 : f_rx_msb;
    assign _297 = _7482;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7485 <= _1650;
        else
            _7485 <= _297;
    end
    assign _7489 = _524 ? _7488 : _7485;
    assign f_rx_msb = _7489;
    assign _5863 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5861 = f_rx_n[2:0];
    assign _5862 = _1658 - _5861;
    always @* begin
        case (_5862)
        0:
            _5913 = _5863;
        1:
            _5913 = _5870;
        2:
            _5913 = _5877;
        3:
            _5913 = _5884;
        4:
            _5913 = _5891;
        5:
            _5913 = _5898;
        6:
            _5913 = _5905;
        default:
            _5913 = _5912;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7517 <= _1887;
        else
            _7517 <= _7514;
    end
    assign _7507 = _6667[3:0];
    assign _7506 = f_rx_sr[3:0];
    assign _7508 = { _7506,
                     _7507 };
    assign _7504 = _6667[1:0];
    assign _7503 = f_rx_sr[5:0];
    assign _7505 = { _7503,
                     _7504 };
    assign _7501 = _6667[0:0];
    assign _7500 = f_rx_sr[6:0];
    assign _7502 = { _7500,
                     _7501 };
    always @* begin
        case (_6661)
        0:
            _7509 = _7502;
        1:
            _7509 = _7505;
        2:
            _7509 = _7508;
        default:
            _7509 = _6667;
        endcase
    end
    assign _7497 = f_rx_sr[7:4];
    assign _7496 = _6667[3:0];
    assign _7498 = { _7496,
                     _7497 };
    assign _7494 = f_rx_sr[7:2];
    assign _7493 = _6667[1:0];
    assign _7495 = { _7493,
                     _7494 };
    assign _7491 = f_rx_sr[7:1];
    always @* begin
        case (_6661)
        0:
            _6666 = _4770;
        1:
            _6666 = _3755;
        2:
            _6666 = _3756;
        default:
            _6666 = _1885;
        endcase
    end
    assign _6646 = _6644[7:4];
    assign _6647 = { _3947,
                     _6646 };
    assign _6642 = _6640[7:2];
    assign _6643 = { _3600,
                     _6642 };
    assign _6638 = _6636[7:1];
    assign _6639 = { _1650,
                     _6638 };
    assign _6632 = _572[2:2];
    assign _6633 = { _6632,
                     _6632 };
    assign _6634 = { _6633,
                     _6633 };
    assign _6635 = { _6634,
                     _6634 };
    assign _6636 = f_pins_s ^ _6635;
    assign _6631 = _6628[0:0];
    assign _6640 = _6631 ? _6639 : _6636;
    assign _6630 = _6628[1:1];
    assign _6644 = _6630 ? _6643 : _6640;
    assign _6629 = _6628[2:2];
    assign _6648 = _6629 ? _6647 : _6644;
    assign _6667 = _6648 & _6666;
    assign _7490 = _6667[0:0];
    assign _7492 = { _7490,
                     _7491 };
    always @* begin
        case (_6661)
        0:
            _7499 = _7492;
        1:
            _7499 = _7495;
        2:
            _7499 = _7498;
        default:
            _7499 = _6667;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _7510 = f_rx_sr;
        1:
            _7510 = _7499;
        2:
            _7510 = _7509;
        default:
            _7510 = f_rx_sr;
        endcase
    end
    assign _7511 = f_act_en ? _7510 : f_rx_sr;
    assign _299 = _7511;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7514 <= _1887;
        else
            _7514 <= _299;
    end
    assign _7518 = _524 ? _7517 : _7514;
    assign f_rx_sr = _7518;
    assign _5914 = f_partial ? _5913 : f_rx_sr;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_d <= _1887;
        else
            f_eng_d <= _5914;
    end
    assign _7470 = f_eng_wait & f_eng_push;
    assign _7624 = _7470 ? f_eng_wait : _1650;
    assign _7464 = ~ f_eng_wait;
    assign _7465 = _7464 & f_eng_push;
    assign _7622 = _7465 ? _3994 : f_eng_wait;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7611 <= _3947;
        else
            _7611 <= _7608;
    end
    assign _7600 = _7598[3:0];
    assign _6659 = _6655[4:3];
    assign _7528 = _1862[4:0];
    assign _7524 = _1945[3:0];
    assign _7526 = _7524 == _5416;
    assign _7521 = _1945[4:4];
    assign _7522 = ~ _7521;
    assign _7519 = _1945[5:5];
    assign _7520 = _3937 & _7519;
    assign _7523 = _7520 & _7522;
    assign _7527 = _7523 & _7526;
    assign _7529 = _7527 ? _7528 : _6655;
    assign _301 = _7529;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6655 <= _3386;
        else
            _6655 <= _301;
    end
    assign _6656 = _6655[2:0];
    assign _6628 = _6627[2:0];
    assign _6657 = _6628 == _6656;
    assign _6660 = _6657 ? _6659 : _3600;
    assign _6626 = _6618[39:35];
    assign _6625 = _6618[34:30];
    assign _6624 = _6618[29:25];
    assign _6623 = _6618[24:20];
    assign _6622 = _6618[19:15];
    assign _6621 = _6618[14:10];
    assign _6620 = _6618[9:5];
    assign _7540 = _1862[4:0];
    assign _7537 = _1945[2:0];
    assign _7539 = _7537 == _1658;
    assign _7541 = _7539 ? _7540 : _6617;
    assign _7542 = _7536 ? _7541 : _6617;
    assign _302 = _7542;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6617 <= _3386;
        else
            _6617 <= _302;
    end
    assign _7546 = _1862[4:0];
    assign _7543 = _1945[2:0];
    assign _7545 = _7543 == _4027;
    assign _7547 = _7545 ? _7546 : _6614;
    assign _7548 = _7536 ? _7547 : _6614;
    assign _303 = _7548;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6614 <= _3392;
        else
            _6614 <= _303;
    end
    assign _7552 = _1862[4:0];
    assign _7549 = _1945[2:0];
    assign _7551 = _7549 == _5050;
    assign _7553 = _7551 ? _7552 : _6611;
    assign _7554 = _7536 ? _7553 : _6611;
    assign _304 = _7554;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6611 <= _3398;
        else
            _6611 <= _304;
    end
    assign _7558 = _1862[4:0];
    assign _7555 = _1945[2:0];
    assign _7557 = _7555 == _5221;
    assign _7559 = _7557 ? _7558 : _6608;
    assign _7560 = _7536 ? _7559 : _6608;
    assign _305 = _7560;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6608 <= _3404;
        else
            _6608 <= _305;
    end
    assign _7564 = _1862[4:0];
    assign _7561 = _1945[2:0];
    assign _7563 = _7561 == _3958;
    assign _7565 = _7563 ? _7564 : _6605;
    assign _7566 = _7536 ? _7565 : _6605;
    assign _306 = _7566;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6605 <= _3410;
        else
            _6605 <= _306;
    end
    assign _7570 = _1862[4:0];
    assign _7567 = _1945[2:0];
    assign _7569 = _7567 == _5217;
    assign _7571 = _7569 ? _7570 : _6602;
    assign _7572 = _7536 ? _7571 : _6602;
    assign _307 = _7572;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6602 <= _3416;
        else
            _6602 <= _307;
    end
    assign _7576 = _1862[4:0];
    assign _7573 = _1945[2:0];
    assign _7575 = _7573 == _5216;
    assign _7577 = _7575 ? _7576 : _6599;
    assign _7578 = _7536 ? _7577 : _6599;
    assign _308 = _7578;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6599 <= _3422;
        else
            _6599 <= _308;
    end
    assign _7582 = _1862[4:0];
    assign _7579 = _1945[2:0];
    assign _7581 = _7579 == _4020;
    assign _7583 = _7581 ? _7582 : _6596;
    assign _7534 = _1945[3:3];
    assign _7535 = ~ _7534;
    assign _7532 = _1945[4:4];
    assign _7530 = _1945[5:5];
    assign _7531 = _3937 & _7530;
    assign _7533 = _7531 & _7532;
    assign _7536 = _7533 & _7535;
    assign _7584 = _7536 ? _7583 : _6596;
    assign _309 = _7584;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6596 <= _3428;
        else
            _6596 <= _309;
    end
    assign _6618 = { _6596,
                     _6599,
                     _6602,
                     _6605,
                     _6608,
                     _6611,
                     _6614,
                     _6617 };
    assign _6619 = _6618[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6627 = _6619;
        1:
            _6627 = _6620;
        2:
            _6627 = _6621;
        3:
            _6627 = _6622;
        4:
            _6627 = _6623;
        5:
            _6627 = _6624;
        6:
            _6627 = _6625;
        default:
            _6627 = _6626;
        endcase
    end
    assign _6649 = _6627[4:3];
    assign _6651 = _6649 == _3600;
    assign _6652 = ~ _6651;
    assign _6661 = _6652 ? _6649 : _6660;
    always @* begin
        case (_6661)
        0:
            _7597 = _3392;
        1:
            _7597 = _3398;
        2:
            _7597 = _3410;
        default:
            _7597 = _3434;
        endcase
    end
    assign _7592 = { gnd,
                     f_rx_n };
    assign _7598 = _7592 + _7597;
    assign _7599 = _3434 < _7598;
    assign _7602 = _7599 ? _2142 : _7600;
    assign _7588 = f_a_rx_op == _3618;
    assign _7590 = _7588 ? _3947 : f_rx_n;
    assign _7586 = f_a_rx_op == _1879;
    assign _7603 = _7586 ? _7602 : _7590;
    assign _7585 = f_a_rx_op == _1878;
    assign _7604 = _7585 ? _7602 : _7603;
    assign _7605 = f_act_en ? _7604 : f_rx_n;
    assign _310 = _7605;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7608 <= _3947;
        else
            _7608 <= _310;
    end
    assign _7612 = _524 ? _7611 : _7608;
    assign f_rx_n = _7612;
    assign _4841 = f_rx_n == _3947;
    assign _4842 = ~ _4841;
    assign _4837 = f_w_rx_pin[0:0];
    assign _4836 = ~ f_entry_now;
    assign f_partial = _4836 & _4837;
    assign _4839 = ~ f_partial;
    assign _4843 = _4839 | _4842;
    assign _2960 = f_w_rx_op == _3618;
    assign _2952 = f_w_rx_pin[2:2];
    assign _2953 = _2946 & _2952;
    assign _2961 = _2953 & _2960;
    assign f_tb_store = _2961 & _1796;
    assign _4834 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3600 : f_w_rx_op;
    assign _4832 = f_a_rx_op == _3618;
    assign _4833 = f_act_en & _4832;
    assign _4835 = _4833 & _4834;
    assign _4844 = _4835 & _4843;
    assign _4845 = _4844 & _991;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_push <= _1650;
        else
            f_eng_push <= _4845;
    end
    assign _4854 = f_eng_wait | f_eng_push;
    assign _4851 = _4777 | _4792;
    assign _4852 = ~ _4851;
    assign _4850 = ~ _4745;
    assign _4853 = _4850 & _4852;
    assign _4855 = _4853 & _4854;
    assign _7625 = _4855 ? _7624 : _7622;
    assign _988 = _975[1:1];
    assign _989 = _988 ^ f_slot;
    assign _990 = _524 & _989;
    assign _991 = ~ _990;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7619 <= _1650;
        else
            _7619 <= _991;
    end
    assign _6332 = _1799[6:6];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7615 <= _1650;
        else
            _7615 <= f_viol_now;
    end
    assign _312 = _7615;
    assign _7616 = _312 & _6332;
    assign _7620 = _7616 & _7619;
    assign _313 = _7620;
    assign _7627 = _313 ? _1650 : _7625;
    assign _314 = _7627;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_wait <= _1650;
        else
            f_eng_wait <= _314;
    end
    assign _7633 = f_eng_wait ? _7468 : f_eng_d;
    assign _7252 = _4777 & _4792;
    assign _7631 = _7252 ? _4777 : _1650;
    assign _4787 = _975[3:3];
    assign _4786 = _975[0:0];
    assign _4788 = _4786 ^ _4787;
    assign _4789 = _524 & _4788;
    assign _4790 = ~ _4789;
    assign _4782 = _975[3:3];
    assign _4781 = _975[1:1];
    assign _4783 = _4781 ^ _4782;
    assign _4784 = _524 & _4783;
    assign _4785 = ~ _4784;
    assign _4791 = _4733 ? _4790 : _4785;
    assign _4778 = _2050 & _2054;
    assign _4779 = ~ _4778;
    assign _2929 = ~ g_rx_push;
    assign _2923 = g_bitpos_0 + _4027;
    assign _2918 = ~ _2819;
    assign g_tx_bit_0 = _2908 & _2916;
    assign _2919 = g_tx_bit_0 & _2918;
    assign _2920 = _2919 & g_data_left_0;
    assign _2921 = _2860 | _2920;
    assign _2924 = _2921 ? _2923 : g_bitpos_0;
    assign _2926 = _2924 == _1658;
    assign _2927 = ~ _2926;
    assign _2889 = ~ _2874;
    assign _2888 = _2887 & _2054;
    assign _2890 = _2888 & _2889;
    assign _2928 = _2890 & _2927;
    assign _2930 = _2928 & _2929;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2933 <= _1650;
        else
            _2933 <= _2930;
    end
    assign _2875 = _2873 & _2874;
    assign _2876 = ~ _2875;
    assign _2865 = g_bitpos_0 == _4020;
    assign g_rx_push = _2860 & _2865;
    assign _2877 = g_rx_push & _2876;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_push_r <= _1650;
        else
            g_push_r <= _2877;
    end
    assign _2934 = g_push_r | _2933;
    assign _4780 = _2934 & _4779;
    assign _4792 = _4780 & _4791;
    assign _7246 = ~ _4777;
    assign _7247 = _7246 & _4792;
    assign _7629 = _7247 ? _3994 : _4777;
    assign _7632 = _4796 ? _7631 : _7629;
    assign _315 = _7632;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4777 <= _1650;
        else
            _4777 <= _315;
    end
    assign _4795 = _4777 | _4792;
    assign _4794 = ~ _4745;
    assign _4796 = _4794 & _4795;
    assign _7635 = _4796 ? _7634 : _7633;
    assign _7636 = _4745 ? g_byte_0 : _7635;
    assign _316 = _7636;
    assign _317 = _316;
    assign _5928 = { gnd,
                     _317 };
    assign _7637 = _6838 ? _1862 : _5926;
    assign _318 = _7637;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5926 <= _1887;
        else
            _5926 <= _318;
    end
    assign _7638 = _1945[15:15];
    assign _6837 = _1846 == _3958;
    assign _6838 = _1845 & _6837;
    assign _7639 = _6838 ? _7638 : _5923;
    assign _319 = _7639;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5923 <= _1650;
        else
            _5923 <= _319;
    end
    assign _5927 = { _5923,
                     _5926 };
    assign _5929 = _422 ? _5928 : _5927;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5943 <= _6125;
        else
            if (_5942)
                _5943 <= _5929;
    end
    assign _7644 = _5920 + _3392;
    assign _7641 = ~ f_tx_empty;
    assign _5014 = ~ _2054;
    assign _5015 = _2050 & _5014;
    assign _5016 = ~ _5015;
    assign _5017 = _5013 & _5016;
    assign _5007 = ~ _1982;
    assign _5008 = _1978 & _5007;
    assign _5009 = ~ _5008;
    assign _5010 = _5006 & _5009;
    assign _5018 = _5010 | _5017;
    assign _976 = _975[0:0];
    assign _981 = _976 ^ f_slot;
    assign _982 = _524 & _981;
    assign _983 = ~ _982;
    assign _4955 = ~ f_tb_load;
    assign _4936 = f_a_tx_op == _1879;
    assign _4934 = f_a_tx_op == _1878;
    assign _4937 = _4934 | _4936;
    assign _4938 = f_act_en & _4937;
    assign _4956 = _4938 & _4955;
    assign _4957 = _4956 & _983;
    assign _7640 = _4957 | _5018;
    assign _320 = _7640;
    assign _7642 = _320 & _7641;
    assign _7645 = _7642 ? _7644 : _5920;
    assign _321 = _7645;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5920 <= _3386;
        else
            _5920 <= _321;
    end
    always @* begin
        case (_5920)
        0:
            _6130 = _5943;
        1:
            _6130 = _5949;
        2:
            _6130 = _5955;
        3:
            _6130 = _5961;
        4:
            _6130 = _5967;
        5:
            _6130 = _5973;
        6:
            _6130 = _5979;
        7:
            _6130 = _5985;
        8:
            _6130 = _5991;
        9:
            _6130 = _5997;
        10:
            _6130 = _6003;
        11:
            _6130 = _6009;
        12:
            _6130 = _6015;
        13:
            _6130 = _6021;
        14:
            _6130 = _6027;
        15:
            _6130 = _6033;
        16:
            _6130 = _6039;
        17:
            _6130 = _6045;
        18:
            _6130 = _6051;
        19:
            _6130 = _6057;
        20:
            _6130 = _6063;
        21:
            _6130 = _6069;
        22:
            _6130 = _6075;
        23:
            _6130 = _6081;
        24:
            _6130 = _6087;
        25:
            _6130 = _6093;
        26:
            _6130 = _6099;
        27:
            _6130 = _6105;
        28:
            _6130 = _6111;
        29:
            _6130 = _6117;
        30:
            _6130 = _6123;
        default:
            _6130 = _6129;
        endcase
    end
    assign _6131 = _6130[7:0];
    assign _6846 = ~ _1982;
    assign _6847 = _1978 & _6846;
    assign _6848 = _6847 ? _266 : _6131;
    assign _322 = _1997;
    assign _4974 = ~ _322;
    assign _4968 = _975[2:2];
    assign _4967 = _975[0:0];
    assign _4969 = _4967 ^ _4968;
    assign _4970 = _524 & _4969;
    assign _4971 = ~ _4970;
    assign _4972 = ~ _4971;
    assign _4973 = f_tx_empty | _4972;
    assign _4965 = ~ _1982;
    assign _4966 = _1978 & _4965;
    assign _4975 = _4966 ? _4974 : _4973;
    assign _6850 = _4975 ? _1885 : _6848;
    assign _7652 = g_byte_0[7:1];
    assign _7653 = { _5071,
                     _7652 };
    assign _7650 = g_byte_0[6:0];
    assign _7651 = { _7650,
                     _5071 };
    assign _7654 = _6845 ? _7653 : _7651;
    assign _7655 = _2503 ? _7654 : _7649;
    assign _7656 = _2490 ? _7655 : _7649;
    assign _7657 = _2463 ? _7656 : _7649;
    assign _7658 = _5080 ? _7649 : _7657;
    assign _7646 = g_data_left ? _6851 : g_byte_0;
    assign _7647 = _2462 ? g_byte_0 : _7646;
    assign _7648 = _2559 ? _7647 : g_byte_0;
    assign _7649 = _2551 ? _7648 : g_byte_0;
    assign _7659 = _2449 ? _7658 : _7649;
    assign _323 = _7659;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_byte_0 <= _1887;
        else
            g_byte_0 <= _323;
    end
    assign _4962 = g_bitpos == _1658;
    assign _4959 = ~ _2462;
    assign _4960 = _4959 & g_data_left;
    assign _4963 = _4960 & _4962;
    assign _6851 = _4963 ? _6850 : g_byte_0;
    assign _6852 = _6851[0:0];
    assign _6860 = { _6852,
                     _6853,
                     _6854,
                     _6855,
                     _6856,
                     _6857,
                     _6858,
                     _6859 };
    assign _6845 = _1981[5:5];
    assign _6861 = _6845 ? _6851 : _6860;
    assign _6862 = _6861[0:0];
    assign _7667 = g_bitpos + _4027;
    assign _7668 = _2503 ? _7667 : _7665;
    assign _7669 = _2490 ? _7668 : _7665;
    assign _7670 = _2463 ? _7669 : _7665;
    assign _7671 = _5080 ? _7665 : _7670;
    assign _7661 = g_bitpos + _4027;
    assign _7662 = g_data_left ? _7661 : g_bitpos;
    assign _7663 = _2462 ? g_bitpos : _7662;
    assign _7664 = _2559 ? _7663 : g_bitpos;
    assign _7665 = _2551 ? _7664 : g_bitpos;
    assign _7672 = _2449 ? _7671 : _7665;
    assign _7674 = _2516 ? _1658 : _7672;
    assign _324 = _7674;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_bitpos <= _1658;
        else
            g_bitpos <= _324;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6870 = _6862;
        1:
            _6870 = _6863;
        2:
            _6870 = _6864;
        3:
            _6870 = _6865;
        4:
            _6870 = _6866;
        5:
            _6870 = _6867;
        6:
            _6870 = _6868;
        default:
            _6870 = _6869;
        endcase
    end
    assign _6525 = _1981[7:7];
    assign _7685 = _417[0:0];
    assign _7686 = ~ _7685;
    assign _7681 = _1945[4:0];
    assign _7683 = _7681 == _3458;
    assign _7678 = _1945[5:5];
    assign _7680 = _7678 == _1650;
    assign _7684 = _7680 & _7683;
    assign _7687 = _7684 & _7686;
    assign _7688 = _7687 ? _1862 : _7677;
    assign _7689 = _5245 ? _7688 : _7677;
    assign _325 = _7689;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7677 <= _1887;
        else
            _7677 <= _325;
    end
    assign _7700 = _417[0:0];
    assign _7701 = ~ _7700;
    assign _7696 = _1945[4:0];
    assign _7698 = _7696 == _3464;
    assign _7693 = _1945[5:5];
    assign _7695 = _7693 == _1650;
    assign _7699 = _7695 & _7698;
    assign _7702 = _7699 & _7701;
    assign _7703 = _7702 ? _1862 : _7692;
    assign _7704 = _5245 ? _7703 : _7692;
    assign _326 = _7704;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7692 <= _1887;
        else
            _7692 <= _326;
    end
    assign _7715 = _417[0:0];
    assign _7716 = ~ _7715;
    assign _7711 = _1945[4:0];
    assign _7713 = _7711 == _3470;
    assign _7708 = _1945[5:5];
    assign _7710 = _7708 == _1650;
    assign _7714 = _7710 & _7713;
    assign _7717 = _7714 & _7716;
    assign _7718 = _7717 ? _1862 : _7707;
    assign _7719 = _5245 ? _7718 : _7707;
    assign _327 = _7719;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7707 <= _1887;
        else
            _7707 <= _327;
    end
    assign _7730 = _417[0:0];
    assign _7731 = ~ _7730;
    assign _7726 = _1945[4:0];
    assign _7728 = _7726 == _3476;
    assign _7723 = _1945[5:5];
    assign _7725 = _7723 == _1650;
    assign _7729 = _7725 & _7728;
    assign _7732 = _7729 & _7731;
    assign _7733 = _7732 ? _1862 : _7722;
    assign _7734 = _5245 ? _7733 : _7722;
    assign _328 = _7734;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7722 <= _1887;
        else
            _7722 <= _328;
    end
    assign _7842 = { _7722,
                     _7707,
                     _7692,
                     _7677 };
    assign _7835 = g_crc_0[30:0];
    assign _7837 = { _7835,
                     _1650 };
    assign _7828 = g_crc_0[31:31];
    assign _7829 = _5071 ^ _7828;
    assign _7831 = _7829 ? _7804 : _1851;
    assign _7825 = g_crc_0[30:0];
    assign _7827 = { _7825,
                     _1650 };
    assign _7832 = _7827 ^ _7831;
    assign _7817 = g_cnt[5:0];
    assign _7822 = _7817 < _7821;
    assign _7823 = ~ _7822;
    assign _7812 = g_cnt[15:6];
    assign _7814 = _7812 == _1662;
    assign _7815 = ~ _7814;
    assign _7811 = ~ _6476;
    assign _7816 = _7811 | _7815;
    assign _7824 = _7816 | _7823;
    assign _7833 = _7824 ? _7832 : _7810;
    assign _7834 = _2490 ? _7833 : _7810;
    assign _7838 = _6520 ? _7837 : _7834;
    assign _7839 = _2463 ? _7838 : _7810;
    assign _7840 = _5080 ? _7810 : _7839;
    assign _7745 = _417[0:0];
    assign _7746 = ~ _7745;
    assign _7741 = _1945[4:0];
    assign _7743 = _7741 == _3434;
    assign _7738 = _1945[5:5];
    assign _7740 = _7738 == _1650;
    assign _7744 = _7740 & _7743;
    assign _7747 = _7744 & _7746;
    assign _7748 = _7747 ? _1862 : _7737;
    assign _7749 = _5245 ? _7748 : _7737;
    assign _329 = _7749;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7737 <= _1887;
        else
            _7737 <= _329;
    end
    assign _7760 = _417[0:0];
    assign _7761 = ~ _7760;
    assign _7756 = _1945[4:0];
    assign _7758 = _7756 == _3440;
    assign _7753 = _1945[5:5];
    assign _7755 = _7753 == _1650;
    assign _7759 = _7755 & _7758;
    assign _7762 = _7759 & _7761;
    assign _7763 = _7762 ? _1862 : _7752;
    assign _7764 = _5245 ? _7763 : _7752;
    assign _330 = _7764;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7752 <= _1887;
        else
            _7752 <= _330;
    end
    assign _7775 = _417[0:0];
    assign _7776 = ~ _7775;
    assign _7771 = _1945[4:0];
    assign _7773 = _7771 == _3446;
    assign _7768 = _1945[5:5];
    assign _7770 = _7768 == _1650;
    assign _7774 = _7770 & _7773;
    assign _7777 = _7774 & _7776;
    assign _7778 = _7777 ? _1862 : _7767;
    assign _7779 = _5245 ? _7778 : _7767;
    assign _331 = _7779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7767 <= _1887;
        else
            _7767 <= _331;
    end
    assign _7790 = _417[0:0];
    assign _7791 = ~ _7790;
    assign _7786 = _1945[4:0];
    assign _7788 = _7786 == _3452;
    assign _7783 = _1945[5:5];
    assign _7785 = _7783 == _1650;
    assign _7789 = _7785 & _7788;
    assign _7792 = _7789 & _7791;
    assign _7793 = _7792 ? _1862 : _7782;
    assign _7794 = _5245 ? _7793 : _7782;
    assign _332 = _7794;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7782 <= _1887;
        else
            _7782 <= _332;
    end
    assign _7804 = { _7782,
                     _7767,
                     _7752,
                     _7737 };
    assign _7801 = g_crc_0[31:31];
    assign _7802 = _6872 ^ _7801;
    assign _7805 = _7802 ? _7804 : _1851;
    assign _7798 = g_crc_0[30:0];
    assign _7800 = { _7798,
                     _1650 };
    assign _7806 = _7800 ^ _7805;
    assign _7795 = g_crc_0[30:0];
    assign _7797 = { _7795,
                     _1650 };
    assign _7807 = g_data_left ? _7806 : _7797;
    assign _7808 = _2462 ? g_crc_0 : _7807;
    assign _7809 = _2559 ? _7808 : g_crc_0;
    assign _7810 = _2551 ? _7809 : g_crc_0;
    assign _7841 = _2449 ? _7840 : _7810;
    assign _7843 = _2516 ? _7842 : _7841;
    assign _7845 = _3867 ? _1851 : _7843;
    assign _333 = _7845;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_0 <= _1851;
        else
            g_crc_0 <= _333;
    end
    assign _6524 = g_crc_0[31:31];
    assign _6526 = _6524 ^ _6525;
    assign _6871 = g_data_left ? _6870 : _6526;
    assign _6872 = _2462 ? _5077 : _6871;
    assign _8196 = _6872 == g_last_0;
    assign _8194 = g_run == _1658;
    assign _8195 = ~ _8194;
    assign _8197 = _8195 & _8196;
    assign _8201 = _8197 ? _8200 : _4027;
    assign _8192 = _2453 == _1879;
    assign _8206 = _8192 ? _8205 : _8201;
    assign _7856 = _417[0:0];
    assign _7857 = ~ _7856;
    assign _7852 = _1945[4:0];
    assign _7854 = _7852 == _3422;
    assign _7849 = _1945[5:5];
    assign _7851 = _7849 == _1650;
    assign _7855 = _7851 & _7854;
    assign _7858 = _7855 & _7857;
    assign _7859 = _7858 ? _1862 : _7848;
    assign _7860 = _5245 ? _7859 : _7848;
    assign _334 = _7860;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7848 <= _1887;
        else
            _7848 <= _334;
    end
    assign _7935 = _7848[5:0];
    assign _7930 = g_left - _6446;
    assign _6518 = ~ g_data_left;
    assign _2517 = _2233[7:7];
    assign _7914 = _1982 & _2517;
    assign _7868 = _417[0:0];
    assign _7869 = ~ _7868;
    assign _7864 = _1945[4:0];
    assign _7866 = _7864 == _3494;
    assign _7861 = _1945[5:5];
    assign _7863 = _7861 == _1650;
    assign _7867 = _7863 & _7866;
    assign _7870 = _7867 & _7869;
    assign _7871 = _7870 ? _1862 : _6497;
    assign _7872 = _5245 ? _7871 : _6497;
    assign _335 = _7872;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6497 <= _1887;
        else
            _6497 <= _335;
    end
    assign _7880 = _417[0:0];
    assign _7881 = ~ _7880;
    assign _7876 = _1945[4:0];
    assign _7878 = _7876 == _3500;
    assign _7873 = _1945[5:5];
    assign _7875 = _7873 == _1650;
    assign _7879 = _7875 & _7878;
    assign _7882 = _7879 & _7881;
    assign _7883 = _7882 ? _1862 : _6494;
    assign _7884 = _5245 ? _7883 : _6494;
    assign _336 = _7884;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6494 <= _1887;
        else
            _6494 <= _336;
    end
    assign _6498 = { _6494,
                     _6497 };
    assign _7892 = _417[0:0];
    assign _7893 = ~ _7892;
    assign _7888 = _1945[4:0];
    assign _7890 = _7888 == _3482;
    assign _7885 = _1945[5:5];
    assign _7887 = _7885 == _1650;
    assign _7891 = _7887 & _7890;
    assign _7894 = _7891 & _7893;
    assign _7895 = _7894 ? _1862 : _6489;
    assign _7896 = _5245 ? _7895 : _6489;
    assign _337 = _7896;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6489 <= _1887;
        else
            _6489 <= _337;
    end
    assign _7904 = _417[0:0];
    assign _7905 = ~ _7904;
    assign _7900 = _1945[4:0];
    assign _7902 = _7900 == _3488;
    assign _7897 = _1945[5:5];
    assign _7899 = _7897 == _1650;
    assign _7903 = _7899 & _7902;
    assign _7906 = _7903 & _7905;
    assign _7907 = _7906 ? _1862 : _6486;
    assign _7908 = _5245 ? _7907 : _6486;
    assign _338 = _7908;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6486 <= _1887;
        else
            _6486 <= _338;
    end
    assign _6490 = { _6486,
                     _6489 };
    assign _6491 = _6483 ^ _6490;
    assign _6499 = _6491 & _6498;
    assign _6501 = _6499 == _1779;
    assign _6477 = ~ _6476;
    assign _6478 = _6477 | g_hunt;
    assign _6502 = _6478 & _6501;
    assign _7910 = _6502 ? _1650 : g_hunt;
    assign _7911 = _2463 ? _7910 : g_hunt;
    assign _7912 = _5080 ? g_hunt : _7911;
    assign _7913 = _2449 ? _7912 : g_hunt;
    assign _7915 = _2516 ? _7914 : _7913;
    assign _339 = _7915;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hunt <= _1650;
        else
            g_hunt <= _339;
    end
    assign _6516 = ~ g_hunt;
    assign _6515 = _2449 & _2463;
    assign _6517 = _6515 & _6516;
    assign _6519 = _6517 & _6518;
    assign _6520 = _6519 & _2558;
    assign _7931 = _6520 ? _7930 : _7928;
    assign _7932 = _2463 ? _7931 : _7928;
    assign _7933 = _5080 ? _7928 : _7932;
    assign _7924 = g_left - _6446;
    assign _7925 = g_data_left ? g_left : _7924;
    assign _7926 = _2462 ? g_left : _7925;
    assign _7927 = _2559 ? _7926 : g_left;
    assign _7928 = _2551 ? _7927 : g_left;
    assign _7934 = _2449 ? _7933 : _7928;
    assign _7936 = _7922 ? _7935 : _7934;
    assign _7938 = _2516 ? _3301 : _7936;
    assign _340 = _7938;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_left <= _3301;
        else
            g_left <= _340;
    end
    assign _2557 = g_left == _3301;
    assign _2558 = ~ _2557;
    assign _7958 = _7957 ? _7955 : g_lim;
    assign _7959 = g_len_cap ? _7958 : g_lim;
    assign _341 = _7959;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_lim <= _1887;
        else
            g_lim <= _341;
    end
    assign _2487 = { _1887,
                     g_lim };
    assign _7967 = _417[0:0];
    assign _7968 = ~ _7967;
    assign _7963 = _1945[4:0];
    assign _7965 = _7963 == _3506;
    assign _7960 = _1945[5:5];
    assign _7962 = _7960 == _1650;
    assign _7966 = _7962 & _7965;
    assign _7969 = _7966 & _7968;
    assign _7970 = _7969 ? _1862 : _2481;
    assign _7971 = _5245 ? _7970 : _2481;
    assign _342 = _7971;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2481 <= _1887;
        else
            _2481 <= _342;
    end
    assign _7979 = _417[0:0];
    assign _7980 = ~ _7979;
    assign _7975 = _1945[4:0];
    assign _7977 = _7975 == _3512;
    assign _7972 = _1945[5:5];
    assign _7974 = _7972 == _1650;
    assign _7978 = _7974 & _7977;
    assign _7981 = _7978 & _7980;
    assign _7982 = _7981 ? _1862 : _2478;
    assign _7983 = _5245 ? _7982 : _2478;
    assign _343 = _7983;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2478 <= _1887;
        else
            _2478 <= _343;
    end
    assign _2482 = { _2478,
                     _2481 };
    assign _7985 = _2260 == _1878;
    assign _7986 = _7985 ? _2252 : g_prev;
    assign _7987 = _2449 ? _7986 : g_prev;
    assign _7989 = _2516 ? _3994 : _7987;
    assign _344 = _7989;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_prev <= vdd;
        else
            g_prev <= _344;
    end
    assign _5070 = _2252 == g_prev;
    assign _7991 = _7990 ? _2252 : _5066;
    assign _7992 = _2449 ? _5066 : _7991;
    assign _345 = _7992;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5066 <= _1650;
        else
            _5066 <= _345;
    end
    assign _5062 = ~ _2361;
    assign _2360 = ~ g_slip;
    assign _2355 = _2352[17:0];
    assign _2351 = 19'b0000000000000000000;
    assign _2349 = _2286 + _2288;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2352 <= _2351;
        else
            _2352 <= _2349;
    end
    assign _2353 = _2352[18:18];
    assign _2354 = ~ _2353;
    assign _2356 = { _2354,
                     _2355 };
    assign _2347 = _2339[17:0];
    assign _2345 = _2339[18:18];
    assign _2346 = ~ _2345;
    assign _2348 = { _2346,
                     _2347 };
    assign _2357 = _2348 < _2356;
    assign _2342 = _2339[17:0];
    assign _2337 = ~ _2317;
    assign _2336 = ~ _2335;
    assign _2338 = _2336 & _2337;
    assign _2332 = { gnd,
                     g_ph };
    assign _2325 = g_ph == _1779;
    assign _2326 = { _2325,
                     _2325 };
    assign _2327 = { _2326,
                     _2326 };
    assign _2328 = { _2327,
                     _2327 };
    assign _2329 = { _2328,
                     _2328 };
    assign _2330 = { _2329,
                     _2325 };
    assign _2323 = { gnd,
                     _2322 };
    assign _2331 = _2323 | _2330;
    assign _2316 = ~ _2315;
    assign _8076 = ~ g_hoff;
    assign _8073 = _1990 & _2259;
    assign _8074 = _8073 & _2262;
    assign _8075 = _8074 ? _2315 : g_hoff;
    assign _2383 = _2367 < g_ph;
    assign _2384 = ~ _2383;
    assign _2322 = g_ph - _9331;
    assign _8058 = g_ph + _9331;
    assign _8059 = _2387 ? _8058 : g_ph;
    assign _8060 = _2381 ? _2322 : _8059;
    assign _8062 = _2272 ? _1779 : _8060;
    assign _8063 = _2268 ? _2367 : _8062;
    assign _8065 = _8063 + _9331;
    assign _8041 = _8037 == _1734;
    assign _8033 = { gnd,
                     _2283 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8036 <= _1734;
        else
            _8036 <= _8033;
    end
    assign _8028 = 17'b00000000000000001;
    assign _8027 = { gnd,
                     _2283 };
    assign _8029 = _8027 - _8028;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8032 <= _1734;
        else
            _8032 <= _8029;
    end
    assign _8003 = _417[0:0];
    assign _8004 = ~ _8003;
    assign _7999 = _1945[4:0];
    assign _8001 = _7999 == _3398;
    assign _7996 = _1945[5:5];
    assign _7998 = _7996 == _1650;
    assign _8002 = _7998 & _8001;
    assign _8005 = _8002 & _8004;
    assign _8006 = _8005 ? _1862 : _7995;
    assign _8007 = _5245 ? _8006 : _7995;
    assign _346 = _8007;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7995 <= _1887;
        else
            _7995 <= _346;
    end
    assign _8045 = { gnd,
                     _7995 };
    assign _8047 = _8046[7:0];
    assign _8048 = _8043 ? _8047 : _8016;
    assign _8049 = _8013 ? _8048 : _8016;
    assign _8051 = _2516 ? _1887 : _8049;
    assign _347 = _8051;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8016 <= _1887;
        else
            _8016 <= _347;
    end
    assign _8044 = { gnd,
                     _8016 };
    assign _8046 = _8044 + _8045;
    assign _8052 = _8046[8:8];
    assign _8053 = _8043 ? _8052 : g_extra;
    assign _8054 = _8013 ? _8053 : g_extra;
    assign _8056 = _2516 ? _1650 : _8054;
    assign _348 = _8056;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_extra <= _1650;
        else
            g_extra <= _348;
    end
    assign _8037 = g_extra ? _8036 : _8032;
    assign _8023 = { gnd,
                     g_ph };
    assign _8038 = _8023 == _8037;
    assign _2386 = _2361 & _2385;
    assign _2387 = _2386 & g_hoff;
    assign _8021 = ~ _2387;
    assign _2380 = ~ g_hoff;
    assign _2379 = _2361 & _2378;
    assign _2381 = _2379 & _2380;
    assign _8020 = ~ _2381;
    assign _8022 = _8020 & _8021;
    assign _8039 = _8022 & _8038;
    assign _2270 = ~ _2262;
    assign _2271 = _1990 | _2270;
    assign _2272 = _2259 & _2271;
    assign _8042 = _2272 ? _8041 : _8039;
    assign _8018 = ~ _2268;
    assign _8017 = ~ _2236;
    assign _8019 = _8017 & _8018;
    assign _8043 = _8019 & _8042;
    assign _8067 = _8043 ? _1779 : _8065;
    assign _8012 = ~ _2236;
    assign _8009 = _1990 & _2259;
    assign _8008 = _1992 | _1046;
    assign _8010 = _8008 | _8009;
    assign _8011 = _8010 | _2537;
    assign _8013 = _8011 & _8012;
    assign _8068 = _8013 ? _8067 : g_ph;
    assign _8070 = _2516 ? _1779 : _8068;
    assign _349 = _8070;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ph <= _1779;
        else
            g_ph <= _349;
    end
    assign _2382 = g_ph < _2367;
    assign _2310 = _2302[7:7];
    assign _2309 = _2302[6:6];
    assign _2308 = _2302[5:5];
    assign _2307 = _2302[4:4];
    assign _2306 = _2302[3:3];
    assign _2305 = _2302[2:2];
    assign _2304 = _2302[1:1];
    assign _2303 = _2302[0:0];
    always @* begin
        case (_2240)
        0:
            _2311 = _2303;
        1:
            _2311 = _2304;
        2:
            _2311 = _2305;
        3:
            _2311 = _2306;
        4:
            _2311 = _2307;
        5:
            _2311 = _2308;
        6:
            _2311 = _2309;
        default:
            _2311 = _2310;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2314 <= _1650;
        else
            _2314 <= _2311;
    end
    assign _2315 = _2314 == _2252;
    assign _2334 = ~ g_hoff;
    assign _2335 = _2334 & _2315;
    assign _2385 = _2335 ? _2384 : _2382;
    assign _2376 = _2339[17:0];
    assign _2374 = _2339[18:18];
    assign _2375 = ~ _2374;
    assign _2377 = { _2375,
                     _2376 };
    assign _2372 = _2369[17:0];
    assign _2363 = _2283[15:1];
    assign _2364 = { _1650,
                     _2363 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2367 <= _1779;
        else
            _2367 <= _2364;
    end
    assign _2369 = { gnd,
                     _2367,
                     _1878 };
    assign _2370 = _2369[18:18];
    assign _2371 = ~ _2370;
    assign _2373 = { _2371,
                     _2372 };
    assign _2378 = _2373 < _2377;
    assign _8071 = _2378 | _2385;
    assign _8072 = _2361 & _8071;
    assign _8077 = _8072 ? _8076 : _8075;
    assign _8078 = _2268 ? _2315 : _8077;
    assign _8080 = _2516 ? _1650 : _8078;
    assign _350 = _8080;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hoff <= _1650;
        else
            g_hoff <= _350;
    end
    assign _2317 = g_hoff & _2316;
    assign _2333 = _2317 ? _2332 : _2331;
    assign _2339 = { _2333,
                     _2338,
                     vdd };
    assign _2340 = _2339[18:18];
    assign _2341 = ~ _2340;
    assign _2343 = { _2341,
                     _2342 };
    assign _2295 = _2292[17:0];
    assign _2288 = { _1658,
                     _2283 };
    assign _8088 = _417[0:0];
    assign _8089 = ~ _8088;
    assign _8084 = _1945[4:0];
    assign _8086 = _8084 == _3386;
    assign _8081 = _1945[5:5];
    assign _8083 = _8081 == _1650;
    assign _8087 = _8083 & _8086;
    assign _8090 = _8087 & _8089;
    assign _8091 = _8090 ? _1862 : _2282;
    assign _8092 = _5245 ? _8091 : _2282;
    assign _351 = _8092;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2282 <= _1887;
        else
            _2282 <= _351;
    end
    assign _8100 = _417[0:0];
    assign _8101 = ~ _8100;
    assign _8096 = _1945[4:0];
    assign _8098 = _8096 == _3392;
    assign _8093 = _1945[5:5];
    assign _8095 = _8093 == _1650;
    assign _8099 = _8095 & _8098;
    assign _8102 = _8099 & _8101;
    assign _8103 = _8102 ? _1862 : _2279;
    assign _8104 = _5245 ? _8103 : _2279;
    assign _352 = _8104;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2279 <= _1887;
        else
            _2279 <= _352;
    end
    assign _2283 = { _2279,
                     _2282 };
    assign _2284 = _2283[15:1];
    assign _2286 = { _3600,
                     _2284,
                     _3600 };
    assign _2289 = _2286 - _2288;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2292 <= _2351;
        else
            _2292 <= _2289;
    end
    assign _2293 = _2292[18:18];
    assign _2294 = ~ _2293;
    assign _2296 = { _2294,
                     _2295 };
    assign _2344 = _2296 < _2343;
    assign _2358 = _2344 & _2357;
    assign _1046 = g_mode_0 == _3618;
    assign _2274 = _1992 | _1046;
    assign _2273 = _2259 & _2262;
    assign _2275 = _2273 & _2274;
    assign _2359 = _2275 & _2358;
    assign _2361 = _2359 & _2360;
    assign _7990 = _2361 | _2268;
    assign _8106 = _7990 ? _3994 : _5060;
    assign _8108 = _2449 ? _1650 : _8106;
    assign _8110 = _2516 ? _1650 : _8108;
    assign _353 = _8110;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5060 <= _1650;
        else
            _5060 <= _353;
    end
    assign _5056 = ~ _2236;
    assign _5057 = _2262 & _5056;
    assign _5061 = _5057 & _5060;
    assign _5063 = _5061 & _5062;
    assign _5067 = _5063 ? _5066 : _2252;
    assign _5055 = _2260 == _1878;
    assign _5071 = _5055 ? _5070 : _5067;
    assign _6482 = g_sr[14:0];
    assign _6483 = { _6482,
                     _5071 };
    assign _8111 = _2463 ? _6483 : g_sr;
    assign _8112 = _5080 ? g_sr : _8111;
    assign _8113 = _2449 ? _8112 : g_sr;
    assign _8115 = _2516 ? _1779 : _8113;
    assign _354 = _8115;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_sr <= _1779;
        else
            g_sr <= _354;
    end
    assign _7950 = g_sr[3:0];
    assign _8123 = _417[0:0];
    assign _8124 = ~ _8123;
    assign _8119 = _1945[4:0];
    assign _8121 = _8119 == _3524;
    assign _8116 = _1945[5:5];
    assign _8118 = _8116 == _1650;
    assign _8122 = _8118 & _8121;
    assign _8125 = _8122 & _8124;
    assign _8126 = _8125 ? _1862 : _7948;
    assign _8127 = _5245 ? _8126 : _7948;
    assign _355 = _8127;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7948 <= _1887;
        else
            _7948 <= _355;
    end
    assign _7949 = _7948[3:0];
    assign _7951 = _7949 < _7950;
    assign _7952 = _7951 ? _7949 : _7950;
    assign _7954 = { _1650,
                     _7952,
                     _1658 };
    assign _2499 = _2498[5:0];
    assign _7944 = { _3600,
                     _2499 };
    assign _7955 = _7944 + _7954;
    assign _7956 = { _1887,
                     _7955 };
    assign _7957 = _7956 < _2482;
    assign _8173 = _7957 ? _3994 : g_len_known;
    assign _8135 = _417[0:0];
    assign _8136 = ~ _8135;
    assign _8131 = _1945[4:0];
    assign _8133 = _8131 == _3518;
    assign _8128 = _1945[5:5];
    assign _8130 = _8128 == _1650;
    assign _8134 = _8130 & _8133;
    assign _8137 = _8134 & _8136;
    assign _8138 = _8137 ? _1862 : _7820;
    assign _8139 = _5245 ? _8138 : _7820;
    assign _356 = _8139;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7820 <= _1887;
        else
            _7820 <= _356;
    end
    assign _7821 = _7820[5:0];
    assign _8159 = g_cnt[5:0];
    assign _8160 = _8159 == _7821;
    assign _8155 = g_cnt[15:6];
    assign _8157 = _8155 == _1662;
    assign _6476 = _2498[6:6];
    assign _8153 = ~ _6476;
    assign _8147 = _417[0:0];
    assign _8148 = ~ _8147;
    assign _8143 = _1945[4:0];
    assign _8145 = _8143 == _3428;
    assign _8140 = _1945[5:5];
    assign _8142 = _8140 == _1650;
    assign _8146 = _8142 & _8145;
    assign _8149 = _8146 & _8148;
    assign _8150 = _8149 ? _1862 : _2498;
    assign _8151 = _5245 ? _8150 : _2498;
    assign _357 = _8151;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2498 <= _1887;
        else
            _2498 <= _357;
    end
    assign _8152 = _2498[7:7];
    assign _8154 = _8152 & _8153;
    assign _8158 = _8154 & _8157;
    assign _8161 = _8158 & _8160;
    assign _8163 = _8161 ? _3994 : g_len_cap;
    assign _8164 = _2490 ? _8163 : g_len_cap;
    assign _8165 = _2463 ? _8164 : g_len_cap;
    assign _8166 = _5080 ? g_len_cap : _8165;
    assign _8167 = _2449 ? _8166 : g_len_cap;
    assign _8169 = g_len_cap ? _1650 : _8167;
    assign _8171 = _2516 ? _1650 : _8169;
    assign _358 = _8171;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_cap <= _1650;
        else
            g_len_cap <= _358;
    end
    assign _8174 = g_len_cap ? _8173 : g_len_known;
    assign _8176 = _2516 ? _1650 : _8174;
    assign _359 = _8176;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_known <= _1650;
        else
            g_len_known <= _359;
    end
    assign _2488 = g_len_known ? _2487 : _2482;
    assign _8184 = g_cnt + _9331;
    assign _8185 = _2490 ? _8184 : _8182;
    assign _2463 = ~ _2462;
    assign _8186 = _2463 ? _8185 : _8182;
    assign _8187 = _5080 ? _8182 : _8186;
    assign _8178 = g_cnt + _9331;
    assign _8179 = g_data_left ? _8178 : g_cnt;
    assign _8180 = _2462 ? g_cnt : _8179;
    assign _8181 = _2559 ? _8180 : g_cnt;
    assign _8182 = _2551 ? _8181 : g_cnt;
    assign _8188 = _2449 ? _8187 : _8182;
    assign _8190 = _2516 ? _1779 : _8188;
    assign _360 = _8190;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_cnt <= _1779;
        else
            g_cnt <= _360;
    end
    assign g_data_left = g_cnt < _2488;
    assign _2552 = _2462 | g_data_left;
    assign _2559 = _2552 | _2558;
    assign _8207 = _2559 ? _8206 : g_run;
    assign _8208 = _2551 ? _8207 : g_run;
    assign _8226 = _2449 ? _8225 : _8208;
    assign _8228 = _2516 ? _1658 : _8226;
    assign _361 = _8228;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_run <= _1658;
        else
            g_run <= _361;
    end
    assign _2461 = g_run == _2460;
    assign _8236 = _417[0:0];
    assign _8237 = ~ _8236;
    assign _8232 = _1945[4:0];
    assign _8234 = _8232 == _3416;
    assign _8229 = _1945[5:5];
    assign _8231 = _8229 == _1650;
    assign _8235 = _8231 & _8234;
    assign _8238 = _8235 & _8237;
    assign _8239 = _8238 ? _1862 : _2452;
    assign _8240 = _5245 ? _8239 : _2452;
    assign _362 = _8240;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2452 <= _1887;
        else
            _2452 <= _362;
    end
    assign _2453 = _2452[1:0];
    assign _2455 = _2453 == _3600;
    assign _2456 = ~ _2455;
    assign _2462 = _2456 & _2461;
    assign _5080 = _2462 & _5079;
    assign _8253 = _5080 ? _8242 : _8252;
    assign _8242 = _2268 ? _1650 : g_slip;
    assign _8254 = _2449 ? _8253 : _8242;
    assign _8256 = _2516 ? _1650 : _8254;
    assign _363 = _8256;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_slip <= _1650;
        else
            g_slip <= _363;
    end
    assign _2260 = _1981[4:3];
    assign _2262 = _2260 == _1879;
    assign _2258 = ~ _2236;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2255 <= _1650;
        else
            _2255 <= _2252;
    end
    assign _2248 = _542[7:7];
    assign _2247 = _542[6:6];
    assign _2246 = _542[5:5];
    assign _2245 = _542[4:4];
    assign _2244 = _542[3:3];
    assign _2243 = _542[2:2];
    assign _2242 = _542[1:1];
    assign _2241 = _542[0:0];
    assign _8264 = _417[0:0];
    assign _8265 = ~ _8264;
    assign _8260 = _1945[4:0];
    assign _8262 = _8260 == _3410;
    assign _8257 = _1945[5:5];
    assign _8259 = _8257 == _1650;
    assign _8263 = _8259 & _8262;
    assign _8266 = _8263 & _8265;
    assign _8267 = _8266 ? _1862 : _2239;
    assign _8268 = _5245 ? _8267 : _2239;
    assign _364 = _8268;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2239 <= _1887;
        else
            _2239 <= _364;
    end
    assign _2240 = _2239[5:3];
    always @* begin
        case (_2240)
        0:
            _2249 = _2241;
        1:
            _2249 = _2242;
        2:
            _2249 = _2243;
        3:
            _2249 = _2244;
        4:
            _2249 = _2245;
        5:
            _2249 = _2246;
        6:
            _2249 = _2247;
        default:
            _2249 = _2248;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2252 <= _1650;
        else
            _2252 <= _2249;
    end
    assign _2256 = _2252 ^ _2255;
    assign _2257 = _1982 & _2256;
    assign _2259 = _2257 & _2258;
    assign _2263 = _2259 & _2262;
    assign _2264 = _2263 & _1992;
    assign _2268 = _2264 & g_slip;
    assign _2541 = ~ _2268;
    assign _2549 = _2541 & _2548;
    assign _8276 = _417[0:0];
    assign _8277 = ~ _8276;
    assign _8272 = _1945[4:0];
    assign _8274 = _8272 == _3554;
    assign _8269 = _1945[5:5];
    assign _8271 = _8269 == _1650;
    assign _8275 = _8271 & _8274;
    assign _8278 = _8275 & _8277;
    assign _8279 = _8278 ? _1862 : _2233;
    assign _8280 = _5245 ? _8279 : _2233;
    assign _365 = _8280;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2233 <= _1887;
        else
            _2233 <= _365;
    end
    assign _2234 = _2233[3:3];
    assign _2235 = _1982 & _2234;
    assign _2230 = _1981[1:1];
    assign _2236 = _2230 | _2235;
    assign _2550 = _2236 ? _2447 : _2549;
    assign _2539 = ~ _1982;
    assign _2033 = f_pkt_addr0 < _2032;
    assign _2034 = ~ _2033;
    assign _2023 = { gnd,
                     _2007 };
    assign _8288 = _417[0:0];
    assign _8289 = ~ _8288;
    assign _8284 = _1945[4:0];
    assign _8286 = _8284 == _3530;
    assign _8281 = _1945[5:5];
    assign _8283 = _8281 == _1650;
    assign _8287 = _8283 & _8286;
    assign _8290 = _8287 & _8289;
    assign _8291 = _8290 ? _1862 : _2020;
    assign _8292 = _5245 ? _8291 : _2020;
    assign _366 = _8292;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2020 <= _1887;
        else
            _2020 <= _366;
    end
    assign _8300 = _417[0:0];
    assign _8301 = ~ _8300;
    assign _8296 = _1945[4:0];
    assign _8298 = _8296 == _3536;
    assign _8293 = _1945[5:5];
    assign _8295 = _8293 == _1650;
    assign _8299 = _8295 & _8298;
    assign _8302 = _8299 & _8301;
    assign _8303 = _8302 ? _1862 : _2016;
    assign _8304 = _5245 ? _8303 : _2016;
    assign _367 = _8304;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2016 <= _1887;
        else
            _2016 <= _367;
    end
    assign _2017 = _2016[3:0];
    assign _2021 = { _2017,
                     _2020 };
    assign _2022 = { gnd,
                     _2021 };
    assign f_pkt_addr0 = _2022 + _2023;
    assign _2025 = f_pkt_addr0[12:12];
    assign _2026 = ~ _2025;
    assign _8312 = _417[0:0];
    assign _8313 = ~ _8312;
    assign _8308 = _1945[4:0];
    assign _8310 = _8308 == _3542;
    assign _8305 = _1945[5:5];
    assign _8307 = _8305 == _1650;
    assign _8311 = _8307 & _8310;
    assign _8314 = _8311 & _8313;
    assign _8315 = _8314 ? _1862 : _2011;
    assign _8316 = _5245 ? _8315 : _2011;
    assign _368 = _8316;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2011 <= _1887;
        else
            _2011 <= _368;
    end
    assign _2008 = _1977[3:0];
    assign _2012 = { _2008,
                     _2011 };
    assign _8328 = _2007 + _7284;
    assign _8325 = _2007 + _7284;
    assign _8323 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8326 = _8323 ? _8325 : _2007;
    assign _2037 = _1978 & _1982;
    assign _2041 = _2037 & f_pkt_wv0;
    assign _2042 = f_pkt_tx_req0 | _2041;
    assign f_pkt_g0 = _1974 & _2042;
    assign f_pkt_wr0 = f_pkt_g0 & _2041;
    assign _8318 = f_pkt_wr0 ? _1650 : f_pkt_wv0;
    assign _8320 = f_pkt_acc0 ? _3994 : _8318;
    assign _8322 = f_spec_we ? _1650 : _8320;
    assign _369 = _8322;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wv0 <= _1650;
        else
            f_pkt_wv0 <= _369;
    end
    assign _2580 = ~ f_pkt_wv0;
    assign _2582 = _2580 | f_pkt_wr0;
    assign _2578 = _1978 & _1982;
    assign f_pkt_push0 = _2577 & _2578;
    assign _2583 = f_pkt_push0 & _2582;
    assign f_pkt_acc0 = _2583 & _2035;
    assign _8329 = f_pkt_acc0 ? _8328 : _8326;
    assign _8331 = _7233 ? _1894 : _8329;
    assign _370 = _8331;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2007 <= _1894;
        else
            _2007 <= _370;
    end
    assign _2013 = _2007 < _2012;
    assign _2027 = _2013 & _2026;
    assign _2035 = _2027 & _2034;
    assign _8332 = ~ _2035;
    assign _8333 = _1997 | _8332;
    assign _371 = _8333;
    assign _2534 = ~ _1982;
    assign _2535 = _1978 & _2534;
    assign _2536 = _1990 & _2535;
    assign _2537 = _2536 & _371;
    assign _2538 = _1992 | _2537;
    assign _2540 = _2538 & _2539;
    assign _2551 = _2540 & _2550;
    assign _5004 = _2551 & _4963;
    assign _5006 = _5004 & _5005;
    assign _8334 = ~ _1982;
    assign _8335 = _1978 & _8334;
    assign _8336 = _8335 & _5006;
    assign _8340 = _8336 ? _1650 : _8338;
    assign _8342 = _7233 ? _1650 : _8340;
    assign _8344 = _7226 ? _1650 : _8342;
    assign _372 = _8344;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1997 <= _1650;
        else
            _1997 <= _372;
    end
    assign _1998 = ~ _1997;
    assign _1990 = g_mode_0 == _1878;
    assign _1993 = _1990 | _1992;
    assign _7232 = f_lane_cmd == _4027;
    assign _7227 = _975[2:2];
    assign _7228 = _7227 ^ f_slot;
    assign _7229 = _524 & _7228;
    assign _7230 = ~ _7229;
    assign _7233 = _7230 & _7232;
    assign _8346 = _7233 ? _3994 : _1987;
    assign _7218 = _975[2:2];
    assign _7219 = _7218 ^ f_slot;
    assign _7220 = _524 & _7219;
    assign _7221 = ~ _7220;
    assign _7222 = ~ _7221;
    assign _7223 = _3694 | _7222;
    assign _7224 = _3693 & _7223;
    assign _7215 = f_lane_cmd == _3958;
    assign _7210 = _975[2:2];
    assign _7211 = _7210 ^ f_slot;
    assign _7212 = _524 & _7211;
    assign _7213 = ~ _7212;
    assign _7216 = _7213 & _7215;
    assign _7217 = _7216 | _3689;
    assign _7225 = _7217 | _7224;
    assign _7208 = f_lane_cmd == _5050;
    assign _7203 = _975[2:2];
    assign _7204 = _7203 ^ f_slot;
    assign _7205 = _524 & _7204;
    assign _7206 = ~ _7205;
    assign _7209 = _7206 & _7208;
    assign _7226 = _7209 | _7225;
    assign _8348 = _7226 ? _1650 : _8346;
    assign _373 = _8348;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1987 <= _1650;
        else
            _1987 <= _373;
    end
    assign _1983 = ~ _1982;
    assign _8356 = _417[0:0];
    assign _8357 = ~ _8356;
    assign _8352 = _1945[4:0];
    assign _8354 = _8352 == _3548;
    assign _8349 = _1945[5:5];
    assign _8351 = _8349 == _1650;
    assign _8355 = _8351 & _8354;
    assign _8358 = _8355 & _8357;
    assign _8359 = _8358 ? _1862 : _1977;
    assign _8360 = _5245 ? _8359 : _1977;
    assign _374 = _8360;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1977 <= _1887;
        else
            _1977 <= _374;
    end
    assign _1978 = _1977[7:7];
    assign _1984 = _1978 & _1983;
    assign _1988 = _1984 & _1987;
    assign _1994 = _1988 & _1993;
    assign _1999 = _1994 & _1998;
    assign _2004 = _1999 & _2003;
    assign f_pkt_tx_req0 = _2004 & _2035;
    assign _2044 = f_pkt_tx_req0 | _2041;
    assign _2045 = ~ _2044;
    assign _1970 = f_beat < _3958;
    assign f_fetch_rd = f_in_fetch & _1970;
    assign _1972 = f_fetch_rd | f_sweeping;
    assign _1973 = _1972 | f_store_we;
    assign _1974 = ~ _1973;
    assign _2046 = _1974 & _2045;
    assign f_pkt_g1 = _2046 & _2109;
    assign _8361 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8363 = _7385 ? _1650 : _8361;
    assign _8365 = _7418 ? _1650 : _8363;
    assign _375 = _8365;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2074 <= _1650;
        else
            _2074 <= _375;
    end
    assign _8730 = _2074 ? _3994 : _2069;
    assign _376 = _2069;
    assign _4992 = ~ _376;
    assign _4986 = _975[3:3];
    assign _4985 = _975[0:0];
    assign _4987 = _4985 ^ _4986;
    assign _4988 = _524 & _4987;
    assign _4989 = ~ _4988;
    assign _4990 = ~ _4989;
    assign _4991 = f_tx_empty | _4990;
    assign _4983 = ~ _2054;
    assign _4984 = _2050 & _4983;
    assign _4993 = _4984 ? _4992 : _4991;
    assign _5012 = ~ _4993;
    assign _8373 = g_bitpos_0 + _4027;
    assign _2852 = g_cnt_0[5:0];
    assign _2857 = _2852 < _2856;
    assign _2858 = ~ _2857;
    assign _2848 = g_cnt_0[15:6];
    assign _2850 = _2848 == _1662;
    assign _2851 = ~ _2850;
    assign _2859 = _2851 | _2858;
    assign _2860 = _2847 & _2859;
    assign _8374 = _2860 ? _8373 : _8371;
    assign _8375 = _2847 ? _8374 : _8371;
    assign _8376 = _2820 ? _8375 : _8371;
    assign _8377 = _5121 ? _8371 : _8376;
    assign _8367 = g_bitpos_0 + _4027;
    assign _8368 = g_data_left_0 ? _8367 : g_bitpos_0;
    assign _8369 = _2819 ? g_bitpos_0 : _8368;
    assign _8370 = _2916 ? _8369 : g_bitpos_0;
    assign _8371 = _2908 ? _8370 : g_bitpos_0;
    assign _8378 = _2806 ? _8377 : _8371;
    assign _8380 = _2873 ? _1658 : _8378;
    assign _377 = _8380;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_bitpos_0 <= _1658;
        else
            g_bitpos_0 <= _377;
    end
    assign _4980 = g_bitpos_0 == _1658;
    assign _8400 = _8399 ? _8397 : g_lim_0;
    assign _8401 = g_len_cap_0 ? _8400 : g_lim_0;
    assign _378 = _8401;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_lim_0 <= _1887;
        else
            g_lim_0 <= _378;
    end
    assign _2844 = { _1887,
                     g_lim_0 };
    assign _8409 = _417[1:1];
    assign _8410 = ~ _8409;
    assign _8405 = _1945[4:0];
    assign _8407 = _8405 == _3506;
    assign _8402 = _1945[5:5];
    assign _8404 = _8402 == _3994;
    assign _8408 = _8404 & _8407;
    assign _8411 = _8408 & _8410;
    assign _8412 = _8411 ? _1862 : _2838;
    assign _8413 = _5245 ? _8412 : _2838;
    assign _379 = _8413;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2838 <= _1887;
        else
            _2838 <= _379;
    end
    assign _8421 = _417[1:1];
    assign _8422 = ~ _8421;
    assign _8417 = _1945[4:0];
    assign _8419 = _8417 == _3512;
    assign _8414 = _1945[5:5];
    assign _8416 = _8414 == _3994;
    assign _8420 = _8416 & _8419;
    assign _8423 = _8420 & _8422;
    assign _8424 = _8423 ? _1862 : _2835;
    assign _8425 = _5245 ? _8424 : _2835;
    assign _380 = _8425;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2835 <= _1887;
        else
            _2835 <= _380;
    end
    assign _2839 = { _2835,
                     _2838 };
    assign _8392 = g_sr_0[3:0];
    assign _8433 = _417[1:1];
    assign _8434 = ~ _8433;
    assign _8429 = _1945[4:0];
    assign _8431 = _8429 == _3524;
    assign _8426 = _1945[5:5];
    assign _8428 = _8426 == _3994;
    assign _8432 = _8428 & _8431;
    assign _8435 = _8432 & _8434;
    assign _8436 = _8435 ? _1862 : _8390;
    assign _8437 = _5245 ? _8436 : _8390;
    assign _381 = _8437;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8390 <= _1887;
        else
            _8390 <= _381;
    end
    assign _8391 = _8390[3:0];
    assign _8393 = _8391 < _8392;
    assign _8394 = _8393 ? _8391 : _8392;
    assign _8396 = { _1650,
                     _8394,
                     _1658 };
    assign _2856 = _2855[5:0];
    assign _8386 = { _3600,
                     _2856 };
    assign _8397 = _8386 + _8396;
    assign _8398 = { _1887,
                     _8397 };
    assign _8399 = _8398 < _2839;
    assign _8471 = _8399 ? _3994 : g_len_known_0;
    assign _8445 = _417[1:1];
    assign _8446 = ~ _8445;
    assign _8441 = _1945[4:0];
    assign _8443 = _8441 == _3518;
    assign _8438 = _1945[5:5];
    assign _8440 = _8438 == _3994;
    assign _8444 = _8440 & _8443;
    assign _8447 = _8444 & _8446;
    assign _8448 = _8447 ? _1862 : _7083;
    assign _8449 = _5245 ? _8448 : _7083;
    assign _382 = _8449;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7083 <= _1887;
        else
            _7083 <= _382;
    end
    assign _7084 = _7083[5:0];
    assign _8457 = g_cnt_0[5:0];
    assign _8458 = _8457 == _7084;
    assign _8453 = g_cnt_0[15:6];
    assign _8455 = _8453 == _1662;
    assign _8451 = ~ _6362;
    assign _8450 = _2855[7:7];
    assign _8452 = _8450 & _8451;
    assign _8456 = _8452 & _8455;
    assign _8459 = _8456 & _8458;
    assign _8461 = _8459 ? _3994 : g_len_cap_0;
    assign _8462 = _2847 ? _8461 : g_len_cap_0;
    assign _8463 = _2820 ? _8462 : g_len_cap_0;
    assign _8464 = _5121 ? g_len_cap_0 : _8463;
    assign _8465 = _2806 ? _8464 : g_len_cap_0;
    assign _8467 = g_len_cap_0 ? _1650 : _8465;
    assign _8469 = _2873 ? _1650 : _8467;
    assign _383 = _8469;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_cap_0 <= _1650;
        else
            g_len_cap_0 <= _383;
    end
    assign _8472 = g_len_cap_0 ? _8471 : g_len_known_0;
    assign _8474 = _2873 ? _1650 : _8472;
    assign _384 = _8474;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_known_0 <= _1650;
        else
            g_len_known_0 <= _384;
    end
    assign _2845 = g_len_known_0 ? _2844 : _2839;
    assign _8719 = g_cnt_0 + _9331;
    assign _2825 = ~ g_hunt_0;
    assign _2821 = _2806 & _2820;
    assign _2826 = _2821 & _2825;
    assign _2847 = _2826 & g_data_left_0;
    assign _8720 = _2847 ? _8719 : _8717;
    assign _8721 = _2820 ? _8720 : _8717;
    assign _8722 = _5121 ? _8717 : _8721;
    assign _8713 = g_cnt_0 + _9331;
    assign _8714 = g_data_left_0 ? _8713 : g_cnt_0;
    assign _8715 = _2819 ? g_cnt_0 : _8714;
    assign _8485 = _417[1:1];
    assign _8486 = ~ _8485;
    assign _8481 = _1945[4:0];
    assign _8483 = _8481 == _3422;
    assign _8478 = _1945[5:5];
    assign _8480 = _8478 == _3994;
    assign _8484 = _8480 & _8483;
    assign _8487 = _8484 & _8486;
    assign _8488 = _8487 ? _1862 : _8477;
    assign _8489 = _5245 ? _8488 : _8477;
    assign _385 = _8489;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8477 <= _1887;
        else
            _8477 <= _385;
    end
    assign _8708 = _8477[5:0];
    assign _8703 = g_left_0 - _6446;
    assign _6420 = ~ g_data_left_0;
    assign _2874 = _2596[7:7];
    assign _8687 = _2054 & _2874;
    assign _8497 = _417[1:1];
    assign _8498 = ~ _8497;
    assign _8493 = _1945[4:0];
    assign _8495 = _8493 == _3494;
    assign _8490 = _1945[5:5];
    assign _8492 = _8490 == _3994;
    assign _8496 = _8492 & _8495;
    assign _8499 = _8496 & _8498;
    assign _8500 = _8499 ? _1862 : _6383;
    assign _8501 = _5245 ? _8500 : _6383;
    assign _386 = _8501;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6383 <= _1887;
        else
            _6383 <= _386;
    end
    assign _8509 = _417[1:1];
    assign _8510 = ~ _8509;
    assign _8505 = _1945[4:0];
    assign _8507 = _8505 == _3500;
    assign _8502 = _1945[5:5];
    assign _8504 = _8502 == _3994;
    assign _8508 = _8504 & _8507;
    assign _8511 = _8508 & _8510;
    assign _8512 = _8511 ? _1862 : _6380;
    assign _8513 = _5245 ? _8512 : _6380;
    assign _387 = _8513;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6380 <= _1887;
        else
            _6380 <= _387;
    end
    assign _6384 = { _6380,
                     _6383 };
    assign _8521 = _417[1:1];
    assign _8522 = ~ _8521;
    assign _8517 = _1945[4:0];
    assign _8519 = _8517 == _3482;
    assign _8514 = _1945[5:5];
    assign _8516 = _8514 == _3994;
    assign _8520 = _8516 & _8519;
    assign _8523 = _8520 & _8522;
    assign _8524 = _8523 ? _1862 : _6375;
    assign _8525 = _5245 ? _8524 : _6375;
    assign _388 = _8525;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6375 <= _1887;
        else
            _6375 <= _388;
    end
    assign _8533 = _417[1:1];
    assign _8534 = ~ _8533;
    assign _8529 = _1945[4:0];
    assign _8531 = _8529 == _3488;
    assign _8526 = _1945[5:5];
    assign _8528 = _8526 == _3994;
    assign _8532 = _8528 & _8531;
    assign _8535 = _8532 & _8534;
    assign _8536 = _8535 ? _1862 : _6372;
    assign _8537 = _5245 ? _8536 : _6372;
    assign _389 = _8537;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6372 <= _1887;
        else
            _6372 <= _389;
    end
    assign _6376 = { _6372,
                     _6375 };
    assign _8539 = _2623 == _1878;
    assign _8540 = _8539 ? _2615 : g_prev_0;
    assign _8541 = _2806 ? _8540 : g_prev_0;
    assign _8543 = _2873 ? _3994 : _8541;
    assign _390 = _8543;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _390;
    end
    assign _5111 = _2615 == g_prev_0;
    assign _8545 = _8544 ? _2615 : _5107;
    assign _8546 = _2806 ? _5107 : _8545;
    assign _391 = _8546;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5107 <= _1650;
        else
            _5107 <= _391;
    end
    assign _5103 = ~ _2721;
    assign _2720 = ~ g_slip_0;
    assign _2715 = _2712[17:0];
    assign _2709 = _2649 + _2651;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2712 <= _2351;
        else
            _2712 <= _2709;
    end
    assign _2713 = _2712[18:18];
    assign _2714 = ~ _2713;
    assign _2716 = { _2714,
                     _2715 };
    assign _2707 = _2699[17:0];
    assign _2705 = _2699[18:18];
    assign _2706 = ~ _2705;
    assign _2708 = { _2706,
                     _2707 };
    assign _2717 = _2708 < _2716;
    assign _2702 = _2699[17:0];
    assign _2697 = ~ _2677;
    assign _2696 = ~ _2695;
    assign _2698 = _2696 & _2697;
    assign _2692 = { gnd,
                     g_ph_0 };
    assign _2685 = g_ph_0 == _1779;
    assign _2686 = { _2685,
                     _2685 };
    assign _2687 = { _2686,
                     _2686 };
    assign _2688 = { _2687,
                     _2687 };
    assign _2689 = { _2688,
                     _2688 };
    assign _2690 = { _2689,
                     _2685 };
    assign _2683 = { gnd,
                     _2682 };
    assign _2691 = _2683 | _2690;
    assign _2676 = ~ _2675;
    assign _8630 = ~ g_hoff_0;
    assign _8627 = _2062 & _2622;
    assign _8628 = _8627 & _2625;
    assign _8629 = _8628 ? _2675 : g_hoff_0;
    assign _2743 = _2727 < g_ph_0;
    assign _2744 = ~ _2743;
    assign _2682 = g_ph_0 - _9331;
    assign _8612 = g_ph_0 + _9331;
    assign _8613 = _2747 ? _8612 : g_ph_0;
    assign _8614 = _2741 ? _2682 : _8613;
    assign _8616 = _2635 ? _1779 : _8614;
    assign _8617 = _2631 ? _2727 : _8616;
    assign _8619 = _8617 + _9331;
    assign _8595 = _8591 == _1734;
    assign _8587 = { gnd,
                     _2646 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8590 <= _1734;
        else
            _8590 <= _8587;
    end
    assign _8581 = { gnd,
                     _2646 };
    assign _8583 = _8581 - _8028;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8586 <= _1734;
        else
            _8586 <= _8583;
    end
    assign _8557 = _417[1:1];
    assign _8558 = ~ _8557;
    assign _8553 = _1945[4:0];
    assign _8555 = _8553 == _3398;
    assign _8550 = _1945[5:5];
    assign _8552 = _8550 == _3994;
    assign _8556 = _8552 & _8555;
    assign _8559 = _8556 & _8558;
    assign _8560 = _8559 ? _1862 : _8549;
    assign _8561 = _5245 ? _8560 : _8549;
    assign _392 = _8561;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8549 <= _1887;
        else
            _8549 <= _392;
    end
    assign _8599 = { gnd,
                     _8549 };
    assign _8601 = _8600[7:0];
    assign _8602 = _8597 ? _8601 : _8570;
    assign _8603 = _8567 ? _8602 : _8570;
    assign _8605 = _2873 ? _1887 : _8603;
    assign _393 = _8605;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8570 <= _1887;
        else
            _8570 <= _393;
    end
    assign _8598 = { gnd,
                     _8570 };
    assign _8600 = _8598 + _8599;
    assign _8606 = _8600[8:8];
    assign _8607 = _8597 ? _8606 : g_extra_0;
    assign _8608 = _8567 ? _8607 : g_extra_0;
    assign _8610 = _2873 ? _1650 : _8608;
    assign _394 = _8610;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_extra_0 <= _1650;
        else
            g_extra_0 <= _394;
    end
    assign _8591 = g_extra_0 ? _8590 : _8586;
    assign _8577 = { gnd,
                     g_ph_0 };
    assign _8592 = _8577 == _8591;
    assign _2746 = _2721 & _2745;
    assign _2747 = _2746 & g_hoff_0;
    assign _8575 = ~ _2747;
    assign _2740 = ~ g_hoff_0;
    assign _2739 = _2721 & _2738;
    assign _2741 = _2739 & _2740;
    assign _8574 = ~ _2741;
    assign _8576 = _8574 & _8575;
    assign _8593 = _8576 & _8592;
    assign _2633 = ~ _2625;
    assign _2634 = _2062 | _2633;
    assign _2635 = _2622 & _2634;
    assign _8596 = _2635 ? _8595 : _8593;
    assign _8572 = ~ _2631;
    assign _8571 = ~ _2599;
    assign _8573 = _8571 & _8572;
    assign _8597 = _8573 & _8596;
    assign _8621 = _8597 ? _1779 : _8619;
    assign _8566 = ~ _2599;
    assign _8563 = _2062 & _2622;
    assign _8562 = _2064 | _1080;
    assign _8564 = _8562 | _8563;
    assign _8565 = _8564 | _2894;
    assign _8567 = _8565 & _8566;
    assign _8622 = _8567 ? _8621 : g_ph_0;
    assign _8624 = _2873 ? _1779 : _8622;
    assign _395 = _8624;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ph_0 <= _1779;
        else
            g_ph_0 <= _395;
    end
    assign _2742 = g_ph_0 < _2727;
    assign _2670 = _2302[7:7];
    assign _2669 = _2302[6:6];
    assign _2668 = _2302[5:5];
    assign _2667 = _2302[4:4];
    assign _2666 = _2302[3:3];
    assign _2665 = _2302[2:2];
    assign _2664 = _2302[1:1];
    assign _397 = pins_hn;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2302 <= _1887;
        else
            _2302 <= _397;
    end
    assign _2663 = _2302[0:0];
    always @* begin
        case (_2603)
        0:
            _2671 = _2663;
        1:
            _2671 = _2664;
        2:
            _2671 = _2665;
        3:
            _2671 = _2666;
        4:
            _2671 = _2667;
        5:
            _2671 = _2668;
        6:
            _2671 = _2669;
        default:
            _2671 = _2670;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2674 <= _1650;
        else
            _2674 <= _2671;
    end
    assign _2675 = _2674 == _2615;
    assign _2694 = ~ g_hoff_0;
    assign _2695 = _2694 & _2675;
    assign _2745 = _2695 ? _2744 : _2742;
    assign _2736 = _2699[17:0];
    assign _2734 = _2699[18:18];
    assign _2735 = ~ _2734;
    assign _2737 = { _2735,
                     _2736 };
    assign _2732 = _2729[17:0];
    assign _2723 = _2646[15:1];
    assign _2724 = { _1650,
                     _2723 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2727 <= _1779;
        else
            _2727 <= _2724;
    end
    assign _2729 = { gnd,
                     _2727,
                     _1878 };
    assign _2730 = _2729[18:18];
    assign _2731 = ~ _2730;
    assign _2733 = { _2731,
                     _2732 };
    assign _2738 = _2733 < _2737;
    assign _8625 = _2738 | _2745;
    assign _8626 = _2721 & _8625;
    assign _8631 = _8626 ? _8630 : _8629;
    assign _8632 = _2631 ? _2675 : _8631;
    assign _8634 = _2873 ? _1650 : _8632;
    assign _398 = _8634;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hoff_0 <= _1650;
        else
            g_hoff_0 <= _398;
    end
    assign _2677 = g_hoff_0 & _2676;
    assign _2693 = _2677 ? _2692 : _2691;
    assign _2699 = { _2693,
                     _2698,
                     vdd };
    assign _2700 = _2699[18:18];
    assign _2701 = ~ _2700;
    assign _2703 = { _2701,
                     _2702 };
    assign _2658 = _2655[17:0];
    assign _2651 = { _1658,
                     _2646 };
    assign _8642 = _417[1:1];
    assign _8643 = ~ _8642;
    assign _8638 = _1945[4:0];
    assign _8640 = _8638 == _3386;
    assign _8635 = _1945[5:5];
    assign _8637 = _8635 == _3994;
    assign _8641 = _8637 & _8640;
    assign _8644 = _8641 & _8643;
    assign _8645 = _8644 ? _1862 : _2645;
    assign _8646 = _5245 ? _8645 : _2645;
    assign _399 = _8646;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2645 <= _1887;
        else
            _2645 <= _399;
    end
    assign _8654 = _417[1:1];
    assign _8655 = ~ _8654;
    assign _8650 = _1945[4:0];
    assign _8652 = _8650 == _3392;
    assign _8647 = _1945[5:5];
    assign _8649 = _8647 == _3994;
    assign _8653 = _8649 & _8652;
    assign _8656 = _8653 & _8655;
    assign _8657 = _8656 ? _1862 : _2642;
    assign _8658 = _5245 ? _8657 : _2642;
    assign _400 = _8658;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2642 <= _1887;
        else
            _2642 <= _400;
    end
    assign _2646 = { _2642,
                     _2645 };
    assign _2647 = _2646[15:1];
    assign _2649 = { _3600,
                     _2647,
                     _3600 };
    assign _2652 = _2649 - _2651;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2655 <= _2351;
        else
            _2655 <= _2652;
    end
    assign _2656 = _2655[18:18];
    assign _2657 = ~ _2656;
    assign _2659 = { _2657,
                     _2658 };
    assign _2704 = _2659 < _2703;
    assign _2718 = _2704 & _2717;
    assign _1080 = g_mode == _3618;
    assign _2637 = _2064 | _1080;
    assign _2636 = _2622 & _2625;
    assign _2638 = _2636 & _2637;
    assign _2719 = _2638 & _2718;
    assign _2721 = _2719 & _2720;
    assign _8544 = _2721 | _2631;
    assign _8660 = _8544 ? _3994 : _5101;
    assign _8662 = _2806 ? _1650 : _8660;
    assign _8664 = _2873 ? _1650 : _8662;
    assign _401 = _8664;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5101 <= _1650;
        else
            _5101 <= _401;
    end
    assign _5097 = ~ _2599;
    assign _5098 = _2625 & _5097;
    assign _5102 = _5098 & _5101;
    assign _5104 = _5102 & _5103;
    assign _5108 = _5104 ? _5107 : _2615;
    assign _5096 = _2623 == _1878;
    assign _5112 = _5096 ? _5111 : _5108;
    assign _8665 = _2820 ? _6369 : g_sr_0;
    assign _8666 = _5121 ? g_sr_0 : _8665;
    assign _8667 = _2806 ? _8666 : g_sr_0;
    assign _8669 = _2873 ? _1779 : _8667;
    assign _402 = _8669;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_sr_0 <= _1779;
        else
            g_sr_0 <= _402;
    end
    assign _6368 = g_sr_0[14:0];
    assign _6369 = { _6368,
                     _5112 };
    assign _6377 = _6369 ^ _6376;
    assign _6385 = _6377 & _6384;
    assign _6387 = _6385 == _1779;
    assign _8677 = _417[1:1];
    assign _8678 = ~ _8677;
    assign _8673 = _1945[4:0];
    assign _8675 = _8673 == _3428;
    assign _8670 = _1945[5:5];
    assign _8672 = _8670 == _3994;
    assign _8676 = _8672 & _8675;
    assign _8679 = _8676 & _8678;
    assign _8680 = _8679 ? _1862 : _2855;
    assign _8681 = _5245 ? _8680 : _2855;
    assign _403 = _8681;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2855 <= _1887;
        else
            _2855 <= _403;
    end
    assign _6362 = _2855[6:6];
    assign _6363 = ~ _6362;
    assign _6364 = _6363 | g_hunt_0;
    assign _6388 = _6364 & _6387;
    assign _8683 = _6388 ? _1650 : g_hunt_0;
    assign _8684 = _2820 ? _8683 : g_hunt_0;
    assign _8685 = _5121 ? g_hunt_0 : _8684;
    assign _8686 = _2806 ? _8685 : g_hunt_0;
    assign _8688 = _2873 ? _8687 : _8686;
    assign _404 = _8688;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hunt_0 <= _1650;
        else
            g_hunt_0 <= _404;
    end
    assign _6418 = ~ g_hunt_0;
    assign _6417 = _2806 & _2820;
    assign _6419 = _6417 & _6418;
    assign _6421 = _6419 & _6420;
    assign _6422 = _6421 & _2915;
    assign _8704 = _6422 ? _8703 : _8701;
    assign _2820 = ~ _2819;
    assign _8705 = _2820 ? _8704 : _8701;
    assign _8706 = _5121 ? _8701 : _8705;
    assign _8697 = g_left_0 - _6446;
    assign _8698 = g_data_left_0 ? g_left_0 : _8697;
    assign _8699 = _2819 ? g_left_0 : _8698;
    assign _8700 = _2916 ? _8699 : g_left_0;
    assign _8701 = _2908 ? _8700 : g_left_0;
    assign _8707 = _2806 ? _8706 : _8701;
    assign _8709 = _8695 ? _8708 : _8707;
    assign _8711 = _2873 ? _3301 : _8709;
    assign _405 = _8711;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_left_0 <= _3301;
        else
            g_left_0 <= _405;
    end
    assign _2914 = g_left_0 == _3301;
    assign _2915 = ~ _2914;
    assign _2909 = _2819 | g_data_left_0;
    assign _2916 = _2909 | _2915;
    assign _8716 = _2916 ? _8715 : g_cnt_0;
    assign _8717 = _2908 ? _8716 : g_cnt_0;
    assign _8723 = _2806 ? _8722 : _8717;
    assign _8725 = _2873 ? _1779 : _8723;
    assign _406 = _8725;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_cnt_0 <= _1779;
        else
            g_cnt_0 <= _406;
    end
    assign g_data_left_0 = g_cnt_0 < _2845;
    assign _4977 = ~ _2819;
    assign _4978 = _4977 & g_data_left_0;
    assign _4981 = _4978 & _4980;
    assign _5011 = _2908 & _4981;
    assign _5013 = _5011 & _5012;
    assign _8726 = ~ _2054;
    assign _8727 = _2050 & _8726;
    assign _8728 = _8727 & _5013;
    assign _8732 = _8728 ? _1650 : _8730;
    assign _7384 = f_lane_cmd == _5217;
    assign _7379 = _975[3:3];
    assign _7380 = _7379 ^ f_slot;
    assign _7381 = _524 & _7380;
    assign _7382 = ~ _7381;
    assign _7385 = _7382 & _7384;
    assign _8734 = _7385 ? _1650 : _8732;
    assign _7410 = _975[3:3];
    assign _7411 = _7410 ^ f_slot;
    assign _7412 = _524 & _7411;
    assign _7413 = ~ _7412;
    assign _7414 = ~ _7413;
    assign _7415 = _3694 | _7414;
    assign _7416 = _3693 & _7415;
    assign _7407 = f_lane_cmd == _3958;
    assign _7402 = _975[3:3];
    assign _7403 = _7402 ^ f_slot;
    assign _7404 = _524 & _7403;
    assign _7405 = ~ _7404;
    assign _7408 = _7405 & _7407;
    assign _7409 = _7408 | _3689;
    assign _7417 = _7409 | _7416;
    assign _7400 = f_lane_cmd == _5216;
    assign _7395 = _975[3:3];
    assign _7396 = _7395 ^ f_slot;
    assign _7397 = _524 & _7396;
    assign _7398 = ~ _7397;
    assign _7401 = _7398 & _7400;
    assign _7418 = _7401 | _7417;
    assign _8736 = _7418 ? _1650 : _8734;
    assign _407 = _8736;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2069 <= _1650;
        else
            _2069 <= _407;
    end
    assign _8738 = _2069 | _8737;
    assign _408 = _8738;
    assign _2891 = ~ _2054;
    assign _8746 = _417[1:1];
    assign _8747 = ~ _8746;
    assign _8742 = _1945[4:0];
    assign _8744 = _8742 == _3548;
    assign _8739 = _1945[5:5];
    assign _8741 = _8739 == _3994;
    assign _8745 = _8741 & _8744;
    assign _8748 = _8745 & _8747;
    assign _8749 = _8748 ? _1862 : _2049;
    assign _8750 = _5245 ? _8749 : _2049;
    assign _409 = _8750;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2049 <= _1887;
        else
            _2049 <= _409;
    end
    assign _2050 = _2049[7:7];
    assign _2892 = _2050 & _2891;
    assign _2893 = _2062 & _2892;
    assign _2894 = _2893 & _408;
    assign _2895 = _2064 | _2894;
    assign _2897 = _2895 & _2896;
    assign _2908 = _2897 & _2907;
    assign _8768 = _2908 ? _8767 : g_run_0;
    assign _8786 = _2806 ? _8785 : _8768;
    assign _8788 = _2873 ? _1658 : _8786;
    assign _410 = _8788;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_run_0 <= _1658;
        else
            g_run_0 <= _410;
    end
    assign _2818 = g_run_0 == _2817;
    assign _8796 = _417[1:1];
    assign _8797 = ~ _8796;
    assign _8792 = _1945[4:0];
    assign _8794 = _8792 == _3416;
    assign _8789 = _1945[5:5];
    assign _8791 = _8789 == _3994;
    assign _8795 = _8791 & _8794;
    assign _8798 = _8795 & _8797;
    assign _8799 = _8798 ? _1862 : _2809;
    assign _8800 = _5245 ? _8799 : _2809;
    assign _411 = _8800;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2809 <= _1887;
        else
            _2809 <= _411;
    end
    assign _2810 = _2809[1:0];
    assign _2812 = _2810 == _3600;
    assign _2813 = ~ _2812;
    assign _2819 = _2813 & _2818;
    assign _5121 = _2819 & _5120;
    assign _8813 = _5121 ? _8802 : _8812;
    assign _8802 = _2631 ? _1650 : g_slip_0;
    assign _8814 = _2806 ? _8813 : _8802;
    assign _8816 = _2873 ? _1650 : _8814;
    assign _412 = _8816;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_slip_0 <= _1650;
        else
            g_slip_0 <= _412;
    end
    assign _2623 = _2053[4:3];
    assign _2625 = _2623 == _1879;
    assign _2621 = ~ _2599;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2618 <= _1650;
        else
            _2618 <= _2615;
    end
    assign _2611 = _542[7:7];
    assign _2610 = _542[6:6];
    assign _2609 = _542[5:5];
    assign _2608 = _542[4:4];
    assign _2607 = _542[3:3];
    assign _2606 = _542[2:2];
    assign _2605 = _542[1:1];
    assign _2604 = _542[0:0];
    assign _8824 = _417[1:1];
    assign _8825 = ~ _8824;
    assign _8820 = _1945[4:0];
    assign _8822 = _8820 == _3410;
    assign _8817 = _1945[5:5];
    assign _8819 = _8817 == _3994;
    assign _8823 = _8819 & _8822;
    assign _8826 = _8823 & _8825;
    assign _8827 = _8826 ? _1862 : _2602;
    assign _8828 = _5245 ? _8827 : _2602;
    assign _413 = _8828;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2602 <= _1887;
        else
            _2602 <= _413;
    end
    assign _2603 = _2602[5:3];
    always @* begin
        case (_2603)
        0:
            _2612 = _2604;
        1:
            _2612 = _2605;
        2:
            _2612 = _2606;
        3:
            _2612 = _2607;
        4:
            _2612 = _2608;
        5:
            _2612 = _2609;
        6:
            _2612 = _2610;
        default:
            _2612 = _2611;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2615 <= _1650;
        else
            _2615 <= _2612;
    end
    assign _2619 = _2615 ^ _2618;
    assign _2620 = _2054 & _2619;
    assign _2622 = _2620 & _2621;
    assign _2626 = _2622 & _2625;
    assign _2627 = _2626 & _2064;
    assign _2631 = _2627 & g_slip_0;
    assign _2632 = ~ _2631;
    assign _2771 = _2632 & _2770;
    assign _8836 = _417[1:1];
    assign _8837 = ~ _8836;
    assign _8832 = _1945[4:0];
    assign _8834 = _8832 == _3554;
    assign _8829 = _1945[5:5];
    assign _8831 = _8829 == _3994;
    assign _8835 = _8831 & _8834;
    assign _8838 = _8835 & _8837;
    assign _8839 = _8838 ? _1862 : _2596;
    assign _8840 = _5245 ? _8839 : _2596;
    assign _414 = _8840;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2596 <= _1887;
        else
            _2596 <= _414;
    end
    assign _2597 = _2596[3:3];
    assign _2598 = _2054 & _2597;
    assign _2593 = _2053[1:1];
    assign _2599 = _2593 | _2598;
    assign _2805 = _2599 ? _2804 : _2771;
    assign _8848 = _417[1:1];
    assign _8849 = ~ _8848;
    assign _8844 = _1945[4:0];
    assign _8846 = _8844 == _3404;
    assign _8841 = _1945[5:5];
    assign _8843 = _8841 == _3994;
    assign _8847 = _8843 & _8846;
    assign _8850 = _8847 & _8849;
    assign _8851 = _8850 ? _1862 : _2053;
    assign _8852 = _5245 ? _8851 : _2053;
    assign _415 = _8852;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2053 <= _1887;
        else
            _2053 <= _415;
    end
    assign _2054 = _2053[0:0];
    assign _2064 = g_mode == _1879;
    assign _2592 = _2064 & _2054;
    assign _2806 = _2592 & _2805;
    assign _8916 = _2806 ? _8915 : _8862;
    assign _2886 = f_lane_cmd == _5216;
    assign _2881 = _975[3:3];
    assign _2882 = _2881 ^ f_slot;
    assign _2883 = _524 & _2882;
    assign _2884 = ~ _2883;
    assign _2887 = _2884 & _2886;
    assign _8918 = _2887 ? _3600 : _8916;
    assign _8694 = f_lane_cmd == _4020;
    assign _8689 = _975[3:3];
    assign _8690 = _8689 ^ f_slot;
    assign _8691 = _524 & _8690;
    assign _8692 = ~ _8691;
    assign _8695 = _8692 & _8694;
    assign _8925 = _8695 ? _8924 : _8918;
    assign _2872 = f_lane_cmd == _5217;
    assign _2867 = _975[3:3];
    assign _2868 = _2867 ^ f_slot;
    assign _2869 = _524 & _2868;
    assign _2870 = ~ _2869;
    assign _2873 = _2870 & _2872;
    assign _8932 = _2873 ? _8931 : _8925;
    assign _3806 = _975[3:3];
    assign _3807 = _3806 ^ f_slot;
    assign _3808 = _524 & _3807;
    assign _3809 = ~ _3808;
    assign _3810 = ~ _3809;
    assign _3811 = _3694 | _3810;
    assign _3812 = _3693 & _3811;
    assign _3803 = f_lane_cmd == _3958;
    assign _3798 = _975[3:3];
    assign _3799 = _3798 ^ f_slot;
    assign _3800 = _524 & _3799;
    assign _3801 = ~ _3800;
    assign _3804 = _3801 & _3803;
    assign _3805 = _3804 | _3689;
    assign _3813 = _3805 | _3812;
    assign _8934 = _3813 ? _3600 : _8932;
    assign _416 = _8934;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_mode <= _3600;
        else
            g_mode <= _416;
    end
    assign _2062 = g_mode == _1878;
    assign _2065 = _2062 | _2064;
    assign _8935 = { _2065,
                     _1993 };
    assign _417 = _8935;
    assign _8943 = _417[0:0];
    assign _8944 = ~ _8943;
    assign _8939 = _1945[4:0];
    assign _8941 = _8939 == _3404;
    assign _8936 = _1945[5:5];
    assign _8938 = _8936 == _1650;
    assign _8942 = _8938 & _8941;
    assign _8945 = _8942 & _8944;
    assign _8946 = _8945 ? _1862 : _1981;
    assign _5244 = _1846 == _5216;
    assign _5245 = _1845 & _5244;
    assign _8947 = _5245 ? _8946 : _1981;
    assign _418 = _8947;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1981 <= _1887;
        else
            _1981 <= _418;
    end
    assign _1982 = _1981[0:0];
    assign _3836 = ~ _1982;
    assign _3837 = _1992 & _3836;
    assign _3839 = _3837 & _3838;
    assign _3841 = _3839 & _3840;
    assign _3845 = _3841 & _3844;
    assign _3846 = _3845 & _2448;
    assign _3849 = _3846 & _3848;
    assign _8968 = _3849 ? _3600 : _8966;
    assign _9022 = _2449 ? _9021 : _8968;
    assign _2529 = f_lane_cmd == _5050;
    assign _2524 = _975[2:2];
    assign _2525 = _2524 ^ f_slot;
    assign _2526 = _524 & _2525;
    assign _2527 = ~ _2526;
    assign _2530 = _2527 & _2529;
    assign _9024 = _2530 ? _3600 : _9022;
    assign _7921 = f_lane_cmd == _5221;
    assign _7916 = _975[2:2];
    assign _7917 = _7916 ^ f_slot;
    assign _7918 = _524 & _7917;
    assign _7919 = ~ _7918;
    assign _7922 = _7919 & _7921;
    assign _9031 = _7922 ? _9030 : _9024;
    assign _2515 = f_lane_cmd == _4027;
    assign _2510 = _975[2:2];
    assign _2511 = _2510 ^ f_slot;
    assign _2512 = _524 & _2511;
    assign _2513 = ~ _2512;
    assign _2516 = _2513 & _2515;
    assign _9038 = _2516 ? _9037 : _9031;
    assign _3860 = _975[2:2];
    assign _3861 = _3860 ^ f_slot;
    assign _3862 = _524 & _3861;
    assign _3863 = ~ _3862;
    assign _3864 = ~ _3863;
    assign _3694 = _523[3:3];
    assign _3865 = _3694 | _3864;
    assign _3866 = _3693 & _3865;
    assign _3744 = _1218[90:88];
    assign _3743 = _1212[90:88];
    assign _3742 = _1206[90:88];
    assign _3741 = _593[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3741;
        1:
            f_w_tx_pin = _3742;
        2:
            f_w_tx_pin = _3743;
        default:
            f_w_tx_pin = _3744;
        endcase
    end
    assign _8948 = ~ _3738;
    assign _8949 = _1796 & _8948;
    assign _8951 = _8949 ? f_w_tx_pin : _1658;
    assign f_lane_cmd = _8951;
    assign _3857 = f_lane_cmd == _3958;
    assign _8957 = _1862[5:0];
    assign _8955 = ~ _496;
    assign _8953 = _1945 == _5267;
    assign _8954 = _3933 & _8953;
    assign _8956 = _8954 & _8955;
    assign _8958 = _8956 ? _8957 : _975;
    assign _420 = _8958;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _975 <= _3301;
        else
            _975 <= _420;
    end
    assign _3852 = _975[2:2];
    assign _3853 = _3852 ^ f_slot;
    assign _3854 = _524 & _3853;
    assign _3855 = ~ _3854;
    assign _3858 = _3855 & _3857;
    assign _3859 = _3858 | _3689;
    assign _3867 = _3859 | _3866;
    assign _9040 = _3867 ? _3600 : _9038;
    assign _421 = _9040;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_mode_0 <= _3600;
        else
            g_mode_0 <= _421;
    end
    assign _1992 = g_mode_0 == _1879;
    assign _2229 = _1992 & _1982;
    assign _2449 = _2229 & _2448;
    assign _2464 = _2449 & _2463;
    assign _2469 = _2464 & _2468;
    assign _2490 = _2469 & g_data_left;
    assign _2503 = _2490 & _2502;
    assign g_rx_push_0 = _2503 & _2508;
    assign _2520 = g_rx_push_0 & _2519;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_push_r_0 <= _1650;
        else
            g_push_r_0 <= _2520;
    end
    assign _2577 = g_push_r_0 | _2576;
    assign _4732 = _2577 & _4731;
    assign _4745 = _4732 & _4744;
    assign _6745 = _4745 | _4796;
    assign _4733 = _1799[3:3];
    assign _6746 = _4733 & _6745;
    assign _422 = _6746;
    assign _5934 = _422 | _5933;
    assign _5936 = _5934 & _5935;
    assign _9041 = _5936 ^ _7642;
    assign _9047 = _9041 ? _9046 : _423;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9050 <= _3301;
        else
            _9050 <= _9047;
    end
    assign _423 = _9050;
    assign f_tx_empty = _423 == _3301;
    assign _985 = f_tx_empty | _984;
    assign _9067 = ~ _985;
    assign _4952 = _4930 == _1879;
    assign _4950 = _4930 == _1878;
    assign _4953 = _4950 | _4952;
    assign _2950 = _1218[102:100];
    assign _2949 = _1212[102:100];
    assign _2948 = _1206[102:100];
    assign _2947 = _593[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2947;
        1:
            f_w_rx_pin = _2948;
        2:
            f_w_rx_pin = _2949;
        default:
            f_w_rx_pin = _2950;
        endcase
    end
    assign _4945 = f_w_rx_pin[1:0];
    assign _4947 = _4945 == _3618;
    assign _3737 = _1218[87:87];
    assign _3736 = _1212[87:87];
    assign _3735 = _1206[87:87];
    assign _3734 = _593[87:87];
    always @* begin
        case (f_winner)
        0:
            _3738 = _3734;
        1:
            _3738 = _3735;
        2:
            _3738 = _3736;
        default:
            _3738 = _3737;
        endcase
    end
    assign _4943 = ~ _3738;
    assign _2957 = _1218[97:96];
    assign _2956 = _1212[97:96];
    assign _2955 = _1206[97:96];
    assign _2954 = _593[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2954;
        1:
            f_w_rx_op = _2955;
        2:
            f_w_rx_op = _2956;
        default:
            f_w_rx_op = _2957;
        endcase
    end
    assign _4941 = f_w_rx_op == _3600;
    assign _9057 = _1862[3:0];
    assign _9056 = _1862[7:6];
    assign _9058 = { _9056,
                     _9057 };
    assign _9054 = ~ _496;
    assign _9052 = _1945 == _5276;
    assign _9053 = _3933 & _9052;
    assign _9055 = _9053 & _9054;
    assign _9059 = _9055 ? _9058 : _2131;
    assign _424 = _9059;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2131 <= _3301;
        else
            _2131 <= _424;
    end
    assign _2946 = _2131[5:5];
    assign _4939 = _2946 & _1796;
    assign _4942 = _4939 & _4941;
    assign _4944 = _4942 & _4943;
    assign _4948 = _4944 & _4947;
    assign f_tb_load = _4948 & _4953;
    assign _9066 = ~ f_tb_load;
    assign _9068 = _9066 & _9067;
    assign _9072 = _9068 & _9071;
    assign _9063 = f_a_tx_op == _1879;
    assign _4931 = _658[28:27];
    assign _4929 = _1218[95:94];
    assign _4928 = _1212[95:94];
    assign _4927 = _1206[95:94];
    assign _4926 = _593[95:94];
    always @* begin
        case (f_winner)
        0:
            _4930 = _4926;
        1:
            _4930 = _4927;
        2:
            _4930 = _4928;
        default:
            _4930 = _4929;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4931 : _4930;
    assign _9061 = f_a_tx_op == _1878;
    assign _9064 = _9061 | _9063;
    assign _9065 = f_act_en & _9064;
    assign _9073 = _9065 ? _9072 : f_tx_last;
    assign _425 = _9073;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9076 <= _1650;
        else
            _9076 <= _425;
    end
    assign _9080 = _524 ? _9079 : _9076;
    assign f_tx_last = _9080;
    assign _1348 = _1206[62:62];
    assign _1347 = _1345 == _3947;
    assign _1349 = _1347 & _1348;
    assign _1350 = _1349 & f_tx_last;
    assign _1351 = ~ _1350;
    assign _1345 = _1206[61:58];
    always @* begin
        case (_1345)
        0:
            _1352 = _1351;
        1:
            _1352 = _968;
        2:
            _1352 = _969;
        3:
            _1352 = _970;
        4:
            _1352 = _985;
        5:
            _1352 = _992;
        6:
            _1352 = f_flag6;
        7:
            _1352 = f_match_a;
        8:
            _1352 = _1051;
        9:
            _1352 = _1059;
        10:
            _1352 = _1067;
        11:
            _1352 = _1075;
        12:
            _1352 = _1085;
        13:
            _1352 = f_flag13;
        14:
            _1352 = _1123;
        default:
            _1352 = f_flag15;
        endcase
    end
    assign _1353 = _1352 ^ _1348;
    assign _1340 = _1206[57:42];
    assign _1342 = _1340 == _1645;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1335 <= _1734;
        else
            _1335 <= _1332;
    end
    assign _1326 = _637[105:90];
    assign _1325 = _432[105:90];
    assign _1323 = f_beat == _5050;
    assign _1324 = f_in_fetch & _1323;
    assign _1327 = _1324 ? _1326 : _1325;
    assign _1328 = { gnd,
                     _1327 };
    assign _1329 = _1328 + _1307;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1332 <= _1734;
        else
            _1332 <= _1329;
    end
    assign _1336 = _524 ? _1335 : _1332;
    assign _1337 = _1336 < _1254;
    assign _1338 = ~ _1337;
    assign _1318 = _1206[41:26];
    assign _1320 = _1318 == _1779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1314 <= _1734;
        else
            _1314 <= _1311;
    end
    assign _1307 = { _1706,
                     _1306 };
    assign _1259 = _637[89:74];
    assign _1258 = _432[89:74];
    assign _1256 = f_beat == _5050;
    assign _1257 = f_in_fetch & _1256;
    assign _1260 = _1257 ? _1259 : _1258;
    assign _1261 = { gnd,
                     _1260 };
    assign _1308 = _1261 + _1307;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1311 <= _1734;
        else
            _1311 <= _1308;
    end
    assign _1315 = _524 ? _1314 : _1311;
    assign _1254 = { gnd,
                     _1251 };
    assign _1316 = _1254 < _1315;
    assign _1317 = ~ _1316;
    assign _1321 = _1317 | _1320;
    assign _1339 = _1321 & _1338;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9116 <= _1779;
        else
            _9116 <= _9113;
    end
    assign _9107 = { _1665,
                     _9106 };
    assign _9100 = f_pre_fix & f_tick;
    assign _9101 = { _9334,
                     _9100 };
    assign _9097 = _428 + _9331;
    assign _9093 = _428 == _1645;
    assign _9094 = ~ _9093;
    assign _9095 = f_tick & _9094;
    assign _9098 = _9095 ? _9097 : _428;
    assign _9090 = f_ent_rst[2:2];
    assign _9091 = f_pre_fix & _9090;
    assign _9102 = _9091 ? _9101 : _9098;
    assign _9088 = f_a_rst[2:2];
    assign _9089 = f_act_en & _9088;
    assign _9108 = _9089 ? _9107 : _9102;
    assign _9110 = f_start_ok ? _1779 : _9108;
    assign _427 = _9110;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9113 <= _1779;
        else
            _9113 <= _427;
    end
    assign _9117 = _524 ? _9116 : _9113;
    assign _428 = _9117;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9289 <= _1779;
        else
            _9289 <= _9286;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1627 <= _1658;
        else
            _1627 <= _1624;
    end
    assign _1613 = _1583[0:0];
    assign _1615 = _1613 ? _914 : _1658;
    assign _1610 = _1583[1:1];
    assign _1612 = _1610 ? _884 : _1658;
    assign _1616 = _1612 < _1615;
    assign _1617 = _1616 ? _1615 : _1612;
    assign _1605 = _1583[2:2];
    assign _1607 = _1605 ? _852 : _1658;
    assign _1602 = _1583[3:3];
    assign _1604 = _1602 ? _822 : _1658;
    assign _1608 = _1604 < _1607;
    assign _1609 = _1608 ? _1607 : _1604;
    assign _1618 = _1609 < _1617;
    assign _1619 = _1618 ? _1617 : _1609;
    assign _1595 = _1583[4:4];
    assign _1597 = _1595 ? _788 : _1658;
    assign _1592 = _1583[5:5];
    assign _1594 = _1592 ? _758 : _1658;
    assign _1598 = _1594 < _1597;
    assign _1599 = _1598 ? _1597 : _1594;
    assign _1587 = _1583[6:6];
    assign _1589 = _1587 ? _726 : _1658;
    assign _1582 = _637[39:32];
    assign _1581 = _467[39:32];
    assign _1579 = f_beat == _3958;
    assign _1580 = f_in_fetch & _1579;
    assign _1583 = _1580 ? _1582 : _1581;
    assign _1584 = _1583[7:7];
    assign _1586 = _1584 ? _696 : _1658;
    assign _1590 = _1586 < _1589;
    assign _1591 = _1590 ? _1589 : _1586;
    assign _1600 = _1591 < _1599;
    assign _1601 = _1600 ? _1599 : _1591;
    assign _1620 = _1601 < _1619;
    assign _1621 = _1620 ? _1619 : _1601;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1624 <= _1658;
        else
            _1624 <= _1621;
    end
    assign f_adjage3 = _524 ? _1627 : _1624;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1534 <= _1658;
        else
            _1534 <= _1531;
    end
    assign _1466 = _1436[0:0];
    assign _1468 = _1466 ? _914 : _1658;
    assign _1463 = _1436[1:1];
    assign _1465 = _1463 ? _884 : _1658;
    assign _1469 = _1465 < _1468;
    assign _1470 = _1469 ? _1468 : _1465;
    assign _1458 = _1436[2:2];
    assign _1460 = _1458 ? _852 : _1658;
    assign _1455 = _1436[3:3];
    assign _1457 = _1455 ? _822 : _1658;
    assign _1461 = _1457 < _1460;
    assign _1462 = _1461 ? _1460 : _1457;
    assign _1471 = _1462 < _1470;
    assign _1472 = _1471 ? _1470 : _1462;
    assign _1448 = _1436[4:4];
    assign _1450 = _1448 ? _788 : _1658;
    assign _1445 = _1436[5:5];
    assign _1447 = _1445 ? _758 : _1658;
    assign _1451 = _1447 < _1450;
    assign _1452 = _1451 ? _1450 : _1447;
    assign _1440 = _1436[6:6];
    assign _1442 = _1440 ? _726 : _1658;
    assign _1435 = _637[55:48];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9125 <= _9378;
        else
            _9125 <= _3241;
    end
    assign _9120 = f_beat == _5221;
    assign _9121 = _9120 ? _637 : _430;
    assign _9118 = _495 == _1878;
    assign _9122 = _9118 ? _9121 : _430;
    assign _429 = _9122;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3241 <= _9378;
        else
            _3241 <= _429;
    end
    assign _9126 = _524 ? _9125 : _3241;
    assign _430 = _9126;
    assign _1434 = _430[55:48];
    assign _1432 = f_beat == _5221;
    assign _1433 = f_in_fetch & _1432;
    assign _1436 = _1433 ? _1435 : _1434;
    assign _1437 = _1436[7:7];
    assign _1439 = _1437 ? _696 : _1658;
    assign _1443 = _1439 < _1442;
    assign _1444 = _1443 ? _1442 : _1439;
    assign _1453 = _1444 < _1452;
    assign _1454 = _1453 ? _1452 : _1444;
    assign _1473 = _1454 < _1472;
    assign _1474 = _1473 ? _1472 : _1454;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1531 <= _1658;
        else
            _1531 <= _1474;
    end
    assign f_adjage2 = _524 ? _1534 : _1531;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1366 <= _1658;
        else
            _1366 <= _1363;
    end
    assign _1298 = _1268[0:0];
    assign _1300 = _1298 ? _914 : _1658;
    assign _1295 = _1268[1:1];
    assign _1297 = _1295 ? _884 : _1658;
    assign _1301 = _1297 < _1300;
    assign _1302 = _1301 ? _1300 : _1297;
    assign _1290 = _1268[2:2];
    assign _1292 = _1290 ? _852 : _1658;
    assign _1287 = _1268[3:3];
    assign _1289 = _1287 ? _822 : _1658;
    assign _1293 = _1289 < _1292;
    assign _1294 = _1293 ? _1292 : _1289;
    assign _1303 = _1294 < _1302;
    assign _1304 = _1303 ? _1302 : _1294;
    assign _1280 = _1268[4:4];
    assign _1282 = _1280 ? _788 : _1658;
    assign _1277 = _1268[5:5];
    assign _1279 = _1277 ? _758 : _1658;
    assign _1283 = _1279 < _1282;
    assign _1284 = _1283 ? _1282 : _1279;
    assign _1272 = _1268[6:6];
    assign _1274 = _1272 ? _726 : _1658;
    assign _1267 = _637[71:64];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9134 <= _9378;
        else
            _9134 <= _3245;
    end
    assign _9129 = f_beat == _5050;
    assign _9130 = _9129 ? _637 : _432;
    assign _9127 = _495 == _1878;
    assign _9131 = _9127 ? _9130 : _432;
    assign _431 = _9131;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3245 <= _9378;
        else
            _3245 <= _431;
    end
    assign _9135 = _524 ? _9134 : _3245;
    assign _432 = _9135;
    assign _1266 = _432[71:64];
    assign _1264 = f_beat == _5050;
    assign _1265 = f_in_fetch & _1264;
    assign _1268 = _1265 ? _1267 : _1266;
    assign _1269 = _1268[7:7];
    assign _1271 = _1269 ? _696 : _1658;
    assign _1275 = _1271 < _1274;
    assign _1276 = _1275 ? _1274 : _1271;
    assign _1285 = _1276 < _1284;
    assign _1286 = _1285 ? _1284 : _1276;
    assign _1305 = _1286 < _1304;
    assign _1306 = _1305 ? _1304 : _1286;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1363 <= _1658;
        else
            _1363 <= _1306;
    end
    assign f_adjage1 = _524 ? _1366 : _1363;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1156 <= _1658;
        else
            _1156 <= _1153;
    end
    assign _912 = { _3600,
                    f_tick };
    assign _909 = { _3600,
                    f_tick };
    assign _906 = f_tage0 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9146 <= _1658;
        else
            _9146 <= _9143;
    end
    assign _9137 = _495 == _1879;
    assign _9139 = _9137 ? _1658 : f_tage0;
    assign _9136 = _495 == _1878;
    assign _9140 = _9136 ? _913 : _9139;
    assign _433 = _9140;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9143 <= _1658;
        else
            _9143 <= _433;
    end
    assign _9147 = _524 ? _9146 : _9143;
    assign f_tage0 = _9147;
    assign _901 = f_tage0 == _4020;
    assign _902 = ~ _901;
    assign _899 = f_changed[0:0];
    assign _903 = _899 & _902;
    assign _904 = _903 & f_tick;
    assign _907 = _904 ? _906 : f_tage0;
    assign _896 = f_changed[0:0];
    assign _897 = ~ _896;
    assign _895 = f_chg_now[0:0];
    assign _898 = _895 & _897;
    assign _910 = _898 ? _909 : _907;
    assign _892 = f_changed[0:0];
    assign _891 = f_chg_now[0:0];
    assign _893 = _891 | _892;
    assign _894 = f_pre_fix & _893;
    assign _913 = _894 ? _912 : _910;
    assign _888 = f_changed_all[0:0];
    assign _889 = f_in_fetch & _888;
    assign _914 = _889 ? _913 : _1658;
    assign _886 = _647[0:0];
    assign _915 = _886 ? _914 : _1658;
    assign _882 = { _3600,
                    f_tick };
    assign _879 = { _3600,
                    f_tick };
    assign _876 = f_tage1 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9158 <= _1658;
        else
            _9158 <= _9155;
    end
    assign _9149 = _495 == _1879;
    assign _9151 = _9149 ? _1658 : f_tage1;
    assign _9148 = _495 == _1878;
    assign _9152 = _9148 ? _883 : _9151;
    assign _435 = _9152;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9155 <= _1658;
        else
            _9155 <= _435;
    end
    assign _9159 = _524 ? _9158 : _9155;
    assign f_tage1 = _9159;
    assign _871 = f_tage1 == _4020;
    assign _872 = ~ _871;
    assign _869 = f_changed[1:1];
    assign _873 = _869 & _872;
    assign _874 = _873 & f_tick;
    assign _877 = _874 ? _876 : f_tage1;
    assign _866 = f_changed[1:1];
    assign _867 = ~ _866;
    assign _865 = f_chg_now[1:1];
    assign _868 = _865 & _867;
    assign _880 = _868 ? _879 : _877;
    assign _862 = f_changed[1:1];
    assign _861 = f_chg_now[1:1];
    assign _863 = _861 | _862;
    assign _864 = f_pre_fix & _863;
    assign _883 = _864 ? _882 : _880;
    assign _858 = f_changed_all[1:1];
    assign _859 = f_in_fetch & _858;
    assign _884 = _859 ? _883 : _1658;
    assign _856 = _647[1:1];
    assign _885 = _856 ? _884 : _1658;
    assign _916 = _885 < _915;
    assign _917 = _916 ? _915 : _885;
    assign _850 = { _3600,
                    f_tick };
    assign _847 = { _3600,
                    f_tick };
    assign _844 = f_tage2 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9170 <= _1658;
        else
            _9170 <= _9167;
    end
    assign _9161 = _495 == _1879;
    assign _9163 = _9161 ? _1658 : f_tage2;
    assign _9160 = _495 == _1878;
    assign _9164 = _9160 ? _851 : _9163;
    assign _437 = _9164;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9167 <= _1658;
        else
            _9167 <= _437;
    end
    assign _9171 = _524 ? _9170 : _9167;
    assign f_tage2 = _9171;
    assign _839 = f_tage2 == _4020;
    assign _840 = ~ _839;
    assign _837 = f_changed[2:2];
    assign _841 = _837 & _840;
    assign _842 = _841 & f_tick;
    assign _845 = _842 ? _844 : f_tage2;
    assign _834 = f_changed[2:2];
    assign _835 = ~ _834;
    assign _833 = f_chg_now[2:2];
    assign _836 = _833 & _835;
    assign _848 = _836 ? _847 : _845;
    assign _830 = f_changed[2:2];
    assign _829 = f_chg_now[2:2];
    assign _831 = _829 | _830;
    assign _832 = f_pre_fix & _831;
    assign _851 = _832 ? _850 : _848;
    assign _826 = f_changed_all[2:2];
    assign _827 = f_in_fetch & _826;
    assign _852 = _827 ? _851 : _1658;
    assign _824 = _647[2:2];
    assign _853 = _824 ? _852 : _1658;
    assign _820 = { _3600,
                    f_tick };
    assign _817 = { _3600,
                    f_tick };
    assign _814 = f_tage3 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9182 <= _1658;
        else
            _9182 <= _9179;
    end
    assign _9173 = _495 == _1879;
    assign _9175 = _9173 ? _1658 : f_tage3;
    assign _9172 = _495 == _1878;
    assign _9176 = _9172 ? _821 : _9175;
    assign _439 = _9176;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9179 <= _1658;
        else
            _9179 <= _439;
    end
    assign _9183 = _524 ? _9182 : _9179;
    assign f_tage3 = _9183;
    assign _809 = f_tage3 == _4020;
    assign _810 = ~ _809;
    assign _807 = f_changed[3:3];
    assign _811 = _807 & _810;
    assign _812 = _811 & f_tick;
    assign _815 = _812 ? _814 : f_tage3;
    assign _804 = f_changed[3:3];
    assign _805 = ~ _804;
    assign _803 = f_chg_now[3:3];
    assign _806 = _803 & _805;
    assign _818 = _806 ? _817 : _815;
    assign _800 = f_changed[3:3];
    assign _799 = f_chg_now[3:3];
    assign _801 = _799 | _800;
    assign _802 = f_pre_fix & _801;
    assign _821 = _802 ? _820 : _818;
    assign _796 = f_changed_all[3:3];
    assign _797 = f_in_fetch & _796;
    assign _822 = _797 ? _821 : _1658;
    assign _794 = _647[3:3];
    assign _823 = _794 ? _822 : _1658;
    assign _854 = _823 < _853;
    assign _855 = _854 ? _853 : _823;
    assign _918 = _855 < _917;
    assign _919 = _918 ? _917 : _855;
    assign _786 = { _3600,
                    f_tick };
    assign _783 = { _3600,
                    f_tick };
    assign _780 = f_tage4 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9194 <= _1658;
        else
            _9194 <= _9191;
    end
    assign _9185 = _495 == _1879;
    assign _9187 = _9185 ? _1658 : f_tage4;
    assign _9184 = _495 == _1878;
    assign _9188 = _9184 ? _787 : _9187;
    assign _441 = _9188;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9191 <= _1658;
        else
            _9191 <= _441;
    end
    assign _9195 = _524 ? _9194 : _9191;
    assign f_tage4 = _9195;
    assign _775 = f_tage4 == _4020;
    assign _776 = ~ _775;
    assign _773 = f_changed[4:4];
    assign _777 = _773 & _776;
    assign _778 = _777 & f_tick;
    assign _781 = _778 ? _780 : f_tage4;
    assign _770 = f_changed[4:4];
    assign _771 = ~ _770;
    assign _769 = f_chg_now[4:4];
    assign _772 = _769 & _771;
    assign _784 = _772 ? _783 : _781;
    assign _766 = f_changed[4:4];
    assign _765 = f_chg_now[4:4];
    assign _767 = _765 | _766;
    assign _768 = f_pre_fix & _767;
    assign _787 = _768 ? _786 : _784;
    assign _762 = f_changed_all[4:4];
    assign _763 = f_in_fetch & _762;
    assign _788 = _763 ? _787 : _1658;
    assign _760 = _647[4:4];
    assign _789 = _760 ? _788 : _1658;
    assign _756 = { _3600,
                    f_tick };
    assign _753 = { _3600,
                    f_tick };
    assign _750 = f_tage5 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9206 <= _1658;
        else
            _9206 <= _9203;
    end
    assign _9197 = _495 == _1879;
    assign _9199 = _9197 ? _1658 : f_tage5;
    assign _9196 = _495 == _1878;
    assign _9200 = _9196 ? _757 : _9199;
    assign _443 = _9200;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9203 <= _1658;
        else
            _9203 <= _443;
    end
    assign _9207 = _524 ? _9206 : _9203;
    assign f_tage5 = _9207;
    assign _745 = f_tage5 == _4020;
    assign _746 = ~ _745;
    assign _743 = f_changed[5:5];
    assign _747 = _743 & _746;
    assign _748 = _747 & f_tick;
    assign _751 = _748 ? _750 : f_tage5;
    assign _740 = f_changed[5:5];
    assign _741 = ~ _740;
    assign _739 = f_chg_now[5:5];
    assign _742 = _739 & _741;
    assign _754 = _742 ? _753 : _751;
    assign _736 = f_changed[5:5];
    assign _735 = f_chg_now[5:5];
    assign _737 = _735 | _736;
    assign _738 = f_pre_fix & _737;
    assign _757 = _738 ? _756 : _754;
    assign _732 = f_changed_all[5:5];
    assign _733 = f_in_fetch & _732;
    assign _758 = _733 ? _757 : _1658;
    assign _730 = _647[5:5];
    assign _759 = _730 ? _758 : _1658;
    assign _790 = _759 < _789;
    assign _791 = _790 ? _789 : _759;
    assign _724 = { _3600,
                    f_tick };
    assign _721 = { _3600,
                    f_tick };
    assign _718 = f_tage6 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9218 <= _1658;
        else
            _9218 <= _9215;
    end
    assign _9209 = _495 == _1879;
    assign _9211 = _9209 ? _1658 : f_tage6;
    assign _9208 = _495 == _1878;
    assign _9212 = _9208 ? _725 : _9211;
    assign _445 = _9212;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9215 <= _1658;
        else
            _9215 <= _445;
    end
    assign _9219 = _524 ? _9218 : _9215;
    assign f_tage6 = _9219;
    assign _713 = f_tage6 == _4020;
    assign _714 = ~ _713;
    assign _711 = f_changed[6:6];
    assign _715 = _711 & _714;
    assign _716 = _715 & f_tick;
    assign _719 = _716 ? _718 : f_tage6;
    assign _708 = f_changed[6:6];
    assign _709 = ~ _708;
    assign _707 = f_chg_now[6:6];
    assign _710 = _707 & _709;
    assign _722 = _710 ? _721 : _719;
    assign _704 = f_changed[6:6];
    assign _703 = f_chg_now[6:6];
    assign _705 = _703 | _704;
    assign _706 = f_pre_fix & _705;
    assign _725 = _706 ? _724 : _722;
    assign _700 = f_changed_all[6:6];
    assign _701 = f_in_fetch & _700;
    assign _726 = _701 ? _725 : _1658;
    assign _698 = _647[6:6];
    assign _727 = _698 ? _726 : _1658;
    assign _694 = { _3600,
                    f_tick };
    assign _691 = { _3600,
                    f_tick };
    assign _688 = f_tage7 + _4027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9230 <= _1658;
        else
            _9230 <= _9227;
    end
    assign _9221 = _495 == _1879;
    assign _9223 = _9221 ? _1658 : f_tage7;
    assign _9220 = _495 == _1878;
    assign _9224 = _9220 ? _695 : _9223;
    assign _447 = _9224;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9227 <= _1658;
        else
            _9227 <= _447;
    end
    assign _9231 = _524 ? _9230 : _9227;
    assign f_tage7 = _9231;
    assign _674 = f_tage7 == _4020;
    assign _675 = ~ _674;
    assign _672 = f_changed[7:7];
    assign _676 = _672 & _675;
    assign _686 = _676 & f_tick;
    assign _689 = _686 ? _688 : f_tage7;
    assign _669 = f_changed[7:7];
    assign _670 = ~ _669;
    assign _668 = f_chg_now[7:7];
    assign _671 = _668 & _670;
    assign _692 = _671 ? _691 : _689;
    assign _665 = f_changed[7:7];
    assign _664 = f_chg_now[7:7];
    assign _666 = _664 | _665;
    assign _667 = f_pre_fix & _666;
    assign _695 = _667 ? _694 : _692;
    assign _650 = f_changed_all[7:7];
    assign _651 = f_in_fetch & _650;
    assign _696 = _651 ? _695 : _1658;
    assign _646 = _637[87:80];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9239 <= _9378;
        else
            _9239 <= _3249;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _636 <= _9378;
        else
            _636 <= _481;
    end
    assign _637 = _524 ? _636 : _481;
    assign _9234 = f_beat == _4027;
    assign _9235 = _9234 ? _637 : _450;
    assign _9232 = _495 == _1878;
    assign _9236 = _9232 ? _9235 : _450;
    assign _449 = _9236;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3249 <= _9378;
        else
            _3249 <= _449;
    end
    assign _9240 = _524 ? _9239 : _3249;
    assign _450 = _9240;
    assign _645 = _450[87:80];
    assign _643 = f_beat == _4027;
    assign _644 = f_in_fetch & _643;
    assign _647 = _644 ? _646 : _645;
    assign _648 = _647[7:7];
    assign _697 = _648 ? _696 : _1658;
    assign _728 = _697 < _727;
    assign _729 = _728 ? _727 : _697;
    assign _792 = _729 < _791;
    assign _793 = _792 ? _791 : _729;
    assign _920 = _793 < _919;
    assign _921 = _920 ? _919 : _793;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1153 <= _1658;
        else
            _1153 <= _921;
    end
    assign f_adjage0 = _524 ? _1156 : _1153;
    always @* begin
        case (f_winner)
        0:
            _9104 = f_adjage0;
        1:
            _9104 = f_adjage1;
        2:
            _9104 = f_adjage2;
        default:
            _9104 = f_adjage3;
        endcase
    end
    assign _9106 = f_entry_now ? _1658 : _9104;
    assign _9280 = { _1665,
                     _9106 };
    assign _9276 = f_pre_fix & f_tick;
    assign _9277 = { _9334,
                     _9276 };
    assign _9273 = _456 + _9331;
    assign _9269 = _456 == _1645;
    assign _9270 = ~ _9269;
    assign _683 = 9'b111111111;
    assign _684 = _452 == _683;
    assign _680 = _452[5:0];
    assign _682 = _680 == _6566;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9250 <= _6125;
        else
            _9250 <= _9247;
    end
    assign _9241 = 9'b000000001;
    assign _9242 = _452 + _9241;
    assign _9244 = f_start_ok ? _6125 : _9242;
    assign _451 = _9244;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9247 <= _6125;
        else
            _9247 <= _451;
    end
    assign _9251 = _524 ? _9250 : _9247;
    assign _452 = _9251;
    assign _677 = _452[2:0];
    assign _679 = _677 == _4020;
    always @* begin
        case (_659)
        0:
            f_tick = vdd;
        1:
            f_tick = _679;
        2:
            f_tick = _682;
        default:
            f_tick = _684;
        endcase
    end
    assign _9271 = f_tick & _9270;
    assign _9274 = _9271 ? _9273 : _456;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9262 <= _1658;
        else
            _9262 <= _9259;
    end
    assign _9253 = _1796 ? _9085 : _1658;
    assign _9254 = f_in_eval ? _9253 : f_ent_rst;
    assign _9256 = f_start_ok ? _4020 : _9254;
    assign _453 = _9256;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9259 <= _1658;
        else
            _9259 <= _453;
    end
    assign _9263 = _524 ? _9262 : _9259;
    assign f_ent_rst = _9263;
    assign _9266 = f_ent_rst[1:1];
    assign _659 = _658[63:62];
    assign _661 = _659 == _3600;
    assign _662 = ~ _661;
    assign _656 = f_beat == _5050;
    assign _653 = _572[4:4];
    assign _654 = _653 & f_in_fetch;
    assign _657 = _654 & _656;
    assign f_pre_fix = _657 & _662;
    assign _9267 = f_pre_fix & _9266;
    assign _9278 = _9267 ? _9277 : _9274;
    assign _9264 = f_a_rst[1:1];
    assign _9265 = f_act_en & _9264;
    assign _9281 = _9265 ? _9280 : _9278;
    assign _9283 = f_start_ok ? _1779 : _9281;
    assign _455 = _9283;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9286 <= _1779;
        else
            _9286 <= _455;
    end
    assign _9290 = _524 ? _9289 : _9286;
    assign _456 = _9290;
    assign _1250 = _1206[25:24];
    always @* begin
        case (_1250)
        0:
            _1251 = f_clk0;
        1:
            _1251 = _456;
        2:
            _1251 = _428;
        default:
            _1251 = _428;
        endcase
    end
    assign _1253 = _1251 == _1645;
    assign _1343 = _1253 ? _1342 : _1339;
    assign _611 = { f_in_eval,
                    f_in_eval };
    assign _612 = { _611,
                    _611 };
    assign _613 = { _612,
                    _612 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9307 <= _1887;
        else
            _9307 <= _9304;
    end
    assign _1218 = f_rec[511:400];
    assign f_chgmask3 = _1218[23:16];
    assign _1212 = f_rec[399:288];
    assign f_chgmask2 = _1212[23:16];
    assign f_chgmask0 = _593[23:16];
    always @* begin
        case (f_winner)
        0:
            _9297 = f_chgmask0;
        1:
            _9297 = f_chgmask1;
        2:
            _9297 = f_chgmask2;
        default:
            _9297 = f_chgmask3;
        endcase
    end
    assign _9298 = _1796 ? _9297 : _1887;
    assign _9299 = ~ _9298;
    assign f_watch = _658[57:50];
    assign _9294 = ~ f_watch;
    assign _9295 = f_changed_all & _9294;
    assign _9300 = _9295 & _9299;
    assign _9291 = _572[0:0];
    assign _9292 = f_in_eval & _9291;
    assign _9301 = _9292 ? _9300 : _1887;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9304 <= _1887;
        else
            _9304 <= _9301;
    end
    assign _9308 = _524 ? _9307 : _9304;
    assign f_kept = _9308;
    assign _614 = f_kept & _613;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _607 <= _1887;
        else
            _607 <= _548;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _548 <= _1887;
        else
            _548 <= f_pins_s;
    end
    assign _608 = _524 ? _607 : _548;
    assign f_chg_now = f_pins_s ^ _608;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9321 <= _1887;
        else
            _9321 <= _9318;
    end
    assign _9310 = _495 == _1879;
    assign _9312 = _9310 ? _1887 : f_changed;
    assign _9309 = _495 == _1878;
    assign _9313 = _9309 ? f_changed_all : _9312;
    assign _9315 = f_start_ok ? _1887 : _9313;
    assign _458 = _9315;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9318 <= _1887;
        else
            _9318 <= _458;
    end
    assign _9322 = _524 ? _9321 : _9318;
    assign f_changed = _9322;
    assign _610 = f_changed | f_chg_now;
    assign f_changed_all = _610 | _614;
    assign _1244 = f_changed_all & f_chgmask1;
    assign _1246 = _1244 == _1887;
    assign _1247 = ~ _1246;
    assign f_chgmask1 = _1206[23:16];
    assign _1243 = f_chgmask1 == _1887;
    assign _1248 = _1243 | _1247;
    assign _1237 = _1206[7:0];
    assign _1235 = _1206[15:8];
    assign _461 = pins_in;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _542 <= _1887;
        else
            _542 <= _461;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pins_s <= _1887;
        else
            f_pins_s <= _542;
    end
    assign _1236 = f_pins_s ^ _1235;
    assign _1238 = _1236 & _1237;
    assign _1240 = _1238 == _1887;
    assign _1206 = f_rec[287:176];
    assign f_valid1 = _1206[111:111];
    assign _1241 = f_valid1 & _1240;
    assign _1249 = _1241 & _1248;
    assign _1344 = _1249 & _1343;
    assign _1354 = _1344 & _1353;
    assign _1396 = _1354 & _1395;
    assign _1397 = f_in_eval & _1396;
    assign _1401 = _1397 & _1400;
    assign f_fire1 = _1401 & _1233;
    assign _1575 = f_fire1 ? _1878 : _1573;
    assign f_winner = f_fire0 ? _3600 : _1575;
    always @* begin
        case (f_winner)
        0:
            _9085 = _9081;
        1:
            _9085 = _9082;
        2:
            _9085 = _9083;
        default:
            _9085 = _9084;
        endcase
    end
    assign f_a_rst = f_entry_now ? _9086 : _9085;
    assign _9323 = f_a_rst[0:0];
    assign _3698 = f_beat == _3958;
    assign f_in_fetch = _495 == _1878;
    assign f_entry_now = f_in_fetch & _3698;
    assign f_act_en = f_entry_now | _1796;
    assign _9324 = f_act_en & _9323;
    assign _9340 = _9324 ? _9339 : _9337;
    assign _9342 = f_start_ok ? _1779 : _9340;
    assign _462 = _9342;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9345 <= _1779;
        else
            _9345 <= _462;
    end
    assign _9349 = _524 ? _9348 : _9345;
    assign f_clk0 = _9349;
    assign _3265 = _658[33:32];
    always @* begin
        case (_3265)
        0:
            _3266 = f_clk0;
        1:
            _3266 = _456;
        2:
            _3266 = _428;
        default:
            _3266 = _428;
        endcase
    end
    assign _3264 = _658[49:34];
    assign _3267 = _3264 < _3266;
    assign _658 = f_rec[63:0];
    assign _3262 = _658[31:31];
    assign _3260 = ~ _1796;
    assign _3261 = f_in_eval & _3260;
    assign _3263 = _3261 & _3262;
    assign _3268 = _3263 & _3267;
    assign _3270 = _3268 & _3269;
    assign _3295 = _3270 | f_unexp_now;
    assign f_viol_now = _3295 | f_amb_now;
    assign _9355 = f_viol_now ? _9354 : f_beat;
    assign _9358 = _1796 ? _9357 : _9355;
    assign _9351 = _495 == _1879;
    assign _9359 = _9351 ? _9358 : f_beat;
    assign _9350 = _495 == _1878;
    assign _9362 = _9350 ? _9361 : _9359;
    assign _9364 = f_start_ok ? _1658 : _9362;
    assign _464 = _9364;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9367 <= _1658;
        else
            _9367 <= _464;
    end
    assign _9371 = _524 ? _9370 : _9367;
    assign f_beat = _9371;
    assign _9374 = f_beat == _3958;
    assign _9375 = _9374 ? _637 : _467;
    assign _9372 = _495 == _1878;
    assign _9376 = _9372 ? _9375 : _467;
    assign _466 = _9376;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3237 <= _9378;
        else
            _3237 <= _466;
    end
    assign _9380 = _524 ? _9379 : _3237;
    assign _467 = _9380;
    assign f_rec = { _467,
                     _430,
                     _432,
                     _450 };
    assign _593 = f_rec[175:64];
    assign f_valid0 = _593[111:111];
    assign _601 = f_valid0 & _600;
    assign _621 = _601 & _620;
    assign _959 = _621 & _958;
    assign _1142 = _959 & _1141;
    assign _1194 = _1142 & _1193;
    assign _1195 = f_in_eval & _1194;
    assign _1201 = _1195 & _1200;
    assign f_fire0 = _1201 & _1233;
    assign _1678 = f_fire0 | f_fire1;
    assign _1679 = _1678 | f_fire2;
    assign _1796 = _1679 | f_fire3;
    assign _9381 = ~ _1796;
    assign f_in_eval = _495 == _1879;
    assign _9382 = f_in_eval & _9381;
    assign _9383 = _9382 & f_viol_now;
    assign _9390 = _9383 & _9389;
    assign _468 = _9390;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3692 <= _1650;
        else
            _3692 <= _468;
    end
    assign _3693 = _524 & _3692;
    assign _3695 = _3693 & _3694;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3687 <= _1650;
        else
            _3687 <= _3684;
    end
    assign _3688 = _524 & _3687;
    assign _9393 = _1862[1:1];
    assign _9392 = _4892 == _3947;
    assign _9394 = _9392 ? _9393 : _1650;
    assign _9395 = _4890 ? _9394 : _1650;
    assign _469 = _9395;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3684 <= _1650;
        else
            _3684 <= _469;
    end
    assign _3689 = _3684 | _3688;
    assign f_stop_me = _3689 | _3695;
    assign _9687 = f_stop_me ? _3600 : _9685;
    assign _3676 = _3675 & _524;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3679 <= _1650;
        else
            _3679 <= _3676;
    end
    assign _3680 = f_slot & _3679;
    assign _3670 = _3669 & f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3673 <= _1650;
        else
            _3673 <= _3670;
    end
    assign _9397 = _4892 == _5038;
    assign _9398 = _9397 ? _1862 : _1799;
    assign _9399 = _4890 ? _9398 : _1799;
    assign _470 = _9399;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1799 <= _1887;
        else
            _1799 <= _470;
    end
    assign _1800 = _1799[2:2];
    assign _9409 = 8'b11111101;
    assign _9410 = _1862 & _9409;
    assign _9405 = _1945[3:0];
    assign _9407 = _9405 == _5410;
    assign _9402 = _1945[4:4];
    assign _9403 = ~ _9402;
    assign _9400 = _1945[5:5];
    assign _9401 = _3937 & _9400;
    assign _9404 = _9401 & _9403;
    assign _9408 = _9404 & _9407;
    assign _9411 = _9408 ? _9410 : _572;
    assign _471 = _9411;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _572 <= _1887;
        else
            _572 <= _471;
    end
    assign _3666 = _572[5:5];
    assign _3667 = _3666 & _1800;
    assign _3668 = ~ _3667;
    assign _9415 = _1862[5:0];
    assign _9412 = 16'b0000000001010100;
    assign _9413 = _1945 == _9412;
    assign _9414 = _3933 & _9413;
    assign _9416 = _9414 ? _9415 : _3659;
    assign _472 = _9416;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3659 <= _3301;
        else
            _3659 <= _472;
    end
    assign _3660 = { gnd,
                     _3659 };
    assign _3661 = _3660 < _2030;
    assign _9420 = _1862[5:0];
    assign _9417 = 16'b0000000001010011;
    assign _9418 = _1945 == _9417;
    assign _9419 = _3933 & _9418;
    assign _9421 = _9419 ? _9420 : _3654;
    assign _473 = _9421;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3654 <= _3301;
        else
            _3654 <= _473;
    end
    assign _3655 = { gnd,
                     _3654 };
    assign _3656 = _3655 < _2030;
    assign _3662 = _3656 & _3661;
    assign _3651 = ~ _524;
    assign _3663 = _3651 | _3662;
    assign _9424 = _1862[5:0];
    assign _9422 = 4'b0011;
    assign _9423 = _4892 == _9422;
    assign _9425 = _9423 ? _9424 : _3647;
    assign _9426 = _4890 ? _9425 : _3647;
    assign _474 = _9426;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3647 <= _3301;
        else
            _3647 <= _474;
    end
    assign _3648 = { gnd,
                     _3647 };
    assign _3649 = _3648 < _2030;
    assign _9429 = _1862[5:0];
    assign _9428 = _4892 == _5033;
    assign _9430 = _9428 ? _9429 : _3642;
    assign _9431 = _4890 ? _9430 : _3642;
    assign _475 = _9431;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3642 <= _3301;
        else
            _3642 <= _475;
    end
    assign gnd = 1'b0;
    assign _3643 = { gnd,
                     _3642 };
    assign _3644 = _3643 < _2030;
    assign _3650 = _3644 & _3649;
    assign _3664 = _3650 & _3663;
    assign _9438 = _9437 ? _1862 : _9434;
    assign _9439 = _5031 ? _9438 : _9434;
    assign _476 = _9439;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9434 <= _1887;
        else
            _9434 <= _476;
    end
    assign _9446 = _9445 ? _1862 : _9442;
    assign _9447 = _5031 ? _9446 : _9442;
    assign _477 = _9447;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9442 <= _1887;
        else
            _9442 <= _477;
    end
    assign _9454 = _9453 ? _1862 : _9450;
    assign _9455 = _5031 ? _9454 : _9450;
    assign _478 = _9455;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9450 <= _1887;
        else
            _9450 <= _478;
    end
    assign _9462 = _9461 ? _1862 : _9458;
    assign _9463 = _5031 ? _9462 : _9458;
    assign _479 = _9463;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9458 <= _1887;
        else
            _9458 <= _479;
    end
    assign _9650 = { _9458,
                     _9450,
                     _9442,
                     _9434 };
    assign _9648 = 32'b11111111111111111111111111111111;
    assign _9578 = 32'b11101101101110001000001100100000;
    assign _9576 = _9570[31:1];
    assign _9577 = { _1650,
                     _9576 };
    assign _9579 = _9577 ^ _9578;
    assign _9573 = _9570[31:1];
    assign _9574 = { _1650,
                     _9573 };
    assign _9566 = _9560[31:1];
    assign _9567 = { _1650,
                     _9566 };
    assign _9569 = _9567 ^ _9578;
    assign _9563 = _9560[31:1];
    assign _9564 = { _1650,
                     _9563 };
    assign _9556 = _9550[31:1];
    assign _9557 = { _1650,
                     _9556 };
    assign _9559 = _9557 ^ _9578;
    assign _9553 = _9550[31:1];
    assign _9554 = { _1650,
                     _9553 };
    assign _9546 = _9540[31:1];
    assign _9547 = { _1650,
                     _9546 };
    assign _9549 = _9547 ^ _9578;
    assign _9543 = _9540[31:1];
    assign _9544 = { _1650,
                     _9543 };
    assign _9536 = _9530[31:1];
    assign _9537 = { _1650,
                     _9536 };
    assign _9539 = _9537 ^ _9578;
    assign _9533 = _9530[31:1];
    assign _9534 = { _1650,
                     _9533 };
    assign _9526 = _9520[31:1];
    assign _9527 = { _1650,
                     _9526 };
    assign _9529 = _9527 ^ _9578;
    assign _9523 = _9520[31:1];
    assign _9524 = { _1650,
                     _9523 };
    assign _9516 = _9510[31:1];
    assign _9517 = { _1650,
                     _9516 };
    assign _9519 = _9517 ^ _9578;
    assign _9513 = _9510[31:1];
    assign _9514 = { _1650,
                     _9513 };
    assign _9506 = _9500[31:1];
    assign _9507 = { _1650,
                     _9506 };
    assign _9509 = _9507 ^ _9578;
    assign _9503 = _9500[31:1];
    assign _9504 = { _1650,
                     _9503 };
    assign _9497 = _481[127:120];
    assign _9496 = _481[119:112];
    assign _9495 = _481[111:104];
    assign _9494 = _481[103:96];
    assign _9493 = _481[95:88];
    assign _9492 = _481[87:80];
    assign _9491 = _481[79:72];
    assign _9490 = _481[71:64];
    assign _9489 = _481[63:56];
    assign _9488 = _481[55:48];
    assign _9487 = _481[47:40];
    assign _9486 = _481[39:32];
    assign _9485 = _481[31:24];
    assign _9484 = _481[23:16];
    assign _9483 = _481[15:8];
    assign _481 = ram_rec_rdata;
    assign _9482 = _481[7:0];
    assign _9479 = f_sw_cnt[3:0];
    assign _9481 = _9479 - _5038;
    always @* begin
        case (_9481)
        0:
            _9498 = _9482;
        1:
            _9498 = _9483;
        2:
            _9498 = _9484;
        3:
            _9498 = _9485;
        4:
            _9498 = _9486;
        5:
            _9498 = _9487;
        6:
            _9498 = _9488;
        7:
            _9498 = _9489;
        8:
            _9498 = _9490;
        9:
            _9498 = _9491;
        10:
            _9498 = _9492;
        11:
            _9498 = _9493;
        12:
            _9498 = _9494;
        13:
            _9498 = _9495;
        14:
            _9498 = _9496;
        default:
            _9498 = _9497;
        endcase
    end
    assign _9499 = { _577,
                     _9498 };
    assign _9476 = f_sw_cnt == _1665;
    assign _9477 = ~ _9476;
    assign _9581 = _9477 ? _9580 : _9474;
    assign _9474 = _9469 ? _9648 : _9472;
    assign _9582 = f_sweeping ? _9581 : _9474;
    assign _482 = _9582;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9472 <= _9648;
        else
            _9472 <= _482;
    end
    assign _9500 = _9472 ^ _9499;
    assign _9501 = _9500[0:0];
    assign _9510 = _9501 ? _9509 : _9504;
    assign _9511 = _9510[0:0];
    assign _9520 = _9511 ? _9519 : _9514;
    assign _9521 = _9520[0:0];
    assign _9530 = _9521 ? _9529 : _9524;
    assign _9531 = _9530[0:0];
    assign _9540 = _9531 ? _9539 : _9534;
    assign _9541 = _9540[0:0];
    assign _9550 = _9541 ? _9549 : _9544;
    assign _9551 = _9550[0:0];
    assign _9560 = _9551 ? _9559 : _9554;
    assign _9561 = _9560[0:0];
    assign _9570 = _9561 ? _9569 : _9564;
    assign _9571 = _9570[0:0];
    assign _9580 = _9571 ? _9579 : _9574;
    assign _9649 = _9580 ^ _9648;
    assign f_sw_match = _9649 == _9650;
    assign _9652 = f_sw_last ? f_sw_match : _9647;
    assign _9654 = _9635 ? _1650 : _9652;
    assign _1967 = ~ f_sweeping;
    assign _1966 = _1965 & _532;
    assign f_store_we = _1966 & _1967;
    assign _9642 = f_store_we | _9632;
    assign _9643 = _9642 | f_spec_we;
    assign _9645 = _9643 ? _1650 : f_image_valid;
    assign _9647 = _9469 ? _1650 : _9645;
    assign _2028 = 7'b1000000;
    assign _9595 = _2028 < _9585;
    assign _9589 = _1862[6:0];
    assign _9590 = _9588 ? _9589 : _9585;
    assign _9591 = _5031 ? _9590 : _9585;
    assign _483 = _9591;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9585 <= _1874;
        else
            _9585 <= _483;
    end
    assign _9593 = _9585 == _1874;
    assign _9596 = _9593 | _9595;
    assign _9598 = _9596 ? _2028 : _9585;
    assign _9599 = f_spec_we ? _9598 : _2030;
    assign _484 = _9599;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2030 <= _2028;
        else
            _2030 <= _484;
    end
    assign _2032 = { _2030,
                     _3301 };
    assign _9602 = 13'b0000000000001;
    assign _9603 = f_sw_cnt + _9602;
    assign _9601 = _9469 ? _1665 : f_sw_cnt;
    assign _9604 = f_sweeping ? _9603 : _9601;
    assign _485 = _9604;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_sw_cnt <= _1665;
        else
            f_sw_cnt <= _485;
    end
    assign f_sw_last = f_sw_cnt == _2032;
    assign _9638 = f_sw_last ? _1650 : _9628;
    assign _9586 = _1945[3:0];
    assign _9588 = _9586 == _5310;
    assign _9607 = _9588 ? _3994 : _1650;
    assign _9608 = _5031 ? _9607 : _1650;
    assign _486 = _9608;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5155 <= _1650;
        else
            _5155 <= _486;
    end
    assign f_spec_we = _5155 & _532;
    assign _9435 = _1945[3:0];
    assign _9437 = _9435 == _2142;
    assign _9611 = _9437 ? _3994 : _1650;
    assign _9443 = _1945[3:0];
    assign _9445 = _9443 == _2139;
    assign _9613 = _9445 ? _3994 : _9611;
    assign _9451 = _1945[3:0];
    assign _9453 = _9451 == _2136;
    assign _9615 = _9453 ? _3994 : _9613;
    assign _9459 = _1945[3:0];
    assign _9461 = _9459 == _2133;
    assign _9617 = _9461 ? _3994 : _9615;
    assign _5030 = _1945[4:4];
    assign _5027 = _1945[5:5];
    assign _5028 = ~ _5027;
    assign _5029 = _3937 & _5028;
    assign _5031 = _5029 & _5030;
    assign _9618 = _5031 ? _9617 : _1650;
    assign _487 = _9618;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9632 <= _1650;
        else
            _9632 <= _487;
    end
    assign _2220 = _1846 == _4027;
    assign _2221 = _1845 & _2220;
    assign _9621 = _2221 ? _3994 : _1650;
    assign _488 = _9621;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1965 <= _1650;
        else
            _1965 <= _488;
    end
    assign _9629 = _3635 | _1965;
    assign _9633 = _9629 | _9632;
    assign _9634 = _9633 | f_spec_we;
    assign _9635 = f_sweeping & _9634;
    assign _9640 = _9635 ? _1650 : _9638;
    assign _9468 = ~ f_sweeping;
    assign _9624 = _1862[4:4];
    assign _9623 = _4892 == _3947;
    assign _9625 = _9623 ? _9624 : _1650;
    assign _9626 = _4890 ? _9625 : _1650;
    assign _489 = _9626;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9466 <= _1650;
        else
            _9466 <= _489;
    end
    assign _9467 = _9466 & _532;
    assign _9469 = _9467 & _9468;
    assign _9628 = _9469 ? _3994 : f_sweeping;
    assign _9641 = f_sweeping ? _9640 : _9628;
    assign _490 = _9641;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_sweeping <= _1650;
        else
            f_sweeping <= _490;
    end
    assign _9655 = f_sweeping ? _9654 : _9647;
    assign _491 = _9655;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_image_valid <= _1650;
        else
            f_image_valid <= _491;
    end
    assign _9658 = _1862[0:0];
    assign _4892 = _1945[3:0];
    assign _9657 = _4892 == _3947;
    assign _9659 = _9657 ? _9658 : _1650;
    assign _4888 = _1945[4:4];
    assign _4889 = ~ _4888;
    assign _4885 = _1945[5:5];
    assign _4886 = ~ _4885;
    assign _3937 = _3933 & _3936;
    assign _4887 = _3937 & _4886;
    assign _4890 = _4887 & _4889;
    assign _9660 = _4890 ? _9659 : _1650;
    assign _492 = _9660;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3635 <= _1650;
        else
            _3635 <= _492;
    end
    assign _3639 = _3635 & f_image_valid;
    assign _3665 = _3639 & _3664;
    assign _3669 = _3665 & _3668;
    assign _3674 = _3669 | _3673;
    assign _9661 = ~ _979;
    assign _9662 = _524 & _9661;
    assign _493 = _9662;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _979 <= _1650;
        else
            _979 <= _493;
    end
    assign f_slot = _524 & _979;
    assign _3632 = ~ f_slot;
    assign _3675 = _3632 & _3674;
    assign f_start_ok = _3675 | _3680;
    assign _9689 = f_start_ok ? _1878 : _9687;
    assign _494 = _9689;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _528 <= _3600;
        else
            _528 <= _494;
    end
    assign _524 = _523[4:4];
    assign _9693 = _524 ? _9692 : _528;
    assign _495 = _9693;
    assign _520 = _495 == _3600;
    assign _532 = _520 & _531;
    assign _9694 = ~ _532;
    assign _496 = _9694;
    assign _9698 = ~ _496;
    assign _9696 = _1945 == _5262;
    assign _3932 = _1846 == _1658;
    assign _1844 = ~ _1843;
    assign _1839 = _1833 & _1838;
    assign _1845 = _1839 & _1844;
    assign _3933 = _1845 & _3932;
    assign _9697 = _3933 & _9696;
    assign _9699 = _9697 & _9698;
    assign _9703 = _9699 ? _9702 : _523;
    assign _497 = _9703;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _523 <= _3386;
        else
            _523 <= _497;
    end
    assign _9773 = _523[4:2];
    assign _9776 = { _9773,
                     _1658,
                     _9775 };
    assign _9772 = _1945[2:0];
    always @* begin
        case (_9772)
        0:
            _9791 = _9776;
        1:
            _9791 = _3069;
        2:
            _9791 = _9778;
        3:
            _9791 = _9780;
        4:
            _9791 = _9782;
        5:
            _9791 = _9784;
        6:
            _9791 = _9786;
        default:
            _9791 = _9790;
        endcase
    end
    assign _9769 = 13'b0000000001010;
    assign _9768 = _1945[15:3];
    assign _9770 = _9768 == _9769;
    assign _9792 = _9770 ? _9791 : _1887;
    assign _9766 = 16'b0000000001001010;
    assign _9767 = _1945 == _9766;
    assign _9795 = _9767 ? _9794 : _9792;
    assign _9765 = _1945 == _5276;
    assign _9800 = _9765 ? _9799 : _9795;
    assign _9763 = _1945 == _5274;
    assign _9801 = _9763 ? _2123 : _9800;
    assign _9722 = _1945[15:3];
    assign _9724 = { _9722,
                     _1658 };
    assign _9721 = _1945 + _9331;
    assign _9716 = _1945[2:0];
    assign _9718 = _9716 == _5217;
    assign _9715 = _1846 == _5221;
    assign _9719 = _9715 & _9718;
    assign _9725 = _9719 ? _9724 : _9721;
    assign _9711 = _1945[15:8];
    assign _9712 = { _9711,
                     _1862 };
    assign _9708 = _1945[7:0];
    assign _9709 = { _1862,
                     _9708 };
    assign _9707 = _1836 == _1878;
    assign _9710 = _9707 ? _9709 : _1945;
    assign _9705 = _1836 == _1879;
    assign _9713 = _9705 ? _9712 : _9710;
    assign _9726 = _1838 ? _9725 : _9713;
    assign _9727 = _1833 ? _9726 : _1945;
    assign _498 = _9727;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1945 <= _1779;
        else
            _1945 <= _498;
    end
    assign _3934 = _1945[15:6];
    assign _3936 = _3934 == _1662;
    assign _9892 = _3936 ? _9891 : _9801;
    assign _1846 = _1842[2:0];
    always @* begin
        case (_1846)
        0:
            _9916 = _9892;
        1:
            _9916 = _1887;
        2:
            _9916 = _9899;
        3:
            _9916 = _9909;
        4:
            _9916 = _1887;
        5:
            _9916 = _9912;
        6:
            _9916 = _1887;
        default:
            _9916 = _9915;
        endcase
    end
    assign _500 = mosi;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1858 <= _1650;
        else
            _1858 <= _500;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1861 <= _1650;
        else
            _1861 <= _1858;
    end
    assign _9728 = _1862[6:0];
    assign _9729 = _1827 ? _9728 : _1855;
    assign _501 = _9729;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1855 <= _1874;
        else
            _1855 <= _501;
    end
    assign _1862 = { _1855,
                     _1861 };
    assign _9735 = _1836 == _3600;
    assign _9736 = _9735 ? _1862 : _1842;
    assign _9737 = _1833 ? _9736 : _1842;
    assign _9739 = _9733 ? _1887 : _9737;
    assign _502 = _9739;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1842 <= _1887;
        else
            _1842 <= _502;
    end
    assign _1843 = _1842[7:7];
    assign _9744 = _1836 + _1878;
    assign _9741 = _1836 == _3618;
    assign _9742 = ~ _9741;
    assign _9745 = _9742 ? _9744 : _1836;
    assign _1832 = _1830 == _4020;
    assign _1833 = _1827 & _1832;
    assign _9746 = _1833 ? _9745 : _1836;
    assign _9748 = _9733 ? _3600 : _9746;
    assign _503 = _9748;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1836 <= _3600;
        else
            _1836 <= _503;
    end
    assign _1838 = _1836 == _3618;
    assign _9760 = _1838 & _1843;
    assign _9917 = _9760 ? _9916 : _1887;
    assign _9757 = _9756[6:0];
    assign _9759 = { _9757,
                     _1650 };
    assign _9750 = _1830 + _4027;
    assign _1826 = ~ _1825;
    assign _1822 = _1815 & _1821;
    assign _1827 = _1822 & _1826;
    assign _9751 = _1827 ? _9750 : _1830;
    assign _9753 = _9733 ? _1658 : _9751;
    assign _504 = _9753;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1830 <= _1658;
        else
            _1830 <= _504;
    end
    assign _5139 = _1830 == _1658;
    assign _9918 = _5139 ? _9917 : _9759;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1825 <= _1650;
        else
            _1825 <= _1821;
    end
    assign _506 = sck;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1818 <= _1650;
        else
            _1818 <= _506;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1821 <= _1650;
        else
            _1821 <= _1818;
    end
    assign _5132 = ~ _1821;
    assign _5133 = _1815 & _5132;
    assign _5134 = _5133 & _1825;
    assign _9919 = _5134 ? _9918 : _9756;
    assign _9732 = ~ _1814;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9731 <= vdd;
        else
            _9731 <= _1814;
    end
    assign _9733 = _9731 & _9732;
    assign _9923 = _9733 ? _9922 : _9919;
    assign _507 = _9923;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9756 <= _1887;
        else
            _9756 <= _507;
    end
    assign _9924 = _9756[7:7];
    assign vdd = 1'b1;
    assign _509 = clear;
    assign _511 = clock;
    assign _513 = cs_n;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1812 <= vdd;
        else
            _1812 <= _513;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1814 <= vdd;
        else
            _1814 <= _1812;
    end
    assign _1815 = ~ _1814;
    assign _9925 = _1815 & _9924;
    assign tr_gap = f_tr_gap;
    assign miso = _9925;
    assign irq = _3330;
    assign viol = _3299;
    assign entry = _3294;
    assign dbg = _3291;
    assign pins_out = _3217;
    assign pins_oe = _3215;
    assign ram_rec_addr = _3066;
    assign ram_rec_re = _3053;
    assign ram_rec_we = _3043;
    assign ram_rec_wdata = _3025;
    assign ram_rec_bm = _2218;
    assign ram_cov_addr = _1962;
    assign ram_cov_re = _1936;
    assign ram_cov_we = _1931;
    assign ram_cov_wdata = _1912;

endmodule
