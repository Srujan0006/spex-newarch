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

    wire [23:0] _587;
    wire [23:0] _590;
    wire [23:0] _591;
    wire [23:0] _1;
    reg [23:0] _588;
    wire [31:0] _2151;
    wire [11:0] _2145;
    wire _2142;
    wire _2143;
    wire [11:0] _2144;
    wire _2146;
    wire [11:0] _2147;
    wire [11:0] _2148;
    wire [11:0] _2134;
    wire [11:0] _1848;
    wire [11:0] _1845;
    wire [12:0] _1842;
    wire [9:0] _1839;
    wire [12:0] _1840;
    wire [12:0] _1841;
    wire [2:0] _1835;
    wire [2:0] _1810;
    wire [2:0] _1811;
    wire [2:0] _2;
    reg [2:0] _1836;
    wire [12:0] _1837;
    wire [12:0] _1820;
    wire [12:0] _1818;
    wire [12:0] _1817;
    wire [15:0] _1812;
    wire _1816;
    wire [12:0] _1819;
    wire [12:0] _1821;
    wire [12:0] _3;
    reg [12:0] _1832;
    wire _1838;
    wire [12:0] _1843;
    wire [12:0] _1829;
    wire _1844;
    wire [11:0] _1847;
    wire _1827;
    wire _1824;
    wire [15:0] _1822;
    wire _1823;
    wire _1825;
    wire _4;
    reg _1828;
    wire [11:0] _1849;
    wire [11:0] _5;
    reg [11:0] _2135;
    wire [11:0] _1852;
    wire [15:0] _1850;
    wire _1851;
    wire [11:0] _1854;
    wire [11:0] _6;
    reg [11:0] _2132;
    wire _2136;
    wire _2137;
    wire [11:0] _2138;
    wire [11:0] _2129;
    wire _2139;
    wire [11:0] _2140;
    wire [7:0] _2127;
    wire _2128;
    wire [11:0] _2141;
    wire [7:0] _2125;
    wire [7:0] _2124;
    wire [1:0] _2119;
    wire [1:0] _2118;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2120;
    wire [6:0] _2114;
    wire [8:0] _2121;
    wire [7:0] _2112;
    wire [8:0] _2113;
    wire [8:0] _2122;
    wire _2123;
    wire [7:0] _2126;
    wire [31:0] _2149;
    wire [31:0] _2091;
    wire [23:0] _2103;
    wire [31:0] _2104;
    wire [31:0] _2105;
    wire [31:0] _8;
    reg [31:0] _2092;
    wire [31:0] _2150;
    wire [31:0] _2152;
    wire _2170;
    wire _2171;
    wire _2175;
    wire _2168;
    wire _2163;
    wire _2161;
    wire _2159;
    wire _2157;
    wire _2156;
    wire _2158;
    wire _2160;
    wire _2162;
    wire _2164;
    wire f_host_cov_we;
    wire _2173;
    wire _2172;
    wire _2174;
    wire _2176;
    wire [7:0] _12;
    reg [7:0] _2201;
    wire [7:0] _13;
    reg [7:0] f_s2_addr;
    wire [7:0] _2189;
    wire [7:0] _2190;
    wire [7:0] _2191;
    wire [7:0] _14;
    reg [7:0] _2182;
    wire [7:0] _2192;
    wire [7:0] _2193;
    wire [7:0] _2194;
    wire [7:0] _2198;
    wire [7:0] _2202;
    wire _2470;
    wire _2469;
    wire _2468;
    wire _2467;
    wire _2466;
    wire _2465;
    wire _2464;
    wire _2462;
    wire _2463;
    wire _2460;
    wire _2461;
    wire _2458;
    wire _2459;
    wire _2456;
    wire _2457;
    wire _2453;
    wire _2454;
    wire _2455;
    wire _2450;
    wire _2451;
    wire _2452;
    wire _2446;
    wire _2447;
    wire _2448;
    wire _2449;
    wire _2442;
    wire _2443;
    wire _2444;
    wire _2445;
    wire _2438;
    wire _2437;
    wire _2439;
    wire _2436;
    wire _2440;
    wire [3:0] _2433;
    wire [3:0] _2429;
    wire [3:0] _2434;
    wire _2435;
    wire _2441;
    wire [15:0] _2471;
    wire [7:0] _2478;
    wire [7:0] _17;
    reg [7:0] _2477;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2841;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3198;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3241;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _3248;
    wire [7:0] _23;
    reg [7:0] _3247;
    wire [7:0] _3270;
    wire [7:0] _24;
    reg [7:0] _3269;
    wire [7:0] _3271;
    wire [7:0] _3272;
    wire [7:0] _3273;
    wire [7:0] _3274;
    wire [15:0] _3275;
    wire [31:0] _3276;
    wire [63:0] _3277;
    wire [127:0] _3278;
    wire _3296;
    wire _3294;
    wire _3280;
    wire _3279;
    wire _3281;
    wire _3282;
    wire _3295;
    wire _3304;
    wire _3298;
    wire _3302;
    wire _3303;
    wire _3305;
    wire _3297;
    wire _3306;
    wire _3319;
    wire _3317;
    wire [6:0] _3318;
    wire [7:0] _3320;
    wire [7:0] _3315;
    wire [11:0] _3307;
    wire [11:0] _3308;
    wire [11:0] _28;
    reg [11:0] _2432;
    wire [7:0] _3310;
    wire [7:0] _3309;
    wire [7:0] _3311;
    wire [7:0] _3316;
    wire [7:0] _3321;
    wire [7:0] _3468;
    wire [7:0] _3469;
    wire [7:0] _3470;
    wire [7:0] _3471;
    wire [7:0] _3472;
    wire [3:0] _3550;
    wire [3:0] _3513;
    wire [1:0] _3479;
    wire [3:0] _3483;
    wire [3:0] _3478;
    wire [1:0] _3473;
    reg [3:0] _3551;
    wire _10889;
    wire _10888;
    wire [7:0] _10890;
    wire [7:0] _3617;
    wire [7:0] _36;
    reg [7:0] _3596;
    wire [7:0] _37;
    wire [7:0] _10883;
    wire [4:0] _3832;
    wire _3833;
    wire _3834;
    reg [7:0] _3835;
    wire [4:0] _3826;
    wire _3827;
    wire _3828;
    reg [7:0] _3829;
    wire [4:0] _3820;
    wire _3821;
    wire _3822;
    reg [7:0] _3823;
    wire [4:0] _3814;
    wire _3815;
    wire _3816;
    reg [7:0] _3817;
    wire [4:0] _3808;
    wire _3809;
    wire _3810;
    reg [7:0] _3811;
    wire [4:0] _3802;
    wire _3803;
    wire _3804;
    reg [7:0] _3805;
    wire [4:0] _3796;
    wire _3797;
    wire _3798;
    reg [7:0] _3799;
    wire [4:0] _3790;
    wire _3791;
    wire _3792;
    reg [7:0] _3793;
    wire [4:0] _3784;
    wire _3785;
    wire _3786;
    reg [7:0] _3787;
    wire [4:0] _3778;
    wire _3779;
    wire _3780;
    reg [7:0] _3781;
    wire [4:0] _3772;
    wire _3773;
    wire _3774;
    reg [7:0] _3775;
    wire [4:0] _3766;
    wire _3767;
    wire _3768;
    reg [7:0] _3769;
    wire [4:0] _3760;
    wire _3761;
    wire _3762;
    reg [7:0] _3763;
    wire [4:0] _3754;
    wire _3755;
    wire _3756;
    reg [7:0] _3757;
    wire [4:0] _3748;
    wire _3749;
    wire _3750;
    reg [7:0] _3751;
    wire [4:0] _3742;
    wire _3743;
    wire _3744;
    reg [7:0] _3745;
    wire [4:0] _3736;
    wire _3737;
    wire _3738;
    reg [7:0] _3739;
    wire [4:0] _3730;
    wire _3731;
    wire _3732;
    reg [7:0] _3733;
    wire [4:0] _3724;
    wire _3725;
    wire _3726;
    reg [7:0] _3727;
    wire [4:0] _3718;
    wire _3719;
    wire _3720;
    reg [7:0] _3721;
    wire [4:0] _3712;
    wire _3713;
    wire _3714;
    reg [7:0] _3715;
    wire [4:0] _3706;
    wire _3707;
    wire _3708;
    reg [7:0] _3709;
    wire [4:0] _3700;
    wire _3701;
    wire _3702;
    reg [7:0] _3703;
    wire [4:0] _3694;
    wire _3695;
    wire _3696;
    reg [7:0] _3697;
    wire [4:0] _3688;
    wire _3689;
    wire _3690;
    reg [7:0] _3691;
    wire [4:0] _3682;
    wire _3683;
    wire _3684;
    reg [7:0] _3685;
    wire [4:0] _3676;
    wire _3677;
    wire _3678;
    reg [7:0] _3679;
    wire [4:0] _3670;
    wire _3671;
    wire _3672;
    reg [7:0] _3673;
    wire [4:0] _3664;
    wire _3665;
    wire _3666;
    reg [7:0] _3667;
    wire [4:0] _3658;
    wire _3659;
    wire _3660;
    reg [7:0] _3661;
    wire [4:0] _3652;
    wire _3653;
    wire _3654;
    reg [7:0] _3655;
    wire [4:0] _3646;
    wire [4:0] _3628;
    wire [4:0] _3629;
    wire [4:0] _3623;
    wire [4:0] _3624;
    wire [4:0] _3630;
    reg [4:0] _3633;
    wire [4:0] _38;
    wire _3647;
    wire _3648;
    reg [7:0] _3649;
    wire [4:0] _3642;
    wire [4:0] _3643;
    wire [4:0] _39;
    reg [4:0] _3627;
    reg [7:0] _3836;
    wire [7:0] _40;
    wire [7:0] _10880;
    wire [7:0] _10874;
    wire [7:0] _10873;
    wire [7:0] _10872;
    wire [7:0] _10871;
    wire [7:0] _10870;
    wire [1:0] _3878;
    wire _3879;
    wire _3880;
    wire [47:0] _3877;
    reg [47:0] _3881;
    wire _3873;
    wire _3874;
    reg [47:0] _3875;
    wire _3867;
    wire _3868;
    reg [47:0] _3869;
    wire [1:0] _3860;
    wire [1:0] _3845;
    wire [1:0] _3846;
    wire [1:0] _41;
    reg [1:0] _3843;
    wire _3861;
    wire _3862;
    reg [47:0] _3863;
    wire [1:0] _3856;
    wire [1:0] _3857;
    wire [1:0] _42;
    reg [1:0] _3854;
    reg [47:0] _3882;
    wire [47:0] _43;
    wire [7:0] _10869;
    wire [2:0] _10868;
    reg [7:0] _10875;
    wire [7:0] _10877;
    wire [7:0] _10866;
    wire [7:0] _10865;
    wire [7:0] _10864;
    wire [31:0] _45;
    wire _3883;
    wire _3884;
    wire [31:0] _3886;
    wire [31:0] _46;
    wire [7:0] _10863;
    wire [1:0] _10862;
    reg [7:0] _10867;
    wire [3:0] _4745;
    wire _4782;
    wire _4783;
    wire _4780;
    wire _4784;
    reg [7:0] _4774;
    wire [7:0] _4765;
    wire [7:0] _4766;
    wire [7:0] _3330;
    wire [7:0] _3331;
    wire _4405;
    wire [1:0] _4401;
    wire _4403;
    wire _4406;
    wire _4399;
    wire [1:0] _4395;
    wire _4397;
    wire _4400;
    wire _4393;
    wire [1:0] _4389;
    wire _4391;
    wire _4394;
    wire _4387;
    wire [1:0] _4383;
    wire _4385;
    wire _4388;
    wire _4381;
    wire [1:0] _4377;
    wire _4379;
    wire _4382;
    wire _4375;
    wire [1:0] _4371;
    wire _4373;
    wire _4376;
    wire _4369;
    wire [1:0] _4365;
    wire _4367;
    wire _4370;
    wire _4363;
    wire [1:0] _4359;
    wire _4361;
    wire _4364;
    wire [7:0] _4407;
    wire _4355;
    wire [1:0] _4351;
    wire _4353;
    wire _4356;
    wire _4349;
    wire [1:0] _4345;
    wire _4347;
    wire _4350;
    wire _4343;
    wire [1:0] _4339;
    wire _4341;
    wire _4344;
    wire _4337;
    wire [1:0] _4333;
    wire _4335;
    wire _4338;
    wire _4331;
    wire [1:0] _4327;
    wire _4329;
    wire _4332;
    wire _4325;
    wire [1:0] _4321;
    wire _4323;
    wire _4326;
    wire _4319;
    wire [1:0] _4315;
    wire _4317;
    wire _4320;
    wire _4313;
    wire [1:0] _4309;
    wire _4311;
    wire _4314;
    wire [7:0] _4357;
    wire _4306;
    wire [1:0] _4302;
    wire _4304;
    wire _4307;
    wire _4300;
    wire [1:0] _4296;
    wire _4298;
    wire _4301;
    wire _4294;
    wire [1:0] _4290;
    wire _4292;
    wire _4295;
    wire _4288;
    wire [1:0] _4284;
    wire _4286;
    wire _4289;
    wire _4282;
    wire [1:0] _4278;
    wire _4280;
    wire _4283;
    wire _4276;
    wire [1:0] _4272;
    wire _4274;
    wire _4277;
    wire _4270;
    wire [1:0] _4266;
    wire _4268;
    wire _4271;
    wire _4264;
    wire [1:0] _4260;
    wire _4262;
    wire _4265;
    wire [7:0] _4308;
    wire _4257;
    wire [1:0] _4253;
    wire _4255;
    wire _4258;
    wire _4251;
    wire [1:0] _4247;
    wire _4249;
    wire _4252;
    wire _4245;
    wire [1:0] _4241;
    wire _4243;
    wire _4246;
    wire _4239;
    wire [1:0] _4235;
    wire _4237;
    wire _4240;
    wire _4233;
    wire [1:0] _4229;
    wire _4231;
    wire _4234;
    wire _4227;
    wire [1:0] _4223;
    wire _4225;
    wire _4228;
    wire _4221;
    wire [1:0] _4217;
    wire _4219;
    wire _4222;
    wire _4215;
    wire [1:0] _4211;
    wire _4213;
    wire _4216;
    wire [7:0] _4259;
    wire _4208;
    wire [1:0] _4204;
    wire _4206;
    wire _4209;
    wire _4202;
    wire [1:0] _4198;
    wire _4200;
    wire _4203;
    wire _4196;
    wire [1:0] _4192;
    wire _4194;
    wire _4197;
    wire _4190;
    wire [1:0] _4186;
    wire _4188;
    wire _4191;
    wire _4184;
    wire [1:0] _4180;
    wire _4182;
    wire _4185;
    wire _4178;
    wire [1:0] _4174;
    wire _4176;
    wire _4179;
    wire _4172;
    wire [1:0] _4168;
    wire _4170;
    wire _4173;
    wire _4166;
    wire [1:0] _4162;
    wire _4164;
    wire _4167;
    wire [7:0] _4210;
    reg [7:0] _4358;
    wire [7:0] _4408;
    wire [7:0] _4409;
    wire [7:0] _4160;
    wire [7:0] _4161;
    wire [7:0] _4410;
    wire [7:0] _4451;
    wire _3889;
    reg [7:0] _3890;
    wire [7:0] _47;
    wire [7:0] _3891;
    wire [7:0] _48;
    wire [7:0] _4452;
    wire [7:0] _4454;
    wire [7:0] _4456;
    wire [7:0] _49;
    reg [7:0] _4459;
    wire [7:0] _50;
    wire [1:0] _3325;
    wire [3:0] _3326;
    wire [7:0] _3327;
    wire [7:0] _3328;
    wire [7:0] _3329;
    wire [7:0] f_poe;
    wire [7:0] _4767;
    reg [7:0] _4770;
    wire [7:0] _4760;
    reg _3465;
    wire _3463;
    wire _3462;
    wire _3460;
    wire _3461;
    wire _3459;
    wire _3458;
    wire _3457;
    wire [2:0] _3456;
    reg _3464;
    wire _3455;
    wire _3466;
    reg _3453;
    wire _3451;
    wire _3450;
    wire _3448;
    wire _3449;
    wire _3447;
    wire _3446;
    wire _3445;
    wire [2:0] _3444;
    reg _3452;
    wire _3443;
    wire _3454;
    reg _3441;
    wire _3439;
    wire _3438;
    wire _3436;
    wire _3437;
    wire _3435;
    wire _3434;
    wire _3433;
    wire [2:0] _3432;
    reg _3440;
    wire _3431;
    wire _3442;
    reg _3429;
    wire _3427;
    wire _3426;
    wire _3424;
    wire _3425;
    wire _3423;
    wire _3422;
    wire _3421;
    wire [2:0] _3420;
    reg _3428;
    wire _3419;
    wire _3430;
    reg _3417;
    wire _3415;
    wire _3414;
    wire _3412;
    wire _3413;
    wire _3411;
    wire _3410;
    wire _3409;
    wire [2:0] _3408;
    reg _3416;
    wire _3407;
    wire _3418;
    reg _3405;
    wire _3403;
    wire _3402;
    wire _3400;
    wire _3401;
    wire _3399;
    wire _3398;
    wire _3397;
    wire [2:0] _3396;
    reg _3404;
    wire _3395;
    wire _3406;
    reg _3393;
    wire _3391;
    wire _3390;
    wire _3388;
    wire _3389;
    wire _3387;
    wire _3386;
    wire _3385;
    wire [2:0] _3384;
    reg _3392;
    wire _3383;
    wire _3394;
    wire _4510;
    wire _4507;
    wire _4508;
    wire _4509;
    wire _4511;
    wire _4513;
    wire _51;
    reg _3379;
    wire _3376;
    wire f_lane1_ck;
    wire _4564;
    wire _4561;
    wire _4562;
    wire _4563;
    wire _4565;
    wire _4567;
    wire _52;
    reg _3374;
    wire _3371;
    wire f_lane0_ck;
    reg _3381;
    wire _3369;
    wire _3368;
    wire _3364;
    wire _3365;
    wire _3363;
    wire _3362;
    wire [7:0] _3356;
    wire [7:0] _3357;
    wire [3:0] _4717;
    wire [7:0] _4719;
    wire [5:0] _4713;
    wire [7:0] _4715;
    wire [6:0] _4709;
    wire [7:0] _4711;
    wire _4708;
    wire [7:0] _4712;
    wire _4707;
    wire [7:0] _4716;
    wire _4706;
    wire [7:0] _4720;
    wire [7:0] _4721;
    wire [7:0] _4450;
    wire [7:0] _4704;
    wire [1:0] _4697;
    wire _4699;
    wire [1:0] _4694;
    wire _4696;
    wire [1:0] _4691;
    wire _4693;
    wire [1:0] _4688;
    wire _4690;
    wire [1:0] _4685;
    wire _4687;
    wire [1:0] _4682;
    wire _4684;
    wire [1:0] _4679;
    wire _4681;
    wire [1:0] _4676;
    wire _4678;
    wire [7:0] _4700;
    wire [1:0] _4671;
    wire _4673;
    wire [1:0] _4668;
    wire _4670;
    wire [1:0] _4665;
    wire _4667;
    wire [1:0] _4662;
    wire _4664;
    wire [1:0] _4659;
    wire _4661;
    wire [1:0] _4656;
    wire _4658;
    wire [1:0] _4653;
    wire _4655;
    wire [1:0] _4650;
    wire _4652;
    wire [7:0] _4674;
    wire [1:0] _4646;
    wire _4648;
    wire [1:0] _4643;
    wire _4645;
    wire [1:0] _4640;
    wire _4642;
    wire [1:0] _4637;
    wire _4639;
    wire [1:0] _4634;
    wire _4636;
    wire [1:0] _4631;
    wire _4633;
    wire [1:0] _4628;
    wire _4630;
    wire [1:0] _4625;
    wire _4627;
    wire [7:0] _4649;
    wire [1:0] _4621;
    wire _4623;
    wire [1:0] _4618;
    wire _4620;
    wire [1:0] _4615;
    wire _4617;
    wire [1:0] _4612;
    wire _4614;
    wire [1:0] _4609;
    wire _4611;
    wire [1:0] _4606;
    wire _4608;
    wire [1:0] _4603;
    wire _4605;
    wire [1:0] _4600;
    wire _4602;
    wire [7:0] _4624;
    wire [1:0] _4596;
    wire _4598;
    wire [1:0] _4593;
    wire _4595;
    wire [1:0] _4590;
    wire _4592;
    wire [1:0] _4587;
    wire _4589;
    wire [1:0] _4584;
    wire _4586;
    wire [1:0] _4581;
    wire _4583;
    wire [1:0] _4578;
    wire _4580;
    wire [1:0] _4575;
    wire _4577;
    wire [7:0] _4599;
    reg [7:0] _4675;
    wire [7:0] _4701;
    wire [7:0] _4702;
    wire [7:0] f_a_mask;
    wire [7:0] _4573;
    wire [7:0] _4574;
    wire [7:0] _4703;
    wire [7:0] _4705;
    wire [7:0] _4722;
    wire _4570;
    reg [7:0] _4571;
    wire [7:0] _53;
    wire [7:0] _4572;
    wire [7:0] _54;
    wire _3977;
    wire [7:0] _4723;
    wire [7:0] _4725;
    wire [7:0] _55;
    reg [7:0] _4728;
    wire [7:0] _56;
    wire [1:0] _3351;
    wire [3:0] _3352;
    wire [7:0] _3353;
    wire [7:0] _3354;
    wire [7:0] _3355;
    wire [7:0] f_pout;
    wire _3359;
    wire [23:0] _3349;
    wire [2:0] _3350;
    reg _3370;
    wire [5:0] _4737;
    wire [5:0] _4736;
    wire _4738;
    wire _4739;
    wire [7:0] _4740;
    wire [7:0] _57;
    reg [7:0] _3338;
    wire _3339;
    wire _3382;
    wire [7:0] _3467;
    wire [7:0] _58;
    wire [7:0] _4761;
    reg [7:0] _4764;
    wire [7:0] _4771;
    wire [7:0] _4775;
    wire _4777;
    wire _4778;
    wire [2:0] _4756;
    wire _4757;
    wire _4758;
    wire _4755;
    wire _4759;
    wire _4751;
    wire [5:0] _4749;
    wire _4750;
    wire _4752;
    wire _4748;
    wire _4753;
    wire [3:0] f_trip_now;
    wire [3:0] _4786;
    wire [3:0] _4788;
    wire [3:0] _59;
    reg [3:0] trip_r;
    wire [3:0] _60;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4796;
    wire _61;
    reg _4791;
    wire _62;
    wire _63;
    wire [7:0] _10856;
    wire [7:0] _10854;
    wire [7:0] _10853;
    wire [7:0] _10852;
    wire [31:0] _5578;
    wire _5576;
    wire [31:0] _5579;
    wire _5568;
    wire [31:0] _5571;
    wire _5560;
    wire [31:0] _5563;
    wire _5552;
    wire [31:0] _5555;
    wire _5544;
    wire [31:0] _5547;
    wire _5536;
    wire [31:0] _5539;
    wire _5528;
    wire [31:0] _5531;
    wire _5520;
    wire [31:0] _5523;
    wire _5512;
    wire [31:0] _5515;
    wire _5504;
    wire [31:0] _5507;
    wire _5496;
    wire [31:0] _5499;
    wire _5488;
    wire [31:0] _5491;
    wire _5480;
    wire [31:0] _5483;
    wire _5472;
    wire [31:0] _5475;
    wire _5464;
    wire [31:0] _5467;
    wire _5456;
    wire [31:0] _5459;
    wire _5448;
    wire [31:0] _5451;
    wire _5440;
    wire [31:0] _5443;
    wire _5432;
    wire [31:0] _5435;
    wire _5424;
    wire [31:0] _5427;
    wire [7:0] _5416;
    wire [30:0] _5400;
    wire [3:0] _5396;
    wire [27:0] _4804;
    wire [27:0] _4806;
    wire [27:0] _4807;
    wire [3:0] _4801;
    wire [3:0] _4800;
    wire _4802;
    wire [27:0] _4808;
    wire [27:0] _64;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _5393;
    wire [3:0] _5390;
    reg [2:0] _4839;
    wire [2:0] _4831;
    wire [2:0] _4832;
    wire [2:0] _4827;
    wire [2:0] _4825;
    wire [2:0] _4820;
    wire _4821;
    wire _4822;
    wire _4819;
    wire _4823;
    wire [2:0] _4826;
    wire _4816;
    wire _4817;
    wire _4814;
    wire _4813;
    wire _4815;
    wire _4818;
    wire [2:0] _4828;
    wire [2:0] _4829;
    wire _4812;
    wire [2:0] _4830;
    wire _4810;
    wire [2:0] _4833;
    wire [2:0] _65;
    reg [2:0] _4836;
    wire [2:0] _4840;
    wire [2:0] _66;
    wire _5381;
    wire [2:0] _5383;
    reg [2:0] _4869;
    wire [2:0] _4861;
    wire [2:0] _4862;
    wire [2:0] _4855;
    wire _4851;
    wire _4852;
    wire _4849;
    wire _4853;
    wire [2:0] _4856;
    wire _4846;
    wire _4847;
    wire _4844;
    wire _4843;
    wire _4845;
    wire _4848;
    wire [2:0] _4858;
    wire [2:0] _4859;
    wire _4842;
    wire [2:0] _4860;
    wire _4841;
    wire [2:0] _4863;
    wire [2:0] _67;
    reg [2:0] _4866;
    wire [2:0] _4870;
    wire [2:0] _68;
    wire _5378;
    wire [2:0] _5380;
    wire [2:0] _5384;
    reg [2:0] _4899;
    wire [2:0] _4891;
    wire [2:0] _4892;
    wire [2:0] _4885;
    wire _4881;
    wire _4882;
    wire _4879;
    wire _4883;
    wire [2:0] _4886;
    wire _4876;
    wire _4877;
    wire _4874;
    wire _4873;
    wire _4875;
    wire _4878;
    wire [2:0] _4888;
    wire [2:0] _4889;
    wire _4872;
    wire [2:0] _4890;
    wire _4871;
    wire [2:0] _4893;
    wire [2:0] _69;
    reg [2:0] _4896;
    wire [2:0] _4900;
    wire [2:0] _70;
    wire _5374;
    wire [2:0] _5376;
    reg [2:0] _4929;
    wire [2:0] _4921;
    wire [2:0] _4922;
    wire [2:0] _4915;
    wire _4911;
    wire _4912;
    wire _4909;
    wire _4913;
    wire [2:0] _4916;
    wire _4906;
    wire _4907;
    wire _4904;
    wire _4903;
    wire _4905;
    wire _4908;
    wire [2:0] _4918;
    wire [2:0] _4919;
    wire _4902;
    wire [2:0] _4920;
    wire _4901;
    wire [2:0] _4923;
    wire [2:0] _71;
    reg [2:0] _4926;
    wire [2:0] _4930;
    wire [2:0] _72;
    wire _5371;
    wire [2:0] _5373;
    wire [2:0] _5377;
    wire [2:0] _5385;
    reg [2:0] _4959;
    wire [2:0] _4951;
    wire [2:0] _4952;
    wire [2:0] _4945;
    wire _4941;
    wire _4942;
    wire _4939;
    wire _4943;
    wire [2:0] _4946;
    wire _4936;
    wire _4937;
    wire _4934;
    wire _4933;
    wire _4935;
    wire _4938;
    wire [2:0] _4948;
    wire [2:0] _4949;
    wire _4932;
    wire [2:0] _4950;
    wire _4931;
    wire [2:0] _4953;
    wire [2:0] _73;
    reg [2:0] _4956;
    wire [2:0] _4960;
    wire [2:0] _74;
    wire _5366;
    wire [2:0] _5368;
    reg [2:0] _4989;
    wire [2:0] _4981;
    wire [2:0] _4982;
    wire [2:0] _4975;
    wire _4971;
    wire _4972;
    wire _4969;
    wire _4973;
    wire [2:0] _4976;
    wire _4966;
    wire _4967;
    wire _4964;
    wire _4963;
    wire _4965;
    wire _4968;
    wire [2:0] _4978;
    wire [2:0] _4979;
    wire _4962;
    wire [2:0] _4980;
    wire _4961;
    wire [2:0] _4983;
    wire [2:0] _75;
    reg [2:0] _4986;
    wire [2:0] _4990;
    wire [2:0] _76;
    wire _5363;
    wire [2:0] _5365;
    wire [2:0] _5369;
    reg [2:0] _5019;
    wire [2:0] _5011;
    wire [2:0] _5012;
    wire [2:0] _5005;
    wire _5001;
    wire _5002;
    wire _4999;
    wire _5003;
    wire [2:0] _5006;
    wire _4996;
    wire _4997;
    wire _4994;
    wire _4993;
    wire _4995;
    wire _4998;
    wire [2:0] _5008;
    wire [2:0] _5009;
    wire _4992;
    wire [2:0] _5010;
    wire _4991;
    wire [2:0] _5013;
    wire [2:0] _77;
    reg [2:0] _5016;
    wire [2:0] _5020;
    wire [2:0] _78;
    wire _5359;
    wire [2:0] _5361;
    reg [2:0] _5049;
    wire [2:0] _5041;
    wire [2:0] _5042;
    wire [2:0] _5035;
    wire _5031;
    wire _5032;
    wire _5029;
    wire _5033;
    wire [2:0] _5036;
    wire _5026;
    wire _5027;
    wire _5024;
    wire _5023;
    wire _5025;
    wire _5028;
    wire [2:0] _5038;
    wire [2:0] _5039;
    wire _5022;
    wire [2:0] _5040;
    wire _5021;
    wire [2:0] _5043;
    wire [2:0] _79;
    reg [2:0] _5046;
    wire [2:0] _5050;
    wire [2:0] _80;
    wire _5356;
    wire [2:0] _5358;
    wire [2:0] _5362;
    wire [2:0] _5370;
    wire [2:0] _5386;
    wire _5351;
    wire _5350;
    wire _5352;
    wire _5348;
    wire _5347;
    wire _5349;
    wire _5353;
    wire _5344;
    wire _5343;
    wire _5345;
    wire _5341;
    wire _5340;
    wire _5342;
    wire _5346;
    wire _5354;
    wire [2:0] _5387;
    reg [2:0] _5078;
    wire [2:0] _5070;
    wire [2:0] _5071;
    wire [2:0] _5064;
    wire _5060;
    wire _5061;
    wire _5058;
    wire _5062;
    wire [2:0] _5065;
    wire _5055;
    wire _5056;
    wire _5054;
    wire _5057;
    wire [2:0] _5067;
    wire [2:0] _5068;
    wire _5052;
    wire [2:0] _5069;
    wire _5051;
    wire [2:0] _5072;
    wire [2:0] _81;
    reg [2:0] _5075;
    wire [2:0] _5079;
    wire [2:0] _82;
    wire _5329;
    wire _5328;
    wire _5330;
    wire [2:0] _5332;
    reg [2:0] _5107;
    wire [2:0] _5099;
    wire [2:0] _5100;
    wire [2:0] _5093;
    wire _5089;
    wire _5090;
    wire _5087;
    wire _5091;
    wire [2:0] _5094;
    wire _5084;
    wire _5085;
    wire _5083;
    wire _5086;
    wire [2:0] _5096;
    wire [2:0] _5097;
    wire _5081;
    wire [2:0] _5098;
    wire _5080;
    wire [2:0] _5101;
    wire [2:0] _83;
    reg [2:0] _5104;
    wire [2:0] _5108;
    wire [2:0] _84;
    wire _5324;
    wire _5323;
    wire _5325;
    wire [2:0] _5327;
    wire _5333;
    wire [2:0] _5334;
    reg [2:0] _5136;
    wire [2:0] _5128;
    wire [2:0] _5129;
    wire [2:0] _5122;
    wire _5118;
    wire _5119;
    wire _5116;
    wire _5120;
    wire [2:0] _5123;
    wire _5113;
    wire _5114;
    wire _5112;
    wire _5115;
    wire [2:0] _5125;
    wire [2:0] _5126;
    wire _5110;
    wire [2:0] _5127;
    wire _5109;
    wire [2:0] _5130;
    wire [2:0] _85;
    reg [2:0] _5133;
    wire [2:0] _5137;
    wire [2:0] _86;
    wire _5317;
    wire _5316;
    wire _5318;
    wire [2:0] _5320;
    reg [2:0] _5165;
    wire [2:0] _5157;
    wire [2:0] _5158;
    wire [2:0] _5151;
    wire _5147;
    wire _5148;
    wire _5145;
    wire _5149;
    wire [2:0] _5152;
    wire _5142;
    wire _5143;
    wire _5141;
    wire _5144;
    wire [2:0] _5154;
    wire [2:0] _5155;
    wire _5139;
    wire [2:0] _5156;
    wire _5138;
    wire [2:0] _5159;
    wire [2:0] _87;
    reg [2:0] _5162;
    wire [2:0] _5166;
    wire [2:0] _88;
    wire _5312;
    wire _5311;
    wire _5313;
    wire [2:0] _5315;
    wire _5321;
    wire [2:0] _5322;
    wire _5335;
    wire [2:0] _5336;
    reg [2:0] _5194;
    wire [2:0] _5186;
    wire [2:0] _5187;
    wire [2:0] _5180;
    wire _5176;
    wire _5177;
    wire _5174;
    wire _5178;
    wire [2:0] _5181;
    wire _5171;
    wire _5172;
    wire _5170;
    wire _5173;
    wire [2:0] _5183;
    wire [2:0] _5184;
    wire _5168;
    wire [2:0] _5185;
    wire _5167;
    wire [2:0] _5188;
    wire [2:0] _89;
    reg [2:0] _5191;
    wire [2:0] _5195;
    wire [2:0] _90;
    wire _5303;
    wire _5302;
    wire _5304;
    wire [2:0] _5306;
    reg [2:0] _5223;
    wire [2:0] _5215;
    wire [2:0] _5216;
    wire [2:0] _5209;
    wire _5205;
    wire _5206;
    wire _5203;
    wire _5207;
    wire [2:0] _5210;
    wire _5200;
    wire _5201;
    wire _5199;
    wire _5202;
    wire [2:0] _5212;
    wire [2:0] _5213;
    wire _5197;
    wire [2:0] _5214;
    wire _5196;
    wire [2:0] _5217;
    wire [2:0] _91;
    reg [2:0] _5220;
    wire [2:0] _5224;
    wire [2:0] _92;
    wire _5298;
    wire _5297;
    wire _5299;
    wire [2:0] _5301;
    wire _5307;
    wire [2:0] _5308;
    reg [2:0] _5252;
    wire [2:0] _5244;
    wire [2:0] _5245;
    wire [2:0] _5238;
    wire _5234;
    wire _5235;
    wire _5232;
    wire _5236;
    wire [2:0] _5239;
    wire _5229;
    wire _5230;
    wire _5228;
    wire _5231;
    wire [2:0] _5241;
    wire [2:0] _5242;
    wire _5226;
    wire [2:0] _5243;
    wire _5225;
    wire [2:0] _5246;
    wire [2:0] _93;
    reg [2:0] _5249;
    wire [2:0] _5253;
    wire [2:0] _94;
    wire _5291;
    wire _5290;
    wire _5292;
    wire [2:0] _5294;
    reg [2:0] _5281;
    wire [2:0] _5273;
    wire [2:0] _5274;
    wire [2:0] _5267;
    wire _5263;
    wire _5264;
    wire _5261;
    wire _5265;
    wire [2:0] _5268;
    wire _5258;
    wire _5259;
    wire _5257;
    wire _5260;
    wire [2:0] _5270;
    wire [2:0] _5271;
    wire _5255;
    wire [2:0] _5272;
    wire _5254;
    wire [2:0] _5275;
    wire [2:0] _95;
    reg [2:0] _5278;
    wire [2:0] _5282;
    wire [2:0] _96;
    wire _5286;
    wire _5285;
    wire _5287;
    wire [2:0] _5289;
    wire _5295;
    wire [2:0] _5296;
    wire _5309;
    wire [2:0] _5310;
    wire _5337;
    wire [2:0] _5338;
    wire [2:0] _5339;
    wire [2:0] _5388;
    wire [3:0] _5389;
    wire [3:0] _5391;
    wire [3:0] _5283;
    wire _5392;
    wire [27:0] _5395;
    wire [31:0] _5397;
    wire _5398;
    wire _5399;
    wire [47:0] _5401;
    reg [47:0] _5404;
    wire [47:0] _97;
    wire [5:0] _5415;
    wire [1:0] _5413;
    reg [1:0] _3482;
    wire [1:0] _5414;
    wire [1:0] _3538;
    wire [1:0] _3540;
    reg [1:0] _3543;
    wire [19:0] _5417;
    wire [31:0] _5419;
    wire [31:0] _5420;
    wire [30:0] _5421;
    wire [31:0] _5423;
    wire [31:0] _5428;
    wire [30:0] _5429;
    wire [31:0] _5431;
    wire [31:0] _5436;
    wire [30:0] _5437;
    wire [31:0] _5439;
    wire [31:0] _5444;
    wire [30:0] _5445;
    wire [31:0] _5447;
    wire [31:0] _5452;
    wire [30:0] _5453;
    wire [31:0] _5455;
    wire [31:0] _5460;
    wire [30:0] _5461;
    wire [31:0] _5463;
    wire [31:0] _5468;
    wire [30:0] _5469;
    wire [31:0] _5471;
    wire [31:0] _5476;
    wire [30:0] _5477;
    wire [31:0] _5479;
    wire [31:0] _5484;
    wire [30:0] _5485;
    wire [31:0] _5487;
    wire [31:0] _5492;
    wire [30:0] _5493;
    wire [31:0] _5495;
    wire [31:0] _5500;
    wire [30:0] _5501;
    wire [31:0] _5503;
    wire [31:0] _5508;
    wire [30:0] _5509;
    wire [31:0] _5511;
    wire [31:0] _5516;
    wire [30:0] _5517;
    wire [31:0] _5519;
    wire [31:0] _5524;
    wire [30:0] _5525;
    wire [31:0] _5527;
    wire [31:0] _5532;
    wire [30:0] _5533;
    wire [31:0] _5535;
    wire [31:0] _5540;
    wire [30:0] _5541;
    wire [31:0] _5543;
    wire [31:0] _5548;
    wire [30:0] _5549;
    wire [31:0] _5551;
    wire [31:0] _5556;
    wire [30:0] _5557;
    wire [31:0] _5559;
    wire [31:0] _5564;
    wire [30:0] _5565;
    wire [31:0] _5567;
    wire [31:0] _5572;
    wire [30:0] _5573;
    wire [31:0] _5575;
    wire [31:0] _5580;
    reg _3559;
    reg _3486;
    wire _5409;
    wire [31:0] _5581;
    reg _5407;
    wire _5408;
    wire [31:0] _5583;
    wire [31:0] _98;
    reg [31:0] _5412;
    wire [31:0] _99;
    wire [7:0] _10851;
    wire [2:0] _10850;
    reg [7:0] _10857;
    wire [7:0] _10848;
    wire [7:0] _10846;
    wire [7:0] _10844;
    wire [7:0] _10842;
    wire [7:0] _10840;
    wire [7:0] _10838;
    wire [7:0] _10836;
    wire [7:0] _10834;
    wire [2:0] _10832;
    reg [7:0] _10849;
    wire _10831;
    wire [7:0] _10858;
    wire [7:0] _100;
    wire [7:0] _10828;
    wire [7:0] _10826;
    wire [15:0] _101;
    wire [7:0] _10825;
    wire [7:0] _5590;
    wire [7:0] _102;
    wire [3:0] _10823;
    wire [7:0] _10824;
    wire [7:0] _10821;
    wire [3:0] _10819;
    wire [7:0] _10820;
    wire [23:0] _5591;
    wire [23:0] _103;
    wire [7:0] _10817;
    wire [7:0] _10816;
    wire [7:0] _10815;
    wire [7:0] _10814;
    wire [7:0] _10813;
    wire [7:0] _5635;
    wire [7:0] _5636;
    wire _5632;
    wire _5633;
    wire _5624;
    wire _5621;
    wire _5622;
    wire _5618;
    wire _5615;
    wire _5616;
    wire _5617;
    wire _5619;
    wire _5623;
    wire _5625;
    wire _5614;
    wire _5626;
    wire _5627;
    wire _5634;
    wire [7:0] _5637;
    wire [7:0] _5639;
    wire [7:0] _104;
    reg [7:0] _5630;
    wire [7:0] _5687;
    wire _5683;
    wire _5684;
    wire _5675;
    wire _5672;
    wire _5673;
    wire _5669;
    wire _5666;
    wire _5667;
    wire _5668;
    wire _5670;
    wire _5674;
    wire _5676;
    wire _5613;
    wire _5664;
    wire _5665;
    wire _5677;
    wire _5678;
    wire _5685;
    wire [7:0] _5688;
    wire [7:0] _5690;
    wire [7:0] _105;
    reg [7:0] _5681;
    wire [7:0] _5733;
    wire _5729;
    wire _5730;
    wire _5723;
    wire _5724;
    wire _5731;
    wire [7:0] _5734;
    wire [7:0] _5736;
    wire [7:0] _106;
    reg [7:0] _5727;
    wire [7:0] _5746;
    wire _5742;
    wire _5743;
    wire _5744;
    wire [7:0] _5747;
    wire [7:0] _5749;
    wire [7:0] _107;
    reg [7:0] _5740;
    wire [7:0] _5786;
    wire _5782;
    wire _5783;
    wire _5777;
    wire _5784;
    wire [7:0] _5787;
    wire _5760;
    wire _5759;
    wire _5761;
    wire _5762;
    wire _108;
    reg _5594;
    wire [7:0] _5789;
    wire [7:0] _109;
    reg [7:0] _5780;
    wire [39:0] _5790;
    wire [39:0] _110;
    wire [7:0] _10812;
    wire [3:0] _10811;
    reg [7:0] _10829;
    wire [7:0] _10808;
    wire [7:0] _111;
    wire [7:0] _10806;
    wire [4:0] _10803;
    wire _10801;
    wire [7:0] _10804;
    wire [7:0] _10800;
    wire [7:0] _10799;
    wire [7:0] _10798;
    wire [7:0] _10797;
    wire _5860;
    wire _5823;
    wire _5861;
    wire _5866;
    wire _5868;
    wire _112;
    reg _5864;
    wire _113;
    wire _5884;
    wire _5889;
    wire _5891;
    wire _114;
    reg _5887;
    wire _115;
    wire _116;
    wire _117;
    wire [7:0] _10796;
    wire [3:0] _5898;
    wire [3:0] _5897;
    wire _5899;
    wire [7:0] _5900;
    wire [7:0] _5901;
    wire [7:0] _118;
    reg [7:0] _3342;
    wire [3:0] _5903;
    wire [3:0] _5902;
    wire _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _119;
    reg [7:0] _3345;
    wire [3:0] _5907;
    wire _5909;
    wire [7:0] _5910;
    wire [7:0] _5911;
    wire [7:0] _120;
    reg [7:0] _3348;
    wire [3:0] _10794;
    reg [7:0] _10809;
    wire [7:0] _10792;
    wire [2:0] _5947;
    wire [2:0] _5915;
    wire [2:0] _5917;
    wire [2:0] _5918;
    wire [2:0] _5948;
    wire [2:0] _5950;
    wire [2:0] _5952;
    wire [2:0] _121;
    reg [2:0] _5914;
    wire [7:0] _5995;
    wire [2:0] _5988;
    wire [2:0] _5958;
    wire [2:0] _5959;
    wire [2:0] _5989;
    wire [2:0] _5991;
    wire [2:0] _5993;
    wire [2:0] _122;
    reg [2:0] _5955;
    wire [7:0] _5994;
    wire [15:0] _5996;
    wire [15:0] _123;
    wire [7:0] _10791;
    wire [7:0] _10790;
    wire [7:0] _10789;
    wire [23:0] _6012;
    wire [15:0] _6009;
    wire _6010;
    wire _6007;
    wire _6005;
    wire _6008;
    wire _6011;
    wire [23:0] _6013;
    wire [23:0] _6014;
    wire [23:0] _6015;
    wire [23:0] _124;
    reg [23:0] _6002;
    wire [7:0] _10788;
    wire [31:0] _6016;
    wire [31:0] _6017;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [31:0] _126;
    wire [7:0] _10787;
    wire [5:0] _3477;
    wire [5:0] _127;
    wire [7:0] _10786;
    wire [2:0] _6117;
    wire [2:0] _6119;
    wire [2:0] _128;
    reg [2:0] _6116;
    wire [2:0] _129;
    wire _6112;
    wire [2:0] _6102;
    wire [2:0] _6098;
    wire [2:0] _6099;
    wire [2:0] _6103;
    wire [2:0] _6094;
    wire [2:0] _6093;
    wire [2:0] _6095;
    wire [2:0] _6096;
    wire [2:0] _6104;
    wire _6087;
    wire _6080;
    wire _6081;
    wire _6082;
    wire _6083;
    wire _6088;
    wire _6089;
    wire _6073;
    wire _6074;
    wire _6072;
    wire _6075;
    wire _6076;
    wire _6077;
    wire _6069;
    wire _6070;
    wire _6127;
    wire _6129;
    wire [1:0] _6131;
    wire _6124;
    wire _6126;
    wire [1:0] _6133;
    wire [1:0] _6134;
    wire [1:0] _130;
    reg [1:0] _6066;
    wire _6067;
    wire _6068;
    wire _6071;
    wire _6078;
    wire _131;
    reg f_tw_v;
    wire _6060;
    wire _6061;
    wire _132;
    reg f_s2_v;
    wire _6056;
    wire _6057;
    wire _6055;
    wire _6058;
    wire _6053;
    wire _6050;
    wire _6045;
    wire _6046;
    wire _6047;
    wire _6048;
    wire _6051;
    wire [1:0] _2186;
    wire _2188;
    wire _6137;
    wire _2088;
    wire _2089;
    wire _6138;
    wire _133;
    reg _2155;
    wire _6052;
    wire _6054;
    wire _6059;
    wire _6062;
    wire _6042;
    wire [15:0] _6144;
    wire _6145;
    wire [15:0] _6141;
    wire _6142;
    wire [15:0] _6139;
    wire _6140;
    wire _6143;
    wire _6146;
    wire _6147;
    wire _6150;
    wire _134;
    reg _6040;
    wire [15:0] _6153;
    wire _6154;
    wire [15:0] _6151;
    wire _6152;
    wire _6155;
    wire _6156;
    wire _6159;
    wire _135;
    reg _6036;
    wire _6021;
    wire _6025;
    wire _6029;
    wire _6033;
    wire _6037;
    wire _6041;
    wire _6043;
    wire _6063;
    wire _6079;
    wire _6090;
    wire [2:0] _6105;
    wire _6107;
    wire _6108;
    wire _6113;
    wire _6161;
    wire _6163;
    wire _136;
    reg _6111;
    wire _137;
    wire _138;
    wire _6217;
    wire _5775;
    wire [7:0] _6165;
    wire [7:0] _6166;
    wire [7:0] _6168;
    wire [7:0] _139;
    reg [7:0] _2179;
    wire _6175;
    wire _6177;
    wire _583;
    wire _579;
    wire _584;
    wire [23:0] _572;
    wire [23:0] _6171;
    wire [23:0] _6170;
    wire [23:0] _6172;
    wire [23:0] _6173;
    wire [23:0] _140;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _573;
    wire _568;
    wire _574;
    wire _575;
    wire _585;
    wire _6178;
    wire _6180;
    wire _141;
    reg tr_full;
    wire [3:0] _6187;
    wire [3:0] _6186;
    wire _6188;
    wire _6183;
    wire _6184;
    wire _6181;
    wire _6182;
    wire _6185;
    wire _6189;
    wire [7:0] _6190;
    wire [7:0] _142;
    reg [7:0] _562;
    wire [7:0] _559;
    wire [7:0] _563;
    wire _565;
    wire _566;
    wire _6192;
    wire _6194;
    wire _143;
    reg f_tr_first;
    wire _548;
    wire _543;
    wire _544;
    wire _549;
    wire _567;
    wire _5774;
    wire _5776;
    wire _5772;
    wire _5765;
    wire [24:0] _1808;
    reg [2:0] _1806;
    wire _6201;
    wire [12:0] _6197;
    reg [1:0] _1814;
    reg [15:0] _1815;
    wire _6196;
    wire [12:0] _6199;
    wire [24:0] _6202;
    wire [24:0] _6203;
    wire [24:0] _144;
    reg [24:0] f_wt_d;
    wire [7:0] _6204;
    wire [7:0] _6205;
    wire [7:0] _145;
    reg [7:0] f_s1_addr;
    wire _2044;
    wire [6:0] _2041;
    wire [6:0] _2042;
    wire [6:0] _2033;
    wire [6:0] _2028;
    wire [6:0] _2034;
    wire _2027;
    wire [6:0] _2043;
    wire [7:0] f_cov_addr;
    wire _2049;
    wire _6210;
    wire _6206;
    wire _6207;
    wire _598;
    wire _599;
    wire _5769;
    wire _5770;
    wire _5767;
    wire _5768;
    wire _5771;
    wire _6208;
    wire _146;
    reg f_wt_v;
    wire _6209;
    wire _6211;
    wire _147;
    reg f_s1_v;
    wire _2026;
    wire _2050;
    wire _5763;
    wire _6212;
    wire _148;
    reg f_tr_on;
    wire _2024;
    wire _2023;
    wire f_cov_fire;
    wire _5764;
    wire _5766;
    wire f_cov_drop;
    wire _6213;
    wire _6215;
    wire _6218;
    wire _149;
    reg _3549;
    wire _150;
    wire _6225;
    wire _5737;
    wire _6223;
    wire _6226;
    wire _151;
    reg _6221;
    wire _152;
    wire _6241;
    wire _6227;
    wire f_pkt_drop1;
    wire _153;
    wire _6229;
    wire f_pkt_drop0;
    wire _154;
    wire _6236;
    wire _6234;
    wire _5721;
    wire _5714;
    wire _5722;
    wire _5662;
    wire _5658;
    wire _5663;
    wire _6231;
    wire _155;
    wire _6232;
    wire _6233;
    wire _6235;
    wire _6237;
    wire _6239;
    wire _6242;
    wire _156;
    reg _3546;
    wire _157;
    wire [7:0] _10784;
    wire [3:0] _6243;
    wire _6244;
    wire [7:0] _6245;
    wire [7:0] _6246;
    wire [7:0] _158;
    reg [7:0] _3335;
    wire [7:0] _10783;
    wire [7:0] _10781;
    wire [1:0] _3552;
    wire _3554;
    wire _159;
    wire _160;
    wire _161;
    wire _10779;
    wire _162;
    wire _10778;
    wire [127:0] _3505;
    wire [127:0] _3501;
    wire [127:0] _3497;
    wire [127:0] _3493;
    wire [511:0] _3506;
    wire _3507;
    wire [1:0] _3487;
    wire _3489;
    wire _3508;
    wire _163;
    wire _6262;
    wire _6255;
    wire _6256;
    wire _6258;
    wire _6249;
    wire _6248;
    wire _6250;
    wire _6251;
    wire _164;
    reg _6254;
    wire _6260;
    wire _6263;
    wire _165;
    reg _3589;
    wire _3585;
    wire [2:0] _6280;
    wire [2:0] _6278;
    wire [2:0] _6281;
    wire _3850;
    wire [2:0] _6269;
    wire _6271;
    wire _6267;
    wire _6268;
    wire _6272;
    wire _6275;
    wire _166;
    reg _3849;
    wire _3851;
    wire _3838;
    wire _3839;
    wire _3840;
    wire _6276;
    wire [2:0] _6282;
    reg [2:0] _6285;
    wire [2:0] _167;
    wire _3581;
    wire _3582;
    wire [4:0] _6289;
    wire [3:0] _6287;
    wire [3:0] _6286;
    wire _6288;
    wire [4:0] _6290;
    wire [4:0] _6291;
    wire [4:0] _168;
    reg [4:0] _3574;
    wire [5:0] _3575;
    wire _3576;
    wire _3577;
    wire _3571;
    wire _3578;
    wire [5:0] _3561;
    wire [4:0] _6296;
    wire _6295;
    wire [5:0] _6297;
    wire [3:0] _6293;
    wire [3:0] _6292;
    wire _6294;
    wire [5:0] _6298;
    wire [5:0] _6299;
    wire [5:0] _169;
    reg [5:0] _3562;
    wire [4:0] _3563;
    wire _3565;
    wire [4:0] _3567;
    wire [5:0] _3568;
    wire _3569;
    wire _3570;
    wire _3579;
    wire _3583;
    wire _3584;
    wire _3586;
    wire _3590;
    wire _170;
    wire _171;
    wire [1:0] _3509;
    wire _3511;
    wire _3512;
    wire _172;
    wire [7:0] _10780;
    wire [3:0] _10777;
    reg [7:0] _10793;
    wire _10776;
    wire [7:0] _10810;
    wire _10775;
    wire [7:0] _10830;
    wire _10773;
    wire _10772;
    wire _10774;
    wire [7:0] _10859;
    wire [6:0] _173;
    wire [7:0] _10768;
    wire [6:0] _174;
    wire [7:0] _10767;
    wire [6:0] _175;
    wire [7:0] _10766;
    wire [1:0] _10765;
    reg [7:0] _10770;
    wire [3:0] _10761;
    wire [1:0] _10759;
    wire [7:0] _10762;
    wire [3:0] _6311;
    wire _6307;
    wire _6308;
    wire _6309;
    wire [3:0] _6312;
    wire [3:0] _6314;
    wire [3:0] _176;
    reg [3:0] _6305;
    wire [3:0] _177;
    wire _6301;
    wire f_tb_lost;
    wire _6319;
    wire _6315;
    wire _6320;
    wire _6321;
    wire _6326;
    wire _6328;
    wire _178;
    reg _6324;
    wire _179;
    wire [7:0] _10757;
    wire [2:0] _10752;
    wire [3:0] _6540;
    wire [3:0] _6538;
    wire [3:0] _6541;
    wire [3:0] _6535;
    wire [3:0] _6533;
    wire [3:0] _6536;
    wire [3:0] _6542;
    wire [3:0] _6529;
    wire [3:0] _6527;
    wire [3:0] _6530;
    wire _6522;
    wire [3:0] _6524;
    wire _6519;
    wire [3:0] _6521;
    wire [3:0] _6525;
    wire [3:0] _6531;
    wire [3:0] _6543;
    wire _6515;
    wire [3:0] _6517;
    wire _6512;
    wire [3:0] _6514;
    wire [3:0] _6518;
    wire [3:0] _6544;
    wire [3:0] _6545;
    wire [3:0] _6547;
    wire [3:0] _180;
    reg [3:0] _6511;
    wire [3:0] _181;
    wire _10750;
    wire _6507;
    wire _6495;
    wire _6494;
    wire _6496;
    wire _6497;
    wire _6498;
    wire _6490;
    wire _6489;
    wire _6491;
    wire _6492;
    wire _6493;
    wire _6499;
    wire _6500;
    wire _6486;
    wire _6487;
    wire _6488;
    wire _6501;
    wire _6480;
    wire _6479;
    wire _6481;
    wire _6482;
    wire _6483;
    wire _6484;
    wire _6475;
    wire _6476;
    wire _6477;
    wire _5847;
    wire _5859;
    wire _6478;
    wire _6485;
    wire _6502;
    wire _6465;
    wire _6464;
    wire _6466;
    wire _6467;
    wire _6468;
    wire _6460;
    wire _6459;
    wire _6461;
    wire _6462;
    wire _6463;
    wire _6469;
    wire _6470;
    wire _6456;
    wire _6457;
    wire _6458;
    wire _6471;
    wire _6450;
    wire _6449;
    wire _6451;
    wire _6452;
    wire _6453;
    wire _6454;
    wire _6445;
    wire _6446;
    wire _6447;
    wire _5829;
    wire _5841;
    wire _6448;
    wire _6455;
    wire _6472;
    wire _6440;
    wire _6438;
    wire _6441;
    wire _6442;
    wire _6436;
    wire _6437;
    wire _6443;
    wire _6418;
    wire _6419;
    wire _6420;
    wire _6421;
    wire _6422;
    wire _6416;
    wire _6417;
    wire _6423;
    wire _6408;
    wire _6409;
    wire _6410;
    wire _6411;
    wire _6412;
    wire _6406;
    wire _6407;
    wire _6413;
    wire _6399;
    wire _6400;
    wire _6401;
    wire _6402;
    wire _6403;
    wire _6397;
    wire _6398;
    wire _6404;
    wire _6414;
    wire _6424;
    wire _6444;
    wire _6473;
    wire _6386;
    wire _6387;
    wire _6388;
    wire _6389;
    wire _6390;
    wire _6384;
    wire _6385;
    wire _6391;
    wire _6376;
    wire _6377;
    wire _6378;
    wire _6379;
    wire _6380;
    wire _6374;
    wire _6375;
    wire _6381;
    wire _6367;
    wire _6368;
    wire _6369;
    wire _6370;
    wire _6371;
    wire _6365;
    wire _6366;
    wire _6372;
    wire _6382;
    wire _6392;
    wire _6358;
    wire _6359;
    wire _6360;
    wire _6361;
    wire _6362;
    wire _6352;
    wire _6353;
    wire _6354;
    wire _6355;
    wire _6356;
    wire _6350;
    wire _6351;
    wire _6357;
    wire _6363;
    wire _6393;
    wire _6346;
    wire _6347;
    wire _6343;
    wire _6344;
    wire _6348;
    wire _6394;
    wire _6340;
    wire _6338;
    wire _6337;
    wire _6339;
    wire _6341;
    wire [1:0] _4153;
    wire [3:0] _4154;
    wire [7:0] _4155;
    wire [7:0] _4156;
    wire [1:0] _4150;
    wire [3:0] _4151;
    wire [7:0] _4152;
    wire [7:0] _4157;
    wire [7:0] _4158;
    wire [7:0] _6331;
    wire [3:0] _4445;
    wire [7:0] _4447;
    wire [5:0] _4441;
    wire [7:0] _4443;
    wire [6:0] _4437;
    wire [7:0] _4439;
    wire [7:0] _4434;
    wire [7:0] _4433;
    reg [7:0] _4436;
    wire _4426;
    wire [7:0] _4440;
    wire _4425;
    wire [7:0] _4444;
    wire _4424;
    wire [7:0] _4448;
    wire _4411;
    wire f_a_tx_en;
    wire [7:0] _4449;
    wire [1:0] _4144;
    wire _4146;
    wire _4147;
    wire [1:0] _4140;
    wire _4142;
    wire _4143;
    wire [1:0] _4136;
    wire _4138;
    wire _4139;
    wire [1:0] _4132;
    wire _4134;
    wire _4135;
    wire [1:0] _4128;
    wire _4130;
    wire _4131;
    wire [1:0] _4124;
    wire _4126;
    wire _4127;
    wire [1:0] _4120;
    wire _4122;
    wire _4123;
    wire [15:0] _4115;
    wire [1:0] _4116;
    wire _4118;
    wire _4119;
    wire [7:0] _4148;
    wire [1:0] _4109;
    wire _4111;
    wire _4112;
    wire [1:0] _4105;
    wire _4107;
    wire _4108;
    wire [1:0] _4101;
    wire _4103;
    wire _4104;
    wire [1:0] _4097;
    wire _4099;
    wire _4100;
    wire [1:0] _4093;
    wire _4095;
    wire _4096;
    wire [1:0] _4089;
    wire _4091;
    wire _4092;
    wire [1:0] _4085;
    wire _4087;
    wire _4088;
    wire [15:0] _4080;
    wire [1:0] _4081;
    wire _4083;
    wire _4084;
    wire [7:0] _4113;
    wire [1:0] _4075;
    wire _4077;
    wire _4078;
    wire [1:0] _4071;
    wire _4073;
    wire _4074;
    wire [1:0] _4067;
    wire _4069;
    wire _4070;
    wire [1:0] _4063;
    wire _4065;
    wire _4066;
    wire [1:0] _4059;
    wire _4061;
    wire _4062;
    wire [1:0] _4055;
    wire _4057;
    wire _4058;
    wire [1:0] _4051;
    wire _4053;
    wire _4054;
    wire [15:0] _4046;
    wire [1:0] _4047;
    wire _4049;
    wire _4050;
    wire [7:0] _4079;
    wire [1:0] _4041;
    wire _4043;
    wire _4044;
    wire [1:0] _4037;
    wire _4039;
    wire _4040;
    wire [1:0] _4033;
    wire _4035;
    wire _4036;
    wire [1:0] _4029;
    wire _4031;
    wire _4032;
    wire [1:0] _4025;
    wire _4027;
    wire _4028;
    wire [1:0] _4021;
    wire _4023;
    wire _4024;
    wire [1:0] _4017;
    wire _4019;
    wire _4020;
    wire [15:0] _4012;
    wire [1:0] _4013;
    wire _4015;
    wire _4016;
    wire [7:0] _4045;
    wire [1:0] _4007;
    wire _4009;
    wire _4010;
    wire [1:0] _4003;
    wire _4005;
    wire _4006;
    wire [1:0] _3999;
    wire _4001;
    wire _4002;
    wire [1:0] _3995;
    wire _3997;
    wire _3998;
    wire [1:0] _3991;
    wire _3993;
    wire _3994;
    wire [1:0] _3987;
    wire _3989;
    wire _3990;
    wire [1:0] _3983;
    wire _3985;
    wire _3986;
    wire [15:0] _3978;
    wire [1:0] _3979;
    wire _3981;
    wire _3982;
    wire [7:0] _4011;
    reg [7:0] _4114;
    wire [7:0] _4149;
    wire [7:0] _6330;
    wire [7:0] _6332;
    wire _6334;
    wire _6335;
    wire _3975;
    wire f_drive;
    wire _6329;
    wire _6336;
    wire _6342;
    wire _6395;
    wire _6474;
    wire _6503;
    wire _6508;
    wire _6554;
    wire _6550;
    wire _6549;
    wire _6551;
    wire _6552;
    wire _182;
    reg _4743;
    wire _6556;
    wire _183;
    reg _6506;
    wire _184;
    wire [7:0] _10753;
    wire [5:0] _6560;
    wire [1:0] _6557;
    wire [3:0] _6558;
    wire [5:0] _6559;
    wire [5:0] _6561;
    wire [5:0] _185;
    wire [7:0] _10749;
    wire [1:0] _6562;
    wire _6564;
    wire _6565;
    wire _186;
    wire [127:0] _6573;
    wire [127:0] _6572;
    wire [127:0] _6571;
    wire [127:0] _6570;
    wire [511:0] _6574;
    wire _6575;
    wire [1:0] _6566;
    wire _6568;
    wire _6569;
    wire _6576;
    wire _187;
    wire _6586;
    wire _6588;
    wire _6584;
    wire _6590;
    wire _6591;
    wire _6592;
    wire _6579;
    reg _6580;
    wire _188;
    wire _6581;
    wire _189;
    wire _6582;
    wire _6593;
    wire _6595;
    wire _190;
    reg _6598;
    wire _191;
    wire _6599;
    wire _192;
    wire [1:0] _6600;
    wire _6602;
    wire _6603;
    wire _6604;
    wire _193;
    wire [7:0] _10747;
    wire [7:0] _10745;
    wire [7:0] _10743;
    wire [7:0] _10741;
    wire _6608;
    wire _6606;
    wire _6607;
    wire _6609;
    wire [7:0] _6610;
    wire [7:0] _194;
    reg [7:0] _3324;
    wire [3:0] _10738;
    wire [3:0] _10661;
    wire [2:0] _10660;
    wire [6:0] _10662;
    wire _540;
    wire _535;
    wire _541;
    reg [1:0] _10652;
    wire [1:0] _10644;
    wire [1:0] _10640;
    wire _10631;
    wire [1:0] _10633;
    wire _10630;
    wire [1:0] _10635;
    wire _10629;
    wire [1:0] _10637;
    wire [1:0] _10638;
    wire [1:0] _10641;
    wire _10626;
    wire [1:0] _10628;
    wire _10624;
    wire [1:0] _10642;
    wire _10623;
    wire [1:0] _10645;
    wire _10303;
    wire _10301;
    wire _10304;
    wire _10305;
    wire _2012;
    wire _2013;
    wire _2010;
    wire _2014;
    wire [7:0] _2005;
    wire [7:0] _2004;
    wire [7:0] _2006;
    wire _2008;
    wire _2015;
    wire _2003;
    wire _2016;
    wire [7:0] _1998;
    wire _2000;
    wire _1991;
    wire [15:0] _1986;
    wire _1987;
    wire _1988;
    wire _1985;
    wire _1989;
    wire _1992;
    wire _1984;
    wire _1993;
    wire _1981;
    wire _1977;
    wire _1978;
    wire _1975;
    wire _1979;
    wire _1982;
    wire _1973;
    wire [15:0] _1968;
    wire _1969;
    wire _1966;
    wire _1970;
    wire _1964;
    wire _1971;
    wire _1974;
    wire [1:0] _1963;
    reg _1994;
    wire _1961;
    wire _1959;
    wire _1962;
    wire _1995;
    wire _1952;
    wire _1951;
    wire _1953;
    wire _1954;
    wire _1955;
    wire [3:0] _1949;
    reg _1956;
    wire _1957;
    wire [15:0] _1941;
    wire [15:0] _1940;
    wire [15:0] _1942;
    wire [14:0] _1938;
    wire [14:0] _1937;
    wire _1939;
    wire [15:0] _1944;
    wire _1946;
    wire [16:0] _1931;
    reg [16:0] _1932;
    wire [15:0] _1921;
    wire [15:0] _1920;
    wire [15:0] _1922;
    wire [14:0] _1916;
    wire [14:0] _1915;
    wire _1913;
    wire _1914;
    wire [14:0] _1917;
    wire _1919;
    wire [15:0] _1924;
    wire [16:0] _1925;
    wire [16:0] _1926;
    reg [16:0] _1929;
    wire [16:0] _1933;
    wire _1934;
    wire _1935;
    wire [15:0] _1907;
    wire [14:0] _1905;
    wire [15:0] _1906;
    wire _1904;
    wire [15:0] _1908;
    wire _1910;
    reg [16:0] _1900;
    wire [13:0] _1892;
    wire [16:0] _1893;
    wire [15:0] _1889;
    wire [14:0] _1886;
    wire [14:0] _1885;
    wire _1883;
    wire _1884;
    wire [14:0] _1887;
    wire [15:0] _1888;
    wire _1880;
    wire _1879;
    wire _1877;
    wire _1878;
    wire _1881;
    wire [15:0] _1890;
    wire [16:0] _1891;
    wire [16:0] _1894;
    reg [16:0] _1897;
    wire [16:0] _1901;
    wire [16:0] _1875;
    wire _1902;
    wire _1903;
    wire _1911;
    wire _1936;
    wire [1:0] _1813;
    reg [15:0] _1872;
    wire _1874;
    wire _1947;
    wire [7:0] _1866;
    wire _1868;
    wire _1869;
    wire _1865;
    wire _1870;
    wire [7:0] _1859;
    wire [7:0] _1857;
    wire [7:0] _1858;
    wire [7:0] _1860;
    wire _1862;
    wire _1863;
    wire _1871;
    wire _1948;
    wire _1958;
    wire _1996;
    wire _1997;
    wire _2001;
    wire _2002;
    wire f_fire3;
    wire _1316;
    wire _1317;
    wire _1314;
    wire _1318;
    wire [7:0] _1309;
    wire [7:0] _1308;
    wire [7:0] _1310;
    wire _1312;
    wire _1319;
    wire _1307;
    wire _1320;
    wire [7:0] _1250;
    wire _1252;
    wire _1241;
    wire _1237;
    wire _1238;
    wire _1235;
    wire _1239;
    wire _1242;
    wire _1234;
    wire _1243;
    wire _1223;
    wire _1219;
    wire _1220;
    wire _1217;
    wire _1221;
    wire _1224;
    wire _1215;
    wire [15:0] _1210;
    wire _1211;
    wire _1201;
    wire _1212;
    wire _1199;
    wire _1213;
    wire _1216;
    wire [1:0] _1198;
    reg _1244;
    wire _1192;
    wire _1190;
    wire _1193;
    wire _1245;
    wire _1008;
    wire _1007;
    wire _1009;
    wire _1010;
    wire _1011;
    wire [3:0] _1005;
    reg _1185;
    wire _1186;
    wire [15:0] _997;
    wire [15:0] _996;
    wire [15:0] _998;
    wire [14:0] _993;
    wire _995;
    wire [15:0] _1000;
    wire _1002;
    reg [16:0] _988;
    wire [15:0] _977;
    wire [15:0] _976;
    wire [15:0] _978;
    wire [14:0] _972;
    wire [14:0] _971;
    wire _969;
    wire _970;
    wire [14:0] _973;
    wire _975;
    wire [15:0] _980;
    wire [16:0] _981;
    wire [16:0] _982;
    reg [16:0] _985;
    wire [16:0] _989;
    wire _990;
    wire _991;
    wire [15:0] _963;
    wire [14:0] _961;
    wire [15:0] _962;
    wire _960;
    wire [15:0] _964;
    wire _966;
    reg [16:0] _956;
    wire [16:0] _949;
    wire [15:0] _666;
    wire [14:0] _663;
    wire [14:0] _662;
    wire _660;
    wire _661;
    wire [14:0] _664;
    wire [15:0] _665;
    wire _657;
    wire _652;
    wire _650;
    wire _651;
    wire _658;
    wire [15:0] _667;
    wire [16:0] _668;
    wire [16:0] _950;
    reg [16:0] _953;
    wire [16:0] _957;
    wire [16:0] _640;
    wire _958;
    wire _959;
    wire _967;
    wire _992;
    wire [1:0] _635;
    reg [15:0] _636;
    wire _638;
    wire _1003;
    wire [7:0] _629;
    wire _631;
    wire _632;
    wire _617;
    wire _633;
    wire [7:0] _610;
    wire [7:0] _608;
    wire [7:0] _609;
    wire [7:0] _611;
    wire _613;
    wire [127:0] _10294;
    reg [127:0] _10295;
    wire [127:0] _10291;
    wire _10287;
    wire [127:0] _10288;
    reg [2:0] _10282;
    wire [2:0] _10273;
    wire [2:0] _10269;
    wire _10264;
    wire [2:0] _10266;
    wire [2:0] _10262;
    wire [2:0] _10263;
    wire [7:0] _3533;
    wire _3535;
    wire _3536;
    wire _3531;
    wire _3529;
    wire _3530;
    wire _3532;
    wire f_unexp_now;
    reg _6625;
    wire _6614;
    wire _6615;
    wire _6617;
    wire _6618;
    wire _6613;
    wire _6611;
    wire _6619;
    wire _195;
    reg _6622;
    wire _6626;
    wire _196;
    wire _3527;
    reg [15:0] _10257;
    wire [15:0] _10248;
    wire _10244;
    wire [14:0] _10243;
    wire [15:0] _10245;
    wire [15:0] _10240;
    wire [15:0] _10241;
    wire _10237;
    wire _10238;
    wire _10239;
    wire [15:0] _10242;
    wire _10234;
    wire _10235;
    wire [15:0] _10246;
    wire [2:0] _9948;
    wire [2:0] _9946;
    wire [2:0] _9945;
    wire [2:0] _9944;
    wire [2:0] _9943;
    wire _1742;
    wire _1743;
    wire _1740;
    wire _1744;
    wire [7:0] _1735;
    wire [7:0] _1734;
    wire [7:0] _1736;
    wire _1738;
    wire _1745;
    wire _1733;
    wire _1746;
    wire [7:0] _1728;
    wire _1730;
    wire _1721;
    wire _1717;
    wire _1718;
    wire _1715;
    wire _1719;
    wire _1722;
    wire _1714;
    wire _1723;
    wire _1711;
    wire _1707;
    wire _1708;
    wire _1705;
    wire _1709;
    wire _1712;
    wire _1703;
    wire [15:0] _1698;
    wire _1699;
    wire _1689;
    wire _1700;
    wire _1687;
    wire _1701;
    wire _1704;
    wire [1:0] _1686;
    reg _1724;
    wire _1684;
    wire _1682;
    wire _1685;
    wire _1725;
    wire _1675;
    wire _1674;
    wire _1676;
    wire _1677;
    wire _1678;
    wire [3:0] _1672;
    reg _1679;
    wire _1680;
    wire [15:0] _1664;
    wire [15:0] _1663;
    wire [15:0] _1665;
    wire [14:0] _1660;
    wire _1662;
    wire [15:0] _1667;
    wire _1669;
    reg [16:0] _1655;
    wire [15:0] _1644;
    wire [15:0] _1643;
    wire [15:0] _1645;
    wire [14:0] _1639;
    wire [14:0] _1638;
    wire _1636;
    wire _1637;
    wire [14:0] _1640;
    wire _1642;
    wire [15:0] _1647;
    wire [16:0] _1648;
    wire [16:0] _1649;
    reg [16:0] _1652;
    wire [16:0] _1656;
    wire _1657;
    wire _1658;
    wire [15:0] _1630;
    wire [14:0] _1628;
    wire [15:0] _1629;
    wire _1627;
    wire [15:0] _1631;
    wire _1633;
    reg [16:0] _1623;
    wire [16:0] _1616;
    wire [15:0] _1568;
    wire [14:0] _1565;
    wire [14:0] _1564;
    wire _1562;
    wire _1563;
    wire [14:0] _1566;
    wire [15:0] _1567;
    wire _1559;
    wire _1558;
    wire _1556;
    wire _1557;
    wire _1560;
    wire [15:0] _1569;
    wire [16:0] _1570;
    wire [16:0] _1617;
    reg [16:0] _1620;
    wire [16:0] _1624;
    wire [16:0] _1554;
    wire _1625;
    wire _1626;
    wire _1634;
    wire _1659;
    wire [1:0] _1550;
    reg [15:0] _1551;
    wire _1553;
    wire _1670;
    wire [7:0] _1544;
    wire _1546;
    wire _1547;
    wire _1543;
    wire _1548;
    wire [7:0] _1537;
    wire [7:0] _1535;
    wire [7:0] _1536;
    wire [7:0] _1538;
    wire _1540;
    wire _1541;
    wire _1549;
    wire _1671;
    wire _1681;
    wire _1726;
    wire _1727;
    wire _1731;
    wire _1732;
    wire f_fire2;
    wire [1:0] _1750;
    wire _1529;
    wire _1530;
    wire _1527;
    wire _1531;
    wire [7:0] _1522;
    wire [7:0] _1521;
    wire [7:0] _1523;
    wire _1525;
    wire _1532;
    wire _1520;
    wire _1533;
    wire _1304;
    wire _1301;
    wire _1287;
    wire _1284;
    wire _1285;
    wire _1286;
    wire f_valid3;
    wire [7:0] _1291;
    wire _1275;
    wire _1272;
    wire _1273;
    wire _1274;
    wire f_valid2;
    wire [7:0] _1279;
    wire [7:0] _1267;
    wire [7:0] _1258;
    wire [7:0] _1259;
    wire [7:0] _1268;
    wire [7:0] _1280;
    wire [7:0] f_relevant;
    wire [7:0] _1293;
    wire _1295;
    wire _1296;
    wire _1254;
    wire _1255;
    wire f_amb_now;
    wire _1298;
    wire _1302;
    wire _1305;
    wire [7:0] _1248;
    reg [7:0] _6648;
    wire [7:0] _6637;
    wire [7:0] _6630;
    wire [7:0] _6631;
    wire [7:0] _6632;
    wire [7:0] _6638;
    wire _6628;
    wire [7:0] _6639;
    wire _6627;
    wire [7:0] _6640;
    wire [7:0] _6642;
    wire [7:0] _197;
    reg [7:0] _6645;
    wire [7:0] _6649;
    wire [7:0] _198;
    wire [7:0] f_multi_eff;
    wire [7:0] _1515;
    wire _1517;
    wire _1508;
    wire _1504;
    wire _1505;
    wire _1502;
    wire _1506;
    wire _1509;
    wire [3:0] _1230;
    wire [3:0] _1229;
    wire [3:0] _1231;
    wire [15:0] _1225;
    wire _6654;
    wire _6653;
    wire _6655;
    wire _6652;
    wire _6656;
    wire _6651;
    wire _6657;
    wire [14:0] _6650;
    wire [15:0] _6658;
    wire [15:0] _199;
    reg [15:0] _1227;
    wire [3:0] _1228;
    wire [3:0] _1232;
    wire _1501;
    wire _1510;
    wire _1498;
    wire _1494;
    wire _1495;
    wire _1492;
    wire _1496;
    wire _1499;
    wire _1490;
    wire [15:0] _1485;
    wire _1486;
    wire _1476;
    wire _1487;
    wire _1474;
    wire _1488;
    wire _1491;
    wire [1:0] _1197;
    wire [1:0] _6661;
    wire _6660;
    wire [1:0] _6662;
    wire [1:0] _6663;
    wire [1:0] _200;
    reg [1:0] _1196;
    wire [1:0] _1473;
    reg _1511;
    wire _1471;
    reg [1:0] _6666;
    wire [1:0] _201;
    wire _6673;
    wire [1:0] _6668;
    wire [1:0] _6667;
    wire [1:0] _6669;
    wire [1:0] _6670;
    wire [1:0] _202;
    reg [1:0] _6674;
    wire [1:0] _203;
    wire [1:0] _6675;
    wire [1:0] _204;
    wire _1189;
    wire _1469;
    wire _1472;
    wire _1512;
    wire [5:0] _6677;
    wire [5:0] _6676;
    wire _6678;
    wire _6679;
    wire [7:0] _6680;
    wire [7:0] _205;
    reg [7:0] _1179;
    wire [7:0] _1180;
    wire [7:0] _1181;
    wire _1183;
    wire _1172;
    wire _1173;
    wire _1174;
    wire _1175;
    wire _6684;
    wire _6682;
    wire _6685;
    wire _6687;
    wire _6689;
    wire _206;
    reg _1171;
    wire _1176;
    wire f_flag15;
    wire [7:0] _7214;
    wire _7215;
    wire [7:0] _7172;
    wire [7:0] _7173;
    wire [15:0] _7174;
    wire [15:0] _7168;
    wire [14:0] _7166;
    wire [15:0] _7167;
    wire [15:0] _7169;
    wire [14:0] _7163;
    wire [15:0] _7164;
    wire [14:0] _7156;
    wire [15:0] _7157;
    wire [15:0] _7159;
    wire [14:0] _7153;
    wire [15:0] _7154;
    wire [14:0] _7146;
    wire [15:0] _7147;
    wire [15:0] _7149;
    wire [14:0] _7143;
    wire [15:0] _7144;
    wire [14:0] _7136;
    wire [15:0] _7137;
    wire [15:0] _7139;
    wire [14:0] _7133;
    wire [15:0] _7134;
    wire [14:0] _7126;
    wire [15:0] _7127;
    wire [15:0] _7129;
    wire [14:0] _7123;
    wire [15:0] _7124;
    wire [14:0] _7116;
    wire [15:0] _7117;
    wire [15:0] _7119;
    wire [14:0] _7113;
    wire [15:0] _7114;
    wire [14:0] _7106;
    wire [15:0] _7107;
    wire [15:0] _7109;
    wire [14:0] _7103;
    wire [15:0] _7104;
    wire [14:0] _7096;
    wire [15:0] _7097;
    wire [15:0] _7099;
    wire [14:0] _7093;
    wire [15:0] _7094;
    wire [15:0] _7089;
    wire [15:0] _7090;
    wire _7091;
    wire [15:0] _7100;
    wire _7101;
    wire [15:0] _7110;
    wire _7111;
    wire [15:0] _7120;
    wire _7121;
    wire [15:0] _7130;
    wire _7131;
    wire [15:0] _7140;
    wire _7141;
    wire [15:0] _7150;
    wire _7151;
    wire [15:0] _7160;
    wire _7161;
    wire [15:0] _7170;
    wire [7:0] _7084;
    wire [6:0] _7081;
    wire [7:0] _7083;
    wire [7:0] _7085;
    wire [6:0] _7078;
    wire [7:0] _7080;
    wire [6:0] _7071;
    wire [7:0] _7073;
    wire [7:0] _7075;
    wire [6:0] _7068;
    wire [7:0] _7070;
    wire [6:0] _7061;
    wire [7:0] _7063;
    wire [7:0] _7065;
    wire [6:0] _7058;
    wire [7:0] _7060;
    wire [6:0] _7051;
    wire [7:0] _7053;
    wire [7:0] _7055;
    wire [6:0] _7048;
    wire [7:0] _7050;
    wire [6:0] _7041;
    wire [7:0] _7043;
    wire [7:0] _7045;
    wire [6:0] _7038;
    wire [7:0] _7040;
    wire [6:0] _7031;
    wire [7:0] _7033;
    wire [7:0] _7035;
    wire [6:0] _7028;
    wire [7:0] _7030;
    wire [6:0] _7021;
    wire [7:0] _7023;
    wire [7:0] _7025;
    wire [6:0] _7018;
    wire [7:0] _7020;
    wire [6:0] _7011;
    wire [7:0] _7013;
    wire [7:0] _7015;
    wire [6:0] _7008;
    wire [7:0] _7010;
    reg [7:0] _7004;
    wire _6717;
    wire [7:0] _7005;
    wire [7:0] _6716;
    wire [7:0] _7006;
    wire _7007;
    wire [7:0] _7016;
    wire _7017;
    wire [7:0] _7026;
    wire _7027;
    wire [7:0] _7036;
    wire _7037;
    wire [7:0] _7046;
    wire _7047;
    wire [7:0] _7056;
    wire _7057;
    wire [7:0] _7066;
    wire _7067;
    wire [7:0] _7076;
    wire _7077;
    wire [7:0] _7086;
    wire [15:0] _7087;
    wire _6710;
    wire [15:0] _6713;
    wire _7178;
    wire [15:0] _7180;
    wire [15:0] _7176;
    wire [15:0] _7181;
    wire [15:0] _207;
    reg [15:0] _5586;
    wire _7205;
    wire _7201;
    wire _7199;
    wire _7197;
    wire _7200;
    wire _7202;
    reg _7194;
    wire _7191;
    wire _7195;
    wire _7186;
    reg _7189;
    wire _7196;
    wire _7203;
    wire _7207;
    wire _7209;
    wire _208;
    reg _6708;
    wire [15:0] _6714;
    reg [15:0] _7175;
    wire _7213;
    wire _7211;
    wire _7216;
    wire _6700;
    wire _6701;
    reg _6704;
    wire _6696;
    reg _6699;
    wire _6695;
    wire _6705;
    wire _7217;
    wire [1:0] _6691;
    wire _6693;
    wire _1163;
    wire _1164;
    wire _1165;
    wire _1166;
    wire _6690;
    wire _6694;
    wire _7219;
    wire _209;
    reg _1162;
    wire _1167;
    wire _1155;
    wire _1156;
    wire _1157;
    wire _1158;
    wire _7248;
    wire _7249;
    wire _7250;
    wire _7251;
    wire _7253;
    wire _7255;
    wire _210;
    reg _1154;
    wire _1159;
    wire [2:0] _7259;
    wire [3:0] _7256;
    wire _7258;
    wire [2:0] _7260;
    wire [2:0] _7261;
    wire [2:0] _211;
    reg [2:0] _1147;
    wire [1:0] _1148;
    wire _1150;
    wire _1151;
    wire _1168;
    reg [7:0] _7270;
    wire [7:0] _7262;
    wire [7:0] _7264;
    wire [7:0] _212;
    reg [7:0] _7267;
    wire [7:0] _7271;
    wire [7:0] f_prev_rx;
    wire [7:0] _1139;
    wire [7:0] _1140;
    wire [7:0] _1141;
    wire _1143;
    wire _1134;
    wire _1135;
    wire _1136;
    wire _1137;
    wire [31:0] _7317;
    wire _7318;
    wire [15:0] _7312;
    wire [15:0] _7313;
    wire [15:0] _7314;
    wire _7316;
    wire _7319;
    wire _7287;
    wire _7288;
    wire _7290;
    wire _7291;
    wire _7292;
    wire _7293;
    wire _7295;
    wire _214;
    reg g_crc_bad;
    wire _7289;
    wire _7306;
    wire [5:0] _7304;
    wire _7305;
    wire _7307;
    wire _7308;
    wire _7309;
    wire _7310;
    wire _7311;
    wire _7299;
    wire _7297;
    wire _7296;
    wire _7298;
    wire _7300;
    wire _215;
    reg g_resid_chk;
    wire _7320;
    wire _7322;
    wire _7324;
    wire _216;
    reg _1133;
    wire _1138;
    wire f_flag13;
    wire _1126;
    wire _1127;
    wire _1128;
    wire _1129;
    wire _1130;
    wire _1116;
    wire _1117;
    wire _1118;
    wire _1119;
    wire _7328;
    wire _7326;
    wire _7329;
    wire _7331;
    wire _7333;
    wire _217;
    reg _1115;
    wire _1120;
    wire _1108;
    wire _1109;
    wire _1110;
    wire _1111;
    wire _7362;
    wire _7363;
    wire _7364;
    wire _7365;
    wire _7367;
    wire _7369;
    wire _218;
    reg _1107;
    wire _1112;
    wire _1100;
    wire _1101;
    wire _1102;
    wire _1103;
    wire _7416;
    wire [15:0] _7410;
    wire [15:0] _7411;
    wire [15:0] _7412;
    wire _7414;
    wire _7417;
    wire _7385;
    wire _7386;
    wire _7388;
    wire _7389;
    wire _7390;
    wire _7391;
    wire _7393;
    wire _219;
    reg g_crc_bad_0;
    wire _7387;
    wire _7404;
    wire _7403;
    wire _7405;
    wire _7406;
    wire _7407;
    wire _7408;
    wire _7409;
    wire _7397;
    wire _7395;
    wire _7394;
    wire _7396;
    wire _7398;
    wire _220;
    reg g_resid_chk_0;
    wire _7418;
    wire _7420;
    wire _7422;
    wire _221;
    reg _1099;
    wire _1104;
    wire _1092;
    wire _1093;
    wire _1094;
    wire _1095;
    wire _1096;
    wire [5:0] _7424;
    wire [5:0] _7423;
    wire _7425;
    wire _7426;
    wire [7:0] _7427;
    wire [7:0] _222;
    reg [7:0] _1082;
    wire [7:0] _1079;
    wire [7:0] _1083;
    wire [3:0] _7428;
    wire _7429;
    wire [7:0] _7430;
    wire [7:0] _7431;
    wire [7:0] _223;
    reg [7:0] _1074;
    wire [6:0] _1075;
    wire [7:0] _1076;
    wire _1071;
    wire [7:0] _1077;
    wire [7:0] _1078;
    wire [7:0] _1084;
    wire f_match_a;
    wire _1067;
    wire _1065;
    wire _1063;
    wire _1061;
    wire _1059;
    wire _1057;
    wire _1055;
    reg [7:0] _7534;
    wire _7448;
    wire _7446;
    wire _7449;
    wire _7450;
    wire [7:0] _7526;
    wire [7:0] _7528;
    wire [7:0] _224;
    reg [7:0] _7531;
    wire [7:0] _7535;
    wire [7:0] _225;
    wire _1054;
    wire _1056;
    wire _1058;
    wire _1060;
    wire _1062;
    wire _1064;
    wire _1066;
    wire _1068;
    reg _7543;
    wire _7440;
    wire _7438;
    wire _7437;
    wire _7439;
    wire _7441;
    wire _7434;
    wire _7433;
    wire _7435;
    wire _7442;
    wire _7443;
    wire _7444;
    wire _7537;
    wire _226;
    reg _7540;
    wire _7544;
    wire _227;
    wire _1069;
    wire _1052;
    wire _1050;
    wire _1048;
    wire _1046;
    wire _1044;
    wire _1042;
    wire _1040;
    wire _1039;
    wire _1041;
    wire _1043;
    wire _1045;
    wire _1047;
    wire _1049;
    wire _1051;
    wire _1053;
    wire _1038;
    wire f_flag6;
    wire [5:0] _7586;
    wire [5:0] _7584;
    wire [5:0] _7587;
    wire [5:0] _7580;
    wire [5:0] _7581;
    wire _7576;
    wire _7570;
    wire _7571;
    wire _7559;
    wire _7558;
    wire _7560;
    wire _7549;
    wire _7554;
    wire _7561;
    wire _7546;
    wire _7545;
    wire _7547;
    wire _7548;
    wire _7563;
    wire _228;
    reg _7557;
    wire _7572;
    wire _7569;
    wire _7573;
    wire _7566;
    wire _7567;
    wire _7184;
    wire _7182;
    wire _7183;
    wire _7185;
    wire _7550;
    reg _7553;
    wire _7564;
    wire _7565;
    wire _7568;
    wire _7574;
    wire _229;
    wire _7577;
    wire _7575;
    wire _7578;
    wire [5:0] _7589;
    reg [5:0] _7592;
    wire [5:0] f_rx_rc;
    wire _3638;
    wire _3639;
    wire _7594;
    wire _6264;
    wire _6265;
    wire _7595;
    wire _7598;
    wire _231;
    reg _3636;
    wire _3640;
    wire _3620;
    wire _3618;
    wire _7605;
    wire _7601;
    wire _7599;
    wire _7600;
    wire _7602;
    wire _7606;
    wire f_rx_push;
    wire _3619;
    wire _3621;
    wire _7582;
    wire [5:0] _7588;
    wire [5:0] _7607;
    reg [5:0] _7610;
    wire [5:0] f_rx_used;
    wire _1032;
    wire _1037;
    wire _1015;
    reg [7:0] _7659;
    wire [6:0] _7649;
    wire [7:0] _7650;
    wire [3:0] _7645;
    wire [7:0] _7646;
    wire [5:0] _7642;
    wire [7:0] _7643;
    wire [6:0] _7639;
    wire [7:0] _7640;
    wire [1:0] _4430;
    wire _4428;
    wire [1:0] _4431;
    reg [7:0] _7648;
    wire [7:0] _7651;
    wire _7637;
    wire _7636;
    wire _7635;
    wire _7634;
    wire _7633;
    wire _7632;
    wire _7631;
    wire _7630;
    wire [7:0] _7638;
    wire _7616;
    wire _7618;
    wire _7620;
    wire _234;
    reg f_tb_ok;
    wire _6995;
    wire _6996;
    wire [1:0] _6997;
    wire [3:0] _6998;
    wire [7:0] _6999;
    wire _7624;
    wire _7626;
    wire _7628;
    wire _235;
    reg f_tb_infl;
    wire [7:0] _7629;
    wire [7:0] _236;
    reg [7:0] f_tb_q;
    wire [7:0] _7000;
    wire [7:0] _6991;
    wire [7:0] _7001;
    reg [7:0] _7652;
    wire [7:0] _7653;
    wire [7:0] _237;
    reg [7:0] _7656;
    wire [7:0] _7660;
    wire [7:0] f_tx_sr;
    wire _1014;
    reg [7:0] _7692;
    wire [7:0] _7661;
    wire _7665;
    wire [7:0] _7666;
    wire [7:0] _7667;
    wire [7:0] _239;
    reg [7:0] _7663;
    wire [7:0] _7686;
    wire _7672;
    wire [7:0] _7673;
    wire [7:0] _7674;
    wire [7:0] _240;
    reg [7:0] _7670;
    wire _7684;
    wire [7:0] _7687;
    wire [7:0] _7683;
    wire [1:0] _7680;
    wire [1:0] _7678;
    wire [1:0] _7677;
    wire [1:0] _7676;
    wire [1:0] _7675;
    reg [1:0] _7679;
    wire [1:0] _7681;
    reg [7:0] _7688;
    wire [7:0] _7689;
    wire [7:0] _241;
    reg [7:0] _5589;
    wire [7:0] _7693;
    wire [7:0] _242;
    wire _1013;
    reg _9941;
    wire f_tx_head_mark;
    wire [8:0] _9932;
    wire _9933;
    wire _1029;
    wire [5:0] _9907;
    wire [5:0] _9905;
    wire [5:0] _9908;
    wire _5612;
    wire _6793;
    wire _6790;
    wire _7699;
    wire _243;
    reg _6086;
    wire _6791;
    wire _5605;
    wire _5604;
    wire _5606;
    wire _5607;
    wire _5608;
    wire _5600;
    wire _5599;
    wire _5601;
    wire _5602;
    wire _5603;
    wire _5609;
    wire _5595;
    wire _5596;
    wire _2825;
    wire [2:0] _2819;
    wire _2814;
    wire g_tx_bit;
    wire _2815;
    wire _2816;
    wire _2817;
    wire [2:0] _2820;
    wire _2822;
    wire _2823;
    wire _2785;
    wire _2784;
    wire _2786;
    wire _2824;
    wire _2826;
    reg _2829;
    wire _2771;
    wire _2772;
    wire _2761;
    wire [5:0] _2748;
    wire _2753;
    wire _2754;
    wire [9:0] _2744;
    wire _2746;
    wire _2747;
    wire _2755;
    wire _2721;
    wire _9894;
    wire _9895;
    wire _9896;
    wire [1:0] _9899;
    wire _9887;
    wire _9888;
    wire _9889;
    wire _9890;
    wire [1:0] _9892;
    wire [2:0] _9873;
    wire [2:0] _9870;
    wire _9866;
    wire _9864;
    wire _9865;
    wire _9867;
    wire [2:0] _9871;
    wire _9862;
    wire [2:0] _9874;
    wire _9875;
    wire [2:0] _9856;
    wire _9852;
    wire _9850;
    wire _9851;
    wire _9853;
    wire [2:0] _9857;
    wire _9848;
    wire [2:0] _9859;
    wire _9860;
    wire _9876;
    wire _9877;
    wire _9878;
    wire _9844;
    wire _9842;
    wire _9845;
    wire [15:0] _9837;
    wire _9838;
    wire _9835;
    wire _9839;
    wire _9833;
    wire _9831;
    wire _9832;
    wire _9834;
    wire _9840;
    wire _9846;
    wire _9879;
    wire [1:0] _9881;
    wire [1:0] _9883;
    wire [1:0] _9827;
    wire _9821;
    wire [1:0] _9823;
    wire [1:0] _9825;
    wire [1:0] _9828;
    wire _7731;
    wire _7732;
    wire _244;
    reg _7702;
    wire _7744;
    wire _7742;
    wire _7743;
    reg _7745;
    wire _7746;
    wire _7747;
    wire _7739;
    wire _7736;
    wire _7733;
    wire _7734;
    wire _7737;
    wire _7738;
    wire _7740;
    wire _7748;
    wire _7750;
    wire _7752;
    wire _7754;
    wire _7756;
    wire _245;
    reg f_lane0_out;
    wire _4525;
    wire _4526;
    wire _4521;
    wire _4522;
    wire _4518;
    wire _4516;
    wire _9788;
    wire _9789;
    wire _9790;
    wire [1:0] _9793;
    wire _9781;
    wire _9782;
    wire _9783;
    wire _9784;
    wire [1:0] _9786;
    wire [2:0] _9767;
    wire [2:0] _9764;
    wire _9760;
    wire _9758;
    wire _9759;
    wire _9761;
    wire [2:0] _9765;
    wire _9756;
    wire [2:0] _9768;
    wire _9769;
    wire [2:0] _9750;
    wire _9746;
    wire _9744;
    wire _9745;
    wire _9747;
    wire [2:0] _9751;
    wire _9742;
    wire [2:0] _9753;
    wire _9754;
    wire _9770;
    wire _9771;
    wire _9772;
    wire _9738;
    wire _9736;
    wire _9739;
    wire [15:0] _9731;
    wire _9732;
    wire _9729;
    wire _9733;
    wire _9727;
    wire _9725;
    wire _9726;
    wire _9728;
    wire _9734;
    wire _9740;
    wire _9773;
    wire [1:0] _9775;
    wire [1:0] _9777;
    wire [1:0] _9721;
    wire _9715;
    wire [1:0] _9717;
    wire [1:0] _9719;
    wire [1:0] _9722;
    wire [1:0] _9724;
    wire _3022;
    wire _3019;
    wire [13:0] _3010;
    wire [15:0] _3011;
    wire [14:0] _3007;
    wire [15:0] _3008;
    wire [15:0] _3012;
    wire [14:0] _3004;
    wire [15:0] _3005;
    wire _3002;
    wire [15:0] _3013;
    reg [15:0] _3016;
    wire _3017;
    wire _3001;
    wire _3018;
    wire _3020;
    wire _3023;
    wire _9671;
    wire _9669;
    wire _9667;
    wire _9668;
    wire _9670;
    wire _9672;
    wire _9665;
    wire _9666;
    wire _9673;
    wire _9674;
    wire _5984;
    wire _5985;
    wire [2:0] _3070;
    wire [2:0] _9644;
    wire [2:0] _9645;
    wire [2:0] _9640;
    wire _9636;
    wire _9634;
    wire _9635;
    wire _9637;
    wire [2:0] _9641;
    wire _9632;
    wire [2:0] _9646;
    wire [2:0] _9647;
    wire [2:0] _9626;
    wire [2:0] _9627;
    wire [2:0] _9622;
    wire _9618;
    wire _9616;
    wire _9617;
    wire _9619;
    wire [2:0] _9623;
    wire _9614;
    wire [2:0] _9628;
    wire [2:0] _9629;
    wire _3149;
    wire _9599;
    wire _2362;
    wire _2256;
    wire _9200;
    wire _5870;
    wire _2698;
    wire _2697;
    wire _2696;
    wire _2695;
    wire _2694;
    wire _2693;
    wire _2692;
    wire _4505;
    wire _4498;
    wire _7991;
    wire _7788;
    wire _7789;
    wire _246;
    reg _7759;
    wire _7978;
    wire _7976;
    wire _7977;
    wire _7792;
    wire _7790;
    wire _7791;
    wire _7793;
    wire _7795;
    wire _247;
    reg g_last;
    wire _5982;
    wire _5979;
    wire _5983;
    wire _7784;
    wire _7783;
    wire _7782;
    wire _7781;
    wire _7780;
    wire _7779;
    wire _7778;
    wire _7774;
    wire _7773;
    wire _7772;
    wire _7771;
    wire _7770;
    wire _7769;
    wire _7768;
    wire _7767;
    wire [7:0] _7775;
    wire [7:0] _7776;
    wire _7777;
    reg _7785;
    wire _7285;
    wire _7806;
    wire _7807;
    wire [4:0] _7802;
    wire _7804;
    wire _7799;
    wire _7801;
    wire _7805;
    wire _7808;
    wire [7:0] _7809;
    wire [7:0] _7810;
    wire [7:0] _248;
    reg [7:0] _7798;
    wire _7821;
    wire _7822;
    wire [4:0] _7817;
    wire _7819;
    wire _7814;
    wire _7816;
    wire _7820;
    wire _7823;
    wire [7:0] _7824;
    wire [7:0] _7825;
    wire [7:0] _249;
    reg [7:0] _7813;
    wire _7836;
    wire _7837;
    wire [4:0] _7832;
    wire _7834;
    wire _7829;
    wire _7831;
    wire _7835;
    wire _7838;
    wire [7:0] _7839;
    wire [7:0] _7840;
    wire [7:0] _250;
    reg [7:0] _7828;
    wire _7851;
    wire _7852;
    wire [4:0] _7847;
    wire _7849;
    wire _7844;
    wire _7846;
    wire _7850;
    wire _7853;
    wire [7:0] _7854;
    wire [7:0] _7855;
    wire [7:0] _251;
    reg [7:0] _7843;
    wire [31:0] _7963;
    wire [30:0] _7956;
    wire [31:0] _7958;
    wire _7949;
    wire _7950;
    wire [31:0] _7952;
    wire [30:0] _7946;
    wire [31:0] _7948;
    wire [31:0] _7953;
    wire [5:0] _7938;
    wire _7943;
    wire _7944;
    wire [9:0] _7933;
    wire _7935;
    wire _7936;
    wire _7932;
    wire _7937;
    wire _7945;
    wire [31:0] _7954;
    wire [31:0] _7955;
    wire [31:0] _7959;
    wire [31:0] _7960;
    wire [31:0] _7961;
    wire _7866;
    wire _7867;
    wire [4:0] _7862;
    wire _7864;
    wire _7859;
    wire _7861;
    wire _7865;
    wire _7868;
    wire [7:0] _7869;
    wire [7:0] _7870;
    wire [7:0] _252;
    reg [7:0] _7858;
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
    wire [7:0] _253;
    reg [7:0] _7873;
    wire _7896;
    wire _7897;
    wire [4:0] _7892;
    wire _7894;
    wire _7889;
    wire _7891;
    wire _7895;
    wire _7898;
    wire [7:0] _7899;
    wire [7:0] _7900;
    wire [7:0] _254;
    reg [7:0] _7888;
    wire _7911;
    wire _7912;
    wire [4:0] _7907;
    wire _7909;
    wire _7904;
    wire _7906;
    wire _7910;
    wire _7913;
    wire [7:0] _7914;
    wire [7:0] _7915;
    wire [7:0] _255;
    reg [7:0] _7903;
    wire [31:0] _7925;
    wire _7922;
    wire _7923;
    wire [31:0] _7926;
    wire [30:0] _7919;
    wire [31:0] _7921;
    wire [31:0] _7927;
    wire [30:0] _7916;
    wire [31:0] _7918;
    wire [31:0] _7928;
    wire [31:0] _7929;
    wire [31:0] _7930;
    wire [31:0] _7931;
    wire [31:0] _7962;
    wire [31:0] _7964;
    wire [31:0] _7966;
    wire [31:0] _256;
    reg [31:0] g_crc;
    wire _7284;
    wire _7286;
    wire _7786;
    wire _7787;
    reg _7979;
    wire _7980;
    wire _7981;
    wire _3055;
    wire _3054;
    wire _3053;
    wire _3052;
    wire _3051;
    wire _3050;
    wire _3049;
    wire _3048;
    wire [2:0] _3047;
    reg f_samp1;
    wire _3044;
    wire _3045;
    reg _3041;
    wire _3042;
    wire _3034;
    wire _3033;
    wire _3032;
    wire _3031;
    wire _3030;
    wire _3029;
    wire _3028;
    wire _3027;
    wire [2:0] _3026;
    reg _3035;
    reg _3038;
    wire _3043;
    wire _3025;
    wire _3046;
    wire _3057;
    wire _3156;
    wire _3153;
    wire _3152;
    wire _3154;
    wire _3157;
    wire _3158;
    wire _3151;
    wire _3159;
    wire _3160;
    wire _7973;
    wire _7970;
    wire _7967;
    wire _7968;
    wire _7971;
    wire _7972;
    wire _7974;
    wire _7982;
    wire _7984;
    wire _7986;
    wire _7988;
    wire _7990;
    wire _257;
    reg f_lane1_out;
    wire _4471;
    wire _4472;
    wire _4467;
    wire _4468;
    wire _4464;
    wire _4462;
    wire _4460;
    wire _4461;
    wire _4463;
    wire _4465;
    wire _4469;
    wire _4470;
    wire _4473;
    wire _4474;
    wire _4475;
    wire _4492;
    wire _7993;
    wire _258;
    reg g_ck_slot;
    wire _4496;
    wire _4494;
    wire _4493;
    wire _4495;
    wire _4497;
    wire _4499;
    wire _4503;
    wire _4504;
    wire f_strobe1;
    wire _4559;
    wire _2662;
    wire _2659;
    wire [13:0] _2650;
    wire [15:0] _2651;
    wire [14:0] _2647;
    wire [15:0] _2648;
    wire [15:0] _2652;
    wire [14:0] _2644;
    wire [15:0] _2645;
    wire _2642;
    wire [15:0] _2653;
    reg [15:0] _2656;
    wire _2657;
    wire _2641;
    wire _2658;
    wire _2660;
    wire _2663;
    wire _2522;
    wire _2664;
    wire _2701;
    wire _4552;
    wire _7994;
    wire _4528;
    wire _4529;
    wire _4546;
    wire _7996;
    wire _259;
    reg g_ck_slot_0;
    wire _4550;
    wire _4548;
    wire _4547;
    wire _4549;
    wire _4551;
    wire _4553;
    wire _4557;
    wire _4558;
    wire f_strobe0;
    wire _7997;
    wire _260;
    wire [6:0] _8051;
    wire [7:0] _8052;
    wire _8045;
    wire _8040;
    wire _8041;
    wire _8042;
    wire _8043;
    wire _8046;
    wire _8047;
    wire _8048;
    wire _8036;
    wire _8031;
    wire _8032;
    wire _8033;
    wire _8034;
    wire _8037;
    wire _8038;
    wire _8039;
    wire _8049;
    wire _8022;
    wire _8023;
    wire _8024;
    wire _8025;
    wire _8026;
    wire _8027;
    wire _8028;
    wire _8019;
    wire _8014;
    wire _8015;
    wire _8016;
    wire _8017;
    wire _8020;
    wire _8021;
    wire _8029;
    wire _8006;
    wire _8007;
    wire _8008;
    wire _8009;
    wire _8010;
    wire _8011;
    wire _8012;
    wire _8003;
    wire _7998;
    wire _7999;
    wire _8000;
    wire _8001;
    wire _8004;
    wire _8005;
    wire _8013;
    wire _8030;
    wire _8050;
    wire _261;
    wire [7:0] _8054;
    wire [7:0] _262;
    reg [7:0] f_strobes;
    wire _2691;
    wire [2:0] _2687;
    reg f_samp0;
    wire _2684;
    wire _2685;
    reg _2681;
    wire _2682;
    wire _2674;
    wire _2673;
    wire _2672;
    wire _2671;
    wire _2670;
    wire _2669;
    wire _2668;
    wire _2667;
    wire [2:0] _2666;
    reg _2675;
    reg _2678;
    wire _2683;
    wire _2665;
    wire _2686;
    wire _2700;
    wire _2799;
    wire _2796;
    wire _2795;
    wire _2797;
    wire _2800;
    wire _2801;
    wire _9111;
    wire _9109;
    wire _9107;
    wire _9108;
    wire _9110;
    wire _9112;
    wire _9105;
    wire _9106;
    wire _9113;
    wire _9114;
    wire _5943;
    wire _5944;
    wire [2:0] _2713;
    wire [2:0] _9084;
    wire [2:0] _9085;
    wire [2:0] _9080;
    wire _9076;
    wire _9074;
    wire _9075;
    wire _9077;
    wire [2:0] _9081;
    wire _9072;
    wire [2:0] _9086;
    wire [2:0] _9087;
    wire [2:0] _9066;
    wire [2:0] _9067;
    wire [2:0] _9062;
    wire _8057;
    wire _8055;
    wire _8056;
    wire _8058;
    wire _8060;
    wire _263;
    reg g_last_0;
    wire _5941;
    wire _5938;
    wire _5942;
    wire _7727;
    wire _7726;
    wire _7725;
    wire _7724;
    wire _7723;
    wire _7722;
    wire _7721;
    wire _7717;
    wire _7716;
    wire _7715;
    wire _7714;
    wire _7713;
    wire _7712;
    wire _7711;
    wire _8092;
    wire _8094;
    wire _8096;
    wire _264;
    reg _2255;
    wire [7:0] _8100;
    wire [7:0] _265;
    reg [7:0] _8099;
    wire [7:0] _266;
    wire _6985;
    wire _6986;
    wire [8:0] _6983;
    reg [8:0] _6987;
    wire _6979;
    wire _6980;
    reg [8:0] _6981;
    wire _6973;
    wire _6974;
    reg [8:0] _6975;
    wire _6967;
    wire _6968;
    reg [8:0] _6969;
    wire _6961;
    wire _6962;
    reg [8:0] _6963;
    wire _6955;
    wire _6956;
    reg [8:0] _6957;
    wire _6949;
    wire _6950;
    reg [8:0] _6951;
    wire _6943;
    wire _6944;
    reg [8:0] _6945;
    wire _6937;
    wire _6938;
    reg [8:0] _6939;
    wire _6931;
    wire _6932;
    reg [8:0] _6933;
    wire _6925;
    wire _6926;
    reg [8:0] _6927;
    wire _6919;
    wire _6920;
    reg [8:0] _6921;
    wire _6913;
    wire _6914;
    reg [8:0] _6915;
    wire _6907;
    wire _6908;
    reg [8:0] _6909;
    wire _6901;
    wire _6902;
    reg [8:0] _6903;
    wire _6895;
    wire _6896;
    reg [8:0] _6897;
    wire _6889;
    wire _6890;
    reg [8:0] _6891;
    wire _6883;
    wire _6884;
    reg [8:0] _6885;
    wire _6877;
    wire _6878;
    reg [8:0] _6879;
    wire _6871;
    wire _6872;
    reg [8:0] _6873;
    wire _6865;
    wire _6866;
    reg [8:0] _6867;
    wire _6859;
    wire _6860;
    reg [8:0] _6861;
    wire _6853;
    wire _6854;
    reg [8:0] _6855;
    wire _6847;
    wire _6848;
    reg [8:0] _6849;
    wire _6841;
    wire _6842;
    reg [8:0] _6843;
    wire _6835;
    wire _6836;
    reg [8:0] _6837;
    wire _6829;
    wire _6830;
    reg [8:0] _6831;
    wire _6823;
    wire _6824;
    reg [8:0] _6825;
    wire _6817;
    wire _6818;
    reg [8:0] _6819;
    wire _6811;
    wire _6812;
    reg [8:0] _6813;
    wire _6805;
    wire _6806;
    reg [8:0] _6807;
    wire [4:0] _8102;
    wire [4:0] _8103;
    wire [4:0] _267;
    reg [4:0] _6797;
    wire _6799;
    wire _6800;
    wire [7:0] _8111;
    wire [7:0] _8109;
    wire [7:0] _8112;
    wire [7:0] _268;
    reg [7:0] _8108;
    wire [6:0] _8318;
    wire [7:0] _8319;
    wire [6:0] _8316;
    wire [7:0] _8317;
    wire _7760;
    wire [7:0] _8320;
    wire [7:0] _8321;
    wire [7:0] _8322;
    wire [7:0] _8323;
    wire [7:0] _8324;
    wire [7:0] _3615;
    wire [7:0] _3614;
    wire [7:0] _3613;
    wire [7:0] _3612;
    wire [7:0] _3611;
    wire [7:0] _3610;
    wire [7:0] _3609;
    wire [7:0] _3608;
    wire [7:0] _3607;
    wire [7:0] _3606;
    wire [7:0] _3605;
    wire [7:0] _3604;
    wire [7:0] _3603;
    wire [7:0] _3602;
    wire [7:0] _3601;
    wire [7:0] _3600;
    wire [11:0] _2426;
    wire [11:0] _8113;
    wire [11:0] _8114;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2427;
    wire [11:0] _2420;
    wire [11:0] _8115;
    wire [11:0] _8116;
    wire [11:0] _270;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2421;
    wire [11:0] _8117;
    wire [11:0] _271;
    reg [11:0] f_tb_wa;
    wire [11:0] _2415;
    wire _3265;
    wire [11:0] _8142;
    wire [11:0] _8143;
    wire [11:0] _8144;
    wire [11:0] _8145;
    wire [11:0] _8131;
    wire [11:0] _8132;
    wire [11:0] _8146;
    wire [11:0] _272;
    reg [11:0] _8127;
    wire [11:0] _8150;
    wire [11:0] _8151;
    wire [3:0] _8128;
    wire [11:0] _8129;
    wire [11:0] _8147;
    wire [11:0] _8148;
    wire [11:0] _8149;
    wire [11:0] _8152;
    wire [11:0] _273;
    reg [11:0] _3257;
    wire [12:0] _3258;
    wire _3259;
    wire _3260;
    wire _8158;
    wire _8159;
    wire _8154;
    wire _8156;
    wire _8160;
    wire _274;
    reg _3254;
    wire _8161;
    wire _275;
    reg _3293;
    wire _8162;
    wire _8163;
    wire _276;
    reg _3593;
    wire _3285;
    wire _3283;
    wire _3284;
    wire _3286;
    wire f_pkt_gh;
    wire _8170;
    wire _8172;
    wire _8174;
    wire _277;
    reg f_pkt_host_v;
    wire _8175;
    wire _278;
    wire _3261;
    wire _3262;
    wire _3263;
    wire _8179;
    wire _8180;
    wire _8177;
    wire _8181;
    wire _279;
    reg _8139;
    wire _8140;
    wire _8135;
    wire _8133;
    wire _8136;
    wire _8141;
    wire _8188;
    wire _8189;
    wire _3243;
    wire _3244;
    wire _8184;
    wire _8123;
    wire _8119;
    wire _8120;
    wire _8121;
    wire _8124;
    wire _8186;
    wire _8190;
    wire _280;
    reg _3251;
    wire _3264;
    wire _3266;
    wire [11:0] _8191;
    wire [11:0] _281;
    reg [11:0] _2373;
    wire _3299;
    wire _3300;
    wire f_tb_rd;
    wire _8193;
    wire _8195;
    wire _7621;
    wire _7622;
    wire _8197;
    wire _8198;
    wire _282;
    reg f_tb_rv;
    wire _8302;
    wire _2353;
    wire _2354;
    wire [12:0] _2348;
    wire _8206;
    wire _8207;
    wire [4:0] _8202;
    wire _8204;
    wire _8199;
    wire _8201;
    wire _8205;
    wire _8208;
    wire [7:0] _8209;
    wire [7:0] _8210;
    wire [7:0] _283;
    reg [7:0] _2345;
    wire _8218;
    wire _8219;
    wire [4:0] _8214;
    wire _8216;
    wire _8211;
    wire _8213;
    wire _8217;
    wire _8220;
    wire [7:0] _8221;
    wire [7:0] _8222;
    wire [7:0] _284;
    reg [7:0] _2341;
    wire [3:0] _2342;
    wire [11:0] _2346;
    wire [12:0] _2347;
    wire [12:0] f_pkt_addr1;
    wire _2350;
    wire _2351;
    wire _8230;
    wire _8231;
    wire [4:0] _8226;
    wire _8228;
    wire _8223;
    wire _8225;
    wire _8229;
    wire _8232;
    wire [7:0] _8233;
    wire [7:0] _8234;
    wire [7:0] _285;
    reg [7:0] _2336;
    wire [3:0] _2333;
    wire [11:0] _2337;
    wire [11:0] _8253;
    wire [11:0] _8250;
    wire _8248;
    wire [11:0] _8251;
    wire _2357;
    wire _2361;
    wire f_pkt_wr1;
    wire _8236;
    wire _8238;
    wire _8240;
    wire _286;
    reg f_pkt_wv1;
    wire _3190;
    wire _3192;
    wire _3188;
    wire f_pkt_push1;
    wire _3193;
    wire f_pkt_acc1;
    wire [11:0] _8254;
    wire [11:0] _8256;
    wire [11:0] _287;
    reg [11:0] _2332;
    wire _2338;
    wire _2352;
    wire _2355;
    wire _2328;
    wire _2323;
    wire _8282;
    wire _8284;
    wire _288;
    reg _2312;
    wire _2308;
    wire _2309;
    wire _2313;
    wire _2319;
    wire _2324;
    wire _2329;
    wire f_pkt_tx_req1;
    wire _3232;
    wire _3233;
    wire _3229;
    wire _3230;
    wire _3231;
    wire _3234;
    wire f_tb_wr;
    wire _3228;
    wire _3236;
    wire _2405;
    wire _2406;
    wire [3:0] _2401;
    wire _2402;
    wire _2403;
    wire [3:0] _2398;
    wire _2399;
    wire _2400;
    wire [3:0] _2395;
    wire _2396;
    wire _2397;
    wire [3:0] _2392;
    wire _2393;
    wire _2394;
    wire [3:0] _2389;
    wire _2390;
    wire _2391;
    wire [3:0] _2386;
    wire [3:0] _2385;
    wire _2387;
    wire _2388;
    wire [10:0] _2408;
    wire [10:0] _2380;
    wire [2:0] _8287;
    wire [10:0] _8288;
    wire [10:0] _8285;
    wire [10:0] _8286;
    wire [10:0] _8289;
    wire [10:0] _8291;
    wire [1:0] _6429;
    wire _6431;
    wire f_tb_addr;
    wire [1:0] _6425;
    wire _6427;
    wire f_tb_home;
    wire _6433;
    wire _6434;
    wire _6435;
    wire _7611;
    wire [10:0] _8292;
    wire _6300;
    wire [10:0] _8294;
    wire [10:0] _289;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2409;
    wire [11:0] _2410;
    wire _8298;
    wire _8296;
    wire _8297;
    wire _8299;
    wire [7:0] _8300;
    wire [7:0] _290;
    reg [7:0] _2376;
    wire [11:0] _2378;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3224;
    wire _3225;
    wire _3226;
    wire _3221;
    wire _3222;
    wire _3216;
    wire _3217;
    wire _3218;
    wire _3219;
    wire _3220;
    wire _3223;
    wire _3227;
    wire f_tb_acc;
    wire _8304;
    wire _8306;
    wire _291;
    reg f_tb_wv;
    wire _2370;
    wire [11:0] _2416;
    wire [11:0] _2422;
    wire [11:0] _2428;
    wire [3:0] _8307;
    wire [3:0] _292;
    reg [3:0] _3599;
    reg [7:0] _3616;
    wire [7:0] _8311;
    wire [7:0] _293;
    reg [7:0] _8310;
    wire [7:0] _294;
    wire _7761;
    wire _7762;
    wire [7:0] _7763;
    wire [7:0] _7765;
    wire [7:0] _7766;
    wire [7:0] _8312;
    wire [7:0] _8313;
    wire [7:0] _8314;
    wire [7:0] _8315;
    wire [7:0] _8325;
    wire [7:0] _295;
    reg [7:0] g_byte;
    wire [7:0] _8496;
    wire [7:0] _8333;
    wire [7:0] _8331;
    wire [7:0] _8334;
    wire [7:0] _8335;
    wire [7:0] _296;
    reg [7:0] _8330;
    wire _6767;
    wire [7:0] _6769;
    wire _6765;
    wire [7:0] _6766;
    wire [7:0] _6770;
    wire [1:0] _6760;
    wire [7:0] _6762;
    wire [1:0] _6758;
    wire [7:0] _6759;
    wire [7:0] _6763;
    wire [2:0] _6753;
    wire [7:0] _6755;
    wire [2:0] _6751;
    wire [7:0] _6752;
    wire [7:0] _6756;
    wire [3:0] _6746;
    wire [7:0] _6748;
    wire [3:0] _6744;
    wire [7:0] _6745;
    wire [7:0] _6749;
    wire [4:0] _6739;
    wire [7:0] _6741;
    wire [4:0] _6737;
    wire [7:0] _6738;
    wire [7:0] _6742;
    wire [5:0] _6732;
    wire [7:0] _6734;
    wire [5:0] _6730;
    wire [7:0] _6731;
    wire [7:0] _6735;
    wire [6:0] _6725;
    wire [7:0] _6727;
    wire [6:0] _6723;
    wire [7:0] _6724;
    wire [7:0] _6728;
    reg _8350;
    wire _8339;
    wire _8341;
    wire _8337;
    wire _8343;
    wire _8344;
    wire _297;
    reg _8347;
    wire _8351;
    wire f_rx_msb;
    wire [7:0] _6721;
    wire [2:0] _6719;
    wire [2:0] _6720;
    reg [7:0] _6771;
    reg [7:0] _8379;
    wire [3:0] _8369;
    wire [3:0] _8368;
    wire [7:0] _8370;
    wire [1:0] _8366;
    wire [5:0] _8365;
    wire [7:0] _8367;
    wire _8363;
    wire [6:0] _8362;
    wire [7:0] _8364;
    reg [7:0] _8371;
    wire [3:0] _8359;
    wire [3:0] _8358;
    wire [7:0] _8360;
    wire [5:0] _8356;
    wire [1:0] _8355;
    wire [7:0] _8357;
    wire [6:0] _8353;
    reg [7:0] _7524;
    wire [3:0] _7504;
    wire [7:0] _7505;
    wire [5:0] _7500;
    wire [7:0] _7501;
    wire [6:0] _7496;
    wire [7:0] _7497;
    wire _7490;
    wire [1:0] _7491;
    wire [3:0] _7492;
    wire [7:0] _7493;
    wire [7:0] _7494;
    wire _7489;
    wire [7:0] _7498;
    wire _7488;
    wire [7:0] _7502;
    wire _7487;
    wire [7:0] _7506;
    wire [7:0] _7525;
    wire _8352;
    wire [7:0] _8354;
    reg [7:0] _8361;
    reg [7:0] _8372;
    wire [7:0] _8373;
    wire [7:0] _299;
    reg [7:0] _8376;
    wire [7:0] _8380;
    wire [7:0] f_rx_sr;
    wire [7:0] _6772;
    reg [7:0] f_eng_d;
    wire _8332;
    wire _8486;
    wire _8326;
    wire _8327;
    wire _8484;
    reg [3:0] _8473;
    wire [3:0] _8462;
    wire [1:0] _7517;
    wire [4:0] _8390;
    wire [3:0] _8386;
    wire _8388;
    wire _8383;
    wire _8384;
    wire _8381;
    wire _8382;
    wire _8385;
    wire _8389;
    wire [4:0] _8391;
    wire [4:0] _301;
    reg [4:0] _7513;
    wire [2:0] _7514;
    wire [2:0] _7486;
    wire _7515;
    wire [1:0] _7518;
    wire [4:0] _7484;
    wire [4:0] _7483;
    wire [4:0] _7482;
    wire [4:0] _7481;
    wire [4:0] _7480;
    wire [4:0] _7479;
    wire [4:0] _7478;
    wire [4:0] _8402;
    wire [2:0] _8399;
    wire _8401;
    wire [4:0] _8403;
    wire [4:0] _8404;
    wire [4:0] _302;
    reg [4:0] _7475;
    wire [4:0] _8408;
    wire [2:0] _8405;
    wire _8407;
    wire [4:0] _8409;
    wire [4:0] _8410;
    wire [4:0] _303;
    reg [4:0] _7472;
    wire [4:0] _8414;
    wire [2:0] _8411;
    wire _8413;
    wire [4:0] _8415;
    wire [4:0] _8416;
    wire [4:0] _304;
    reg [4:0] _7469;
    wire [4:0] _8420;
    wire [2:0] _8417;
    wire _8419;
    wire [4:0] _8421;
    wire [4:0] _8422;
    wire [4:0] _305;
    reg [4:0] _7466;
    wire [4:0] _8426;
    wire [2:0] _8423;
    wire _8425;
    wire [4:0] _8427;
    wire [4:0] _8428;
    wire [4:0] _306;
    reg [4:0] _7463;
    wire [4:0] _8432;
    wire [2:0] _8429;
    wire _8431;
    wire [4:0] _8433;
    wire [4:0] _8434;
    wire [4:0] _307;
    reg [4:0] _7460;
    wire [4:0] _8438;
    wire [2:0] _8435;
    wire _8437;
    wire [4:0] _8439;
    wire [4:0] _8440;
    wire [4:0] _308;
    reg [4:0] _7457;
    wire [4:0] _8444;
    wire [2:0] _8441;
    wire _8443;
    wire [4:0] _8445;
    wire _8396;
    wire _8397;
    wire _8394;
    wire _8392;
    wire _8393;
    wire _8395;
    wire _8398;
    wire [4:0] _8446;
    wire [4:0] _309;
    reg [4:0] _7454;
    wire [39:0] _7476;
    wire [4:0] _7477;
    reg [4:0] _7485;
    wire [1:0] _7507;
    wire _7509;
    wire _7510;
    wire [1:0] _7519;
    reg [4:0] _8459;
    wire [4:0] _8454;
    wire [4:0] _8460;
    wire _8461;
    wire [3:0] _8464;
    wire _8450;
    wire [3:0] _8452;
    wire _8448;
    wire [3:0] _8465;
    wire _8447;
    wire [3:0] _8466;
    wire [3:0] _8467;
    wire [3:0] _310;
    reg [3:0] _8470;
    wire [3:0] _8474;
    wire [3:0] f_rx_n;
    wire _5706;
    wire _5707;
    wire _5702;
    wire _5701;
    wire f_partial;
    wire _5704;
    wire _5708;
    wire _3213;
    wire _3205;
    wire _3206;
    wire _3214;
    wire f_tb_store;
    wire _5699;
    wire [1:0] f_a_rx_op;
    wire _5697;
    wire _5698;
    wire _5700;
    wire _5709;
    wire _5710;
    reg f_eng_push;
    wire _5719;
    wire _5716;
    wire _5717;
    wire _5715;
    wire _5718;
    wire _5720;
    wire _8487;
    wire _1033;
    wire _1034;
    wire _1035;
    wire _1036;
    reg _8481;
    wire _7190;
    reg _8477;
    wire _312;
    wire _8478;
    wire _8482;
    wire _313;
    wire _8489;
    wire _314;
    reg f_eng_wait;
    wire [7:0] _8495;
    wire _8110;
    wire _8493;
    wire _5652;
    wire _5651;
    wire _5653;
    wire _5654;
    wire _5655;
    wire _5647;
    wire _5646;
    wire _5648;
    wire _5649;
    wire _5650;
    wire _5656;
    wire _5643;
    wire _5644;
    wire _3182;
    wire [2:0] _3176;
    wire _3171;
    wire g_tx_bit_0;
    wire _3172;
    wire _3173;
    wire _3174;
    wire [2:0] _3177;
    wire _3179;
    wire _3180;
    wire _3142;
    wire _3141;
    wire _3143;
    wire _3181;
    wire _3183;
    reg _3186;
    wire _3128;
    wire _3129;
    wire _3118;
    wire g_rx_push;
    wire _3130;
    reg g_push_r;
    wire _3187;
    wire _5645;
    wire _5657;
    wire _8104;
    wire _8105;
    wire _8491;
    wire _8494;
    wire _315;
    reg _5642;
    wire _5660;
    wire _5659;
    wire _5661;
    wire [7:0] _8497;
    wire [7:0] _8498;
    wire [7:0] _316;
    wire [7:0] _317;
    wire [8:0] _6786;
    wire [7:0] _8499;
    wire [7:0] _318;
    reg [7:0] _6784;
    wire _8500;
    wire _7695;
    wire _7696;
    wire _8501;
    wire _319;
    reg _6781;
    wire [8:0] _6785;
    wire [8:0] _6787;
    reg [8:0] _6801;
    wire [4:0] _8506;
    wire _8503;
    wire _5879;
    wire _5880;
    wire _5881;
    wire _5882;
    wire _5872;
    wire _5873;
    wire _5874;
    wire _5875;
    wire _5883;
    wire _1021;
    wire _1026;
    wire _1027;
    wire _1028;
    wire _5820;
    wire _5801;
    wire _5799;
    wire _5802;
    wire _5803;
    wire _5821;
    wire _5822;
    wire _8502;
    wire _320;
    wire _8504;
    wire [4:0] _8507;
    wire [4:0] _321;
    reg [4:0] _6778;
    reg [8:0] _6988;
    wire [7:0] _6989;
    wire _7704;
    wire _7705;
    wire [7:0] _7706;
    wire _322;
    wire _5839;
    wire _5833;
    wire _5832;
    wire _5834;
    wire _5835;
    wire _5836;
    wire _5837;
    wire _5838;
    wire _5830;
    wire _5831;
    wire _5840;
    wire [7:0] _7708;
    wire [6:0] _8514;
    wire [7:0] _8515;
    wire [6:0] _8512;
    wire [7:0] _8513;
    wire [7:0] _8516;
    wire [7:0] _8517;
    wire [7:0] _8518;
    wire [7:0] _8519;
    wire [7:0] _8520;
    wire [7:0] _8508;
    wire [7:0] _8509;
    wire [7:0] _8510;
    wire [7:0] _8511;
    wire [7:0] _8521;
    wire [7:0] _323;
    reg [7:0] g_byte_0;
    wire _5827;
    wire _5824;
    wire _5825;
    wire _5828;
    wire [7:0] _7709;
    wire _7710;
    wire [7:0] _7718;
    wire _7703;
    wire [7:0] _7719;
    wire _7720;
    wire [2:0] _8529;
    wire [2:0] _8530;
    wire [2:0] _8531;
    wire [2:0] _8532;
    wire [2:0] _8533;
    wire [2:0] _8523;
    wire [2:0] _8524;
    wire [2:0] _8525;
    wire [2:0] _8526;
    wire [2:0] _8527;
    wire [2:0] _8534;
    wire [2:0] _8536;
    wire [2:0] _324;
    reg [2:0] g_bitpos;
    reg _7728;
    wire _7383;
    wire _8547;
    wire _8548;
    wire [4:0] _8543;
    wire _8545;
    wire _8540;
    wire _8542;
    wire _8546;
    wire _8549;
    wire [7:0] _8550;
    wire [7:0] _8551;
    wire [7:0] _325;
    reg [7:0] _8539;
    wire _8562;
    wire _8563;
    wire [4:0] _8558;
    wire _8560;
    wire _8555;
    wire _8557;
    wire _8561;
    wire _8564;
    wire [7:0] _8565;
    wire [7:0] _8566;
    wire [7:0] _326;
    reg [7:0] _8554;
    wire _8577;
    wire _8578;
    wire [4:0] _8573;
    wire _8575;
    wire _8570;
    wire _8572;
    wire _8576;
    wire _8579;
    wire [7:0] _8580;
    wire [7:0] _8581;
    wire [7:0] _327;
    reg [7:0] _8569;
    wire _8592;
    wire _8593;
    wire [4:0] _8588;
    wire _8590;
    wire _8585;
    wire _8587;
    wire _8591;
    wire _8594;
    wire [7:0] _8595;
    wire [7:0] _8596;
    wire [7:0] _328;
    reg [7:0] _8584;
    wire [31:0] _8704;
    wire [30:0] _8697;
    wire [31:0] _8699;
    wire _8690;
    wire _8691;
    wire [31:0] _8693;
    wire [30:0] _8687;
    wire [31:0] _8689;
    wire [31:0] _8694;
    wire [5:0] _8679;
    wire _8684;
    wire _8685;
    wire [9:0] _8674;
    wire _8676;
    wire _8677;
    wire _8673;
    wire _8678;
    wire _8686;
    wire [31:0] _8695;
    wire [31:0] _8696;
    wire [31:0] _8700;
    wire [31:0] _8701;
    wire [31:0] _8702;
    wire _8607;
    wire _8608;
    wire [4:0] _8603;
    wire _8605;
    wire _8600;
    wire _8602;
    wire _8606;
    wire _8609;
    wire [7:0] _8610;
    wire [7:0] _8611;
    wire [7:0] _329;
    reg [7:0] _8599;
    wire _8622;
    wire _8623;
    wire [4:0] _8618;
    wire _8620;
    wire _8615;
    wire _8617;
    wire _8621;
    wire _8624;
    wire [7:0] _8625;
    wire [7:0] _8626;
    wire [7:0] _330;
    reg [7:0] _8614;
    wire _8637;
    wire _8638;
    wire [4:0] _8633;
    wire _8635;
    wire _8630;
    wire _8632;
    wire _8636;
    wire _8639;
    wire [7:0] _8640;
    wire [7:0] _8641;
    wire [7:0] _331;
    reg [7:0] _8629;
    wire _8652;
    wire _8653;
    wire [4:0] _8648;
    wire _8650;
    wire _8645;
    wire _8647;
    wire _8651;
    wire _8654;
    wire [7:0] _8655;
    wire [7:0] _8656;
    wire [7:0] _332;
    reg [7:0] _8644;
    wire [31:0] _8666;
    wire _8663;
    wire _8664;
    wire [31:0] _8667;
    wire [30:0] _8660;
    wire [31:0] _8662;
    wire [31:0] _8668;
    wire [30:0] _8657;
    wire [31:0] _8659;
    wire [31:0] _8669;
    wire [31:0] _8670;
    wire [31:0] _8671;
    wire [31:0] _8672;
    wire [31:0] _8703;
    wire [31:0] _8705;
    wire [31:0] _8707;
    wire [31:0] _333;
    reg [31:0] g_crc_0;
    wire _7382;
    wire _7384;
    wire _7729;
    wire _7730;
    wire _9058;
    wire _9056;
    wire _9057;
    wire _9059;
    wire [2:0] _9063;
    wire _9054;
    wire [2:0] _9068;
    wire _8718;
    wire _8719;
    wire [4:0] _8714;
    wire _8716;
    wire _8711;
    wire _8713;
    wire _8717;
    wire _8720;
    wire [7:0] _8721;
    wire [7:0] _8722;
    wire [7:0] _334;
    reg [7:0] _8710;
    wire [5:0] _8797;
    wire [5:0] _8792;
    wire _7376;
    wire _2770;
    wire _8776;
    wire _8730;
    wire _8731;
    wire [4:0] _8726;
    wire _8728;
    wire _8723;
    wire _8725;
    wire _8729;
    wire _8732;
    wire [7:0] _8733;
    wire [7:0] _8734;
    wire [7:0] _335;
    reg [7:0] _7355;
    wire _8742;
    wire _8743;
    wire [4:0] _8738;
    wire _8740;
    wire _8735;
    wire _8737;
    wire _8741;
    wire _8744;
    wire [7:0] _8745;
    wire [7:0] _8746;
    wire [7:0] _336;
    reg [7:0] _7352;
    wire [15:0] _7356;
    wire _8754;
    wire _8755;
    wire [4:0] _8750;
    wire _8752;
    wire _8747;
    wire _8749;
    wire _8753;
    wire _8756;
    wire [7:0] _8757;
    wire [7:0] _8758;
    wire [7:0] _337;
    reg [7:0] _7347;
    wire _8766;
    wire _8767;
    wire [4:0] _8762;
    wire _8764;
    wire _8759;
    wire _8761;
    wire _8765;
    wire _8768;
    wire [7:0] _8769;
    wire [7:0] _8770;
    wire [7:0] _338;
    reg [7:0] _7344;
    wire [15:0] _7348;
    wire [15:0] _7349;
    wire [15:0] _7357;
    wire _7359;
    wire _7335;
    wire _7336;
    wire _7360;
    wire _8772;
    wire _8773;
    wire _8774;
    wire _8775;
    wire _8777;
    wire _339;
    reg g_hunt;
    wire _7374;
    wire _7373;
    wire _7375;
    wire _7377;
    wire _7378;
    wire [5:0] _8793;
    wire [5:0] _8794;
    wire [5:0] _8795;
    wire [5:0] _8786;
    wire [5:0] _8787;
    wire [5:0] _8788;
    wire [5:0] _8789;
    wire [5:0] _8790;
    wire [5:0] _8796;
    wire [5:0] _8798;
    wire [5:0] _8800;
    wire [5:0] _340;
    reg [5:0] g_left;
    wire _2810;
    wire _2811;
    wire [7:0] _8820;
    wire [7:0] _8821;
    wire [7:0] _341;
    reg [7:0] g_lim;
    wire [15:0] _2740;
    wire _8829;
    wire _8830;
    wire [4:0] _8825;
    wire _8827;
    wire _8822;
    wire _8824;
    wire _8828;
    wire _8831;
    wire [7:0] _8832;
    wire [7:0] _8833;
    wire [7:0] _342;
    reg [7:0] _2734;
    wire _8841;
    wire _8842;
    wire [4:0] _8837;
    wire _8839;
    wire _8834;
    wire _8836;
    wire _8840;
    wire _8843;
    wire [7:0] _8844;
    wire [7:0] _8845;
    wire [7:0] _343;
    reg [7:0] _2731;
    wire [15:0] _2735;
    wire _8847;
    wire _8848;
    wire _8849;
    wire _8851;
    wire _344;
    reg g_prev;
    wire _5935;
    wire _8853;
    wire _8854;
    wire _345;
    reg _5931;
    wire _5927;
    wire _2613;
    wire [17:0] _2608;
    wire [18:0] _2604;
    wire [18:0] _2602;
    reg [18:0] _2605;
    wire _2606;
    wire _2607;
    wire [18:0] _2609;
    wire [17:0] _2600;
    wire _2598;
    wire _2599;
    wire [18:0] _2601;
    wire _2610;
    wire [17:0] _2595;
    wire _2590;
    wire _2589;
    wire _2591;
    wire [16:0] _2585;
    wire _2578;
    wire [1:0] _2579;
    wire [3:0] _2580;
    wire [7:0] _2581;
    wire [15:0] _2582;
    wire [16:0] _2583;
    wire [16:0] _2576;
    wire [16:0] _2584;
    wire _2569;
    wire _8938;
    wire _8935;
    wire _8936;
    wire _8937;
    wire _2636;
    wire _2637;
    wire [15:0] _2575;
    wire [15:0] _8920;
    wire [15:0] _8921;
    wire [15:0] _8922;
    wire [15:0] _8924;
    wire [15:0] _8925;
    wire [15:0] _8927;
    wire _8903;
    wire [16:0] _8895;
    reg [16:0] _8898;
    wire [16:0] _8890;
    wire [16:0] _8889;
    wire [16:0] _8891;
    reg [16:0] _8894;
    wire _8865;
    wire _8866;
    wire [4:0] _8861;
    wire _8863;
    wire _8858;
    wire _8860;
    wire _8864;
    wire _8867;
    wire [7:0] _8868;
    wire [7:0] _8869;
    wire [7:0] _346;
    reg [7:0] _8857;
    wire [8:0] _8907;
    wire [7:0] _8909;
    wire [7:0] _8910;
    wire [7:0] _8911;
    wire [7:0] _8913;
    wire [7:0] _347;
    reg [7:0] _8878;
    wire [8:0] _8906;
    wire [8:0] _8908;
    wire _8914;
    wire _8915;
    wire _8916;
    wire _8918;
    wire _348;
    reg g_extra;
    wire [16:0] _8899;
    wire [16:0] _8885;
    wire _8900;
    wire _2639;
    wire _2640;
    wire _8883;
    wire _2633;
    wire _2632;
    wire _2634;
    wire _8882;
    wire _8884;
    wire _8901;
    wire _2523;
    wire _2524;
    wire _2525;
    wire _8904;
    wire _8880;
    wire _8879;
    wire _8881;
    wire _8905;
    wire [15:0] _8929;
    wire _8874;
    wire _8871;
    wire _8870;
    wire _8872;
    wire _8873;
    wire _8875;
    wire [15:0] _8930;
    wire [15:0] _8932;
    wire [15:0] _349;
    reg [15:0] g_ph;
    wire _2635;
    wire _2563;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2559;
    wire _2558;
    wire _2557;
    wire _2556;
    reg _2564;
    reg _2567;
    wire _2568;
    wire _2587;
    wire _2588;
    wire _2638;
    wire [17:0] _2629;
    wire _2627;
    wire _2628;
    wire [18:0] _2630;
    wire [17:0] _2625;
    wire [14:0] _2616;
    wire [15:0] _2617;
    reg [15:0] _2620;
    wire [18:0] _2622;
    wire _2623;
    wire _2624;
    wire [18:0] _2626;
    wire _2631;
    wire _8933;
    wire _8934;
    wire _8939;
    wire _8940;
    wire _8942;
    wire _350;
    reg g_hoff;
    wire _2570;
    wire [16:0] _2586;
    wire [18:0] _2592;
    wire _2593;
    wire _2594;
    wire [18:0] _2596;
    wire [17:0] _2548;
    wire [18:0] _2541;
    wire _8950;
    wire _8951;
    wire [4:0] _8946;
    wire _8948;
    wire _8943;
    wire _8945;
    wire _8949;
    wire _8952;
    wire [7:0] _8953;
    wire [7:0] _8954;
    wire [7:0] _351;
    reg [7:0] _2535;
    wire _8962;
    wire _8963;
    wire [4:0] _8958;
    wire _8960;
    wire _8955;
    wire _8957;
    wire _8961;
    wire _8964;
    wire [7:0] _8965;
    wire [7:0] _8966;
    wire [7:0] _352;
    reg [7:0] _2532;
    wire [15:0] _2536;
    wire [14:0] _2537;
    wire [18:0] _2539;
    wire [18:0] _2542;
    reg [18:0] _2545;
    wire _2546;
    wire _2547;
    wire [18:0] _2549;
    wire _2597;
    wire _2611;
    wire _1091;
    wire _2527;
    wire _2526;
    wire _2528;
    wire _2612;
    wire _2614;
    wire _8852;
    wire _8968;
    wire _8970;
    wire _8972;
    wire _353;
    reg _5925;
    wire _5921;
    wire _5922;
    wire _5926;
    wire _5928;
    wire _5932;
    wire _5920;
    wire _5936;
    wire [14:0] _7340;
    wire [15:0] _7341;
    wire [15:0] _8973;
    wire [15:0] _8974;
    wire [15:0] _8975;
    wire [15:0] _8977;
    wire [15:0] _354;
    reg [15:0] g_sr;
    wire [3:0] _8812;
    wire _8985;
    wire _8986;
    wire [4:0] _8981;
    wire _8983;
    wire _8978;
    wire _8980;
    wire _8984;
    wire _8987;
    wire [7:0] _8988;
    wire [7:0] _8989;
    wire [7:0] _355;
    reg [7:0] _8810;
    wire [3:0] _8811;
    wire _8813;
    wire [3:0] _8814;
    wire [7:0] _8816;
    wire [5:0] _2752;
    wire [7:0] _8806;
    wire [7:0] _8817;
    wire [15:0] _8818;
    wire _8819;
    wire _9035;
    wire _8997;
    wire _8998;
    wire [4:0] _8993;
    wire _8995;
    wire _8990;
    wire _8992;
    wire _8996;
    wire _8999;
    wire [7:0] _9000;
    wire [7:0] _9001;
    wire [7:0] _356;
    reg [7:0] _8682;
    wire [5:0] _8683;
    wire [5:0] _9021;
    wire _9022;
    wire [9:0] _9017;
    wire _9019;
    wire _7334;
    wire _9015;
    wire _9009;
    wire _9010;
    wire [4:0] _9005;
    wire _9007;
    wire _9002;
    wire _9004;
    wire _9008;
    wire _9011;
    wire [7:0] _9012;
    wire [7:0] _9013;
    wire [7:0] _357;
    reg [7:0] _2751;
    wire _9014;
    wire _9016;
    wire _9020;
    wire _9023;
    wire _9025;
    wire _9026;
    wire _9027;
    wire _9028;
    wire _9029;
    wire _9031;
    wire _9033;
    wire _358;
    reg g_len_cap;
    wire _9036;
    wire _9038;
    wire _359;
    reg g_len_known;
    wire [15:0] _2741;
    wire [15:0] _9046;
    wire [15:0] _9047;
    wire _2716;
    wire [15:0] _9048;
    wire [15:0] _9049;
    wire [15:0] _9040;
    wire [15:0] _9041;
    wire [15:0] _9042;
    wire [15:0] _9043;
    wire [15:0] _9044;
    wire [15:0] _9050;
    wire [15:0] _9052;
    wire [15:0] _360;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2805;
    wire _2812;
    wire [2:0] _9069;
    wire [2:0] _9070;
    wire [2:0] _9088;
    wire [2:0] _9090;
    wire [2:0] _361;
    reg [2:0] g_run;
    wire _2714;
    wire _9098;
    wire _9099;
    wire [4:0] _9094;
    wire _9096;
    wire _9091;
    wire _9093;
    wire _9097;
    wire _9100;
    wire [7:0] _9101;
    wire [7:0] _9102;
    wire [7:0] _362;
    reg [7:0] _2705;
    wire [1:0] _2706;
    wire _2708;
    wire _2709;
    wire _2715;
    wire _5945;
    wire _9115;
    wire _9104;
    wire _9116;
    wire _9118;
    wire _363;
    reg g_slip;
    wire [1:0] _2513;
    wire _2515;
    wire _2511;
    reg _2508;
    wire _2501;
    wire _2500;
    wire _2499;
    wire _2498;
    wire _2497;
    wire _2496;
    wire _2495;
    wire _2494;
    wire _9126;
    wire _9127;
    wire [4:0] _9122;
    wire _9124;
    wire _9119;
    wire _9121;
    wire _9125;
    wire _9128;
    wire [7:0] _9129;
    wire [7:0] _9130;
    wire [7:0] _364;
    reg [7:0] _2492;
    wire [2:0] _2493;
    reg _2502;
    reg _2505;
    wire _2509;
    wire _2510;
    wire _2512;
    wire _2516;
    wire _2517;
    wire _2521;
    wire _2794;
    wire _2802;
    wire _9138;
    wire _9139;
    wire [4:0] _9134;
    wire _9136;
    wire _9131;
    wire _9133;
    wire _9137;
    wire _9140;
    wire [7:0] _9141;
    wire [7:0] _9142;
    wire [7:0] _365;
    reg [7:0] _2486;
    wire _2487;
    wire _2488;
    wire _2483;
    wire _2489;
    wire _2803;
    wire _2792;
    wire _2286;
    wire _2287;
    wire [12:0] _2276;
    wire _9150;
    wire _9151;
    wire [4:0] _9146;
    wire _9148;
    wire _9143;
    wire _9145;
    wire _9149;
    wire _9152;
    wire [7:0] _9153;
    wire [7:0] _9154;
    wire [7:0] _366;
    reg [7:0] _2273;
    wire _9162;
    wire _9163;
    wire [4:0] _9158;
    wire _9160;
    wire _9155;
    wire _9157;
    wire _9161;
    wire _9164;
    wire [7:0] _9165;
    wire [7:0] _9166;
    wire [7:0] _367;
    reg [7:0] _2269;
    wire [3:0] _2270;
    wire [11:0] _2274;
    wire [12:0] _2275;
    wire [12:0] f_pkt_addr0;
    wire _2278;
    wire _2279;
    wire _9174;
    wire _9175;
    wire [4:0] _9170;
    wire _9172;
    wire _9167;
    wire _9169;
    wire _9173;
    wire _9176;
    wire [7:0] _9177;
    wire [7:0] _9178;
    wire [7:0] _368;
    reg [7:0] _2264;
    wire [3:0] _2261;
    wire [11:0] _2265;
    wire [11:0] _9190;
    wire [11:0] _9187;
    wire _9185;
    wire [11:0] _9188;
    wire _2290;
    wire _2294;
    wire _2295;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _9180;
    wire _9182;
    wire _9184;
    wire _369;
    reg f_pkt_wv0;
    wire _2833;
    wire _2835;
    wire _2831;
    wire f_pkt_push0;
    wire _2836;
    wire f_pkt_acc0;
    wire [11:0] _9191;
    wire [11:0] _9193;
    wire [11:0] _370;
    reg [11:0] _2260;
    wire _2266;
    wire _2280;
    wire _2288;
    wire _9194;
    wire _9195;
    wire _371;
    wire _2787;
    wire _2788;
    wire _2789;
    wire _2790;
    wire _2791;
    wire _2793;
    wire _2804;
    wire _5869;
    wire _5871;
    wire _9196;
    wire _9197;
    wire _9198;
    wire _9202;
    wire _9204;
    wire _9206;
    wire _372;
    reg _2250;
    wire _2251;
    wire _2243;
    wire _2246;
    wire _8090;
    wire _8085;
    wire _8086;
    wire _8087;
    wire _8088;
    wire _8091;
    wire _9208;
    wire _8076;
    wire _8077;
    wire _8078;
    wire _8079;
    wire _8080;
    wire _8081;
    wire _8082;
    wire _8073;
    wire _8068;
    wire _8069;
    wire _8070;
    wire _8071;
    wire _8074;
    wire _8075;
    wire _8083;
    wire _8066;
    wire _8061;
    wire _8062;
    wire _8063;
    wire _8064;
    wire _8067;
    wire _8084;
    wire _9210;
    wire _373;
    reg _2240;
    wire _2236;
    wire _9218;
    wire _9219;
    wire [4:0] _9214;
    wire _9216;
    wire _9211;
    wire _9213;
    wire _9217;
    wire _9220;
    wire [7:0] _9221;
    wire [7:0] _9222;
    wire [7:0] _374;
    reg [7:0] _2230;
    wire _2231;
    wire _2237;
    wire _2241;
    wire _2247;
    wire _2252;
    wire _2257;
    wire f_pkt_tx_req0;
    wire _2297;
    wire _2298;
    wire _2219;
    wire _2220;
    wire _2216;
    wire _2217;
    wire _2218;
    wire f_late_leaves;
    wire _2222;
    wire _2214;
    wire _2215;
    wire _2223;
    wire _2210;
    wire _2211;
    wire _2212;
    wire f_fetch_rd;
    wire _2225;
    wire _2226;
    wire _2227;
    wire _2299;
    wire f_pkt_g1;
    wire _9223;
    wire _9225;
    wire _9227;
    wire _375;
    reg _2327;
    wire _9592;
    wire _376;
    wire _5857;
    wire _5851;
    wire _5850;
    wire _5852;
    wire _5853;
    wire _5854;
    wire _5855;
    wire _5856;
    wire _5848;
    wire _5849;
    wire _5858;
    wire _5877;
    wire [2:0] _9235;
    wire [5:0] _3105;
    wire _3110;
    wire _3111;
    wire [9:0] _3101;
    wire _3103;
    wire _3104;
    wire _3112;
    wire _3113;
    wire [2:0] _9236;
    wire [2:0] _9237;
    wire [2:0] _9238;
    wire [2:0] _9239;
    wire [2:0] _9229;
    wire [2:0] _9230;
    wire [2:0] _9231;
    wire [2:0] _9232;
    wire [2:0] _9233;
    wire [2:0] _9240;
    wire [2:0] _9242;
    wire [2:0] _377;
    reg [2:0] g_bitpos_0;
    wire _5845;
    wire [7:0] _9262;
    wire [7:0] _9263;
    wire [7:0] _378;
    reg [7:0] g_lim_0;
    wire [15:0] _3097;
    wire _9271;
    wire _9272;
    wire [4:0] _9267;
    wire _9269;
    wire _9264;
    wire _9266;
    wire _9270;
    wire _9273;
    wire [7:0] _9274;
    wire [7:0] _9275;
    wire [7:0] _379;
    reg [7:0] _3091;
    wire _9283;
    wire _9284;
    wire [4:0] _9279;
    wire _9281;
    wire _9276;
    wire _9278;
    wire _9282;
    wire _9285;
    wire [7:0] _9286;
    wire [7:0] _9287;
    wire [7:0] _380;
    reg [7:0] _3088;
    wire [15:0] _3092;
    wire [3:0] _9254;
    wire _9295;
    wire _9296;
    wire [4:0] _9291;
    wire _9293;
    wire _9288;
    wire _9290;
    wire _9294;
    wire _9297;
    wire [7:0] _9298;
    wire [7:0] _9299;
    wire [7:0] _381;
    reg [7:0] _9252;
    wire [3:0] _9253;
    wire _9255;
    wire [3:0] _9256;
    wire [7:0] _9258;
    wire [5:0] _3109;
    wire [7:0] _9248;
    wire [7:0] _9259;
    wire [15:0] _9260;
    wire _9261;
    wire _9333;
    wire _9307;
    wire _9308;
    wire [4:0] _9303;
    wire _9305;
    wire _9300;
    wire _9302;
    wire _9306;
    wire _9309;
    wire [7:0] _9310;
    wire [7:0] _9311;
    wire [7:0] _382;
    reg [7:0] _7941;
    wire [5:0] _7942;
    wire [5:0] _9319;
    wire _9320;
    wire [9:0] _9315;
    wire _9317;
    wire _9313;
    wire _9312;
    wire _9314;
    wire _9318;
    wire _9321;
    wire _9323;
    wire _9324;
    wire _9325;
    wire _9326;
    wire _9327;
    wire _9329;
    wire _9331;
    wire _383;
    reg g_len_cap_0;
    wire _9334;
    wire _9336;
    wire _384;
    reg g_len_known_0;
    wire [15:0] _3098;
    wire [15:0] _9581;
    wire _3078;
    wire _3074;
    wire _3079;
    wire _3100;
    wire [15:0] _9582;
    wire [15:0] _9583;
    wire [15:0] _9584;
    wire [15:0] _9575;
    wire [15:0] _9576;
    wire [15:0] _9577;
    wire _9347;
    wire _9348;
    wire [4:0] _9343;
    wire _9345;
    wire _9340;
    wire _9342;
    wire _9346;
    wire _9349;
    wire [7:0] _9350;
    wire [7:0] _9351;
    wire [7:0] _385;
    reg [7:0] _9339;
    wire [5:0] _9570;
    wire [5:0] _9565;
    wire _7278;
    wire _3127;
    wire _9549;
    wire _9359;
    wire _9360;
    wire [4:0] _9355;
    wire _9357;
    wire _9352;
    wire _9354;
    wire _9358;
    wire _9361;
    wire [7:0] _9362;
    wire [7:0] _9363;
    wire [7:0] _386;
    reg [7:0] _7241;
    wire _9371;
    wire _9372;
    wire [4:0] _9367;
    wire _9369;
    wire _9364;
    wire _9366;
    wire _9370;
    wire _9373;
    wire [7:0] _9374;
    wire [7:0] _9375;
    wire [7:0] _387;
    reg [7:0] _7238;
    wire [15:0] _7242;
    wire _9383;
    wire _9384;
    wire [4:0] _9379;
    wire _9381;
    wire _9376;
    wire _9378;
    wire _9382;
    wire _9385;
    wire [7:0] _9386;
    wire [7:0] _9387;
    wire [7:0] _388;
    reg [7:0] _7233;
    wire _9395;
    wire _9396;
    wire [4:0] _9391;
    wire _9393;
    wire _9388;
    wire _9390;
    wire _9394;
    wire _9397;
    wire [7:0] _9398;
    wire [7:0] _9399;
    wire [7:0] _389;
    reg [7:0] _7230;
    wire [15:0] _7234;
    wire _9401;
    wire _9402;
    wire _9403;
    wire _9405;
    wire _390;
    reg g_prev_0;
    wire _5976;
    wire _9407;
    wire _9408;
    wire _391;
    reg _5972;
    wire _5968;
    wire _2973;
    wire [17:0] _2968;
    wire [18:0] _2962;
    reg [18:0] _2965;
    wire _2966;
    wire _2967;
    wire [18:0] _2969;
    wire [17:0] _2960;
    wire _2958;
    wire _2959;
    wire [18:0] _2961;
    wire _2970;
    wire [17:0] _2955;
    wire _2950;
    wire _2949;
    wire _2951;
    wire [16:0] _2945;
    wire _2938;
    wire [1:0] _2939;
    wire [3:0] _2940;
    wire [7:0] _2941;
    wire [15:0] _2942;
    wire [16:0] _2943;
    wire [16:0] _2936;
    wire [16:0] _2944;
    wire _2929;
    wire _9492;
    wire _9489;
    wire _9490;
    wire _9491;
    wire _2996;
    wire _2997;
    wire [15:0] _2935;
    wire [15:0] _9474;
    wire [15:0] _9475;
    wire [15:0] _9476;
    wire [15:0] _9478;
    wire [15:0] _9479;
    wire [15:0] _9481;
    wire _9457;
    wire [16:0] _9449;
    reg [16:0] _9452;
    wire [16:0] _9443;
    wire [16:0] _9445;
    reg [16:0] _9448;
    wire _9419;
    wire _9420;
    wire [4:0] _9415;
    wire _9417;
    wire _9412;
    wire _9414;
    wire _9418;
    wire _9421;
    wire [7:0] _9422;
    wire [7:0] _9423;
    wire [7:0] _392;
    reg [7:0] _9411;
    wire [8:0] _9461;
    wire [7:0] _9463;
    wire [7:0] _9464;
    wire [7:0] _9465;
    wire [7:0] _9467;
    wire [7:0] _393;
    reg [7:0] _9432;
    wire [8:0] _9460;
    wire [8:0] _9462;
    wire _9468;
    wire _9469;
    wire _9470;
    wire _9472;
    wire _394;
    reg g_extra_0;
    wire [16:0] _9453;
    wire [16:0] _9439;
    wire _9454;
    wire _2999;
    wire _3000;
    wire _9437;
    wire _2993;
    wire _2992;
    wire _2994;
    wire _9436;
    wire _9438;
    wire _9455;
    wire _2886;
    wire _2887;
    wire _2888;
    wire _9458;
    wire _9434;
    wire _9433;
    wire _9435;
    wire _9459;
    wire [15:0] _9483;
    wire _9428;
    wire _9425;
    wire _9424;
    wire _9426;
    wire _9427;
    wire _9429;
    wire [15:0] _9484;
    wire [15:0] _9486;
    wire [15:0] _395;
    reg [15:0] g_ph_0;
    wire _2995;
    wire _2923;
    wire _2922;
    wire _2921;
    wire _2920;
    wire _2919;
    wire _2918;
    wire _2917;
    wire [7:0] _397;
    reg [7:0] _2555;
    wire _2916;
    reg _2924;
    reg _2927;
    wire _2928;
    wire _2947;
    wire _2948;
    wire _2998;
    wire [17:0] _2989;
    wire _2987;
    wire _2988;
    wire [18:0] _2990;
    wire [17:0] _2985;
    wire [14:0] _2976;
    wire [15:0] _2977;
    reg [15:0] _2980;
    wire [18:0] _2982;
    wire _2983;
    wire _2984;
    wire [18:0] _2986;
    wire _2991;
    wire _9487;
    wire _9488;
    wire _9493;
    wire _9494;
    wire _9496;
    wire _398;
    reg g_hoff_0;
    wire _2930;
    wire [16:0] _2946;
    wire [18:0] _2952;
    wire _2953;
    wire _2954;
    wire [18:0] _2956;
    wire [17:0] _2911;
    wire [18:0] _2904;
    wire _9504;
    wire _9505;
    wire [4:0] _9500;
    wire _9502;
    wire _9497;
    wire _9499;
    wire _9503;
    wire _9506;
    wire [7:0] _9507;
    wire [7:0] _9508;
    wire [7:0] _399;
    reg [7:0] _2898;
    wire _9516;
    wire _9517;
    wire [4:0] _9512;
    wire _9514;
    wire _9509;
    wire _9511;
    wire _9515;
    wire _9518;
    wire [7:0] _9519;
    wire [7:0] _9520;
    wire [7:0] _400;
    reg [7:0] _2895;
    wire [15:0] _2899;
    wire [14:0] _2900;
    wire [18:0] _2902;
    wire [18:0] _2905;
    reg [18:0] _2908;
    wire _2909;
    wire _2910;
    wire [18:0] _2912;
    wire _2957;
    wire _2971;
    wire _1125;
    wire _2890;
    wire _2889;
    wire _2891;
    wire _2972;
    wire _2974;
    wire _9406;
    wire _9522;
    wire _9524;
    wire _9526;
    wire _401;
    reg _5966;
    wire _5962;
    wire _5963;
    wire _5967;
    wire _5969;
    wire _5973;
    wire _5961;
    wire _5977;
    wire [15:0] _9527;
    wire [15:0] _9528;
    wire [15:0] _9529;
    wire [15:0] _9531;
    wire [15:0] _402;
    reg [15:0] g_sr_0;
    wire [14:0] _7226;
    wire [15:0] _7227;
    wire [15:0] _7235;
    wire [15:0] _7243;
    wire _7245;
    wire _9539;
    wire _9540;
    wire [4:0] _9535;
    wire _9537;
    wire _9532;
    wire _9534;
    wire _9538;
    wire _9541;
    wire [7:0] _9542;
    wire [7:0] _9543;
    wire [7:0] _403;
    reg [7:0] _3108;
    wire _7220;
    wire _7221;
    wire _7222;
    wire _7246;
    wire _9545;
    wire _9546;
    wire _9547;
    wire _9548;
    wire _9550;
    wire _404;
    reg g_hunt_0;
    wire _7276;
    wire _7275;
    wire _7277;
    wire _7279;
    wire _7280;
    wire [5:0] _9566;
    wire _3073;
    wire [5:0] _9567;
    wire [5:0] _9568;
    wire [5:0] _9559;
    wire [5:0] _9560;
    wire [5:0] _9561;
    wire [5:0] _9562;
    wire [5:0] _9563;
    wire [5:0] _9569;
    wire [5:0] _9571;
    wire [5:0] _9573;
    wire [5:0] _405;
    reg [5:0] g_left_0;
    wire _3167;
    wire _3168;
    wire _3162;
    wire _3169;
    wire [15:0] _9578;
    wire [15:0] _9579;
    wire [15:0] _9585;
    wire [15:0] _9587;
    wire [15:0] _406;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _5842;
    wire _5843;
    wire _5846;
    wire _5876;
    wire _5878;
    wire _9588;
    wire _9589;
    wire _9590;
    wire _9594;
    wire _8246;
    wire _8241;
    wire _8242;
    wire _8243;
    wire _8244;
    wire _8247;
    wire _9596;
    wire _8272;
    wire _8273;
    wire _8274;
    wire _8275;
    wire _8276;
    wire _8277;
    wire _8278;
    wire _8269;
    wire _8264;
    wire _8265;
    wire _8266;
    wire _8267;
    wire _8270;
    wire _8271;
    wire _8279;
    wire _8262;
    wire _8257;
    wire _8258;
    wire _8259;
    wire _8260;
    wire _8263;
    wire _8280;
    wire _9598;
    wire _407;
    reg _2322;
    wire _9600;
    wire _408;
    wire _3144;
    wire _9608;
    wire _9609;
    wire [4:0] _9604;
    wire _9606;
    wire _9601;
    wire _9603;
    wire _9607;
    wire _9610;
    wire [7:0] _9611;
    wire [7:0] _9612;
    wire [7:0] _409;
    reg [7:0] _2302;
    wire _2303;
    wire _3145;
    wire _3146;
    wire _3147;
    wire _3148;
    wire _3150;
    wire _3161;
    wire [2:0] _9630;
    wire [2:0] _9648;
    wire [2:0] _9650;
    wire [2:0] _410;
    reg [2:0] g_run_0;
    wire _3071;
    wire _9658;
    wire _9659;
    wire [4:0] _9654;
    wire _9656;
    wire _9651;
    wire _9653;
    wire _9657;
    wire _9660;
    wire [7:0] _9661;
    wire [7:0] _9662;
    wire [7:0] _411;
    reg [7:0] _3062;
    wire [1:0] _3063;
    wire _3065;
    wire _3066;
    wire _3072;
    wire _5986;
    wire _9675;
    wire _9664;
    wire _9676;
    wire _9678;
    wire _412;
    reg g_slip_0;
    wire [1:0] _2876;
    wire _2878;
    wire _2874;
    reg _2871;
    wire _2864;
    wire _2863;
    wire _2862;
    wire _2861;
    wire _2860;
    wire _2859;
    wire _2858;
    wire _2857;
    wire _9686;
    wire _9687;
    wire [4:0] _9682;
    wire _9684;
    wire _9679;
    wire _9681;
    wire _9685;
    wire _9688;
    wire [7:0] _9689;
    wire [7:0] _9690;
    wire [7:0] _413;
    reg [7:0] _2855;
    wire [2:0] _2856;
    reg _2865;
    reg _2868;
    wire _2872;
    wire _2873;
    wire _2875;
    wire _2879;
    wire _2880;
    wire _2884;
    wire _2885;
    wire _3024;
    wire _9698;
    wire _9699;
    wire [4:0] _9694;
    wire _9696;
    wire _9691;
    wire _9693;
    wire _9697;
    wire _9700;
    wire [7:0] _9701;
    wire [7:0] _9702;
    wire [7:0] _414;
    reg [7:0] _2849;
    wire _2850;
    wire _2851;
    wire _2846;
    wire _2852;
    wire _3058;
    wire _9710;
    wire _9711;
    wire [4:0] _9706;
    wire _9708;
    wire _9703;
    wire _9705;
    wire _9709;
    wire _9712;
    wire [7:0] _9713;
    wire [7:0] _9714;
    wire [7:0] _415;
    reg [7:0] _2306;
    wire _2307;
    wire _2317;
    wire _2845;
    wire _3059;
    wire [1:0] _9778;
    wire _3139;
    wire _3134;
    wire _3135;
    wire _3136;
    wire _3137;
    wire _3140;
    wire [1:0] _9780;
    wire _9556;
    wire _9551;
    wire _9552;
    wire _9553;
    wire _9554;
    wire _9557;
    wire [1:0] _9787;
    wire _3125;
    wire _3120;
    wire _3121;
    wire _3122;
    wire _3123;
    wire _3126;
    wire [1:0] _9794;
    wire _4484;
    wire _4485;
    wire _4486;
    wire _4487;
    wire _4488;
    wire _4489;
    wire _4490;
    wire _4481;
    wire _4476;
    wire _4477;
    wire _4478;
    wire _4479;
    wire _4482;
    wire _4483;
    wire _4491;
    wire [1:0] _9796;
    wire [1:0] _416;
    reg [1:0] g_mode;
    wire _2315;
    wire _2318;
    wire [1:0] _9797;
    wire [1:0] _417;
    wire _9805;
    wire _9806;
    wire [4:0] _9801;
    wire _9803;
    wire _9798;
    wire _9800;
    wire _9804;
    wire _9807;
    wire [7:0] _9808;
    wire _6121;
    wire _6122;
    wire [7:0] _9809;
    wire [7:0] _418;
    reg [7:0] _2234;
    wire _2235;
    wire _4514;
    wire _4515;
    wire _4517;
    wire _4519;
    wire _4523;
    wire _4524;
    wire _4527;
    wire [1:0] _9830;
    wire [1:0] _9884;
    wire _2782;
    wire _2777;
    wire _2778;
    wire _2779;
    wire _2780;
    wire _2783;
    wire [1:0] _9886;
    wire _8783;
    wire _8778;
    wire _8779;
    wire _8780;
    wire _8781;
    wire _8784;
    wire [1:0] _9893;
    wire _2768;
    wire _2763;
    wire _2764;
    wire _2765;
    wire _2766;
    wire _2769;
    wire [1:0] _9900;
    wire _4538;
    wire _4539;
    wire _4540;
    wire _4541;
    wire _4542;
    wire _3967;
    wire _4543;
    wire _4544;
    wire [2:0] _4422;
    wire [2:0] _4421;
    wire [2:0] _4420;
    wire [2:0] _4419;
    reg [2:0] f_w_tx_pin;
    wire _9810;
    wire _9811;
    wire [2:0] _9813;
    wire [2:0] f_lane_cmd;
    wire _4535;
    wire [5:0] _9819;
    wire _9817;
    wire _9815;
    wire _9816;
    wire _9818;
    wire [5:0] _9820;
    wire [5:0] _420;
    reg [5:0] _1020;
    wire _4530;
    wire _4531;
    wire _4532;
    wire _4533;
    wire _4536;
    wire _4537;
    wire _4545;
    wire [1:0] _9902;
    wire [1:0] _421;
    reg [1:0] g_mode_0;
    wire _2245;
    wire _2482;
    wire _2702;
    wire _2717;
    wire _2722;
    wire _2743;
    wire _2756;
    wire g_rx_push_0;
    wire _2773;
    reg g_push_r_0;
    wire _2830;
    wire _5597;
    wire _5610;
    wire _7603;
    wire _5598;
    wire _7604;
    wire _422;
    wire _6792;
    wire _6794;
    wire _9903;
    wire [5:0] _9909;
    reg [5:0] _9912;
    wire [5:0] _423;
    wire f_tx_empty;
    wire _1030;
    wire _9929;
    wire _5817;
    wire _5815;
    wire _5818;
    wire [2:0] _3203;
    wire [2:0] _3202;
    wire [2:0] _3201;
    wire [2:0] _3200;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _5810;
    wire _5812;
    wire _4415;
    wire _4414;
    wire _4413;
    wire _4412;
    reg _4416;
    wire _5808;
    wire [1:0] _3210;
    wire [1:0] _3209;
    wire [1:0] _3208;
    wire [1:0] _3207;
    reg [1:0] f_w_rx_op;
    wire _5806;
    wire [3:0] _9919;
    wire [1:0] _9918;
    wire [5:0] _9920;
    wire _9916;
    wire _9914;
    wire _9915;
    wire _9917;
    wire [5:0] _9921;
    wire [5:0] _424;
    reg [5:0] _2384;
    wire _3199;
    wire _5804;
    wire _5807;
    wire _5809;
    wire _5813;
    wire f_tb_load;
    wire _9928;
    wire _9930;
    wire _9934;
    wire _9925;
    wire [1:0] _5796;
    wire [1:0] _5794;
    wire [1:0] _5793;
    wire [1:0] _5792;
    wire [1:0] _5791;
    reg [1:0] _5795;
    wire [1:0] f_a_tx_op;
    wire _9923;
    wire _9926;
    wire _9927;
    wire _9935;
    wire _425;
    reg _9938;
    wire _9942;
    wire f_tx_last;
    wire _1462;
    wire _1461;
    wire _1463;
    wire _1464;
    wire _1465;
    wire [3:0] _1459;
    reg _1466;
    wire _1467;
    wire [15:0] _1451;
    wire [15:0] _1450;
    wire [15:0] _1452;
    wire [14:0] _1447;
    wire _1449;
    wire [15:0] _1454;
    wire _1456;
    reg [16:0] _1442;
    wire [15:0] _1431;
    wire [15:0] _1430;
    wire [15:0] _1432;
    wire [14:0] _1426;
    wire [14:0] _1425;
    wire _1423;
    wire _1424;
    wire [14:0] _1427;
    wire _1429;
    wire [15:0] _1434;
    wire [16:0] _1435;
    wire [16:0] _1436;
    reg [16:0] _1439;
    wire [16:0] _1443;
    wire _1444;
    wire _1445;
    wire [15:0] _1417;
    wire [14:0] _1415;
    wire [15:0] _1416;
    wire _1414;
    wire [15:0] _1418;
    wire _1420;
    reg [16:0] _1410;
    wire [16:0] _1403;
    wire [15:0] _1355;
    wire [14:0] _1352;
    wire [14:0] _1351;
    wire _1349;
    wire _1350;
    wire [14:0] _1353;
    wire [15:0] _1354;
    wire _1346;
    wire _1345;
    wire _1343;
    wire _1344;
    wire _1347;
    wire [15:0] _1356;
    wire [16:0] _1357;
    wire [16:0] _1404;
    reg [16:0] _1407;
    wire [16:0] _1411;
    wire [16:0] _1341;
    wire _1412;
    wire _1413;
    wire _1421;
    wire _1446;
    reg [15:0] _9978;
    wire [15:0] _9969;
    wire _9962;
    wire [15:0] _9963;
    wire [15:0] _9959;
    wire _9955;
    wire _9956;
    wire _9957;
    wire [15:0] _9960;
    wire _9952;
    wire _9953;
    wire [15:0] _9964;
    wire _9950;
    wire _9951;
    wire [15:0] _9970;
    wire [15:0] _9972;
    wire [15:0] _427;
    reg [15:0] _9975;
    wire [15:0] _9979;
    wire [15:0] _428;
    reg [15:0] _10171;
    reg [2:0] _1804;
    wire _1790;
    wire [2:0] _1792;
    wire _1787;
    wire [2:0] _1789;
    wire _1793;
    wire [2:0] _1794;
    wire _1782;
    wire [2:0] _1784;
    wire _1779;
    wire [2:0] _1781;
    wire _1785;
    wire [2:0] _1786;
    wire _1795;
    wire [2:0] _1796;
    wire _1772;
    wire [2:0] _1774;
    wire _1769;
    wire [2:0] _1771;
    wire _1775;
    wire [2:0] _1776;
    wire _1764;
    wire [2:0] _1766;
    wire [7:0] _1759;
    wire [7:0] _1758;
    wire _1756;
    wire _1757;
    wire [7:0] _1760;
    wire _1761;
    wire [2:0] _1763;
    wire _1767;
    wire [2:0] _1768;
    wire _1777;
    wire [2:0] _1778;
    wire _1797;
    wire [2:0] _1798;
    reg [2:0] _1801;
    wire [2:0] f_adjage3;
    reg [2:0] _1696;
    wire _1607;
    wire [2:0] _1609;
    wire _1604;
    wire [2:0] _1606;
    wire _1610;
    wire [2:0] _1611;
    wire _1599;
    wire [2:0] _1601;
    wire _1596;
    wire [2:0] _1598;
    wire _1602;
    wire [2:0] _1603;
    wire _1612;
    wire [2:0] _1613;
    wire _1589;
    wire [2:0] _1591;
    wire _1586;
    wire [2:0] _1588;
    wire _1592;
    wire [2:0] _1593;
    wire _1581;
    wire [2:0] _1583;
    wire [7:0] _1576;
    reg [127:0] _9991;
    wire [127:0] _9987;
    wire _9983;
    wire [127:0] _9984;
    wire [127:0] _9985;
    wire _9981;
    wire [127:0] _9986;
    wire _9980;
    wire [127:0] _9988;
    wire [127:0] _429;
    reg [127:0] _3496;
    wire [127:0] _9992;
    wire [127:0] _430;
    wire [7:0] _1575;
    wire _1573;
    wire _1574;
    wire [7:0] _1577;
    wire _1578;
    wire [2:0] _1580;
    wire _1584;
    wire [2:0] _1585;
    wire _1594;
    wire [2:0] _1595;
    wire _1614;
    wire [2:0] _1615;
    reg [2:0] _1693;
    wire [2:0] f_adjage2;
    reg [2:0] _1483;
    wire _1394;
    wire [2:0] _1396;
    wire _1391;
    wire [2:0] _1393;
    wire _1397;
    wire [2:0] _1398;
    wire _1386;
    wire [2:0] _1388;
    wire _1383;
    wire [2:0] _1385;
    wire _1389;
    wire [2:0] _1390;
    wire _1399;
    wire [2:0] _1400;
    wire _1376;
    wire [2:0] _1378;
    wire _1373;
    wire [2:0] _1375;
    wire _1379;
    wire [2:0] _1380;
    wire _1368;
    wire [2:0] _1370;
    wire [7:0] _1363;
    reg [127:0] _10004;
    wire [127:0] _10000;
    wire _9996;
    wire [127:0] _9997;
    wire [127:0] _9998;
    wire _9994;
    wire [127:0] _9999;
    wire _9993;
    wire [127:0] _10001;
    wire [127:0] _431;
    reg [127:0] _3500;
    wire [127:0] _10005;
    wire [127:0] _432;
    wire [7:0] _1362;
    wire _1360;
    wire _1361;
    wire [7:0] _1364;
    wire _1365;
    wire [2:0] _1367;
    wire _1371;
    wire [2:0] _1372;
    wire _1381;
    wire [2:0] _1382;
    wire _1401;
    wire [2:0] _1402;
    reg [2:0] _1480;
    wire [2:0] f_adjage1;
    reg [2:0] _1208;
    wire [2:0] _939;
    wire [2:0] _936;
    wire [2:0] _933;
    reg [2:0] _10017;
    wire [2:0] _10009;
    wire _10007;
    wire [2:0] _10010;
    wire _10006;
    wire [2:0] _10011;
    wire [2:0] _433;
    reg [2:0] _10014;
    wire [2:0] _10018;
    wire [2:0] f_tage0;
    wire _928;
    wire _929;
    wire _926;
    wire _930;
    wire _931;
    wire [2:0] _934;
    wire _923;
    wire _924;
    wire _922;
    wire _925;
    wire [2:0] _937;
    wire _919;
    wire _918;
    wire _920;
    wire _921;
    wire [2:0] _940;
    wire _915;
    wire _916;
    wire [2:0] _941;
    wire _913;
    wire [2:0] _942;
    wire [2:0] _909;
    wire [2:0] _906;
    wire [2:0] _903;
    reg [2:0] _10030;
    wire [2:0] _10022;
    wire _10020;
    wire [2:0] _10023;
    wire _10019;
    wire [2:0] _10024;
    wire [2:0] _435;
    reg [2:0] _10027;
    wire [2:0] _10031;
    wire [2:0] f_tage1;
    wire _898;
    wire _899;
    wire _896;
    wire _900;
    wire _901;
    wire [2:0] _904;
    wire _893;
    wire _894;
    wire _892;
    wire _895;
    wire [2:0] _907;
    wire _889;
    wire _888;
    wire _890;
    wire _891;
    wire [2:0] _910;
    wire _885;
    wire _886;
    wire [2:0] _911;
    wire _883;
    wire [2:0] _912;
    wire _943;
    wire [2:0] _944;
    wire [2:0] _877;
    wire [2:0] _874;
    wire [2:0] _871;
    reg [2:0] _10043;
    wire [2:0] _10035;
    wire _10033;
    wire [2:0] _10036;
    wire _10032;
    wire [2:0] _10037;
    wire [2:0] _437;
    reg [2:0] _10040;
    wire [2:0] _10044;
    wire [2:0] f_tage2;
    wire _866;
    wire _867;
    wire _864;
    wire _868;
    wire _869;
    wire [2:0] _872;
    wire _861;
    wire _862;
    wire _860;
    wire _863;
    wire [2:0] _875;
    wire _857;
    wire _856;
    wire _858;
    wire _859;
    wire [2:0] _878;
    wire _853;
    wire _854;
    wire [2:0] _879;
    wire _851;
    wire [2:0] _880;
    wire [2:0] _847;
    wire [2:0] _844;
    wire [2:0] _841;
    reg [2:0] _10056;
    wire [2:0] _10048;
    wire _10046;
    wire [2:0] _10049;
    wire _10045;
    wire [2:0] _10050;
    wire [2:0] _439;
    reg [2:0] _10053;
    wire [2:0] _10057;
    wire [2:0] f_tage3;
    wire _836;
    wire _837;
    wire _834;
    wire _838;
    wire _839;
    wire [2:0] _842;
    wire _831;
    wire _832;
    wire _830;
    wire _833;
    wire [2:0] _845;
    wire _827;
    wire _826;
    wire _828;
    wire _829;
    wire [2:0] _848;
    wire _823;
    wire _824;
    wire [2:0] _849;
    wire _821;
    wire [2:0] _850;
    wire _881;
    wire [2:0] _882;
    wire _945;
    wire [2:0] _946;
    wire [2:0] _813;
    wire [2:0] _810;
    wire [2:0] _807;
    reg [2:0] _10069;
    wire [2:0] _10061;
    wire _10059;
    wire [2:0] _10062;
    wire _10058;
    wire [2:0] _10063;
    wire [2:0] _441;
    reg [2:0] _10066;
    wire [2:0] _10070;
    wire [2:0] f_tage4;
    wire _802;
    wire _803;
    wire _800;
    wire _804;
    wire _805;
    wire [2:0] _808;
    wire _797;
    wire _798;
    wire _796;
    wire _799;
    wire [2:0] _811;
    wire _793;
    wire _792;
    wire _794;
    wire _795;
    wire [2:0] _814;
    wire _789;
    wire _790;
    wire [2:0] _815;
    wire _787;
    wire [2:0] _816;
    wire [2:0] _783;
    wire [2:0] _780;
    wire [2:0] _777;
    reg [2:0] _10082;
    wire [2:0] _10074;
    wire _10072;
    wire [2:0] _10075;
    wire _10071;
    wire [2:0] _10076;
    wire [2:0] _443;
    reg [2:0] _10079;
    wire [2:0] _10083;
    wire [2:0] f_tage5;
    wire _772;
    wire _773;
    wire _770;
    wire _774;
    wire _775;
    wire [2:0] _778;
    wire _767;
    wire _768;
    wire _766;
    wire _769;
    wire [2:0] _781;
    wire _763;
    wire _762;
    wire _764;
    wire _765;
    wire [2:0] _784;
    wire _759;
    wire _760;
    wire [2:0] _785;
    wire _757;
    wire [2:0] _786;
    wire _817;
    wire [2:0] _818;
    wire [2:0] _751;
    wire [2:0] _748;
    wire [2:0] _745;
    reg [2:0] _10095;
    wire [2:0] _10087;
    wire _10085;
    wire [2:0] _10088;
    wire _10084;
    wire [2:0] _10089;
    wire [2:0] _445;
    reg [2:0] _10092;
    wire [2:0] _10096;
    wire [2:0] f_tage6;
    wire _740;
    wire _741;
    wire _738;
    wire _742;
    wire _743;
    wire [2:0] _746;
    wire _735;
    wire _736;
    wire _734;
    wire _737;
    wire [2:0] _749;
    wire _731;
    wire _730;
    wire _732;
    wire _733;
    wire [2:0] _752;
    wire _727;
    wire _728;
    wire [2:0] _753;
    wire _725;
    wire [2:0] _754;
    wire [2:0] _721;
    wire [2:0] _718;
    wire [2:0] _715;
    reg [2:0] _10108;
    wire [2:0] _10100;
    wire _10098;
    wire [2:0] _10101;
    wire _10097;
    wire [2:0] _10102;
    wire [2:0] _447;
    reg [2:0] _10105;
    wire [2:0] _10109;
    wire [2:0] f_tage7;
    wire _701;
    wire _702;
    wire _699;
    wire _703;
    wire _713;
    wire [2:0] _716;
    wire _696;
    wire _697;
    wire _695;
    wire _698;
    wire [2:0] _719;
    wire _692;
    wire _691;
    wire _693;
    wire _694;
    wire [2:0] _722;
    wire _678;
    wire _679;
    wire [2:0] _723;
    wire [7:0] _674;
    reg [127:0] _10121;
    wire [127:0] _10117;
    reg [127:0] _655;
    wire [127:0] _656;
    wire _10113;
    wire [127:0] _10114;
    wire [127:0] _10115;
    wire _10111;
    wire [127:0] _10116;
    wire _10110;
    wire [127:0] _10118;
    wire [127:0] _449;
    reg [127:0] _3504;
    wire [127:0] _10122;
    wire [127:0] _450;
    wire [7:0] _673;
    wire _671;
    wire _648;
    wire _672;
    wire [7:0] _675;
    wire _676;
    wire [2:0] _724;
    wire _755;
    wire [2:0] _756;
    wire _819;
    wire [2:0] _820;
    wire _947;
    wire [2:0] _948;
    reg [2:0] _1205;
    wire [2:0] f_adjage0;
    reg [2:0] _9966;
    wire [2:0] _9968;
    wire [15:0] _10162;
    wire _10158;
    wire [15:0] _10159;
    wire [15:0] _10155;
    wire _10151;
    wire _10152;
    wire [8:0] _710;
    wire _711;
    wire [5:0] _707;
    wire _709;
    reg [8:0] _10132;
    wire [8:0] _10123;
    wire [8:0] _10124;
    wire [8:0] _10126;
    wire [8:0] _451;
    reg [8:0] _10129;
    wire [8:0] _10133;
    wire [8:0] _452;
    wire [2:0] _704;
    wire _706;
    reg f_tick;
    wire _10153;
    wire [15:0] _10156;
    reg [2:0] _10144;
    wire [2:0] _10135;
    wire [2:0] _10136;
    wire [2:0] _10138;
    wire [2:0] _453;
    reg [2:0] _10141;
    wire [2:0] _10145;
    wire [2:0] f_ent_rst;
    wire _10148;
    wire [1:0] _686;
    wire _688;
    wire _689;
    wire _684;
    wire _681;
    wire _682;
    wire _685;
    wire f_pre_fix;
    wire _10149;
    wire [15:0] _10160;
    wire _10146;
    wire _10147;
    wire [15:0] _10163;
    wire [15:0] _10165;
    wire [15:0] _455;
    reg [15:0] _10168;
    wire [15:0] _10172;
    wire [15:0] _456;
    wire [1:0] _1337;
    reg [15:0] _1338;
    wire _1340;
    wire _1457;
    wire [1:0] _624;
    wire [3:0] _625;
    wire [7:0] _626;
    reg [7:0] _10189;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _10179;
    wire [7:0] _10180;
    wire [7:0] _10181;
    wire [7:0] f_watch;
    wire [7:0] _10176;
    wire [7:0] _10177;
    wire [7:0] _10182;
    wire _10173;
    wire _10174;
    wire [7:0] _10183;
    reg [7:0] _10186;
    wire [7:0] _10190;
    wire [7:0] f_kept;
    wire [7:0] _627;
    reg [7:0] _620;
    reg [7:0] _558;
    wire [7:0] _621;
    wire [7:0] f_chg_now;
    reg [7:0] _10230;
    reg [5:0] _10212;
    wire [5:0] _10208;
    wire [5:0] _10205;
    reg [5:0] _10198;
    wire [5:0] _10191;
    wire [5:0] _10192;
    wire [5:0] _458;
    reg [5:0] _10195;
    wire [5:0] _10199;
    wire [5:0] _459;
    wire [1:0] f_policy;
    wire _10202;
    wire [5:0] _10203;
    wire [5:0] _10204;
    wire [5:0] _10206;
    wire _10200;
    wire [5:0] _10207;
    wire [5:0] _10209;
    wire [5:0] _460;
    reg [5:0] _3476;
    wire [5:0] _10213;
    wire [5:0] _461;
    wire [99:0] _1281;
    wire [5:0] _1282;
    wire [5:0] _2011;
    wire [99:0] _1269;
    wire [5:0] _1270;
    wire [5:0] _1741;
    wire [5:0] _1528;
    wire [5:0] _1315;
    reg [5:0] _6633;
    wire _6634;
    wire _6635;
    wire [7:0] _10219;
    wire [7:0] _10217;
    wire [7:0] _10220;
    wire _10215;
    wire [7:0] _10221;
    wire _10214;
    wire [7:0] _10222;
    wire [7:0] _10224;
    wire [7:0] _462;
    reg [7:0] _10227;
    wire [7:0] _10231;
    wire [7:0] f_changed;
    wire [7:0] _623;
    wire [7:0] f_changed_all;
    wire [7:0] _1331;
    wire _1333;
    wire _1334;
    wire [7:0] f_chgmask1;
    wire _1330;
    wire _1335;
    wire [7:0] _1324;
    wire [7:0] _1322;
    wire [7:0] _465;
    reg [7:0] _552;
    reg [7:0] f_pins_s;
    wire [7:0] _1323;
    wire [7:0] _1325;
    wire _1327;
    wire [99:0] _1260;
    wire [5:0] _1261;
    wire _1263;
    wire f_valid1;
    wire _1328;
    wire _1336;
    wire _1458;
    wire _1468;
    wire _1513;
    wire _1514;
    wire _1518;
    wire _1519;
    wire f_fire1;
    wire [1:0] _1752;
    wire [1:0] f_winner;
    reg [2:0] _9947;
    wire [2:0] f_a_rst;
    wire _10232;
    wire _3971;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _10233;
    wire [15:0] _10249;
    wire [15:0] _10251;
    wire [15:0] _466;
    reg [15:0] _10254;
    wire [15:0] _10258;
    wire [15:0] f_clk0;
    reg [15:0] _3524;
    wire [15:0] _3523;
    wire _3525;
    wire [1:0] _3518;
    wire _3520;
    wire _3521;
    wire _3516;
    wire _3514;
    wire _3515;
    wire _3517;
    wire _3522;
    wire _3526;
    wire _3528;
    wire _3555;
    wire f_viol_now;
    wire [2:0] _10267;
    wire [2:0] _10270;
    wire _10260;
    wire [2:0] _10271;
    wire _10259;
    wire [2:0] _10274;
    wire [2:0] _10276;
    wire [2:0] _468;
    reg [2:0] _10279;
    wire [2:0] _10283;
    wire [2:0] f_beat;
    wire _646;
    wire _643;
    wire _644;
    wire f_late;
    wire [127:0] _10289;
    wire _10285;
    wire [127:0] _10290;
    wire _10284;
    wire [127:0] _10292;
    wire [127:0] _470;
    reg [127:0] _3492;
    wire [127:0] _10296;
    wire [127:0] _471;
    wire [511:0] f_rec;
    wire [99:0] _603;
    wire [5:0] _604;
    wire _606;
    wire f_valid0;
    wire _614;
    wire _634;
    wire _1004;
    wire _1187;
    wire _1246;
    wire _1247;
    wire _1253;
    wire _1306;
    wire f_fire0;
    wire _1855;
    wire _1856;
    wire _2018;
    wire _10297;
    wire f_in_eval;
    wire _10298;
    wire _10299;
    wire _10306;
    wire _472;
    reg _3965;
    wire _3966;
    wire _3968;
    reg _3960;
    wire _3961;
    wire _10309;
    wire _10308;
    wire _10310;
    wire _10311;
    wire _473;
    reg _3957;
    wire _3962;
    wire f_stop_me;
    wire [1:0] _10647;
    wire _3949;
    reg _3952;
    wire _3953;
    wire _3943;
    reg _3946;
    wire _10313;
    wire [7:0] _10314;
    wire [7:0] _10315;
    wire [7:0] _474;
    reg [7:0] _2021;
    wire _2022;
    wire [7:0] _10325;
    wire [7:0] _10326;
    wire [3:0] _10321;
    wire _10323;
    wire _10318;
    wire _10319;
    wire _10316;
    wire _10317;
    wire _10320;
    wire _10324;
    wire [7:0] _10327;
    wire [7:0] _475;
    reg [7:0] _582;
    wire _3939;
    wire _3940;
    wire _3941;
    wire [7:0] _3931;
    wire [7:0] _3930;
    wire [7:0] _3932;
    wire _3933;
    wire _3934;
    wire _10328;
    wire [6:0] _10336;
    wire [6:0] _476;
    reg [6:0] _2032;
    wire _3927;
    wire _3928;
    wire [5:0] _10340;
    wire [15:0] _10337;
    wire _10338;
    wire _10339;
    wire [5:0] _10341;
    wire [5:0] _477;
    reg [5:0] _3923;
    wire [6:0] _3924;
    wire _3925;
    wire [6:0] _2038;
    wire _10346;
    wire _10344;
    wire _10347;
    wire [6:0] _10349;
    wire _10342;
    wire [6:0] _10350;
    wire [6:0] _478;
    reg [6:0] _2040;
    wire [5:0] _10354;
    wire [15:0] _10351;
    wire _10352;
    wire _10353;
    wire [5:0] _10355;
    wire [5:0] _479;
    reg [5:0] _3918;
    wire [6:0] _3919;
    wire _3920;
    wire _3926;
    wire _3929;
    wire _3935;
    wire _3915;
    wire _3936;
    wire [7:0] _3911;
    wire _3912;
    wire _3913;
    wire [5:0] _10358;
    wire [3:0] _10356;
    wire _10357;
    wire [5:0] _10359;
    wire [5:0] _10360;
    wire [5:0] _480;
    reg [5:0] _3907;
    wire [6:0] _3908;
    wire _3909;
    wire _10365;
    wire [6:0] _10333;
    wire _10332;
    wire [6:0] _10335;
    wire _10363;
    wire _10366;
    wire [6:0] _10368;
    wire _10361;
    wire [6:0] _10369;
    wire [6:0] _481;
    reg [6:0] _2037;
    wire [5:0] _10371;
    wire _10370;
    wire [5:0] _10372;
    wire [5:0] _10373;
    wire [5:0] _482;
    reg [5:0] _3902;
    wire gnd;
    wire [6:0] _3903;
    wire _3904;
    wire _3910;
    wire _3914;
    wire _3937;
    wire [7:0] _10380;
    wire [7:0] _10381;
    wire [7:0] _483;
    reg [7:0] _10376;
    wire [7:0] _10388;
    wire [7:0] _10389;
    wire [7:0] _484;
    reg [7:0] _10384;
    wire [7:0] _10396;
    wire [7:0] _10397;
    wire [7:0] _485;
    reg [7:0] _10392;
    wire [7:0] _10404;
    wire [7:0] _10405;
    wire [7:0] _486;
    reg [7:0] _10400;
    wire [31:0] _10610;
    wire [31:0] _10608;
    wire [31:0] _10520;
    wire [30:0] _10518;
    wire [31:0] _10519;
    wire [31:0] _10521;
    wire [30:0] _10515;
    wire [31:0] _10516;
    wire [30:0] _10508;
    wire [31:0] _10509;
    wire [31:0] _10511;
    wire [30:0] _10505;
    wire [31:0] _10506;
    wire [30:0] _10498;
    wire [31:0] _10499;
    wire [31:0] _10501;
    wire [30:0] _10495;
    wire [31:0] _10496;
    wire [30:0] _10488;
    wire [31:0] _10489;
    wire [31:0] _10491;
    wire [30:0] _10485;
    wire [31:0] _10486;
    wire [30:0] _10478;
    wire [31:0] _10479;
    wire [31:0] _10481;
    wire [30:0] _10475;
    wire [31:0] _10476;
    wire [30:0] _10468;
    wire [31:0] _10469;
    wire [31:0] _10471;
    wire [30:0] _10465;
    wire [31:0] _10466;
    wire [30:0] _10458;
    wire [31:0] _10459;
    wire [31:0] _10461;
    wire [30:0] _10455;
    wire [31:0] _10456;
    wire [30:0] _10448;
    wire [31:0] _10449;
    wire [31:0] _10451;
    wire [30:0] _10445;
    wire [31:0] _10446;
    wire [7:0] _10439;
    wire [7:0] _10438;
    wire [7:0] _10437;
    wire [7:0] _10436;
    wire [7:0] _10435;
    wire [7:0] _10434;
    wire [7:0] _10433;
    wire [7:0] _10432;
    wire [7:0] _10431;
    wire [7:0] _10430;
    wire [7:0] _10429;
    wire [7:0] _10428;
    wire [7:0] _10427;
    wire [7:0] _10426;
    wire [7:0] _10425;
    wire [127:0] _488;
    wire [7:0] _10424;
    wire [3:0] _10421;
    wire [3:0] _10423;
    reg [7:0] _10440;
    wire [31:0] _10441;
    wire _10418;
    wire _10419;
    wire [31:0] _10523;
    wire [31:0] _10416;
    wire [31:0] _10524;
    wire [31:0] _489;
    reg [31:0] _10414;
    wire [31:0] _10442;
    wire _10443;
    wire [31:0] _10452;
    wire _10453;
    wire [31:0] _10462;
    wire _10463;
    wire [31:0] _10472;
    wire _10473;
    wire [31:0] _10482;
    wire _10483;
    wire [31:0] _10492;
    wire _10493;
    wire [31:0] _10502;
    wire _10503;
    wire [31:0] _10512;
    wire _10513;
    wire [31:0] _10522;
    wire [31:0] _10609;
    wire f_sw_match;
    wire _10612;
    wire _10614;
    wire _2207;
    wire _2206;
    wire f_store_we;
    wire _10602;
    wire _10603;
    wire _10605;
    wire _10607;
    wire [7:0] _2281;
    wire _10546;
    wire [7:0] _10537;
    wire [7:0] _10538;
    wire [7:0] _10539;
    wire [7:0] _10540;
    wire [7:0] _10541;
    wire [7:0] _490;
    reg [7:0] _10331;
    wire _10544;
    wire _10547;
    wire [7:0] _10549;
    wire _10542;
    wire [7:0] _10550;
    wire [7:0] _491;
    reg [7:0] _2283;
    wire [12:0] _2285;
    wire [12:0] _10553;
    wire [12:0] _10554;
    wire [12:0] _10552;
    wire [12:0] _10555;
    wire [12:0] _492;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _10598;
    wire [15:0] _10525;
    wire _10526;
    wire _10527;
    wire _10558;
    wire _493;
    reg _6032;
    wire [15:0] _10528;
    wire _10529;
    wire _10530;
    wire _10561;
    wire _494;
    reg _6028;
    wire [15:0] _10531;
    wire _10532;
    wire _10533;
    wire _10564;
    wire _495;
    reg _6024;
    wire _8165;
    wire _8166;
    wire _8167;
    wire [3:0] _10534;
    wire _10536;
    wire _10567;
    wire _10568;
    wire _496;
    reg _6020;
    wire _8164;
    wire f_spec_we;
    wire [3:0] _10377;
    wire _10379;
    wire _10571;
    wire [3:0] _10385;
    wire _10387;
    wire _10573;
    wire [3:0] _10393;
    wire _10395;
    wire _10575;
    wire [3:0] _10401;
    wire _10403;
    wire _10577;
    wire _5895;
    wire _5892;
    wire _5893;
    wire _5894;
    wire _5896;
    wire _10578;
    wire _497;
    reg _10592;
    wire _2473;
    wire _2474;
    wire _10581;
    wire _498;
    reg _2205;
    wire _10589;
    wire _10593;
    wire _10594;
    wire _10595;
    wire _10600;
    wire _10410;
    wire _10584;
    wire _10583;
    wire _10585;
    wire _10586;
    wire _499;
    reg _10408;
    wire _10409;
    wire _10411;
    wire _10588;
    wire _10601;
    wire _500;
    reg f_sweeping;
    wire _10615;
    wire _501;
    reg f_image_valid;
    wire _10618;
    wire [3:0] _5757;
    wire _10617;
    wire _10619;
    wire _5753;
    wire _5754;
    wire _5750;
    wire _5751;
    wire _4735;
    wire _5752;
    wire _5755;
    wire _10620;
    wire _502;
    reg _3895;
    wire _3899;
    wire _3938;
    wire _3942;
    wire _3947;
    wire _10621;
    wire _10622;
    wire _503;
    reg _1024;
    wire f_slot;
    wire _3892;
    wire _3948;
    wire f_start_ok;
    wire [1:0] _10649;
    wire [1:0] _504;
    reg [1:0] _538;
    wire _534;
    wire [1:0] _10653;
    wire [1:0] _505;
    wire _530;
    wire _542;
    wire _10654;
    wire _506;
    wire _10658;
    wire _10656;
    wire _4730;
    wire _2084;
    wire _2079;
    wire _2085;
    wire _4731;
    wire _10657;
    wire _10659;
    wire [6:0] _10663;
    wire [6:0] _507;
    reg [6:0] _533;
    wire [2:0] _10736;
    wire [7:0] _10739;
    wire [2:0] _10735;
    reg [7:0] _10754;
    wire [12:0] _10732;
    wire [12:0] _10731;
    wire _10733;
    wire [7:0] _10755;
    wire [15:0] _10729;
    wire _10730;
    wire [7:0] _10758;
    wire _10728;
    wire [7:0] _10763;
    wire _10726;
    wire [7:0] _10764;
    wire [13:0] _10723;
    wire [13:0] _10722;
    wire _10724;
    wire [7:0] _10771;
    wire [12:0] _10682;
    wire [15:0] _10684;
    wire [15:0] _10681;
    wire [2:0] _10676;
    wire _10678;
    wire _10675;
    wire _10679;
    wire [15:0] _10685;
    wire [7:0] _10671;
    wire [15:0] _10672;
    wire [7:0] _10668;
    wire [15:0] _10669;
    wire _10667;
    wire [15:0] _10670;
    wire _10665;
    wire [15:0] _10673;
    wire [15:0] _10686;
    wire [15:0] _10687;
    wire [15:0] _508;
    reg [15:0] _2185;
    wire [9:0] _4732;
    wire _4734;
    wire [7:0] _10860;
    wire [2:0] _2086;
    reg [7:0] _10884;
    wire _510;
    reg _2098;
    reg _2101;
    wire [6:0] _10688;
    wire [6:0] _10689;
    wire [6:0] _511;
    reg [6:0] _2095;
    wire [7:0] _2102;
    wire _10695;
    wire [7:0] _10696;
    wire [7:0] _10697;
    wire [7:0] _10699;
    wire [7:0] _512;
    reg [7:0] _2082;
    wire _2083;
    wire [1:0] _10704;
    wire _10701;
    wire _10702;
    wire [1:0] _10705;
    wire _2072;
    wire _2073;
    wire [1:0] _10706;
    wire [1:0] _10708;
    wire [1:0] _513;
    reg [1:0] _2076;
    wire _2078;
    wire _10720;
    wire [7:0] _10885;
    wire [6:0] _10717;
    wire [7:0] _10719;
    wire [2:0] _10710;
    wire _2066;
    wire _2062;
    wire _2067;
    wire [2:0] _10711;
    wire [2:0] _10713;
    wire [2:0] _514;
    reg [2:0] _2070;
    wire _6004;
    wire [7:0] _10886;
    reg _2065;
    wire _516;
    reg _2058;
    reg _2061;
    wire _5997;
    wire _5998;
    wire _5999;
    wire [7:0] _10887;
    wire _10692;
    reg _10691;
    wire _10693;
    wire [7:0] _10891;
    wire [7:0] _517;
    reg [7:0] _10716;
    wire _10892;
    wire vdd;
    wire _519;
    wire _521;
    wire _523;
    reg _2052;
    reg _2054;
    wire _2055;
    wire _10893;
    assign _587 = 24'b000000000000000000000000;
    assign _590 = f_tr_first ? _587 : f_tr_gap;
    assign _591 = _585 ? _590 : _588;
    assign _1 = _591;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _588 <= _587;
        else
            _588 <= _1;
    end
    assign _2151 = { _588,
                     _558 };
    assign _2145 = _45[11:0];
    assign _2142 = _2135 < _2132;
    assign _2143 = f_s2_two & _2142;
    assign _2144 = _2143 ? _2132 : _2135;
    assign _2146 = _2144 < _2145;
    assign _2147 = _2146 ? _2145 : _2144;
    assign _2148 = _2128 ? _2144 : _2147;
    assign _2134 = 12'b000000000000;
    assign _1848 = 12'b111111111111;
    assign _1845 = _1843[11:0];
    assign _1842 = 13'b0000000000000;
    assign _1839 = 10'b0000000000;
    assign _1840 = { _1839,
                     _1836 };
    assign _1841 = _1832 - _1840;
    assign _1835 = 3'b000;
    assign _1810 = f_wt_d[2:0];
    assign _1811 = _599 ? _1810 : _1806;
    assign _2 = _1811;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1836 <= _1835;
        else
            _1836 <= _2;
    end
    assign _1837 = { _1839,
                     _1836 };
    assign _1820 = f_wt_d[16:4];
    assign _1818 = 13'b1111111111111;
    assign _1817 = _1815[12:0];
    assign _1812 = 16'b0001111111111111;
    assign _1816 = _1812 < _1815;
    assign _1819 = _1816 ? _1818 : _1817;
    assign _1821 = _599 ? _1820 : _1819;
    assign _3 = _1821;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1832 <= _1842;
        else
            _1832 <= _3;
    end
    assign _1838 = _1832 < _1837;
    assign _1843 = _1838 ? _1842 : _1841;
    assign _1829 = 13'b0111111111111;
    assign _1844 = _1829 < _1843;
    assign _1847 = _1844 ? _1848 : _1845;
    assign _1827 = 1'b0;
    assign _1824 = f_wt_d[3:3];
    assign _1822 = 16'b1111111111111111;
    assign _1823 = _1815 == _1822;
    assign _1825 = _599 ? _1824 : _1823;
    assign _4 = _1825;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1828 <= _1827;
        else
            _1828 <= _4;
    end
    assign _1849 = _1828 ? _1848 : _1847;
    assign _5 = _1849;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2135 <= _2134;
        else
            _2135 <= _5;
    end
    assign _1852 = _1815[11:0];
    assign _1850 = 16'b0000111111111111;
    assign _1851 = _1850 < _1815;
    assign _1854 = _1851 ? _1848 : _1852;
    assign _6 = _1854;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2132 <= _2134;
        else
            _2132 <= _6;
    end
    assign _2136 = _2132 < _2135;
    assign _2137 = f_s2_two & _2136;
    assign _2138 = _2137 ? _2132 : _2135;
    assign _2129 = _45[23:12];
    assign _2139 = _2129 < _2138;
    assign _2140 = _2139 ? _2129 : _2138;
    assign _2127 = 8'b00000000;
    assign _2128 = _2112 == _2127;
    assign _2141 = _2128 ? _2138 : _2140;
    assign _2125 = 8'b11111111;
    assign _2124 = _2122[7:0];
    assign _2119 = 2'b10;
    assign _2118 = 2'b01;
    assign _7 = _2050;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_s2_two <= _1827;
        else
            f_s2_two <= _7;
    end
    assign _2120 = f_s2_two ? _2119 : _2118;
    assign _2114 = 7'b0000000;
    assign _2121 = { _2114,
                     _2120 };
    assign _2112 = _45[31:24];
    assign _2113 = { gnd,
                     _2112 };
    assign _2122 = _2113 + _2121;
    assign _2123 = _2122[8:8];
    assign _2126 = _2123 ? _2125 : _2124;
    assign _2149 = { _2126,
                     _2141,
                     _2148 };
    assign _2091 = 32'b00000000000000000000000000000000;
    assign _2103 = _2092[31:8];
    assign _2104 = { _2102,
                     _2103 };
    assign _2105 = _2089 ? _2104 : _2092;
    assign _8 = _2105;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2092 <= _2091;
        else
            _2092 <= _8;
    end
    assign _2150 = f_s2_v ? _2149 : _2092;
    assign _2152 = f_tw_v ? _2151 : _2150;
    assign _2170 = f_s2_v | f_host_cov_we;
    assign _2171 = _2170 | f_tw_v;
    assign _2175 = ~ f_tw_v;
    assign _2168 = ~ f_sweeping;
    assign _2163 = ~ f_tw_v;
    assign _2161 = ~ f_wt_v;
    assign _2159 = ~ f_s1_v;
    assign _2157 = ~ f_s2_v;
    assign _2156 = _2155 & _542;
    assign _2158 = _2156 & _2157;
    assign _2160 = _2158 & _2159;
    assign _2162 = _2160 & _2161;
    assign _2164 = _2162 & _2163;
    assign f_host_cov_we = _2164 & _2168;
    assign _2173 = ~ f_host_cov_we;
    assign _2172 = ~ f_s2_v;
    assign _2174 = _2172 & _2173;
    assign _2176 = _2174 & _2175;
    assign _12 = _2179;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2201 <= _2127;
        else
            _2201 <= _12;
    end
    assign _13 = f_s1_addr;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_s2_addr <= _2127;
        else
            f_s2_addr <= _13;
    end
    assign _2189 = _2185[9:2];
    assign _2190 = _2188 ? _2189 : _2182;
    assign _2191 = _2089 ? _2190 : _2182;
    assign _14 = _2191;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2182 <= _2127;
        else
            _2182 <= _14;
    end
    assign _2192 = _2185[9:2];
    assign _2193 = _2155 ? _2182 : _2192;
    assign _2194 = f_s1_v ? f_s1_addr : _2193;
    assign _2198 = f_s2_v ? f_s2_addr : _2194;
    assign _2202 = f_tw_v ? _2201 : _2198;
    assign _2470 = _2462 & _2460;
    assign _2469 = _2462 & _2458;
    assign _2468 = _2462 & _2456;
    assign _2467 = _2462 & _2454;
    assign _2466 = _2462 & _2451;
    assign _2465 = _2462 & _2448;
    assign _2464 = _2462 & _2444;
    assign _2462 = ~ _2435;
    assign _2463 = _2462 & _2440;
    assign _2460 = _2453 & _2450;
    assign _2461 = _2435 & _2460;
    assign _2458 = _2453 & _2447;
    assign _2459 = _2435 & _2458;
    assign _2456 = _2453 & _2443;
    assign _2457 = _2435 & _2456;
    assign _2453 = ~ _2436;
    assign _2454 = _2453 & _2439;
    assign _2455 = _2435 & _2454;
    assign _2450 = _2446 & _2442;
    assign _2451 = _2436 & _2450;
    assign _2452 = _2435 & _2451;
    assign _2446 = ~ _2437;
    assign _2447 = _2446 & _2438;
    assign _2448 = _2436 & _2447;
    assign _2449 = _2435 & _2448;
    assign _2442 = ~ _2438;
    assign _2443 = _2437 & _2442;
    assign _2444 = _2436 & _2443;
    assign _2445 = _2435 & _2444;
    assign _2438 = _2434[0:0];
    assign _2437 = _2434[1:1];
    assign _2439 = _2437 & _2438;
    assign _2436 = _2434[2:2];
    assign _2440 = _2436 & _2439;
    assign _2433 = _2432[3:0];
    assign _2429 = _2428[3:0];
    assign _2434 = f_store_we ? _2433 : _2429;
    assign _2435 = _2434[3:3];
    assign _2441 = _2435 & _2440;
    assign _2471 = { _2441,
                     _2445,
                     _2449,
                     _2452,
                     _2455,
                     _2457,
                     _2459,
                     _2461,
                     _2463,
                     _2464,
                     _2465,
                     _2466,
                     _2467,
                     _2468,
                     _2469,
                     _2470 };
    assign _2478 = _2474 ? _2102 : _2477;
    assign _17 = _2478;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2477 <= _2127;
        else
            _2477 <= _17;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2841 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2841;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wd0 <= _2127;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte;
    assign _3198 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _3198;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wd1 <= _2127;
        else
            f_pkt_wd1 <= _21;
    end
    assign _3241 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _3241;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_w <= _2127;
        else
            f_tb_w <= _22;
    end
    assign _3248 = _3244 ? _2102 : _3247;
    assign _23 = _3248;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3247 <= _2127;
        else
            _3247 <= _23;
    end
    assign _3270 = _3266 ? _3247 : _3269;
    assign _24 = _3270;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3269 <= _2127;
        else
            _3269 <= _24;
    end
    assign _3271 = f_tb_wv ? f_tb_w : _3269;
    assign _3272 = f_pkt_g1 ? f_pkt_wd1 : _3271;
    assign _3273 = f_pkt_g0 ? f_pkt_wd0 : _3272;
    assign _3274 = f_store_we ? _2477 : _3273;
    assign _3275 = { _3274,
                     _3274 };
    assign _3276 = { _3275,
                     _3275 };
    assign _3277 = { _3276,
                     _3276 };
    assign _3278 = { _3277,
                     _3277 };
    assign _3296 = f_store_we | _3295;
    assign _3294 = f_pkt_gh & _3293;
    assign _3280 = f_pkt_g1 & _2361;
    assign _3279 = f_pkt_g0 & _2294;
    assign _3281 = _3279 | _3280;
    assign _3282 = _3281 | f_tb_wr;
    assign _3295 = _3282 | _3294;
    assign _3304 = ~ _3295;
    assign _3298 = f_pkt_g0 | f_pkt_g1;
    assign _3302 = _3298 | f_tb_rd;
    assign _3303 = _3302 | f_pkt_gh;
    assign _3305 = _3303 & _3304;
    assign _3297 = f_fetch_rd | f_sweeping;
    assign _3306 = _3297 | _3305;
    assign _3319 = f_beat[0:0];
    assign _3317 = f_beat[1:1];
    assign _3318 = _3317 ? _2042 : _2034;
    assign _3320 = { _3318,
                     _3319 };
    assign _3315 = f_sw_cnt[11:4];
    assign _3307 = _2185[11:0];
    assign _3308 = _2474 ? _3307 : _2432;
    assign _28 = _3308;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2432 <= _2134;
        else
            _2432 <= _28;
    end
    assign _3310 = _2432[11:4];
    assign _3309 = _2428[11:4];
    assign _3311 = f_store_we ? _3310 : _3309;
    assign _3316 = f_sweeping ? _3315 : _3311;
    assign _3321 = f_fetch_rd ? _3320 : _3316;
    assign _3468 = _3335 & _3467;
    assign _3469 = ~ _3468;
    assign _3470 = f_poe & _3469;
    assign _3471 = ~ _3335;
    assign _3472 = _3467 & _3471;
    assign _3550 = { _3543,
                     _3546,
                     _3549 };
    assign _3513 = { _3486,
                     _3508,
                     _3512,
                     _188 };
    assign _3479 = _3477[5:4];
    assign _3483 = { _3479,
                     _3482 };
    assign _3478 = _3477[3:0];
    assign _3473 = _2021[5:4];
    always @* begin
        case (_3473)
        0:
            _3551 = _3478;
        1:
            _3551 = _3483;
        2:
            _3551 = _3513;
        default:
            _3551 = _3550;
        endcase
    end
    assign _10889 = ~ _161;
    assign _10888 = ~ _162;
    assign _10890 = { _172,
                      _171,
                      _170,
                      _163,
                      _10888,
                      _10889,
                      _160,
                      _159 };
    assign _3617 = _3593 ? _3616 : _3596;
    assign _36 = _3617;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3596 <= _2127;
        else
            _3596 <= _36;
    end
    assign _37 = _3596;
    assign _10883 = _8139 ? _2127 : _37;
    assign _3832 = 5'b11111;
    assign _3833 = _38 == _3832;
    assign _3834 = _3621 & _3833;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3835 <= _2127;
        else
            if (_3834)
                _3835 <= _316;
    end
    assign _3826 = 5'b11110;
    assign _3827 = _38 == _3826;
    assign _3828 = _3621 & _3827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3829 <= _2127;
        else
            if (_3828)
                _3829 <= _316;
    end
    assign _3820 = 5'b11101;
    assign _3821 = _38 == _3820;
    assign _3822 = _3621 & _3821;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3823 <= _2127;
        else
            if (_3822)
                _3823 <= _316;
    end
    assign _3814 = 5'b11100;
    assign _3815 = _38 == _3814;
    assign _3816 = _3621 & _3815;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3817 <= _2127;
        else
            if (_3816)
                _3817 <= _316;
    end
    assign _3808 = 5'b11011;
    assign _3809 = _38 == _3808;
    assign _3810 = _3621 & _3809;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3811 <= _2127;
        else
            if (_3810)
                _3811 <= _316;
    end
    assign _3802 = 5'b11010;
    assign _3803 = _38 == _3802;
    assign _3804 = _3621 & _3803;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3805 <= _2127;
        else
            if (_3804)
                _3805 <= _316;
    end
    assign _3796 = 5'b11001;
    assign _3797 = _38 == _3796;
    assign _3798 = _3621 & _3797;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3799 <= _2127;
        else
            if (_3798)
                _3799 <= _316;
    end
    assign _3790 = 5'b11000;
    assign _3791 = _38 == _3790;
    assign _3792 = _3621 & _3791;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3793 <= _2127;
        else
            if (_3792)
                _3793 <= _316;
    end
    assign _3784 = 5'b10111;
    assign _3785 = _38 == _3784;
    assign _3786 = _3621 & _3785;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3787 <= _2127;
        else
            if (_3786)
                _3787 <= _316;
    end
    assign _3778 = 5'b10110;
    assign _3779 = _38 == _3778;
    assign _3780 = _3621 & _3779;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3781 <= _2127;
        else
            if (_3780)
                _3781 <= _316;
    end
    assign _3772 = 5'b10101;
    assign _3773 = _38 == _3772;
    assign _3774 = _3621 & _3773;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3775 <= _2127;
        else
            if (_3774)
                _3775 <= _316;
    end
    assign _3766 = 5'b10100;
    assign _3767 = _38 == _3766;
    assign _3768 = _3621 & _3767;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3769 <= _2127;
        else
            if (_3768)
                _3769 <= _316;
    end
    assign _3760 = 5'b10011;
    assign _3761 = _38 == _3760;
    assign _3762 = _3621 & _3761;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3763 <= _2127;
        else
            if (_3762)
                _3763 <= _316;
    end
    assign _3754 = 5'b10010;
    assign _3755 = _38 == _3754;
    assign _3756 = _3621 & _3755;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3757 <= _2127;
        else
            if (_3756)
                _3757 <= _316;
    end
    assign _3748 = 5'b10001;
    assign _3749 = _38 == _3748;
    assign _3750 = _3621 & _3749;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3751 <= _2127;
        else
            if (_3750)
                _3751 <= _316;
    end
    assign _3742 = 5'b10000;
    assign _3743 = _38 == _3742;
    assign _3744 = _3621 & _3743;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3745 <= _2127;
        else
            if (_3744)
                _3745 <= _316;
    end
    assign _3736 = 5'b01111;
    assign _3737 = _38 == _3736;
    assign _3738 = _3621 & _3737;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3739 <= _2127;
        else
            if (_3738)
                _3739 <= _316;
    end
    assign _3730 = 5'b01110;
    assign _3731 = _38 == _3730;
    assign _3732 = _3621 & _3731;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3733 <= _2127;
        else
            if (_3732)
                _3733 <= _316;
    end
    assign _3724 = 5'b01101;
    assign _3725 = _38 == _3724;
    assign _3726 = _3621 & _3725;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3727 <= _2127;
        else
            if (_3726)
                _3727 <= _316;
    end
    assign _3718 = 5'b01100;
    assign _3719 = _38 == _3718;
    assign _3720 = _3621 & _3719;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3721 <= _2127;
        else
            if (_3720)
                _3721 <= _316;
    end
    assign _3712 = 5'b01011;
    assign _3713 = _38 == _3712;
    assign _3714 = _3621 & _3713;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3715 <= _2127;
        else
            if (_3714)
                _3715 <= _316;
    end
    assign _3706 = 5'b01010;
    assign _3707 = _38 == _3706;
    assign _3708 = _3621 & _3707;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3709 <= _2127;
        else
            if (_3708)
                _3709 <= _316;
    end
    assign _3700 = 5'b01001;
    assign _3701 = _38 == _3700;
    assign _3702 = _3621 & _3701;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3703 <= _2127;
        else
            if (_3702)
                _3703 <= _316;
    end
    assign _3694 = 5'b01000;
    assign _3695 = _38 == _3694;
    assign _3696 = _3621 & _3695;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3697 <= _2127;
        else
            if (_3696)
                _3697 <= _316;
    end
    assign _3688 = 5'b00111;
    assign _3689 = _38 == _3688;
    assign _3690 = _3621 & _3689;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3691 <= _2127;
        else
            if (_3690)
                _3691 <= _316;
    end
    assign _3682 = 5'b00110;
    assign _3683 = _38 == _3682;
    assign _3684 = _3621 & _3683;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3685 <= _2127;
        else
            if (_3684)
                _3685 <= _316;
    end
    assign _3676 = 5'b00101;
    assign _3677 = _38 == _3676;
    assign _3678 = _3621 & _3677;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3679 <= _2127;
        else
            if (_3678)
                _3679 <= _316;
    end
    assign _3670 = 5'b00100;
    assign _3671 = _38 == _3670;
    assign _3672 = _3621 & _3671;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3673 <= _2127;
        else
            if (_3672)
                _3673 <= _316;
    end
    assign _3664 = 5'b00011;
    assign _3665 = _38 == _3664;
    assign _3666 = _3621 & _3665;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3667 <= _2127;
        else
            if (_3666)
                _3667 <= _316;
    end
    assign _3658 = 5'b00010;
    assign _3659 = _38 == _3658;
    assign _3660 = _3621 & _3659;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3661 <= _2127;
        else
            if (_3660)
                _3661 <= _316;
    end
    assign _3652 = 5'b00001;
    assign _3653 = _38 == _3652;
    assign _3654 = _3621 & _3653;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3655 <= _2127;
        else
            if (_3654)
                _3655 <= _316;
    end
    assign _3646 = 5'b00000;
    assign _3628 = f_rx_rc[4:0];
    assign _3629 = _3627 + _3628;
    assign _3623 = _38 + _3652;
    assign _3624 = _3621 ? _3623 : _38;
    assign _3630 = _313 ? _3629 : _3624;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3633 <= _3646;
        else
            _3633 <= _3630;
    end
    assign _38 = _3633;
    assign _3647 = _38 == _3646;
    assign _3648 = _3621 & _3647;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3649 <= _2127;
        else
            if (_3648)
                _3649 <= _316;
    end
    assign _3642 = _3627 + _3652;
    assign _3643 = _3640 ? _3642 : _3627;
    assign _39 = _3643;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3627 <= _3646;
        else
            _3627 <= _39;
    end
    always @* begin
        case (_3627)
        0:
            _3836 = _3649;
        1:
            _3836 = _3655;
        2:
            _3836 = _3661;
        3:
            _3836 = _3667;
        4:
            _3836 = _3673;
        5:
            _3836 = _3679;
        6:
            _3836 = _3685;
        7:
            _3836 = _3691;
        8:
            _3836 = _3697;
        9:
            _3836 = _3703;
        10:
            _3836 = _3709;
        11:
            _3836 = _3715;
        12:
            _3836 = _3721;
        13:
            _3836 = _3727;
        14:
            _3836 = _3733;
        15:
            _3836 = _3739;
        16:
            _3836 = _3745;
        17:
            _3836 = _3751;
        18:
            _3836 = _3757;
        19:
            _3836 = _3763;
        20:
            _3836 = _3769;
        21:
            _3836 = _3775;
        22:
            _3836 = _3781;
        23:
            _3836 = _3787;
        24:
            _3836 = _3793;
        25:
            _3836 = _3799;
        26:
            _3836 = _3805;
        27:
            _3836 = _3811;
        28:
            _3836 = _3817;
        29:
            _3836 = _3823;
        30:
            _3836 = _3829;
        default:
            _3836 = _3835;
        endcase
    end
    assign _40 = _3836;
    assign _10880 = _162 ? _2127 : _40;
    assign _10874 = _43[47:40];
    assign _10873 = _43[39:32];
    assign _10872 = _43[31:24];
    assign _10871 = _43[23:16];
    assign _10870 = _43[15:8];
    assign _3878 = 2'b11;
    assign _3879 = _3843 == _3878;
    assign _3880 = _3840 & _3879;
    assign _3877 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3881 <= _3877;
        else
            if (_3880)
                _3881 <= _97;
    end
    assign _3873 = _3843 == _2119;
    assign _3874 = _3840 & _3873;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3875 <= _3877;
        else
            if (_3874)
                _3875 <= _97;
    end
    assign _3867 = _3843 == _2118;
    assign _3868 = _3840 & _3867;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3869 <= _3877;
        else
            if (_3868)
                _3869 <= _97;
    end
    assign _3860 = 2'b00;
    assign _3845 = _3843 + _2118;
    assign _3846 = _3840 ? _3845 : _3843;
    assign _41 = _3846;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3843 <= _3860;
        else
            _3843 <= _41;
    end
    assign _3861 = _3843 == _3860;
    assign _3862 = _3840 & _3861;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3863 <= _3877;
        else
            if (_3862)
                _3863 <= _97;
    end
    assign _3856 = _3854 + _2118;
    assign _3857 = _3851 ? _3856 : _3854;
    assign _42 = _3857;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3854 <= _3860;
        else
            _3854 <= _42;
    end
    always @* begin
        case (_3854)
        0:
            _3882 = _3863;
        1:
            _3882 = _3869;
        2:
            _3882 = _3875;
        default:
            _3882 = _3881;
        endcase
    end
    assign _43 = _3882;
    assign _10869 = _43[7:0];
    assign _10868 = _2185[2:0];
    always @* begin
        case (_10868)
        0:
            _10875 = _10869;
        1:
            _10875 = _10870;
        2:
            _10875 = _10871;
        3:
            _10875 = _10872;
        4:
            _10875 = _10873;
        default:
            _10875 = _10874;
        endcase
    end
    assign _10877 = _161 ? _2127 : _10875;
    assign _10866 = _46[31:24];
    assign _10865 = _46[23:16];
    assign _10864 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _3883 = ~ f_sweeping;
    assign _3884 = _542 & _3883;
    assign _3886 = _3884 ? _45 : _2091;
    assign _46 = _3886;
    assign _10863 = _46[7:0];
    assign _10862 = _2185[1:0];
    always @* begin
        case (_10862)
        0:
            _10867 = _10863;
        1:
            _10867 = _10864;
        2:
            _10867 = _10865;
        default:
            _10867 = _10866;
        endcase
    end
    assign _4745 = 4'b0000;
    assign _4782 = _48 == _2127;
    assign _4783 = ~ _4782;
    assign _4780 = _204 == _2118;
    assign _4784 = _4780 & _4783;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4774 <= _2127;
        else
            _4774 <= _3335;
    end
    assign _4765 = _3335 & _58;
    assign _4766 = ~ _4765;
    assign _3330 = ~ _3328;
    assign _3331 = _3330 & _47;
    assign _4405 = _4401 == _2119;
    assign _4401 = _4115[1:0];
    assign _4403 = _4401 == _2118;
    assign _4406 = _4403 | _4405;
    assign _4399 = _4395 == _2119;
    assign _4395 = _4115[3:2];
    assign _4397 = _4395 == _2118;
    assign _4400 = _4397 | _4399;
    assign _4393 = _4389 == _2119;
    assign _4389 = _4115[5:4];
    assign _4391 = _4389 == _2118;
    assign _4394 = _4391 | _4393;
    assign _4387 = _4383 == _2119;
    assign _4383 = _4115[7:6];
    assign _4385 = _4383 == _2118;
    assign _4388 = _4385 | _4387;
    assign _4381 = _4377 == _2119;
    assign _4377 = _4115[9:8];
    assign _4379 = _4377 == _2118;
    assign _4382 = _4379 | _4381;
    assign _4375 = _4371 == _2119;
    assign _4371 = _4115[11:10];
    assign _4373 = _4371 == _2118;
    assign _4376 = _4373 | _4375;
    assign _4369 = _4365 == _2119;
    assign _4365 = _4115[13:12];
    assign _4367 = _4365 == _2118;
    assign _4370 = _4367 | _4369;
    assign _4363 = _4359 == _2119;
    assign _4359 = _4115[15:14];
    assign _4361 = _4359 == _2118;
    assign _4364 = _4361 | _4363;
    assign _4407 = { _4364,
                     _4370,
                     _4376,
                     _4382,
                     _4388,
                     _4394,
                     _4400,
                     _4406 };
    assign _4355 = _4351 == _2119;
    assign _4351 = _4080[1:0];
    assign _4353 = _4351 == _2118;
    assign _4356 = _4353 | _4355;
    assign _4349 = _4345 == _2119;
    assign _4345 = _4080[3:2];
    assign _4347 = _4345 == _2118;
    assign _4350 = _4347 | _4349;
    assign _4343 = _4339 == _2119;
    assign _4339 = _4080[5:4];
    assign _4341 = _4339 == _2118;
    assign _4344 = _4341 | _4343;
    assign _4337 = _4333 == _2119;
    assign _4333 = _4080[7:6];
    assign _4335 = _4333 == _2118;
    assign _4338 = _4335 | _4337;
    assign _4331 = _4327 == _2119;
    assign _4327 = _4080[9:8];
    assign _4329 = _4327 == _2118;
    assign _4332 = _4329 | _4331;
    assign _4325 = _4321 == _2119;
    assign _4321 = _4080[11:10];
    assign _4323 = _4321 == _2118;
    assign _4326 = _4323 | _4325;
    assign _4319 = _4315 == _2119;
    assign _4315 = _4080[13:12];
    assign _4317 = _4315 == _2118;
    assign _4320 = _4317 | _4319;
    assign _4313 = _4309 == _2119;
    assign _4309 = _4080[15:14];
    assign _4311 = _4309 == _2118;
    assign _4314 = _4311 | _4313;
    assign _4357 = { _4314,
                     _4320,
                     _4326,
                     _4332,
                     _4338,
                     _4344,
                     _4350,
                     _4356 };
    assign _4306 = _4302 == _2119;
    assign _4302 = _4046[1:0];
    assign _4304 = _4302 == _2118;
    assign _4307 = _4304 | _4306;
    assign _4300 = _4296 == _2119;
    assign _4296 = _4046[3:2];
    assign _4298 = _4296 == _2118;
    assign _4301 = _4298 | _4300;
    assign _4294 = _4290 == _2119;
    assign _4290 = _4046[5:4];
    assign _4292 = _4290 == _2118;
    assign _4295 = _4292 | _4294;
    assign _4288 = _4284 == _2119;
    assign _4284 = _4046[7:6];
    assign _4286 = _4284 == _2118;
    assign _4289 = _4286 | _4288;
    assign _4282 = _4278 == _2119;
    assign _4278 = _4046[9:8];
    assign _4280 = _4278 == _2118;
    assign _4283 = _4280 | _4282;
    assign _4276 = _4272 == _2119;
    assign _4272 = _4046[11:10];
    assign _4274 = _4272 == _2118;
    assign _4277 = _4274 | _4276;
    assign _4270 = _4266 == _2119;
    assign _4266 = _4046[13:12];
    assign _4268 = _4266 == _2118;
    assign _4271 = _4268 | _4270;
    assign _4264 = _4260 == _2119;
    assign _4260 = _4046[15:14];
    assign _4262 = _4260 == _2118;
    assign _4265 = _4262 | _4264;
    assign _4308 = { _4265,
                     _4271,
                     _4277,
                     _4283,
                     _4289,
                     _4295,
                     _4301,
                     _4307 };
    assign _4257 = _4253 == _2119;
    assign _4253 = _4012[1:0];
    assign _4255 = _4253 == _2118;
    assign _4258 = _4255 | _4257;
    assign _4251 = _4247 == _2119;
    assign _4247 = _4012[3:2];
    assign _4249 = _4247 == _2118;
    assign _4252 = _4249 | _4251;
    assign _4245 = _4241 == _2119;
    assign _4241 = _4012[5:4];
    assign _4243 = _4241 == _2118;
    assign _4246 = _4243 | _4245;
    assign _4239 = _4235 == _2119;
    assign _4235 = _4012[7:6];
    assign _4237 = _4235 == _2118;
    assign _4240 = _4237 | _4239;
    assign _4233 = _4229 == _2119;
    assign _4229 = _4012[9:8];
    assign _4231 = _4229 == _2118;
    assign _4234 = _4231 | _4233;
    assign _4227 = _4223 == _2119;
    assign _4223 = _4012[11:10];
    assign _4225 = _4223 == _2118;
    assign _4228 = _4225 | _4227;
    assign _4221 = _4217 == _2119;
    assign _4217 = _4012[13:12];
    assign _4219 = _4217 == _2118;
    assign _4222 = _4219 | _4221;
    assign _4215 = _4211 == _2119;
    assign _4211 = _4012[15:14];
    assign _4213 = _4211 == _2118;
    assign _4216 = _4213 | _4215;
    assign _4259 = { _4216,
                     _4222,
                     _4228,
                     _4234,
                     _4240,
                     _4246,
                     _4252,
                     _4258 };
    assign _4208 = _4204 == _2119;
    assign _4204 = _3978[1:0];
    assign _4206 = _4204 == _2118;
    assign _4209 = _4206 | _4208;
    assign _4202 = _4198 == _2119;
    assign _4198 = _3978[3:2];
    assign _4200 = _4198 == _2118;
    assign _4203 = _4200 | _4202;
    assign _4196 = _4192 == _2119;
    assign _4192 = _3978[5:4];
    assign _4194 = _4192 == _2118;
    assign _4197 = _4194 | _4196;
    assign _4190 = _4186 == _2119;
    assign _4186 = _3978[7:6];
    assign _4188 = _4186 == _2118;
    assign _4191 = _4188 | _4190;
    assign _4184 = _4180 == _2119;
    assign _4180 = _3978[9:8];
    assign _4182 = _4180 == _2118;
    assign _4185 = _4182 | _4184;
    assign _4178 = _4174 == _2119;
    assign _4174 = _3978[11:10];
    assign _4176 = _4174 == _2118;
    assign _4179 = _4176 | _4178;
    assign _4172 = _4168 == _2119;
    assign _4168 = _3978[13:12];
    assign _4170 = _4168 == _2118;
    assign _4173 = _4170 | _4172;
    assign _4166 = _4162 == _2119;
    assign _4162 = _3978[15:14];
    assign _4164 = _4162 == _2118;
    assign _4167 = _4164 | _4166;
    assign _4210 = { _4167,
                     _4173,
                     _4179,
                     _4185,
                     _4191,
                     _4197,
                     _4203,
                     _4209 };
    always @* begin
        case (f_winner)
        0:
            _4358 = _4210;
        1:
            _4358 = _4259;
        2:
            _4358 = _4308;
        default:
            _4358 = _4357;
        endcase
    end
    assign _4408 = f_entry_now ? _4407 : _4358;
    assign _4409 = _4408 & f_a_mask;
    assign _4160 = ~ f_a_mask;
    assign _4161 = _48 & _4160;
    assign _4410 = _4161 | _4409;
    assign _4451 = _4410 | _4450;
    assign _3889 = ~ f_slot;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3890 <= _2127;
        else
            if (_3889)
                _3890 <= _49;
    end
    assign _47 = _3890;
    assign _3891 = f_slot ? _50 : _47;
    assign _48 = _3891;
    assign _4452 = _3977 ? _4451 : _48;
    assign _4454 = f_stop_me ? _2127 : _4452;
    assign _4456 = f_start_ok ? _2127 : _4454;
    assign _49 = _4456;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4459 <= _2127;
        else
            if (f_slot)
                _4459 <= _49;
    end
    assign _50 = _4459;
    assign _3325 = { _534,
                     _534 };
    assign _3326 = { _3325,
                     _3325 };
    assign _3327 = { _3326,
                     _3326 };
    assign _3328 = _3324 & _3327;
    assign _3329 = _3328 & _50;
    assign f_poe = _3329 | _3331;
    assign _4767 = f_poe & _4766;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4770 <= _2127;
        else
            _4770 <= _4767;
    end
    assign _4760 = ~ _3335;
    always @* begin
        case (_3456)
        0:
            _3465 = f_lane0_ck;
        1:
            _3465 = f_lane1_ck;
        default:
            _3465 = _3457;
        endcase
    end
    assign _3463 = f_lane1_out & _3457;
    assign _3462 = ~ f_lane1_out;
    assign _3460 = ~ f_lane0_out;
    assign _3461 = _3460 & _3457;
    assign _3459 = f_lane0_out & _3457;
    assign _3458 = ~ f_lane0_out;
    assign _3457 = f_pout[0:0];
    assign _3456 = _3349[2:0];
    always @* begin
        case (_3456)
        0:
            _3464 = _3457;
        1:
            _3464 = f_lane0_out;
        2:
            _3464 = _3458;
        3:
            _3464 = _3459;
        4:
            _3464 = _3461;
        5:
            _3464 = f_lane1_out;
        6:
            _3464 = _3462;
        default:
            _3464 = _3463;
        endcase
    end
    assign _3455 = _3338[0:0];
    assign _3466 = _3455 ? _3465 : _3464;
    always @* begin
        case (_3444)
        0:
            _3453 = f_lane0_ck;
        1:
            _3453 = f_lane1_ck;
        default:
            _3453 = _3445;
        endcase
    end
    assign _3451 = f_lane1_out & _3445;
    assign _3450 = ~ f_lane1_out;
    assign _3448 = ~ f_lane0_out;
    assign _3449 = _3448 & _3445;
    assign _3447 = f_lane0_out & _3445;
    assign _3446 = ~ f_lane0_out;
    assign _3445 = f_pout[1:1];
    assign _3444 = _3349[5:3];
    always @* begin
        case (_3444)
        0:
            _3452 = _3445;
        1:
            _3452 = f_lane0_out;
        2:
            _3452 = _3446;
        3:
            _3452 = _3447;
        4:
            _3452 = _3449;
        5:
            _3452 = f_lane1_out;
        6:
            _3452 = _3450;
        default:
            _3452 = _3451;
        endcase
    end
    assign _3443 = _3338[1:1];
    assign _3454 = _3443 ? _3453 : _3452;
    always @* begin
        case (_3432)
        0:
            _3441 = f_lane0_ck;
        1:
            _3441 = f_lane1_ck;
        default:
            _3441 = _3433;
        endcase
    end
    assign _3439 = f_lane1_out & _3433;
    assign _3438 = ~ f_lane1_out;
    assign _3436 = ~ f_lane0_out;
    assign _3437 = _3436 & _3433;
    assign _3435 = f_lane0_out & _3433;
    assign _3434 = ~ f_lane0_out;
    assign _3433 = f_pout[2:2];
    assign _3432 = _3349[8:6];
    always @* begin
        case (_3432)
        0:
            _3440 = _3433;
        1:
            _3440 = f_lane0_out;
        2:
            _3440 = _3434;
        3:
            _3440 = _3435;
        4:
            _3440 = _3437;
        5:
            _3440 = f_lane1_out;
        6:
            _3440 = _3438;
        default:
            _3440 = _3439;
        endcase
    end
    assign _3431 = _3338[2:2];
    assign _3442 = _3431 ? _3441 : _3440;
    always @* begin
        case (_3420)
        0:
            _3429 = f_lane0_ck;
        1:
            _3429 = f_lane1_ck;
        default:
            _3429 = _3421;
        endcase
    end
    assign _3427 = f_lane1_out & _3421;
    assign _3426 = ~ f_lane1_out;
    assign _3424 = ~ f_lane0_out;
    assign _3425 = _3424 & _3421;
    assign _3423 = f_lane0_out & _3421;
    assign _3422 = ~ f_lane0_out;
    assign _3421 = f_pout[3:3];
    assign _3420 = _3349[11:9];
    always @* begin
        case (_3420)
        0:
            _3428 = _3421;
        1:
            _3428 = f_lane0_out;
        2:
            _3428 = _3422;
        3:
            _3428 = _3423;
        4:
            _3428 = _3425;
        5:
            _3428 = f_lane1_out;
        6:
            _3428 = _3426;
        default:
            _3428 = _3427;
        endcase
    end
    assign _3419 = _3338[3:3];
    assign _3430 = _3419 ? _3429 : _3428;
    always @* begin
        case (_3408)
        0:
            _3417 = f_lane0_ck;
        1:
            _3417 = f_lane1_ck;
        default:
            _3417 = _3409;
        endcase
    end
    assign _3415 = f_lane1_out & _3409;
    assign _3414 = ~ f_lane1_out;
    assign _3412 = ~ f_lane0_out;
    assign _3413 = _3412 & _3409;
    assign _3411 = f_lane0_out & _3409;
    assign _3410 = ~ f_lane0_out;
    assign _3409 = f_pout[4:4];
    assign _3408 = _3349[14:12];
    always @* begin
        case (_3408)
        0:
            _3416 = _3409;
        1:
            _3416 = f_lane0_out;
        2:
            _3416 = _3410;
        3:
            _3416 = _3411;
        4:
            _3416 = _3413;
        5:
            _3416 = f_lane1_out;
        6:
            _3416 = _3414;
        default:
            _3416 = _3415;
        endcase
    end
    assign _3407 = _3338[4:4];
    assign _3418 = _3407 ? _3417 : _3416;
    always @* begin
        case (_3396)
        0:
            _3405 = f_lane0_ck;
        1:
            _3405 = f_lane1_ck;
        default:
            _3405 = _3397;
        endcase
    end
    assign _3403 = f_lane1_out & _3397;
    assign _3402 = ~ f_lane1_out;
    assign _3400 = ~ f_lane0_out;
    assign _3401 = _3400 & _3397;
    assign _3399 = f_lane0_out & _3397;
    assign _3398 = ~ f_lane0_out;
    assign _3397 = f_pout[5:5];
    assign _3396 = _3349[17:15];
    always @* begin
        case (_3396)
        0:
            _3404 = _3397;
        1:
            _3404 = f_lane0_out;
        2:
            _3404 = _3398;
        3:
            _3404 = _3399;
        4:
            _3404 = _3401;
        5:
            _3404 = f_lane1_out;
        6:
            _3404 = _3402;
        default:
            _3404 = _3403;
        endcase
    end
    assign _3395 = _3338[5:5];
    assign _3406 = _3395 ? _3405 : _3404;
    always @* begin
        case (_3384)
        0:
            _3393 = f_lane0_ck;
        1:
            _3393 = f_lane1_ck;
        default:
            _3393 = _3385;
        endcase
    end
    assign _3391 = f_lane1_out & _3385;
    assign _3390 = ~ f_lane1_out;
    assign _3388 = ~ f_lane0_out;
    assign _3389 = _3388 & _3385;
    assign _3387 = f_lane0_out & _3385;
    assign _3386 = ~ f_lane0_out;
    assign _3385 = f_pout[6:6];
    assign _3384 = _3349[20:18];
    always @* begin
        case (_3384)
        0:
            _3392 = _3385;
        1:
            _3392 = f_lane0_out;
        2:
            _3392 = _3386;
        3:
            _3392 = _3387;
        4:
            _3392 = _3389;
        5:
            _3392 = f_lane1_out;
        6:
            _3392 = _3390;
        default:
            _3392 = _3391;
        endcase
    end
    assign _3383 = _3338[6:6];
    assign _3394 = _3383 ? _3393 : _3392;
    assign _4510 = _3169 & _4507;
    assign _4507 = _2849[2:2];
    assign _4508 = ~ _4507;
    assign _4509 = f_strobe1 ? _4508 : _3379;
    assign _4511 = _4498 ? _4510 : _4509;
    assign _4513 = _4492 ? _1827 : _4511;
    assign _51 = _4513;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3379 <= _1827;
        else
            _3379 <= _51;
    end
    assign _3376 = _2849[1:1];
    assign f_lane1_ck = _3376 ^ _3379;
    assign _4564 = _2812 & _4561;
    assign _4561 = _2486[2:2];
    assign _4562 = ~ _4561;
    assign _4563 = f_strobe0 ? _4562 : _3374;
    assign _4565 = _4552 ? _4564 : _4563;
    assign _4567 = _4546 ? _1827 : _4565;
    assign _52 = _4567;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3374 <= _1827;
        else
            _3374 <= _52;
    end
    assign _3371 = _2486[1:1];
    assign f_lane0_ck = _3371 ^ _3374;
    always @* begin
        case (_3350)
        0:
            _3381 = f_lane0_ck;
        1:
            _3381 = f_lane1_ck;
        default:
            _3381 = _3359;
        endcase
    end
    assign _3369 = f_lane1_out & _3359;
    assign _3368 = ~ f_lane1_out;
    assign _3364 = ~ f_lane0_out;
    assign _3365 = _3364 & _3359;
    assign _3363 = f_lane0_out & _3359;
    assign _3362 = ~ f_lane0_out;
    assign _3356 = ~ _3354;
    assign _3357 = _3356 & _53;
    assign _4717 = _4716[3:0];
    assign _4719 = { _4717,
                     _4745 };
    assign _4713 = _4712[5:0];
    assign _4715 = { _4713,
                     _3860 };
    assign _4709 = f_tx_sr[6:0];
    assign _4711 = { _4709,
                     _1827 };
    assign _4708 = f_w_tx_pin[0:0];
    assign _4712 = _4708 ? _4711 : f_tx_sr;
    assign _4707 = f_w_tx_pin[1:1];
    assign _4716 = _4707 ? _4715 : _4712;
    assign _4706 = f_w_tx_pin[2:2];
    assign _4720 = _4706 ? _4719 : _4716;
    assign _4721 = _4720 & _4450;
    assign _4450 = _4449 & _4158;
    assign _4704 = ~ _4450;
    assign _4697 = _4115[1:0];
    assign _4699 = _4697 == _2119;
    assign _4694 = _4115[3:2];
    assign _4696 = _4694 == _2119;
    assign _4691 = _4115[5:4];
    assign _4693 = _4691 == _2119;
    assign _4688 = _4115[7:6];
    assign _4690 = _4688 == _2119;
    assign _4685 = _4115[9:8];
    assign _4687 = _4685 == _2119;
    assign _4682 = _4115[11:10];
    assign _4684 = _4682 == _2119;
    assign _4679 = _4115[13:12];
    assign _4681 = _4679 == _2119;
    assign _4676 = _4115[15:14];
    assign _4678 = _4676 == _2119;
    assign _4700 = { _4678,
                     _4681,
                     _4684,
                     _4687,
                     _4690,
                     _4693,
                     _4696,
                     _4699 };
    assign _4671 = _4080[1:0];
    assign _4673 = _4671 == _2119;
    assign _4668 = _4080[3:2];
    assign _4670 = _4668 == _2119;
    assign _4665 = _4080[5:4];
    assign _4667 = _4665 == _2119;
    assign _4662 = _4080[7:6];
    assign _4664 = _4662 == _2119;
    assign _4659 = _4080[9:8];
    assign _4661 = _4659 == _2119;
    assign _4656 = _4080[11:10];
    assign _4658 = _4656 == _2119;
    assign _4653 = _4080[13:12];
    assign _4655 = _4653 == _2119;
    assign _4650 = _4080[15:14];
    assign _4652 = _4650 == _2119;
    assign _4674 = { _4652,
                     _4655,
                     _4658,
                     _4661,
                     _4664,
                     _4667,
                     _4670,
                     _4673 };
    assign _4646 = _4046[1:0];
    assign _4648 = _4646 == _2119;
    assign _4643 = _4046[3:2];
    assign _4645 = _4643 == _2119;
    assign _4640 = _4046[5:4];
    assign _4642 = _4640 == _2119;
    assign _4637 = _4046[7:6];
    assign _4639 = _4637 == _2119;
    assign _4634 = _4046[9:8];
    assign _4636 = _4634 == _2119;
    assign _4631 = _4046[11:10];
    assign _4633 = _4631 == _2119;
    assign _4628 = _4046[13:12];
    assign _4630 = _4628 == _2119;
    assign _4625 = _4046[15:14];
    assign _4627 = _4625 == _2119;
    assign _4649 = { _4627,
                     _4630,
                     _4633,
                     _4636,
                     _4639,
                     _4642,
                     _4645,
                     _4648 };
    assign _4621 = _4012[1:0];
    assign _4623 = _4621 == _2119;
    assign _4618 = _4012[3:2];
    assign _4620 = _4618 == _2119;
    assign _4615 = _4012[5:4];
    assign _4617 = _4615 == _2119;
    assign _4612 = _4012[7:6];
    assign _4614 = _4612 == _2119;
    assign _4609 = _4012[9:8];
    assign _4611 = _4609 == _2119;
    assign _4606 = _4012[11:10];
    assign _4608 = _4606 == _2119;
    assign _4603 = _4012[13:12];
    assign _4605 = _4603 == _2119;
    assign _4600 = _4012[15:14];
    assign _4602 = _4600 == _2119;
    assign _4624 = { _4602,
                     _4605,
                     _4608,
                     _4611,
                     _4614,
                     _4617,
                     _4620,
                     _4623 };
    assign _4596 = _3978[1:0];
    assign _4598 = _4596 == _2119;
    assign _4593 = _3978[3:2];
    assign _4595 = _4593 == _2119;
    assign _4590 = _3978[5:4];
    assign _4592 = _4590 == _2119;
    assign _4587 = _3978[7:6];
    assign _4589 = _4587 == _2119;
    assign _4584 = _3978[9:8];
    assign _4586 = _4584 == _2119;
    assign _4581 = _3978[11:10];
    assign _4583 = _4581 == _2119;
    assign _4578 = _3978[13:12];
    assign _4580 = _4578 == _2119;
    assign _4575 = _3978[15:14];
    assign _4577 = _4575 == _2119;
    assign _4599 = { _4577,
                     _4580,
                     _4583,
                     _4586,
                     _4589,
                     _4592,
                     _4595,
                     _4598 };
    always @* begin
        case (f_winner)
        0:
            _4675 = _4599;
        1:
            _4675 = _4624;
        2:
            _4675 = _4649;
        default:
            _4675 = _4674;
        endcase
    end
    assign _4701 = f_entry_now ? _4700 : _4675;
    assign _4702 = _4701 & f_a_mask;
    assign f_a_mask = _4149 & _4158;
    assign _4573 = ~ f_a_mask;
    assign _4574 = _54 & _4573;
    assign _4703 = _4574 | _4702;
    assign _4705 = _4703 & _4704;
    assign _4722 = _4705 | _4721;
    assign _4570 = ~ f_slot;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4571 <= _2127;
        else
            if (_4570)
                _4571 <= _55;
    end
    assign _53 = _4571;
    assign _4572 = f_slot ? _56 : _53;
    assign _54 = _4572;
    assign _3977 = f_act_en & f_drive;
    assign _4723 = _3977 ? _4722 : _54;
    assign _4725 = f_start_ok ? _2127 : _4723;
    assign _55 = _4725;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4728 <= _2127;
        else
            if (f_slot)
                _4728 <= _55;
    end
    assign _56 = _4728;
    assign _3351 = { _534,
                     _534 };
    assign _3352 = { _3351,
                     _3351 };
    assign _3353 = { _3352,
                     _3352 };
    assign _3354 = _3324 & _3353;
    assign _3355 = _3354 & _56;
    assign f_pout = _3355 | _3357;
    assign _3359 = f_pout[7:7];
    assign _3349 = { _3342,
                     _3345,
                     _3348 };
    assign _3350 = _3349[23:21];
    always @* begin
        case (_3350)
        0:
            _3370 = _3359;
        1:
            _3370 = f_lane0_out;
        2:
            _3370 = _3362;
        3:
            _3370 = _3363;
        4:
            _3370 = _3365;
        5:
            _3370 = f_lane1_out;
        6:
            _3370 = _3368;
        default:
            _3370 = _3369;
        endcase
    end
    assign _4737 = 6'b111110;
    assign _4736 = _2185[5:0];
    assign _4738 = _4736 == _4737;
    assign _4739 = _4735 & _4738;
    assign _4740 = _4739 ? _2102 : _3338;
    assign _57 = _4740;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3338 <= _2127;
        else
            _3338 <= _57;
    end
    assign _3339 = _3338[7:7];
    assign _3382 = _3339 ? _3381 : _3370;
    assign _3467 = { _3382,
                     _3394,
                     _3406,
                     _3418,
                     _3430,
                     _3442,
                     _3454,
                     _3466 };
    assign _58 = _3467;
    assign _4761 = _58 & _4760;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4764 <= _2127;
        else
            _4764 <= _4761;
    end
    assign _4771 = _4764 & _4770;
    assign _4775 = _4771 & _4774;
    assign _4777 = _4775 == _2127;
    assign _4778 = ~ _4777;
    assign _4756 = 3'b100;
    assign _4757 = _4756 < f_beat;
    assign _4758 = f_in_fetch & _4757;
    assign _4755 = _505 == _3878;
    assign _4759 = _4755 | _4758;
    assign _4751 = f_rx_used < f_rx_rc;
    assign _4749 = 6'b100000;
    assign _4750 = _4749 < f_rx_used;
    assign _4752 = _4750 | _4751;
    assign _4748 = _4749 < _423;
    assign _4753 = _4748 | _4752;
    assign f_trip_now = { _4753,
                          _4759,
                          _4778,
                          _4784 };
    assign _4786 = trip_r | f_trip_now;
    assign _4788 = _4743 ? _4745 : _4786;
    assign _59 = _4788;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            trip_r <= _4745;
        else
            trip_r <= _59;
    end
    assign _60 = trip_r;
    assign _4792 = 1'b1;
    assign _4793 = tr_full ? _4792 : _4791;
    assign _4794 = _585 ? _4793 : _4791;
    assign _4796 = _3948 ? _1827 : _4794;
    assign _61 = _4796;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4791 <= _1827;
        else
            _4791 <= _61;
    end
    assign _62 = _4791;
    assign _63 = tr_full;
    assign _10856 = { _63,
                      _62,
                      _3860,
                      _60 };
    assign _10854 = _99[31:24];
    assign _10853 = _99[23:16];
    assign _10852 = _99[15:8];
    assign _5578 = 32'b00000000010000000000000000000111;
    assign _5576 = _5572[31:31];
    assign _5579 = _5576 ? _5578 : _2091;
    assign _5568 = _5564[31:31];
    assign _5571 = _5568 ? _5578 : _2091;
    assign _5560 = _5556[31:31];
    assign _5563 = _5560 ? _5578 : _2091;
    assign _5552 = _5548[31:31];
    assign _5555 = _5552 ? _5578 : _2091;
    assign _5544 = _5540[31:31];
    assign _5547 = _5544 ? _5578 : _2091;
    assign _5536 = _5532[31:31];
    assign _5539 = _5536 ? _5578 : _2091;
    assign _5528 = _5524[31:31];
    assign _5531 = _5528 ? _5578 : _2091;
    assign _5520 = _5516[31:31];
    assign _5523 = _5520 ? _5578 : _2091;
    assign _5512 = _5508[31:31];
    assign _5515 = _5512 ? _5578 : _2091;
    assign _5504 = _5500[31:31];
    assign _5507 = _5504 ? _5578 : _2091;
    assign _5496 = _5492[31:31];
    assign _5499 = _5496 ? _5578 : _2091;
    assign _5488 = _5484[31:31];
    assign _5491 = _5488 ? _5578 : _2091;
    assign _5480 = _5476[31:31];
    assign _5483 = _5480 ? _5578 : _2091;
    assign _5472 = _5468[31:31];
    assign _5475 = _5472 ? _5578 : _2091;
    assign _5464 = _5460[31:31];
    assign _5467 = _5464 ? _5578 : _2091;
    assign _5456 = _5452[31:31];
    assign _5459 = _5456 ? _5578 : _2091;
    assign _5448 = _5444[31:31];
    assign _5451 = _5448 ? _5578 : _2091;
    assign _5440 = _5436[31:31];
    assign _5443 = _5440 ? _5578 : _2091;
    assign _5432 = _5428[31:31];
    assign _5435 = _5432 ? _5578 : _2091;
    assign _5424 = _5420[31:31];
    assign _5427 = _5424 ? _5578 : _2091;
    assign _5416 = _97[7:0];
    assign _5400 = _5397[30:0];
    assign _5396 = _5283 - _5391;
    assign _4804 = 28'b0000000000000000000000000000;
    assign _4806 = 28'b0000000000000000000000000001;
    assign _4807 = ts_hi_m1_n - _4806;
    assign _4801 = 4'b1111;
    assign _4800 = ts_reg[3:0];
    assign _4802 = _4800 == _4801;
    assign _4808 = _4802 ? _4807 : ts_hi_m1_n;
    assign _64 = _4808;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            ts_hi_m1_n <= _4804;
        else
            ts_hi_m1_n <= _64;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5393 = ts_reg[31:4];
    assign _5390 = { _5388,
                     gnd };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4839 <= _1835;
        else
            _4839 <= _4836;
    end
    assign _4831 = _4823 ? _4825 : _66;
    assign _4832 = _4818 ? _4827 : _4831;
    assign _4827 = 3'b001;
    assign _4825 = _66 + _4827;
    assign _4820 = 3'b111;
    assign _4821 = _66 == _4820;
    assign _4822 = ~ _4821;
    assign _4819 = _198[0:0];
    assign _4823 = _4819 & _4822;
    assign _4826 = _4823 ? _4825 : _66;
    assign _4816 = _198[0:0];
    assign _4817 = ~ _4816;
    assign _4814 = f_changed[0:0];
    assign _4813 = f_chg_now[0:0];
    assign _4815 = _4813 & _4814;
    assign _4818 = _4815 & _4817;
    assign _4828 = _4818 ? _4827 : _4826;
    assign _4829 = f_late ? _4828 : _66;
    assign _4812 = _505 == _2119;
    assign _4830 = _4812 ? _4829 : _66;
    assign _4810 = _505 == _2118;
    assign _4833 = _4810 ? _4832 : _4830;
    assign _65 = _4833;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4836 <= _1835;
        else
            _4836 <= _65;
    end
    assign _4840 = _534 ? _4839 : _4836;
    assign _66 = _4840;
    assign _5381 = _198[0:0];
    assign _5383 = _5381 ? _66 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4869 <= _1835;
        else
            _4869 <= _4866;
    end
    assign _4861 = _4853 ? _4855 : _68;
    assign _4862 = _4848 ? _4827 : _4861;
    assign _4855 = _68 + _4827;
    assign _4851 = _68 == _4820;
    assign _4852 = ~ _4851;
    assign _4849 = _198[1:1];
    assign _4853 = _4849 & _4852;
    assign _4856 = _4853 ? _4855 : _68;
    assign _4846 = _198[1:1];
    assign _4847 = ~ _4846;
    assign _4844 = f_changed[1:1];
    assign _4843 = f_chg_now[1:1];
    assign _4845 = _4843 & _4844;
    assign _4848 = _4845 & _4847;
    assign _4858 = _4848 ? _4827 : _4856;
    assign _4859 = f_late ? _4858 : _68;
    assign _4842 = _505 == _2119;
    assign _4860 = _4842 ? _4859 : _68;
    assign _4841 = _505 == _2118;
    assign _4863 = _4841 ? _4862 : _4860;
    assign _67 = _4863;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4866 <= _1835;
        else
            _4866 <= _67;
    end
    assign _4870 = _534 ? _4869 : _4866;
    assign _68 = _4870;
    assign _5378 = _198[1:1];
    assign _5380 = _5378 ? _68 : _1835;
    assign _5384 = _5340 ? _5383 : _5380;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4899 <= _1835;
        else
            _4899 <= _4896;
    end
    assign _4891 = _4883 ? _4885 : _70;
    assign _4892 = _4878 ? _4827 : _4891;
    assign _4885 = _70 + _4827;
    assign _4881 = _70 == _4820;
    assign _4882 = ~ _4881;
    assign _4879 = _198[2:2];
    assign _4883 = _4879 & _4882;
    assign _4886 = _4883 ? _4885 : _70;
    assign _4876 = _198[2:2];
    assign _4877 = ~ _4876;
    assign _4874 = f_changed[2:2];
    assign _4873 = f_chg_now[2:2];
    assign _4875 = _4873 & _4874;
    assign _4878 = _4875 & _4877;
    assign _4888 = _4878 ? _4827 : _4886;
    assign _4889 = f_late ? _4888 : _70;
    assign _4872 = _505 == _2119;
    assign _4890 = _4872 ? _4889 : _70;
    assign _4871 = _505 == _2118;
    assign _4893 = _4871 ? _4892 : _4890;
    assign _69 = _4893;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4896 <= _1835;
        else
            _4896 <= _69;
    end
    assign _4900 = _534 ? _4899 : _4896;
    assign _70 = _4900;
    assign _5374 = _198[2:2];
    assign _5376 = _5374 ? _70 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4929 <= _1835;
        else
            _4929 <= _4926;
    end
    assign _4921 = _4913 ? _4915 : _72;
    assign _4922 = _4908 ? _4827 : _4921;
    assign _4915 = _72 + _4827;
    assign _4911 = _72 == _4820;
    assign _4912 = ~ _4911;
    assign _4909 = _198[3:3];
    assign _4913 = _4909 & _4912;
    assign _4916 = _4913 ? _4915 : _72;
    assign _4906 = _198[3:3];
    assign _4907 = ~ _4906;
    assign _4904 = f_changed[3:3];
    assign _4903 = f_chg_now[3:3];
    assign _4905 = _4903 & _4904;
    assign _4908 = _4905 & _4907;
    assign _4918 = _4908 ? _4827 : _4916;
    assign _4919 = f_late ? _4918 : _72;
    assign _4902 = _505 == _2119;
    assign _4920 = _4902 ? _4919 : _72;
    assign _4901 = _505 == _2118;
    assign _4923 = _4901 ? _4922 : _4920;
    assign _71 = _4923;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4926 <= _1835;
        else
            _4926 <= _71;
    end
    assign _4930 = _534 ? _4929 : _4926;
    assign _72 = _4930;
    assign _5371 = _198[3:3];
    assign _5373 = _5371 ? _72 : _1835;
    assign _5377 = _5343 ? _5376 : _5373;
    assign _5385 = _5342 ? _5384 : _5377;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4959 <= _1835;
        else
            _4959 <= _4956;
    end
    assign _4951 = _4943 ? _4945 : _74;
    assign _4952 = _4938 ? _4827 : _4951;
    assign _4945 = _74 + _4827;
    assign _4941 = _74 == _4820;
    assign _4942 = ~ _4941;
    assign _4939 = _198[4:4];
    assign _4943 = _4939 & _4942;
    assign _4946 = _4943 ? _4945 : _74;
    assign _4936 = _198[4:4];
    assign _4937 = ~ _4936;
    assign _4934 = f_changed[4:4];
    assign _4933 = f_chg_now[4:4];
    assign _4935 = _4933 & _4934;
    assign _4938 = _4935 & _4937;
    assign _4948 = _4938 ? _4827 : _4946;
    assign _4949 = f_late ? _4948 : _74;
    assign _4932 = _505 == _2119;
    assign _4950 = _4932 ? _4949 : _74;
    assign _4931 = _505 == _2118;
    assign _4953 = _4931 ? _4952 : _4950;
    assign _73 = _4953;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4956 <= _1835;
        else
            _4956 <= _73;
    end
    assign _4960 = _534 ? _4959 : _4956;
    assign _74 = _4960;
    assign _5366 = _198[4:4];
    assign _5368 = _5366 ? _74 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4989 <= _1835;
        else
            _4989 <= _4986;
    end
    assign _4981 = _4973 ? _4975 : _76;
    assign _4982 = _4968 ? _4827 : _4981;
    assign _4975 = _76 + _4827;
    assign _4971 = _76 == _4820;
    assign _4972 = ~ _4971;
    assign _4969 = _198[5:5];
    assign _4973 = _4969 & _4972;
    assign _4976 = _4973 ? _4975 : _76;
    assign _4966 = _198[5:5];
    assign _4967 = ~ _4966;
    assign _4964 = f_changed[5:5];
    assign _4963 = f_chg_now[5:5];
    assign _4965 = _4963 & _4964;
    assign _4968 = _4965 & _4967;
    assign _4978 = _4968 ? _4827 : _4976;
    assign _4979 = f_late ? _4978 : _76;
    assign _4962 = _505 == _2119;
    assign _4980 = _4962 ? _4979 : _76;
    assign _4961 = _505 == _2118;
    assign _4983 = _4961 ? _4982 : _4980;
    assign _75 = _4983;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4986 <= _1835;
        else
            _4986 <= _75;
    end
    assign _4990 = _534 ? _4989 : _4986;
    assign _76 = _4990;
    assign _5363 = _198[5:5];
    assign _5365 = _5363 ? _76 : _1835;
    assign _5369 = _5347 ? _5368 : _5365;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5019 <= _1835;
        else
            _5019 <= _5016;
    end
    assign _5011 = _5003 ? _5005 : _78;
    assign _5012 = _4998 ? _4827 : _5011;
    assign _5005 = _78 + _4827;
    assign _5001 = _78 == _4820;
    assign _5002 = ~ _5001;
    assign _4999 = _198[6:6];
    assign _5003 = _4999 & _5002;
    assign _5006 = _5003 ? _5005 : _78;
    assign _4996 = _198[6:6];
    assign _4997 = ~ _4996;
    assign _4994 = f_changed[6:6];
    assign _4993 = f_chg_now[6:6];
    assign _4995 = _4993 & _4994;
    assign _4998 = _4995 & _4997;
    assign _5008 = _4998 ? _4827 : _5006;
    assign _5009 = f_late ? _5008 : _78;
    assign _4992 = _505 == _2119;
    assign _5010 = _4992 ? _5009 : _78;
    assign _4991 = _505 == _2118;
    assign _5013 = _4991 ? _5012 : _5010;
    assign _77 = _5013;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5016 <= _1835;
        else
            _5016 <= _77;
    end
    assign _5020 = _534 ? _5019 : _5016;
    assign _78 = _5020;
    assign _5359 = _198[6:6];
    assign _5361 = _5359 ? _78 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5049 <= _1835;
        else
            _5049 <= _5046;
    end
    assign _5041 = _5033 ? _5035 : _80;
    assign _5042 = _5028 ? _4827 : _5041;
    assign _5035 = _80 + _4827;
    assign _5031 = _80 == _4820;
    assign _5032 = ~ _5031;
    assign _5029 = _198[7:7];
    assign _5033 = _5029 & _5032;
    assign _5036 = _5033 ? _5035 : _80;
    assign _5026 = _198[7:7];
    assign _5027 = ~ _5026;
    assign _5024 = f_changed[7:7];
    assign _5023 = f_chg_now[7:7];
    assign _5025 = _5023 & _5024;
    assign _5028 = _5025 & _5027;
    assign _5038 = _5028 ? _4827 : _5036;
    assign _5039 = f_late ? _5038 : _80;
    assign _5022 = _505 == _2119;
    assign _5040 = _5022 ? _5039 : _80;
    assign _5021 = _505 == _2118;
    assign _5043 = _5021 ? _5042 : _5040;
    assign _79 = _5043;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5046 <= _1835;
        else
            _5046 <= _79;
    end
    assign _5050 = _534 ? _5049 : _5046;
    assign _80 = _5050;
    assign _5356 = _198[7:7];
    assign _5358 = _5356 ? _80 : _1835;
    assign _5362 = _5350 ? _5361 : _5358;
    assign _5370 = _5349 ? _5369 : _5362;
    assign _5386 = _5346 ? _5385 : _5370;
    assign _5351 = _1293[7:7];
    assign _5350 = _1293[6:6];
    assign _5352 = _5350 | _5351;
    assign _5348 = _1293[5:5];
    assign _5347 = _1293[4:4];
    assign _5349 = _5347 | _5348;
    assign _5353 = _5349 | _5352;
    assign _5344 = _1293[3:3];
    assign _5343 = _1293[2:2];
    assign _5345 = _5343 | _5344;
    assign _5341 = _1293[1:1];
    assign _5340 = _1293[0:0];
    assign _5342 = _5340 | _5341;
    assign _5346 = _5342 | _5345;
    assign _5354 = _5346 | _5353;
    assign _5387 = _5354 ? _5386 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5078 <= _1835;
        else
            _5078 <= _5075;
    end
    assign _5070 = _5062 ? _5064 : _82;
    assign _5071 = _5057 ? _4827 : _5070;
    assign _5064 = _82 + _4827;
    assign _5060 = _82 == _4820;
    assign _5061 = ~ _5060;
    assign _5058 = f_changed[0:0];
    assign _5062 = _5058 & _5061;
    assign _5065 = _5062 ? _5064 : _82;
    assign _5055 = f_changed[0:0];
    assign _5056 = ~ _5055;
    assign _5054 = f_chg_now[0:0];
    assign _5057 = _5054 & _5056;
    assign _5067 = _5057 ? _4827 : _5065;
    assign _5068 = f_late ? _5067 : _1835;
    assign _5052 = _505 == _2119;
    assign _5069 = _5052 ? _5068 : _82;
    assign _5051 = _505 == _2118;
    assign _5072 = _5051 ? _5071 : _5069;
    assign _81 = _5072;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5075 <= _1835;
        else
            _5075 <= _81;
    end
    assign _5079 = _534 ? _5078 : _5075;
    assign _82 = _5079;
    assign _5329 = f_watch[0:0];
    assign _5328 = f_changed[0:0];
    assign _5330 = _5328 & _5329;
    assign _5332 = _5330 ? _82 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5107 <= _1835;
        else
            _5107 <= _5104;
    end
    assign _5099 = _5091 ? _5093 : _84;
    assign _5100 = _5086 ? _4827 : _5099;
    assign _5093 = _84 + _4827;
    assign _5089 = _84 == _4820;
    assign _5090 = ~ _5089;
    assign _5087 = f_changed[1:1];
    assign _5091 = _5087 & _5090;
    assign _5094 = _5091 ? _5093 : _84;
    assign _5084 = f_changed[1:1];
    assign _5085 = ~ _5084;
    assign _5083 = f_chg_now[1:1];
    assign _5086 = _5083 & _5085;
    assign _5096 = _5086 ? _4827 : _5094;
    assign _5097 = f_late ? _5096 : _1835;
    assign _5081 = _505 == _2119;
    assign _5098 = _5081 ? _5097 : _84;
    assign _5080 = _505 == _2118;
    assign _5101 = _5080 ? _5100 : _5098;
    assign _83 = _5101;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5104 <= _1835;
        else
            _5104 <= _83;
    end
    assign _5108 = _534 ? _5107 : _5104;
    assign _84 = _5108;
    assign _5324 = f_watch[1:1];
    assign _5323 = f_changed[1:1];
    assign _5325 = _5323 & _5324;
    assign _5327 = _5325 ? _84 : _1835;
    assign _5333 = _5327 < _5332;
    assign _5334 = _5333 ? _5332 : _5327;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5136 <= _1835;
        else
            _5136 <= _5133;
    end
    assign _5128 = _5120 ? _5122 : _86;
    assign _5129 = _5115 ? _4827 : _5128;
    assign _5122 = _86 + _4827;
    assign _5118 = _86 == _4820;
    assign _5119 = ~ _5118;
    assign _5116 = f_changed[2:2];
    assign _5120 = _5116 & _5119;
    assign _5123 = _5120 ? _5122 : _86;
    assign _5113 = f_changed[2:2];
    assign _5114 = ~ _5113;
    assign _5112 = f_chg_now[2:2];
    assign _5115 = _5112 & _5114;
    assign _5125 = _5115 ? _4827 : _5123;
    assign _5126 = f_late ? _5125 : _1835;
    assign _5110 = _505 == _2119;
    assign _5127 = _5110 ? _5126 : _86;
    assign _5109 = _505 == _2118;
    assign _5130 = _5109 ? _5129 : _5127;
    assign _85 = _5130;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5133 <= _1835;
        else
            _5133 <= _85;
    end
    assign _5137 = _534 ? _5136 : _5133;
    assign _86 = _5137;
    assign _5317 = f_watch[2:2];
    assign _5316 = f_changed[2:2];
    assign _5318 = _5316 & _5317;
    assign _5320 = _5318 ? _86 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5165 <= _1835;
        else
            _5165 <= _5162;
    end
    assign _5157 = _5149 ? _5151 : _88;
    assign _5158 = _5144 ? _4827 : _5157;
    assign _5151 = _88 + _4827;
    assign _5147 = _88 == _4820;
    assign _5148 = ~ _5147;
    assign _5145 = f_changed[3:3];
    assign _5149 = _5145 & _5148;
    assign _5152 = _5149 ? _5151 : _88;
    assign _5142 = f_changed[3:3];
    assign _5143 = ~ _5142;
    assign _5141 = f_chg_now[3:3];
    assign _5144 = _5141 & _5143;
    assign _5154 = _5144 ? _4827 : _5152;
    assign _5155 = f_late ? _5154 : _1835;
    assign _5139 = _505 == _2119;
    assign _5156 = _5139 ? _5155 : _88;
    assign _5138 = _505 == _2118;
    assign _5159 = _5138 ? _5158 : _5156;
    assign _87 = _5159;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5162 <= _1835;
        else
            _5162 <= _87;
    end
    assign _5166 = _534 ? _5165 : _5162;
    assign _88 = _5166;
    assign _5312 = f_watch[3:3];
    assign _5311 = f_changed[3:3];
    assign _5313 = _5311 & _5312;
    assign _5315 = _5313 ? _88 : _1835;
    assign _5321 = _5315 < _5320;
    assign _5322 = _5321 ? _5320 : _5315;
    assign _5335 = _5322 < _5334;
    assign _5336 = _5335 ? _5334 : _5322;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5194 <= _1835;
        else
            _5194 <= _5191;
    end
    assign _5186 = _5178 ? _5180 : _90;
    assign _5187 = _5173 ? _4827 : _5186;
    assign _5180 = _90 + _4827;
    assign _5176 = _90 == _4820;
    assign _5177 = ~ _5176;
    assign _5174 = f_changed[4:4];
    assign _5178 = _5174 & _5177;
    assign _5181 = _5178 ? _5180 : _90;
    assign _5171 = f_changed[4:4];
    assign _5172 = ~ _5171;
    assign _5170 = f_chg_now[4:4];
    assign _5173 = _5170 & _5172;
    assign _5183 = _5173 ? _4827 : _5181;
    assign _5184 = f_late ? _5183 : _1835;
    assign _5168 = _505 == _2119;
    assign _5185 = _5168 ? _5184 : _90;
    assign _5167 = _505 == _2118;
    assign _5188 = _5167 ? _5187 : _5185;
    assign _89 = _5188;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5191 <= _1835;
        else
            _5191 <= _89;
    end
    assign _5195 = _534 ? _5194 : _5191;
    assign _90 = _5195;
    assign _5303 = f_watch[4:4];
    assign _5302 = f_changed[4:4];
    assign _5304 = _5302 & _5303;
    assign _5306 = _5304 ? _90 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5223 <= _1835;
        else
            _5223 <= _5220;
    end
    assign _5215 = _5207 ? _5209 : _92;
    assign _5216 = _5202 ? _4827 : _5215;
    assign _5209 = _92 + _4827;
    assign _5205 = _92 == _4820;
    assign _5206 = ~ _5205;
    assign _5203 = f_changed[5:5];
    assign _5207 = _5203 & _5206;
    assign _5210 = _5207 ? _5209 : _92;
    assign _5200 = f_changed[5:5];
    assign _5201 = ~ _5200;
    assign _5199 = f_chg_now[5:5];
    assign _5202 = _5199 & _5201;
    assign _5212 = _5202 ? _4827 : _5210;
    assign _5213 = f_late ? _5212 : _1835;
    assign _5197 = _505 == _2119;
    assign _5214 = _5197 ? _5213 : _92;
    assign _5196 = _505 == _2118;
    assign _5217 = _5196 ? _5216 : _5214;
    assign _91 = _5217;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5220 <= _1835;
        else
            _5220 <= _91;
    end
    assign _5224 = _534 ? _5223 : _5220;
    assign _92 = _5224;
    assign _5298 = f_watch[5:5];
    assign _5297 = f_changed[5:5];
    assign _5299 = _5297 & _5298;
    assign _5301 = _5299 ? _92 : _1835;
    assign _5307 = _5301 < _5306;
    assign _5308 = _5307 ? _5306 : _5301;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5252 <= _1835;
        else
            _5252 <= _5249;
    end
    assign _5244 = _5236 ? _5238 : _94;
    assign _5245 = _5231 ? _4827 : _5244;
    assign _5238 = _94 + _4827;
    assign _5234 = _94 == _4820;
    assign _5235 = ~ _5234;
    assign _5232 = f_changed[6:6];
    assign _5236 = _5232 & _5235;
    assign _5239 = _5236 ? _5238 : _94;
    assign _5229 = f_changed[6:6];
    assign _5230 = ~ _5229;
    assign _5228 = f_chg_now[6:6];
    assign _5231 = _5228 & _5230;
    assign _5241 = _5231 ? _4827 : _5239;
    assign _5242 = f_late ? _5241 : _1835;
    assign _5226 = _505 == _2119;
    assign _5243 = _5226 ? _5242 : _94;
    assign _5225 = _505 == _2118;
    assign _5246 = _5225 ? _5245 : _5243;
    assign _93 = _5246;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5249 <= _1835;
        else
            _5249 <= _93;
    end
    assign _5253 = _534 ? _5252 : _5249;
    assign _94 = _5253;
    assign _5291 = f_watch[6:6];
    assign _5290 = f_changed[6:6];
    assign _5292 = _5290 & _5291;
    assign _5294 = _5292 ? _94 : _1835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5281 <= _1835;
        else
            _5281 <= _5278;
    end
    assign _5273 = _5265 ? _5267 : _96;
    assign _5274 = _5260 ? _4827 : _5273;
    assign _5267 = _96 + _4827;
    assign _5263 = _96 == _4820;
    assign _5264 = ~ _5263;
    assign _5261 = f_changed[7:7];
    assign _5265 = _5261 & _5264;
    assign _5268 = _5265 ? _5267 : _96;
    assign _5258 = f_changed[7:7];
    assign _5259 = ~ _5258;
    assign _5257 = f_chg_now[7:7];
    assign _5260 = _5257 & _5259;
    assign _5270 = _5260 ? _4827 : _5268;
    assign _5271 = f_late ? _5270 : _1835;
    assign _5255 = _505 == _2119;
    assign _5272 = _5255 ? _5271 : _96;
    assign _5254 = _505 == _2118;
    assign _5275 = _5254 ? _5274 : _5272;
    assign _95 = _5275;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5278 <= _1835;
        else
            _5278 <= _95;
    end
    assign _5282 = _534 ? _5281 : _5278;
    assign _96 = _5282;
    assign _5286 = f_watch[7:7];
    assign _5285 = f_changed[7:7];
    assign _5287 = _5285 & _5286;
    assign _5289 = _5287 ? _96 : _1835;
    assign _5295 = _5289 < _5294;
    assign _5296 = _5295 ? _5294 : _5289;
    assign _5309 = _5296 < _5308;
    assign _5310 = _5309 ? _5308 : _5296;
    assign _5337 = _5310 < _5336;
    assign _5338 = _5337 ? _5336 : _5310;
    assign _5339 = f_unexp_now ? _5338 : _1835;
    assign _5388 = f_amb_now ? _5387 : _5339;
    assign _5389 = { gnd,
                     _5388 };
    assign _5391 = _534 ? _5390 : _5389;
    assign _5283 = ts_reg[3:0];
    assign _5392 = _5283 < _5391;
    assign _5395 = _5392 ? ts_hi_m1 : _5393;
    assign _5397 = { _5395,
                     _5396 };
    assign _5398 = _5397[31:31];
    assign _5399 = _534 ? f_slot : _5398;
    assign _5401 = { _5399,
                     _5400,
                     _461,
                     _3540,
                     f_pins_s };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5404 <= _3877;
        else
            _5404 <= _5401;
    end
    assign _97 = _5404;
    assign _5415 = _97[15:10];
    assign _5413 = { _3486,
                     _3486 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3482 <= _3860;
        else
            _3482 <= f_winner;
    end
    assign _5414 = _3482 & _5413;
    assign _3538 = { _3528,
                     f_unexp_now };
    assign _3540 = f_amb_now ? _3860 : _3538;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3543 <= _3860;
        else
            _3543 <= _3540;
    end
    assign _5417 = { _3486,
                     _3559,
                     _3543,
                     _5414,
                     _5415,
                     _5416 };
    assign _5419 = { _5417,
                     _2134 };
    assign _5420 = _5412 ^ _5419;
    assign _5421 = _5420[30:0];
    assign _5423 = { _5421,
                     _1827 };
    assign _5428 = _5423 ^ _5427;
    assign _5429 = _5428[30:0];
    assign _5431 = { _5429,
                     _1827 };
    assign _5436 = _5431 ^ _5435;
    assign _5437 = _5436[30:0];
    assign _5439 = { _5437,
                     _1827 };
    assign _5444 = _5439 ^ _5443;
    assign _5445 = _5444[30:0];
    assign _5447 = { _5445,
                     _1827 };
    assign _5452 = _5447 ^ _5451;
    assign _5453 = _5452[30:0];
    assign _5455 = { _5453,
                     _1827 };
    assign _5460 = _5455 ^ _5459;
    assign _5461 = _5460[30:0];
    assign _5463 = { _5461,
                     _1827 };
    assign _5468 = _5463 ^ _5467;
    assign _5469 = _5468[30:0];
    assign _5471 = { _5469,
                     _1827 };
    assign _5476 = _5471 ^ _5475;
    assign _5477 = _5476[30:0];
    assign _5479 = { _5477,
                     _1827 };
    assign _5484 = _5479 ^ _5483;
    assign _5485 = _5484[30:0];
    assign _5487 = { _5485,
                     _1827 };
    assign _5492 = _5487 ^ _5491;
    assign _5493 = _5492[30:0];
    assign _5495 = { _5493,
                     _1827 };
    assign _5500 = _5495 ^ _5499;
    assign _5501 = _5500[30:0];
    assign _5503 = { _5501,
                     _1827 };
    assign _5508 = _5503 ^ _5507;
    assign _5509 = _5508[30:0];
    assign _5511 = { _5509,
                     _1827 };
    assign _5516 = _5511 ^ _5515;
    assign _5517 = _5516[30:0];
    assign _5519 = { _5517,
                     _1827 };
    assign _5524 = _5519 ^ _5523;
    assign _5525 = _5524[30:0];
    assign _5527 = { _5525,
                     _1827 };
    assign _5532 = _5527 ^ _5531;
    assign _5533 = _5532[30:0];
    assign _5535 = { _5533,
                     _1827 };
    assign _5540 = _5535 ^ _5539;
    assign _5541 = _5540[30:0];
    assign _5543 = { _5541,
                     _1827 };
    assign _5548 = _5543 ^ _5547;
    assign _5549 = _5548[30:0];
    assign _5551 = { _5549,
                     _1827 };
    assign _5556 = _5551 ^ _5555;
    assign _5557 = _5556[30:0];
    assign _5559 = { _5557,
                     _1827 };
    assign _5564 = _5559 ^ _5563;
    assign _5565 = _5564[30:0];
    assign _5567 = { _5565,
                     _1827 };
    assign _5572 = _5567 ^ _5571;
    assign _5573 = _5572[30:0];
    assign _5575 = { _5573,
                     _1827 };
    assign _5580 = _5575 ^ _5579;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3559 <= _1827;
        else
            _3559 <= f_viol_now;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3486 <= _1827;
        else
            _3486 <= _2018;
    end
    assign _5409 = _3486 | _3559;
    assign _5581 = _5409 ? _5580 : _5412;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5407 <= _1827;
        else
            _5407 <= f_start_ok;
    end
    assign _5408 = f_start_ok | _5407;
    assign _5583 = _5408 ? _2091 : _5581;
    assign _98 = _5583;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5412 <= _2091;
        else
            _5412 <= _98;
    end
    assign _99 = _5412;
    assign _10851 = _99[7:0];
    assign _10850 = _2185[2:0];
    always @* begin
        case (_10850)
        0:
            _10857 = _10851;
        1:
            _10857 = _10852;
        2:
            _10857 = _10853;
        3:
            _10857 = _10854;
        4:
            _10857 = _10856;
        5:
            _10857 = _1179;
        6:
            _10857 = _3338;
        default:
            _10857 = _1082;
        endcase
    end
    assign _10848 = { _1835,
                      _7454 };
    assign _10846 = { _1835,
                      _7457 };
    assign _10844 = { _1835,
                      _7460 };
    assign _10842 = { _1835,
                      _7463 };
    assign _10840 = { _1835,
                      _7466 };
    assign _10838 = { _1835,
                      _7469 };
    assign _10836 = { _1835,
                      _7472 };
    assign _10834 = { _1835,
                      _7475 };
    assign _10832 = _2185[2:0];
    always @* begin
        case (_10832)
        0:
            _10849 = _10834;
        1:
            _10849 = _10836;
        2:
            _10849 = _10838;
        3:
            _10849 = _10840;
        4:
            _10849 = _10842;
        5:
            _10849 = _10844;
        6:
            _10849 = _10846;
        default:
            _10849 = _10848;
        endcase
    end
    assign _10831 = _2185[3:3];
    assign _10858 = _10831 ? _10857 : _10849;
    assign _100 = _2179;
    assign _10828 = { _1835,
                      _7513 };
    assign _10826 = _101[15:8];
    assign _101 = _5586;
    assign _10825 = _101[7:0];
    assign _5590 = f_slot ? _5589 : _242;
    assign _102 = _5590;
    assign _10823 = _103[23:20];
    assign _10824 = { _4745,
                      _10823 };
    assign _10821 = _103[19:12];
    assign _10819 = _103[11:8];
    assign _10820 = { _4745,
                      _10819 };
    assign _5591 = { _2332,
                     _2260 };
    assign _103 = _5591;
    assign _10817 = _103[7:0];
    assign _10816 = _110[39:32];
    assign _10815 = _110[31:24];
    assign _10814 = _110[23:16];
    assign _10813 = _110[15:8];
    assign _5635 = 8'b00000001;
    assign _5636 = _5630 + _5635;
    assign _5632 = _5630 == _2125;
    assign _5633 = ~ _5632;
    assign _5624 = ~ g_rx_push_0;
    assign _5621 = _2820 == _1835;
    assign _5622 = ~ _5621;
    assign _5618 = _2245 | _1091;
    assign _5615 = ~ _2783;
    assign _5616 = _4545 & _5615;
    assign _5617 = _5616 & _2235;
    assign _5619 = _5617 & _5618;
    assign _5623 = _5619 & _5622;
    assign _5625 = _5623 & _5624;
    assign _5614 = _5610 & _5613;
    assign _5626 = _5614 | _5625;
    assign _5627 = _5626 | _154;
    assign _5634 = _5627 & _5633;
    assign _5637 = _5634 ? _5636 : _5630;
    assign _5639 = _5594 ? _2127 : _5637;
    assign _104 = _5639;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5630 <= _2127;
        else
            _5630 <= _104;
    end
    assign _5687 = _5681 + _5635;
    assign _5683 = _5681 == _2125;
    assign _5684 = ~ _5683;
    assign _5675 = ~ g_rx_push;
    assign _5672 = _3177 == _1835;
    assign _5673 = ~ _5672;
    assign _5669 = _2317 | _1125;
    assign _5666 = ~ _3140;
    assign _5667 = _4491 & _5666;
    assign _5668 = _5667 & _2307;
    assign _5670 = _5668 & _5669;
    assign _5674 = _5670 & _5673;
    assign _5676 = _5674 & _5675;
    assign _5613 = _5598 ? _5612 : _1032;
    assign _5664 = _5661 & _5613;
    assign _5665 = _5663 | _5664;
    assign _5677 = _5665 | _5676;
    assign _5678 = _5677 | _153;
    assign _5685 = _5678 & _5684;
    assign _5688 = _5685 ? _5687 : _5681;
    assign _5690 = _5594 ? _2127 : _5688;
    assign _105 = _5690;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5681 <= _2127;
        else
            _5681 <= _105;
    end
    assign _5733 = _5727 + _5635;
    assign _5729 = _5727 == _2125;
    assign _5730 = ~ _5729;
    assign _5723 = _5720 & _1032;
    assign _5724 = _5722 | _5723;
    assign _5731 = _5724 & _5730;
    assign _5734 = _5731 ? _5733 : _5727;
    assign _5736 = _5594 ? _2127 : _5734;
    assign _106 = _5736;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5727 <= _2127;
        else
            _5727 <= _106;
    end
    assign _5746 = _5740 + _5635;
    assign _5742 = _5740 == _2125;
    assign _5743 = ~ _5742;
    assign _5744 = _5737 & _5743;
    assign _5747 = _5744 ? _5746 : _5740;
    assign _5749 = _5594 ? _2127 : _5747;
    assign _107 = _5749;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5740 <= _2127;
        else
            _5740 <= _107;
    end
    assign _5786 = _5780 + _5635;
    assign _5782 = _5780 == _2125;
    assign _5783 = ~ _5782;
    assign _5777 = f_cov_drop | _5776;
    assign _5784 = _5777 & _5783;
    assign _5787 = _5784 ? _5786 : _5780;
    assign _5760 = _2102[5:5];
    assign _5759 = _5757 == _4745;
    assign _5761 = _5759 ? _5760 : _1827;
    assign _5762 = _5755 ? _5761 : _1827;
    assign _108 = _5762;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5594 <= _1827;
        else
            _5594 <= _108;
    end
    assign _5789 = _5594 ? _2127 : _5787;
    assign _109 = _5789;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5780 <= _2127;
        else
            _5780 <= _109;
    end
    assign _5790 = { _5780,
                     _5740,
                     _5727,
                     _5681,
                     _5630 };
    assign _110 = _5790;
    assign _10812 = _110[7:0];
    assign _10811 = _2185[3:0];
    always @* begin
        case (_10811)
        0:
            _10829 = _10812;
        1:
            _10829 = _10813;
        2:
            _10829 = _10814;
        3:
            _10829 = _10815;
        4:
            _10829 = _10816;
        5:
            _10829 = _10817;
        6:
            _10829 = _10820;
        7:
            _10829 = _10821;
        8:
            _10829 = _10824;
        9:
            _10829 = _102;
        10:
            _10829 = _10825;
        11:
            _10829 = _10826;
        12:
            _10829 = _10828;
        13:
            _10829 = _582;
        14:
            _10829 = _562;
        default:
            _10829 = _100;
        endcase
    end
    assign _10808 = { _3646,
                      _1147 };
    assign _111 = _2283;
    assign _10806 = { _1835,
                      _3574 };
    assign _10803 = _3562[4:0];
    assign _10801 = _3562[5:5];
    assign _10804 = { _10801,
                      _3860,
                      _10803 };
    assign _10800 = 8'b01000000;
    assign _10799 = 8'b00100000;
    assign _10798 = 8'b00100100;
    assign _10797 = 8'b00000101;
    assign _5860 = _5841 | _5859;
    assign _5823 = _5822 & f_tx_empty;
    assign _5861 = _5823 | _5860;
    assign _5866 = _5861 ? _4792 : _5864;
    assign _5868 = _4743 ? _1827 : _5866;
    assign _112 = _5868;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5864 <= _1827;
        else
            _5864 <= _112;
    end
    assign _113 = _5864;
    assign _5884 = _5822 & _5883;
    assign _5889 = _5884 ? _4792 : _5887;
    assign _5891 = _4743 ? _1827 : _5889;
    assign _114 = _5891;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5887 <= _1827;
        else
            _5887 <= _114;
    end
    assign _115 = _5887;
    assign _116 = f_sweeping;
    assign _117 = f_image_valid;
    assign _10796 = { _117,
                      _116,
                      _115,
                      _113,
                      _4745 };
    assign _5898 = 4'b0010;
    assign _5897 = _2185[3:0];
    assign _5899 = _5897 == _5898;
    assign _5900 = _5899 ? _2102 : _3342;
    assign _5901 = _5896 ? _5900 : _3342;
    assign _118 = _5901;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3342 <= _2127;
        else
            _3342 <= _118;
    end
    assign _5903 = 4'b0001;
    assign _5902 = _2185[3:0];
    assign _5904 = _5902 == _5903;
    assign _5905 = _5904 ? _2102 : _3345;
    assign _5906 = _5896 ? _5905 : _3345;
    assign _119 = _5906;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3345 <= _2127;
        else
            _3345 <= _119;
    end
    assign _5907 = _2185[3:0];
    assign _5909 = _5907 == _4745;
    assign _5910 = _5909 ? _2102 : _3348;
    assign _5911 = _5896 ? _5910 : _3348;
    assign _120 = _5911;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3348 <= _2127;
        else
            _3348 <= _120;
    end
    assign _10794 = _2185[3:0];
    always @* begin
        case (_10794)
        0:
            _10809 = _3348;
        1:
            _10809 = _3345;
        2:
            _10809 = _3342;
        3:
            _10809 = _10796;
        4:
            _10809 = _10797;
        5:
            _10809 = _10798;
        6:
            _10809 = _10799;
        7:
            _10809 = _10800;
        8:
            _10809 = _10376;
        9:
            _10809 = _10384;
        10:
            _10809 = _10392;
        11:
            _10809 = _10400;
        12:
            _10809 = _10804;
        13:
            _10809 = _10806;
        14:
            _10809 = _111;
        default:
            _10809 = _10808;
        endcase
    end
    assign _10792 = _123[15:8];
    assign _5947 = _5945 ? _4827 : _5918;
    assign _5915 = 3'b010;
    assign _5917 = f_lane0_out ? _4756 : _5915;
    assign _5918 = _4527 ? _5917 : _5914;
    assign _5948 = _2702 ? _5947 : _5918;
    assign _5950 = _2769 ? _1835 : _5948;
    assign _5952 = _4545 ? _1835 : _5950;
    assign _121 = _5952;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5914 <= _1835;
        else
            _5914 <= _121;
    end
    assign _5995 = { _1091,
                     _1099,
                     _1107,
                     _1115,
                     gnd,
                     _5914 };
    assign _5988 = _5986 ? _4827 : _5959;
    assign _5958 = f_lane1_out ? _4756 : _5915;
    assign _5959 = _4473 ? _5958 : _5955;
    assign _5989 = _3059 ? _5988 : _5959;
    assign _5991 = _3126 ? _1835 : _5989;
    assign _5993 = _4491 ? _1835 : _5991;
    assign _122 = _5993;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5955 <= _1835;
        else
            _5955 <= _122;
    end
    assign _5994 = { _1125,
                     _1133,
                     _1154,
                     _1171,
                     gnd,
                     _5955 };
    assign _5996 = { _5994,
                     _5995 };
    assign _123 = _5996;
    assign _10791 = _123[7:0];
    assign _10790 = _6002[23:16];
    assign _10789 = _6002[15:8];
    assign _6012 = _126[31:8];
    assign _6009 = 16'b0000000000001000;
    assign _6010 = _2185 == _6009;
    assign _6007 = _2086 == _1835;
    assign _6005 = _2078 & _2083;
    assign _6008 = _6005 & _6007;
    assign _6011 = _6008 & _6010;
    assign _6013 = _6011 ? _6012 : _6002;
    assign _6014 = _6004 ? _6013 : _6002;
    assign _6015 = _5999 ? _6014 : _6002;
    assign _124 = _6015;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6002 <= _587;
        else
            _6002 <= _124;
    end
    assign _10788 = _6002[7:0];
    assign _6016 = 32'b00000000000000000000000000000001;
    assign _6017 = ts_reg + _6016;
    assign _125 = _6017;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            ts_reg <= _2091;
        else
            ts_reg <= _125;
    end
    assign _126 = ts_reg;
    assign _10787 = _126[7:0];
    assign _3477 = f_slot ? _3476 : _461;
    assign _127 = _3477;
    assign _10786 = { _3860,
                      _127 };
    assign _6117 = _6113 ? _6105 : _6116;
    assign _6119 = _4743 ? _1835 : _6117;
    assign _128 = _6119;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6116 <= _1835;
        else
            _6116 <= _128;
    end
    assign _129 = _6116;
    assign _6112 = ~ _6111;
    assign _6102 = _6043 ? _4827 : _5915;
    assign _6098 = 3'b011;
    assign _6099 = _6071 ? _6098 : _4756;
    assign _6103 = _6063 ? _6102 : _6099;
    assign _6094 = 3'b101;
    assign _6093 = 3'b110;
    assign _6095 = _6083 ? _6094 : _6093;
    assign _6096 = _6088 ? _6095 : _4820;
    assign _6104 = _6079 ? _6103 : _6096;
    assign _6087 = _6086 & _5598;
    assign _6080 = _2205 | _2155;
    assign _6081 = _6080 | _6051;
    assign _6082 = _6081 | _3251;
    assign _6083 = f_sweeping & _6082;
    assign _6088 = _6083 | _6087;
    assign _6089 = _6088 | _3262;
    assign _6073 = _3939 & _2022;
    assign _6074 = ~ _6073;
    assign _6072 = f_image_valid & _3937;
    assign _6075 = _6072 & _6074;
    assign _6076 = ~ _6075;
    assign _6077 = _3895 & _6076;
    assign _6069 = _6066[1:1];
    assign _6070 = _6069 & _2318;
    assign _6127 = _2185[5:5];
    assign _6129 = _6127 == _1827;
    assign _6131 = _6129 ? _2118 : _3860;
    assign _6124 = _2185[5:5];
    assign _6126 = _6124 == _4792;
    assign _6133 = _6126 ? _2119 : _6131;
    assign _6134 = _6122 ? _6133 : _3860;
    assign _130 = _6134;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6066 <= _3860;
        else
            _6066 <= _130;
    end
    assign _6067 = _6066[0:0];
    assign _6068 = _6067 & _2246;
    assign _6071 = _6068 | _6070;
    assign _6078 = _6071 | _6077;
    assign _131 = _585;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tw_v <= _1827;
        else
            f_tw_v <= _131;
    end
    assign _6060 = _2155 | _6051;
    assign _6061 = _6060 & f_tw_v;
    assign _132 = f_s1_v;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_s2_v <= _1827;
        else
            f_s2_v <= _132;
    end
    assign _6056 = f_s1_v | f_s2_v;
    assign _6057 = _6056 | f_wt_v;
    assign _6055 = _2155 & _542;
    assign _6058 = _6055 & _6057;
    assign _6053 = ~ _542;
    assign _6050 = _2086 == _5915;
    assign _6045 = _2070 == _1835;
    assign _6046 = _5999 & _6045;
    assign _6047 = _6046 & _2078;
    assign _6048 = _6047 & _2083;
    assign _6051 = _6048 & _6050;
    assign _2186 = _2185[1:0];
    assign _2188 = _2186 == _3878;
    assign _6137 = _2188 ? _4792 : _1827;
    assign _2088 = _2086 == _5915;
    assign _2089 = _2085 & _2088;
    assign _6138 = _2089 ? _6137 : _1827;
    assign _133 = _6138;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2155 <= _1827;
        else
            _2155 <= _133;
    end
    assign _6052 = _2155 | _6051;
    assign _6054 = _6052 & _6053;
    assign _6059 = _6054 | _6058;
    assign _6062 = _6059 | _6061;
    assign _6042 = ~ _542;
    assign _6144 = 16'b0000000001010010;
    assign _6145 = _2185 == _6144;
    assign _6141 = 16'b0000000001010001;
    assign _6142 = _2185 == _6141;
    assign _6139 = 16'b0000000001010000;
    assign _6140 = _2185 == _6139;
    assign _6143 = _6140 | _6142;
    assign _6146 = _6143 | _6145;
    assign _6147 = _4731 & _6146;
    assign _6150 = _6147 ? _4792 : _1827;
    assign _134 = _6150;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6040 <= _1827;
        else
            _6040 <= _134;
    end
    assign _6153 = 16'b0000000001001001;
    assign _6154 = _2185 == _6153;
    assign _6151 = 16'b0000000001001000;
    assign _6152 = _2185 == _6151;
    assign _6155 = _6152 | _6154;
    assign _6156 = _4731 & _6155;
    assign _6159 = _6156 ? _4792 : _1827;
    assign _135 = _6159;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6036 <= _1827;
        else
            _6036 <= _135;
    end
    assign _6021 = _2205 | _6020;
    assign _6025 = _6021 | _6024;
    assign _6029 = _6025 | _6028;
    assign _6033 = _6029 | _6032;
    assign _6037 = _6033 | _6036;
    assign _6041 = _6037 | _6040;
    assign _6043 = _6041 & _6042;
    assign _6063 = _6043 | _6062;
    assign _6079 = _6063 | _6078;
    assign _6090 = _6079 | _6089;
    assign _6105 = _6090 ? _6104 : _1835;
    assign _6107 = _6105 == _1835;
    assign _6108 = ~ _6107;
    assign _6113 = _6108 & _6112;
    assign _6161 = _6113 ? _4792 : _6111;
    assign _6163 = _4743 ? _1827 : _6161;
    assign _136 = _6163;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6111 <= _1827;
        else
            _6111 <= _136;
    end
    assign _137 = _6111;
    assign _138 = f_tx_empty;
    assign _6217 = _3948 ? _1827 : _6215;
    assign _5775 = ~ _583;
    assign _6165 = _2179 + _5635;
    assign _6166 = _585 ? _6165 : _2179;
    assign _6168 = _3948 ? _2127 : _6166;
    assign _139 = _6168;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2179 <= _2127;
        else
            _2179 <= _139;
    end
    assign _6175 = _2179 == _2125;
    assign _6177 = _6175 ? _4792 : tr_full;
    assign _583 = _582[6:6];
    assign _579 = ~ tr_full;
    assign _584 = _579 | _583;
    assign _572 = 24'b111111111111111111111111;
    assign _6171 = 24'b000000000000000000000001;
    assign _6170 = f_tr_gap + _6171;
    assign _6172 = _575 ? _6171 : _6170;
    assign _6173 = _544 ? _6172 : f_tr_gap;
    assign _140 = _6173;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tr_gap <= _587;
        else
            f_tr_gap <= _140;
    end
    assign _573 = f_tr_gap == _572;
    assign _568 = f_tr_first | _567;
    assign _574 = _568 | _573;
    assign _575 = _544 & _574;
    assign _585 = _575 & _584;
    assign _6178 = _585 ? _6177 : tr_full;
    assign _6180 = _3948 ? _1827 : _6178;
    assign _141 = _6180;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            tr_full <= _1827;
        else
            tr_full <= _141;
    end
    assign _6187 = 4'b1110;
    assign _6186 = _2185[3:0];
    assign _6188 = _6186 == _6187;
    assign _6183 = _2185[4:4];
    assign _6184 = ~ _6183;
    assign _6181 = _2185[5:5];
    assign _6182 = _4735 & _6181;
    assign _6185 = _6182 & _6184;
    assign _6189 = _6185 & _6188;
    assign _6190 = _6189 ? _2102 : _562;
    assign _142 = _6190;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _562 <= _2125;
        else
            _562 <= _142;
    end
    assign _559 = f_pins_s ^ _558;
    assign _563 = _559 & _562;
    assign _565 = _563 == _2127;
    assign _566 = ~ _565;
    assign _6192 = _544 ? _1827 : f_tr_first;
    assign _6194 = _3948 ? _4792 : _6192;
    assign _143 = _6194;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tr_first <= _1827;
        else
            f_tr_first <= _143;
    end
    assign _548 = ~ f_tr_first;
    assign _543 = ~ _542;
    assign _544 = f_tr_on & _543;
    assign _549 = _544 & _548;
    assign _567 = _549 & _566;
    assign _5774 = _567 & tr_full;
    assign _5776 = _5774 & _5775;
    assign _5772 = ~ _5771;
    assign _5765 = f_s1_v | f_wt_v;
    assign _1808 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1806 = f_adjage0;
        1:
            _1806 = f_adjage1;
        2:
            _1806 = f_adjage2;
        default:
            _1806 = f_adjage3;
        endcase
    end
    assign _6201 = _1815 == _1822;
    assign _6197 = _1815[12:0];
    always @* begin
        case (f_winner)
        0:
            _1814 = _635;
        1:
            _1814 = _1337;
        2:
            _1814 = _1550;
        default:
            _1814 = _1813;
        endcase
    end
    always @* begin
        case (_1814)
        0:
            _1815 = f_clk0;
        1:
            _1815 = _456;
        2:
            _1815 = _428;
        default:
            _1815 = _428;
        endcase
    end
    assign _6196 = _1812 < _1815;
    assign _6199 = _6196 ? _1818 : _6197;
    assign _6202 = { f_cov_addr,
                     _6199,
                     _6201,
                     _1806 };
    assign _6203 = _5771 ? _6202 : f_wt_d;
    assign _144 = _6203;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_wt_d <= _1808;
        else
            f_wt_d <= _144;
    end
    assign _6204 = f_wt_d[24:17];
    assign _6205 = _599 ? _6204 : f_cov_addr;
    assign _145 = _6205;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_s1_addr <= _2127;
        else
            f_s1_addr <= _145;
    end
    assign _2044 = f_winner[0:0];
    assign _2041 = f_slot ? _2040 : _2037;
    assign _2042 = _2034 + _2041;
    assign _2033 = f_slot ? _2032 : _2114;
    assign _2028 = { gnd,
                     _461 };
    assign _2034 = _2028 + _2033;
    assign _2027 = f_winner[1:1];
    assign _2043 = _2027 ? _2042 : _2034;
    assign f_cov_addr = { _2043,
                          _2044 };
    assign _2049 = f_cov_addr == f_s1_addr;
    assign _6210 = ~ f_s1_v;
    assign _6206 = ~ _599;
    assign _6207 = f_wt_v & _6206;
    assign _598 = ~ f_s1_v;
    assign _599 = f_wt_v & _598;
    assign _5769 = ~ f_wt_v;
    assign _5770 = _5769 | _599;
    assign _5767 = _533[4:4];
    assign _5768 = _5766 & _5767;
    assign _5771 = _5768 & _5770;
    assign _6208 = _5771 | _6207;
    assign _146 = _6208;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_wt_v <= _1827;
        else
            f_wt_v <= _146;
    end
    assign _6209 = f_cov_fire | f_wt_v;
    assign _6211 = _6209 & _6210;
    assign _147 = _6211;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_s1_v <= _1827;
        else
            f_s1_v <= _147;
    end
    assign _2026 = f_cov_fire & f_s1_v;
    assign _2050 = _2026 & _2049;
    assign _5763 = ~ _2050;
    assign _6212 = _3948 ? _3939 : f_tr_on;
    assign _148 = _6212;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tr_on <= _1827;
        else
            f_tr_on <= _148;
    end
    assign _2024 = ~ f_tr_on;
    assign _2023 = _2018 & _2022;
    assign f_cov_fire = _2023 & _2024;
    assign _5764 = f_cov_fire & _5763;
    assign _5766 = _5764 & _5765;
    assign f_cov_drop = _5766 & _5772;
    assign _6213 = f_cov_drop | _5776;
    assign _6215 = _6213 ? _4792 : _3549;
    assign _6218 = f_start_ok ? _6217 : _6215;
    assign _149 = _6218;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3549 <= _1827;
        else
            _3549 <= _149;
    end
    assign _150 = _3549;
    assign _6225 = _3948 ? _1827 : _6223;
    assign _5737 = _312 & _3838;
    assign _6223 = _5737 ? _4792 : _6221;
    assign _6226 = f_start_ok ? _6225 : _6223;
    assign _151 = _6226;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6221 <= _1827;
        else
            _6221 <= _151;
    end
    assign _152 = _6221;
    assign _6241 = _3948 ? _1827 : _6239;
    assign _6227 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _6227;
    assign _153 = f_pkt_drop1;
    assign _6229 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _6229;
    assign _154 = f_pkt_drop0;
    assign _6236 = _154 | _153;
    assign _6234 = _422 & _5612;
    assign _5721 = ~ _5720;
    assign _5714 = f_eng_wait & f_eng_push;
    assign _5722 = _5714 & _5721;
    assign _5662 = ~ _5661;
    assign _5658 = _5642 & _5657;
    assign _5663 = _5658 & _5662;
    assign _6231 = _5663 | _5722;
    assign _155 = _6231;
    assign _6232 = f_rx_push & _1032;
    assign _6233 = _6232 | _155;
    assign _6235 = _6233 | _6234;
    assign _6237 = _6235 | _6236;
    assign _6239 = _6237 ? _4792 : _3546;
    assign _6242 = f_start_ok ? _6241 : _6239;
    assign _156 = _6242;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3546 <= _1827;
        else
            _3546 <= _156;
    end
    assign _157 = _3546;
    assign _10784 = { _157,
                      _152,
                      _150,
                      _138,
                      _137,
                      _129 };
    assign _6243 = 4'b0100;
    assign _6244 = _5757 == _6243;
    assign _6245 = _6244 ? _2102 : _3335;
    assign _6246 = _5755 ? _6245 : _3335;
    assign _158 = _6246;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3335 <= _2127;
        else
            _3335 <= _158;
    end
    assign _10783 = { _3860,
                      _3907 };
    assign _10781 = { _1196,
                      _3902 };
    assign _3552 = f_slot ? _538 : _505;
    assign _3554 = _3552 == _2118;
    assign _159 = _3554;
    assign _160 = _5612;
    assign _161 = _3581;
    assign _10779 = ~ _161;
    assign _162 = _3638;
    assign _10778 = ~ _162;
    assign _3505 = f_slot ? _3504 : _450;
    assign _3501 = f_slot ? _3500 : _432;
    assign _3497 = f_slot ? _3496 : _430;
    assign _3493 = f_slot ? _3492 : _471;
    assign _3506 = { _3493,
                     _3497,
                     _3501,
                     _3505 };
    assign _3507 = _3506[51:51];
    assign _3487 = f_slot ? _538 : _505;
    assign _3489 = _3487 == _2119;
    assign _3508 = _3489 & _3507;
    assign _163 = _3508;
    assign _6262 = _3948 ? _1827 : _6260;
    assign _6255 = f_rec[52:52];
    assign _6256 = f_entry_now & _6255;
    assign _6258 = _6256 ? _4792 : _3589;
    assign _6249 = _2102[2:2];
    assign _6248 = _5757 == _4745;
    assign _6250 = _6248 ? _6249 : _1827;
    assign _6251 = _5755 ? _6250 : _1827;
    assign _164 = _6251;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6254 <= _1827;
        else
            _6254 <= _164;
    end
    assign _6260 = _6254 ? _1827 : _6258;
    assign _6263 = f_start_ok ? _6262 : _6260;
    assign _165 = _6263;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3589 <= _1827;
        else
            _3589 <= _165;
    end
    assign _3585 = _534 & _191;
    assign _6280 = _167 + _4827;
    assign _6278 = _167 - _4827;
    assign _6281 = _3840 ? _6280 : _6278;
    assign _3850 = ~ _3581;
    assign _6269 = _2185[2:0];
    assign _6271 = _6269 == _6094;
    assign _6267 = _2086 == _6098;
    assign _6268 = _6265 & _6267;
    assign _6272 = _6268 & _6271;
    assign _6275 = _6272 ? _4792 : _1827;
    assign _166 = _6275;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3849 <= _1827;
        else
            _3849 <= _166;
    end
    assign _3851 = _3849 & _3850;
    assign _3838 = _167 == _4756;
    assign _3839 = ~ _3838;
    assign _3840 = _312 & _3839;
    assign _6276 = _3840 ^ _3851;
    assign _6282 = _6276 ? _6281 : _167;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6285 <= _1835;
        else
            _6285 <= _6282;
    end
    assign _167 = _6285;
    assign _3581 = _167 == _1835;
    assign _3582 = ~ _3581;
    assign _6289 = _2102[4:0];
    assign _6287 = 4'b1101;
    assign _6286 = _2185[3:0];
    assign _6288 = _6286 == _6287;
    assign _6290 = _6288 ? _6289 : _3574;
    assign _6291 = _5896 ? _6290 : _3574;
    assign _168 = _6291;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3574 <= _3646;
        else
            _3574 <= _168;
    end
    assign _3575 = { gnd,
                     _3574 };
    assign _3576 = _3575 < _423;
    assign _3577 = ~ _3576;
    assign _3571 = _3562[5:5];
    assign _3578 = _3571 & _3577;
    assign _3561 = 6'b000000;
    assign _6296 = _2102[4:0];
    assign _6295 = _2102[7:7];
    assign _6297 = { _6295,
                     _6296 };
    assign _6293 = 4'b1100;
    assign _6292 = _2185[3:0];
    assign _6294 = _6292 == _6293;
    assign _6298 = _6294 ? _6297 : _3562;
    assign _6299 = _5896 ? _6298 : _3562;
    assign _169 = _6299;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3562 <= _3561;
        else
            _3562 <= _169;
    end
    assign _3563 = _3562[4:0];
    assign _3565 = _3563 == _3646;
    assign _3567 = _3565 ? _3652 : _3563;
    assign _3568 = { gnd,
                     _3567 };
    assign _3569 = f_rx_rc < _3568;
    assign _3570 = ~ _3569;
    assign _3579 = _3570 | _3578;
    assign _3583 = _3579 | _3582;
    assign _3584 = _3583 | _188;
    assign _3586 = _3584 | _3585;
    assign _3590 = _3586 | _3589;
    assign _170 = _3590;
    assign _171 = _188;
    assign _3509 = f_slot ? _538 : _505;
    assign _3511 = _3509 == _3860;
    assign _3512 = ~ _3511;
    assign _172 = _3512;
    assign _10780 = { _172,
                      _171,
                      _170,
                      _163,
                      _10778,
                      _10779,
                      _160,
                      _159 };
    assign _10777 = _2185[3:0];
    always @* begin
        case (_10777)
        0:
            _10793 = _10780;
        1:
            _10793 = _2021;
        2:
            _10793 = _10781;
        3:
            _10793 = _10783;
        4:
            _10793 = _3335;
        5:
            _10793 = _1074;
        6:
            _10793 = _10784;
        7:
            _10793 = _10786;
        8:
            _10793 = _10787;
        9:
            _10793 = _10788;
        10:
            _10793 = _10789;
        11:
            _10793 = _10790;
        12:
            _10793 = _10791;
        13:
            _10793 = _10792;
        14:
            _10793 = _7670;
        default:
            _10793 = _7663;
        endcase
    end
    assign _10776 = _2185[4:4];
    assign _10810 = _10776 ? _10809 : _10793;
    assign _10775 = _2185[5:5];
    assign _10830 = _10775 ? _10829 : _10810;
    assign _10773 = _2185[4:4];
    assign _10772 = _2185[5:5];
    assign _10774 = _10772 & _10773;
    assign _10859 = _10774 ? _10858 : _10830;
    assign _173 = _2040;
    assign _10768 = { gnd,
                      _173 };
    assign _174 = _2032;
    assign _10767 = { gnd,
                      _174 };
    assign _175 = _2037;
    assign _10766 = { gnd,
                      _175 };
    assign _10765 = _2185[1:0];
    always @* begin
        case (_10765)
        0:
            _10770 = _10766;
        1:
            _10770 = _10767;
        2:
            _10770 = _10768;
        default:
            _10770 = _2127;
        endcase
    end
    assign _10761 = _2384[3:0];
    assign _10759 = _2384[5:4];
    assign _10762 = { _10759,
                      _3860,
                      _10761 };
    assign _6311 = _6305 + _5903;
    assign _6307 = _6305 == _4801;
    assign _6308 = ~ _6307;
    assign _6309 = f_tb_lost & _6308;
    assign _6312 = _6309 ? _6311 : _6305;
    assign _6314 = _6300 ? _4745 : _6312;
    assign _176 = _6314;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6305 <= _4745;
        else
            _6305 <= _176;
    end
    assign _177 = _6305;
    assign _6301 = ~ f_tb_acc;
    assign f_tb_lost = _3223 & _6301;
    assign _6319 = ~ f_tb_ok;
    assign _6315 = f_tb_load & _3219;
    assign _6320 = _6315 & _6319;
    assign _6321 = _6320 | f_tb_lost;
    assign _6326 = _6321 ? _4792 : _6324;
    assign _6328 = _6300 ? _1827 : _6326;
    assign _178 = _6328;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6324 <= _1827;
        else
            _6324 <= _178;
    end
    assign _179 = _6324;
    assign _10757 = { _179,
                      _1835,
                      _177 };
    assign _10752 = _181[2:0];
    assign _6540 = { f_slot,
                     _1835 };
    assign _6538 = { f_slot,
                     _4827 };
    assign _6541 = _6336 ? _6540 : _6538;
    assign _6535 = { f_slot,
                     _5915 };
    assign _6533 = { f_slot,
                     _6098 };
    assign _6536 = _6348 ? _6535 : _6533;
    assign _6542 = _6342 ? _6541 : _6536;
    assign _6529 = { f_slot,
                     _4756 };
    assign _6527 = { f_slot,
                     _6094 };
    assign _6530 = _6424 ? _6529 : _6527;
    assign _6522 = _1020[2:2];
    assign _6524 = { _6522,
                     _4827 };
    assign _6519 = _1020[2:2];
    assign _6521 = { _6519,
                     _5915 };
    assign _6525 = _6455 ? _6524 : _6521;
    assign _6531 = _6444 ? _6530 : _6525;
    assign _6543 = _6395 ? _6542 : _6531;
    assign _6515 = _1020[3:3];
    assign _6517 = { _6515,
                     _4827 };
    assign _6512 = _1020[3:3];
    assign _6514 = { _6512,
                     _5915 };
    assign _6518 = _6485 ? _6517 : _6514;
    assign _6544 = _6474 ? _6543 : _6518;
    assign _6545 = _6508 ? _6544 : _6511;
    assign _6547 = _4743 ? _4745 : _6545;
    assign _180 = _6547;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6511 <= _4745;
        else
            _6511 <= _180;
    end
    assign _181 = _6511;
    assign _10750 = _181[3:3];
    assign _6507 = ~ _6506;
    assign _6495 = _1020[3:3];
    assign _6494 = _1020[0:0];
    assign _6496 = _6494 ^ _6495;
    assign _6497 = _534 & _6496;
    assign _6498 = ~ _6497;
    assign _6490 = _1020[3:3];
    assign _6489 = _1020[1:1];
    assign _6491 = _6489 ^ _6490;
    assign _6492 = _534 & _6491;
    assign _6493 = ~ _6492;
    assign _6499 = _5598 ? _6498 : _6493;
    assign _6500 = ~ _6499;
    assign _6486 = _2303 & _2307;
    assign _6487 = ~ _6486;
    assign _6488 = _3187 & _6487;
    assign _6501 = _6488 & _6500;
    assign _6480 = _1020[3:3];
    assign _6479 = _1020[0:0];
    assign _6481 = _6479 ^ _6480;
    assign _6482 = _534 & _6481;
    assign _6483 = ~ _6482;
    assign _6484 = ~ _6483;
    assign _6475 = ~ _2307;
    assign _6476 = _2303 & _6475;
    assign _6477 = ~ _6476;
    assign _5847 = _3161 & _5846;
    assign _5859 = _5847 & _5858;
    assign _6478 = _5859 & _6477;
    assign _6485 = _6478 & _6484;
    assign _6502 = _6485 | _6501;
    assign _6465 = _1020[2:2];
    assign _6464 = _1020[0:0];
    assign _6466 = _6464 ^ _6465;
    assign _6467 = _534 & _6466;
    assign _6468 = ~ _6467;
    assign _6460 = _1020[2:2];
    assign _6459 = _1020[1:1];
    assign _6461 = _6459 ^ _6460;
    assign _6462 = _534 & _6461;
    assign _6463 = ~ _6462;
    assign _6469 = _5598 ? _6468 : _6463;
    assign _6470 = ~ _6469;
    assign _6456 = _2231 & _2235;
    assign _6457 = ~ _6456;
    assign _6458 = _2830 & _6457;
    assign _6471 = _6458 & _6470;
    assign _6450 = _1020[2:2];
    assign _6449 = _1020[0:0];
    assign _6451 = _6449 ^ _6450;
    assign _6452 = _534 & _6451;
    assign _6453 = ~ _6452;
    assign _6454 = ~ _6453;
    assign _6445 = ~ _2235;
    assign _6446 = _2231 & _6445;
    assign _6447 = ~ _6446;
    assign _5829 = _2804 & _5828;
    assign _5841 = _5829 & _5840;
    assign _6448 = _5841 & _6447;
    assign _6455 = _6448 & _6454;
    assign _6472 = _6455 | _6471;
    assign _6440 = _5795 == _3878;
    assign _6438 = f_tb_home | f_tb_addr;
    assign _6441 = _6438 & _6440;
    assign _6442 = ~ _6441;
    assign _6436 = ~ _3219;
    assign _6437 = _6435 & _6436;
    assign _6443 = _6437 & _6442;
    assign _6418 = _1020[3:3];
    assign _6419 = _6418 ^ f_slot;
    assign _6420 = _534 & _6419;
    assign _6421 = ~ _6420;
    assign _6422 = ~ _6421;
    assign _6416 = f_lane_cmd == _4820;
    assign _6417 = _2018 & _6416;
    assign _6423 = _6417 & _6422;
    assign _6408 = _1020[3:3];
    assign _6409 = _6408 ^ f_slot;
    assign _6410 = _534 & _6409;
    assign _6411 = ~ _6410;
    assign _6412 = ~ _6411;
    assign _6406 = f_lane_cmd == _6093;
    assign _6407 = _2018 & _6406;
    assign _6413 = _6407 & _6412;
    assign _6399 = _1020[3:3];
    assign _6400 = _6399 ^ f_slot;
    assign _6401 = _534 & _6400;
    assign _6402 = ~ _6401;
    assign _6403 = ~ _6402;
    assign _6397 = f_lane_cmd == _6094;
    assign _6398 = _2018 & _6397;
    assign _6404 = _6398 & _6403;
    assign _6414 = _6404 | _6413;
    assign _6424 = _6414 | _6423;
    assign _6444 = _6424 | _6443;
    assign _6473 = _6444 | _6472;
    assign _6386 = _1020[2:2];
    assign _6387 = _6386 ^ f_slot;
    assign _6388 = _534 & _6387;
    assign _6389 = ~ _6388;
    assign _6390 = ~ _6389;
    assign _6384 = f_lane_cmd == _6098;
    assign _6385 = _2018 & _6384;
    assign _6391 = _6385 & _6390;
    assign _6376 = _1020[2:2];
    assign _6377 = _6376 ^ f_slot;
    assign _6378 = _534 & _6377;
    assign _6379 = ~ _6378;
    assign _6380 = ~ _6379;
    assign _6374 = f_lane_cmd == _5915;
    assign _6375 = _2018 & _6374;
    assign _6381 = _6375 & _6380;
    assign _6367 = _1020[2:2];
    assign _6368 = _6367 ^ f_slot;
    assign _6369 = _534 & _6368;
    assign _6370 = ~ _6369;
    assign _6371 = ~ _6370;
    assign _6365 = f_lane_cmd == _4827;
    assign _6366 = _2018 & _6365;
    assign _6372 = _6366 & _6371;
    assign _6382 = _6372 | _6381;
    assign _6392 = _6382 | _6391;
    assign _6358 = _1020[2:2];
    assign _6359 = _6358 ^ f_slot;
    assign _6360 = _534 & _6359;
    assign _6361 = ~ _6360;
    assign _6362 = ~ _6361;
    assign _6352 = _1020[3:3];
    assign _6353 = _6352 ^ f_slot;
    assign _6354 = _534 & _6353;
    assign _6355 = ~ _6354;
    assign _6356 = ~ _6355;
    assign _6350 = f_lane_cmd == _4756;
    assign _6351 = _2018 & _6350;
    assign _6357 = _6351 & _6356;
    assign _6363 = _6357 & _6362;
    assign _6393 = _6363 | _6392;
    assign _6346 = _204 == _2118;
    assign _6347 = ~ _6346;
    assign _6343 = ~ _1036;
    assign _6344 = _5709 & _6343;
    assign _6348 = _6344 & _6347;
    assign _6394 = _6348 | _6393;
    assign _6340 = ~ _1028;
    assign _6338 = ~ f_tb_load;
    assign _6337 = f_act_en & _5802;
    assign _6339 = _6337 & _6338;
    assign _6341 = _6339 & _6340;
    assign _4153 = { f_slot,
                     f_slot };
    assign _4154 = { _4153,
                     _4153 };
    assign _4155 = { _4154,
                     _4154 };
    assign _4156 = _3324 ^ _4155;
    assign _4150 = { _534,
                     _534 };
    assign _4151 = { _4150,
                     _4150 };
    assign _4152 = { _4151,
                     _4151 };
    assign _4157 = _4152 & _4156;
    assign _4158 = ~ _4157;
    assign _6331 = ~ _4158;
    assign _4445 = _4444[3:0];
    assign _4447 = { _4445,
                     _4745 };
    assign _4441 = _4440[5:0];
    assign _4443 = { _4441,
                     _3860 };
    assign _4437 = _4436[6:0];
    assign _4439 = { _4437,
                     _1827 };
    assign _4434 = 8'b00001111;
    assign _4433 = 8'b00000011;
    always @* begin
        case (_4431)
        0:
            _4436 = _5635;
        1:
            _4436 = _4433;
        2:
            _4436 = _4434;
        default:
            _4436 = _2125;
        endcase
    end
    assign _4426 = f_w_tx_pin[0:0];
    assign _4440 = _4426 ? _4439 : _4436;
    assign _4425 = f_w_tx_pin[1:1];
    assign _4444 = _4425 ? _4443 : _4440;
    assign _4424 = f_w_tx_pin[2:2];
    assign _4448 = _4424 ? _4447 : _4444;
    assign _4411 = ~ f_entry_now;
    assign f_a_tx_en = _4411 & _4416;
    assign _4449 = f_a_tx_en ? _4448 : _2127;
    assign _4144 = _4115[1:0];
    assign _4146 = _4144 == _3860;
    assign _4147 = ~ _4146;
    assign _4140 = _4115[3:2];
    assign _4142 = _4140 == _3860;
    assign _4143 = ~ _4142;
    assign _4136 = _4115[5:4];
    assign _4138 = _4136 == _3860;
    assign _4139 = ~ _4138;
    assign _4132 = _4115[7:6];
    assign _4134 = _4132 == _3860;
    assign _4135 = ~ _4134;
    assign _4128 = _4115[9:8];
    assign _4130 = _4128 == _3860;
    assign _4131 = ~ _4130;
    assign _4124 = _4115[11:10];
    assign _4126 = _4124 == _3860;
    assign _4127 = ~ _4126;
    assign _4120 = _4115[13:12];
    assign _4122 = _4120 == _3860;
    assign _4123 = ~ _4122;
    assign _4115 = f_rec[15:0];
    assign _4116 = _4115[15:14];
    assign _4118 = _4116 == _3860;
    assign _4119 = ~ _4118;
    assign _4148 = { _4119,
                     _4123,
                     _4127,
                     _4131,
                     _4135,
                     _4139,
                     _4143,
                     _4147 };
    assign _4109 = _4080[1:0];
    assign _4111 = _4109 == _3860;
    assign _4112 = ~ _4111;
    assign _4105 = _4080[3:2];
    assign _4107 = _4105 == _3860;
    assign _4108 = ~ _4107;
    assign _4101 = _4080[5:4];
    assign _4103 = _4101 == _3860;
    assign _4104 = ~ _4103;
    assign _4097 = _4080[7:6];
    assign _4099 = _4097 == _3860;
    assign _4100 = ~ _4099;
    assign _4093 = _4080[9:8];
    assign _4095 = _4093 == _3860;
    assign _4096 = ~ _4095;
    assign _4089 = _4080[11:10];
    assign _4091 = _4089 == _3860;
    assign _4092 = ~ _4091;
    assign _4085 = _4080[13:12];
    assign _4087 = _4085 == _3860;
    assign _4088 = ~ _4087;
    assign _4080 = _1281[77:62];
    assign _4081 = _4080[15:14];
    assign _4083 = _4081 == _3860;
    assign _4084 = ~ _4083;
    assign _4113 = { _4084,
                     _4088,
                     _4092,
                     _4096,
                     _4100,
                     _4104,
                     _4108,
                     _4112 };
    assign _4075 = _4046[1:0];
    assign _4077 = _4075 == _3860;
    assign _4078 = ~ _4077;
    assign _4071 = _4046[3:2];
    assign _4073 = _4071 == _3860;
    assign _4074 = ~ _4073;
    assign _4067 = _4046[5:4];
    assign _4069 = _4067 == _3860;
    assign _4070 = ~ _4069;
    assign _4063 = _4046[7:6];
    assign _4065 = _4063 == _3860;
    assign _4066 = ~ _4065;
    assign _4059 = _4046[9:8];
    assign _4061 = _4059 == _3860;
    assign _4062 = ~ _4061;
    assign _4055 = _4046[11:10];
    assign _4057 = _4055 == _3860;
    assign _4058 = ~ _4057;
    assign _4051 = _4046[13:12];
    assign _4053 = _4051 == _3860;
    assign _4054 = ~ _4053;
    assign _4046 = _1269[77:62];
    assign _4047 = _4046[15:14];
    assign _4049 = _4047 == _3860;
    assign _4050 = ~ _4049;
    assign _4079 = { _4050,
                     _4054,
                     _4058,
                     _4062,
                     _4066,
                     _4070,
                     _4074,
                     _4078 };
    assign _4041 = _4012[1:0];
    assign _4043 = _4041 == _3860;
    assign _4044 = ~ _4043;
    assign _4037 = _4012[3:2];
    assign _4039 = _4037 == _3860;
    assign _4040 = ~ _4039;
    assign _4033 = _4012[5:4];
    assign _4035 = _4033 == _3860;
    assign _4036 = ~ _4035;
    assign _4029 = _4012[7:6];
    assign _4031 = _4029 == _3860;
    assign _4032 = ~ _4031;
    assign _4025 = _4012[9:8];
    assign _4027 = _4025 == _3860;
    assign _4028 = ~ _4027;
    assign _4021 = _4012[11:10];
    assign _4023 = _4021 == _3860;
    assign _4024 = ~ _4023;
    assign _4017 = _4012[13:12];
    assign _4019 = _4017 == _3860;
    assign _4020 = ~ _4019;
    assign _4012 = _1260[77:62];
    assign _4013 = _4012[15:14];
    assign _4015 = _4013 == _3860;
    assign _4016 = ~ _4015;
    assign _4045 = { _4016,
                     _4020,
                     _4024,
                     _4028,
                     _4032,
                     _4036,
                     _4040,
                     _4044 };
    assign _4007 = _3978[1:0];
    assign _4009 = _4007 == _3860;
    assign _4010 = ~ _4009;
    assign _4003 = _3978[3:2];
    assign _4005 = _4003 == _3860;
    assign _4006 = ~ _4005;
    assign _3999 = _3978[5:4];
    assign _4001 = _3999 == _3860;
    assign _4002 = ~ _4001;
    assign _3995 = _3978[7:6];
    assign _3997 = _3995 == _3860;
    assign _3998 = ~ _3997;
    assign _3991 = _3978[9:8];
    assign _3993 = _3991 == _3860;
    assign _3994 = ~ _3993;
    assign _3987 = _3978[11:10];
    assign _3989 = _3987 == _3860;
    assign _3990 = ~ _3989;
    assign _3983 = _3978[13:12];
    assign _3985 = _3983 == _3860;
    assign _3986 = ~ _3985;
    assign _3978 = _603[77:62];
    assign _3979 = _3978[15:14];
    assign _3981 = _3979 == _3860;
    assign _3982 = ~ _3981;
    assign _4011 = { _3982,
                     _3986,
                     _3990,
                     _3994,
                     _3998,
                     _4002,
                     _4006,
                     _4010 };
    always @* begin
        case (f_winner)
        0:
            _4114 = _4011;
        1:
            _4114 = _4045;
        2:
            _4114 = _4079;
        default:
            _4114 = _4113;
        endcase
    end
    assign _4149 = f_entry_now ? _4148 : _4114;
    assign _6330 = _4149 | _4449;
    assign _6332 = _6330 & _6331;
    assign _6334 = _6332 == _2127;
    assign _6335 = ~ _6334;
    assign _3975 = _204 == _3860;
    assign f_drive = _3975 | _1189;
    assign _6329 = f_act_en & f_drive;
    assign _6336 = _6329 & _6335;
    assign _6342 = _6336 | _6341;
    assign _6395 = _6342 | _6394;
    assign _6474 = _6395 | _6473;
    assign _6503 = _6474 | _6502;
    assign _6508 = _6503 & _6507;
    assign _6554 = _6508 ? _4792 : _6506;
    assign _6550 = _2102[3:3];
    assign _6549 = _5757 == _4745;
    assign _6551 = _6549 ? _6550 : _1827;
    assign _6552 = _5755 ? _6551 : _1827;
    assign _182 = _6552;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _4743 <= _1827;
        else
            _4743 <= _182;
    end
    assign _6556 = _4743 ? _1827 : _6554;
    assign _183 = _6556;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6506 <= _1827;
        else
            _6506 <= _183;
    end
    assign _184 = _6506;
    assign _10753 = { _184,
                      _10750,
                      _1835,
                      _10752 };
    assign _6560 = f_slot ? _461 : _3476;
    assign _6557 = { _534,
                     _534 };
    assign _6558 = { _6557,
                     _6557 };
    assign _6559 = { _6558,
                     _6557 };
    assign _6561 = _6559 & _6560;
    assign _185 = _6561;
    assign _10749 = { _3860,
                      _185 };
    assign _6562 = f_slot ? _505 : _538;
    assign _6564 = _6562 == _2118;
    assign _6565 = _534 & _6564;
    assign _186 = _6565;
    assign _6573 = f_slot ? _450 : _3504;
    assign _6572 = f_slot ? _432 : _3500;
    assign _6571 = f_slot ? _430 : _3496;
    assign _6570 = f_slot ? _471 : _3492;
    assign _6574 = { _6570,
                     _6571,
                     _6572,
                     _6573 };
    assign _6575 = _6574[51:51];
    assign _6566 = f_slot ? _505 : _538;
    assign _6568 = _6566 == _2119;
    assign _6569 = _534 & _6568;
    assign _6576 = _6569 & _6575;
    assign _187 = _6576;
    assign _6586 = f_policy == _3878;
    assign _6588 = _6586 ? _4792 : _189;
    assign _6584 = f_policy == _3860;
    assign _6590 = _6584 ? _4792 : _6588;
    assign _6591 = f_viol_now ? _6590 : _189;
    assign _6592 = _2018 ? _189 : _6591;
    assign _6579 = ~ f_slot;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6580 <= _1827;
        else
            if (_6579)
                _6580 <= _190;
    end
    assign _188 = _6580;
    assign _6581 = f_slot ? _191 : _188;
    assign _189 = _6581;
    assign _6582 = _505 == _2119;
    assign _6593 = _6582 ? _6592 : _189;
    assign _6595 = f_start_ok ? _1827 : _6593;
    assign _190 = _6595;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6598 <= _1827;
        else
            if (f_slot)
                _6598 <= _190;
    end
    assign _191 = _6598;
    assign _6599 = _534 & _191;
    assign _192 = _6599;
    assign _6600 = f_slot ? _505 : _538;
    assign _6602 = _6600 == _3860;
    assign _6603 = ~ _6602;
    assign _6604 = _534 & _6603;
    assign _193 = _6604;
    assign _10747 = { _193,
                      _192,
                      _187,
                      _186,
                      _4745 };
    assign _10745 = { _3860,
                      _3923 };
    assign _10743 = { _3860,
                      _3918 };
    assign _10741 = { _3860,
                      _1020 };
    assign _6608 = ~ _506;
    assign _6606 = _2185 == _6141;
    assign _6607 = _4731 & _6606;
    assign _6609 = _6607 & _6608;
    assign _6610 = _6609 ? _2102 : _3324;
    assign _194 = _6610;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3324 <= _2127;
        else
            _3324 <= _194;
    end
    assign _10738 = _533[3:0];
    assign _10661 = _2102[3:0];
    assign _10660 = _2102[7:5];
    assign _10662 = { _10660,
                      _10661 };
    assign _540 = _538 == _3860;
    assign _535 = ~ _534;
    assign _541 = _535 | _540;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10652 <= _3860;
        else
            _10652 <= _538;
    end
    assign _10644 = f_entry_now ? _2119 : _505;
    assign _10640 = _6635 ? _2118 : _505;
    assign _10631 = f_policy == _3878;
    assign _10633 = _10631 ? _3860 : _505;
    assign _10630 = f_policy == _2119;
    assign _10635 = _10630 ? _2118 : _10633;
    assign _10629 = f_policy == _3860;
    assign _10637 = _10629 ? _3860 : _10635;
    assign _10638 = f_viol_now ? _10637 : _505;
    assign _10641 = _2018 ? _10640 : _10638;
    assign _10626 = _505 == _3878;
    assign _10628 = _10626 ? _3860 : _505;
    assign _10624 = _505 == _2119;
    assign _10642 = _10624 ? _10641 : _10628;
    assign _10623 = _505 == _2118;
    assign _10645 = _10623 ? _10644 : _10642;
    assign _10303 = f_policy == _2119;
    assign _10301 = f_policy == _2118;
    assign _10304 = _10301 | _10303;
    assign _10305 = ~ _10304;
    assign _2012 = _2011 == _461;
    assign _2013 = ~ _2012;
    assign _2010 = f_chgmask3 == _2127;
    assign _2014 = _2010 | _2013;
    assign _2005 = ~ f_chgmask3;
    assign _2004 = f_changed & f_watch;
    assign _2006 = _2004 & _2005;
    assign _2008 = _2006 == _2127;
    assign _2015 = _2008 & _2014;
    assign _2003 = ~ f_late;
    assign _2016 = _2003 | _2015;
    assign _1998 = f_chgmask3 & f_multi_eff;
    assign _2000 = _1998 == _2127;
    assign _1991 = _1944 == _1822;
    assign _1986 = 16'b0000000000000000;
    assign _1987 = _1944 == _1986;
    assign _1988 = _1987 & _1969;
    assign _1985 = _1875 == _1933;
    assign _1989 = _1985 | _1988;
    assign _1992 = _1874 ? _1991 : _1989;
    assign _1984 = _1232 == _4745;
    assign _1993 = _1984 | _1992;
    assign _1981 = _1944 == _1822;
    assign _1977 = _1944 == _1986;
    assign _1978 = _1977 & _1969;
    assign _1975 = _1875 == _1933;
    assign _1979 = _1975 | _1978;
    assign _1982 = _1874 ? _1981 : _1979;
    assign _1973 = _1908 == _1822;
    assign _1968 = { _1842,
                     f_adjage3 };
    assign _1969 = _1872 < _1968;
    assign _1966 = _1908 == _1986;
    assign _1970 = _1966 & _1969;
    assign _1964 = _1875 == _1901;
    assign _1971 = _1964 | _1970;
    assign _1974 = _1874 ? _1973 : _1971;
    assign _1963 = f_slot ? _1197 : _1196;
    always @* begin
        case (_1963)
        0:
            _1994 = vdd;
        1:
            _1994 = _1974;
        2:
            _1994 = _1982;
        default:
            _1994 = _1993;
        endcase
    end
    assign _1961 = _1944 == _1822;
    assign _1959 = ~ _1189;
    assign _1962 = _1959 | _1961;
    assign _1995 = _1962 | _1994;
    assign _1952 = _1281[61:61];
    assign _1951 = _1949 == _4745;
    assign _1953 = _1951 & _1952;
    assign _1954 = _1953 & f_tx_last;
    assign _1955 = ~ _1954;
    assign _1949 = _1281[60:57];
    always @* begin
        case (_1949)
        0:
            _1956 = _1955;
        1:
            _1956 = _1013;
        2:
            _1956 = _1014;
        3:
            _1956 = _1015;
        4:
            _1956 = _1030;
        5:
            _1956 = _1037;
        6:
            _1956 = f_flag6;
        7:
            _1956 = f_match_a;
        8:
            _1956 = _1096;
        9:
            _1956 = _1104;
        10:
            _1956 = _1112;
        11:
            _1956 = _1120;
        12:
            _1956 = _1130;
        13:
            _1956 = f_flag13;
        14:
            _1956 = _1168;
        default:
            _1956 = f_flag15;
        endcase
    end
    assign _1957 = _1956 ^ _1952;
    assign _1941 = { _1937,
                     gnd };
    assign _1940 = { gnd,
                     _1937 };
    assign _1942 = _1904 ? _1941 : _1940;
    assign _1938 = 15'b111111111111111;
    assign _1937 = _1281[37:23];
    assign _1939 = _1937 == _1938;
    assign _1944 = _1939 ? _1822 : _1942;
    assign _1946 = _1944 == _1822;
    assign _1931 = 17'b00000000000000000;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1932 <= _1931;
        else
            _1932 <= _1929;
    end
    assign _1921 = { _1917,
                     gnd };
    assign _1920 = { gnd,
                     _1917 };
    assign _1922 = _1881 ? _1921 : _1920;
    assign _1916 = _656[65:51];
    assign _1915 = _471[65:51];
    assign _1913 = f_beat == _4756;
    assign _1914 = _648 & _1913;
    assign _1917 = _1914 ? _1916 : _1915;
    assign _1919 = _1917 == _1938;
    assign _1924 = _1919 ? _1822 : _1922;
    assign _1925 = { gnd,
                     _1924 };
    assign _1926 = _1925 + _1893;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1929 <= _1931;
        else
            _1929 <= _1926;
    end
    assign _1933 = _534 ? _1932 : _1929;
    assign _1934 = _1933 < _1875;
    assign _1935 = ~ _1934;
    assign _1907 = { _1905,
                     gnd };
    assign _1905 = _1281[22:8];
    assign _1906 = { gnd,
                     _1905 };
    assign _1904 = _1281[38:38];
    assign _1908 = _1904 ? _1907 : _1906;
    assign _1910 = _1908 == _1986;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1900 <= _1931;
        else
            _1900 <= _1897;
    end
    assign _1892 = 14'b00000000000000;
    assign _1893 = { _1892,
                     _1798 };
    assign _1889 = { _1887,
                     gnd };
    assign _1886 = _656[50:36];
    assign _1885 = _471[50:36];
    assign _1883 = f_beat == _4756;
    assign _1884 = _648 & _1883;
    assign _1887 = _1884 ? _1886 : _1885;
    assign _1888 = { gnd,
                     _1887 };
    assign _1880 = _656[66:66];
    assign _1879 = _471[66:66];
    assign _1877 = f_beat == _4756;
    assign _1878 = _648 & _1877;
    assign _1881 = _1878 ? _1880 : _1879;
    assign _1890 = _1881 ? _1889 : _1888;
    assign _1891 = { gnd,
                     _1890 };
    assign _1894 = _1891 + _1893;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1897 <= _1931;
        else
            _1897 <= _1894;
    end
    assign _1901 = _534 ? _1900 : _1897;
    assign _1875 = { gnd,
                     _1872 };
    assign _1902 = _1875 < _1901;
    assign _1903 = ~ _1902;
    assign _1911 = _1903 | _1910;
    assign _1936 = _1911 & _1935;
    assign _1813 = _1281[56:55];
    always @* begin
        case (_1813)
        0:
            _1872 = f_clk0;
        1:
            _1872 = _456;
        2:
            _1872 = _428;
        default:
            _1872 = _428;
        endcase
    end
    assign _1874 = _1872 == _1822;
    assign _1947 = _1874 ? _1946 : _1936;
    assign _1866 = f_changed_all & f_chgmask3;
    assign _1868 = _1866 == _2127;
    assign _1869 = ~ _1868;
    assign _1865 = f_chgmask3 == _2127;
    assign _1870 = _1865 | _1869;
    assign _1859 = _1281[46:39];
    assign _1857 = _1281[54:47];
    assign _1858 = f_pins_s ^ _1857;
    assign _1860 = _1858 & _1859;
    assign _1862 = _1860 == _2127;
    assign _1863 = f_valid3 & _1862;
    assign _1871 = _1863 & _1870;
    assign _1948 = _1871 & _1947;
    assign _1958 = _1948 & _1957;
    assign _1996 = _1958 & _1995;
    assign _1997 = f_in_eval & _1996;
    assign _2001 = _1997 & _2000;
    assign _2002 = _2001 & _1305;
    assign f_fire3 = _2002 & _2016;
    assign _1316 = _1315 == _461;
    assign _1317 = ~ _1316;
    assign _1314 = f_chgmask0 == _2127;
    assign _1318 = _1314 | _1317;
    assign _1309 = ~ f_chgmask0;
    assign _1308 = f_changed & f_watch;
    assign _1310 = _1308 & _1309;
    assign _1312 = _1310 == _2127;
    assign _1319 = _1312 & _1318;
    assign _1307 = ~ f_late;
    assign _1320 = _1307 | _1319;
    assign _1250 = f_chgmask0 & f_multi_eff;
    assign _1252 = _1250 == _2127;
    assign _1241 = _1000 == _1822;
    assign _1237 = _1000 == _1986;
    assign _1238 = _1237 & _1211;
    assign _1235 = _640 == _989;
    assign _1239 = _1235 | _1238;
    assign _1242 = _638 ? _1241 : _1239;
    assign _1234 = _1232 == _4745;
    assign _1243 = _1234 | _1242;
    assign _1223 = _1000 == _1822;
    assign _1219 = _1000 == _1986;
    assign _1220 = _1219 & _1211;
    assign _1217 = _640 == _989;
    assign _1221 = _1217 | _1220;
    assign _1224 = _638 ? _1223 : _1221;
    assign _1215 = _964 == _1822;
    assign _1210 = { _1842,
                     f_adjage0 };
    assign _1211 = _636 < _1210;
    assign _1201 = _964 == _1986;
    assign _1212 = _1201 & _1211;
    assign _1199 = _640 == _957;
    assign _1213 = _1199 | _1212;
    assign _1216 = _638 ? _1215 : _1213;
    assign _1198 = f_slot ? _1197 : _1196;
    always @* begin
        case (_1198)
        0:
            _1244 = vdd;
        1:
            _1244 = _1216;
        2:
            _1244 = _1224;
        default:
            _1244 = _1243;
        endcase
    end
    assign _1192 = _1000 == _1822;
    assign _1190 = ~ _1189;
    assign _1193 = _1190 | _1192;
    assign _1245 = _1193 | _1244;
    assign _1008 = _603[61:61];
    assign _1007 = _1005 == _4745;
    assign _1009 = _1007 & _1008;
    assign _1010 = _1009 & f_tx_last;
    assign _1011 = ~ _1010;
    assign _1005 = _603[60:57];
    always @* begin
        case (_1005)
        0:
            _1185 = _1011;
        1:
            _1185 = _1013;
        2:
            _1185 = _1014;
        3:
            _1185 = _1015;
        4:
            _1185 = _1030;
        5:
            _1185 = _1037;
        6:
            _1185 = f_flag6;
        7:
            _1185 = f_match_a;
        8:
            _1185 = _1096;
        9:
            _1185 = _1104;
        10:
            _1185 = _1112;
        11:
            _1185 = _1120;
        12:
            _1185 = _1130;
        13:
            _1185 = f_flag13;
        14:
            _1185 = _1168;
        default:
            _1185 = f_flag15;
        endcase
    end
    assign _1186 = _1185 ^ _1008;
    assign _997 = { _993,
                    gnd };
    assign _996 = { gnd,
                    _993 };
    assign _998 = _960 ? _997 : _996;
    assign _993 = _603[37:23];
    assign _995 = _993 == _1938;
    assign _1000 = _995 ? _1822 : _998;
    assign _1002 = _1000 == _1822;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _988 <= _1931;
        else
            _988 <= _985;
    end
    assign _977 = { _973,
                    gnd };
    assign _976 = { gnd,
                    _973 };
    assign _978 = _658 ? _977 : _976;
    assign _972 = _656[93:79];
    assign _971 = _450[93:79];
    assign _969 = f_beat == _4827;
    assign _970 = _648 & _969;
    assign _973 = _970 ? _972 : _971;
    assign _975 = _973 == _1938;
    assign _980 = _975 ? _1822 : _978;
    assign _981 = { gnd,
                    _980 };
    assign _982 = _981 + _949;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _985 <= _1931;
        else
            _985 <= _982;
    end
    assign _989 = _534 ? _988 : _985;
    assign _990 = _989 < _640;
    assign _991 = ~ _990;
    assign _963 = { _961,
                    gnd };
    assign _961 = _603[22:8];
    assign _962 = { gnd,
                    _961 };
    assign _960 = _603[38:38];
    assign _964 = _960 ? _963 : _962;
    assign _966 = _964 == _1986;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _956 <= _1931;
        else
            _956 <= _953;
    end
    assign _949 = { _1892,
                    _948 };
    assign _666 = { _664,
                    gnd };
    assign _663 = _656[78:64];
    assign _662 = _450[78:64];
    assign _660 = f_beat == _4827;
    assign _661 = _648 & _660;
    assign _664 = _661 ? _663 : _662;
    assign _665 = { gnd,
                    _664 };
    assign _657 = _656[94:94];
    assign _652 = _450[94:94];
    assign _650 = f_beat == _4827;
    assign _651 = _648 & _650;
    assign _658 = _651 ? _657 : _652;
    assign _667 = _658 ? _666 : _665;
    assign _668 = { gnd,
                    _667 };
    assign _950 = _668 + _949;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _953 <= _1931;
        else
            _953 <= _950;
    end
    assign _957 = _534 ? _956 : _953;
    assign _640 = { gnd,
                    _636 };
    assign _958 = _640 < _957;
    assign _959 = ~ _958;
    assign _967 = _959 | _966;
    assign _992 = _967 & _991;
    assign _635 = _603[56:55];
    always @* begin
        case (_635)
        0:
            _636 = f_clk0;
        1:
            _636 = _456;
        2:
            _636 = _428;
        default:
            _636 = _428;
        endcase
    end
    assign _638 = _636 == _1822;
    assign _1003 = _638 ? _1002 : _992;
    assign _629 = f_changed_all & f_chgmask0;
    assign _631 = _629 == _2127;
    assign _632 = ~ _631;
    assign _617 = f_chgmask0 == _2127;
    assign _633 = _617 | _632;
    assign _610 = _603[46:39];
    assign _608 = _603[54:47];
    assign _609 = f_pins_s ^ _608;
    assign _611 = _609 & _610;
    assign _613 = _611 == _2127;
    assign _10294 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10295 <= _10294;
        else
            _10295 <= _3492;
    end
    assign _10291 = _10287 ? _656 : _471;
    assign _10287 = f_beat == _4756;
    assign _10288 = _10287 ? _656 : _471;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10282 <= _1835;
        else
            _10282 <= _10279;
    end
    assign _10273 = f_beat + _4827;
    assign _10269 = _6635 ? _1835 : _10263;
    assign _10264 = f_policy == _2119;
    assign _10266 = _10264 ? _1835 : _10263;
    assign _10262 = f_beat + _4827;
    assign _10263 = f_late ? _10262 : f_beat;
    assign _3533 = f_changed_all & f_watch;
    assign _3535 = _3533 == _2127;
    assign _3536 = ~ _3535;
    assign _3531 = ~ _2018;
    assign _3529 = ~ f_late;
    assign _3530 = f_in_eval & _3529;
    assign _3532 = _3530 & _3531;
    assign f_unexp_now = _3532 & _3536;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6625 <= _1827;
        else
            _6625 <= _6622;
    end
    assign _6614 = ~ f_amb_now;
    assign _6615 = _3528 & _6614;
    assign _6617 = _6615 ? _4792 : _6613;
    assign _6618 = _2018 ? _6613 : _6617;
    assign _6613 = f_act_en ? _1827 : _196;
    assign _6611 = _505 == _2119;
    assign _6619 = _6611 ? _6618 : _6613;
    assign _195 = _6619;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6622 <= _1827;
        else
            _6622 <= _195;
    end
    assign _6626 = _534 ? _6625 : _6622;
    assign _196 = _6626;
    assign _3527 = ~ _196;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10257 <= _1986;
        else
            _10257 <= _10254;
    end
    assign _10248 = { _1842,
                      _9968 };
    assign _10244 = f_pre_fix & f_tick;
    assign _10243 = 15'b000000000000000;
    assign _10245 = { _10243,
                      _10244 };
    assign _10240 = 16'b0000000000000001;
    assign _10241 = f_clk0 + _10240;
    assign _10237 = f_clk0 == _1822;
    assign _10238 = ~ _10237;
    assign _10239 = f_tick & _10238;
    assign _10242 = _10239 ? _10241 : f_clk0;
    assign _10234 = f_ent_rst[0:0];
    assign _10235 = f_pre_fix & _10234;
    assign _10246 = _10235 ? _10245 : _10242;
    assign _9948 = f_rec[18:16];
    assign _9946 = _1281[84:82];
    assign _9945 = _1269[84:82];
    assign _9944 = _1260[84:82];
    assign _9943 = _603[84:82];
    assign _1742 = _1741 == _461;
    assign _1743 = ~ _1742;
    assign _1740 = f_chgmask2 == _2127;
    assign _1744 = _1740 | _1743;
    assign _1735 = ~ f_chgmask2;
    assign _1734 = f_changed & f_watch;
    assign _1736 = _1734 & _1735;
    assign _1738 = _1736 == _2127;
    assign _1745 = _1738 & _1744;
    assign _1733 = ~ f_late;
    assign _1746 = _1733 | _1745;
    assign _1728 = f_chgmask2 & f_multi_eff;
    assign _1730 = _1728 == _2127;
    assign _1721 = _1667 == _1822;
    assign _1717 = _1667 == _1986;
    assign _1718 = _1717 & _1699;
    assign _1715 = _1554 == _1656;
    assign _1719 = _1715 | _1718;
    assign _1722 = _1553 ? _1721 : _1719;
    assign _1714 = _1232 == _4745;
    assign _1723 = _1714 | _1722;
    assign _1711 = _1667 == _1822;
    assign _1707 = _1667 == _1986;
    assign _1708 = _1707 & _1699;
    assign _1705 = _1554 == _1656;
    assign _1709 = _1705 | _1708;
    assign _1712 = _1553 ? _1711 : _1709;
    assign _1703 = _1631 == _1822;
    assign _1698 = { _1842,
                     f_adjage2 };
    assign _1699 = _1551 < _1698;
    assign _1689 = _1631 == _1986;
    assign _1700 = _1689 & _1699;
    assign _1687 = _1554 == _1624;
    assign _1701 = _1687 | _1700;
    assign _1704 = _1553 ? _1703 : _1701;
    assign _1686 = f_slot ? _1197 : _1196;
    always @* begin
        case (_1686)
        0:
            _1724 = vdd;
        1:
            _1724 = _1704;
        2:
            _1724 = _1712;
        default:
            _1724 = _1723;
        endcase
    end
    assign _1684 = _1667 == _1822;
    assign _1682 = ~ _1189;
    assign _1685 = _1682 | _1684;
    assign _1725 = _1685 | _1724;
    assign _1675 = _1269[61:61];
    assign _1674 = _1672 == _4745;
    assign _1676 = _1674 & _1675;
    assign _1677 = _1676 & f_tx_last;
    assign _1678 = ~ _1677;
    assign _1672 = _1269[60:57];
    always @* begin
        case (_1672)
        0:
            _1679 = _1678;
        1:
            _1679 = _1013;
        2:
            _1679 = _1014;
        3:
            _1679 = _1015;
        4:
            _1679 = _1030;
        5:
            _1679 = _1037;
        6:
            _1679 = f_flag6;
        7:
            _1679 = f_match_a;
        8:
            _1679 = _1096;
        9:
            _1679 = _1104;
        10:
            _1679 = _1112;
        11:
            _1679 = _1120;
        12:
            _1679 = _1130;
        13:
            _1679 = f_flag13;
        14:
            _1679 = _1168;
        default:
            _1679 = f_flag15;
        endcase
    end
    assign _1680 = _1679 ^ _1675;
    assign _1664 = { _1660,
                     gnd };
    assign _1663 = { gnd,
                     _1660 };
    assign _1665 = _1627 ? _1664 : _1663;
    assign _1660 = _1269[37:23];
    assign _1662 = _1660 == _1938;
    assign _1667 = _1662 ? _1822 : _1665;
    assign _1669 = _1667 == _1822;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1655 <= _1931;
        else
            _1655 <= _1652;
    end
    assign _1644 = { _1640,
                     gnd };
    assign _1643 = { gnd,
                     _1640 };
    assign _1645 = _1560 ? _1644 : _1643;
    assign _1639 = _656[93:79];
    assign _1638 = _430[93:79];
    assign _1636 = f_beat == _6098;
    assign _1637 = _648 & _1636;
    assign _1640 = _1637 ? _1639 : _1638;
    assign _1642 = _1640 == _1938;
    assign _1647 = _1642 ? _1822 : _1645;
    assign _1648 = { gnd,
                     _1647 };
    assign _1649 = _1648 + _1616;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1652 <= _1931;
        else
            _1652 <= _1649;
    end
    assign _1656 = _534 ? _1655 : _1652;
    assign _1657 = _1656 < _1554;
    assign _1658 = ~ _1657;
    assign _1630 = { _1628,
                     gnd };
    assign _1628 = _1269[22:8];
    assign _1629 = { gnd,
                     _1628 };
    assign _1627 = _1269[38:38];
    assign _1631 = _1627 ? _1630 : _1629;
    assign _1633 = _1631 == _1986;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1623 <= _1931;
        else
            _1623 <= _1620;
    end
    assign _1616 = { _1892,
                     _1615 };
    assign _1568 = { _1566,
                     gnd };
    assign _1565 = _656[78:64];
    assign _1564 = _430[78:64];
    assign _1562 = f_beat == _6098;
    assign _1563 = _648 & _1562;
    assign _1566 = _1563 ? _1565 : _1564;
    assign _1567 = { gnd,
                     _1566 };
    assign _1559 = _656[94:94];
    assign _1558 = _430[94:94];
    assign _1556 = f_beat == _6098;
    assign _1557 = _648 & _1556;
    assign _1560 = _1557 ? _1559 : _1558;
    assign _1569 = _1560 ? _1568 : _1567;
    assign _1570 = { gnd,
                     _1569 };
    assign _1617 = _1570 + _1616;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1620 <= _1931;
        else
            _1620 <= _1617;
    end
    assign _1624 = _534 ? _1623 : _1620;
    assign _1554 = { gnd,
                     _1551 };
    assign _1625 = _1554 < _1624;
    assign _1626 = ~ _1625;
    assign _1634 = _1626 | _1633;
    assign _1659 = _1634 & _1658;
    assign _1550 = _1269[56:55];
    always @* begin
        case (_1550)
        0:
            _1551 = f_clk0;
        1:
            _1551 = _456;
        2:
            _1551 = _428;
        default:
            _1551 = _428;
        endcase
    end
    assign _1553 = _1551 == _1822;
    assign _1670 = _1553 ? _1669 : _1659;
    assign _1544 = f_changed_all & f_chgmask2;
    assign _1546 = _1544 == _2127;
    assign _1547 = ~ _1546;
    assign _1543 = f_chgmask2 == _2127;
    assign _1548 = _1543 | _1547;
    assign _1537 = _1269[46:39];
    assign _1535 = _1269[54:47];
    assign _1536 = f_pins_s ^ _1535;
    assign _1538 = _1536 & _1537;
    assign _1540 = _1538 == _2127;
    assign _1541 = f_valid2 & _1540;
    assign _1549 = _1541 & _1548;
    assign _1671 = _1549 & _1670;
    assign _1681 = _1671 & _1680;
    assign _1726 = _1681 & _1725;
    assign _1727 = f_in_eval & _1726;
    assign _1731 = _1727 & _1730;
    assign _1732 = _1731 & _1305;
    assign f_fire2 = _1732 & _1746;
    assign _1750 = f_fire2 ? _2119 : _3878;
    assign _1529 = _1528 == _461;
    assign _1530 = ~ _1529;
    assign _1527 = f_chgmask1 == _2127;
    assign _1531 = _1527 | _1530;
    assign _1522 = ~ f_chgmask1;
    assign _1521 = f_changed & f_watch;
    assign _1523 = _1521 & _1522;
    assign _1525 = _1523 == _2127;
    assign _1532 = _1525 & _1531;
    assign _1520 = ~ f_late;
    assign _1533 = _1520 | _1532;
    assign _1304 = _1293 == _2127;
    assign _1301 = f_policy == _2118;
    assign _1287 = ~ f_late;
    assign _1284 = _1282 == _3561;
    assign _1285 = ~ _1284;
    assign _1286 = _1285 & _643;
    assign f_valid3 = _1286 & _1287;
    assign _1291 = f_valid3 ? f_chgmask3 : _2127;
    assign _1275 = ~ f_late;
    assign _1272 = _1270 == _3561;
    assign _1273 = ~ _1272;
    assign _1274 = _1273 & _643;
    assign f_valid2 = _1274 & _1275;
    assign _1279 = f_valid2 ? f_chgmask2 : _2127;
    assign _1267 = f_valid1 ? f_chgmask1 : _2127;
    assign _1258 = f_valid0 ? f_chgmask0 : _2127;
    assign _1259 = f_watch | _1258;
    assign _1268 = _1259 | _1267;
    assign _1280 = _1268 | _1279;
    assign f_relevant = _1280 | _1291;
    assign _1293 = f_multi_eff & f_relevant;
    assign _1295 = _1293 == _2127;
    assign _1296 = ~ _1295;
    assign _1254 = ~ f_late;
    assign _1255 = f_in_eval & _1254;
    assign f_amb_now = _1255 & _1296;
    assign _1298 = ~ f_amb_now;
    assign _1302 = _1298 | _1301;
    assign _1305 = f_late ? _1304 : _1302;
    assign _1248 = f_changed & f_chg_now;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6648 <= _2127;
        else
            _6648 <= _6645;
    end
    assign _6637 = _6635 ? _2127 : _6632;
    assign _6630 = f_changed & f_chg_now;
    assign _6631 = _198 | _6630;
    assign _6632 = f_late ? _6631 : _2127;
    assign _6638 = _2018 ? _6637 : _6632;
    assign _6628 = _505 == _2119;
    assign _6639 = _6628 ? _6638 : _198;
    assign _6627 = _505 == _2118;
    assign _6640 = _6627 ? _6631 : _6639;
    assign _6642 = f_start_ok ? _2127 : _6640;
    assign _197 = _6642;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6645 <= _2127;
        else
            _6645 <= _197;
    end
    assign _6649 = _534 ? _6648 : _6645;
    assign _198 = _6649;
    assign f_multi_eff = _198 | _1248;
    assign _1515 = f_chgmask1 & f_multi_eff;
    assign _1517 = _1515 == _2127;
    assign _1508 = _1454 == _1822;
    assign _1504 = _1454 == _1986;
    assign _1505 = _1504 & _1486;
    assign _1502 = _1341 == _1443;
    assign _1506 = _1502 | _1505;
    assign _1509 = _1340 ? _1508 : _1506;
    assign _1230 = _1227[7:4];
    assign _1229 = _1227[15:12];
    assign _1231 = _1229 ^ _1230;
    assign _1225 = 16'b1010110011100001;
    assign _6654 = _1227[10:10];
    assign _6653 = _1227[12:12];
    assign _6655 = _6653 ^ _6654;
    assign _6652 = _1227[13:13];
    assign _6656 = _6652 ^ _6655;
    assign _6651 = _1227[15:15];
    assign _6657 = _6651 ^ _6656;
    assign _6650 = _1227[14:0];
    assign _6658 = { _6650,
                     _6657 };
    assign _199 = _6658;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1227 <= _1225;
        else
            _1227 <= _199;
    end
    assign _1228 = _1227[3:0];
    assign _1232 = f_slot ? _1231 : _1228;
    assign _1501 = _1232 == _4745;
    assign _1510 = _1501 | _1509;
    assign _1498 = _1454 == _1822;
    assign _1494 = _1454 == _1986;
    assign _1495 = _1494 & _1486;
    assign _1492 = _1341 == _1443;
    assign _1496 = _1492 | _1495;
    assign _1499 = _1340 ? _1498 : _1496;
    assign _1490 = _1418 == _1822;
    assign _1485 = { _1842,
                     f_adjage1 };
    assign _1486 = _1338 < _1485;
    assign _1476 = _1418 == _1986;
    assign _1487 = _1476 & _1486;
    assign _1474 = _1341 == _1411;
    assign _1488 = _1474 | _1487;
    assign _1491 = _1340 ? _1490 : _1488;
    assign _1197 = _533[3:2];
    assign _6661 = _2102[7:6];
    assign _6660 = _5757 == _5898;
    assign _6662 = _6660 ? _6661 : _1196;
    assign _6663 = _5755 ? _6662 : _1196;
    assign _200 = _6663;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1196 <= _3860;
        else
            _1196 <= _200;
    end
    assign _1473 = f_slot ? _1197 : _1196;
    always @* begin
        case (_1473)
        0:
            _1511 = vdd;
        1:
            _1511 = _1491;
        2:
            _1511 = _1499;
        default:
            _1511 = _1510;
        endcase
    end
    assign _1471 = _1454 == _1822;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6666 <= _3860;
        else
            if (f_slot)
                _6666 <= _202;
    end
    assign _201 = _6666;
    assign _6673 = ~ f_slot;
    assign _6668 = _533[1:0];
    assign _6667 = _2021[1:0];
    assign _6669 = f_slot ? _6668 : _6667;
    assign _6670 = f_start_ok ? _6669 : _204;
    assign _202 = _6670;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6674 <= _3860;
        else
            if (_6673)
                _6674 <= _202;
    end
    assign _203 = _6674;
    assign _6675 = f_slot ? _201 : _203;
    assign _204 = _6675;
    assign _1189 = _204 == _2119;
    assign _1469 = ~ _1189;
    assign _1472 = _1469 | _1471;
    assign _1512 = _1472 | _1511;
    assign _6677 = 6'b111101;
    assign _6676 = _2185[5:0];
    assign _6678 = _6676 == _6677;
    assign _6679 = _4735 & _6678;
    assign _6680 = _6679 ? _2102 : _1179;
    assign _205 = _6680;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1179 <= _2127;
        else
            _1179 <= _205;
    end
    assign _1180 = f_rx_sr ^ _1179;
    assign _1181 = _1180 & _1082;
    assign _1183 = _1181 == _2127;
    assign _1172 = _1020[3:3];
    assign _1173 = _1172 ^ f_slot;
    assign _1174 = _534 & _1173;
    assign _1175 = ~ _1174;
    assign _6684 = _5986 ? _4792 : _6682;
    assign _6682 = _4473 ? _4792 : _1171;
    assign _6685 = _3059 ? _6684 : _6682;
    assign _6687 = _3126 ? _1827 : _6685;
    assign _6689 = _4491 ? _1827 : _6687;
    assign _206 = _6689;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1171 <= _1827;
        else
            _1171 <= _206;
    end
    assign _1176 = _1171 & _1175;
    assign f_flag15 = _1071 ? _1183 : _1176;
    assign _7214 = _6714[7:0];
    assign _7215 = _7214 == _7005;
    assign _7172 = _6714[7:0];
    assign _7173 = _7172 + _7005;
    assign _7174 = { _2127,
                     _7173 };
    assign _7168 = 16'b1010000000000001;
    assign _7166 = _7160[15:1];
    assign _7167 = { _1827,
                     _7166 };
    assign _7169 = _7167 ^ _7168;
    assign _7163 = _7160[15:1];
    assign _7164 = { _1827,
                     _7163 };
    assign _7156 = _7150[15:1];
    assign _7157 = { _1827,
                     _7156 };
    assign _7159 = _7157 ^ _7168;
    assign _7153 = _7150[15:1];
    assign _7154 = { _1827,
                     _7153 };
    assign _7146 = _7140[15:1];
    assign _7147 = { _1827,
                     _7146 };
    assign _7149 = _7147 ^ _7168;
    assign _7143 = _7140[15:1];
    assign _7144 = { _1827,
                     _7143 };
    assign _7136 = _7130[15:1];
    assign _7137 = { _1827,
                     _7136 };
    assign _7139 = _7137 ^ _7168;
    assign _7133 = _7130[15:1];
    assign _7134 = { _1827,
                     _7133 };
    assign _7126 = _7120[15:1];
    assign _7127 = { _1827,
                     _7126 };
    assign _7129 = _7127 ^ _7168;
    assign _7123 = _7120[15:1];
    assign _7124 = { _1827,
                     _7123 };
    assign _7116 = _7110[15:1];
    assign _7117 = { _1827,
                     _7116 };
    assign _7119 = _7117 ^ _7168;
    assign _7113 = _7110[15:1];
    assign _7114 = { _1827,
                     _7113 };
    assign _7106 = _7100[15:1];
    assign _7107 = { _1827,
                     _7106 };
    assign _7109 = _7107 ^ _7168;
    assign _7103 = _7100[15:1];
    assign _7104 = { _1827,
                     _7103 };
    assign _7096 = _7090[15:1];
    assign _7097 = { _1827,
                     _7096 };
    assign _7099 = _7097 ^ _7168;
    assign _7093 = _7090[15:1];
    assign _7094 = { _1827,
                     _7093 };
    assign _7089 = { _2127,
                     _7005 };
    assign _7090 = _6714 ^ _7089;
    assign _7091 = _7090[0:0];
    assign _7100 = _7091 ? _7099 : _7094;
    assign _7101 = _7100[0:0];
    assign _7110 = _7101 ? _7109 : _7104;
    assign _7111 = _7110[0:0];
    assign _7120 = _7111 ? _7119 : _7114;
    assign _7121 = _7120[0:0];
    assign _7130 = _7121 ? _7129 : _7124;
    assign _7131 = _7130[0:0];
    assign _7140 = _7131 ? _7139 : _7134;
    assign _7141 = _7140[0:0];
    assign _7150 = _7141 ? _7149 : _7144;
    assign _7151 = _7150[0:0];
    assign _7160 = _7151 ? _7159 : _7154;
    assign _7161 = _7160[0:0];
    assign _7170 = _7161 ? _7169 : _7164;
    assign _7084 = 8'b00000111;
    assign _7081 = _7076[6:0];
    assign _7083 = { _7081,
                     _1827 };
    assign _7085 = _7083 ^ _7084;
    assign _7078 = _7076[6:0];
    assign _7080 = { _7078,
                     _1827 };
    assign _7071 = _7066[6:0];
    assign _7073 = { _7071,
                     _1827 };
    assign _7075 = _7073 ^ _7084;
    assign _7068 = _7066[6:0];
    assign _7070 = { _7068,
                     _1827 };
    assign _7061 = _7056[6:0];
    assign _7063 = { _7061,
                     _1827 };
    assign _7065 = _7063 ^ _7084;
    assign _7058 = _7056[6:0];
    assign _7060 = { _7058,
                     _1827 };
    assign _7051 = _7046[6:0];
    assign _7053 = { _7051,
                     _1827 };
    assign _7055 = _7053 ^ _7084;
    assign _7048 = _7046[6:0];
    assign _7050 = { _7048,
                     _1827 };
    assign _7041 = _7036[6:0];
    assign _7043 = { _7041,
                     _1827 };
    assign _7045 = _7043 ^ _7084;
    assign _7038 = _7036[6:0];
    assign _7040 = { _7038,
                     _1827 };
    assign _7031 = _7026[6:0];
    assign _7033 = { _7031,
                     _1827 };
    assign _7035 = _7033 ^ _7084;
    assign _7028 = _7026[6:0];
    assign _7030 = { _7028,
                     _1827 };
    assign _7021 = _7016[6:0];
    assign _7023 = { _7021,
                     _1827 };
    assign _7025 = _7023 ^ _7084;
    assign _7018 = _7016[6:0];
    assign _7020 = { _7018,
                     _1827 };
    assign _7011 = _7006[6:0];
    assign _7013 = { _7011,
                     _1827 };
    assign _7015 = _7013 ^ _7084;
    assign _7008 = _7006[6:0];
    assign _7010 = { _7008,
                     _1827 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7004 <= _2127;
        else
            _7004 <= _7001;
    end
    assign _6717 = _1147[2:2];
    assign _7005 = _6717 ? _7004 : f_eng_d;
    assign _6716 = _6714[7:0];
    assign _7006 = _6716 ^ _7005;
    assign _7007 = _7006[7:7];
    assign _7016 = _7007 ? _7015 : _7010;
    assign _7017 = _7016[7:7];
    assign _7026 = _7017 ? _7025 : _7020;
    assign _7027 = _7026[7:7];
    assign _7036 = _7027 ? _7035 : _7030;
    assign _7037 = _7036[7:7];
    assign _7046 = _7037 ? _7045 : _7040;
    assign _7047 = _7046[7:7];
    assign _7056 = _7047 ? _7055 : _7050;
    assign _7057 = _7056[7:7];
    assign _7066 = _7057 ? _7065 : _7060;
    assign _7067 = _7066[7:7];
    assign _7076 = _7067 ? _7075 : _7070;
    assign _7077 = _7076[7:7];
    assign _7086 = _7077 ? _7085 : _7080;
    assign _7087 = { _2127,
                     _7086 };
    assign _6710 = _6691 == _2119;
    assign _6713 = _6710 ? _1822 : _1986;
    assign _7178 = _6691 == _3860;
    assign _7180 = _7178 ? _1986 : _6713;
    assign _7176 = _6705 ? _7175 : _5586;
    assign _7181 = _6694 ? _7180 : _7176;
    assign _207 = _7181;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5586 <= _1986;
        else
            _5586 <= _207;
    end
    assign _7205 = _6705 ? _1827 : _6708;
    assign _7201 = f_w_rx_pin[2:2];
    assign _7199 = f_w_rx_op == _3860;
    assign _7197 = _1166 & _2018;
    assign _7200 = _7197 & _7199;
    assign _7202 = _7200 & _7201;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7194 <= _1827;
        else
            _7194 <= _1166;
    end
    assign _7191 = _312 & _7190;
    assign _7195 = _7191 & _7194;
    assign _7186 = _7185 & _1166;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7189 <= _1827;
        else
            _7189 <= _7186;
    end
    assign _7196 = _7189 | _7195;
    assign _7203 = _7196 | _7202;
    assign _7207 = _7203 ? _4792 : _7205;
    assign _7209 = _6694 ? _1827 : _7207;
    assign _208 = _7209;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6708 <= _1827;
        else
            _6708 <= _208;
    end
    assign _6714 = _6708 ? _6713 : _5586;
    always @* begin
        case (_6691)
        0:
            _7175 = _6714;
        1:
            _7175 = _7087;
        2:
            _7175 = _7170;
        default:
            _7175 = _7174;
        endcase
    end
    assign _7213 = _7175 == _1986;
    assign _7211 = _6691 == _3878;
    assign _7216 = _7211 ? _7215 : _7213;
    assign _6700 = f_act_en & _5802;
    assign _6701 = _6700 & _1166;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6704 <= _1827;
        else
            _6704 <= _6701;
    end
    assign _6696 = _5709 & _1166;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6699 <= _1827;
        else
            _6699 <= _6696;
    end
    assign _6695 = _1147[2:2];
    assign _6705 = _6695 ? _6704 : _6699;
    assign _7217 = _6705 ? _7216 : _1162;
    assign _6691 = _1147[1:0];
    assign _6693 = _6691 == _3860;
    assign _1163 = _1020[5:5];
    assign _1164 = _1163 ^ f_slot;
    assign _1165 = _534 & _1164;
    assign _1166 = ~ _1165;
    assign _6690 = f_start_ok & _1166;
    assign _6694 = _6690 | _6693;
    assign _7219 = _6694 ? _1827 : _7217;
    assign _209 = _7219;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1162 <= _1827;
        else
            _1162 <= _209;
    end
    assign _1167 = _1162 & _1166;
    assign _1155 = _1020[3:3];
    assign _1156 = _1155 ^ f_slot;
    assign _1157 = _534 & _1156;
    assign _1158 = ~ _1157;
    assign _7248 = _7246 ? _4792 : _1154;
    assign _7249 = _3073 ? _7248 : _1154;
    assign _7250 = _5986 ? _1154 : _7249;
    assign _7251 = _3059 ? _7250 : _1154;
    assign _7253 = _3126 ? _1827 : _7251;
    assign _7255 = _4491 ? _1827 : _7253;
    assign _210 = _7255;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1154 <= _1827;
        else
            _1154 <= _210;
    end
    assign _1159 = _1154 & _1158;
    assign _7259 = _2102[2:0];
    assign _7256 = _2185[3:0];
    assign _7258 = _7256 == _4801;
    assign _7260 = _7258 ? _7259 : _1147;
    assign _7261 = _5896 ? _7260 : _1147;
    assign _211 = _7261;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1147 <= _1835;
        else
            _1147 <= _211;
    end
    assign _1148 = _1147[1:0];
    assign _1150 = _1148 == _3860;
    assign _1151 = ~ _1150;
    assign _1168 = _1151 ? _1167 : _1159;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7270 <= _2127;
        else
            _7270 <= _7267;
    end
    assign _7262 = _5709 ? _6772 : f_prev_rx;
    assign _7264 = f_start_ok ? _2127 : _7262;
    assign _212 = _7264;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7267 <= _2127;
        else
            _7267 <= _212;
    end
    assign _7271 = _534 ? _7270 : _7267;
    assign f_prev_rx = _7271;
    assign _1139 = ~ f_prev_rx;
    assign _1140 = f_rx_sr ^ _1139;
    assign _1141 = _1140 & _1082;
    assign _1143 = _1141 == _2127;
    assign _1134 = _1020[3:3];
    assign _1135 = _1134 ^ f_slot;
    assign _1136 = _534 & _1135;
    assign _1137 = ~ _1136;
    assign _7317 = 32'b11000111000001001101110101111011;
    assign _7318 = g_crc == _7317;
    assign _7312 = g_crc[31:16];
    assign _7313 = _7312 ^ _7234;
    assign _7314 = _7313 & _7242;
    assign _7316 = _7314 == _1986;
    assign _7319 = _3127 ? _7318 : _7316;
    assign _7287 = _5977 == _7286;
    assign _7288 = ~ _7287;
    assign _7290 = _7280 ? _7289 : g_crc_bad;
    assign _7291 = _3073 ? _7290 : g_crc_bad;
    assign _7292 = _5986 ? g_crc_bad : _7291;
    assign _7293 = _3059 ? _7292 : g_crc_bad;
    assign _7295 = _3126 ? _1827 : _7293;
    assign _214 = _7295;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_crc_bad <= _1827;
        else
            g_crc_bad <= _214;
    end
    assign _7289 = g_crc_bad | _7288;
    assign _7306 = ~ _7289;
    assign _7304 = 6'b000001;
    assign _7305 = g_left_0 == _7304;
    assign _7307 = _7305 ? _7306 : _1133;
    assign _7308 = _7280 ? _7307 : _1133;
    assign _7309 = _3073 ? _7308 : _1133;
    assign _7310 = _5986 ? _1133 : _7309;
    assign _7311 = _3059 ? _7310 : _1133;
    assign _7299 = ~ _4491;
    assign _7297 = ~ _3126;
    assign _7296 = g_rx_push & _7220;
    assign _7298 = _7296 & _7297;
    assign _7300 = _7298 & _7299;
    assign _215 = _7300;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_resid_chk <= _1827;
        else
            g_resid_chk <= _215;
    end
    assign _7320 = g_resid_chk ? _7319 : _7311;
    assign _7322 = _3126 ? _1827 : _7320;
    assign _7324 = _4491 ? _1827 : _7322;
    assign _216 = _7324;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1133 <= _1827;
        else
            _1133 <= _216;
    end
    assign _1138 = _1133 & _1137;
    assign f_flag13 = _1071 ? _1143 : _1138;
    assign _1126 = _1020[3:3];
    assign _1127 = _1126 ^ f_slot;
    assign _1128 = _534 & _1127;
    assign _1129 = ~ _1128;
    assign _1130 = _1125 & _1129;
    assign _1116 = _1020[2:2];
    assign _1117 = _1116 ^ f_slot;
    assign _1118 = _534 & _1117;
    assign _1119 = ~ _1118;
    assign _7328 = _5945 ? _4792 : _7326;
    assign _7326 = _4527 ? _4792 : _1115;
    assign _7329 = _2702 ? _7328 : _7326;
    assign _7331 = _2769 ? _1827 : _7329;
    assign _7333 = _4545 ? _1827 : _7331;
    assign _217 = _7333;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1115 <= _1827;
        else
            _1115 <= _217;
    end
    assign _1120 = _1115 & _1119;
    assign _1108 = _1020[2:2];
    assign _1109 = _1108 ^ f_slot;
    assign _1110 = _534 & _1109;
    assign _1111 = ~ _1110;
    assign _7362 = _7360 ? _4792 : _1107;
    assign _7363 = _2716 ? _7362 : _1107;
    assign _7364 = _5945 ? _1107 : _7363;
    assign _7365 = _2702 ? _7364 : _1107;
    assign _7367 = _2769 ? _1827 : _7365;
    assign _7369 = _4545 ? _1827 : _7367;
    assign _218 = _7369;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1107 <= _1827;
        else
            _1107 <= _218;
    end
    assign _1112 = _1107 & _1111;
    assign _1100 = _1020[2:2];
    assign _1101 = _1100 ^ f_slot;
    assign _1102 = _534 & _1101;
    assign _1103 = ~ _1102;
    assign _7416 = g_crc_0 == _7317;
    assign _7410 = g_crc_0[31:16];
    assign _7411 = _7410 ^ _7348;
    assign _7412 = _7411 & _7356;
    assign _7414 = _7412 == _1986;
    assign _7417 = _2770 ? _7416 : _7414;
    assign _7385 = _5936 == _7384;
    assign _7386 = ~ _7385;
    assign _7388 = _7378 ? _7387 : g_crc_bad_0;
    assign _7389 = _2716 ? _7388 : g_crc_bad_0;
    assign _7390 = _5945 ? g_crc_bad_0 : _7389;
    assign _7391 = _2702 ? _7390 : g_crc_bad_0;
    assign _7393 = _2769 ? _1827 : _7391;
    assign _219 = _7393;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_crc_bad_0 <= _1827;
        else
            g_crc_bad_0 <= _219;
    end
    assign _7387 = g_crc_bad_0 | _7386;
    assign _7404 = ~ _7387;
    assign _7403 = g_left == _7304;
    assign _7405 = _7403 ? _7404 : _1099;
    assign _7406 = _7378 ? _7405 : _1099;
    assign _7407 = _2716 ? _7406 : _1099;
    assign _7408 = _5945 ? _1099 : _7407;
    assign _7409 = _2702 ? _7408 : _1099;
    assign _7397 = ~ _4545;
    assign _7395 = ~ _2769;
    assign _7394 = g_rx_push_0 & _7334;
    assign _7396 = _7394 & _7395;
    assign _7398 = _7396 & _7397;
    assign _220 = _7398;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_resid_chk_0 <= _1827;
        else
            g_resid_chk_0 <= _220;
    end
    assign _7418 = g_resid_chk_0 ? _7417 : _7409;
    assign _7420 = _2769 ? _1827 : _7418;
    assign _7422 = _4545 ? _1827 : _7420;
    assign _221 = _7422;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1099 <= _1827;
        else
            _1099 <= _221;
    end
    assign _1104 = _1099 & _1103;
    assign _1092 = _1020[2:2];
    assign _1093 = _1092 ^ f_slot;
    assign _1094 = _534 & _1093;
    assign _1095 = ~ _1094;
    assign _1096 = _1091 & _1095;
    assign _7424 = 6'b111111;
    assign _7423 = _2185[5:0];
    assign _7425 = _7423 == _7424;
    assign _7426 = _4735 & _7425;
    assign _7427 = _7426 ? _2102 : _1082;
    assign _222 = _7427;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1082 <= _2125;
        else
            _1082 <= _222;
    end
    assign _1079 = 8'b11111110;
    assign _1083 = _1071 ? _1082 : _1079;
    assign _7428 = 4'b0101;
    assign _7429 = _5757 == _7428;
    assign _7430 = _7429 ? _2102 : _1074;
    assign _7431 = _5755 ? _7430 : _1074;
    assign _223 = _7431;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1074 <= _2127;
        else
            _1074 <= _223;
    end
    assign _1075 = _1074[6:0];
    assign _1076 = { _1075,
                     gnd };
    assign _1071 = _582[7:7];
    assign _1077 = _1071 ? _1074 : _1076;
    assign _1078 = f_rx_sr ^ _1077;
    assign _1084 = _1078 & _1083;
    assign f_match_a = _1084 == _2127;
    assign _1067 = _225[7:7];
    assign _1065 = _225[6:6];
    assign _1063 = _225[5:5];
    assign _1061 = _225[4:4];
    assign _1059 = _225[3:3];
    assign _1057 = _225[2:2];
    assign _1055 = _225[1:1];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7534 <= _2127;
        else
            _7534 <= _7531;
    end
    assign _7448 = f_w_rx_op == _2119;
    assign _7446 = f_w_rx_op == _2118;
    assign _7449 = _7446 | _7448;
    assign _7450 = _2018 & _7449;
    assign _7526 = _7450 ? _7525 : _2127;
    assign _7528 = _7444 ? _2127 : _7526;
    assign _224 = _7528;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7531 <= _2127;
        else
            _7531 <= _224;
    end
    assign _7535 = _534 ? _7534 : _7531;
    assign _225 = _7535;
    assign _1054 = _225[0:0];
    assign _1056 = _1054 ^ _1055;
    assign _1058 = _1056 ^ _1057;
    assign _1060 = _1058 ^ _1059;
    assign _1062 = _1060 ^ _1061;
    assign _1064 = _1062 ^ _1063;
    assign _1066 = _1064 ^ _1065;
    assign _1068 = _1066 ^ _1067;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7543 <= _1827;
        else
            _7543 <= _7540;
    end
    assign _7440 = ~ _3214;
    assign _7438 = f_w_rx_pin[1:1];
    assign _7437 = f_w_rx_op == _3878;
    assign _7439 = _7437 & _7438;
    assign _7441 = _7439 & _7440;
    assign _7434 = f_w_rx_pin[2:2];
    assign _7433 = f_w_rx_op == _3860;
    assign _7435 = _7433 & _7434;
    assign _7442 = _7435 | _7441;
    assign _7443 = _2018 & _7442;
    assign _7444 = f_start_ok | _7443;
    assign _7537 = _7444 ? _1827 : _1069;
    assign _226 = _7537;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7540 <= _1827;
        else
            _7540 <= _226;
    end
    assign _7544 = _534 ? _7543 : _7540;
    assign _227 = _7544;
    assign _1069 = _227 ^ _1068;
    assign _1052 = f_rx_sr[7:7];
    assign _1050 = f_rx_sr[6:6];
    assign _1048 = f_rx_sr[5:5];
    assign _1046 = f_rx_sr[4:4];
    assign _1044 = f_rx_sr[3:3];
    assign _1042 = f_rx_sr[2:2];
    assign _1040 = f_rx_sr[1:1];
    assign _1039 = f_rx_sr[0:0];
    assign _1041 = _1039 ^ _1040;
    assign _1043 = _1041 ^ _1042;
    assign _1045 = _1043 ^ _1044;
    assign _1047 = _1045 ^ _1046;
    assign _1049 = _1047 ^ _1048;
    assign _1051 = _1049 ^ _1050;
    assign _1053 = _1051 ^ _1052;
    assign _1038 = _582[3:3];
    assign f_flag6 = _1038 ? _1069 : _1053;
    assign _7586 = f_rx_used + _7304;
    assign _7584 = f_rx_used - _7304;
    assign _7587 = _3621 ? _7586 : _7584;
    assign _7580 = f_rx_rc - _7304;
    assign _7581 = _3640 ? _7580 : f_rx_rc;
    assign _7576 = ~ _313;
    assign _7570 = ~ f_eng_push;
    assign _7571 = _7553 & _7570;
    assign _7559 = _7553 & f_eng_push;
    assign _7558 = _7557 | _7553;
    assign _7560 = _5720 ? _7559 : _7558;
    assign _7549 = ~ _5720;
    assign _7554 = _7549 & _7553;
    assign _7561 = f_eng_wait ? _7560 : _7554;
    assign _7546 = ~ f_eng_push;
    assign _7545 = ~ f_eng_wait;
    assign _7547 = _7545 & _7546;
    assign _7548 = _313 | _7547;
    assign _7563 = _7548 ? _1827 : _7561;
    assign _228 = _7563;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7557 <= _1827;
        else
            _7557 <= _228;
    end
    assign _7572 = _7557 | _7571;
    assign _7569 = f_eng_wait & _5720;
    assign _7573 = _7569 & _7572;
    assign _7566 = ~ f_eng_push;
    assign _7567 = _7566 | _5720;
    assign _7184 = f_w_rx_pin[1:1];
    assign _7182 = ~ f_entry_now;
    assign _7183 = _5700 & _7182;
    assign _7185 = _7183 & _7184;
    assign _7550 = _7185 & _1036;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7553 <= _1827;
        else
            _7553 <= _7550;
    end
    assign _7564 = ~ f_eng_wait;
    assign _7565 = _7564 & _7553;
    assign _7568 = _7565 & _7567;
    assign _7574 = _7568 | _7573;
    assign _229 = _7574;
    assign _7577 = _229 & _7576;
    assign _7575 = ~ _7190;
    assign _7578 = _7575 | _7577;
    assign _7589 = _7578 ? _7588 : _7581;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7592 <= _3561;
        else
            _7592 <= _7589;
    end
    assign f_rx_rc = _7592;
    assign _3638 = f_rx_rc == _3561;
    assign _3639 = ~ _3638;
    assign _7594 = _2086 == _6094;
    assign _6264 = _2073 & _2078;
    assign _6265 = _6264 & _2083;
    assign _7595 = _6265 & _7594;
    assign _7598 = _7595 ? _4792 : _1827;
    assign _231 = _7598;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3636 <= _1827;
        else
            _3636 <= _231;
    end
    assign _3640 = _3636 & _3639;
    assign _3620 = ~ _313;
    assign _3618 = ~ _1032;
    assign _7605 = ~ _7604;
    assign _7601 = f_eng_wait | f_eng_push;
    assign _7599 = _5642 | _5657;
    assign _7600 = _5610 | _7599;
    assign _7602 = _7600 | _7601;
    assign _7606 = _7602 & _7605;
    assign f_rx_push = _7606;
    assign _3619 = f_rx_push & _3618;
    assign _3621 = _3619 & _3620;
    assign _7582 = _3621 ^ _3640;
    assign _7588 = _7582 ? _7587 : f_rx_used;
    assign _7607 = _313 ? _7581 : _7588;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7610 <= _3561;
        else
            _7610 <= _7607;
    end
    assign f_rx_used = _7610;
    assign _1032 = f_rx_used == _4749;
    assign _1037 = _1032 & _1036;
    assign _1015 = f_rx_sr[0:0];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7659 <= _2127;
        else
            _7659 <= _7656;
    end
    assign _7649 = f_tx_sr[7:1];
    assign _7650 = { vdd,
                     _7649 };
    assign _7645 = f_tx_sr[7:4];
    assign _7646 = { _4801,
                     _7645 };
    assign _7642 = f_tx_sr[7:2];
    assign _7643 = { _3878,
                     _7642 };
    assign _7639 = f_tx_sr[7:1];
    assign _7640 = { vdd,
                     _7639 };
    assign _4430 = f_w_rx_pin[1:0];
    assign _4428 = f_w_rx_op == _3860;
    assign _4431 = _4428 ? _4430 : _3860;
    always @* begin
        case (_4431)
        0:
            _7648 = _7640;
        1:
            _7648 = _7643;
        2:
            _7648 = _7646;
        default:
            _7648 = _2125;
        endcase
    end
    assign _7651 = f_entry_now ? _7650 : _7648;
    assign _7637 = _7001[7:7];
    assign _7636 = _7001[6:6];
    assign _7635 = _7001[5:5];
    assign _7634 = _7001[4:4];
    assign _7633 = _7001[3:3];
    assign _7632 = _7001[2:2];
    assign _7631 = _7001[1:1];
    assign _7630 = _7001[0:0];
    assign _7638 = { _7630,
                     _7631,
                     _7632,
                     _7633,
                     _7634,
                     _7635,
                     _7636,
                     _7637 };
    assign _7616 = f_tb_infl ? _4792 : f_tb_ok;
    assign _7618 = _7611 ? _1827 : _7616;
    assign _7620 = _6300 ? _1827 : _7618;
    assign _234 = _7620;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_ok <= _1827;
        else
            f_tb_ok <= _234;
    end
    assign _6995 = f_tb_ok & _3219;
    assign _6996 = ~ _6995;
    assign _6997 = { _6996,
                     _6996 };
    assign _6998 = { _6997,
                     _6997 };
    assign _6999 = { _6998,
                     _6998 };
    assign _7624 = _7611 ? _1827 : f_tb_rd;
    assign _7626 = _7622 ? _1827 : _7624;
    assign _7628 = _6300 ? _1827 : _7626;
    assign _235 = _7628;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_infl <= _1827;
        else
            f_tb_infl <= _235;
    end
    assign _7629 = f_tb_infl ? _3616 : f_tb_q;
    assign _236 = _7629;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_q <= _2127;
        else
            f_tb_q <= _236;
    end
    assign _7000 = f_tb_q | _6999;
    assign _6991 = _1030 ? _2125 : _6989;
    assign _7001 = f_tb_load ? _7000 : _6991;
    always @* begin
        case (f_a_tx_op)
        0:
            _7652 = f_tx_sr;
        1:
            _7652 = _7001;
        2:
            _7652 = _7638;
        default:
            _7652 = _7651;
        endcase
    end
    assign _7653 = f_act_en ? _7652 : f_tx_sr;
    assign _237 = _7653;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7656 <= _2127;
        else
            _7656 <= _237;
    end
    assign _7660 = _534 ? _7659 : _7656;
    assign f_tx_sr = _7660;
    assign _1014 = f_tx_sr[0:0];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7692 <= _2127;
        else
            _7692 <= _5589;
    end
    assign _7661 = 8'b00001000;
    assign _7665 = _5757 == _4801;
    assign _7666 = _7665 ? _2102 : _7663;
    assign _7667 = _5755 ? _7666 : _7663;
    assign _239 = _7667;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7663 <= _7661;
        else
            _7663 <= _239;
    end
    assign _7686 = _242 + _5635;
    assign _7672 = _5757 == _6187;
    assign _7673 = _7672 ? _2102 : _7670;
    assign _7674 = _5755 ? _7673 : _7670;
    assign _240 = _7674;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7670 <= _7084;
        else
            _7670 <= _240;
    end
    assign _7684 = _2021[7:7];
    assign _7687 = _7684 ? _7686 : _7670;
    assign _7683 = _242 - _5635;
    assign _7680 = f_rec[22:21];
    assign _7678 = _1281[90:89];
    assign _7677 = _1269[90:89];
    assign _7676 = _1260[90:89];
    assign _7675 = _603[90:89];
    always @* begin
        case (f_winner)
        0:
            _7679 = _7675;
        1:
            _7679 = _7676;
        2:
            _7679 = _7677;
        default:
            _7679 = _7678;
        endcase
    end
    assign _7681 = f_entry_now ? _7680 : _7679;
    always @* begin
        case (_7681)
        0:
            _7688 = _242;
        1:
            _7688 = _7683;
        2:
            _7688 = _7687;
        default:
            _7688 = _7663;
        endcase
    end
    assign _7689 = f_act_en ? _7688 : _242;
    assign _241 = _7689;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5589 <= _2127;
        else
            _5589 <= _241;
    end
    assign _7693 = _534 ? _7692 : _5589;
    assign _242 = _7693;
    assign _1013 = _242 == _2127;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9941 <= _1827;
        else
            _9941 <= _9938;
    end
    assign f_tx_head_mark = _6988[8:8];
    assign _9932 = { f_tx_head_mark,
                     _6989 };
    assign _9933 = _9932[8:8];
    assign _1029 = ~ _1028;
    assign _9907 = _423 + _7304;
    assign _9905 = _423 - _7304;
    assign _9908 = _6794 ? _9907 : _9905;
    assign _5612 = _423 == _4749;
    assign _6793 = ~ _5612;
    assign _6790 = ~ _5598;
    assign _7699 = _7696 ? _4792 : _1827;
    assign _243 = _7699;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6086 <= _1827;
        else
            _6086 <= _243;
    end
    assign _6791 = _6086 & _6790;
    assign _5605 = _1020[2:2];
    assign _5604 = _1020[0:0];
    assign _5606 = _5604 ^ _5605;
    assign _5607 = _534 & _5606;
    assign _5608 = ~ _5607;
    assign _5600 = _1020[2:2];
    assign _5599 = _1020[1:1];
    assign _5601 = _5599 ^ _5600;
    assign _5602 = _534 & _5601;
    assign _5603 = ~ _5602;
    assign _5609 = _5598 ? _5608 : _5603;
    assign _5595 = _2231 & _2235;
    assign _5596 = ~ _5595;
    assign _2825 = ~ g_rx_push_0;
    assign _2819 = g_bitpos + _4827;
    assign _2814 = ~ _2715;
    assign g_tx_bit = _2804 & _2812;
    assign _2815 = g_tx_bit & _2814;
    assign _2816 = _2815 & g_data_left;
    assign _2817 = _2756 | _2816;
    assign _2820 = _2817 ? _2819 : g_bitpos;
    assign _2822 = _2820 == _1835;
    assign _2823 = ~ _2822;
    assign _2785 = ~ _2770;
    assign _2784 = _2783 & _2235;
    assign _2786 = _2784 & _2785;
    assign _2824 = _2786 & _2823;
    assign _2826 = _2824 & _2825;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2829 <= _1827;
        else
            _2829 <= _2826;
    end
    assign _2771 = _2769 & _2770;
    assign _2772 = ~ _2771;
    assign _2761 = g_bitpos == _4820;
    assign _2748 = g_cnt[5:0];
    assign _2753 = _2748 < _2752;
    assign _2754 = ~ _2753;
    assign _2744 = g_cnt[15:6];
    assign _2746 = _2744 == _1839;
    assign _2747 = ~ _2746;
    assign _2755 = _2747 | _2754;
    assign _2721 = ~ g_hunt;
    assign _9894 = ~ _2489;
    assign _9895 = _2235 & _9894;
    assign _9896 = _9895 | _2788;
    assign _9899 = _9896 ? _2118 : _2119;
    assign _9887 = ~ _2812;
    assign _9888 = _2804 & _9887;
    assign _9889 = _1091 | _9888;
    assign _9890 = _9889 | _9879;
    assign _9892 = _9890 ? _2119 : _9886;
    assign _9873 = g_run + _4827;
    assign _9870 = g_run + _4827;
    assign _9866 = vdd == g_last_0;
    assign _9864 = g_run == _1835;
    assign _9865 = ~ _9864;
    assign _9867 = _9865 & _9866;
    assign _9871 = _9867 ? _9870 : _4827;
    assign _9862 = _2706 == _2119;
    assign _9874 = _9862 ? _9873 : _9871;
    assign _9875 = _9874 == _2713;
    assign _9856 = g_run + _4827;
    assign _9852 = gnd == g_last_0;
    assign _9850 = g_run == _1835;
    assign _9851 = ~ _9850;
    assign _9853 = _9851 & _9852;
    assign _9857 = _9853 ? _9856 : _4827;
    assign _9848 = _2706 == _2119;
    assign _9859 = _9848 ? _1835 : _9857;
    assign _9860 = _9859 == _2713;
    assign _9876 = _5936 ? _9875 : _9860;
    assign _9877 = _2709 & _9876;
    assign _9878 = ~ _9877;
    assign _9844 = g_left == _7304;
    assign _9842 = g_left == _3561;
    assign _9845 = _7378 ? _9844 : _9842;
    assign _9837 = g_cnt + _10240;
    assign _9838 = _9837 == _2741;
    assign _9835 = g_cnt == _2741;
    assign _9839 = _2743 ? _9838 : _9835;
    assign _9833 = ~ _5945;
    assign _9831 = ~ g_hunt;
    assign _9832 = _2702 & _9831;
    assign _9834 = _9832 & _9833;
    assign _9840 = _9834 & _9839;
    assign _9846 = _9840 & _9845;
    assign _9879 = _9846 & _9878;
    assign _9881 = _9879 ? _3878 : _9830;
    assign _9883 = _5945 ? _3860 : _9881;
    assign _9827 = _2812 ? _9825 : _3878;
    assign _9821 = _2243 & _2512;
    assign _9823 = _9821 ? _2119 : g_mode_0;
    assign _9825 = _2790 ? _2119 : _9823;
    assign _9828 = _2804 ? _9827 : _9825;
    assign _7731 = _2812 ? _7730 : _7702;
    assign _7732 = _2804 ? _7731 : _7702;
    assign _244 = _7732;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7702 <= _1827;
        else
            _7702 <= _244;
    end
    assign _7744 = ~ _7730;
    assign _7742 = ~ f_lane0_out;
    assign _7743 = _7730 ? f_lane0_out : _7742;
    always @* begin
        case (_2513)
        0:
            _7745 = _7730;
        1:
            _7745 = _7743;
        2:
            _7745 = _7744;
        default:
            _7745 = _7730;
        endcase
    end
    assign _7746 = _2812 ? _7745 : _4792;
    assign _7747 = _2804 ? _7746 : f_lane0_out;
    assign _7739 = ~ _2803;
    assign _7736 = _2513 == _2119;
    assign _7733 = ~ _2235;
    assign _7734 = _2245 & _7733;
    assign _7737 = _7734 & _7736;
    assign _7738 = _7737 & _2701;
    assign _7740 = _7738 & _7739;
    assign _7748 = _7740 ? _7702 : _7747;
    assign _7750 = _4527 ? _4792 : _7748;
    assign _7752 = _2783 ? _4792 : _7750;
    assign _7754 = _2769 ? _4792 : _7752;
    assign _7756 = _4545 ? _4792 : _7754;
    assign _245 = _7756;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _245;
    end
    assign _4525 = _2505 == f_lane0_out;
    assign _4526 = ~ _4525;
    assign _4521 = _2513 == _2119;
    assign _4522 = ~ _4521;
    assign _4518 = ~ _2483;
    assign _4516 = _2234[6:6];
    assign _9788 = ~ _2852;
    assign _9789 = _2307 & _9788;
    assign _9790 = _9789 | _3145;
    assign _9793 = _9790 ? _2118 : _2119;
    assign _9781 = ~ _3169;
    assign _9782 = _3161 & _9781;
    assign _9783 = _1125 | _9782;
    assign _9784 = _9783 | _9773;
    assign _9786 = _9784 ? _2119 : _9780;
    assign _9767 = g_run_0 + _4827;
    assign _9764 = g_run_0 + _4827;
    assign _9760 = vdd == g_last;
    assign _9758 = g_run_0 == _1835;
    assign _9759 = ~ _9758;
    assign _9761 = _9759 & _9760;
    assign _9765 = _9761 ? _9764 : _4827;
    assign _9756 = _3063 == _2119;
    assign _9768 = _9756 ? _9767 : _9765;
    assign _9769 = _9768 == _3070;
    assign _9750 = g_run_0 + _4827;
    assign _9746 = gnd == g_last;
    assign _9744 = g_run_0 == _1835;
    assign _9745 = ~ _9744;
    assign _9747 = _9745 & _9746;
    assign _9751 = _9747 ? _9750 : _4827;
    assign _9742 = _3063 == _2119;
    assign _9753 = _9742 ? _1835 : _9751;
    assign _9754 = _9753 == _3070;
    assign _9770 = _5977 ? _9769 : _9754;
    assign _9771 = _3066 & _9770;
    assign _9772 = ~ _9771;
    assign _9738 = g_left_0 == _7304;
    assign _9736 = g_left_0 == _3561;
    assign _9739 = _7280 ? _9738 : _9736;
    assign _9731 = g_cnt_0 + _10240;
    assign _9732 = _9731 == _3098;
    assign _9729 = g_cnt_0 == _3098;
    assign _9733 = _3100 ? _9732 : _9729;
    assign _9727 = ~ _5986;
    assign _9725 = ~ g_hunt_0;
    assign _9726 = _3059 & _9725;
    assign _9728 = _9726 & _9727;
    assign _9734 = _9728 & _9733;
    assign _9740 = _9734 & _9739;
    assign _9773 = _9740 & _9772;
    assign _9775 = _9773 ? _3878 : _9724;
    assign _9777 = _5986 ? _3860 : _9775;
    assign _9721 = _3169 ? _9719 : _3878;
    assign _9715 = _2315 & _2875;
    assign _9717 = _9715 ? _2119 : g_mode;
    assign _9719 = _3147 ? _2119 : _9717;
    assign _9722 = _3161 ? _9721 : _9719;
    assign _9724 = _4473 ? _3860 : _9722;
    assign _3022 = _3016 == _1986;
    assign _3019 = _2935 == _3016;
    assign _3010 = _2899[15:2];
    assign _3011 = { _3860,
                     _3010 };
    assign _3007 = _2899[15:1];
    assign _3008 = { _1827,
                     _3007 };
    assign _3012 = _3008 + _3011;
    assign _3004 = _2899[15:1];
    assign _3005 = { _1827,
                     _3004 };
    assign _3002 = _2307 & _2878;
    assign _3013 = _3002 ? _3012 : _3005;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3016 <= _1986;
        else
            _3016 <= _3013;
    end
    assign _3017 = g_ph_0 == _3016;
    assign _3001 = ~ _3000;
    assign _3018 = _3001 & _3017;
    assign _3020 = _2994 ? _3019 : _3018;
    assign _3023 = _2888 ? _3022 : _3020;
    assign _9671 = ~ _2974;
    assign _9669 = ~ _5966;
    assign _9667 = ~ _2852;
    assign _9668 = _2878 & _9667;
    assign _9670 = _9668 & _9669;
    assign _9672 = _9670 & _9671;
    assign _9665 = ~ _7245;
    assign _9666 = g_hunt_0 & _9665;
    assign _9673 = _9666 & _9672;
    assign _9674 = _3073 ? _9673 : _9664;
    assign _5984 = _5977 == _5983;
    assign _5985 = ~ _5984;
    assign _3070 = _3062[4:2];
    assign _9644 = g_run_0 + _4827;
    assign _9645 = _5977 ? _9644 : _1835;
    assign _9640 = g_run_0 + _4827;
    assign _9636 = _5977 == g_last;
    assign _9634 = g_run_0 == _1835;
    assign _9635 = ~ _9634;
    assign _9637 = _9635 & _9636;
    assign _9641 = _9637 ? _9640 : _4827;
    assign _9632 = _3063 == _2119;
    assign _9646 = _9632 ? _9645 : _9641;
    assign _9647 = _5986 ? _9630 : _9646;
    assign _9626 = g_run_0 + _4827;
    assign _9627 = _7787 ? _9626 : _1835;
    assign _9622 = g_run_0 + _4827;
    assign _9618 = _7787 == g_last;
    assign _9616 = g_run_0 == _1835;
    assign _9617 = ~ _9616;
    assign _9619 = _9617 & _9618;
    assign _9623 = _9619 ? _9622 : _4827;
    assign _9614 = _3063 == _2119;
    assign _9628 = _9614 ? _9627 : _9623;
    assign _9629 = _3169 ? _9628 : g_run_0;
    assign _3149 = ~ _2307;
    assign _9599 = ~ _2355;
    assign _2362 = f_pkt_tx_req1 | _2361;
    assign _2256 = ~ _2255;
    assign _9200 = _2255 ? _4792 : _2250;
    assign _5870 = ~ _5840;
    assign _2698 = f_strobes[7:7];
    assign _2697 = f_strobes[6:6];
    assign _2696 = f_strobes[5:5];
    assign _2695 = f_strobes[4:4];
    assign _2694 = f_strobes[3:3];
    assign _2693 = f_strobes[2:2];
    assign _2692 = f_strobes[1:1];
    assign _4505 = ~ _3160;
    assign _4498 = _3161 & _4497;
    assign _7991 = _4498 ? _3169 : g_ck_slot;
    assign _7788 = _3169 ? _7787 : _7759;
    assign _7789 = _3161 ? _7788 : _7759;
    assign _246 = _7789;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7759 <= _1827;
        else
            _7759 <= _246;
    end
    assign _7978 = ~ _7787;
    assign _7976 = ~ f_lane1_out;
    assign _7977 = _7787 ? f_lane1_out : _7976;
    assign _7792 = _5986 ? _7791 : _5977;
    assign _7790 = _3169 ? _7787 : g_last;
    assign _7791 = _3161 ? _7790 : g_last;
    assign _7793 = _3059 ? _7792 : _7791;
    assign _7795 = _3126 ? _4792 : _7793;
    assign _247 = _7795;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_last <= vdd;
        else
            g_last <= _247;
    end
    assign _5982 = ~ g_last;
    assign _5979 = _3063 == _2118;
    assign _5983 = _5979 ? _5982 : gnd;
    assign _7784 = _7776[7:7];
    assign _7783 = _7776[6:6];
    assign _7782 = _7776[5:5];
    assign _7781 = _7776[4:4];
    assign _7780 = _7776[3:3];
    assign _7779 = _7776[2:2];
    assign _7778 = _7776[1:1];
    assign _7774 = _7766[7:7];
    assign _7773 = _7766[6:6];
    assign _7772 = _7766[5:5];
    assign _7771 = _7766[4:4];
    assign _7770 = _7766[3:3];
    assign _7769 = _7766[2:2];
    assign _7768 = _7766[1:1];
    assign _7767 = _7766[0:0];
    assign _7775 = { _7767,
                     _7768,
                     _7769,
                     _7770,
                     _7771,
                     _7772,
                     _7773,
                     _7774 };
    assign _7776 = _7760 ? _7766 : _7775;
    assign _7777 = _7776[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _7785 = _7777;
        1:
            _7785 = _7778;
        2:
            _7785 = _7779;
        3:
            _7785 = _7780;
        4:
            _7785 = _7781;
        5:
            _7785 = _7782;
        6:
            _7785 = _7783;
        default:
            _7785 = _7784;
        endcase
    end
    assign _7285 = _2306[7:7];
    assign _7806 = _417[1:1];
    assign _7807 = ~ _7806;
    assign _7802 = _2185[4:0];
    assign _7804 = _7802 == _3718;
    assign _7799 = _2185[5:5];
    assign _7801 = _7799 == _4792;
    assign _7805 = _7801 & _7804;
    assign _7808 = _7805 & _7807;
    assign _7809 = _7808 ? _2102 : _7798;
    assign _7810 = _6122 ? _7809 : _7798;
    assign _248 = _7810;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7798 <= _2127;
        else
            _7798 <= _248;
    end
    assign _7821 = _417[1:1];
    assign _7822 = ~ _7821;
    assign _7817 = _2185[4:0];
    assign _7819 = _7817 == _3724;
    assign _7814 = _2185[5:5];
    assign _7816 = _7814 == _4792;
    assign _7820 = _7816 & _7819;
    assign _7823 = _7820 & _7822;
    assign _7824 = _7823 ? _2102 : _7813;
    assign _7825 = _6122 ? _7824 : _7813;
    assign _249 = _7825;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7813 <= _2127;
        else
            _7813 <= _249;
    end
    assign _7836 = _417[1:1];
    assign _7837 = ~ _7836;
    assign _7832 = _2185[4:0];
    assign _7834 = _7832 == _3730;
    assign _7829 = _2185[5:5];
    assign _7831 = _7829 == _4792;
    assign _7835 = _7831 & _7834;
    assign _7838 = _7835 & _7837;
    assign _7839 = _7838 ? _2102 : _7828;
    assign _7840 = _6122 ? _7839 : _7828;
    assign _250 = _7840;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7828 <= _2127;
        else
            _7828 <= _250;
    end
    assign _7851 = _417[1:1];
    assign _7852 = ~ _7851;
    assign _7847 = _2185[4:0];
    assign _7849 = _7847 == _3736;
    assign _7844 = _2185[5:5];
    assign _7846 = _7844 == _4792;
    assign _7850 = _7846 & _7849;
    assign _7853 = _7850 & _7852;
    assign _7854 = _7853 ? _2102 : _7843;
    assign _7855 = _6122 ? _7854 : _7843;
    assign _251 = _7855;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7843 <= _2127;
        else
            _7843 <= _251;
    end
    assign _7963 = { _7843,
                     _7828,
                     _7813,
                     _7798 };
    assign _7956 = g_crc[30:0];
    assign _7958 = { _7956,
                     _1827 };
    assign _7949 = g_crc[31:31];
    assign _7950 = _5977 ^ _7949;
    assign _7952 = _7950 ? _7925 : _2091;
    assign _7946 = g_crc[30:0];
    assign _7948 = { _7946,
                     _1827 };
    assign _7953 = _7948 ^ _7952;
    assign _7938 = g_cnt_0[5:0];
    assign _7943 = _7938 < _7942;
    assign _7944 = ~ _7943;
    assign _7933 = g_cnt_0[15:6];
    assign _7935 = _7933 == _1839;
    assign _7936 = ~ _7935;
    assign _7932 = ~ _7220;
    assign _7937 = _7932 | _7936;
    assign _7945 = _7937 | _7944;
    assign _7954 = _7945 ? _7953 : _7931;
    assign _7955 = _3100 ? _7954 : _7931;
    assign _7959 = _7280 ? _7958 : _7955;
    assign _7960 = _3073 ? _7959 : _7931;
    assign _7961 = _5986 ? _7931 : _7960;
    assign _7866 = _417[1:1];
    assign _7867 = ~ _7866;
    assign _7862 = _2185[4:0];
    assign _7864 = _7862 == _3694;
    assign _7859 = _2185[5:5];
    assign _7861 = _7859 == _4792;
    assign _7865 = _7861 & _7864;
    assign _7868 = _7865 & _7867;
    assign _7869 = _7868 ? _2102 : _7858;
    assign _7870 = _6122 ? _7869 : _7858;
    assign _252 = _7870;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7858 <= _2127;
        else
            _7858 <= _252;
    end
    assign _7881 = _417[1:1];
    assign _7882 = ~ _7881;
    assign _7877 = _2185[4:0];
    assign _7879 = _7877 == _3700;
    assign _7874 = _2185[5:5];
    assign _7876 = _7874 == _4792;
    assign _7880 = _7876 & _7879;
    assign _7883 = _7880 & _7882;
    assign _7884 = _7883 ? _2102 : _7873;
    assign _7885 = _6122 ? _7884 : _7873;
    assign _253 = _7885;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7873 <= _2127;
        else
            _7873 <= _253;
    end
    assign _7896 = _417[1:1];
    assign _7897 = ~ _7896;
    assign _7892 = _2185[4:0];
    assign _7894 = _7892 == _3706;
    assign _7889 = _2185[5:5];
    assign _7891 = _7889 == _4792;
    assign _7895 = _7891 & _7894;
    assign _7898 = _7895 & _7897;
    assign _7899 = _7898 ? _2102 : _7888;
    assign _7900 = _6122 ? _7899 : _7888;
    assign _254 = _7900;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7888 <= _2127;
        else
            _7888 <= _254;
    end
    assign _7911 = _417[1:1];
    assign _7912 = ~ _7911;
    assign _7907 = _2185[4:0];
    assign _7909 = _7907 == _3712;
    assign _7904 = _2185[5:5];
    assign _7906 = _7904 == _4792;
    assign _7910 = _7906 & _7909;
    assign _7913 = _7910 & _7912;
    assign _7914 = _7913 ? _2102 : _7903;
    assign _7915 = _6122 ? _7914 : _7903;
    assign _255 = _7915;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7903 <= _2127;
        else
            _7903 <= _255;
    end
    assign _7925 = { _7903,
                     _7888,
                     _7873,
                     _7858 };
    assign _7922 = g_crc[31:31];
    assign _7923 = _7787 ^ _7922;
    assign _7926 = _7923 ? _7925 : _2091;
    assign _7919 = g_crc[30:0];
    assign _7921 = { _7919,
                     _1827 };
    assign _7927 = _7921 ^ _7926;
    assign _7916 = g_crc[30:0];
    assign _7918 = { _7916,
                     _1827 };
    assign _7928 = g_data_left_0 ? _7927 : _7918;
    assign _7929 = _3072 ? g_crc : _7928;
    assign _7930 = _3169 ? _7929 : g_crc;
    assign _7931 = _3161 ? _7930 : g_crc;
    assign _7962 = _3059 ? _7961 : _7931;
    assign _7964 = _3126 ? _7963 : _7962;
    assign _7966 = _4491 ? _2091 : _7964;
    assign _256 = _7966;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_crc <= _2091;
        else
            g_crc <= _256;
    end
    assign _7284 = g_crc[31:31];
    assign _7286 = _7284 ^ _7285;
    assign _7786 = g_data_left_0 ? _7785 : _7286;
    assign _7787 = _3072 ? _5983 : _7786;
    always @* begin
        case (_2876)
        0:
            _7979 = _7787;
        1:
            _7979 = _7977;
        2:
            _7979 = _7978;
        default:
            _7979 = _7787;
        endcase
    end
    assign _7980 = _3169 ? _7979 : _4792;
    assign _7981 = _3161 ? _7980 : f_lane1_out;
    assign _3055 = f_strobes[7:7];
    assign _3054 = f_strobes[6:6];
    assign _3053 = f_strobes[5:5];
    assign _3052 = f_strobes[4:4];
    assign _3051 = f_strobes[3:3];
    assign _3050 = f_strobes[2:2];
    assign _3049 = f_strobes[1:1];
    assign _3048 = f_strobes[0:0];
    assign _3047 = _2849[6:4];
    always @* begin
        case (_3047)
        0:
            f_samp1 = _3048;
        1:
            f_samp1 = _3049;
        2:
            f_samp1 = _3050;
        3:
            f_samp1 = _3051;
        4:
            f_samp1 = _3052;
        5:
            f_samp1 = _3053;
        6:
            f_samp1 = _3054;
        default:
            f_samp1 = _3055;
        endcase
    end
    assign _3044 = ~ _3038;
    assign _3045 = _3041 & _3044;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3041 <= _1827;
        else
            _3041 <= _3038;
    end
    assign _3042 = ~ _3041;
    assign _3034 = _552[7:7];
    assign _3033 = _552[6:6];
    assign _3032 = _552[5:5];
    assign _3031 = _552[4:4];
    assign _3030 = _552[3:3];
    assign _3029 = _552[2:2];
    assign _3028 = _552[1:1];
    assign _3027 = _552[0:0];
    assign _3026 = _2855[2:0];
    always @* begin
        case (_3026)
        0:
            _3035 = _3027;
        1:
            _3035 = _3028;
        2:
            _3035 = _3029;
        3:
            _3035 = _3030;
        4:
            _3035 = _3031;
        5:
            _3035 = _3032;
        6:
            _3035 = _3033;
        default:
            _3035 = _3034;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3038 <= _1827;
        else
            _3038 <= _3035;
    end
    assign _3043 = _3038 & _3042;
    assign _3025 = _2306[2:2];
    assign _3046 = _3025 ? _3045 : _3043;
    assign _3057 = _2851 ? f_samp1 : _3046;
    assign _3156 = g_ph_0 == _1986;
    assign _3153 = ~ _3000;
    assign _3152 = ~ _2994;
    assign _3154 = _3152 & _3153;
    assign _3157 = _3154 & _3156;
    assign _3158 = _2888 ? vdd : _3157;
    assign _3151 = ~ _2884;
    assign _3159 = _3151 & _3158;
    assign _3160 = _2852 ? _3057 : _3159;
    assign _7973 = ~ _3160;
    assign _7970 = _2876 == _2119;
    assign _7967 = ~ _2307;
    assign _7968 = _2317 & _7967;
    assign _7971 = _7968 & _7970;
    assign _7972 = _7971 & _3058;
    assign _7974 = _7972 & _7973;
    assign _7982 = _7974 ? _7759 : _7981;
    assign _7984 = _4473 ? _4792 : _7982;
    assign _7986 = _3140 ? _4792 : _7984;
    assign _7988 = _3126 ? _4792 : _7986;
    assign _7990 = _4491 ? _4792 : _7988;
    assign _257 = _7990;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _257;
    end
    assign _4471 = _2868 == f_lane1_out;
    assign _4472 = ~ _4471;
    assign _4467 = _2876 == _2119;
    assign _4468 = ~ _4467;
    assign _4464 = ~ _2846;
    assign _4462 = _2306[6:6];
    assign _4460 = ~ _2307;
    assign _4461 = _2317 & _4460;
    assign _4463 = _4461 & _4462;
    assign _4465 = _4463 & _4464;
    assign _4469 = _4465 & _4468;
    assign _4470 = _4469 & _3058;
    assign _4473 = _4470 & _4472;
    assign _4474 = _4473 | _3140;
    assign _4475 = _4474 | _3126;
    assign _4492 = _4475 | _4491;
    assign _7993 = _4492 ? _1827 : _7991;
    assign _258 = _7993;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_ck_slot <= _1827;
        else
            g_ck_slot <= _258;
    end
    assign _4496 = ~ _2846;
    assign _4494 = _2849[0:0];
    assign _4493 = ~ _2307;
    assign _4495 = _4493 & _4494;
    assign _4497 = _4495 & _4496;
    assign _4499 = _4497 & _2317;
    assign _4503 = _4499 & g_ck_slot;
    assign _4504 = _4503 & _3058;
    assign f_strobe1 = _4504 & _4505;
    assign _4559 = ~ _2803;
    assign _2662 = _2656 == _1986;
    assign _2659 = _2575 == _2656;
    assign _2650 = _2536[15:2];
    assign _2651 = { _3860,
                     _2650 };
    assign _2647 = _2536[15:1];
    assign _2648 = { _1827,
                     _2647 };
    assign _2652 = _2648 + _2651;
    assign _2644 = _2536[15:1];
    assign _2645 = { _1827,
                     _2644 };
    assign _2642 = _2235 & _2515;
    assign _2653 = _2642 ? _2652 : _2645;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2656 <= _1986;
        else
            _2656 <= _2653;
    end
    assign _2657 = g_ph == _2656;
    assign _2641 = ~ _2640;
    assign _2658 = _2641 & _2657;
    assign _2660 = _2634 ? _2659 : _2658;
    assign _2663 = _2525 ? _2662 : _2660;
    assign _2522 = ~ _2521;
    assign _2664 = _2522 & _2663;
    assign _2701 = _2489 ? _2700 : _2664;
    assign _4552 = _2804 & _4551;
    assign _7994 = _4552 ? _2812 : g_ck_slot_0;
    assign _4528 = _4527 | _2783;
    assign _4529 = _4528 | _2769;
    assign _4546 = _4529 | _4545;
    assign _7996 = _4546 ? _1827 : _7994;
    assign _259 = _7996;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_ck_slot_0 <= _1827;
        else
            g_ck_slot_0 <= _259;
    end
    assign _4550 = ~ _2483;
    assign _4548 = _2486[0:0];
    assign _4547 = ~ _2235;
    assign _4549 = _4547 & _4548;
    assign _4551 = _4549 & _4550;
    assign _4553 = _4551 & _2245;
    assign _4557 = _4553 & g_ck_slot_0;
    assign _4558 = _4557 & _2701;
    assign f_strobe0 = _4558 & _4559;
    assign _7997 = f_strobe0 | f_strobe1;
    assign _260 = _7997;
    assign _8051 = f_strobes[6:0];
    assign _8052 = { _8051,
                     _260 };
    assign _8045 = f_lane_cmd == _6094;
    assign _8040 = _1020[3:3];
    assign _8041 = _8040 ^ f_slot;
    assign _8042 = _534 & _8041;
    assign _8043 = ~ _8042;
    assign _8046 = _8043 & _8045;
    assign _8047 = _8046 & _2307;
    assign _8048 = _8047 & _2850;
    assign _8036 = f_lane_cmd == _4827;
    assign _8031 = _1020[2:2];
    assign _8032 = _8031 ^ f_slot;
    assign _8033 = _534 & _8032;
    assign _8034 = ~ _8033;
    assign _8037 = _8034 & _8036;
    assign _8038 = _8037 & _2235;
    assign _8039 = _8038 & _2487;
    assign _8049 = _8039 | _8048;
    assign _8022 = _1020[3:3];
    assign _8023 = _8022 ^ f_slot;
    assign _8024 = _534 & _8023;
    assign _8025 = ~ _8024;
    assign _8026 = ~ _8025;
    assign _8027 = _3967 | _8026;
    assign _8028 = _3966 & _8027;
    assign _8019 = f_lane_cmd == _4756;
    assign _8014 = _1020[3:3];
    assign _8015 = _8014 ^ f_slot;
    assign _8016 = _534 & _8015;
    assign _8017 = ~ _8016;
    assign _8020 = _8017 & _8019;
    assign _8021 = _8020 | _3962;
    assign _8029 = _8021 | _8028;
    assign _8006 = _1020[2:2];
    assign _8007 = _8006 ^ f_slot;
    assign _8008 = _534 & _8007;
    assign _8009 = ~ _8008;
    assign _8010 = ~ _8009;
    assign _8011 = _3967 | _8010;
    assign _8012 = _3966 & _8011;
    assign _8003 = f_lane_cmd == _4756;
    assign _7998 = _1020[2:2];
    assign _7999 = _7998 ^ f_slot;
    assign _8000 = _534 & _7999;
    assign _8001 = ~ _8000;
    assign _8004 = _8001 & _8003;
    assign _8005 = _8004 | _3962;
    assign _8013 = _8005 | _8012;
    assign _8030 = _8013 | _8029;
    assign _8050 = _8030 | _8049;
    assign _261 = _8050;
    assign _8054 = _261 ? _2127 : _8052;
    assign _262 = _8054;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_strobes <= _2127;
        else
            f_strobes <= _262;
    end
    assign _2691 = f_strobes[0:0];
    assign _2687 = _2486[6:4];
    always @* begin
        case (_2687)
        0:
            f_samp0 = _2691;
        1:
            f_samp0 = _2692;
        2:
            f_samp0 = _2693;
        3:
            f_samp0 = _2694;
        4:
            f_samp0 = _2695;
        5:
            f_samp0 = _2696;
        6:
            f_samp0 = _2697;
        default:
            f_samp0 = _2698;
        endcase
    end
    assign _2684 = ~ _2678;
    assign _2685 = _2681 & _2684;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2681 <= _1827;
        else
            _2681 <= _2678;
    end
    assign _2682 = ~ _2681;
    assign _2674 = _552[7:7];
    assign _2673 = _552[6:6];
    assign _2672 = _552[5:5];
    assign _2671 = _552[4:4];
    assign _2670 = _552[3:3];
    assign _2669 = _552[2:2];
    assign _2668 = _552[1:1];
    assign _2667 = _552[0:0];
    assign _2666 = _2492[2:0];
    always @* begin
        case (_2666)
        0:
            _2675 = _2667;
        1:
            _2675 = _2668;
        2:
            _2675 = _2669;
        3:
            _2675 = _2670;
        4:
            _2675 = _2671;
        5:
            _2675 = _2672;
        6:
            _2675 = _2673;
        default:
            _2675 = _2674;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2678 <= _1827;
        else
            _2678 <= _2675;
    end
    assign _2683 = _2678 & _2682;
    assign _2665 = _2234[2:2];
    assign _2686 = _2665 ? _2685 : _2683;
    assign _2700 = _2488 ? f_samp0 : _2686;
    assign _2799 = g_ph == _1986;
    assign _2796 = ~ _2640;
    assign _2795 = ~ _2634;
    assign _2797 = _2795 & _2796;
    assign _2800 = _2797 & _2799;
    assign _2801 = _2525 ? vdd : _2800;
    assign _9111 = ~ _2614;
    assign _9109 = ~ _5925;
    assign _9107 = ~ _2489;
    assign _9108 = _2515 & _9107;
    assign _9110 = _9108 & _9109;
    assign _9112 = _9110 & _9111;
    assign _9105 = ~ _7359;
    assign _9106 = g_hunt & _9105;
    assign _9113 = _9106 & _9112;
    assign _9114 = _2716 ? _9113 : _9104;
    assign _5943 = _5936 == _5942;
    assign _5944 = ~ _5943;
    assign _2713 = _2705[4:2];
    assign _9084 = g_run + _4827;
    assign _9085 = _5936 ? _9084 : _1835;
    assign _9080 = g_run + _4827;
    assign _9076 = _5936 == g_last_0;
    assign _9074 = g_run == _1835;
    assign _9075 = ~ _9074;
    assign _9077 = _9075 & _9076;
    assign _9081 = _9077 ? _9080 : _4827;
    assign _9072 = _2706 == _2119;
    assign _9086 = _9072 ? _9085 : _9081;
    assign _9087 = _5945 ? _9070 : _9086;
    assign _9066 = g_run + _4827;
    assign _9067 = _7730 ? _9066 : _1835;
    assign _9062 = g_run + _4827;
    assign _8057 = _5945 ? _8056 : _5936;
    assign _8055 = _2812 ? _7730 : g_last_0;
    assign _8056 = _2804 ? _8055 : g_last_0;
    assign _8058 = _2702 ? _8057 : _8056;
    assign _8060 = _2769 ? _4792 : _8058;
    assign _263 = _8060;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_last_0 <= vdd;
        else
            g_last_0 <= _263;
    end
    assign _5941 = ~ g_last_0;
    assign _5938 = _2706 == _2118;
    assign _5942 = _5938 ? _5941 : gnd;
    assign _7727 = _7719[7:7];
    assign _7726 = _7719[6:6];
    assign _7725 = _7719[5:5];
    assign _7724 = _7719[4:4];
    assign _7723 = _7719[3:3];
    assign _7722 = _7719[2:2];
    assign _7721 = _7719[1:1];
    assign _7717 = _7709[7:7];
    assign _7716 = _7709[6:6];
    assign _7715 = _7709[5:5];
    assign _7714 = _7709[4:4];
    assign _7713 = _7709[3:3];
    assign _7712 = _7709[2:2];
    assign _7711 = _7709[1:1];
    assign _8092 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8094 = _8091 ? _1827 : _8092;
    assign _8096 = _8084 ? _1827 : _8094;
    assign _264 = _8096;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2255 <= _1827;
        else
            _2255 <= _264;
    end
    assign _8100 = _2255 ? _3616 : _8099;
    assign _265 = _8100;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8099 <= _2127;
        else
            _8099 <= _265;
    end
    assign _266 = _8099;
    assign _6985 = _6797 == _3832;
    assign _6986 = _6794 & _6985;
    assign _6983 = 9'b000000000;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6987 <= _6983;
        else
            if (_6986)
                _6987 <= _6787;
    end
    assign _6979 = _6797 == _3826;
    assign _6980 = _6794 & _6979;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6981 <= _6983;
        else
            if (_6980)
                _6981 <= _6787;
    end
    assign _6973 = _6797 == _3820;
    assign _6974 = _6794 & _6973;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6975 <= _6983;
        else
            if (_6974)
                _6975 <= _6787;
    end
    assign _6967 = _6797 == _3814;
    assign _6968 = _6794 & _6967;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6969 <= _6983;
        else
            if (_6968)
                _6969 <= _6787;
    end
    assign _6961 = _6797 == _3808;
    assign _6962 = _6794 & _6961;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6963 <= _6983;
        else
            if (_6962)
                _6963 <= _6787;
    end
    assign _6955 = _6797 == _3802;
    assign _6956 = _6794 & _6955;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6957 <= _6983;
        else
            if (_6956)
                _6957 <= _6787;
    end
    assign _6949 = _6797 == _3796;
    assign _6950 = _6794 & _6949;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6951 <= _6983;
        else
            if (_6950)
                _6951 <= _6787;
    end
    assign _6943 = _6797 == _3790;
    assign _6944 = _6794 & _6943;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6945 <= _6983;
        else
            if (_6944)
                _6945 <= _6787;
    end
    assign _6937 = _6797 == _3784;
    assign _6938 = _6794 & _6937;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6939 <= _6983;
        else
            if (_6938)
                _6939 <= _6787;
    end
    assign _6931 = _6797 == _3778;
    assign _6932 = _6794 & _6931;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6933 <= _6983;
        else
            if (_6932)
                _6933 <= _6787;
    end
    assign _6925 = _6797 == _3772;
    assign _6926 = _6794 & _6925;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6927 <= _6983;
        else
            if (_6926)
                _6927 <= _6787;
    end
    assign _6919 = _6797 == _3766;
    assign _6920 = _6794 & _6919;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6921 <= _6983;
        else
            if (_6920)
                _6921 <= _6787;
    end
    assign _6913 = _6797 == _3760;
    assign _6914 = _6794 & _6913;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6915 <= _6983;
        else
            if (_6914)
                _6915 <= _6787;
    end
    assign _6907 = _6797 == _3754;
    assign _6908 = _6794 & _6907;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6909 <= _6983;
        else
            if (_6908)
                _6909 <= _6787;
    end
    assign _6901 = _6797 == _3748;
    assign _6902 = _6794 & _6901;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6903 <= _6983;
        else
            if (_6902)
                _6903 <= _6787;
    end
    assign _6895 = _6797 == _3742;
    assign _6896 = _6794 & _6895;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6897 <= _6983;
        else
            if (_6896)
                _6897 <= _6787;
    end
    assign _6889 = _6797 == _3736;
    assign _6890 = _6794 & _6889;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6891 <= _6983;
        else
            if (_6890)
                _6891 <= _6787;
    end
    assign _6883 = _6797 == _3730;
    assign _6884 = _6794 & _6883;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6885 <= _6983;
        else
            if (_6884)
                _6885 <= _6787;
    end
    assign _6877 = _6797 == _3724;
    assign _6878 = _6794 & _6877;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6879 <= _6983;
        else
            if (_6878)
                _6879 <= _6787;
    end
    assign _6871 = _6797 == _3718;
    assign _6872 = _6794 & _6871;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6873 <= _6983;
        else
            if (_6872)
                _6873 <= _6787;
    end
    assign _6865 = _6797 == _3712;
    assign _6866 = _6794 & _6865;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6867 <= _6983;
        else
            if (_6866)
                _6867 <= _6787;
    end
    assign _6859 = _6797 == _3706;
    assign _6860 = _6794 & _6859;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6861 <= _6983;
        else
            if (_6860)
                _6861 <= _6787;
    end
    assign _6853 = _6797 == _3700;
    assign _6854 = _6794 & _6853;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6855 <= _6983;
        else
            if (_6854)
                _6855 <= _6787;
    end
    assign _6847 = _6797 == _3694;
    assign _6848 = _6794 & _6847;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6849 <= _6983;
        else
            if (_6848)
                _6849 <= _6787;
    end
    assign _6841 = _6797 == _3688;
    assign _6842 = _6794 & _6841;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6843 <= _6983;
        else
            if (_6842)
                _6843 <= _6787;
    end
    assign _6835 = _6797 == _3682;
    assign _6836 = _6794 & _6835;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6837 <= _6983;
        else
            if (_6836)
                _6837 <= _6787;
    end
    assign _6829 = _6797 == _3676;
    assign _6830 = _6794 & _6829;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6831 <= _6983;
        else
            if (_6830)
                _6831 <= _6787;
    end
    assign _6823 = _6797 == _3670;
    assign _6824 = _6794 & _6823;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6825 <= _6983;
        else
            if (_6824)
                _6825 <= _6787;
    end
    assign _6817 = _6797 == _3664;
    assign _6818 = _6794 & _6817;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6819 <= _6983;
        else
            if (_6818)
                _6819 <= _6787;
    end
    assign _6811 = _6797 == _3658;
    assign _6812 = _6794 & _6811;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6813 <= _6983;
        else
            if (_6812)
                _6813 <= _6787;
    end
    assign _6805 = _6797 == _3652;
    assign _6806 = _6794 & _6805;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6807 <= _6983;
        else
            if (_6806)
                _6807 <= _6787;
    end
    assign _8102 = _6797 + _3652;
    assign _8103 = _6794 ? _8102 : _6797;
    assign _267 = _8103;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6797 <= _3646;
        else
            _6797 <= _267;
    end
    assign _6799 = _6797 == _3646;
    assign _6800 = _6794 & _6799;
    assign _8111 = _8110 ? g_byte : _8108;
    assign _8109 = _8105 ? g_byte : _8108;
    assign _8112 = _5661 ? _8111 : _8109;
    assign _268 = _8112;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8108 <= _2127;
        else
            _8108 <= _268;
    end
    assign _8318 = g_byte[7:1];
    assign _8319 = { _5977,
                     _8318 };
    assign _8316 = g_byte[6:0];
    assign _8317 = { _8316,
                     _5977 };
    assign _7760 = _2306[5:5];
    assign _8320 = _7760 ? _8319 : _8317;
    assign _8321 = _3113 ? _8320 : _8315;
    assign _8322 = _3100 ? _8321 : _8315;
    assign _8323 = _3073 ? _8322 : _8315;
    assign _8324 = _5986 ? _8315 : _8323;
    assign _3615 = _488[127:120];
    assign _3614 = _488[119:112];
    assign _3613 = _488[111:104];
    assign _3612 = _488[103:96];
    assign _3611 = _488[95:88];
    assign _3610 = _488[87:80];
    assign _3609 = _488[79:72];
    assign _3608 = _488[71:64];
    assign _3607 = _488[63:56];
    assign _3606 = _488[55:48];
    assign _3605 = _488[47:40];
    assign _3604 = _488[39:32];
    assign _3603 = _488[31:24];
    assign _3602 = _488[23:16];
    assign _3601 = _488[15:8];
    assign _3600 = _488[7:0];
    assign _2426 = f_pkt_addr0[11:0];
    assign _8113 = f_pkt_addr0[11:0];
    assign _8114 = f_pkt_acc0 ? _8113 : f_pkt_wa0;
    assign _269 = _8114;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wa0 <= _2134;
        else
            f_pkt_wa0 <= _269;
    end
    assign _2427 = f_pkt_tx_req0 ? _2426 : f_pkt_wa0;
    assign _2420 = f_pkt_addr1[11:0];
    assign _8115 = f_pkt_addr1[11:0];
    assign _8116 = f_pkt_acc1 ? _8115 : f_pkt_wa1;
    assign _270 = _8116;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wa1 <= _2134;
        else
            f_pkt_wa1 <= _270;
    end
    assign _2421 = f_pkt_tx_req1 ? _2420 : f_pkt_wa1;
    assign _8117 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _271 = _8117;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_wa <= _2134;
        else
            f_tb_wa <= _271;
    end
    assign _2415 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3265 = ~ f_sweeping;
    assign _8142 = 12'b000000000001;
    assign _8143 = _8127 + _8142;
    assign _8144 = _8141 ? _8143 : _8132;
    assign _8145 = _6004 ? _8144 : _8132;
    assign _8131 = _8129 + _8142;
    assign _8132 = _8124 ? _8131 : _8127;
    assign _8146 = _5999 ? _8145 : _8132;
    assign _272 = _8146;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8127 <= _2134;
        else
            _8127 <= _272;
    end
    assign _8150 = _8141 ? _8127 : _8149;
    assign _8151 = _6004 ? _8150 : _8149;
    assign _8128 = _2185[11:8];
    assign _8129 = { _8128,
                     _2102 };
    assign _8147 = _2185[11:0];
    assign _8148 = _3244 ? _8147 : _3257;
    assign _8149 = _8124 ? _8129 : _8148;
    assign _8152 = _5999 ? _8151 : _8149;
    assign _273 = _8152;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3257 <= _2134;
        else
            _3257 <= _273;
    end
    assign _3258 = { gnd,
                     _3257 };
    assign _3259 = _3258 < _2285;
    assign _3260 = _3254 & _3259;
    assign _8158 = _8141 ? _1827 : _8156;
    assign _8159 = _6004 ? _8158 : _8156;
    assign _8154 = _3244 ? _4792 : _3254;
    assign _8156 = _8124 ? _1827 : _8154;
    assign _8160 = _5999 ? _8159 : _8156;
    assign _274 = _8160;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3254 <= _1827;
        else
            _3254 <= _274;
    end
    assign _8161 = _3266 ? _3254 : _3293;
    assign _275 = _8161;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3293 <= _1827;
        else
            _3293 <= _275;
    end
    assign _8162 = ~ _3293;
    assign _8163 = f_pkt_gh & _8162;
    assign _276 = _8163;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3593 <= _1827;
        else
            _3593 <= _276;
    end
    assign _3285 = ~ f_tb_rv;
    assign _3283 = ~ f_tb_wv;
    assign _3284 = _3234 & _3283;
    assign _3286 = _3284 & _3285;
    assign f_pkt_gh = _3286 & f_pkt_host_v;
    assign _8170 = f_pkt_gh ? _1827 : f_pkt_host_v;
    assign _8172 = _3266 ? _4792 : _8170;
    assign _8174 = f_spec_we ? _1827 : _8172;
    assign _277 = _8174;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_host_v <= _1827;
        else
            f_pkt_host_v <= _277;
    end
    assign _8175 = f_pkt_host_v | _3593;
    assign _278 = _8175;
    assign _3261 = _278 | _3260;
    assign _3262 = _3251 & _3261;
    assign _3263 = ~ _3262;
    assign _8179 = _2078 ? _1827 : _8177;
    assign _8180 = _6004 ? _8179 : _8177;
    assign _8177 = _8124 ? _4792 : _8139;
    assign _8181 = _5999 ? _8180 : _8177;
    assign _279 = _8181;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8139 <= _1827;
        else
            _8139 <= _279;
    end
    assign _8140 = ~ _8139;
    assign _8135 = _2086 == _4820;
    assign _8133 = _2078 & _2083;
    assign _8136 = _8133 & _8135;
    assign _8141 = _8136 & _8140;
    assign _8188 = _8141 ? _4792 : _8186;
    assign _8189 = _6004 ? _8188 : _8186;
    assign _3243 = _2086 == _4820;
    assign _3244 = _2085 & _3243;
    assign _8184 = _3244 ? _4792 : _1827;
    assign _8123 = _2086 == _4820;
    assign _8119 = _2076 == _2119;
    assign _8120 = _2073 & _8119;
    assign _8121 = _8120 & _2083;
    assign _8124 = _8121 & _8123;
    assign _8186 = _8124 ? _4792 : _8184;
    assign _8190 = _5999 ? _8189 : _8186;
    assign _280 = _8190;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3251 <= _1827;
        else
            _3251 <= _280;
    end
    assign _3264 = _3251 & _3263;
    assign _3266 = _3264 & _3265;
    assign _8191 = _3266 ? _3257 : _2373;
    assign _281 = _8191;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2373 <= _2134;
        else
            _2373 <= _281;
    end
    assign _3299 = ~ f_tb_wv;
    assign _3300 = _3234 & _3299;
    assign f_tb_rd = _3300 & f_tb_rv;
    assign _8193 = f_tb_rd ? _1827 : f_tb_rv;
    assign _8195 = _7611 ? _4792 : _8193;
    assign _7621 = f_stop_me | _472;
    assign _7622 = _3219 & _7621;
    assign _8197 = _7622 ? _1827 : _8195;
    assign _8198 = _6300 ? _3199 : _8197;
    assign _282 = _8198;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_rv <= _1827;
        else
            f_tb_rv <= _282;
    end
    assign _8302 = f_tb_wr ? _1827 : f_tb_wv;
    assign _2353 = f_pkt_addr1 < _2285;
    assign _2354 = ~ _2353;
    assign _2348 = { gnd,
                     _2332 };
    assign _8206 = _417[1:1];
    assign _8207 = ~ _8206;
    assign _8202 = _2185[4:0];
    assign _8204 = _8202 == _3790;
    assign _8199 = _2185[5:5];
    assign _8201 = _8199 == _4792;
    assign _8205 = _8201 & _8204;
    assign _8208 = _8205 & _8207;
    assign _8209 = _8208 ? _2102 : _2345;
    assign _8210 = _6122 ? _8209 : _2345;
    assign _283 = _8210;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2345 <= _2127;
        else
            _2345 <= _283;
    end
    assign _8218 = _417[1:1];
    assign _8219 = ~ _8218;
    assign _8214 = _2185[4:0];
    assign _8216 = _8214 == _3796;
    assign _8211 = _2185[5:5];
    assign _8213 = _8211 == _4792;
    assign _8217 = _8213 & _8216;
    assign _8220 = _8217 & _8219;
    assign _8221 = _8220 ? _2102 : _2341;
    assign _8222 = _6122 ? _8221 : _2341;
    assign _284 = _8222;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2341 <= _2127;
        else
            _2341 <= _284;
    end
    assign _2342 = _2341[3:0];
    assign _2346 = { _2342,
                     _2345 };
    assign _2347 = { gnd,
                     _2346 };
    assign f_pkt_addr1 = _2347 + _2348;
    assign _2350 = f_pkt_addr1[12:12];
    assign _2351 = ~ _2350;
    assign _8230 = _417[1:1];
    assign _8231 = ~ _8230;
    assign _8226 = _2185[4:0];
    assign _8228 = _8226 == _3802;
    assign _8223 = _2185[5:5];
    assign _8225 = _8223 == _4792;
    assign _8229 = _8225 & _8228;
    assign _8232 = _8229 & _8231;
    assign _8233 = _8232 ? _2102 : _2336;
    assign _8234 = _6122 ? _8233 : _2336;
    assign _285 = _8234;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2336 <= _2127;
        else
            _2336 <= _285;
    end
    assign _2333 = _2302[3:0];
    assign _2337 = { _2333,
                     _2336 };
    assign _8253 = _2332 + _8142;
    assign _8250 = _2332 + _8142;
    assign _8248 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8251 = _8248 ? _8250 : _2332;
    assign _2357 = _2303 & _2307;
    assign _2361 = _2357 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2361;
    assign _8236 = f_pkt_wr1 ? _1827 : f_pkt_wv1;
    assign _8238 = f_pkt_acc1 ? _4792 : _8236;
    assign _8240 = f_spec_we ? _1827 : _8238;
    assign _286 = _8240;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wv1 <= _1827;
        else
            f_pkt_wv1 <= _286;
    end
    assign _3190 = ~ f_pkt_wv1;
    assign _3192 = _3190 | f_pkt_wr1;
    assign _3188 = _2303 & _2307;
    assign f_pkt_push1 = _3187 & _3188;
    assign _3193 = f_pkt_push1 & _3192;
    assign f_pkt_acc1 = _3193 & _2355;
    assign _8254 = f_pkt_acc1 ? _8253 : _8251;
    assign _8256 = _8247 ? _2134 : _8254;
    assign _287 = _8256;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2332 <= _2134;
        else
            _2332 <= _287;
    end
    assign _2338 = _2332 < _2337;
    assign _2352 = _2338 & _2351;
    assign _2355 = _2352 & _2354;
    assign _2328 = ~ _2327;
    assign _2323 = ~ _2322;
    assign _8282 = _8247 ? _4792 : _2312;
    assign _8284 = _8280 ? _1827 : _8282;
    assign _288 = _8284;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2312 <= _1827;
        else
            _2312 <= _288;
    end
    assign _2308 = ~ _2307;
    assign _2309 = _2303 & _2308;
    assign _2313 = _2309 & _2312;
    assign _2319 = _2313 & _2318;
    assign _2324 = _2319 & _2323;
    assign _2329 = _2324 & _2328;
    assign f_pkt_tx_req1 = _2329 & _2355;
    assign _3232 = f_pkt_tx_req1 | _2361;
    assign _3233 = ~ _3232;
    assign _3229 = f_pkt_tx_req0 | _2294;
    assign _3230 = ~ _3229;
    assign _3231 = _2227 & _3230;
    assign _3234 = _3231 & _3233;
    assign f_tb_wr = _3234 & f_tb_wv;
    assign _3228 = ~ f_tb_wv;
    assign _3236 = _3228 | f_tb_wr;
    assign _2405 = _2385 < _7428;
    assign _2406 = ~ _2405;
    assign _2401 = 4'b0110;
    assign _2402 = _2385 < _2401;
    assign _2403 = ~ _2402;
    assign _2398 = 4'b0111;
    assign _2399 = _2385 < _2398;
    assign _2400 = ~ _2399;
    assign _2395 = 4'b1000;
    assign _2396 = _2385 < _2395;
    assign _2397 = ~ _2396;
    assign _2392 = 4'b1001;
    assign _2393 = _2385 < _2392;
    assign _2394 = ~ _2393;
    assign _2389 = 4'b1010;
    assign _2390 = _2385 < _2389;
    assign _2391 = ~ _2390;
    assign _2386 = 4'b1011;
    assign _2385 = _2384[3:0];
    assign _2387 = _2385 < _2386;
    assign _2388 = ~ _2387;
    assign _2408 = { _2388,
                     _2391,
                     _2394,
                     _2397,
                     _2400,
                     _2403,
                     _2406,
                     _4801 };
    assign _2380 = 11'b00000000000;
    assign _8287 = f_tb_ptr[2:0];
    assign _8288 = { _8287,
                     f_rx_sr };
    assign _8285 = 11'b00000000001;
    assign _8286 = f_tb_ptr + _8285;
    assign _8289 = f_tb_addr ? _8288 : _8286;
    assign _8291 = f_tb_home ? _2380 : _8289;
    assign _6429 = f_w_rx_pin[1:0];
    assign _6431 = _6429 == _2119;
    assign f_tb_addr = _5809 & _6431;
    assign _6425 = f_w_rx_pin[1:0];
    assign _6427 = _6425 == _2118;
    assign f_tb_home = _5809 & _6427;
    assign _6433 = f_tb_home | f_tb_addr;
    assign _6434 = _6433 | f_tb_load;
    assign _6435 = _6434 | f_tb_store;
    assign _7611 = _6435 & _3219;
    assign _8292 = _7611 ? _8291 : f_tb_ptr;
    assign _6300 = f_start_ok & _3219;
    assign _8294 = _6300 ? _2380 : _8292;
    assign _289 = _8294;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_ptr <= _2380;
        else
            f_tb_ptr <= _289;
    end
    assign _2409 = f_tb_ptr & _2408;
    assign _2410 = { gnd,
                     _2409 };
    assign _8298 = ~ _506;
    assign _8296 = _2185 == _6151;
    assign _8297 = _4731 & _8296;
    assign _8299 = _8297 & _8298;
    assign _8300 = _8299 ? _2102 : _2376;
    assign _290 = _8300;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2376 <= _2127;
        else
            _2376 <= _290;
    end
    assign _2378 = { _2376,
                     _4745 };
    assign f_tb_addr_now = _2378 | _2410;
    assign _3224 = { gnd,
                     f_tb_addr_now };
    assign _3225 = _3224 < _2285;
    assign _3226 = ~ _3225;
    assign _3221 = _2384[4:4];
    assign _3222 = ~ _3221;
    assign _3216 = _1020[4:4];
    assign _3217 = _3216 ^ f_slot;
    assign _3218 = _534 & _3217;
    assign _3219 = ~ _3218;
    assign _3220 = f_tb_store & _3219;
    assign _3223 = _3220 & _3222;
    assign _3227 = _3223 & _3226;
    assign f_tb_acc = _3227 & _3236;
    assign _8304 = f_tb_acc ? _4792 : _8302;
    assign _8306 = f_spec_we ? _1827 : _8304;
    assign _291 = _8306;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_tb_wv <= _1827;
        else
            f_tb_wv <= _291;
    end
    assign _2370 = f_tb_wv | f_tb_rv;
    assign _2416 = _2370 ? _2415 : _2373;
    assign _2422 = f_pkt_g1 ? _2421 : _2416;
    assign _2428 = f_pkt_g0 ? _2427 : _2422;
    assign _8307 = _2428[3:0];
    assign _292 = _8307;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3599 <= _4745;
        else
            _3599 <= _292;
    end
    always @* begin
        case (_3599)
        0:
            _3616 = _3600;
        1:
            _3616 = _3601;
        2:
            _3616 = _3602;
        3:
            _3616 = _3603;
        4:
            _3616 = _3604;
        5:
            _3616 = _3605;
        6:
            _3616 = _3606;
        7:
            _3616 = _3607;
        8:
            _3616 = _3608;
        9:
            _3616 = _3609;
        10:
            _3616 = _3610;
        11:
            _3616 = _3611;
        12:
            _3616 = _3612;
        13:
            _3616 = _3613;
        14:
            _3616 = _3614;
        default:
            _3616 = _3615;
        endcase
    end
    assign _8311 = _2327 ? _3616 : _8310;
    assign _293 = _8311;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8310 <= _2127;
        else
            _8310 <= _293;
    end
    assign _294 = _8310;
    assign _7761 = ~ _2307;
    assign _7762 = _2303 & _7761;
    assign _7763 = _7762 ? _294 : _6989;
    assign _7765 = _5858 ? _2125 : _7763;
    assign _7766 = _5846 ? _7765 : g_byte;
    assign _8312 = g_data_left_0 ? _7766 : g_byte;
    assign _8313 = _3072 ? g_byte : _8312;
    assign _8314 = _3169 ? _8313 : g_byte;
    assign _8315 = _3161 ? _8314 : g_byte;
    assign _8325 = _3059 ? _8324 : _8315;
    assign _295 = _8325;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_byte <= _2127;
        else
            g_byte <= _295;
    end
    assign _8496 = _5642 ? _8108 : g_byte;
    assign _8333 = _8332 ? f_eng_d : _8330;
    assign _8331 = _8327 ? f_eng_d : _8330;
    assign _8334 = _5720 ? _8333 : _8331;
    assign _8335 = _313 ? _8330 : _8334;
    assign _296 = _8335;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8330 <= _2127;
        else
            _8330 <= _296;
    end
    assign _6767 = f_rx_sr[0:0];
    assign _6769 = { _6767,
                     _2114 };
    assign _6765 = f_rx_sr[7:7];
    assign _6766 = { _2114,
                     _6765 };
    assign _6770 = f_rx_msb ? _6769 : _6766;
    assign _6760 = f_rx_sr[1:0];
    assign _6762 = { _6760,
                     _3561 };
    assign _6758 = f_rx_sr[7:6];
    assign _6759 = { _3561,
                     _6758 };
    assign _6763 = f_rx_msb ? _6762 : _6759;
    assign _6753 = f_rx_sr[2:0];
    assign _6755 = { _6753,
                     _3646 };
    assign _6751 = f_rx_sr[7:5];
    assign _6752 = { _3646,
                     _6751 };
    assign _6756 = f_rx_msb ? _6755 : _6752;
    assign _6746 = f_rx_sr[3:0];
    assign _6748 = { _6746,
                     _4745 };
    assign _6744 = f_rx_sr[7:4];
    assign _6745 = { _4745,
                     _6744 };
    assign _6749 = f_rx_msb ? _6748 : _6745;
    assign _6739 = f_rx_sr[4:0];
    assign _6741 = { _6739,
                     _1835 };
    assign _6737 = f_rx_sr[7:3];
    assign _6738 = { _1835,
                     _6737 };
    assign _6742 = f_rx_msb ? _6741 : _6738;
    assign _6732 = f_rx_sr[5:0];
    assign _6734 = { _6732,
                     _3860 };
    assign _6730 = f_rx_sr[7:2];
    assign _6731 = { _3860,
                     _6730 };
    assign _6735 = f_rx_msb ? _6734 : _6731;
    assign _6725 = f_rx_sr[6:0];
    assign _6727 = { _6725,
                     _1827 };
    assign _6723 = f_rx_sr[7:1];
    assign _6724 = { _1827,
                     _6723 };
    assign _6728 = f_rx_msb ? _6727 : _6724;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8350 <= _1827;
        else
            _8350 <= _8347;
    end
    assign _8339 = f_a_rx_op == _2119;
    assign _8341 = _8339 ? _4792 : f_rx_msb;
    assign _8337 = f_a_rx_op == _2118;
    assign _8343 = _8337 ? _1827 : _8341;
    assign _8344 = f_act_en ? _8343 : f_rx_msb;
    assign _297 = _8344;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8347 <= _1827;
        else
            _8347 <= _297;
    end
    assign _8351 = _534 ? _8350 : _8347;
    assign f_rx_msb = _8351;
    assign _6721 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6719 = f_rx_n[2:0];
    assign _6720 = _1835 - _6719;
    always @* begin
        case (_6720)
        0:
            _6771 = _6721;
        1:
            _6771 = _6728;
        2:
            _6771 = _6735;
        3:
            _6771 = _6742;
        4:
            _6771 = _6749;
        5:
            _6771 = _6756;
        6:
            _6771 = _6763;
        default:
            _6771 = _6770;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8379 <= _2127;
        else
            _8379 <= _8376;
    end
    assign _8369 = _7525[3:0];
    assign _8368 = f_rx_sr[3:0];
    assign _8370 = { _8368,
                     _8369 };
    assign _8366 = _7525[1:0];
    assign _8365 = f_rx_sr[5:0];
    assign _8367 = { _8365,
                     _8366 };
    assign _8363 = _7525[0:0];
    assign _8362 = f_rx_sr[6:0];
    assign _8364 = { _8362,
                     _8363 };
    always @* begin
        case (_7519)
        0:
            _8371 = _8364;
        1:
            _8371 = _8367;
        2:
            _8371 = _8370;
        default:
            _8371 = _7525;
        endcase
    end
    assign _8359 = f_rx_sr[7:4];
    assign _8358 = _7525[3:0];
    assign _8360 = { _8358,
                     _8359 };
    assign _8356 = f_rx_sr[7:2];
    assign _8355 = _7525[1:0];
    assign _8357 = { _8355,
                     _8356 };
    assign _8353 = f_rx_sr[7:1];
    always @* begin
        case (_7519)
        0:
            _7524 = _5635;
        1:
            _7524 = _4433;
        2:
            _7524 = _4434;
        default:
            _7524 = _2125;
        endcase
    end
    assign _7504 = _7502[7:4];
    assign _7505 = { _4745,
                     _7504 };
    assign _7500 = _7498[7:2];
    assign _7501 = { _3860,
                     _7500 };
    assign _7496 = _7494[7:1];
    assign _7497 = { _1827,
                     _7496 };
    assign _7490 = _582[2:2];
    assign _7491 = { _7490,
                     _7490 };
    assign _7492 = { _7491,
                     _7491 };
    assign _7493 = { _7492,
                     _7492 };
    assign _7494 = f_pins_s ^ _7493;
    assign _7489 = _7486[0:0];
    assign _7498 = _7489 ? _7497 : _7494;
    assign _7488 = _7486[1:1];
    assign _7502 = _7488 ? _7501 : _7498;
    assign _7487 = _7486[2:2];
    assign _7506 = _7487 ? _7505 : _7502;
    assign _7525 = _7506 & _7524;
    assign _8352 = _7525[0:0];
    assign _8354 = { _8352,
                     _8353 };
    always @* begin
        case (_7519)
        0:
            _8361 = _8354;
        1:
            _8361 = _8357;
        2:
            _8361 = _8360;
        default:
            _8361 = _7525;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _8372 = f_rx_sr;
        1:
            _8372 = _8361;
        2:
            _8372 = _8371;
        default:
            _8372 = f_rx_sr;
        endcase
    end
    assign _8373 = f_act_en ? _8372 : f_rx_sr;
    assign _299 = _8373;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8376 <= _2127;
        else
            _8376 <= _299;
    end
    assign _8380 = _534 ? _8379 : _8376;
    assign f_rx_sr = _8380;
    assign _6772 = f_partial ? _6771 : f_rx_sr;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_eng_d <= _2127;
        else
            f_eng_d <= _6772;
    end
    assign _8332 = f_eng_wait & f_eng_push;
    assign _8486 = _8332 ? f_eng_wait : _1827;
    assign _8326 = ~ f_eng_wait;
    assign _8327 = _8326 & f_eng_push;
    assign _8484 = _8327 ? _4792 : f_eng_wait;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8473 <= _4745;
        else
            _8473 <= _8470;
    end
    assign _8462 = _8460[3:0];
    assign _7517 = _7513[4:3];
    assign _8390 = _2102[4:0];
    assign _8386 = _2185[3:0];
    assign _8388 = _8386 == _6293;
    assign _8383 = _2185[4:4];
    assign _8384 = ~ _8383;
    assign _8381 = _2185[5:5];
    assign _8382 = _4735 & _8381;
    assign _8385 = _8382 & _8384;
    assign _8389 = _8385 & _8388;
    assign _8391 = _8389 ? _8390 : _7513;
    assign _301 = _8391;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7513 <= _3646;
        else
            _7513 <= _301;
    end
    assign _7514 = _7513[2:0];
    assign _7486 = _7485[2:0];
    assign _7515 = _7486 == _7514;
    assign _7518 = _7515 ? _7517 : _3860;
    assign _7484 = _7476[39:35];
    assign _7483 = _7476[34:30];
    assign _7482 = _7476[29:25];
    assign _7481 = _7476[24:20];
    assign _7480 = _7476[19:15];
    assign _7479 = _7476[14:10];
    assign _7478 = _7476[9:5];
    assign _8402 = _2102[4:0];
    assign _8399 = _2185[2:0];
    assign _8401 = _8399 == _1835;
    assign _8403 = _8401 ? _8402 : _7475;
    assign _8404 = _8398 ? _8403 : _7475;
    assign _302 = _8404;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7475 <= _3646;
        else
            _7475 <= _302;
    end
    assign _8408 = _2102[4:0];
    assign _8405 = _2185[2:0];
    assign _8407 = _8405 == _4827;
    assign _8409 = _8407 ? _8408 : _7472;
    assign _8410 = _8398 ? _8409 : _7472;
    assign _303 = _8410;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7472 <= _3652;
        else
            _7472 <= _303;
    end
    assign _8414 = _2102[4:0];
    assign _8411 = _2185[2:0];
    assign _8413 = _8411 == _5915;
    assign _8415 = _8413 ? _8414 : _7469;
    assign _8416 = _8398 ? _8415 : _7469;
    assign _304 = _8416;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7469 <= _3658;
        else
            _7469 <= _304;
    end
    assign _8420 = _2102[4:0];
    assign _8417 = _2185[2:0];
    assign _8419 = _8417 == _6098;
    assign _8421 = _8419 ? _8420 : _7466;
    assign _8422 = _8398 ? _8421 : _7466;
    assign _305 = _8422;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7466 <= _3664;
        else
            _7466 <= _305;
    end
    assign _8426 = _2102[4:0];
    assign _8423 = _2185[2:0];
    assign _8425 = _8423 == _4756;
    assign _8427 = _8425 ? _8426 : _7463;
    assign _8428 = _8398 ? _8427 : _7463;
    assign _306 = _8428;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7463 <= _3670;
        else
            _7463 <= _306;
    end
    assign _8432 = _2102[4:0];
    assign _8429 = _2185[2:0];
    assign _8431 = _8429 == _6094;
    assign _8433 = _8431 ? _8432 : _7460;
    assign _8434 = _8398 ? _8433 : _7460;
    assign _307 = _8434;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7460 <= _3676;
        else
            _7460 <= _307;
    end
    assign _8438 = _2102[4:0];
    assign _8435 = _2185[2:0];
    assign _8437 = _8435 == _6093;
    assign _8439 = _8437 ? _8438 : _7457;
    assign _8440 = _8398 ? _8439 : _7457;
    assign _308 = _8440;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7457 <= _3682;
        else
            _7457 <= _308;
    end
    assign _8444 = _2102[4:0];
    assign _8441 = _2185[2:0];
    assign _8443 = _8441 == _4820;
    assign _8445 = _8443 ? _8444 : _7454;
    assign _8396 = _2185[3:3];
    assign _8397 = ~ _8396;
    assign _8394 = _2185[4:4];
    assign _8392 = _2185[5:5];
    assign _8393 = _4735 & _8392;
    assign _8395 = _8393 & _8394;
    assign _8398 = _8395 & _8397;
    assign _8446 = _8398 ? _8445 : _7454;
    assign _309 = _8446;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7454 <= _3688;
        else
            _7454 <= _309;
    end
    assign _7476 = { _7454,
                     _7457,
                     _7460,
                     _7463,
                     _7466,
                     _7469,
                     _7472,
                     _7475 };
    assign _7477 = _7476[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _7485 = _7477;
        1:
            _7485 = _7478;
        2:
            _7485 = _7479;
        3:
            _7485 = _7480;
        4:
            _7485 = _7481;
        5:
            _7485 = _7482;
        6:
            _7485 = _7483;
        default:
            _7485 = _7484;
        endcase
    end
    assign _7507 = _7485[4:3];
    assign _7509 = _7507 == _3860;
    assign _7510 = ~ _7509;
    assign _7519 = _7510 ? _7507 : _7518;
    always @* begin
        case (_7519)
        0:
            _8459 = _3652;
        1:
            _8459 = _3658;
        2:
            _8459 = _3670;
        default:
            _8459 = _3694;
        endcase
    end
    assign _8454 = { gnd,
                     f_rx_n };
    assign _8460 = _8454 + _8459;
    assign _8461 = _3694 < _8460;
    assign _8464 = _8461 ? _2395 : _8462;
    assign _8450 = f_a_rx_op == _3878;
    assign _8452 = _8450 ? _4745 : f_rx_n;
    assign _8448 = f_a_rx_op == _2119;
    assign _8465 = _8448 ? _8464 : _8452;
    assign _8447 = f_a_rx_op == _2118;
    assign _8466 = _8447 ? _8464 : _8465;
    assign _8467 = f_act_en ? _8466 : f_rx_n;
    assign _310 = _8467;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8470 <= _4745;
        else
            _8470 <= _310;
    end
    assign _8474 = _534 ? _8473 : _8470;
    assign f_rx_n = _8474;
    assign _5706 = f_rx_n == _4745;
    assign _5707 = ~ _5706;
    assign _5702 = f_w_rx_pin[0:0];
    assign _5701 = ~ f_entry_now;
    assign f_partial = _5701 & _5702;
    assign _5704 = ~ f_partial;
    assign _5708 = _5704 | _5707;
    assign _3213 = f_w_rx_op == _3878;
    assign _3205 = f_w_rx_pin[2:2];
    assign _3206 = _3199 & _3205;
    assign _3214 = _3206 & _3213;
    assign f_tb_store = _3214 & _2018;
    assign _5699 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3860 : f_w_rx_op;
    assign _5697 = f_a_rx_op == _3878;
    assign _5698 = f_act_en & _5697;
    assign _5700 = _5698 & _5699;
    assign _5709 = _5700 & _5708;
    assign _5710 = _5709 & _1036;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_eng_push <= _1827;
        else
            f_eng_push <= _5710;
    end
    assign _5719 = f_eng_wait | f_eng_push;
    assign _5716 = _5642 | _5657;
    assign _5717 = ~ _5716;
    assign _5715 = ~ _5610;
    assign _5718 = _5715 & _5717;
    assign _5720 = _5718 & _5719;
    assign _8487 = _5720 ? _8486 : _8484;
    assign _1033 = _1020[1:1];
    assign _1034 = _1033 ^ f_slot;
    assign _1035 = _534 & _1034;
    assign _1036 = ~ _1035;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8481 <= _1827;
        else
            _8481 <= _1036;
    end
    assign _7190 = _2021[6:6];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8477 <= _1827;
        else
            _8477 <= f_viol_now;
    end
    assign _312 = _8477;
    assign _8478 = _312 & _7190;
    assign _8482 = _8478 & _8481;
    assign _313 = _8482;
    assign _8489 = _313 ? _1827 : _8487;
    assign _314 = _8489;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_eng_wait <= _1827;
        else
            f_eng_wait <= _314;
    end
    assign _8495 = f_eng_wait ? _8330 : f_eng_d;
    assign _8110 = _5642 & _5657;
    assign _8493 = _8110 ? _5642 : _1827;
    assign _5652 = _1020[3:3];
    assign _5651 = _1020[0:0];
    assign _5653 = _5651 ^ _5652;
    assign _5654 = _534 & _5653;
    assign _5655 = ~ _5654;
    assign _5647 = _1020[3:3];
    assign _5646 = _1020[1:1];
    assign _5648 = _5646 ^ _5647;
    assign _5649 = _534 & _5648;
    assign _5650 = ~ _5649;
    assign _5656 = _5598 ? _5655 : _5650;
    assign _5643 = _2303 & _2307;
    assign _5644 = ~ _5643;
    assign _3182 = ~ g_rx_push;
    assign _3176 = g_bitpos_0 + _4827;
    assign _3171 = ~ _3072;
    assign g_tx_bit_0 = _3161 & _3169;
    assign _3172 = g_tx_bit_0 & _3171;
    assign _3173 = _3172 & g_data_left_0;
    assign _3174 = _3113 | _3173;
    assign _3177 = _3174 ? _3176 : g_bitpos_0;
    assign _3179 = _3177 == _1835;
    assign _3180 = ~ _3179;
    assign _3142 = ~ _3127;
    assign _3141 = _3140 & _2307;
    assign _3143 = _3141 & _3142;
    assign _3181 = _3143 & _3180;
    assign _3183 = _3181 & _3182;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3186 <= _1827;
        else
            _3186 <= _3183;
    end
    assign _3128 = _3126 & _3127;
    assign _3129 = ~ _3128;
    assign _3118 = g_bitpos_0 == _4820;
    assign g_rx_push = _3113 & _3118;
    assign _3130 = g_rx_push & _3129;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_push_r <= _1827;
        else
            g_push_r <= _3130;
    end
    assign _3187 = g_push_r | _3186;
    assign _5645 = _3187 & _5644;
    assign _5657 = _5645 & _5656;
    assign _8104 = ~ _5642;
    assign _8105 = _8104 & _5657;
    assign _8491 = _8105 ? _4792 : _5642;
    assign _8494 = _5661 ? _8493 : _8491;
    assign _315 = _8494;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5642 <= _1827;
        else
            _5642 <= _315;
    end
    assign _5660 = _5642 | _5657;
    assign _5659 = ~ _5610;
    assign _5661 = _5659 & _5660;
    assign _8497 = _5661 ? _8496 : _8495;
    assign _8498 = _5610 ? g_byte_0 : _8497;
    assign _316 = _8498;
    assign _317 = _316;
    assign _6786 = { gnd,
                     _317 };
    assign _8499 = _7696 ? _2102 : _6784;
    assign _318 = _8499;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6784 <= _2127;
        else
            _6784 <= _318;
    end
    assign _8500 = _2185[15:15];
    assign _7695 = _2086 == _4756;
    assign _7696 = _2085 & _7695;
    assign _8501 = _7696 ? _8500 : _6781;
    assign _319 = _8501;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6781 <= _1827;
        else
            _6781 <= _319;
    end
    assign _6785 = { _6781,
                     _6784 };
    assign _6787 = _422 ? _6786 : _6785;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6801 <= _6983;
        else
            if (_6800)
                _6801 <= _6787;
    end
    assign _8506 = _6778 + _3652;
    assign _8503 = ~ f_tx_empty;
    assign _5879 = ~ _2307;
    assign _5880 = _2303 & _5879;
    assign _5881 = ~ _5880;
    assign _5882 = _5878 & _5881;
    assign _5872 = ~ _2235;
    assign _5873 = _2231 & _5872;
    assign _5874 = ~ _5873;
    assign _5875 = _5871 & _5874;
    assign _5883 = _5875 | _5882;
    assign _1021 = _1020[0:0];
    assign _1026 = _1021 ^ f_slot;
    assign _1027 = _534 & _1026;
    assign _1028 = ~ _1027;
    assign _5820 = ~ f_tb_load;
    assign _5801 = f_a_tx_op == _2119;
    assign _5799 = f_a_tx_op == _2118;
    assign _5802 = _5799 | _5801;
    assign _5803 = f_act_en & _5802;
    assign _5821 = _5803 & _5820;
    assign _5822 = _5821 & _1028;
    assign _8502 = _5822 | _5883;
    assign _320 = _8502;
    assign _8504 = _320 & _8503;
    assign _8507 = _8504 ? _8506 : _6778;
    assign _321 = _8507;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6778 <= _3646;
        else
            _6778 <= _321;
    end
    always @* begin
        case (_6778)
        0:
            _6988 = _6801;
        1:
            _6988 = _6807;
        2:
            _6988 = _6813;
        3:
            _6988 = _6819;
        4:
            _6988 = _6825;
        5:
            _6988 = _6831;
        6:
            _6988 = _6837;
        7:
            _6988 = _6843;
        8:
            _6988 = _6849;
        9:
            _6988 = _6855;
        10:
            _6988 = _6861;
        11:
            _6988 = _6867;
        12:
            _6988 = _6873;
        13:
            _6988 = _6879;
        14:
            _6988 = _6885;
        15:
            _6988 = _6891;
        16:
            _6988 = _6897;
        17:
            _6988 = _6903;
        18:
            _6988 = _6909;
        19:
            _6988 = _6915;
        20:
            _6988 = _6921;
        21:
            _6988 = _6927;
        22:
            _6988 = _6933;
        23:
            _6988 = _6939;
        24:
            _6988 = _6945;
        25:
            _6988 = _6951;
        26:
            _6988 = _6957;
        27:
            _6988 = _6963;
        28:
            _6988 = _6969;
        29:
            _6988 = _6975;
        30:
            _6988 = _6981;
        default:
            _6988 = _6987;
        endcase
    end
    assign _6989 = _6988[7:0];
    assign _7704 = ~ _2235;
    assign _7705 = _2231 & _7704;
    assign _7706 = _7705 ? _266 : _6989;
    assign _322 = _2250;
    assign _5839 = ~ _322;
    assign _5833 = _1020[2:2];
    assign _5832 = _1020[0:0];
    assign _5834 = _5832 ^ _5833;
    assign _5835 = _534 & _5834;
    assign _5836 = ~ _5835;
    assign _5837 = ~ _5836;
    assign _5838 = f_tx_empty | _5837;
    assign _5830 = ~ _2235;
    assign _5831 = _2231 & _5830;
    assign _5840 = _5831 ? _5839 : _5838;
    assign _7708 = _5840 ? _2125 : _7706;
    assign _8514 = g_byte_0[7:1];
    assign _8515 = { _5936,
                     _8514 };
    assign _8512 = g_byte_0[6:0];
    assign _8513 = { _8512,
                     _5936 };
    assign _8516 = _7703 ? _8515 : _8513;
    assign _8517 = _2756 ? _8516 : _8511;
    assign _8518 = _2743 ? _8517 : _8511;
    assign _8519 = _2716 ? _8518 : _8511;
    assign _8520 = _5945 ? _8511 : _8519;
    assign _8508 = g_data_left ? _7709 : g_byte_0;
    assign _8509 = _2715 ? g_byte_0 : _8508;
    assign _8510 = _2812 ? _8509 : g_byte_0;
    assign _8511 = _2804 ? _8510 : g_byte_0;
    assign _8521 = _2702 ? _8520 : _8511;
    assign _323 = _8521;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_byte_0 <= _2127;
        else
            g_byte_0 <= _323;
    end
    assign _5827 = g_bitpos == _1835;
    assign _5824 = ~ _2715;
    assign _5825 = _5824 & g_data_left;
    assign _5828 = _5825 & _5827;
    assign _7709 = _5828 ? _7708 : g_byte_0;
    assign _7710 = _7709[0:0];
    assign _7718 = { _7710,
                     _7711,
                     _7712,
                     _7713,
                     _7714,
                     _7715,
                     _7716,
                     _7717 };
    assign _7703 = _2234[5:5];
    assign _7719 = _7703 ? _7709 : _7718;
    assign _7720 = _7719[0:0];
    assign _8529 = g_bitpos + _4827;
    assign _8530 = _2756 ? _8529 : _8527;
    assign _8531 = _2743 ? _8530 : _8527;
    assign _8532 = _2716 ? _8531 : _8527;
    assign _8533 = _5945 ? _8527 : _8532;
    assign _8523 = g_bitpos + _4827;
    assign _8524 = g_data_left ? _8523 : g_bitpos;
    assign _8525 = _2715 ? g_bitpos : _8524;
    assign _8526 = _2812 ? _8525 : g_bitpos;
    assign _8527 = _2804 ? _8526 : g_bitpos;
    assign _8534 = _2702 ? _8533 : _8527;
    assign _8536 = _2769 ? _1835 : _8534;
    assign _324 = _8536;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_bitpos <= _1835;
        else
            g_bitpos <= _324;
    end
    always @* begin
        case (g_bitpos)
        0:
            _7728 = _7720;
        1:
            _7728 = _7721;
        2:
            _7728 = _7722;
        3:
            _7728 = _7723;
        4:
            _7728 = _7724;
        5:
            _7728 = _7725;
        6:
            _7728 = _7726;
        default:
            _7728 = _7727;
        endcase
    end
    assign _7383 = _2234[7:7];
    assign _8547 = _417[0:0];
    assign _8548 = ~ _8547;
    assign _8543 = _2185[4:0];
    assign _8545 = _8543 == _3718;
    assign _8540 = _2185[5:5];
    assign _8542 = _8540 == _1827;
    assign _8546 = _8542 & _8545;
    assign _8549 = _8546 & _8548;
    assign _8550 = _8549 ? _2102 : _8539;
    assign _8551 = _6122 ? _8550 : _8539;
    assign _325 = _8551;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8539 <= _2127;
        else
            _8539 <= _325;
    end
    assign _8562 = _417[0:0];
    assign _8563 = ~ _8562;
    assign _8558 = _2185[4:0];
    assign _8560 = _8558 == _3724;
    assign _8555 = _2185[5:5];
    assign _8557 = _8555 == _1827;
    assign _8561 = _8557 & _8560;
    assign _8564 = _8561 & _8563;
    assign _8565 = _8564 ? _2102 : _8554;
    assign _8566 = _6122 ? _8565 : _8554;
    assign _326 = _8566;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8554 <= _2127;
        else
            _8554 <= _326;
    end
    assign _8577 = _417[0:0];
    assign _8578 = ~ _8577;
    assign _8573 = _2185[4:0];
    assign _8575 = _8573 == _3730;
    assign _8570 = _2185[5:5];
    assign _8572 = _8570 == _1827;
    assign _8576 = _8572 & _8575;
    assign _8579 = _8576 & _8578;
    assign _8580 = _8579 ? _2102 : _8569;
    assign _8581 = _6122 ? _8580 : _8569;
    assign _327 = _8581;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8569 <= _2127;
        else
            _8569 <= _327;
    end
    assign _8592 = _417[0:0];
    assign _8593 = ~ _8592;
    assign _8588 = _2185[4:0];
    assign _8590 = _8588 == _3736;
    assign _8585 = _2185[5:5];
    assign _8587 = _8585 == _1827;
    assign _8591 = _8587 & _8590;
    assign _8594 = _8591 & _8593;
    assign _8595 = _8594 ? _2102 : _8584;
    assign _8596 = _6122 ? _8595 : _8584;
    assign _328 = _8596;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8584 <= _2127;
        else
            _8584 <= _328;
    end
    assign _8704 = { _8584,
                     _8569,
                     _8554,
                     _8539 };
    assign _8697 = g_crc_0[30:0];
    assign _8699 = { _8697,
                     _1827 };
    assign _8690 = g_crc_0[31:31];
    assign _8691 = _5936 ^ _8690;
    assign _8693 = _8691 ? _8666 : _2091;
    assign _8687 = g_crc_0[30:0];
    assign _8689 = { _8687,
                     _1827 };
    assign _8694 = _8689 ^ _8693;
    assign _8679 = g_cnt[5:0];
    assign _8684 = _8679 < _8683;
    assign _8685 = ~ _8684;
    assign _8674 = g_cnt[15:6];
    assign _8676 = _8674 == _1839;
    assign _8677 = ~ _8676;
    assign _8673 = ~ _7334;
    assign _8678 = _8673 | _8677;
    assign _8686 = _8678 | _8685;
    assign _8695 = _8686 ? _8694 : _8672;
    assign _8696 = _2743 ? _8695 : _8672;
    assign _8700 = _7378 ? _8699 : _8696;
    assign _8701 = _2716 ? _8700 : _8672;
    assign _8702 = _5945 ? _8672 : _8701;
    assign _8607 = _417[0:0];
    assign _8608 = ~ _8607;
    assign _8603 = _2185[4:0];
    assign _8605 = _8603 == _3694;
    assign _8600 = _2185[5:5];
    assign _8602 = _8600 == _1827;
    assign _8606 = _8602 & _8605;
    assign _8609 = _8606 & _8608;
    assign _8610 = _8609 ? _2102 : _8599;
    assign _8611 = _6122 ? _8610 : _8599;
    assign _329 = _8611;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8599 <= _2127;
        else
            _8599 <= _329;
    end
    assign _8622 = _417[0:0];
    assign _8623 = ~ _8622;
    assign _8618 = _2185[4:0];
    assign _8620 = _8618 == _3700;
    assign _8615 = _2185[5:5];
    assign _8617 = _8615 == _1827;
    assign _8621 = _8617 & _8620;
    assign _8624 = _8621 & _8623;
    assign _8625 = _8624 ? _2102 : _8614;
    assign _8626 = _6122 ? _8625 : _8614;
    assign _330 = _8626;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8614 <= _2127;
        else
            _8614 <= _330;
    end
    assign _8637 = _417[0:0];
    assign _8638 = ~ _8637;
    assign _8633 = _2185[4:0];
    assign _8635 = _8633 == _3706;
    assign _8630 = _2185[5:5];
    assign _8632 = _8630 == _1827;
    assign _8636 = _8632 & _8635;
    assign _8639 = _8636 & _8638;
    assign _8640 = _8639 ? _2102 : _8629;
    assign _8641 = _6122 ? _8640 : _8629;
    assign _331 = _8641;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8629 <= _2127;
        else
            _8629 <= _331;
    end
    assign _8652 = _417[0:0];
    assign _8653 = ~ _8652;
    assign _8648 = _2185[4:0];
    assign _8650 = _8648 == _3712;
    assign _8645 = _2185[5:5];
    assign _8647 = _8645 == _1827;
    assign _8651 = _8647 & _8650;
    assign _8654 = _8651 & _8653;
    assign _8655 = _8654 ? _2102 : _8644;
    assign _8656 = _6122 ? _8655 : _8644;
    assign _332 = _8656;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8644 <= _2127;
        else
            _8644 <= _332;
    end
    assign _8666 = { _8644,
                     _8629,
                     _8614,
                     _8599 };
    assign _8663 = g_crc_0[31:31];
    assign _8664 = _7730 ^ _8663;
    assign _8667 = _8664 ? _8666 : _2091;
    assign _8660 = g_crc_0[30:0];
    assign _8662 = { _8660,
                     _1827 };
    assign _8668 = _8662 ^ _8667;
    assign _8657 = g_crc_0[30:0];
    assign _8659 = { _8657,
                     _1827 };
    assign _8669 = g_data_left ? _8668 : _8659;
    assign _8670 = _2715 ? g_crc_0 : _8669;
    assign _8671 = _2812 ? _8670 : g_crc_0;
    assign _8672 = _2804 ? _8671 : g_crc_0;
    assign _8703 = _2702 ? _8702 : _8672;
    assign _8705 = _2769 ? _8704 : _8703;
    assign _8707 = _4545 ? _2091 : _8705;
    assign _333 = _8707;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_crc_0 <= _2091;
        else
            g_crc_0 <= _333;
    end
    assign _7382 = g_crc_0[31:31];
    assign _7384 = _7382 ^ _7383;
    assign _7729 = g_data_left ? _7728 : _7384;
    assign _7730 = _2715 ? _5942 : _7729;
    assign _9058 = _7730 == g_last_0;
    assign _9056 = g_run == _1835;
    assign _9057 = ~ _9056;
    assign _9059 = _9057 & _9058;
    assign _9063 = _9059 ? _9062 : _4827;
    assign _9054 = _2706 == _2119;
    assign _9068 = _9054 ? _9067 : _9063;
    assign _8718 = _417[0:0];
    assign _8719 = ~ _8718;
    assign _8714 = _2185[4:0];
    assign _8716 = _8714 == _3682;
    assign _8711 = _2185[5:5];
    assign _8713 = _8711 == _1827;
    assign _8717 = _8713 & _8716;
    assign _8720 = _8717 & _8719;
    assign _8721 = _8720 ? _2102 : _8710;
    assign _8722 = _6122 ? _8721 : _8710;
    assign _334 = _8722;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8710 <= _2127;
        else
            _8710 <= _334;
    end
    assign _8797 = _8710[5:0];
    assign _8792 = g_left - _7304;
    assign _7376 = ~ g_data_left;
    assign _2770 = _2486[7:7];
    assign _8776 = _2235 & _2770;
    assign _8730 = _417[0:0];
    assign _8731 = ~ _8730;
    assign _8726 = _2185[4:0];
    assign _8728 = _8726 == _3754;
    assign _8723 = _2185[5:5];
    assign _8725 = _8723 == _1827;
    assign _8729 = _8725 & _8728;
    assign _8732 = _8729 & _8731;
    assign _8733 = _8732 ? _2102 : _7355;
    assign _8734 = _6122 ? _8733 : _7355;
    assign _335 = _8734;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7355 <= _2127;
        else
            _7355 <= _335;
    end
    assign _8742 = _417[0:0];
    assign _8743 = ~ _8742;
    assign _8738 = _2185[4:0];
    assign _8740 = _8738 == _3760;
    assign _8735 = _2185[5:5];
    assign _8737 = _8735 == _1827;
    assign _8741 = _8737 & _8740;
    assign _8744 = _8741 & _8743;
    assign _8745 = _8744 ? _2102 : _7352;
    assign _8746 = _6122 ? _8745 : _7352;
    assign _336 = _8746;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7352 <= _2127;
        else
            _7352 <= _336;
    end
    assign _7356 = { _7352,
                     _7355 };
    assign _8754 = _417[0:0];
    assign _8755 = ~ _8754;
    assign _8750 = _2185[4:0];
    assign _8752 = _8750 == _3742;
    assign _8747 = _2185[5:5];
    assign _8749 = _8747 == _1827;
    assign _8753 = _8749 & _8752;
    assign _8756 = _8753 & _8755;
    assign _8757 = _8756 ? _2102 : _7347;
    assign _8758 = _6122 ? _8757 : _7347;
    assign _337 = _8758;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7347 <= _2127;
        else
            _7347 <= _337;
    end
    assign _8766 = _417[0:0];
    assign _8767 = ~ _8766;
    assign _8762 = _2185[4:0];
    assign _8764 = _8762 == _3748;
    assign _8759 = _2185[5:5];
    assign _8761 = _8759 == _1827;
    assign _8765 = _8761 & _8764;
    assign _8768 = _8765 & _8767;
    assign _8769 = _8768 ? _2102 : _7344;
    assign _8770 = _6122 ? _8769 : _7344;
    assign _338 = _8770;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7344 <= _2127;
        else
            _7344 <= _338;
    end
    assign _7348 = { _7344,
                     _7347 };
    assign _7349 = _7341 ^ _7348;
    assign _7357 = _7349 & _7356;
    assign _7359 = _7357 == _1986;
    assign _7335 = ~ _7334;
    assign _7336 = _7335 | g_hunt;
    assign _7360 = _7336 & _7359;
    assign _8772 = _7360 ? _1827 : g_hunt;
    assign _8773 = _2716 ? _8772 : g_hunt;
    assign _8774 = _5945 ? g_hunt : _8773;
    assign _8775 = _2702 ? _8774 : g_hunt;
    assign _8777 = _2769 ? _8776 : _8775;
    assign _339 = _8777;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_hunt <= _1827;
        else
            g_hunt <= _339;
    end
    assign _7374 = ~ g_hunt;
    assign _7373 = _2702 & _2716;
    assign _7375 = _7373 & _7374;
    assign _7377 = _7375 & _7376;
    assign _7378 = _7377 & _2811;
    assign _8793 = _7378 ? _8792 : _8790;
    assign _8794 = _2716 ? _8793 : _8790;
    assign _8795 = _5945 ? _8790 : _8794;
    assign _8786 = g_left - _7304;
    assign _8787 = g_data_left ? g_left : _8786;
    assign _8788 = _2715 ? g_left : _8787;
    assign _8789 = _2812 ? _8788 : g_left;
    assign _8790 = _2804 ? _8789 : g_left;
    assign _8796 = _2702 ? _8795 : _8790;
    assign _8798 = _8784 ? _8797 : _8796;
    assign _8800 = _2769 ? _3561 : _8798;
    assign _340 = _8800;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_left <= _3561;
        else
            g_left <= _340;
    end
    assign _2810 = g_left == _3561;
    assign _2811 = ~ _2810;
    assign _8820 = _8819 ? _8817 : g_lim;
    assign _8821 = g_len_cap ? _8820 : g_lim;
    assign _341 = _8821;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_lim <= _2127;
        else
            g_lim <= _341;
    end
    assign _2740 = { _2127,
                     g_lim };
    assign _8829 = _417[0:0];
    assign _8830 = ~ _8829;
    assign _8825 = _2185[4:0];
    assign _8827 = _8825 == _3766;
    assign _8822 = _2185[5:5];
    assign _8824 = _8822 == _1827;
    assign _8828 = _8824 & _8827;
    assign _8831 = _8828 & _8830;
    assign _8832 = _8831 ? _2102 : _2734;
    assign _8833 = _6122 ? _8832 : _2734;
    assign _342 = _8833;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2734 <= _2127;
        else
            _2734 <= _342;
    end
    assign _8841 = _417[0:0];
    assign _8842 = ~ _8841;
    assign _8837 = _2185[4:0];
    assign _8839 = _8837 == _3772;
    assign _8834 = _2185[5:5];
    assign _8836 = _8834 == _1827;
    assign _8840 = _8836 & _8839;
    assign _8843 = _8840 & _8842;
    assign _8844 = _8843 ? _2102 : _2731;
    assign _8845 = _6122 ? _8844 : _2731;
    assign _343 = _8845;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2731 <= _2127;
        else
            _2731 <= _343;
    end
    assign _2735 = { _2731,
                     _2734 };
    assign _8847 = _2513 == _2118;
    assign _8848 = _8847 ? _2505 : g_prev;
    assign _8849 = _2702 ? _8848 : g_prev;
    assign _8851 = _2769 ? _4792 : _8849;
    assign _344 = _8851;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_prev <= vdd;
        else
            g_prev <= _344;
    end
    assign _5935 = _2505 == g_prev;
    assign _8853 = _8852 ? _2505 : _5931;
    assign _8854 = _2702 ? _5931 : _8853;
    assign _345 = _8854;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5931 <= _1827;
        else
            _5931 <= _345;
    end
    assign _5927 = ~ _2614;
    assign _2613 = ~ g_slip;
    assign _2608 = _2605[17:0];
    assign _2604 = 19'b0000000000000000000;
    assign _2602 = _2539 + _2541;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2605 <= _2604;
        else
            _2605 <= _2602;
    end
    assign _2606 = _2605[18:18];
    assign _2607 = ~ _2606;
    assign _2609 = { _2607,
                     _2608 };
    assign _2600 = _2592[17:0];
    assign _2598 = _2592[18:18];
    assign _2599 = ~ _2598;
    assign _2601 = { _2599,
                     _2600 };
    assign _2610 = _2601 < _2609;
    assign _2595 = _2592[17:0];
    assign _2590 = ~ _2570;
    assign _2589 = ~ _2588;
    assign _2591 = _2589 & _2590;
    assign _2585 = { gnd,
                     g_ph };
    assign _2578 = g_ph == _1986;
    assign _2579 = { _2578,
                     _2578 };
    assign _2580 = { _2579,
                     _2579 };
    assign _2581 = { _2580,
                     _2580 };
    assign _2582 = { _2581,
                     _2581 };
    assign _2583 = { _2582,
                     _2578 };
    assign _2576 = { gnd,
                     _2575 };
    assign _2584 = _2576 | _2583;
    assign _2569 = ~ _2568;
    assign _8938 = ~ g_hoff;
    assign _8935 = _2243 & _2512;
    assign _8936 = _8935 & _2515;
    assign _8937 = _8936 ? _2568 : g_hoff;
    assign _2636 = _2620 < g_ph;
    assign _2637 = ~ _2636;
    assign _2575 = g_ph - _10240;
    assign _8920 = g_ph + _10240;
    assign _8921 = _2640 ? _8920 : g_ph;
    assign _8922 = _2634 ? _2575 : _8921;
    assign _8924 = _2525 ? _1986 : _8922;
    assign _8925 = _2521 ? _2620 : _8924;
    assign _8927 = _8925 + _10240;
    assign _8903 = _8899 == _1931;
    assign _8895 = { gnd,
                     _2536 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8898 <= _1931;
        else
            _8898 <= _8895;
    end
    assign _8890 = 17'b00000000000000001;
    assign _8889 = { gnd,
                     _2536 };
    assign _8891 = _8889 - _8890;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8894 <= _1931;
        else
            _8894 <= _8891;
    end
    assign _8865 = _417[0:0];
    assign _8866 = ~ _8865;
    assign _8861 = _2185[4:0];
    assign _8863 = _8861 == _3658;
    assign _8858 = _2185[5:5];
    assign _8860 = _8858 == _1827;
    assign _8864 = _8860 & _8863;
    assign _8867 = _8864 & _8866;
    assign _8868 = _8867 ? _2102 : _8857;
    assign _8869 = _6122 ? _8868 : _8857;
    assign _346 = _8869;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8857 <= _2127;
        else
            _8857 <= _346;
    end
    assign _8907 = { gnd,
                     _8857 };
    assign _8909 = _8908[7:0];
    assign _8910 = _8905 ? _8909 : _8878;
    assign _8911 = _8875 ? _8910 : _8878;
    assign _8913 = _2769 ? _2127 : _8911;
    assign _347 = _8913;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8878 <= _2127;
        else
            _8878 <= _347;
    end
    assign _8906 = { gnd,
                     _8878 };
    assign _8908 = _8906 + _8907;
    assign _8914 = _8908[8:8];
    assign _8915 = _8905 ? _8914 : g_extra;
    assign _8916 = _8875 ? _8915 : g_extra;
    assign _8918 = _2769 ? _1827 : _8916;
    assign _348 = _8918;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_extra <= _1827;
        else
            g_extra <= _348;
    end
    assign _8899 = g_extra ? _8898 : _8894;
    assign _8885 = { gnd,
                     g_ph };
    assign _8900 = _8885 == _8899;
    assign _2639 = _2614 & _2638;
    assign _2640 = _2639 & g_hoff;
    assign _8883 = ~ _2640;
    assign _2633 = ~ g_hoff;
    assign _2632 = _2614 & _2631;
    assign _2634 = _2632 & _2633;
    assign _8882 = ~ _2634;
    assign _8884 = _8882 & _8883;
    assign _8901 = _8884 & _8900;
    assign _2523 = ~ _2515;
    assign _2524 = _2243 | _2523;
    assign _2525 = _2512 & _2524;
    assign _8904 = _2525 ? _8903 : _8901;
    assign _8880 = ~ _2521;
    assign _8879 = ~ _2489;
    assign _8881 = _8879 & _8880;
    assign _8905 = _8881 & _8904;
    assign _8929 = _8905 ? _1986 : _8927;
    assign _8874 = ~ _2489;
    assign _8871 = _2243 & _2512;
    assign _8870 = _2245 | _1091;
    assign _8872 = _8870 | _8871;
    assign _8873 = _8872 | _2790;
    assign _8875 = _8873 & _8874;
    assign _8930 = _8875 ? _8929 : g_ph;
    assign _8932 = _2769 ? _1986 : _8930;
    assign _349 = _8932;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_ph <= _1986;
        else
            g_ph <= _349;
    end
    assign _2635 = g_ph < _2620;
    assign _2563 = _2555[7:7];
    assign _2562 = _2555[6:6];
    assign _2561 = _2555[5:5];
    assign _2560 = _2555[4:4];
    assign _2559 = _2555[3:3];
    assign _2558 = _2555[2:2];
    assign _2557 = _2555[1:1];
    assign _2556 = _2555[0:0];
    always @* begin
        case (_2493)
        0:
            _2564 = _2556;
        1:
            _2564 = _2557;
        2:
            _2564 = _2558;
        3:
            _2564 = _2559;
        4:
            _2564 = _2560;
        5:
            _2564 = _2561;
        6:
            _2564 = _2562;
        default:
            _2564 = _2563;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2567 <= _1827;
        else
            _2567 <= _2564;
    end
    assign _2568 = _2567 == _2505;
    assign _2587 = ~ g_hoff;
    assign _2588 = _2587 & _2568;
    assign _2638 = _2588 ? _2637 : _2635;
    assign _2629 = _2592[17:0];
    assign _2627 = _2592[18:18];
    assign _2628 = ~ _2627;
    assign _2630 = { _2628,
                     _2629 };
    assign _2625 = _2622[17:0];
    assign _2616 = _2536[15:1];
    assign _2617 = { _1827,
                     _2616 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2620 <= _1986;
        else
            _2620 <= _2617;
    end
    assign _2622 = { gnd,
                     _2620,
                     _2118 };
    assign _2623 = _2622[18:18];
    assign _2624 = ~ _2623;
    assign _2626 = { _2624,
                     _2625 };
    assign _2631 = _2626 < _2630;
    assign _8933 = _2631 | _2638;
    assign _8934 = _2614 & _8933;
    assign _8939 = _8934 ? _8938 : _8937;
    assign _8940 = _2521 ? _2568 : _8939;
    assign _8942 = _2769 ? _1827 : _8940;
    assign _350 = _8942;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_hoff <= _1827;
        else
            g_hoff <= _350;
    end
    assign _2570 = g_hoff & _2569;
    assign _2586 = _2570 ? _2585 : _2584;
    assign _2592 = { _2586,
                     _2591,
                     vdd };
    assign _2593 = _2592[18:18];
    assign _2594 = ~ _2593;
    assign _2596 = { _2594,
                     _2595 };
    assign _2548 = _2545[17:0];
    assign _2541 = { _1835,
                     _2536 };
    assign _8950 = _417[0:0];
    assign _8951 = ~ _8950;
    assign _8946 = _2185[4:0];
    assign _8948 = _8946 == _3646;
    assign _8943 = _2185[5:5];
    assign _8945 = _8943 == _1827;
    assign _8949 = _8945 & _8948;
    assign _8952 = _8949 & _8951;
    assign _8953 = _8952 ? _2102 : _2535;
    assign _8954 = _6122 ? _8953 : _2535;
    assign _351 = _8954;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2535 <= _2127;
        else
            _2535 <= _351;
    end
    assign _8962 = _417[0:0];
    assign _8963 = ~ _8962;
    assign _8958 = _2185[4:0];
    assign _8960 = _8958 == _3652;
    assign _8955 = _2185[5:5];
    assign _8957 = _8955 == _1827;
    assign _8961 = _8957 & _8960;
    assign _8964 = _8961 & _8963;
    assign _8965 = _8964 ? _2102 : _2532;
    assign _8966 = _6122 ? _8965 : _2532;
    assign _352 = _8966;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2532 <= _2127;
        else
            _2532 <= _352;
    end
    assign _2536 = { _2532,
                     _2535 };
    assign _2537 = _2536[15:1];
    assign _2539 = { _3860,
                     _2537,
                     _3860 };
    assign _2542 = _2539 - _2541;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2545 <= _2604;
        else
            _2545 <= _2542;
    end
    assign _2546 = _2545[18:18];
    assign _2547 = ~ _2546;
    assign _2549 = { _2547,
                     _2548 };
    assign _2597 = _2549 < _2596;
    assign _2611 = _2597 & _2610;
    assign _1091 = g_mode_0 == _3878;
    assign _2527 = _2245 | _1091;
    assign _2526 = _2512 & _2515;
    assign _2528 = _2526 & _2527;
    assign _2612 = _2528 & _2611;
    assign _2614 = _2612 & _2613;
    assign _8852 = _2614 | _2521;
    assign _8968 = _8852 ? _4792 : _5925;
    assign _8970 = _2702 ? _1827 : _8968;
    assign _8972 = _2769 ? _1827 : _8970;
    assign _353 = _8972;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5925 <= _1827;
        else
            _5925 <= _353;
    end
    assign _5921 = ~ _2489;
    assign _5922 = _2515 & _5921;
    assign _5926 = _5922 & _5925;
    assign _5928 = _5926 & _5927;
    assign _5932 = _5928 ? _5931 : _2505;
    assign _5920 = _2513 == _2118;
    assign _5936 = _5920 ? _5935 : _5932;
    assign _7340 = g_sr[14:0];
    assign _7341 = { _7340,
                     _5936 };
    assign _8973 = _2716 ? _7341 : g_sr;
    assign _8974 = _5945 ? g_sr : _8973;
    assign _8975 = _2702 ? _8974 : g_sr;
    assign _8977 = _2769 ? _1986 : _8975;
    assign _354 = _8977;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_sr <= _1986;
        else
            g_sr <= _354;
    end
    assign _8812 = g_sr[3:0];
    assign _8985 = _417[0:0];
    assign _8986 = ~ _8985;
    assign _8981 = _2185[4:0];
    assign _8983 = _8981 == _3784;
    assign _8978 = _2185[5:5];
    assign _8980 = _8978 == _1827;
    assign _8984 = _8980 & _8983;
    assign _8987 = _8984 & _8986;
    assign _8988 = _8987 ? _2102 : _8810;
    assign _8989 = _6122 ? _8988 : _8810;
    assign _355 = _8989;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8810 <= _2127;
        else
            _8810 <= _355;
    end
    assign _8811 = _8810[3:0];
    assign _8813 = _8811 < _8812;
    assign _8814 = _8813 ? _8811 : _8812;
    assign _8816 = { _1827,
                     _8814,
                     _1835 };
    assign _2752 = _2751[5:0];
    assign _8806 = { _3860,
                     _2752 };
    assign _8817 = _8806 + _8816;
    assign _8818 = { _2127,
                     _8817 };
    assign _8819 = _8818 < _2735;
    assign _9035 = _8819 ? _4792 : g_len_known;
    assign _8997 = _417[0:0];
    assign _8998 = ~ _8997;
    assign _8993 = _2185[4:0];
    assign _8995 = _8993 == _3778;
    assign _8990 = _2185[5:5];
    assign _8992 = _8990 == _1827;
    assign _8996 = _8992 & _8995;
    assign _8999 = _8996 & _8998;
    assign _9000 = _8999 ? _2102 : _8682;
    assign _9001 = _6122 ? _9000 : _8682;
    assign _356 = _9001;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _8682 <= _2127;
        else
            _8682 <= _356;
    end
    assign _8683 = _8682[5:0];
    assign _9021 = g_cnt[5:0];
    assign _9022 = _9021 == _8683;
    assign _9017 = g_cnt[15:6];
    assign _9019 = _9017 == _1839;
    assign _7334 = _2751[6:6];
    assign _9015 = ~ _7334;
    assign _9009 = _417[0:0];
    assign _9010 = ~ _9009;
    assign _9005 = _2185[4:0];
    assign _9007 = _9005 == _3688;
    assign _9002 = _2185[5:5];
    assign _9004 = _9002 == _1827;
    assign _9008 = _9004 & _9007;
    assign _9011 = _9008 & _9010;
    assign _9012 = _9011 ? _2102 : _2751;
    assign _9013 = _6122 ? _9012 : _2751;
    assign _357 = _9013;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2751 <= _2127;
        else
            _2751 <= _357;
    end
    assign _9014 = _2751[7:7];
    assign _9016 = _9014 & _9015;
    assign _9020 = _9016 & _9019;
    assign _9023 = _9020 & _9022;
    assign _9025 = _9023 ? _4792 : g_len_cap;
    assign _9026 = _2743 ? _9025 : g_len_cap;
    assign _9027 = _2716 ? _9026 : g_len_cap;
    assign _9028 = _5945 ? g_len_cap : _9027;
    assign _9029 = _2702 ? _9028 : g_len_cap;
    assign _9031 = g_len_cap ? _1827 : _9029;
    assign _9033 = _2769 ? _1827 : _9031;
    assign _358 = _9033;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_len_cap <= _1827;
        else
            g_len_cap <= _358;
    end
    assign _9036 = g_len_cap ? _9035 : g_len_known;
    assign _9038 = _2769 ? _1827 : _9036;
    assign _359 = _9038;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_len_known <= _1827;
        else
            g_len_known <= _359;
    end
    assign _2741 = g_len_known ? _2740 : _2735;
    assign _9046 = g_cnt + _10240;
    assign _9047 = _2743 ? _9046 : _9044;
    assign _2716 = ~ _2715;
    assign _9048 = _2716 ? _9047 : _9044;
    assign _9049 = _5945 ? _9044 : _9048;
    assign _9040 = g_cnt + _10240;
    assign _9041 = g_data_left ? _9040 : g_cnt;
    assign _9042 = _2715 ? g_cnt : _9041;
    assign _9043 = _2812 ? _9042 : g_cnt;
    assign _9044 = _2804 ? _9043 : g_cnt;
    assign _9050 = _2702 ? _9049 : _9044;
    assign _9052 = _2769 ? _1986 : _9050;
    assign _360 = _9052;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_cnt <= _1986;
        else
            g_cnt <= _360;
    end
    assign g_data_left = g_cnt < _2741;
    assign _2805 = _2715 | g_data_left;
    assign _2812 = _2805 | _2811;
    assign _9069 = _2812 ? _9068 : g_run;
    assign _9070 = _2804 ? _9069 : g_run;
    assign _9088 = _2702 ? _9087 : _9070;
    assign _9090 = _2769 ? _1835 : _9088;
    assign _361 = _9090;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_run <= _1835;
        else
            g_run <= _361;
    end
    assign _2714 = g_run == _2713;
    assign _9098 = _417[0:0];
    assign _9099 = ~ _9098;
    assign _9094 = _2185[4:0];
    assign _9096 = _9094 == _3676;
    assign _9091 = _2185[5:5];
    assign _9093 = _9091 == _1827;
    assign _9097 = _9093 & _9096;
    assign _9100 = _9097 & _9099;
    assign _9101 = _9100 ? _2102 : _2705;
    assign _9102 = _6122 ? _9101 : _2705;
    assign _362 = _9102;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2705 <= _2127;
        else
            _2705 <= _362;
    end
    assign _2706 = _2705[1:0];
    assign _2708 = _2706 == _3860;
    assign _2709 = ~ _2708;
    assign _2715 = _2709 & _2714;
    assign _5945 = _2715 & _5944;
    assign _9115 = _5945 ? _9104 : _9114;
    assign _9104 = _2521 ? _1827 : g_slip;
    assign _9116 = _2702 ? _9115 : _9104;
    assign _9118 = _2769 ? _1827 : _9116;
    assign _363 = _9118;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_slip <= _1827;
        else
            g_slip <= _363;
    end
    assign _2513 = _2234[4:3];
    assign _2515 = _2513 == _2119;
    assign _2511 = ~ _2489;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2508 <= _1827;
        else
            _2508 <= _2505;
    end
    assign _2501 = _552[7:7];
    assign _2500 = _552[6:6];
    assign _2499 = _552[5:5];
    assign _2498 = _552[4:4];
    assign _2497 = _552[3:3];
    assign _2496 = _552[2:2];
    assign _2495 = _552[1:1];
    assign _2494 = _552[0:0];
    assign _9126 = _417[0:0];
    assign _9127 = ~ _9126;
    assign _9122 = _2185[4:0];
    assign _9124 = _9122 == _3670;
    assign _9119 = _2185[5:5];
    assign _9121 = _9119 == _1827;
    assign _9125 = _9121 & _9124;
    assign _9128 = _9125 & _9127;
    assign _9129 = _9128 ? _2102 : _2492;
    assign _9130 = _6122 ? _9129 : _2492;
    assign _364 = _9130;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2492 <= _2127;
        else
            _2492 <= _364;
    end
    assign _2493 = _2492[5:3];
    always @* begin
        case (_2493)
        0:
            _2502 = _2494;
        1:
            _2502 = _2495;
        2:
            _2502 = _2496;
        3:
            _2502 = _2497;
        4:
            _2502 = _2498;
        5:
            _2502 = _2499;
        6:
            _2502 = _2500;
        default:
            _2502 = _2501;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2505 <= _1827;
        else
            _2505 <= _2502;
    end
    assign _2509 = _2505 ^ _2508;
    assign _2510 = _2235 & _2509;
    assign _2512 = _2510 & _2511;
    assign _2516 = _2512 & _2515;
    assign _2517 = _2516 & _2245;
    assign _2521 = _2517 & g_slip;
    assign _2794 = ~ _2521;
    assign _2802 = _2794 & _2801;
    assign _9138 = _417[0:0];
    assign _9139 = ~ _9138;
    assign _9134 = _2185[4:0];
    assign _9136 = _9134 == _3814;
    assign _9131 = _2185[5:5];
    assign _9133 = _9131 == _1827;
    assign _9137 = _9133 & _9136;
    assign _9140 = _9137 & _9139;
    assign _9141 = _9140 ? _2102 : _2486;
    assign _9142 = _6122 ? _9141 : _2486;
    assign _365 = _9142;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2486 <= _2127;
        else
            _2486 <= _365;
    end
    assign _2487 = _2486[3:3];
    assign _2488 = _2235 & _2487;
    assign _2483 = _2234[1:1];
    assign _2489 = _2483 | _2488;
    assign _2803 = _2489 ? _2700 : _2802;
    assign _2792 = ~ _2235;
    assign _2286 = f_pkt_addr0 < _2285;
    assign _2287 = ~ _2286;
    assign _2276 = { gnd,
                     _2260 };
    assign _9150 = _417[0:0];
    assign _9151 = ~ _9150;
    assign _9146 = _2185[4:0];
    assign _9148 = _9146 == _3790;
    assign _9143 = _2185[5:5];
    assign _9145 = _9143 == _1827;
    assign _9149 = _9145 & _9148;
    assign _9152 = _9149 & _9151;
    assign _9153 = _9152 ? _2102 : _2273;
    assign _9154 = _6122 ? _9153 : _2273;
    assign _366 = _9154;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2273 <= _2127;
        else
            _2273 <= _366;
    end
    assign _9162 = _417[0:0];
    assign _9163 = ~ _9162;
    assign _9158 = _2185[4:0];
    assign _9160 = _9158 == _3796;
    assign _9155 = _2185[5:5];
    assign _9157 = _9155 == _1827;
    assign _9161 = _9157 & _9160;
    assign _9164 = _9161 & _9163;
    assign _9165 = _9164 ? _2102 : _2269;
    assign _9166 = _6122 ? _9165 : _2269;
    assign _367 = _9166;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2269 <= _2127;
        else
            _2269 <= _367;
    end
    assign _2270 = _2269[3:0];
    assign _2274 = { _2270,
                     _2273 };
    assign _2275 = { gnd,
                     _2274 };
    assign f_pkt_addr0 = _2275 + _2276;
    assign _2278 = f_pkt_addr0[12:12];
    assign _2279 = ~ _2278;
    assign _9174 = _417[0:0];
    assign _9175 = ~ _9174;
    assign _9170 = _2185[4:0];
    assign _9172 = _9170 == _3802;
    assign _9167 = _2185[5:5];
    assign _9169 = _9167 == _1827;
    assign _9173 = _9169 & _9172;
    assign _9176 = _9173 & _9175;
    assign _9177 = _9176 ? _2102 : _2264;
    assign _9178 = _6122 ? _9177 : _2264;
    assign _368 = _9178;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2264 <= _2127;
        else
            _2264 <= _368;
    end
    assign _2261 = _2230[3:0];
    assign _2265 = { _2261,
                     _2264 };
    assign _9190 = _2260 + _8142;
    assign _9187 = _2260 + _8142;
    assign _9185 = f_pkt_g0 & f_pkt_tx_req0;
    assign _9188 = _9185 ? _9187 : _2260;
    assign _2290 = _2231 & _2235;
    assign _2294 = _2290 & f_pkt_wv0;
    assign _2295 = f_pkt_tx_req0 | _2294;
    assign f_pkt_g0 = _2227 & _2295;
    assign f_pkt_wr0 = f_pkt_g0 & _2294;
    assign _9180 = f_pkt_wr0 ? _1827 : f_pkt_wv0;
    assign _9182 = f_pkt_acc0 ? _4792 : _9180;
    assign _9184 = f_spec_we ? _1827 : _9182;
    assign _369 = _9184;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pkt_wv0 <= _1827;
        else
            f_pkt_wv0 <= _369;
    end
    assign _2833 = ~ f_pkt_wv0;
    assign _2835 = _2833 | f_pkt_wr0;
    assign _2831 = _2231 & _2235;
    assign f_pkt_push0 = _2830 & _2831;
    assign _2836 = f_pkt_push0 & _2835;
    assign f_pkt_acc0 = _2836 & _2288;
    assign _9191 = f_pkt_acc0 ? _9190 : _9188;
    assign _9193 = _8091 ? _2134 : _9191;
    assign _370 = _9193;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2260 <= _2134;
        else
            _2260 <= _370;
    end
    assign _2266 = _2260 < _2265;
    assign _2280 = _2266 & _2279;
    assign _2288 = _2280 & _2287;
    assign _9194 = ~ _2288;
    assign _9195 = _2250 | _9194;
    assign _371 = _9195;
    assign _2787 = ~ _2235;
    assign _2788 = _2231 & _2787;
    assign _2789 = _2243 & _2788;
    assign _2790 = _2789 & _371;
    assign _2791 = _2245 | _2790;
    assign _2793 = _2791 & _2792;
    assign _2804 = _2793 & _2803;
    assign _5869 = _2804 & _5828;
    assign _5871 = _5869 & _5870;
    assign _9196 = ~ _2235;
    assign _9197 = _2231 & _9196;
    assign _9198 = _9197 & _5871;
    assign _9202 = _9198 ? _1827 : _9200;
    assign _9204 = _8091 ? _1827 : _9202;
    assign _9206 = _8084 ? _1827 : _9204;
    assign _372 = _9206;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2250 <= _1827;
        else
            _2250 <= _372;
    end
    assign _2251 = ~ _2250;
    assign _2243 = g_mode_0 == _2118;
    assign _2246 = _2243 | _2245;
    assign _8090 = f_lane_cmd == _4827;
    assign _8085 = _1020[2:2];
    assign _8086 = _8085 ^ f_slot;
    assign _8087 = _534 & _8086;
    assign _8088 = ~ _8087;
    assign _8091 = _8088 & _8090;
    assign _9208 = _8091 ? _4792 : _2240;
    assign _8076 = _1020[2:2];
    assign _8077 = _8076 ^ f_slot;
    assign _8078 = _534 & _8077;
    assign _8079 = ~ _8078;
    assign _8080 = ~ _8079;
    assign _8081 = _3967 | _8080;
    assign _8082 = _3966 & _8081;
    assign _8073 = f_lane_cmd == _4756;
    assign _8068 = _1020[2:2];
    assign _8069 = _8068 ^ f_slot;
    assign _8070 = _534 & _8069;
    assign _8071 = ~ _8070;
    assign _8074 = _8071 & _8073;
    assign _8075 = _8074 | _3962;
    assign _8083 = _8075 | _8082;
    assign _8066 = f_lane_cmd == _5915;
    assign _8061 = _1020[2:2];
    assign _8062 = _8061 ^ f_slot;
    assign _8063 = _534 & _8062;
    assign _8064 = ~ _8063;
    assign _8067 = _8064 & _8066;
    assign _8084 = _8067 | _8083;
    assign _9210 = _8084 ? _1827 : _9208;
    assign _373 = _9210;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2240 <= _1827;
        else
            _2240 <= _373;
    end
    assign _2236 = ~ _2235;
    assign _9218 = _417[0:0];
    assign _9219 = ~ _9218;
    assign _9214 = _2185[4:0];
    assign _9216 = _9214 == _3808;
    assign _9211 = _2185[5:5];
    assign _9213 = _9211 == _1827;
    assign _9217 = _9213 & _9216;
    assign _9220 = _9217 & _9219;
    assign _9221 = _9220 ? _2102 : _2230;
    assign _9222 = _6122 ? _9221 : _2230;
    assign _374 = _9222;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2230 <= _2127;
        else
            _2230 <= _374;
    end
    assign _2231 = _2230[7:7];
    assign _2237 = _2231 & _2236;
    assign _2241 = _2237 & _2240;
    assign _2247 = _2241 & _2246;
    assign _2252 = _2247 & _2251;
    assign _2257 = _2252 & _2256;
    assign f_pkt_tx_req0 = _2257 & _2288;
    assign _2297 = f_pkt_tx_req0 | _2294;
    assign _2298 = ~ _2297;
    assign _2219 = _1315 == _461;
    assign _2220 = ~ _2219;
    assign _2216 = _1528 == _461;
    assign _2217 = ~ _2216;
    assign _2218 = f_fire1 & _2217;
    assign f_late_leaves = f_fire0 ? _2220 : _2218;
    assign _2222 = ~ f_late_leaves;
    assign _2214 = f_beat == _6098;
    assign _2215 = f_late & _2214;
    assign _2223 = _2215 & _2222;
    assign _2210 = f_beat < _5915;
    assign _2211 = _2210 | _643;
    assign _2212 = f_in_fetch & _2211;
    assign f_fetch_rd = _2212 | _2223;
    assign _2225 = f_fetch_rd | f_sweeping;
    assign _2226 = _2225 | f_store_we;
    assign _2227 = ~ _2226;
    assign _2299 = _2227 & _2298;
    assign f_pkt_g1 = _2299 & _2362;
    assign _9223 = f_pkt_g1 & f_pkt_tx_req1;
    assign _9225 = _8247 ? _1827 : _9223;
    assign _9227 = _8280 ? _1827 : _9225;
    assign _375 = _9227;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2327 <= _1827;
        else
            _2327 <= _375;
    end
    assign _9592 = _2327 ? _4792 : _2322;
    assign _376 = _2322;
    assign _5857 = ~ _376;
    assign _5851 = _1020[3:3];
    assign _5850 = _1020[0:0];
    assign _5852 = _5850 ^ _5851;
    assign _5853 = _534 & _5852;
    assign _5854 = ~ _5853;
    assign _5855 = ~ _5854;
    assign _5856 = f_tx_empty | _5855;
    assign _5848 = ~ _2307;
    assign _5849 = _2303 & _5848;
    assign _5858 = _5849 ? _5857 : _5856;
    assign _5877 = ~ _5858;
    assign _9235 = g_bitpos_0 + _4827;
    assign _3105 = g_cnt_0[5:0];
    assign _3110 = _3105 < _3109;
    assign _3111 = ~ _3110;
    assign _3101 = g_cnt_0[15:6];
    assign _3103 = _3101 == _1839;
    assign _3104 = ~ _3103;
    assign _3112 = _3104 | _3111;
    assign _3113 = _3100 & _3112;
    assign _9236 = _3113 ? _9235 : _9233;
    assign _9237 = _3100 ? _9236 : _9233;
    assign _9238 = _3073 ? _9237 : _9233;
    assign _9239 = _5986 ? _9233 : _9238;
    assign _9229 = g_bitpos_0 + _4827;
    assign _9230 = g_data_left_0 ? _9229 : g_bitpos_0;
    assign _9231 = _3072 ? g_bitpos_0 : _9230;
    assign _9232 = _3169 ? _9231 : g_bitpos_0;
    assign _9233 = _3161 ? _9232 : g_bitpos_0;
    assign _9240 = _3059 ? _9239 : _9233;
    assign _9242 = _3126 ? _1835 : _9240;
    assign _377 = _9242;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_bitpos_0 <= _1835;
        else
            g_bitpos_0 <= _377;
    end
    assign _5845 = g_bitpos_0 == _1835;
    assign _9262 = _9261 ? _9259 : g_lim_0;
    assign _9263 = g_len_cap_0 ? _9262 : g_lim_0;
    assign _378 = _9263;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_lim_0 <= _2127;
        else
            g_lim_0 <= _378;
    end
    assign _3097 = { _2127,
                     g_lim_0 };
    assign _9271 = _417[1:1];
    assign _9272 = ~ _9271;
    assign _9267 = _2185[4:0];
    assign _9269 = _9267 == _3766;
    assign _9264 = _2185[5:5];
    assign _9266 = _9264 == _4792;
    assign _9270 = _9266 & _9269;
    assign _9273 = _9270 & _9272;
    assign _9274 = _9273 ? _2102 : _3091;
    assign _9275 = _6122 ? _9274 : _3091;
    assign _379 = _9275;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3091 <= _2127;
        else
            _3091 <= _379;
    end
    assign _9283 = _417[1:1];
    assign _9284 = ~ _9283;
    assign _9279 = _2185[4:0];
    assign _9281 = _9279 == _3772;
    assign _9276 = _2185[5:5];
    assign _9278 = _9276 == _4792;
    assign _9282 = _9278 & _9281;
    assign _9285 = _9282 & _9284;
    assign _9286 = _9285 ? _2102 : _3088;
    assign _9287 = _6122 ? _9286 : _3088;
    assign _380 = _9287;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3088 <= _2127;
        else
            _3088 <= _380;
    end
    assign _3092 = { _3088,
                     _3091 };
    assign _9254 = g_sr_0[3:0];
    assign _9295 = _417[1:1];
    assign _9296 = ~ _9295;
    assign _9291 = _2185[4:0];
    assign _9293 = _9291 == _3784;
    assign _9288 = _2185[5:5];
    assign _9290 = _9288 == _4792;
    assign _9294 = _9290 & _9293;
    assign _9297 = _9294 & _9296;
    assign _9298 = _9297 ? _2102 : _9252;
    assign _9299 = _6122 ? _9298 : _9252;
    assign _381 = _9299;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9252 <= _2127;
        else
            _9252 <= _381;
    end
    assign _9253 = _9252[3:0];
    assign _9255 = _9253 < _9254;
    assign _9256 = _9255 ? _9253 : _9254;
    assign _9258 = { _1827,
                     _9256,
                     _1835 };
    assign _3109 = _3108[5:0];
    assign _9248 = { _3860,
                     _3109 };
    assign _9259 = _9248 + _9258;
    assign _9260 = { _2127,
                     _9259 };
    assign _9261 = _9260 < _3092;
    assign _9333 = _9261 ? _4792 : g_len_known_0;
    assign _9307 = _417[1:1];
    assign _9308 = ~ _9307;
    assign _9303 = _2185[4:0];
    assign _9305 = _9303 == _3778;
    assign _9300 = _2185[5:5];
    assign _9302 = _9300 == _4792;
    assign _9306 = _9302 & _9305;
    assign _9309 = _9306 & _9308;
    assign _9310 = _9309 ? _2102 : _7941;
    assign _9311 = _6122 ? _9310 : _7941;
    assign _382 = _9311;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7941 <= _2127;
        else
            _7941 <= _382;
    end
    assign _7942 = _7941[5:0];
    assign _9319 = g_cnt_0[5:0];
    assign _9320 = _9319 == _7942;
    assign _9315 = g_cnt_0[15:6];
    assign _9317 = _9315 == _1839;
    assign _9313 = ~ _7220;
    assign _9312 = _3108[7:7];
    assign _9314 = _9312 & _9313;
    assign _9318 = _9314 & _9317;
    assign _9321 = _9318 & _9320;
    assign _9323 = _9321 ? _4792 : g_len_cap_0;
    assign _9324 = _3100 ? _9323 : g_len_cap_0;
    assign _9325 = _3073 ? _9324 : g_len_cap_0;
    assign _9326 = _5986 ? g_len_cap_0 : _9325;
    assign _9327 = _3059 ? _9326 : g_len_cap_0;
    assign _9329 = g_len_cap_0 ? _1827 : _9327;
    assign _9331 = _3126 ? _1827 : _9329;
    assign _383 = _9331;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_len_cap_0 <= _1827;
        else
            g_len_cap_0 <= _383;
    end
    assign _9334 = g_len_cap_0 ? _9333 : g_len_known_0;
    assign _9336 = _3126 ? _1827 : _9334;
    assign _384 = _9336;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_len_known_0 <= _1827;
        else
            g_len_known_0 <= _384;
    end
    assign _3098 = g_len_known_0 ? _3097 : _3092;
    assign _9581 = g_cnt_0 + _10240;
    assign _3078 = ~ g_hunt_0;
    assign _3074 = _3059 & _3073;
    assign _3079 = _3074 & _3078;
    assign _3100 = _3079 & g_data_left_0;
    assign _9582 = _3100 ? _9581 : _9579;
    assign _9583 = _3073 ? _9582 : _9579;
    assign _9584 = _5986 ? _9579 : _9583;
    assign _9575 = g_cnt_0 + _10240;
    assign _9576 = g_data_left_0 ? _9575 : g_cnt_0;
    assign _9577 = _3072 ? g_cnt_0 : _9576;
    assign _9347 = _417[1:1];
    assign _9348 = ~ _9347;
    assign _9343 = _2185[4:0];
    assign _9345 = _9343 == _3682;
    assign _9340 = _2185[5:5];
    assign _9342 = _9340 == _4792;
    assign _9346 = _9342 & _9345;
    assign _9349 = _9346 & _9348;
    assign _9350 = _9349 ? _2102 : _9339;
    assign _9351 = _6122 ? _9350 : _9339;
    assign _385 = _9351;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9339 <= _2127;
        else
            _9339 <= _385;
    end
    assign _9570 = _9339[5:0];
    assign _9565 = g_left_0 - _7304;
    assign _7278 = ~ g_data_left_0;
    assign _3127 = _2849[7:7];
    assign _9549 = _2307 & _3127;
    assign _9359 = _417[1:1];
    assign _9360 = ~ _9359;
    assign _9355 = _2185[4:0];
    assign _9357 = _9355 == _3754;
    assign _9352 = _2185[5:5];
    assign _9354 = _9352 == _4792;
    assign _9358 = _9354 & _9357;
    assign _9361 = _9358 & _9360;
    assign _9362 = _9361 ? _2102 : _7241;
    assign _9363 = _6122 ? _9362 : _7241;
    assign _386 = _9363;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7241 <= _2127;
        else
            _7241 <= _386;
    end
    assign _9371 = _417[1:1];
    assign _9372 = ~ _9371;
    assign _9367 = _2185[4:0];
    assign _9369 = _9367 == _3760;
    assign _9364 = _2185[5:5];
    assign _9366 = _9364 == _4792;
    assign _9370 = _9366 & _9369;
    assign _9373 = _9370 & _9372;
    assign _9374 = _9373 ? _2102 : _7238;
    assign _9375 = _6122 ? _9374 : _7238;
    assign _387 = _9375;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7238 <= _2127;
        else
            _7238 <= _387;
    end
    assign _7242 = { _7238,
                     _7241 };
    assign _9383 = _417[1:1];
    assign _9384 = ~ _9383;
    assign _9379 = _2185[4:0];
    assign _9381 = _9379 == _3742;
    assign _9376 = _2185[5:5];
    assign _9378 = _9376 == _4792;
    assign _9382 = _9378 & _9381;
    assign _9385 = _9382 & _9384;
    assign _9386 = _9385 ? _2102 : _7233;
    assign _9387 = _6122 ? _9386 : _7233;
    assign _388 = _9387;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7233 <= _2127;
        else
            _7233 <= _388;
    end
    assign _9395 = _417[1:1];
    assign _9396 = ~ _9395;
    assign _9391 = _2185[4:0];
    assign _9393 = _9391 == _3748;
    assign _9388 = _2185[5:5];
    assign _9390 = _9388 == _4792;
    assign _9394 = _9390 & _9393;
    assign _9397 = _9394 & _9396;
    assign _9398 = _9397 ? _2102 : _7230;
    assign _9399 = _6122 ? _9398 : _7230;
    assign _389 = _9399;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _7230 <= _2127;
        else
            _7230 <= _389;
    end
    assign _7234 = { _7230,
                     _7233 };
    assign _9401 = _2876 == _2118;
    assign _9402 = _9401 ? _2868 : g_prev_0;
    assign _9403 = _3059 ? _9402 : g_prev_0;
    assign _9405 = _3126 ? _4792 : _9403;
    assign _390 = _9405;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _390;
    end
    assign _5976 = _2868 == g_prev_0;
    assign _9407 = _9406 ? _2868 : _5972;
    assign _9408 = _3059 ? _5972 : _9407;
    assign _391 = _9408;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5972 <= _1827;
        else
            _5972 <= _391;
    end
    assign _5968 = ~ _2974;
    assign _2973 = ~ g_slip_0;
    assign _2968 = _2965[17:0];
    assign _2962 = _2902 + _2904;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2965 <= _2604;
        else
            _2965 <= _2962;
    end
    assign _2966 = _2965[18:18];
    assign _2967 = ~ _2966;
    assign _2969 = { _2967,
                     _2968 };
    assign _2960 = _2952[17:0];
    assign _2958 = _2952[18:18];
    assign _2959 = ~ _2958;
    assign _2961 = { _2959,
                     _2960 };
    assign _2970 = _2961 < _2969;
    assign _2955 = _2952[17:0];
    assign _2950 = ~ _2930;
    assign _2949 = ~ _2948;
    assign _2951 = _2949 & _2950;
    assign _2945 = { gnd,
                     g_ph_0 };
    assign _2938 = g_ph_0 == _1986;
    assign _2939 = { _2938,
                     _2938 };
    assign _2940 = { _2939,
                     _2939 };
    assign _2941 = { _2940,
                     _2940 };
    assign _2942 = { _2941,
                     _2941 };
    assign _2943 = { _2942,
                     _2938 };
    assign _2936 = { gnd,
                     _2935 };
    assign _2944 = _2936 | _2943;
    assign _2929 = ~ _2928;
    assign _9492 = ~ g_hoff_0;
    assign _9489 = _2315 & _2875;
    assign _9490 = _9489 & _2878;
    assign _9491 = _9490 ? _2928 : g_hoff_0;
    assign _2996 = _2980 < g_ph_0;
    assign _2997 = ~ _2996;
    assign _2935 = g_ph_0 - _10240;
    assign _9474 = g_ph_0 + _10240;
    assign _9475 = _3000 ? _9474 : g_ph_0;
    assign _9476 = _2994 ? _2935 : _9475;
    assign _9478 = _2888 ? _1986 : _9476;
    assign _9479 = _2884 ? _2980 : _9478;
    assign _9481 = _9479 + _10240;
    assign _9457 = _9453 == _1931;
    assign _9449 = { gnd,
                     _2899 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9452 <= _1931;
        else
            _9452 <= _9449;
    end
    assign _9443 = { gnd,
                     _2899 };
    assign _9445 = _9443 - _8890;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9448 <= _1931;
        else
            _9448 <= _9445;
    end
    assign _9419 = _417[1:1];
    assign _9420 = ~ _9419;
    assign _9415 = _2185[4:0];
    assign _9417 = _9415 == _3658;
    assign _9412 = _2185[5:5];
    assign _9414 = _9412 == _4792;
    assign _9418 = _9414 & _9417;
    assign _9421 = _9418 & _9420;
    assign _9422 = _9421 ? _2102 : _9411;
    assign _9423 = _6122 ? _9422 : _9411;
    assign _392 = _9423;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9411 <= _2127;
        else
            _9411 <= _392;
    end
    assign _9461 = { gnd,
                     _9411 };
    assign _9463 = _9462[7:0];
    assign _9464 = _9459 ? _9463 : _9432;
    assign _9465 = _9429 ? _9464 : _9432;
    assign _9467 = _3126 ? _2127 : _9465;
    assign _393 = _9467;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9432 <= _2127;
        else
            _9432 <= _393;
    end
    assign _9460 = { gnd,
                     _9432 };
    assign _9462 = _9460 + _9461;
    assign _9468 = _9462[8:8];
    assign _9469 = _9459 ? _9468 : g_extra_0;
    assign _9470 = _9429 ? _9469 : g_extra_0;
    assign _9472 = _3126 ? _1827 : _9470;
    assign _394 = _9472;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_extra_0 <= _1827;
        else
            g_extra_0 <= _394;
    end
    assign _9453 = g_extra_0 ? _9452 : _9448;
    assign _9439 = { gnd,
                     g_ph_0 };
    assign _9454 = _9439 == _9453;
    assign _2999 = _2974 & _2998;
    assign _3000 = _2999 & g_hoff_0;
    assign _9437 = ~ _3000;
    assign _2993 = ~ g_hoff_0;
    assign _2992 = _2974 & _2991;
    assign _2994 = _2992 & _2993;
    assign _9436 = ~ _2994;
    assign _9438 = _9436 & _9437;
    assign _9455 = _9438 & _9454;
    assign _2886 = ~ _2878;
    assign _2887 = _2315 | _2886;
    assign _2888 = _2875 & _2887;
    assign _9458 = _2888 ? _9457 : _9455;
    assign _9434 = ~ _2884;
    assign _9433 = ~ _2852;
    assign _9435 = _9433 & _9434;
    assign _9459 = _9435 & _9458;
    assign _9483 = _9459 ? _1986 : _9481;
    assign _9428 = ~ _2852;
    assign _9425 = _2315 & _2875;
    assign _9424 = _2317 | _1125;
    assign _9426 = _9424 | _9425;
    assign _9427 = _9426 | _3147;
    assign _9429 = _9427 & _9428;
    assign _9484 = _9429 ? _9483 : g_ph_0;
    assign _9486 = _3126 ? _1986 : _9484;
    assign _395 = _9486;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_ph_0 <= _1986;
        else
            g_ph_0 <= _395;
    end
    assign _2995 = g_ph_0 < _2980;
    assign _2923 = _2555[7:7];
    assign _2922 = _2555[6:6];
    assign _2921 = _2555[5:5];
    assign _2920 = _2555[4:4];
    assign _2919 = _2555[3:3];
    assign _2918 = _2555[2:2];
    assign _2917 = _2555[1:1];
    assign _397 = pins_hn;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2555 <= _2127;
        else
            _2555 <= _397;
    end
    assign _2916 = _2555[0:0];
    always @* begin
        case (_2856)
        0:
            _2924 = _2916;
        1:
            _2924 = _2917;
        2:
            _2924 = _2918;
        3:
            _2924 = _2919;
        4:
            _2924 = _2920;
        5:
            _2924 = _2921;
        6:
            _2924 = _2922;
        default:
            _2924 = _2923;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2927 <= _1827;
        else
            _2927 <= _2924;
    end
    assign _2928 = _2927 == _2868;
    assign _2947 = ~ g_hoff_0;
    assign _2948 = _2947 & _2928;
    assign _2998 = _2948 ? _2997 : _2995;
    assign _2989 = _2952[17:0];
    assign _2987 = _2952[18:18];
    assign _2988 = ~ _2987;
    assign _2990 = { _2988,
                     _2989 };
    assign _2985 = _2982[17:0];
    assign _2976 = _2899[15:1];
    assign _2977 = { _1827,
                     _2976 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2980 <= _1986;
        else
            _2980 <= _2977;
    end
    assign _2982 = { gnd,
                     _2980,
                     _2118 };
    assign _2983 = _2982[18:18];
    assign _2984 = ~ _2983;
    assign _2986 = { _2984,
                     _2985 };
    assign _2991 = _2986 < _2990;
    assign _9487 = _2991 | _2998;
    assign _9488 = _2974 & _9487;
    assign _9493 = _9488 ? _9492 : _9491;
    assign _9494 = _2884 ? _2928 : _9493;
    assign _9496 = _3126 ? _1827 : _9494;
    assign _398 = _9496;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_hoff_0 <= _1827;
        else
            g_hoff_0 <= _398;
    end
    assign _2930 = g_hoff_0 & _2929;
    assign _2946 = _2930 ? _2945 : _2944;
    assign _2952 = { _2946,
                     _2951,
                     vdd };
    assign _2953 = _2952[18:18];
    assign _2954 = ~ _2953;
    assign _2956 = { _2954,
                     _2955 };
    assign _2911 = _2908[17:0];
    assign _2904 = { _1835,
                     _2899 };
    assign _9504 = _417[1:1];
    assign _9505 = ~ _9504;
    assign _9500 = _2185[4:0];
    assign _9502 = _9500 == _3646;
    assign _9497 = _2185[5:5];
    assign _9499 = _9497 == _4792;
    assign _9503 = _9499 & _9502;
    assign _9506 = _9503 & _9505;
    assign _9507 = _9506 ? _2102 : _2898;
    assign _9508 = _6122 ? _9507 : _2898;
    assign _399 = _9508;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2898 <= _2127;
        else
            _2898 <= _399;
    end
    assign _9516 = _417[1:1];
    assign _9517 = ~ _9516;
    assign _9512 = _2185[4:0];
    assign _9514 = _9512 == _3652;
    assign _9509 = _2185[5:5];
    assign _9511 = _9509 == _4792;
    assign _9515 = _9511 & _9514;
    assign _9518 = _9515 & _9517;
    assign _9519 = _9518 ? _2102 : _2895;
    assign _9520 = _6122 ? _9519 : _2895;
    assign _400 = _9520;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2895 <= _2127;
        else
            _2895 <= _400;
    end
    assign _2899 = { _2895,
                     _2898 };
    assign _2900 = _2899[15:1];
    assign _2902 = { _3860,
                     _2900,
                     _3860 };
    assign _2905 = _2902 - _2904;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2908 <= _2604;
        else
            _2908 <= _2905;
    end
    assign _2909 = _2908[18:18];
    assign _2910 = ~ _2909;
    assign _2912 = { _2910,
                     _2911 };
    assign _2957 = _2912 < _2956;
    assign _2971 = _2957 & _2970;
    assign _1125 = g_mode == _3878;
    assign _2890 = _2317 | _1125;
    assign _2889 = _2875 & _2878;
    assign _2891 = _2889 & _2890;
    assign _2972 = _2891 & _2971;
    assign _2974 = _2972 & _2973;
    assign _9406 = _2974 | _2884;
    assign _9522 = _9406 ? _4792 : _5966;
    assign _9524 = _3059 ? _1827 : _9522;
    assign _9526 = _3126 ? _1827 : _9524;
    assign _401 = _9526;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _5966 <= _1827;
        else
            _5966 <= _401;
    end
    assign _5962 = ~ _2852;
    assign _5963 = _2878 & _5962;
    assign _5967 = _5963 & _5966;
    assign _5969 = _5967 & _5968;
    assign _5973 = _5969 ? _5972 : _2868;
    assign _5961 = _2876 == _2118;
    assign _5977 = _5961 ? _5976 : _5973;
    assign _9527 = _3073 ? _7227 : g_sr_0;
    assign _9528 = _5986 ? g_sr_0 : _9527;
    assign _9529 = _3059 ? _9528 : g_sr_0;
    assign _9531 = _3126 ? _1986 : _9529;
    assign _402 = _9531;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_sr_0 <= _1986;
        else
            g_sr_0 <= _402;
    end
    assign _7226 = g_sr_0[14:0];
    assign _7227 = { _7226,
                     _5977 };
    assign _7235 = _7227 ^ _7234;
    assign _7243 = _7235 & _7242;
    assign _7245 = _7243 == _1986;
    assign _9539 = _417[1:1];
    assign _9540 = ~ _9539;
    assign _9535 = _2185[4:0];
    assign _9537 = _9535 == _3688;
    assign _9532 = _2185[5:5];
    assign _9534 = _9532 == _4792;
    assign _9538 = _9534 & _9537;
    assign _9541 = _9538 & _9540;
    assign _9542 = _9541 ? _2102 : _3108;
    assign _9543 = _6122 ? _9542 : _3108;
    assign _403 = _9543;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3108 <= _2127;
        else
            _3108 <= _403;
    end
    assign _7220 = _3108[6:6];
    assign _7221 = ~ _7220;
    assign _7222 = _7221 | g_hunt_0;
    assign _7246 = _7222 & _7245;
    assign _9545 = _7246 ? _1827 : g_hunt_0;
    assign _9546 = _3073 ? _9545 : g_hunt_0;
    assign _9547 = _5986 ? g_hunt_0 : _9546;
    assign _9548 = _3059 ? _9547 : g_hunt_0;
    assign _9550 = _3126 ? _9549 : _9548;
    assign _404 = _9550;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_hunt_0 <= _1827;
        else
            g_hunt_0 <= _404;
    end
    assign _7276 = ~ g_hunt_0;
    assign _7275 = _3059 & _3073;
    assign _7277 = _7275 & _7276;
    assign _7279 = _7277 & _7278;
    assign _7280 = _7279 & _3168;
    assign _9566 = _7280 ? _9565 : _9563;
    assign _3073 = ~ _3072;
    assign _9567 = _3073 ? _9566 : _9563;
    assign _9568 = _5986 ? _9563 : _9567;
    assign _9559 = g_left_0 - _7304;
    assign _9560 = g_data_left_0 ? g_left_0 : _9559;
    assign _9561 = _3072 ? g_left_0 : _9560;
    assign _9562 = _3169 ? _9561 : g_left_0;
    assign _9563 = _3161 ? _9562 : g_left_0;
    assign _9569 = _3059 ? _9568 : _9563;
    assign _9571 = _9557 ? _9570 : _9569;
    assign _9573 = _3126 ? _3561 : _9571;
    assign _405 = _9573;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_left_0 <= _3561;
        else
            g_left_0 <= _405;
    end
    assign _3167 = g_left_0 == _3561;
    assign _3168 = ~ _3167;
    assign _3162 = _3072 | g_data_left_0;
    assign _3169 = _3162 | _3168;
    assign _9578 = _3169 ? _9577 : g_cnt_0;
    assign _9579 = _3161 ? _9578 : g_cnt_0;
    assign _9585 = _3059 ? _9584 : _9579;
    assign _9587 = _3126 ? _1986 : _9585;
    assign _406 = _9587;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_cnt_0 <= _1986;
        else
            g_cnt_0 <= _406;
    end
    assign g_data_left_0 = g_cnt_0 < _3098;
    assign _5842 = ~ _3072;
    assign _5843 = _5842 & g_data_left_0;
    assign _5846 = _5843 & _5845;
    assign _5876 = _3161 & _5846;
    assign _5878 = _5876 & _5877;
    assign _9588 = ~ _2307;
    assign _9589 = _2303 & _9588;
    assign _9590 = _9589 & _5878;
    assign _9594 = _9590 ? _1827 : _9592;
    assign _8246 = f_lane_cmd == _6094;
    assign _8241 = _1020[3:3];
    assign _8242 = _8241 ^ f_slot;
    assign _8243 = _534 & _8242;
    assign _8244 = ~ _8243;
    assign _8247 = _8244 & _8246;
    assign _9596 = _8247 ? _1827 : _9594;
    assign _8272 = _1020[3:3];
    assign _8273 = _8272 ^ f_slot;
    assign _8274 = _534 & _8273;
    assign _8275 = ~ _8274;
    assign _8276 = ~ _8275;
    assign _8277 = _3967 | _8276;
    assign _8278 = _3966 & _8277;
    assign _8269 = f_lane_cmd == _4756;
    assign _8264 = _1020[3:3];
    assign _8265 = _8264 ^ f_slot;
    assign _8266 = _534 & _8265;
    assign _8267 = ~ _8266;
    assign _8270 = _8267 & _8269;
    assign _8271 = _8270 | _3962;
    assign _8279 = _8271 | _8278;
    assign _8262 = f_lane_cmd == _6093;
    assign _8257 = _1020[3:3];
    assign _8258 = _8257 ^ f_slot;
    assign _8259 = _534 & _8258;
    assign _8260 = ~ _8259;
    assign _8263 = _8260 & _8262;
    assign _8280 = _8263 | _8279;
    assign _9598 = _8280 ? _1827 : _9596;
    assign _407 = _9598;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2322 <= _1827;
        else
            _2322 <= _407;
    end
    assign _9600 = _2322 | _9599;
    assign _408 = _9600;
    assign _3144 = ~ _2307;
    assign _9608 = _417[1:1];
    assign _9609 = ~ _9608;
    assign _9604 = _2185[4:0];
    assign _9606 = _9604 == _3808;
    assign _9601 = _2185[5:5];
    assign _9603 = _9601 == _4792;
    assign _9607 = _9603 & _9606;
    assign _9610 = _9607 & _9609;
    assign _9611 = _9610 ? _2102 : _2302;
    assign _9612 = _6122 ? _9611 : _2302;
    assign _409 = _9612;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2302 <= _2127;
        else
            _2302 <= _409;
    end
    assign _2303 = _2302[7:7];
    assign _3145 = _2303 & _3144;
    assign _3146 = _2315 & _3145;
    assign _3147 = _3146 & _408;
    assign _3148 = _2317 | _3147;
    assign _3150 = _3148 & _3149;
    assign _3161 = _3150 & _3160;
    assign _9630 = _3161 ? _9629 : g_run_0;
    assign _9648 = _3059 ? _9647 : _9630;
    assign _9650 = _3126 ? _1835 : _9648;
    assign _410 = _9650;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_run_0 <= _1835;
        else
            g_run_0 <= _410;
    end
    assign _3071 = g_run_0 == _3070;
    assign _9658 = _417[1:1];
    assign _9659 = ~ _9658;
    assign _9654 = _2185[4:0];
    assign _9656 = _9654 == _3676;
    assign _9651 = _2185[5:5];
    assign _9653 = _9651 == _4792;
    assign _9657 = _9653 & _9656;
    assign _9660 = _9657 & _9659;
    assign _9661 = _9660 ? _2102 : _3062;
    assign _9662 = _6122 ? _9661 : _3062;
    assign _411 = _9662;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3062 <= _2127;
        else
            _3062 <= _411;
    end
    assign _3063 = _3062[1:0];
    assign _3065 = _3063 == _3860;
    assign _3066 = ~ _3065;
    assign _3072 = _3066 & _3071;
    assign _5986 = _3072 & _5985;
    assign _9675 = _5986 ? _9664 : _9674;
    assign _9664 = _2884 ? _1827 : g_slip_0;
    assign _9676 = _3059 ? _9675 : _9664;
    assign _9678 = _3126 ? _1827 : _9676;
    assign _412 = _9678;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_slip_0 <= _1827;
        else
            g_slip_0 <= _412;
    end
    assign _2876 = _2306[4:3];
    assign _2878 = _2876 == _2119;
    assign _2874 = ~ _2852;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2871 <= _1827;
        else
            _2871 <= _2868;
    end
    assign _2864 = _552[7:7];
    assign _2863 = _552[6:6];
    assign _2862 = _552[5:5];
    assign _2861 = _552[4:4];
    assign _2860 = _552[3:3];
    assign _2859 = _552[2:2];
    assign _2858 = _552[1:1];
    assign _2857 = _552[0:0];
    assign _9686 = _417[1:1];
    assign _9687 = ~ _9686;
    assign _9682 = _2185[4:0];
    assign _9684 = _9682 == _3670;
    assign _9679 = _2185[5:5];
    assign _9681 = _9679 == _4792;
    assign _9685 = _9681 & _9684;
    assign _9688 = _9685 & _9687;
    assign _9689 = _9688 ? _2102 : _2855;
    assign _9690 = _6122 ? _9689 : _2855;
    assign _413 = _9690;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2855 <= _2127;
        else
            _2855 <= _413;
    end
    assign _2856 = _2855[5:3];
    always @* begin
        case (_2856)
        0:
            _2865 = _2857;
        1:
            _2865 = _2858;
        2:
            _2865 = _2859;
        3:
            _2865 = _2860;
        4:
            _2865 = _2861;
        5:
            _2865 = _2862;
        6:
            _2865 = _2863;
        default:
            _2865 = _2864;
        endcase
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2868 <= _1827;
        else
            _2868 <= _2865;
    end
    assign _2872 = _2868 ^ _2871;
    assign _2873 = _2307 & _2872;
    assign _2875 = _2873 & _2874;
    assign _2879 = _2875 & _2878;
    assign _2880 = _2879 & _2317;
    assign _2884 = _2880 & g_slip_0;
    assign _2885 = ~ _2884;
    assign _3024 = _2885 & _3023;
    assign _9698 = _417[1:1];
    assign _9699 = ~ _9698;
    assign _9694 = _2185[4:0];
    assign _9696 = _9694 == _3814;
    assign _9691 = _2185[5:5];
    assign _9693 = _9691 == _4792;
    assign _9697 = _9693 & _9696;
    assign _9700 = _9697 & _9699;
    assign _9701 = _9700 ? _2102 : _2849;
    assign _9702 = _6122 ? _9701 : _2849;
    assign _414 = _9702;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2849 <= _2127;
        else
            _2849 <= _414;
    end
    assign _2850 = _2849[3:3];
    assign _2851 = _2307 & _2850;
    assign _2846 = _2306[1:1];
    assign _2852 = _2846 | _2851;
    assign _3058 = _2852 ? _3057 : _3024;
    assign _9710 = _417[1:1];
    assign _9711 = ~ _9710;
    assign _9706 = _2185[4:0];
    assign _9708 = _9706 == _3664;
    assign _9703 = _2185[5:5];
    assign _9705 = _9703 == _4792;
    assign _9709 = _9705 & _9708;
    assign _9712 = _9709 & _9711;
    assign _9713 = _9712 ? _2102 : _2306;
    assign _9714 = _6122 ? _9713 : _2306;
    assign _415 = _9714;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2306 <= _2127;
        else
            _2306 <= _415;
    end
    assign _2307 = _2306[0:0];
    assign _2317 = g_mode == _2119;
    assign _2845 = _2317 & _2307;
    assign _3059 = _2845 & _3058;
    assign _9778 = _3059 ? _9777 : _9724;
    assign _3139 = f_lane_cmd == _6093;
    assign _3134 = _1020[3:3];
    assign _3135 = _3134 ^ f_slot;
    assign _3136 = _534 & _3135;
    assign _3137 = ~ _3136;
    assign _3140 = _3137 & _3139;
    assign _9780 = _3140 ? _3860 : _9778;
    assign _9556 = f_lane_cmd == _4820;
    assign _9551 = _1020[3:3];
    assign _9552 = _9551 ^ f_slot;
    assign _9553 = _534 & _9552;
    assign _9554 = ~ _9553;
    assign _9557 = _9554 & _9556;
    assign _9787 = _9557 ? _9786 : _9780;
    assign _3125 = f_lane_cmd == _6094;
    assign _3120 = _1020[3:3];
    assign _3121 = _3120 ^ f_slot;
    assign _3122 = _534 & _3121;
    assign _3123 = ~ _3122;
    assign _3126 = _3123 & _3125;
    assign _9794 = _3126 ? _9793 : _9787;
    assign _4484 = _1020[3:3];
    assign _4485 = _4484 ^ f_slot;
    assign _4486 = _534 & _4485;
    assign _4487 = ~ _4486;
    assign _4488 = ~ _4487;
    assign _4489 = _3967 | _4488;
    assign _4490 = _3966 & _4489;
    assign _4481 = f_lane_cmd == _4756;
    assign _4476 = _1020[3:3];
    assign _4477 = _4476 ^ f_slot;
    assign _4478 = _534 & _4477;
    assign _4479 = ~ _4478;
    assign _4482 = _4479 & _4481;
    assign _4483 = _4482 | _3962;
    assign _4491 = _4483 | _4490;
    assign _9796 = _4491 ? _3860 : _9794;
    assign _416 = _9796;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_mode <= _3860;
        else
            g_mode <= _416;
    end
    assign _2315 = g_mode == _2118;
    assign _2318 = _2315 | _2317;
    assign _9797 = { _2318,
                     _2246 };
    assign _417 = _9797;
    assign _9805 = _417[0:0];
    assign _9806 = ~ _9805;
    assign _9801 = _2185[4:0];
    assign _9803 = _9801 == _3664;
    assign _9798 = _2185[5:5];
    assign _9800 = _9798 == _1827;
    assign _9804 = _9800 & _9803;
    assign _9807 = _9804 & _9806;
    assign _9808 = _9807 ? _2102 : _2234;
    assign _6121 = _2086 == _6093;
    assign _6122 = _2085 & _6121;
    assign _9809 = _6122 ? _9808 : _2234;
    assign _418 = _9809;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2234 <= _2127;
        else
            _2234 <= _418;
    end
    assign _2235 = _2234[0:0];
    assign _4514 = ~ _2235;
    assign _4515 = _2245 & _4514;
    assign _4517 = _4515 & _4516;
    assign _4519 = _4517 & _4518;
    assign _4523 = _4519 & _4522;
    assign _4524 = _4523 & _2701;
    assign _4527 = _4524 & _4526;
    assign _9830 = _4527 ? _3860 : _9828;
    assign _9884 = _2702 ? _9883 : _9830;
    assign _2782 = f_lane_cmd == _5915;
    assign _2777 = _1020[2:2];
    assign _2778 = _2777 ^ f_slot;
    assign _2779 = _534 & _2778;
    assign _2780 = ~ _2779;
    assign _2783 = _2780 & _2782;
    assign _9886 = _2783 ? _3860 : _9884;
    assign _8783 = f_lane_cmd == _6098;
    assign _8778 = _1020[2:2];
    assign _8779 = _8778 ^ f_slot;
    assign _8780 = _534 & _8779;
    assign _8781 = ~ _8780;
    assign _8784 = _8781 & _8783;
    assign _9893 = _8784 ? _9892 : _9886;
    assign _2768 = f_lane_cmd == _4827;
    assign _2763 = _1020[2:2];
    assign _2764 = _2763 ^ f_slot;
    assign _2765 = _534 & _2764;
    assign _2766 = ~ _2765;
    assign _2769 = _2766 & _2768;
    assign _9900 = _2769 ? _9899 : _9893;
    assign _4538 = _1020[2:2];
    assign _4539 = _4538 ^ f_slot;
    assign _4540 = _534 & _4539;
    assign _4541 = ~ _4540;
    assign _4542 = ~ _4541;
    assign _3967 = _533[5:5];
    assign _4543 = _3967 | _4542;
    assign _4544 = _3966 & _4543;
    assign _4422 = _1281[81:79];
    assign _4421 = _1269[81:79];
    assign _4420 = _1260[81:79];
    assign _4419 = _603[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4419;
        1:
            f_w_tx_pin = _4420;
        2:
            f_w_tx_pin = _4421;
        default:
            f_w_tx_pin = _4422;
        endcase
    end
    assign _9810 = ~ _4416;
    assign _9811 = _2018 & _9810;
    assign _9813 = _9811 ? f_w_tx_pin : _1835;
    assign f_lane_cmd = _9813;
    assign _4535 = f_lane_cmd == _4756;
    assign _9819 = _2102[5:0];
    assign _9817 = ~ _506;
    assign _9815 = _2185 == _6144;
    assign _9816 = _4731 & _9815;
    assign _9818 = _9816 & _9817;
    assign _9820 = _9818 ? _9819 : _1020;
    assign _420 = _9820;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1020 <= _3561;
        else
            _1020 <= _420;
    end
    assign _4530 = _1020[2:2];
    assign _4531 = _4530 ^ f_slot;
    assign _4532 = _534 & _4531;
    assign _4533 = ~ _4532;
    assign _4536 = _4533 & _4535;
    assign _4537 = _4536 | _3962;
    assign _4545 = _4537 | _4544;
    assign _9902 = _4545 ? _3860 : _9900;
    assign _421 = _9902;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_mode_0 <= _3860;
        else
            g_mode_0 <= _421;
    end
    assign _2245 = g_mode_0 == _2119;
    assign _2482 = _2245 & _2235;
    assign _2702 = _2482 & _2701;
    assign _2717 = _2702 & _2716;
    assign _2722 = _2717 & _2721;
    assign _2743 = _2722 & g_data_left;
    assign _2756 = _2743 & _2755;
    assign g_rx_push_0 = _2756 & _2761;
    assign _2773 = g_rx_push_0 & _2772;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            g_push_r_0 <= _1827;
        else
            g_push_r_0 <= _2773;
    end
    assign _2830 = g_push_r_0 | _2829;
    assign _5597 = _2830 & _5596;
    assign _5610 = _5597 & _5609;
    assign _7603 = _5610 | _5661;
    assign _5598 = _2021[3:3];
    assign _7604 = _5598 & _7603;
    assign _422 = _7604;
    assign _6792 = _422 | _6791;
    assign _6794 = _6792 & _6793;
    assign _9903 = _6794 ^ _8504;
    assign _9909 = _9903 ? _9908 : _423;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9912 <= _3561;
        else
            _9912 <= _9909;
    end
    assign _423 = _9912;
    assign f_tx_empty = _423 == _3561;
    assign _1030 = f_tx_empty | _1029;
    assign _9929 = ~ _1030;
    assign _5817 = _5795 == _2119;
    assign _5815 = _5795 == _2118;
    assign _5818 = _5815 | _5817;
    assign _3203 = _1281[93:91];
    assign _3202 = _1269[93:91];
    assign _3201 = _1260[93:91];
    assign _3200 = _603[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3200;
        1:
            f_w_rx_pin = _3201;
        2:
            f_w_rx_pin = _3202;
        default:
            f_w_rx_pin = _3203;
        endcase
    end
    assign _5810 = f_w_rx_pin[1:0];
    assign _5812 = _5810 == _3878;
    assign _4415 = _1281[78:78];
    assign _4414 = _1269[78:78];
    assign _4413 = _1260[78:78];
    assign _4412 = _603[78:78];
    always @* begin
        case (f_winner)
        0:
            _4416 = _4412;
        1:
            _4416 = _4413;
        2:
            _4416 = _4414;
        default:
            _4416 = _4415;
        endcase
    end
    assign _5808 = ~ _4416;
    assign _3210 = _1281[88:87];
    assign _3209 = _1269[88:87];
    assign _3208 = _1260[88:87];
    assign _3207 = _603[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3207;
        1:
            f_w_rx_op = _3208;
        2:
            f_w_rx_op = _3209;
        default:
            f_w_rx_op = _3210;
        endcase
    end
    assign _5806 = f_w_rx_op == _3860;
    assign _9919 = _2102[3:0];
    assign _9918 = _2102[7:6];
    assign _9920 = { _9918,
                     _9919 };
    assign _9916 = ~ _506;
    assign _9914 = _2185 == _6153;
    assign _9915 = _4731 & _9914;
    assign _9917 = _9915 & _9916;
    assign _9921 = _9917 ? _9920 : _2384;
    assign _424 = _9921;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2384 <= _3561;
        else
            _2384 <= _424;
    end
    assign _3199 = _2384[5:5];
    assign _5804 = _3199 & _2018;
    assign _5807 = _5804 & _5806;
    assign _5809 = _5807 & _5808;
    assign _5813 = _5809 & _5812;
    assign f_tb_load = _5813 & _5818;
    assign _9928 = ~ f_tb_load;
    assign _9930 = _9928 & _9929;
    assign _9934 = _9930 & _9933;
    assign _9925 = f_a_tx_op == _2119;
    assign _5796 = f_rec[20:19];
    assign _5794 = _1281[86:85];
    assign _5793 = _1269[86:85];
    assign _5792 = _1260[86:85];
    assign _5791 = _603[86:85];
    always @* begin
        case (f_winner)
        0:
            _5795 = _5791;
        1:
            _5795 = _5792;
        2:
            _5795 = _5793;
        default:
            _5795 = _5794;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _5796 : _5795;
    assign _9923 = f_a_tx_op == _2118;
    assign _9926 = _9923 | _9925;
    assign _9927 = f_act_en & _9926;
    assign _9935 = _9927 ? _9934 : f_tx_last;
    assign _425 = _9935;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9938 <= _1827;
        else
            _9938 <= _425;
    end
    assign _9942 = _534 ? _9941 : _9938;
    assign f_tx_last = _9942;
    assign _1462 = _1260[61:61];
    assign _1461 = _1459 == _4745;
    assign _1463 = _1461 & _1462;
    assign _1464 = _1463 & f_tx_last;
    assign _1465 = ~ _1464;
    assign _1459 = _1260[60:57];
    always @* begin
        case (_1459)
        0:
            _1466 = _1465;
        1:
            _1466 = _1013;
        2:
            _1466 = _1014;
        3:
            _1466 = _1015;
        4:
            _1466 = _1030;
        5:
            _1466 = _1037;
        6:
            _1466 = f_flag6;
        7:
            _1466 = f_match_a;
        8:
            _1466 = _1096;
        9:
            _1466 = _1104;
        10:
            _1466 = _1112;
        11:
            _1466 = _1120;
        12:
            _1466 = _1130;
        13:
            _1466 = f_flag13;
        14:
            _1466 = _1168;
        default:
            _1466 = f_flag15;
        endcase
    end
    assign _1467 = _1466 ^ _1462;
    assign _1451 = { _1447,
                     gnd };
    assign _1450 = { gnd,
                     _1447 };
    assign _1452 = _1414 ? _1451 : _1450;
    assign _1447 = _1260[37:23];
    assign _1449 = _1447 == _1938;
    assign _1454 = _1449 ? _1822 : _1452;
    assign _1456 = _1454 == _1822;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1442 <= _1931;
        else
            _1442 <= _1439;
    end
    assign _1431 = { _1427,
                     gnd };
    assign _1430 = { gnd,
                     _1427 };
    assign _1432 = _1347 ? _1431 : _1430;
    assign _1426 = _656[65:51];
    assign _1425 = _432[65:51];
    assign _1423 = f_beat == _5915;
    assign _1424 = _648 & _1423;
    assign _1427 = _1424 ? _1426 : _1425;
    assign _1429 = _1427 == _1938;
    assign _1434 = _1429 ? _1822 : _1432;
    assign _1435 = { gnd,
                     _1434 };
    assign _1436 = _1435 + _1403;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1439 <= _1931;
        else
            _1439 <= _1436;
    end
    assign _1443 = _534 ? _1442 : _1439;
    assign _1444 = _1443 < _1341;
    assign _1445 = ~ _1444;
    assign _1417 = { _1415,
                     gnd };
    assign _1415 = _1260[22:8];
    assign _1416 = { gnd,
                     _1415 };
    assign _1414 = _1260[38:38];
    assign _1418 = _1414 ? _1417 : _1416;
    assign _1420 = _1418 == _1986;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1410 <= _1931;
        else
            _1410 <= _1407;
    end
    assign _1403 = { _1892,
                     _1402 };
    assign _1355 = { _1353,
                     gnd };
    assign _1352 = _656[50:36];
    assign _1351 = _432[50:36];
    assign _1349 = f_beat == _5915;
    assign _1350 = _648 & _1349;
    assign _1353 = _1350 ? _1352 : _1351;
    assign _1354 = { gnd,
                     _1353 };
    assign _1346 = _656[66:66];
    assign _1345 = _432[66:66];
    assign _1343 = f_beat == _5915;
    assign _1344 = _648 & _1343;
    assign _1347 = _1344 ? _1346 : _1345;
    assign _1356 = _1347 ? _1355 : _1354;
    assign _1357 = { gnd,
                     _1356 };
    assign _1404 = _1357 + _1403;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1407 <= _1931;
        else
            _1407 <= _1404;
    end
    assign _1411 = _534 ? _1410 : _1407;
    assign _1341 = { gnd,
                     _1338 };
    assign _1412 = _1341 < _1411;
    assign _1413 = ~ _1412;
    assign _1421 = _1413 | _1420;
    assign _1446 = _1421 & _1445;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9978 <= _1986;
        else
            _9978 <= _9975;
    end
    assign _9969 = { _1842,
                     _9968 };
    assign _9962 = f_pre_fix & f_tick;
    assign _9963 = { _10243,
                     _9962 };
    assign _9959 = _428 + _10240;
    assign _9955 = _428 == _1822;
    assign _9956 = ~ _9955;
    assign _9957 = f_tick & _9956;
    assign _9960 = _9957 ? _9959 : _428;
    assign _9952 = f_ent_rst[2:2];
    assign _9953 = f_pre_fix & _9952;
    assign _9964 = _9953 ? _9963 : _9960;
    assign _9950 = f_a_rst[2:2];
    assign _9951 = f_act_en & _9950;
    assign _9970 = _9951 ? _9969 : _9964;
    assign _9972 = f_start_ok ? _1986 : _9970;
    assign _427 = _9972;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9975 <= _1986;
        else
            _9975 <= _427;
    end
    assign _9979 = _534 ? _9978 : _9975;
    assign _428 = _9979;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10171 <= _1986;
        else
            _10171 <= _10168;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1804 <= _1835;
        else
            _1804 <= _1801;
    end
    assign _1790 = _1760[0:0];
    assign _1792 = _1790 ? _941 : _1835;
    assign _1787 = _1760[1:1];
    assign _1789 = _1787 ? _911 : _1835;
    assign _1793 = _1789 < _1792;
    assign _1794 = _1793 ? _1792 : _1789;
    assign _1782 = _1760[2:2];
    assign _1784 = _1782 ? _879 : _1835;
    assign _1779 = _1760[3:3];
    assign _1781 = _1779 ? _849 : _1835;
    assign _1785 = _1781 < _1784;
    assign _1786 = _1785 ? _1784 : _1781;
    assign _1795 = _1786 < _1794;
    assign _1796 = _1795 ? _1794 : _1786;
    assign _1772 = _1760[4:4];
    assign _1774 = _1772 ? _815 : _1835;
    assign _1769 = _1760[5:5];
    assign _1771 = _1769 ? _785 : _1835;
    assign _1775 = _1771 < _1774;
    assign _1776 = _1775 ? _1774 : _1771;
    assign _1764 = _1760[6:6];
    assign _1766 = _1764 ? _753 : _1835;
    assign _1759 = _656[35:28];
    assign _1758 = _471[35:28];
    assign _1756 = f_beat == _4756;
    assign _1757 = _648 & _1756;
    assign _1760 = _1757 ? _1759 : _1758;
    assign _1761 = _1760[7:7];
    assign _1763 = _1761 ? _723 : _1835;
    assign _1767 = _1763 < _1766;
    assign _1768 = _1767 ? _1766 : _1763;
    assign _1777 = _1768 < _1776;
    assign _1778 = _1777 ? _1776 : _1768;
    assign _1797 = _1778 < _1796;
    assign _1798 = _1797 ? _1796 : _1778;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1801 <= _1835;
        else
            _1801 <= _1798;
    end
    assign f_adjage3 = _534 ? _1804 : _1801;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1696 <= _1835;
        else
            _1696 <= _1693;
    end
    assign _1607 = _1577[0:0];
    assign _1609 = _1607 ? _941 : _1835;
    assign _1604 = _1577[1:1];
    assign _1606 = _1604 ? _911 : _1835;
    assign _1610 = _1606 < _1609;
    assign _1611 = _1610 ? _1609 : _1606;
    assign _1599 = _1577[2:2];
    assign _1601 = _1599 ? _879 : _1835;
    assign _1596 = _1577[3:3];
    assign _1598 = _1596 ? _849 : _1835;
    assign _1602 = _1598 < _1601;
    assign _1603 = _1602 ? _1601 : _1598;
    assign _1612 = _1603 < _1611;
    assign _1613 = _1612 ? _1611 : _1603;
    assign _1589 = _1577[4:4];
    assign _1591 = _1589 ? _815 : _1835;
    assign _1586 = _1577[5:5];
    assign _1588 = _1586 ? _785 : _1835;
    assign _1592 = _1588 < _1591;
    assign _1593 = _1592 ? _1591 : _1588;
    assign _1581 = _1577[6:6];
    assign _1583 = _1581 ? _753 : _1835;
    assign _1576 = _656[63:56];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _9991 <= _10294;
        else
            _9991 <= _3496;
    end
    assign _9987 = _9983 ? _656 : _430;
    assign _9983 = f_beat == _6098;
    assign _9984 = _9983 ? _656 : _430;
    assign _9985 = f_late ? _9984 : _430;
    assign _9981 = _505 == _2119;
    assign _9986 = _9981 ? _9985 : _430;
    assign _9980 = _505 == _2118;
    assign _9988 = _9980 ? _9987 : _9986;
    assign _429 = _9988;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3496 <= _10294;
        else
            _3496 <= _429;
    end
    assign _9992 = _534 ? _9991 : _3496;
    assign _430 = _9992;
    assign _1575 = _430[63:56];
    assign _1573 = f_beat == _6098;
    assign _1574 = _648 & _1573;
    assign _1577 = _1574 ? _1576 : _1575;
    assign _1578 = _1577[7:7];
    assign _1580 = _1578 ? _723 : _1835;
    assign _1584 = _1580 < _1583;
    assign _1585 = _1584 ? _1583 : _1580;
    assign _1594 = _1585 < _1593;
    assign _1595 = _1594 ? _1593 : _1585;
    assign _1614 = _1595 < _1613;
    assign _1615 = _1614 ? _1613 : _1595;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1693 <= _1835;
        else
            _1693 <= _1615;
    end
    assign f_adjage2 = _534 ? _1696 : _1693;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1483 <= _1835;
        else
            _1483 <= _1480;
    end
    assign _1394 = _1364[0:0];
    assign _1396 = _1394 ? _941 : _1835;
    assign _1391 = _1364[1:1];
    assign _1393 = _1391 ? _911 : _1835;
    assign _1397 = _1393 < _1396;
    assign _1398 = _1397 ? _1396 : _1393;
    assign _1386 = _1364[2:2];
    assign _1388 = _1386 ? _879 : _1835;
    assign _1383 = _1364[3:3];
    assign _1385 = _1383 ? _849 : _1835;
    assign _1389 = _1385 < _1388;
    assign _1390 = _1389 ? _1388 : _1385;
    assign _1399 = _1390 < _1398;
    assign _1400 = _1399 ? _1398 : _1390;
    assign _1376 = _1364[4:4];
    assign _1378 = _1376 ? _815 : _1835;
    assign _1373 = _1364[5:5];
    assign _1375 = _1373 ? _785 : _1835;
    assign _1379 = _1375 < _1378;
    assign _1380 = _1379 ? _1378 : _1375;
    assign _1368 = _1364[6:6];
    assign _1370 = _1368 ? _753 : _1835;
    assign _1363 = _656[35:28];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10004 <= _10294;
        else
            _10004 <= _3500;
    end
    assign _10000 = _9996 ? _656 : _432;
    assign _9996 = f_beat == _5915;
    assign _9997 = _9996 ? _656 : _432;
    assign _9998 = f_late ? _9997 : _432;
    assign _9994 = _505 == _2119;
    assign _9999 = _9994 ? _9998 : _432;
    assign _9993 = _505 == _2118;
    assign _10001 = _9993 ? _10000 : _9999;
    assign _431 = _10001;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3500 <= _10294;
        else
            _3500 <= _431;
    end
    assign _10005 = _534 ? _10004 : _3500;
    assign _432 = _10005;
    assign _1362 = _432[35:28];
    assign _1360 = f_beat == _5915;
    assign _1361 = _648 & _1360;
    assign _1364 = _1361 ? _1363 : _1362;
    assign _1365 = _1364[7:7];
    assign _1367 = _1365 ? _723 : _1835;
    assign _1371 = _1367 < _1370;
    assign _1372 = _1371 ? _1370 : _1367;
    assign _1381 = _1372 < _1380;
    assign _1382 = _1381 ? _1380 : _1372;
    assign _1401 = _1382 < _1400;
    assign _1402 = _1401 ? _1400 : _1382;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1480 <= _1835;
        else
            _1480 <= _1402;
    end
    assign f_adjage1 = _534 ? _1483 : _1480;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1208 <= _1835;
        else
            _1208 <= _1205;
    end
    assign _939 = { _3860,
                    f_tick };
    assign _936 = { _3860,
                    f_tick };
    assign _933 = f_tage0 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10017 <= _1835;
        else
            _10017 <= _10014;
    end
    assign _10009 = f_late ? _940 : _1835;
    assign _10007 = _505 == _2119;
    assign _10010 = _10007 ? _10009 : f_tage0;
    assign _10006 = _505 == _2118;
    assign _10011 = _10006 ? _940 : _10010;
    assign _433 = _10011;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10014 <= _1835;
        else
            _10014 <= _433;
    end
    assign _10018 = _534 ? _10017 : _10014;
    assign f_tage0 = _10018;
    assign _928 = f_tage0 == _4820;
    assign _929 = ~ _928;
    assign _926 = f_changed[0:0];
    assign _930 = _926 & _929;
    assign _931 = _930 & f_tick;
    assign _934 = _931 ? _933 : f_tage0;
    assign _923 = f_changed[0:0];
    assign _924 = ~ _923;
    assign _922 = f_chg_now[0:0];
    assign _925 = _922 & _924;
    assign _937 = _925 ? _936 : _934;
    assign _919 = f_changed[0:0];
    assign _918 = f_chg_now[0:0];
    assign _920 = _918 | _919;
    assign _921 = f_pre_fix & _920;
    assign _940 = _921 ? _939 : _937;
    assign _915 = f_changed_all[0:0];
    assign _916 = _648 & _915;
    assign _941 = _916 ? _940 : _1835;
    assign _913 = _675[0:0];
    assign _942 = _913 ? _941 : _1835;
    assign _909 = { _3860,
                    f_tick };
    assign _906 = { _3860,
                    f_tick };
    assign _903 = f_tage1 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10030 <= _1835;
        else
            _10030 <= _10027;
    end
    assign _10022 = f_late ? _910 : _1835;
    assign _10020 = _505 == _2119;
    assign _10023 = _10020 ? _10022 : f_tage1;
    assign _10019 = _505 == _2118;
    assign _10024 = _10019 ? _910 : _10023;
    assign _435 = _10024;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10027 <= _1835;
        else
            _10027 <= _435;
    end
    assign _10031 = _534 ? _10030 : _10027;
    assign f_tage1 = _10031;
    assign _898 = f_tage1 == _4820;
    assign _899 = ~ _898;
    assign _896 = f_changed[1:1];
    assign _900 = _896 & _899;
    assign _901 = _900 & f_tick;
    assign _904 = _901 ? _903 : f_tage1;
    assign _893 = f_changed[1:1];
    assign _894 = ~ _893;
    assign _892 = f_chg_now[1:1];
    assign _895 = _892 & _894;
    assign _907 = _895 ? _906 : _904;
    assign _889 = f_changed[1:1];
    assign _888 = f_chg_now[1:1];
    assign _890 = _888 | _889;
    assign _891 = f_pre_fix & _890;
    assign _910 = _891 ? _909 : _907;
    assign _885 = f_changed_all[1:1];
    assign _886 = _648 & _885;
    assign _911 = _886 ? _910 : _1835;
    assign _883 = _675[1:1];
    assign _912 = _883 ? _911 : _1835;
    assign _943 = _912 < _942;
    assign _944 = _943 ? _942 : _912;
    assign _877 = { _3860,
                    f_tick };
    assign _874 = { _3860,
                    f_tick };
    assign _871 = f_tage2 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10043 <= _1835;
        else
            _10043 <= _10040;
    end
    assign _10035 = f_late ? _878 : _1835;
    assign _10033 = _505 == _2119;
    assign _10036 = _10033 ? _10035 : f_tage2;
    assign _10032 = _505 == _2118;
    assign _10037 = _10032 ? _878 : _10036;
    assign _437 = _10037;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10040 <= _1835;
        else
            _10040 <= _437;
    end
    assign _10044 = _534 ? _10043 : _10040;
    assign f_tage2 = _10044;
    assign _866 = f_tage2 == _4820;
    assign _867 = ~ _866;
    assign _864 = f_changed[2:2];
    assign _868 = _864 & _867;
    assign _869 = _868 & f_tick;
    assign _872 = _869 ? _871 : f_tage2;
    assign _861 = f_changed[2:2];
    assign _862 = ~ _861;
    assign _860 = f_chg_now[2:2];
    assign _863 = _860 & _862;
    assign _875 = _863 ? _874 : _872;
    assign _857 = f_changed[2:2];
    assign _856 = f_chg_now[2:2];
    assign _858 = _856 | _857;
    assign _859 = f_pre_fix & _858;
    assign _878 = _859 ? _877 : _875;
    assign _853 = f_changed_all[2:2];
    assign _854 = _648 & _853;
    assign _879 = _854 ? _878 : _1835;
    assign _851 = _675[2:2];
    assign _880 = _851 ? _879 : _1835;
    assign _847 = { _3860,
                    f_tick };
    assign _844 = { _3860,
                    f_tick };
    assign _841 = f_tage3 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10056 <= _1835;
        else
            _10056 <= _10053;
    end
    assign _10048 = f_late ? _848 : _1835;
    assign _10046 = _505 == _2119;
    assign _10049 = _10046 ? _10048 : f_tage3;
    assign _10045 = _505 == _2118;
    assign _10050 = _10045 ? _848 : _10049;
    assign _439 = _10050;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10053 <= _1835;
        else
            _10053 <= _439;
    end
    assign _10057 = _534 ? _10056 : _10053;
    assign f_tage3 = _10057;
    assign _836 = f_tage3 == _4820;
    assign _837 = ~ _836;
    assign _834 = f_changed[3:3];
    assign _838 = _834 & _837;
    assign _839 = _838 & f_tick;
    assign _842 = _839 ? _841 : f_tage3;
    assign _831 = f_changed[3:3];
    assign _832 = ~ _831;
    assign _830 = f_chg_now[3:3];
    assign _833 = _830 & _832;
    assign _845 = _833 ? _844 : _842;
    assign _827 = f_changed[3:3];
    assign _826 = f_chg_now[3:3];
    assign _828 = _826 | _827;
    assign _829 = f_pre_fix & _828;
    assign _848 = _829 ? _847 : _845;
    assign _823 = f_changed_all[3:3];
    assign _824 = _648 & _823;
    assign _849 = _824 ? _848 : _1835;
    assign _821 = _675[3:3];
    assign _850 = _821 ? _849 : _1835;
    assign _881 = _850 < _880;
    assign _882 = _881 ? _880 : _850;
    assign _945 = _882 < _944;
    assign _946 = _945 ? _944 : _882;
    assign _813 = { _3860,
                    f_tick };
    assign _810 = { _3860,
                    f_tick };
    assign _807 = f_tage4 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10069 <= _1835;
        else
            _10069 <= _10066;
    end
    assign _10061 = f_late ? _814 : _1835;
    assign _10059 = _505 == _2119;
    assign _10062 = _10059 ? _10061 : f_tage4;
    assign _10058 = _505 == _2118;
    assign _10063 = _10058 ? _814 : _10062;
    assign _441 = _10063;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10066 <= _1835;
        else
            _10066 <= _441;
    end
    assign _10070 = _534 ? _10069 : _10066;
    assign f_tage4 = _10070;
    assign _802 = f_tage4 == _4820;
    assign _803 = ~ _802;
    assign _800 = f_changed[4:4];
    assign _804 = _800 & _803;
    assign _805 = _804 & f_tick;
    assign _808 = _805 ? _807 : f_tage4;
    assign _797 = f_changed[4:4];
    assign _798 = ~ _797;
    assign _796 = f_chg_now[4:4];
    assign _799 = _796 & _798;
    assign _811 = _799 ? _810 : _808;
    assign _793 = f_changed[4:4];
    assign _792 = f_chg_now[4:4];
    assign _794 = _792 | _793;
    assign _795 = f_pre_fix & _794;
    assign _814 = _795 ? _813 : _811;
    assign _789 = f_changed_all[4:4];
    assign _790 = _648 & _789;
    assign _815 = _790 ? _814 : _1835;
    assign _787 = _675[4:4];
    assign _816 = _787 ? _815 : _1835;
    assign _783 = { _3860,
                    f_tick };
    assign _780 = { _3860,
                    f_tick };
    assign _777 = f_tage5 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10082 <= _1835;
        else
            _10082 <= _10079;
    end
    assign _10074 = f_late ? _784 : _1835;
    assign _10072 = _505 == _2119;
    assign _10075 = _10072 ? _10074 : f_tage5;
    assign _10071 = _505 == _2118;
    assign _10076 = _10071 ? _784 : _10075;
    assign _443 = _10076;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10079 <= _1835;
        else
            _10079 <= _443;
    end
    assign _10083 = _534 ? _10082 : _10079;
    assign f_tage5 = _10083;
    assign _772 = f_tage5 == _4820;
    assign _773 = ~ _772;
    assign _770 = f_changed[5:5];
    assign _774 = _770 & _773;
    assign _775 = _774 & f_tick;
    assign _778 = _775 ? _777 : f_tage5;
    assign _767 = f_changed[5:5];
    assign _768 = ~ _767;
    assign _766 = f_chg_now[5:5];
    assign _769 = _766 & _768;
    assign _781 = _769 ? _780 : _778;
    assign _763 = f_changed[5:5];
    assign _762 = f_chg_now[5:5];
    assign _764 = _762 | _763;
    assign _765 = f_pre_fix & _764;
    assign _784 = _765 ? _783 : _781;
    assign _759 = f_changed_all[5:5];
    assign _760 = _648 & _759;
    assign _785 = _760 ? _784 : _1835;
    assign _757 = _675[5:5];
    assign _786 = _757 ? _785 : _1835;
    assign _817 = _786 < _816;
    assign _818 = _817 ? _816 : _786;
    assign _751 = { _3860,
                    f_tick };
    assign _748 = { _3860,
                    f_tick };
    assign _745 = f_tage6 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10095 <= _1835;
        else
            _10095 <= _10092;
    end
    assign _10087 = f_late ? _752 : _1835;
    assign _10085 = _505 == _2119;
    assign _10088 = _10085 ? _10087 : f_tage6;
    assign _10084 = _505 == _2118;
    assign _10089 = _10084 ? _752 : _10088;
    assign _445 = _10089;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10092 <= _1835;
        else
            _10092 <= _445;
    end
    assign _10096 = _534 ? _10095 : _10092;
    assign f_tage6 = _10096;
    assign _740 = f_tage6 == _4820;
    assign _741 = ~ _740;
    assign _738 = f_changed[6:6];
    assign _742 = _738 & _741;
    assign _743 = _742 & f_tick;
    assign _746 = _743 ? _745 : f_tage6;
    assign _735 = f_changed[6:6];
    assign _736 = ~ _735;
    assign _734 = f_chg_now[6:6];
    assign _737 = _734 & _736;
    assign _749 = _737 ? _748 : _746;
    assign _731 = f_changed[6:6];
    assign _730 = f_chg_now[6:6];
    assign _732 = _730 | _731;
    assign _733 = f_pre_fix & _732;
    assign _752 = _733 ? _751 : _749;
    assign _727 = f_changed_all[6:6];
    assign _728 = _648 & _727;
    assign _753 = _728 ? _752 : _1835;
    assign _725 = _675[6:6];
    assign _754 = _725 ? _753 : _1835;
    assign _721 = { _3860,
                    f_tick };
    assign _718 = { _3860,
                    f_tick };
    assign _715 = f_tage7 + _4827;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10108 <= _1835;
        else
            _10108 <= _10105;
    end
    assign _10100 = f_late ? _722 : _1835;
    assign _10098 = _505 == _2119;
    assign _10101 = _10098 ? _10100 : f_tage7;
    assign _10097 = _505 == _2118;
    assign _10102 = _10097 ? _722 : _10101;
    assign _447 = _10102;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10105 <= _1835;
        else
            _10105 <= _447;
    end
    assign _10109 = _534 ? _10108 : _10105;
    assign f_tage7 = _10109;
    assign _701 = f_tage7 == _4820;
    assign _702 = ~ _701;
    assign _699 = f_changed[7:7];
    assign _703 = _699 & _702;
    assign _713 = _703 & f_tick;
    assign _716 = _713 ? _715 : f_tage7;
    assign _696 = f_changed[7:7];
    assign _697 = ~ _696;
    assign _695 = f_chg_now[7:7];
    assign _698 = _695 & _697;
    assign _719 = _698 ? _718 : _716;
    assign _692 = f_changed[7:7];
    assign _691 = f_chg_now[7:7];
    assign _693 = _691 | _692;
    assign _694 = f_pre_fix & _693;
    assign _722 = _694 ? _721 : _719;
    assign _678 = f_changed_all[7:7];
    assign _679 = _648 & _678;
    assign _723 = _679 ? _722 : _1835;
    assign _674 = _656[63:56];
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10121 <= _10294;
        else
            _10121 <= _3504;
    end
    assign _10117 = _10113 ? _656 : _450;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _655 <= _10294;
        else
            _655 <= _488;
    end
    assign _656 = _534 ? _655 : _488;
    assign _10113 = f_beat == _4827;
    assign _10114 = _10113 ? _656 : _450;
    assign _10115 = f_late ? _10114 : _450;
    assign _10111 = _505 == _2119;
    assign _10116 = _10111 ? _10115 : _450;
    assign _10110 = _505 == _2118;
    assign _10118 = _10110 ? _10117 : _10116;
    assign _449 = _10118;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3504 <= _10294;
        else
            _3504 <= _449;
    end
    assign _10122 = _534 ? _10121 : _3504;
    assign _450 = _10122;
    assign _673 = _450[63:56];
    assign _671 = f_beat == _4827;
    assign _648 = f_in_fetch | f_late;
    assign _672 = _648 & _671;
    assign _675 = _672 ? _674 : _673;
    assign _676 = _675[7:7];
    assign _724 = _676 ? _723 : _1835;
    assign _755 = _724 < _754;
    assign _756 = _755 ? _754 : _724;
    assign _819 = _756 < _818;
    assign _820 = _819 ? _818 : _756;
    assign _947 = _820 < _946;
    assign _948 = _947 ? _946 : _820;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1205 <= _1835;
        else
            _1205 <= _948;
    end
    assign f_adjage0 = _534 ? _1208 : _1205;
    always @* begin
        case (f_winner)
        0:
            _9966 = f_adjage0;
        1:
            _9966 = f_adjage1;
        2:
            _9966 = f_adjage2;
        default:
            _9966 = f_adjage3;
        endcase
    end
    assign _9968 = f_entry_now ? _1835 : _9966;
    assign _10162 = { _1842,
                      _9968 };
    assign _10158 = f_pre_fix & f_tick;
    assign _10159 = { _10243,
                      _10158 };
    assign _10155 = _456 + _10240;
    assign _10151 = _456 == _1822;
    assign _10152 = ~ _10151;
    assign _710 = 9'b111111111;
    assign _711 = _452 == _710;
    assign _707 = _452[5:0];
    assign _709 = _707 == _7424;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10132 <= _6983;
        else
            _10132 <= _10129;
    end
    assign _10123 = 9'b000000001;
    assign _10124 = _452 + _10123;
    assign _10126 = f_start_ok ? _6983 : _10124;
    assign _451 = _10126;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10129 <= _6983;
        else
            _10129 <= _451;
    end
    assign _10133 = _534 ? _10132 : _10129;
    assign _452 = _10133;
    assign _704 = _452[2:0];
    assign _706 = _704 == _4820;
    always @* begin
        case (_686)
        0:
            f_tick = vdd;
        1:
            f_tick = _706;
        2:
            f_tick = _709;
        default:
            f_tick = _711;
        endcase
    end
    assign _10153 = f_tick & _10152;
    assign _10156 = _10153 ? _10155 : _456;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10144 <= _1835;
        else
            _10144 <= _10141;
    end
    assign _10135 = _2018 ? _9947 : _1835;
    assign _10136 = f_in_eval ? _10135 : f_ent_rst;
    assign _10138 = f_start_ok ? _4820 : _10136;
    assign _453 = _10138;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10141 <= _1835;
        else
            _10141 <= _453;
    end
    assign _10145 = _534 ? _10144 : _10141;
    assign f_ent_rst = _10145;
    assign _10148 = f_ent_rst[1:1];
    assign _686 = f_rec[54:53];
    assign _688 = _686 == _3860;
    assign _689 = ~ _688;
    assign _684 = f_beat == _5915;
    assign _681 = _582[4:4];
    assign _682 = _681 & f_in_fetch;
    assign _685 = _682 & _684;
    assign f_pre_fix = _685 & _689;
    assign _10149 = f_pre_fix & _10148;
    assign _10160 = _10149 ? _10159 : _10156;
    assign _10146 = f_a_rst[1:1];
    assign _10147 = f_act_en & _10146;
    assign _10163 = _10147 ? _10162 : _10160;
    assign _10165 = f_start_ok ? _1986 : _10163;
    assign _455 = _10165;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10168 <= _1986;
        else
            _10168 <= _455;
    end
    assign _10172 = _534 ? _10171 : _10168;
    assign _456 = _10172;
    assign _1337 = _1260[56:55];
    always @* begin
        case (_1337)
        0:
            _1338 = f_clk0;
        1:
            _1338 = _456;
        2:
            _1338 = _428;
        default:
            _1338 = _428;
        endcase
    end
    assign _1340 = _1338 == _1822;
    assign _1457 = _1340 ? _1456 : _1446;
    assign _624 = { f_in_eval,
                    f_in_eval };
    assign _625 = { _624,
                    _624 };
    assign _626 = { _625,
                    _625 };
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10189 <= _2127;
        else
            _10189 <= _10186;
    end
    assign f_chgmask3 = _1281[7:0];
    assign f_chgmask2 = _1269[7:0];
    assign f_chgmask0 = _603[7:0];
    always @* begin
        case (f_winner)
        0:
            _10179 = f_chgmask0;
        1:
            _10179 = f_chgmask1;
        2:
            _10179 = f_chgmask2;
        default:
            _10179 = f_chgmask3;
        endcase
    end
    assign _10180 = _2018 ? _10179 : _2127;
    assign _10181 = ~ _10180;
    assign f_watch = f_rec[48:41];
    assign _10176 = ~ f_watch;
    assign _10177 = f_changed_all & _10176;
    assign _10182 = _10177 & _10181;
    assign _10173 = _582[0:0];
    assign _10174 = f_in_eval & _10173;
    assign _10183 = _10174 ? _10182 : _2127;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10186 <= _2127;
        else
            _10186 <= _10183;
    end
    assign _10190 = _534 ? _10189 : _10186;
    assign f_kept = _10190;
    assign _627 = f_kept & _626;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _620 <= _2127;
        else
            _620 <= _558;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _558 <= _2127;
        else
            _558 <= f_pins_s;
    end
    assign _621 = _534 ? _620 : _558;
    assign f_chg_now = f_pins_s ^ _621;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10230 <= _2127;
        else
            _10230 <= _10227;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10212 <= _3561;
        else
            _10212 <= _3476;
    end
    assign _10208 = f_slot ? _3918 : _3902;
    assign _10205 = _6635 ? _6633 : _461;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10198 <= _3561;
        else
            _10198 <= _10195;
    end
    assign _10191 = f_slot ? _3923 : _3907;
    assign _10192 = f_start_ok ? _10191 : _459;
    assign _458 = _10192;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10195 <= _3561;
        else
            _10195 <= _458;
    end
    assign _10199 = _534 ? _10198 : _10195;
    assign _459 = _10199;
    assign f_policy = f_rec[50:49];
    assign _10202 = f_policy == _2119;
    assign _10203 = _10202 ? _459 : _461;
    assign _10204 = f_viol_now ? _10203 : _461;
    assign _10206 = _2018 ? _10205 : _10204;
    assign _10200 = _505 == _2119;
    assign _10207 = _10200 ? _10206 : _461;
    assign _10209 = f_start_ok ? _10208 : _10207;
    assign _460 = _10209;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3476 <= _3561;
        else
            _3476 <= _460;
    end
    assign _10213 = _534 ? _10212 : _3476;
    assign _461 = _10213;
    assign _1281 = f_rec[511:412];
    assign _1282 = _1281[99:94];
    assign _2011 = ~ _1282;
    assign _1269 = f_rec[411:312];
    assign _1270 = _1269[99:94];
    assign _1741 = ~ _1270;
    assign _1528 = ~ _1261;
    assign _1315 = ~ _604;
    always @* begin
        case (f_winner)
        0:
            _6633 = _1315;
        1:
            _6633 = _1528;
        2:
            _6633 = _1741;
        default:
            _6633 = _2011;
        endcase
    end
    assign _6634 = _6633 == _461;
    assign _6635 = ~ _6634;
    assign _10219 = _6635 ? _2127 : _10217;
    assign _10217 = f_late ? f_changed_all : _2127;
    assign _10220 = _2018 ? _10219 : _10217;
    assign _10215 = _505 == _2119;
    assign _10221 = _10215 ? _10220 : f_changed;
    assign _10214 = _505 == _2118;
    assign _10222 = _10214 ? f_changed_all : _10221;
    assign _10224 = f_start_ok ? _2127 : _10222;
    assign _462 = _10224;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10227 <= _2127;
        else
            _10227 <= _462;
    end
    assign _10231 = _534 ? _10230 : _10227;
    assign f_changed = _10231;
    assign _623 = f_changed | f_chg_now;
    assign f_changed_all = _623 | _627;
    assign _1331 = f_changed_all & f_chgmask1;
    assign _1333 = _1331 == _2127;
    assign _1334 = ~ _1333;
    assign f_chgmask1 = _1260[7:0];
    assign _1330 = f_chgmask1 == _2127;
    assign _1335 = _1330 | _1334;
    assign _1324 = _1260[46:39];
    assign _1322 = _1260[54:47];
    assign _465 = pins_in;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _552 <= _2127;
        else
            _552 <= _465;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_pins_s <= _2127;
        else
            f_pins_s <= _552;
    end
    assign _1323 = f_pins_s ^ _1322;
    assign _1325 = _1323 & _1324;
    assign _1327 = _1325 == _2127;
    assign _1260 = f_rec[255:156];
    assign _1261 = _1260[99:94];
    assign _1263 = _1261 == _3561;
    assign f_valid1 = ~ _1263;
    assign _1328 = f_valid1 & _1327;
    assign _1336 = _1328 & _1335;
    assign _1458 = _1336 & _1457;
    assign _1468 = _1458 & _1467;
    assign _1513 = _1468 & _1512;
    assign _1514 = f_in_eval & _1513;
    assign _1518 = _1514 & _1517;
    assign _1519 = _1518 & _1305;
    assign f_fire1 = _1519 & _1533;
    assign _1752 = f_fire1 ? _2118 : _1750;
    assign f_winner = f_fire0 ? _3860 : _1752;
    always @* begin
        case (f_winner)
        0:
            _9947 = _9943;
        1:
            _9947 = _9944;
        2:
            _9947 = _9945;
        default:
            _9947 = _9946;
        endcase
    end
    assign f_a_rst = f_entry_now ? _9948 : _9947;
    assign _10232 = f_a_rst[0:0];
    assign _3971 = f_beat == _5915;
    assign f_in_fetch = _505 == _2118;
    assign f_entry_now = f_in_fetch & _3971;
    assign f_act_en = f_entry_now | _2018;
    assign _10233 = f_act_en & _10232;
    assign _10249 = _10233 ? _10248 : _10246;
    assign _10251 = f_start_ok ? _1986 : _10249;
    assign _466 = _10251;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10254 <= _1986;
        else
            _10254 <= _466;
    end
    assign _10258 = _534 ? _10257 : _10254;
    assign f_clk0 = _10258;
    always @* begin
        case (_3518)
        0:
            _3524 = f_clk0;
        1:
            _3524 = _456;
        2:
            _3524 = _428;
        default:
            _3524 = _428;
        endcase
    end
    assign _3523 = f_rec[40:25];
    assign _3525 = _3523 < _3524;
    assign _3518 = f_rec[24:23];
    assign _3520 = _3518 == _3878;
    assign _3521 = ~ _3520;
    assign _3516 = ~ _2018;
    assign _3514 = ~ f_late;
    assign _3515 = f_in_eval & _3514;
    assign _3517 = _3515 & _3516;
    assign _3522 = _3517 & _3521;
    assign _3526 = _3522 & _3525;
    assign _3528 = _3526 & _3527;
    assign _3555 = _3528 | f_unexp_now;
    assign f_viol_now = _3555 | f_amb_now;
    assign _10267 = f_viol_now ? _10266 : _10263;
    assign _10270 = _2018 ? _10269 : _10267;
    assign _10260 = _505 == _2119;
    assign _10271 = _10260 ? _10270 : f_beat;
    assign _10259 = _505 == _2118;
    assign _10274 = _10259 ? _10273 : _10271;
    assign _10276 = f_start_ok ? _1835 : _10274;
    assign _468 = _10276;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10279 <= _1835;
        else
            _10279 <= _468;
    end
    assign _10283 = _534 ? _10282 : _10279;
    assign f_beat = _10283;
    assign _646 = f_beat < _6094;
    assign _643 = f_rec[55:55];
    assign _644 = f_in_eval & _643;
    assign f_late = _644 & _646;
    assign _10289 = f_late ? _10288 : _471;
    assign _10285 = _505 == _2119;
    assign _10290 = _10285 ? _10289 : _471;
    assign _10284 = _505 == _2118;
    assign _10292 = _10284 ? _10291 : _10290;
    assign _470 = _10292;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3492 <= _10294;
        else
            _3492 <= _470;
    end
    assign _10296 = _534 ? _10295 : _3492;
    assign _471 = _10296;
    assign f_rec = { _471,
                     _430,
                     _432,
                     _450 };
    assign _603 = f_rec[155:56];
    assign _604 = _603[99:94];
    assign _606 = _604 == _3561;
    assign f_valid0 = ~ _606;
    assign _614 = f_valid0 & _613;
    assign _634 = _614 & _633;
    assign _1004 = _634 & _1003;
    assign _1187 = _1004 & _1186;
    assign _1246 = _1187 & _1245;
    assign _1247 = f_in_eval & _1246;
    assign _1253 = _1247 & _1252;
    assign _1306 = _1253 & _1305;
    assign f_fire0 = _1306 & _1320;
    assign _1855 = f_fire0 | f_fire1;
    assign _1856 = _1855 | f_fire2;
    assign _2018 = _1856 | f_fire3;
    assign _10297 = ~ _2018;
    assign f_in_eval = _505 == _2119;
    assign _10298 = f_in_eval & _10297;
    assign _10299 = _10298 & f_viol_now;
    assign _10306 = _10299 & _10305;
    assign _472 = _10306;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3965 <= _1827;
        else
            _3965 <= _472;
    end
    assign _3966 = _534 & _3965;
    assign _3968 = _3966 & _3967;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3960 <= _1827;
        else
            _3960 <= _3957;
    end
    assign _3961 = _534 & _3960;
    assign _10309 = _2102[1:1];
    assign _10308 = _5757 == _4745;
    assign _10310 = _10308 ? _10309 : _1827;
    assign _10311 = _5755 ? _10310 : _1827;
    assign _473 = _10311;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3957 <= _1827;
        else
            _3957 <= _473;
    end
    assign _3962 = _3957 | _3961;
    assign f_stop_me = _3962 | _3968;
    assign _10647 = f_stop_me ? _3860 : _10645;
    assign _3949 = _3948 & _534;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3952 <= _1827;
        else
            _3952 <= _3949;
    end
    assign _3953 = f_slot & _3952;
    assign _3943 = _3942 & f_slot;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3946 <= _1827;
        else
            _3946 <= _3943;
    end
    assign _10313 = _5757 == _5903;
    assign _10314 = _10313 ? _2102 : _2021;
    assign _10315 = _5755 ? _10314 : _2021;
    assign _474 = _10315;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2021 <= _2127;
        else
            _2021 <= _474;
    end
    assign _2022 = _2021[2:2];
    assign _10325 = 8'b11111101;
    assign _10326 = _2102 & _10325;
    assign _10321 = _2185[3:0];
    assign _10323 = _10321 == _6287;
    assign _10318 = _2185[4:4];
    assign _10319 = ~ _10318;
    assign _10316 = _2185[5:5];
    assign _10317 = _4735 & _10316;
    assign _10320 = _10317 & _10319;
    assign _10324 = _10320 & _10323;
    assign _10327 = _10324 ? _10326 : _582;
    assign _475 = _10327;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _582 <= _2127;
        else
            _582 <= _475;
    end
    assign _3939 = _582[5:5];
    assign _3940 = _3939 & _2022;
    assign _3941 = ~ _3940;
    assign _3931 = { gnd,
                     _2040 };
    assign _3930 = { gnd,
                     _2032 };
    assign _3932 = _3930 + _3931;
    assign _3933 = _2283 < _3932;
    assign _3934 = ~ _3933;
    assign _10328 = _6028 & _542;
    assign _10336 = _10328 ? _10335 : _2032;
    assign _476 = _10336;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2032 <= _2114;
        else
            _2032 <= _476;
    end
    assign _3927 = _2032 < _2037;
    assign _3928 = ~ _3927;
    assign _10340 = _2102[5:0];
    assign _10337 = 16'b0000000001010100;
    assign _10338 = _2185 == _10337;
    assign _10339 = _4731 & _10338;
    assign _10341 = _10339 ? _10340 : _3923;
    assign _477 = _10341;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3923 <= _3561;
        else
            _3923 <= _477;
    end
    assign _3924 = { gnd,
                     _3923 };
    assign _3925 = _3924 < _2040;
    assign _2038 = 7'b1000000;
    assign _10346 = _2038 < _10335;
    assign _10344 = _10335 == _2114;
    assign _10347 = _10344 | _10346;
    assign _10349 = _10347 ? _2038 : _10335;
    assign _10342 = _6032 & _542;
    assign _10350 = _10342 ? _10349 : _2040;
    assign _478 = _10350;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2040 <= _2038;
        else
            _2040 <= _478;
    end
    assign _10354 = _2102[5:0];
    assign _10351 = 16'b0000000001010011;
    assign _10352 = _2185 == _10351;
    assign _10353 = _4731 & _10352;
    assign _10355 = _10353 ? _10354 : _3918;
    assign _479 = _10355;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3918 <= _3561;
        else
            _3918 <= _479;
    end
    assign _3919 = { gnd,
                     _3918 };
    assign _3920 = _3919 < _2040;
    assign _3926 = _3920 & _3925;
    assign _3929 = _3926 & _3928;
    assign _3935 = _3929 & _3934;
    assign _3915 = ~ _534;
    assign _3936 = _3915 | _3935;
    assign _3911 = { gnd,
                     _2037 };
    assign _3912 = _2283 < _3911;
    assign _3913 = ~ _3912;
    assign _10358 = _2102[5:0];
    assign _10356 = 4'b0011;
    assign _10357 = _5757 == _10356;
    assign _10359 = _10357 ? _10358 : _3907;
    assign _10360 = _5755 ? _10359 : _3907;
    assign _480 = _10360;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3907 <= _3561;
        else
            _3907 <= _480;
    end
    assign _3908 = { gnd,
                     _3907 };
    assign _3909 = _3908 < _2037;
    assign _10365 = _2038 < _10335;
    assign _10333 = _10331[6:0];
    assign _10332 = _10331[7:7];
    assign _10335 = _10332 ? _2114 : _10333;
    assign _10363 = _10335 == _2114;
    assign _10366 = _10363 | _10365;
    assign _10368 = _10366 ? _2038 : _10335;
    assign _10361 = _6024 & _542;
    assign _10369 = _10361 ? _10368 : _2037;
    assign _481 = _10369;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2037 <= _2038;
        else
            _2037 <= _481;
    end
    assign _10371 = _2102[5:0];
    assign _10370 = _5757 == _5898;
    assign _10372 = _10370 ? _10371 : _3902;
    assign _10373 = _5755 ? _10372 : _3902;
    assign _482 = _10373;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3902 <= _3561;
        else
            _3902 <= _482;
    end
    assign gnd = 1'b0;
    assign _3903 = { gnd,
                     _3902 };
    assign _3904 = _3903 < _2037;
    assign _3910 = _3904 & _3909;
    assign _3914 = _3910 & _3913;
    assign _3937 = _3914 & _3936;
    assign _10380 = _10379 ? _2102 : _10376;
    assign _10381 = _5896 ? _10380 : _10376;
    assign _483 = _10381;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10376 <= _2127;
        else
            _10376 <= _483;
    end
    assign _10388 = _10387 ? _2102 : _10384;
    assign _10389 = _5896 ? _10388 : _10384;
    assign _484 = _10389;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10384 <= _2127;
        else
            _10384 <= _484;
    end
    assign _10396 = _10395 ? _2102 : _10392;
    assign _10397 = _5896 ? _10396 : _10392;
    assign _485 = _10397;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10392 <= _2127;
        else
            _10392 <= _485;
    end
    assign _10404 = _10403 ? _2102 : _10400;
    assign _10405 = _5896 ? _10404 : _10400;
    assign _486 = _10405;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10400 <= _2127;
        else
            _10400 <= _486;
    end
    assign _10610 = { _10400,
                      _10392,
                      _10384,
                      _10376 };
    assign _10608 = 32'b11111111111111111111111111111111;
    assign _10520 = 32'b11101101101110001000001100100000;
    assign _10518 = _10512[31:1];
    assign _10519 = { _1827,
                      _10518 };
    assign _10521 = _10519 ^ _10520;
    assign _10515 = _10512[31:1];
    assign _10516 = { _1827,
                      _10515 };
    assign _10508 = _10502[31:1];
    assign _10509 = { _1827,
                      _10508 };
    assign _10511 = _10509 ^ _10520;
    assign _10505 = _10502[31:1];
    assign _10506 = { _1827,
                      _10505 };
    assign _10498 = _10492[31:1];
    assign _10499 = { _1827,
                      _10498 };
    assign _10501 = _10499 ^ _10520;
    assign _10495 = _10492[31:1];
    assign _10496 = { _1827,
                      _10495 };
    assign _10488 = _10482[31:1];
    assign _10489 = { _1827,
                      _10488 };
    assign _10491 = _10489 ^ _10520;
    assign _10485 = _10482[31:1];
    assign _10486 = { _1827,
                      _10485 };
    assign _10478 = _10472[31:1];
    assign _10479 = { _1827,
                      _10478 };
    assign _10481 = _10479 ^ _10520;
    assign _10475 = _10472[31:1];
    assign _10476 = { _1827,
                      _10475 };
    assign _10468 = _10462[31:1];
    assign _10469 = { _1827,
                      _10468 };
    assign _10471 = _10469 ^ _10520;
    assign _10465 = _10462[31:1];
    assign _10466 = { _1827,
                      _10465 };
    assign _10458 = _10452[31:1];
    assign _10459 = { _1827,
                      _10458 };
    assign _10461 = _10459 ^ _10520;
    assign _10455 = _10452[31:1];
    assign _10456 = { _1827,
                      _10455 };
    assign _10448 = _10442[31:1];
    assign _10449 = { _1827,
                      _10448 };
    assign _10451 = _10449 ^ _10520;
    assign _10445 = _10442[31:1];
    assign _10446 = { _1827,
                      _10445 };
    assign _10439 = _488[127:120];
    assign _10438 = _488[119:112];
    assign _10437 = _488[111:104];
    assign _10436 = _488[103:96];
    assign _10435 = _488[95:88];
    assign _10434 = _488[87:80];
    assign _10433 = _488[79:72];
    assign _10432 = _488[71:64];
    assign _10431 = _488[63:56];
    assign _10430 = _488[55:48];
    assign _10429 = _488[47:40];
    assign _10428 = _488[39:32];
    assign _10427 = _488[31:24];
    assign _10426 = _488[23:16];
    assign _10425 = _488[15:8];
    assign _488 = ram_rec_rdata;
    assign _10424 = _488[7:0];
    assign _10421 = f_sw_cnt[3:0];
    assign _10423 = _10421 - _5903;
    always @* begin
        case (_10423)
        0:
            _10440 = _10424;
        1:
            _10440 = _10425;
        2:
            _10440 = _10426;
        3:
            _10440 = _10427;
        4:
            _10440 = _10428;
        5:
            _10440 = _10429;
        6:
            _10440 = _10430;
        7:
            _10440 = _10431;
        8:
            _10440 = _10432;
        9:
            _10440 = _10433;
        10:
            _10440 = _10434;
        11:
            _10440 = _10435;
        12:
            _10440 = _10436;
        13:
            _10440 = _10437;
        14:
            _10440 = _10438;
        default:
            _10440 = _10439;
        endcase
    end
    assign _10441 = { _587,
                      _10440 };
    assign _10418 = f_sw_cnt == _1842;
    assign _10419 = ~ _10418;
    assign _10523 = _10419 ? _10522 : _10416;
    assign _10416 = _10411 ? _10608 : _10414;
    assign _10524 = f_sweeping ? _10523 : _10416;
    assign _489 = _10524;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10414 <= _10608;
        else
            _10414 <= _489;
    end
    assign _10442 = _10414 ^ _10441;
    assign _10443 = _10442[0:0];
    assign _10452 = _10443 ? _10451 : _10446;
    assign _10453 = _10452[0:0];
    assign _10462 = _10453 ? _10461 : _10456;
    assign _10463 = _10462[0:0];
    assign _10472 = _10463 ? _10471 : _10466;
    assign _10473 = _10472[0:0];
    assign _10482 = _10473 ? _10481 : _10476;
    assign _10483 = _10482[0:0];
    assign _10492 = _10483 ? _10491 : _10486;
    assign _10493 = _10492[0:0];
    assign _10502 = _10493 ? _10501 : _10496;
    assign _10503 = _10502[0:0];
    assign _10512 = _10503 ? _10511 : _10506;
    assign _10513 = _10512[0:0];
    assign _10522 = _10513 ? _10521 : _10516;
    assign _10609 = _10522 ^ _10608;
    assign f_sw_match = _10609 == _10610;
    assign _10612 = f_sw_last ? f_sw_match : _10607;
    assign _10614 = _10595 ? _1827 : _10612;
    assign _2207 = ~ f_sweeping;
    assign _2206 = _2205 & _542;
    assign f_store_we = _2206 & _2207;
    assign _10602 = f_store_we | _10592;
    assign _10603 = _10602 | f_spec_we;
    assign _10605 = _10603 ? _1827 : f_image_valid;
    assign _10607 = _10411 ? _1827 : _10605;
    assign _2281 = 8'b10000000;
    assign _10546 = _2281 < _10331;
    assign _10537 = _10536 ? _2102 : _10331;
    assign _10538 = _5896 ? _10537 : _10331;
    assign _10539 = _10533 ? _2102 : _10538;
    assign _10540 = _10530 ? _2102 : _10539;
    assign _10541 = _10527 ? _2102 : _10540;
    assign _490 = _10541;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10331 <= _2127;
        else
            _10331 <= _490;
    end
    assign _10544 = _10331 == _2127;
    assign _10547 = _10544 | _10546;
    assign _10549 = _10547 ? _2281 : _10331;
    assign _10542 = _6020 & _542;
    assign _10550 = _10542 ? _10549 : _2283;
    assign _491 = _10550;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2283 <= _2281;
        else
            _2283 <= _491;
    end
    assign _2285 = { _2283,
                     _3646 };
    assign _10553 = 13'b0000000000001;
    assign _10554 = f_sw_cnt + _10553;
    assign _10552 = _10411 ? _1842 : f_sw_cnt;
    assign _10555 = f_sweeping ? _10554 : _10552;
    assign _492 = _10555;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_sw_cnt <= _1842;
        else
            f_sw_cnt <= _492;
    end
    assign f_sw_last = f_sw_cnt == _2285;
    assign _10598 = f_sw_last ? _1827 : _10588;
    assign _10525 = 16'b0000000001000010;
    assign _10526 = _2185 == _10525;
    assign _10527 = _4731 & _10526;
    assign _10558 = _10527 ? _4792 : _1827;
    assign _493 = _10558;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6032 <= _1827;
        else
            _6032 <= _493;
    end
    assign _10528 = 16'b0000000001000001;
    assign _10529 = _2185 == _10528;
    assign _10530 = _4731 & _10529;
    assign _10561 = _10530 ? _4792 : _1827;
    assign _494 = _10561;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6028 <= _1827;
        else
            _6028 <= _494;
    end
    assign _10531 = 16'b0000000001000000;
    assign _10532 = _2185 == _10531;
    assign _10533 = _4731 & _10532;
    assign _10564 = _10533 ? _4792 : _1827;
    assign _495 = _10564;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6024 <= _1827;
        else
            _6024 <= _495;
    end
    assign _8165 = _6024 | _6028;
    assign _8166 = _8165 | _6032;
    assign _8167 = _8166 & _542;
    assign _10534 = _2185[3:0];
    assign _10536 = _10534 == _6187;
    assign _10567 = _10536 ? _4792 : _1827;
    assign _10568 = _5896 ? _10567 : _1827;
    assign _496 = _10568;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _6020 <= _1827;
        else
            _6020 <= _496;
    end
    assign _8164 = _6020 & _542;
    assign f_spec_we = _8164 | _8167;
    assign _10377 = _2185[3:0];
    assign _10379 = _10377 == _2395;
    assign _10571 = _10379 ? _4792 : _1827;
    assign _10385 = _2185[3:0];
    assign _10387 = _10385 == _2392;
    assign _10573 = _10387 ? _4792 : _10571;
    assign _10393 = _2185[3:0];
    assign _10395 = _10393 == _2389;
    assign _10575 = _10395 ? _4792 : _10573;
    assign _10401 = _2185[3:0];
    assign _10403 = _10401 == _2386;
    assign _10577 = _10403 ? _4792 : _10575;
    assign _5895 = _2185[4:4];
    assign _5892 = _2185[5:5];
    assign _5893 = ~ _5892;
    assign _5894 = _4735 & _5893;
    assign _5896 = _5894 & _5895;
    assign _10578 = _5896 ? _10577 : _1827;
    assign _497 = _10578;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10592 <= _1827;
        else
            _10592 <= _497;
    end
    assign _2473 = _2086 == _4827;
    assign _2474 = _2085 & _2473;
    assign _10581 = _2474 ? _4792 : _1827;
    assign _498 = _10581;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2205 <= _1827;
        else
            _2205 <= _498;
    end
    assign _10589 = _3895 | _2205;
    assign _10593 = _10589 | _10592;
    assign _10594 = _10593 | f_spec_we;
    assign _10595 = f_sweeping & _10594;
    assign _10600 = _10595 ? _1827 : _10598;
    assign _10410 = ~ f_sweeping;
    assign _10584 = _2102[4:4];
    assign _10583 = _5757 == _4745;
    assign _10585 = _10583 ? _10584 : _1827;
    assign _10586 = _5755 ? _10585 : _1827;
    assign _499 = _10586;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10408 <= _1827;
        else
            _10408 <= _499;
    end
    assign _10409 = _10408 & _542;
    assign _10411 = _10409 & _10410;
    assign _10588 = _10411 ? _4792 : f_sweeping;
    assign _10601 = f_sweeping ? _10600 : _10588;
    assign _500 = _10601;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_sweeping <= _1827;
        else
            f_sweeping <= _500;
    end
    assign _10615 = f_sweeping ? _10614 : _10607;
    assign _501 = _10615;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            f_image_valid <= _1827;
        else
            f_image_valid <= _501;
    end
    assign _10618 = _2102[0:0];
    assign _5757 = _2185[3:0];
    assign _10617 = _5757 == _4745;
    assign _10619 = _10617 ? _10618 : _1827;
    assign _5753 = _2185[4:4];
    assign _5754 = ~ _5753;
    assign _5750 = _2185[5:5];
    assign _5751 = ~ _5750;
    assign _4735 = _4731 & _4734;
    assign _5752 = _4735 & _5751;
    assign _5755 = _5752 & _5754;
    assign _10620 = _5755 ? _10619 : _1827;
    assign _502 = _10620;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _3895 <= _1827;
        else
            _3895 <= _502;
    end
    assign _3899 = _3895 & f_image_valid;
    assign _3938 = _3899 & _3937;
    assign _3942 = _3938 & _3941;
    assign _3947 = _3942 | _3946;
    assign _10621 = ~ _1024;
    assign _10622 = _534 & _10621;
    assign _503 = _10622;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _1024 <= _1827;
        else
            _1024 <= _503;
    end
    assign f_slot = _534 & _1024;
    assign _3892 = ~ f_slot;
    assign _3948 = _3892 & _3947;
    assign f_start_ok = _3948 | _3953;
    assign _10649 = f_start_ok ? _2118 : _10647;
    assign _504 = _10649;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _538 <= _3860;
        else
            _538 <= _504;
    end
    assign _534 = _533[6:6];
    assign _10653 = _534 ? _10652 : _538;
    assign _505 = _10653;
    assign _530 = _505 == _3860;
    assign _542 = _530 & _541;
    assign _10654 = ~ _542;
    assign _506 = _10654;
    assign _10658 = ~ _506;
    assign _10656 = _2185 == _6139;
    assign _4730 = _2086 == _1835;
    assign _2084 = ~ _2083;
    assign _2079 = _2073 & _2078;
    assign _2085 = _2079 & _2084;
    assign _4731 = _2085 & _4730;
    assign _10657 = _4731 & _10656;
    assign _10659 = _10657 & _10658;
    assign _10663 = _10659 ? _10662 : _533;
    assign _507 = _10663;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _533 <= _2114;
        else
            _533 <= _507;
    end
    assign _10736 = _533[6:4];
    assign _10739 = { _10736,
                      _1827,
                      _10738 };
    assign _10735 = _2185[2:0];
    always @* begin
        case (_10735)
        0:
            _10754 = _10739;
        1:
            _10754 = _3324;
        2:
            _10754 = _10741;
        3:
            _10754 = _10743;
        4:
            _10754 = _10745;
        5:
            _10754 = _10747;
        6:
            _10754 = _10749;
        default:
            _10754 = _10753;
        endcase
    end
    assign _10732 = 13'b0000000001010;
    assign _10731 = _2185[15:3];
    assign _10733 = _10731 == _10732;
    assign _10755 = _10733 ? _10754 : _2127;
    assign _10729 = 16'b0000000001001010;
    assign _10730 = _2185 == _10729;
    assign _10758 = _10730 ? _10757 : _10755;
    assign _10728 = _2185 == _6153;
    assign _10763 = _10728 ? _10762 : _10758;
    assign _10726 = _2185 == _6151;
    assign _10764 = _10726 ? _2376 : _10763;
    assign _10723 = 14'b00000000010000;
    assign _10722 = _2185[15:2];
    assign _10724 = _10722 == _10723;
    assign _10771 = _10724 ? _10770 : _10764;
    assign _10682 = _2185[15:3];
    assign _10684 = { _10682,
                      _1835 };
    assign _10681 = _2185 + _10240;
    assign _10676 = _2185[2:0];
    assign _10678 = _10676 == _6094;
    assign _10675 = _2086 == _6098;
    assign _10679 = _10675 & _10678;
    assign _10685 = _10679 ? _10684 : _10681;
    assign _10671 = _2185[15:8];
    assign _10672 = { _10671,
                      _2102 };
    assign _10668 = _2185[7:0];
    assign _10669 = { _2102,
                      _10668 };
    assign _10667 = _2076 == _2118;
    assign _10670 = _10667 ? _10669 : _2185;
    assign _10665 = _2076 == _2119;
    assign _10673 = _10665 ? _10672 : _10670;
    assign _10686 = _2078 ? _10685 : _10673;
    assign _10687 = _2073 ? _10686 : _2185;
    assign _508 = _10687;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2185 <= _1986;
        else
            _2185 <= _508;
    end
    assign _4732 = _2185[15:6];
    assign _4734 = _4732 == _1839;
    assign _10860 = _4734 ? _10859 : _10771;
    assign _2086 = _2082[2:0];
    always @* begin
        case (_2086)
        0:
            _10884 = _10860;
        1:
            _10884 = _2127;
        2:
            _10884 = _10867;
        3:
            _10884 = _10877;
        4:
            _10884 = _2127;
        5:
            _10884 = _10880;
        6:
            _10884 = _2127;
        default:
            _10884 = _10883;
        endcase
    end
    assign _510 = mosi;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2098 <= _1827;
        else
            _2098 <= _510;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2101 <= _1827;
        else
            _2101 <= _2098;
    end
    assign _10688 = _2102[6:0];
    assign _10689 = _2067 ? _10688 : _2095;
    assign _511 = _10689;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2095 <= _2114;
        else
            _2095 <= _511;
    end
    assign _2102 = { _2095,
                     _2101 };
    assign _10695 = _2076 == _3860;
    assign _10696 = _10695 ? _2102 : _2082;
    assign _10697 = _2073 ? _10696 : _2082;
    assign _10699 = _10693 ? _2127 : _10697;
    assign _512 = _10699;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2082 <= _2127;
        else
            _2082 <= _512;
    end
    assign _2083 = _2082[7:7];
    assign _10704 = _2076 + _2118;
    assign _10701 = _2076 == _3878;
    assign _10702 = ~ _10701;
    assign _10705 = _10702 ? _10704 : _2076;
    assign _2072 = _2070 == _4820;
    assign _2073 = _2067 & _2072;
    assign _10706 = _2073 ? _10705 : _2076;
    assign _10708 = _10693 ? _3860 : _10706;
    assign _513 = _10708;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2076 <= _3860;
        else
            _2076 <= _513;
    end
    assign _2078 = _2076 == _3878;
    assign _10720 = _2078 & _2083;
    assign _10885 = _10720 ? _10884 : _2127;
    assign _10717 = _10716[6:0];
    assign _10719 = { _10717,
                      _1827 };
    assign _10710 = _2070 + _4827;
    assign _2066 = ~ _2065;
    assign _2062 = _2055 & _2061;
    assign _2067 = _2062 & _2066;
    assign _10711 = _2067 ? _10710 : _2070;
    assign _10713 = _10693 ? _1835 : _10711;
    assign _514 = _10713;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2070 <= _1835;
        else
            _2070 <= _514;
    end
    assign _6004 = _2070 == _1835;
    assign _10886 = _6004 ? _10885 : _10719;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2065 <= _1827;
        else
            _2065 <= _2061;
    end
    assign _516 = sck;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2058 <= _1827;
        else
            _2058 <= _516;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2061 <= _1827;
        else
            _2061 <= _2058;
    end
    assign _5997 = ~ _2061;
    assign _5998 = _2055 & _5997;
    assign _5999 = _5998 & _2065;
    assign _10887 = _5999 ? _10886 : _10716;
    assign _10692 = ~ _2054;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10691 <= vdd;
        else
            _10691 <= _2054;
    end
    assign _10693 = _10691 & _10692;
    assign _10891 = _10693 ? _10890 : _10887;
    assign _517 = _10891;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _10716 <= _2127;
        else
            _10716 <= _517;
    end
    assign _10892 = _10716[7:7];
    assign vdd = 1'b1;
    assign _519 = clear;
    assign _521 = clock;
    assign _523 = cs_n;
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2052 <= vdd;
        else
            _2052 <= _523;
    end
    always @(posedge _521 or posedge _519) begin
        if (_519)
            _2054 <= vdd;
        else
            _2054 <= _2052;
    end
    assign _2055 = ~ _2054;
    assign _10893 = _2055 & _10892;
    assign tr_gap = f_tr_gap;
    assign miso = _10893;
    assign irq = _3590;
    assign viol = _3559;
    assign entry = _3554;
    assign dbg = _3551;
    assign pins_out = _3472;
    assign pins_oe = _3470;
    assign ram_rec_addr = _3321;
    assign ram_rec_re = _3306;
    assign ram_rec_we = _3296;
    assign ram_rec_wdata = _3278;
    assign ram_rec_bm = _2471;
    assign ram_cov_addr = _2202;
    assign ram_cov_re = _2176;
    assign ram_cov_we = _2171;
    assign ram_cov_wdata = _2152;

endmodule
