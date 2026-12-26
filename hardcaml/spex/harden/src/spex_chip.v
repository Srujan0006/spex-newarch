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
    wire [31:0] _1916;
    wire [11:0] _1910;
    wire _1907;
    wire _1908;
    wire [11:0] _1909;
    wire _1911;
    wire [11:0] _1912;
    wire [11:0] _1913;
    wire [11:0] _1899;
    wire [11:0] _1676;
    wire [11:0] _1673;
    wire [12:0] _1670;
    wire [9:0] _1667;
    wire [12:0] _1668;
    wire [12:0] _1669;
    wire [2:0] _1663;
    wire [2:0] _1638;
    wire [2:0] _1639;
    wire [2:0] _2;
    reg [2:0] _1664;
    wire [12:0] _1665;
    wire [12:0] _1648;
    wire [12:0] _1646;
    wire [12:0] _1645;
    wire [15:0] _1640;
    wire _1644;
    wire [12:0] _1647;
    wire [12:0] _1649;
    wire [12:0] _3;
    reg [12:0] _1660;
    wire _1666;
    wire [12:0] _1671;
    wire [12:0] _1657;
    wire _1672;
    wire [11:0] _1675;
    wire _1655;
    wire _1652;
    wire [15:0] _1650;
    wire _1651;
    wire _1653;
    wire _4;
    reg _1656;
    wire [11:0] _1677;
    wire [11:0] _5;
    reg [11:0] _1900;
    wire [11:0] _1680;
    wire [15:0] _1678;
    wire _1679;
    wire [11:0] _1682;
    wire [11:0] _6;
    reg [11:0] _1897;
    wire _1901;
    wire _1902;
    wire [11:0] _1903;
    wire [11:0] _1894;
    wire _1904;
    wire [11:0] _1905;
    wire [7:0] _1892;
    wire _1893;
    wire [11:0] _1906;
    wire [7:0] _1890;
    wire [7:0] _1889;
    wire [1:0] _1884;
    wire [1:0] _1883;
    wire _7;
    reg f_s2_two;
    wire [1:0] _1885;
    wire [6:0] _1879;
    wire [8:0] _1886;
    wire [7:0] _1877;
    wire [8:0] _1878;
    wire [8:0] _1887;
    wire _1888;
    wire [7:0] _1891;
    wire [31:0] _1914;
    wire [31:0] _1856;
    wire [23:0] _1868;
    wire [31:0] _1869;
    wire [31:0] _1870;
    wire [31:0] _8;
    reg [31:0] _1857;
    wire [31:0] _1915;
    wire [31:0] _1917;
    wire _1935;
    wire _1936;
    wire _1940;
    wire _1933;
    wire _1928;
    wire _1926;
    wire _1924;
    wire _1922;
    wire _1921;
    wire _1923;
    wire _1925;
    wire _1927;
    wire _1929;
    wire f_host_cov_we;
    wire _1938;
    wire _1937;
    wire _1939;
    wire _1941;
    wire [7:0] _12;
    reg [7:0] _1966;
    wire [7:0] _13;
    reg [7:0] f_s2_addr;
    wire [7:0] _1954;
    wire [7:0] _1955;
    wire [7:0] _1956;
    wire [7:0] _14;
    reg [7:0] _1947;
    wire [7:0] _1957;
    wire [7:0] _1958;
    wire [7:0] _1959;
    wire [7:0] _1963;
    wire [7:0] _1967;
    wire _2222;
    wire _2221;
    wire _2220;
    wire _2219;
    wire _2218;
    wire _2217;
    wire _2216;
    wire _2214;
    wire _2215;
    wire _2212;
    wire _2213;
    wire _2210;
    wire _2211;
    wire _2208;
    wire _2209;
    wire _2205;
    wire _2206;
    wire _2207;
    wire _2202;
    wire _2203;
    wire _2204;
    wire _2198;
    wire _2199;
    wire _2200;
    wire _2201;
    wire _2194;
    wire _2195;
    wire _2196;
    wire _2197;
    wire _2190;
    wire _2189;
    wire _2191;
    wire _2188;
    wire _2192;
    wire [3:0] _2185;
    wire [3:0] _2181;
    wire [3:0] _2186;
    wire _2187;
    wire _2193;
    wire [15:0] _2223;
    wire [7:0] _2230;
    wire [7:0] _17;
    reg [7:0] _2229;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2593;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2950;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2993;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _3000;
    wire [7:0] _23;
    reg [7:0] _2999;
    wire [7:0] _3022;
    wire [7:0] _24;
    reg [7:0] _3021;
    wire [7:0] _3023;
    wire [7:0] _3024;
    wire [7:0] _3025;
    wire [7:0] _3026;
    wire [15:0] _3027;
    wire [31:0] _3028;
    wire [63:0] _3029;
    wire [127:0] _3030;
    wire _3048;
    wire _3046;
    wire _3032;
    wire _3031;
    wire _3033;
    wire _3034;
    wire _3047;
    wire _3056;
    wire _3050;
    wire _3054;
    wire _3055;
    wire _3057;
    wire _3049;
    wire _3058;
    wire [1:0] _3069;
    wire [7:0] _3070;
    wire [7:0] _3067;
    wire [11:0] _3059;
    wire [11:0] _3060;
    wire [11:0] _28;
    reg [11:0] _2184;
    wire [7:0] _3062;
    wire [7:0] _3061;
    wire [7:0] _3063;
    wire [7:0] _3068;
    wire [7:0] _3071;
    wire [7:0] _3218;
    wire [7:0] _3219;
    wire [7:0] _3220;
    wire [7:0] _3221;
    wire [7:0] _3222;
    wire [3:0] _3295;
    wire [3:0] _3264;
    wire [1:0] _3229;
    wire [3:0] _3233;
    wire [3:0] _3228;
    wire [1:0] _3223;
    reg [3:0] _3296;
    wire _9932;
    wire _9931;
    wire [7:0] _9933;
    wire [7:0] _3362;
    wire [7:0] _36;
    reg [7:0] _3341;
    wire [7:0] _37;
    wire [7:0] _9926;
    wire [4:0] _3577;
    wire _3578;
    wire _3579;
    reg [7:0] _3580;
    wire [4:0] _3571;
    wire _3572;
    wire _3573;
    reg [7:0] _3574;
    wire [4:0] _3565;
    wire _3566;
    wire _3567;
    reg [7:0] _3568;
    wire [4:0] _3559;
    wire _3560;
    wire _3561;
    reg [7:0] _3562;
    wire [4:0] _3553;
    wire _3554;
    wire _3555;
    reg [7:0] _3556;
    wire [4:0] _3547;
    wire _3548;
    wire _3549;
    reg [7:0] _3550;
    wire [4:0] _3541;
    wire _3542;
    wire _3543;
    reg [7:0] _3544;
    wire [4:0] _3535;
    wire _3536;
    wire _3537;
    reg [7:0] _3538;
    wire [4:0] _3529;
    wire _3530;
    wire _3531;
    reg [7:0] _3532;
    wire [4:0] _3523;
    wire _3524;
    wire _3525;
    reg [7:0] _3526;
    wire [4:0] _3517;
    wire _3518;
    wire _3519;
    reg [7:0] _3520;
    wire [4:0] _3511;
    wire _3512;
    wire _3513;
    reg [7:0] _3514;
    wire [4:0] _3505;
    wire _3506;
    wire _3507;
    reg [7:0] _3508;
    wire [4:0] _3499;
    wire _3500;
    wire _3501;
    reg [7:0] _3502;
    wire [4:0] _3493;
    wire _3494;
    wire _3495;
    reg [7:0] _3496;
    wire [4:0] _3487;
    wire _3488;
    wire _3489;
    reg [7:0] _3490;
    wire [4:0] _3481;
    wire _3482;
    wire _3483;
    reg [7:0] _3484;
    wire [4:0] _3475;
    wire _3476;
    wire _3477;
    reg [7:0] _3478;
    wire [4:0] _3469;
    wire _3470;
    wire _3471;
    reg [7:0] _3472;
    wire [4:0] _3463;
    wire _3464;
    wire _3465;
    reg [7:0] _3466;
    wire [4:0] _3457;
    wire _3458;
    wire _3459;
    reg [7:0] _3460;
    wire [4:0] _3451;
    wire _3452;
    wire _3453;
    reg [7:0] _3454;
    wire [4:0] _3445;
    wire _3446;
    wire _3447;
    reg [7:0] _3448;
    wire [4:0] _3439;
    wire _3440;
    wire _3441;
    reg [7:0] _3442;
    wire [4:0] _3433;
    wire _3434;
    wire _3435;
    reg [7:0] _3436;
    wire [4:0] _3427;
    wire _3428;
    wire _3429;
    reg [7:0] _3430;
    wire [4:0] _3421;
    wire _3422;
    wire _3423;
    reg [7:0] _3424;
    wire [4:0] _3415;
    wire _3416;
    wire _3417;
    reg [7:0] _3418;
    wire [4:0] _3409;
    wire _3410;
    wire _3411;
    reg [7:0] _3412;
    wire [4:0] _3403;
    wire _3404;
    wire _3405;
    reg [7:0] _3406;
    wire [4:0] _3397;
    wire _3398;
    wire _3399;
    reg [7:0] _3400;
    wire [4:0] _3391;
    wire [4:0] _3373;
    wire [4:0] _3374;
    wire [4:0] _3368;
    wire [4:0] _3369;
    wire [4:0] _3375;
    reg [4:0] _3378;
    wire [4:0] _38;
    wire _3392;
    wire _3393;
    reg [7:0] _3394;
    wire [4:0] _3387;
    wire [4:0] _3388;
    wire [4:0] _39;
    reg [4:0] _3372;
    reg [7:0] _3581;
    wire [7:0] _40;
    wire [7:0] _9923;
    wire [7:0] _9917;
    wire [7:0] _9916;
    wire [7:0] _9915;
    wire [7:0] _9914;
    wire [7:0] _9913;
    wire [1:0] _3623;
    wire _3624;
    wire _3625;
    wire [47:0] _3622;
    reg [47:0] _3626;
    wire _3618;
    wire _3619;
    reg [47:0] _3620;
    wire _3612;
    wire _3613;
    reg [47:0] _3614;
    wire [1:0] _3605;
    wire [1:0] _3590;
    wire [1:0] _3591;
    wire [1:0] _41;
    reg [1:0] _3588;
    wire _3606;
    wire _3607;
    reg [47:0] _3608;
    wire [1:0] _3601;
    wire [1:0] _3602;
    wire [1:0] _42;
    reg [1:0] _3599;
    reg [47:0] _3627;
    wire [47:0] _43;
    wire [7:0] _9912;
    wire [2:0] _9911;
    reg [7:0] _9918;
    wire [7:0] _9920;
    wire [7:0] _9909;
    wire [7:0] _9908;
    wire [7:0] _9907;
    wire [31:0] _45;
    wire _3628;
    wire _3629;
    wire [31:0] _3631;
    wire [31:0] _46;
    wire [7:0] _9906;
    wire [1:0] _9905;
    reg [7:0] _9910;
    wire [3:0] _3952;
    wire _3989;
    wire _3990;
    wire _3987;
    wire _3991;
    reg [7:0] _3981;
    wire [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _3080;
    wire [7:0] _3081;
    wire [7:0] _3734;
    wire [7:0] _3732;
    wire [7:0] _3731;
    wire [7:0] _3730;
    wire [7:0] _3729;
    reg [7:0] _3733;
    wire [7:0] _3735;
    wire [7:0] _3736;
    wire [7:0] _3727;
    wire [7:0] _3728;
    wire [7:0] _3737;
    wire [7:0] _3778;
    wire _3634;
    reg [7:0] _3635;
    wire [7:0] _47;
    wire [7:0] _3636;
    wire [7:0] _48;
    wire [7:0] _3779;
    wire [7:0] _3781;
    wire [7:0] _3783;
    wire [7:0] _49;
    reg [7:0] _3786;
    wire [7:0] _50;
    wire [1:0] _3075;
    wire [3:0] _3076;
    wire [7:0] _3077;
    wire [7:0] _3078;
    wire [7:0] _3079;
    wire [7:0] f_poe;
    wire [7:0] _3974;
    reg [7:0] _3977;
    wire [7:0] _3967;
    reg _3215;
    wire _3213;
    wire _3212;
    wire _3210;
    wire _3211;
    wire _3209;
    wire _3208;
    wire _3207;
    wire [2:0] _3206;
    reg _3214;
    wire _3205;
    wire _3216;
    reg _3203;
    wire _3201;
    wire _3200;
    wire _3198;
    wire _3199;
    wire _3197;
    wire _3196;
    wire _3195;
    wire [2:0] _3194;
    reg _3202;
    wire _3193;
    wire _3204;
    reg _3191;
    wire _3189;
    wire _3188;
    wire _3186;
    wire _3187;
    wire _3185;
    wire _3184;
    wire _3183;
    wire [2:0] _3182;
    reg _3190;
    wire _3181;
    wire _3192;
    reg _3179;
    wire _3177;
    wire _3176;
    wire _3174;
    wire _3175;
    wire _3173;
    wire _3172;
    wire _3171;
    wire [2:0] _3170;
    reg _3178;
    wire _3169;
    wire _3180;
    reg _3167;
    wire _3165;
    wire _3164;
    wire _3162;
    wire _3163;
    wire _3161;
    wire _3160;
    wire _3159;
    wire [2:0] _3158;
    reg _3166;
    wire _3157;
    wire _3168;
    reg _3155;
    wire _3153;
    wire _3152;
    wire _3150;
    wire _3151;
    wire _3149;
    wire _3148;
    wire _3147;
    wire [2:0] _3146;
    reg _3154;
    wire _3145;
    wire _3156;
    reg _3143;
    wire _3141;
    wire _3140;
    wire _3138;
    wire _3139;
    wire _3137;
    wire _3136;
    wire _3135;
    wire [2:0] _3134;
    reg _3142;
    wire _3133;
    wire _3144;
    wire _3837;
    wire _3834;
    wire _3835;
    wire _3836;
    wire _3838;
    wire _3840;
    wire _51;
    reg _3129;
    wire _3126;
    wire f_lane1_ck;
    wire _3891;
    wire _3888;
    wire _3889;
    wire _3890;
    wire _3892;
    wire _3894;
    wire _52;
    reg _3124;
    wire _3121;
    wire f_lane0_ck;
    reg _3131;
    wire _3119;
    wire _3118;
    wire _3114;
    wire _3115;
    wire _3113;
    wire _3112;
    wire [7:0] _3106;
    wire [7:0] _3107;
    wire [3:0] _3924;
    wire [7:0] _3926;
    wire [5:0] _3920;
    wire [7:0] _3922;
    wire [6:0] _3916;
    wire [7:0] _3918;
    wire _3915;
    wire [7:0] _3919;
    wire _3914;
    wire [7:0] _3923;
    wire _3913;
    wire [7:0] _3927;
    wire [7:0] _3928;
    wire [7:0] _3777;
    wire [7:0] _3911;
    wire [7:0] _3907;
    wire [7:0] _3905;
    wire [7:0] _3904;
    wire [7:0] _3903;
    wire [7:0] _3902;
    reg [7:0] _3906;
    wire [7:0] _3908;
    wire [7:0] _3909;
    wire [7:0] f_a_mask;
    wire [7:0] _3900;
    wire [7:0] _3901;
    wire [7:0] _3910;
    wire [7:0] _3912;
    wire [7:0] _3929;
    wire _3897;
    reg [7:0] _3898;
    wire [7:0] _53;
    wire [7:0] _3899;
    wire [7:0] _54;
    wire _3709;
    wire [7:0] _3930;
    wire [7:0] _3932;
    wire [7:0] _55;
    reg [7:0] _3935;
    wire [7:0] _56;
    wire [1:0] _3101;
    wire [3:0] _3102;
    wire [7:0] _3103;
    wire [7:0] _3104;
    wire [7:0] _3105;
    wire [7:0] f_pout;
    wire _3109;
    wire [23:0] _3099;
    wire [2:0] _3100;
    reg _3120;
    wire [5:0] _3944;
    wire [5:0] _3943;
    wire _3945;
    wire _3946;
    wire [7:0] _3947;
    wire [7:0] _57;
    reg [7:0] _3088;
    wire _3089;
    wire _3132;
    wire [7:0] _3217;
    wire [7:0] _58;
    wire [7:0] _3968;
    reg [7:0] _3971;
    wire [7:0] _3978;
    wire [7:0] _3982;
    wire _3984;
    wire _3985;
    wire [2:0] _3963;
    wire _3964;
    wire _3965;
    wire _3962;
    wire _3966;
    wire _3958;
    wire [5:0] _3956;
    wire _3957;
    wire _3959;
    wire _3955;
    wire _3960;
    wire [3:0] f_trip_now;
    wire [3:0] _3993;
    wire [3:0] _3995;
    wire [3:0] _59;
    reg [3:0] trip_r;
    wire [3:0] _60;
    wire _3999;
    wire _4000;
    wire _4001;
    wire _4003;
    wire _61;
    reg _3998;
    wire _62;
    wire _63;
    wire [7:0] _9899;
    wire [7:0] _9897;
    wire [7:0] _9896;
    wire [7:0] _9895;
    wire [31:0] _4718;
    wire _4716;
    wire [31:0] _4719;
    wire _4708;
    wire [31:0] _4711;
    wire _4700;
    wire [31:0] _4703;
    wire _4692;
    wire [31:0] _4695;
    wire _4684;
    wire [31:0] _4687;
    wire _4676;
    wire [31:0] _4679;
    wire _4668;
    wire [31:0] _4671;
    wire _4660;
    wire [31:0] _4663;
    wire _4652;
    wire [31:0] _4655;
    wire _4644;
    wire [31:0] _4647;
    wire _4636;
    wire [31:0] _4639;
    wire _4628;
    wire [31:0] _4631;
    wire _4620;
    wire [31:0] _4623;
    wire _4612;
    wire [31:0] _4615;
    wire _4604;
    wire [31:0] _4607;
    wire _4596;
    wire [31:0] _4599;
    wire _4588;
    wire [31:0] _4591;
    wire _4580;
    wire [31:0] _4583;
    wire _4572;
    wire [31:0] _4575;
    wire _4564;
    wire [31:0] _4567;
    wire [7:0] _4556;
    wire [3:0] _4539;
    wire [27:0] _4011;
    wire [27:0] _4013;
    wire [27:0] _4014;
    wire [3:0] _4008;
    wire [3:0] _4007;
    wire _4009;
    wire [27:0] _4015;
    wire [27:0] _64;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4536;
    wire [3:0] _4533;
    reg [2:0] _4040;
    wire [2:0] _4032;
    wire [2:0] _4030;
    wire [2:0] _4025;
    wire _4026;
    wire _4027;
    wire _4024;
    wire _4028;
    wire [2:0] _4031;
    wire _4021;
    wire _4022;
    wire _4019;
    wire _4018;
    wire _4020;
    wire _4023;
    wire [2:0] _4033;
    wire _4017;
    wire [2:0] _4034;
    wire [2:0] _65;
    reg [2:0] _4037;
    wire [2:0] _4041;
    wire [2:0] _66;
    wire _4524;
    wire [2:0] _4526;
    reg [2:0] _4065;
    wire [2:0] _4055;
    wire _4051;
    wire _4052;
    wire _4049;
    wire _4053;
    wire [2:0] _4056;
    wire _4046;
    wire _4047;
    wire _4044;
    wire _4043;
    wire _4045;
    wire _4048;
    wire [2:0] _4058;
    wire _4042;
    wire [2:0] _4059;
    wire [2:0] _67;
    reg [2:0] _4062;
    wire [2:0] _4066;
    wire [2:0] _68;
    wire _4521;
    wire [2:0] _4523;
    wire [2:0] _4527;
    reg [2:0] _4090;
    wire [2:0] _4080;
    wire _4076;
    wire _4077;
    wire _4074;
    wire _4078;
    wire [2:0] _4081;
    wire _4071;
    wire _4072;
    wire _4069;
    wire _4068;
    wire _4070;
    wire _4073;
    wire [2:0] _4083;
    wire _4067;
    wire [2:0] _4084;
    wire [2:0] _69;
    reg [2:0] _4087;
    wire [2:0] _4091;
    wire [2:0] _70;
    wire _4517;
    wire [2:0] _4519;
    reg [2:0] _4115;
    wire [2:0] _4105;
    wire _4101;
    wire _4102;
    wire _4099;
    wire _4103;
    wire [2:0] _4106;
    wire _4096;
    wire _4097;
    wire _4094;
    wire _4093;
    wire _4095;
    wire _4098;
    wire [2:0] _4108;
    wire _4092;
    wire [2:0] _4109;
    wire [2:0] _71;
    reg [2:0] _4112;
    wire [2:0] _4116;
    wire [2:0] _72;
    wire _4514;
    wire [2:0] _4516;
    wire [2:0] _4520;
    wire [2:0] _4528;
    reg [2:0] _4140;
    wire [2:0] _4130;
    wire _4126;
    wire _4127;
    wire _4124;
    wire _4128;
    wire [2:0] _4131;
    wire _4121;
    wire _4122;
    wire _4119;
    wire _4118;
    wire _4120;
    wire _4123;
    wire [2:0] _4133;
    wire _4117;
    wire [2:0] _4134;
    wire [2:0] _73;
    reg [2:0] _4137;
    wire [2:0] _4141;
    wire [2:0] _74;
    wire _4509;
    wire [2:0] _4511;
    reg [2:0] _4165;
    wire [2:0] _4155;
    wire _4151;
    wire _4152;
    wire _4149;
    wire _4153;
    wire [2:0] _4156;
    wire _4146;
    wire _4147;
    wire _4144;
    wire _4143;
    wire _4145;
    wire _4148;
    wire [2:0] _4158;
    wire _4142;
    wire [2:0] _4159;
    wire [2:0] _75;
    reg [2:0] _4162;
    wire [2:0] _4166;
    wire [2:0] _76;
    wire _4506;
    wire [2:0] _4508;
    wire [2:0] _4512;
    reg [2:0] _4190;
    wire [2:0] _4180;
    wire _4176;
    wire _4177;
    wire _4174;
    wire _4178;
    wire [2:0] _4181;
    wire _4171;
    wire _4172;
    wire _4169;
    wire _4168;
    wire _4170;
    wire _4173;
    wire [2:0] _4183;
    wire _4167;
    wire [2:0] _4184;
    wire [2:0] _77;
    reg [2:0] _4187;
    wire [2:0] _4191;
    wire [2:0] _78;
    wire _4502;
    wire [2:0] _4504;
    reg [2:0] _4215;
    wire [2:0] _4205;
    wire _4201;
    wire _4202;
    wire _4199;
    wire _4203;
    wire [2:0] _4206;
    wire _4196;
    wire _4197;
    wire _4194;
    wire _4193;
    wire _4195;
    wire _4198;
    wire [2:0] _4208;
    wire _4192;
    wire [2:0] _4209;
    wire [2:0] _79;
    reg [2:0] _4212;
    wire [2:0] _4216;
    wire [2:0] _80;
    wire _4499;
    wire [2:0] _4501;
    wire [2:0] _4505;
    wire [2:0] _4513;
    wire [2:0] _4529;
    wire _4494;
    wire _4493;
    wire _4495;
    wire _4491;
    wire _4490;
    wire _4492;
    wire _4496;
    wire _4487;
    wire _4486;
    wire _4488;
    wire _4484;
    wire _4483;
    wire _4485;
    wire _4489;
    wire _4497;
    wire [2:0] _4530;
    reg [2:0] _4242;
    wire [2:0] _4232;
    wire _4228;
    wire _4229;
    wire _4226;
    wire _4230;
    wire [2:0] _4233;
    wire _4223;
    wire _4224;
    wire _4222;
    wire _4225;
    wire [2:0] _4235;
    wire _4219;
    wire [2:0] _4221;
    wire _4217;
    wire [2:0] _4236;
    wire [2:0] _81;
    reg [2:0] _4239;
    wire [2:0] _4243;
    wire [2:0] _82;
    wire _4472;
    wire _4471;
    wire _4473;
    wire [2:0] _4475;
    reg [2:0] _4268;
    wire [2:0] _4258;
    wire _4254;
    wire _4255;
    wire _4252;
    wire _4256;
    wire [2:0] _4259;
    wire _4249;
    wire _4250;
    wire _4248;
    wire _4251;
    wire [2:0] _4261;
    wire _4245;
    wire [2:0] _4247;
    wire _4244;
    wire [2:0] _4262;
    wire [2:0] _83;
    reg [2:0] _4265;
    wire [2:0] _4269;
    wire [2:0] _84;
    wire _4467;
    wire _4466;
    wire _4468;
    wire [2:0] _4470;
    wire _4476;
    wire [2:0] _4477;
    reg [2:0] _4294;
    wire [2:0] _4284;
    wire _4280;
    wire _4281;
    wire _4278;
    wire _4282;
    wire [2:0] _4285;
    wire _4275;
    wire _4276;
    wire _4274;
    wire _4277;
    wire [2:0] _4287;
    wire _4271;
    wire [2:0] _4273;
    wire _4270;
    wire [2:0] _4288;
    wire [2:0] _85;
    reg [2:0] _4291;
    wire [2:0] _4295;
    wire [2:0] _86;
    wire _4460;
    wire _4459;
    wire _4461;
    wire [2:0] _4463;
    reg [2:0] _4320;
    wire [2:0] _4310;
    wire _4306;
    wire _4307;
    wire _4304;
    wire _4308;
    wire [2:0] _4311;
    wire _4301;
    wire _4302;
    wire _4300;
    wire _4303;
    wire [2:0] _4313;
    wire _4297;
    wire [2:0] _4299;
    wire _4296;
    wire [2:0] _4314;
    wire [2:0] _87;
    reg [2:0] _4317;
    wire [2:0] _4321;
    wire [2:0] _88;
    wire _4455;
    wire _4454;
    wire _4456;
    wire [2:0] _4458;
    wire _4464;
    wire [2:0] _4465;
    wire _4478;
    wire [2:0] _4479;
    reg [2:0] _4346;
    wire [2:0] _4336;
    wire _4332;
    wire _4333;
    wire _4330;
    wire _4334;
    wire [2:0] _4337;
    wire _4327;
    wire _4328;
    wire _4326;
    wire _4329;
    wire [2:0] _4339;
    wire _4323;
    wire [2:0] _4325;
    wire _4322;
    wire [2:0] _4340;
    wire [2:0] _89;
    reg [2:0] _4343;
    wire [2:0] _4347;
    wire [2:0] _90;
    wire _4446;
    wire _4445;
    wire _4447;
    wire [2:0] _4449;
    reg [2:0] _4372;
    wire [2:0] _4362;
    wire _4358;
    wire _4359;
    wire _4356;
    wire _4360;
    wire [2:0] _4363;
    wire _4353;
    wire _4354;
    wire _4352;
    wire _4355;
    wire [2:0] _4365;
    wire _4349;
    wire [2:0] _4351;
    wire _4348;
    wire [2:0] _4366;
    wire [2:0] _91;
    reg [2:0] _4369;
    wire [2:0] _4373;
    wire [2:0] _92;
    wire _4441;
    wire _4440;
    wire _4442;
    wire [2:0] _4444;
    wire _4450;
    wire [2:0] _4451;
    reg [2:0] _4398;
    wire [2:0] _4388;
    wire _4384;
    wire _4385;
    wire _4382;
    wire _4386;
    wire [2:0] _4389;
    wire _4379;
    wire _4380;
    wire _4378;
    wire _4381;
    wire [2:0] _4391;
    wire _4375;
    wire [2:0] _4377;
    wire _4374;
    wire [2:0] _4392;
    wire [2:0] _93;
    reg [2:0] _4395;
    wire [2:0] _4399;
    wire [2:0] _94;
    wire _4434;
    wire _4433;
    wire _4435;
    wire [2:0] _4437;
    reg [2:0] _4424;
    wire [2:0] _4414;
    wire _4410;
    wire _4411;
    wire _4408;
    wire _4412;
    wire [2:0] _4415;
    wire _4405;
    wire _4406;
    wire _4404;
    wire _4407;
    wire [2:0] _4417;
    wire _4401;
    wire [2:0] _4403;
    wire _4400;
    wire [2:0] _4418;
    wire [2:0] _95;
    reg [2:0] _4421;
    wire [2:0] _4425;
    wire [2:0] _96;
    wire _4429;
    wire _4428;
    wire _4430;
    wire [2:0] _4432;
    wire _4438;
    wire [2:0] _4439;
    wire _4452;
    wire [2:0] _4453;
    wire _4480;
    wire [2:0] _4481;
    wire [2:0] _4482;
    wire [2:0] _4531;
    wire [3:0] _4532;
    wire [3:0] _4534;
    wire [3:0] _4426;
    wire _4535;
    wire [27:0] _4538;
    wire [31:0] _4540;
    wire [47:0] _4541;
    reg [47:0] _4544;
    wire [47:0] _97;
    wire [5:0] _4555;
    wire [1:0] _4553;
    reg [1:0] _3232;
    wire [1:0] _4554;
    wire [1:0] _3283;
    wire [1:0] _3285;
    reg [1:0] _3288;
    wire [19:0] _4557;
    wire [31:0] _4559;
    wire [31:0] _4560;
    wire [30:0] _4561;
    wire [31:0] _4563;
    wire [31:0] _4568;
    wire [30:0] _4569;
    wire [31:0] _4571;
    wire [31:0] _4576;
    wire [30:0] _4577;
    wire [31:0] _4579;
    wire [31:0] _4584;
    wire [30:0] _4585;
    wire [31:0] _4587;
    wire [31:0] _4592;
    wire [30:0] _4593;
    wire [31:0] _4595;
    wire [31:0] _4600;
    wire [30:0] _4601;
    wire [31:0] _4603;
    wire [31:0] _4608;
    wire [30:0] _4609;
    wire [31:0] _4611;
    wire [31:0] _4616;
    wire [30:0] _4617;
    wire [31:0] _4619;
    wire [31:0] _4624;
    wire [30:0] _4625;
    wire [31:0] _4627;
    wire [31:0] _4632;
    wire [30:0] _4633;
    wire [31:0] _4635;
    wire [31:0] _4640;
    wire [30:0] _4641;
    wire [31:0] _4643;
    wire [31:0] _4648;
    wire [30:0] _4649;
    wire [31:0] _4651;
    wire [31:0] _4656;
    wire [30:0] _4657;
    wire [31:0] _4659;
    wire [31:0] _4664;
    wire [30:0] _4665;
    wire [31:0] _4667;
    wire [31:0] _4672;
    wire [30:0] _4673;
    wire [31:0] _4675;
    wire [31:0] _4680;
    wire [30:0] _4681;
    wire [31:0] _4683;
    wire [31:0] _4688;
    wire [30:0] _4689;
    wire [31:0] _4691;
    wire [31:0] _4696;
    wire [30:0] _4697;
    wire [31:0] _4699;
    wire [31:0] _4704;
    wire [30:0] _4705;
    wire [31:0] _4707;
    wire [31:0] _4712;
    wire [30:0] _4713;
    wire [31:0] _4715;
    wire [31:0] _4720;
    reg _3304;
    reg _3236;
    wire _4549;
    wire [31:0] _4721;
    reg _4547;
    wire _4548;
    wire [31:0] _4723;
    wire [31:0] _98;
    reg [31:0] _4552;
    wire [31:0] _99;
    wire [7:0] _9894;
    wire [2:0] _9893;
    reg [7:0] _9900;
    wire [7:0] _9891;
    wire [7:0] _9889;
    wire [7:0] _9887;
    wire [7:0] _9885;
    wire [7:0] _9883;
    wire [7:0] _9881;
    wire [7:0] _9879;
    wire [7:0] _9877;
    wire [2:0] _9875;
    reg [7:0] _9892;
    wire _9874;
    wire [7:0] _9901;
    wire [7:0] _100;
    wire [7:0] _9871;
    wire [7:0] _9869;
    wire [15:0] _101;
    wire [7:0] _9868;
    wire [7:0] _4730;
    wire [7:0] _102;
    wire [3:0] _9866;
    wire [7:0] _9867;
    wire [7:0] _9864;
    wire [3:0] _9862;
    wire [7:0] _9863;
    wire [23:0] _4731;
    wire [23:0] _103;
    wire [7:0] _9860;
    wire [7:0] _9859;
    wire [7:0] _9858;
    wire [7:0] _9857;
    wire [7:0] _9856;
    wire [7:0] _4775;
    wire [7:0] _4776;
    wire _4772;
    wire _4773;
    wire _4764;
    wire _4761;
    wire _4762;
    wire _4758;
    wire _4755;
    wire _4756;
    wire _4757;
    wire _4759;
    wire _4763;
    wire _4765;
    wire _4754;
    wire _4766;
    wire _4767;
    wire _4774;
    wire [7:0] _4777;
    wire [7:0] _4779;
    wire [7:0] _104;
    reg [7:0] _4770;
    wire [7:0] _4827;
    wire _4823;
    wire _4824;
    wire _4815;
    wire _4812;
    wire _4813;
    wire _4809;
    wire _4806;
    wire _4807;
    wire _4808;
    wire _4810;
    wire _4814;
    wire _4816;
    wire _4753;
    wire _4804;
    wire _4805;
    wire _4817;
    wire _4818;
    wire _4825;
    wire [7:0] _4828;
    wire [7:0] _4830;
    wire [7:0] _105;
    reg [7:0] _4821;
    wire [7:0] _4873;
    wire _4869;
    wire _4870;
    wire _4863;
    wire _4864;
    wire _4871;
    wire [7:0] _4874;
    wire [7:0] _4876;
    wire [7:0] _106;
    reg [7:0] _4867;
    wire [7:0] _4886;
    wire _4882;
    wire _4883;
    wire _4884;
    wire [7:0] _4887;
    wire [7:0] _4889;
    wire [7:0] _107;
    reg [7:0] _4880;
    wire [7:0] _4926;
    wire _4922;
    wire _4923;
    wire _4917;
    wire _4924;
    wire [7:0] _4927;
    wire _4900;
    wire _4899;
    wire _4901;
    wire _4902;
    wire _108;
    reg _4734;
    wire [7:0] _4929;
    wire [7:0] _109;
    reg [7:0] _4920;
    wire [39:0] _4930;
    wire [39:0] _110;
    wire [7:0] _9855;
    wire [3:0] _9854;
    reg [7:0] _9872;
    wire [7:0] _9851;
    wire [6:0] _111;
    wire [7:0] _9849;
    wire [7:0] _9848;
    wire [4:0] _9845;
    wire _9843;
    wire [7:0] _9846;
    wire [7:0] _9842;
    wire [7:0] _9841;
    wire [7:0] _9840;
    wire [7:0] _9839;
    wire _5000;
    wire _4963;
    wire _5001;
    wire _5006;
    wire _5008;
    wire _112;
    reg _5004;
    wire _113;
    wire _5024;
    wire _5029;
    wire _5031;
    wire _114;
    reg _5027;
    wire _115;
    wire _116;
    wire _117;
    wire [7:0] _9838;
    wire [3:0] _5038;
    wire [3:0] _5037;
    wire _5039;
    wire [7:0] _5040;
    wire [7:0] _5041;
    wire [7:0] _118;
    reg [7:0] _3092;
    wire [3:0] _5043;
    wire [3:0] _5042;
    wire _5044;
    wire [7:0] _5045;
    wire [7:0] _5046;
    wire [7:0] _119;
    reg [7:0] _3095;
    wire [3:0] _5047;
    wire _5049;
    wire [7:0] _5050;
    wire [7:0] _5051;
    wire [7:0] _120;
    reg [7:0] _3098;
    wire [3:0] _9836;
    reg [7:0] _9852;
    wire [7:0] _9834;
    wire [2:0] _5087;
    wire [2:0] _5055;
    wire [2:0] _5057;
    wire [2:0] _5058;
    wire [2:0] _5088;
    wire [2:0] _5090;
    wire [2:0] _5092;
    wire [2:0] _121;
    reg [2:0] _5054;
    wire [7:0] _5135;
    wire [2:0] _5128;
    wire [2:0] _5098;
    wire [2:0] _5099;
    wire [2:0] _5129;
    wire [2:0] _5131;
    wire [2:0] _5133;
    wire [2:0] _122;
    reg [2:0] _5095;
    wire [7:0] _5134;
    wire [15:0] _5136;
    wire [15:0] _123;
    wire [7:0] _9833;
    wire [7:0] _9832;
    wire [7:0] _9831;
    wire [23:0] _5152;
    wire [15:0] _5149;
    wire _5150;
    wire _5147;
    wire _5145;
    wire _5148;
    wire _5151;
    wire [23:0] _5153;
    wire [23:0] _5154;
    wire [23:0] _5155;
    wire [23:0] _124;
    reg [23:0] _5142;
    wire [7:0] _9830;
    wire [31:0] _5156;
    wire [31:0] _5157;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [31:0] _126;
    wire [7:0] _9829;
    wire [5:0] _3227;
    wire [5:0] _127;
    wire [7:0] _9828;
    wire [2:0] _5245;
    wire [2:0] _5247;
    wire [2:0] _128;
    reg [2:0] _5244;
    wire [2:0] _129;
    wire _5240;
    wire [2:0] _5230;
    wire [2:0] _5226;
    wire [2:0] _5227;
    wire [2:0] _5231;
    wire [2:0] _5222;
    wire [2:0] _5221;
    wire [2:0] _5223;
    wire [2:0] _5224;
    wire [2:0] _5232;
    wire _5215;
    wire _5208;
    wire _5209;
    wire _5210;
    wire _5211;
    wire _5216;
    wire _5217;
    wire _5201;
    wire _5202;
    wire _5200;
    wire _5203;
    wire _5204;
    wire _5205;
    wire _5197;
    wire _5198;
    wire _5255;
    wire _5257;
    wire [1:0] _5259;
    wire _5252;
    wire _5254;
    wire [1:0] _5261;
    wire [1:0] _5262;
    wire [1:0] _130;
    reg [1:0] _5194;
    wire _5195;
    wire _5196;
    wire _5199;
    wire _5206;
    wire _131;
    reg f_tw_v;
    wire _5188;
    wire _5189;
    wire _132;
    reg f_s2_v;
    wire _5184;
    wire _5185;
    wire _5183;
    wire _5186;
    wire _5181;
    wire _5178;
    wire _5173;
    wire _5174;
    wire _5175;
    wire _5176;
    wire _5179;
    wire [1:0] _1951;
    wire _1953;
    wire _5265;
    wire _1853;
    wire _1854;
    wire _5266;
    wire _133;
    reg _1920;
    wire _5180;
    wire _5182;
    wire _5187;
    wire _5190;
    wire _5170;
    wire [15:0] _5272;
    wire _5273;
    wire [15:0] _5269;
    wire _5270;
    wire [15:0] _5267;
    wire _5268;
    wire _5271;
    wire _5274;
    wire _5275;
    wire _5278;
    wire _134;
    reg _5168;
    wire [15:0] _5281;
    wire _5282;
    wire [15:0] _5279;
    wire _5280;
    wire _5283;
    wire _5284;
    wire _5287;
    wire _135;
    reg _5164;
    wire _5161;
    wire _5165;
    wire _5169;
    wire _5171;
    wire _5191;
    wire _5207;
    wire _5218;
    wire [2:0] _5233;
    wire _5235;
    wire _5236;
    wire _5241;
    wire _5289;
    wire _5291;
    wire _136;
    reg _5239;
    wire _137;
    wire _138;
    wire _5345;
    wire _4915;
    wire [7:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _5296;
    wire [7:0] _139;
    reg [7:0] _1944;
    wire _5303;
    wire _5305;
    wire _573;
    wire _569;
    wire _574;
    wire [23:0] _562;
    wire [23:0] _5299;
    wire [23:0] _5298;
    wire [23:0] _5300;
    wire [23:0] _5301;
    wire [23:0] _140;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _563;
    wire _558;
    wire _564;
    wire _565;
    wire _575;
    wire _5306;
    wire _5308;
    wire _141;
    reg tr_full;
    wire [3:0] _5315;
    wire [3:0] _5314;
    wire _5316;
    wire _5311;
    wire _5312;
    wire _5309;
    wire _5310;
    wire _5313;
    wire _5317;
    wire [7:0] _5318;
    wire [7:0] _142;
    reg [7:0] _552;
    wire [7:0] _549;
    wire [7:0] _553;
    wire _555;
    wire _556;
    wire _5320;
    wire _5322;
    wire _143;
    reg f_tr_first;
    wire _538;
    wire _533;
    wire _534;
    wire _539;
    wire _557;
    wire _4914;
    wire _4916;
    wire _4912;
    wire _4905;
    wire [24:0] _1636;
    reg [2:0] _1634;
    wire _5329;
    wire [12:0] _5325;
    reg [1:0] _1642;
    reg [15:0] _1643;
    wire _5324;
    wire [12:0] _5327;
    wire [24:0] _5330;
    wire [24:0] _5331;
    wire [24:0] _144;
    reg [24:0] f_wt_d;
    wire [7:0] _5332;
    wire [7:0] _5333;
    wire [7:0] _145;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _1814;
    wire _5338;
    wire _5334;
    wire _5335;
    wire _588;
    wire _589;
    wire _4909;
    wire _4910;
    wire _4907;
    wire _4908;
    wire _4911;
    wire _5336;
    wire _146;
    reg f_wt_v;
    wire _5337;
    wire _5339;
    wire _147;
    reg f_s1_v;
    wire _1809;
    wire _1815;
    wire _4903;
    wire _5340;
    wire _148;
    reg f_tr_on;
    wire _1807;
    wire _1806;
    wire f_cov_fire;
    wire _4904;
    wire _4906;
    wire f_cov_drop;
    wire _5341;
    wire _5343;
    wire _5346;
    wire _149;
    reg _3294;
    wire _150;
    wire _5353;
    wire _4877;
    wire _5351;
    wire _5354;
    wire _151;
    reg _5349;
    wire _152;
    wire _5369;
    wire _5355;
    wire f_pkt_drop1;
    wire _153;
    wire _5357;
    wire f_pkt_drop0;
    wire _154;
    wire _5364;
    wire _5362;
    wire _4861;
    wire _4854;
    wire _4862;
    wire _4802;
    wire _4798;
    wire _4803;
    wire _5359;
    wire _155;
    wire _5360;
    wire _5361;
    wire _5363;
    wire _5365;
    wire _5367;
    wire _5370;
    wire _156;
    reg _3291;
    wire _157;
    wire [7:0] _9826;
    wire [3:0] _5371;
    wire _5372;
    wire [7:0] _5373;
    wire [7:0] _5374;
    wire [7:0] _158;
    reg [7:0] _3085;
    wire [7:0] _9825;
    wire [7:0] _9823;
    wire [1:0] _3297;
    wire _3299;
    wire _159;
    wire _160;
    wire _161;
    wire _9820;
    wire _162;
    wire _9819;
    wire [127:0] _3255;
    wire [127:0] _3251;
    wire [127:0] _3247;
    wire [127:0] _3243;
    wire [511:0] _3256;
    wire [63:0] _3257;
    wire _3258;
    wire [1:0] _3237;
    wire _3239;
    wire _3259;
    wire _163;
    wire _5390;
    wire _5383;
    wire _5384;
    wire _5386;
    wire _5377;
    wire _5376;
    wire _5378;
    wire _5379;
    wire _164;
    reg _5382;
    wire _5388;
    wire _5391;
    wire _165;
    reg _3334;
    wire _3330;
    wire [2:0] _5408;
    wire [2:0] _5406;
    wire [2:0] _5409;
    wire _3595;
    wire [2:0] _5397;
    wire _5399;
    wire _5395;
    wire _5396;
    wire _5400;
    wire _5403;
    wire _166;
    reg _3594;
    wire _3596;
    wire _3583;
    wire _3584;
    wire _3585;
    wire _5404;
    wire [2:0] _5410;
    reg [2:0] _5413;
    wire [2:0] _167;
    wire _3326;
    wire _3327;
    wire [4:0] _5417;
    wire [3:0] _5415;
    wire [3:0] _5414;
    wire _5416;
    wire [4:0] _5418;
    wire [4:0] _5419;
    wire [4:0] _168;
    reg [4:0] _3319;
    wire [5:0] _3320;
    wire _3321;
    wire _3322;
    wire _3316;
    wire _3323;
    wire [5:0] _3306;
    wire [4:0] _5424;
    wire _5423;
    wire [5:0] _5425;
    wire [3:0] _5421;
    wire [3:0] _5420;
    wire _5422;
    wire [5:0] _5426;
    wire [5:0] _5427;
    wire [5:0] _169;
    reg [5:0] _3307;
    wire [4:0] _3308;
    wire _3310;
    wire [4:0] _3312;
    wire [5:0] _3313;
    wire _3314;
    wire _3315;
    wire _3324;
    wire _3328;
    wire _3329;
    wire _3331;
    wire _3335;
    wire _170;
    wire _171;
    wire [1:0] _3260;
    wire _3262;
    wire _3263;
    wire _172;
    wire [7:0] _9821;
    wire [3:0] _9818;
    reg [7:0] _9835;
    wire _9817;
    wire [7:0] _9853;
    wire _9816;
    wire [7:0] _9873;
    wire _9814;
    wire _9813;
    wire _9815;
    wire [7:0] _9902;
    wire [3:0] _9809;
    wire [1:0] _9807;
    wire [7:0] _9810;
    wire [3:0] _5439;
    wire _5435;
    wire _5436;
    wire _5437;
    wire [3:0] _5440;
    wire [3:0] _5442;
    wire [3:0] _173;
    reg [3:0] _5433;
    wire [3:0] _174;
    wire _5429;
    wire f_tb_lost;
    wire _5447;
    wire _5443;
    wire _5448;
    wire _5449;
    wire _5454;
    wire _5456;
    wire _175;
    reg _5452;
    wire _176;
    wire [7:0] _9805;
    wire [2:0] _9800;
    wire [3:0] _5669;
    wire [3:0] _5667;
    wire [3:0] _5670;
    wire [3:0] _5664;
    wire [3:0] _5662;
    wire [3:0] _5665;
    wire [3:0] _5671;
    wire [3:0] _5658;
    wire [3:0] _5656;
    wire [3:0] _5659;
    wire _5651;
    wire [3:0] _5653;
    wire _5648;
    wire [3:0] _5650;
    wire [3:0] _5654;
    wire [3:0] _5660;
    wire [3:0] _5672;
    wire _5644;
    wire [3:0] _5646;
    wire _5641;
    wire [3:0] _5643;
    wire [3:0] _5647;
    wire [3:0] _5673;
    wire [3:0] _5674;
    wire [3:0] _5676;
    wire [3:0] _177;
    reg [3:0] _5640;
    wire [3:0] _178;
    wire _9798;
    wire _5636;
    wire _5624;
    wire _5623;
    wire _5625;
    wire _5626;
    wire _5627;
    wire _5619;
    wire _5618;
    wire _5620;
    wire _5621;
    wire _5622;
    wire _5628;
    wire _5629;
    wire _5615;
    wire _5616;
    wire _5617;
    wire _5630;
    wire _5609;
    wire _5608;
    wire _5610;
    wire _5611;
    wire _5612;
    wire _5613;
    wire _5604;
    wire _5605;
    wire _5606;
    wire _4987;
    wire _4999;
    wire _5607;
    wire _5614;
    wire _5631;
    wire _5594;
    wire _5593;
    wire _5595;
    wire _5596;
    wire _5597;
    wire _5589;
    wire _5588;
    wire _5590;
    wire _5591;
    wire _5592;
    wire _5598;
    wire _5599;
    wire _5585;
    wire _5586;
    wire _5587;
    wire _5600;
    wire _5579;
    wire _5578;
    wire _5580;
    wire _5581;
    wire _5582;
    wire _5583;
    wire _5574;
    wire _5575;
    wire _5576;
    wire _4969;
    wire _4981;
    wire _5577;
    wire _5584;
    wire _5601;
    wire _5569;
    wire _5567;
    wire _5570;
    wire _5571;
    wire _5565;
    wire _5566;
    wire _5572;
    wire _5547;
    wire _5548;
    wire _5549;
    wire _5550;
    wire _5551;
    wire _5545;
    wire _5546;
    wire _5552;
    wire _5537;
    wire _5538;
    wire _5539;
    wire _5540;
    wire _5541;
    wire _5535;
    wire _5536;
    wire _5542;
    wire _5528;
    wire _5529;
    wire _5530;
    wire _5531;
    wire _5532;
    wire _5526;
    wire _5527;
    wire _5533;
    wire _5543;
    wire _5553;
    wire _5573;
    wire _5602;
    wire _5515;
    wire _5516;
    wire _5517;
    wire _5518;
    wire _5519;
    wire _5513;
    wire _5514;
    wire _5520;
    wire _5505;
    wire _5506;
    wire _5507;
    wire _5508;
    wire _5509;
    wire _5503;
    wire _5504;
    wire _5510;
    wire _5496;
    wire _5497;
    wire _5498;
    wire _5499;
    wire _5500;
    wire _5494;
    wire _5495;
    wire _5501;
    wire _5511;
    wire _5521;
    wire _5487;
    wire _5488;
    wire _5489;
    wire _5490;
    wire _5491;
    wire _5481;
    wire _5482;
    wire _5483;
    wire _5484;
    wire _5485;
    wire _5479;
    wire _5480;
    wire _5486;
    wire _5492;
    wire _5522;
    wire _5475;
    wire _5476;
    wire _5477;
    wire _5523;
    wire _5471;
    wire _5472;
    wire _5468;
    wire _5466;
    wire _5465;
    wire _5467;
    wire _5469;
    wire _5473;
    wire [1:0] _3720;
    wire [3:0] _3721;
    wire [7:0] _3722;
    wire [7:0] _3723;
    wire [1:0] _3717;
    wire [3:0] _3718;
    wire [7:0] _3719;
    wire [7:0] _3724;
    wire [7:0] _3725;
    wire [7:0] _5459;
    wire [3:0] _3772;
    wire [7:0] _3774;
    wire [5:0] _3768;
    wire [7:0] _3770;
    wire [6:0] _3764;
    wire [7:0] _3766;
    wire [7:0] _3761;
    wire [7:0] _3760;
    reg [7:0] _3763;
    wire _3753;
    wire [7:0] _3767;
    wire _3752;
    wire [7:0] _3771;
    wire _3751;
    wire [7:0] _3775;
    wire _3738;
    wire f_a_tx_en;
    wire [7:0] _3776;
    wire [7:0] _3715;
    wire [7:0] _3713;
    wire [7:0] _3712;
    wire [7:0] _3711;
    wire [7:0] _3710;
    reg [7:0] _3714;
    wire [7:0] _3716;
    wire [7:0] _5458;
    wire [7:0] _5460;
    wire _5462;
    wire _5463;
    wire _3707;
    wire f_drive;
    wire _5457;
    wire _5464;
    wire _5474;
    wire _5524;
    wire _5603;
    wire _5632;
    wire _5637;
    wire _5683;
    wire _5679;
    wire _5678;
    wire _5680;
    wire _5681;
    wire _179;
    reg _3950;
    wire _5685;
    wire _180;
    reg _5635;
    wire _181;
    wire [7:0] _9801;
    wire [5:0] _5689;
    wire [1:0] _5686;
    wire [3:0] _5687;
    wire [5:0] _5688;
    wire [5:0] _5690;
    wire [5:0] _182;
    wire [7:0] _9797;
    wire [1:0] _5691;
    wire _5693;
    wire _5694;
    wire _183;
    wire [127:0] _5702;
    wire [127:0] _5701;
    wire [127:0] _5700;
    wire [127:0] _5699;
    wire [511:0] _5703;
    wire [63:0] _5704;
    wire _5705;
    wire [1:0] _5695;
    wire _5697;
    wire _5698;
    wire _5706;
    wire _184;
    wire _5716;
    wire _5718;
    wire _5714;
    wire _5720;
    wire _5721;
    wire _5722;
    wire _5709;
    reg _5710;
    wire _185;
    wire _5711;
    wire _186;
    wire _5712;
    wire _5723;
    wire _5725;
    wire _187;
    reg _5728;
    wire _188;
    wire _5729;
    wire _189;
    wire [1:0] _5730;
    wire _5732;
    wire _5733;
    wire _5734;
    wire _190;
    wire [7:0] _9795;
    wire [7:0] _9793;
    wire [7:0] _9791;
    wire [7:0] _9789;
    wire _5738;
    wire _5736;
    wire _5737;
    wire _5739;
    wire [7:0] _5740;
    wire [7:0] _191;
    reg [7:0] _3074;
    wire [1:0] _9786;
    wire [1:0] _9712;
    wire [2:0] _9711;
    wire [4:0] _9713;
    wire _530;
    wire _525;
    wire _531;
    reg [1:0] _9703;
    wire [1:0] _9695;
    wire [1:0] _9691;
    wire _9682;
    wire [1:0] _9684;
    wire _9681;
    wire [1:0] _9686;
    wire _9680;
    wire [1:0] _9688;
    wire [1:0] _9689;
    wire [1:0] _9692;
    wire _9677;
    wire [1:0] _9679;
    wire _9675;
    wire [1:0] _9693;
    wire _9674;
    wire [1:0] _9696;
    wire _9398;
    wire _9396;
    wire _9399;
    wire _9400;
    wire [7:0] _1796;
    wire _1798;
    wire _1789;
    wire [15:0] _1784;
    wire _1785;
    wire _1786;
    wire _1783;
    wire _1787;
    wire _1790;
    wire _1782;
    wire _1791;
    wire _1779;
    wire _1775;
    wire _1776;
    wire _1773;
    wire _1777;
    wire _1780;
    wire _1771;
    wire [15:0] _1766;
    wire _1767;
    wire _1764;
    wire _1768;
    wire _1762;
    wire _1769;
    wire _1772;
    wire [1:0] _1761;
    reg _1792;
    wire _1760;
    wire _1793;
    wire _1753;
    wire _1752;
    wire _1754;
    wire _1755;
    wire _1756;
    wire [3:0] _1750;
    reg _1757;
    wire _1758;
    wire [15:0] _1745;
    wire _1747;
    wire [16:0] _1739;
    reg [16:0] _1740;
    wire [15:0] _1731;
    wire [15:0] _1730;
    wire _1728;
    wire _1729;
    wire [15:0] _1732;
    wire [16:0] _1733;
    wire [16:0] _1734;
    reg [16:0] _1737;
    wire [16:0] _1741;
    wire _1742;
    wire _1743;
    wire [15:0] _1723;
    wire _1725;
    reg [16:0] _1719;
    wire [13:0] _1711;
    wire [16:0] _1712;
    wire [15:0] _1708;
    wire [15:0] _1707;
    wire _1705;
    wire _1706;
    wire [15:0] _1709;
    wire [16:0] _1710;
    wire [16:0] _1713;
    reg [16:0] _1716;
    wire [16:0] _1720;
    wire [16:0] _1703;
    wire _1721;
    wire _1722;
    wire _1726;
    wire _1744;
    wire [1:0] _1641;
    reg [15:0] _1700;
    wire _1702;
    wire _1748;
    wire [7:0] _1694;
    wire _1696;
    wire _1697;
    wire _1693;
    wire _1698;
    wire [7:0] _1687;
    wire [7:0] _1685;
    wire [7:0] _1686;
    wire [7:0] _1688;
    wire _1690;
    wire _1691;
    wire _1699;
    wire _1749;
    wire _1759;
    wire _1794;
    wire _1795;
    wire _1799;
    wire f_fire3;
    wire [7:0] _1203;
    wire _1205;
    wire _1194;
    wire _1190;
    wire _1191;
    wire _1188;
    wire _1192;
    wire _1195;
    wire _1187;
    wire _1196;
    wire _1176;
    wire _1172;
    wire _1173;
    wire _1170;
    wire _1174;
    wire _1177;
    wire _1168;
    wire [15:0] _1163;
    wire _1164;
    wire _1154;
    wire _1165;
    wire _1152;
    wire _1166;
    wire _1169;
    wire [1:0] _1151;
    reg _1197;
    wire _1150;
    wire _1198;
    wire _963;
    wire _962;
    wire _964;
    wire _965;
    wire _966;
    wire [3:0] _960;
    reg _1145;
    wire _1146;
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
    wire [127:0] _9389;
    reg [127:0] _9390;
    reg [2:0] _9381;
    wire [2:0] _9372;
    reg [5:0] _5769;
    wire [5:0] _5765;
    wire [5:0] _5762;
    reg [5:0] _5748;
    wire [5:0] _5741;
    wire [5:0] _5742;
    wire [5:0] _192;
    reg [5:0] _5745;
    wire [5:0] _5749;
    wire [5:0] _193;
    wire _5752;
    wire [5:0] _5753;
    wire [5:0] _5754;
    wire [5:0] _5763;
    wire _5750;
    wire [5:0] _5764;
    wire [5:0] _5766;
    wire [5:0] _194;
    reg [5:0] _3226;
    wire [5:0] _5770;
    wire [5:0] _195;
    wire [5:0] _5758;
    wire [5:0] _5757;
    wire [5:0] _5756;
    wire [5:0] _5755;
    reg [5:0] _5759;
    wire _5760;
    wire _5761;
    wire [2:0] _9368;
    wire _9363;
    wire [2:0] _9365;
    wire [7:0] _3278;
    wire _3280;
    wire _3281;
    wire _3276;
    wire _3277;
    wire f_unexp_now;
    reg _5785;
    wire _5774;
    wire _5775;
    wire _5777;
    wire _5778;
    wire _5773;
    wire _5771;
    wire _5779;
    wire _196;
    reg _5782;
    wire _5786;
    wire _197;
    wire _3274;
    reg [15:0] _9359;
    wire [15:0] _9350;
    wire _9346;
    wire [14:0] _9345;
    wire [15:0] _9347;
    wire [15:0] _9342;
    wire [15:0] _9343;
    wire _9339;
    wire _9340;
    wire _9341;
    wire [15:0] _9344;
    wire _9336;
    wire _9337;
    wire [15:0] _9348;
    wire [2:0] _9097;
    wire [2:0] _9095;
    wire [2:0] _9094;
    wire [2:0] _9093;
    wire [2:0] _9092;
    wire [7:0] _1571;
    wire _1573;
    wire _1564;
    wire _1560;
    wire _1561;
    wire _1558;
    wire _1562;
    wire _1565;
    wire _1557;
    wire _1566;
    wire _1554;
    wire _1550;
    wire _1551;
    wire _1548;
    wire _1552;
    wire _1555;
    wire _1546;
    wire [15:0] _1541;
    wire _1542;
    wire _1532;
    wire _1543;
    wire _1530;
    wire _1544;
    wire _1547;
    wire [1:0] _1529;
    reg _1567;
    wire _1528;
    wire _1568;
    wire _1521;
    wire _1520;
    wire _1522;
    wire _1523;
    wire _1524;
    wire [3:0] _1518;
    reg _1525;
    wire _1526;
    wire [15:0] _1513;
    wire _1515;
    reg [16:0] _1508;
    wire [15:0] _1499;
    wire [15:0] _1498;
    wire _1496;
    wire _1497;
    wire [15:0] _1500;
    wire [16:0] _1501;
    wire [16:0] _1502;
    reg [16:0] _1505;
    wire [16:0] _1509;
    wire _1510;
    wire _1511;
    wire [15:0] _1491;
    wire _1493;
    reg [16:0] _1487;
    wire [16:0] _1480;
    wire [15:0] _1432;
    wire [15:0] _1431;
    wire _1429;
    wire _1430;
    wire [15:0] _1433;
    wire [16:0] _1434;
    wire [16:0] _1481;
    reg [16:0] _1484;
    wire [16:0] _1488;
    wire [16:0] _1427;
    wire _1489;
    wire _1490;
    wire _1494;
    wire _1512;
    wire [1:0] _1423;
    reg [15:0] _1424;
    wire _1426;
    wire _1516;
    wire [7:0] _1417;
    wire _1419;
    wire _1420;
    wire _1416;
    wire _1421;
    wire [7:0] _1410;
    wire [7:0] _1408;
    wire [7:0] _1409;
    wire [7:0] _1411;
    wire _1413;
    wire _1414;
    wire _1422;
    wire _1517;
    wire _1527;
    wire _1569;
    wire _1570;
    wire _1574;
    wire f_fire2;
    wire [1:0] _1578;
    wire [1:0] f_policy;
    wire _1237;
    wire f_valid3;
    wire [7:0] _1227;
    wire f_valid2;
    wire [7:0] _1221;
    wire [7:0] _1215;
    wire [7:0] _1209;
    wire [7:0] _1210;
    wire [7:0] _1216;
    wire [7:0] _1222;
    wire [7:0] f_relevant;
    wire [7:0] _1229;
    wire _1231;
    wire _1232;
    wire f_amb_now;
    wire _1234;
    wire _1238;
    wire [7:0] _1201;
    reg [7:0] _5801;
    wire [7:0] _5791;
    wire [7:0] _5792;
    wire _5788;
    wire [7:0] _5790;
    wire _5787;
    wire [7:0] _5793;
    wire [7:0] _5795;
    wire [7:0] _198;
    reg [7:0] _5798;
    wire [7:0] _5802;
    wire [7:0] _199;
    wire [7:0] f_multi_eff;
    wire [7:0] _1403;
    wire _1405;
    wire _1396;
    wire _1392;
    wire _1393;
    wire _1390;
    wire _1394;
    wire _1397;
    wire [3:0] _1183;
    wire [3:0] _1182;
    wire [3:0] _1184;
    wire [15:0] _1178;
    wire _5807;
    wire _5806;
    wire _5808;
    wire _5805;
    wire _5809;
    wire _5804;
    wire _5810;
    wire [14:0] _5803;
    wire [15:0] _5811;
    wire [15:0] _200;
    reg [15:0] _1180;
    wire [3:0] _1181;
    wire [3:0] _1185;
    wire _1389;
    wire _1398;
    wire _1386;
    wire _1382;
    wire _1383;
    wire _1380;
    wire _1384;
    wire _1387;
    wire _1378;
    wire [15:0] _1373;
    wire _1374;
    wire _1364;
    wire _1375;
    wire _1362;
    wire _1376;
    wire _1379;
    wire [1:0] _1361;
    reg _1399;
    wire _1149;
    wire _1360;
    wire _1400;
    wire [5:0] _5813;
    wire [5:0] _5812;
    wire _5814;
    wire _5815;
    wire [7:0] _5816;
    wire [7:0] _201;
    reg [7:0] _1139;
    wire [7:0] _1140;
    wire [7:0] _1141;
    wire _1143;
    wire _1132;
    wire _1133;
    wire _1134;
    wire _1135;
    wire _5820;
    wire _5818;
    wire _5821;
    wire _5823;
    wire _5825;
    wire _202;
    reg _1131;
    wire _1136;
    wire f_flag15;
    wire [7:0] _6357;
    wire _6358;
    wire [7:0] _6315;
    wire [7:0] _6316;
    wire [15:0] _6317;
    wire [15:0] _6311;
    wire [14:0] _6309;
    wire [15:0] _6310;
    wire [15:0] _6312;
    wire [14:0] _6306;
    wire [15:0] _6307;
    wire [14:0] _6299;
    wire [15:0] _6300;
    wire [15:0] _6302;
    wire [14:0] _6296;
    wire [15:0] _6297;
    wire [14:0] _6289;
    wire [15:0] _6290;
    wire [15:0] _6292;
    wire [14:0] _6286;
    wire [15:0] _6287;
    wire [14:0] _6279;
    wire [15:0] _6280;
    wire [15:0] _6282;
    wire [14:0] _6276;
    wire [15:0] _6277;
    wire [14:0] _6269;
    wire [15:0] _6270;
    wire [15:0] _6272;
    wire [14:0] _6266;
    wire [15:0] _6267;
    wire [14:0] _6259;
    wire [15:0] _6260;
    wire [15:0] _6262;
    wire [14:0] _6256;
    wire [15:0] _6257;
    wire [14:0] _6249;
    wire [15:0] _6250;
    wire [15:0] _6252;
    wire [14:0] _6246;
    wire [15:0] _6247;
    wire [14:0] _6239;
    wire [15:0] _6240;
    wire [15:0] _6242;
    wire [14:0] _6236;
    wire [15:0] _6237;
    wire [15:0] _6232;
    wire [15:0] _6233;
    wire _6234;
    wire [15:0] _6243;
    wire _6244;
    wire [15:0] _6253;
    wire _6254;
    wire [15:0] _6263;
    wire _6264;
    wire [15:0] _6273;
    wire _6274;
    wire [15:0] _6283;
    wire _6284;
    wire [15:0] _6293;
    wire _6294;
    wire [15:0] _6303;
    wire _6304;
    wire [15:0] _6313;
    wire [7:0] _6227;
    wire [6:0] _6224;
    wire [7:0] _6226;
    wire [7:0] _6228;
    wire [6:0] _6221;
    wire [7:0] _6223;
    wire [6:0] _6214;
    wire [7:0] _6216;
    wire [7:0] _6218;
    wire [6:0] _6211;
    wire [7:0] _6213;
    wire [6:0] _6204;
    wire [7:0] _6206;
    wire [7:0] _6208;
    wire [6:0] _6201;
    wire [7:0] _6203;
    wire [6:0] _6194;
    wire [7:0] _6196;
    wire [7:0] _6198;
    wire [6:0] _6191;
    wire [7:0] _6193;
    wire [6:0] _6184;
    wire [7:0] _6186;
    wire [7:0] _6188;
    wire [6:0] _6181;
    wire [7:0] _6183;
    wire [6:0] _6174;
    wire [7:0] _6176;
    wire [7:0] _6178;
    wire [6:0] _6171;
    wire [7:0] _6173;
    wire [6:0] _6164;
    wire [7:0] _6166;
    wire [7:0] _6168;
    wire [6:0] _6161;
    wire [7:0] _6163;
    wire [6:0] _6154;
    wire [7:0] _6156;
    wire [7:0] _6158;
    wire [6:0] _6151;
    wire [7:0] _6153;
    reg [7:0] _6147;
    wire _5853;
    wire [7:0] _6148;
    wire [7:0] _5852;
    wire [7:0] _6149;
    wire _6150;
    wire [7:0] _6159;
    wire _6160;
    wire [7:0] _6169;
    wire _6170;
    wire [7:0] _6179;
    wire _6180;
    wire [7:0] _6189;
    wire _6190;
    wire [7:0] _6199;
    wire _6200;
    wire [7:0] _6209;
    wire _6210;
    wire [7:0] _6219;
    wire _6220;
    wire [7:0] _6229;
    wire [15:0] _6230;
    wire _5846;
    wire [15:0] _5849;
    wire _6321;
    wire [15:0] _6323;
    wire [15:0] _6319;
    wire [15:0] _6324;
    wire [15:0] _203;
    reg [15:0] _4726;
    wire _6348;
    wire _6344;
    wire _6342;
    wire _6340;
    wire _6343;
    wire _6345;
    reg _6337;
    wire _6334;
    wire _6338;
    wire _6329;
    reg _6332;
    wire _6339;
    wire _6346;
    wire _6350;
    wire _6352;
    wire _204;
    reg _5844;
    wire [15:0] _5850;
    reg [15:0] _6318;
    wire _6356;
    wire _6354;
    wire _6359;
    wire _5836;
    wire _5837;
    reg _5840;
    wire _5832;
    reg _5835;
    wire _5831;
    wire _5841;
    wire _6360;
    wire [1:0] _5827;
    wire _5829;
    wire _1123;
    wire _1124;
    wire _1125;
    wire _1126;
    wire _5826;
    wire _5830;
    wire _6362;
    wire _205;
    reg _1122;
    wire _1127;
    wire _1115;
    wire _1116;
    wire _1117;
    wire _1118;
    wire _6391;
    wire _6392;
    wire _6393;
    wire _6394;
    wire _6396;
    wire _6398;
    wire _206;
    reg _1114;
    wire _1119;
    wire [2:0] _6402;
    wire [3:0] _6399;
    wire _6401;
    wire [2:0] _6403;
    wire [2:0] _6404;
    wire [2:0] _207;
    reg [2:0] _1107;
    wire [1:0] _1108;
    wire _1110;
    wire _1111;
    wire _1128;
    reg [7:0] _6413;
    wire [7:0] _6405;
    wire [7:0] _6407;
    wire [7:0] _208;
    reg [7:0] _6410;
    wire [7:0] _6414;
    wire [7:0] f_prev_rx;
    wire [7:0] _1099;
    wire [7:0] _1100;
    wire [7:0] _1101;
    wire _1103;
    wire _1094;
    wire _1095;
    wire _1096;
    wire _1097;
    wire [31:0] _6460;
    wire _6461;
    wire [15:0] _6455;
    wire [15:0] _6456;
    wire [15:0] _6457;
    wire _6459;
    wire _6462;
    wire _6430;
    wire _6431;
    wire _6433;
    wire _6434;
    wire _6435;
    wire _6436;
    wire _6438;
    wire _210;
    reg g_crc_bad;
    wire _6432;
    wire _6449;
    wire [5:0] _6447;
    wire _6448;
    wire _6450;
    wire _6451;
    wire _6452;
    wire _6453;
    wire _6454;
    wire _6442;
    wire _6440;
    wire _6439;
    wire _6441;
    wire _6443;
    wire _211;
    reg g_resid_chk;
    wire _6463;
    wire _6465;
    wire _6467;
    wire _212;
    reg _1093;
    wire _1098;
    wire f_flag13;
    wire _1086;
    wire _1087;
    wire _1088;
    wire _1089;
    wire _1090;
    wire _1076;
    wire _1077;
    wire _1078;
    wire _1079;
    wire _6471;
    wire _6469;
    wire _6472;
    wire _6474;
    wire _6476;
    wire _213;
    reg _1075;
    wire _1080;
    wire _1068;
    wire _1069;
    wire _1070;
    wire _1071;
    wire _6505;
    wire _6506;
    wire _6507;
    wire _6508;
    wire _6510;
    wire _6512;
    wire _214;
    reg _1067;
    wire _1072;
    wire _1060;
    wire _1061;
    wire _1062;
    wire _1063;
    wire _6559;
    wire [15:0] _6553;
    wire [15:0] _6554;
    wire [15:0] _6555;
    wire _6557;
    wire _6560;
    wire _6528;
    wire _6529;
    wire _6531;
    wire _6532;
    wire _6533;
    wire _6534;
    wire _6536;
    wire _215;
    reg g_crc_bad_0;
    wire _6530;
    wire _6547;
    wire _6546;
    wire _6548;
    wire _6549;
    wire _6550;
    wire _6551;
    wire _6552;
    wire _6540;
    wire _6538;
    wire _6537;
    wire _6539;
    wire _6541;
    wire _216;
    reg g_resid_chk_0;
    wire _6561;
    wire _6563;
    wire _6565;
    wire _217;
    reg _1059;
    wire _1064;
    wire _1052;
    wire _1053;
    wire _1054;
    wire _1055;
    wire _1056;
    wire [5:0] _6567;
    wire [5:0] _6566;
    wire _6568;
    wire _6569;
    wire [7:0] _6570;
    wire [7:0] _218;
    reg [7:0] _1042;
    wire [7:0] _1039;
    wire [7:0] _1043;
    wire [3:0] _6571;
    wire _6572;
    wire [7:0] _6573;
    wire [7:0] _6574;
    wire [7:0] _219;
    reg [7:0] _1034;
    wire [6:0] _1035;
    wire [7:0] _1036;
    wire _1031;
    wire [7:0] _1037;
    wire [7:0] _1038;
    wire [7:0] _1044;
    wire f_match_a;
    wire _1027;
    wire _1025;
    wire _1023;
    wire _1021;
    wire _1019;
    wire _1017;
    wire _1015;
    reg [7:0] _6677;
    wire _6591;
    wire _6589;
    wire _6592;
    wire _6593;
    wire [7:0] _6669;
    wire [7:0] _6671;
    wire [7:0] _220;
    reg [7:0] _6674;
    wire [7:0] _6678;
    wire [7:0] _221;
    wire _1014;
    wire _1016;
    wire _1018;
    wire _1020;
    wire _1022;
    wire _1024;
    wire _1026;
    wire _1028;
    reg _6686;
    wire _6583;
    wire _6581;
    wire _6580;
    wire _6582;
    wire _6584;
    wire _6577;
    wire _6576;
    wire _6578;
    wire _6585;
    wire _6586;
    wire _6587;
    wire _6680;
    wire _222;
    reg _6683;
    wire _6687;
    wire _223;
    wire _1029;
    wire _1012;
    wire _1010;
    wire _1008;
    wire _1006;
    wire _1004;
    wire _1002;
    wire _1000;
    wire _999;
    wire _1001;
    wire _1003;
    wire _1005;
    wire _1007;
    wire _1009;
    wire _1011;
    wire _1013;
    wire _998;
    wire f_flag6;
    wire [5:0] _6729;
    wire [5:0] _6727;
    wire [5:0] _6730;
    wire [5:0] _6723;
    wire [5:0] _6724;
    wire _6719;
    wire _6713;
    wire _6714;
    wire _6702;
    wire _6701;
    wire _6703;
    wire _6692;
    wire _6697;
    wire _6704;
    wire _6689;
    wire _6688;
    wire _6690;
    wire _6691;
    wire _6706;
    wire _224;
    reg _6700;
    wire _6715;
    wire _6712;
    wire _6716;
    wire _6709;
    wire _6710;
    wire _6327;
    wire _6325;
    wire _6326;
    wire _6328;
    wire _6693;
    reg _6696;
    wire _6707;
    wire _6708;
    wire _6711;
    wire _6717;
    wire _225;
    wire _6720;
    wire _6718;
    wire _6721;
    wire [5:0] _6732;
    reg [5:0] _6735;
    wire [5:0] f_rx_rc;
    wire _3383;
    wire _3384;
    wire _6737;
    wire _5392;
    wire _5393;
    wire _6738;
    wire _6741;
    wire _227;
    reg _3381;
    wire _3385;
    wire _3365;
    wire _3363;
    wire _6748;
    wire _6744;
    wire _6742;
    wire _6743;
    wire _6745;
    wire _6749;
    wire f_rx_push;
    wire _3364;
    wire _3366;
    wire _6725;
    wire [5:0] _6731;
    wire [5:0] _6750;
    reg [5:0] _6753;
    wire [5:0] f_rx_used;
    wire _992;
    wire _997;
    wire _970;
    reg [7:0] _6802;
    wire [6:0] _6792;
    wire [7:0] _6793;
    wire [3:0] _6788;
    wire [7:0] _6789;
    wire [5:0] _6785;
    wire [7:0] _6786;
    wire [6:0] _6782;
    wire [7:0] _6783;
    wire [1:0] _3757;
    wire _3755;
    wire [1:0] _3758;
    reg [7:0] _6791;
    wire [7:0] _6794;
    wire _6780;
    wire _6779;
    wire _6778;
    wire _6777;
    wire _6776;
    wire _6775;
    wire _6774;
    wire _6773;
    wire [7:0] _6781;
    wire _6759;
    wire _6761;
    wire _6763;
    wire _230;
    reg f_tb_ok;
    wire _6138;
    wire _6139;
    wire [1:0] _6140;
    wire [3:0] _6141;
    wire [7:0] _6142;
    wire _6767;
    wire _6769;
    wire _6771;
    wire _231;
    reg f_tb_infl;
    wire [7:0] _6772;
    wire [7:0] _232;
    reg [7:0] f_tb_q;
    wire [7:0] _6143;
    wire [7:0] _6132;
    wire [7:0] _6134;
    wire [7:0] _6144;
    reg [7:0] _6795;
    wire [7:0] _6796;
    wire [7:0] _233;
    reg [7:0] _6799;
    wire [7:0] _6803;
    wire [7:0] f_tx_sr;
    wire _969;
    reg [7:0] _6835;
    wire [7:0] _6804;
    wire _6808;
    wire [7:0] _6809;
    wire [7:0] _6810;
    wire [7:0] _235;
    reg [7:0] _6806;
    wire [7:0] _6829;
    wire _6815;
    wire [7:0] _6816;
    wire [7:0] _6817;
    wire [7:0] _236;
    reg [7:0] _6813;
    wire _6827;
    wire [7:0] _6830;
    wire [7:0] _6826;
    wire [1:0] _6823;
    wire [1:0] _6821;
    wire [1:0] _6820;
    wire [1:0] _6819;
    wire [1:0] _6818;
    reg [1:0] _6822;
    wire [1:0] _6824;
    reg [7:0] _6831;
    wire [7:0] _6832;
    wire [7:0] _237;
    reg [7:0] _4729;
    wire [7:0] _6836;
    wire [7:0] _238;
    wire _968;
    reg _9090;
    wire [8:0] _6129;
    wire f_tx_head_mark;
    wire [8:0] _6127;
    reg [8:0] _6130;
    wire [8:0] _6131;
    wire _9082;
    wire [5:0] _9039;
    wire [5:0] _9037;
    wire [5:0] _9040;
    wire _4752;
    wire _5929;
    wire _5926;
    wire _6842;
    wire _239;
    reg _5214;
    wire _5927;
    wire _4745;
    wire _4744;
    wire _4746;
    wire _4747;
    wire _4748;
    wire _4740;
    wire _4739;
    wire _4741;
    wire _4742;
    wire _4743;
    wire _4749;
    wire _4735;
    wire _4736;
    wire _2577;
    wire [2:0] _2571;
    wire _2566;
    wire g_tx_bit;
    wire _2567;
    wire _2568;
    wire _2569;
    wire [2:0] _2572;
    wire _2574;
    wire _2575;
    wire _2537;
    wire _2536;
    wire _2538;
    wire _2576;
    wire _2578;
    reg _2581;
    wire _2523;
    wire _2524;
    wire _2513;
    wire [5:0] _2500;
    wire _2505;
    wire _2506;
    wire [9:0] _2496;
    wire _2498;
    wire _2499;
    wire _2507;
    wire _2473;
    wire _9026;
    wire _9027;
    wire _9028;
    wire [1:0] _9031;
    wire _9019;
    wire _9020;
    wire _9021;
    wire _9022;
    wire [1:0] _9024;
    wire [2:0] _9005;
    wire [2:0] _9002;
    wire _8998;
    wire _8996;
    wire _8997;
    wire _8999;
    wire [2:0] _9003;
    wire _8994;
    wire [2:0] _9006;
    wire _9007;
    wire [2:0] _8988;
    wire _8984;
    wire _8982;
    wire _8983;
    wire _8985;
    wire [2:0] _8989;
    wire _8980;
    wire [2:0] _8991;
    wire _8992;
    wire _9008;
    wire _9009;
    wire _9010;
    wire _8976;
    wire _8974;
    wire _8977;
    wire [15:0] _8969;
    wire _8970;
    wire _8967;
    wire _8971;
    wire _8965;
    wire _8963;
    wire _8964;
    wire _8966;
    wire _8972;
    wire _8978;
    wire _9011;
    wire [1:0] _9013;
    wire [1:0] _9015;
    wire [1:0] _8959;
    wire _8953;
    wire [1:0] _8955;
    wire [1:0] _8957;
    wire [1:0] _8960;
    wire _6874;
    wire _6875;
    wire _240;
    reg _6845;
    wire _6887;
    wire _6885;
    wire _6886;
    reg _6888;
    wire _6889;
    wire _6890;
    wire _6882;
    wire _6879;
    wire _6876;
    wire _6877;
    wire _6880;
    wire _6881;
    wire _6883;
    wire _6891;
    wire _6893;
    wire _6895;
    wire _6897;
    wire _6899;
    wire _241;
    reg f_lane0_out;
    wire _3852;
    wire _3853;
    wire _3848;
    wire _3849;
    wire _3845;
    wire _3843;
    wire _8927;
    wire _8928;
    wire _8929;
    wire [1:0] _8932;
    wire _8920;
    wire _8921;
    wire _8922;
    wire _8923;
    wire [1:0] _8925;
    wire [2:0] _8906;
    wire [2:0] _8903;
    wire _8899;
    wire _8897;
    wire _8898;
    wire _8900;
    wire [2:0] _8904;
    wire _8895;
    wire [2:0] _8907;
    wire _8908;
    wire [2:0] _8889;
    wire _8885;
    wire _8883;
    wire _8884;
    wire _8886;
    wire [2:0] _8890;
    wire _8881;
    wire [2:0] _8892;
    wire _8893;
    wire _8909;
    wire _8910;
    wire _8911;
    wire _8877;
    wire _8875;
    wire _8878;
    wire [15:0] _8870;
    wire _8871;
    wire _8868;
    wire _8872;
    wire _8866;
    wire _8864;
    wire _8865;
    wire _8867;
    wire _8873;
    wire _8879;
    wire _8912;
    wire [1:0] _8914;
    wire [1:0] _8916;
    wire [1:0] _8860;
    wire _8854;
    wire [1:0] _8856;
    wire [1:0] _8858;
    wire [1:0] _8861;
    wire [1:0] _8863;
    wire _2774;
    wire _2771;
    wire [13:0] _2762;
    wire [15:0] _2763;
    wire [14:0] _2759;
    wire [15:0] _2760;
    wire [15:0] _2764;
    wire [14:0] _2756;
    wire [15:0] _2757;
    wire _2754;
    wire [15:0] _2765;
    reg [15:0] _2768;
    wire _2769;
    wire _2753;
    wire _2770;
    wire _2772;
    wire _2775;
    wire _8810;
    wire _8808;
    wire _8806;
    wire _8807;
    wire _8809;
    wire _8811;
    wire _8804;
    wire _8805;
    wire _8812;
    wire _8813;
    wire _5124;
    wire _5125;
    wire [2:0] _2822;
    wire [2:0] _8783;
    wire [2:0] _8784;
    wire [2:0] _8779;
    wire _8775;
    wire _8773;
    wire _8774;
    wire _8776;
    wire [2:0] _8780;
    wire _8771;
    wire [2:0] _8785;
    wire [2:0] _8786;
    wire [2:0] _8765;
    wire [2:0] _8766;
    wire [2:0] _8761;
    wire _8757;
    wire _8755;
    wire _8756;
    wire _8758;
    wire [2:0] _8762;
    wire _8753;
    wire [2:0] _8767;
    wire [2:0] _8768;
    wire _2901;
    wire _8738;
    wire _2114;
    wire _2008;
    wire _8339;
    wire _5010;
    wire _2450;
    wire _2449;
    wire _2448;
    wire _2447;
    wire _2446;
    wire _2445;
    wire _2444;
    wire _3832;
    wire _3825;
    wire _7134;
    wire _6931;
    wire _6932;
    wire _242;
    reg _6902;
    wire _7121;
    wire _7119;
    wire _7120;
    wire _6935;
    wire _6933;
    wire _6934;
    wire _6936;
    wire _6938;
    wire _243;
    reg g_last;
    wire _5122;
    wire _5119;
    wire _5123;
    wire _6927;
    wire _6926;
    wire _6925;
    wire _6924;
    wire _6923;
    wire _6922;
    wire _6921;
    wire _6917;
    wire _6916;
    wire _6915;
    wire _6914;
    wire _6913;
    wire _6912;
    wire _6911;
    wire _6910;
    wire [7:0] _6918;
    wire [7:0] _6919;
    wire _6920;
    reg _6928;
    wire _6428;
    wire _6949;
    wire _6950;
    wire [4:0] _6945;
    wire _6947;
    wire _6942;
    wire _6944;
    wire _6948;
    wire _6951;
    wire [7:0] _6952;
    wire [7:0] _6953;
    wire [7:0] _244;
    reg [7:0] _6941;
    wire _6964;
    wire _6965;
    wire [4:0] _6960;
    wire _6962;
    wire _6957;
    wire _6959;
    wire _6963;
    wire _6966;
    wire [7:0] _6967;
    wire [7:0] _6968;
    wire [7:0] _245;
    reg [7:0] _6956;
    wire _6979;
    wire _6980;
    wire [4:0] _6975;
    wire _6977;
    wire _6972;
    wire _6974;
    wire _6978;
    wire _6981;
    wire [7:0] _6982;
    wire [7:0] _6983;
    wire [7:0] _246;
    reg [7:0] _6971;
    wire _6994;
    wire _6995;
    wire [4:0] _6990;
    wire _6992;
    wire _6987;
    wire _6989;
    wire _6993;
    wire _6996;
    wire [7:0] _6997;
    wire [7:0] _6998;
    wire [7:0] _247;
    reg [7:0] _6986;
    wire [31:0] _7106;
    wire [30:0] _7099;
    wire [31:0] _7101;
    wire _7092;
    wire _7093;
    wire [31:0] _7095;
    wire [30:0] _7089;
    wire [31:0] _7091;
    wire [31:0] _7096;
    wire [5:0] _7081;
    wire _7086;
    wire _7087;
    wire [9:0] _7076;
    wire _7078;
    wire _7079;
    wire _7075;
    wire _7080;
    wire _7088;
    wire [31:0] _7097;
    wire [31:0] _7098;
    wire [31:0] _7102;
    wire [31:0] _7103;
    wire [31:0] _7104;
    wire _7009;
    wire _7010;
    wire [4:0] _7005;
    wire _7007;
    wire _7002;
    wire _7004;
    wire _7008;
    wire _7011;
    wire [7:0] _7012;
    wire [7:0] _7013;
    wire [7:0] _248;
    reg [7:0] _7001;
    wire _7024;
    wire _7025;
    wire [4:0] _7020;
    wire _7022;
    wire _7017;
    wire _7019;
    wire _7023;
    wire _7026;
    wire [7:0] _7027;
    wire [7:0] _7028;
    wire [7:0] _249;
    reg [7:0] _7016;
    wire _7039;
    wire _7040;
    wire [4:0] _7035;
    wire _7037;
    wire _7032;
    wire _7034;
    wire _7038;
    wire _7041;
    wire [7:0] _7042;
    wire [7:0] _7043;
    wire [7:0] _250;
    reg [7:0] _7031;
    wire _7054;
    wire _7055;
    wire [4:0] _7050;
    wire _7052;
    wire _7047;
    wire _7049;
    wire _7053;
    wire _7056;
    wire [7:0] _7057;
    wire [7:0] _7058;
    wire [7:0] _251;
    reg [7:0] _7046;
    wire [31:0] _7068;
    wire _7065;
    wire _7066;
    wire [31:0] _7069;
    wire [30:0] _7062;
    wire [31:0] _7064;
    wire [31:0] _7070;
    wire [30:0] _7059;
    wire [31:0] _7061;
    wire [31:0] _7071;
    wire [31:0] _7072;
    wire [31:0] _7073;
    wire [31:0] _7074;
    wire [31:0] _7105;
    wire [31:0] _7107;
    wire [31:0] _7109;
    wire [31:0] _252;
    reg [31:0] g_crc;
    wire _6427;
    wire _6429;
    wire _6929;
    wire _6930;
    reg _7122;
    wire _7123;
    wire _7124;
    wire _2807;
    wire _2806;
    wire _2805;
    wire _2804;
    wire _2803;
    wire _2802;
    wire _2801;
    wire _2800;
    wire [2:0] _2799;
    reg f_samp1;
    wire _2796;
    wire _2797;
    reg _2793;
    wire _2794;
    wire _2786;
    wire _2785;
    wire _2784;
    wire _2783;
    wire _2782;
    wire _2781;
    wire _2780;
    wire _2779;
    wire [2:0] _2778;
    reg _2787;
    reg _2790;
    wire _2795;
    wire _2777;
    wire _2798;
    wire _2809;
    wire _2908;
    wire _2905;
    wire _2904;
    wire _2906;
    wire _2909;
    wire _2910;
    wire _2903;
    wire _2911;
    wire _2912;
    wire _7116;
    wire _7113;
    wire _7110;
    wire _7111;
    wire _7114;
    wire _7115;
    wire _7117;
    wire _7125;
    wire _7127;
    wire _7129;
    wire _7131;
    wire _7133;
    wire _253;
    reg f_lane1_out;
    wire _3798;
    wire _3799;
    wire _3794;
    wire _3795;
    wire _3791;
    wire _3789;
    wire _3787;
    wire _3788;
    wire _3790;
    wire _3792;
    wire _3796;
    wire _3797;
    wire _3800;
    wire _3801;
    wire _3802;
    wire _3819;
    wire _7136;
    wire _254;
    reg g_ck_slot;
    wire _3823;
    wire _3821;
    wire _3820;
    wire _3822;
    wire _3824;
    wire _3826;
    wire _3830;
    wire _3831;
    wire f_strobe1;
    wire _3886;
    wire _2414;
    wire _2411;
    wire [13:0] _2402;
    wire [15:0] _2403;
    wire [14:0] _2399;
    wire [15:0] _2400;
    wire [15:0] _2404;
    wire [14:0] _2396;
    wire [15:0] _2397;
    wire _2394;
    wire [15:0] _2405;
    reg [15:0] _2408;
    wire _2409;
    wire _2393;
    wire _2410;
    wire _2412;
    wire _2415;
    wire _2274;
    wire _2416;
    wire _2453;
    wire _3879;
    wire _7137;
    wire _3855;
    wire _3856;
    wire _3873;
    wire _7139;
    wire _255;
    reg g_ck_slot_0;
    wire _3877;
    wire _3875;
    wire _3874;
    wire _3876;
    wire _3878;
    wire _3880;
    wire _3884;
    wire _3885;
    wire f_strobe0;
    wire _7140;
    wire _256;
    wire [6:0] _7194;
    wire [7:0] _7195;
    wire _7188;
    wire _7183;
    wire _7184;
    wire _7185;
    wire _7186;
    wire _7189;
    wire _7190;
    wire _7191;
    wire _7179;
    wire _7174;
    wire _7175;
    wire _7176;
    wire _7177;
    wire _7180;
    wire _7181;
    wire _7182;
    wire _7192;
    wire _7165;
    wire _7166;
    wire _7167;
    wire _7168;
    wire _7169;
    wire _7170;
    wire _7171;
    wire _7162;
    wire _7157;
    wire _7158;
    wire _7159;
    wire _7160;
    wire _7163;
    wire _7164;
    wire _7172;
    wire _7149;
    wire _7150;
    wire _7151;
    wire _7152;
    wire _7153;
    wire _7154;
    wire _7155;
    wire _7146;
    wire _7141;
    wire _7142;
    wire _7143;
    wire _7144;
    wire _7147;
    wire _7148;
    wire _7156;
    wire _7173;
    wire _7193;
    wire _257;
    wire [7:0] _7197;
    wire [7:0] _258;
    reg [7:0] f_strobes;
    wire _2443;
    wire [2:0] _2439;
    reg f_samp0;
    wire _2436;
    wire _2437;
    reg _2433;
    wire _2434;
    wire _2426;
    wire _2425;
    wire _2424;
    wire _2423;
    wire _2422;
    wire _2421;
    wire _2420;
    wire _2419;
    wire [2:0] _2418;
    reg _2427;
    reg _2430;
    wire _2435;
    wire _2417;
    wire _2438;
    wire _2452;
    wire _2551;
    wire _2548;
    wire _2547;
    wire _2549;
    wire _2552;
    wire _2553;
    wire _8250;
    wire _8248;
    wire _8246;
    wire _8247;
    wire _8249;
    wire _8251;
    wire _8244;
    wire _8245;
    wire _8252;
    wire _8253;
    wire _5083;
    wire _5084;
    wire [2:0] _2465;
    wire [2:0] _8223;
    wire [2:0] _8224;
    wire [2:0] _8219;
    wire _8215;
    wire _8213;
    wire _8214;
    wire _8216;
    wire [2:0] _8220;
    wire _8211;
    wire [2:0] _8225;
    wire [2:0] _8226;
    wire [2:0] _8205;
    wire [2:0] _8206;
    wire [2:0] _8201;
    wire _7200;
    wire _7198;
    wire _7199;
    wire _7201;
    wire _7203;
    wire _259;
    reg g_last_0;
    wire _5081;
    wire _5078;
    wire _5082;
    wire _6870;
    wire _6869;
    wire _6868;
    wire _6867;
    wire _6866;
    wire _6865;
    wire _6864;
    wire _6860;
    wire _6859;
    wire _6858;
    wire _6857;
    wire _6856;
    wire _6855;
    wire _6854;
    wire _7235;
    wire _7237;
    wire _7239;
    wire _260;
    reg _2007;
    wire [7:0] _7243;
    wire [7:0] _261;
    reg [7:0] _7242;
    wire [7:0] _262;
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
    wire _5941;
    wire _5942;
    reg [8:0] _5943;
    wire [4:0] _7245;
    wire [4:0] _7246;
    wire [4:0] _263;
    reg [4:0] _5933;
    wire _5935;
    wire _5936;
    wire [7:0] _7254;
    wire [7:0] _7252;
    wire [7:0] _7255;
    wire [7:0] _264;
    reg [7:0] _7251;
    wire [6:0] _7457;
    wire [7:0] _7458;
    wire [6:0] _7455;
    wire [7:0] _7456;
    wire _6903;
    wire [7:0] _7459;
    wire [7:0] _7460;
    wire [7:0] _7461;
    wire [7:0] _7462;
    wire [7:0] _7463;
    wire [7:0] _3360;
    wire [7:0] _3359;
    wire [7:0] _3358;
    wire [7:0] _3357;
    wire [7:0] _3356;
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
    wire [11:0] _2178;
    wire [11:0] _7256;
    wire [11:0] _7257;
    wire [11:0] _265;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2179;
    wire [11:0] _2172;
    wire [11:0] _7258;
    wire [11:0] _7259;
    wire [11:0] _266;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2173;
    wire [11:0] _7260;
    wire [11:0] _267;
    reg [11:0] f_tb_wa;
    wire [11:0] _2167;
    wire _3017;
    wire [11:0] _7285;
    wire [11:0] _7286;
    wire [11:0] _7287;
    wire [11:0] _7288;
    wire [11:0] _7274;
    wire [11:0] _7275;
    wire [11:0] _7289;
    wire [11:0] _268;
    reg [11:0] _7270;
    wire [11:0] _7293;
    wire [11:0] _7294;
    wire [3:0] _7271;
    wire [11:0] _7272;
    wire [11:0] _7290;
    wire [11:0] _7291;
    wire [11:0] _7292;
    wire [11:0] _7295;
    wire [11:0] _269;
    reg [11:0] _3009;
    wire [12:0] _3010;
    wire _3011;
    wire _3012;
    wire _7301;
    wire _7302;
    wire _7297;
    wire _7299;
    wire _7303;
    wire _270;
    reg _3006;
    wire _7304;
    wire _271;
    reg _3045;
    wire _7305;
    wire _7306;
    wire _272;
    reg _3338;
    wire _3037;
    wire _3035;
    wire _3036;
    wire _3038;
    wire f_pkt_gh;
    wire _7309;
    wire _7311;
    wire _7313;
    wire _273;
    reg f_pkt_host_v;
    wire _7314;
    wire _274;
    wire _3013;
    wire _3014;
    wire _3015;
    wire _7318;
    wire _7319;
    wire _7316;
    wire _7320;
    wire _275;
    reg _7282;
    wire _7283;
    wire _7278;
    wire _7276;
    wire _7279;
    wire _7284;
    wire _7327;
    wire _7328;
    wire _2995;
    wire _2996;
    wire _7323;
    wire _7266;
    wire _7262;
    wire _7263;
    wire _7264;
    wire _7267;
    wire _7325;
    wire _7329;
    wire _276;
    reg _3003;
    wire _3016;
    wire _3018;
    wire [11:0] _7330;
    wire [11:0] _277;
    reg [11:0] _2125;
    wire _3051;
    wire _3052;
    wire f_tb_rd;
    wire _7332;
    wire _7334;
    wire _6764;
    wire _6765;
    wire _7336;
    wire _7337;
    wire _278;
    reg f_tb_rv;
    wire _7441;
    wire _2105;
    wire _2106;
    wire [12:0] _2100;
    wire _7345;
    wire _7346;
    wire [4:0] _7341;
    wire _7343;
    wire _7338;
    wire _7340;
    wire _7344;
    wire _7347;
    wire [7:0] _7348;
    wire [7:0] _7349;
    wire [7:0] _279;
    reg [7:0] _2097;
    wire _7357;
    wire _7358;
    wire [4:0] _7353;
    wire _7355;
    wire _7350;
    wire _7352;
    wire _7356;
    wire _7359;
    wire [7:0] _7360;
    wire [7:0] _7361;
    wire [7:0] _280;
    reg [7:0] _2093;
    wire [3:0] _2094;
    wire [11:0] _2098;
    wire [12:0] _2099;
    wire [12:0] f_pkt_addr1;
    wire _2102;
    wire _2103;
    wire _7369;
    wire _7370;
    wire [4:0] _7365;
    wire _7367;
    wire _7362;
    wire _7364;
    wire _7368;
    wire _7371;
    wire [7:0] _7372;
    wire [7:0] _7373;
    wire [7:0] _281;
    reg [7:0] _2088;
    wire [3:0] _2085;
    wire [11:0] _2089;
    wire [11:0] _7392;
    wire [11:0] _7389;
    wire _7387;
    wire [11:0] _7390;
    wire _2109;
    wire _2113;
    wire f_pkt_wr1;
    wire _7375;
    wire _7377;
    wire _7379;
    wire _282;
    reg f_pkt_wv1;
    wire _2942;
    wire _2944;
    wire _2940;
    wire f_pkt_push1;
    wire _2945;
    wire f_pkt_acc1;
    wire [11:0] _7393;
    wire [11:0] _7395;
    wire [11:0] _283;
    reg [11:0] _2084;
    wire _2090;
    wire _2104;
    wire _2107;
    wire _2080;
    wire _2075;
    wire _7421;
    wire _7423;
    wire _284;
    reg _2064;
    wire _2060;
    wire _2061;
    wire _2065;
    wire _2071;
    wire _2076;
    wire _2081;
    wire f_pkt_tx_req1;
    wire _2984;
    wire _2985;
    wire _2981;
    wire _2982;
    wire _2983;
    wire _2986;
    wire f_tb_wr;
    wire _2980;
    wire _2988;
    wire _2157;
    wire _2158;
    wire [3:0] _2153;
    wire _2154;
    wire _2155;
    wire [3:0] _2150;
    wire _2151;
    wire _2152;
    wire [3:0] _2147;
    wire _2148;
    wire _2149;
    wire [3:0] _2144;
    wire _2145;
    wire _2146;
    wire [3:0] _2141;
    wire _2142;
    wire _2143;
    wire [3:0] _2138;
    wire [3:0] _2137;
    wire _2139;
    wire _2140;
    wire [10:0] _2160;
    wire [10:0] _2132;
    wire [2:0] _7426;
    wire [10:0] _7427;
    wire [10:0] _7424;
    wire [10:0] _7425;
    wire [10:0] _7428;
    wire [10:0] _7430;
    wire [1:0] _5558;
    wire _5560;
    wire f_tb_addr;
    wire [1:0] _5554;
    wire _5556;
    wire f_tb_home;
    wire _5562;
    wire _5563;
    wire _5564;
    wire _6754;
    wire [10:0] _7431;
    wire _5428;
    wire [10:0] _7433;
    wire [10:0] _285;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2161;
    wire [11:0] _2162;
    wire _7437;
    wire _7435;
    wire _7436;
    wire _7438;
    wire [7:0] _7439;
    wire [7:0] _286;
    reg [7:0] _2128;
    wire [11:0] _2130;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2976;
    wire _2977;
    wire _2978;
    wire _2973;
    wire _2974;
    wire _2968;
    wire _2969;
    wire _2970;
    wire _2971;
    wire _2972;
    wire _2975;
    wire _2979;
    wire f_tb_acc;
    wire _7443;
    wire _7445;
    wire _287;
    reg f_tb_wv;
    wire _2122;
    wire [11:0] _2168;
    wire [11:0] _2174;
    wire [11:0] _2180;
    wire [3:0] _7446;
    wire [3:0] _288;
    reg [3:0] _3344;
    reg [7:0] _3361;
    wire [7:0] _7450;
    wire [7:0] _289;
    reg [7:0] _7449;
    wire [7:0] _290;
    wire _6904;
    wire _6905;
    wire [7:0] _6906;
    wire [7:0] _6908;
    wire [7:0] _6909;
    wire [7:0] _7451;
    wire [7:0] _7452;
    wire [7:0] _7453;
    wire [7:0] _7454;
    wire [7:0] _7464;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire [7:0] _7635;
    wire [7:0] _7472;
    wire [7:0] _7470;
    wire [7:0] _7473;
    wire [7:0] _7474;
    wire [7:0] _292;
    reg [7:0] _7469;
    wire _5903;
    wire [7:0] _5905;
    wire _5901;
    wire [7:0] _5902;
    wire [7:0] _5906;
    wire [1:0] _5896;
    wire [7:0] _5898;
    wire [1:0] _5894;
    wire [7:0] _5895;
    wire [7:0] _5899;
    wire [2:0] _5889;
    wire [7:0] _5891;
    wire [2:0] _5887;
    wire [7:0] _5888;
    wire [7:0] _5892;
    wire [3:0] _5882;
    wire [7:0] _5884;
    wire [3:0] _5880;
    wire [7:0] _5881;
    wire [7:0] _5885;
    wire [4:0] _5875;
    wire [7:0] _5877;
    wire [4:0] _5873;
    wire [7:0] _5874;
    wire [7:0] _5878;
    wire [5:0] _5868;
    wire [7:0] _5870;
    wire [5:0] _5866;
    wire [7:0] _5867;
    wire [7:0] _5871;
    wire [6:0] _5861;
    wire [7:0] _5863;
    wire [6:0] _5859;
    wire [7:0] _5860;
    wire [7:0] _5864;
    reg _7489;
    wire _7478;
    wire _7480;
    wire _7476;
    wire _7482;
    wire _7483;
    wire _293;
    reg _7486;
    wire _7490;
    wire f_rx_msb;
    wire [7:0] _5857;
    wire [2:0] _5855;
    wire [2:0] _5856;
    reg [7:0] _5907;
    reg [7:0] _7518;
    wire [3:0] _7508;
    wire [3:0] _7507;
    wire [7:0] _7509;
    wire [1:0] _7505;
    wire [5:0] _7504;
    wire [7:0] _7506;
    wire _7502;
    wire [6:0] _7501;
    wire [7:0] _7503;
    reg [7:0] _7510;
    wire [3:0] _7498;
    wire [3:0] _7497;
    wire [7:0] _7499;
    wire [5:0] _7495;
    wire [1:0] _7494;
    wire [7:0] _7496;
    wire [6:0] _7492;
    reg [7:0] _6667;
    wire [3:0] _6647;
    wire [7:0] _6648;
    wire [5:0] _6643;
    wire [7:0] _6644;
    wire [6:0] _6639;
    wire [7:0] _6640;
    wire _6633;
    wire [1:0] _6634;
    wire [3:0] _6635;
    wire [7:0] _6636;
    wire [7:0] _6637;
    wire _6632;
    wire [7:0] _6641;
    wire _6631;
    wire [7:0] _6645;
    wire _6630;
    wire [7:0] _6649;
    wire [7:0] _6668;
    wire _7491;
    wire [7:0] _7493;
    reg [7:0] _7500;
    reg [7:0] _7511;
    wire [7:0] _7512;
    wire [7:0] _295;
    reg [7:0] _7515;
    wire [7:0] _7519;
    wire [7:0] f_rx_sr;
    wire [7:0] _5908;
    reg [7:0] f_eng_d;
    wire _7471;
    wire _7625;
    wire _7465;
    wire _7466;
    wire _7623;
    reg [3:0] _7612;
    wire [3:0] _7601;
    wire [1:0] _6660;
    wire [4:0] _7529;
    wire [3:0] _7525;
    wire _7527;
    wire _7522;
    wire _7523;
    wire _7520;
    wire _7521;
    wire _7524;
    wire _7528;
    wire [4:0] _7530;
    wire [4:0] _297;
    reg [4:0] _6656;
    wire [2:0] _6657;
    wire [2:0] _6629;
    wire _6658;
    wire [1:0] _6661;
    wire [4:0] _6627;
    wire [4:0] _6626;
    wire [4:0] _6625;
    wire [4:0] _6624;
    wire [4:0] _6623;
    wire [4:0] _6622;
    wire [4:0] _6621;
    wire [4:0] _7541;
    wire [2:0] _7538;
    wire _7540;
    wire [4:0] _7542;
    wire [4:0] _7543;
    wire [4:0] _298;
    reg [4:0] _6618;
    wire [4:0] _7547;
    wire [2:0] _7544;
    wire _7546;
    wire [4:0] _7548;
    wire [4:0] _7549;
    wire [4:0] _299;
    reg [4:0] _6615;
    wire [4:0] _7553;
    wire [2:0] _7550;
    wire _7552;
    wire [4:0] _7554;
    wire [4:0] _7555;
    wire [4:0] _300;
    reg [4:0] _6612;
    wire [4:0] _7559;
    wire [2:0] _7556;
    wire _7558;
    wire [4:0] _7560;
    wire [4:0] _7561;
    wire [4:0] _301;
    reg [4:0] _6609;
    wire [4:0] _7565;
    wire [2:0] _7562;
    wire _7564;
    wire [4:0] _7566;
    wire [4:0] _7567;
    wire [4:0] _302;
    reg [4:0] _6606;
    wire [4:0] _7571;
    wire [2:0] _7568;
    wire _7570;
    wire [4:0] _7572;
    wire [4:0] _7573;
    wire [4:0] _303;
    reg [4:0] _6603;
    wire [4:0] _7577;
    wire [2:0] _7574;
    wire _7576;
    wire [4:0] _7578;
    wire [4:0] _7579;
    wire [4:0] _304;
    reg [4:0] _6600;
    wire [4:0] _7583;
    wire [2:0] _7580;
    wire _7582;
    wire [4:0] _7584;
    wire _7535;
    wire _7536;
    wire _7533;
    wire _7531;
    wire _7532;
    wire _7534;
    wire _7537;
    wire [4:0] _7585;
    wire [4:0] _305;
    reg [4:0] _6597;
    wire [39:0] _6619;
    wire [4:0] _6620;
    reg [4:0] _6628;
    wire [1:0] _6650;
    wire _6652;
    wire _6653;
    wire [1:0] _6662;
    reg [4:0] _7598;
    wire [4:0] _7593;
    wire [4:0] _7599;
    wire _7600;
    wire [3:0] _7603;
    wire _7589;
    wire [3:0] _7591;
    wire _7587;
    wire [3:0] _7604;
    wire _7586;
    wire [3:0] _7605;
    wire [3:0] _7606;
    wire [3:0] _306;
    reg [3:0] _7609;
    wire [3:0] _7613;
    wire [3:0] f_rx_n;
    wire _4846;
    wire _4847;
    wire _4842;
    wire _4841;
    wire f_partial;
    wire _4844;
    wire _4848;
    wire _2965;
    wire _2957;
    wire _2958;
    wire _2966;
    wire f_tb_store;
    wire _4839;
    wire [1:0] f_a_rx_op;
    wire _4837;
    wire _4838;
    wire _4840;
    wire _4849;
    wire _4850;
    reg f_eng_push;
    wire _4859;
    wire _4856;
    wire _4857;
    wire _4855;
    wire _4858;
    wire _4860;
    wire _7626;
    wire _993;
    wire _994;
    wire _995;
    wire _996;
    reg _7620;
    wire _6333;
    reg _7616;
    wire _308;
    wire _7617;
    wire _7621;
    wire _309;
    wire _7628;
    wire _310;
    reg f_eng_wait;
    wire [7:0] _7634;
    wire _7253;
    wire _7632;
    wire _4792;
    wire _4791;
    wire _4793;
    wire _4794;
    wire _4795;
    wire _4787;
    wire _4786;
    wire _4788;
    wire _4789;
    wire _4790;
    wire _4796;
    wire _4783;
    wire _4784;
    wire _2934;
    wire [2:0] _2928;
    wire _2923;
    wire g_tx_bit_0;
    wire _2924;
    wire _2925;
    wire _2926;
    wire [2:0] _2929;
    wire _2931;
    wire _2932;
    wire _2894;
    wire _2893;
    wire _2895;
    wire _2933;
    wire _2935;
    reg _2938;
    wire _2880;
    wire _2881;
    wire _2870;
    wire g_rx_push;
    wire _2882;
    reg g_push_r;
    wire _2939;
    wire _4785;
    wire _4797;
    wire _7247;
    wire _7248;
    wire _7630;
    wire _7633;
    wire _311;
    reg _4782;
    wire _4800;
    wire _4799;
    wire _4801;
    wire [7:0] _7636;
    wire [7:0] _7637;
    wire [7:0] _312;
    wire [7:0] _313;
    wire [8:0] _5922;
    wire [7:0] _7638;
    wire [7:0] _314;
    reg [7:0] _5920;
    wire _7639;
    wire _6838;
    wire _6839;
    wire _7640;
    wire _315;
    reg _5917;
    wire [8:0] _5921;
    wire [8:0] _5923;
    reg [8:0] _5937;
    wire [4:0] _7645;
    wire _7642;
    wire _5019;
    wire _5020;
    wire _5021;
    wire _5022;
    wire _5012;
    wire _5013;
    wire _5014;
    wire _5015;
    wire _5023;
    wire _4960;
    wire _4941;
    wire _4939;
    wire _4942;
    wire _4943;
    wire _4961;
    wire _4962;
    wire _7641;
    wire _316;
    wire _7643;
    wire [4:0] _7646;
    wire [4:0] _317;
    reg [4:0] _5914;
    reg [8:0] _6124;
    wire [7:0] _6126;
    wire _6847;
    wire _6848;
    wire [7:0] _6849;
    wire _318;
    wire _4979;
    wire _4973;
    wire _4972;
    wire _4974;
    wire _4975;
    wire _4976;
    wire _4977;
    wire _4978;
    wire _4970;
    wire _4971;
    wire _4980;
    wire [7:0] _6851;
    wire [6:0] _7653;
    wire [7:0] _7654;
    wire [6:0] _7651;
    wire [7:0] _7652;
    wire [7:0] _7655;
    wire [7:0] _7656;
    wire [7:0] _7657;
    wire [7:0] _7658;
    wire [7:0] _7659;
    wire [7:0] _7647;
    wire [7:0] _7648;
    wire [7:0] _7649;
    wire [7:0] _7650;
    wire [7:0] _7660;
    wire [7:0] _319;
    reg [7:0] g_byte_0;
    wire _4967;
    wire _4964;
    wire _4965;
    wire _4968;
    wire [7:0] _6852;
    wire _6853;
    wire [7:0] _6861;
    wire _6846;
    wire [7:0] _6862;
    wire _6863;
    wire [2:0] _7668;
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
    wire [2:0] _320;
    reg [2:0] g_bitpos;
    reg _6871;
    wire _6526;
    wire _7686;
    wire _7687;
    wire [4:0] _7682;
    wire _7684;
    wire _7679;
    wire _7681;
    wire _7685;
    wire _7688;
    wire [7:0] _7689;
    wire [7:0] _7690;
    wire [7:0] _321;
    reg [7:0] _7678;
    wire _7701;
    wire _7702;
    wire [4:0] _7697;
    wire _7699;
    wire _7694;
    wire _7696;
    wire _7700;
    wire _7703;
    wire [7:0] _7704;
    wire [7:0] _7705;
    wire [7:0] _322;
    reg [7:0] _7693;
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
    wire [7:0] _323;
    reg [7:0] _7708;
    wire _7731;
    wire _7732;
    wire [4:0] _7727;
    wire _7729;
    wire _7724;
    wire _7726;
    wire _7730;
    wire _7733;
    wire [7:0] _7734;
    wire [7:0] _7735;
    wire [7:0] _324;
    reg [7:0] _7723;
    wire [31:0] _7843;
    wire [30:0] _7836;
    wire [31:0] _7838;
    wire _7829;
    wire _7830;
    wire [31:0] _7832;
    wire [30:0] _7826;
    wire [31:0] _7828;
    wire [31:0] _7833;
    wire [5:0] _7818;
    wire _7823;
    wire _7824;
    wire [9:0] _7813;
    wire _7815;
    wire _7816;
    wire _7812;
    wire _7817;
    wire _7825;
    wire [31:0] _7834;
    wire [31:0] _7835;
    wire [31:0] _7839;
    wire [31:0] _7840;
    wire [31:0] _7841;
    wire _7746;
    wire _7747;
    wire [4:0] _7742;
    wire _7744;
    wire _7739;
    wire _7741;
    wire _7745;
    wire _7748;
    wire [7:0] _7749;
    wire [7:0] _7750;
    wire [7:0] _325;
    reg [7:0] _7738;
    wire _7761;
    wire _7762;
    wire [4:0] _7757;
    wire _7759;
    wire _7754;
    wire _7756;
    wire _7760;
    wire _7763;
    wire [7:0] _7764;
    wire [7:0] _7765;
    wire [7:0] _326;
    reg [7:0] _7753;
    wire _7776;
    wire _7777;
    wire [4:0] _7772;
    wire _7774;
    wire _7769;
    wire _7771;
    wire _7775;
    wire _7778;
    wire [7:0] _7779;
    wire [7:0] _7780;
    wire [7:0] _327;
    reg [7:0] _7768;
    wire _7791;
    wire _7792;
    wire [4:0] _7787;
    wire _7789;
    wire _7784;
    wire _7786;
    wire _7790;
    wire _7793;
    wire [7:0] _7794;
    wire [7:0] _7795;
    wire [7:0] _328;
    reg [7:0] _7783;
    wire [31:0] _7805;
    wire _7802;
    wire _7803;
    wire [31:0] _7806;
    wire [30:0] _7799;
    wire [31:0] _7801;
    wire [31:0] _7807;
    wire [30:0] _7796;
    wire [31:0] _7798;
    wire [31:0] _7808;
    wire [31:0] _7809;
    wire [31:0] _7810;
    wire [31:0] _7811;
    wire [31:0] _7842;
    wire [31:0] _7844;
    wire [31:0] _7846;
    wire [31:0] _329;
    reg [31:0] g_crc_0;
    wire _6525;
    wire _6527;
    wire _6872;
    wire _6873;
    wire _8197;
    wire _8195;
    wire _8196;
    wire _8198;
    wire [2:0] _8202;
    wire _8193;
    wire [2:0] _8207;
    wire _7857;
    wire _7858;
    wire [4:0] _7853;
    wire _7855;
    wire _7850;
    wire _7852;
    wire _7856;
    wire _7859;
    wire [7:0] _7860;
    wire [7:0] _7861;
    wire [7:0] _330;
    reg [7:0] _7849;
    wire [5:0] _7936;
    wire [5:0] _7931;
    wire _6519;
    wire _2522;
    wire _7915;
    wire _7869;
    wire _7870;
    wire [4:0] _7865;
    wire _7867;
    wire _7862;
    wire _7864;
    wire _7868;
    wire _7871;
    wire [7:0] _7872;
    wire [7:0] _7873;
    wire [7:0] _331;
    reg [7:0] _6498;
    wire _7881;
    wire _7882;
    wire [4:0] _7877;
    wire _7879;
    wire _7874;
    wire _7876;
    wire _7880;
    wire _7883;
    wire [7:0] _7884;
    wire [7:0] _7885;
    wire [7:0] _332;
    reg [7:0] _6495;
    wire [15:0] _6499;
    wire _7893;
    wire _7894;
    wire [4:0] _7889;
    wire _7891;
    wire _7886;
    wire _7888;
    wire _7892;
    wire _7895;
    wire [7:0] _7896;
    wire [7:0] _7897;
    wire [7:0] _333;
    reg [7:0] _6490;
    wire _7905;
    wire _7906;
    wire [4:0] _7901;
    wire _7903;
    wire _7898;
    wire _7900;
    wire _7904;
    wire _7907;
    wire [7:0] _7908;
    wire [7:0] _7909;
    wire [7:0] _334;
    reg [7:0] _6487;
    wire [15:0] _6491;
    wire [15:0] _6492;
    wire [15:0] _6500;
    wire _6502;
    wire _6478;
    wire _6479;
    wire _6503;
    wire _7911;
    wire _7912;
    wire _7913;
    wire _7914;
    wire _7916;
    wire _335;
    reg g_hunt;
    wire _6517;
    wire _6516;
    wire _6518;
    wire _6520;
    wire _6521;
    wire [5:0] _7932;
    wire [5:0] _7933;
    wire [5:0] _7934;
    wire [5:0] _7925;
    wire [5:0] _7926;
    wire [5:0] _7927;
    wire [5:0] _7928;
    wire [5:0] _7929;
    wire [5:0] _7935;
    wire [5:0] _7937;
    wire [5:0] _7939;
    wire [5:0] _336;
    reg [5:0] g_left;
    wire _2562;
    wire _2563;
    wire [7:0] _7959;
    wire [7:0] _7960;
    wire [7:0] _337;
    reg [7:0] g_lim;
    wire [15:0] _2492;
    wire _7968;
    wire _7969;
    wire [4:0] _7964;
    wire _7966;
    wire _7961;
    wire _7963;
    wire _7967;
    wire _7970;
    wire [7:0] _7971;
    wire [7:0] _7972;
    wire [7:0] _338;
    reg [7:0] _2486;
    wire _7980;
    wire _7981;
    wire [4:0] _7976;
    wire _7978;
    wire _7973;
    wire _7975;
    wire _7979;
    wire _7982;
    wire [7:0] _7983;
    wire [7:0] _7984;
    wire [7:0] _339;
    reg [7:0] _2483;
    wire [15:0] _2487;
    wire _7986;
    wire _7987;
    wire _7988;
    wire _7990;
    wire _340;
    reg g_prev;
    wire _5075;
    wire _7992;
    wire _7993;
    wire _341;
    reg _5071;
    wire _5067;
    wire _2365;
    wire [17:0] _2360;
    wire [18:0] _2356;
    wire [18:0] _2354;
    reg [18:0] _2357;
    wire _2358;
    wire _2359;
    wire [18:0] _2361;
    wire [17:0] _2352;
    wire _2350;
    wire _2351;
    wire [18:0] _2353;
    wire _2362;
    wire [17:0] _2347;
    wire _2342;
    wire _2341;
    wire _2343;
    wire [16:0] _2337;
    wire _2330;
    wire [1:0] _2331;
    wire [3:0] _2332;
    wire [7:0] _2333;
    wire [15:0] _2334;
    wire [16:0] _2335;
    wire [16:0] _2328;
    wire [16:0] _2336;
    wire _2321;
    wire _8077;
    wire _8074;
    wire _8075;
    wire _8076;
    wire _2388;
    wire _2389;
    wire [15:0] _2327;
    wire [15:0] _8059;
    wire [15:0] _8060;
    wire [15:0] _8061;
    wire [15:0] _8063;
    wire [15:0] _8064;
    wire [15:0] _8066;
    wire _8042;
    wire [16:0] _8034;
    reg [16:0] _8037;
    wire [16:0] _8029;
    wire [16:0] _8028;
    wire [16:0] _8030;
    reg [16:0] _8033;
    wire _8004;
    wire _8005;
    wire [4:0] _8000;
    wire _8002;
    wire _7997;
    wire _7999;
    wire _8003;
    wire _8006;
    wire [7:0] _8007;
    wire [7:0] _8008;
    wire [7:0] _342;
    reg [7:0] _7996;
    wire [8:0] _8046;
    wire [7:0] _8048;
    wire [7:0] _8049;
    wire [7:0] _8050;
    wire [7:0] _8052;
    wire [7:0] _343;
    reg [7:0] _8017;
    wire [8:0] _8045;
    wire [8:0] _8047;
    wire _8053;
    wire _8054;
    wire _8055;
    wire _8057;
    wire _344;
    reg g_extra;
    wire [16:0] _8038;
    wire [16:0] _8024;
    wire _8039;
    wire _2391;
    wire _2392;
    wire _8022;
    wire _2385;
    wire _2384;
    wire _2386;
    wire _8021;
    wire _8023;
    wire _8040;
    wire _2275;
    wire _2276;
    wire _2277;
    wire _8043;
    wire _8019;
    wire _8018;
    wire _8020;
    wire _8044;
    wire [15:0] _8068;
    wire _8013;
    wire _8010;
    wire _8009;
    wire _8011;
    wire _8012;
    wire _8014;
    wire [15:0] _8069;
    wire [15:0] _8071;
    wire [15:0] _345;
    reg [15:0] g_ph;
    wire _2387;
    wire _2315;
    wire _2314;
    wire _2313;
    wire _2312;
    wire _2311;
    wire _2310;
    wire _2309;
    wire _2308;
    reg _2316;
    reg _2319;
    wire _2320;
    wire _2339;
    wire _2340;
    wire _2390;
    wire [17:0] _2381;
    wire _2379;
    wire _2380;
    wire [18:0] _2382;
    wire [17:0] _2377;
    wire [14:0] _2368;
    wire [15:0] _2369;
    reg [15:0] _2372;
    wire [18:0] _2374;
    wire _2375;
    wire _2376;
    wire [18:0] _2378;
    wire _2383;
    wire _8072;
    wire _8073;
    wire _8078;
    wire _8079;
    wire _8081;
    wire _346;
    reg g_hoff;
    wire _2322;
    wire [16:0] _2338;
    wire [18:0] _2344;
    wire _2345;
    wire _2346;
    wire [18:0] _2348;
    wire [17:0] _2300;
    wire [18:0] _2293;
    wire _8089;
    wire _8090;
    wire [4:0] _8085;
    wire _8087;
    wire _8082;
    wire _8084;
    wire _8088;
    wire _8091;
    wire [7:0] _8092;
    wire [7:0] _8093;
    wire [7:0] _347;
    reg [7:0] _2287;
    wire _8101;
    wire _8102;
    wire [4:0] _8097;
    wire _8099;
    wire _8094;
    wire _8096;
    wire _8100;
    wire _8103;
    wire [7:0] _8104;
    wire [7:0] _8105;
    wire [7:0] _348;
    reg [7:0] _2284;
    wire [15:0] _2288;
    wire [14:0] _2289;
    wire [18:0] _2291;
    wire [18:0] _2294;
    reg [18:0] _2297;
    wire _2298;
    wire _2299;
    wire [18:0] _2301;
    wire _2349;
    wire _2363;
    wire _1051;
    wire _2279;
    wire _2278;
    wire _2280;
    wire _2364;
    wire _2366;
    wire _7991;
    wire _8107;
    wire _8109;
    wire _8111;
    wire _349;
    reg _5065;
    wire _5061;
    wire _5062;
    wire _5066;
    wire _5068;
    wire _5072;
    wire _5060;
    wire _5076;
    wire [14:0] _6483;
    wire [15:0] _6484;
    wire [15:0] _8112;
    wire [15:0] _8113;
    wire [15:0] _8114;
    wire [15:0] _8116;
    wire [15:0] _350;
    reg [15:0] g_sr;
    wire [3:0] _7951;
    wire _8124;
    wire _8125;
    wire [4:0] _8120;
    wire _8122;
    wire _8117;
    wire _8119;
    wire _8123;
    wire _8126;
    wire [7:0] _8127;
    wire [7:0] _8128;
    wire [7:0] _351;
    reg [7:0] _7949;
    wire [3:0] _7950;
    wire _7952;
    wire [3:0] _7953;
    wire [7:0] _7955;
    wire [5:0] _2504;
    wire [7:0] _7945;
    wire [7:0] _7956;
    wire [15:0] _7957;
    wire _7958;
    wire _8174;
    wire _8136;
    wire _8137;
    wire [4:0] _8132;
    wire _8134;
    wire _8129;
    wire _8131;
    wire _8135;
    wire _8138;
    wire [7:0] _8139;
    wire [7:0] _8140;
    wire [7:0] _352;
    reg [7:0] _7821;
    wire [5:0] _7822;
    wire [5:0] _8160;
    wire _8161;
    wire [9:0] _8156;
    wire _8158;
    wire _6477;
    wire _8154;
    wire _8148;
    wire _8149;
    wire [4:0] _8144;
    wire _8146;
    wire _8141;
    wire _8143;
    wire _8147;
    wire _8150;
    wire [7:0] _8151;
    wire [7:0] _8152;
    wire [7:0] _353;
    reg [7:0] _2503;
    wire _8153;
    wire _8155;
    wire _8159;
    wire _8162;
    wire _8164;
    wire _8165;
    wire _8166;
    wire _8167;
    wire _8168;
    wire _8170;
    wire _8172;
    wire _354;
    reg g_len_cap;
    wire _8175;
    wire _8177;
    wire _355;
    reg g_len_known;
    wire [15:0] _2493;
    wire [15:0] _8185;
    wire [15:0] _8186;
    wire _2468;
    wire [15:0] _8187;
    wire [15:0] _8188;
    wire [15:0] _8179;
    wire [15:0] _8180;
    wire [15:0] _8181;
    wire [15:0] _8182;
    wire [15:0] _8183;
    wire [15:0] _8189;
    wire [15:0] _8191;
    wire [15:0] _356;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2557;
    wire _2564;
    wire [2:0] _8208;
    wire [2:0] _8209;
    wire [2:0] _8227;
    wire [2:0] _8229;
    wire [2:0] _357;
    reg [2:0] g_run;
    wire _2466;
    wire _8237;
    wire _8238;
    wire [4:0] _8233;
    wire _8235;
    wire _8230;
    wire _8232;
    wire _8236;
    wire _8239;
    wire [7:0] _8240;
    wire [7:0] _8241;
    wire [7:0] _358;
    reg [7:0] _2457;
    wire [1:0] _2458;
    wire _2460;
    wire _2461;
    wire _2467;
    wire _5085;
    wire _8254;
    wire _8243;
    wire _8255;
    wire _8257;
    wire _359;
    reg g_slip;
    wire [1:0] _2265;
    wire _2267;
    wire _2263;
    reg _2260;
    wire _2253;
    wire _2252;
    wire _2251;
    wire _2250;
    wire _2249;
    wire _2248;
    wire _2247;
    wire _2246;
    wire _8265;
    wire _8266;
    wire [4:0] _8261;
    wire _8263;
    wire _8258;
    wire _8260;
    wire _8264;
    wire _8267;
    wire [7:0] _8268;
    wire [7:0] _8269;
    wire [7:0] _360;
    reg [7:0] _2244;
    wire [2:0] _2245;
    reg _2254;
    reg _2257;
    wire _2261;
    wire _2262;
    wire _2264;
    wire _2268;
    wire _2269;
    wire _2273;
    wire _2546;
    wire _2554;
    wire _8277;
    wire _8278;
    wire [4:0] _8273;
    wire _8275;
    wire _8270;
    wire _8272;
    wire _8276;
    wire _8279;
    wire [7:0] _8280;
    wire [7:0] _8281;
    wire [7:0] _361;
    reg [7:0] _2238;
    wire _2239;
    wire _2240;
    wire _2235;
    wire _2241;
    wire _2555;
    wire _2544;
    wire _2038;
    wire _2039;
    wire [12:0] _2028;
    wire _8289;
    wire _8290;
    wire [4:0] _8285;
    wire _8287;
    wire _8282;
    wire _8284;
    wire _8288;
    wire _8291;
    wire [7:0] _8292;
    wire [7:0] _8293;
    wire [7:0] _362;
    reg [7:0] _2025;
    wire _8301;
    wire _8302;
    wire [4:0] _8297;
    wire _8299;
    wire _8294;
    wire _8296;
    wire _8300;
    wire _8303;
    wire [7:0] _8304;
    wire [7:0] _8305;
    wire [7:0] _363;
    reg [7:0] _2021;
    wire [3:0] _2022;
    wire [11:0] _2026;
    wire [12:0] _2027;
    wire [12:0] f_pkt_addr0;
    wire _2030;
    wire _2031;
    wire _8313;
    wire _8314;
    wire [4:0] _8309;
    wire _8311;
    wire _8306;
    wire _8308;
    wire _8312;
    wire _8315;
    wire [7:0] _8316;
    wire [7:0] _8317;
    wire [7:0] _364;
    reg [7:0] _2016;
    wire [3:0] _2013;
    wire [11:0] _2017;
    wire [11:0] _8329;
    wire [11:0] _8326;
    wire _8324;
    wire [11:0] _8327;
    wire _2042;
    wire _2046;
    wire _2047;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _8319;
    wire _8321;
    wire _8323;
    wire _365;
    reg f_pkt_wv0;
    wire _2585;
    wire _2587;
    wire _2583;
    wire f_pkt_push0;
    wire _2588;
    wire f_pkt_acc0;
    wire [11:0] _8330;
    wire [11:0] _8332;
    wire [11:0] _366;
    reg [11:0] _2012;
    wire _2018;
    wire _2032;
    wire _2040;
    wire _8333;
    wire _8334;
    wire _367;
    wire _2539;
    wire _2540;
    wire _2541;
    wire _2542;
    wire _2543;
    wire _2545;
    wire _2556;
    wire _5009;
    wire _5011;
    wire _8335;
    wire _8336;
    wire _8337;
    wire _8341;
    wire _8343;
    wire _8345;
    wire _368;
    reg _2002;
    wire _2003;
    wire _1995;
    wire _1998;
    wire _7233;
    wire _7228;
    wire _7229;
    wire _7230;
    wire _7231;
    wire _7234;
    wire _8347;
    wire _7219;
    wire _7220;
    wire _7221;
    wire _7222;
    wire _7223;
    wire _7224;
    wire _7225;
    wire _7216;
    wire _7211;
    wire _7212;
    wire _7213;
    wire _7214;
    wire _7217;
    wire _7218;
    wire _7226;
    wire _7209;
    wire _7204;
    wire _7205;
    wire _7206;
    wire _7207;
    wire _7210;
    wire _7227;
    wire _8349;
    wire _369;
    reg _1992;
    wire _1988;
    wire _8357;
    wire _8358;
    wire [4:0] _8353;
    wire _8355;
    wire _8350;
    wire _8352;
    wire _8356;
    wire _8359;
    wire [7:0] _8360;
    wire [7:0] _8361;
    wire [7:0] _370;
    reg [7:0] _1982;
    wire _1983;
    wire _1989;
    wire _1993;
    wire _1999;
    wire _2004;
    wire _2009;
    wire f_pkt_tx_req0;
    wire _2049;
    wire _2050;
    wire _1975;
    wire f_fetch_rd;
    wire _1977;
    wire _1978;
    wire _1979;
    wire _2051;
    wire f_pkt_g1;
    wire _8362;
    wire _8364;
    wire _8366;
    wire _371;
    reg _2079;
    wire _8731;
    wire _372;
    wire _4997;
    wire _4991;
    wire _4990;
    wire _4992;
    wire _4993;
    wire _4994;
    wire _4995;
    wire _4996;
    wire _4988;
    wire _4989;
    wire _4998;
    wire _5017;
    wire [2:0] _8374;
    wire [5:0] _2857;
    wire _2862;
    wire _2863;
    wire [9:0] _2853;
    wire _2855;
    wire _2856;
    wire _2864;
    wire _2865;
    wire [2:0] _8375;
    wire [2:0] _8376;
    wire [2:0] _8377;
    wire [2:0] _8378;
    wire [2:0] _8368;
    wire [2:0] _8369;
    wire [2:0] _8370;
    wire [2:0] _8371;
    wire [2:0] _8372;
    wire [2:0] _8379;
    wire [2:0] _8381;
    wire [2:0] _373;
    reg [2:0] g_bitpos_0;
    wire _4985;
    wire [7:0] _8401;
    wire [7:0] _8402;
    wire [7:0] _374;
    reg [7:0] g_lim_0;
    wire [15:0] _2849;
    wire _8410;
    wire _8411;
    wire [4:0] _8406;
    wire _8408;
    wire _8403;
    wire _8405;
    wire _8409;
    wire _8412;
    wire [7:0] _8413;
    wire [7:0] _8414;
    wire [7:0] _375;
    reg [7:0] _2843;
    wire _8422;
    wire _8423;
    wire [4:0] _8418;
    wire _8420;
    wire _8415;
    wire _8417;
    wire _8421;
    wire _8424;
    wire [7:0] _8425;
    wire [7:0] _8426;
    wire [7:0] _376;
    reg [7:0] _2840;
    wire [15:0] _2844;
    wire [3:0] _8393;
    wire _8434;
    wire _8435;
    wire [4:0] _8430;
    wire _8432;
    wire _8427;
    wire _8429;
    wire _8433;
    wire _8436;
    wire [7:0] _8437;
    wire [7:0] _8438;
    wire [7:0] _377;
    reg [7:0] _8391;
    wire [3:0] _8392;
    wire _8394;
    wire [3:0] _8395;
    wire [7:0] _8397;
    wire [5:0] _2861;
    wire [7:0] _8387;
    wire [7:0] _8398;
    wire [15:0] _8399;
    wire _8400;
    wire _8472;
    wire _8446;
    wire _8447;
    wire [4:0] _8442;
    wire _8444;
    wire _8439;
    wire _8441;
    wire _8445;
    wire _8448;
    wire [7:0] _8449;
    wire [7:0] _8450;
    wire [7:0] _378;
    reg [7:0] _7084;
    wire [5:0] _7085;
    wire [5:0] _8458;
    wire _8459;
    wire [9:0] _8454;
    wire _8456;
    wire _8452;
    wire _8451;
    wire _8453;
    wire _8457;
    wire _8460;
    wire _8462;
    wire _8463;
    wire _8464;
    wire _8465;
    wire _8466;
    wire _8468;
    wire _8470;
    wire _379;
    reg g_len_cap_0;
    wire _8473;
    wire _8475;
    wire _380;
    reg g_len_known_0;
    wire [15:0] _2850;
    wire [15:0] _8720;
    wire _2830;
    wire _2826;
    wire _2831;
    wire _2852;
    wire [15:0] _8721;
    wire [15:0] _8722;
    wire [15:0] _8723;
    wire [15:0] _8714;
    wire [15:0] _8715;
    wire [15:0] _8716;
    wire _8486;
    wire _8487;
    wire [4:0] _8482;
    wire _8484;
    wire _8479;
    wire _8481;
    wire _8485;
    wire _8488;
    wire [7:0] _8489;
    wire [7:0] _8490;
    wire [7:0] _381;
    reg [7:0] _8478;
    wire [5:0] _8709;
    wire [5:0] _8704;
    wire _6421;
    wire _2879;
    wire _8688;
    wire _8498;
    wire _8499;
    wire [4:0] _8494;
    wire _8496;
    wire _8491;
    wire _8493;
    wire _8497;
    wire _8500;
    wire [7:0] _8501;
    wire [7:0] _8502;
    wire [7:0] _382;
    reg [7:0] _6384;
    wire _8510;
    wire _8511;
    wire [4:0] _8506;
    wire _8508;
    wire _8503;
    wire _8505;
    wire _8509;
    wire _8512;
    wire [7:0] _8513;
    wire [7:0] _8514;
    wire [7:0] _383;
    reg [7:0] _6381;
    wire [15:0] _6385;
    wire _8522;
    wire _8523;
    wire [4:0] _8518;
    wire _8520;
    wire _8515;
    wire _8517;
    wire _8521;
    wire _8524;
    wire [7:0] _8525;
    wire [7:0] _8526;
    wire [7:0] _384;
    reg [7:0] _6376;
    wire _8534;
    wire _8535;
    wire [4:0] _8530;
    wire _8532;
    wire _8527;
    wire _8529;
    wire _8533;
    wire _8536;
    wire [7:0] _8537;
    wire [7:0] _8538;
    wire [7:0] _385;
    reg [7:0] _6373;
    wire [15:0] _6377;
    wire _8540;
    wire _8541;
    wire _8542;
    wire _8544;
    wire _386;
    reg g_prev_0;
    wire _5116;
    wire _8546;
    wire _8547;
    wire _387;
    reg _5112;
    wire _5108;
    wire _2725;
    wire [17:0] _2720;
    wire [18:0] _2714;
    reg [18:0] _2717;
    wire _2718;
    wire _2719;
    wire [18:0] _2721;
    wire [17:0] _2712;
    wire _2710;
    wire _2711;
    wire [18:0] _2713;
    wire _2722;
    wire [17:0] _2707;
    wire _2702;
    wire _2701;
    wire _2703;
    wire [16:0] _2697;
    wire _2690;
    wire [1:0] _2691;
    wire [3:0] _2692;
    wire [7:0] _2693;
    wire [15:0] _2694;
    wire [16:0] _2695;
    wire [16:0] _2688;
    wire [16:0] _2696;
    wire _2681;
    wire _8631;
    wire _8628;
    wire _8629;
    wire _8630;
    wire _2748;
    wire _2749;
    wire [15:0] _2687;
    wire [15:0] _8613;
    wire [15:0] _8614;
    wire [15:0] _8615;
    wire [15:0] _8617;
    wire [15:0] _8618;
    wire [15:0] _8620;
    wire _8596;
    wire [16:0] _8588;
    reg [16:0] _8591;
    wire [16:0] _8582;
    wire [16:0] _8584;
    reg [16:0] _8587;
    wire _8558;
    wire _8559;
    wire [4:0] _8554;
    wire _8556;
    wire _8551;
    wire _8553;
    wire _8557;
    wire _8560;
    wire [7:0] _8561;
    wire [7:0] _8562;
    wire [7:0] _388;
    reg [7:0] _8550;
    wire [8:0] _8600;
    wire [7:0] _8602;
    wire [7:0] _8603;
    wire [7:0] _8604;
    wire [7:0] _8606;
    wire [7:0] _389;
    reg [7:0] _8571;
    wire [8:0] _8599;
    wire [8:0] _8601;
    wire _8607;
    wire _8608;
    wire _8609;
    wire _8611;
    wire _390;
    reg g_extra_0;
    wire [16:0] _8592;
    wire [16:0] _8578;
    wire _8593;
    wire _2751;
    wire _2752;
    wire _8576;
    wire _2745;
    wire _2744;
    wire _2746;
    wire _8575;
    wire _8577;
    wire _8594;
    wire _2638;
    wire _2639;
    wire _2640;
    wire _8597;
    wire _8573;
    wire _8572;
    wire _8574;
    wire _8598;
    wire [15:0] _8622;
    wire _8567;
    wire _8564;
    wire _8563;
    wire _8565;
    wire _8566;
    wire _8568;
    wire [15:0] _8623;
    wire [15:0] _8625;
    wire [15:0] _391;
    reg [15:0] g_ph_0;
    wire _2747;
    wire _2675;
    wire _2674;
    wire _2673;
    wire _2672;
    wire _2671;
    wire _2670;
    wire _2669;
    wire [7:0] _393;
    reg [7:0] _2307;
    wire _2668;
    reg _2676;
    reg _2679;
    wire _2680;
    wire _2699;
    wire _2700;
    wire _2750;
    wire [17:0] _2741;
    wire _2739;
    wire _2740;
    wire [18:0] _2742;
    wire [17:0] _2737;
    wire [14:0] _2728;
    wire [15:0] _2729;
    reg [15:0] _2732;
    wire [18:0] _2734;
    wire _2735;
    wire _2736;
    wire [18:0] _2738;
    wire _2743;
    wire _8626;
    wire _8627;
    wire _8632;
    wire _8633;
    wire _8635;
    wire _394;
    reg g_hoff_0;
    wire _2682;
    wire [16:0] _2698;
    wire [18:0] _2704;
    wire _2705;
    wire _2706;
    wire [18:0] _2708;
    wire [17:0] _2663;
    wire [18:0] _2656;
    wire _8643;
    wire _8644;
    wire [4:0] _8639;
    wire _8641;
    wire _8636;
    wire _8638;
    wire _8642;
    wire _8645;
    wire [7:0] _8646;
    wire [7:0] _8647;
    wire [7:0] _395;
    reg [7:0] _2650;
    wire _8655;
    wire _8656;
    wire [4:0] _8651;
    wire _8653;
    wire _8648;
    wire _8650;
    wire _8654;
    wire _8657;
    wire [7:0] _8658;
    wire [7:0] _8659;
    wire [7:0] _396;
    reg [7:0] _2647;
    wire [15:0] _2651;
    wire [14:0] _2652;
    wire [18:0] _2654;
    wire [18:0] _2657;
    reg [18:0] _2660;
    wire _2661;
    wire _2662;
    wire [18:0] _2664;
    wire _2709;
    wire _2723;
    wire _1085;
    wire _2642;
    wire _2641;
    wire _2643;
    wire _2724;
    wire _2726;
    wire _8545;
    wire _8661;
    wire _8663;
    wire _8665;
    wire _397;
    reg _5106;
    wire _5102;
    wire _5103;
    wire _5107;
    wire _5109;
    wire _5113;
    wire _5101;
    wire _5117;
    wire [15:0] _8666;
    wire [15:0] _8667;
    wire [15:0] _8668;
    wire [15:0] _8670;
    wire [15:0] _398;
    reg [15:0] g_sr_0;
    wire [14:0] _6369;
    wire [15:0] _6370;
    wire [15:0] _6378;
    wire [15:0] _6386;
    wire _6388;
    wire _8678;
    wire _8679;
    wire [4:0] _8674;
    wire _8676;
    wire _8671;
    wire _8673;
    wire _8677;
    wire _8680;
    wire [7:0] _8681;
    wire [7:0] _8682;
    wire [7:0] _399;
    reg [7:0] _2860;
    wire _6363;
    wire _6364;
    wire _6365;
    wire _6389;
    wire _8684;
    wire _8685;
    wire _8686;
    wire _8687;
    wire _8689;
    wire _400;
    reg g_hunt_0;
    wire _6419;
    wire _6418;
    wire _6420;
    wire _6422;
    wire _6423;
    wire [5:0] _8705;
    wire _2825;
    wire [5:0] _8706;
    wire [5:0] _8707;
    wire [5:0] _8698;
    wire [5:0] _8699;
    wire [5:0] _8700;
    wire [5:0] _8701;
    wire [5:0] _8702;
    wire [5:0] _8708;
    wire [5:0] _8710;
    wire [5:0] _8712;
    wire [5:0] _401;
    reg [5:0] g_left_0;
    wire _2919;
    wire _2920;
    wire _2914;
    wire _2921;
    wire [15:0] _8717;
    wire [15:0] _8718;
    wire [15:0] _8724;
    wire [15:0] _8726;
    wire [15:0] _402;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4982;
    wire _4983;
    wire _4986;
    wire _5016;
    wire _5018;
    wire _8727;
    wire _8728;
    wire _8729;
    wire _8733;
    wire _7385;
    wire _7380;
    wire _7381;
    wire _7382;
    wire _7383;
    wire _7386;
    wire _8735;
    wire _7411;
    wire _7412;
    wire _7413;
    wire _7414;
    wire _7415;
    wire _7416;
    wire _7417;
    wire _7408;
    wire _7403;
    wire _7404;
    wire _7405;
    wire _7406;
    wire _7409;
    wire _7410;
    wire _7418;
    wire _7401;
    wire _7396;
    wire _7397;
    wire _7398;
    wire _7399;
    wire _7402;
    wire _7419;
    wire _8737;
    wire _403;
    reg _2074;
    wire _8739;
    wire _404;
    wire _2896;
    wire _8747;
    wire _8748;
    wire [4:0] _8743;
    wire _8745;
    wire _8740;
    wire _8742;
    wire _8746;
    wire _8749;
    wire [7:0] _8750;
    wire [7:0] _8751;
    wire [7:0] _405;
    reg [7:0] _2054;
    wire _2055;
    wire _2897;
    wire _2898;
    wire _2899;
    wire _2900;
    wire _2902;
    wire _2913;
    wire [2:0] _8769;
    wire [2:0] _8787;
    wire [2:0] _8789;
    wire [2:0] _406;
    reg [2:0] g_run_0;
    wire _2823;
    wire _8797;
    wire _8798;
    wire [4:0] _8793;
    wire _8795;
    wire _8790;
    wire _8792;
    wire _8796;
    wire _8799;
    wire [7:0] _8800;
    wire [7:0] _8801;
    wire [7:0] _407;
    reg [7:0] _2814;
    wire [1:0] _2815;
    wire _2817;
    wire _2818;
    wire _2824;
    wire _5126;
    wire _8814;
    wire _8803;
    wire _8815;
    wire _8817;
    wire _408;
    reg g_slip_0;
    wire [1:0] _2628;
    wire _2630;
    wire _2626;
    reg _2623;
    wire _2616;
    wire _2615;
    wire _2614;
    wire _2613;
    wire _2612;
    wire _2611;
    wire _2610;
    wire _2609;
    wire _8825;
    wire _8826;
    wire [4:0] _8821;
    wire _8823;
    wire _8818;
    wire _8820;
    wire _8824;
    wire _8827;
    wire [7:0] _8828;
    wire [7:0] _8829;
    wire [7:0] _409;
    reg [7:0] _2607;
    wire [2:0] _2608;
    reg _2617;
    reg _2620;
    wire _2624;
    wire _2625;
    wire _2627;
    wire _2631;
    wire _2632;
    wire _2636;
    wire _2637;
    wire _2776;
    wire _8837;
    wire _8838;
    wire [4:0] _8833;
    wire _8835;
    wire _8830;
    wire _8832;
    wire _8836;
    wire _8839;
    wire [7:0] _8840;
    wire [7:0] _8841;
    wire [7:0] _410;
    reg [7:0] _2601;
    wire _2602;
    wire _2603;
    wire _2598;
    wire _2604;
    wire _2810;
    wire _8849;
    wire _8850;
    wire [4:0] _8845;
    wire _8847;
    wire _8842;
    wire _8844;
    wire _8848;
    wire _8851;
    wire [7:0] _8852;
    wire [7:0] _8853;
    wire [7:0] _411;
    reg [7:0] _2058;
    wire _2059;
    wire _2069;
    wire _2597;
    wire _2811;
    wire [1:0] _8917;
    wire _2891;
    wire _2886;
    wire _2887;
    wire _2888;
    wire _2889;
    wire _2892;
    wire [1:0] _8919;
    wire _8695;
    wire _8690;
    wire _8691;
    wire _8692;
    wire _8693;
    wire _8696;
    wire [1:0] _8926;
    wire _2877;
    wire _2872;
    wire _2873;
    wire _2874;
    wire _2875;
    wire _2878;
    wire [1:0] _8933;
    wire _3811;
    wire _3812;
    wire _3813;
    wire _3814;
    wire _3815;
    wire _3816;
    wire _3817;
    wire _3808;
    wire _3803;
    wire _3804;
    wire _3805;
    wire _3806;
    wire _3809;
    wire _3810;
    wire _3818;
    wire [1:0] _8935;
    wire [1:0] _412;
    reg [1:0] g_mode;
    wire _2067;
    wire _2070;
    wire [1:0] _8936;
    wire [1:0] _413;
    wire _8944;
    wire _8945;
    wire [4:0] _8940;
    wire _8942;
    wire _8937;
    wire _8939;
    wire _8943;
    wire _8946;
    wire [7:0] _8947;
    wire _5249;
    wire _5250;
    wire [7:0] _8948;
    wire [7:0] _414;
    reg [7:0] _1986;
    wire _1987;
    wire _3841;
    wire _3842;
    wire _3844;
    wire _3846;
    wire _3850;
    wire _3851;
    wire _3854;
    wire [1:0] _8962;
    wire [1:0] _9016;
    wire _2534;
    wire _2529;
    wire _2530;
    wire _2531;
    wire _2532;
    wire _2535;
    wire [1:0] _9018;
    wire _7922;
    wire _7917;
    wire _7918;
    wire _7919;
    wire _7920;
    wire _7923;
    wire [1:0] _9025;
    wire _2520;
    wire _2515;
    wire _2516;
    wire _2517;
    wire _2518;
    wire _2521;
    wire [1:0] _9032;
    wire _3865;
    wire _3866;
    wire _3867;
    wire _3868;
    wire _3869;
    wire _3699;
    wire _3870;
    wire _3871;
    wire [2:0] _3749;
    wire [2:0] _3748;
    wire [2:0] _3747;
    wire [2:0] _3746;
    reg [2:0] f_w_tx_pin;
    wire _8949;
    wire _8950;
    wire [2:0] _8952;
    wire [2:0] f_lane_cmd;
    wire _3862;
    wire _3857;
    wire _3858;
    wire _3859;
    wire _3860;
    wire _3863;
    wire _3864;
    wire _3872;
    wire [1:0] _9034;
    wire [1:0] _416;
    reg [1:0] g_mode_0;
    wire _1997;
    wire _2234;
    wire _2454;
    wire _2469;
    wire _2474;
    wire _2495;
    wire _2508;
    wire g_rx_push_0;
    wire _2525;
    reg g_push_r_0;
    wire _2582;
    wire _4737;
    wire _4750;
    wire _6746;
    wire _4738;
    wire _6747;
    wire _417;
    wire _5928;
    wire _5930;
    wire _9035;
    wire [5:0] _9041;
    reg [5:0] _9044;
    wire [5:0] _418;
    wire f_tx_empty;
    reg _988;
    reg [1:0] _9047;
    wire [1:0] _419;
    wire _9054;
    wire [1:0] _9049;
    wire [1:0] _9048;
    wire [1:0] _9050;
    wire [1:0] _9051;
    wire [1:0] _420;
    reg [1:0] _9055;
    wire [1:0] _421;
    wire [1:0] _9056;
    wire [1:0] _422;
    wire _983;
    wire _984;
    wire _989;
    wire [5:0] _9062;
    wire _9060;
    wire _9058;
    wire _9059;
    wire _9061;
    wire [5:0] _9063;
    wire [5:0] _423;
    reg [5:0] _973;
    wire _974;
    wire _979;
    wire _980;
    wire _981;
    wire _990;
    wire _9080;
    wire _4957;
    wire _4955;
    wire _4958;
    wire [2:0] _2955;
    wire [2:0] _2954;
    wire [2:0] _2953;
    wire [2:0] _2952;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _4950;
    wire _4952;
    wire _3742;
    wire _3741;
    wire _3740;
    wire _3739;
    reg _3743;
    wire _4948;
    wire [1:0] _2962;
    wire [1:0] _2961;
    wire [1:0] _2960;
    wire [1:0] _2959;
    reg [1:0] f_w_rx_op;
    wire _4946;
    wire [3:0] _9070;
    wire [1:0] _9069;
    wire [5:0] _9071;
    wire _9067;
    wire _9065;
    wire _9066;
    wire _9068;
    wire [5:0] _9072;
    wire [5:0] _424;
    reg [5:0] _2136;
    wire _2951;
    wire _4944;
    wire _4947;
    wire _4949;
    wire _4953;
    wire f_tb_load;
    wire _9079;
    wire _9081;
    wire _9083;
    wire _9076;
    wire [1:0] _4936;
    wire [1:0] _4934;
    wire [1:0] _4933;
    wire [1:0] _4932;
    wire [1:0] _4931;
    reg [1:0] _4935;
    wire [1:0] f_a_tx_op;
    wire _9074;
    wire _9077;
    wire _9078;
    wire _9084;
    wire _425;
    reg _9087;
    wire _9091;
    wire f_tx_last;
    wire _1353;
    wire _1352;
    wire _1354;
    wire _1355;
    wire _1356;
    wire [3:0] _1350;
    reg _1357;
    wire _1358;
    wire [15:0] _1345;
    wire _1347;
    reg [16:0] _1340;
    wire [15:0] _1331;
    wire [15:0] _1330;
    wire _1328;
    wire _1329;
    wire [15:0] _1332;
    wire [16:0] _1333;
    wire [16:0] _1334;
    reg [16:0] _1337;
    wire [16:0] _1341;
    wire _1342;
    wire _1343;
    wire [15:0] _1323;
    wire _1325;
    reg [16:0] _1319;
    wire [16:0] _1312;
    wire [15:0] _1264;
    wire [15:0] _1263;
    wire _1261;
    wire _1262;
    wire [15:0] _1265;
    wire [16:0] _1266;
    wire [16:0] _1313;
    reg [16:0] _1316;
    wire [16:0] _1320;
    wire [16:0] _1259;
    wire _1321;
    wire _1322;
    wire _1326;
    wire _1344;
    reg [15:0] _9127;
    wire [15:0] _9118;
    wire _9111;
    wire [15:0] _9112;
    wire [15:0] _9108;
    wire _9104;
    wire _9105;
    wire _9106;
    wire [15:0] _9109;
    wire _9101;
    wire _9102;
    wire [15:0] _9113;
    wire _9099;
    wire _9100;
    wire [15:0] _9119;
    wire [15:0] _9121;
    wire [15:0] _427;
    reg [15:0] _9124;
    wire [15:0] _9128;
    wire [15:0] _428;
    reg [15:0] _9300;
    reg [2:0] _1632;
    wire _1618;
    wire [2:0] _1620;
    wire _1615;
    wire [2:0] _1617;
    wire _1621;
    wire [2:0] _1622;
    wire _1610;
    wire [2:0] _1612;
    wire _1607;
    wire [2:0] _1609;
    wire _1613;
    wire [2:0] _1614;
    wire _1623;
    wire [2:0] _1624;
    wire _1600;
    wire [2:0] _1602;
    wire _1597;
    wire [2:0] _1599;
    wire _1603;
    wire [2:0] _1604;
    wire _1592;
    wire [2:0] _1594;
    wire [7:0] _1587;
    wire [7:0] _1586;
    wire _1584;
    wire _1585;
    wire [7:0] _1588;
    wire _1589;
    wire [2:0] _1591;
    wire _1595;
    wire [2:0] _1596;
    wire _1605;
    wire [2:0] _1606;
    wire _1625;
    wire [2:0] _1626;
    reg [2:0] _1629;
    wire [2:0] f_adjage3;
    reg [2:0] _1539;
    wire _1471;
    wire [2:0] _1473;
    wire _1468;
    wire [2:0] _1470;
    wire _1474;
    wire [2:0] _1475;
    wire _1463;
    wire [2:0] _1465;
    wire _1460;
    wire [2:0] _1462;
    wire _1466;
    wire [2:0] _1467;
    wire _1476;
    wire [2:0] _1477;
    wire _1453;
    wire [2:0] _1455;
    wire _1450;
    wire [2:0] _1452;
    wire _1456;
    wire [2:0] _1457;
    wire _1445;
    wire [2:0] _1447;
    wire [7:0] _1440;
    reg [127:0] _9136;
    wire _9131;
    wire [127:0] _9132;
    wire _9129;
    wire [127:0] _9133;
    wire [127:0] _429;
    reg [127:0] _3246;
    wire [127:0] _9137;
    wire [127:0] _430;
    wire [7:0] _1439;
    wire _1437;
    wire _1438;
    wire [7:0] _1441;
    wire _1442;
    wire [2:0] _1444;
    wire _1448;
    wire [2:0] _1449;
    wire _1458;
    wire [2:0] _1459;
    wire _1478;
    wire [2:0] _1479;
    reg [2:0] _1536;
    wire [2:0] f_adjage2;
    reg [2:0] _1371;
    wire _1303;
    wire [2:0] _1305;
    wire _1300;
    wire [2:0] _1302;
    wire _1306;
    wire [2:0] _1307;
    wire _1295;
    wire [2:0] _1297;
    wire _1292;
    wire [2:0] _1294;
    wire _1298;
    wire [2:0] _1299;
    wire _1308;
    wire [2:0] _1309;
    wire _1285;
    wire [2:0] _1287;
    wire _1282;
    wire [2:0] _1284;
    wire _1288;
    wire [2:0] _1289;
    wire _1277;
    wire [2:0] _1279;
    wire [7:0] _1272;
    reg [127:0] _9145;
    wire _9140;
    wire [127:0] _9141;
    wire _9138;
    wire [127:0] _9142;
    wire [127:0] _431;
    reg [127:0] _3250;
    wire [127:0] _9146;
    wire [127:0] _432;
    wire [7:0] _1271;
    wire _1269;
    wire _1270;
    wire [7:0] _1273;
    wire _1274;
    wire [2:0] _1276;
    wire _1280;
    wire [2:0] _1281;
    wire _1290;
    wire [2:0] _1291;
    wire _1310;
    wire [2:0] _1311;
    reg [2:0] _1368;
    wire [2:0] f_adjage1;
    reg [2:0] _1161;
    wire [2:0] _912;
    wire [2:0] _909;
    wire [2:0] _906;
    reg [2:0] _9157;
    wire _9148;
    wire [2:0] _9150;
    wire _9147;
    wire [2:0] _9151;
    wire [2:0] _433;
    reg [2:0] _9154;
    wire [2:0] _9158;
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
    reg [2:0] _9169;
    wire _9160;
    wire [2:0] _9162;
    wire _9159;
    wire [2:0] _9163;
    wire [2:0] _435;
    reg [2:0] _9166;
    wire [2:0] _9170;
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
    reg [2:0] _9181;
    wire _9172;
    wire [2:0] _9174;
    wire _9171;
    wire [2:0] _9175;
    wire [2:0] _437;
    reg [2:0] _9178;
    wire [2:0] _9182;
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
    reg [2:0] _9193;
    wire _9184;
    wire [2:0] _9186;
    wire _9183;
    wire [2:0] _9187;
    wire [2:0] _439;
    reg [2:0] _9190;
    wire [2:0] _9194;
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
    reg [2:0] _9205;
    wire _9196;
    wire [2:0] _9198;
    wire _9195;
    wire [2:0] _9199;
    wire [2:0] _441;
    reg [2:0] _9202;
    wire [2:0] _9206;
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
    reg [2:0] _9217;
    wire _9208;
    wire [2:0] _9210;
    wire _9207;
    wire [2:0] _9211;
    wire [2:0] _443;
    reg [2:0] _9214;
    wire [2:0] _9218;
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
    reg [2:0] _9229;
    wire _9220;
    wire [2:0] _9222;
    wire _9219;
    wire [2:0] _9223;
    wire [2:0] _445;
    reg [2:0] _9226;
    wire [2:0] _9230;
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
    reg [2:0] _9241;
    wire _9232;
    wire [2:0] _9234;
    wire _9231;
    wire [2:0] _9235;
    wire [2:0] _447;
    reg [2:0] _9238;
    wire [2:0] _9242;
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
    reg [127:0] _9250;
    reg [127:0] _636;
    wire [127:0] _637;
    wire _9245;
    wire [127:0] _9246;
    wire _9243;
    wire [127:0] _9247;
    wire [127:0] _449;
    reg [127:0] _3254;
    wire [127:0] _9251;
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
    reg [2:0] _1158;
    wire [2:0] f_adjage0;
    reg [2:0] _9115;
    wire [2:0] _9117;
    wire [15:0] _9291;
    wire _9287;
    wire [15:0] _9288;
    wire [15:0] _9284;
    wire _9280;
    wire _9281;
    wire [8:0] _683;
    wire _684;
    wire [5:0] _680;
    wire _682;
    reg [8:0] _9261;
    wire [8:0] _9252;
    wire [8:0] _9253;
    wire [8:0] _9255;
    wire [8:0] _451;
    reg [8:0] _9258;
    wire [8:0] _9262;
    wire [8:0] _452;
    wire [2:0] _677;
    wire _679;
    reg f_tick;
    wire _9282;
    wire [15:0] _9285;
    reg [2:0] _9273;
    wire [2:0] _9264;
    wire [2:0] _9265;
    wire [2:0] _9267;
    wire [2:0] _453;
    reg [2:0] _9270;
    wire [2:0] _9274;
    wire [2:0] f_ent_rst;
    wire _9277;
    wire [1:0] _659;
    wire _661;
    wire _662;
    wire _656;
    wire _653;
    wire _654;
    wire _657;
    wire f_pre_fix;
    wire _9278;
    wire [15:0] _9289;
    wire _9275;
    wire _9276;
    wire [15:0] _9292;
    wire [15:0] _9294;
    wire [15:0] _455;
    reg [15:0] _9297;
    wire [15:0] _9301;
    wire [15:0] _456;
    wire [1:0] _1255;
    reg [15:0] _1256;
    wire _1258;
    wire _1348;
    wire [1:0] _611;
    wire [3:0] _612;
    wire [7:0] _613;
    reg [7:0] _9318;
    wire [111:0] _1223;
    wire [7:0] f_chgmask3;
    wire [111:0] _1217;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _9308;
    wire [7:0] _9309;
    wire [7:0] _9310;
    wire [7:0] f_watch;
    wire [7:0] _9305;
    wire [7:0] _9306;
    wire [7:0] _9311;
    wire _9302;
    wire _9303;
    wire [7:0] _9312;
    reg [7:0] _9315;
    wire [7:0] _9319;
    wire [7:0] f_kept;
    wire [7:0] _614;
    reg [7:0] _607;
    reg [7:0] _548;
    wire [7:0] _608;
    wire [7:0] f_chg_now;
    reg [7:0] _9332;
    wire _9321;
    wire [7:0] _9323;
    wire _9320;
    wire [7:0] _9324;
    wire [7:0] _9326;
    wire [7:0] _458;
    reg [7:0] _9329;
    wire [7:0] _9333;
    wire [7:0] f_changed;
    wire [7:0] _610;
    wire [7:0] f_changed_all;
    wire [7:0] _1249;
    wire _1251;
    wire _1252;
    wire [7:0] f_chgmask1;
    wire _1248;
    wire _1253;
    wire [7:0] _1242;
    wire [7:0] _1240;
    wire [7:0] _461;
    reg [7:0] _542;
    reg [7:0] f_pins_s;
    wire [7:0] _1241;
    wire [7:0] _1243;
    wire _1245;
    wire [111:0] _1211;
    wire f_valid1;
    wire _1246;
    wire _1254;
    wire _1349;
    wire _1359;
    wire _1401;
    wire _1402;
    wire _1406;
    wire f_fire1;
    wire [1:0] _1580;
    wire [1:0] f_winner;
    reg [2:0] _9096;
    wire [2:0] f_a_rst;
    wire _9334;
    wire _3703;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9335;
    wire [15:0] _9351;
    wire [15:0] _9353;
    wire [15:0] _462;
    reg [15:0] _9356;
    wire [15:0] _9360;
    wire [15:0] f_clk0;
    wire [1:0] _3270;
    reg [15:0] _3271;
    wire [15:0] _3269;
    wire _3272;
    wire [63:0] _658;
    wire _3267;
    wire _3265;
    wire _3266;
    wire _3268;
    wire _3273;
    wire _3275;
    wire _3300;
    wire f_viol_now;
    wire [2:0] _9366;
    wire [2:0] _9369;
    wire _9362;
    wire [2:0] _9370;
    wire _9361;
    wire [2:0] _9373;
    wire [2:0] _9375;
    wire [2:0] _464;
    reg [2:0] _9378;
    wire [2:0] _9382;
    wire [2:0] f_beat;
    wire _9385;
    wire [127:0] _9386;
    wire _9383;
    wire [127:0] _9387;
    wire [127:0] _466;
    reg [127:0] _3242;
    wire [127:0] _9391;
    wire [127:0] _467;
    wire [511:0] f_rec;
    wire [111:0] _593;
    wire f_valid0;
    wire _601;
    wire _621;
    wire _959;
    wire _1147;
    wire _1199;
    wire _1200;
    wire _1206;
    wire f_fire0;
    wire _1683;
    wire _1684;
    wire _1801;
    wire _9392;
    wire f_in_eval;
    wire _9393;
    wire _9394;
    wire _9401;
    wire _468;
    reg _3697;
    wire _3698;
    wire _3700;
    reg _3692;
    wire _3693;
    wire _9404;
    wire _9403;
    wire _9405;
    wire _9406;
    wire _469;
    reg _3689;
    wire _3694;
    wire f_stop_me;
    wire [1:0] _9698;
    wire _3681;
    reg _3684;
    wire _3685;
    wire _3675;
    reg _3678;
    wire _9408;
    wire [7:0] _9409;
    wire [7:0] _9410;
    wire [7:0] _470;
    reg [7:0] _1804;
    wire _1805;
    wire [7:0] _9420;
    wire [7:0] _9421;
    wire [3:0] _9416;
    wire _9418;
    wire _9413;
    wire _9414;
    wire _9411;
    wire _9412;
    wire _9415;
    wire _9419;
    wire [7:0] _9422;
    wire [7:0] _471;
    reg [7:0] _572;
    wire _3671;
    wire _3672;
    wire _3673;
    wire [5:0] _9426;
    wire [15:0] _9423;
    wire _9424;
    wire _9425;
    wire [5:0] _9427;
    wire [5:0] _472;
    reg [5:0] _3664;
    wire [6:0] _3665;
    wire _3666;
    wire [5:0] _9431;
    wire [15:0] _9428;
    wire _9429;
    wire _9430;
    wire [5:0] _9432;
    wire [5:0] _473;
    reg [5:0] _3659;
    wire [6:0] _3660;
    wire _3661;
    wire _3667;
    wire _3656;
    wire _3668;
    wire [5:0] _9435;
    wire [3:0] _9433;
    wire _9434;
    wire [5:0] _9436;
    wire [5:0] _9437;
    wire [5:0] _474;
    reg [5:0] _3652;
    wire [6:0] _3653;
    wire _3654;
    wire [5:0] _9440;
    wire _9439;
    wire [5:0] _9441;
    wire [5:0] _9442;
    wire [5:0] _475;
    reg [5:0] _3647;
    wire gnd;
    wire [6:0] _3648;
    wire _3649;
    wire _3655;
    wire _3669;
    wire [7:0] _9449;
    wire [7:0] _9450;
    wire [7:0] _476;
    reg [7:0] _9445;
    wire [7:0] _9457;
    wire [7:0] _9458;
    wire [7:0] _477;
    reg [7:0] _9453;
    wire [7:0] _9465;
    wire [7:0] _9466;
    wire [7:0] _478;
    reg [7:0] _9461;
    wire [7:0] _9473;
    wire [7:0] _9474;
    wire [7:0] _479;
    reg [7:0] _9469;
    wire [31:0] _9661;
    wire [31:0] _9659;
    wire [31:0] _9589;
    wire [30:0] _9587;
    wire [31:0] _9588;
    wire [31:0] _9590;
    wire [30:0] _9584;
    wire [31:0] _9585;
    wire [30:0] _9577;
    wire [31:0] _9578;
    wire [31:0] _9580;
    wire [30:0] _9574;
    wire [31:0] _9575;
    wire [30:0] _9567;
    wire [31:0] _9568;
    wire [31:0] _9570;
    wire [30:0] _9564;
    wire [31:0] _9565;
    wire [30:0] _9557;
    wire [31:0] _9558;
    wire [31:0] _9560;
    wire [30:0] _9554;
    wire [31:0] _9555;
    wire [30:0] _9547;
    wire [31:0] _9548;
    wire [31:0] _9550;
    wire [30:0] _9544;
    wire [31:0] _9545;
    wire [30:0] _9537;
    wire [31:0] _9538;
    wire [31:0] _9540;
    wire [30:0] _9534;
    wire [31:0] _9535;
    wire [30:0] _9527;
    wire [31:0] _9528;
    wire [31:0] _9530;
    wire [30:0] _9524;
    wire [31:0] _9525;
    wire [30:0] _9517;
    wire [31:0] _9518;
    wire [31:0] _9520;
    wire [30:0] _9514;
    wire [31:0] _9515;
    wire [7:0] _9508;
    wire [7:0] _9507;
    wire [7:0] _9506;
    wire [7:0] _9505;
    wire [7:0] _9504;
    wire [7:0] _9503;
    wire [7:0] _9502;
    wire [7:0] _9501;
    wire [7:0] _9500;
    wire [7:0] _9499;
    wire [7:0] _9498;
    wire [7:0] _9497;
    wire [7:0] _9496;
    wire [7:0] _9495;
    wire [7:0] _9494;
    wire [127:0] _481;
    wire [7:0] _9493;
    wire [3:0] _9490;
    wire [3:0] _9492;
    reg [7:0] _9509;
    wire [31:0] _9510;
    wire _9487;
    wire _9488;
    wire [31:0] _9592;
    wire [31:0] _9485;
    wire [31:0] _9593;
    wire [31:0] _482;
    reg [31:0] _9483;
    wire [31:0] _9511;
    wire _9512;
    wire [31:0] _9521;
    wire _9522;
    wire [31:0] _9531;
    wire _9532;
    wire [31:0] _9541;
    wire _9542;
    wire [31:0] _9551;
    wire _9552;
    wire [31:0] _9561;
    wire _9562;
    wire [31:0] _9571;
    wire _9572;
    wire [31:0] _9581;
    wire _9582;
    wire [31:0] _9591;
    wire [31:0] _9660;
    wire f_sw_match;
    wire _9663;
    wire _9665;
    wire _1972;
    wire _1971;
    wire f_store_we;
    wire _9653;
    wire _9654;
    wire _9656;
    wire _9658;
    wire [6:0] _2033;
    wire _9606;
    wire [6:0] _9600;
    wire [6:0] _9601;
    wire [6:0] _9602;
    wire [6:0] _483;
    reg [6:0] _9596;
    wire _9604;
    wire _9607;
    wire [6:0] _9609;
    wire [6:0] _9610;
    wire [6:0] _484;
    reg [6:0] _2035;
    wire [12:0] _2037;
    wire [12:0] _9613;
    wire [12:0] _9614;
    wire [12:0] _9612;
    wire [12:0] _9615;
    wire [12:0] _485;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _9649;
    wire [3:0] _9597;
    wire _9599;
    wire _9618;
    wire _9619;
    wire _486;
    reg _5160;
    wire f_spec_we;
    wire [3:0] _9446;
    wire _9448;
    wire _9622;
    wire [3:0] _9454;
    wire _9456;
    wire _9624;
    wire [3:0] _9462;
    wire _9464;
    wire _9626;
    wire [3:0] _9470;
    wire _9472;
    wire _9628;
    wire _5035;
    wire _5032;
    wire _5033;
    wire _5034;
    wire _5036;
    wire _9629;
    wire _487;
    reg _9643;
    wire _2225;
    wire _2226;
    wire _9632;
    wire _488;
    reg _1970;
    wire _9640;
    wire _9644;
    wire _9645;
    wire _9646;
    wire _9651;
    wire _9479;
    wire _9635;
    wire _9634;
    wire _9636;
    wire _9637;
    wire _489;
    reg _9477;
    wire _9478;
    wire _9480;
    wire _9639;
    wire _9652;
    wire _490;
    reg f_sweeping;
    wire _9666;
    wire _491;
    reg f_image_valid;
    wire _9669;
    wire [3:0] _4897;
    wire _9668;
    wire _9670;
    wire _4893;
    wire _4894;
    wire _4890;
    wire _4891;
    wire _3942;
    wire _4892;
    wire _4895;
    wire _9671;
    wire _492;
    reg _3640;
    wire _3644;
    wire _3670;
    wire _3674;
    wire _3679;
    wire _9672;
    wire _9673;
    wire _493;
    reg _977;
    wire f_slot;
    wire _3637;
    wire _3680;
    wire f_start_ok;
    wire [1:0] _9700;
    wire [1:0] _494;
    reg [1:0] _528;
    wire _524;
    wire [1:0] _9704;
    wire [1:0] _495;
    wire _520;
    wire _532;
    wire _9705;
    wire _496;
    wire _9709;
    wire _9707;
    wire _3937;
    wire _1849;
    wire _1844;
    wire _1850;
    wire _3938;
    wire _9708;
    wire _9710;
    wire [4:0] _9714;
    wire [4:0] _497;
    reg [4:0] _523;
    wire [2:0] _9784;
    wire [7:0] _9787;
    wire [2:0] _9783;
    reg [7:0] _9802;
    wire [12:0] _9780;
    wire [12:0] _9779;
    wire _9781;
    wire [7:0] _9803;
    wire [15:0] _9777;
    wire _9778;
    wire [7:0] _9806;
    wire _9776;
    wire [7:0] _9811;
    wire _9774;
    wire [7:0] _9812;
    wire [12:0] _9733;
    wire [15:0] _9735;
    wire [15:0] _9732;
    wire [2:0] _9727;
    wire _9729;
    wire _9726;
    wire _9730;
    wire [15:0] _9736;
    wire [7:0] _9722;
    wire [15:0] _9723;
    wire [7:0] _9719;
    wire [15:0] _9720;
    wire _9718;
    wire [15:0] _9721;
    wire _9716;
    wire [15:0] _9724;
    wire [15:0] _9737;
    wire [15:0] _9738;
    wire [15:0] _498;
    reg [15:0] _1950;
    wire [9:0] _3939;
    wire _3941;
    wire [7:0] _9903;
    wire [2:0] _1851;
    reg [7:0] _9927;
    wire _500;
    reg _1863;
    reg _1866;
    wire [6:0] _9739;
    wire [6:0] _9740;
    wire [6:0] _501;
    reg [6:0] _1860;
    wire [7:0] _1867;
    wire _9746;
    wire [7:0] _9747;
    wire [7:0] _9748;
    wire [7:0] _9750;
    wire [7:0] _502;
    reg [7:0] _1847;
    wire _1848;
    wire [1:0] _9755;
    wire _9752;
    wire _9753;
    wire [1:0] _9756;
    wire _1837;
    wire _1838;
    wire [1:0] _9757;
    wire [1:0] _9759;
    wire [1:0] _503;
    reg [1:0] _1841;
    wire _1843;
    wire _9771;
    wire [7:0] _9928;
    wire [6:0] _9768;
    wire [7:0] _9770;
    wire [2:0] _9761;
    wire _1831;
    wire _1827;
    wire _1832;
    wire [2:0] _9762;
    wire [2:0] _9764;
    wire [2:0] _504;
    reg [2:0] _1835;
    wire _5144;
    wire [7:0] _9929;
    reg _1830;
    wire _506;
    reg _1823;
    reg _1826;
    wire _5137;
    wire _5138;
    wire _5139;
    wire [7:0] _9930;
    wire _9743;
    reg _9742;
    wire _9744;
    wire [7:0] _9934;
    wire [7:0] _507;
    reg [7:0] _9767;
    wire _9935;
    wire vdd;
    wire _509;
    wire _511;
    wire _513;
    reg _1817;
    reg _1819;
    wire _1820;
    wire _9936;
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
    assign _1916 = { _578,
                     _548 };
    assign _1910 = _45[11:0];
    assign _1907 = _1900 < _1897;
    assign _1908 = f_s2_two & _1907;
    assign _1909 = _1908 ? _1897 : _1900;
    assign _1911 = _1909 < _1910;
    assign _1912 = _1911 ? _1910 : _1909;
    assign _1913 = _1893 ? _1909 : _1912;
    assign _1899 = 12'b000000000000;
    assign _1676 = 12'b111111111111;
    assign _1673 = _1671[11:0];
    assign _1670 = 13'b0000000000000;
    assign _1667 = 10'b0000000000;
    assign _1668 = { _1667,
                     _1664 };
    assign _1669 = _1660 - _1668;
    assign _1663 = 3'b000;
    assign _1638 = f_wt_d[2:0];
    assign _1639 = _589 ? _1638 : _1634;
    assign _2 = _1639;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1664 <= _1663;
        else
            _1664 <= _2;
    end
    assign _1665 = { _1667,
                     _1664 };
    assign _1648 = f_wt_d[16:4];
    assign _1646 = 13'b1111111111111;
    assign _1645 = _1643[12:0];
    assign _1640 = 16'b0001111111111111;
    assign _1644 = _1640 < _1643;
    assign _1647 = _1644 ? _1646 : _1645;
    assign _1649 = _589 ? _1648 : _1647;
    assign _3 = _1649;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1660 <= _1670;
        else
            _1660 <= _3;
    end
    assign _1666 = _1660 < _1665;
    assign _1671 = _1666 ? _1670 : _1669;
    assign _1657 = 13'b0111111111111;
    assign _1672 = _1657 < _1671;
    assign _1675 = _1672 ? _1676 : _1673;
    assign _1655 = 1'b0;
    assign _1652 = f_wt_d[3:3];
    assign _1650 = 16'b1111111111111111;
    assign _1651 = _1643 == _1650;
    assign _1653 = _589 ? _1652 : _1651;
    assign _4 = _1653;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1656 <= _1655;
        else
            _1656 <= _4;
    end
    assign _1677 = _1656 ? _1676 : _1675;
    assign _5 = _1677;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1900 <= _1899;
        else
            _1900 <= _5;
    end
    assign _1680 = _1643[11:0];
    assign _1678 = 16'b0000111111111111;
    assign _1679 = _1678 < _1643;
    assign _1682 = _1679 ? _1676 : _1680;
    assign _6 = _1682;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1897 <= _1899;
        else
            _1897 <= _6;
    end
    assign _1901 = _1897 < _1900;
    assign _1902 = f_s2_two & _1901;
    assign _1903 = _1902 ? _1897 : _1900;
    assign _1894 = _45[23:12];
    assign _1904 = _1894 < _1903;
    assign _1905 = _1904 ? _1894 : _1903;
    assign _1892 = 8'b00000000;
    assign _1893 = _1877 == _1892;
    assign _1906 = _1893 ? _1903 : _1905;
    assign _1890 = 8'b11111111;
    assign _1889 = _1887[7:0];
    assign _1884 = 2'b10;
    assign _1883 = 2'b01;
    assign _7 = _1815;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_two <= _1655;
        else
            f_s2_two <= _7;
    end
    assign _1885 = f_s2_two ? _1884 : _1883;
    assign _1879 = 7'b0000000;
    assign _1886 = { _1879,
                     _1885 };
    assign _1877 = _45[31:24];
    assign _1878 = { gnd,
                     _1877 };
    assign _1887 = _1878 + _1886;
    assign _1888 = _1887[8:8];
    assign _1891 = _1888 ? _1890 : _1889;
    assign _1914 = { _1891,
                     _1906,
                     _1913 };
    assign _1856 = 32'b00000000000000000000000000000000;
    assign _1868 = _1857[31:8];
    assign _1869 = { _1867,
                     _1868 };
    assign _1870 = _1854 ? _1869 : _1857;
    assign _8 = _1870;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1857 <= _1856;
        else
            _1857 <= _8;
    end
    assign _1915 = f_s2_v ? _1914 : _1857;
    assign _1917 = f_tw_v ? _1916 : _1915;
    assign _1935 = f_s2_v | f_host_cov_we;
    assign _1936 = _1935 | f_tw_v;
    assign _1940 = ~ f_tw_v;
    assign _1933 = ~ f_sweeping;
    assign _1928 = ~ f_tw_v;
    assign _1926 = ~ f_wt_v;
    assign _1924 = ~ f_s1_v;
    assign _1922 = ~ f_s2_v;
    assign _1921 = _1920 & _532;
    assign _1923 = _1921 & _1922;
    assign _1925 = _1923 & _1924;
    assign _1927 = _1925 & _1926;
    assign _1929 = _1927 & _1928;
    assign f_host_cov_we = _1929 & _1933;
    assign _1938 = ~ f_host_cov_we;
    assign _1937 = ~ f_s2_v;
    assign _1939 = _1937 & _1938;
    assign _1941 = _1939 & _1940;
    assign _12 = _1944;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1966 <= _1892;
        else
            _1966 <= _12;
    end
    assign _13 = f_s1_addr;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_addr <= _1892;
        else
            f_s2_addr <= _13;
    end
    assign _1954 = _1950[9:2];
    assign _1955 = _1953 ? _1954 : _1947;
    assign _1956 = _1854 ? _1955 : _1947;
    assign _14 = _1956;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1947 <= _1892;
        else
            _1947 <= _14;
    end
    assign _1957 = _1950[9:2];
    assign _1958 = _1920 ? _1947 : _1957;
    assign _1959 = f_s1_v ? f_s1_addr : _1958;
    assign _1963 = f_s2_v ? f_s2_addr : _1959;
    assign _1967 = f_tw_v ? _1966 : _1963;
    assign _2222 = _2214 & _2212;
    assign _2221 = _2214 & _2210;
    assign _2220 = _2214 & _2208;
    assign _2219 = _2214 & _2206;
    assign _2218 = _2214 & _2203;
    assign _2217 = _2214 & _2200;
    assign _2216 = _2214 & _2196;
    assign _2214 = ~ _2187;
    assign _2215 = _2214 & _2192;
    assign _2212 = _2205 & _2202;
    assign _2213 = _2187 & _2212;
    assign _2210 = _2205 & _2199;
    assign _2211 = _2187 & _2210;
    assign _2208 = _2205 & _2195;
    assign _2209 = _2187 & _2208;
    assign _2205 = ~ _2188;
    assign _2206 = _2205 & _2191;
    assign _2207 = _2187 & _2206;
    assign _2202 = _2198 & _2194;
    assign _2203 = _2188 & _2202;
    assign _2204 = _2187 & _2203;
    assign _2198 = ~ _2189;
    assign _2199 = _2198 & _2190;
    assign _2200 = _2188 & _2199;
    assign _2201 = _2187 & _2200;
    assign _2194 = ~ _2190;
    assign _2195 = _2189 & _2194;
    assign _2196 = _2188 & _2195;
    assign _2197 = _2187 & _2196;
    assign _2190 = _2186[0:0];
    assign _2189 = _2186[1:1];
    assign _2191 = _2189 & _2190;
    assign _2188 = _2186[2:2];
    assign _2192 = _2188 & _2191;
    assign _2185 = _2184[3:0];
    assign _2181 = _2180[3:0];
    assign _2186 = f_store_we ? _2185 : _2181;
    assign _2187 = _2186[3:3];
    assign _2193 = _2187 & _2192;
    assign _2223 = { _2193,
                     _2197,
                     _2201,
                     _2204,
                     _2207,
                     _2209,
                     _2211,
                     _2213,
                     _2215,
                     _2216,
                     _2217,
                     _2218,
                     _2219,
                     _2220,
                     _2221,
                     _2222 };
    assign _2230 = _2226 ? _1867 : _2229;
    assign _17 = _2230;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2229 <= _1892;
        else
            _2229 <= _17;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2593 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2593;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wd0 <= _1892;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2950 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _2950;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wd1 <= _1892;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2993 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _2993;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_w <= _1892;
        else
            f_tb_w <= _22;
    end
    assign _3000 = _2996 ? _1867 : _2999;
    assign _23 = _3000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2999 <= _1892;
        else
            _2999 <= _23;
    end
    assign _3022 = _3018 ? _2999 : _3021;
    assign _24 = _3022;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3021 <= _1892;
        else
            _3021 <= _24;
    end
    assign _3023 = f_tb_wv ? f_tb_w : _3021;
    assign _3024 = f_pkt_g1 ? f_pkt_wd1 : _3023;
    assign _3025 = f_pkt_g0 ? f_pkt_wd0 : _3024;
    assign _3026 = f_store_we ? _2229 : _3025;
    assign _3027 = { _3026,
                     _3026 };
    assign _3028 = { _3027,
                     _3027 };
    assign _3029 = { _3028,
                     _3028 };
    assign _3030 = { _3029,
                     _3029 };
    assign _3048 = f_store_we | _3047;
    assign _3046 = f_pkt_gh & _3045;
    assign _3032 = f_pkt_g1 & _2113;
    assign _3031 = f_pkt_g0 & _2046;
    assign _3033 = _3031 | _3032;
    assign _3034 = _3033 | f_tb_wr;
    assign _3047 = _3034 | _3046;
    assign _3056 = ~ _3047;
    assign _3050 = f_pkt_g0 | f_pkt_g1;
    assign _3054 = _3050 | f_tb_rd;
    assign _3055 = _3054 | f_pkt_gh;
    assign _3057 = _3055 & _3056;
    assign _3049 = f_fetch_rd | f_sweeping;
    assign _3058 = _3049 | _3057;
    assign _3069 = f_beat[1:0];
    assign _3070 = { _195,
                     _3069 };
    assign _3067 = f_sw_cnt[11:4];
    assign _3059 = _1950[11:0];
    assign _3060 = _2226 ? _3059 : _2184;
    assign _28 = _3060;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2184 <= _1899;
        else
            _2184 <= _28;
    end
    assign _3062 = _2184[11:4];
    assign _3061 = _2180[11:4];
    assign _3063 = f_store_we ? _3062 : _3061;
    assign _3068 = f_sweeping ? _3067 : _3063;
    assign _3071 = f_fetch_rd ? _3070 : _3068;
    assign _3218 = _3085 & _3217;
    assign _3219 = ~ _3218;
    assign _3220 = f_poe & _3219;
    assign _3221 = ~ _3085;
    assign _3222 = _3217 & _3221;
    assign _3295 = { _3288,
                     _3291,
                     _3294 };
    assign _3264 = { _3236,
                     _3259,
                     _3263,
                     _185 };
    assign _3229 = _3227[5:4];
    assign _3233 = { _3229,
                     _3232 };
    assign _3228 = _3227[3:0];
    assign _3223 = _1804[5:4];
    always @* begin
        case (_3223)
        0:
            _3296 = _3228;
        1:
            _3296 = _3233;
        2:
            _3296 = _3264;
        default:
            _3296 = _3295;
        endcase
    end
    assign _9932 = ~ _161;
    assign _9931 = ~ _162;
    assign _9933 = { _172,
                     _171,
                     _170,
                     _163,
                     _9931,
                     _9932,
                     _160,
                     _159 };
    assign _3362 = _3338 ? _3361 : _3341;
    assign _36 = _3362;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3341 <= _1892;
        else
            _3341 <= _36;
    end
    assign _37 = _3341;
    assign _9926 = _7282 ? _1892 : _37;
    assign _3577 = 5'b11111;
    assign _3578 = _38 == _3577;
    assign _3579 = _3366 & _3578;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3580 <= _1892;
        else
            if (_3579)
                _3580 <= _312;
    end
    assign _3571 = 5'b11110;
    assign _3572 = _38 == _3571;
    assign _3573 = _3366 & _3572;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3574 <= _1892;
        else
            if (_3573)
                _3574 <= _312;
    end
    assign _3565 = 5'b11101;
    assign _3566 = _38 == _3565;
    assign _3567 = _3366 & _3566;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3568 <= _1892;
        else
            if (_3567)
                _3568 <= _312;
    end
    assign _3559 = 5'b11100;
    assign _3560 = _38 == _3559;
    assign _3561 = _3366 & _3560;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3562 <= _1892;
        else
            if (_3561)
                _3562 <= _312;
    end
    assign _3553 = 5'b11011;
    assign _3554 = _38 == _3553;
    assign _3555 = _3366 & _3554;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3556 <= _1892;
        else
            if (_3555)
                _3556 <= _312;
    end
    assign _3547 = 5'b11010;
    assign _3548 = _38 == _3547;
    assign _3549 = _3366 & _3548;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3550 <= _1892;
        else
            if (_3549)
                _3550 <= _312;
    end
    assign _3541 = 5'b11001;
    assign _3542 = _38 == _3541;
    assign _3543 = _3366 & _3542;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3544 <= _1892;
        else
            if (_3543)
                _3544 <= _312;
    end
    assign _3535 = 5'b11000;
    assign _3536 = _38 == _3535;
    assign _3537 = _3366 & _3536;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3538 <= _1892;
        else
            if (_3537)
                _3538 <= _312;
    end
    assign _3529 = 5'b10111;
    assign _3530 = _38 == _3529;
    assign _3531 = _3366 & _3530;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3532 <= _1892;
        else
            if (_3531)
                _3532 <= _312;
    end
    assign _3523 = 5'b10110;
    assign _3524 = _38 == _3523;
    assign _3525 = _3366 & _3524;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3526 <= _1892;
        else
            if (_3525)
                _3526 <= _312;
    end
    assign _3517 = 5'b10101;
    assign _3518 = _38 == _3517;
    assign _3519 = _3366 & _3518;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3520 <= _1892;
        else
            if (_3519)
                _3520 <= _312;
    end
    assign _3511 = 5'b10100;
    assign _3512 = _38 == _3511;
    assign _3513 = _3366 & _3512;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3514 <= _1892;
        else
            if (_3513)
                _3514 <= _312;
    end
    assign _3505 = 5'b10011;
    assign _3506 = _38 == _3505;
    assign _3507 = _3366 & _3506;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3508 <= _1892;
        else
            if (_3507)
                _3508 <= _312;
    end
    assign _3499 = 5'b10010;
    assign _3500 = _38 == _3499;
    assign _3501 = _3366 & _3500;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3502 <= _1892;
        else
            if (_3501)
                _3502 <= _312;
    end
    assign _3493 = 5'b10001;
    assign _3494 = _38 == _3493;
    assign _3495 = _3366 & _3494;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3496 <= _1892;
        else
            if (_3495)
                _3496 <= _312;
    end
    assign _3487 = 5'b10000;
    assign _3488 = _38 == _3487;
    assign _3489 = _3366 & _3488;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3490 <= _1892;
        else
            if (_3489)
                _3490 <= _312;
    end
    assign _3481 = 5'b01111;
    assign _3482 = _38 == _3481;
    assign _3483 = _3366 & _3482;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3484 <= _1892;
        else
            if (_3483)
                _3484 <= _312;
    end
    assign _3475 = 5'b01110;
    assign _3476 = _38 == _3475;
    assign _3477 = _3366 & _3476;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3478 <= _1892;
        else
            if (_3477)
                _3478 <= _312;
    end
    assign _3469 = 5'b01101;
    assign _3470 = _38 == _3469;
    assign _3471 = _3366 & _3470;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3472 <= _1892;
        else
            if (_3471)
                _3472 <= _312;
    end
    assign _3463 = 5'b01100;
    assign _3464 = _38 == _3463;
    assign _3465 = _3366 & _3464;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3466 <= _1892;
        else
            if (_3465)
                _3466 <= _312;
    end
    assign _3457 = 5'b01011;
    assign _3458 = _38 == _3457;
    assign _3459 = _3366 & _3458;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3460 <= _1892;
        else
            if (_3459)
                _3460 <= _312;
    end
    assign _3451 = 5'b01010;
    assign _3452 = _38 == _3451;
    assign _3453 = _3366 & _3452;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3454 <= _1892;
        else
            if (_3453)
                _3454 <= _312;
    end
    assign _3445 = 5'b01001;
    assign _3446 = _38 == _3445;
    assign _3447 = _3366 & _3446;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3448 <= _1892;
        else
            if (_3447)
                _3448 <= _312;
    end
    assign _3439 = 5'b01000;
    assign _3440 = _38 == _3439;
    assign _3441 = _3366 & _3440;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3442 <= _1892;
        else
            if (_3441)
                _3442 <= _312;
    end
    assign _3433 = 5'b00111;
    assign _3434 = _38 == _3433;
    assign _3435 = _3366 & _3434;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3436 <= _1892;
        else
            if (_3435)
                _3436 <= _312;
    end
    assign _3427 = 5'b00110;
    assign _3428 = _38 == _3427;
    assign _3429 = _3366 & _3428;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3430 <= _1892;
        else
            if (_3429)
                _3430 <= _312;
    end
    assign _3421 = 5'b00101;
    assign _3422 = _38 == _3421;
    assign _3423 = _3366 & _3422;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3424 <= _1892;
        else
            if (_3423)
                _3424 <= _312;
    end
    assign _3415 = 5'b00100;
    assign _3416 = _38 == _3415;
    assign _3417 = _3366 & _3416;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3418 <= _1892;
        else
            if (_3417)
                _3418 <= _312;
    end
    assign _3409 = 5'b00011;
    assign _3410 = _38 == _3409;
    assign _3411 = _3366 & _3410;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3412 <= _1892;
        else
            if (_3411)
                _3412 <= _312;
    end
    assign _3403 = 5'b00010;
    assign _3404 = _38 == _3403;
    assign _3405 = _3366 & _3404;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3406 <= _1892;
        else
            if (_3405)
                _3406 <= _312;
    end
    assign _3397 = 5'b00001;
    assign _3398 = _38 == _3397;
    assign _3399 = _3366 & _3398;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3400 <= _1892;
        else
            if (_3399)
                _3400 <= _312;
    end
    assign _3391 = 5'b00000;
    assign _3373 = f_rx_rc[4:0];
    assign _3374 = _3372 + _3373;
    assign _3368 = _38 + _3397;
    assign _3369 = _3366 ? _3368 : _38;
    assign _3375 = _309 ? _3374 : _3369;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3378 <= _3391;
        else
            _3378 <= _3375;
    end
    assign _38 = _3378;
    assign _3392 = _38 == _3391;
    assign _3393 = _3366 & _3392;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3394 <= _1892;
        else
            if (_3393)
                _3394 <= _312;
    end
    assign _3387 = _3372 + _3397;
    assign _3388 = _3385 ? _3387 : _3372;
    assign _39 = _3388;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3372 <= _3391;
        else
            _3372 <= _39;
    end
    always @* begin
        case (_3372)
        0:
            _3581 = _3394;
        1:
            _3581 = _3400;
        2:
            _3581 = _3406;
        3:
            _3581 = _3412;
        4:
            _3581 = _3418;
        5:
            _3581 = _3424;
        6:
            _3581 = _3430;
        7:
            _3581 = _3436;
        8:
            _3581 = _3442;
        9:
            _3581 = _3448;
        10:
            _3581 = _3454;
        11:
            _3581 = _3460;
        12:
            _3581 = _3466;
        13:
            _3581 = _3472;
        14:
            _3581 = _3478;
        15:
            _3581 = _3484;
        16:
            _3581 = _3490;
        17:
            _3581 = _3496;
        18:
            _3581 = _3502;
        19:
            _3581 = _3508;
        20:
            _3581 = _3514;
        21:
            _3581 = _3520;
        22:
            _3581 = _3526;
        23:
            _3581 = _3532;
        24:
            _3581 = _3538;
        25:
            _3581 = _3544;
        26:
            _3581 = _3550;
        27:
            _3581 = _3556;
        28:
            _3581 = _3562;
        29:
            _3581 = _3568;
        30:
            _3581 = _3574;
        default:
            _3581 = _3580;
        endcase
    end
    assign _40 = _3581;
    assign _9923 = _162 ? _1892 : _40;
    assign _9917 = _43[47:40];
    assign _9916 = _43[39:32];
    assign _9915 = _43[31:24];
    assign _9914 = _43[23:16];
    assign _9913 = _43[15:8];
    assign _3623 = 2'b11;
    assign _3624 = _3588 == _3623;
    assign _3625 = _3585 & _3624;
    assign _3622 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3626 <= _3622;
        else
            if (_3625)
                _3626 <= _97;
    end
    assign _3618 = _3588 == _1884;
    assign _3619 = _3585 & _3618;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3620 <= _3622;
        else
            if (_3619)
                _3620 <= _97;
    end
    assign _3612 = _3588 == _1883;
    assign _3613 = _3585 & _3612;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3614 <= _3622;
        else
            if (_3613)
                _3614 <= _97;
    end
    assign _3605 = 2'b00;
    assign _3590 = _3588 + _1883;
    assign _3591 = _3585 ? _3590 : _3588;
    assign _41 = _3591;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3588 <= _3605;
        else
            _3588 <= _41;
    end
    assign _3606 = _3588 == _3605;
    assign _3607 = _3585 & _3606;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3608 <= _3622;
        else
            if (_3607)
                _3608 <= _97;
    end
    assign _3601 = _3599 + _1883;
    assign _3602 = _3596 ? _3601 : _3599;
    assign _42 = _3602;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3599 <= _3605;
        else
            _3599 <= _42;
    end
    always @* begin
        case (_3599)
        0:
            _3627 = _3608;
        1:
            _3627 = _3614;
        2:
            _3627 = _3620;
        default:
            _3627 = _3626;
        endcase
    end
    assign _43 = _3627;
    assign _9912 = _43[7:0];
    assign _9911 = _1950[2:0];
    always @* begin
        case (_9911)
        0:
            _9918 = _9912;
        1:
            _9918 = _9913;
        2:
            _9918 = _9914;
        3:
            _9918 = _9915;
        4:
            _9918 = _9916;
        default:
            _9918 = _9917;
        endcase
    end
    assign _9920 = _161 ? _1892 : _9918;
    assign _9909 = _46[31:24];
    assign _9908 = _46[23:16];
    assign _9907 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _3628 = ~ f_sweeping;
    assign _3629 = _532 & _3628;
    assign _3631 = _3629 ? _45 : _1856;
    assign _46 = _3631;
    assign _9906 = _46[7:0];
    assign _9905 = _1950[1:0];
    always @* begin
        case (_9905)
        0:
            _9910 = _9906;
        1:
            _9910 = _9907;
        2:
            _9910 = _9908;
        default:
            _9910 = _9909;
        endcase
    end
    assign _3952 = 4'b0000;
    assign _3989 = _48 == _1892;
    assign _3990 = ~ _3989;
    assign _3987 = _422 == _1883;
    assign _3991 = _3987 & _3990;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3981 <= _1892;
        else
            _3981 <= _3085;
    end
    assign _3972 = _3085 & _58;
    assign _3973 = ~ _3972;
    assign _3080 = ~ _3078;
    assign _3081 = _3080 & _47;
    assign _3734 = _658[23:16];
    assign _3732 = _1223[86:79];
    assign _3731 = _1217[86:79];
    assign _3730 = _1211[86:79];
    assign _3729 = _593[86:79];
    always @* begin
        case (f_winner)
        0:
            _3733 = _3729;
        1:
            _3733 = _3730;
        2:
            _3733 = _3731;
        default:
            _3733 = _3732;
        endcase
    end
    assign _3735 = f_entry_now ? _3734 : _3733;
    assign _3736 = _3735 & f_a_mask;
    assign _3727 = ~ f_a_mask;
    assign _3728 = _48 & _3727;
    assign _3737 = _3728 | _3736;
    assign _3778 = _3737 | _3777;
    assign _3634 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3635 <= _1892;
        else
            if (_3634)
                _3635 <= _49;
    end
    assign _47 = _3635;
    assign _3636 = f_slot ? _50 : _47;
    assign _48 = _3636;
    assign _3779 = _3709 ? _3778 : _48;
    assign _3781 = f_stop_me ? _1892 : _3779;
    assign _3783 = f_start_ok ? _1892 : _3781;
    assign _49 = _3783;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3786 <= _1892;
        else
            if (f_slot)
                _3786 <= _49;
    end
    assign _50 = _3786;
    assign _3075 = { _524,
                     _524 };
    assign _3076 = { _3075,
                     _3075 };
    assign _3077 = { _3076,
                     _3076 };
    assign _3078 = _3074 & _3077;
    assign _3079 = _3078 & _50;
    assign f_poe = _3079 | _3081;
    assign _3974 = f_poe & _3973;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3977 <= _1892;
        else
            _3977 <= _3974;
    end
    assign _3967 = ~ _3085;
    always @* begin
        case (_3206)
        0:
            _3215 = f_lane0_ck;
        1:
            _3215 = f_lane1_ck;
        default:
            _3215 = _3207;
        endcase
    end
    assign _3213 = f_lane1_out & _3207;
    assign _3212 = ~ f_lane1_out;
    assign _3210 = ~ f_lane0_out;
    assign _3211 = _3210 & _3207;
    assign _3209 = f_lane0_out & _3207;
    assign _3208 = ~ f_lane0_out;
    assign _3207 = f_pout[0:0];
    assign _3206 = _3099[2:0];
    always @* begin
        case (_3206)
        0:
            _3214 = _3207;
        1:
            _3214 = f_lane0_out;
        2:
            _3214 = _3208;
        3:
            _3214 = _3209;
        4:
            _3214 = _3211;
        5:
            _3214 = f_lane1_out;
        6:
            _3214 = _3212;
        default:
            _3214 = _3213;
        endcase
    end
    assign _3205 = _3088[0:0];
    assign _3216 = _3205 ? _3215 : _3214;
    always @* begin
        case (_3194)
        0:
            _3203 = f_lane0_ck;
        1:
            _3203 = f_lane1_ck;
        default:
            _3203 = _3195;
        endcase
    end
    assign _3201 = f_lane1_out & _3195;
    assign _3200 = ~ f_lane1_out;
    assign _3198 = ~ f_lane0_out;
    assign _3199 = _3198 & _3195;
    assign _3197 = f_lane0_out & _3195;
    assign _3196 = ~ f_lane0_out;
    assign _3195 = f_pout[1:1];
    assign _3194 = _3099[5:3];
    always @* begin
        case (_3194)
        0:
            _3202 = _3195;
        1:
            _3202 = f_lane0_out;
        2:
            _3202 = _3196;
        3:
            _3202 = _3197;
        4:
            _3202 = _3199;
        5:
            _3202 = f_lane1_out;
        6:
            _3202 = _3200;
        default:
            _3202 = _3201;
        endcase
    end
    assign _3193 = _3088[1:1];
    assign _3204 = _3193 ? _3203 : _3202;
    always @* begin
        case (_3182)
        0:
            _3191 = f_lane0_ck;
        1:
            _3191 = f_lane1_ck;
        default:
            _3191 = _3183;
        endcase
    end
    assign _3189 = f_lane1_out & _3183;
    assign _3188 = ~ f_lane1_out;
    assign _3186 = ~ f_lane0_out;
    assign _3187 = _3186 & _3183;
    assign _3185 = f_lane0_out & _3183;
    assign _3184 = ~ f_lane0_out;
    assign _3183 = f_pout[2:2];
    assign _3182 = _3099[8:6];
    always @* begin
        case (_3182)
        0:
            _3190 = _3183;
        1:
            _3190 = f_lane0_out;
        2:
            _3190 = _3184;
        3:
            _3190 = _3185;
        4:
            _3190 = _3187;
        5:
            _3190 = f_lane1_out;
        6:
            _3190 = _3188;
        default:
            _3190 = _3189;
        endcase
    end
    assign _3181 = _3088[2:2];
    assign _3192 = _3181 ? _3191 : _3190;
    always @* begin
        case (_3170)
        0:
            _3179 = f_lane0_ck;
        1:
            _3179 = f_lane1_ck;
        default:
            _3179 = _3171;
        endcase
    end
    assign _3177 = f_lane1_out & _3171;
    assign _3176 = ~ f_lane1_out;
    assign _3174 = ~ f_lane0_out;
    assign _3175 = _3174 & _3171;
    assign _3173 = f_lane0_out & _3171;
    assign _3172 = ~ f_lane0_out;
    assign _3171 = f_pout[3:3];
    assign _3170 = _3099[11:9];
    always @* begin
        case (_3170)
        0:
            _3178 = _3171;
        1:
            _3178 = f_lane0_out;
        2:
            _3178 = _3172;
        3:
            _3178 = _3173;
        4:
            _3178 = _3175;
        5:
            _3178 = f_lane1_out;
        6:
            _3178 = _3176;
        default:
            _3178 = _3177;
        endcase
    end
    assign _3169 = _3088[3:3];
    assign _3180 = _3169 ? _3179 : _3178;
    always @* begin
        case (_3158)
        0:
            _3167 = f_lane0_ck;
        1:
            _3167 = f_lane1_ck;
        default:
            _3167 = _3159;
        endcase
    end
    assign _3165 = f_lane1_out & _3159;
    assign _3164 = ~ f_lane1_out;
    assign _3162 = ~ f_lane0_out;
    assign _3163 = _3162 & _3159;
    assign _3161 = f_lane0_out & _3159;
    assign _3160 = ~ f_lane0_out;
    assign _3159 = f_pout[4:4];
    assign _3158 = _3099[14:12];
    always @* begin
        case (_3158)
        0:
            _3166 = _3159;
        1:
            _3166 = f_lane0_out;
        2:
            _3166 = _3160;
        3:
            _3166 = _3161;
        4:
            _3166 = _3163;
        5:
            _3166 = f_lane1_out;
        6:
            _3166 = _3164;
        default:
            _3166 = _3165;
        endcase
    end
    assign _3157 = _3088[4:4];
    assign _3168 = _3157 ? _3167 : _3166;
    always @* begin
        case (_3146)
        0:
            _3155 = f_lane0_ck;
        1:
            _3155 = f_lane1_ck;
        default:
            _3155 = _3147;
        endcase
    end
    assign _3153 = f_lane1_out & _3147;
    assign _3152 = ~ f_lane1_out;
    assign _3150 = ~ f_lane0_out;
    assign _3151 = _3150 & _3147;
    assign _3149 = f_lane0_out & _3147;
    assign _3148 = ~ f_lane0_out;
    assign _3147 = f_pout[5:5];
    assign _3146 = _3099[17:15];
    always @* begin
        case (_3146)
        0:
            _3154 = _3147;
        1:
            _3154 = f_lane0_out;
        2:
            _3154 = _3148;
        3:
            _3154 = _3149;
        4:
            _3154 = _3151;
        5:
            _3154 = f_lane1_out;
        6:
            _3154 = _3152;
        default:
            _3154 = _3153;
        endcase
    end
    assign _3145 = _3088[5:5];
    assign _3156 = _3145 ? _3155 : _3154;
    always @* begin
        case (_3134)
        0:
            _3143 = f_lane0_ck;
        1:
            _3143 = f_lane1_ck;
        default:
            _3143 = _3135;
        endcase
    end
    assign _3141 = f_lane1_out & _3135;
    assign _3140 = ~ f_lane1_out;
    assign _3138 = ~ f_lane0_out;
    assign _3139 = _3138 & _3135;
    assign _3137 = f_lane0_out & _3135;
    assign _3136 = ~ f_lane0_out;
    assign _3135 = f_pout[6:6];
    assign _3134 = _3099[20:18];
    always @* begin
        case (_3134)
        0:
            _3142 = _3135;
        1:
            _3142 = f_lane0_out;
        2:
            _3142 = _3136;
        3:
            _3142 = _3137;
        4:
            _3142 = _3139;
        5:
            _3142 = f_lane1_out;
        6:
            _3142 = _3140;
        default:
            _3142 = _3141;
        endcase
    end
    assign _3133 = _3088[6:6];
    assign _3144 = _3133 ? _3143 : _3142;
    assign _3837 = _2921 & _3834;
    assign _3834 = _2601[2:2];
    assign _3835 = ~ _3834;
    assign _3836 = f_strobe1 ? _3835 : _3129;
    assign _3838 = _3825 ? _3837 : _3836;
    assign _3840 = _3819 ? _1655 : _3838;
    assign _51 = _3840;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3129 <= _1655;
        else
            _3129 <= _51;
    end
    assign _3126 = _2601[1:1];
    assign f_lane1_ck = _3126 ^ _3129;
    assign _3891 = _2564 & _3888;
    assign _3888 = _2238[2:2];
    assign _3889 = ~ _3888;
    assign _3890 = f_strobe0 ? _3889 : _3124;
    assign _3892 = _3879 ? _3891 : _3890;
    assign _3894 = _3873 ? _1655 : _3892;
    assign _52 = _3894;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3124 <= _1655;
        else
            _3124 <= _52;
    end
    assign _3121 = _2238[1:1];
    assign f_lane0_ck = _3121 ^ _3124;
    always @* begin
        case (_3100)
        0:
            _3131 = f_lane0_ck;
        1:
            _3131 = f_lane1_ck;
        default:
            _3131 = _3109;
        endcase
    end
    assign _3119 = f_lane1_out & _3109;
    assign _3118 = ~ f_lane1_out;
    assign _3114 = ~ f_lane0_out;
    assign _3115 = _3114 & _3109;
    assign _3113 = f_lane0_out & _3109;
    assign _3112 = ~ f_lane0_out;
    assign _3106 = ~ _3104;
    assign _3107 = _3106 & _53;
    assign _3924 = _3923[3:0];
    assign _3926 = { _3924,
                     _3952 };
    assign _3920 = _3919[5:0];
    assign _3922 = { _3920,
                     _3605 };
    assign _3916 = f_tx_sr[6:0];
    assign _3918 = { _3916,
                     _1655 };
    assign _3915 = f_w_tx_pin[0:0];
    assign _3919 = _3915 ? _3918 : f_tx_sr;
    assign _3914 = f_w_tx_pin[1:1];
    assign _3923 = _3914 ? _3922 : _3919;
    assign _3913 = f_w_tx_pin[2:2];
    assign _3927 = _3913 ? _3926 : _3923;
    assign _3928 = _3927 & _3777;
    assign _3777 = _3776 & _3725;
    assign _3911 = ~ _3777;
    assign _3907 = _658[15:8];
    assign _3905 = _1223[78:71];
    assign _3904 = _1217[78:71];
    assign _3903 = _1211[78:71];
    assign _3902 = _593[78:71];
    always @* begin
        case (f_winner)
        0:
            _3906 = _3902;
        1:
            _3906 = _3903;
        2:
            _3906 = _3904;
        default:
            _3906 = _3905;
        endcase
    end
    assign _3908 = f_entry_now ? _3907 : _3906;
    assign _3909 = _3908 & f_a_mask;
    assign f_a_mask = _3716 & _3725;
    assign _3900 = ~ f_a_mask;
    assign _3901 = _54 & _3900;
    assign _3910 = _3901 | _3909;
    assign _3912 = _3910 & _3911;
    assign _3929 = _3912 | _3928;
    assign _3897 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3898 <= _1892;
        else
            if (_3897)
                _3898 <= _55;
    end
    assign _53 = _3898;
    assign _3899 = f_slot ? _56 : _53;
    assign _54 = _3899;
    assign _3709 = f_act_en & f_drive;
    assign _3930 = _3709 ? _3929 : _54;
    assign _3932 = f_start_ok ? _1892 : _3930;
    assign _55 = _3932;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3935 <= _1892;
        else
            if (f_slot)
                _3935 <= _55;
    end
    assign _56 = _3935;
    assign _3101 = { _524,
                     _524 };
    assign _3102 = { _3101,
                     _3101 };
    assign _3103 = { _3102,
                     _3102 };
    assign _3104 = _3074 & _3103;
    assign _3105 = _3104 & _56;
    assign f_pout = _3105 | _3107;
    assign _3109 = f_pout[7:7];
    assign _3099 = { _3092,
                     _3095,
                     _3098 };
    assign _3100 = _3099[23:21];
    always @* begin
        case (_3100)
        0:
            _3120 = _3109;
        1:
            _3120 = f_lane0_out;
        2:
            _3120 = _3112;
        3:
            _3120 = _3113;
        4:
            _3120 = _3115;
        5:
            _3120 = f_lane1_out;
        6:
            _3120 = _3118;
        default:
            _3120 = _3119;
        endcase
    end
    assign _3944 = 6'b111110;
    assign _3943 = _1950[5:0];
    assign _3945 = _3943 == _3944;
    assign _3946 = _3942 & _3945;
    assign _3947 = _3946 ? _1867 : _3088;
    assign _57 = _3947;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3088 <= _1892;
        else
            _3088 <= _57;
    end
    assign _3089 = _3088[7:7];
    assign _3132 = _3089 ? _3131 : _3120;
    assign _3217 = { _3132,
                     _3144,
                     _3156,
                     _3168,
                     _3180,
                     _3192,
                     _3204,
                     _3216 };
    assign _58 = _3217;
    assign _3968 = _58 & _3967;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3971 <= _1892;
        else
            _3971 <= _3968;
    end
    assign _3978 = _3971 & _3977;
    assign _3982 = _3978 & _3981;
    assign _3984 = _3982 == _1892;
    assign _3985 = ~ _3984;
    assign _3963 = 3'b100;
    assign _3964 = _3963 < f_beat;
    assign _3965 = f_in_fetch & _3964;
    assign _3962 = _495 == _3623;
    assign _3966 = _3962 | _3965;
    assign _3958 = f_rx_used < f_rx_rc;
    assign _3956 = 6'b100000;
    assign _3957 = _3956 < f_rx_used;
    assign _3959 = _3957 | _3958;
    assign _3955 = _3956 < _418;
    assign _3960 = _3955 | _3959;
    assign f_trip_now = { _3960,
                          _3966,
                          _3985,
                          _3991 };
    assign _3993 = trip_r | f_trip_now;
    assign _3995 = _3950 ? _3952 : _3993;
    assign _59 = _3995;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            trip_r <= _3952;
        else
            trip_r <= _59;
    end
    assign _60 = trip_r;
    assign _3999 = 1'b1;
    assign _4000 = tr_full ? _3999 : _3998;
    assign _4001 = _575 ? _4000 : _3998;
    assign _4003 = _3680 ? _1655 : _4001;
    assign _61 = _4003;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3998 <= _1655;
        else
            _3998 <= _61;
    end
    assign _62 = _3998;
    assign _63 = tr_full;
    assign _9899 = { _63,
                     _62,
                     _3605,
                     _60 };
    assign _9897 = _99[31:24];
    assign _9896 = _99[23:16];
    assign _9895 = _99[15:8];
    assign _4718 = 32'b00000000010000000000000000000111;
    assign _4716 = _4712[31:31];
    assign _4719 = _4716 ? _4718 : _1856;
    assign _4708 = _4704[31:31];
    assign _4711 = _4708 ? _4718 : _1856;
    assign _4700 = _4696[31:31];
    assign _4703 = _4700 ? _4718 : _1856;
    assign _4692 = _4688[31:31];
    assign _4695 = _4692 ? _4718 : _1856;
    assign _4684 = _4680[31:31];
    assign _4687 = _4684 ? _4718 : _1856;
    assign _4676 = _4672[31:31];
    assign _4679 = _4676 ? _4718 : _1856;
    assign _4668 = _4664[31:31];
    assign _4671 = _4668 ? _4718 : _1856;
    assign _4660 = _4656[31:31];
    assign _4663 = _4660 ? _4718 : _1856;
    assign _4652 = _4648[31:31];
    assign _4655 = _4652 ? _4718 : _1856;
    assign _4644 = _4640[31:31];
    assign _4647 = _4644 ? _4718 : _1856;
    assign _4636 = _4632[31:31];
    assign _4639 = _4636 ? _4718 : _1856;
    assign _4628 = _4624[31:31];
    assign _4631 = _4628 ? _4718 : _1856;
    assign _4620 = _4616[31:31];
    assign _4623 = _4620 ? _4718 : _1856;
    assign _4612 = _4608[31:31];
    assign _4615 = _4612 ? _4718 : _1856;
    assign _4604 = _4600[31:31];
    assign _4607 = _4604 ? _4718 : _1856;
    assign _4596 = _4592[31:31];
    assign _4599 = _4596 ? _4718 : _1856;
    assign _4588 = _4584[31:31];
    assign _4591 = _4588 ? _4718 : _1856;
    assign _4580 = _4576[31:31];
    assign _4583 = _4580 ? _4718 : _1856;
    assign _4572 = _4568[31:31];
    assign _4575 = _4572 ? _4718 : _1856;
    assign _4564 = _4560[31:31];
    assign _4567 = _4564 ? _4718 : _1856;
    assign _4556 = _97[7:0];
    assign _4539 = _4426 - _4534;
    assign _4011 = 28'b0000000000000000000000000000;
    assign _4013 = 28'b0000000000000000000000000001;
    assign _4014 = ts_hi_m1_n - _4013;
    assign _4008 = 4'b1111;
    assign _4007 = ts_reg[3:0];
    assign _4009 = _4007 == _4008;
    assign _4015 = _4009 ? _4014 : ts_hi_m1_n;
    assign _64 = _4015;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            ts_hi_m1_n <= _4011;
        else
            ts_hi_m1_n <= _64;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4536 = ts_reg[31:4];
    assign _4533 = { _4531,
                     gnd };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4040 <= _1663;
        else
            _4040 <= _4037;
    end
    assign _4032 = 3'b001;
    assign _4030 = _66 + _4032;
    assign _4025 = 3'b111;
    assign _4026 = _66 == _4025;
    assign _4027 = ~ _4026;
    assign _4024 = _199[0:0];
    assign _4028 = _4024 & _4027;
    assign _4031 = _4028 ? _4030 : _66;
    assign _4021 = _199[0:0];
    assign _4022 = ~ _4021;
    assign _4019 = f_changed[0:0];
    assign _4018 = f_chg_now[0:0];
    assign _4020 = _4018 & _4019;
    assign _4023 = _4020 & _4022;
    assign _4033 = _4023 ? _4032 : _4031;
    assign _4017 = _495 == _1883;
    assign _4034 = _4017 ? _4033 : _66;
    assign _65 = _4034;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4037 <= _1663;
        else
            _4037 <= _65;
    end
    assign _4041 = _524 ? _4040 : _4037;
    assign _66 = _4041;
    assign _4524 = _199[0:0];
    assign _4526 = _4524 ? _66 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4065 <= _1663;
        else
            _4065 <= _4062;
    end
    assign _4055 = _68 + _4032;
    assign _4051 = _68 == _4025;
    assign _4052 = ~ _4051;
    assign _4049 = _199[1:1];
    assign _4053 = _4049 & _4052;
    assign _4056 = _4053 ? _4055 : _68;
    assign _4046 = _199[1:1];
    assign _4047 = ~ _4046;
    assign _4044 = f_changed[1:1];
    assign _4043 = f_chg_now[1:1];
    assign _4045 = _4043 & _4044;
    assign _4048 = _4045 & _4047;
    assign _4058 = _4048 ? _4032 : _4056;
    assign _4042 = _495 == _1883;
    assign _4059 = _4042 ? _4058 : _68;
    assign _67 = _4059;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4062 <= _1663;
        else
            _4062 <= _67;
    end
    assign _4066 = _524 ? _4065 : _4062;
    assign _68 = _4066;
    assign _4521 = _199[1:1];
    assign _4523 = _4521 ? _68 : _1663;
    assign _4527 = _4483 ? _4526 : _4523;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4090 <= _1663;
        else
            _4090 <= _4087;
    end
    assign _4080 = _70 + _4032;
    assign _4076 = _70 == _4025;
    assign _4077 = ~ _4076;
    assign _4074 = _199[2:2];
    assign _4078 = _4074 & _4077;
    assign _4081 = _4078 ? _4080 : _70;
    assign _4071 = _199[2:2];
    assign _4072 = ~ _4071;
    assign _4069 = f_changed[2:2];
    assign _4068 = f_chg_now[2:2];
    assign _4070 = _4068 & _4069;
    assign _4073 = _4070 & _4072;
    assign _4083 = _4073 ? _4032 : _4081;
    assign _4067 = _495 == _1883;
    assign _4084 = _4067 ? _4083 : _70;
    assign _69 = _4084;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4087 <= _1663;
        else
            _4087 <= _69;
    end
    assign _4091 = _524 ? _4090 : _4087;
    assign _70 = _4091;
    assign _4517 = _199[2:2];
    assign _4519 = _4517 ? _70 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4115 <= _1663;
        else
            _4115 <= _4112;
    end
    assign _4105 = _72 + _4032;
    assign _4101 = _72 == _4025;
    assign _4102 = ~ _4101;
    assign _4099 = _199[3:3];
    assign _4103 = _4099 & _4102;
    assign _4106 = _4103 ? _4105 : _72;
    assign _4096 = _199[3:3];
    assign _4097 = ~ _4096;
    assign _4094 = f_changed[3:3];
    assign _4093 = f_chg_now[3:3];
    assign _4095 = _4093 & _4094;
    assign _4098 = _4095 & _4097;
    assign _4108 = _4098 ? _4032 : _4106;
    assign _4092 = _495 == _1883;
    assign _4109 = _4092 ? _4108 : _72;
    assign _71 = _4109;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4112 <= _1663;
        else
            _4112 <= _71;
    end
    assign _4116 = _524 ? _4115 : _4112;
    assign _72 = _4116;
    assign _4514 = _199[3:3];
    assign _4516 = _4514 ? _72 : _1663;
    assign _4520 = _4486 ? _4519 : _4516;
    assign _4528 = _4485 ? _4527 : _4520;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4140 <= _1663;
        else
            _4140 <= _4137;
    end
    assign _4130 = _74 + _4032;
    assign _4126 = _74 == _4025;
    assign _4127 = ~ _4126;
    assign _4124 = _199[4:4];
    assign _4128 = _4124 & _4127;
    assign _4131 = _4128 ? _4130 : _74;
    assign _4121 = _199[4:4];
    assign _4122 = ~ _4121;
    assign _4119 = f_changed[4:4];
    assign _4118 = f_chg_now[4:4];
    assign _4120 = _4118 & _4119;
    assign _4123 = _4120 & _4122;
    assign _4133 = _4123 ? _4032 : _4131;
    assign _4117 = _495 == _1883;
    assign _4134 = _4117 ? _4133 : _74;
    assign _73 = _4134;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4137 <= _1663;
        else
            _4137 <= _73;
    end
    assign _4141 = _524 ? _4140 : _4137;
    assign _74 = _4141;
    assign _4509 = _199[4:4];
    assign _4511 = _4509 ? _74 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4165 <= _1663;
        else
            _4165 <= _4162;
    end
    assign _4155 = _76 + _4032;
    assign _4151 = _76 == _4025;
    assign _4152 = ~ _4151;
    assign _4149 = _199[5:5];
    assign _4153 = _4149 & _4152;
    assign _4156 = _4153 ? _4155 : _76;
    assign _4146 = _199[5:5];
    assign _4147 = ~ _4146;
    assign _4144 = f_changed[5:5];
    assign _4143 = f_chg_now[5:5];
    assign _4145 = _4143 & _4144;
    assign _4148 = _4145 & _4147;
    assign _4158 = _4148 ? _4032 : _4156;
    assign _4142 = _495 == _1883;
    assign _4159 = _4142 ? _4158 : _76;
    assign _75 = _4159;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4162 <= _1663;
        else
            _4162 <= _75;
    end
    assign _4166 = _524 ? _4165 : _4162;
    assign _76 = _4166;
    assign _4506 = _199[5:5];
    assign _4508 = _4506 ? _76 : _1663;
    assign _4512 = _4490 ? _4511 : _4508;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4190 <= _1663;
        else
            _4190 <= _4187;
    end
    assign _4180 = _78 + _4032;
    assign _4176 = _78 == _4025;
    assign _4177 = ~ _4176;
    assign _4174 = _199[6:6];
    assign _4178 = _4174 & _4177;
    assign _4181 = _4178 ? _4180 : _78;
    assign _4171 = _199[6:6];
    assign _4172 = ~ _4171;
    assign _4169 = f_changed[6:6];
    assign _4168 = f_chg_now[6:6];
    assign _4170 = _4168 & _4169;
    assign _4173 = _4170 & _4172;
    assign _4183 = _4173 ? _4032 : _4181;
    assign _4167 = _495 == _1883;
    assign _4184 = _4167 ? _4183 : _78;
    assign _77 = _4184;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4187 <= _1663;
        else
            _4187 <= _77;
    end
    assign _4191 = _524 ? _4190 : _4187;
    assign _78 = _4191;
    assign _4502 = _199[6:6];
    assign _4504 = _4502 ? _78 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4215 <= _1663;
        else
            _4215 <= _4212;
    end
    assign _4205 = _80 + _4032;
    assign _4201 = _80 == _4025;
    assign _4202 = ~ _4201;
    assign _4199 = _199[7:7];
    assign _4203 = _4199 & _4202;
    assign _4206 = _4203 ? _4205 : _80;
    assign _4196 = _199[7:7];
    assign _4197 = ~ _4196;
    assign _4194 = f_changed[7:7];
    assign _4193 = f_chg_now[7:7];
    assign _4195 = _4193 & _4194;
    assign _4198 = _4195 & _4197;
    assign _4208 = _4198 ? _4032 : _4206;
    assign _4192 = _495 == _1883;
    assign _4209 = _4192 ? _4208 : _80;
    assign _79 = _4209;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4212 <= _1663;
        else
            _4212 <= _79;
    end
    assign _4216 = _524 ? _4215 : _4212;
    assign _80 = _4216;
    assign _4499 = _199[7:7];
    assign _4501 = _4499 ? _80 : _1663;
    assign _4505 = _4493 ? _4504 : _4501;
    assign _4513 = _4492 ? _4512 : _4505;
    assign _4529 = _4489 ? _4528 : _4513;
    assign _4494 = _1229[7:7];
    assign _4493 = _1229[6:6];
    assign _4495 = _4493 | _4494;
    assign _4491 = _1229[5:5];
    assign _4490 = _1229[4:4];
    assign _4492 = _4490 | _4491;
    assign _4496 = _4492 | _4495;
    assign _4487 = _1229[3:3];
    assign _4486 = _1229[2:2];
    assign _4488 = _4486 | _4487;
    assign _4484 = _1229[1:1];
    assign _4483 = _1229[0:0];
    assign _4485 = _4483 | _4484;
    assign _4489 = _4485 | _4488;
    assign _4497 = _4489 | _4496;
    assign _4530 = _4497 ? _4529 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4242 <= _1663;
        else
            _4242 <= _4239;
    end
    assign _4232 = _82 + _4032;
    assign _4228 = _82 == _4025;
    assign _4229 = ~ _4228;
    assign _4226 = f_changed[0:0];
    assign _4230 = _4226 & _4229;
    assign _4233 = _4230 ? _4232 : _82;
    assign _4223 = f_changed[0:0];
    assign _4224 = ~ _4223;
    assign _4222 = f_chg_now[0:0];
    assign _4225 = _4222 & _4224;
    assign _4235 = _4225 ? _4032 : _4233;
    assign _4219 = _495 == _1884;
    assign _4221 = _4219 ? _1663 : _82;
    assign _4217 = _495 == _1883;
    assign _4236 = _4217 ? _4235 : _4221;
    assign _81 = _4236;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4239 <= _1663;
        else
            _4239 <= _81;
    end
    assign _4243 = _524 ? _4242 : _4239;
    assign _82 = _4243;
    assign _4472 = f_watch[0:0];
    assign _4471 = f_changed[0:0];
    assign _4473 = _4471 & _4472;
    assign _4475 = _4473 ? _82 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4268 <= _1663;
        else
            _4268 <= _4265;
    end
    assign _4258 = _84 + _4032;
    assign _4254 = _84 == _4025;
    assign _4255 = ~ _4254;
    assign _4252 = f_changed[1:1];
    assign _4256 = _4252 & _4255;
    assign _4259 = _4256 ? _4258 : _84;
    assign _4249 = f_changed[1:1];
    assign _4250 = ~ _4249;
    assign _4248 = f_chg_now[1:1];
    assign _4251 = _4248 & _4250;
    assign _4261 = _4251 ? _4032 : _4259;
    assign _4245 = _495 == _1884;
    assign _4247 = _4245 ? _1663 : _84;
    assign _4244 = _495 == _1883;
    assign _4262 = _4244 ? _4261 : _4247;
    assign _83 = _4262;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4265 <= _1663;
        else
            _4265 <= _83;
    end
    assign _4269 = _524 ? _4268 : _4265;
    assign _84 = _4269;
    assign _4467 = f_watch[1:1];
    assign _4466 = f_changed[1:1];
    assign _4468 = _4466 & _4467;
    assign _4470 = _4468 ? _84 : _1663;
    assign _4476 = _4470 < _4475;
    assign _4477 = _4476 ? _4475 : _4470;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4294 <= _1663;
        else
            _4294 <= _4291;
    end
    assign _4284 = _86 + _4032;
    assign _4280 = _86 == _4025;
    assign _4281 = ~ _4280;
    assign _4278 = f_changed[2:2];
    assign _4282 = _4278 & _4281;
    assign _4285 = _4282 ? _4284 : _86;
    assign _4275 = f_changed[2:2];
    assign _4276 = ~ _4275;
    assign _4274 = f_chg_now[2:2];
    assign _4277 = _4274 & _4276;
    assign _4287 = _4277 ? _4032 : _4285;
    assign _4271 = _495 == _1884;
    assign _4273 = _4271 ? _1663 : _86;
    assign _4270 = _495 == _1883;
    assign _4288 = _4270 ? _4287 : _4273;
    assign _85 = _4288;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4291 <= _1663;
        else
            _4291 <= _85;
    end
    assign _4295 = _524 ? _4294 : _4291;
    assign _86 = _4295;
    assign _4460 = f_watch[2:2];
    assign _4459 = f_changed[2:2];
    assign _4461 = _4459 & _4460;
    assign _4463 = _4461 ? _86 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4320 <= _1663;
        else
            _4320 <= _4317;
    end
    assign _4310 = _88 + _4032;
    assign _4306 = _88 == _4025;
    assign _4307 = ~ _4306;
    assign _4304 = f_changed[3:3];
    assign _4308 = _4304 & _4307;
    assign _4311 = _4308 ? _4310 : _88;
    assign _4301 = f_changed[3:3];
    assign _4302 = ~ _4301;
    assign _4300 = f_chg_now[3:3];
    assign _4303 = _4300 & _4302;
    assign _4313 = _4303 ? _4032 : _4311;
    assign _4297 = _495 == _1884;
    assign _4299 = _4297 ? _1663 : _88;
    assign _4296 = _495 == _1883;
    assign _4314 = _4296 ? _4313 : _4299;
    assign _87 = _4314;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4317 <= _1663;
        else
            _4317 <= _87;
    end
    assign _4321 = _524 ? _4320 : _4317;
    assign _88 = _4321;
    assign _4455 = f_watch[3:3];
    assign _4454 = f_changed[3:3];
    assign _4456 = _4454 & _4455;
    assign _4458 = _4456 ? _88 : _1663;
    assign _4464 = _4458 < _4463;
    assign _4465 = _4464 ? _4463 : _4458;
    assign _4478 = _4465 < _4477;
    assign _4479 = _4478 ? _4477 : _4465;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4346 <= _1663;
        else
            _4346 <= _4343;
    end
    assign _4336 = _90 + _4032;
    assign _4332 = _90 == _4025;
    assign _4333 = ~ _4332;
    assign _4330 = f_changed[4:4];
    assign _4334 = _4330 & _4333;
    assign _4337 = _4334 ? _4336 : _90;
    assign _4327 = f_changed[4:4];
    assign _4328 = ~ _4327;
    assign _4326 = f_chg_now[4:4];
    assign _4329 = _4326 & _4328;
    assign _4339 = _4329 ? _4032 : _4337;
    assign _4323 = _495 == _1884;
    assign _4325 = _4323 ? _1663 : _90;
    assign _4322 = _495 == _1883;
    assign _4340 = _4322 ? _4339 : _4325;
    assign _89 = _4340;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4343 <= _1663;
        else
            _4343 <= _89;
    end
    assign _4347 = _524 ? _4346 : _4343;
    assign _90 = _4347;
    assign _4446 = f_watch[4:4];
    assign _4445 = f_changed[4:4];
    assign _4447 = _4445 & _4446;
    assign _4449 = _4447 ? _90 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4372 <= _1663;
        else
            _4372 <= _4369;
    end
    assign _4362 = _92 + _4032;
    assign _4358 = _92 == _4025;
    assign _4359 = ~ _4358;
    assign _4356 = f_changed[5:5];
    assign _4360 = _4356 & _4359;
    assign _4363 = _4360 ? _4362 : _92;
    assign _4353 = f_changed[5:5];
    assign _4354 = ~ _4353;
    assign _4352 = f_chg_now[5:5];
    assign _4355 = _4352 & _4354;
    assign _4365 = _4355 ? _4032 : _4363;
    assign _4349 = _495 == _1884;
    assign _4351 = _4349 ? _1663 : _92;
    assign _4348 = _495 == _1883;
    assign _4366 = _4348 ? _4365 : _4351;
    assign _91 = _4366;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4369 <= _1663;
        else
            _4369 <= _91;
    end
    assign _4373 = _524 ? _4372 : _4369;
    assign _92 = _4373;
    assign _4441 = f_watch[5:5];
    assign _4440 = f_changed[5:5];
    assign _4442 = _4440 & _4441;
    assign _4444 = _4442 ? _92 : _1663;
    assign _4450 = _4444 < _4449;
    assign _4451 = _4450 ? _4449 : _4444;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4398 <= _1663;
        else
            _4398 <= _4395;
    end
    assign _4388 = _94 + _4032;
    assign _4384 = _94 == _4025;
    assign _4385 = ~ _4384;
    assign _4382 = f_changed[6:6];
    assign _4386 = _4382 & _4385;
    assign _4389 = _4386 ? _4388 : _94;
    assign _4379 = f_changed[6:6];
    assign _4380 = ~ _4379;
    assign _4378 = f_chg_now[6:6];
    assign _4381 = _4378 & _4380;
    assign _4391 = _4381 ? _4032 : _4389;
    assign _4375 = _495 == _1884;
    assign _4377 = _4375 ? _1663 : _94;
    assign _4374 = _495 == _1883;
    assign _4392 = _4374 ? _4391 : _4377;
    assign _93 = _4392;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4395 <= _1663;
        else
            _4395 <= _93;
    end
    assign _4399 = _524 ? _4398 : _4395;
    assign _94 = _4399;
    assign _4434 = f_watch[6:6];
    assign _4433 = f_changed[6:6];
    assign _4435 = _4433 & _4434;
    assign _4437 = _4435 ? _94 : _1663;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4424 <= _1663;
        else
            _4424 <= _4421;
    end
    assign _4414 = _96 + _4032;
    assign _4410 = _96 == _4025;
    assign _4411 = ~ _4410;
    assign _4408 = f_changed[7:7];
    assign _4412 = _4408 & _4411;
    assign _4415 = _4412 ? _4414 : _96;
    assign _4405 = f_changed[7:7];
    assign _4406 = ~ _4405;
    assign _4404 = f_chg_now[7:7];
    assign _4407 = _4404 & _4406;
    assign _4417 = _4407 ? _4032 : _4415;
    assign _4401 = _495 == _1884;
    assign _4403 = _4401 ? _1663 : _96;
    assign _4400 = _495 == _1883;
    assign _4418 = _4400 ? _4417 : _4403;
    assign _95 = _4418;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4421 <= _1663;
        else
            _4421 <= _95;
    end
    assign _4425 = _524 ? _4424 : _4421;
    assign _96 = _4425;
    assign _4429 = f_watch[7:7];
    assign _4428 = f_changed[7:7];
    assign _4430 = _4428 & _4429;
    assign _4432 = _4430 ? _96 : _1663;
    assign _4438 = _4432 < _4437;
    assign _4439 = _4438 ? _4437 : _4432;
    assign _4452 = _4439 < _4451;
    assign _4453 = _4452 ? _4451 : _4439;
    assign _4480 = _4453 < _4479;
    assign _4481 = _4480 ? _4479 : _4453;
    assign _4482 = f_unexp_now ? _4481 : _1663;
    assign _4531 = f_amb_now ? _4530 : _4482;
    assign _4532 = { gnd,
                     _4531 };
    assign _4534 = _524 ? _4533 : _4532;
    assign _4426 = ts_reg[3:0];
    assign _4535 = _4426 < _4534;
    assign _4538 = _4535 ? ts_hi_m1 : _4536;
    assign _4540 = { _4538,
                     _4539 };
    assign _4541 = { _4540,
                     _195,
                     _3285,
                     f_pins_s };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4544 <= _3622;
        else
            _4544 <= _4541;
    end
    assign _97 = _4544;
    assign _4555 = _97[15:10];
    assign _4553 = { _3236,
                     _3236 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3232 <= _3605;
        else
            _3232 <= f_winner;
    end
    assign _4554 = _3232 & _4553;
    assign _3283 = { _3275,
                     f_unexp_now };
    assign _3285 = f_amb_now ? _3605 : _3283;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3288 <= _3605;
        else
            _3288 <= _3285;
    end
    assign _4557 = { _3236,
                     _3304,
                     _3288,
                     _4554,
                     _4555,
                     _4556 };
    assign _4559 = { _4557,
                     _1899 };
    assign _4560 = _4552 ^ _4559;
    assign _4561 = _4560[30:0];
    assign _4563 = { _4561,
                     _1655 };
    assign _4568 = _4563 ^ _4567;
    assign _4569 = _4568[30:0];
    assign _4571 = { _4569,
                     _1655 };
    assign _4576 = _4571 ^ _4575;
    assign _4577 = _4576[30:0];
    assign _4579 = { _4577,
                     _1655 };
    assign _4584 = _4579 ^ _4583;
    assign _4585 = _4584[30:0];
    assign _4587 = { _4585,
                     _1655 };
    assign _4592 = _4587 ^ _4591;
    assign _4593 = _4592[30:0];
    assign _4595 = { _4593,
                     _1655 };
    assign _4600 = _4595 ^ _4599;
    assign _4601 = _4600[30:0];
    assign _4603 = { _4601,
                     _1655 };
    assign _4608 = _4603 ^ _4607;
    assign _4609 = _4608[30:0];
    assign _4611 = { _4609,
                     _1655 };
    assign _4616 = _4611 ^ _4615;
    assign _4617 = _4616[30:0];
    assign _4619 = { _4617,
                     _1655 };
    assign _4624 = _4619 ^ _4623;
    assign _4625 = _4624[30:0];
    assign _4627 = { _4625,
                     _1655 };
    assign _4632 = _4627 ^ _4631;
    assign _4633 = _4632[30:0];
    assign _4635 = { _4633,
                     _1655 };
    assign _4640 = _4635 ^ _4639;
    assign _4641 = _4640[30:0];
    assign _4643 = { _4641,
                     _1655 };
    assign _4648 = _4643 ^ _4647;
    assign _4649 = _4648[30:0];
    assign _4651 = { _4649,
                     _1655 };
    assign _4656 = _4651 ^ _4655;
    assign _4657 = _4656[30:0];
    assign _4659 = { _4657,
                     _1655 };
    assign _4664 = _4659 ^ _4663;
    assign _4665 = _4664[30:0];
    assign _4667 = { _4665,
                     _1655 };
    assign _4672 = _4667 ^ _4671;
    assign _4673 = _4672[30:0];
    assign _4675 = { _4673,
                     _1655 };
    assign _4680 = _4675 ^ _4679;
    assign _4681 = _4680[30:0];
    assign _4683 = { _4681,
                     _1655 };
    assign _4688 = _4683 ^ _4687;
    assign _4689 = _4688[30:0];
    assign _4691 = { _4689,
                     _1655 };
    assign _4696 = _4691 ^ _4695;
    assign _4697 = _4696[30:0];
    assign _4699 = { _4697,
                     _1655 };
    assign _4704 = _4699 ^ _4703;
    assign _4705 = _4704[30:0];
    assign _4707 = { _4705,
                     _1655 };
    assign _4712 = _4707 ^ _4711;
    assign _4713 = _4712[30:0];
    assign _4715 = { _4713,
                     _1655 };
    assign _4720 = _4715 ^ _4719;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3304 <= _1655;
        else
            _3304 <= f_viol_now;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3236 <= _1655;
        else
            _3236 <= _1801;
    end
    assign _4549 = _3236 | _3304;
    assign _4721 = _4549 ? _4720 : _4552;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4547 <= _1655;
        else
            _4547 <= f_start_ok;
    end
    assign _4548 = f_start_ok | _4547;
    assign _4723 = _4548 ? _1856 : _4721;
    assign _98 = _4723;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4552 <= _1856;
        else
            _4552 <= _98;
    end
    assign _99 = _4552;
    assign _9894 = _99[7:0];
    assign _9893 = _1950[2:0];
    always @* begin
        case (_9893)
        0:
            _9900 = _9894;
        1:
            _9900 = _9895;
        2:
            _9900 = _9896;
        3:
            _9900 = _9897;
        4:
            _9900 = _9899;
        5:
            _9900 = _1139;
        6:
            _9900 = _3088;
        default:
            _9900 = _1042;
        endcase
    end
    assign _9891 = { _1663,
                     _6597 };
    assign _9889 = { _1663,
                     _6600 };
    assign _9887 = { _1663,
                     _6603 };
    assign _9885 = { _1663,
                     _6606 };
    assign _9883 = { _1663,
                     _6609 };
    assign _9881 = { _1663,
                     _6612 };
    assign _9879 = { _1663,
                     _6615 };
    assign _9877 = { _1663,
                     _6618 };
    assign _9875 = _1950[2:0];
    always @* begin
        case (_9875)
        0:
            _9892 = _9877;
        1:
            _9892 = _9879;
        2:
            _9892 = _9881;
        3:
            _9892 = _9883;
        4:
            _9892 = _9885;
        5:
            _9892 = _9887;
        6:
            _9892 = _9889;
        default:
            _9892 = _9891;
        endcase
    end
    assign _9874 = _1950[3:3];
    assign _9901 = _9874 ? _9900 : _9892;
    assign _100 = _1944;
    assign _9871 = { _1663,
                     _6656 };
    assign _9869 = _101[15:8];
    assign _101 = _4726;
    assign _9868 = _101[7:0];
    assign _4730 = f_slot ? _4729 : _238;
    assign _102 = _4730;
    assign _9866 = _103[23:20];
    assign _9867 = { _3952,
                     _9866 };
    assign _9864 = _103[19:12];
    assign _9862 = _103[11:8];
    assign _9863 = { _3952,
                     _9862 };
    assign _4731 = { _2084,
                     _2012 };
    assign _103 = _4731;
    assign _9860 = _103[7:0];
    assign _9859 = _110[39:32];
    assign _9858 = _110[31:24];
    assign _9857 = _110[23:16];
    assign _9856 = _110[15:8];
    assign _4775 = 8'b00000001;
    assign _4776 = _4770 + _4775;
    assign _4772 = _4770 == _1890;
    assign _4773 = ~ _4772;
    assign _4764 = ~ g_rx_push_0;
    assign _4761 = _2572 == _1663;
    assign _4762 = ~ _4761;
    assign _4758 = _1997 | _1051;
    assign _4755 = ~ _2535;
    assign _4756 = _3872 & _4755;
    assign _4757 = _4756 & _1987;
    assign _4759 = _4757 & _4758;
    assign _4763 = _4759 & _4762;
    assign _4765 = _4763 & _4764;
    assign _4754 = _4750 & _4753;
    assign _4766 = _4754 | _4765;
    assign _4767 = _4766 | _154;
    assign _4774 = _4767 & _4773;
    assign _4777 = _4774 ? _4776 : _4770;
    assign _4779 = _4734 ? _1892 : _4777;
    assign _104 = _4779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4770 <= _1892;
        else
            _4770 <= _104;
    end
    assign _4827 = _4821 + _4775;
    assign _4823 = _4821 == _1890;
    assign _4824 = ~ _4823;
    assign _4815 = ~ g_rx_push;
    assign _4812 = _2929 == _1663;
    assign _4813 = ~ _4812;
    assign _4809 = _2069 | _1085;
    assign _4806 = ~ _2892;
    assign _4807 = _3818 & _4806;
    assign _4808 = _4807 & _2059;
    assign _4810 = _4808 & _4809;
    assign _4814 = _4810 & _4813;
    assign _4816 = _4814 & _4815;
    assign _4753 = _4738 ? _4752 : _992;
    assign _4804 = _4801 & _4753;
    assign _4805 = _4803 | _4804;
    assign _4817 = _4805 | _4816;
    assign _4818 = _4817 | _153;
    assign _4825 = _4818 & _4824;
    assign _4828 = _4825 ? _4827 : _4821;
    assign _4830 = _4734 ? _1892 : _4828;
    assign _105 = _4830;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4821 <= _1892;
        else
            _4821 <= _105;
    end
    assign _4873 = _4867 + _4775;
    assign _4869 = _4867 == _1890;
    assign _4870 = ~ _4869;
    assign _4863 = _4860 & _992;
    assign _4864 = _4862 | _4863;
    assign _4871 = _4864 & _4870;
    assign _4874 = _4871 ? _4873 : _4867;
    assign _4876 = _4734 ? _1892 : _4874;
    assign _106 = _4876;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4867 <= _1892;
        else
            _4867 <= _106;
    end
    assign _4886 = _4880 + _4775;
    assign _4882 = _4880 == _1890;
    assign _4883 = ~ _4882;
    assign _4884 = _4877 & _4883;
    assign _4887 = _4884 ? _4886 : _4880;
    assign _4889 = _4734 ? _1892 : _4887;
    assign _107 = _4889;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4880 <= _1892;
        else
            _4880 <= _107;
    end
    assign _4926 = _4920 + _4775;
    assign _4922 = _4920 == _1890;
    assign _4923 = ~ _4922;
    assign _4917 = f_cov_drop | _4916;
    assign _4924 = _4917 & _4923;
    assign _4927 = _4924 ? _4926 : _4920;
    assign _4900 = _1867[5:5];
    assign _4899 = _4897 == _3952;
    assign _4901 = _4899 ? _4900 : _1655;
    assign _4902 = _4895 ? _4901 : _1655;
    assign _108 = _4902;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4734 <= _1655;
        else
            _4734 <= _108;
    end
    assign _4929 = _4734 ? _1892 : _4927;
    assign _109 = _4929;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4920 <= _1892;
        else
            _4920 <= _109;
    end
    assign _4930 = { _4920,
                     _4880,
                     _4867,
                     _4821,
                     _4770 };
    assign _110 = _4930;
    assign _9855 = _110[7:0];
    assign _9854 = _1950[3:0];
    always @* begin
        case (_9854)
        0:
            _9872 = _9855;
        1:
            _9872 = _9856;
        2:
            _9872 = _9857;
        3:
            _9872 = _9858;
        4:
            _9872 = _9859;
        5:
            _9872 = _9860;
        6:
            _9872 = _9863;
        7:
            _9872 = _9864;
        8:
            _9872 = _9867;
        9:
            _9872 = _102;
        10:
            _9872 = _9868;
        11:
            _9872 = _9869;
        12:
            _9872 = _9871;
        13:
            _9872 = _572;
        14:
            _9872 = _552;
        default:
            _9872 = _100;
        endcase
    end
    assign _9851 = { _3391,
                     _1107 };
    assign _111 = _2035;
    assign _9849 = { gnd,
                     _111 };
    assign _9848 = { _1663,
                     _3319 };
    assign _9845 = _3307[4:0];
    assign _9843 = _3307[5:5];
    assign _9846 = { _9843,
                     _3605,
                     _9845 };
    assign _9842 = 8'b01000000;
    assign _9841 = 8'b00100000;
    assign _9840 = 8'b00100100;
    assign _9839 = 8'b00000100;
    assign _5000 = _4981 | _4999;
    assign _4963 = _4962 & f_tx_empty;
    assign _5001 = _4963 | _5000;
    assign _5006 = _5001 ? _3999 : _5004;
    assign _5008 = _3950 ? _1655 : _5006;
    assign _112 = _5008;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5004 <= _1655;
        else
            _5004 <= _112;
    end
    assign _113 = _5004;
    assign _5024 = _4962 & _5023;
    assign _5029 = _5024 ? _3999 : _5027;
    assign _5031 = _3950 ? _1655 : _5029;
    assign _114 = _5031;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5027 <= _1655;
        else
            _5027 <= _114;
    end
    assign _115 = _5027;
    assign _116 = f_sweeping;
    assign _117 = f_image_valid;
    assign _9838 = { _117,
                     _116,
                     _115,
                     _113,
                     _3952 };
    assign _5038 = 4'b0010;
    assign _5037 = _1950[3:0];
    assign _5039 = _5037 == _5038;
    assign _5040 = _5039 ? _1867 : _3092;
    assign _5041 = _5036 ? _5040 : _3092;
    assign _118 = _5041;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3092 <= _1892;
        else
            _3092 <= _118;
    end
    assign _5043 = 4'b0001;
    assign _5042 = _1950[3:0];
    assign _5044 = _5042 == _5043;
    assign _5045 = _5044 ? _1867 : _3095;
    assign _5046 = _5036 ? _5045 : _3095;
    assign _119 = _5046;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3095 <= _1892;
        else
            _3095 <= _119;
    end
    assign _5047 = _1950[3:0];
    assign _5049 = _5047 == _3952;
    assign _5050 = _5049 ? _1867 : _3098;
    assign _5051 = _5036 ? _5050 : _3098;
    assign _120 = _5051;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3098 <= _1892;
        else
            _3098 <= _120;
    end
    assign _9836 = _1950[3:0];
    always @* begin
        case (_9836)
        0:
            _9852 = _3098;
        1:
            _9852 = _3095;
        2:
            _9852 = _3092;
        3:
            _9852 = _9838;
        4:
            _9852 = _9839;
        5:
            _9852 = _9840;
        6:
            _9852 = _9841;
        7:
            _9852 = _9842;
        8:
            _9852 = _9445;
        9:
            _9852 = _9453;
        10:
            _9852 = _9461;
        11:
            _9852 = _9469;
        12:
            _9852 = _9846;
        13:
            _9852 = _9848;
        14:
            _9852 = _9849;
        default:
            _9852 = _9851;
        endcase
    end
    assign _9834 = _123[15:8];
    assign _5087 = _5085 ? _4032 : _5058;
    assign _5055 = 3'b010;
    assign _5057 = f_lane0_out ? _3963 : _5055;
    assign _5058 = _3854 ? _5057 : _5054;
    assign _5088 = _2454 ? _5087 : _5058;
    assign _5090 = _2521 ? _1663 : _5088;
    assign _5092 = _3872 ? _1663 : _5090;
    assign _121 = _5092;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5054 <= _1663;
        else
            _5054 <= _121;
    end
    assign _5135 = { _1051,
                     _1059,
                     _1067,
                     _1075,
                     gnd,
                     _5054 };
    assign _5128 = _5126 ? _4032 : _5099;
    assign _5098 = f_lane1_out ? _3963 : _5055;
    assign _5099 = _3800 ? _5098 : _5095;
    assign _5129 = _2811 ? _5128 : _5099;
    assign _5131 = _2878 ? _1663 : _5129;
    assign _5133 = _3818 ? _1663 : _5131;
    assign _122 = _5133;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5095 <= _1663;
        else
            _5095 <= _122;
    end
    assign _5134 = { _1085,
                     _1093,
                     _1114,
                     _1131,
                     gnd,
                     _5095 };
    assign _5136 = { _5134,
                     _5135 };
    assign _123 = _5136;
    assign _9833 = _123[7:0];
    assign _9832 = _5142[23:16];
    assign _9831 = _5142[15:8];
    assign _5152 = _126[31:8];
    assign _5149 = 16'b0000000000001000;
    assign _5150 = _1950 == _5149;
    assign _5147 = _1851 == _1663;
    assign _5145 = _1843 & _1848;
    assign _5148 = _5145 & _5147;
    assign _5151 = _5148 & _5150;
    assign _5153 = _5151 ? _5152 : _5142;
    assign _5154 = _5144 ? _5153 : _5142;
    assign _5155 = _5139 ? _5154 : _5142;
    assign _124 = _5155;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5142 <= _577;
        else
            _5142 <= _124;
    end
    assign _9830 = _5142[7:0];
    assign _5156 = 32'b00000000000000000000000000000001;
    assign _5157 = ts_reg + _5156;
    assign _125 = _5157;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            ts_reg <= _1856;
        else
            ts_reg <= _125;
    end
    assign _126 = ts_reg;
    assign _9829 = _126[7:0];
    assign _3227 = f_slot ? _3226 : _195;
    assign _127 = _3227;
    assign _9828 = { _3605,
                     _127 };
    assign _5245 = _5241 ? _5233 : _5244;
    assign _5247 = _3950 ? _1663 : _5245;
    assign _128 = _5247;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5244 <= _1663;
        else
            _5244 <= _128;
    end
    assign _129 = _5244;
    assign _5240 = ~ _5239;
    assign _5230 = _5171 ? _4032 : _5055;
    assign _5226 = 3'b011;
    assign _5227 = _5199 ? _5226 : _3963;
    assign _5231 = _5191 ? _5230 : _5227;
    assign _5222 = 3'b101;
    assign _5221 = 3'b110;
    assign _5223 = _5211 ? _5222 : _5221;
    assign _5224 = _5216 ? _5223 : _4025;
    assign _5232 = _5207 ? _5231 : _5224;
    assign _5215 = _5214 & _4738;
    assign _5208 = _1970 | _1920;
    assign _5209 = _5208 | _5179;
    assign _5210 = _5209 | _3003;
    assign _5211 = f_sweeping & _5210;
    assign _5216 = _5211 | _5215;
    assign _5217 = _5216 | _3014;
    assign _5201 = _3671 & _1805;
    assign _5202 = ~ _5201;
    assign _5200 = f_image_valid & _3669;
    assign _5203 = _5200 & _5202;
    assign _5204 = ~ _5203;
    assign _5205 = _3640 & _5204;
    assign _5197 = _5194[1:1];
    assign _5198 = _5197 & _2070;
    assign _5255 = _1950[5:5];
    assign _5257 = _5255 == _1655;
    assign _5259 = _5257 ? _1883 : _3605;
    assign _5252 = _1950[5:5];
    assign _5254 = _5252 == _3999;
    assign _5261 = _5254 ? _1884 : _5259;
    assign _5262 = _5250 ? _5261 : _3605;
    assign _130 = _5262;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5194 <= _3605;
        else
            _5194 <= _130;
    end
    assign _5195 = _5194[0:0];
    assign _5196 = _5195 & _1998;
    assign _5199 = _5196 | _5198;
    assign _5206 = _5199 | _5205;
    assign _131 = _575;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tw_v <= _1655;
        else
            f_tw_v <= _131;
    end
    assign _5188 = _1920 | _5179;
    assign _5189 = _5188 & f_tw_v;
    assign _132 = f_s1_v;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s2_v <= _1655;
        else
            f_s2_v <= _132;
    end
    assign _5184 = f_s1_v | f_s2_v;
    assign _5185 = _5184 | f_wt_v;
    assign _5183 = _1920 & _532;
    assign _5186 = _5183 & _5185;
    assign _5181 = ~ _532;
    assign _5178 = _1851 == _5055;
    assign _5173 = _1835 == _1663;
    assign _5174 = _5139 & _5173;
    assign _5175 = _5174 & _1843;
    assign _5176 = _5175 & _1848;
    assign _5179 = _5176 & _5178;
    assign _1951 = _1950[1:0];
    assign _1953 = _1951 == _3623;
    assign _5265 = _1953 ? _3999 : _1655;
    assign _1853 = _1851 == _5055;
    assign _1854 = _1850 & _1853;
    assign _5266 = _1854 ? _5265 : _1655;
    assign _133 = _5266;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1920 <= _1655;
        else
            _1920 <= _133;
    end
    assign _5180 = _1920 | _5179;
    assign _5182 = _5180 & _5181;
    assign _5187 = _5182 | _5186;
    assign _5190 = _5187 | _5189;
    assign _5170 = ~ _532;
    assign _5272 = 16'b0000000001010010;
    assign _5273 = _1950 == _5272;
    assign _5269 = 16'b0000000001010001;
    assign _5270 = _1950 == _5269;
    assign _5267 = 16'b0000000001010000;
    assign _5268 = _1950 == _5267;
    assign _5271 = _5268 | _5270;
    assign _5274 = _5271 | _5273;
    assign _5275 = _3938 & _5274;
    assign _5278 = _5275 ? _3999 : _1655;
    assign _134 = _5278;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5168 <= _1655;
        else
            _5168 <= _134;
    end
    assign _5281 = 16'b0000000001001001;
    assign _5282 = _1950 == _5281;
    assign _5279 = 16'b0000000001001000;
    assign _5280 = _1950 == _5279;
    assign _5283 = _5280 | _5282;
    assign _5284 = _3938 & _5283;
    assign _5287 = _5284 ? _3999 : _1655;
    assign _135 = _5287;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5164 <= _1655;
        else
            _5164 <= _135;
    end
    assign _5161 = _1970 | _5160;
    assign _5165 = _5161 | _5164;
    assign _5169 = _5165 | _5168;
    assign _5171 = _5169 & _5170;
    assign _5191 = _5171 | _5190;
    assign _5207 = _5191 | _5206;
    assign _5218 = _5207 | _5217;
    assign _5233 = _5218 ? _5232 : _1663;
    assign _5235 = _5233 == _1663;
    assign _5236 = ~ _5235;
    assign _5241 = _5236 & _5240;
    assign _5289 = _5241 ? _3999 : _5239;
    assign _5291 = _3950 ? _1655 : _5289;
    assign _136 = _5291;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5239 <= _1655;
        else
            _5239 <= _136;
    end
    assign _137 = _5239;
    assign _138 = f_tx_empty;
    assign _5345 = _3680 ? _1655 : _5343;
    assign _4915 = ~ _573;
    assign _5293 = _1944 + _4775;
    assign _5294 = _575 ? _5293 : _1944;
    assign _5296 = _3680 ? _1892 : _5294;
    assign _139 = _5296;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1944 <= _1892;
        else
            _1944 <= _139;
    end
    assign _5303 = _1944 == _1890;
    assign _5305 = _5303 ? _3999 : tr_full;
    assign _573 = _572[6:6];
    assign _569 = ~ tr_full;
    assign _574 = _569 | _573;
    assign _562 = 24'b111111111111111111111111;
    assign _5299 = 24'b000000000000000000000001;
    assign _5298 = f_tr_gap + _5299;
    assign _5300 = _565 ? _5299 : _5298;
    assign _5301 = _534 ? _5300 : f_tr_gap;
    assign _140 = _5301;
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
    assign _5306 = _575 ? _5305 : tr_full;
    assign _5308 = _3680 ? _1655 : _5306;
    assign _141 = _5308;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            tr_full <= _1655;
        else
            tr_full <= _141;
    end
    assign _5315 = 4'b1110;
    assign _5314 = _1950[3:0];
    assign _5316 = _5314 == _5315;
    assign _5311 = _1950[4:4];
    assign _5312 = ~ _5311;
    assign _5309 = _1950[5:5];
    assign _5310 = _3942 & _5309;
    assign _5313 = _5310 & _5312;
    assign _5317 = _5313 & _5316;
    assign _5318 = _5317 ? _1867 : _552;
    assign _142 = _5318;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _552 <= _1890;
        else
            _552 <= _142;
    end
    assign _549 = f_pins_s ^ _548;
    assign _553 = _549 & _552;
    assign _555 = _553 == _1892;
    assign _556 = ~ _555;
    assign _5320 = _534 ? _1655 : f_tr_first;
    assign _5322 = _3680 ? _3999 : _5320;
    assign _143 = _5322;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tr_first <= _1655;
        else
            f_tr_first <= _143;
    end
    assign _538 = ~ f_tr_first;
    assign _533 = ~ _532;
    assign _534 = f_tr_on & _533;
    assign _539 = _534 & _538;
    assign _557 = _539 & _556;
    assign _4914 = _557 & tr_full;
    assign _4916 = _4914 & _4915;
    assign _4912 = ~ _4911;
    assign _4905 = f_s1_v | f_wt_v;
    assign _1636 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1634 = f_adjage0;
        1:
            _1634 = f_adjage1;
        2:
            _1634 = f_adjage2;
        default:
            _1634 = f_adjage3;
        endcase
    end
    assign _5329 = _1643 == _1650;
    assign _5325 = _1643[12:0];
    always @* begin
        case (f_winner)
        0:
            _1642 = _622;
        1:
            _1642 = _1255;
        2:
            _1642 = _1423;
        default:
            _1642 = _1641;
        endcase
    end
    always @* begin
        case (_1642)
        0:
            _1643 = f_clk0;
        1:
            _1643 = _456;
        2:
            _1643 = _428;
        default:
            _1643 = _428;
        endcase
    end
    assign _5324 = _1640 < _1643;
    assign _5327 = _5324 ? _1646 : _5325;
    assign _5330 = { f_cov_addr,
                     _5327,
                     _5329,
                     _1634 };
    assign _5331 = _4911 ? _5330 : f_wt_d;
    assign _144 = _5331;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_wt_d <= _1636;
        else
            f_wt_d <= _144;
    end
    assign _5332 = f_wt_d[24:17];
    assign _5333 = _589 ? _5332 : f_cov_addr;
    assign _145 = _5333;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s1_addr <= _1892;
        else
            f_s1_addr <= _145;
    end
    assign f_cov_addr = { _195,
                          f_winner };
    assign _1814 = f_cov_addr == f_s1_addr;
    assign _5338 = ~ f_s1_v;
    assign _5334 = ~ _589;
    assign _5335 = f_wt_v & _5334;
    assign _588 = ~ f_s1_v;
    assign _589 = f_wt_v & _588;
    assign _4909 = ~ f_wt_v;
    assign _4910 = _4909 | _589;
    assign _4907 = _523[2:2];
    assign _4908 = _4906 & _4907;
    assign _4911 = _4908 & _4910;
    assign _5336 = _4911 | _5335;
    assign _146 = _5336;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_wt_v <= _1655;
        else
            f_wt_v <= _146;
    end
    assign _5337 = f_cov_fire | f_wt_v;
    assign _5339 = _5337 & _5338;
    assign _147 = _5339;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_s1_v <= _1655;
        else
            f_s1_v <= _147;
    end
    assign _1809 = f_cov_fire & f_s1_v;
    assign _1815 = _1809 & _1814;
    assign _4903 = ~ _1815;
    assign _5340 = _3680 ? _3671 : f_tr_on;
    assign _148 = _5340;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tr_on <= _1655;
        else
            f_tr_on <= _148;
    end
    assign _1807 = ~ f_tr_on;
    assign _1806 = _1801 & _1805;
    assign f_cov_fire = _1806 & _1807;
    assign _4904 = f_cov_fire & _4903;
    assign _4906 = _4904 & _4905;
    assign f_cov_drop = _4906 & _4912;
    assign _5341 = f_cov_drop | _4916;
    assign _5343 = _5341 ? _3999 : _3294;
    assign _5346 = f_start_ok ? _5345 : _5343;
    assign _149 = _5346;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3294 <= _1655;
        else
            _3294 <= _149;
    end
    assign _150 = _3294;
    assign _5353 = _3680 ? _1655 : _5351;
    assign _4877 = _308 & _3583;
    assign _5351 = _4877 ? _3999 : _5349;
    assign _5354 = f_start_ok ? _5353 : _5351;
    assign _151 = _5354;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5349 <= _1655;
        else
            _5349 <= _151;
    end
    assign _152 = _5349;
    assign _5369 = _3680 ? _1655 : _5367;
    assign _5355 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _5355;
    assign _153 = f_pkt_drop1;
    assign _5357 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _5357;
    assign _154 = f_pkt_drop0;
    assign _5364 = _154 | _153;
    assign _5362 = _417 & _4752;
    assign _4861 = ~ _4860;
    assign _4854 = f_eng_wait & f_eng_push;
    assign _4862 = _4854 & _4861;
    assign _4802 = ~ _4801;
    assign _4798 = _4782 & _4797;
    assign _4803 = _4798 & _4802;
    assign _5359 = _4803 | _4862;
    assign _155 = _5359;
    assign _5360 = f_rx_push & _992;
    assign _5361 = _5360 | _155;
    assign _5363 = _5361 | _5362;
    assign _5365 = _5363 | _5364;
    assign _5367 = _5365 ? _3999 : _3291;
    assign _5370 = f_start_ok ? _5369 : _5367;
    assign _156 = _5370;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3291 <= _1655;
        else
            _3291 <= _156;
    end
    assign _157 = _3291;
    assign _9826 = { _157,
                     _152,
                     _150,
                     _138,
                     _137,
                     _129 };
    assign _5371 = 4'b0100;
    assign _5372 = _4897 == _5371;
    assign _5373 = _5372 ? _1867 : _3085;
    assign _5374 = _4895 ? _5373 : _3085;
    assign _158 = _5374;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3085 <= _1892;
        else
            _3085 <= _158;
    end
    assign _9825 = { _3605,
                     _3652 };
    assign _9823 = { _3605,
                     _3647 };
    assign _3297 = f_slot ? _528 : _495;
    assign _3299 = _3297 == _1883;
    assign _159 = _3299;
    assign _160 = _4752;
    assign _161 = _3326;
    assign _9820 = ~ _161;
    assign _162 = _3383;
    assign _9819 = ~ _162;
    assign _3255 = f_slot ? _3254 : _450;
    assign _3251 = f_slot ? _3250 : _432;
    assign _3247 = f_slot ? _3246 : _430;
    assign _3243 = f_slot ? _3242 : _467;
    assign _3256 = { _3243,
                     _3247,
                     _3251,
                     _3255 };
    assign _3257 = _3256[63:0];
    assign _3258 = _3257[60:60];
    assign _3237 = f_slot ? _528 : _495;
    assign _3239 = _3237 == _1884;
    assign _3259 = _3239 & _3258;
    assign _163 = _3259;
    assign _5390 = _3680 ? _1655 : _5388;
    assign _5383 = _658[61:61];
    assign _5384 = f_entry_now & _5383;
    assign _5386 = _5384 ? _3999 : _3334;
    assign _5377 = _1867[2:2];
    assign _5376 = _4897 == _3952;
    assign _5378 = _5376 ? _5377 : _1655;
    assign _5379 = _4895 ? _5378 : _1655;
    assign _164 = _5379;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5382 <= _1655;
        else
            _5382 <= _164;
    end
    assign _5388 = _5382 ? _1655 : _5386;
    assign _5391 = f_start_ok ? _5390 : _5388;
    assign _165 = _5391;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3334 <= _1655;
        else
            _3334 <= _165;
    end
    assign _3330 = _524 & _188;
    assign _5408 = _167 + _4032;
    assign _5406 = _167 - _4032;
    assign _5409 = _3585 ? _5408 : _5406;
    assign _3595 = ~ _3326;
    assign _5397 = _1950[2:0];
    assign _5399 = _5397 == _5222;
    assign _5395 = _1851 == _5226;
    assign _5396 = _5393 & _5395;
    assign _5400 = _5396 & _5399;
    assign _5403 = _5400 ? _3999 : _1655;
    assign _166 = _5403;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3594 <= _1655;
        else
            _3594 <= _166;
    end
    assign _3596 = _3594 & _3595;
    assign _3583 = _167 == _3963;
    assign _3584 = ~ _3583;
    assign _3585 = _308 & _3584;
    assign _5404 = _3585 ^ _3596;
    assign _5410 = _5404 ? _5409 : _167;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5413 <= _1663;
        else
            _5413 <= _5410;
    end
    assign _167 = _5413;
    assign _3326 = _167 == _1663;
    assign _3327 = ~ _3326;
    assign _5417 = _1867[4:0];
    assign _5415 = 4'b1101;
    assign _5414 = _1950[3:0];
    assign _5416 = _5414 == _5415;
    assign _5418 = _5416 ? _5417 : _3319;
    assign _5419 = _5036 ? _5418 : _3319;
    assign _168 = _5419;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3319 <= _3391;
        else
            _3319 <= _168;
    end
    assign _3320 = { gnd,
                     _3319 };
    assign _3321 = _3320 < _418;
    assign _3322 = ~ _3321;
    assign _3316 = _3307[5:5];
    assign _3323 = _3316 & _3322;
    assign _3306 = 6'b000000;
    assign _5424 = _1867[4:0];
    assign _5423 = _1867[7:7];
    assign _5425 = { _5423,
                     _5424 };
    assign _5421 = 4'b1100;
    assign _5420 = _1950[3:0];
    assign _5422 = _5420 == _5421;
    assign _5426 = _5422 ? _5425 : _3307;
    assign _5427 = _5036 ? _5426 : _3307;
    assign _169 = _5427;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3307 <= _3306;
        else
            _3307 <= _169;
    end
    assign _3308 = _3307[4:0];
    assign _3310 = _3308 == _3391;
    assign _3312 = _3310 ? _3397 : _3308;
    assign _3313 = { gnd,
                     _3312 };
    assign _3314 = f_rx_rc < _3313;
    assign _3315 = ~ _3314;
    assign _3324 = _3315 | _3323;
    assign _3328 = _3324 | _3327;
    assign _3329 = _3328 | _185;
    assign _3331 = _3329 | _3330;
    assign _3335 = _3331 | _3334;
    assign _170 = _3335;
    assign _171 = _185;
    assign _3260 = f_slot ? _528 : _495;
    assign _3262 = _3260 == _3605;
    assign _3263 = ~ _3262;
    assign _172 = _3263;
    assign _9821 = { _172,
                     _171,
                     _170,
                     _163,
                     _9819,
                     _9820,
                     _160,
                     _159 };
    assign _9818 = _1950[3:0];
    always @* begin
        case (_9818)
        0:
            _9835 = _9821;
        1:
            _9835 = _1804;
        2:
            _9835 = _9823;
        3:
            _9835 = _9825;
        4:
            _9835 = _3085;
        5:
            _9835 = _1034;
        6:
            _9835 = _9826;
        7:
            _9835 = _9828;
        8:
            _9835 = _9829;
        9:
            _9835 = _9830;
        10:
            _9835 = _9831;
        11:
            _9835 = _9832;
        12:
            _9835 = _9833;
        13:
            _9835 = _9834;
        14:
            _9835 = _6813;
        default:
            _9835 = _6806;
        endcase
    end
    assign _9817 = _1950[4:4];
    assign _9853 = _9817 ? _9852 : _9835;
    assign _9816 = _1950[5:5];
    assign _9873 = _9816 ? _9872 : _9853;
    assign _9814 = _1950[4:4];
    assign _9813 = _1950[5:5];
    assign _9815 = _9813 & _9814;
    assign _9902 = _9815 ? _9901 : _9873;
    assign _9809 = _2136[3:0];
    assign _9807 = _2136[5:4];
    assign _9810 = { _9807,
                     _3605,
                     _9809 };
    assign _5439 = _5433 + _5043;
    assign _5435 = _5433 == _4008;
    assign _5436 = ~ _5435;
    assign _5437 = f_tb_lost & _5436;
    assign _5440 = _5437 ? _5439 : _5433;
    assign _5442 = _5428 ? _3952 : _5440;
    assign _173 = _5442;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5433 <= _3952;
        else
            _5433 <= _173;
    end
    assign _174 = _5433;
    assign _5429 = ~ f_tb_acc;
    assign f_tb_lost = _2975 & _5429;
    assign _5447 = ~ f_tb_ok;
    assign _5443 = f_tb_load & _2971;
    assign _5448 = _5443 & _5447;
    assign _5449 = _5448 | f_tb_lost;
    assign _5454 = _5449 ? _3999 : _5452;
    assign _5456 = _5428 ? _1655 : _5454;
    assign _175 = _5456;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5452 <= _1655;
        else
            _5452 <= _175;
    end
    assign _176 = _5452;
    assign _9805 = { _176,
                     _1663,
                     _174 };
    assign _9800 = _178[2:0];
    assign _5669 = { f_slot,
                     _1663 };
    assign _5667 = { f_slot,
                     _4032 };
    assign _5670 = _5464 ? _5669 : _5667;
    assign _5664 = { f_slot,
                     _5055 };
    assign _5662 = { f_slot,
                     _5226 };
    assign _5665 = _5477 ? _5664 : _5662;
    assign _5671 = _5474 ? _5670 : _5665;
    assign _5658 = { f_slot,
                     _3963 };
    assign _5656 = { f_slot,
                     _5222 };
    assign _5659 = _5553 ? _5658 : _5656;
    assign _5651 = _973[2:2];
    assign _5653 = { _5651,
                     _4032 };
    assign _5648 = _973[2:2];
    assign _5650 = { _5648,
                     _5055 };
    assign _5654 = _5584 ? _5653 : _5650;
    assign _5660 = _5573 ? _5659 : _5654;
    assign _5672 = _5524 ? _5671 : _5660;
    assign _5644 = _973[3:3];
    assign _5646 = { _5644,
                     _4032 };
    assign _5641 = _973[3:3];
    assign _5643 = { _5641,
                     _5055 };
    assign _5647 = _5614 ? _5646 : _5643;
    assign _5673 = _5603 ? _5672 : _5647;
    assign _5674 = _5637 ? _5673 : _5640;
    assign _5676 = _3950 ? _3952 : _5674;
    assign _177 = _5676;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5640 <= _3952;
        else
            _5640 <= _177;
    end
    assign _178 = _5640;
    assign _9798 = _178[3:3];
    assign _5636 = ~ _5635;
    assign _5624 = _973[3:3];
    assign _5623 = _973[0:0];
    assign _5625 = _5623 ^ _5624;
    assign _5626 = _524 & _5625;
    assign _5627 = ~ _5626;
    assign _5619 = _973[3:3];
    assign _5618 = _973[1:1];
    assign _5620 = _5618 ^ _5619;
    assign _5621 = _524 & _5620;
    assign _5622 = ~ _5621;
    assign _5628 = _4738 ? _5627 : _5622;
    assign _5629 = ~ _5628;
    assign _5615 = _2055 & _2059;
    assign _5616 = ~ _5615;
    assign _5617 = _2939 & _5616;
    assign _5630 = _5617 & _5629;
    assign _5609 = _973[3:3];
    assign _5608 = _973[0:0];
    assign _5610 = _5608 ^ _5609;
    assign _5611 = _524 & _5610;
    assign _5612 = ~ _5611;
    assign _5613 = ~ _5612;
    assign _5604 = ~ _2059;
    assign _5605 = _2055 & _5604;
    assign _5606 = ~ _5605;
    assign _4987 = _2913 & _4986;
    assign _4999 = _4987 & _4998;
    assign _5607 = _4999 & _5606;
    assign _5614 = _5607 & _5613;
    assign _5631 = _5614 | _5630;
    assign _5594 = _973[2:2];
    assign _5593 = _973[0:0];
    assign _5595 = _5593 ^ _5594;
    assign _5596 = _524 & _5595;
    assign _5597 = ~ _5596;
    assign _5589 = _973[2:2];
    assign _5588 = _973[1:1];
    assign _5590 = _5588 ^ _5589;
    assign _5591 = _524 & _5590;
    assign _5592 = ~ _5591;
    assign _5598 = _4738 ? _5597 : _5592;
    assign _5599 = ~ _5598;
    assign _5585 = _1983 & _1987;
    assign _5586 = ~ _5585;
    assign _5587 = _2582 & _5586;
    assign _5600 = _5587 & _5599;
    assign _5579 = _973[2:2];
    assign _5578 = _973[0:0];
    assign _5580 = _5578 ^ _5579;
    assign _5581 = _524 & _5580;
    assign _5582 = ~ _5581;
    assign _5583 = ~ _5582;
    assign _5574 = ~ _1987;
    assign _5575 = _1983 & _5574;
    assign _5576 = ~ _5575;
    assign _4969 = _2556 & _4968;
    assign _4981 = _4969 & _4980;
    assign _5577 = _4981 & _5576;
    assign _5584 = _5577 & _5583;
    assign _5601 = _5584 | _5600;
    assign _5569 = _4935 == _3623;
    assign _5567 = f_tb_home | f_tb_addr;
    assign _5570 = _5567 & _5569;
    assign _5571 = ~ _5570;
    assign _5565 = ~ _2971;
    assign _5566 = _5564 & _5565;
    assign _5572 = _5566 & _5571;
    assign _5547 = _973[3:3];
    assign _5548 = _5547 ^ f_slot;
    assign _5549 = _524 & _5548;
    assign _5550 = ~ _5549;
    assign _5551 = ~ _5550;
    assign _5545 = f_lane_cmd == _4025;
    assign _5546 = _1801 & _5545;
    assign _5552 = _5546 & _5551;
    assign _5537 = _973[3:3];
    assign _5538 = _5537 ^ f_slot;
    assign _5539 = _524 & _5538;
    assign _5540 = ~ _5539;
    assign _5541 = ~ _5540;
    assign _5535 = f_lane_cmd == _5221;
    assign _5536 = _1801 & _5535;
    assign _5542 = _5536 & _5541;
    assign _5528 = _973[3:3];
    assign _5529 = _5528 ^ f_slot;
    assign _5530 = _524 & _5529;
    assign _5531 = ~ _5530;
    assign _5532 = ~ _5531;
    assign _5526 = f_lane_cmd == _5222;
    assign _5527 = _1801 & _5526;
    assign _5533 = _5527 & _5532;
    assign _5543 = _5533 | _5542;
    assign _5553 = _5543 | _5552;
    assign _5573 = _5553 | _5572;
    assign _5602 = _5573 | _5601;
    assign _5515 = _973[2:2];
    assign _5516 = _5515 ^ f_slot;
    assign _5517 = _524 & _5516;
    assign _5518 = ~ _5517;
    assign _5519 = ~ _5518;
    assign _5513 = f_lane_cmd == _5226;
    assign _5514 = _1801 & _5513;
    assign _5520 = _5514 & _5519;
    assign _5505 = _973[2:2];
    assign _5506 = _5505 ^ f_slot;
    assign _5507 = _524 & _5506;
    assign _5508 = ~ _5507;
    assign _5509 = ~ _5508;
    assign _5503 = f_lane_cmd == _5055;
    assign _5504 = _1801 & _5503;
    assign _5510 = _5504 & _5509;
    assign _5496 = _973[2:2];
    assign _5497 = _5496 ^ f_slot;
    assign _5498 = _524 & _5497;
    assign _5499 = ~ _5498;
    assign _5500 = ~ _5499;
    assign _5494 = f_lane_cmd == _4032;
    assign _5495 = _1801 & _5494;
    assign _5501 = _5495 & _5500;
    assign _5511 = _5501 | _5510;
    assign _5521 = _5511 | _5520;
    assign _5487 = _973[2:2];
    assign _5488 = _5487 ^ f_slot;
    assign _5489 = _524 & _5488;
    assign _5490 = ~ _5489;
    assign _5491 = ~ _5490;
    assign _5481 = _973[3:3];
    assign _5482 = _5481 ^ f_slot;
    assign _5483 = _524 & _5482;
    assign _5484 = ~ _5483;
    assign _5485 = ~ _5484;
    assign _5479 = f_lane_cmd == _3963;
    assign _5480 = _1801 & _5479;
    assign _5486 = _5480 & _5485;
    assign _5492 = _5486 & _5491;
    assign _5522 = _5492 | _5521;
    assign _5475 = ~ _996;
    assign _5476 = _4849 & _5475;
    assign _5477 = _5476 & _5472;
    assign _5523 = _5477 | _5522;
    assign _5471 = _422 == _1883;
    assign _5472 = ~ _5471;
    assign _5468 = ~ _981;
    assign _5466 = ~ f_tb_load;
    assign _5465 = f_act_en & _4942;
    assign _5467 = _5465 & _5466;
    assign _5469 = _5467 & _5468;
    assign _5473 = _5469 & _5472;
    assign _3720 = { f_slot,
                     f_slot };
    assign _3721 = { _3720,
                     _3720 };
    assign _3722 = { _3721,
                     _3721 };
    assign _3723 = _3074 ^ _3722;
    assign _3717 = { _524,
                     _524 };
    assign _3718 = { _3717,
                     _3717 };
    assign _3719 = { _3718,
                     _3718 };
    assign _3724 = _3719 & _3723;
    assign _3725 = ~ _3724;
    assign _5459 = ~ _3725;
    assign _3772 = _3771[3:0];
    assign _3774 = { _3772,
                     _3952 };
    assign _3768 = _3767[5:0];
    assign _3770 = { _3768,
                     _3605 };
    assign _3764 = _3763[6:0];
    assign _3766 = { _3764,
                     _1655 };
    assign _3761 = 8'b00001111;
    assign _3760 = 8'b00000011;
    always @* begin
        case (_3758)
        0:
            _3763 = _4775;
        1:
            _3763 = _3760;
        2:
            _3763 = _3761;
        default:
            _3763 = _1890;
        endcase
    end
    assign _3753 = f_w_tx_pin[0:0];
    assign _3767 = _3753 ? _3766 : _3763;
    assign _3752 = f_w_tx_pin[1:1];
    assign _3771 = _3752 ? _3770 : _3767;
    assign _3751 = f_w_tx_pin[2:2];
    assign _3775 = _3751 ? _3774 : _3771;
    assign _3738 = ~ f_entry_now;
    assign f_a_tx_en = _3738 & _3743;
    assign _3776 = f_a_tx_en ? _3775 : _1892;
    assign _3715 = _658[7:0];
    assign _3713 = _1223[70:63];
    assign _3712 = _1217[70:63];
    assign _3711 = _1211[70:63];
    assign _3710 = _593[70:63];
    always @* begin
        case (f_winner)
        0:
            _3714 = _3710;
        1:
            _3714 = _3711;
        2:
            _3714 = _3712;
        default:
            _3714 = _3713;
        endcase
    end
    assign _3716 = f_entry_now ? _3715 : _3714;
    assign _5458 = _3716 | _3776;
    assign _5460 = _5458 & _5459;
    assign _5462 = _5460 == _1892;
    assign _5463 = ~ _5462;
    assign _3707 = _422 == _3605;
    assign f_drive = _3707 | _1149;
    assign _5457 = f_act_en & f_drive;
    assign _5464 = _5457 & _5463;
    assign _5474 = _5464 | _5473;
    assign _5524 = _5474 | _5523;
    assign _5603 = _5524 | _5602;
    assign _5632 = _5603 | _5631;
    assign _5637 = _5632 & _5636;
    assign _5683 = _5637 ? _3999 : _5635;
    assign _5679 = _1867[3:3];
    assign _5678 = _4897 == _3952;
    assign _5680 = _5678 ? _5679 : _1655;
    assign _5681 = _4895 ? _5680 : _1655;
    assign _179 = _5681;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3950 <= _1655;
        else
            _3950 <= _179;
    end
    assign _5685 = _3950 ? _1655 : _5683;
    assign _180 = _5685;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5635 <= _1655;
        else
            _5635 <= _180;
    end
    assign _181 = _5635;
    assign _9801 = { _181,
                     _9798,
                     _1663,
                     _9800 };
    assign _5689 = f_slot ? _195 : _3226;
    assign _5686 = { _524,
                     _524 };
    assign _5687 = { _5686,
                     _5686 };
    assign _5688 = { _5687,
                     _5686 };
    assign _5690 = _5688 & _5689;
    assign _182 = _5690;
    assign _9797 = { _3605,
                     _182 };
    assign _5691 = f_slot ? _495 : _528;
    assign _5693 = _5691 == _1883;
    assign _5694 = _524 & _5693;
    assign _183 = _5694;
    assign _5702 = f_slot ? _450 : _3254;
    assign _5701 = f_slot ? _432 : _3250;
    assign _5700 = f_slot ? _430 : _3246;
    assign _5699 = f_slot ? _467 : _3242;
    assign _5703 = { _5699,
                     _5700,
                     _5701,
                     _5702 };
    assign _5704 = _5703[63:0];
    assign _5705 = _5704[60:60];
    assign _5695 = f_slot ? _495 : _528;
    assign _5697 = _5695 == _1884;
    assign _5698 = _524 & _5697;
    assign _5706 = _5698 & _5705;
    assign _184 = _5706;
    assign _5716 = f_policy == _3623;
    assign _5718 = _5716 ? _3999 : _186;
    assign _5714 = f_policy == _3605;
    assign _5720 = _5714 ? _3999 : _5718;
    assign _5721 = f_viol_now ? _5720 : _186;
    assign _5722 = _1801 ? _186 : _5721;
    assign _5709 = ~ f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5710 <= _1655;
        else
            if (_5709)
                _5710 <= _187;
    end
    assign _185 = _5710;
    assign _5711 = f_slot ? _188 : _185;
    assign _186 = _5711;
    assign _5712 = _495 == _1884;
    assign _5723 = _5712 ? _5722 : _186;
    assign _5725 = f_start_ok ? _1655 : _5723;
    assign _187 = _5725;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5728 <= _1655;
        else
            if (f_slot)
                _5728 <= _187;
    end
    assign _188 = _5728;
    assign _5729 = _524 & _188;
    assign _189 = _5729;
    assign _5730 = f_slot ? _495 : _528;
    assign _5732 = _5730 == _3605;
    assign _5733 = ~ _5732;
    assign _5734 = _524 & _5733;
    assign _190 = _5734;
    assign _9795 = { _190,
                     _189,
                     _184,
                     _183,
                     _3952 };
    assign _9793 = { _3605,
                     _3664 };
    assign _9791 = { _3605,
                     _3659 };
    assign _9789 = { _3605,
                     _973 };
    assign _5738 = ~ _496;
    assign _5736 = _1950 == _5269;
    assign _5737 = _3938 & _5736;
    assign _5739 = _5737 & _5738;
    assign _5740 = _5739 ? _1867 : _3074;
    assign _191 = _5740;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3074 <= _1892;
        else
            _3074 <= _191;
    end
    assign _9786 = _523[1:0];
    assign _9712 = _1867[1:0];
    assign _9711 = _1867[7:5];
    assign _9713 = { _9711,
                     _9712 };
    assign _530 = _528 == _3605;
    assign _525 = ~ _524;
    assign _531 = _525 | _530;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9703 <= _3605;
        else
            _9703 <= _528;
    end
    assign _9695 = f_entry_now ? _1884 : _495;
    assign _9691 = _5761 ? _1883 : _495;
    assign _9682 = f_policy == _3623;
    assign _9684 = _9682 ? _3605 : _495;
    assign _9681 = f_policy == _1884;
    assign _9686 = _9681 ? _1883 : _9684;
    assign _9680 = f_policy == _3605;
    assign _9688 = _9680 ? _3605 : _9686;
    assign _9689 = f_viol_now ? _9688 : _495;
    assign _9692 = _1801 ? _9691 : _9689;
    assign _9677 = _495 == _3623;
    assign _9679 = _9677 ? _3605 : _495;
    assign _9675 = _495 == _1884;
    assign _9693 = _9675 ? _9692 : _9679;
    assign _9674 = _495 == _1883;
    assign _9696 = _9674 ? _9695 : _9693;
    assign _9398 = f_policy == _1884;
    assign _9396 = f_policy == _1883;
    assign _9399 = _9396 | _9398;
    assign _9400 = ~ _9399;
    assign _1796 = f_chgmask3 & f_multi_eff;
    assign _1798 = _1796 == _1892;
    assign _1789 = _1745 == _1650;
    assign _1784 = 16'b0000000000000000;
    assign _1785 = _1745 == _1784;
    assign _1786 = _1785 & _1767;
    assign _1783 = _1703 == _1741;
    assign _1787 = _1783 | _1786;
    assign _1790 = _1702 ? _1789 : _1787;
    assign _1782 = _1185 == _3952;
    assign _1791 = _1782 | _1790;
    assign _1779 = _1745 == _1650;
    assign _1775 = _1745 == _1784;
    assign _1776 = _1775 & _1767;
    assign _1773 = _1703 == _1741;
    assign _1777 = _1773 | _1776;
    assign _1780 = _1702 ? _1779 : _1777;
    assign _1771 = _1723 == _1650;
    assign _1766 = { _1670,
                     f_adjage3 };
    assign _1767 = _1700 < _1766;
    assign _1764 = _1723 == _1784;
    assign _1768 = _1764 & _1767;
    assign _1762 = _1703 == _1720;
    assign _1769 = _1762 | _1768;
    assign _1772 = _1702 ? _1771 : _1769;
    assign _1761 = _1223[104:103];
    always @* begin
        case (_1761)
        0:
            _1792 = vdd;
        1:
            _1792 = _1772;
        2:
            _1792 = _1780;
        default:
            _1792 = _1791;
        endcase
    end
    assign _1760 = ~ _1149;
    assign _1793 = _1760 | _1792;
    assign _1753 = _1223[62:62];
    assign _1752 = _1750 == _3952;
    assign _1754 = _1752 & _1753;
    assign _1755 = _1754 & f_tx_last;
    assign _1756 = ~ _1755;
    assign _1750 = _1223[61:58];
    always @* begin
        case (_1750)
        0:
            _1757 = _1756;
        1:
            _1757 = _968;
        2:
            _1757 = _969;
        3:
            _1757 = _970;
        4:
            _1757 = _990;
        5:
            _1757 = _997;
        6:
            _1757 = f_flag6;
        7:
            _1757 = f_match_a;
        8:
            _1757 = _1056;
        9:
            _1757 = _1064;
        10:
            _1757 = _1072;
        11:
            _1757 = _1080;
        12:
            _1757 = _1090;
        13:
            _1757 = f_flag13;
        14:
            _1757 = _1128;
        default:
            _1757 = f_flag15;
        endcase
    end
    assign _1758 = _1757 ^ _1753;
    assign _1745 = _1223[57:42];
    assign _1747 = _1745 == _1650;
    assign _1739 = 17'b00000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1740 <= _1739;
        else
            _1740 <= _1737;
    end
    assign _1731 = _637[73:58];
    assign _1730 = _467[73:58];
    assign _1728 = f_beat == _3963;
    assign _1729 = f_in_fetch & _1728;
    assign _1732 = _1729 ? _1731 : _1730;
    assign _1733 = { gnd,
                     _1732 };
    assign _1734 = _1733 + _1712;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1737 <= _1739;
        else
            _1737 <= _1734;
    end
    assign _1741 = _524 ? _1740 : _1737;
    assign _1742 = _1741 < _1703;
    assign _1743 = ~ _1742;
    assign _1723 = _1223[41:26];
    assign _1725 = _1723 == _1784;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1719 <= _1739;
        else
            _1719 <= _1716;
    end
    assign _1711 = 14'b00000000000000;
    assign _1712 = { _1711,
                     _1626 };
    assign _1708 = _637[57:42];
    assign _1707 = _467[57:42];
    assign _1705 = f_beat == _3963;
    assign _1706 = f_in_fetch & _1705;
    assign _1709 = _1706 ? _1708 : _1707;
    assign _1710 = { gnd,
                     _1709 };
    assign _1713 = _1710 + _1712;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1716 <= _1739;
        else
            _1716 <= _1713;
    end
    assign _1720 = _524 ? _1719 : _1716;
    assign _1703 = { gnd,
                     _1700 };
    assign _1721 = _1703 < _1720;
    assign _1722 = ~ _1721;
    assign _1726 = _1722 | _1725;
    assign _1744 = _1726 & _1743;
    assign _1641 = _1223[25:24];
    always @* begin
        case (_1641)
        0:
            _1700 = f_clk0;
        1:
            _1700 = _456;
        2:
            _1700 = _428;
        default:
            _1700 = _428;
        endcase
    end
    assign _1702 = _1700 == _1650;
    assign _1748 = _1702 ? _1747 : _1744;
    assign _1694 = f_changed_all & f_chgmask3;
    assign _1696 = _1694 == _1892;
    assign _1697 = ~ _1696;
    assign _1693 = f_chgmask3 == _1892;
    assign _1698 = _1693 | _1697;
    assign _1687 = _1223[7:0];
    assign _1685 = _1223[15:8];
    assign _1686 = f_pins_s ^ _1685;
    assign _1688 = _1686 & _1687;
    assign _1690 = _1688 == _1892;
    assign _1691 = f_valid3 & _1690;
    assign _1699 = _1691 & _1698;
    assign _1749 = _1699 & _1748;
    assign _1759 = _1749 & _1758;
    assign _1794 = _1759 & _1793;
    assign _1795 = f_in_eval & _1794;
    assign _1799 = _1795 & _1798;
    assign f_fire3 = _1799 & _1238;
    assign _1203 = f_chgmask0 & f_multi_eff;
    assign _1205 = _1203 == _1892;
    assign _1194 = _955 == _1650;
    assign _1190 = _955 == _1784;
    assign _1191 = _1190 & _1164;
    assign _1188 = _627 == _951;
    assign _1192 = _1188 | _1191;
    assign _1195 = _625 ? _1194 : _1192;
    assign _1187 = _1185 == _3952;
    assign _1196 = _1187 | _1195;
    assign _1176 = _955 == _1650;
    assign _1172 = _955 == _1784;
    assign _1173 = _1172 & _1164;
    assign _1170 = _627 == _951;
    assign _1174 = _1170 | _1173;
    assign _1177 = _625 ? _1176 : _1174;
    assign _1168 = _933 == _1650;
    assign _1163 = { _1670,
                     f_adjage0 };
    assign _1164 = _623 < _1163;
    assign _1154 = _933 == _1784;
    assign _1165 = _1154 & _1164;
    assign _1152 = _627 == _930;
    assign _1166 = _1152 | _1165;
    assign _1169 = _625 ? _1168 : _1166;
    assign _1151 = _593[104:103];
    always @* begin
        case (_1151)
        0:
            _1197 = vdd;
        1:
            _1197 = _1169;
        2:
            _1197 = _1177;
        default:
            _1197 = _1196;
        endcase
    end
    assign _1150 = ~ _1149;
    assign _1198 = _1150 | _1197;
    assign _963 = _593[62:62];
    assign _962 = _960 == _3952;
    assign _964 = _962 & _963;
    assign _965 = _964 & f_tx_last;
    assign _966 = ~ _965;
    assign _960 = _593[61:58];
    always @* begin
        case (_960)
        0:
            _1145 = _966;
        1:
            _1145 = _968;
        2:
            _1145 = _969;
        3:
            _1145 = _970;
        4:
            _1145 = _990;
        5:
            _1145 = _997;
        6:
            _1145 = f_flag6;
        7:
            _1145 = f_match_a;
        8:
            _1145 = _1056;
        9:
            _1145 = _1064;
        10:
            _1145 = _1072;
        11:
            _1145 = _1080;
        12:
            _1145 = _1090;
        13:
            _1145 = f_flag13;
        14:
            _1145 = _1128;
        default:
            _1145 = f_flag15;
        endcase
    end
    assign _1146 = _1145 ^ _963;
    assign _955 = _593[57:42];
    assign _957 = _955 == _1650;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _950 <= _1739;
        else
            _950 <= _947;
    end
    assign _941 = _637[121:106];
    assign _940 = _450[121:106];
    assign _938 = f_beat == _4032;
    assign _939 = f_in_fetch & _938;
    assign _942 = _939 ? _941 : _940;
    assign _943 = { gnd,
                    _942 };
    assign _944 = _943 + _922;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _947 <= _1739;
        else
            _947 <= _944;
    end
    assign _951 = _524 ? _950 : _947;
    assign _952 = _951 < _627;
    assign _953 = ~ _952;
    assign _933 = _593[41:26];
    assign _935 = _933 == _1784;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _929 <= _1739;
        else
            _929 <= _926;
    end
    assign _922 = { _1711,
                    _921 };
    assign _638 = _637[105:90];
    assign _633 = _450[105:90];
    assign _631 = f_beat == _4032;
    assign _632 = f_in_fetch & _631;
    assign _639 = _632 ? _638 : _633;
    assign _640 = { gnd,
                    _639 };
    assign _923 = _640 + _922;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _926 <= _1739;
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
    assign _625 = _623 == _1650;
    assign _958 = _625 ? _957 : _954;
    assign _616 = f_changed_all & f_chgmask0;
    assign _618 = _616 == _1892;
    assign _619 = ~ _618;
    assign _604 = f_chgmask0 == _1892;
    assign _620 = _604 | _619;
    assign _597 = _593[7:0];
    assign _595 = _593[15:8];
    assign _596 = f_pins_s ^ _595;
    assign _598 = _596 & _597;
    assign _600 = _598 == _1892;
    assign _9389 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9390 <= _9389;
        else
            _9390 <= _3242;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9381 <= _1663;
        else
            _9381 <= _9378;
    end
    assign _9372 = f_beat + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5769 <= _3306;
        else
            _5769 <= _3226;
    end
    assign _5765 = f_slot ? _3659 : _3647;
    assign _5762 = _5761 ? _5759 : _195;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5748 <= _3306;
        else
            _5748 <= _5745;
    end
    assign _5741 = f_slot ? _3664 : _3652;
    assign _5742 = f_start_ok ? _5741 : _193;
    assign _192 = _5742;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5745 <= _3306;
        else
            _5745 <= _192;
    end
    assign _5749 = _524 ? _5748 : _5745;
    assign _193 = _5749;
    assign _5752 = f_policy == _1884;
    assign _5753 = _5752 ? _193 : _195;
    assign _5754 = f_viol_now ? _5753 : _195;
    assign _5763 = _1801 ? _5762 : _5754;
    assign _5750 = _495 == _1884;
    assign _5764 = _5750 ? _5763 : _195;
    assign _5766 = f_start_ok ? _5765 : _5764;
    assign _194 = _5766;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3226 <= _3306;
        else
            _3226 <= _194;
    end
    assign _5770 = _524 ? _5769 : _3226;
    assign _195 = _5770;
    assign _5758 = _1223[110:105];
    assign _5757 = _1217[110:105];
    assign _5756 = _1211[110:105];
    assign _5755 = _593[110:105];
    always @* begin
        case (f_winner)
        0:
            _5759 = _5755;
        1:
            _5759 = _5756;
        2:
            _5759 = _5757;
        default:
            _5759 = _5758;
        endcase
    end
    assign _5760 = _5759 == _195;
    assign _5761 = ~ _5760;
    assign _9368 = _5761 ? _1663 : f_beat;
    assign _9363 = f_policy == _1884;
    assign _9365 = _9363 ? _1663 : f_beat;
    assign _3278 = f_changed_all & f_watch;
    assign _3280 = _3278 == _1892;
    assign _3281 = ~ _3280;
    assign _3276 = ~ _1801;
    assign _3277 = f_in_eval & _3276;
    assign f_unexp_now = _3277 & _3281;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5785 <= _1655;
        else
            _5785 <= _5782;
    end
    assign _5774 = ~ f_amb_now;
    assign _5775 = _3275 & _5774;
    assign _5777 = _5775 ? _3999 : _5773;
    assign _5778 = _1801 ? _5773 : _5777;
    assign _5773 = f_act_en ? _1655 : _197;
    assign _5771 = _495 == _1884;
    assign _5779 = _5771 ? _5778 : _5773;
    assign _196 = _5779;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5782 <= _1655;
        else
            _5782 <= _196;
    end
    assign _5786 = _524 ? _5785 : _5782;
    assign _197 = _5786;
    assign _3274 = ~ _197;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9359 <= _1784;
        else
            _9359 <= _9356;
    end
    assign _9350 = { _1670,
                     _9117 };
    assign _9346 = f_pre_fix & f_tick;
    assign _9345 = 15'b000000000000000;
    assign _9347 = { _9345,
                     _9346 };
    assign _9342 = 16'b0000000000000001;
    assign _9343 = f_clk0 + _9342;
    assign _9339 = f_clk0 == _1650;
    assign _9340 = ~ _9339;
    assign _9341 = f_tick & _9340;
    assign _9344 = _9341 ? _9343 : f_clk0;
    assign _9336 = f_ent_rst[0:0];
    assign _9337 = f_pre_fix & _9336;
    assign _9348 = _9337 ? _9347 : _9344;
    assign _9097 = _658[26:24];
    assign _9095 = _1223[93:91];
    assign _9094 = _1217[93:91];
    assign _9093 = _1211[93:91];
    assign _9092 = _593[93:91];
    assign _1571 = f_chgmask2 & f_multi_eff;
    assign _1573 = _1571 == _1892;
    assign _1564 = _1513 == _1650;
    assign _1560 = _1513 == _1784;
    assign _1561 = _1560 & _1542;
    assign _1558 = _1427 == _1509;
    assign _1562 = _1558 | _1561;
    assign _1565 = _1426 ? _1564 : _1562;
    assign _1557 = _1185 == _3952;
    assign _1566 = _1557 | _1565;
    assign _1554 = _1513 == _1650;
    assign _1550 = _1513 == _1784;
    assign _1551 = _1550 & _1542;
    assign _1548 = _1427 == _1509;
    assign _1552 = _1548 | _1551;
    assign _1555 = _1426 ? _1554 : _1552;
    assign _1546 = _1491 == _1650;
    assign _1541 = { _1670,
                     f_adjage2 };
    assign _1542 = _1424 < _1541;
    assign _1532 = _1491 == _1784;
    assign _1543 = _1532 & _1542;
    assign _1530 = _1427 == _1488;
    assign _1544 = _1530 | _1543;
    assign _1547 = _1426 ? _1546 : _1544;
    assign _1529 = _1217[104:103];
    always @* begin
        case (_1529)
        0:
            _1567 = vdd;
        1:
            _1567 = _1547;
        2:
            _1567 = _1555;
        default:
            _1567 = _1566;
        endcase
    end
    assign _1528 = ~ _1149;
    assign _1568 = _1528 | _1567;
    assign _1521 = _1217[62:62];
    assign _1520 = _1518 == _3952;
    assign _1522 = _1520 & _1521;
    assign _1523 = _1522 & f_tx_last;
    assign _1524 = ~ _1523;
    assign _1518 = _1217[61:58];
    always @* begin
        case (_1518)
        0:
            _1525 = _1524;
        1:
            _1525 = _968;
        2:
            _1525 = _969;
        3:
            _1525 = _970;
        4:
            _1525 = _990;
        5:
            _1525 = _997;
        6:
            _1525 = f_flag6;
        7:
            _1525 = f_match_a;
        8:
            _1525 = _1056;
        9:
            _1525 = _1064;
        10:
            _1525 = _1072;
        11:
            _1525 = _1080;
        12:
            _1525 = _1090;
        13:
            _1525 = f_flag13;
        14:
            _1525 = _1128;
        default:
            _1525 = f_flag15;
        endcase
    end
    assign _1526 = _1525 ^ _1521;
    assign _1513 = _1217[57:42];
    assign _1515 = _1513 == _1650;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1508 <= _1739;
        else
            _1508 <= _1505;
    end
    assign _1499 = _637[89:74];
    assign _1498 = _430[89:74];
    assign _1496 = f_beat == _5226;
    assign _1497 = f_in_fetch & _1496;
    assign _1500 = _1497 ? _1499 : _1498;
    assign _1501 = { gnd,
                     _1500 };
    assign _1502 = _1501 + _1480;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1505 <= _1739;
        else
            _1505 <= _1502;
    end
    assign _1509 = _524 ? _1508 : _1505;
    assign _1510 = _1509 < _1427;
    assign _1511 = ~ _1510;
    assign _1491 = _1217[41:26];
    assign _1493 = _1491 == _1784;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1487 <= _1739;
        else
            _1487 <= _1484;
    end
    assign _1480 = { _1711,
                     _1479 };
    assign _1432 = _637[73:58];
    assign _1431 = _430[73:58];
    assign _1429 = f_beat == _5226;
    assign _1430 = f_in_fetch & _1429;
    assign _1433 = _1430 ? _1432 : _1431;
    assign _1434 = { gnd,
                     _1433 };
    assign _1481 = _1434 + _1480;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1484 <= _1739;
        else
            _1484 <= _1481;
    end
    assign _1488 = _524 ? _1487 : _1484;
    assign _1427 = { gnd,
                     _1424 };
    assign _1489 = _1427 < _1488;
    assign _1490 = ~ _1489;
    assign _1494 = _1490 | _1493;
    assign _1512 = _1494 & _1511;
    assign _1423 = _1217[25:24];
    always @* begin
        case (_1423)
        0:
            _1424 = f_clk0;
        1:
            _1424 = _456;
        2:
            _1424 = _428;
        default:
            _1424 = _428;
        endcase
    end
    assign _1426 = _1424 == _1650;
    assign _1516 = _1426 ? _1515 : _1512;
    assign _1417 = f_changed_all & f_chgmask2;
    assign _1419 = _1417 == _1892;
    assign _1420 = ~ _1419;
    assign _1416 = f_chgmask2 == _1892;
    assign _1421 = _1416 | _1420;
    assign _1410 = _1217[7:0];
    assign _1408 = _1217[15:8];
    assign _1409 = f_pins_s ^ _1408;
    assign _1411 = _1409 & _1410;
    assign _1413 = _1411 == _1892;
    assign _1414 = f_valid2 & _1413;
    assign _1422 = _1414 & _1421;
    assign _1517 = _1422 & _1516;
    assign _1527 = _1517 & _1526;
    assign _1569 = _1527 & _1568;
    assign _1570 = f_in_eval & _1569;
    assign _1574 = _1570 & _1573;
    assign f_fire2 = _1574 & _1238;
    assign _1578 = f_fire2 ? _1884 : _3623;
    assign f_policy = _658[59:58];
    assign _1237 = f_policy == _1883;
    assign f_valid3 = _1223[111:111];
    assign _1227 = f_valid3 ? f_chgmask3 : _1892;
    assign f_valid2 = _1217[111:111];
    assign _1221 = f_valid2 ? f_chgmask2 : _1892;
    assign _1215 = f_valid1 ? f_chgmask1 : _1892;
    assign _1209 = f_valid0 ? f_chgmask0 : _1892;
    assign _1210 = f_watch | _1209;
    assign _1216 = _1210 | _1215;
    assign _1222 = _1216 | _1221;
    assign f_relevant = _1222 | _1227;
    assign _1229 = f_multi_eff & f_relevant;
    assign _1231 = _1229 == _1892;
    assign _1232 = ~ _1231;
    assign f_amb_now = f_in_eval & _1232;
    assign _1234 = ~ f_amb_now;
    assign _1238 = _1234 | _1237;
    assign _1201 = f_changed & f_chg_now;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5801 <= _1892;
        else
            _5801 <= _5798;
    end
    assign _5791 = f_changed & f_chg_now;
    assign _5792 = _199 | _5791;
    assign _5788 = _495 == _1884;
    assign _5790 = _5788 ? _1892 : _199;
    assign _5787 = _495 == _1883;
    assign _5793 = _5787 ? _5792 : _5790;
    assign _5795 = f_start_ok ? _1892 : _5793;
    assign _198 = _5795;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5798 <= _1892;
        else
            _5798 <= _198;
    end
    assign _5802 = _524 ? _5801 : _5798;
    assign _199 = _5802;
    assign f_multi_eff = _199 | _1201;
    assign _1403 = f_chgmask1 & f_multi_eff;
    assign _1405 = _1403 == _1892;
    assign _1396 = _1345 == _1650;
    assign _1392 = _1345 == _1784;
    assign _1393 = _1392 & _1374;
    assign _1390 = _1259 == _1341;
    assign _1394 = _1390 | _1393;
    assign _1397 = _1258 ? _1396 : _1394;
    assign _1183 = _1180[7:4];
    assign _1182 = _1180[15:12];
    assign _1184 = _1182 ^ _1183;
    assign _1178 = 16'b1010110011100001;
    assign _5807 = _1180[10:10];
    assign _5806 = _1180[12:12];
    assign _5808 = _5806 ^ _5807;
    assign _5805 = _1180[13:13];
    assign _5809 = _5805 ^ _5808;
    assign _5804 = _1180[15:15];
    assign _5810 = _5804 ^ _5809;
    assign _5803 = _1180[14:0];
    assign _5811 = { _5803,
                     _5810 };
    assign _200 = _5811;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1180 <= _1178;
        else
            _1180 <= _200;
    end
    assign _1181 = _1180[3:0];
    assign _1185 = f_slot ? _1184 : _1181;
    assign _1389 = _1185 == _3952;
    assign _1398 = _1389 | _1397;
    assign _1386 = _1345 == _1650;
    assign _1382 = _1345 == _1784;
    assign _1383 = _1382 & _1374;
    assign _1380 = _1259 == _1341;
    assign _1384 = _1380 | _1383;
    assign _1387 = _1258 ? _1386 : _1384;
    assign _1378 = _1323 == _1650;
    assign _1373 = { _1670,
                     f_adjage1 };
    assign _1374 = _1256 < _1373;
    assign _1364 = _1323 == _1784;
    assign _1375 = _1364 & _1374;
    assign _1362 = _1259 == _1320;
    assign _1376 = _1362 | _1375;
    assign _1379 = _1258 ? _1378 : _1376;
    assign _1361 = _1211[104:103];
    always @* begin
        case (_1361)
        0:
            _1399 = vdd;
        1:
            _1399 = _1379;
        2:
            _1399 = _1387;
        default:
            _1399 = _1398;
        endcase
    end
    assign _1149 = _422 == _1884;
    assign _1360 = ~ _1149;
    assign _1400 = _1360 | _1399;
    assign _5813 = 6'b111101;
    assign _5812 = _1950[5:0];
    assign _5814 = _5812 == _5813;
    assign _5815 = _3942 & _5814;
    assign _5816 = _5815 ? _1867 : _1139;
    assign _201 = _5816;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1139 <= _1892;
        else
            _1139 <= _201;
    end
    assign _1140 = f_rx_sr ^ _1139;
    assign _1141 = _1140 & _1042;
    assign _1143 = _1141 == _1892;
    assign _1132 = _973[3:3];
    assign _1133 = _1132 ^ f_slot;
    assign _1134 = _524 & _1133;
    assign _1135 = ~ _1134;
    assign _5820 = _5126 ? _3999 : _5818;
    assign _5818 = _3800 ? _3999 : _1131;
    assign _5821 = _2811 ? _5820 : _5818;
    assign _5823 = _2878 ? _1655 : _5821;
    assign _5825 = _3818 ? _1655 : _5823;
    assign _202 = _5825;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1131 <= _1655;
        else
            _1131 <= _202;
    end
    assign _1136 = _1131 & _1135;
    assign f_flag15 = _1031 ? _1143 : _1136;
    assign _6357 = _5850[7:0];
    assign _6358 = _6357 == _6148;
    assign _6315 = _5850[7:0];
    assign _6316 = _6315 + _6148;
    assign _6317 = { _1892,
                     _6316 };
    assign _6311 = 16'b1010000000000001;
    assign _6309 = _6303[15:1];
    assign _6310 = { _1655,
                     _6309 };
    assign _6312 = _6310 ^ _6311;
    assign _6306 = _6303[15:1];
    assign _6307 = { _1655,
                     _6306 };
    assign _6299 = _6293[15:1];
    assign _6300 = { _1655,
                     _6299 };
    assign _6302 = _6300 ^ _6311;
    assign _6296 = _6293[15:1];
    assign _6297 = { _1655,
                     _6296 };
    assign _6289 = _6283[15:1];
    assign _6290 = { _1655,
                     _6289 };
    assign _6292 = _6290 ^ _6311;
    assign _6286 = _6283[15:1];
    assign _6287 = { _1655,
                     _6286 };
    assign _6279 = _6273[15:1];
    assign _6280 = { _1655,
                     _6279 };
    assign _6282 = _6280 ^ _6311;
    assign _6276 = _6273[15:1];
    assign _6277 = { _1655,
                     _6276 };
    assign _6269 = _6263[15:1];
    assign _6270 = { _1655,
                     _6269 };
    assign _6272 = _6270 ^ _6311;
    assign _6266 = _6263[15:1];
    assign _6267 = { _1655,
                     _6266 };
    assign _6259 = _6253[15:1];
    assign _6260 = { _1655,
                     _6259 };
    assign _6262 = _6260 ^ _6311;
    assign _6256 = _6253[15:1];
    assign _6257 = { _1655,
                     _6256 };
    assign _6249 = _6243[15:1];
    assign _6250 = { _1655,
                     _6249 };
    assign _6252 = _6250 ^ _6311;
    assign _6246 = _6243[15:1];
    assign _6247 = { _1655,
                     _6246 };
    assign _6239 = _6233[15:1];
    assign _6240 = { _1655,
                     _6239 };
    assign _6242 = _6240 ^ _6311;
    assign _6236 = _6233[15:1];
    assign _6237 = { _1655,
                     _6236 };
    assign _6232 = { _1892,
                     _6148 };
    assign _6233 = _5850 ^ _6232;
    assign _6234 = _6233[0:0];
    assign _6243 = _6234 ? _6242 : _6237;
    assign _6244 = _6243[0:0];
    assign _6253 = _6244 ? _6252 : _6247;
    assign _6254 = _6253[0:0];
    assign _6263 = _6254 ? _6262 : _6257;
    assign _6264 = _6263[0:0];
    assign _6273 = _6264 ? _6272 : _6267;
    assign _6274 = _6273[0:0];
    assign _6283 = _6274 ? _6282 : _6277;
    assign _6284 = _6283[0:0];
    assign _6293 = _6284 ? _6292 : _6287;
    assign _6294 = _6293[0:0];
    assign _6303 = _6294 ? _6302 : _6297;
    assign _6304 = _6303[0:0];
    assign _6313 = _6304 ? _6312 : _6307;
    assign _6227 = 8'b00000111;
    assign _6224 = _6219[6:0];
    assign _6226 = { _6224,
                     _1655 };
    assign _6228 = _6226 ^ _6227;
    assign _6221 = _6219[6:0];
    assign _6223 = { _6221,
                     _1655 };
    assign _6214 = _6209[6:0];
    assign _6216 = { _6214,
                     _1655 };
    assign _6218 = _6216 ^ _6227;
    assign _6211 = _6209[6:0];
    assign _6213 = { _6211,
                     _1655 };
    assign _6204 = _6199[6:0];
    assign _6206 = { _6204,
                     _1655 };
    assign _6208 = _6206 ^ _6227;
    assign _6201 = _6199[6:0];
    assign _6203 = { _6201,
                     _1655 };
    assign _6194 = _6189[6:0];
    assign _6196 = { _6194,
                     _1655 };
    assign _6198 = _6196 ^ _6227;
    assign _6191 = _6189[6:0];
    assign _6193 = { _6191,
                     _1655 };
    assign _6184 = _6179[6:0];
    assign _6186 = { _6184,
                     _1655 };
    assign _6188 = _6186 ^ _6227;
    assign _6181 = _6179[6:0];
    assign _6183 = { _6181,
                     _1655 };
    assign _6174 = _6169[6:0];
    assign _6176 = { _6174,
                     _1655 };
    assign _6178 = _6176 ^ _6227;
    assign _6171 = _6169[6:0];
    assign _6173 = { _6171,
                     _1655 };
    assign _6164 = _6159[6:0];
    assign _6166 = { _6164,
                     _1655 };
    assign _6168 = _6166 ^ _6227;
    assign _6161 = _6159[6:0];
    assign _6163 = { _6161,
                     _1655 };
    assign _6154 = _6149[6:0];
    assign _6156 = { _6154,
                     _1655 };
    assign _6158 = _6156 ^ _6227;
    assign _6151 = _6149[6:0];
    assign _6153 = { _6151,
                     _1655 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6147 <= _1892;
        else
            _6147 <= _6144;
    end
    assign _5853 = _1107[2:2];
    assign _6148 = _5853 ? _6147 : f_eng_d;
    assign _5852 = _5850[7:0];
    assign _6149 = _5852 ^ _6148;
    assign _6150 = _6149[7:7];
    assign _6159 = _6150 ? _6158 : _6153;
    assign _6160 = _6159[7:7];
    assign _6169 = _6160 ? _6168 : _6163;
    assign _6170 = _6169[7:7];
    assign _6179 = _6170 ? _6178 : _6173;
    assign _6180 = _6179[7:7];
    assign _6189 = _6180 ? _6188 : _6183;
    assign _6190 = _6189[7:7];
    assign _6199 = _6190 ? _6198 : _6193;
    assign _6200 = _6199[7:7];
    assign _6209 = _6200 ? _6208 : _6203;
    assign _6210 = _6209[7:7];
    assign _6219 = _6210 ? _6218 : _6213;
    assign _6220 = _6219[7:7];
    assign _6229 = _6220 ? _6228 : _6223;
    assign _6230 = { _1892,
                     _6229 };
    assign _5846 = _5827 == _1884;
    assign _5849 = _5846 ? _1650 : _1784;
    assign _6321 = _5827 == _3605;
    assign _6323 = _6321 ? _1784 : _5849;
    assign _6319 = _5841 ? _6318 : _4726;
    assign _6324 = _5830 ? _6323 : _6319;
    assign _203 = _6324;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4726 <= _1784;
        else
            _4726 <= _203;
    end
    assign _6348 = _5841 ? _1655 : _5844;
    assign _6344 = f_w_rx_pin[2:2];
    assign _6342 = f_w_rx_op == _3605;
    assign _6340 = _1126 & _1801;
    assign _6343 = _6340 & _6342;
    assign _6345 = _6343 & _6344;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6337 <= _1655;
        else
            _6337 <= _1126;
    end
    assign _6334 = _308 & _6333;
    assign _6338 = _6334 & _6337;
    assign _6329 = _6328 & _1126;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6332 <= _1655;
        else
            _6332 <= _6329;
    end
    assign _6339 = _6332 | _6338;
    assign _6346 = _6339 | _6345;
    assign _6350 = _6346 ? _3999 : _6348;
    assign _6352 = _5830 ? _1655 : _6350;
    assign _204 = _6352;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5844 <= _1655;
        else
            _5844 <= _204;
    end
    assign _5850 = _5844 ? _5849 : _4726;
    always @* begin
        case (_5827)
        0:
            _6318 = _5850;
        1:
            _6318 = _6230;
        2:
            _6318 = _6313;
        default:
            _6318 = _6317;
        endcase
    end
    assign _6356 = _6318 == _1784;
    assign _6354 = _5827 == _3623;
    assign _6359 = _6354 ? _6358 : _6356;
    assign _5836 = f_act_en & _4942;
    assign _5837 = _5836 & _1126;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5840 <= _1655;
        else
            _5840 <= _5837;
    end
    assign _5832 = _4849 & _1126;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5835 <= _1655;
        else
            _5835 <= _5832;
    end
    assign _5831 = _1107[2:2];
    assign _5841 = _5831 ? _5840 : _5835;
    assign _6360 = _5841 ? _6359 : _1122;
    assign _5827 = _1107[1:0];
    assign _5829 = _5827 == _3605;
    assign _1123 = _973[5:5];
    assign _1124 = _1123 ^ f_slot;
    assign _1125 = _524 & _1124;
    assign _1126 = ~ _1125;
    assign _5826 = f_start_ok & _1126;
    assign _5830 = _5826 | _5829;
    assign _6362 = _5830 ? _1655 : _6360;
    assign _205 = _6362;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1122 <= _1655;
        else
            _1122 <= _205;
    end
    assign _1127 = _1122 & _1126;
    assign _1115 = _973[3:3];
    assign _1116 = _1115 ^ f_slot;
    assign _1117 = _524 & _1116;
    assign _1118 = ~ _1117;
    assign _6391 = _6389 ? _3999 : _1114;
    assign _6392 = _2825 ? _6391 : _1114;
    assign _6393 = _5126 ? _1114 : _6392;
    assign _6394 = _2811 ? _6393 : _1114;
    assign _6396 = _2878 ? _1655 : _6394;
    assign _6398 = _3818 ? _1655 : _6396;
    assign _206 = _6398;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1114 <= _1655;
        else
            _1114 <= _206;
    end
    assign _1119 = _1114 & _1118;
    assign _6402 = _1867[2:0];
    assign _6399 = _1950[3:0];
    assign _6401 = _6399 == _4008;
    assign _6403 = _6401 ? _6402 : _1107;
    assign _6404 = _5036 ? _6403 : _1107;
    assign _207 = _6404;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1107 <= _1663;
        else
            _1107 <= _207;
    end
    assign _1108 = _1107[1:0];
    assign _1110 = _1108 == _3605;
    assign _1111 = ~ _1110;
    assign _1128 = _1111 ? _1127 : _1119;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6413 <= _1892;
        else
            _6413 <= _6410;
    end
    assign _6405 = _4849 ? _5908 : f_prev_rx;
    assign _6407 = f_start_ok ? _1892 : _6405;
    assign _208 = _6407;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6410 <= _1892;
        else
            _6410 <= _208;
    end
    assign _6414 = _524 ? _6413 : _6410;
    assign f_prev_rx = _6414;
    assign _1099 = ~ f_prev_rx;
    assign _1100 = f_rx_sr ^ _1099;
    assign _1101 = _1100 & _1042;
    assign _1103 = _1101 == _1892;
    assign _1094 = _973[3:3];
    assign _1095 = _1094 ^ f_slot;
    assign _1096 = _524 & _1095;
    assign _1097 = ~ _1096;
    assign _6460 = 32'b11000111000001001101110101111011;
    assign _6461 = g_crc == _6460;
    assign _6455 = g_crc[31:16];
    assign _6456 = _6455 ^ _6377;
    assign _6457 = _6456 & _6385;
    assign _6459 = _6457 == _1784;
    assign _6462 = _2879 ? _6461 : _6459;
    assign _6430 = _5117 == _6429;
    assign _6431 = ~ _6430;
    assign _6433 = _6423 ? _6432 : g_crc_bad;
    assign _6434 = _2825 ? _6433 : g_crc_bad;
    assign _6435 = _5126 ? g_crc_bad : _6434;
    assign _6436 = _2811 ? _6435 : g_crc_bad;
    assign _6438 = _2878 ? _1655 : _6436;
    assign _210 = _6438;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_bad <= _1655;
        else
            g_crc_bad <= _210;
    end
    assign _6432 = g_crc_bad | _6431;
    assign _6449 = ~ _6432;
    assign _6447 = 6'b000001;
    assign _6448 = g_left_0 == _6447;
    assign _6450 = _6448 ? _6449 : _1093;
    assign _6451 = _6423 ? _6450 : _1093;
    assign _6452 = _2825 ? _6451 : _1093;
    assign _6453 = _5126 ? _1093 : _6452;
    assign _6454 = _2811 ? _6453 : _1093;
    assign _6442 = ~ _3818;
    assign _6440 = ~ _2878;
    assign _6439 = g_rx_push & _6363;
    assign _6441 = _6439 & _6440;
    assign _6443 = _6441 & _6442;
    assign _211 = _6443;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_resid_chk <= _1655;
        else
            g_resid_chk <= _211;
    end
    assign _6463 = g_resid_chk ? _6462 : _6454;
    assign _6465 = _2878 ? _1655 : _6463;
    assign _6467 = _3818 ? _1655 : _6465;
    assign _212 = _6467;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1093 <= _1655;
        else
            _1093 <= _212;
    end
    assign _1098 = _1093 & _1097;
    assign f_flag13 = _1031 ? _1103 : _1098;
    assign _1086 = _973[3:3];
    assign _1087 = _1086 ^ f_slot;
    assign _1088 = _524 & _1087;
    assign _1089 = ~ _1088;
    assign _1090 = _1085 & _1089;
    assign _1076 = _973[2:2];
    assign _1077 = _1076 ^ f_slot;
    assign _1078 = _524 & _1077;
    assign _1079 = ~ _1078;
    assign _6471 = _5085 ? _3999 : _6469;
    assign _6469 = _3854 ? _3999 : _1075;
    assign _6472 = _2454 ? _6471 : _6469;
    assign _6474 = _2521 ? _1655 : _6472;
    assign _6476 = _3872 ? _1655 : _6474;
    assign _213 = _6476;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1075 <= _1655;
        else
            _1075 <= _213;
    end
    assign _1080 = _1075 & _1079;
    assign _1068 = _973[2:2];
    assign _1069 = _1068 ^ f_slot;
    assign _1070 = _524 & _1069;
    assign _1071 = ~ _1070;
    assign _6505 = _6503 ? _3999 : _1067;
    assign _6506 = _2468 ? _6505 : _1067;
    assign _6507 = _5085 ? _1067 : _6506;
    assign _6508 = _2454 ? _6507 : _1067;
    assign _6510 = _2521 ? _1655 : _6508;
    assign _6512 = _3872 ? _1655 : _6510;
    assign _214 = _6512;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1067 <= _1655;
        else
            _1067 <= _214;
    end
    assign _1072 = _1067 & _1071;
    assign _1060 = _973[2:2];
    assign _1061 = _1060 ^ f_slot;
    assign _1062 = _524 & _1061;
    assign _1063 = ~ _1062;
    assign _6559 = g_crc_0 == _6460;
    assign _6553 = g_crc_0[31:16];
    assign _6554 = _6553 ^ _6491;
    assign _6555 = _6554 & _6499;
    assign _6557 = _6555 == _1784;
    assign _6560 = _2522 ? _6559 : _6557;
    assign _6528 = _5076 == _6527;
    assign _6529 = ~ _6528;
    assign _6531 = _6521 ? _6530 : g_crc_bad_0;
    assign _6532 = _2468 ? _6531 : g_crc_bad_0;
    assign _6533 = _5085 ? g_crc_bad_0 : _6532;
    assign _6534 = _2454 ? _6533 : g_crc_bad_0;
    assign _6536 = _2521 ? _1655 : _6534;
    assign _215 = _6536;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_bad_0 <= _1655;
        else
            g_crc_bad_0 <= _215;
    end
    assign _6530 = g_crc_bad_0 | _6529;
    assign _6547 = ~ _6530;
    assign _6546 = g_left == _6447;
    assign _6548 = _6546 ? _6547 : _1059;
    assign _6549 = _6521 ? _6548 : _1059;
    assign _6550 = _2468 ? _6549 : _1059;
    assign _6551 = _5085 ? _1059 : _6550;
    assign _6552 = _2454 ? _6551 : _1059;
    assign _6540 = ~ _3872;
    assign _6538 = ~ _2521;
    assign _6537 = g_rx_push_0 & _6477;
    assign _6539 = _6537 & _6538;
    assign _6541 = _6539 & _6540;
    assign _216 = _6541;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_resid_chk_0 <= _1655;
        else
            g_resid_chk_0 <= _216;
    end
    assign _6561 = g_resid_chk_0 ? _6560 : _6552;
    assign _6563 = _2521 ? _1655 : _6561;
    assign _6565 = _3872 ? _1655 : _6563;
    assign _217 = _6565;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1059 <= _1655;
        else
            _1059 <= _217;
    end
    assign _1064 = _1059 & _1063;
    assign _1052 = _973[2:2];
    assign _1053 = _1052 ^ f_slot;
    assign _1054 = _524 & _1053;
    assign _1055 = ~ _1054;
    assign _1056 = _1051 & _1055;
    assign _6567 = 6'b111111;
    assign _6566 = _1950[5:0];
    assign _6568 = _6566 == _6567;
    assign _6569 = _3942 & _6568;
    assign _6570 = _6569 ? _1867 : _1042;
    assign _218 = _6570;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1042 <= _1890;
        else
            _1042 <= _218;
    end
    assign _1039 = 8'b11111110;
    assign _1043 = _1031 ? _1042 : _1039;
    assign _6571 = 4'b0101;
    assign _6572 = _4897 == _6571;
    assign _6573 = _6572 ? _1867 : _1034;
    assign _6574 = _4895 ? _6573 : _1034;
    assign _219 = _6574;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1034 <= _1892;
        else
            _1034 <= _219;
    end
    assign _1035 = _1034[6:0];
    assign _1036 = { _1035,
                     gnd };
    assign _1031 = _572[7:7];
    assign _1037 = _1031 ? _1034 : _1036;
    assign _1038 = f_rx_sr ^ _1037;
    assign _1044 = _1038 & _1043;
    assign f_match_a = _1044 == _1892;
    assign _1027 = _221[7:7];
    assign _1025 = _221[6:6];
    assign _1023 = _221[5:5];
    assign _1021 = _221[4:4];
    assign _1019 = _221[3:3];
    assign _1017 = _221[2:2];
    assign _1015 = _221[1:1];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6677 <= _1892;
        else
            _6677 <= _6674;
    end
    assign _6591 = f_w_rx_op == _1884;
    assign _6589 = f_w_rx_op == _1883;
    assign _6592 = _6589 | _6591;
    assign _6593 = _1801 & _6592;
    assign _6669 = _6593 ? _6668 : _1892;
    assign _6671 = _6587 ? _1892 : _6669;
    assign _220 = _6671;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6674 <= _1892;
        else
            _6674 <= _220;
    end
    assign _6678 = _524 ? _6677 : _6674;
    assign _221 = _6678;
    assign _1014 = _221[0:0];
    assign _1016 = _1014 ^ _1015;
    assign _1018 = _1016 ^ _1017;
    assign _1020 = _1018 ^ _1019;
    assign _1022 = _1020 ^ _1021;
    assign _1024 = _1022 ^ _1023;
    assign _1026 = _1024 ^ _1025;
    assign _1028 = _1026 ^ _1027;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6686 <= _1655;
        else
            _6686 <= _6683;
    end
    assign _6583 = ~ _2966;
    assign _6581 = f_w_rx_pin[1:1];
    assign _6580 = f_w_rx_op == _3623;
    assign _6582 = _6580 & _6581;
    assign _6584 = _6582 & _6583;
    assign _6577 = f_w_rx_pin[2:2];
    assign _6576 = f_w_rx_op == _3605;
    assign _6578 = _6576 & _6577;
    assign _6585 = _6578 | _6584;
    assign _6586 = _1801 & _6585;
    assign _6587 = f_start_ok | _6586;
    assign _6680 = _6587 ? _1655 : _1029;
    assign _222 = _6680;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6683 <= _1655;
        else
            _6683 <= _222;
    end
    assign _6687 = _524 ? _6686 : _6683;
    assign _223 = _6687;
    assign _1029 = _223 ^ _1028;
    assign _1012 = f_rx_sr[7:7];
    assign _1010 = f_rx_sr[6:6];
    assign _1008 = f_rx_sr[5:5];
    assign _1006 = f_rx_sr[4:4];
    assign _1004 = f_rx_sr[3:3];
    assign _1002 = f_rx_sr[2:2];
    assign _1000 = f_rx_sr[1:1];
    assign _999 = f_rx_sr[0:0];
    assign _1001 = _999 ^ _1000;
    assign _1003 = _1001 ^ _1002;
    assign _1005 = _1003 ^ _1004;
    assign _1007 = _1005 ^ _1006;
    assign _1009 = _1007 ^ _1008;
    assign _1011 = _1009 ^ _1010;
    assign _1013 = _1011 ^ _1012;
    assign _998 = _572[3:3];
    assign f_flag6 = _998 ? _1029 : _1013;
    assign _6729 = f_rx_used + _6447;
    assign _6727 = f_rx_used - _6447;
    assign _6730 = _3366 ? _6729 : _6727;
    assign _6723 = f_rx_rc - _6447;
    assign _6724 = _3385 ? _6723 : f_rx_rc;
    assign _6719 = ~ _309;
    assign _6713 = ~ f_eng_push;
    assign _6714 = _6696 & _6713;
    assign _6702 = _6696 & f_eng_push;
    assign _6701 = _6700 | _6696;
    assign _6703 = _4860 ? _6702 : _6701;
    assign _6692 = ~ _4860;
    assign _6697 = _6692 & _6696;
    assign _6704 = f_eng_wait ? _6703 : _6697;
    assign _6689 = ~ f_eng_push;
    assign _6688 = ~ f_eng_wait;
    assign _6690 = _6688 & _6689;
    assign _6691 = _309 | _6690;
    assign _6706 = _6691 ? _1655 : _6704;
    assign _224 = _6706;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6700 <= _1655;
        else
            _6700 <= _224;
    end
    assign _6715 = _6700 | _6714;
    assign _6712 = f_eng_wait & _4860;
    assign _6716 = _6712 & _6715;
    assign _6709 = ~ f_eng_push;
    assign _6710 = _6709 | _4860;
    assign _6327 = f_w_rx_pin[1:1];
    assign _6325 = ~ f_entry_now;
    assign _6326 = _4840 & _6325;
    assign _6328 = _6326 & _6327;
    assign _6693 = _6328 & _996;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6696 <= _1655;
        else
            _6696 <= _6693;
    end
    assign _6707 = ~ f_eng_wait;
    assign _6708 = _6707 & _6696;
    assign _6711 = _6708 & _6710;
    assign _6717 = _6711 | _6716;
    assign _225 = _6717;
    assign _6720 = _225 & _6719;
    assign _6718 = ~ _6333;
    assign _6721 = _6718 | _6720;
    assign _6732 = _6721 ? _6731 : _6724;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6735 <= _3306;
        else
            _6735 <= _6732;
    end
    assign f_rx_rc = _6735;
    assign _3383 = f_rx_rc == _3306;
    assign _3384 = ~ _3383;
    assign _6737 = _1851 == _5222;
    assign _5392 = _1838 & _1843;
    assign _5393 = _5392 & _1848;
    assign _6738 = _5393 & _6737;
    assign _6741 = _6738 ? _3999 : _1655;
    assign _227 = _6741;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3381 <= _1655;
        else
            _3381 <= _227;
    end
    assign _3385 = _3381 & _3384;
    assign _3365 = ~ _309;
    assign _3363 = ~ _992;
    assign _6748 = ~ _6747;
    assign _6744 = f_eng_wait | f_eng_push;
    assign _6742 = _4782 | _4797;
    assign _6743 = _4750 | _6742;
    assign _6745 = _6743 | _6744;
    assign _6749 = _6745 & _6748;
    assign f_rx_push = _6749;
    assign _3364 = f_rx_push & _3363;
    assign _3366 = _3364 & _3365;
    assign _6725 = _3366 ^ _3385;
    assign _6731 = _6725 ? _6730 : f_rx_used;
    assign _6750 = _309 ? _6724 : _6731;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6753 <= _3306;
        else
            _6753 <= _6750;
    end
    assign f_rx_used = _6753;
    assign _992 = f_rx_used == _3956;
    assign _997 = _992 & _996;
    assign _970 = f_rx_sr[0:0];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6802 <= _1892;
        else
            _6802 <= _6799;
    end
    assign _6792 = f_tx_sr[7:1];
    assign _6793 = { vdd,
                     _6792 };
    assign _6788 = f_tx_sr[7:4];
    assign _6789 = { _4008,
                     _6788 };
    assign _6785 = f_tx_sr[7:2];
    assign _6786 = { _3623,
                     _6785 };
    assign _6782 = f_tx_sr[7:1];
    assign _6783 = { vdd,
                     _6782 };
    assign _3757 = f_w_rx_pin[1:0];
    assign _3755 = f_w_rx_op == _3605;
    assign _3758 = _3755 ? _3757 : _3605;
    always @* begin
        case (_3758)
        0:
            _6791 = _6783;
        1:
            _6791 = _6786;
        2:
            _6791 = _6789;
        default:
            _6791 = _1890;
        endcase
    end
    assign _6794 = f_entry_now ? _6793 : _6791;
    assign _6780 = _6144[7:7];
    assign _6779 = _6144[6:6];
    assign _6778 = _6144[5:5];
    assign _6777 = _6144[4:4];
    assign _6776 = _6144[3:3];
    assign _6775 = _6144[2:2];
    assign _6774 = _6144[1:1];
    assign _6773 = _6144[0:0];
    assign _6781 = { _6773,
                     _6774,
                     _6775,
                     _6776,
                     _6777,
                     _6778,
                     _6779,
                     _6780 };
    assign _6759 = f_tb_infl ? _3999 : f_tb_ok;
    assign _6761 = _6754 ? _1655 : _6759;
    assign _6763 = _5428 ? _1655 : _6761;
    assign _230 = _6763;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_ok <= _1655;
        else
            f_tb_ok <= _230;
    end
    assign _6138 = f_tb_ok & _2971;
    assign _6139 = ~ _6138;
    assign _6140 = { _6139,
                     _6139 };
    assign _6141 = { _6140,
                     _6140 };
    assign _6142 = { _6141,
                     _6141 };
    assign _6767 = _6754 ? _1655 : f_tb_rd;
    assign _6769 = _6765 ? _1655 : _6767;
    assign _6771 = _5428 ? _1655 : _6769;
    assign _231 = _6771;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_infl <= _1655;
        else
            f_tb_infl <= _231;
    end
    assign _6772 = f_tb_infl ? _3361 : f_tb_q;
    assign _232 = _6772;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_q <= _1892;
        else
            f_tb_q <= _232;
    end
    assign _6143 = f_tb_q | _6142;
    assign _6132 = _6131[7:0];
    assign _6134 = _990 ? _1890 : _6132;
    assign _6144 = f_tb_load ? _6143 : _6134;
    always @* begin
        case (f_a_tx_op)
        0:
            _6795 = f_tx_sr;
        1:
            _6795 = _6144;
        2:
            _6795 = _6781;
        default:
            _6795 = _6794;
        endcase
    end
    assign _6796 = f_act_en ? _6795 : f_tx_sr;
    assign _233 = _6796;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6799 <= _1892;
        else
            _6799 <= _233;
    end
    assign _6803 = _524 ? _6802 : _6799;
    assign f_tx_sr = _6803;
    assign _969 = f_tx_sr[0:0];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6835 <= _1892;
        else
            _6835 <= _4729;
    end
    assign _6804 = 8'b00001000;
    assign _6808 = _4897 == _4008;
    assign _6809 = _6808 ? _1867 : _6806;
    assign _6810 = _4895 ? _6809 : _6806;
    assign _235 = _6810;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6806 <= _6804;
        else
            _6806 <= _235;
    end
    assign _6829 = _238 + _4775;
    assign _6815 = _4897 == _5315;
    assign _6816 = _6815 ? _1867 : _6813;
    assign _6817 = _4895 ? _6816 : _6813;
    assign _236 = _6817;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6813 <= _6227;
        else
            _6813 <= _236;
    end
    assign _6827 = _1804[7:7];
    assign _6830 = _6827 ? _6829 : _6813;
    assign _6826 = _238 - _4775;
    assign _6823 = _658[30:29];
    assign _6821 = _1223[99:98];
    assign _6820 = _1217[99:98];
    assign _6819 = _1211[99:98];
    assign _6818 = _593[99:98];
    always @* begin
        case (f_winner)
        0:
            _6822 = _6818;
        1:
            _6822 = _6819;
        2:
            _6822 = _6820;
        default:
            _6822 = _6821;
        endcase
    end
    assign _6824 = f_entry_now ? _6823 : _6822;
    always @* begin
        case (_6824)
        0:
            _6831 = _238;
        1:
            _6831 = _6826;
        2:
            _6831 = _6830;
        default:
            _6831 = _6806;
        endcase
    end
    assign _6832 = f_act_en ? _6831 : _238;
    assign _237 = _6832;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4729 <= _1892;
        else
            _4729 <= _237;
    end
    assign _6836 = _524 ? _6835 : _4729;
    assign _238 = _6836;
    assign _968 = _238 == _1892;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9090 <= _1655;
        else
            _9090 <= _9087;
    end
    assign _6129 = 9'b000000000;
    assign f_tx_head_mark = _6124[8:8];
    assign _6127 = { f_tx_head_mark,
                     _6126 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6130 <= _6129;
        else
            _6130 <= _6127;
    end
    assign _6131 = _981 ? _6127 : _6130;
    assign _9082 = _6131[8:8];
    assign _9039 = _418 + _6447;
    assign _9037 = _418 - _6447;
    assign _9040 = _5930 ? _9039 : _9037;
    assign _4752 = _418 == _3956;
    assign _5929 = ~ _4752;
    assign _5926 = ~ _4738;
    assign _6842 = _6839 ? _3999 : _1655;
    assign _239 = _6842;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5214 <= _1655;
        else
            _5214 <= _239;
    end
    assign _5927 = _5214 & _5926;
    assign _4745 = _973[2:2];
    assign _4744 = _973[0:0];
    assign _4746 = _4744 ^ _4745;
    assign _4747 = _524 & _4746;
    assign _4748 = ~ _4747;
    assign _4740 = _973[2:2];
    assign _4739 = _973[1:1];
    assign _4741 = _4739 ^ _4740;
    assign _4742 = _524 & _4741;
    assign _4743 = ~ _4742;
    assign _4749 = _4738 ? _4748 : _4743;
    assign _4735 = _1983 & _1987;
    assign _4736 = ~ _4735;
    assign _2577 = ~ g_rx_push_0;
    assign _2571 = g_bitpos + _4032;
    assign _2566 = ~ _2467;
    assign g_tx_bit = _2556 & _2564;
    assign _2567 = g_tx_bit & _2566;
    assign _2568 = _2567 & g_data_left;
    assign _2569 = _2508 | _2568;
    assign _2572 = _2569 ? _2571 : g_bitpos;
    assign _2574 = _2572 == _1663;
    assign _2575 = ~ _2574;
    assign _2537 = ~ _2522;
    assign _2536 = _2535 & _1987;
    assign _2538 = _2536 & _2537;
    assign _2576 = _2538 & _2575;
    assign _2578 = _2576 & _2577;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2581 <= _1655;
        else
            _2581 <= _2578;
    end
    assign _2523 = _2521 & _2522;
    assign _2524 = ~ _2523;
    assign _2513 = g_bitpos == _4025;
    assign _2500 = g_cnt[5:0];
    assign _2505 = _2500 < _2504;
    assign _2506 = ~ _2505;
    assign _2496 = g_cnt[15:6];
    assign _2498 = _2496 == _1667;
    assign _2499 = ~ _2498;
    assign _2507 = _2499 | _2506;
    assign _2473 = ~ g_hunt;
    assign _9026 = ~ _2241;
    assign _9027 = _1987 & _9026;
    assign _9028 = _9027 | _2540;
    assign _9031 = _9028 ? _1883 : _1884;
    assign _9019 = ~ _2564;
    assign _9020 = _2556 & _9019;
    assign _9021 = _1051 | _9020;
    assign _9022 = _9021 | _9011;
    assign _9024 = _9022 ? _1884 : _9018;
    assign _9005 = g_run + _4032;
    assign _9002 = g_run + _4032;
    assign _8998 = vdd == g_last_0;
    assign _8996 = g_run == _1663;
    assign _8997 = ~ _8996;
    assign _8999 = _8997 & _8998;
    assign _9003 = _8999 ? _9002 : _4032;
    assign _8994 = _2458 == _1884;
    assign _9006 = _8994 ? _9005 : _9003;
    assign _9007 = _9006 == _2465;
    assign _8988 = g_run + _4032;
    assign _8984 = gnd == g_last_0;
    assign _8982 = g_run == _1663;
    assign _8983 = ~ _8982;
    assign _8985 = _8983 & _8984;
    assign _8989 = _8985 ? _8988 : _4032;
    assign _8980 = _2458 == _1884;
    assign _8991 = _8980 ? _1663 : _8989;
    assign _8992 = _8991 == _2465;
    assign _9008 = _5076 ? _9007 : _8992;
    assign _9009 = _2461 & _9008;
    assign _9010 = ~ _9009;
    assign _8976 = g_left == _6447;
    assign _8974 = g_left == _3306;
    assign _8977 = _6521 ? _8976 : _8974;
    assign _8969 = g_cnt + _9342;
    assign _8970 = _8969 == _2493;
    assign _8967 = g_cnt == _2493;
    assign _8971 = _2495 ? _8970 : _8967;
    assign _8965 = ~ _5085;
    assign _8963 = ~ g_hunt;
    assign _8964 = _2454 & _8963;
    assign _8966 = _8964 & _8965;
    assign _8972 = _8966 & _8971;
    assign _8978 = _8972 & _8977;
    assign _9011 = _8978 & _9010;
    assign _9013 = _9011 ? _3623 : _8962;
    assign _9015 = _5085 ? _3605 : _9013;
    assign _8959 = _2564 ? _8957 : _3623;
    assign _8953 = _1995 & _2264;
    assign _8955 = _8953 ? _1884 : g_mode_0;
    assign _8957 = _2542 ? _1884 : _8955;
    assign _8960 = _2556 ? _8959 : _8957;
    assign _6874 = _2564 ? _6873 : _6845;
    assign _6875 = _2556 ? _6874 : _6845;
    assign _240 = _6875;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6845 <= _1655;
        else
            _6845 <= _240;
    end
    assign _6887 = ~ _6873;
    assign _6885 = ~ f_lane0_out;
    assign _6886 = _6873 ? f_lane0_out : _6885;
    always @* begin
        case (_2265)
        0:
            _6888 = _6873;
        1:
            _6888 = _6886;
        2:
            _6888 = _6887;
        default:
            _6888 = _6873;
        endcase
    end
    assign _6889 = _2564 ? _6888 : _3999;
    assign _6890 = _2556 ? _6889 : f_lane0_out;
    assign _6882 = ~ _2555;
    assign _6879 = _2265 == _1884;
    assign _6876 = ~ _1987;
    assign _6877 = _1997 & _6876;
    assign _6880 = _6877 & _6879;
    assign _6881 = _6880 & _2453;
    assign _6883 = _6881 & _6882;
    assign _6891 = _6883 ? _6845 : _6890;
    assign _6893 = _3854 ? _3999 : _6891;
    assign _6895 = _2535 ? _3999 : _6893;
    assign _6897 = _2521 ? _3999 : _6895;
    assign _6899 = _3872 ? _3999 : _6897;
    assign _241 = _6899;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _241;
    end
    assign _3852 = _2257 == f_lane0_out;
    assign _3853 = ~ _3852;
    assign _3848 = _2265 == _1884;
    assign _3849 = ~ _3848;
    assign _3845 = ~ _2235;
    assign _3843 = _1986[6:6];
    assign _8927 = ~ _2604;
    assign _8928 = _2059 & _8927;
    assign _8929 = _8928 | _2897;
    assign _8932 = _8929 ? _1883 : _1884;
    assign _8920 = ~ _2921;
    assign _8921 = _2913 & _8920;
    assign _8922 = _1085 | _8921;
    assign _8923 = _8922 | _8912;
    assign _8925 = _8923 ? _1884 : _8919;
    assign _8906 = g_run_0 + _4032;
    assign _8903 = g_run_0 + _4032;
    assign _8899 = vdd == g_last;
    assign _8897 = g_run_0 == _1663;
    assign _8898 = ~ _8897;
    assign _8900 = _8898 & _8899;
    assign _8904 = _8900 ? _8903 : _4032;
    assign _8895 = _2815 == _1884;
    assign _8907 = _8895 ? _8906 : _8904;
    assign _8908 = _8907 == _2822;
    assign _8889 = g_run_0 + _4032;
    assign _8885 = gnd == g_last;
    assign _8883 = g_run_0 == _1663;
    assign _8884 = ~ _8883;
    assign _8886 = _8884 & _8885;
    assign _8890 = _8886 ? _8889 : _4032;
    assign _8881 = _2815 == _1884;
    assign _8892 = _8881 ? _1663 : _8890;
    assign _8893 = _8892 == _2822;
    assign _8909 = _5117 ? _8908 : _8893;
    assign _8910 = _2818 & _8909;
    assign _8911 = ~ _8910;
    assign _8877 = g_left_0 == _6447;
    assign _8875 = g_left_0 == _3306;
    assign _8878 = _6423 ? _8877 : _8875;
    assign _8870 = g_cnt_0 + _9342;
    assign _8871 = _8870 == _2850;
    assign _8868 = g_cnt_0 == _2850;
    assign _8872 = _2852 ? _8871 : _8868;
    assign _8866 = ~ _5126;
    assign _8864 = ~ g_hunt_0;
    assign _8865 = _2811 & _8864;
    assign _8867 = _8865 & _8866;
    assign _8873 = _8867 & _8872;
    assign _8879 = _8873 & _8878;
    assign _8912 = _8879 & _8911;
    assign _8914 = _8912 ? _3623 : _8863;
    assign _8916 = _5126 ? _3605 : _8914;
    assign _8860 = _2921 ? _8858 : _3623;
    assign _8854 = _2067 & _2627;
    assign _8856 = _8854 ? _1884 : g_mode;
    assign _8858 = _2899 ? _1884 : _8856;
    assign _8861 = _2913 ? _8860 : _8858;
    assign _8863 = _3800 ? _3605 : _8861;
    assign _2774 = _2768 == _1784;
    assign _2771 = _2687 == _2768;
    assign _2762 = _2651[15:2];
    assign _2763 = { _3605,
                     _2762 };
    assign _2759 = _2651[15:1];
    assign _2760 = { _1655,
                     _2759 };
    assign _2764 = _2760 + _2763;
    assign _2756 = _2651[15:1];
    assign _2757 = { _1655,
                     _2756 };
    assign _2754 = _2059 & _2630;
    assign _2765 = _2754 ? _2764 : _2757;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2768 <= _1784;
        else
            _2768 <= _2765;
    end
    assign _2769 = g_ph_0 == _2768;
    assign _2753 = ~ _2752;
    assign _2770 = _2753 & _2769;
    assign _2772 = _2746 ? _2771 : _2770;
    assign _2775 = _2640 ? _2774 : _2772;
    assign _8810 = ~ _2726;
    assign _8808 = ~ _5106;
    assign _8806 = ~ _2604;
    assign _8807 = _2630 & _8806;
    assign _8809 = _8807 & _8808;
    assign _8811 = _8809 & _8810;
    assign _8804 = ~ _6388;
    assign _8805 = g_hunt_0 & _8804;
    assign _8812 = _8805 & _8811;
    assign _8813 = _2825 ? _8812 : _8803;
    assign _5124 = _5117 == _5123;
    assign _5125 = ~ _5124;
    assign _2822 = _2814[4:2];
    assign _8783 = g_run_0 + _4032;
    assign _8784 = _5117 ? _8783 : _1663;
    assign _8779 = g_run_0 + _4032;
    assign _8775 = _5117 == g_last;
    assign _8773 = g_run_0 == _1663;
    assign _8774 = ~ _8773;
    assign _8776 = _8774 & _8775;
    assign _8780 = _8776 ? _8779 : _4032;
    assign _8771 = _2815 == _1884;
    assign _8785 = _8771 ? _8784 : _8780;
    assign _8786 = _5126 ? _8769 : _8785;
    assign _8765 = g_run_0 + _4032;
    assign _8766 = _6930 ? _8765 : _1663;
    assign _8761 = g_run_0 + _4032;
    assign _8757 = _6930 == g_last;
    assign _8755 = g_run_0 == _1663;
    assign _8756 = ~ _8755;
    assign _8758 = _8756 & _8757;
    assign _8762 = _8758 ? _8761 : _4032;
    assign _8753 = _2815 == _1884;
    assign _8767 = _8753 ? _8766 : _8762;
    assign _8768 = _2921 ? _8767 : g_run_0;
    assign _2901 = ~ _2059;
    assign _8738 = ~ _2107;
    assign _2114 = f_pkt_tx_req1 | _2113;
    assign _2008 = ~ _2007;
    assign _8339 = _2007 ? _3999 : _2002;
    assign _5010 = ~ _4980;
    assign _2450 = f_strobes[7:7];
    assign _2449 = f_strobes[6:6];
    assign _2448 = f_strobes[5:5];
    assign _2447 = f_strobes[4:4];
    assign _2446 = f_strobes[3:3];
    assign _2445 = f_strobes[2:2];
    assign _2444 = f_strobes[1:1];
    assign _3832 = ~ _2912;
    assign _3825 = _2913 & _3824;
    assign _7134 = _3825 ? _2921 : g_ck_slot;
    assign _6931 = _2921 ? _6930 : _6902;
    assign _6932 = _2913 ? _6931 : _6902;
    assign _242 = _6932;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6902 <= _1655;
        else
            _6902 <= _242;
    end
    assign _7121 = ~ _6930;
    assign _7119 = ~ f_lane1_out;
    assign _7120 = _6930 ? f_lane1_out : _7119;
    assign _6935 = _5126 ? _6934 : _5117;
    assign _6933 = _2921 ? _6930 : g_last;
    assign _6934 = _2913 ? _6933 : g_last;
    assign _6936 = _2811 ? _6935 : _6934;
    assign _6938 = _2878 ? _3999 : _6936;
    assign _243 = _6938;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_last <= vdd;
        else
            g_last <= _243;
    end
    assign _5122 = ~ g_last;
    assign _5119 = _2815 == _1883;
    assign _5123 = _5119 ? _5122 : gnd;
    assign _6927 = _6919[7:7];
    assign _6926 = _6919[6:6];
    assign _6925 = _6919[5:5];
    assign _6924 = _6919[4:4];
    assign _6923 = _6919[3:3];
    assign _6922 = _6919[2:2];
    assign _6921 = _6919[1:1];
    assign _6917 = _6909[7:7];
    assign _6916 = _6909[6:6];
    assign _6915 = _6909[5:5];
    assign _6914 = _6909[4:4];
    assign _6913 = _6909[3:3];
    assign _6912 = _6909[2:2];
    assign _6911 = _6909[1:1];
    assign _6910 = _6909[0:0];
    assign _6918 = { _6910,
                     _6911,
                     _6912,
                     _6913,
                     _6914,
                     _6915,
                     _6916,
                     _6917 };
    assign _6919 = _6903 ? _6909 : _6918;
    assign _6920 = _6919[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6928 = _6920;
        1:
            _6928 = _6921;
        2:
            _6928 = _6922;
        3:
            _6928 = _6923;
        4:
            _6928 = _6924;
        5:
            _6928 = _6925;
        6:
            _6928 = _6926;
        default:
            _6928 = _6927;
        endcase
    end
    assign _6428 = _2058[7:7];
    assign _6949 = _413[1:1];
    assign _6950 = ~ _6949;
    assign _6945 = _1950[4:0];
    assign _6947 = _6945 == _3463;
    assign _6942 = _1950[5:5];
    assign _6944 = _6942 == _3999;
    assign _6948 = _6944 & _6947;
    assign _6951 = _6948 & _6950;
    assign _6952 = _6951 ? _1867 : _6941;
    assign _6953 = _5250 ? _6952 : _6941;
    assign _244 = _6953;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6941 <= _1892;
        else
            _6941 <= _244;
    end
    assign _6964 = _413[1:1];
    assign _6965 = ~ _6964;
    assign _6960 = _1950[4:0];
    assign _6962 = _6960 == _3469;
    assign _6957 = _1950[5:5];
    assign _6959 = _6957 == _3999;
    assign _6963 = _6959 & _6962;
    assign _6966 = _6963 & _6965;
    assign _6967 = _6966 ? _1867 : _6956;
    assign _6968 = _5250 ? _6967 : _6956;
    assign _245 = _6968;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6956 <= _1892;
        else
            _6956 <= _245;
    end
    assign _6979 = _413[1:1];
    assign _6980 = ~ _6979;
    assign _6975 = _1950[4:0];
    assign _6977 = _6975 == _3475;
    assign _6972 = _1950[5:5];
    assign _6974 = _6972 == _3999;
    assign _6978 = _6974 & _6977;
    assign _6981 = _6978 & _6980;
    assign _6982 = _6981 ? _1867 : _6971;
    assign _6983 = _5250 ? _6982 : _6971;
    assign _246 = _6983;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6971 <= _1892;
        else
            _6971 <= _246;
    end
    assign _6994 = _413[1:1];
    assign _6995 = ~ _6994;
    assign _6990 = _1950[4:0];
    assign _6992 = _6990 == _3481;
    assign _6987 = _1950[5:5];
    assign _6989 = _6987 == _3999;
    assign _6993 = _6989 & _6992;
    assign _6996 = _6993 & _6995;
    assign _6997 = _6996 ? _1867 : _6986;
    assign _6998 = _5250 ? _6997 : _6986;
    assign _247 = _6998;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6986 <= _1892;
        else
            _6986 <= _247;
    end
    assign _7106 = { _6986,
                     _6971,
                     _6956,
                     _6941 };
    assign _7099 = g_crc[30:0];
    assign _7101 = { _7099,
                     _1655 };
    assign _7092 = g_crc[31:31];
    assign _7093 = _5117 ^ _7092;
    assign _7095 = _7093 ? _7068 : _1856;
    assign _7089 = g_crc[30:0];
    assign _7091 = { _7089,
                     _1655 };
    assign _7096 = _7091 ^ _7095;
    assign _7081 = g_cnt_0[5:0];
    assign _7086 = _7081 < _7085;
    assign _7087 = ~ _7086;
    assign _7076 = g_cnt_0[15:6];
    assign _7078 = _7076 == _1667;
    assign _7079 = ~ _7078;
    assign _7075 = ~ _6363;
    assign _7080 = _7075 | _7079;
    assign _7088 = _7080 | _7087;
    assign _7097 = _7088 ? _7096 : _7074;
    assign _7098 = _2852 ? _7097 : _7074;
    assign _7102 = _6423 ? _7101 : _7098;
    assign _7103 = _2825 ? _7102 : _7074;
    assign _7104 = _5126 ? _7074 : _7103;
    assign _7009 = _413[1:1];
    assign _7010 = ~ _7009;
    assign _7005 = _1950[4:0];
    assign _7007 = _7005 == _3439;
    assign _7002 = _1950[5:5];
    assign _7004 = _7002 == _3999;
    assign _7008 = _7004 & _7007;
    assign _7011 = _7008 & _7010;
    assign _7012 = _7011 ? _1867 : _7001;
    assign _7013 = _5250 ? _7012 : _7001;
    assign _248 = _7013;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7001 <= _1892;
        else
            _7001 <= _248;
    end
    assign _7024 = _413[1:1];
    assign _7025 = ~ _7024;
    assign _7020 = _1950[4:0];
    assign _7022 = _7020 == _3445;
    assign _7017 = _1950[5:5];
    assign _7019 = _7017 == _3999;
    assign _7023 = _7019 & _7022;
    assign _7026 = _7023 & _7025;
    assign _7027 = _7026 ? _1867 : _7016;
    assign _7028 = _5250 ? _7027 : _7016;
    assign _249 = _7028;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7016 <= _1892;
        else
            _7016 <= _249;
    end
    assign _7039 = _413[1:1];
    assign _7040 = ~ _7039;
    assign _7035 = _1950[4:0];
    assign _7037 = _7035 == _3451;
    assign _7032 = _1950[5:5];
    assign _7034 = _7032 == _3999;
    assign _7038 = _7034 & _7037;
    assign _7041 = _7038 & _7040;
    assign _7042 = _7041 ? _1867 : _7031;
    assign _7043 = _5250 ? _7042 : _7031;
    assign _250 = _7043;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7031 <= _1892;
        else
            _7031 <= _250;
    end
    assign _7054 = _413[1:1];
    assign _7055 = ~ _7054;
    assign _7050 = _1950[4:0];
    assign _7052 = _7050 == _3457;
    assign _7047 = _1950[5:5];
    assign _7049 = _7047 == _3999;
    assign _7053 = _7049 & _7052;
    assign _7056 = _7053 & _7055;
    assign _7057 = _7056 ? _1867 : _7046;
    assign _7058 = _5250 ? _7057 : _7046;
    assign _251 = _7058;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7046 <= _1892;
        else
            _7046 <= _251;
    end
    assign _7068 = { _7046,
                     _7031,
                     _7016,
                     _7001 };
    assign _7065 = g_crc[31:31];
    assign _7066 = _6930 ^ _7065;
    assign _7069 = _7066 ? _7068 : _1856;
    assign _7062 = g_crc[30:0];
    assign _7064 = { _7062,
                     _1655 };
    assign _7070 = _7064 ^ _7069;
    assign _7059 = g_crc[30:0];
    assign _7061 = { _7059,
                     _1655 };
    assign _7071 = g_data_left_0 ? _7070 : _7061;
    assign _7072 = _2824 ? g_crc : _7071;
    assign _7073 = _2921 ? _7072 : g_crc;
    assign _7074 = _2913 ? _7073 : g_crc;
    assign _7105 = _2811 ? _7104 : _7074;
    assign _7107 = _2878 ? _7106 : _7105;
    assign _7109 = _3818 ? _1856 : _7107;
    assign _252 = _7109;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc <= _1856;
        else
            g_crc <= _252;
    end
    assign _6427 = g_crc[31:31];
    assign _6429 = _6427 ^ _6428;
    assign _6929 = g_data_left_0 ? _6928 : _6429;
    assign _6930 = _2824 ? _5123 : _6929;
    always @* begin
        case (_2628)
        0:
            _7122 = _6930;
        1:
            _7122 = _7120;
        2:
            _7122 = _7121;
        default:
            _7122 = _6930;
        endcase
    end
    assign _7123 = _2921 ? _7122 : _3999;
    assign _7124 = _2913 ? _7123 : f_lane1_out;
    assign _2807 = f_strobes[7:7];
    assign _2806 = f_strobes[6:6];
    assign _2805 = f_strobes[5:5];
    assign _2804 = f_strobes[4:4];
    assign _2803 = f_strobes[3:3];
    assign _2802 = f_strobes[2:2];
    assign _2801 = f_strobes[1:1];
    assign _2800 = f_strobes[0:0];
    assign _2799 = _2601[6:4];
    always @* begin
        case (_2799)
        0:
            f_samp1 = _2800;
        1:
            f_samp1 = _2801;
        2:
            f_samp1 = _2802;
        3:
            f_samp1 = _2803;
        4:
            f_samp1 = _2804;
        5:
            f_samp1 = _2805;
        6:
            f_samp1 = _2806;
        default:
            f_samp1 = _2807;
        endcase
    end
    assign _2796 = ~ _2790;
    assign _2797 = _2793 & _2796;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2793 <= _1655;
        else
            _2793 <= _2790;
    end
    assign _2794 = ~ _2793;
    assign _2786 = _542[7:7];
    assign _2785 = _542[6:6];
    assign _2784 = _542[5:5];
    assign _2783 = _542[4:4];
    assign _2782 = _542[3:3];
    assign _2781 = _542[2:2];
    assign _2780 = _542[1:1];
    assign _2779 = _542[0:0];
    assign _2778 = _2607[2:0];
    always @* begin
        case (_2778)
        0:
            _2787 = _2779;
        1:
            _2787 = _2780;
        2:
            _2787 = _2781;
        3:
            _2787 = _2782;
        4:
            _2787 = _2783;
        5:
            _2787 = _2784;
        6:
            _2787 = _2785;
        default:
            _2787 = _2786;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2790 <= _1655;
        else
            _2790 <= _2787;
    end
    assign _2795 = _2790 & _2794;
    assign _2777 = _2058[2:2];
    assign _2798 = _2777 ? _2797 : _2795;
    assign _2809 = _2603 ? f_samp1 : _2798;
    assign _2908 = g_ph_0 == _1784;
    assign _2905 = ~ _2752;
    assign _2904 = ~ _2746;
    assign _2906 = _2904 & _2905;
    assign _2909 = _2906 & _2908;
    assign _2910 = _2640 ? vdd : _2909;
    assign _2903 = ~ _2636;
    assign _2911 = _2903 & _2910;
    assign _2912 = _2604 ? _2809 : _2911;
    assign _7116 = ~ _2912;
    assign _7113 = _2628 == _1884;
    assign _7110 = ~ _2059;
    assign _7111 = _2069 & _7110;
    assign _7114 = _7111 & _7113;
    assign _7115 = _7114 & _2810;
    assign _7117 = _7115 & _7116;
    assign _7125 = _7117 ? _6902 : _7124;
    assign _7127 = _3800 ? _3999 : _7125;
    assign _7129 = _2892 ? _3999 : _7127;
    assign _7131 = _2878 ? _3999 : _7129;
    assign _7133 = _3818 ? _3999 : _7131;
    assign _253 = _7133;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _253;
    end
    assign _3798 = _2620 == f_lane1_out;
    assign _3799 = ~ _3798;
    assign _3794 = _2628 == _1884;
    assign _3795 = ~ _3794;
    assign _3791 = ~ _2598;
    assign _3789 = _2058[6:6];
    assign _3787 = ~ _2059;
    assign _3788 = _2069 & _3787;
    assign _3790 = _3788 & _3789;
    assign _3792 = _3790 & _3791;
    assign _3796 = _3792 & _3795;
    assign _3797 = _3796 & _2810;
    assign _3800 = _3797 & _3799;
    assign _3801 = _3800 | _2892;
    assign _3802 = _3801 | _2878;
    assign _3819 = _3802 | _3818;
    assign _7136 = _3819 ? _1655 : _7134;
    assign _254 = _7136;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ck_slot <= _1655;
        else
            g_ck_slot <= _254;
    end
    assign _3823 = ~ _2598;
    assign _3821 = _2601[0:0];
    assign _3820 = ~ _2059;
    assign _3822 = _3820 & _3821;
    assign _3824 = _3822 & _3823;
    assign _3826 = _3824 & _2069;
    assign _3830 = _3826 & g_ck_slot;
    assign _3831 = _3830 & _2810;
    assign f_strobe1 = _3831 & _3832;
    assign _3886 = ~ _2555;
    assign _2414 = _2408 == _1784;
    assign _2411 = _2327 == _2408;
    assign _2402 = _2288[15:2];
    assign _2403 = { _3605,
                     _2402 };
    assign _2399 = _2288[15:1];
    assign _2400 = { _1655,
                     _2399 };
    assign _2404 = _2400 + _2403;
    assign _2396 = _2288[15:1];
    assign _2397 = { _1655,
                     _2396 };
    assign _2394 = _1987 & _2267;
    assign _2405 = _2394 ? _2404 : _2397;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2408 <= _1784;
        else
            _2408 <= _2405;
    end
    assign _2409 = g_ph == _2408;
    assign _2393 = ~ _2392;
    assign _2410 = _2393 & _2409;
    assign _2412 = _2386 ? _2411 : _2410;
    assign _2415 = _2277 ? _2414 : _2412;
    assign _2274 = ~ _2273;
    assign _2416 = _2274 & _2415;
    assign _2453 = _2241 ? _2452 : _2416;
    assign _3879 = _2556 & _3878;
    assign _7137 = _3879 ? _2564 : g_ck_slot_0;
    assign _3855 = _3854 | _2535;
    assign _3856 = _3855 | _2521;
    assign _3873 = _3856 | _3872;
    assign _7139 = _3873 ? _1655 : _7137;
    assign _255 = _7139;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ck_slot_0 <= _1655;
        else
            g_ck_slot_0 <= _255;
    end
    assign _3877 = ~ _2235;
    assign _3875 = _2238[0:0];
    assign _3874 = ~ _1987;
    assign _3876 = _3874 & _3875;
    assign _3878 = _3876 & _3877;
    assign _3880 = _3878 & _1997;
    assign _3884 = _3880 & g_ck_slot_0;
    assign _3885 = _3884 & _2453;
    assign f_strobe0 = _3885 & _3886;
    assign _7140 = f_strobe0 | f_strobe1;
    assign _256 = _7140;
    assign _7194 = f_strobes[6:0];
    assign _7195 = { _7194,
                     _256 };
    assign _7188 = f_lane_cmd == _5222;
    assign _7183 = _973[3:3];
    assign _7184 = _7183 ^ f_slot;
    assign _7185 = _524 & _7184;
    assign _7186 = ~ _7185;
    assign _7189 = _7186 & _7188;
    assign _7190 = _7189 & _2059;
    assign _7191 = _7190 & _2602;
    assign _7179 = f_lane_cmd == _4032;
    assign _7174 = _973[2:2];
    assign _7175 = _7174 ^ f_slot;
    assign _7176 = _524 & _7175;
    assign _7177 = ~ _7176;
    assign _7180 = _7177 & _7179;
    assign _7181 = _7180 & _1987;
    assign _7182 = _7181 & _2239;
    assign _7192 = _7182 | _7191;
    assign _7165 = _973[3:3];
    assign _7166 = _7165 ^ f_slot;
    assign _7167 = _524 & _7166;
    assign _7168 = ~ _7167;
    assign _7169 = ~ _7168;
    assign _7170 = _3699 | _7169;
    assign _7171 = _3698 & _7170;
    assign _7162 = f_lane_cmd == _3963;
    assign _7157 = _973[3:3];
    assign _7158 = _7157 ^ f_slot;
    assign _7159 = _524 & _7158;
    assign _7160 = ~ _7159;
    assign _7163 = _7160 & _7162;
    assign _7164 = _7163 | _3694;
    assign _7172 = _7164 | _7171;
    assign _7149 = _973[2:2];
    assign _7150 = _7149 ^ f_slot;
    assign _7151 = _524 & _7150;
    assign _7152 = ~ _7151;
    assign _7153 = ~ _7152;
    assign _7154 = _3699 | _7153;
    assign _7155 = _3698 & _7154;
    assign _7146 = f_lane_cmd == _3963;
    assign _7141 = _973[2:2];
    assign _7142 = _7141 ^ f_slot;
    assign _7143 = _524 & _7142;
    assign _7144 = ~ _7143;
    assign _7147 = _7144 & _7146;
    assign _7148 = _7147 | _3694;
    assign _7156 = _7148 | _7155;
    assign _7173 = _7156 | _7172;
    assign _7193 = _7173 | _7192;
    assign _257 = _7193;
    assign _7197 = _257 ? _1892 : _7195;
    assign _258 = _7197;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_strobes <= _1892;
        else
            f_strobes <= _258;
    end
    assign _2443 = f_strobes[0:0];
    assign _2439 = _2238[6:4];
    always @* begin
        case (_2439)
        0:
            f_samp0 = _2443;
        1:
            f_samp0 = _2444;
        2:
            f_samp0 = _2445;
        3:
            f_samp0 = _2446;
        4:
            f_samp0 = _2447;
        5:
            f_samp0 = _2448;
        6:
            f_samp0 = _2449;
        default:
            f_samp0 = _2450;
        endcase
    end
    assign _2436 = ~ _2430;
    assign _2437 = _2433 & _2436;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2433 <= _1655;
        else
            _2433 <= _2430;
    end
    assign _2434 = ~ _2433;
    assign _2426 = _542[7:7];
    assign _2425 = _542[6:6];
    assign _2424 = _542[5:5];
    assign _2423 = _542[4:4];
    assign _2422 = _542[3:3];
    assign _2421 = _542[2:2];
    assign _2420 = _542[1:1];
    assign _2419 = _542[0:0];
    assign _2418 = _2244[2:0];
    always @* begin
        case (_2418)
        0:
            _2427 = _2419;
        1:
            _2427 = _2420;
        2:
            _2427 = _2421;
        3:
            _2427 = _2422;
        4:
            _2427 = _2423;
        5:
            _2427 = _2424;
        6:
            _2427 = _2425;
        default:
            _2427 = _2426;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2430 <= _1655;
        else
            _2430 <= _2427;
    end
    assign _2435 = _2430 & _2434;
    assign _2417 = _1986[2:2];
    assign _2438 = _2417 ? _2437 : _2435;
    assign _2452 = _2240 ? f_samp0 : _2438;
    assign _2551 = g_ph == _1784;
    assign _2548 = ~ _2392;
    assign _2547 = ~ _2386;
    assign _2549 = _2547 & _2548;
    assign _2552 = _2549 & _2551;
    assign _2553 = _2277 ? vdd : _2552;
    assign _8250 = ~ _2366;
    assign _8248 = ~ _5065;
    assign _8246 = ~ _2241;
    assign _8247 = _2267 & _8246;
    assign _8249 = _8247 & _8248;
    assign _8251 = _8249 & _8250;
    assign _8244 = ~ _6502;
    assign _8245 = g_hunt & _8244;
    assign _8252 = _8245 & _8251;
    assign _8253 = _2468 ? _8252 : _8243;
    assign _5083 = _5076 == _5082;
    assign _5084 = ~ _5083;
    assign _2465 = _2457[4:2];
    assign _8223 = g_run + _4032;
    assign _8224 = _5076 ? _8223 : _1663;
    assign _8219 = g_run + _4032;
    assign _8215 = _5076 == g_last_0;
    assign _8213 = g_run == _1663;
    assign _8214 = ~ _8213;
    assign _8216 = _8214 & _8215;
    assign _8220 = _8216 ? _8219 : _4032;
    assign _8211 = _2458 == _1884;
    assign _8225 = _8211 ? _8224 : _8220;
    assign _8226 = _5085 ? _8209 : _8225;
    assign _8205 = g_run + _4032;
    assign _8206 = _6873 ? _8205 : _1663;
    assign _8201 = g_run + _4032;
    assign _7200 = _5085 ? _7199 : _5076;
    assign _7198 = _2564 ? _6873 : g_last_0;
    assign _7199 = _2556 ? _7198 : g_last_0;
    assign _7201 = _2454 ? _7200 : _7199;
    assign _7203 = _2521 ? _3999 : _7201;
    assign _259 = _7203;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_last_0 <= vdd;
        else
            g_last_0 <= _259;
    end
    assign _5081 = ~ g_last_0;
    assign _5078 = _2458 == _1883;
    assign _5082 = _5078 ? _5081 : gnd;
    assign _6870 = _6862[7:7];
    assign _6869 = _6862[6:6];
    assign _6868 = _6862[5:5];
    assign _6867 = _6862[4:4];
    assign _6866 = _6862[3:3];
    assign _6865 = _6862[2:2];
    assign _6864 = _6862[1:1];
    assign _6860 = _6852[7:7];
    assign _6859 = _6852[6:6];
    assign _6858 = _6852[5:5];
    assign _6857 = _6852[4:4];
    assign _6856 = _6852[3:3];
    assign _6855 = _6852[2:2];
    assign _6854 = _6852[1:1];
    assign _7235 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7237 = _7234 ? _1655 : _7235;
    assign _7239 = _7227 ? _1655 : _7237;
    assign _260 = _7239;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2007 <= _1655;
        else
            _2007 <= _260;
    end
    assign _7243 = _2007 ? _3361 : _7242;
    assign _261 = _7243;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7242 <= _1892;
        else
            _7242 <= _261;
    end
    assign _262 = _7242;
    assign _6121 = _5933 == _3577;
    assign _6122 = _5930 & _6121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6123 <= _6129;
        else
            if (_6122)
                _6123 <= _5923;
    end
    assign _6115 = _5933 == _3571;
    assign _6116 = _5930 & _6115;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6117 <= _6129;
        else
            if (_6116)
                _6117 <= _5923;
    end
    assign _6109 = _5933 == _3565;
    assign _6110 = _5930 & _6109;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6111 <= _6129;
        else
            if (_6110)
                _6111 <= _5923;
    end
    assign _6103 = _5933 == _3559;
    assign _6104 = _5930 & _6103;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6105 <= _6129;
        else
            if (_6104)
                _6105 <= _5923;
    end
    assign _6097 = _5933 == _3553;
    assign _6098 = _5930 & _6097;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6099 <= _6129;
        else
            if (_6098)
                _6099 <= _5923;
    end
    assign _6091 = _5933 == _3547;
    assign _6092 = _5930 & _6091;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6093 <= _6129;
        else
            if (_6092)
                _6093 <= _5923;
    end
    assign _6085 = _5933 == _3541;
    assign _6086 = _5930 & _6085;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6087 <= _6129;
        else
            if (_6086)
                _6087 <= _5923;
    end
    assign _6079 = _5933 == _3535;
    assign _6080 = _5930 & _6079;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6081 <= _6129;
        else
            if (_6080)
                _6081 <= _5923;
    end
    assign _6073 = _5933 == _3529;
    assign _6074 = _5930 & _6073;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6075 <= _6129;
        else
            if (_6074)
                _6075 <= _5923;
    end
    assign _6067 = _5933 == _3523;
    assign _6068 = _5930 & _6067;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6069 <= _6129;
        else
            if (_6068)
                _6069 <= _5923;
    end
    assign _6061 = _5933 == _3517;
    assign _6062 = _5930 & _6061;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6063 <= _6129;
        else
            if (_6062)
                _6063 <= _5923;
    end
    assign _6055 = _5933 == _3511;
    assign _6056 = _5930 & _6055;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6057 <= _6129;
        else
            if (_6056)
                _6057 <= _5923;
    end
    assign _6049 = _5933 == _3505;
    assign _6050 = _5930 & _6049;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6051 <= _6129;
        else
            if (_6050)
                _6051 <= _5923;
    end
    assign _6043 = _5933 == _3499;
    assign _6044 = _5930 & _6043;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6045 <= _6129;
        else
            if (_6044)
                _6045 <= _5923;
    end
    assign _6037 = _5933 == _3493;
    assign _6038 = _5930 & _6037;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6039 <= _6129;
        else
            if (_6038)
                _6039 <= _5923;
    end
    assign _6031 = _5933 == _3487;
    assign _6032 = _5930 & _6031;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6033 <= _6129;
        else
            if (_6032)
                _6033 <= _5923;
    end
    assign _6025 = _5933 == _3481;
    assign _6026 = _5930 & _6025;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6027 <= _6129;
        else
            if (_6026)
                _6027 <= _5923;
    end
    assign _6019 = _5933 == _3475;
    assign _6020 = _5930 & _6019;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6021 <= _6129;
        else
            if (_6020)
                _6021 <= _5923;
    end
    assign _6013 = _5933 == _3469;
    assign _6014 = _5930 & _6013;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6015 <= _6129;
        else
            if (_6014)
                _6015 <= _5923;
    end
    assign _6007 = _5933 == _3463;
    assign _6008 = _5930 & _6007;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6009 <= _6129;
        else
            if (_6008)
                _6009 <= _5923;
    end
    assign _6001 = _5933 == _3457;
    assign _6002 = _5930 & _6001;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6003 <= _6129;
        else
            if (_6002)
                _6003 <= _5923;
    end
    assign _5995 = _5933 == _3451;
    assign _5996 = _5930 & _5995;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5997 <= _6129;
        else
            if (_5996)
                _5997 <= _5923;
    end
    assign _5989 = _5933 == _3445;
    assign _5990 = _5930 & _5989;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5991 <= _6129;
        else
            if (_5990)
                _5991 <= _5923;
    end
    assign _5983 = _5933 == _3439;
    assign _5984 = _5930 & _5983;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5985 <= _6129;
        else
            if (_5984)
                _5985 <= _5923;
    end
    assign _5977 = _5933 == _3433;
    assign _5978 = _5930 & _5977;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5979 <= _6129;
        else
            if (_5978)
                _5979 <= _5923;
    end
    assign _5971 = _5933 == _3427;
    assign _5972 = _5930 & _5971;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5973 <= _6129;
        else
            if (_5972)
                _5973 <= _5923;
    end
    assign _5965 = _5933 == _3421;
    assign _5966 = _5930 & _5965;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5967 <= _6129;
        else
            if (_5966)
                _5967 <= _5923;
    end
    assign _5959 = _5933 == _3415;
    assign _5960 = _5930 & _5959;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5961 <= _6129;
        else
            if (_5960)
                _5961 <= _5923;
    end
    assign _5953 = _5933 == _3409;
    assign _5954 = _5930 & _5953;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5955 <= _6129;
        else
            if (_5954)
                _5955 <= _5923;
    end
    assign _5947 = _5933 == _3403;
    assign _5948 = _5930 & _5947;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5949 <= _6129;
        else
            if (_5948)
                _5949 <= _5923;
    end
    assign _5941 = _5933 == _3397;
    assign _5942 = _5930 & _5941;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5943 <= _6129;
        else
            if (_5942)
                _5943 <= _5923;
    end
    assign _7245 = _5933 + _3397;
    assign _7246 = _5930 ? _7245 : _5933;
    assign _263 = _7246;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5933 <= _3391;
        else
            _5933 <= _263;
    end
    assign _5935 = _5933 == _3391;
    assign _5936 = _5930 & _5935;
    assign _7254 = _7253 ? g_byte : _7251;
    assign _7252 = _7248 ? g_byte : _7251;
    assign _7255 = _4801 ? _7254 : _7252;
    assign _264 = _7255;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7251 <= _1892;
        else
            _7251 <= _264;
    end
    assign _7457 = g_byte[7:1];
    assign _7458 = { _5117,
                     _7457 };
    assign _7455 = g_byte[6:0];
    assign _7456 = { _7455,
                     _5117 };
    assign _6903 = _2058[5:5];
    assign _7459 = _6903 ? _7458 : _7456;
    assign _7460 = _2865 ? _7459 : _7454;
    assign _7461 = _2852 ? _7460 : _7454;
    assign _7462 = _2825 ? _7461 : _7454;
    assign _7463 = _5126 ? _7454 : _7462;
    assign _3360 = _481[127:120];
    assign _3359 = _481[119:112];
    assign _3358 = _481[111:104];
    assign _3357 = _481[103:96];
    assign _3356 = _481[95:88];
    assign _3355 = _481[87:80];
    assign _3354 = _481[79:72];
    assign _3353 = _481[71:64];
    assign _3352 = _481[63:56];
    assign _3351 = _481[55:48];
    assign _3350 = _481[47:40];
    assign _3349 = _481[39:32];
    assign _3348 = _481[31:24];
    assign _3347 = _481[23:16];
    assign _3346 = _481[15:8];
    assign _3345 = _481[7:0];
    assign _2178 = f_pkt_addr0[11:0];
    assign _7256 = f_pkt_addr0[11:0];
    assign _7257 = f_pkt_acc0 ? _7256 : f_pkt_wa0;
    assign _265 = _7257;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wa0 <= _1899;
        else
            f_pkt_wa0 <= _265;
    end
    assign _2179 = f_pkt_tx_req0 ? _2178 : f_pkt_wa0;
    assign _2172 = f_pkt_addr1[11:0];
    assign _7258 = f_pkt_addr1[11:0];
    assign _7259 = f_pkt_acc1 ? _7258 : f_pkt_wa1;
    assign _266 = _7259;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wa1 <= _1899;
        else
            f_pkt_wa1 <= _266;
    end
    assign _2173 = f_pkt_tx_req1 ? _2172 : f_pkt_wa1;
    assign _7260 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _267 = _7260;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_wa <= _1899;
        else
            f_tb_wa <= _267;
    end
    assign _2167 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3017 = ~ f_sweeping;
    assign _7285 = 12'b000000000001;
    assign _7286 = _7270 + _7285;
    assign _7287 = _7284 ? _7286 : _7275;
    assign _7288 = _5144 ? _7287 : _7275;
    assign _7274 = _7272 + _7285;
    assign _7275 = _7267 ? _7274 : _7270;
    assign _7289 = _5139 ? _7288 : _7275;
    assign _268 = _7289;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7270 <= _1899;
        else
            _7270 <= _268;
    end
    assign _7293 = _7284 ? _7270 : _7292;
    assign _7294 = _5144 ? _7293 : _7292;
    assign _7271 = _1950[11:8];
    assign _7272 = { _7271,
                     _1867 };
    assign _7290 = _1950[11:0];
    assign _7291 = _2996 ? _7290 : _3009;
    assign _7292 = _7267 ? _7272 : _7291;
    assign _7295 = _5139 ? _7294 : _7292;
    assign _269 = _7295;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3009 <= _1899;
        else
            _3009 <= _269;
    end
    assign _3010 = { gnd,
                     _3009 };
    assign _3011 = _3010 < _2037;
    assign _3012 = _3006 & _3011;
    assign _7301 = _7284 ? _1655 : _7299;
    assign _7302 = _5144 ? _7301 : _7299;
    assign _7297 = _2996 ? _3999 : _3006;
    assign _7299 = _7267 ? _1655 : _7297;
    assign _7303 = _5139 ? _7302 : _7299;
    assign _270 = _7303;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3006 <= _1655;
        else
            _3006 <= _270;
    end
    assign _7304 = _3018 ? _3006 : _3045;
    assign _271 = _7304;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3045 <= _1655;
        else
            _3045 <= _271;
    end
    assign _7305 = ~ _3045;
    assign _7306 = f_pkt_gh & _7305;
    assign _272 = _7306;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3338 <= _1655;
        else
            _3338 <= _272;
    end
    assign _3037 = ~ f_tb_rv;
    assign _3035 = ~ f_tb_wv;
    assign _3036 = _2986 & _3035;
    assign _3038 = _3036 & _3037;
    assign f_pkt_gh = _3038 & f_pkt_host_v;
    assign _7309 = f_pkt_gh ? _1655 : f_pkt_host_v;
    assign _7311 = _3018 ? _3999 : _7309;
    assign _7313 = f_spec_we ? _1655 : _7311;
    assign _273 = _7313;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_host_v <= _1655;
        else
            f_pkt_host_v <= _273;
    end
    assign _7314 = f_pkt_host_v | _3338;
    assign _274 = _7314;
    assign _3013 = _274 | _3012;
    assign _3014 = _3003 & _3013;
    assign _3015 = ~ _3014;
    assign _7318 = _1843 ? _1655 : _7316;
    assign _7319 = _5144 ? _7318 : _7316;
    assign _7316 = _7267 ? _3999 : _7282;
    assign _7320 = _5139 ? _7319 : _7316;
    assign _275 = _7320;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7282 <= _1655;
        else
            _7282 <= _275;
    end
    assign _7283 = ~ _7282;
    assign _7278 = _1851 == _4025;
    assign _7276 = _1843 & _1848;
    assign _7279 = _7276 & _7278;
    assign _7284 = _7279 & _7283;
    assign _7327 = _7284 ? _3999 : _7325;
    assign _7328 = _5144 ? _7327 : _7325;
    assign _2995 = _1851 == _4025;
    assign _2996 = _1850 & _2995;
    assign _7323 = _2996 ? _3999 : _1655;
    assign _7266 = _1851 == _4025;
    assign _7262 = _1841 == _1884;
    assign _7263 = _1838 & _7262;
    assign _7264 = _7263 & _1848;
    assign _7267 = _7264 & _7266;
    assign _7325 = _7267 ? _3999 : _7323;
    assign _7329 = _5139 ? _7328 : _7325;
    assign _276 = _7329;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3003 <= _1655;
        else
            _3003 <= _276;
    end
    assign _3016 = _3003 & _3015;
    assign _3018 = _3016 & _3017;
    assign _7330 = _3018 ? _3009 : _2125;
    assign _277 = _7330;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2125 <= _1899;
        else
            _2125 <= _277;
    end
    assign _3051 = ~ f_tb_wv;
    assign _3052 = _2986 & _3051;
    assign f_tb_rd = _3052 & f_tb_rv;
    assign _7332 = f_tb_rd ? _1655 : f_tb_rv;
    assign _7334 = _6754 ? _3999 : _7332;
    assign _6764 = f_stop_me | _468;
    assign _6765 = _2971 & _6764;
    assign _7336 = _6765 ? _1655 : _7334;
    assign _7337 = _5428 ? _2951 : _7336;
    assign _278 = _7337;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_rv <= _1655;
        else
            f_tb_rv <= _278;
    end
    assign _7441 = f_tb_wr ? _1655 : f_tb_wv;
    assign _2105 = f_pkt_addr1 < _2037;
    assign _2106 = ~ _2105;
    assign _2100 = { gnd,
                     _2084 };
    assign _7345 = _413[1:1];
    assign _7346 = ~ _7345;
    assign _7341 = _1950[4:0];
    assign _7343 = _7341 == _3535;
    assign _7338 = _1950[5:5];
    assign _7340 = _7338 == _3999;
    assign _7344 = _7340 & _7343;
    assign _7347 = _7344 & _7346;
    assign _7348 = _7347 ? _1867 : _2097;
    assign _7349 = _5250 ? _7348 : _2097;
    assign _279 = _7349;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2097 <= _1892;
        else
            _2097 <= _279;
    end
    assign _7357 = _413[1:1];
    assign _7358 = ~ _7357;
    assign _7353 = _1950[4:0];
    assign _7355 = _7353 == _3541;
    assign _7350 = _1950[5:5];
    assign _7352 = _7350 == _3999;
    assign _7356 = _7352 & _7355;
    assign _7359 = _7356 & _7358;
    assign _7360 = _7359 ? _1867 : _2093;
    assign _7361 = _5250 ? _7360 : _2093;
    assign _280 = _7361;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2093 <= _1892;
        else
            _2093 <= _280;
    end
    assign _2094 = _2093[3:0];
    assign _2098 = { _2094,
                     _2097 };
    assign _2099 = { gnd,
                     _2098 };
    assign f_pkt_addr1 = _2099 + _2100;
    assign _2102 = f_pkt_addr1[12:12];
    assign _2103 = ~ _2102;
    assign _7369 = _413[1:1];
    assign _7370 = ~ _7369;
    assign _7365 = _1950[4:0];
    assign _7367 = _7365 == _3547;
    assign _7362 = _1950[5:5];
    assign _7364 = _7362 == _3999;
    assign _7368 = _7364 & _7367;
    assign _7371 = _7368 & _7370;
    assign _7372 = _7371 ? _1867 : _2088;
    assign _7373 = _5250 ? _7372 : _2088;
    assign _281 = _7373;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2088 <= _1892;
        else
            _2088 <= _281;
    end
    assign _2085 = _2054[3:0];
    assign _2089 = { _2085,
                     _2088 };
    assign _7392 = _2084 + _7285;
    assign _7389 = _2084 + _7285;
    assign _7387 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7390 = _7387 ? _7389 : _2084;
    assign _2109 = _2055 & _2059;
    assign _2113 = _2109 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2113;
    assign _7375 = f_pkt_wr1 ? _1655 : f_pkt_wv1;
    assign _7377 = f_pkt_acc1 ? _3999 : _7375;
    assign _7379 = f_spec_we ? _1655 : _7377;
    assign _282 = _7379;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wv1 <= _1655;
        else
            f_pkt_wv1 <= _282;
    end
    assign _2942 = ~ f_pkt_wv1;
    assign _2944 = _2942 | f_pkt_wr1;
    assign _2940 = _2055 & _2059;
    assign f_pkt_push1 = _2939 & _2940;
    assign _2945 = f_pkt_push1 & _2944;
    assign f_pkt_acc1 = _2945 & _2107;
    assign _7393 = f_pkt_acc1 ? _7392 : _7390;
    assign _7395 = _7386 ? _1899 : _7393;
    assign _283 = _7395;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2084 <= _1899;
        else
            _2084 <= _283;
    end
    assign _2090 = _2084 < _2089;
    assign _2104 = _2090 & _2103;
    assign _2107 = _2104 & _2106;
    assign _2080 = ~ _2079;
    assign _2075 = ~ _2074;
    assign _7421 = _7386 ? _3999 : _2064;
    assign _7423 = _7419 ? _1655 : _7421;
    assign _284 = _7423;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2064 <= _1655;
        else
            _2064 <= _284;
    end
    assign _2060 = ~ _2059;
    assign _2061 = _2055 & _2060;
    assign _2065 = _2061 & _2064;
    assign _2071 = _2065 & _2070;
    assign _2076 = _2071 & _2075;
    assign _2081 = _2076 & _2080;
    assign f_pkt_tx_req1 = _2081 & _2107;
    assign _2984 = f_pkt_tx_req1 | _2113;
    assign _2985 = ~ _2984;
    assign _2981 = f_pkt_tx_req0 | _2046;
    assign _2982 = ~ _2981;
    assign _2983 = _1979 & _2982;
    assign _2986 = _2983 & _2985;
    assign f_tb_wr = _2986 & f_tb_wv;
    assign _2980 = ~ f_tb_wv;
    assign _2988 = _2980 | f_tb_wr;
    assign _2157 = _2137 < _6571;
    assign _2158 = ~ _2157;
    assign _2153 = 4'b0110;
    assign _2154 = _2137 < _2153;
    assign _2155 = ~ _2154;
    assign _2150 = 4'b0111;
    assign _2151 = _2137 < _2150;
    assign _2152 = ~ _2151;
    assign _2147 = 4'b1000;
    assign _2148 = _2137 < _2147;
    assign _2149 = ~ _2148;
    assign _2144 = 4'b1001;
    assign _2145 = _2137 < _2144;
    assign _2146 = ~ _2145;
    assign _2141 = 4'b1010;
    assign _2142 = _2137 < _2141;
    assign _2143 = ~ _2142;
    assign _2138 = 4'b1011;
    assign _2137 = _2136[3:0];
    assign _2139 = _2137 < _2138;
    assign _2140 = ~ _2139;
    assign _2160 = { _2140,
                     _2143,
                     _2146,
                     _2149,
                     _2152,
                     _2155,
                     _2158,
                     _4008 };
    assign _2132 = 11'b00000000000;
    assign _7426 = f_tb_ptr[2:0];
    assign _7427 = { _7426,
                     f_rx_sr };
    assign _7424 = 11'b00000000001;
    assign _7425 = f_tb_ptr + _7424;
    assign _7428 = f_tb_addr ? _7427 : _7425;
    assign _7430 = f_tb_home ? _2132 : _7428;
    assign _5558 = f_w_rx_pin[1:0];
    assign _5560 = _5558 == _1884;
    assign f_tb_addr = _4949 & _5560;
    assign _5554 = f_w_rx_pin[1:0];
    assign _5556 = _5554 == _1883;
    assign f_tb_home = _4949 & _5556;
    assign _5562 = f_tb_home | f_tb_addr;
    assign _5563 = _5562 | f_tb_load;
    assign _5564 = _5563 | f_tb_store;
    assign _6754 = _5564 & _2971;
    assign _7431 = _6754 ? _7430 : f_tb_ptr;
    assign _5428 = f_start_ok & _2971;
    assign _7433 = _5428 ? _2132 : _7431;
    assign _285 = _7433;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_ptr <= _2132;
        else
            f_tb_ptr <= _285;
    end
    assign _2161 = f_tb_ptr & _2160;
    assign _2162 = { gnd,
                     _2161 };
    assign _7437 = ~ _496;
    assign _7435 = _1950 == _5279;
    assign _7436 = _3938 & _7435;
    assign _7438 = _7436 & _7437;
    assign _7439 = _7438 ? _1867 : _2128;
    assign _286 = _7439;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2128 <= _1892;
        else
            _2128 <= _286;
    end
    assign _2130 = { _2128,
                     _3952 };
    assign f_tb_addr_now = _2130 | _2162;
    assign _2976 = { gnd,
                     f_tb_addr_now };
    assign _2977 = _2976 < _2037;
    assign _2978 = ~ _2977;
    assign _2973 = _2136[4:4];
    assign _2974 = ~ _2973;
    assign _2968 = _973[4:4];
    assign _2969 = _2968 ^ f_slot;
    assign _2970 = _524 & _2969;
    assign _2971 = ~ _2970;
    assign _2972 = f_tb_store & _2971;
    assign _2975 = _2972 & _2974;
    assign _2979 = _2975 & _2978;
    assign f_tb_acc = _2979 & _2988;
    assign _7443 = f_tb_acc ? _3999 : _7441;
    assign _7445 = f_spec_we ? _1655 : _7443;
    assign _287 = _7445;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_tb_wv <= _1655;
        else
            f_tb_wv <= _287;
    end
    assign _2122 = f_tb_wv | f_tb_rv;
    assign _2168 = _2122 ? _2167 : _2125;
    assign _2174 = f_pkt_g1 ? _2173 : _2168;
    assign _2180 = f_pkt_g0 ? _2179 : _2174;
    assign _7446 = _2180[3:0];
    assign _288 = _7446;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3344 <= _3952;
        else
            _3344 <= _288;
    end
    always @* begin
        case (_3344)
        0:
            _3361 = _3345;
        1:
            _3361 = _3346;
        2:
            _3361 = _3347;
        3:
            _3361 = _3348;
        4:
            _3361 = _3349;
        5:
            _3361 = _3350;
        6:
            _3361 = _3351;
        7:
            _3361 = _3352;
        8:
            _3361 = _3353;
        9:
            _3361 = _3354;
        10:
            _3361 = _3355;
        11:
            _3361 = _3356;
        12:
            _3361 = _3357;
        13:
            _3361 = _3358;
        14:
            _3361 = _3359;
        default:
            _3361 = _3360;
        endcase
    end
    assign _7450 = _2079 ? _3361 : _7449;
    assign _289 = _7450;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7449 <= _1892;
        else
            _7449 <= _289;
    end
    assign _290 = _7449;
    assign _6904 = ~ _2059;
    assign _6905 = _2055 & _6904;
    assign _6906 = _6905 ? _290 : _6126;
    assign _6908 = _4998 ? _1890 : _6906;
    assign _6909 = _4986 ? _6908 : g_byte;
    assign _7451 = g_data_left_0 ? _6909 : g_byte;
    assign _7452 = _2824 ? g_byte : _7451;
    assign _7453 = _2921 ? _7452 : g_byte;
    assign _7454 = _2913 ? _7453 : g_byte;
    assign _7464 = _2811 ? _7463 : _7454;
    assign _291 = _7464;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_byte <= _1892;
        else
            g_byte <= _291;
    end
    assign _7635 = _4782 ? _7251 : g_byte;
    assign _7472 = _7471 ? f_eng_d : _7469;
    assign _7470 = _7466 ? f_eng_d : _7469;
    assign _7473 = _4860 ? _7472 : _7470;
    assign _7474 = _309 ? _7469 : _7473;
    assign _292 = _7474;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7469 <= _1892;
        else
            _7469 <= _292;
    end
    assign _5903 = f_rx_sr[0:0];
    assign _5905 = { _5903,
                     _1879 };
    assign _5901 = f_rx_sr[7:7];
    assign _5902 = { _1879,
                     _5901 };
    assign _5906 = f_rx_msb ? _5905 : _5902;
    assign _5896 = f_rx_sr[1:0];
    assign _5898 = { _5896,
                     _3306 };
    assign _5894 = f_rx_sr[7:6];
    assign _5895 = { _3306,
                     _5894 };
    assign _5899 = f_rx_msb ? _5898 : _5895;
    assign _5889 = f_rx_sr[2:0];
    assign _5891 = { _5889,
                     _3391 };
    assign _5887 = f_rx_sr[7:5];
    assign _5888 = { _3391,
                     _5887 };
    assign _5892 = f_rx_msb ? _5891 : _5888;
    assign _5882 = f_rx_sr[3:0];
    assign _5884 = { _5882,
                     _3952 };
    assign _5880 = f_rx_sr[7:4];
    assign _5881 = { _3952,
                     _5880 };
    assign _5885 = f_rx_msb ? _5884 : _5881;
    assign _5875 = f_rx_sr[4:0];
    assign _5877 = { _5875,
                     _1663 };
    assign _5873 = f_rx_sr[7:3];
    assign _5874 = { _1663,
                     _5873 };
    assign _5878 = f_rx_msb ? _5877 : _5874;
    assign _5868 = f_rx_sr[5:0];
    assign _5870 = { _5868,
                     _3605 };
    assign _5866 = f_rx_sr[7:2];
    assign _5867 = { _3605,
                     _5866 };
    assign _5871 = f_rx_msb ? _5870 : _5867;
    assign _5861 = f_rx_sr[6:0];
    assign _5863 = { _5861,
                     _1655 };
    assign _5859 = f_rx_sr[7:1];
    assign _5860 = { _1655,
                     _5859 };
    assign _5864 = f_rx_msb ? _5863 : _5860;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7489 <= _1655;
        else
            _7489 <= _7486;
    end
    assign _7478 = f_a_rx_op == _1884;
    assign _7480 = _7478 ? _3999 : f_rx_msb;
    assign _7476 = f_a_rx_op == _1883;
    assign _7482 = _7476 ? _1655 : _7480;
    assign _7483 = f_act_en ? _7482 : f_rx_msb;
    assign _293 = _7483;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7486 <= _1655;
        else
            _7486 <= _293;
    end
    assign _7490 = _524 ? _7489 : _7486;
    assign f_rx_msb = _7490;
    assign _5857 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5855 = f_rx_n[2:0];
    assign _5856 = _1663 - _5855;
    always @* begin
        case (_5856)
        0:
            _5907 = _5857;
        1:
            _5907 = _5864;
        2:
            _5907 = _5871;
        3:
            _5907 = _5878;
        4:
            _5907 = _5885;
        5:
            _5907 = _5892;
        6:
            _5907 = _5899;
        default:
            _5907 = _5906;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7518 <= _1892;
        else
            _7518 <= _7515;
    end
    assign _7508 = _6668[3:0];
    assign _7507 = f_rx_sr[3:0];
    assign _7509 = { _7507,
                     _7508 };
    assign _7505 = _6668[1:0];
    assign _7504 = f_rx_sr[5:0];
    assign _7506 = { _7504,
                     _7505 };
    assign _7502 = _6668[0:0];
    assign _7501 = f_rx_sr[6:0];
    assign _7503 = { _7501,
                     _7502 };
    always @* begin
        case (_6662)
        0:
            _7510 = _7503;
        1:
            _7510 = _7506;
        2:
            _7510 = _7509;
        default:
            _7510 = _6668;
        endcase
    end
    assign _7498 = f_rx_sr[7:4];
    assign _7497 = _6668[3:0];
    assign _7499 = { _7497,
                     _7498 };
    assign _7495 = f_rx_sr[7:2];
    assign _7494 = _6668[1:0];
    assign _7496 = { _7494,
                     _7495 };
    assign _7492 = f_rx_sr[7:1];
    always @* begin
        case (_6662)
        0:
            _6667 = _4775;
        1:
            _6667 = _3760;
        2:
            _6667 = _3761;
        default:
            _6667 = _1890;
        endcase
    end
    assign _6647 = _6645[7:4];
    assign _6648 = { _3952,
                     _6647 };
    assign _6643 = _6641[7:2];
    assign _6644 = { _3605,
                     _6643 };
    assign _6639 = _6637[7:1];
    assign _6640 = { _1655,
                     _6639 };
    assign _6633 = _572[2:2];
    assign _6634 = { _6633,
                     _6633 };
    assign _6635 = { _6634,
                     _6634 };
    assign _6636 = { _6635,
                     _6635 };
    assign _6637 = f_pins_s ^ _6636;
    assign _6632 = _6629[0:0];
    assign _6641 = _6632 ? _6640 : _6637;
    assign _6631 = _6629[1:1];
    assign _6645 = _6631 ? _6644 : _6641;
    assign _6630 = _6629[2:2];
    assign _6649 = _6630 ? _6648 : _6645;
    assign _6668 = _6649 & _6667;
    assign _7491 = _6668[0:0];
    assign _7493 = { _7491,
                     _7492 };
    always @* begin
        case (_6662)
        0:
            _7500 = _7493;
        1:
            _7500 = _7496;
        2:
            _7500 = _7499;
        default:
            _7500 = _6668;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _7511 = f_rx_sr;
        1:
            _7511 = _7500;
        2:
            _7511 = _7510;
        default:
            _7511 = f_rx_sr;
        endcase
    end
    assign _7512 = f_act_en ? _7511 : f_rx_sr;
    assign _295 = _7512;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7515 <= _1892;
        else
            _7515 <= _295;
    end
    assign _7519 = _524 ? _7518 : _7515;
    assign f_rx_sr = _7519;
    assign _5908 = f_partial ? _5907 : f_rx_sr;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_d <= _1892;
        else
            f_eng_d <= _5908;
    end
    assign _7471 = f_eng_wait & f_eng_push;
    assign _7625 = _7471 ? f_eng_wait : _1655;
    assign _7465 = ~ f_eng_wait;
    assign _7466 = _7465 & f_eng_push;
    assign _7623 = _7466 ? _3999 : f_eng_wait;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7612 <= _3952;
        else
            _7612 <= _7609;
    end
    assign _7601 = _7599[3:0];
    assign _6660 = _6656[4:3];
    assign _7529 = _1867[4:0];
    assign _7525 = _1950[3:0];
    assign _7527 = _7525 == _5421;
    assign _7522 = _1950[4:4];
    assign _7523 = ~ _7522;
    assign _7520 = _1950[5:5];
    assign _7521 = _3942 & _7520;
    assign _7524 = _7521 & _7523;
    assign _7528 = _7524 & _7527;
    assign _7530 = _7528 ? _7529 : _6656;
    assign _297 = _7530;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6656 <= _3391;
        else
            _6656 <= _297;
    end
    assign _6657 = _6656[2:0];
    assign _6629 = _6628[2:0];
    assign _6658 = _6629 == _6657;
    assign _6661 = _6658 ? _6660 : _3605;
    assign _6627 = _6619[39:35];
    assign _6626 = _6619[34:30];
    assign _6625 = _6619[29:25];
    assign _6624 = _6619[24:20];
    assign _6623 = _6619[19:15];
    assign _6622 = _6619[14:10];
    assign _6621 = _6619[9:5];
    assign _7541 = _1867[4:0];
    assign _7538 = _1950[2:0];
    assign _7540 = _7538 == _1663;
    assign _7542 = _7540 ? _7541 : _6618;
    assign _7543 = _7537 ? _7542 : _6618;
    assign _298 = _7543;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6618 <= _3391;
        else
            _6618 <= _298;
    end
    assign _7547 = _1867[4:0];
    assign _7544 = _1950[2:0];
    assign _7546 = _7544 == _4032;
    assign _7548 = _7546 ? _7547 : _6615;
    assign _7549 = _7537 ? _7548 : _6615;
    assign _299 = _7549;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6615 <= _3397;
        else
            _6615 <= _299;
    end
    assign _7553 = _1867[4:0];
    assign _7550 = _1950[2:0];
    assign _7552 = _7550 == _5055;
    assign _7554 = _7552 ? _7553 : _6612;
    assign _7555 = _7537 ? _7554 : _6612;
    assign _300 = _7555;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6612 <= _3403;
        else
            _6612 <= _300;
    end
    assign _7559 = _1867[4:0];
    assign _7556 = _1950[2:0];
    assign _7558 = _7556 == _5226;
    assign _7560 = _7558 ? _7559 : _6609;
    assign _7561 = _7537 ? _7560 : _6609;
    assign _301 = _7561;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6609 <= _3409;
        else
            _6609 <= _301;
    end
    assign _7565 = _1867[4:0];
    assign _7562 = _1950[2:0];
    assign _7564 = _7562 == _3963;
    assign _7566 = _7564 ? _7565 : _6606;
    assign _7567 = _7537 ? _7566 : _6606;
    assign _302 = _7567;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6606 <= _3415;
        else
            _6606 <= _302;
    end
    assign _7571 = _1867[4:0];
    assign _7568 = _1950[2:0];
    assign _7570 = _7568 == _5222;
    assign _7572 = _7570 ? _7571 : _6603;
    assign _7573 = _7537 ? _7572 : _6603;
    assign _303 = _7573;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6603 <= _3421;
        else
            _6603 <= _303;
    end
    assign _7577 = _1867[4:0];
    assign _7574 = _1950[2:0];
    assign _7576 = _7574 == _5221;
    assign _7578 = _7576 ? _7577 : _6600;
    assign _7579 = _7537 ? _7578 : _6600;
    assign _304 = _7579;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6600 <= _3427;
        else
            _6600 <= _304;
    end
    assign _7583 = _1867[4:0];
    assign _7580 = _1950[2:0];
    assign _7582 = _7580 == _4025;
    assign _7584 = _7582 ? _7583 : _6597;
    assign _7535 = _1950[3:3];
    assign _7536 = ~ _7535;
    assign _7533 = _1950[4:4];
    assign _7531 = _1950[5:5];
    assign _7532 = _3942 & _7531;
    assign _7534 = _7532 & _7533;
    assign _7537 = _7534 & _7536;
    assign _7585 = _7537 ? _7584 : _6597;
    assign _305 = _7585;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6597 <= _3433;
        else
            _6597 <= _305;
    end
    assign _6619 = { _6597,
                     _6600,
                     _6603,
                     _6606,
                     _6609,
                     _6612,
                     _6615,
                     _6618 };
    assign _6620 = _6619[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6628 = _6620;
        1:
            _6628 = _6621;
        2:
            _6628 = _6622;
        3:
            _6628 = _6623;
        4:
            _6628 = _6624;
        5:
            _6628 = _6625;
        6:
            _6628 = _6626;
        default:
            _6628 = _6627;
        endcase
    end
    assign _6650 = _6628[4:3];
    assign _6652 = _6650 == _3605;
    assign _6653 = ~ _6652;
    assign _6662 = _6653 ? _6650 : _6661;
    always @* begin
        case (_6662)
        0:
            _7598 = _3397;
        1:
            _7598 = _3403;
        2:
            _7598 = _3415;
        default:
            _7598 = _3439;
        endcase
    end
    assign _7593 = { gnd,
                     f_rx_n };
    assign _7599 = _7593 + _7598;
    assign _7600 = _3439 < _7599;
    assign _7603 = _7600 ? _2147 : _7601;
    assign _7589 = f_a_rx_op == _3623;
    assign _7591 = _7589 ? _3952 : f_rx_n;
    assign _7587 = f_a_rx_op == _1884;
    assign _7604 = _7587 ? _7603 : _7591;
    assign _7586 = f_a_rx_op == _1883;
    assign _7605 = _7586 ? _7603 : _7604;
    assign _7606 = f_act_en ? _7605 : f_rx_n;
    assign _306 = _7606;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7609 <= _3952;
        else
            _7609 <= _306;
    end
    assign _7613 = _524 ? _7612 : _7609;
    assign f_rx_n = _7613;
    assign _4846 = f_rx_n == _3952;
    assign _4847 = ~ _4846;
    assign _4842 = f_w_rx_pin[0:0];
    assign _4841 = ~ f_entry_now;
    assign f_partial = _4841 & _4842;
    assign _4844 = ~ f_partial;
    assign _4848 = _4844 | _4847;
    assign _2965 = f_w_rx_op == _3623;
    assign _2957 = f_w_rx_pin[2:2];
    assign _2958 = _2951 & _2957;
    assign _2966 = _2958 & _2965;
    assign f_tb_store = _2966 & _1801;
    assign _4839 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3605 : f_w_rx_op;
    assign _4837 = f_a_rx_op == _3623;
    assign _4838 = f_act_en & _4837;
    assign _4840 = _4838 & _4839;
    assign _4849 = _4840 & _4848;
    assign _4850 = _4849 & _996;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_push <= _1655;
        else
            f_eng_push <= _4850;
    end
    assign _4859 = f_eng_wait | f_eng_push;
    assign _4856 = _4782 | _4797;
    assign _4857 = ~ _4856;
    assign _4855 = ~ _4750;
    assign _4858 = _4855 & _4857;
    assign _4860 = _4858 & _4859;
    assign _7626 = _4860 ? _7625 : _7623;
    assign _993 = _973[1:1];
    assign _994 = _993 ^ f_slot;
    assign _995 = _524 & _994;
    assign _996 = ~ _995;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7620 <= _1655;
        else
            _7620 <= _996;
    end
    assign _6333 = _1804[6:6];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7616 <= _1655;
        else
            _7616 <= f_viol_now;
    end
    assign _308 = _7616;
    assign _7617 = _308 & _6333;
    assign _7621 = _7617 & _7620;
    assign _309 = _7621;
    assign _7628 = _309 ? _1655 : _7626;
    assign _310 = _7628;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_eng_wait <= _1655;
        else
            f_eng_wait <= _310;
    end
    assign _7634 = f_eng_wait ? _7469 : f_eng_d;
    assign _7253 = _4782 & _4797;
    assign _7632 = _7253 ? _4782 : _1655;
    assign _4792 = _973[3:3];
    assign _4791 = _973[0:0];
    assign _4793 = _4791 ^ _4792;
    assign _4794 = _524 & _4793;
    assign _4795 = ~ _4794;
    assign _4787 = _973[3:3];
    assign _4786 = _973[1:1];
    assign _4788 = _4786 ^ _4787;
    assign _4789 = _524 & _4788;
    assign _4790 = ~ _4789;
    assign _4796 = _4738 ? _4795 : _4790;
    assign _4783 = _2055 & _2059;
    assign _4784 = ~ _4783;
    assign _2934 = ~ g_rx_push;
    assign _2928 = g_bitpos_0 + _4032;
    assign _2923 = ~ _2824;
    assign g_tx_bit_0 = _2913 & _2921;
    assign _2924 = g_tx_bit_0 & _2923;
    assign _2925 = _2924 & g_data_left_0;
    assign _2926 = _2865 | _2925;
    assign _2929 = _2926 ? _2928 : g_bitpos_0;
    assign _2931 = _2929 == _1663;
    assign _2932 = ~ _2931;
    assign _2894 = ~ _2879;
    assign _2893 = _2892 & _2059;
    assign _2895 = _2893 & _2894;
    assign _2933 = _2895 & _2932;
    assign _2935 = _2933 & _2934;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2938 <= _1655;
        else
            _2938 <= _2935;
    end
    assign _2880 = _2878 & _2879;
    assign _2881 = ~ _2880;
    assign _2870 = g_bitpos_0 == _4025;
    assign g_rx_push = _2865 & _2870;
    assign _2882 = g_rx_push & _2881;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_push_r <= _1655;
        else
            g_push_r <= _2882;
    end
    assign _2939 = g_push_r | _2938;
    assign _4785 = _2939 & _4784;
    assign _4797 = _4785 & _4796;
    assign _7247 = ~ _4782;
    assign _7248 = _7247 & _4797;
    assign _7630 = _7248 ? _3999 : _4782;
    assign _7633 = _4801 ? _7632 : _7630;
    assign _311 = _7633;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _4782 <= _1655;
        else
            _4782 <= _311;
    end
    assign _4800 = _4782 | _4797;
    assign _4799 = ~ _4750;
    assign _4801 = _4799 & _4800;
    assign _7636 = _4801 ? _7635 : _7634;
    assign _7637 = _4750 ? g_byte_0 : _7636;
    assign _312 = _7637;
    assign _313 = _312;
    assign _5922 = { gnd,
                     _313 };
    assign _7638 = _6839 ? _1867 : _5920;
    assign _314 = _7638;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5920 <= _1892;
        else
            _5920 <= _314;
    end
    assign _7639 = _1950[15:15];
    assign _6838 = _1851 == _3963;
    assign _6839 = _1850 & _6838;
    assign _7640 = _6839 ? _7639 : _5917;
    assign _315 = _7640;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5917 <= _1655;
        else
            _5917 <= _315;
    end
    assign _5921 = { _5917,
                     _5920 };
    assign _5923 = _417 ? _5922 : _5921;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5937 <= _6129;
        else
            if (_5936)
                _5937 <= _5923;
    end
    assign _7645 = _5914 + _3397;
    assign _7642 = ~ f_tx_empty;
    assign _5019 = ~ _2059;
    assign _5020 = _2055 & _5019;
    assign _5021 = ~ _5020;
    assign _5022 = _5018 & _5021;
    assign _5012 = ~ _1987;
    assign _5013 = _1983 & _5012;
    assign _5014 = ~ _5013;
    assign _5015 = _5011 & _5014;
    assign _5023 = _5015 | _5022;
    assign _4960 = ~ f_tb_load;
    assign _4941 = f_a_tx_op == _1884;
    assign _4939 = f_a_tx_op == _1883;
    assign _4942 = _4939 | _4941;
    assign _4943 = f_act_en & _4942;
    assign _4961 = _4943 & _4960;
    assign _4962 = _4961 & _981;
    assign _7641 = _4962 | _5023;
    assign _316 = _7641;
    assign _7643 = _316 & _7642;
    assign _7646 = _7643 ? _7645 : _5914;
    assign _317 = _7646;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5914 <= _3391;
        else
            _5914 <= _317;
    end
    always @* begin
        case (_5914)
        0:
            _6124 = _5937;
        1:
            _6124 = _5943;
        2:
            _6124 = _5949;
        3:
            _6124 = _5955;
        4:
            _6124 = _5961;
        5:
            _6124 = _5967;
        6:
            _6124 = _5973;
        7:
            _6124 = _5979;
        8:
            _6124 = _5985;
        9:
            _6124 = _5991;
        10:
            _6124 = _5997;
        11:
            _6124 = _6003;
        12:
            _6124 = _6009;
        13:
            _6124 = _6015;
        14:
            _6124 = _6021;
        15:
            _6124 = _6027;
        16:
            _6124 = _6033;
        17:
            _6124 = _6039;
        18:
            _6124 = _6045;
        19:
            _6124 = _6051;
        20:
            _6124 = _6057;
        21:
            _6124 = _6063;
        22:
            _6124 = _6069;
        23:
            _6124 = _6075;
        24:
            _6124 = _6081;
        25:
            _6124 = _6087;
        26:
            _6124 = _6093;
        27:
            _6124 = _6099;
        28:
            _6124 = _6105;
        29:
            _6124 = _6111;
        30:
            _6124 = _6117;
        default:
            _6124 = _6123;
        endcase
    end
    assign _6126 = _6124[7:0];
    assign _6847 = ~ _1987;
    assign _6848 = _1983 & _6847;
    assign _6849 = _6848 ? _262 : _6126;
    assign _318 = _2002;
    assign _4979 = ~ _318;
    assign _4973 = _973[2:2];
    assign _4972 = _973[0:0];
    assign _4974 = _4972 ^ _4973;
    assign _4975 = _524 & _4974;
    assign _4976 = ~ _4975;
    assign _4977 = ~ _4976;
    assign _4978 = f_tx_empty | _4977;
    assign _4970 = ~ _1987;
    assign _4971 = _1983 & _4970;
    assign _4980 = _4971 ? _4979 : _4978;
    assign _6851 = _4980 ? _1890 : _6849;
    assign _7653 = g_byte_0[7:1];
    assign _7654 = { _5076,
                     _7653 };
    assign _7651 = g_byte_0[6:0];
    assign _7652 = { _7651,
                     _5076 };
    assign _7655 = _6846 ? _7654 : _7652;
    assign _7656 = _2508 ? _7655 : _7650;
    assign _7657 = _2495 ? _7656 : _7650;
    assign _7658 = _2468 ? _7657 : _7650;
    assign _7659 = _5085 ? _7650 : _7658;
    assign _7647 = g_data_left ? _6852 : g_byte_0;
    assign _7648 = _2467 ? g_byte_0 : _7647;
    assign _7649 = _2564 ? _7648 : g_byte_0;
    assign _7650 = _2556 ? _7649 : g_byte_0;
    assign _7660 = _2454 ? _7659 : _7650;
    assign _319 = _7660;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_byte_0 <= _1892;
        else
            g_byte_0 <= _319;
    end
    assign _4967 = g_bitpos == _1663;
    assign _4964 = ~ _2467;
    assign _4965 = _4964 & g_data_left;
    assign _4968 = _4965 & _4967;
    assign _6852 = _4968 ? _6851 : g_byte_0;
    assign _6853 = _6852[0:0];
    assign _6861 = { _6853,
                     _6854,
                     _6855,
                     _6856,
                     _6857,
                     _6858,
                     _6859,
                     _6860 };
    assign _6846 = _1986[5:5];
    assign _6862 = _6846 ? _6852 : _6861;
    assign _6863 = _6862[0:0];
    assign _7668 = g_bitpos + _4032;
    assign _7669 = _2508 ? _7668 : _7666;
    assign _7670 = _2495 ? _7669 : _7666;
    assign _7671 = _2468 ? _7670 : _7666;
    assign _7672 = _5085 ? _7666 : _7671;
    assign _7662 = g_bitpos + _4032;
    assign _7663 = g_data_left ? _7662 : g_bitpos;
    assign _7664 = _2467 ? g_bitpos : _7663;
    assign _7665 = _2564 ? _7664 : g_bitpos;
    assign _7666 = _2556 ? _7665 : g_bitpos;
    assign _7673 = _2454 ? _7672 : _7666;
    assign _7675 = _2521 ? _1663 : _7673;
    assign _320 = _7675;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_bitpos <= _1663;
        else
            g_bitpos <= _320;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6871 = _6863;
        1:
            _6871 = _6864;
        2:
            _6871 = _6865;
        3:
            _6871 = _6866;
        4:
            _6871 = _6867;
        5:
            _6871 = _6868;
        6:
            _6871 = _6869;
        default:
            _6871 = _6870;
        endcase
    end
    assign _6526 = _1986[7:7];
    assign _7686 = _413[0:0];
    assign _7687 = ~ _7686;
    assign _7682 = _1950[4:0];
    assign _7684 = _7682 == _3463;
    assign _7679 = _1950[5:5];
    assign _7681 = _7679 == _1655;
    assign _7685 = _7681 & _7684;
    assign _7688 = _7685 & _7687;
    assign _7689 = _7688 ? _1867 : _7678;
    assign _7690 = _5250 ? _7689 : _7678;
    assign _321 = _7690;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7678 <= _1892;
        else
            _7678 <= _321;
    end
    assign _7701 = _413[0:0];
    assign _7702 = ~ _7701;
    assign _7697 = _1950[4:0];
    assign _7699 = _7697 == _3469;
    assign _7694 = _1950[5:5];
    assign _7696 = _7694 == _1655;
    assign _7700 = _7696 & _7699;
    assign _7703 = _7700 & _7702;
    assign _7704 = _7703 ? _1867 : _7693;
    assign _7705 = _5250 ? _7704 : _7693;
    assign _322 = _7705;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7693 <= _1892;
        else
            _7693 <= _322;
    end
    assign _7716 = _413[0:0];
    assign _7717 = ~ _7716;
    assign _7712 = _1950[4:0];
    assign _7714 = _7712 == _3475;
    assign _7709 = _1950[5:5];
    assign _7711 = _7709 == _1655;
    assign _7715 = _7711 & _7714;
    assign _7718 = _7715 & _7717;
    assign _7719 = _7718 ? _1867 : _7708;
    assign _7720 = _5250 ? _7719 : _7708;
    assign _323 = _7720;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7708 <= _1892;
        else
            _7708 <= _323;
    end
    assign _7731 = _413[0:0];
    assign _7732 = ~ _7731;
    assign _7727 = _1950[4:0];
    assign _7729 = _7727 == _3481;
    assign _7724 = _1950[5:5];
    assign _7726 = _7724 == _1655;
    assign _7730 = _7726 & _7729;
    assign _7733 = _7730 & _7732;
    assign _7734 = _7733 ? _1867 : _7723;
    assign _7735 = _5250 ? _7734 : _7723;
    assign _324 = _7735;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7723 <= _1892;
        else
            _7723 <= _324;
    end
    assign _7843 = { _7723,
                     _7708,
                     _7693,
                     _7678 };
    assign _7836 = g_crc_0[30:0];
    assign _7838 = { _7836,
                     _1655 };
    assign _7829 = g_crc_0[31:31];
    assign _7830 = _5076 ^ _7829;
    assign _7832 = _7830 ? _7805 : _1856;
    assign _7826 = g_crc_0[30:0];
    assign _7828 = { _7826,
                     _1655 };
    assign _7833 = _7828 ^ _7832;
    assign _7818 = g_cnt[5:0];
    assign _7823 = _7818 < _7822;
    assign _7824 = ~ _7823;
    assign _7813 = g_cnt[15:6];
    assign _7815 = _7813 == _1667;
    assign _7816 = ~ _7815;
    assign _7812 = ~ _6477;
    assign _7817 = _7812 | _7816;
    assign _7825 = _7817 | _7824;
    assign _7834 = _7825 ? _7833 : _7811;
    assign _7835 = _2495 ? _7834 : _7811;
    assign _7839 = _6521 ? _7838 : _7835;
    assign _7840 = _2468 ? _7839 : _7811;
    assign _7841 = _5085 ? _7811 : _7840;
    assign _7746 = _413[0:0];
    assign _7747 = ~ _7746;
    assign _7742 = _1950[4:0];
    assign _7744 = _7742 == _3439;
    assign _7739 = _1950[5:5];
    assign _7741 = _7739 == _1655;
    assign _7745 = _7741 & _7744;
    assign _7748 = _7745 & _7747;
    assign _7749 = _7748 ? _1867 : _7738;
    assign _7750 = _5250 ? _7749 : _7738;
    assign _325 = _7750;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7738 <= _1892;
        else
            _7738 <= _325;
    end
    assign _7761 = _413[0:0];
    assign _7762 = ~ _7761;
    assign _7757 = _1950[4:0];
    assign _7759 = _7757 == _3445;
    assign _7754 = _1950[5:5];
    assign _7756 = _7754 == _1655;
    assign _7760 = _7756 & _7759;
    assign _7763 = _7760 & _7762;
    assign _7764 = _7763 ? _1867 : _7753;
    assign _7765 = _5250 ? _7764 : _7753;
    assign _326 = _7765;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7753 <= _1892;
        else
            _7753 <= _326;
    end
    assign _7776 = _413[0:0];
    assign _7777 = ~ _7776;
    assign _7772 = _1950[4:0];
    assign _7774 = _7772 == _3451;
    assign _7769 = _1950[5:5];
    assign _7771 = _7769 == _1655;
    assign _7775 = _7771 & _7774;
    assign _7778 = _7775 & _7777;
    assign _7779 = _7778 ? _1867 : _7768;
    assign _7780 = _5250 ? _7779 : _7768;
    assign _327 = _7780;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7768 <= _1892;
        else
            _7768 <= _327;
    end
    assign _7791 = _413[0:0];
    assign _7792 = ~ _7791;
    assign _7787 = _1950[4:0];
    assign _7789 = _7787 == _3457;
    assign _7784 = _1950[5:5];
    assign _7786 = _7784 == _1655;
    assign _7790 = _7786 & _7789;
    assign _7793 = _7790 & _7792;
    assign _7794 = _7793 ? _1867 : _7783;
    assign _7795 = _5250 ? _7794 : _7783;
    assign _328 = _7795;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7783 <= _1892;
        else
            _7783 <= _328;
    end
    assign _7805 = { _7783,
                     _7768,
                     _7753,
                     _7738 };
    assign _7802 = g_crc_0[31:31];
    assign _7803 = _6873 ^ _7802;
    assign _7806 = _7803 ? _7805 : _1856;
    assign _7799 = g_crc_0[30:0];
    assign _7801 = { _7799,
                     _1655 };
    assign _7807 = _7801 ^ _7806;
    assign _7796 = g_crc_0[30:0];
    assign _7798 = { _7796,
                     _1655 };
    assign _7808 = g_data_left ? _7807 : _7798;
    assign _7809 = _2467 ? g_crc_0 : _7808;
    assign _7810 = _2564 ? _7809 : g_crc_0;
    assign _7811 = _2556 ? _7810 : g_crc_0;
    assign _7842 = _2454 ? _7841 : _7811;
    assign _7844 = _2521 ? _7843 : _7842;
    assign _7846 = _3872 ? _1856 : _7844;
    assign _329 = _7846;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_crc_0 <= _1856;
        else
            g_crc_0 <= _329;
    end
    assign _6525 = g_crc_0[31:31];
    assign _6527 = _6525 ^ _6526;
    assign _6872 = g_data_left ? _6871 : _6527;
    assign _6873 = _2467 ? _5082 : _6872;
    assign _8197 = _6873 == g_last_0;
    assign _8195 = g_run == _1663;
    assign _8196 = ~ _8195;
    assign _8198 = _8196 & _8197;
    assign _8202 = _8198 ? _8201 : _4032;
    assign _8193 = _2458 == _1884;
    assign _8207 = _8193 ? _8206 : _8202;
    assign _7857 = _413[0:0];
    assign _7858 = ~ _7857;
    assign _7853 = _1950[4:0];
    assign _7855 = _7853 == _3427;
    assign _7850 = _1950[5:5];
    assign _7852 = _7850 == _1655;
    assign _7856 = _7852 & _7855;
    assign _7859 = _7856 & _7858;
    assign _7860 = _7859 ? _1867 : _7849;
    assign _7861 = _5250 ? _7860 : _7849;
    assign _330 = _7861;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7849 <= _1892;
        else
            _7849 <= _330;
    end
    assign _7936 = _7849[5:0];
    assign _7931 = g_left - _6447;
    assign _6519 = ~ g_data_left;
    assign _2522 = _2238[7:7];
    assign _7915 = _1987 & _2522;
    assign _7869 = _413[0:0];
    assign _7870 = ~ _7869;
    assign _7865 = _1950[4:0];
    assign _7867 = _7865 == _3499;
    assign _7862 = _1950[5:5];
    assign _7864 = _7862 == _1655;
    assign _7868 = _7864 & _7867;
    assign _7871 = _7868 & _7870;
    assign _7872 = _7871 ? _1867 : _6498;
    assign _7873 = _5250 ? _7872 : _6498;
    assign _331 = _7873;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6498 <= _1892;
        else
            _6498 <= _331;
    end
    assign _7881 = _413[0:0];
    assign _7882 = ~ _7881;
    assign _7877 = _1950[4:0];
    assign _7879 = _7877 == _3505;
    assign _7874 = _1950[5:5];
    assign _7876 = _7874 == _1655;
    assign _7880 = _7876 & _7879;
    assign _7883 = _7880 & _7882;
    assign _7884 = _7883 ? _1867 : _6495;
    assign _7885 = _5250 ? _7884 : _6495;
    assign _332 = _7885;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6495 <= _1892;
        else
            _6495 <= _332;
    end
    assign _6499 = { _6495,
                     _6498 };
    assign _7893 = _413[0:0];
    assign _7894 = ~ _7893;
    assign _7889 = _1950[4:0];
    assign _7891 = _7889 == _3487;
    assign _7886 = _1950[5:5];
    assign _7888 = _7886 == _1655;
    assign _7892 = _7888 & _7891;
    assign _7895 = _7892 & _7894;
    assign _7896 = _7895 ? _1867 : _6490;
    assign _7897 = _5250 ? _7896 : _6490;
    assign _333 = _7897;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6490 <= _1892;
        else
            _6490 <= _333;
    end
    assign _7905 = _413[0:0];
    assign _7906 = ~ _7905;
    assign _7901 = _1950[4:0];
    assign _7903 = _7901 == _3493;
    assign _7898 = _1950[5:5];
    assign _7900 = _7898 == _1655;
    assign _7904 = _7900 & _7903;
    assign _7907 = _7904 & _7906;
    assign _7908 = _7907 ? _1867 : _6487;
    assign _7909 = _5250 ? _7908 : _6487;
    assign _334 = _7909;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6487 <= _1892;
        else
            _6487 <= _334;
    end
    assign _6491 = { _6487,
                     _6490 };
    assign _6492 = _6484 ^ _6491;
    assign _6500 = _6492 & _6499;
    assign _6502 = _6500 == _1784;
    assign _6478 = ~ _6477;
    assign _6479 = _6478 | g_hunt;
    assign _6503 = _6479 & _6502;
    assign _7911 = _6503 ? _1655 : g_hunt;
    assign _7912 = _2468 ? _7911 : g_hunt;
    assign _7913 = _5085 ? g_hunt : _7912;
    assign _7914 = _2454 ? _7913 : g_hunt;
    assign _7916 = _2521 ? _7915 : _7914;
    assign _335 = _7916;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hunt <= _1655;
        else
            g_hunt <= _335;
    end
    assign _6517 = ~ g_hunt;
    assign _6516 = _2454 & _2468;
    assign _6518 = _6516 & _6517;
    assign _6520 = _6518 & _6519;
    assign _6521 = _6520 & _2563;
    assign _7932 = _6521 ? _7931 : _7929;
    assign _7933 = _2468 ? _7932 : _7929;
    assign _7934 = _5085 ? _7929 : _7933;
    assign _7925 = g_left - _6447;
    assign _7926 = g_data_left ? g_left : _7925;
    assign _7927 = _2467 ? g_left : _7926;
    assign _7928 = _2564 ? _7927 : g_left;
    assign _7929 = _2556 ? _7928 : g_left;
    assign _7935 = _2454 ? _7934 : _7929;
    assign _7937 = _7923 ? _7936 : _7935;
    assign _7939 = _2521 ? _3306 : _7937;
    assign _336 = _7939;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_left <= _3306;
        else
            g_left <= _336;
    end
    assign _2562 = g_left == _3306;
    assign _2563 = ~ _2562;
    assign _7959 = _7958 ? _7956 : g_lim;
    assign _7960 = g_len_cap ? _7959 : g_lim;
    assign _337 = _7960;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_lim <= _1892;
        else
            g_lim <= _337;
    end
    assign _2492 = { _1892,
                     g_lim };
    assign _7968 = _413[0:0];
    assign _7969 = ~ _7968;
    assign _7964 = _1950[4:0];
    assign _7966 = _7964 == _3511;
    assign _7961 = _1950[5:5];
    assign _7963 = _7961 == _1655;
    assign _7967 = _7963 & _7966;
    assign _7970 = _7967 & _7969;
    assign _7971 = _7970 ? _1867 : _2486;
    assign _7972 = _5250 ? _7971 : _2486;
    assign _338 = _7972;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2486 <= _1892;
        else
            _2486 <= _338;
    end
    assign _7980 = _413[0:0];
    assign _7981 = ~ _7980;
    assign _7976 = _1950[4:0];
    assign _7978 = _7976 == _3517;
    assign _7973 = _1950[5:5];
    assign _7975 = _7973 == _1655;
    assign _7979 = _7975 & _7978;
    assign _7982 = _7979 & _7981;
    assign _7983 = _7982 ? _1867 : _2483;
    assign _7984 = _5250 ? _7983 : _2483;
    assign _339 = _7984;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2483 <= _1892;
        else
            _2483 <= _339;
    end
    assign _2487 = { _2483,
                     _2486 };
    assign _7986 = _2265 == _1883;
    assign _7987 = _7986 ? _2257 : g_prev;
    assign _7988 = _2454 ? _7987 : g_prev;
    assign _7990 = _2521 ? _3999 : _7988;
    assign _340 = _7990;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_prev <= vdd;
        else
            g_prev <= _340;
    end
    assign _5075 = _2257 == g_prev;
    assign _7992 = _7991 ? _2257 : _5071;
    assign _7993 = _2454 ? _5071 : _7992;
    assign _341 = _7993;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5071 <= _1655;
        else
            _5071 <= _341;
    end
    assign _5067 = ~ _2366;
    assign _2365 = ~ g_slip;
    assign _2360 = _2357[17:0];
    assign _2356 = 19'b0000000000000000000;
    assign _2354 = _2291 + _2293;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2357 <= _2356;
        else
            _2357 <= _2354;
    end
    assign _2358 = _2357[18:18];
    assign _2359 = ~ _2358;
    assign _2361 = { _2359,
                     _2360 };
    assign _2352 = _2344[17:0];
    assign _2350 = _2344[18:18];
    assign _2351 = ~ _2350;
    assign _2353 = { _2351,
                     _2352 };
    assign _2362 = _2353 < _2361;
    assign _2347 = _2344[17:0];
    assign _2342 = ~ _2322;
    assign _2341 = ~ _2340;
    assign _2343 = _2341 & _2342;
    assign _2337 = { gnd,
                     g_ph };
    assign _2330 = g_ph == _1784;
    assign _2331 = { _2330,
                     _2330 };
    assign _2332 = { _2331,
                     _2331 };
    assign _2333 = { _2332,
                     _2332 };
    assign _2334 = { _2333,
                     _2333 };
    assign _2335 = { _2334,
                     _2330 };
    assign _2328 = { gnd,
                     _2327 };
    assign _2336 = _2328 | _2335;
    assign _2321 = ~ _2320;
    assign _8077 = ~ g_hoff;
    assign _8074 = _1995 & _2264;
    assign _8075 = _8074 & _2267;
    assign _8076 = _8075 ? _2320 : g_hoff;
    assign _2388 = _2372 < g_ph;
    assign _2389 = ~ _2388;
    assign _2327 = g_ph - _9342;
    assign _8059 = g_ph + _9342;
    assign _8060 = _2392 ? _8059 : g_ph;
    assign _8061 = _2386 ? _2327 : _8060;
    assign _8063 = _2277 ? _1784 : _8061;
    assign _8064 = _2273 ? _2372 : _8063;
    assign _8066 = _8064 + _9342;
    assign _8042 = _8038 == _1739;
    assign _8034 = { gnd,
                     _2288 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8037 <= _1739;
        else
            _8037 <= _8034;
    end
    assign _8029 = 17'b00000000000000001;
    assign _8028 = { gnd,
                     _2288 };
    assign _8030 = _8028 - _8029;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8033 <= _1739;
        else
            _8033 <= _8030;
    end
    assign _8004 = _413[0:0];
    assign _8005 = ~ _8004;
    assign _8000 = _1950[4:0];
    assign _8002 = _8000 == _3403;
    assign _7997 = _1950[5:5];
    assign _7999 = _7997 == _1655;
    assign _8003 = _7999 & _8002;
    assign _8006 = _8003 & _8005;
    assign _8007 = _8006 ? _1867 : _7996;
    assign _8008 = _5250 ? _8007 : _7996;
    assign _342 = _8008;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7996 <= _1892;
        else
            _7996 <= _342;
    end
    assign _8046 = { gnd,
                     _7996 };
    assign _8048 = _8047[7:0];
    assign _8049 = _8044 ? _8048 : _8017;
    assign _8050 = _8014 ? _8049 : _8017;
    assign _8052 = _2521 ? _1892 : _8050;
    assign _343 = _8052;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8017 <= _1892;
        else
            _8017 <= _343;
    end
    assign _8045 = { gnd,
                     _8017 };
    assign _8047 = _8045 + _8046;
    assign _8053 = _8047[8:8];
    assign _8054 = _8044 ? _8053 : g_extra;
    assign _8055 = _8014 ? _8054 : g_extra;
    assign _8057 = _2521 ? _1655 : _8055;
    assign _344 = _8057;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_extra <= _1655;
        else
            g_extra <= _344;
    end
    assign _8038 = g_extra ? _8037 : _8033;
    assign _8024 = { gnd,
                     g_ph };
    assign _8039 = _8024 == _8038;
    assign _2391 = _2366 & _2390;
    assign _2392 = _2391 & g_hoff;
    assign _8022 = ~ _2392;
    assign _2385 = ~ g_hoff;
    assign _2384 = _2366 & _2383;
    assign _2386 = _2384 & _2385;
    assign _8021 = ~ _2386;
    assign _8023 = _8021 & _8022;
    assign _8040 = _8023 & _8039;
    assign _2275 = ~ _2267;
    assign _2276 = _1995 | _2275;
    assign _2277 = _2264 & _2276;
    assign _8043 = _2277 ? _8042 : _8040;
    assign _8019 = ~ _2273;
    assign _8018 = ~ _2241;
    assign _8020 = _8018 & _8019;
    assign _8044 = _8020 & _8043;
    assign _8068 = _8044 ? _1784 : _8066;
    assign _8013 = ~ _2241;
    assign _8010 = _1995 & _2264;
    assign _8009 = _1997 | _1051;
    assign _8011 = _8009 | _8010;
    assign _8012 = _8011 | _2542;
    assign _8014 = _8012 & _8013;
    assign _8069 = _8014 ? _8068 : g_ph;
    assign _8071 = _2521 ? _1784 : _8069;
    assign _345 = _8071;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ph <= _1784;
        else
            g_ph <= _345;
    end
    assign _2387 = g_ph < _2372;
    assign _2315 = _2307[7:7];
    assign _2314 = _2307[6:6];
    assign _2313 = _2307[5:5];
    assign _2312 = _2307[4:4];
    assign _2311 = _2307[3:3];
    assign _2310 = _2307[2:2];
    assign _2309 = _2307[1:1];
    assign _2308 = _2307[0:0];
    always @* begin
        case (_2245)
        0:
            _2316 = _2308;
        1:
            _2316 = _2309;
        2:
            _2316 = _2310;
        3:
            _2316 = _2311;
        4:
            _2316 = _2312;
        5:
            _2316 = _2313;
        6:
            _2316 = _2314;
        default:
            _2316 = _2315;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2319 <= _1655;
        else
            _2319 <= _2316;
    end
    assign _2320 = _2319 == _2257;
    assign _2339 = ~ g_hoff;
    assign _2340 = _2339 & _2320;
    assign _2390 = _2340 ? _2389 : _2387;
    assign _2381 = _2344[17:0];
    assign _2379 = _2344[18:18];
    assign _2380 = ~ _2379;
    assign _2382 = { _2380,
                     _2381 };
    assign _2377 = _2374[17:0];
    assign _2368 = _2288[15:1];
    assign _2369 = { _1655,
                     _2368 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2372 <= _1784;
        else
            _2372 <= _2369;
    end
    assign _2374 = { gnd,
                     _2372,
                     _1883 };
    assign _2375 = _2374[18:18];
    assign _2376 = ~ _2375;
    assign _2378 = { _2376,
                     _2377 };
    assign _2383 = _2378 < _2382;
    assign _8072 = _2383 | _2390;
    assign _8073 = _2366 & _8072;
    assign _8078 = _8073 ? _8077 : _8076;
    assign _8079 = _2273 ? _2320 : _8078;
    assign _8081 = _2521 ? _1655 : _8079;
    assign _346 = _8081;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hoff <= _1655;
        else
            g_hoff <= _346;
    end
    assign _2322 = g_hoff & _2321;
    assign _2338 = _2322 ? _2337 : _2336;
    assign _2344 = { _2338,
                     _2343,
                     vdd };
    assign _2345 = _2344[18:18];
    assign _2346 = ~ _2345;
    assign _2348 = { _2346,
                     _2347 };
    assign _2300 = _2297[17:0];
    assign _2293 = { _1663,
                     _2288 };
    assign _8089 = _413[0:0];
    assign _8090 = ~ _8089;
    assign _8085 = _1950[4:0];
    assign _8087 = _8085 == _3391;
    assign _8082 = _1950[5:5];
    assign _8084 = _8082 == _1655;
    assign _8088 = _8084 & _8087;
    assign _8091 = _8088 & _8090;
    assign _8092 = _8091 ? _1867 : _2287;
    assign _8093 = _5250 ? _8092 : _2287;
    assign _347 = _8093;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2287 <= _1892;
        else
            _2287 <= _347;
    end
    assign _8101 = _413[0:0];
    assign _8102 = ~ _8101;
    assign _8097 = _1950[4:0];
    assign _8099 = _8097 == _3397;
    assign _8094 = _1950[5:5];
    assign _8096 = _8094 == _1655;
    assign _8100 = _8096 & _8099;
    assign _8103 = _8100 & _8102;
    assign _8104 = _8103 ? _1867 : _2284;
    assign _8105 = _5250 ? _8104 : _2284;
    assign _348 = _8105;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2284 <= _1892;
        else
            _2284 <= _348;
    end
    assign _2288 = { _2284,
                     _2287 };
    assign _2289 = _2288[15:1];
    assign _2291 = { _3605,
                     _2289,
                     _3605 };
    assign _2294 = _2291 - _2293;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2297 <= _2356;
        else
            _2297 <= _2294;
    end
    assign _2298 = _2297[18:18];
    assign _2299 = ~ _2298;
    assign _2301 = { _2299,
                     _2300 };
    assign _2349 = _2301 < _2348;
    assign _2363 = _2349 & _2362;
    assign _1051 = g_mode_0 == _3623;
    assign _2279 = _1997 | _1051;
    assign _2278 = _2264 & _2267;
    assign _2280 = _2278 & _2279;
    assign _2364 = _2280 & _2363;
    assign _2366 = _2364 & _2365;
    assign _7991 = _2366 | _2273;
    assign _8107 = _7991 ? _3999 : _5065;
    assign _8109 = _2454 ? _1655 : _8107;
    assign _8111 = _2521 ? _1655 : _8109;
    assign _349 = _8111;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5065 <= _1655;
        else
            _5065 <= _349;
    end
    assign _5061 = ~ _2241;
    assign _5062 = _2267 & _5061;
    assign _5066 = _5062 & _5065;
    assign _5068 = _5066 & _5067;
    assign _5072 = _5068 ? _5071 : _2257;
    assign _5060 = _2265 == _1883;
    assign _5076 = _5060 ? _5075 : _5072;
    assign _6483 = g_sr[14:0];
    assign _6484 = { _6483,
                     _5076 };
    assign _8112 = _2468 ? _6484 : g_sr;
    assign _8113 = _5085 ? g_sr : _8112;
    assign _8114 = _2454 ? _8113 : g_sr;
    assign _8116 = _2521 ? _1784 : _8114;
    assign _350 = _8116;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_sr <= _1784;
        else
            g_sr <= _350;
    end
    assign _7951 = g_sr[3:0];
    assign _8124 = _413[0:0];
    assign _8125 = ~ _8124;
    assign _8120 = _1950[4:0];
    assign _8122 = _8120 == _3529;
    assign _8117 = _1950[5:5];
    assign _8119 = _8117 == _1655;
    assign _8123 = _8119 & _8122;
    assign _8126 = _8123 & _8125;
    assign _8127 = _8126 ? _1867 : _7949;
    assign _8128 = _5250 ? _8127 : _7949;
    assign _351 = _8128;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7949 <= _1892;
        else
            _7949 <= _351;
    end
    assign _7950 = _7949[3:0];
    assign _7952 = _7950 < _7951;
    assign _7953 = _7952 ? _7950 : _7951;
    assign _7955 = { _1655,
                     _7953,
                     _1663 };
    assign _2504 = _2503[5:0];
    assign _7945 = { _3605,
                     _2504 };
    assign _7956 = _7945 + _7955;
    assign _7957 = { _1892,
                     _7956 };
    assign _7958 = _7957 < _2487;
    assign _8174 = _7958 ? _3999 : g_len_known;
    assign _8136 = _413[0:0];
    assign _8137 = ~ _8136;
    assign _8132 = _1950[4:0];
    assign _8134 = _8132 == _3523;
    assign _8129 = _1950[5:5];
    assign _8131 = _8129 == _1655;
    assign _8135 = _8131 & _8134;
    assign _8138 = _8135 & _8137;
    assign _8139 = _8138 ? _1867 : _7821;
    assign _8140 = _5250 ? _8139 : _7821;
    assign _352 = _8140;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7821 <= _1892;
        else
            _7821 <= _352;
    end
    assign _7822 = _7821[5:0];
    assign _8160 = g_cnt[5:0];
    assign _8161 = _8160 == _7822;
    assign _8156 = g_cnt[15:6];
    assign _8158 = _8156 == _1667;
    assign _6477 = _2503[6:6];
    assign _8154 = ~ _6477;
    assign _8148 = _413[0:0];
    assign _8149 = ~ _8148;
    assign _8144 = _1950[4:0];
    assign _8146 = _8144 == _3433;
    assign _8141 = _1950[5:5];
    assign _8143 = _8141 == _1655;
    assign _8147 = _8143 & _8146;
    assign _8150 = _8147 & _8149;
    assign _8151 = _8150 ? _1867 : _2503;
    assign _8152 = _5250 ? _8151 : _2503;
    assign _353 = _8152;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2503 <= _1892;
        else
            _2503 <= _353;
    end
    assign _8153 = _2503[7:7];
    assign _8155 = _8153 & _8154;
    assign _8159 = _8155 & _8158;
    assign _8162 = _8159 & _8161;
    assign _8164 = _8162 ? _3999 : g_len_cap;
    assign _8165 = _2495 ? _8164 : g_len_cap;
    assign _8166 = _2468 ? _8165 : g_len_cap;
    assign _8167 = _5085 ? g_len_cap : _8166;
    assign _8168 = _2454 ? _8167 : g_len_cap;
    assign _8170 = g_len_cap ? _1655 : _8168;
    assign _8172 = _2521 ? _1655 : _8170;
    assign _354 = _8172;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_cap <= _1655;
        else
            g_len_cap <= _354;
    end
    assign _8175 = g_len_cap ? _8174 : g_len_known;
    assign _8177 = _2521 ? _1655 : _8175;
    assign _355 = _8177;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_known <= _1655;
        else
            g_len_known <= _355;
    end
    assign _2493 = g_len_known ? _2492 : _2487;
    assign _8185 = g_cnt + _9342;
    assign _8186 = _2495 ? _8185 : _8183;
    assign _2468 = ~ _2467;
    assign _8187 = _2468 ? _8186 : _8183;
    assign _8188 = _5085 ? _8183 : _8187;
    assign _8179 = g_cnt + _9342;
    assign _8180 = g_data_left ? _8179 : g_cnt;
    assign _8181 = _2467 ? g_cnt : _8180;
    assign _8182 = _2564 ? _8181 : g_cnt;
    assign _8183 = _2556 ? _8182 : g_cnt;
    assign _8189 = _2454 ? _8188 : _8183;
    assign _8191 = _2521 ? _1784 : _8189;
    assign _356 = _8191;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_cnt <= _1784;
        else
            g_cnt <= _356;
    end
    assign g_data_left = g_cnt < _2493;
    assign _2557 = _2467 | g_data_left;
    assign _2564 = _2557 | _2563;
    assign _8208 = _2564 ? _8207 : g_run;
    assign _8209 = _2556 ? _8208 : g_run;
    assign _8227 = _2454 ? _8226 : _8209;
    assign _8229 = _2521 ? _1663 : _8227;
    assign _357 = _8229;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_run <= _1663;
        else
            g_run <= _357;
    end
    assign _2466 = g_run == _2465;
    assign _8237 = _413[0:0];
    assign _8238 = ~ _8237;
    assign _8233 = _1950[4:0];
    assign _8235 = _8233 == _3421;
    assign _8230 = _1950[5:5];
    assign _8232 = _8230 == _1655;
    assign _8236 = _8232 & _8235;
    assign _8239 = _8236 & _8238;
    assign _8240 = _8239 ? _1867 : _2457;
    assign _8241 = _5250 ? _8240 : _2457;
    assign _358 = _8241;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2457 <= _1892;
        else
            _2457 <= _358;
    end
    assign _2458 = _2457[1:0];
    assign _2460 = _2458 == _3605;
    assign _2461 = ~ _2460;
    assign _2467 = _2461 & _2466;
    assign _5085 = _2467 & _5084;
    assign _8254 = _5085 ? _8243 : _8253;
    assign _8243 = _2273 ? _1655 : g_slip;
    assign _8255 = _2454 ? _8254 : _8243;
    assign _8257 = _2521 ? _1655 : _8255;
    assign _359 = _8257;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_slip <= _1655;
        else
            g_slip <= _359;
    end
    assign _2265 = _1986[4:3];
    assign _2267 = _2265 == _1884;
    assign _2263 = ~ _2241;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2260 <= _1655;
        else
            _2260 <= _2257;
    end
    assign _2253 = _542[7:7];
    assign _2252 = _542[6:6];
    assign _2251 = _542[5:5];
    assign _2250 = _542[4:4];
    assign _2249 = _542[3:3];
    assign _2248 = _542[2:2];
    assign _2247 = _542[1:1];
    assign _2246 = _542[0:0];
    assign _8265 = _413[0:0];
    assign _8266 = ~ _8265;
    assign _8261 = _1950[4:0];
    assign _8263 = _8261 == _3415;
    assign _8258 = _1950[5:5];
    assign _8260 = _8258 == _1655;
    assign _8264 = _8260 & _8263;
    assign _8267 = _8264 & _8266;
    assign _8268 = _8267 ? _1867 : _2244;
    assign _8269 = _5250 ? _8268 : _2244;
    assign _360 = _8269;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2244 <= _1892;
        else
            _2244 <= _360;
    end
    assign _2245 = _2244[5:3];
    always @* begin
        case (_2245)
        0:
            _2254 = _2246;
        1:
            _2254 = _2247;
        2:
            _2254 = _2248;
        3:
            _2254 = _2249;
        4:
            _2254 = _2250;
        5:
            _2254 = _2251;
        6:
            _2254 = _2252;
        default:
            _2254 = _2253;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2257 <= _1655;
        else
            _2257 <= _2254;
    end
    assign _2261 = _2257 ^ _2260;
    assign _2262 = _1987 & _2261;
    assign _2264 = _2262 & _2263;
    assign _2268 = _2264 & _2267;
    assign _2269 = _2268 & _1997;
    assign _2273 = _2269 & g_slip;
    assign _2546 = ~ _2273;
    assign _2554 = _2546 & _2553;
    assign _8277 = _413[0:0];
    assign _8278 = ~ _8277;
    assign _8273 = _1950[4:0];
    assign _8275 = _8273 == _3559;
    assign _8270 = _1950[5:5];
    assign _8272 = _8270 == _1655;
    assign _8276 = _8272 & _8275;
    assign _8279 = _8276 & _8278;
    assign _8280 = _8279 ? _1867 : _2238;
    assign _8281 = _5250 ? _8280 : _2238;
    assign _361 = _8281;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2238 <= _1892;
        else
            _2238 <= _361;
    end
    assign _2239 = _2238[3:3];
    assign _2240 = _1987 & _2239;
    assign _2235 = _1986[1:1];
    assign _2241 = _2235 | _2240;
    assign _2555 = _2241 ? _2452 : _2554;
    assign _2544 = ~ _1987;
    assign _2038 = f_pkt_addr0 < _2037;
    assign _2039 = ~ _2038;
    assign _2028 = { gnd,
                     _2012 };
    assign _8289 = _413[0:0];
    assign _8290 = ~ _8289;
    assign _8285 = _1950[4:0];
    assign _8287 = _8285 == _3535;
    assign _8282 = _1950[5:5];
    assign _8284 = _8282 == _1655;
    assign _8288 = _8284 & _8287;
    assign _8291 = _8288 & _8290;
    assign _8292 = _8291 ? _1867 : _2025;
    assign _8293 = _5250 ? _8292 : _2025;
    assign _362 = _8293;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2025 <= _1892;
        else
            _2025 <= _362;
    end
    assign _8301 = _413[0:0];
    assign _8302 = ~ _8301;
    assign _8297 = _1950[4:0];
    assign _8299 = _8297 == _3541;
    assign _8294 = _1950[5:5];
    assign _8296 = _8294 == _1655;
    assign _8300 = _8296 & _8299;
    assign _8303 = _8300 & _8302;
    assign _8304 = _8303 ? _1867 : _2021;
    assign _8305 = _5250 ? _8304 : _2021;
    assign _363 = _8305;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2021 <= _1892;
        else
            _2021 <= _363;
    end
    assign _2022 = _2021[3:0];
    assign _2026 = { _2022,
                     _2025 };
    assign _2027 = { gnd,
                     _2026 };
    assign f_pkt_addr0 = _2027 + _2028;
    assign _2030 = f_pkt_addr0[12:12];
    assign _2031 = ~ _2030;
    assign _8313 = _413[0:0];
    assign _8314 = ~ _8313;
    assign _8309 = _1950[4:0];
    assign _8311 = _8309 == _3547;
    assign _8306 = _1950[5:5];
    assign _8308 = _8306 == _1655;
    assign _8312 = _8308 & _8311;
    assign _8315 = _8312 & _8314;
    assign _8316 = _8315 ? _1867 : _2016;
    assign _8317 = _5250 ? _8316 : _2016;
    assign _364 = _8317;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2016 <= _1892;
        else
            _2016 <= _364;
    end
    assign _2013 = _1982[3:0];
    assign _2017 = { _2013,
                     _2016 };
    assign _8329 = _2012 + _7285;
    assign _8326 = _2012 + _7285;
    assign _8324 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8327 = _8324 ? _8326 : _2012;
    assign _2042 = _1983 & _1987;
    assign _2046 = _2042 & f_pkt_wv0;
    assign _2047 = f_pkt_tx_req0 | _2046;
    assign f_pkt_g0 = _1979 & _2047;
    assign f_pkt_wr0 = f_pkt_g0 & _2046;
    assign _8319 = f_pkt_wr0 ? _1655 : f_pkt_wv0;
    assign _8321 = f_pkt_acc0 ? _3999 : _8319;
    assign _8323 = f_spec_we ? _1655 : _8321;
    assign _365 = _8323;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pkt_wv0 <= _1655;
        else
            f_pkt_wv0 <= _365;
    end
    assign _2585 = ~ f_pkt_wv0;
    assign _2587 = _2585 | f_pkt_wr0;
    assign _2583 = _1983 & _1987;
    assign f_pkt_push0 = _2582 & _2583;
    assign _2588 = f_pkt_push0 & _2587;
    assign f_pkt_acc0 = _2588 & _2040;
    assign _8330 = f_pkt_acc0 ? _8329 : _8327;
    assign _8332 = _7234 ? _1899 : _8330;
    assign _366 = _8332;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2012 <= _1899;
        else
            _2012 <= _366;
    end
    assign _2018 = _2012 < _2017;
    assign _2032 = _2018 & _2031;
    assign _2040 = _2032 & _2039;
    assign _8333 = ~ _2040;
    assign _8334 = _2002 | _8333;
    assign _367 = _8334;
    assign _2539 = ~ _1987;
    assign _2540 = _1983 & _2539;
    assign _2541 = _1995 & _2540;
    assign _2542 = _2541 & _367;
    assign _2543 = _1997 | _2542;
    assign _2545 = _2543 & _2544;
    assign _2556 = _2545 & _2555;
    assign _5009 = _2556 & _4968;
    assign _5011 = _5009 & _5010;
    assign _8335 = ~ _1987;
    assign _8336 = _1983 & _8335;
    assign _8337 = _8336 & _5011;
    assign _8341 = _8337 ? _1655 : _8339;
    assign _8343 = _7234 ? _1655 : _8341;
    assign _8345 = _7227 ? _1655 : _8343;
    assign _368 = _8345;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2002 <= _1655;
        else
            _2002 <= _368;
    end
    assign _2003 = ~ _2002;
    assign _1995 = g_mode_0 == _1883;
    assign _1998 = _1995 | _1997;
    assign _7233 = f_lane_cmd == _4032;
    assign _7228 = _973[2:2];
    assign _7229 = _7228 ^ f_slot;
    assign _7230 = _524 & _7229;
    assign _7231 = ~ _7230;
    assign _7234 = _7231 & _7233;
    assign _8347 = _7234 ? _3999 : _1992;
    assign _7219 = _973[2:2];
    assign _7220 = _7219 ^ f_slot;
    assign _7221 = _524 & _7220;
    assign _7222 = ~ _7221;
    assign _7223 = ~ _7222;
    assign _7224 = _3699 | _7223;
    assign _7225 = _3698 & _7224;
    assign _7216 = f_lane_cmd == _3963;
    assign _7211 = _973[2:2];
    assign _7212 = _7211 ^ f_slot;
    assign _7213 = _524 & _7212;
    assign _7214 = ~ _7213;
    assign _7217 = _7214 & _7216;
    assign _7218 = _7217 | _3694;
    assign _7226 = _7218 | _7225;
    assign _7209 = f_lane_cmd == _5055;
    assign _7204 = _973[2:2];
    assign _7205 = _7204 ^ f_slot;
    assign _7206 = _524 & _7205;
    assign _7207 = ~ _7206;
    assign _7210 = _7207 & _7209;
    assign _7227 = _7210 | _7226;
    assign _8349 = _7227 ? _1655 : _8347;
    assign _369 = _8349;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1992 <= _1655;
        else
            _1992 <= _369;
    end
    assign _1988 = ~ _1987;
    assign _8357 = _413[0:0];
    assign _8358 = ~ _8357;
    assign _8353 = _1950[4:0];
    assign _8355 = _8353 == _3553;
    assign _8350 = _1950[5:5];
    assign _8352 = _8350 == _1655;
    assign _8356 = _8352 & _8355;
    assign _8359 = _8356 & _8358;
    assign _8360 = _8359 ? _1867 : _1982;
    assign _8361 = _5250 ? _8360 : _1982;
    assign _370 = _8361;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1982 <= _1892;
        else
            _1982 <= _370;
    end
    assign _1983 = _1982[7:7];
    assign _1989 = _1983 & _1988;
    assign _1993 = _1989 & _1992;
    assign _1999 = _1993 & _1998;
    assign _2004 = _1999 & _2003;
    assign _2009 = _2004 & _2008;
    assign f_pkt_tx_req0 = _2009 & _2040;
    assign _2049 = f_pkt_tx_req0 | _2046;
    assign _2050 = ~ _2049;
    assign _1975 = f_beat < _3963;
    assign f_fetch_rd = f_in_fetch & _1975;
    assign _1977 = f_fetch_rd | f_sweeping;
    assign _1978 = _1977 | f_store_we;
    assign _1979 = ~ _1978;
    assign _2051 = _1979 & _2050;
    assign f_pkt_g1 = _2051 & _2114;
    assign _8362 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8364 = _7386 ? _1655 : _8362;
    assign _8366 = _7419 ? _1655 : _8364;
    assign _371 = _8366;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2079 <= _1655;
        else
            _2079 <= _371;
    end
    assign _8731 = _2079 ? _3999 : _2074;
    assign _372 = _2074;
    assign _4997 = ~ _372;
    assign _4991 = _973[3:3];
    assign _4990 = _973[0:0];
    assign _4992 = _4990 ^ _4991;
    assign _4993 = _524 & _4992;
    assign _4994 = ~ _4993;
    assign _4995 = ~ _4994;
    assign _4996 = f_tx_empty | _4995;
    assign _4988 = ~ _2059;
    assign _4989 = _2055 & _4988;
    assign _4998 = _4989 ? _4997 : _4996;
    assign _5017 = ~ _4998;
    assign _8374 = g_bitpos_0 + _4032;
    assign _2857 = g_cnt_0[5:0];
    assign _2862 = _2857 < _2861;
    assign _2863 = ~ _2862;
    assign _2853 = g_cnt_0[15:6];
    assign _2855 = _2853 == _1667;
    assign _2856 = ~ _2855;
    assign _2864 = _2856 | _2863;
    assign _2865 = _2852 & _2864;
    assign _8375 = _2865 ? _8374 : _8372;
    assign _8376 = _2852 ? _8375 : _8372;
    assign _8377 = _2825 ? _8376 : _8372;
    assign _8378 = _5126 ? _8372 : _8377;
    assign _8368 = g_bitpos_0 + _4032;
    assign _8369 = g_data_left_0 ? _8368 : g_bitpos_0;
    assign _8370 = _2824 ? g_bitpos_0 : _8369;
    assign _8371 = _2921 ? _8370 : g_bitpos_0;
    assign _8372 = _2913 ? _8371 : g_bitpos_0;
    assign _8379 = _2811 ? _8378 : _8372;
    assign _8381 = _2878 ? _1663 : _8379;
    assign _373 = _8381;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_bitpos_0 <= _1663;
        else
            g_bitpos_0 <= _373;
    end
    assign _4985 = g_bitpos_0 == _1663;
    assign _8401 = _8400 ? _8398 : g_lim_0;
    assign _8402 = g_len_cap_0 ? _8401 : g_lim_0;
    assign _374 = _8402;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_lim_0 <= _1892;
        else
            g_lim_0 <= _374;
    end
    assign _2849 = { _1892,
                     g_lim_0 };
    assign _8410 = _413[1:1];
    assign _8411 = ~ _8410;
    assign _8406 = _1950[4:0];
    assign _8408 = _8406 == _3511;
    assign _8403 = _1950[5:5];
    assign _8405 = _8403 == _3999;
    assign _8409 = _8405 & _8408;
    assign _8412 = _8409 & _8411;
    assign _8413 = _8412 ? _1867 : _2843;
    assign _8414 = _5250 ? _8413 : _2843;
    assign _375 = _8414;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2843 <= _1892;
        else
            _2843 <= _375;
    end
    assign _8422 = _413[1:1];
    assign _8423 = ~ _8422;
    assign _8418 = _1950[4:0];
    assign _8420 = _8418 == _3517;
    assign _8415 = _1950[5:5];
    assign _8417 = _8415 == _3999;
    assign _8421 = _8417 & _8420;
    assign _8424 = _8421 & _8423;
    assign _8425 = _8424 ? _1867 : _2840;
    assign _8426 = _5250 ? _8425 : _2840;
    assign _376 = _8426;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2840 <= _1892;
        else
            _2840 <= _376;
    end
    assign _2844 = { _2840,
                     _2843 };
    assign _8393 = g_sr_0[3:0];
    assign _8434 = _413[1:1];
    assign _8435 = ~ _8434;
    assign _8430 = _1950[4:0];
    assign _8432 = _8430 == _3529;
    assign _8427 = _1950[5:5];
    assign _8429 = _8427 == _3999;
    assign _8433 = _8429 & _8432;
    assign _8436 = _8433 & _8435;
    assign _8437 = _8436 ? _1867 : _8391;
    assign _8438 = _5250 ? _8437 : _8391;
    assign _377 = _8438;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8391 <= _1892;
        else
            _8391 <= _377;
    end
    assign _8392 = _8391[3:0];
    assign _8394 = _8392 < _8393;
    assign _8395 = _8394 ? _8392 : _8393;
    assign _8397 = { _1655,
                     _8395,
                     _1663 };
    assign _2861 = _2860[5:0];
    assign _8387 = { _3605,
                     _2861 };
    assign _8398 = _8387 + _8397;
    assign _8399 = { _1892,
                     _8398 };
    assign _8400 = _8399 < _2844;
    assign _8472 = _8400 ? _3999 : g_len_known_0;
    assign _8446 = _413[1:1];
    assign _8447 = ~ _8446;
    assign _8442 = _1950[4:0];
    assign _8444 = _8442 == _3523;
    assign _8439 = _1950[5:5];
    assign _8441 = _8439 == _3999;
    assign _8445 = _8441 & _8444;
    assign _8448 = _8445 & _8447;
    assign _8449 = _8448 ? _1867 : _7084;
    assign _8450 = _5250 ? _8449 : _7084;
    assign _378 = _8450;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _7084 <= _1892;
        else
            _7084 <= _378;
    end
    assign _7085 = _7084[5:0];
    assign _8458 = g_cnt_0[5:0];
    assign _8459 = _8458 == _7085;
    assign _8454 = g_cnt_0[15:6];
    assign _8456 = _8454 == _1667;
    assign _8452 = ~ _6363;
    assign _8451 = _2860[7:7];
    assign _8453 = _8451 & _8452;
    assign _8457 = _8453 & _8456;
    assign _8460 = _8457 & _8459;
    assign _8462 = _8460 ? _3999 : g_len_cap_0;
    assign _8463 = _2852 ? _8462 : g_len_cap_0;
    assign _8464 = _2825 ? _8463 : g_len_cap_0;
    assign _8465 = _5126 ? g_len_cap_0 : _8464;
    assign _8466 = _2811 ? _8465 : g_len_cap_0;
    assign _8468 = g_len_cap_0 ? _1655 : _8466;
    assign _8470 = _2878 ? _1655 : _8468;
    assign _379 = _8470;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_cap_0 <= _1655;
        else
            g_len_cap_0 <= _379;
    end
    assign _8473 = g_len_cap_0 ? _8472 : g_len_known_0;
    assign _8475 = _2878 ? _1655 : _8473;
    assign _380 = _8475;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_len_known_0 <= _1655;
        else
            g_len_known_0 <= _380;
    end
    assign _2850 = g_len_known_0 ? _2849 : _2844;
    assign _8720 = g_cnt_0 + _9342;
    assign _2830 = ~ g_hunt_0;
    assign _2826 = _2811 & _2825;
    assign _2831 = _2826 & _2830;
    assign _2852 = _2831 & g_data_left_0;
    assign _8721 = _2852 ? _8720 : _8718;
    assign _8722 = _2825 ? _8721 : _8718;
    assign _8723 = _5126 ? _8718 : _8722;
    assign _8714 = g_cnt_0 + _9342;
    assign _8715 = g_data_left_0 ? _8714 : g_cnt_0;
    assign _8716 = _2824 ? g_cnt_0 : _8715;
    assign _8486 = _413[1:1];
    assign _8487 = ~ _8486;
    assign _8482 = _1950[4:0];
    assign _8484 = _8482 == _3427;
    assign _8479 = _1950[5:5];
    assign _8481 = _8479 == _3999;
    assign _8485 = _8481 & _8484;
    assign _8488 = _8485 & _8487;
    assign _8489 = _8488 ? _1867 : _8478;
    assign _8490 = _5250 ? _8489 : _8478;
    assign _381 = _8490;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8478 <= _1892;
        else
            _8478 <= _381;
    end
    assign _8709 = _8478[5:0];
    assign _8704 = g_left_0 - _6447;
    assign _6421 = ~ g_data_left_0;
    assign _2879 = _2601[7:7];
    assign _8688 = _2059 & _2879;
    assign _8498 = _413[1:1];
    assign _8499 = ~ _8498;
    assign _8494 = _1950[4:0];
    assign _8496 = _8494 == _3499;
    assign _8491 = _1950[5:5];
    assign _8493 = _8491 == _3999;
    assign _8497 = _8493 & _8496;
    assign _8500 = _8497 & _8499;
    assign _8501 = _8500 ? _1867 : _6384;
    assign _8502 = _5250 ? _8501 : _6384;
    assign _382 = _8502;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6384 <= _1892;
        else
            _6384 <= _382;
    end
    assign _8510 = _413[1:1];
    assign _8511 = ~ _8510;
    assign _8506 = _1950[4:0];
    assign _8508 = _8506 == _3505;
    assign _8503 = _1950[5:5];
    assign _8505 = _8503 == _3999;
    assign _8509 = _8505 & _8508;
    assign _8512 = _8509 & _8511;
    assign _8513 = _8512 ? _1867 : _6381;
    assign _8514 = _5250 ? _8513 : _6381;
    assign _383 = _8514;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6381 <= _1892;
        else
            _6381 <= _383;
    end
    assign _6385 = { _6381,
                     _6384 };
    assign _8522 = _413[1:1];
    assign _8523 = ~ _8522;
    assign _8518 = _1950[4:0];
    assign _8520 = _8518 == _3487;
    assign _8515 = _1950[5:5];
    assign _8517 = _8515 == _3999;
    assign _8521 = _8517 & _8520;
    assign _8524 = _8521 & _8523;
    assign _8525 = _8524 ? _1867 : _6376;
    assign _8526 = _5250 ? _8525 : _6376;
    assign _384 = _8526;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6376 <= _1892;
        else
            _6376 <= _384;
    end
    assign _8534 = _413[1:1];
    assign _8535 = ~ _8534;
    assign _8530 = _1950[4:0];
    assign _8532 = _8530 == _3493;
    assign _8527 = _1950[5:5];
    assign _8529 = _8527 == _3999;
    assign _8533 = _8529 & _8532;
    assign _8536 = _8533 & _8535;
    assign _8537 = _8536 ? _1867 : _6373;
    assign _8538 = _5250 ? _8537 : _6373;
    assign _385 = _8538;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _6373 <= _1892;
        else
            _6373 <= _385;
    end
    assign _6377 = { _6373,
                     _6376 };
    assign _8540 = _2628 == _1883;
    assign _8541 = _8540 ? _2620 : g_prev_0;
    assign _8542 = _2811 ? _8541 : g_prev_0;
    assign _8544 = _2878 ? _3999 : _8542;
    assign _386 = _8544;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _386;
    end
    assign _5116 = _2620 == g_prev_0;
    assign _8546 = _8545 ? _2620 : _5112;
    assign _8547 = _2811 ? _5112 : _8546;
    assign _387 = _8547;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5112 <= _1655;
        else
            _5112 <= _387;
    end
    assign _5108 = ~ _2726;
    assign _2725 = ~ g_slip_0;
    assign _2720 = _2717[17:0];
    assign _2714 = _2654 + _2656;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2717 <= _2356;
        else
            _2717 <= _2714;
    end
    assign _2718 = _2717[18:18];
    assign _2719 = ~ _2718;
    assign _2721 = { _2719,
                     _2720 };
    assign _2712 = _2704[17:0];
    assign _2710 = _2704[18:18];
    assign _2711 = ~ _2710;
    assign _2713 = { _2711,
                     _2712 };
    assign _2722 = _2713 < _2721;
    assign _2707 = _2704[17:0];
    assign _2702 = ~ _2682;
    assign _2701 = ~ _2700;
    assign _2703 = _2701 & _2702;
    assign _2697 = { gnd,
                     g_ph_0 };
    assign _2690 = g_ph_0 == _1784;
    assign _2691 = { _2690,
                     _2690 };
    assign _2692 = { _2691,
                     _2691 };
    assign _2693 = { _2692,
                     _2692 };
    assign _2694 = { _2693,
                     _2693 };
    assign _2695 = { _2694,
                     _2690 };
    assign _2688 = { gnd,
                     _2687 };
    assign _2696 = _2688 | _2695;
    assign _2681 = ~ _2680;
    assign _8631 = ~ g_hoff_0;
    assign _8628 = _2067 & _2627;
    assign _8629 = _8628 & _2630;
    assign _8630 = _8629 ? _2680 : g_hoff_0;
    assign _2748 = _2732 < g_ph_0;
    assign _2749 = ~ _2748;
    assign _2687 = g_ph_0 - _9342;
    assign _8613 = g_ph_0 + _9342;
    assign _8614 = _2752 ? _8613 : g_ph_0;
    assign _8615 = _2746 ? _2687 : _8614;
    assign _8617 = _2640 ? _1784 : _8615;
    assign _8618 = _2636 ? _2732 : _8617;
    assign _8620 = _8618 + _9342;
    assign _8596 = _8592 == _1739;
    assign _8588 = { gnd,
                     _2651 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8591 <= _1739;
        else
            _8591 <= _8588;
    end
    assign _8582 = { gnd,
                     _2651 };
    assign _8584 = _8582 - _8029;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8587 <= _1739;
        else
            _8587 <= _8584;
    end
    assign _8558 = _413[1:1];
    assign _8559 = ~ _8558;
    assign _8554 = _1950[4:0];
    assign _8556 = _8554 == _3403;
    assign _8551 = _1950[5:5];
    assign _8553 = _8551 == _3999;
    assign _8557 = _8553 & _8556;
    assign _8560 = _8557 & _8559;
    assign _8561 = _8560 ? _1867 : _8550;
    assign _8562 = _5250 ? _8561 : _8550;
    assign _388 = _8562;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8550 <= _1892;
        else
            _8550 <= _388;
    end
    assign _8600 = { gnd,
                     _8550 };
    assign _8602 = _8601[7:0];
    assign _8603 = _8598 ? _8602 : _8571;
    assign _8604 = _8568 ? _8603 : _8571;
    assign _8606 = _2878 ? _1892 : _8604;
    assign _389 = _8606;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _8571 <= _1892;
        else
            _8571 <= _389;
    end
    assign _8599 = { gnd,
                     _8571 };
    assign _8601 = _8599 + _8600;
    assign _8607 = _8601[8:8];
    assign _8608 = _8598 ? _8607 : g_extra_0;
    assign _8609 = _8568 ? _8608 : g_extra_0;
    assign _8611 = _2878 ? _1655 : _8609;
    assign _390 = _8611;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_extra_0 <= _1655;
        else
            g_extra_0 <= _390;
    end
    assign _8592 = g_extra_0 ? _8591 : _8587;
    assign _8578 = { gnd,
                     g_ph_0 };
    assign _8593 = _8578 == _8592;
    assign _2751 = _2726 & _2750;
    assign _2752 = _2751 & g_hoff_0;
    assign _8576 = ~ _2752;
    assign _2745 = ~ g_hoff_0;
    assign _2744 = _2726 & _2743;
    assign _2746 = _2744 & _2745;
    assign _8575 = ~ _2746;
    assign _8577 = _8575 & _8576;
    assign _8594 = _8577 & _8593;
    assign _2638 = ~ _2630;
    assign _2639 = _2067 | _2638;
    assign _2640 = _2627 & _2639;
    assign _8597 = _2640 ? _8596 : _8594;
    assign _8573 = ~ _2636;
    assign _8572 = ~ _2604;
    assign _8574 = _8572 & _8573;
    assign _8598 = _8574 & _8597;
    assign _8622 = _8598 ? _1784 : _8620;
    assign _8567 = ~ _2604;
    assign _8564 = _2067 & _2627;
    assign _8563 = _2069 | _1085;
    assign _8565 = _8563 | _8564;
    assign _8566 = _8565 | _2899;
    assign _8568 = _8566 & _8567;
    assign _8623 = _8568 ? _8622 : g_ph_0;
    assign _8625 = _2878 ? _1784 : _8623;
    assign _391 = _8625;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_ph_0 <= _1784;
        else
            g_ph_0 <= _391;
    end
    assign _2747 = g_ph_0 < _2732;
    assign _2675 = _2307[7:7];
    assign _2674 = _2307[6:6];
    assign _2673 = _2307[5:5];
    assign _2672 = _2307[4:4];
    assign _2671 = _2307[3:3];
    assign _2670 = _2307[2:2];
    assign _2669 = _2307[1:1];
    assign _393 = pins_hn;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2307 <= _1892;
        else
            _2307 <= _393;
    end
    assign _2668 = _2307[0:0];
    always @* begin
        case (_2608)
        0:
            _2676 = _2668;
        1:
            _2676 = _2669;
        2:
            _2676 = _2670;
        3:
            _2676 = _2671;
        4:
            _2676 = _2672;
        5:
            _2676 = _2673;
        6:
            _2676 = _2674;
        default:
            _2676 = _2675;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2679 <= _1655;
        else
            _2679 <= _2676;
    end
    assign _2680 = _2679 == _2620;
    assign _2699 = ~ g_hoff_0;
    assign _2700 = _2699 & _2680;
    assign _2750 = _2700 ? _2749 : _2747;
    assign _2741 = _2704[17:0];
    assign _2739 = _2704[18:18];
    assign _2740 = ~ _2739;
    assign _2742 = { _2740,
                     _2741 };
    assign _2737 = _2734[17:0];
    assign _2728 = _2651[15:1];
    assign _2729 = { _1655,
                     _2728 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2732 <= _1784;
        else
            _2732 <= _2729;
    end
    assign _2734 = { gnd,
                     _2732,
                     _1883 };
    assign _2735 = _2734[18:18];
    assign _2736 = ~ _2735;
    assign _2738 = { _2736,
                     _2737 };
    assign _2743 = _2738 < _2742;
    assign _8626 = _2743 | _2750;
    assign _8627 = _2726 & _8626;
    assign _8632 = _8627 ? _8631 : _8630;
    assign _8633 = _2636 ? _2680 : _8632;
    assign _8635 = _2878 ? _1655 : _8633;
    assign _394 = _8635;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hoff_0 <= _1655;
        else
            g_hoff_0 <= _394;
    end
    assign _2682 = g_hoff_0 & _2681;
    assign _2698 = _2682 ? _2697 : _2696;
    assign _2704 = { _2698,
                     _2703,
                     vdd };
    assign _2705 = _2704[18:18];
    assign _2706 = ~ _2705;
    assign _2708 = { _2706,
                     _2707 };
    assign _2663 = _2660[17:0];
    assign _2656 = { _1663,
                     _2651 };
    assign _8643 = _413[1:1];
    assign _8644 = ~ _8643;
    assign _8639 = _1950[4:0];
    assign _8641 = _8639 == _3391;
    assign _8636 = _1950[5:5];
    assign _8638 = _8636 == _3999;
    assign _8642 = _8638 & _8641;
    assign _8645 = _8642 & _8644;
    assign _8646 = _8645 ? _1867 : _2650;
    assign _8647 = _5250 ? _8646 : _2650;
    assign _395 = _8647;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2650 <= _1892;
        else
            _2650 <= _395;
    end
    assign _8655 = _413[1:1];
    assign _8656 = ~ _8655;
    assign _8651 = _1950[4:0];
    assign _8653 = _8651 == _3397;
    assign _8648 = _1950[5:5];
    assign _8650 = _8648 == _3999;
    assign _8654 = _8650 & _8653;
    assign _8657 = _8654 & _8656;
    assign _8658 = _8657 ? _1867 : _2647;
    assign _8659 = _5250 ? _8658 : _2647;
    assign _396 = _8659;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2647 <= _1892;
        else
            _2647 <= _396;
    end
    assign _2651 = { _2647,
                     _2650 };
    assign _2652 = _2651[15:1];
    assign _2654 = { _3605,
                     _2652,
                     _3605 };
    assign _2657 = _2654 - _2656;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2660 <= _2356;
        else
            _2660 <= _2657;
    end
    assign _2661 = _2660[18:18];
    assign _2662 = ~ _2661;
    assign _2664 = { _2662,
                     _2663 };
    assign _2709 = _2664 < _2708;
    assign _2723 = _2709 & _2722;
    assign _1085 = g_mode == _3623;
    assign _2642 = _2069 | _1085;
    assign _2641 = _2627 & _2630;
    assign _2643 = _2641 & _2642;
    assign _2724 = _2643 & _2723;
    assign _2726 = _2724 & _2725;
    assign _8545 = _2726 | _2636;
    assign _8661 = _8545 ? _3999 : _5106;
    assign _8663 = _2811 ? _1655 : _8661;
    assign _8665 = _2878 ? _1655 : _8663;
    assign _397 = _8665;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5106 <= _1655;
        else
            _5106 <= _397;
    end
    assign _5102 = ~ _2604;
    assign _5103 = _2630 & _5102;
    assign _5107 = _5103 & _5106;
    assign _5109 = _5107 & _5108;
    assign _5113 = _5109 ? _5112 : _2620;
    assign _5101 = _2628 == _1883;
    assign _5117 = _5101 ? _5116 : _5113;
    assign _8666 = _2825 ? _6370 : g_sr_0;
    assign _8667 = _5126 ? g_sr_0 : _8666;
    assign _8668 = _2811 ? _8667 : g_sr_0;
    assign _8670 = _2878 ? _1784 : _8668;
    assign _398 = _8670;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_sr_0 <= _1784;
        else
            g_sr_0 <= _398;
    end
    assign _6369 = g_sr_0[14:0];
    assign _6370 = { _6369,
                     _5117 };
    assign _6378 = _6370 ^ _6377;
    assign _6386 = _6378 & _6385;
    assign _6388 = _6386 == _1784;
    assign _8678 = _413[1:1];
    assign _8679 = ~ _8678;
    assign _8674 = _1950[4:0];
    assign _8676 = _8674 == _3433;
    assign _8671 = _1950[5:5];
    assign _8673 = _8671 == _3999;
    assign _8677 = _8673 & _8676;
    assign _8680 = _8677 & _8679;
    assign _8681 = _8680 ? _1867 : _2860;
    assign _8682 = _5250 ? _8681 : _2860;
    assign _399 = _8682;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2860 <= _1892;
        else
            _2860 <= _399;
    end
    assign _6363 = _2860[6:6];
    assign _6364 = ~ _6363;
    assign _6365 = _6364 | g_hunt_0;
    assign _6389 = _6365 & _6388;
    assign _8684 = _6389 ? _1655 : g_hunt_0;
    assign _8685 = _2825 ? _8684 : g_hunt_0;
    assign _8686 = _5126 ? g_hunt_0 : _8685;
    assign _8687 = _2811 ? _8686 : g_hunt_0;
    assign _8689 = _2878 ? _8688 : _8687;
    assign _400 = _8689;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_hunt_0 <= _1655;
        else
            g_hunt_0 <= _400;
    end
    assign _6419 = ~ g_hunt_0;
    assign _6418 = _2811 & _2825;
    assign _6420 = _6418 & _6419;
    assign _6422 = _6420 & _6421;
    assign _6423 = _6422 & _2920;
    assign _8705 = _6423 ? _8704 : _8702;
    assign _2825 = ~ _2824;
    assign _8706 = _2825 ? _8705 : _8702;
    assign _8707 = _5126 ? _8702 : _8706;
    assign _8698 = g_left_0 - _6447;
    assign _8699 = g_data_left_0 ? g_left_0 : _8698;
    assign _8700 = _2824 ? g_left_0 : _8699;
    assign _8701 = _2921 ? _8700 : g_left_0;
    assign _8702 = _2913 ? _8701 : g_left_0;
    assign _8708 = _2811 ? _8707 : _8702;
    assign _8710 = _8696 ? _8709 : _8708;
    assign _8712 = _2878 ? _3306 : _8710;
    assign _401 = _8712;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_left_0 <= _3306;
        else
            g_left_0 <= _401;
    end
    assign _2919 = g_left_0 == _3306;
    assign _2920 = ~ _2919;
    assign _2914 = _2824 | g_data_left_0;
    assign _2921 = _2914 | _2920;
    assign _8717 = _2921 ? _8716 : g_cnt_0;
    assign _8718 = _2913 ? _8717 : g_cnt_0;
    assign _8724 = _2811 ? _8723 : _8718;
    assign _8726 = _2878 ? _1784 : _8724;
    assign _402 = _8726;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_cnt_0 <= _1784;
        else
            g_cnt_0 <= _402;
    end
    assign g_data_left_0 = g_cnt_0 < _2850;
    assign _4982 = ~ _2824;
    assign _4983 = _4982 & g_data_left_0;
    assign _4986 = _4983 & _4985;
    assign _5016 = _2913 & _4986;
    assign _5018 = _5016 & _5017;
    assign _8727 = ~ _2059;
    assign _8728 = _2055 & _8727;
    assign _8729 = _8728 & _5018;
    assign _8733 = _8729 ? _1655 : _8731;
    assign _7385 = f_lane_cmd == _5222;
    assign _7380 = _973[3:3];
    assign _7381 = _7380 ^ f_slot;
    assign _7382 = _524 & _7381;
    assign _7383 = ~ _7382;
    assign _7386 = _7383 & _7385;
    assign _8735 = _7386 ? _1655 : _8733;
    assign _7411 = _973[3:3];
    assign _7412 = _7411 ^ f_slot;
    assign _7413 = _524 & _7412;
    assign _7414 = ~ _7413;
    assign _7415 = ~ _7414;
    assign _7416 = _3699 | _7415;
    assign _7417 = _3698 & _7416;
    assign _7408 = f_lane_cmd == _3963;
    assign _7403 = _973[3:3];
    assign _7404 = _7403 ^ f_slot;
    assign _7405 = _524 & _7404;
    assign _7406 = ~ _7405;
    assign _7409 = _7406 & _7408;
    assign _7410 = _7409 | _3694;
    assign _7418 = _7410 | _7417;
    assign _7401 = f_lane_cmd == _5221;
    assign _7396 = _973[3:3];
    assign _7397 = _7396 ^ f_slot;
    assign _7398 = _524 & _7397;
    assign _7399 = ~ _7398;
    assign _7402 = _7399 & _7401;
    assign _7419 = _7402 | _7418;
    assign _8737 = _7419 ? _1655 : _8735;
    assign _403 = _8737;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2074 <= _1655;
        else
            _2074 <= _403;
    end
    assign _8739 = _2074 | _8738;
    assign _404 = _8739;
    assign _2896 = ~ _2059;
    assign _8747 = _413[1:1];
    assign _8748 = ~ _8747;
    assign _8743 = _1950[4:0];
    assign _8745 = _8743 == _3553;
    assign _8740 = _1950[5:5];
    assign _8742 = _8740 == _3999;
    assign _8746 = _8742 & _8745;
    assign _8749 = _8746 & _8748;
    assign _8750 = _8749 ? _1867 : _2054;
    assign _8751 = _5250 ? _8750 : _2054;
    assign _405 = _8751;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2054 <= _1892;
        else
            _2054 <= _405;
    end
    assign _2055 = _2054[7:7];
    assign _2897 = _2055 & _2896;
    assign _2898 = _2067 & _2897;
    assign _2899 = _2898 & _404;
    assign _2900 = _2069 | _2899;
    assign _2902 = _2900 & _2901;
    assign _2913 = _2902 & _2912;
    assign _8769 = _2913 ? _8768 : g_run_0;
    assign _8787 = _2811 ? _8786 : _8769;
    assign _8789 = _2878 ? _1663 : _8787;
    assign _406 = _8789;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_run_0 <= _1663;
        else
            g_run_0 <= _406;
    end
    assign _2823 = g_run_0 == _2822;
    assign _8797 = _413[1:1];
    assign _8798 = ~ _8797;
    assign _8793 = _1950[4:0];
    assign _8795 = _8793 == _3421;
    assign _8790 = _1950[5:5];
    assign _8792 = _8790 == _3999;
    assign _8796 = _8792 & _8795;
    assign _8799 = _8796 & _8798;
    assign _8800 = _8799 ? _1867 : _2814;
    assign _8801 = _5250 ? _8800 : _2814;
    assign _407 = _8801;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2814 <= _1892;
        else
            _2814 <= _407;
    end
    assign _2815 = _2814[1:0];
    assign _2817 = _2815 == _3605;
    assign _2818 = ~ _2817;
    assign _2824 = _2818 & _2823;
    assign _5126 = _2824 & _5125;
    assign _8814 = _5126 ? _8803 : _8813;
    assign _8803 = _2636 ? _1655 : g_slip_0;
    assign _8815 = _2811 ? _8814 : _8803;
    assign _8817 = _2878 ? _1655 : _8815;
    assign _408 = _8817;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_slip_0 <= _1655;
        else
            g_slip_0 <= _408;
    end
    assign _2628 = _2058[4:3];
    assign _2630 = _2628 == _1884;
    assign _2626 = ~ _2604;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2623 <= _1655;
        else
            _2623 <= _2620;
    end
    assign _2616 = _542[7:7];
    assign _2615 = _542[6:6];
    assign _2614 = _542[5:5];
    assign _2613 = _542[4:4];
    assign _2612 = _542[3:3];
    assign _2611 = _542[2:2];
    assign _2610 = _542[1:1];
    assign _2609 = _542[0:0];
    assign _8825 = _413[1:1];
    assign _8826 = ~ _8825;
    assign _8821 = _1950[4:0];
    assign _8823 = _8821 == _3415;
    assign _8818 = _1950[5:5];
    assign _8820 = _8818 == _3999;
    assign _8824 = _8820 & _8823;
    assign _8827 = _8824 & _8826;
    assign _8828 = _8827 ? _1867 : _2607;
    assign _8829 = _5250 ? _8828 : _2607;
    assign _409 = _8829;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2607 <= _1892;
        else
            _2607 <= _409;
    end
    assign _2608 = _2607[5:3];
    always @* begin
        case (_2608)
        0:
            _2617 = _2609;
        1:
            _2617 = _2610;
        2:
            _2617 = _2611;
        3:
            _2617 = _2612;
        4:
            _2617 = _2613;
        5:
            _2617 = _2614;
        6:
            _2617 = _2615;
        default:
            _2617 = _2616;
        endcase
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2620 <= _1655;
        else
            _2620 <= _2617;
    end
    assign _2624 = _2620 ^ _2623;
    assign _2625 = _2059 & _2624;
    assign _2627 = _2625 & _2626;
    assign _2631 = _2627 & _2630;
    assign _2632 = _2631 & _2069;
    assign _2636 = _2632 & g_slip_0;
    assign _2637 = ~ _2636;
    assign _2776 = _2637 & _2775;
    assign _8837 = _413[1:1];
    assign _8838 = ~ _8837;
    assign _8833 = _1950[4:0];
    assign _8835 = _8833 == _3559;
    assign _8830 = _1950[5:5];
    assign _8832 = _8830 == _3999;
    assign _8836 = _8832 & _8835;
    assign _8839 = _8836 & _8838;
    assign _8840 = _8839 ? _1867 : _2601;
    assign _8841 = _5250 ? _8840 : _2601;
    assign _410 = _8841;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2601 <= _1892;
        else
            _2601 <= _410;
    end
    assign _2602 = _2601[3:3];
    assign _2603 = _2059 & _2602;
    assign _2598 = _2058[1:1];
    assign _2604 = _2598 | _2603;
    assign _2810 = _2604 ? _2809 : _2776;
    assign _8849 = _413[1:1];
    assign _8850 = ~ _8849;
    assign _8845 = _1950[4:0];
    assign _8847 = _8845 == _3409;
    assign _8842 = _1950[5:5];
    assign _8844 = _8842 == _3999;
    assign _8848 = _8844 & _8847;
    assign _8851 = _8848 & _8850;
    assign _8852 = _8851 ? _1867 : _2058;
    assign _8853 = _5250 ? _8852 : _2058;
    assign _411 = _8853;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2058 <= _1892;
        else
            _2058 <= _411;
    end
    assign _2059 = _2058[0:0];
    assign _2069 = g_mode == _1884;
    assign _2597 = _2069 & _2059;
    assign _2811 = _2597 & _2810;
    assign _8917 = _2811 ? _8916 : _8863;
    assign _2891 = f_lane_cmd == _5221;
    assign _2886 = _973[3:3];
    assign _2887 = _2886 ^ f_slot;
    assign _2888 = _524 & _2887;
    assign _2889 = ~ _2888;
    assign _2892 = _2889 & _2891;
    assign _8919 = _2892 ? _3605 : _8917;
    assign _8695 = f_lane_cmd == _4025;
    assign _8690 = _973[3:3];
    assign _8691 = _8690 ^ f_slot;
    assign _8692 = _524 & _8691;
    assign _8693 = ~ _8692;
    assign _8696 = _8693 & _8695;
    assign _8926 = _8696 ? _8925 : _8919;
    assign _2877 = f_lane_cmd == _5222;
    assign _2872 = _973[3:3];
    assign _2873 = _2872 ^ f_slot;
    assign _2874 = _524 & _2873;
    assign _2875 = ~ _2874;
    assign _2878 = _2875 & _2877;
    assign _8933 = _2878 ? _8932 : _8926;
    assign _3811 = _973[3:3];
    assign _3812 = _3811 ^ f_slot;
    assign _3813 = _524 & _3812;
    assign _3814 = ~ _3813;
    assign _3815 = ~ _3814;
    assign _3816 = _3699 | _3815;
    assign _3817 = _3698 & _3816;
    assign _3808 = f_lane_cmd == _3963;
    assign _3803 = _973[3:3];
    assign _3804 = _3803 ^ f_slot;
    assign _3805 = _524 & _3804;
    assign _3806 = ~ _3805;
    assign _3809 = _3806 & _3808;
    assign _3810 = _3809 | _3694;
    assign _3818 = _3810 | _3817;
    assign _8935 = _3818 ? _3605 : _8933;
    assign _412 = _8935;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_mode <= _3605;
        else
            g_mode <= _412;
    end
    assign _2067 = g_mode == _1883;
    assign _2070 = _2067 | _2069;
    assign _8936 = { _2070,
                     _1998 };
    assign _413 = _8936;
    assign _8944 = _413[0:0];
    assign _8945 = ~ _8944;
    assign _8940 = _1950[4:0];
    assign _8942 = _8940 == _3409;
    assign _8937 = _1950[5:5];
    assign _8939 = _8937 == _1655;
    assign _8943 = _8939 & _8942;
    assign _8946 = _8943 & _8945;
    assign _8947 = _8946 ? _1867 : _1986;
    assign _5249 = _1851 == _5221;
    assign _5250 = _1850 & _5249;
    assign _8948 = _5250 ? _8947 : _1986;
    assign _414 = _8948;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1986 <= _1892;
        else
            _1986 <= _414;
    end
    assign _1987 = _1986[0:0];
    assign _3841 = ~ _1987;
    assign _3842 = _1997 & _3841;
    assign _3844 = _3842 & _3843;
    assign _3846 = _3844 & _3845;
    assign _3850 = _3846 & _3849;
    assign _3851 = _3850 & _2453;
    assign _3854 = _3851 & _3853;
    assign _8962 = _3854 ? _3605 : _8960;
    assign _9016 = _2454 ? _9015 : _8962;
    assign _2534 = f_lane_cmd == _5055;
    assign _2529 = _973[2:2];
    assign _2530 = _2529 ^ f_slot;
    assign _2531 = _524 & _2530;
    assign _2532 = ~ _2531;
    assign _2535 = _2532 & _2534;
    assign _9018 = _2535 ? _3605 : _9016;
    assign _7922 = f_lane_cmd == _5226;
    assign _7917 = _973[2:2];
    assign _7918 = _7917 ^ f_slot;
    assign _7919 = _524 & _7918;
    assign _7920 = ~ _7919;
    assign _7923 = _7920 & _7922;
    assign _9025 = _7923 ? _9024 : _9018;
    assign _2520 = f_lane_cmd == _4032;
    assign _2515 = _973[2:2];
    assign _2516 = _2515 ^ f_slot;
    assign _2517 = _524 & _2516;
    assign _2518 = ~ _2517;
    assign _2521 = _2518 & _2520;
    assign _9032 = _2521 ? _9031 : _9025;
    assign _3865 = _973[2:2];
    assign _3866 = _3865 ^ f_slot;
    assign _3867 = _524 & _3866;
    assign _3868 = ~ _3867;
    assign _3869 = ~ _3868;
    assign _3699 = _523[3:3];
    assign _3870 = _3699 | _3869;
    assign _3871 = _3698 & _3870;
    assign _3749 = _1223[90:88];
    assign _3748 = _1217[90:88];
    assign _3747 = _1211[90:88];
    assign _3746 = _593[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3746;
        1:
            f_w_tx_pin = _3747;
        2:
            f_w_tx_pin = _3748;
        default:
            f_w_tx_pin = _3749;
        endcase
    end
    assign _8949 = ~ _3743;
    assign _8950 = _1801 & _8949;
    assign _8952 = _8950 ? f_w_tx_pin : _1663;
    assign f_lane_cmd = _8952;
    assign _3862 = f_lane_cmd == _3963;
    assign _3857 = _973[2:2];
    assign _3858 = _3857 ^ f_slot;
    assign _3859 = _524 & _3858;
    assign _3860 = ~ _3859;
    assign _3863 = _3860 & _3862;
    assign _3864 = _3863 | _3694;
    assign _3872 = _3864 | _3871;
    assign _9034 = _3872 ? _3605 : _9032;
    assign _416 = _9034;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_mode_0 <= _3605;
        else
            g_mode_0 <= _416;
    end
    assign _1997 = g_mode_0 == _1884;
    assign _2234 = _1997 & _1987;
    assign _2454 = _2234 & _2453;
    assign _2469 = _2454 & _2468;
    assign _2474 = _2469 & _2473;
    assign _2495 = _2474 & g_data_left;
    assign _2508 = _2495 & _2507;
    assign g_rx_push_0 = _2508 & _2513;
    assign _2525 = g_rx_push_0 & _2524;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            g_push_r_0 <= _1655;
        else
            g_push_r_0 <= _2525;
    end
    assign _2582 = g_push_r_0 | _2581;
    assign _4737 = _2582 & _4736;
    assign _4750 = _4737 & _4749;
    assign _6746 = _4750 | _4801;
    assign _4738 = _1804[3:3];
    assign _6747 = _4738 & _6746;
    assign _417 = _6747;
    assign _5928 = _417 | _5927;
    assign _5930 = _5928 & _5929;
    assign _9035 = _5930 ^ _7643;
    assign _9041 = _9035 ? _9040 : _418;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9044 <= _3306;
        else
            _9044 <= _9041;
    end
    assign _418 = _9044;
    assign f_tx_empty = _418 == _3306;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _988 <= vdd;
        else
            _988 <= f_tx_empty;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9047 <= _3605;
        else
            if (f_slot)
                _9047 <= _420;
    end
    assign _419 = _9047;
    assign _9054 = ~ f_slot;
    assign _9049 = _523[1:0];
    assign _9048 = _1804[1:0];
    assign _9050 = f_slot ? _9049 : _9048;
    assign _9051 = f_start_ok ? _9050 : _422;
    assign _420 = _9051;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9055 <= _3605;
        else
            if (_9054)
                _9055 <= _420;
    end
    assign _421 = _9055;
    assign _9056 = f_slot ? _419 : _421;
    assign _422 = _9056;
    assign _983 = _422 == _1883;
    assign _984 = ~ _983;
    assign _989 = _984 | _988;
    assign _9062 = _1867[5:0];
    assign _9060 = ~ _496;
    assign _9058 = _1950 == _5272;
    assign _9059 = _3938 & _9058;
    assign _9061 = _9059 & _9060;
    assign _9063 = _9061 ? _9062 : _973;
    assign _423 = _9063;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _973 <= _3306;
        else
            _973 <= _423;
    end
    assign _974 = _973[0:0];
    assign _979 = _974 ^ f_slot;
    assign _980 = _524 & _979;
    assign _981 = ~ _980;
    assign _990 = _981 ? f_tx_empty : _989;
    assign _9080 = ~ _990;
    assign _4957 = _4935 == _1884;
    assign _4955 = _4935 == _1883;
    assign _4958 = _4955 | _4957;
    assign _2955 = _1223[102:100];
    assign _2954 = _1217[102:100];
    assign _2953 = _1211[102:100];
    assign _2952 = _593[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2952;
        1:
            f_w_rx_pin = _2953;
        2:
            f_w_rx_pin = _2954;
        default:
            f_w_rx_pin = _2955;
        endcase
    end
    assign _4950 = f_w_rx_pin[1:0];
    assign _4952 = _4950 == _3623;
    assign _3742 = _1223[87:87];
    assign _3741 = _1217[87:87];
    assign _3740 = _1211[87:87];
    assign _3739 = _593[87:87];
    always @* begin
        case (f_winner)
        0:
            _3743 = _3739;
        1:
            _3743 = _3740;
        2:
            _3743 = _3741;
        default:
            _3743 = _3742;
        endcase
    end
    assign _4948 = ~ _3743;
    assign _2962 = _1223[97:96];
    assign _2961 = _1217[97:96];
    assign _2960 = _1211[97:96];
    assign _2959 = _593[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2959;
        1:
            f_w_rx_op = _2960;
        2:
            f_w_rx_op = _2961;
        default:
            f_w_rx_op = _2962;
        endcase
    end
    assign _4946 = f_w_rx_op == _3605;
    assign _9070 = _1867[3:0];
    assign _9069 = _1867[7:6];
    assign _9071 = { _9069,
                     _9070 };
    assign _9067 = ~ _496;
    assign _9065 = _1950 == _5281;
    assign _9066 = _3938 & _9065;
    assign _9068 = _9066 & _9067;
    assign _9072 = _9068 ? _9071 : _2136;
    assign _424 = _9072;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2136 <= _3306;
        else
            _2136 <= _424;
    end
    assign _2951 = _2136[5:5];
    assign _4944 = _2951 & _1801;
    assign _4947 = _4944 & _4946;
    assign _4949 = _4947 & _4948;
    assign _4953 = _4949 & _4952;
    assign f_tb_load = _4953 & _4958;
    assign _9079 = ~ f_tb_load;
    assign _9081 = _9079 & _9080;
    assign _9083 = _9081 & _9082;
    assign _9076 = f_a_tx_op == _1884;
    assign _4936 = _658[28:27];
    assign _4934 = _1223[95:94];
    assign _4933 = _1217[95:94];
    assign _4932 = _1211[95:94];
    assign _4931 = _593[95:94];
    always @* begin
        case (f_winner)
        0:
            _4935 = _4931;
        1:
            _4935 = _4932;
        2:
            _4935 = _4933;
        default:
            _4935 = _4934;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4936 : _4935;
    assign _9074 = f_a_tx_op == _1883;
    assign _9077 = _9074 | _9076;
    assign _9078 = f_act_en & _9077;
    assign _9084 = _9078 ? _9083 : f_tx_last;
    assign _425 = _9084;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9087 <= _1655;
        else
            _9087 <= _425;
    end
    assign _9091 = _524 ? _9090 : _9087;
    assign f_tx_last = _9091;
    assign _1353 = _1211[62:62];
    assign _1352 = _1350 == _3952;
    assign _1354 = _1352 & _1353;
    assign _1355 = _1354 & f_tx_last;
    assign _1356 = ~ _1355;
    assign _1350 = _1211[61:58];
    always @* begin
        case (_1350)
        0:
            _1357 = _1356;
        1:
            _1357 = _968;
        2:
            _1357 = _969;
        3:
            _1357 = _970;
        4:
            _1357 = _990;
        5:
            _1357 = _997;
        6:
            _1357 = f_flag6;
        7:
            _1357 = f_match_a;
        8:
            _1357 = _1056;
        9:
            _1357 = _1064;
        10:
            _1357 = _1072;
        11:
            _1357 = _1080;
        12:
            _1357 = _1090;
        13:
            _1357 = f_flag13;
        14:
            _1357 = _1128;
        default:
            _1357 = f_flag15;
        endcase
    end
    assign _1358 = _1357 ^ _1353;
    assign _1345 = _1211[57:42];
    assign _1347 = _1345 == _1650;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1340 <= _1739;
        else
            _1340 <= _1337;
    end
    assign _1331 = _637[105:90];
    assign _1330 = _432[105:90];
    assign _1328 = f_beat == _5055;
    assign _1329 = f_in_fetch & _1328;
    assign _1332 = _1329 ? _1331 : _1330;
    assign _1333 = { gnd,
                     _1332 };
    assign _1334 = _1333 + _1312;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1337 <= _1739;
        else
            _1337 <= _1334;
    end
    assign _1341 = _524 ? _1340 : _1337;
    assign _1342 = _1341 < _1259;
    assign _1343 = ~ _1342;
    assign _1323 = _1211[41:26];
    assign _1325 = _1323 == _1784;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1319 <= _1739;
        else
            _1319 <= _1316;
    end
    assign _1312 = { _1711,
                     _1311 };
    assign _1264 = _637[89:74];
    assign _1263 = _432[89:74];
    assign _1261 = f_beat == _5055;
    assign _1262 = f_in_fetch & _1261;
    assign _1265 = _1262 ? _1264 : _1263;
    assign _1266 = { gnd,
                     _1265 };
    assign _1313 = _1266 + _1312;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1316 <= _1739;
        else
            _1316 <= _1313;
    end
    assign _1320 = _524 ? _1319 : _1316;
    assign _1259 = { gnd,
                     _1256 };
    assign _1321 = _1259 < _1320;
    assign _1322 = ~ _1321;
    assign _1326 = _1322 | _1325;
    assign _1344 = _1326 & _1343;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9127 <= _1784;
        else
            _9127 <= _9124;
    end
    assign _9118 = { _1670,
                     _9117 };
    assign _9111 = f_pre_fix & f_tick;
    assign _9112 = { _9345,
                     _9111 };
    assign _9108 = _428 + _9342;
    assign _9104 = _428 == _1650;
    assign _9105 = ~ _9104;
    assign _9106 = f_tick & _9105;
    assign _9109 = _9106 ? _9108 : _428;
    assign _9101 = f_ent_rst[2:2];
    assign _9102 = f_pre_fix & _9101;
    assign _9113 = _9102 ? _9112 : _9109;
    assign _9099 = f_a_rst[2:2];
    assign _9100 = f_act_en & _9099;
    assign _9119 = _9100 ? _9118 : _9113;
    assign _9121 = f_start_ok ? _1784 : _9119;
    assign _427 = _9121;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9124 <= _1784;
        else
            _9124 <= _427;
    end
    assign _9128 = _524 ? _9127 : _9124;
    assign _428 = _9128;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9300 <= _1784;
        else
            _9300 <= _9297;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1632 <= _1663;
        else
            _1632 <= _1629;
    end
    assign _1618 = _1588[0:0];
    assign _1620 = _1618 ? _914 : _1663;
    assign _1615 = _1588[1:1];
    assign _1617 = _1615 ? _884 : _1663;
    assign _1621 = _1617 < _1620;
    assign _1622 = _1621 ? _1620 : _1617;
    assign _1610 = _1588[2:2];
    assign _1612 = _1610 ? _852 : _1663;
    assign _1607 = _1588[3:3];
    assign _1609 = _1607 ? _822 : _1663;
    assign _1613 = _1609 < _1612;
    assign _1614 = _1613 ? _1612 : _1609;
    assign _1623 = _1614 < _1622;
    assign _1624 = _1623 ? _1622 : _1614;
    assign _1600 = _1588[4:4];
    assign _1602 = _1600 ? _788 : _1663;
    assign _1597 = _1588[5:5];
    assign _1599 = _1597 ? _758 : _1663;
    assign _1603 = _1599 < _1602;
    assign _1604 = _1603 ? _1602 : _1599;
    assign _1592 = _1588[6:6];
    assign _1594 = _1592 ? _726 : _1663;
    assign _1587 = _637[39:32];
    assign _1586 = _467[39:32];
    assign _1584 = f_beat == _3963;
    assign _1585 = f_in_fetch & _1584;
    assign _1588 = _1585 ? _1587 : _1586;
    assign _1589 = _1588[7:7];
    assign _1591 = _1589 ? _696 : _1663;
    assign _1595 = _1591 < _1594;
    assign _1596 = _1595 ? _1594 : _1591;
    assign _1605 = _1596 < _1604;
    assign _1606 = _1605 ? _1604 : _1596;
    assign _1625 = _1606 < _1624;
    assign _1626 = _1625 ? _1624 : _1606;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1629 <= _1663;
        else
            _1629 <= _1626;
    end
    assign f_adjage3 = _524 ? _1632 : _1629;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1539 <= _1663;
        else
            _1539 <= _1536;
    end
    assign _1471 = _1441[0:0];
    assign _1473 = _1471 ? _914 : _1663;
    assign _1468 = _1441[1:1];
    assign _1470 = _1468 ? _884 : _1663;
    assign _1474 = _1470 < _1473;
    assign _1475 = _1474 ? _1473 : _1470;
    assign _1463 = _1441[2:2];
    assign _1465 = _1463 ? _852 : _1663;
    assign _1460 = _1441[3:3];
    assign _1462 = _1460 ? _822 : _1663;
    assign _1466 = _1462 < _1465;
    assign _1467 = _1466 ? _1465 : _1462;
    assign _1476 = _1467 < _1475;
    assign _1477 = _1476 ? _1475 : _1467;
    assign _1453 = _1441[4:4];
    assign _1455 = _1453 ? _788 : _1663;
    assign _1450 = _1441[5:5];
    assign _1452 = _1450 ? _758 : _1663;
    assign _1456 = _1452 < _1455;
    assign _1457 = _1456 ? _1455 : _1452;
    assign _1445 = _1441[6:6];
    assign _1447 = _1445 ? _726 : _1663;
    assign _1440 = _637[55:48];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9136 <= _9389;
        else
            _9136 <= _3246;
    end
    assign _9131 = f_beat == _5226;
    assign _9132 = _9131 ? _637 : _430;
    assign _9129 = _495 == _1883;
    assign _9133 = _9129 ? _9132 : _430;
    assign _429 = _9133;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3246 <= _9389;
        else
            _3246 <= _429;
    end
    assign _9137 = _524 ? _9136 : _3246;
    assign _430 = _9137;
    assign _1439 = _430[55:48];
    assign _1437 = f_beat == _5226;
    assign _1438 = f_in_fetch & _1437;
    assign _1441 = _1438 ? _1440 : _1439;
    assign _1442 = _1441[7:7];
    assign _1444 = _1442 ? _696 : _1663;
    assign _1448 = _1444 < _1447;
    assign _1449 = _1448 ? _1447 : _1444;
    assign _1458 = _1449 < _1457;
    assign _1459 = _1458 ? _1457 : _1449;
    assign _1478 = _1459 < _1477;
    assign _1479 = _1478 ? _1477 : _1459;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1536 <= _1663;
        else
            _1536 <= _1479;
    end
    assign f_adjage2 = _524 ? _1539 : _1536;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1371 <= _1663;
        else
            _1371 <= _1368;
    end
    assign _1303 = _1273[0:0];
    assign _1305 = _1303 ? _914 : _1663;
    assign _1300 = _1273[1:1];
    assign _1302 = _1300 ? _884 : _1663;
    assign _1306 = _1302 < _1305;
    assign _1307 = _1306 ? _1305 : _1302;
    assign _1295 = _1273[2:2];
    assign _1297 = _1295 ? _852 : _1663;
    assign _1292 = _1273[3:3];
    assign _1294 = _1292 ? _822 : _1663;
    assign _1298 = _1294 < _1297;
    assign _1299 = _1298 ? _1297 : _1294;
    assign _1308 = _1299 < _1307;
    assign _1309 = _1308 ? _1307 : _1299;
    assign _1285 = _1273[4:4];
    assign _1287 = _1285 ? _788 : _1663;
    assign _1282 = _1273[5:5];
    assign _1284 = _1282 ? _758 : _1663;
    assign _1288 = _1284 < _1287;
    assign _1289 = _1288 ? _1287 : _1284;
    assign _1277 = _1273[6:6];
    assign _1279 = _1277 ? _726 : _1663;
    assign _1272 = _637[71:64];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9145 <= _9389;
        else
            _9145 <= _3250;
    end
    assign _9140 = f_beat == _5055;
    assign _9141 = _9140 ? _637 : _432;
    assign _9138 = _495 == _1883;
    assign _9142 = _9138 ? _9141 : _432;
    assign _431 = _9142;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3250 <= _9389;
        else
            _3250 <= _431;
    end
    assign _9146 = _524 ? _9145 : _3250;
    assign _432 = _9146;
    assign _1271 = _432[71:64];
    assign _1269 = f_beat == _5055;
    assign _1270 = f_in_fetch & _1269;
    assign _1273 = _1270 ? _1272 : _1271;
    assign _1274 = _1273[7:7];
    assign _1276 = _1274 ? _696 : _1663;
    assign _1280 = _1276 < _1279;
    assign _1281 = _1280 ? _1279 : _1276;
    assign _1290 = _1281 < _1289;
    assign _1291 = _1290 ? _1289 : _1281;
    assign _1310 = _1291 < _1309;
    assign _1311 = _1310 ? _1309 : _1291;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1368 <= _1663;
        else
            _1368 <= _1311;
    end
    assign f_adjage1 = _524 ? _1371 : _1368;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1161 <= _1663;
        else
            _1161 <= _1158;
    end
    assign _912 = { _3605,
                    f_tick };
    assign _909 = { _3605,
                    f_tick };
    assign _906 = f_tage0 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9157 <= _1663;
        else
            _9157 <= _9154;
    end
    assign _9148 = _495 == _1884;
    assign _9150 = _9148 ? _1663 : f_tage0;
    assign _9147 = _495 == _1883;
    assign _9151 = _9147 ? _913 : _9150;
    assign _433 = _9151;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9154 <= _1663;
        else
            _9154 <= _433;
    end
    assign _9158 = _524 ? _9157 : _9154;
    assign f_tage0 = _9158;
    assign _901 = f_tage0 == _4025;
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
    assign _914 = _889 ? _913 : _1663;
    assign _886 = _647[0:0];
    assign _915 = _886 ? _914 : _1663;
    assign _882 = { _3605,
                    f_tick };
    assign _879 = { _3605,
                    f_tick };
    assign _876 = f_tage1 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9169 <= _1663;
        else
            _9169 <= _9166;
    end
    assign _9160 = _495 == _1884;
    assign _9162 = _9160 ? _1663 : f_tage1;
    assign _9159 = _495 == _1883;
    assign _9163 = _9159 ? _883 : _9162;
    assign _435 = _9163;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9166 <= _1663;
        else
            _9166 <= _435;
    end
    assign _9170 = _524 ? _9169 : _9166;
    assign f_tage1 = _9170;
    assign _871 = f_tage1 == _4025;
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
    assign _884 = _859 ? _883 : _1663;
    assign _856 = _647[1:1];
    assign _885 = _856 ? _884 : _1663;
    assign _916 = _885 < _915;
    assign _917 = _916 ? _915 : _885;
    assign _850 = { _3605,
                    f_tick };
    assign _847 = { _3605,
                    f_tick };
    assign _844 = f_tage2 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9181 <= _1663;
        else
            _9181 <= _9178;
    end
    assign _9172 = _495 == _1884;
    assign _9174 = _9172 ? _1663 : f_tage2;
    assign _9171 = _495 == _1883;
    assign _9175 = _9171 ? _851 : _9174;
    assign _437 = _9175;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9178 <= _1663;
        else
            _9178 <= _437;
    end
    assign _9182 = _524 ? _9181 : _9178;
    assign f_tage2 = _9182;
    assign _839 = f_tage2 == _4025;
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
    assign _852 = _827 ? _851 : _1663;
    assign _824 = _647[2:2];
    assign _853 = _824 ? _852 : _1663;
    assign _820 = { _3605,
                    f_tick };
    assign _817 = { _3605,
                    f_tick };
    assign _814 = f_tage3 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9193 <= _1663;
        else
            _9193 <= _9190;
    end
    assign _9184 = _495 == _1884;
    assign _9186 = _9184 ? _1663 : f_tage3;
    assign _9183 = _495 == _1883;
    assign _9187 = _9183 ? _821 : _9186;
    assign _439 = _9187;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9190 <= _1663;
        else
            _9190 <= _439;
    end
    assign _9194 = _524 ? _9193 : _9190;
    assign f_tage3 = _9194;
    assign _809 = f_tage3 == _4025;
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
    assign _822 = _797 ? _821 : _1663;
    assign _794 = _647[3:3];
    assign _823 = _794 ? _822 : _1663;
    assign _854 = _823 < _853;
    assign _855 = _854 ? _853 : _823;
    assign _918 = _855 < _917;
    assign _919 = _918 ? _917 : _855;
    assign _786 = { _3605,
                    f_tick };
    assign _783 = { _3605,
                    f_tick };
    assign _780 = f_tage4 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9205 <= _1663;
        else
            _9205 <= _9202;
    end
    assign _9196 = _495 == _1884;
    assign _9198 = _9196 ? _1663 : f_tage4;
    assign _9195 = _495 == _1883;
    assign _9199 = _9195 ? _787 : _9198;
    assign _441 = _9199;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9202 <= _1663;
        else
            _9202 <= _441;
    end
    assign _9206 = _524 ? _9205 : _9202;
    assign f_tage4 = _9206;
    assign _775 = f_tage4 == _4025;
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
    assign _788 = _763 ? _787 : _1663;
    assign _760 = _647[4:4];
    assign _789 = _760 ? _788 : _1663;
    assign _756 = { _3605,
                    f_tick };
    assign _753 = { _3605,
                    f_tick };
    assign _750 = f_tage5 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9217 <= _1663;
        else
            _9217 <= _9214;
    end
    assign _9208 = _495 == _1884;
    assign _9210 = _9208 ? _1663 : f_tage5;
    assign _9207 = _495 == _1883;
    assign _9211 = _9207 ? _757 : _9210;
    assign _443 = _9211;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9214 <= _1663;
        else
            _9214 <= _443;
    end
    assign _9218 = _524 ? _9217 : _9214;
    assign f_tage5 = _9218;
    assign _745 = f_tage5 == _4025;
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
    assign _758 = _733 ? _757 : _1663;
    assign _730 = _647[5:5];
    assign _759 = _730 ? _758 : _1663;
    assign _790 = _759 < _789;
    assign _791 = _790 ? _789 : _759;
    assign _724 = { _3605,
                    f_tick };
    assign _721 = { _3605,
                    f_tick };
    assign _718 = f_tage6 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9229 <= _1663;
        else
            _9229 <= _9226;
    end
    assign _9220 = _495 == _1884;
    assign _9222 = _9220 ? _1663 : f_tage6;
    assign _9219 = _495 == _1883;
    assign _9223 = _9219 ? _725 : _9222;
    assign _445 = _9223;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9226 <= _1663;
        else
            _9226 <= _445;
    end
    assign _9230 = _524 ? _9229 : _9226;
    assign f_tage6 = _9230;
    assign _713 = f_tage6 == _4025;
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
    assign _726 = _701 ? _725 : _1663;
    assign _698 = _647[6:6];
    assign _727 = _698 ? _726 : _1663;
    assign _694 = { _3605,
                    f_tick };
    assign _691 = { _3605,
                    f_tick };
    assign _688 = f_tage7 + _4032;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9241 <= _1663;
        else
            _9241 <= _9238;
    end
    assign _9232 = _495 == _1884;
    assign _9234 = _9232 ? _1663 : f_tage7;
    assign _9231 = _495 == _1883;
    assign _9235 = _9231 ? _695 : _9234;
    assign _447 = _9235;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9238 <= _1663;
        else
            _9238 <= _447;
    end
    assign _9242 = _524 ? _9241 : _9238;
    assign f_tage7 = _9242;
    assign _674 = f_tage7 == _4025;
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
    assign _696 = _651 ? _695 : _1663;
    assign _646 = _637[87:80];
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9250 <= _9389;
        else
            _9250 <= _3254;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _636 <= _9389;
        else
            _636 <= _481;
    end
    assign _637 = _524 ? _636 : _481;
    assign _9245 = f_beat == _4032;
    assign _9246 = _9245 ? _637 : _450;
    assign _9243 = _495 == _1883;
    assign _9247 = _9243 ? _9246 : _450;
    assign _449 = _9247;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3254 <= _9389;
        else
            _3254 <= _449;
    end
    assign _9251 = _524 ? _9250 : _3254;
    assign _450 = _9251;
    assign _645 = _450[87:80];
    assign _643 = f_beat == _4032;
    assign _644 = f_in_fetch & _643;
    assign _647 = _644 ? _646 : _645;
    assign _648 = _647[7:7];
    assign _697 = _648 ? _696 : _1663;
    assign _728 = _697 < _727;
    assign _729 = _728 ? _727 : _697;
    assign _792 = _729 < _791;
    assign _793 = _792 ? _791 : _729;
    assign _920 = _793 < _919;
    assign _921 = _920 ? _919 : _793;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1158 <= _1663;
        else
            _1158 <= _921;
    end
    assign f_adjage0 = _524 ? _1161 : _1158;
    always @* begin
        case (f_winner)
        0:
            _9115 = f_adjage0;
        1:
            _9115 = f_adjage1;
        2:
            _9115 = f_adjage2;
        default:
            _9115 = f_adjage3;
        endcase
    end
    assign _9117 = f_entry_now ? _1663 : _9115;
    assign _9291 = { _1670,
                     _9117 };
    assign _9287 = f_pre_fix & f_tick;
    assign _9288 = { _9345,
                     _9287 };
    assign _9284 = _456 + _9342;
    assign _9280 = _456 == _1650;
    assign _9281 = ~ _9280;
    assign _683 = 9'b111111111;
    assign _684 = _452 == _683;
    assign _680 = _452[5:0];
    assign _682 = _680 == _6567;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9261 <= _6129;
        else
            _9261 <= _9258;
    end
    assign _9252 = 9'b000000001;
    assign _9253 = _452 + _9252;
    assign _9255 = f_start_ok ? _6129 : _9253;
    assign _451 = _9255;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9258 <= _6129;
        else
            _9258 <= _451;
    end
    assign _9262 = _524 ? _9261 : _9258;
    assign _452 = _9262;
    assign _677 = _452[2:0];
    assign _679 = _677 == _4025;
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
    assign _9282 = f_tick & _9281;
    assign _9285 = _9282 ? _9284 : _456;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9273 <= _1663;
        else
            _9273 <= _9270;
    end
    assign _9264 = _1801 ? _9096 : _1663;
    assign _9265 = f_in_eval ? _9264 : f_ent_rst;
    assign _9267 = f_start_ok ? _4025 : _9265;
    assign _453 = _9267;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9270 <= _1663;
        else
            _9270 <= _453;
    end
    assign _9274 = _524 ? _9273 : _9270;
    assign f_ent_rst = _9274;
    assign _9277 = f_ent_rst[1:1];
    assign _659 = _658[63:62];
    assign _661 = _659 == _3605;
    assign _662 = ~ _661;
    assign _656 = f_beat == _5055;
    assign _653 = _572[4:4];
    assign _654 = _653 & f_in_fetch;
    assign _657 = _654 & _656;
    assign f_pre_fix = _657 & _662;
    assign _9278 = f_pre_fix & _9277;
    assign _9289 = _9278 ? _9288 : _9285;
    assign _9275 = f_a_rst[1:1];
    assign _9276 = f_act_en & _9275;
    assign _9292 = _9276 ? _9291 : _9289;
    assign _9294 = f_start_ok ? _1784 : _9292;
    assign _455 = _9294;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9297 <= _1784;
        else
            _9297 <= _455;
    end
    assign _9301 = _524 ? _9300 : _9297;
    assign _456 = _9301;
    assign _1255 = _1211[25:24];
    always @* begin
        case (_1255)
        0:
            _1256 = f_clk0;
        1:
            _1256 = _456;
        2:
            _1256 = _428;
        default:
            _1256 = _428;
        endcase
    end
    assign _1258 = _1256 == _1650;
    assign _1348 = _1258 ? _1347 : _1344;
    assign _611 = { f_in_eval,
                    f_in_eval };
    assign _612 = { _611,
                    _611 };
    assign _613 = { _612,
                    _612 };
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9318 <= _1892;
        else
            _9318 <= _9315;
    end
    assign _1223 = f_rec[511:400];
    assign f_chgmask3 = _1223[23:16];
    assign _1217 = f_rec[399:288];
    assign f_chgmask2 = _1217[23:16];
    assign f_chgmask0 = _593[23:16];
    always @* begin
        case (f_winner)
        0:
            _9308 = f_chgmask0;
        1:
            _9308 = f_chgmask1;
        2:
            _9308 = f_chgmask2;
        default:
            _9308 = f_chgmask3;
        endcase
    end
    assign _9309 = _1801 ? _9308 : _1892;
    assign _9310 = ~ _9309;
    assign f_watch = _658[57:50];
    assign _9305 = ~ f_watch;
    assign _9306 = f_changed_all & _9305;
    assign _9311 = _9306 & _9310;
    assign _9302 = _572[0:0];
    assign _9303 = f_in_eval & _9302;
    assign _9312 = _9303 ? _9311 : _1892;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9315 <= _1892;
        else
            _9315 <= _9312;
    end
    assign _9319 = _524 ? _9318 : _9315;
    assign f_kept = _9319;
    assign _614 = f_kept & _613;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _607 <= _1892;
        else
            _607 <= _548;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _548 <= _1892;
        else
            _548 <= f_pins_s;
    end
    assign _608 = _524 ? _607 : _548;
    assign f_chg_now = f_pins_s ^ _608;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9332 <= _1892;
        else
            _9332 <= _9329;
    end
    assign _9321 = _495 == _1884;
    assign _9323 = _9321 ? _1892 : f_changed;
    assign _9320 = _495 == _1883;
    assign _9324 = _9320 ? f_changed_all : _9323;
    assign _9326 = f_start_ok ? _1892 : _9324;
    assign _458 = _9326;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9329 <= _1892;
        else
            _9329 <= _458;
    end
    assign _9333 = _524 ? _9332 : _9329;
    assign f_changed = _9333;
    assign _610 = f_changed | f_chg_now;
    assign f_changed_all = _610 | _614;
    assign _1249 = f_changed_all & f_chgmask1;
    assign _1251 = _1249 == _1892;
    assign _1252 = ~ _1251;
    assign f_chgmask1 = _1211[23:16];
    assign _1248 = f_chgmask1 == _1892;
    assign _1253 = _1248 | _1252;
    assign _1242 = _1211[7:0];
    assign _1240 = _1211[15:8];
    assign _461 = pins_in;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _542 <= _1892;
        else
            _542 <= _461;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_pins_s <= _1892;
        else
            f_pins_s <= _542;
    end
    assign _1241 = f_pins_s ^ _1240;
    assign _1243 = _1241 & _1242;
    assign _1245 = _1243 == _1892;
    assign _1211 = f_rec[287:176];
    assign f_valid1 = _1211[111:111];
    assign _1246 = f_valid1 & _1245;
    assign _1254 = _1246 & _1253;
    assign _1349 = _1254 & _1348;
    assign _1359 = _1349 & _1358;
    assign _1401 = _1359 & _1400;
    assign _1402 = f_in_eval & _1401;
    assign _1406 = _1402 & _1405;
    assign f_fire1 = _1406 & _1238;
    assign _1580 = f_fire1 ? _1883 : _1578;
    assign f_winner = f_fire0 ? _3605 : _1580;
    always @* begin
        case (f_winner)
        0:
            _9096 = _9092;
        1:
            _9096 = _9093;
        2:
            _9096 = _9094;
        default:
            _9096 = _9095;
        endcase
    end
    assign f_a_rst = f_entry_now ? _9097 : _9096;
    assign _9334 = f_a_rst[0:0];
    assign _3703 = f_beat == _3963;
    assign f_in_fetch = _495 == _1883;
    assign f_entry_now = f_in_fetch & _3703;
    assign f_act_en = f_entry_now | _1801;
    assign _9335 = f_act_en & _9334;
    assign _9351 = _9335 ? _9350 : _9348;
    assign _9353 = f_start_ok ? _1784 : _9351;
    assign _462 = _9353;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9356 <= _1784;
        else
            _9356 <= _462;
    end
    assign _9360 = _524 ? _9359 : _9356;
    assign f_clk0 = _9360;
    assign _3270 = _658[33:32];
    always @* begin
        case (_3270)
        0:
            _3271 = f_clk0;
        1:
            _3271 = _456;
        2:
            _3271 = _428;
        default:
            _3271 = _428;
        endcase
    end
    assign _3269 = _658[49:34];
    assign _3272 = _3269 < _3271;
    assign _658 = f_rec[63:0];
    assign _3267 = _658[31:31];
    assign _3265 = ~ _1801;
    assign _3266 = f_in_eval & _3265;
    assign _3268 = _3266 & _3267;
    assign _3273 = _3268 & _3272;
    assign _3275 = _3273 & _3274;
    assign _3300 = _3275 | f_unexp_now;
    assign f_viol_now = _3300 | f_amb_now;
    assign _9366 = f_viol_now ? _9365 : f_beat;
    assign _9369 = _1801 ? _9368 : _9366;
    assign _9362 = _495 == _1884;
    assign _9370 = _9362 ? _9369 : f_beat;
    assign _9361 = _495 == _1883;
    assign _9373 = _9361 ? _9372 : _9370;
    assign _9375 = f_start_ok ? _1663 : _9373;
    assign _464 = _9375;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9378 <= _1663;
        else
            _9378 <= _464;
    end
    assign _9382 = _524 ? _9381 : _9378;
    assign f_beat = _9382;
    assign _9385 = f_beat == _3963;
    assign _9386 = _9385 ? _637 : _467;
    assign _9383 = _495 == _1883;
    assign _9387 = _9383 ? _9386 : _467;
    assign _466 = _9387;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3242 <= _9389;
        else
            _3242 <= _466;
    end
    assign _9391 = _524 ? _9390 : _3242;
    assign _467 = _9391;
    assign f_rec = { _467,
                     _430,
                     _432,
                     _450 };
    assign _593 = f_rec[175:64];
    assign f_valid0 = _593[111:111];
    assign _601 = f_valid0 & _600;
    assign _621 = _601 & _620;
    assign _959 = _621 & _958;
    assign _1147 = _959 & _1146;
    assign _1199 = _1147 & _1198;
    assign _1200 = f_in_eval & _1199;
    assign _1206 = _1200 & _1205;
    assign f_fire0 = _1206 & _1238;
    assign _1683 = f_fire0 | f_fire1;
    assign _1684 = _1683 | f_fire2;
    assign _1801 = _1684 | f_fire3;
    assign _9392 = ~ _1801;
    assign f_in_eval = _495 == _1884;
    assign _9393 = f_in_eval & _9392;
    assign _9394 = _9393 & f_viol_now;
    assign _9401 = _9394 & _9400;
    assign _468 = _9401;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3697 <= _1655;
        else
            _3697 <= _468;
    end
    assign _3698 = _524 & _3697;
    assign _3700 = _3698 & _3699;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3692 <= _1655;
        else
            _3692 <= _3689;
    end
    assign _3693 = _524 & _3692;
    assign _9404 = _1867[1:1];
    assign _9403 = _4897 == _3952;
    assign _9405 = _9403 ? _9404 : _1655;
    assign _9406 = _4895 ? _9405 : _1655;
    assign _469 = _9406;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3689 <= _1655;
        else
            _3689 <= _469;
    end
    assign _3694 = _3689 | _3693;
    assign f_stop_me = _3694 | _3700;
    assign _9698 = f_stop_me ? _3605 : _9696;
    assign _3681 = _3680 & _524;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3684 <= _1655;
        else
            _3684 <= _3681;
    end
    assign _3685 = f_slot & _3684;
    assign _3675 = _3674 & f_slot;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3678 <= _1655;
        else
            _3678 <= _3675;
    end
    assign _9408 = _4897 == _5043;
    assign _9409 = _9408 ? _1867 : _1804;
    assign _9410 = _4895 ? _9409 : _1804;
    assign _470 = _9410;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1804 <= _1892;
        else
            _1804 <= _470;
    end
    assign _1805 = _1804[2:2];
    assign _9420 = 8'b11111101;
    assign _9421 = _1867 & _9420;
    assign _9416 = _1950[3:0];
    assign _9418 = _9416 == _5415;
    assign _9413 = _1950[4:4];
    assign _9414 = ~ _9413;
    assign _9411 = _1950[5:5];
    assign _9412 = _3942 & _9411;
    assign _9415 = _9412 & _9414;
    assign _9419 = _9415 & _9418;
    assign _9422 = _9419 ? _9421 : _572;
    assign _471 = _9422;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _572 <= _1892;
        else
            _572 <= _471;
    end
    assign _3671 = _572[5:5];
    assign _3672 = _3671 & _1805;
    assign _3673 = ~ _3672;
    assign _9426 = _1867[5:0];
    assign _9423 = 16'b0000000001010100;
    assign _9424 = _1950 == _9423;
    assign _9425 = _3938 & _9424;
    assign _9427 = _9425 ? _9426 : _3664;
    assign _472 = _9427;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3664 <= _3306;
        else
            _3664 <= _472;
    end
    assign _3665 = { gnd,
                     _3664 };
    assign _3666 = _3665 < _2035;
    assign _9431 = _1867[5:0];
    assign _9428 = 16'b0000000001010011;
    assign _9429 = _1950 == _9428;
    assign _9430 = _3938 & _9429;
    assign _9432 = _9430 ? _9431 : _3659;
    assign _473 = _9432;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3659 <= _3306;
        else
            _3659 <= _473;
    end
    assign _3660 = { gnd,
                     _3659 };
    assign _3661 = _3660 < _2035;
    assign _3667 = _3661 & _3666;
    assign _3656 = ~ _524;
    assign _3668 = _3656 | _3667;
    assign _9435 = _1867[5:0];
    assign _9433 = 4'b0011;
    assign _9434 = _4897 == _9433;
    assign _9436 = _9434 ? _9435 : _3652;
    assign _9437 = _4895 ? _9436 : _3652;
    assign _474 = _9437;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3652 <= _3306;
        else
            _3652 <= _474;
    end
    assign _3653 = { gnd,
                     _3652 };
    assign _3654 = _3653 < _2035;
    assign _9440 = _1867[5:0];
    assign _9439 = _4897 == _5038;
    assign _9441 = _9439 ? _9440 : _3647;
    assign _9442 = _4895 ? _9441 : _3647;
    assign _475 = _9442;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3647 <= _3306;
        else
            _3647 <= _475;
    end
    assign gnd = 1'b0;
    assign _3648 = { gnd,
                     _3647 };
    assign _3649 = _3648 < _2035;
    assign _3655 = _3649 & _3654;
    assign _3669 = _3655 & _3668;
    assign _9449 = _9448 ? _1867 : _9445;
    assign _9450 = _5036 ? _9449 : _9445;
    assign _476 = _9450;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9445 <= _1892;
        else
            _9445 <= _476;
    end
    assign _9457 = _9456 ? _1867 : _9453;
    assign _9458 = _5036 ? _9457 : _9453;
    assign _477 = _9458;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9453 <= _1892;
        else
            _9453 <= _477;
    end
    assign _9465 = _9464 ? _1867 : _9461;
    assign _9466 = _5036 ? _9465 : _9461;
    assign _478 = _9466;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9461 <= _1892;
        else
            _9461 <= _478;
    end
    assign _9473 = _9472 ? _1867 : _9469;
    assign _9474 = _5036 ? _9473 : _9469;
    assign _479 = _9474;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9469 <= _1892;
        else
            _9469 <= _479;
    end
    assign _9661 = { _9469,
                     _9461,
                     _9453,
                     _9445 };
    assign _9659 = 32'b11111111111111111111111111111111;
    assign _9589 = 32'b11101101101110001000001100100000;
    assign _9587 = _9581[31:1];
    assign _9588 = { _1655,
                     _9587 };
    assign _9590 = _9588 ^ _9589;
    assign _9584 = _9581[31:1];
    assign _9585 = { _1655,
                     _9584 };
    assign _9577 = _9571[31:1];
    assign _9578 = { _1655,
                     _9577 };
    assign _9580 = _9578 ^ _9589;
    assign _9574 = _9571[31:1];
    assign _9575 = { _1655,
                     _9574 };
    assign _9567 = _9561[31:1];
    assign _9568 = { _1655,
                     _9567 };
    assign _9570 = _9568 ^ _9589;
    assign _9564 = _9561[31:1];
    assign _9565 = { _1655,
                     _9564 };
    assign _9557 = _9551[31:1];
    assign _9558 = { _1655,
                     _9557 };
    assign _9560 = _9558 ^ _9589;
    assign _9554 = _9551[31:1];
    assign _9555 = { _1655,
                     _9554 };
    assign _9547 = _9541[31:1];
    assign _9548 = { _1655,
                     _9547 };
    assign _9550 = _9548 ^ _9589;
    assign _9544 = _9541[31:1];
    assign _9545 = { _1655,
                     _9544 };
    assign _9537 = _9531[31:1];
    assign _9538 = { _1655,
                     _9537 };
    assign _9540 = _9538 ^ _9589;
    assign _9534 = _9531[31:1];
    assign _9535 = { _1655,
                     _9534 };
    assign _9527 = _9521[31:1];
    assign _9528 = { _1655,
                     _9527 };
    assign _9530 = _9528 ^ _9589;
    assign _9524 = _9521[31:1];
    assign _9525 = { _1655,
                     _9524 };
    assign _9517 = _9511[31:1];
    assign _9518 = { _1655,
                     _9517 };
    assign _9520 = _9518 ^ _9589;
    assign _9514 = _9511[31:1];
    assign _9515 = { _1655,
                     _9514 };
    assign _9508 = _481[127:120];
    assign _9507 = _481[119:112];
    assign _9506 = _481[111:104];
    assign _9505 = _481[103:96];
    assign _9504 = _481[95:88];
    assign _9503 = _481[87:80];
    assign _9502 = _481[79:72];
    assign _9501 = _481[71:64];
    assign _9500 = _481[63:56];
    assign _9499 = _481[55:48];
    assign _9498 = _481[47:40];
    assign _9497 = _481[39:32];
    assign _9496 = _481[31:24];
    assign _9495 = _481[23:16];
    assign _9494 = _481[15:8];
    assign _481 = ram_rec_rdata;
    assign _9493 = _481[7:0];
    assign _9490 = f_sw_cnt[3:0];
    assign _9492 = _9490 - _5043;
    always @* begin
        case (_9492)
        0:
            _9509 = _9493;
        1:
            _9509 = _9494;
        2:
            _9509 = _9495;
        3:
            _9509 = _9496;
        4:
            _9509 = _9497;
        5:
            _9509 = _9498;
        6:
            _9509 = _9499;
        7:
            _9509 = _9500;
        8:
            _9509 = _9501;
        9:
            _9509 = _9502;
        10:
            _9509 = _9503;
        11:
            _9509 = _9504;
        12:
            _9509 = _9505;
        13:
            _9509 = _9506;
        14:
            _9509 = _9507;
        default:
            _9509 = _9508;
        endcase
    end
    assign _9510 = { _577,
                     _9509 };
    assign _9487 = f_sw_cnt == _1670;
    assign _9488 = ~ _9487;
    assign _9592 = _9488 ? _9591 : _9485;
    assign _9485 = _9480 ? _9659 : _9483;
    assign _9593 = f_sweeping ? _9592 : _9485;
    assign _482 = _9593;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9483 <= _9659;
        else
            _9483 <= _482;
    end
    assign _9511 = _9483 ^ _9510;
    assign _9512 = _9511[0:0];
    assign _9521 = _9512 ? _9520 : _9515;
    assign _9522 = _9521[0:0];
    assign _9531 = _9522 ? _9530 : _9525;
    assign _9532 = _9531[0:0];
    assign _9541 = _9532 ? _9540 : _9535;
    assign _9542 = _9541[0:0];
    assign _9551 = _9542 ? _9550 : _9545;
    assign _9552 = _9551[0:0];
    assign _9561 = _9552 ? _9560 : _9555;
    assign _9562 = _9561[0:0];
    assign _9571 = _9562 ? _9570 : _9565;
    assign _9572 = _9571[0:0];
    assign _9581 = _9572 ? _9580 : _9575;
    assign _9582 = _9581[0:0];
    assign _9591 = _9582 ? _9590 : _9585;
    assign _9660 = _9591 ^ _9659;
    assign f_sw_match = _9660 == _9661;
    assign _9663 = f_sw_last ? f_sw_match : _9658;
    assign _9665 = _9646 ? _1655 : _9663;
    assign _1972 = ~ f_sweeping;
    assign _1971 = _1970 & _532;
    assign f_store_we = _1971 & _1972;
    assign _9653 = f_store_we | _9643;
    assign _9654 = _9653 | f_spec_we;
    assign _9656 = _9654 ? _1655 : f_image_valid;
    assign _9658 = _9480 ? _1655 : _9656;
    assign _2033 = 7'b1000000;
    assign _9606 = _2033 < _9596;
    assign _9600 = _1867[6:0];
    assign _9601 = _9599 ? _9600 : _9596;
    assign _9602 = _5036 ? _9601 : _9596;
    assign _483 = _9602;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9596 <= _1879;
        else
            _9596 <= _483;
    end
    assign _9604 = _9596 == _1879;
    assign _9607 = _9604 | _9606;
    assign _9609 = _9607 ? _2033 : _9596;
    assign _9610 = f_spec_we ? _9609 : _2035;
    assign _484 = _9610;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _2035 <= _2033;
        else
            _2035 <= _484;
    end
    assign _2037 = { _2035,
                     _3306 };
    assign _9613 = 13'b0000000000001;
    assign _9614 = f_sw_cnt + _9613;
    assign _9612 = _9480 ? _1670 : f_sw_cnt;
    assign _9615 = f_sweeping ? _9614 : _9612;
    assign _485 = _9615;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_sw_cnt <= _1670;
        else
            f_sw_cnt <= _485;
    end
    assign f_sw_last = f_sw_cnt == _2037;
    assign _9649 = f_sw_last ? _1655 : _9639;
    assign _9597 = _1950[3:0];
    assign _9599 = _9597 == _5315;
    assign _9618 = _9599 ? _3999 : _1655;
    assign _9619 = _5036 ? _9618 : _1655;
    assign _486 = _9619;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _5160 <= _1655;
        else
            _5160 <= _486;
    end
    assign f_spec_we = _5160 & _532;
    assign _9446 = _1950[3:0];
    assign _9448 = _9446 == _2147;
    assign _9622 = _9448 ? _3999 : _1655;
    assign _9454 = _1950[3:0];
    assign _9456 = _9454 == _2144;
    assign _9624 = _9456 ? _3999 : _9622;
    assign _9462 = _1950[3:0];
    assign _9464 = _9462 == _2141;
    assign _9626 = _9464 ? _3999 : _9624;
    assign _9470 = _1950[3:0];
    assign _9472 = _9470 == _2138;
    assign _9628 = _9472 ? _3999 : _9626;
    assign _5035 = _1950[4:4];
    assign _5032 = _1950[5:5];
    assign _5033 = ~ _5032;
    assign _5034 = _3942 & _5033;
    assign _5036 = _5034 & _5035;
    assign _9629 = _5036 ? _9628 : _1655;
    assign _487 = _9629;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9643 <= _1655;
        else
            _9643 <= _487;
    end
    assign _2225 = _1851 == _4032;
    assign _2226 = _1850 & _2225;
    assign _9632 = _2226 ? _3999 : _1655;
    assign _488 = _9632;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1970 <= _1655;
        else
            _1970 <= _488;
    end
    assign _9640 = _3640 | _1970;
    assign _9644 = _9640 | _9643;
    assign _9645 = _9644 | f_spec_we;
    assign _9646 = f_sweeping & _9645;
    assign _9651 = _9646 ? _1655 : _9649;
    assign _9479 = ~ f_sweeping;
    assign _9635 = _1867[4:4];
    assign _9634 = _4897 == _3952;
    assign _9636 = _9634 ? _9635 : _1655;
    assign _9637 = _4895 ? _9636 : _1655;
    assign _489 = _9637;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9477 <= _1655;
        else
            _9477 <= _489;
    end
    assign _9478 = _9477 & _532;
    assign _9480 = _9478 & _9479;
    assign _9639 = _9480 ? _3999 : f_sweeping;
    assign _9652 = f_sweeping ? _9651 : _9639;
    assign _490 = _9652;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_sweeping <= _1655;
        else
            f_sweeping <= _490;
    end
    assign _9666 = f_sweeping ? _9665 : _9658;
    assign _491 = _9666;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            f_image_valid <= _1655;
        else
            f_image_valid <= _491;
    end
    assign _9669 = _1867[0:0];
    assign _4897 = _1950[3:0];
    assign _9668 = _4897 == _3952;
    assign _9670 = _9668 ? _9669 : _1655;
    assign _4893 = _1950[4:4];
    assign _4894 = ~ _4893;
    assign _4890 = _1950[5:5];
    assign _4891 = ~ _4890;
    assign _3942 = _3938 & _3941;
    assign _4892 = _3942 & _4891;
    assign _4895 = _4892 & _4894;
    assign _9671 = _4895 ? _9670 : _1655;
    assign _492 = _9671;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _3640 <= _1655;
        else
            _3640 <= _492;
    end
    assign _3644 = _3640 & f_image_valid;
    assign _3670 = _3644 & _3669;
    assign _3674 = _3670 & _3673;
    assign _3679 = _3674 | _3678;
    assign _9672 = ~ _977;
    assign _9673 = _524 & _9672;
    assign _493 = _9673;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _977 <= _1655;
        else
            _977 <= _493;
    end
    assign f_slot = _524 & _977;
    assign _3637 = ~ f_slot;
    assign _3680 = _3637 & _3679;
    assign f_start_ok = _3680 | _3685;
    assign _9700 = f_start_ok ? _1883 : _9698;
    assign _494 = _9700;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _528 <= _3605;
        else
            _528 <= _494;
    end
    assign _524 = _523[4:4];
    assign _9704 = _524 ? _9703 : _528;
    assign _495 = _9704;
    assign _520 = _495 == _3605;
    assign _532 = _520 & _531;
    assign _9705 = ~ _532;
    assign _496 = _9705;
    assign _9709 = ~ _496;
    assign _9707 = _1950 == _5267;
    assign _3937 = _1851 == _1663;
    assign _1849 = ~ _1848;
    assign _1844 = _1838 & _1843;
    assign _1850 = _1844 & _1849;
    assign _3938 = _1850 & _3937;
    assign _9708 = _3938 & _9707;
    assign _9710 = _9708 & _9709;
    assign _9714 = _9710 ? _9713 : _523;
    assign _497 = _9714;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _523 <= _3391;
        else
            _523 <= _497;
    end
    assign _9784 = _523[4:2];
    assign _9787 = { _9784,
                     _1663,
                     _9786 };
    assign _9783 = _1950[2:0];
    always @* begin
        case (_9783)
        0:
            _9802 = _9787;
        1:
            _9802 = _3074;
        2:
            _9802 = _9789;
        3:
            _9802 = _9791;
        4:
            _9802 = _9793;
        5:
            _9802 = _9795;
        6:
            _9802 = _9797;
        default:
            _9802 = _9801;
        endcase
    end
    assign _9780 = 13'b0000000001010;
    assign _9779 = _1950[15:3];
    assign _9781 = _9779 == _9780;
    assign _9803 = _9781 ? _9802 : _1892;
    assign _9777 = 16'b0000000001001010;
    assign _9778 = _1950 == _9777;
    assign _9806 = _9778 ? _9805 : _9803;
    assign _9776 = _1950 == _5281;
    assign _9811 = _9776 ? _9810 : _9806;
    assign _9774 = _1950 == _5279;
    assign _9812 = _9774 ? _2128 : _9811;
    assign _9733 = _1950[15:3];
    assign _9735 = { _9733,
                     _1663 };
    assign _9732 = _1950 + _9342;
    assign _9727 = _1950[2:0];
    assign _9729 = _9727 == _5222;
    assign _9726 = _1851 == _5226;
    assign _9730 = _9726 & _9729;
    assign _9736 = _9730 ? _9735 : _9732;
    assign _9722 = _1950[15:8];
    assign _9723 = { _9722,
                     _1867 };
    assign _9719 = _1950[7:0];
    assign _9720 = { _1867,
                     _9719 };
    assign _9718 = _1841 == _1883;
    assign _9721 = _9718 ? _9720 : _1950;
    assign _9716 = _1841 == _1884;
    assign _9724 = _9716 ? _9723 : _9721;
    assign _9737 = _1843 ? _9736 : _9724;
    assign _9738 = _1838 ? _9737 : _1950;
    assign _498 = _9738;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1950 <= _1784;
        else
            _1950 <= _498;
    end
    assign _3939 = _1950[15:6];
    assign _3941 = _3939 == _1667;
    assign _9903 = _3941 ? _9902 : _9812;
    assign _1851 = _1847[2:0];
    always @* begin
        case (_1851)
        0:
            _9927 = _9903;
        1:
            _9927 = _1892;
        2:
            _9927 = _9910;
        3:
            _9927 = _9920;
        4:
            _9927 = _1892;
        5:
            _9927 = _9923;
        6:
            _9927 = _1892;
        default:
            _9927 = _9926;
        endcase
    end
    assign _500 = mosi;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1863 <= _1655;
        else
            _1863 <= _500;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1866 <= _1655;
        else
            _1866 <= _1863;
    end
    assign _9739 = _1867[6:0];
    assign _9740 = _1832 ? _9739 : _1860;
    assign _501 = _9740;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1860 <= _1879;
        else
            _1860 <= _501;
    end
    assign _1867 = { _1860,
                     _1866 };
    assign _9746 = _1841 == _3605;
    assign _9747 = _9746 ? _1867 : _1847;
    assign _9748 = _1838 ? _9747 : _1847;
    assign _9750 = _9744 ? _1892 : _9748;
    assign _502 = _9750;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1847 <= _1892;
        else
            _1847 <= _502;
    end
    assign _1848 = _1847[7:7];
    assign _9755 = _1841 + _1883;
    assign _9752 = _1841 == _3623;
    assign _9753 = ~ _9752;
    assign _9756 = _9753 ? _9755 : _1841;
    assign _1837 = _1835 == _4025;
    assign _1838 = _1832 & _1837;
    assign _9757 = _1838 ? _9756 : _1841;
    assign _9759 = _9744 ? _3605 : _9757;
    assign _503 = _9759;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1841 <= _3605;
        else
            _1841 <= _503;
    end
    assign _1843 = _1841 == _3623;
    assign _9771 = _1843 & _1848;
    assign _9928 = _9771 ? _9927 : _1892;
    assign _9768 = _9767[6:0];
    assign _9770 = { _9768,
                     _1655 };
    assign _9761 = _1835 + _4032;
    assign _1831 = ~ _1830;
    assign _1827 = _1820 & _1826;
    assign _1832 = _1827 & _1831;
    assign _9762 = _1832 ? _9761 : _1835;
    assign _9764 = _9744 ? _1663 : _9762;
    assign _504 = _9764;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1835 <= _1663;
        else
            _1835 <= _504;
    end
    assign _5144 = _1835 == _1663;
    assign _9929 = _5144 ? _9928 : _9770;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1830 <= _1655;
        else
            _1830 <= _1826;
    end
    assign _506 = sck;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1823 <= _1655;
        else
            _1823 <= _506;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1826 <= _1655;
        else
            _1826 <= _1823;
    end
    assign _5137 = ~ _1826;
    assign _5138 = _1820 & _5137;
    assign _5139 = _5138 & _1830;
    assign _9930 = _5139 ? _9929 : _9767;
    assign _9743 = ~ _1819;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9742 <= vdd;
        else
            _9742 <= _1819;
    end
    assign _9744 = _9742 & _9743;
    assign _9934 = _9744 ? _9933 : _9930;
    assign _507 = _9934;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _9767 <= _1892;
        else
            _9767 <= _507;
    end
    assign _9935 = _9767[7:7];
    assign vdd = 1'b1;
    assign _509 = clear;
    assign _511 = clock;
    assign _513 = cs_n;
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1817 <= vdd;
        else
            _1817 <= _513;
    end
    always @(posedge _511 or posedge _509) begin
        if (_509)
            _1819 <= vdd;
        else
            _1819 <= _1817;
    end
    assign _1820 = ~ _1819;
    assign _9936 = _1820 & _9935;
    assign tr_gap = f_tr_gap;
    assign miso = _9936;
    assign irq = _3335;
    assign viol = _3304;
    assign entry = _3299;
    assign dbg = _3296;
    assign pins_out = _3222;
    assign pins_oe = _3220;
    assign ram_rec_addr = _3071;
    assign ram_rec_re = _3058;
    assign ram_rec_we = _3048;
    assign ram_rec_wdata = _3030;
    assign ram_rec_bm = _2223;
    assign ram_cov_addr = _1967;
    assign ram_cov_re = _1941;
    assign ram_cov_we = _1936;
    assign ram_cov_wdata = _1917;

endmodule
