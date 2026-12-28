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

    wire [23:0] _604;
    wire [23:0] _607;
    wire [23:0] _608;
    wire [23:0] _1;
    reg [23:0] _605;
    wire [31:0] _2181;
    wire [11:0] _2175;
    wire _2172;
    wire _2173;
    wire [11:0] _2174;
    wire _2176;
    wire [11:0] _2177;
    wire [11:0] _2178;
    wire [11:0] _2164;
    wire [11:0] _1874;
    wire [11:0] _1871;
    wire [12:0] _1868;
    wire [8:0] _1865;
    wire [12:0] _1866;
    wire [12:0] _1867;
    wire [3:0] _1861;
    wire [3:0] _1833;
    wire [3:0] _1834;
    wire [3:0] _2;
    reg [3:0] _1862;
    wire [12:0] _1863;
    wire [12:0] _1846;
    wire [12:0] _1844;
    wire [12:0] _1843;
    wire [15:0] _1835;
    wire _1842;
    wire [12:0] _1845;
    wire [12:0] _1847;
    wire [12:0] _3;
    reg [12:0] _1858;
    wire _1864;
    wire [12:0] _1869;
    wire [12:0] _1855;
    wire _1870;
    wire [11:0] _1873;
    wire _1853;
    wire _1850;
    wire [15:0] _1848;
    wire _1849;
    wire _1851;
    wire _4;
    reg _1854;
    wire [11:0] _1875;
    wire [11:0] _5;
    reg [11:0] _2165;
    wire [11:0] _1878;
    wire [15:0] _1876;
    wire _1877;
    wire [11:0] _1880;
    wire [11:0] _6;
    reg [11:0] _2162;
    wire _2166;
    wire _2167;
    wire [11:0] _2168;
    wire [11:0] _2159;
    wire _2169;
    wire [11:0] _2170;
    wire [7:0] _2157;
    wire _2158;
    wire [11:0] _2171;
    wire [7:0] _2155;
    wire [7:0] _2154;
    wire [1:0] _2149;
    wire [1:0] _2148;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2150;
    wire [6:0] _2144;
    wire [8:0] _2151;
    wire [7:0] _2142;
    wire [8:0] _2143;
    wire [8:0] _2152;
    wire _2153;
    wire [7:0] _2156;
    wire [31:0] _2179;
    wire [31:0] _2121;
    wire [23:0] _2133;
    wire [31:0] _2134;
    wire [31:0] _2135;
    wire [31:0] _8;
    reg [31:0] _2122;
    wire [31:0] _2180;
    wire [31:0] _2182;
    wire _2200;
    wire _2201;
    wire _2205;
    wire _2198;
    wire _2193;
    wire _2191;
    wire _2189;
    wire _2187;
    wire _2186;
    wire _2188;
    wire _2190;
    wire _2192;
    wire _2194;
    wire f_host_cov_we;
    wire _2203;
    wire _2202;
    wire _2204;
    wire _2206;
    wire [7:0] _12;
    reg [7:0] _2231;
    wire [7:0] _13;
    reg [7:0] f_s2_addr;
    wire [7:0] _2219;
    wire [7:0] _2220;
    wire [7:0] _2221;
    wire [7:0] _14;
    reg [7:0] _2212;
    wire [7:0] _2222;
    wire [7:0] _2223;
    wire [7:0] _2224;
    wire [7:0] _2228;
    wire [7:0] _2232;
    wire _2500;
    wire _2499;
    wire _2498;
    wire _2497;
    wire _2496;
    wire _2495;
    wire _2494;
    wire _2492;
    wire _2493;
    wire _2490;
    wire _2491;
    wire _2488;
    wire _2489;
    wire _2486;
    wire _2487;
    wire _2483;
    wire _2484;
    wire _2485;
    wire _2480;
    wire _2481;
    wire _2482;
    wire _2476;
    wire _2477;
    wire _2478;
    wire _2479;
    wire _2472;
    wire _2473;
    wire _2474;
    wire _2475;
    wire _2468;
    wire _2467;
    wire _2469;
    wire _2466;
    wire _2470;
    wire [3:0] _2463;
    wire [3:0] _2459;
    wire [3:0] _2464;
    wire _2465;
    wire _2471;
    wire [15:0] _2501;
    wire [7:0] _2508;
    wire [7:0] _17;
    reg [7:0] _2507;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2871;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3228;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3271;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _3278;
    wire [7:0] _23;
    reg [7:0] _3277;
    wire [7:0] _3300;
    wire [7:0] _24;
    reg [7:0] _3299;
    wire [7:0] _3301;
    wire [7:0] _3302;
    wire [7:0] _3303;
    wire [7:0] _3304;
    wire [15:0] _3305;
    wire [31:0] _3306;
    wire [63:0] _3307;
    wire [127:0] _3308;
    wire _3326;
    wire _3324;
    wire _3310;
    wire _3309;
    wire _3311;
    wire _3312;
    wire _3325;
    wire _3334;
    wire _3328;
    wire _3332;
    wire _3333;
    wire _3335;
    wire _3327;
    wire _3336;
    wire _3349;
    wire _3347;
    wire [6:0] _3348;
    wire [7:0] _3350;
    wire [7:0] _3345;
    wire [11:0] _3337;
    wire [11:0] _3338;
    wire [11:0] _28;
    reg [11:0] _2462;
    wire [7:0] _3340;
    wire [7:0] _3339;
    wire [7:0] _3341;
    wire [7:0] _3346;
    wire [7:0] _3351;
    wire [7:0] _3498;
    wire [7:0] _3499;
    wire [7:0] _3500;
    wire [7:0] _3501;
    wire [7:0] _3502;
    wire [3:0] _3583;
    wire [3:0] _3546;
    wire [1:0] _3509;
    wire [3:0] _3515;
    wire [3:0] _3508;
    wire [1:0] _3503;
    reg [3:0] _3584;
    wire _11164;
    wire _11163;
    wire [7:0] _11165;
    wire [7:0] _3652;
    wire [7:0] _36;
    reg [7:0] _3631;
    wire [7:0] _37;
    wire [7:0] _11158;
    wire [3:0] _3771;
    wire _3772;
    wire _3773;
    reg [7:0] _3774;
    wire [3:0] _3765;
    wire _3766;
    wire _3767;
    reg [7:0] _3768;
    wire [3:0] _3759;
    wire _3760;
    wire _3761;
    reg [7:0] _3762;
    wire [3:0] _3753;
    wire _3754;
    wire _3755;
    reg [7:0] _3756;
    wire [3:0] _3747;
    wire _3748;
    wire _3749;
    reg [7:0] _3750;
    wire [3:0] _3741;
    wire _3742;
    wire _3743;
    reg [7:0] _3744;
    wire [3:0] _3735;
    wire _3736;
    wire _3737;
    reg [7:0] _3738;
    wire [3:0] _3729;
    wire _3730;
    wire _3731;
    reg [7:0] _3732;
    wire [3:0] _3723;
    wire _3724;
    wire _3725;
    reg [7:0] _3726;
    wire [3:0] _3717;
    wire _3718;
    wire _3719;
    reg [7:0] _3720;
    wire [3:0] _3711;
    wire _3712;
    wire _3713;
    reg [7:0] _3714;
    wire [3:0] _3705;
    wire _3706;
    wire _3707;
    reg [7:0] _3708;
    wire [3:0] _3699;
    wire _3700;
    wire _3701;
    reg [7:0] _3702;
    wire [3:0] _3693;
    wire _3694;
    wire _3695;
    reg [7:0] _3696;
    wire [3:0] _3687;
    wire _3688;
    wire _3689;
    reg [7:0] _3690;
    wire [3:0] _3663;
    wire [3:0] _3664;
    wire [3:0] _3658;
    wire [3:0] _3659;
    wire [3:0] _3665;
    reg [3:0] _3668;
    wire [3:0] _38;
    wire _3682;
    wire _3683;
    reg [7:0] _3684;
    wire [3:0] _3677;
    wire [3:0] _3678;
    wire [3:0] _39;
    reg [3:0] _3662;
    reg [7:0] _3775;
    wire [7:0] _40;
    wire [7:0] _11155;
    wire [7:0] _11149;
    wire [7:0] _11148;
    wire [7:0] _11147;
    wire [7:0] _11146;
    wire [7:0] _11145;
    wire [1:0] _3817;
    wire _3818;
    wire _3819;
    wire [47:0] _3816;
    reg [47:0] _3820;
    wire _3812;
    wire _3813;
    reg [47:0] _3814;
    wire _3806;
    wire _3807;
    reg [47:0] _3808;
    wire [1:0] _3799;
    wire [1:0] _3784;
    wire [1:0] _3785;
    wire [1:0] _41;
    reg [1:0] _3782;
    wire _3800;
    wire _3801;
    reg [47:0] _3802;
    wire [1:0] _3795;
    wire [1:0] _3796;
    wire [1:0] _42;
    reg [1:0] _3793;
    reg [47:0] _3821;
    wire [47:0] _43;
    wire [7:0] _11144;
    wire [2:0] _11143;
    reg [7:0] _11150;
    wire [7:0] _11152;
    wire [7:0] _11141;
    wire [7:0] _11140;
    wire [7:0] _11139;
    wire [31:0] _45;
    wire _3822;
    wire _3823;
    wire [31:0] _3825;
    wire [31:0] _46;
    wire [7:0] _11138;
    wire [1:0] _11137;
    reg [7:0] _11142;
    wire _4722;
    wire _4723;
    wire _4720;
    wire _4724;
    reg [7:0] _4714;
    wire [7:0] _4705;
    wire [7:0] _4706;
    wire [7:0] _3360;
    wire [7:0] _3361;
    wire _4344;
    wire [1:0] _4340;
    wire _4342;
    wire _4345;
    wire _4338;
    wire [1:0] _4334;
    wire _4336;
    wire _4339;
    wire _4332;
    wire [1:0] _4328;
    wire _4330;
    wire _4333;
    wire _4326;
    wire [1:0] _4322;
    wire _4324;
    wire _4327;
    wire _4320;
    wire [1:0] _4316;
    wire _4318;
    wire _4321;
    wire _4314;
    wire [1:0] _4310;
    wire _4312;
    wire _4315;
    wire _4308;
    wire [1:0] _4304;
    wire _4306;
    wire _4309;
    wire _4302;
    wire [1:0] _4298;
    wire _4300;
    wire _4303;
    wire [7:0] _4346;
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
    wire _4258;
    wire [1:0] _4254;
    wire _4256;
    wire _4259;
    wire _4252;
    wire [1:0] _4248;
    wire _4250;
    wire _4253;
    wire [7:0] _4296;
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
    wire _4209;
    wire [1:0] _4205;
    wire _4207;
    wire _4210;
    wire _4203;
    wire [1:0] _4199;
    wire _4201;
    wire _4204;
    wire [7:0] _4247;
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
    wire _4160;
    wire [1:0] _4156;
    wire _4158;
    wire _4161;
    wire _4154;
    wire [1:0] _4150;
    wire _4152;
    wire _4155;
    wire [7:0] _4198;
    wire _4147;
    wire [1:0] _4143;
    wire _4145;
    wire _4148;
    wire _4141;
    wire [1:0] _4137;
    wire _4139;
    wire _4142;
    wire _4135;
    wire [1:0] _4131;
    wire _4133;
    wire _4136;
    wire _4129;
    wire [1:0] _4125;
    wire _4127;
    wire _4130;
    wire _4123;
    wire [1:0] _4119;
    wire _4121;
    wire _4124;
    wire _4117;
    wire [1:0] _4113;
    wire _4115;
    wire _4118;
    wire _4111;
    wire [1:0] _4107;
    wire _4109;
    wire _4112;
    wire _4105;
    wire [1:0] _4101;
    wire _4103;
    wire _4106;
    wire [7:0] _4149;
    reg [7:0] _4297;
    wire [7:0] _4347;
    wire [7:0] _4348;
    wire [7:0] _4099;
    wire [7:0] _4100;
    wire [7:0] _4349;
    wire [7:0] _4390;
    wire _3828;
    reg [7:0] _3829;
    wire [7:0] _47;
    wire [7:0] _3830;
    wire [7:0] _48;
    wire [7:0] _4391;
    wire [7:0] _4393;
    wire [7:0] _4395;
    wire [7:0] _49;
    reg [7:0] _4398;
    wire [7:0] _50;
    wire [1:0] _3355;
    wire [3:0] _3356;
    wire [7:0] _3357;
    wire [7:0] _3358;
    wire [7:0] _3359;
    wire [7:0] f_poe;
    wire [7:0] _4707;
    reg [7:0] _4710;
    wire [7:0] _4700;
    reg _3495;
    wire _3493;
    wire _3492;
    wire _3490;
    wire _3491;
    wire _3489;
    wire _3488;
    wire _3487;
    wire [2:0] _3486;
    reg _3494;
    wire _3485;
    wire _3496;
    reg _3483;
    wire _3481;
    wire _3480;
    wire _3478;
    wire _3479;
    wire _3477;
    wire _3476;
    wire _3475;
    wire [2:0] _3474;
    reg _3482;
    wire _3473;
    wire _3484;
    reg _3471;
    wire _3469;
    wire _3468;
    wire _3466;
    wire _3467;
    wire _3465;
    wire _3464;
    wire _3463;
    wire [2:0] _3462;
    reg _3470;
    wire _3461;
    wire _3472;
    reg _3459;
    wire _3457;
    wire _3456;
    wire _3454;
    wire _3455;
    wire _3453;
    wire _3452;
    wire _3451;
    wire [2:0] _3450;
    reg _3458;
    wire _3449;
    wire _3460;
    reg _3447;
    wire _3445;
    wire _3444;
    wire _3442;
    wire _3443;
    wire _3441;
    wire _3440;
    wire _3439;
    wire [2:0] _3438;
    reg _3446;
    wire _3437;
    wire _3448;
    reg _3435;
    wire _3433;
    wire _3432;
    wire _3430;
    wire _3431;
    wire _3429;
    wire _3428;
    wire _3427;
    wire [2:0] _3426;
    reg _3434;
    wire _3425;
    wire _3436;
    reg _3423;
    wire _3421;
    wire _3420;
    wire _3418;
    wire _3419;
    wire _3417;
    wire _3416;
    wire _3415;
    wire [2:0] _3414;
    reg _3422;
    wire _3413;
    wire _3424;
    wire _4449;
    wire _4446;
    wire _4447;
    wire _4448;
    wire _4450;
    wire _4452;
    wire _51;
    reg _3409;
    wire _3406;
    wire f_lane1_ck;
    wire _4503;
    wire _4500;
    wire _4501;
    wire _4502;
    wire _4504;
    wire _4506;
    wire _52;
    reg _3404;
    wire _3401;
    wire f_lane0_ck;
    reg _3411;
    wire _3399;
    wire _3398;
    wire _3394;
    wire _3395;
    wire _3393;
    wire _3392;
    wire [7:0] _3386;
    wire [7:0] _3387;
    wire [3:0] _4656;
    wire [7:0] _4658;
    wire [5:0] _4652;
    wire [7:0] _4654;
    wire [6:0] _4648;
    wire [7:0] _4650;
    wire _4647;
    wire [7:0] _4651;
    wire _4646;
    wire [7:0] _4655;
    wire _4645;
    wire [7:0] _4659;
    wire [7:0] _4660;
    wire [7:0] _4389;
    wire [7:0] _4643;
    wire [1:0] _4636;
    wire _4638;
    wire [1:0] _4633;
    wire _4635;
    wire [1:0] _4630;
    wire _4632;
    wire [1:0] _4627;
    wire _4629;
    wire [1:0] _4624;
    wire _4626;
    wire [1:0] _4621;
    wire _4623;
    wire [1:0] _4618;
    wire _4620;
    wire [1:0] _4615;
    wire _4617;
    wire [7:0] _4639;
    wire [1:0] _4610;
    wire _4612;
    wire [1:0] _4607;
    wire _4609;
    wire [1:0] _4604;
    wire _4606;
    wire [1:0] _4601;
    wire _4603;
    wire [1:0] _4598;
    wire _4600;
    wire [1:0] _4595;
    wire _4597;
    wire [1:0] _4592;
    wire _4594;
    wire [1:0] _4589;
    wire _4591;
    wire [7:0] _4613;
    wire [1:0] _4585;
    wire _4587;
    wire [1:0] _4582;
    wire _4584;
    wire [1:0] _4579;
    wire _4581;
    wire [1:0] _4576;
    wire _4578;
    wire [1:0] _4573;
    wire _4575;
    wire [1:0] _4570;
    wire _4572;
    wire [1:0] _4567;
    wire _4569;
    wire [1:0] _4564;
    wire _4566;
    wire [7:0] _4588;
    wire [1:0] _4560;
    wire _4562;
    wire [1:0] _4557;
    wire _4559;
    wire [1:0] _4554;
    wire _4556;
    wire [1:0] _4551;
    wire _4553;
    wire [1:0] _4548;
    wire _4550;
    wire [1:0] _4545;
    wire _4547;
    wire [1:0] _4542;
    wire _4544;
    wire [1:0] _4539;
    wire _4541;
    wire [7:0] _4563;
    wire [1:0] _4535;
    wire _4537;
    wire [1:0] _4532;
    wire _4534;
    wire [1:0] _4529;
    wire _4531;
    wire [1:0] _4526;
    wire _4528;
    wire [1:0] _4523;
    wire _4525;
    wire [1:0] _4520;
    wire _4522;
    wire [1:0] _4517;
    wire _4519;
    wire [1:0] _4514;
    wire _4516;
    wire [7:0] _4538;
    reg [7:0] _4614;
    wire [7:0] _4640;
    wire [7:0] _4641;
    wire [7:0] f_a_mask;
    wire [7:0] _4512;
    wire [7:0] _4513;
    wire [7:0] _4642;
    wire [7:0] _4644;
    wire [7:0] _4661;
    wire _4509;
    reg [7:0] _4510;
    wire [7:0] _53;
    wire [7:0] _4511;
    wire [7:0] _54;
    wire _3916;
    wire [7:0] _4662;
    wire [7:0] _4664;
    wire [7:0] _55;
    reg [7:0] _4667;
    wire [7:0] _56;
    wire [1:0] _3381;
    wire [3:0] _3382;
    wire [7:0] _3383;
    wire [7:0] _3384;
    wire [7:0] _3385;
    wire [7:0] f_pout;
    wire _3389;
    wire [23:0] _3379;
    wire [2:0] _3380;
    reg _3400;
    wire [5:0] _4676;
    wire [5:0] _4675;
    wire _4677;
    wire _4678;
    wire [7:0] _4679;
    wire [7:0] _57;
    reg [7:0] _3368;
    wire _3369;
    wire _3412;
    wire [7:0] _3497;
    wire [7:0] _58;
    wire [7:0] _4701;
    reg [7:0] _4704;
    wire [7:0] _4711;
    wire [7:0] _4715;
    wire _4717;
    wire _4718;
    wire [2:0] _4696;
    wire _4697;
    wire _4698;
    wire [2:0] _4693;
    wire _4694;
    wire _4695;
    wire _4699;
    wire _4690;
    wire [4:0] _4688;
    wire _4689;
    wire _4691;
    wire _4687;
    wire _4692;
    wire [3:0] f_trip_now;
    wire [3:0] _4726;
    wire [3:0] _4728;
    wire [3:0] _59;
    reg [3:0] trip_r;
    wire [3:0] _60;
    wire _4732;
    wire _4733;
    wire _4734;
    wire _4736;
    wire _61;
    reg _4731;
    wire _62;
    wire _63;
    wire [7:0] _11131;
    wire [7:0] _11129;
    wire [7:0] _11128;
    wire [7:0] _11127;
    wire [31:0] _5583;
    wire _5581;
    wire [31:0] _5584;
    wire _5573;
    wire [31:0] _5576;
    wire _5565;
    wire [31:0] _5568;
    wire _5557;
    wire [31:0] _5560;
    wire _5549;
    wire [31:0] _5552;
    wire _5541;
    wire [31:0] _5544;
    wire _5533;
    wire [31:0] _5536;
    wire _5525;
    wire [31:0] _5528;
    wire _5517;
    wire [31:0] _5520;
    wire _5509;
    wire [31:0] _5512;
    wire _5501;
    wire [31:0] _5504;
    wire _5493;
    wire [31:0] _5496;
    wire _5485;
    wire [31:0] _5488;
    wire _5477;
    wire [31:0] _5480;
    wire _5469;
    wire [31:0] _5472;
    wire _5461;
    wire [31:0] _5464;
    wire _5453;
    wire [31:0] _5456;
    wire _5445;
    wire [31:0] _5448;
    wire _5437;
    wire [31:0] _5440;
    wire _5429;
    wire [31:0] _5432;
    wire [7:0] _5421;
    wire [30:0] _5405;
    wire [4:0] _5401;
    wire [26:0] _4744;
    wire [26:0] _4746;
    wire [26:0] _4747;
    wire [4:0] _4741;
    wire [4:0] _4740;
    wire _4742;
    wire [26:0] _4748;
    wire [26:0] _64;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5398;
    wire [4:0] _5395;
    reg [3:0] _4784;
    wire [3:0] _4776;
    wire [3:0] _4777;
    wire [3:0] _4772;
    wire [3:0] _4773;
    wire [3:0] _4774;
    wire [3:0] _4767;
    wire _4763;
    wire _4764;
    wire _4761;
    wire _4765;
    wire [3:0] _4768;
    wire _4758;
    wire _4759;
    wire _4756;
    wire _4755;
    wire _4757;
    wire _4760;
    wire [3:0] _4770;
    wire _4754;
    wire [3:0] _4771;
    wire _4752;
    wire [3:0] _4775;
    wire _4750;
    wire [3:0] _4778;
    wire [3:0] _65;
    reg [3:0] x_o46;
    wire [3:0] _4785;
    wire [3:0] x_v46;
    wire _5386;
    wire [3:0] _5388;
    reg [3:0] _4818;
    wire [3:0] _4810;
    wire [3:0] _4811;
    wire [3:0] _4806;
    wire [3:0] _4807;
    wire [3:0] _4808;
    wire [3:0] _4801;
    wire _4797;
    wire _4798;
    wire _4795;
    wire _4799;
    wire [3:0] _4802;
    wire _4792;
    wire _4793;
    wire _4790;
    wire _4789;
    wire _4791;
    wire _4794;
    wire [3:0] _4804;
    wire _4788;
    wire [3:0] _4805;
    wire _4787;
    wire [3:0] _4809;
    wire _4786;
    wire [3:0] _4812;
    wire [3:0] _67;
    reg [3:0] x_o45;
    wire [3:0] _4819;
    wire [3:0] x_v45;
    wire _5383;
    wire [3:0] _5385;
    wire [3:0] _5389;
    reg [3:0] _4852;
    wire [3:0] _4844;
    wire [3:0] _4845;
    wire [3:0] _4840;
    wire [3:0] _4841;
    wire [3:0] _4842;
    wire [3:0] _4835;
    wire _4831;
    wire _4832;
    wire _4829;
    wire _4833;
    wire [3:0] _4836;
    wire _4826;
    wire _4827;
    wire _4824;
    wire _4823;
    wire _4825;
    wire _4828;
    wire [3:0] _4838;
    wire _4822;
    wire [3:0] _4839;
    wire _4821;
    wire [3:0] _4843;
    wire _4820;
    wire [3:0] _4846;
    wire [3:0] _69;
    reg [3:0] x_o44;
    wire [3:0] _4853;
    wire [3:0] x_v44;
    wire _5379;
    wire [3:0] _5381;
    reg [3:0] _4886;
    wire [3:0] _4878;
    wire [3:0] _4879;
    wire [3:0] _4874;
    wire [3:0] _4875;
    wire [3:0] _4876;
    wire [3:0] _4869;
    wire _4865;
    wire _4866;
    wire _4863;
    wire _4867;
    wire [3:0] _4870;
    wire _4860;
    wire _4861;
    wire _4858;
    wire _4857;
    wire _4859;
    wire _4862;
    wire [3:0] _4872;
    wire _4856;
    wire [3:0] _4873;
    wire _4855;
    wire [3:0] _4877;
    wire _4854;
    wire [3:0] _4880;
    wire [3:0] _71;
    reg [3:0] x_o43;
    wire [3:0] _4887;
    wire [3:0] x_v43;
    wire _5376;
    wire [3:0] _5378;
    wire [3:0] _5382;
    wire [3:0] _5390;
    reg [3:0] _4920;
    wire [3:0] _4912;
    wire [3:0] _4913;
    wire [3:0] _4908;
    wire [3:0] _4909;
    wire [3:0] _4910;
    wire [3:0] _4903;
    wire _4899;
    wire _4900;
    wire _4897;
    wire _4901;
    wire [3:0] _4904;
    wire _4894;
    wire _4895;
    wire _4892;
    wire _4891;
    wire _4893;
    wire _4896;
    wire [3:0] _4906;
    wire _4890;
    wire [3:0] _4907;
    wire _4889;
    wire [3:0] _4911;
    wire _4888;
    wire [3:0] _4914;
    wire [3:0] _73;
    reg [3:0] x_o42;
    wire [3:0] _4921;
    wire [3:0] x_v42;
    wire _5371;
    wire [3:0] _5373;
    reg [3:0] _4954;
    wire [3:0] _4946;
    wire [3:0] _4947;
    wire [3:0] _4942;
    wire [3:0] _4943;
    wire [3:0] _4944;
    wire [3:0] _4937;
    wire _4933;
    wire _4934;
    wire _4931;
    wire _4935;
    wire [3:0] _4938;
    wire _4928;
    wire _4929;
    wire _4926;
    wire _4925;
    wire _4927;
    wire _4930;
    wire [3:0] _4940;
    wire _4924;
    wire [3:0] _4941;
    wire _4923;
    wire [3:0] _4945;
    wire _4922;
    wire [3:0] _4948;
    wire [3:0] _75;
    reg [3:0] x_o41;
    wire [3:0] _4955;
    wire [3:0] x_v41;
    wire _5368;
    wire [3:0] _5370;
    wire [3:0] _5374;
    reg [3:0] _4988;
    wire [3:0] _4980;
    wire [3:0] _4981;
    wire [3:0] _4976;
    wire [3:0] _4977;
    wire [3:0] _4978;
    wire [3:0] _4971;
    wire _4967;
    wire _4968;
    wire _4965;
    wire _4969;
    wire [3:0] _4972;
    wire _4962;
    wire _4963;
    wire _4960;
    wire _4959;
    wire _4961;
    wire _4964;
    wire [3:0] _4974;
    wire _4958;
    wire [3:0] _4975;
    wire _4957;
    wire [3:0] _4979;
    wire _4956;
    wire [3:0] _4982;
    wire [3:0] _77;
    reg [3:0] x_o40;
    wire [3:0] _4989;
    wire [3:0] x_v40;
    wire _5364;
    wire [3:0] _5366;
    reg [3:0] _5022;
    wire [3:0] _5014;
    wire [3:0] _5015;
    wire [3:0] _5010;
    wire [3:0] _5011;
    wire [3:0] _5012;
    wire [3:0] _5005;
    wire _5001;
    wire _5002;
    wire _4999;
    wire _5003;
    wire [3:0] _5006;
    wire _4996;
    wire _4997;
    wire _4994;
    wire _4993;
    wire _4995;
    wire _4998;
    wire [3:0] _5008;
    wire _4992;
    wire [3:0] _5009;
    wire _4991;
    wire [3:0] _5013;
    wire _4990;
    wire [3:0] _5016;
    wire [3:0] _79;
    reg [3:0] x_o39;
    wire [3:0] _5023;
    wire [3:0] x_v39;
    wire _5361;
    wire [3:0] _5363;
    wire [3:0] _5367;
    wire [3:0] _5375;
    wire [3:0] _5391;
    wire _5356;
    wire _5355;
    wire _5357;
    wire _5353;
    wire _5352;
    wire _5354;
    wire _5358;
    wire _5349;
    wire _5348;
    wire _5350;
    wire _5346;
    wire _5345;
    wire _5347;
    wire _5351;
    wire _5359;
    wire [3:0] _5392;
    reg [3:0] _5055;
    wire [3:0] _5047;
    wire [3:0] _5048;
    wire [3:0] _5043;
    wire [3:0] _5044;
    wire [3:0] _5045;
    wire [3:0] _5037;
    wire _5033;
    wire _5034;
    wire _5031;
    wire _5035;
    wire [3:0] _5038;
    wire _5028;
    wire _5029;
    wire _5027;
    wire _5030;
    wire [3:0] _5040;
    wire _5026;
    wire [3:0] _5041;
    wire _5025;
    wire [3:0] _5046;
    wire _5024;
    wire [3:0] _5049;
    wire [3:0] _81;
    reg [3:0] x_o29;
    wire [3:0] _5056;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5334;
    wire _5333;
    wire _5335;
    wire [3:0] _5337;
    reg [3:0] _5088;
    wire [3:0] _5080;
    wire [3:0] _5081;
    wire [3:0] _5076;
    wire [3:0] _5077;
    wire [3:0] _5078;
    wire [3:0] _5070;
    wire _5066;
    wire _5067;
    wire _5064;
    wire _5068;
    wire [3:0] _5071;
    wire _5061;
    wire _5062;
    wire _5060;
    wire _5063;
    wire [3:0] _5073;
    wire _5059;
    wire [3:0] _5074;
    wire _5058;
    wire [3:0] _5079;
    wire _5057;
    wire [3:0] _5082;
    wire [3:0] _83;
    reg [3:0] x_o28;
    wire [3:0] _5089;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5329;
    wire _5328;
    wire _5330;
    wire [3:0] _5332;
    wire _5338;
    wire [3:0] _5339;
    reg [3:0] _5121;
    wire [3:0] _5113;
    wire [3:0] _5114;
    wire [3:0] _5109;
    wire [3:0] _5110;
    wire [3:0] _5111;
    wire [3:0] _5103;
    wire _5099;
    wire _5100;
    wire _5097;
    wire _5101;
    wire [3:0] _5104;
    wire _5094;
    wire _5095;
    wire _5093;
    wire _5096;
    wire [3:0] _5106;
    wire _5092;
    wire [3:0] _5107;
    wire _5091;
    wire [3:0] _5112;
    wire _5090;
    wire [3:0] _5115;
    wire [3:0] _85;
    reg [3:0] x_o27;
    wire [3:0] _5122;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5322;
    wire _5321;
    wire _5323;
    wire [3:0] _5325;
    reg [3:0] _5154;
    wire [3:0] _5146;
    wire [3:0] _5147;
    wire [3:0] _5142;
    wire [3:0] _5143;
    wire [3:0] _5144;
    wire [3:0] _5136;
    wire _5132;
    wire _5133;
    wire _5130;
    wire _5134;
    wire [3:0] _5137;
    wire _5127;
    wire _5128;
    wire _5126;
    wire _5129;
    wire [3:0] _5139;
    wire _5125;
    wire [3:0] _5140;
    wire _5124;
    wire [3:0] _5145;
    wire _5123;
    wire [3:0] _5148;
    wire [3:0] _87;
    reg [3:0] x_o26;
    wire [3:0] _5155;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5317;
    wire _5316;
    wire _5318;
    wire [3:0] _5320;
    wire _5326;
    wire [3:0] _5327;
    wire _5340;
    wire [3:0] _5341;
    reg [3:0] _5187;
    wire [3:0] _5179;
    wire [3:0] _5180;
    wire [3:0] _5175;
    wire [3:0] _5176;
    wire [3:0] _5177;
    wire [3:0] _5169;
    wire _5165;
    wire _5166;
    wire _5163;
    wire _5167;
    wire [3:0] _5170;
    wire _5160;
    wire _5161;
    wire _5159;
    wire _5162;
    wire [3:0] _5172;
    wire _5158;
    wire [3:0] _5173;
    wire _5157;
    wire [3:0] _5178;
    wire _5156;
    wire [3:0] _5181;
    wire [3:0] _89;
    reg [3:0] x_o25;
    wire [3:0] _5188;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5308;
    wire _5307;
    wire _5309;
    wire [3:0] _5311;
    reg [3:0] _5220;
    wire [3:0] _5212;
    wire [3:0] _5213;
    wire [3:0] _5208;
    wire [3:0] _5209;
    wire [3:0] _5210;
    wire [3:0] _5202;
    wire _5198;
    wire _5199;
    wire _5196;
    wire _5200;
    wire [3:0] _5203;
    wire _5193;
    wire _5194;
    wire _5192;
    wire _5195;
    wire [3:0] _5205;
    wire _5191;
    wire [3:0] _5206;
    wire _5190;
    wire [3:0] _5211;
    wire _5189;
    wire [3:0] _5214;
    wire [3:0] _91;
    reg [3:0] x_o24;
    wire [3:0] _5221;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5303;
    wire _5302;
    wire _5304;
    wire [3:0] _5306;
    wire _5312;
    wire [3:0] _5313;
    reg [3:0] _5253;
    wire [3:0] _5245;
    wire [3:0] _5246;
    wire [3:0] _5241;
    wire [3:0] _5242;
    wire [3:0] _5243;
    wire [3:0] _5235;
    wire _5231;
    wire _5232;
    wire _5229;
    wire _5233;
    wire [3:0] _5236;
    wire _5226;
    wire _5227;
    wire _5225;
    wire _5228;
    wire [3:0] _5238;
    wire _5224;
    wire [3:0] _5239;
    wire _5223;
    wire [3:0] _5244;
    wire _5222;
    wire [3:0] _5247;
    wire [3:0] _93;
    reg [3:0] x_o23;
    wire [3:0] _5254;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5296;
    wire _5295;
    wire _5297;
    wire [3:0] _5299;
    reg [3:0] _5286;
    wire [3:0] _5278;
    wire [3:0] _5279;
    wire [3:0] _5274;
    wire [3:0] _5275;
    wire [3:0] _5276;
    wire [3:0] _5268;
    wire _5264;
    wire _5265;
    wire _5262;
    wire _5266;
    wire [3:0] _5269;
    wire _5259;
    wire _5260;
    wire _5258;
    wire _5261;
    wire [3:0] _5271;
    wire _5257;
    wire [3:0] _5272;
    wire _5256;
    wire [3:0] _5277;
    wire _5255;
    wire [3:0] _5280;
    wire [3:0] _95;
    reg [3:0] x_o22;
    wire [3:0] _5287;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5291;
    wire _5290;
    wire _5292;
    wire [3:0] _5294;
    wire _5300;
    wire [3:0] _5301;
    wire _5314;
    wire [3:0] _5315;
    wire _5342;
    wire [3:0] _5343;
    wire [3:0] _5344;
    wire [3:0] _5393;
    wire [4:0] _5394;
    wire [4:0] _5396;
    wire [4:0] _5288;
    wire _5397;
    wire [26:0] _5400;
    wire [31:0] _5402;
    wire _5403;
    wire _5404;
    wire [47:0] _5406;
    reg [47:0] _5409;
    wire [47:0] _97;
    wire [5:0] _5420;
    wire [1:0] _5418;
    wire [1:0] _3510;
    wire [1:0] _3511;
    reg [1:0] _3514;
    wire [1:0] _5419;
    wire [1:0] _3571;
    wire [1:0] _3573;
    reg [1:0] _3576;
    wire [19:0] _5422;
    wire [31:0] _5424;
    wire [31:0] _5425;
    wire [30:0] _5426;
    wire [31:0] _5428;
    wire [31:0] _5433;
    wire [30:0] _5434;
    wire [31:0] _5436;
    wire [31:0] _5441;
    wire [30:0] _5442;
    wire [31:0] _5444;
    wire [31:0] _5449;
    wire [30:0] _5450;
    wire [31:0] _5452;
    wire [31:0] _5457;
    wire [30:0] _5458;
    wire [31:0] _5460;
    wire [31:0] _5465;
    wire [30:0] _5466;
    wire [31:0] _5468;
    wire [31:0] _5473;
    wire [30:0] _5474;
    wire [31:0] _5476;
    wire [31:0] _5481;
    wire [30:0] _5482;
    wire [31:0] _5484;
    wire [31:0] _5489;
    wire [30:0] _5490;
    wire [31:0] _5492;
    wire [31:0] _5497;
    wire [30:0] _5498;
    wire [31:0] _5500;
    wire [31:0] _5505;
    wire [30:0] _5506;
    wire [31:0] _5508;
    wire [31:0] _5513;
    wire [30:0] _5514;
    wire [31:0] _5516;
    wire [31:0] _5521;
    wire [30:0] _5522;
    wire [31:0] _5524;
    wire [31:0] _5529;
    wire [30:0] _5530;
    wire [31:0] _5532;
    wire [31:0] _5537;
    wire [30:0] _5538;
    wire [31:0] _5540;
    wire [31:0] _5545;
    wire [30:0] _5546;
    wire [31:0] _5548;
    wire [31:0] _5553;
    wire [30:0] _5554;
    wire [31:0] _5556;
    wire [31:0] _5561;
    wire [30:0] _5562;
    wire [31:0] _5564;
    wire [31:0] _5569;
    wire [30:0] _5570;
    wire [31:0] _5572;
    wire [31:0] _5577;
    wire [30:0] _5578;
    wire [31:0] _5580;
    wire [31:0] _5585;
    reg _3596;
    wire _3516;
    reg _3519;
    wire _5414;
    wire [31:0] _5586;
    reg _5412;
    wire _5413;
    wire [31:0] _5588;
    wire [31:0] _98;
    reg [31:0] _5417;
    wire [31:0] _99;
    wire [7:0] _11126;
    wire [2:0] _11125;
    reg [7:0] _11132;
    wire [2:0] _11122;
    wire [7:0] _11123;
    wire [7:0] _11121;
    wire [7:0] _11119;
    wire [7:0] _11117;
    wire [7:0] _11115;
    wire [7:0] _11113;
    wire [7:0] _11111;
    wire [7:0] _11109;
    wire [2:0] _11107;
    reg [7:0] _11124;
    wire _11106;
    wire [7:0] _11133;
    wire [7:0] _100;
    wire [7:0] _11103;
    wire [7:0] _11101;
    wire [15:0] _101;
    wire [7:0] _11100;
    wire [7:0] _5595;
    wire [7:0] _102;
    wire [3:0] _11098;
    wire [7:0] _11099;
    wire [7:0] _11096;
    wire [3:0] _11094;
    wire [7:0] _11095;
    wire [23:0] _5596;
    wire [23:0] _103;
    wire [7:0] _11092;
    wire [7:0] _11091;
    wire [7:0] _11090;
    wire [7:0] _11089;
    wire [7:0] _11088;
    wire [7:0] _5640;
    wire [7:0] _5641;
    wire _5637;
    wire _5638;
    wire _5629;
    wire _5626;
    wire _5627;
    wire _5623;
    wire _5620;
    wire _5621;
    wire _5622;
    wire _5624;
    wire _5628;
    wire _5630;
    wire _5619;
    wire _5631;
    wire _5632;
    wire _5639;
    wire [7:0] _5642;
    wire [7:0] _5644;
    wire [7:0] _104;
    reg [7:0] _5635;
    wire [7:0] _5692;
    wire _5688;
    wire _5689;
    wire _5680;
    wire _5677;
    wire _5678;
    wire _5674;
    wire _5671;
    wire _5672;
    wire _5673;
    wire _5675;
    wire _5679;
    wire _5681;
    wire _5618;
    wire _5669;
    wire _5670;
    wire _5682;
    wire _5683;
    wire _5690;
    wire [7:0] _5693;
    wire [7:0] _5695;
    wire [7:0] _105;
    reg [7:0] _5686;
    wire [7:0] _5738;
    wire _5734;
    wire _5735;
    wire _5728;
    wire _5729;
    wire _5736;
    wire [7:0] _5739;
    wire [7:0] _5741;
    wire [7:0] _106;
    reg [7:0] _5732;
    wire [7:0] _5751;
    wire _5747;
    wire _5748;
    wire _5749;
    wire [7:0] _5752;
    wire [7:0] _5754;
    wire [7:0] _107;
    reg [7:0] _5745;
    wire [7:0] _5791;
    wire _5787;
    wire _5788;
    wire _5782;
    wire _5789;
    wire [7:0] _5792;
    wire _5765;
    wire _5764;
    wire _5766;
    wire _5767;
    wire _108;
    reg _5599;
    wire [7:0] _5794;
    wire [7:0] _109;
    reg [7:0] _5785;
    wire [39:0] _5795;
    wire [39:0] _110;
    wire [7:0] _11087;
    wire [3:0] _11086;
    reg [7:0] _11104;
    wire [4:0] _11082;
    wire [7:0] _11083;
    wire [7:0] _111;
    wire [7:0] _11081;
    wire [4:0] _11078;
    wire _11076;
    wire [7:0] _11079;
    wire [7:0] _11075;
    wire [7:0] _11074;
    wire [7:0] _11073;
    wire [7:0] _11072;
    wire _5865;
    wire _5828;
    wire _5866;
    wire _5871;
    wire _5873;
    wire _112;
    reg _5869;
    wire _113;
    wire _5889;
    wire _5894;
    wire _5896;
    wire _114;
    reg _5892;
    wire _115;
    wire _116;
    wire _117;
    wire [7:0] _11071;
    wire [3:0] _5902;
    wire _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _118;
    reg [7:0] _3372;
    wire [3:0] _5907;
    wire _5909;
    wire [7:0] _5910;
    wire [7:0] _5911;
    wire [7:0] _119;
    reg [7:0] _3375;
    wire [3:0] _5912;
    wire _5914;
    wire [7:0] _5915;
    wire [7:0] _5916;
    wire [7:0] _120;
    reg [7:0] _3378;
    wire [3:0] _11069;
    reg [7:0] _11084;
    wire [7:0] _11067;
    wire [2:0] _5951;
    wire [2:0] _5952;
    wire [2:0] _5920;
    wire [2:0] _5922;
    wire [2:0] _5923;
    wire [2:0] _5953;
    wire [2:0] _5955;
    wire [2:0] _5957;
    wire [2:0] _121;
    reg [2:0] _5919;
    wire [7:0] _6000;
    wire [2:0] _5993;
    wire [2:0] _5963;
    wire [2:0] _5964;
    wire [2:0] _5994;
    wire [2:0] _5996;
    wire [2:0] _5998;
    wire [2:0] _122;
    reg [2:0] _5960;
    wire [7:0] _5999;
    wire [15:0] _6001;
    wire [15:0] _123;
    wire [7:0] _11066;
    wire [7:0] _11065;
    wire [7:0] _11064;
    wire [23:0] _6017;
    wire [15:0] _6014;
    wire _6015;
    wire _6012;
    wire _6010;
    wire _6013;
    wire _6016;
    wire [23:0] _6018;
    wire [23:0] _6019;
    wire [23:0] _6020;
    wire [23:0] _124;
    reg [23:0] _6007;
    wire [7:0] _11063;
    wire [31:0] _6021;
    wire [31:0] _6022;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [31:0] _126;
    wire [7:0] _11062;
    wire [5:0] _3507;
    wire [5:0] _127;
    wire [7:0] _11061;
    wire [2:0] _6122;
    wire [2:0] _6124;
    wire [2:0] _128;
    reg [2:0] _6121;
    wire [2:0] _129;
    wire _6117;
    wire [2:0] _6107;
    wire [2:0] _6103;
    wire [2:0] _6104;
    wire [2:0] _6108;
    wire [2:0] _6099;
    wire [2:0] _6098;
    wire [2:0] _6100;
    wire [2:0] _6101;
    wire [2:0] _6109;
    wire _6092;
    wire _6085;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _6093;
    wire _6094;
    wire _6078;
    wire _6079;
    wire _6077;
    wire _6080;
    wire _6081;
    wire _6082;
    wire _6074;
    wire _6075;
    wire _6132;
    wire _6134;
    wire [1:0] _6136;
    wire _6129;
    wire _6131;
    wire [1:0] _6138;
    wire [1:0] _6139;
    wire [1:0] _130;
    reg [1:0] _6071;
    wire _6072;
    wire _6073;
    wire _6076;
    wire _6083;
    wire _131;
    reg f_tw_v;
    wire _6065;
    wire _6066;
    wire _132;
    reg f_s2_v;
    wire _6061;
    wire _6062;
    wire _6060;
    wire _6063;
    wire _6058;
    wire _6055;
    wire _6050;
    wire _6051;
    wire _6052;
    wire _6053;
    wire _6056;
    wire [1:0] _2216;
    wire _2218;
    wire _6142;
    wire _2118;
    wire _2119;
    wire _6143;
    wire _133;
    reg _2185;
    wire _6057;
    wire _6059;
    wire _6064;
    wire _6067;
    wire _6047;
    wire [15:0] _6149;
    wire _6150;
    wire [15:0] _6146;
    wire _6147;
    wire [15:0] _6144;
    wire _6145;
    wire _6148;
    wire _6151;
    wire _6152;
    wire _6155;
    wire _134;
    reg _6045;
    wire [15:0] _6158;
    wire _6159;
    wire [15:0] _6156;
    wire _6157;
    wire _6160;
    wire _6161;
    wire _6164;
    wire _135;
    reg _6041;
    wire _6026;
    wire _6030;
    wire _6034;
    wire _6038;
    wire _6042;
    wire _6046;
    wire _6048;
    wire _6068;
    wire _6084;
    wire _6095;
    wire [2:0] _6110;
    wire _6112;
    wire _6113;
    wire _6118;
    wire _6166;
    wire _6168;
    wire _136;
    reg _6116;
    wire _137;
    wire _138;
    wire _6320;
    wire _5780;
    wire [7:0] _6170;
    wire [7:0] _6171;
    wire [7:0] _6173;
    wire [7:0] _139;
    reg [7:0] _2209;
    wire _6180;
    wire _6182;
    wire _600;
    wire _596;
    wire _601;
    wire [23:0] _589;
    wire [23:0] _6176;
    wire [23:0] _6175;
    wire [23:0] _6177;
    wire [23:0] _6178;
    wire [23:0] _140;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _590;
    wire _585;
    wire _591;
    wire _592;
    wire _602;
    wire _6183;
    wire _6185;
    wire _141;
    reg tr_full;
    wire [3:0] _6191;
    wire _6193;
    wire _6188;
    wire _6189;
    wire _6186;
    wire _6187;
    wire _6190;
    wire _6194;
    wire [7:0] _6195;
    wire [7:0] _142;
    reg [7:0] _579;
    wire [7:0] _576;
    wire [7:0] _580;
    wire _582;
    wire _583;
    wire _6197;
    wire _6199;
    wire _143;
    reg f_tr_first;
    wire _565;
    wire _560;
    wire _561;
    wire _566;
    wire _584;
    wire _5779;
    wire _5781;
    wire _5777;
    wire _5770;
    wire [25:0] _1831;
    wire _1826;
    wire [1:0] _1827;
    wire [3:0] _1828;
    reg [3:0] _1823;
    wire [3:0] _1829;
    wire _6206;
    wire [12:0] _6202;
    wire _1838;
    wire [1:0] _1839;
    reg [1:0] _1837;
    wire [1:0] _1840;
    reg [15:0] _1841;
    wire _6201;
    wire [12:0] _6204;
    wire [25:0] _6207;
    wire [25:0] _6208;
    wire [25:0] _144;
    reg [25:0] f_wt_d;
    wire [7:0] _6209;
    wire [7:0] _6210;
    wire [7:0] _145;
    reg [7:0] f_s1_addr;
    wire _6308;
    wire f_cmp_no;
    wire _2073;
    wire _2074;
    wire [6:0] _2070;
    wire [6:0] _2071;
    wire [6:0] _2062;
    wire [6:0] _2057;
    wire [6:0] _2063;
    wire _2055;
    wire _2054;
    wire _2056;
    wire [6:0] _2072;
    wire [7:0] f_cov_addr;
    wire _2079;
    wire _6313;
    wire _6309;
    wire _6310;
    wire _615;
    wire _616;
    wire _5774;
    wire _5775;
    wire _5772;
    wire _5773;
    wire _5776;
    wire _6311;
    wire _147;
    reg f_wt_v;
    wire _6312;
    wire _6314;
    wire _148;
    reg f_s1_v;
    wire _2053;
    wire _2080;
    wire _5768;
    wire _6315;
    wire _149;
    reg f_tr_on;
    wire _2051;
    wire _2045;
    wire _2050;
    wire f_cov_fire;
    wire _5769;
    wire _5771;
    wire f_cov_drop;
    wire _6316;
    wire _6318;
    wire _6321;
    wire _150;
    reg _3582;
    wire _151;
    wire _6328;
    wire _5742;
    wire _6326;
    wire _6329;
    wire _152;
    reg _6324;
    wire _153;
    wire _6344;
    wire _6330;
    wire f_pkt_drop1;
    wire _154;
    wire _6332;
    wire f_pkt_drop0;
    wire _155;
    wire _6339;
    wire _6337;
    wire _5726;
    wire _5719;
    wire _5727;
    wire _5667;
    wire _5663;
    wire _5668;
    wire _6334;
    wire _156;
    wire _6335;
    wire _6336;
    wire _6338;
    wire _6340;
    wire _6342;
    wire _6345;
    wire _157;
    reg _3579;
    wire _158;
    wire [7:0] _11059;
    wire _6347;
    wire [7:0] _6348;
    wire [7:0] _6349;
    wire [7:0] _159;
    reg [7:0] _3365;
    wire [7:0] _11058;
    wire [7:0] _11056;
    wire [1:0] _3588;
    wire _3590;
    wire [1:0] _3585;
    wire _3587;
    wire _3591;
    wire _160;
    wire _161;
    wire _162;
    wire _11054;
    wire _163;
    wire _11053;
    wire [127:0] _3538;
    wire [127:0] _3534;
    wire [127:0] _3530;
    wire [127:0] _3526;
    wire [511:0] _3539;
    wire _3540;
    wire [1:0] _3520;
    wire _3522;
    wire _3541;
    wire _164;
    wire _6365;
    wire _6358;
    wire _6359;
    wire _6361;
    wire _6352;
    wire _6351;
    wire _6353;
    wire _6354;
    wire _165;
    reg _6357;
    wire _6363;
    wire _6366;
    wire _166;
    reg _3624;
    wire _3620;
    wire [2:0] _6383;
    wire [2:0] _6381;
    wire [2:0] _6384;
    wire _3789;
    wire [2:0] _6372;
    wire _6374;
    wire _6370;
    wire _6371;
    wire _6375;
    wire _6378;
    wire _167;
    reg _3788;
    wire _3790;
    wire _3777;
    wire _3778;
    wire _3779;
    wire _6379;
    wire [2:0] _6385;
    reg [2:0] _6388;
    wire [2:0] _168;
    wire _3616;
    wire _3617;
    wire [4:0] _6392;
    wire [3:0] _6389;
    wire _6391;
    wire [4:0] _6393;
    wire [4:0] _6394;
    wire [4:0] _169;
    reg [4:0] _3610;
    wire _3611;
    wire _3612;
    wire _3607;
    wire _3613;
    wire [4:0] _3603;
    wire [5:0] _3598;
    wire [4:0] _6399;
    wire _6398;
    wire [5:0] _6400;
    wire [3:0] _6395;
    wire _6397;
    wire [5:0] _6401;
    wire [5:0] _6402;
    wire [5:0] _170;
    reg [5:0] _3599;
    wire [4:0] _3600;
    wire _3602;
    wire [4:0] _3604;
    wire _3605;
    wire _3606;
    wire _3614;
    wire _3618;
    wire _3619;
    wire _3621;
    wire _3625;
    wire _171;
    wire _172;
    wire [1:0] _3542;
    wire _3544;
    wire _3545;
    wire _173;
    wire [7:0] _11055;
    wire [3:0] _11052;
    reg [7:0] _11068;
    wire _11051;
    wire [7:0] _11085;
    wire _11050;
    wire [7:0] _11105;
    wire _11048;
    wire _11047;
    wire _11049;
    wire [7:0] _11134;
    wire [6:0] _174;
    wire [7:0] _11043;
    wire [6:0] _175;
    wire [7:0] _11042;
    wire [6:0] _176;
    wire [7:0] _11041;
    wire [1:0] _11040;
    reg [7:0] _11045;
    wire [3:0] _11036;
    wire [1:0] _11034;
    wire [7:0] _11037;
    wire [3:0] _6414;
    wire _6410;
    wire _6411;
    wire _6412;
    wire [3:0] _6415;
    wire [3:0] _6417;
    wire [3:0] _177;
    reg [3:0] _6408;
    wire [3:0] _178;
    wire _6404;
    wire f_tb_lost;
    wire _6442;
    wire f_cmp_tbl;
    wire _6418;
    wire _6441;
    wire _6443;
    wire _6444;
    wire _6449;
    wire _6451;
    wire _179;
    reg _6447;
    wire _180;
    wire [7:0] _11032;
    wire [2:0] _11027;
    wire [3:0] _6674;
    wire [3:0] _6672;
    wire [3:0] _6675;
    wire [3:0] _6669;
    wire [3:0] _6667;
    wire [3:0] _6670;
    wire [3:0] _6676;
    wire [3:0] _6663;
    wire [3:0] _6661;
    wire [3:0] _6664;
    wire _6656;
    wire [3:0] _6658;
    wire _6653;
    wire [3:0] _6655;
    wire [3:0] _6659;
    wire [3:0] _6665;
    wire [3:0] _6677;
    wire _6649;
    wire [3:0] _6651;
    wire _6646;
    wire [3:0] _6648;
    wire [3:0] _6652;
    wire [3:0] _6678;
    wire [3:0] _6679;
    wire [3:0] _6681;
    wire [3:0] _181;
    reg [3:0] _6645;
    wire [3:0] _182;
    wire _11025;
    wire _6641;
    wire _6629;
    wire _6628;
    wire _6630;
    wire _6631;
    wire _6632;
    wire _6624;
    wire _6623;
    wire _6625;
    wire _6626;
    wire _6627;
    wire _6633;
    wire _6634;
    wire _6620;
    wire _6621;
    wire _6622;
    wire _6635;
    wire _6614;
    wire _6613;
    wire _6615;
    wire _6616;
    wire _6617;
    wire _6618;
    wire _6609;
    wire _6610;
    wire _6611;
    wire _5852;
    wire _5864;
    wire _6612;
    wire _6619;
    wire _6636;
    wire _6599;
    wire _6598;
    wire _6600;
    wire _6601;
    wire _6602;
    wire _6594;
    wire _6593;
    wire _6595;
    wire _6596;
    wire _6597;
    wire _6603;
    wire _6604;
    wire _6590;
    wire _6591;
    wire _6592;
    wire _6605;
    wire _6584;
    wire _6583;
    wire _6585;
    wire _6586;
    wire _6587;
    wire _6588;
    wire _6579;
    wire _6580;
    wire _6581;
    wire _5834;
    wire _5846;
    wire _6582;
    wire _6589;
    wire _6606;
    wire _6576;
    wire _6435;
    wire _6436;
    wire _6432;
    wire [2:0] _6429;
    wire _6431;
    wire _6433;
    wire _6437;
    wire _6426;
    wire _6427;
    wire [2:0] _6422;
    wire _6424;
    wire _6428;
    wire _6438;
    wire _6421;
    wire _6439;
    wire _6561;
    wire _6559;
    wire _6562;
    wire _6563;
    wire _6564;
    wire _6574;
    wire _6575;
    wire _6577;
    wire _6541;
    wire _6542;
    wire _6543;
    wire _6544;
    wire _6545;
    wire _6539;
    wire _6540;
    wire _6546;
    wire _6531;
    wire _6532;
    wire _6533;
    wire _6534;
    wire _6535;
    wire _6529;
    wire _6530;
    wire _6536;
    wire _6522;
    wire _6523;
    wire _6524;
    wire _6525;
    wire _6526;
    wire _6520;
    wire _6521;
    wire _6527;
    wire _6537;
    wire _6547;
    wire _6578;
    wire _6607;
    wire _6509;
    wire _6510;
    wire _6511;
    wire _6512;
    wire _6513;
    wire _6507;
    wire _6508;
    wire _6514;
    wire _6499;
    wire _6500;
    wire _6501;
    wire _6502;
    wire _6503;
    wire _6497;
    wire _6498;
    wire _6504;
    wire _6490;
    wire _6491;
    wire _6492;
    wire _6493;
    wire _6494;
    wire _6488;
    wire _6489;
    wire _6495;
    wire _6505;
    wire _6515;
    wire _6481;
    wire _6482;
    wire _6483;
    wire _6484;
    wire _6485;
    wire _6475;
    wire _6476;
    wire _6477;
    wire _6478;
    wire _6479;
    wire _6473;
    wire _6474;
    wire _6480;
    wire _6486;
    wire _6516;
    wire _6469;
    wire _6470;
    wire _6466;
    wire _6467;
    wire _6471;
    wire _6517;
    wire _6463;
    wire _6461;
    wire _6460;
    wire _6462;
    wire _6464;
    wire [1:0] _4092;
    wire [3:0] _4093;
    wire [7:0] _4094;
    wire [7:0] _4095;
    wire [1:0] _4089;
    wire [3:0] _4090;
    wire [7:0] _4091;
    wire [7:0] _4096;
    wire [7:0] _4097;
    wire [7:0] _6454;
    wire [3:0] _4384;
    wire [7:0] _4386;
    wire [5:0] _4380;
    wire [7:0] _4382;
    wire [6:0] _4376;
    wire [7:0] _4378;
    wire [7:0] _4373;
    wire [7:0] _4372;
    reg [7:0] _4375;
    wire _4365;
    wire [7:0] _4379;
    wire _4364;
    wire [7:0] _4383;
    wire _4363;
    wire [7:0] _4387;
    wire _4350;
    wire f_a_tx_en;
    wire [7:0] _4388;
    wire [1:0] _4083;
    wire _4085;
    wire _4086;
    wire [1:0] _4079;
    wire _4081;
    wire _4082;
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
    wire [15:0] _4054;
    wire [1:0] _4055;
    wire _4057;
    wire _4058;
    wire [7:0] _4087;
    wire [1:0] _4048;
    wire _4050;
    wire _4051;
    wire [1:0] _4044;
    wire _4046;
    wire _4047;
    wire [1:0] _4040;
    wire _4042;
    wire _4043;
    wire [1:0] _4036;
    wire _4038;
    wire _4039;
    wire [1:0] _4032;
    wire _4034;
    wire _4035;
    wire [1:0] _4028;
    wire _4030;
    wire _4031;
    wire [1:0] _4024;
    wire _4026;
    wire _4027;
    wire [15:0] _4019;
    wire [1:0] _4020;
    wire _4022;
    wire _4023;
    wire [7:0] _4052;
    wire [1:0] _4014;
    wire _4016;
    wire _4017;
    wire [1:0] _4010;
    wire _4012;
    wire _4013;
    wire [1:0] _4006;
    wire _4008;
    wire _4009;
    wire [1:0] _4002;
    wire _4004;
    wire _4005;
    wire [1:0] _3998;
    wire _4000;
    wire _4001;
    wire [1:0] _3994;
    wire _3996;
    wire _3997;
    wire [1:0] _3990;
    wire _3992;
    wire _3993;
    wire [15:0] _3985;
    wire [1:0] _3986;
    wire _3988;
    wire _3989;
    wire [7:0] _4018;
    wire [1:0] _3980;
    wire _3982;
    wire _3983;
    wire [1:0] _3976;
    wire _3978;
    wire _3979;
    wire [1:0] _3972;
    wire _3974;
    wire _3975;
    wire [1:0] _3968;
    wire _3970;
    wire _3971;
    wire [1:0] _3964;
    wire _3966;
    wire _3967;
    wire [1:0] _3960;
    wire _3962;
    wire _3963;
    wire [1:0] _3956;
    wire _3958;
    wire _3959;
    wire [15:0] _3951;
    wire [1:0] _3952;
    wire _3954;
    wire _3955;
    wire [7:0] _3984;
    wire [1:0] _3946;
    wire _3948;
    wire _3949;
    wire [1:0] _3942;
    wire _3944;
    wire _3945;
    wire [1:0] _3938;
    wire _3940;
    wire _3941;
    wire [1:0] _3934;
    wire _3936;
    wire _3937;
    wire [1:0] _3930;
    wire _3932;
    wire _3933;
    wire [1:0] _3926;
    wire _3928;
    wire _3929;
    wire [1:0] _3922;
    wire _3924;
    wire _3925;
    wire [15:0] _3917;
    wire [1:0] _3918;
    wire _3920;
    wire _3921;
    wire [7:0] _3950;
    reg [7:0] _4053;
    wire [7:0] _4088;
    wire [7:0] _6453;
    wire [7:0] _6455;
    wire _6457;
    wire _6458;
    wire _3914;
    wire f_drive;
    wire _6452;
    wire _6459;
    wire _6465;
    wire _6518;
    wire _6608;
    wire _6637;
    wire _6642;
    wire _6688;
    wire _6684;
    wire _6683;
    wire _6685;
    wire _6686;
    wire _183;
    reg _4682;
    wire _6690;
    wire _184;
    reg _6640;
    wire _185;
    wire [7:0] _11028;
    wire [5:0] _6694;
    wire [1:0] _6691;
    wire [3:0] _6692;
    wire [5:0] _6693;
    wire [5:0] _6695;
    wire [5:0] _186;
    wire [7:0] _11024;
    wire [1:0] _6699;
    wire _6701;
    wire [1:0] _6696;
    wire _6698;
    wire _6702;
    wire _6703;
    wire _187;
    wire [127:0] _6711;
    wire [127:0] _6710;
    wire [127:0] _6709;
    wire [127:0] _6708;
    wire [511:0] _6712;
    wire _6713;
    wire [1:0] _6704;
    wire _6706;
    wire _6707;
    wire _6714;
    wire _188;
    wire _6724;
    wire _6726;
    wire _6722;
    wire _6728;
    wire _6729;
    wire _6730;
    wire _6717;
    reg _6718;
    wire _189;
    wire _6719;
    wire _190;
    wire _6720;
    wire _6731;
    wire _6733;
    wire _191;
    reg _6736;
    wire _192;
    wire _6737;
    wire _193;
    wire [1:0] _6738;
    wire _6740;
    wire _6741;
    wire _6742;
    wire _194;
    wire [7:0] _11022;
    wire [7:0] _11020;
    wire [7:0] _11018;
    wire [7:0] _11016;
    wire _6746;
    wire _6744;
    wire _6745;
    wire _6747;
    wire [7:0] _6748;
    wire [7:0] _195;
    reg [7:0] _3354;
    wire [3:0] _11013;
    wire [3:0] _10936;
    wire [2:0] _10935;
    wire [6:0] _10937;
    wire _557;
    wire _552;
    wire _558;
    reg [1:0] _10927;
    wire [1:0] _10918;
    wire [1:0] _10919;
    wire [1:0] _10913;
    wire _10904;
    wire [1:0] _10906;
    wire _10903;
    wire [1:0] _10908;
    wire _10902;
    wire [1:0] _10910;
    wire [1:0] _10911;
    wire [1:0] _10914;
    wire [1:0] _10899;
    wire [1:0] _10900;
    wire _10897;
    wire [1:0] _10901;
    wire _10896;
    wire [1:0] _10915;
    wire _10895;
    wire [1:0] _10920;
    wire _10575;
    wire _10573;
    wire _10576;
    wire _10577;
    wire _2038;
    wire _2039;
    wire _2036;
    wire _2040;
    wire [7:0] _2031;
    wire [7:0] _2030;
    wire [7:0] _2032;
    wire _2034;
    wire _2041;
    wire _2029;
    wire _2042;
    wire [7:0] _2024;
    wire _2026;
    wire _2017;
    wire [15:0] _2012;
    wire _2013;
    wire _2014;
    wire _2011;
    wire _2015;
    wire _2018;
    wire _2010;
    wire _2019;
    wire _2007;
    wire _2003;
    wire _2004;
    wire _2001;
    wire _2005;
    wire _2008;
    wire _1999;
    wire [15:0] _1994;
    wire _1995;
    wire _1992;
    wire _1996;
    wire _1990;
    wire _1997;
    wire _2000;
    wire [1:0] _1989;
    reg _2020;
    wire _1987;
    wire _1985;
    wire _1988;
    wire _2021;
    wire _1978;
    wire _1977;
    wire _1979;
    wire _1980;
    wire _1981;
    wire [3:0] _1975;
    reg _1982;
    wire _1983;
    wire [15:0] _1967;
    wire [15:0] _1966;
    wire [15:0] _1968;
    wire [14:0] _1964;
    wire [14:0] _1963;
    wire _1965;
    wire [15:0] _1970;
    wire _1972;
    wire [16:0] _1957;
    reg [16:0] _1958;
    wire [15:0] _1947;
    wire [15:0] _1946;
    wire [15:0] _1948;
    wire [14:0] _1942;
    wire [14:0] _1941;
    wire _1939;
    wire _1940;
    wire [14:0] _1943;
    wire _1945;
    wire [15:0] _1950;
    wire [16:0] _1951;
    wire [16:0] _1952;
    reg [16:0] _1955;
    wire [16:0] _1959;
    wire _1960;
    wire _1961;
    wire [15:0] _1933;
    wire [14:0] _1931;
    wire [15:0] _1932;
    wire _1930;
    wire [15:0] _1934;
    wire _1936;
    reg [16:0] _1926;
    wire [16:0] _1919;
    wire [15:0] _1915;
    wire [14:0] _1912;
    wire [14:0] _1911;
    wire _1909;
    wire _1910;
    wire [14:0] _1913;
    wire [15:0] _1914;
    wire _1906;
    wire _1905;
    wire _1903;
    wire _1904;
    wire _1907;
    wire [15:0] _1916;
    wire [16:0] _1917;
    wire [16:0] _1920;
    reg [16:0] _1923;
    wire [16:0] _1927;
    wire [16:0] _1901;
    wire _1928;
    wire _1929;
    wire _1937;
    wire _1962;
    wire [1:0] _1836;
    reg [15:0] _1898;
    wire _1900;
    wire _1973;
    wire [7:0] _1892;
    wire _1894;
    wire _1895;
    wire _1891;
    wire _1896;
    wire [7:0] _1885;
    wire [7:0] _1883;
    wire [7:0] _1884;
    wire [7:0] _1886;
    wire _1888;
    wire _1889;
    wire _1897;
    wire _1974;
    wire _1984;
    wire _2022;
    wire _2023;
    wire _2027;
    wire _2028;
    wire f_fire3;
    wire _1333;
    wire _1334;
    wire _1331;
    wire _1335;
    wire [7:0] _1326;
    wire [7:0] _1325;
    wire [7:0] _1327;
    wire _1329;
    wire _1336;
    wire _1324;
    wire _1337;
    wire [7:0] _1267;
    wire _1269;
    wire _1258;
    wire _1254;
    wire _1255;
    wire _1252;
    wire _1256;
    wire _1259;
    wire _1251;
    wire _1260;
    wire _1240;
    wire _1236;
    wire _1237;
    wire _1234;
    wire _1238;
    wire _1241;
    wire _1232;
    wire [15:0] _1227;
    wire _1228;
    wire _1218;
    wire _1229;
    wire _1216;
    wire _1230;
    wire _1233;
    wire [1:0] _1215;
    reg _1261;
    wire _1209;
    wire _1207;
    wire _1210;
    wire _1262;
    wire _1025;
    wire _1024;
    wire _1026;
    wire _1027;
    wire _1028;
    wire [3:0] _1022;
    reg _1202;
    wire _1203;
    wire [15:0] _1014;
    wire [15:0] _1013;
    wire [15:0] _1015;
    wire [14:0] _1010;
    wire _1012;
    wire [15:0] _1017;
    wire _1019;
    reg [16:0] _1005;
    wire [15:0] _994;
    wire [15:0] _993;
    wire [15:0] _995;
    wire [14:0] _989;
    wire [14:0] _988;
    wire _986;
    wire _987;
    wire [14:0] _990;
    wire _992;
    wire [15:0] _997;
    wire [16:0] _998;
    wire [16:0] _999;
    reg [16:0] _1002;
    wire [16:0] _1006;
    wire _1007;
    wire _1008;
    wire [15:0] _980;
    wire [14:0] _978;
    wire [15:0] _979;
    wire _977;
    wire [15:0] _981;
    wire _983;
    reg [16:0] _973;
    wire [16:0] _966;
    wire [15:0] _683;
    wire [14:0] _680;
    wire [14:0] _679;
    wire _677;
    wire _678;
    wire [14:0] _681;
    wire [15:0] _682;
    wire _674;
    wire _669;
    wire _667;
    wire _668;
    wire _675;
    wire [15:0] _684;
    wire [16:0] _685;
    wire [16:0] _967;
    reg [16:0] _970;
    wire [16:0] _974;
    wire [16:0] _657;
    wire _975;
    wire _976;
    wire _984;
    wire _1009;
    wire [1:0] _652;
    reg [15:0] _653;
    wire _655;
    wire _1020;
    wire [7:0] _646;
    wire _648;
    wire _649;
    wire _634;
    wire _650;
    wire [7:0] _627;
    wire [7:0] _625;
    wire [7:0] _626;
    wire [7:0] _628;
    wire _630;
    wire [127:0] _10566;
    reg [127:0] _10567;
    wire [127:0] _10563;
    wire [127:0] _10560;
    wire [127:0] _10561;
    reg [2:0] _10549;
    wire _10537;
    wire [2:0] _10539;
    wire [2:0] _10535;
    wire [2:0] _10540;
    wire [2:0] _10531;
    wire _10526;
    wire [2:0] _10528;
    wire [2:0] _10524;
    wire [2:0] _10525;
    wire [7:0] _3566;
    wire _3568;
    wire _3569;
    wire _3564;
    wire _3562;
    wire _3563;
    wire _3565;
    wire f_unexp_now;
    reg _6763;
    wire _6752;
    wire _6753;
    wire _6755;
    wire _6756;
    wire _6751;
    wire _6749;
    wire _6757;
    wire _196;
    reg x_o17;
    wire _6764;
    wire x_v17;
    wire _3560;
    reg [15:0] _10512;
    wire [15:0] _10503;
    wire _10499;
    wire [14:0] _10498;
    wire [15:0] _10500;
    wire [15:0] _10495;
    wire [15:0] _10496;
    wire _10492;
    wire _10493;
    wire _10494;
    wire [15:0] _10497;
    wire _10489;
    wire _10490;
    wire [15:0] _10501;
    wire [2:0] _7721;
    wire [2:0] _7719;
    wire [2:0] _7718;
    wire [2:0] _7717;
    wire [2:0] _7716;
    wire _1759;
    wire _1760;
    wire _1757;
    wire _1761;
    wire [7:0] _1752;
    wire [7:0] _1751;
    wire [7:0] _1753;
    wire _1755;
    wire _1762;
    wire _1750;
    wire _1763;
    wire [7:0] _1745;
    wire _1747;
    wire _1738;
    wire _1734;
    wire _1735;
    wire _1732;
    wire _1736;
    wire _1739;
    wire _1731;
    wire _1740;
    wire _1728;
    wire _1724;
    wire _1725;
    wire _1722;
    wire _1726;
    wire _1729;
    wire _1720;
    wire [15:0] _1715;
    wire _1716;
    wire _1706;
    wire _1717;
    wire _1704;
    wire _1718;
    wire _1721;
    wire [1:0] _1703;
    reg _1741;
    wire _1701;
    wire _1699;
    wire _1702;
    wire _1742;
    wire _1692;
    wire _1691;
    wire _1693;
    wire _1694;
    wire _1695;
    wire [3:0] _1689;
    reg _1696;
    wire _1697;
    wire [15:0] _1681;
    wire [15:0] _1680;
    wire [15:0] _1682;
    wire [14:0] _1677;
    wire _1679;
    wire [15:0] _1684;
    wire _1686;
    reg [16:0] _1672;
    wire [15:0] _1661;
    wire [15:0] _1660;
    wire [15:0] _1662;
    wire [14:0] _1656;
    wire [14:0] _1655;
    wire _1653;
    wire _1654;
    wire [14:0] _1657;
    wire _1659;
    wire [15:0] _1664;
    wire [16:0] _1665;
    wire [16:0] _1666;
    reg [16:0] _1669;
    wire [16:0] _1673;
    wire _1674;
    wire _1675;
    wire [15:0] _1647;
    wire [14:0] _1645;
    wire [15:0] _1646;
    wire _1644;
    wire [15:0] _1648;
    wire _1650;
    reg [16:0] _1640;
    wire [16:0] _1633;
    wire [15:0] _1585;
    wire [14:0] _1582;
    wire [14:0] _1581;
    wire _1579;
    wire _1580;
    wire [14:0] _1583;
    wire [15:0] _1584;
    wire _1576;
    wire _1575;
    wire _1573;
    wire _1574;
    wire _1577;
    wire [15:0] _1586;
    wire [16:0] _1587;
    wire [16:0] _1634;
    reg [16:0] _1637;
    wire [16:0] _1641;
    wire [16:0] _1571;
    wire _1642;
    wire _1643;
    wire _1651;
    wire _1676;
    wire [1:0] _1567;
    reg [15:0] _1568;
    wire _1570;
    wire _1687;
    wire [7:0] _1561;
    wire _1563;
    wire _1564;
    wire _1560;
    wire _1565;
    wire [7:0] _1554;
    wire [7:0] _1552;
    wire [7:0] _1553;
    wire [7:0] _1555;
    wire _1557;
    wire _1558;
    wire _1566;
    wire _1688;
    wire _1698;
    wire _1743;
    wire _1744;
    wire _1748;
    wire _1749;
    wire f_fire2;
    wire [1:0] _1767;
    wire _1546;
    wire _1547;
    wire _1544;
    wire _1548;
    wire [7:0] _1539;
    wire [7:0] _1538;
    wire [7:0] _1540;
    wire _1542;
    wire _1549;
    wire _1537;
    wire _1550;
    wire _1321;
    wire _1318;
    wire _1304;
    wire _1301;
    wire _1302;
    wire _1303;
    wire f_valid3;
    wire [7:0] _1308;
    wire _1292;
    wire _1289;
    wire _1290;
    wire _1291;
    wire f_valid2;
    wire [7:0] _1296;
    wire [7:0] _1284;
    wire [7:0] _1275;
    wire [7:0] _1276;
    wire [7:0] _1285;
    wire [7:0] _1297;
    wire [7:0] f_relevant;
    wire [7:0] _1310;
    wire _1312;
    wire _1313;
    wire _1271;
    wire _1272;
    wire f_amb_now;
    wire _1315;
    wire _1319;
    wire _1322;
    wire [7:0] _1265;
    reg [7:0] _6788;
    wire [7:0] _6777;
    wire [7:0] _6772;
    wire [7:0] _6778;
    wire [7:0] _6768;
    wire [7:0] _6769;
    wire _6767;
    wire [7:0] _6770;
    wire _6766;
    wire [7:0] _6779;
    wire _6765;
    wire [7:0] _6780;
    wire [7:0] _6782;
    wire [7:0] _198;
    reg [7:0] x_o38;
    wire [7:0] _6789;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1532;
    wire _1534;
    wire _1525;
    wire _1521;
    wire _1522;
    wire _1519;
    wire _1523;
    wire _1526;
    wire [3:0] _1247;
    wire [3:0] _1246;
    wire [3:0] _1248;
    wire [15:0] _1242;
    wire _6794;
    wire _6793;
    wire _6795;
    wire _6792;
    wire _6796;
    wire _6791;
    wire _6797;
    wire [14:0] _6790;
    wire [15:0] _6798;
    wire [15:0] _200;
    reg [15:0] _1244;
    wire [3:0] _1245;
    wire [3:0] _1249;
    wire _1518;
    wire _1527;
    wire _1515;
    wire _1511;
    wire _1512;
    wire _1509;
    wire _1513;
    wire _1516;
    wire _1507;
    wire [15:0] _1502;
    wire _1503;
    wire _1493;
    wire _1504;
    wire _1491;
    wire _1505;
    wire _1508;
    wire [1:0] _1214;
    wire [1:0] _6801;
    wire _6800;
    wire [1:0] _6802;
    wire [1:0] _6803;
    wire [1:0] _201;
    reg [1:0] _1213;
    wire [1:0] _1490;
    reg _1528;
    wire _1488;
    reg [1:0] _6806;
    wire [1:0] _202;
    wire _6813;
    wire [1:0] _6808;
    wire [1:0] _6807;
    wire [1:0] _6809;
    wire [1:0] _6810;
    wire [1:0] _203;
    reg [1:0] _6814;
    wire [1:0] _204;
    wire [1:0] _6815;
    wire [1:0] _205;
    wire _1206;
    wire _1486;
    wire _1489;
    wire _1529;
    wire [5:0] _6817;
    wire [5:0] _6816;
    wire _6818;
    wire _6819;
    wire [7:0] _6820;
    wire [7:0] _206;
    reg [7:0] _1196;
    wire [7:0] _1197;
    wire [7:0] _1198;
    wire _1200;
    wire _1189;
    wire _1190;
    wire _1191;
    wire _1192;
    wire _6824;
    wire _6822;
    wire _6825;
    wire _6827;
    wire _6829;
    wire _207;
    reg _1188;
    wire _1193;
    wire f_flag15;
    wire [7:0] _7255;
    wire _7256;
    wire [7:0] _7213;
    wire [7:0] _7214;
    wire [15:0] _7215;
    wire [15:0] _7209;
    wire [14:0] _7207;
    wire [15:0] _7208;
    wire [15:0] _7210;
    wire [14:0] _7204;
    wire [15:0] _7205;
    wire [14:0] _7197;
    wire [15:0] _7198;
    wire [15:0] _7200;
    wire [14:0] _7194;
    wire [15:0] _7195;
    wire [14:0] _7187;
    wire [15:0] _7188;
    wire [15:0] _7190;
    wire [14:0] _7184;
    wire [15:0] _7185;
    wire [14:0] _7177;
    wire [15:0] _7178;
    wire [15:0] _7180;
    wire [14:0] _7174;
    wire [15:0] _7175;
    wire [14:0] _7167;
    wire [15:0] _7168;
    wire [15:0] _7170;
    wire [14:0] _7164;
    wire [15:0] _7165;
    wire [14:0] _7157;
    wire [15:0] _7158;
    wire [15:0] _7160;
    wire [14:0] _7154;
    wire [15:0] _7155;
    wire [14:0] _7147;
    wire [15:0] _7148;
    wire [15:0] _7150;
    wire [14:0] _7144;
    wire [15:0] _7145;
    wire [14:0] _7137;
    wire [15:0] _7138;
    wire [15:0] _7140;
    wire [14:0] _7134;
    wire [15:0] _7135;
    wire [15:0] _7130;
    wire [15:0] _7131;
    wire _7132;
    wire [15:0] _7141;
    wire _7142;
    wire [15:0] _7151;
    wire _7152;
    wire [15:0] _7161;
    wire _7162;
    wire [15:0] _7171;
    wire _7172;
    wire [15:0] _7181;
    wire _7182;
    wire [15:0] _7191;
    wire _7192;
    wire [15:0] _7201;
    wire _7202;
    wire [15:0] _7211;
    wire [7:0] _7125;
    wire [6:0] _7122;
    wire [7:0] _7124;
    wire [7:0] _7126;
    wire [6:0] _7119;
    wire [7:0] _7121;
    wire [6:0] _7112;
    wire [7:0] _7114;
    wire [7:0] _7116;
    wire [6:0] _7109;
    wire [7:0] _7111;
    wire [6:0] _7102;
    wire [7:0] _7104;
    wire [7:0] _7106;
    wire [6:0] _7099;
    wire [7:0] _7101;
    wire [6:0] _7092;
    wire [7:0] _7094;
    wire [7:0] _7096;
    wire [6:0] _7089;
    wire [7:0] _7091;
    wire [6:0] _7082;
    wire [7:0] _7084;
    wire [7:0] _7086;
    wire [6:0] _7079;
    wire [7:0] _7081;
    wire [6:0] _7072;
    wire [7:0] _7074;
    wire [7:0] _7076;
    wire [6:0] _7069;
    wire [7:0] _7071;
    wire [6:0] _7062;
    wire [7:0] _7064;
    wire [7:0] _7066;
    wire [6:0] _7059;
    wire [7:0] _7061;
    wire [6:0] _7052;
    wire [7:0] _7054;
    wire [7:0] _7056;
    wire [6:0] _7049;
    wire [7:0] _7051;
    reg [7:0] _7045;
    wire _6857;
    wire [7:0] _7046;
    wire [7:0] _6856;
    wire [7:0] _7047;
    wire _7048;
    wire [7:0] _7057;
    wire _7058;
    wire [7:0] _7067;
    wire _7068;
    wire [7:0] _7077;
    wire _7078;
    wire [7:0] _7087;
    wire _7088;
    wire [7:0] _7097;
    wire _7098;
    wire [7:0] _7107;
    wire _7108;
    wire [7:0] _7117;
    wire _7118;
    wire [7:0] _7127;
    wire [15:0] _7128;
    wire _6850;
    wire [15:0] _6853;
    wire _7219;
    wire [15:0] _7221;
    wire [15:0] _7217;
    wire [15:0] _7222;
    wire [15:0] _208;
    reg [15:0] _5591;
    wire _7246;
    wire _7242;
    wire _7240;
    wire _7238;
    wire _7241;
    wire _7243;
    reg _7235;
    wire _7232;
    wire _7236;
    wire _7227;
    reg _7230;
    wire _7237;
    wire _7244;
    wire _7248;
    wire _7250;
    wire _209;
    reg _6848;
    wire [15:0] _6854;
    reg [15:0] _7216;
    wire _7254;
    wire _7252;
    wire _7257;
    wire _6840;
    wire _6841;
    reg _6844;
    wire _6836;
    reg _6839;
    wire _6835;
    wire _6845;
    wire _7258;
    wire [1:0] _6831;
    wire _6833;
    wire _1180;
    wire _1181;
    wire _1182;
    wire _1183;
    wire _6830;
    wire _6834;
    wire _7260;
    wire _210;
    reg _1179;
    wire _1184;
    wire _1172;
    wire _1173;
    wire _1174;
    wire _1175;
    wire _7289;
    wire _7290;
    wire _7291;
    wire _7292;
    wire _7294;
    wire _7296;
    wire _211;
    reg _1171;
    wire _1176;
    wire [2:0] _7300;
    wire [3:0] _7297;
    wire _7299;
    wire [2:0] _7301;
    wire [2:0] _7302;
    wire [2:0] _212;
    reg [2:0] _1164;
    wire [1:0] _1165;
    wire _1167;
    wire _1168;
    wire _1185;
    reg [7:0] _7311;
    wire [7:0] _7303;
    wire [7:0] _7305;
    wire [7:0] _213;
    reg [7:0] x_o13;
    wire [7:0] _7312;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1156;
    wire [7:0] _1157;
    wire [7:0] _1158;
    wire _1160;
    wire _1151;
    wire _1152;
    wire _1153;
    wire _1154;
    wire [31:0] _7358;
    wire _7359;
    wire [15:0] _7353;
    wire [15:0] _7354;
    wire [15:0] _7355;
    wire _7357;
    wire _7360;
    wire _7328;
    wire _7329;
    wire _7331;
    wire _7332;
    wire _7333;
    wire _7334;
    wire _7336;
    wire _215;
    reg g_crc_bad;
    wire _7330;
    wire _7347;
    wire [5:0] _7345;
    wire _7346;
    wire _7348;
    wire _7349;
    wire _7350;
    wire _7351;
    wire _7352;
    wire _7340;
    wire _7338;
    wire _7337;
    wire _7339;
    wire _7341;
    wire _216;
    reg g_resid_chk;
    wire _7361;
    wire _7363;
    wire _7365;
    wire _217;
    reg _1150;
    wire _1155;
    wire f_flag13;
    wire _1143;
    wire _1144;
    wire _1145;
    wire _1146;
    wire _1147;
    wire _1133;
    wire _1134;
    wire _1135;
    wire _1136;
    wire _7369;
    wire _7367;
    wire _7370;
    wire _7372;
    wire _7374;
    wire _218;
    reg _1132;
    wire _1137;
    wire _1125;
    wire _1126;
    wire _1127;
    wire _1128;
    wire _7403;
    wire _7404;
    wire _7405;
    wire _7406;
    wire _7408;
    wire _7410;
    wire _219;
    reg _1124;
    wire _1129;
    wire _1117;
    wire _1118;
    wire _1119;
    wire _1120;
    wire _7457;
    wire [15:0] _7451;
    wire [15:0] _7452;
    wire [15:0] _7453;
    wire _7455;
    wire _7458;
    wire _7426;
    wire _7427;
    wire _7429;
    wire _7430;
    wire _7431;
    wire _7432;
    wire _7434;
    wire _220;
    reg g_crc_bad_0;
    wire _7428;
    wire _7445;
    wire _7444;
    wire _7446;
    wire _7447;
    wire _7448;
    wire _7449;
    wire _7450;
    wire _7438;
    wire _7436;
    wire _7435;
    wire _7437;
    wire _7439;
    wire _221;
    reg g_resid_chk_0;
    wire _7459;
    wire _7461;
    wire _7463;
    wire _222;
    reg _1116;
    wire _1121;
    wire _1109;
    wire _1110;
    wire _1111;
    wire _1112;
    wire _1113;
    wire [5:0] _7465;
    wire [5:0] _7464;
    wire _7466;
    wire _7467;
    wire [7:0] _7468;
    wire [7:0] _223;
    reg [7:0] _1099;
    wire [7:0] _1096;
    wire [7:0] _1100;
    wire _7470;
    wire [7:0] _7471;
    wire [7:0] _7472;
    wire [7:0] _224;
    reg [7:0] _1091;
    wire [6:0] _1092;
    wire [7:0] _1093;
    wire _1088;
    wire [7:0] _1094;
    wire [7:0] _1095;
    wire [7:0] _1101;
    wire f_match_a;
    wire _1084;
    wire _1082;
    wire _1080;
    wire _1078;
    wire _1076;
    wire _1074;
    wire _1072;
    reg [7:0] _7575;
    wire _7489;
    wire _7487;
    wire _7490;
    wire _7491;
    wire [7:0] _7567;
    wire [7:0] _7569;
    wire [7:0] _225;
    reg [7:0] x_o20;
    wire [7:0] _7576;
    wire [7:0] x_v20;
    wire _1071;
    wire _1073;
    wire _1075;
    wire _1077;
    wire _1079;
    wire _1081;
    wire _1083;
    wire _1085;
    reg _7584;
    wire _7481;
    wire _7479;
    wire _7478;
    wire _7480;
    wire _7482;
    wire _7475;
    wire _7474;
    wire _7476;
    wire _7483;
    wire _7484;
    wire _7485;
    wire _7578;
    wire _227;
    reg x_o19;
    wire _7585;
    wire x_v19;
    wire _1086;
    wire _1069;
    wire _1067;
    wire _1065;
    wire _1063;
    wire _1061;
    wire _1059;
    wire _1057;
    wire _1056;
    wire _1058;
    wire _1060;
    wire _1062;
    wire _1064;
    wire _1066;
    wire _1068;
    wire _1070;
    wire _1055;
    wire f_flag6;
    wire [4:0] _7627;
    wire [4:0] _7625;
    wire [4:0] _7628;
    wire [4:0] _7621;
    wire [4:0] _7622;
    wire _7617;
    wire _7611;
    wire _7612;
    wire _7600;
    wire _7599;
    wire _7601;
    wire _7590;
    wire _7595;
    wire _7602;
    wire _7587;
    wire _7586;
    wire _7588;
    wire _7589;
    wire _7604;
    wire _229;
    reg _7598;
    wire _7613;
    wire _7610;
    wire _7614;
    wire _7607;
    wire _7608;
    wire _7225;
    wire _7223;
    wire _7224;
    wire _7226;
    wire _7591;
    reg _7594;
    wire _7605;
    wire _7606;
    wire _7609;
    wire _7615;
    wire _230;
    wire _7618;
    wire _7616;
    wire _7619;
    wire [4:0] _7630;
    reg [4:0] _7633;
    wire [4:0] f_rx_rc;
    wire _3673;
    wire _3674;
    wire _7635;
    wire _6367;
    wire _6368;
    wire _7636;
    wire _7639;
    wire _232;
    reg _3671;
    wire _3675;
    wire _3655;
    wire _3653;
    wire _7646;
    wire _7642;
    wire _7640;
    wire _7641;
    wire _7643;
    wire _7647;
    wire f_rx_push;
    wire _3654;
    wire _3656;
    wire _7623;
    wire [4:0] _7629;
    wire [4:0] _7648;
    reg [4:0] _7651;
    wire [4:0] f_rx_used;
    wire _1049;
    wire _1054;
    wire _1032;
    reg [7:0] _7693;
    wire [2:0] _7681;
    wire _7683;
    wire _7678;
    wire _7679;
    wire _7680;
    wire _7684;
    wire [7:0] _7685;
    wire [7:0] _7686;
    wire [6:0] _7672;
    wire [7:0] _7673;
    wire [3:0] _7668;
    wire [7:0] _7669;
    wire [5:0] _7665;
    wire [7:0] _7666;
    wire [6:0] _7662;
    wire [7:0] _7663;
    wire [1:0] _4369;
    wire _4367;
    wire [1:0] _4370;
    reg [7:0] _7671;
    wire [7:0] _7674;
    wire _7660;
    wire _7659;
    wire _7658;
    wire _7657;
    wire _7656;
    wire _7655;
    wire _7654;
    wire _7653;
    wire [7:0] _7661;
    wire _7036;
    wire _7037;
    wire [1:0] _7038;
    wire [3:0] _7039;
    wire [7:0] _7040;
    wire [7:0] _7041;
    wire [7:0] _7035;
    wire [7:0] _7042;
    reg [7:0] _7675;
    wire [7:0] _7676;
    wire _7652;
    wire [7:0] _7687;
    wire [7:0] _235;
    reg [7:0] x_o11;
    wire [7:0] _7694;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1031;
    wire _1030;
    reg _7714;
    wire f_tx_head_mark;
    wire [8:0] _7705;
    wire _7706;
    wire _1046;
    wire _1047;
    wire _7702;
    wire _7701;
    wire _7703;
    wire _7707;
    wire _7698;
    wire _7696;
    wire _7699;
    wire _7700;
    wire _7708;
    wire _237;
    reg x_o18;
    wire _7715;
    wire f_tx_last;
    wire x_v18;
    wire _1479;
    wire _1478;
    wire _1480;
    wire _1481;
    wire _1482;
    wire [3:0] _1476;
    reg _1483;
    wire _1484;
    wire [15:0] _1468;
    wire [15:0] _1467;
    wire [15:0] _1469;
    wire [14:0] _1464;
    wire _1466;
    wire [15:0] _1471;
    wire _1473;
    reg [16:0] _1459;
    wire [15:0] _1448;
    wire [15:0] _1447;
    wire [15:0] _1449;
    wire [14:0] _1443;
    wire [14:0] _1442;
    wire _1440;
    wire _1441;
    wire [14:0] _1444;
    wire _1446;
    wire [15:0] _1451;
    wire [16:0] _1452;
    wire [16:0] _1453;
    reg [16:0] _1456;
    wire [16:0] _1460;
    wire _1461;
    wire _1462;
    wire [15:0] _1434;
    wire [14:0] _1432;
    wire [15:0] _1433;
    wire _1431;
    wire [15:0] _1435;
    wire _1437;
    reg [16:0] _1427;
    wire [16:0] _1420;
    wire [15:0] _1372;
    wire [14:0] _1369;
    wire [14:0] _1368;
    wire _1366;
    wire _1367;
    wire [14:0] _1370;
    wire [15:0] _1371;
    wire _1363;
    wire _1362;
    wire _1360;
    wire _1361;
    wire _1364;
    wire [15:0] _1373;
    wire [16:0] _1374;
    wire [16:0] _1421;
    reg [16:0] _1424;
    wire [16:0] _1428;
    wire [16:0] _1358;
    wire _1429;
    wire _1430;
    wire _1438;
    wire _1463;
    reg [15:0] _7751;
    wire [15:0] _7742;
    wire _7735;
    wire [15:0] _7736;
    wire [15:0] _7732;
    wire _7728;
    wire _7729;
    wire _7730;
    wire [15:0] _7733;
    wire _7725;
    wire _7726;
    wire [15:0] _7737;
    wire _7723;
    wire _7724;
    wire [15:0] _7743;
    wire [15:0] _7745;
    wire [15:0] _239;
    reg [15:0] x_o8;
    wire [15:0] _7752;
    wire [15:0] x_v8;
    reg [15:0] _7975;
    reg [3:0] _1821;
    wire _1807;
    wire [3:0] _1809;
    wire _1804;
    wire [3:0] _1806;
    wire _1810;
    wire [3:0] _1811;
    wire _1799;
    wire [3:0] _1801;
    wire _1796;
    wire [3:0] _1798;
    wire _1802;
    wire [3:0] _1803;
    wire _1812;
    wire [3:0] _1813;
    wire _1789;
    wire [3:0] _1791;
    wire _1786;
    wire [3:0] _1788;
    wire _1792;
    wire [3:0] _1793;
    wire _1781;
    wire [3:0] _1783;
    wire [7:0] _1776;
    wire [7:0] _1775;
    wire _1773;
    wire _1774;
    wire [7:0] _1777;
    wire _1778;
    wire [3:0] _1780;
    wire _1784;
    wire [3:0] _1785;
    wire _1794;
    wire [3:0] _1795;
    wire _1814;
    wire [3:0] _1815;
    reg [3:0] _1818;
    wire [3:0] f_adjage3;
    reg [3:0] _1713;
    wire _1624;
    wire [3:0] _1626;
    wire _1621;
    wire [3:0] _1623;
    wire _1627;
    wire [3:0] _1628;
    wire _1616;
    wire [3:0] _1618;
    wire _1613;
    wire [3:0] _1615;
    wire _1619;
    wire [3:0] _1620;
    wire _1629;
    wire [3:0] _1630;
    wire _1606;
    wire [3:0] _1608;
    wire _1603;
    wire [3:0] _1605;
    wire _1609;
    wire [3:0] _1610;
    wire _1598;
    wire [3:0] _1600;
    wire [7:0] _1593;
    reg [127:0] _7769;
    wire [127:0] _7765;
    wire [127:0] _7762;
    wire [127:0] _7763;
    wire _7758;
    wire _7756;
    wire _7759;
    wire [127:0] _7760;
    wire _7755;
    wire [127:0] _7761;
    wire _7754;
    wire [127:0] _7764;
    wire _7753;
    wire [127:0] _7766;
    wire [127:0] _241;
    reg [127:0] x_o4;
    wire [127:0] _7770;
    wire [127:0] x_v4;
    wire [7:0] _1592;
    wire _1590;
    wire _1591;
    wire [7:0] _1594;
    wire _1595;
    wire [3:0] _1597;
    wire _1601;
    wire [3:0] _1602;
    wire _1611;
    wire [3:0] _1612;
    wire _1631;
    wire [3:0] _1632;
    reg [3:0] _1710;
    wire [3:0] f_adjage2;
    reg [3:0] _1500;
    wire _1411;
    wire [3:0] _1413;
    wire _1408;
    wire [3:0] _1410;
    wire _1414;
    wire [3:0] _1415;
    wire _1403;
    wire [3:0] _1405;
    wire _1400;
    wire [3:0] _1402;
    wire _1406;
    wire [3:0] _1407;
    wire _1416;
    wire [3:0] _1417;
    wire _1393;
    wire [3:0] _1395;
    wire _1390;
    wire [3:0] _1392;
    wire _1396;
    wire [3:0] _1397;
    wire _1385;
    wire [3:0] _1387;
    wire [7:0] _1380;
    reg [127:0] _7787;
    wire [127:0] _7783;
    wire [127:0] _7780;
    wire [127:0] _7781;
    wire _7776;
    wire _7774;
    wire _7777;
    wire [127:0] _7778;
    wire _7773;
    wire [127:0] _7779;
    wire _7772;
    wire [127:0] _7782;
    wire _7771;
    wire [127:0] _7784;
    wire [127:0] _243;
    reg [127:0] x_o5;
    wire [127:0] _7788;
    wire [127:0] x_v5;
    wire [7:0] _1379;
    wire _1377;
    wire _1378;
    wire [7:0] _1381;
    wire _1382;
    wire [3:0] _1384;
    wire _1388;
    wire [3:0] _1389;
    wire _1398;
    wire [3:0] _1399;
    wire _1418;
    wire [3:0] _1419;
    reg [3:0] _1497;
    wire [3:0] f_adjage1;
    reg [3:0] _1225;
    wire [3:0] _956;
    wire [3:0] _953;
    wire [3:0] _950;
    reg [3:0] _7802;
    wire [3:0] _7794;
    wire _7791;
    wire [3:0] _7792;
    wire _7790;
    wire [3:0] _7795;
    wire _7789;
    wire [3:0] _7796;
    wire [3:0] _245;
    reg [3:0] x_o37;
    wire [3:0] _7803;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
    wire _945;
    wire _946;
    wire _943;
    wire _947;
    wire _948;
    wire [3:0] _951;
    wire _940;
    wire _941;
    wire _939;
    wire _942;
    wire [3:0] _954;
    wire _936;
    wire _935;
    wire _937;
    wire _938;
    wire [3:0] _957;
    wire _932;
    wire _933;
    wire [3:0] _958;
    wire _930;
    wire [3:0] _959;
    wire [3:0] _926;
    wire [3:0] _923;
    wire [3:0] _920;
    reg [3:0] _7817;
    wire [3:0] _7809;
    wire _7806;
    wire [3:0] _7807;
    wire _7805;
    wire [3:0] _7810;
    wire _7804;
    wire [3:0] _7811;
    wire [3:0] _247;
    reg [3:0] x_o36;
    wire [3:0] _7818;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
    wire _915;
    wire _916;
    wire _913;
    wire _917;
    wire _918;
    wire [3:0] _921;
    wire _910;
    wire _911;
    wire _909;
    wire _912;
    wire [3:0] _924;
    wire _906;
    wire _905;
    wire _907;
    wire _908;
    wire [3:0] _927;
    wire _902;
    wire _903;
    wire [3:0] _928;
    wire _900;
    wire [3:0] _929;
    wire _960;
    wire [3:0] _961;
    wire [3:0] _894;
    wire [3:0] _891;
    wire [3:0] _888;
    reg [3:0] _7832;
    wire [3:0] _7824;
    wire _7821;
    wire [3:0] _7822;
    wire _7820;
    wire [3:0] _7825;
    wire _7819;
    wire [3:0] _7826;
    wire [3:0] _249;
    reg [3:0] x_o35;
    wire [3:0] _7833;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _883;
    wire _884;
    wire _881;
    wire _885;
    wire _886;
    wire [3:0] _889;
    wire _878;
    wire _879;
    wire _877;
    wire _880;
    wire [3:0] _892;
    wire _874;
    wire _873;
    wire _875;
    wire _876;
    wire [3:0] _895;
    wire _870;
    wire _871;
    wire [3:0] _896;
    wire _868;
    wire [3:0] _897;
    wire [3:0] _864;
    wire [3:0] _861;
    wire [3:0] _858;
    reg [3:0] _7847;
    wire [3:0] _7839;
    wire _7836;
    wire [3:0] _7837;
    wire _7835;
    wire [3:0] _7840;
    wire _7834;
    wire [3:0] _7841;
    wire [3:0] _251;
    reg [3:0] x_o34;
    wire [3:0] _7848;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _853;
    wire _854;
    wire _851;
    wire _855;
    wire _856;
    wire [3:0] _859;
    wire _848;
    wire _849;
    wire _847;
    wire _850;
    wire [3:0] _862;
    wire _844;
    wire _843;
    wire _845;
    wire _846;
    wire [3:0] _865;
    wire _840;
    wire _841;
    wire [3:0] _866;
    wire _838;
    wire [3:0] _867;
    wire _898;
    wire [3:0] _899;
    wire _962;
    wire [3:0] _963;
    wire [3:0] _830;
    wire [3:0] _827;
    wire [3:0] _824;
    reg [3:0] _7862;
    wire [3:0] _7854;
    wire _7851;
    wire [3:0] _7852;
    wire _7850;
    wire [3:0] _7855;
    wire _7849;
    wire [3:0] _7856;
    wire [3:0] _253;
    reg [3:0] x_o33;
    wire [3:0] _7863;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
    wire _819;
    wire _820;
    wire _817;
    wire _821;
    wire _822;
    wire [3:0] _825;
    wire _814;
    wire _815;
    wire _813;
    wire _816;
    wire [3:0] _828;
    wire _810;
    wire _809;
    wire _811;
    wire _812;
    wire [3:0] _831;
    wire _806;
    wire _807;
    wire [3:0] _832;
    wire _804;
    wire [3:0] _833;
    wire [3:0] _800;
    wire [3:0] _797;
    wire [3:0] _794;
    reg [3:0] _7877;
    wire [3:0] _7869;
    wire _7866;
    wire [3:0] _7867;
    wire _7865;
    wire [3:0] _7870;
    wire _7864;
    wire [3:0] _7871;
    wire [3:0] _255;
    reg [3:0] x_o32;
    wire [3:0] _7878;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _789;
    wire _790;
    wire _787;
    wire _791;
    wire _792;
    wire [3:0] _795;
    wire _784;
    wire _785;
    wire _783;
    wire _786;
    wire [3:0] _798;
    wire _780;
    wire _779;
    wire _781;
    wire _782;
    wire [3:0] _801;
    wire _776;
    wire _777;
    wire [3:0] _802;
    wire _774;
    wire [3:0] _803;
    wire _834;
    wire [3:0] _835;
    wire [3:0] _768;
    wire [3:0] _765;
    wire [3:0] _762;
    reg [3:0] _7892;
    wire [3:0] _7884;
    wire _7881;
    wire [3:0] _7882;
    wire _7880;
    wire [3:0] _7885;
    wire _7879;
    wire [3:0] _7886;
    wire [3:0] _257;
    reg [3:0] x_o31;
    wire [3:0] _7893;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _757;
    wire _758;
    wire _755;
    wire _759;
    wire _760;
    wire [3:0] _763;
    wire _752;
    wire _753;
    wire _751;
    wire _754;
    wire [3:0] _766;
    wire _748;
    wire _747;
    wire _749;
    wire _750;
    wire [3:0] _769;
    wire _744;
    wire _745;
    wire [3:0] _770;
    wire _742;
    wire [3:0] _771;
    wire [3:0] _738;
    wire [3:0] _735;
    wire [3:0] _732;
    reg [3:0] _7907;
    wire [3:0] _7899;
    wire _7896;
    wire [3:0] _7897;
    wire _7895;
    wire [3:0] _7900;
    wire _7894;
    wire [3:0] _7901;
    wire [3:0] _259;
    reg [3:0] x_o30;
    wire [3:0] _7908;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _718;
    wire _719;
    wire _716;
    wire _720;
    wire _730;
    wire [3:0] _733;
    wire _713;
    wire _714;
    wire _712;
    wire _715;
    wire [3:0] _736;
    wire _709;
    wire _708;
    wire _710;
    wire _711;
    wire [3:0] _739;
    wire _695;
    wire _696;
    wire [3:0] _740;
    wire [7:0] _691;
    reg [127:0] _7925;
    wire [127:0] _7921;
    wire [127:0] _7918;
    wire [127:0] _7919;
    reg [127:0] _672;
    wire [127:0] _673;
    wire _7914;
    wire _7912;
    wire _7915;
    wire [127:0] _7916;
    wire _7911;
    wire [127:0] _7917;
    wire _7910;
    wire [127:0] _7920;
    wire _7909;
    wire [127:0] _7922;
    wire [127:0] _261;
    reg [127:0] x_o6;
    wire [127:0] _7926;
    wire [127:0] x_v6;
    wire [7:0] _690;
    wire _688;
    wire _665;
    wire _689;
    wire [7:0] _692;
    wire _693;
    wire [3:0] _741;
    wire _772;
    wire [3:0] _773;
    wire _836;
    wire [3:0] _837;
    wire _964;
    wire [3:0] _965;
    reg [3:0] _1222;
    wire [3:0] f_adjage0;
    reg [3:0] _7739;
    wire [3:0] _7741;
    wire [15:0] _7966;
    wire _7962;
    wire [15:0] _7963;
    wire [15:0] _7959;
    wire _7955;
    wire _7956;
    wire [8:0] _727;
    wire _728;
    wire [5:0] _724;
    wire _726;
    reg [8:0] _7936;
    wire [8:0] _7927;
    wire [8:0] _7928;
    wire [8:0] _7930;
    wire [8:0] _263;
    reg [8:0] x_o21;
    wire [8:0] _7937;
    wire [8:0] x_v21;
    wire [2:0] _721;
    wire _723;
    reg f_tick;
    wire _7957;
    wire [15:0] _7960;
    reg [2:0] _7948;
    wire [2:0] _7939;
    wire [2:0] _7940;
    wire [2:0] _7942;
    wire [2:0] _265;
    reg [2:0] x_o48;
    wire [2:0] _7949;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _7952;
    wire [1:0] _703;
    wire _705;
    wire _706;
    wire _701;
    wire _698;
    wire _699;
    wire _702;
    wire f_pre_fix;
    wire _7953;
    wire [15:0] _7964;
    wire _7950;
    wire _7951;
    wire [15:0] _7967;
    wire [15:0] _7969;
    wire [15:0] _267;
    reg [15:0] x_o9;
    wire [15:0] _7976;
    wire [15:0] x_v9;
    wire [1:0] _1354;
    reg [15:0] _1355;
    wire _1357;
    wire _1474;
    wire [1:0] _641;
    wire [3:0] _642;
    wire [7:0] _643;
    reg [7:0] _7993;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7983;
    wire [7:0] _7984;
    wire [7:0] _7985;
    wire [7:0] f_watch;
    wire [7:0] _7980;
    wire [7:0] _7981;
    wire [7:0] _7986;
    wire _7977;
    wire _7978;
    wire [7:0] _7987;
    reg [7:0] _7990;
    wire [7:0] _7994;
    wire [7:0] f_kept;
    wire [7:0] _644;
    reg [7:0] _637;
    reg [7:0] _575;
    wire [7:0] _638;
    wire [7:0] f_chg_now;
    reg [7:0] _10485;
    reg [5:0] _10465;
    wire [5:0] _10461;
    wire [5:0] _10458;
    reg [5:0] _8002;
    wire [5:0] _7995;
    wire [5:0] _7996;
    wire [5:0] _270;
    reg [5:0] x_o47;
    wire [5:0] _8003;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _10455;
    wire [5:0] _10456;
    wire [5:0] _10457;
    wire [5:0] _10459;
    wire [5:0] _10448;
    wire [5:0] _10447;
    wire _6306;
    wire _6304;
    reg _8014;
    wire _8005;
    wire _8004;
    wire _8006;
    wire _8008;
    wire _272;
    reg x_o55;
    wire _8015;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _6303;
    wire _6291;
    wire [6:0] _6285;
    wire _6284;
    wire [7:0] _6286;
    wire [7:0] _6283;
    wire [7:0] _6282;
    reg _8026;
    wire _6300;
    wire _6298;
    wire _6299;
    wire _6301;
    wire _6295;
    wire _6292;
    wire _6293;
    wire _6296;
    wire _6297;
    wire f_cmp_c1;
    wire _8017;
    wire _8016;
    wire _8018;
    wire _8020;
    wire _274;
    reg x_o54;
    wire _8027;
    wire f_cmp_c;
    wire x_v54;
    wire _6277;
    wire _6274;
    wire _6273;
    wire _6275;
    wire _6271;
    wire _6276;
    wire _6278;
    wire [8:0] _6279;
    wire _6261;
    wire _6259;
    wire _6262;
    wire [1:0] _6263;
    wire [3:0] _6264;
    wire [7:0] _6265;
    wire [7:0] _6256;
    wire [7:0] _6253;
    wire [7:0] _6252;
    wire [7:0] _6254;
    wire _6246;
    wire _6247;
    wire [1:0] _6248;
    wire [3:0] _6249;
    wire [7:0] _6250;
    wire [7:0] _6251;
    wire [2:0] _6245;
    reg [7:0] _6255;
    wire [7:0] f_cmp_b;
    wire [7:0] _6266;
    wire [8:0] _6267;
    wire [7:0] _6241;
    wire [7:0] _6240;
    wire _6238;
    wire _6236;
    wire _6237;
    wire _6239;
    wire [7:0] _6242;
    reg [7:0] _8071;
    wire [2:0] _8062;
    wire _8064;
    wire _8059;
    wire _8060;
    wire _8061;
    wire _8065;
    wire [7:0] _8066;
    wire [7:0] _8067;
    wire [7:0] _8028;
    wire _8032;
    wire [7:0] _8033;
    wire [7:0] _8034;
    wire [7:0] _276;
    reg [7:0] _8030;
    wire [7:0] _8054;
    wire _8039;
    wire [7:0] _8040;
    wire [7:0] _8041;
    wire [7:0] _277;
    reg [7:0] _8037;
    wire _8052;
    wire [7:0] _8055;
    wire [7:0] _8051;
    wire [1:0] _8048;
    wire [1:0] _8046;
    wire [1:0] _8045;
    wire [1:0] _8044;
    wire [1:0] _8043;
    reg [1:0] _8047;
    wire [1:0] _8049;
    reg [7:0] _8056;
    wire [7:0] _8057;
    wire _8042;
    wire [7:0] _8068;
    wire [7:0] _278;
    reg [7:0] x_o16;
    wire [7:0] _8072;
    wire [7:0] x_v16;
    wire _8079;
    wire _8081;
    wire _8083;
    wire _8085;
    wire _280;
    reg f_tb_ok;
    wire _6230;
    wire _6231;
    wire [1:0] _6232;
    wire [3:0] _6233;
    wire [7:0] _6234;
    wire _3329;
    wire _3262;
    wire _3263;
    wire _2286;
    wire _2281;
    wire _8118;
    wire _8120;
    wire _281;
    reg _2270;
    wire _2266;
    wire _2276;
    wire _10207;
    wire _10208;
    wire _10209;
    wire [1:0] _10212;
    wire _10200;
    wire _10201;
    wire _10202;
    wire _10203;
    wire [1:0] _10205;
    wire [2:0] _10186;
    wire [2:0] _10183;
    wire _10179;
    wire _10177;
    wire _10178;
    wire _10180;
    wire [2:0] _10184;
    wire _10175;
    wire [2:0] _10187;
    wire _10188;
    wire [2:0] _10169;
    wire _10165;
    wire _10163;
    wire _10164;
    wire _10166;
    wire [2:0] _10170;
    wire _10161;
    wire [2:0] _10172;
    wire _10173;
    wire _10189;
    wire _10190;
    wire _10191;
    wire _10157;
    wire _10155;
    wire _10158;
    wire [15:0] _10150;
    wire _10151;
    wire _10148;
    wire _10152;
    wire _10146;
    wire _10144;
    wire _10145;
    wire _10147;
    wire _10153;
    wire _10159;
    wire _10192;
    wire [1:0] _10194;
    wire [1:0] _10196;
    wire [1:0] _10140;
    wire _10134;
    wire [1:0] _10136;
    wire [1:0] _10138;
    wire [1:0] _10141;
    wire [1:0] _10143;
    wire _3052;
    wire _3049;
    wire [13:0] _3040;
    wire [15:0] _3041;
    wire [14:0] _3037;
    wire [15:0] _3038;
    wire [15:0] _3042;
    wire [14:0] _3034;
    wire [15:0] _3035;
    wire _3032;
    wire [15:0] _3043;
    reg [15:0] _3046;
    wire _3047;
    wire _3031;
    wire _3048;
    wire _3050;
    wire _3053;
    wire _10086;
    wire _10084;
    wire _10082;
    wire _10083;
    wire _10085;
    wire _10087;
    wire _10080;
    wire _10081;
    wire _10088;
    wire _10089;
    wire _5989;
    wire _5990;
    wire [2:0] _3100;
    wire [2:0] _10059;
    wire [2:0] _10060;
    wire [2:0] _10055;
    wire _10051;
    wire _10049;
    wire _10050;
    wire _10052;
    wire [2:0] _10056;
    wire _10047;
    wire [2:0] _10061;
    wire [2:0] _10062;
    wire [2:0] _10041;
    wire [2:0] _10042;
    wire [2:0] _10037;
    wire _10033;
    wire _10031;
    wire _10032;
    wire _10034;
    wire [2:0] _10038;
    wire _10029;
    wire [2:0] _10043;
    wire [2:0] _10044;
    wire _3179;
    wire _10014;
    wire _10007;
    wire _282;
    wire _5862;
    wire _5856;
    wire _5855;
    wire _5857;
    wire _5858;
    wire _5859;
    wire _5860;
    wire [4:0] _9637;
    wire [4:0] _9635;
    wire [4:0] _9638;
    wire _5617;
    wire _6933;
    wire _6930;
    wire _8126;
    wire _283;
    reg _6091;
    wire _6931;
    wire _5610;
    wire _5609;
    wire _5611;
    wire _5612;
    wire _5613;
    wire _5605;
    wire _5604;
    wire _5606;
    wire _5607;
    wire _5608;
    wire _5614;
    wire _5600;
    wire _5601;
    wire _2855;
    wire [2:0] _2849;
    wire _2844;
    wire g_tx_bit;
    wire _2845;
    wire _2846;
    wire _2847;
    wire [2:0] _2850;
    wire _2852;
    wire _2853;
    wire _2815;
    wire _2814;
    wire _2816;
    wire _2854;
    wire _2856;
    reg _2859;
    wire _2801;
    wire _2802;
    wire _2791;
    wire [5:0] _2778;
    wire _2783;
    wire _2784;
    wire [9:0] _2775;
    wire [9:0] _2774;
    wire _2776;
    wire _2777;
    wire _2785;
    wire _2751;
    wire _9624;
    wire _9625;
    wire _9626;
    wire [1:0] _9629;
    wire _9617;
    wire _9618;
    wire _9619;
    wire _9620;
    wire [1:0] _9622;
    wire [2:0] _9603;
    wire [2:0] _9600;
    wire _9596;
    wire _9594;
    wire _9595;
    wire _9597;
    wire [2:0] _9601;
    wire _9592;
    wire [2:0] _9604;
    wire _9605;
    wire [2:0] _9586;
    wire _9582;
    wire _9580;
    wire _9581;
    wire _9583;
    wire [2:0] _9587;
    wire _9578;
    wire [2:0] _9589;
    wire _9590;
    wire _9606;
    wire _9607;
    wire _9608;
    wire _9574;
    wire _9572;
    wire _9575;
    wire [15:0] _9567;
    wire _9568;
    wire _9565;
    wire _9569;
    wire _9563;
    wire _9561;
    wire _9562;
    wire _9564;
    wire _9570;
    wire _9576;
    wire _9609;
    wire [1:0] _9611;
    wire [1:0] _9613;
    wire [1:0] _9557;
    wire _9551;
    wire [1:0] _9553;
    wire [1:0] _9555;
    wire [1:0] _9558;
    wire _8158;
    wire _8159;
    wire _284;
    reg _8129;
    wire _8171;
    wire _8169;
    wire _8170;
    reg _8172;
    wire _8173;
    wire _8174;
    wire _8166;
    wire _8163;
    wire _8160;
    wire _8161;
    wire _8164;
    wire _8165;
    wire _8167;
    wire _8175;
    wire _8177;
    wire _8179;
    wire _8181;
    wire _8183;
    wire _285;
    reg f_lane0_out;
    wire _4464;
    wire _4465;
    wire _2692;
    wire _2689;
    wire [13:0] _2680;
    wire [15:0] _2681;
    wire [14:0] _2677;
    wire [15:0] _2678;
    wire [15:0] _2682;
    wire [14:0] _2674;
    wire [15:0] _2675;
    wire _2672;
    wire [15:0] _2683;
    reg [15:0] _2686;
    wire _2687;
    wire _2671;
    wire _2688;
    wire _2690;
    wire _2693;
    wire _9507;
    wire _9505;
    wire _9503;
    wire _9504;
    wire _9506;
    wire _9508;
    wire _9501;
    wire _9502;
    wire _9509;
    wire _9510;
    wire _5948;
    wire _5949;
    wire [2:0] _2743;
    wire [2:0] _9480;
    wire [2:0] _9481;
    wire [2:0] _9476;
    wire _9472;
    wire _9470;
    wire _9471;
    wire _9473;
    wire [2:0] _9477;
    wire _9468;
    wire [2:0] _9482;
    wire [2:0] _9483;
    wire [2:0] _9462;
    wire [2:0] _9463;
    wire [2:0] _9458;
    wire _8186;
    wire _8184;
    wire _8185;
    wire _8187;
    wire _8189;
    wire _286;
    reg g_last;
    wire _5946;
    wire _5943;
    wire _5947;
    wire _8154;
    wire _8153;
    wire _8152;
    wire _8151;
    wire _8150;
    wire _8149;
    wire _8148;
    wire _8144;
    wire _8143;
    wire _8142;
    wire _8141;
    wire _8140;
    wire _8139;
    wire _8138;
    wire _8137;
    wire [7:0] _8145;
    wire [7:0] _8146;
    wire _8147;
    reg _8155;
    wire _7424;
    wire _8200;
    wire _8201;
    wire [4:0] _8197;
    wire [4:0] _8196;
    wire _8198;
    wire _8193;
    wire _8195;
    wire _8199;
    wire _8202;
    wire [7:0] _8203;
    wire [7:0] _8204;
    wire [7:0] _287;
    reg [7:0] _8192;
    wire _8215;
    wire _8216;
    wire [4:0] _8212;
    wire [4:0] _8211;
    wire _8213;
    wire _8208;
    wire _8210;
    wire _8214;
    wire _8217;
    wire [7:0] _8218;
    wire [7:0] _8219;
    wire [7:0] _288;
    reg [7:0] _8207;
    wire _8230;
    wire _8231;
    wire [4:0] _8227;
    wire [4:0] _8226;
    wire _8228;
    wire _8223;
    wire _8225;
    wire _8229;
    wire _8232;
    wire [7:0] _8233;
    wire [7:0] _8234;
    wire [7:0] _289;
    reg [7:0] _8222;
    wire _8245;
    wire _8246;
    wire [4:0] _8242;
    wire [4:0] _8241;
    wire _8243;
    wire _8238;
    wire _8240;
    wire _8244;
    wire _8247;
    wire [7:0] _8248;
    wire [7:0] _8249;
    wire [7:0] _290;
    reg [7:0] _8237;
    wire [31:0] _8357;
    wire [30:0] _8350;
    wire [31:0] _8352;
    wire _8343;
    wire _8344;
    wire [31:0] _8346;
    wire [30:0] _8340;
    wire [31:0] _8342;
    wire [31:0] _8347;
    wire [5:0] _8332;
    wire _8337;
    wire _8338;
    wire [9:0] _8327;
    wire _8329;
    wire _8330;
    wire _8326;
    wire _8331;
    wire _8339;
    wire [31:0] _8348;
    wire [31:0] _8349;
    wire [31:0] _8353;
    wire [31:0] _8354;
    wire [31:0] _8355;
    wire _8260;
    wire _8261;
    wire [4:0] _8257;
    wire [4:0] _8256;
    wire _8258;
    wire _8253;
    wire _8255;
    wire _8259;
    wire _8262;
    wire [7:0] _8263;
    wire [7:0] _8264;
    wire [7:0] _291;
    reg [7:0] _8252;
    wire _8275;
    wire _8276;
    wire [4:0] _8272;
    wire [4:0] _8271;
    wire _8273;
    wire _8268;
    wire _8270;
    wire _8274;
    wire _8277;
    wire [7:0] _8278;
    wire [7:0] _8279;
    wire [7:0] _292;
    reg [7:0] _8267;
    wire _8290;
    wire _8291;
    wire [4:0] _8287;
    wire [4:0] _8286;
    wire _8288;
    wire _8283;
    wire _8285;
    wire _8289;
    wire _8292;
    wire [7:0] _8293;
    wire [7:0] _8294;
    wire [7:0] _293;
    reg [7:0] _8282;
    wire _8305;
    wire _8306;
    wire [4:0] _8302;
    wire [4:0] _8301;
    wire _8303;
    wire _8298;
    wire _8300;
    wire _8304;
    wire _8307;
    wire [7:0] _8308;
    wire [7:0] _8309;
    wire [7:0] _294;
    reg [7:0] _8297;
    wire [31:0] _8319;
    wire _8316;
    wire _8317;
    wire [31:0] _8320;
    wire [30:0] _8313;
    wire [31:0] _8315;
    wire [31:0] _8321;
    wire [30:0] _8310;
    wire [31:0] _8312;
    wire [31:0] _8322;
    wire [31:0] _8323;
    wire [31:0] _8324;
    wire [31:0] _8325;
    wire [31:0] _8356;
    wire [31:0] _8358;
    wire [31:0] _8360;
    wire [31:0] _295;
    reg [31:0] g_crc;
    wire _7423;
    wire _7425;
    wire _8156;
    wire _8157;
    wire _9454;
    wire _9452;
    wire _9453;
    wire _9455;
    wire [2:0] _9459;
    wire _9450;
    wire [2:0] _9464;
    wire [2:0] _9465;
    wire _2728;
    wire _2727;
    wire _2726;
    wire _2725;
    wire _2724;
    wire _2723;
    wire _2722;
    wire _4444;
    wire _4437;
    wire _8956;
    wire _8392;
    wire _8393;
    wire _296;
    reg _8363;
    wire _8943;
    wire _8941;
    wire _8942;
    wire _8396;
    wire _8394;
    wire _8395;
    wire _8397;
    wire _8399;
    wire _297;
    reg g_last_0;
    wire _5987;
    wire _5984;
    wire _5988;
    wire _8388;
    wire _8387;
    wire _8386;
    wire _8385;
    wire _8384;
    wire _8383;
    wire _8382;
    wire _8378;
    wire _8377;
    wire _8376;
    wire _8375;
    wire _8374;
    wire _8373;
    wire _8372;
    wire [7:0] _8403;
    wire [7:0] _298;
    reg [7:0] _8402;
    wire [7:0] _299;
    wire _7029;
    wire _7030;
    reg [8:0] _7031;
    wire _7023;
    wire _7024;
    reg [8:0] _7025;
    wire _7017;
    wire _7018;
    reg [8:0] _7019;
    wire _7011;
    wire _7012;
    reg [8:0] _7013;
    wire _7005;
    wire _7006;
    reg [8:0] _7007;
    wire _6999;
    wire _7000;
    reg [8:0] _7001;
    wire _6993;
    wire _6994;
    reg [8:0] _6995;
    wire _6987;
    wire _6988;
    reg [8:0] _6989;
    wire _6981;
    wire _6982;
    reg [8:0] _6983;
    wire _6975;
    wire _6976;
    reg [8:0] _6977;
    wire _6969;
    wire _6970;
    reg [8:0] _6971;
    wire _6963;
    wire _6964;
    reg [8:0] _6965;
    wire _6957;
    wire _6958;
    reg [8:0] _6959;
    wire _6951;
    wire _6952;
    reg [8:0] _6953;
    wire _6945;
    wire _6946;
    reg [8:0] _6947;
    wire [3:0] _8405;
    wire [3:0] _8406;
    wire [3:0] _300;
    reg [3:0] _6937;
    wire _6939;
    wire _6940;
    wire [6:0] _8643;
    wire [7:0] _8644;
    wire [6:0] _8641;
    wire [7:0] _8642;
    wire _8130;
    wire [7:0] _8645;
    wire [7:0] _8646;
    wire [7:0] _8647;
    wire [7:0] _8648;
    wire [7:0] _8649;
    wire [7:0] _3650;
    wire [7:0] _3649;
    wire [7:0] _3648;
    wire [7:0] _3647;
    wire [7:0] _3646;
    wire [7:0] _3645;
    wire [7:0] _3644;
    wire [7:0] _3643;
    wire [7:0] _3642;
    wire [7:0] _3641;
    wire [7:0] _3640;
    wire [7:0] _3639;
    wire [7:0] _3638;
    wire [7:0] _3637;
    wire [7:0] _3636;
    wire [7:0] _3635;
    wire [11:0] _2456;
    wire [11:0] _8407;
    wire [11:0] _8408;
    wire [11:0] _301;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2457;
    wire [11:0] _2450;
    wire [11:0] _8409;
    wire [11:0] _8410;
    wire [11:0] _302;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2451;
    wire [11:0] _8411;
    wire [11:0] _303;
    reg [11:0] f_tb_wa;
    wire [11:0] _2445;
    wire _3295;
    wire [11:0] _8436;
    wire [11:0] _8437;
    wire [11:0] _8438;
    wire [11:0] _8439;
    wire [11:0] _8425;
    wire [11:0] _8426;
    wire [11:0] _8440;
    wire [11:0] _304;
    reg [11:0] _8421;
    wire [11:0] _8444;
    wire [11:0] _8445;
    wire [3:0] _8422;
    wire [11:0] _8423;
    wire [11:0] _8441;
    wire [11:0] _8442;
    wire [11:0] _8443;
    wire [11:0] _8446;
    wire [11:0] _305;
    reg [11:0] _3287;
    wire [12:0] _3288;
    wire _3289;
    wire _3290;
    wire _8452;
    wire _8453;
    wire _8448;
    wire _8450;
    wire _8454;
    wire _306;
    reg _3284;
    wire _8455;
    wire _307;
    reg _3323;
    wire _8456;
    wire _8457;
    wire _308;
    reg _3628;
    wire _3315;
    wire _3313;
    wire _3314;
    wire _3316;
    wire f_pkt_gh;
    wire _8464;
    wire _8466;
    wire _8468;
    wire _309;
    reg f_pkt_host_v;
    wire _8469;
    wire _310;
    wire _3291;
    wire _3292;
    wire _3293;
    wire _8473;
    wire _8474;
    wire _8471;
    wire _8475;
    wire _311;
    reg _8433;
    wire _8434;
    wire _8429;
    wire _8427;
    wire _8430;
    wire _8435;
    wire _8482;
    wire _8483;
    wire _3273;
    wire _3274;
    wire _8478;
    wire _8417;
    wire _8413;
    wire _8414;
    wire _8415;
    wire _8418;
    wire _8480;
    wire _8484;
    wire _312;
    reg _3281;
    wire _3294;
    wire _3296;
    wire [11:0] _8485;
    wire [11:0] _313;
    reg [11:0] _2403;
    wire _8506;
    wire _8508;
    wire _8510;
    wire _8493;
    wire _8495;
    wire _8497;
    wire _314;
    reg f_tb_moved;
    wire _8490;
    wire _8502;
    wire f_cmp_fire;
    wire _8486;
    wire f_cmp_ask;
    wire _8512;
    wire _8514;
    wire _8515;
    wire _316;
    reg f_tb_rv;
    wire _8536;
    wire f_tb_wr;
    wire _3258;
    wire _3266;
    wire _2435;
    wire _2436;
    wire _2432;
    wire _2433;
    wire _2429;
    wire _2430;
    wire _2426;
    wire _2427;
    wire _2423;
    wire _2424;
    wire _2420;
    wire _2421;
    wire [3:0] _2415;
    wire _2417;
    wire _2418;
    wire [10:0] _2438;
    wire [10:0] _2410;
    wire [2:0] _8524;
    wire [10:0] _8525;
    wire [2:0] _8518;
    wire [10:0] _8519;
    wire [10:0] _8516;
    wire [10:0] _8517;
    wire [10:0] _8520;
    wire [10:0] _8522;
    wire [10:0] _8523;
    wire [10:0] _8526;
    wire [10:0] _8528;
    wire [10:0] _317;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2439;
    wire [11:0] _2440;
    wire _8532;
    wire _8530;
    wire _8531;
    wire _8533;
    wire [7:0] _8534;
    wire [7:0] _318;
    reg [7:0] _2406;
    wire [11:0] _2408;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3254;
    wire _3255;
    wire _3256;
    wire _3251;
    wire _3252;
    wire _3250;
    wire _3253;
    wire _3257;
    wire f_tb_acc;
    wire _8538;
    wire _8540;
    wire _319;
    reg f_tb_wv;
    wire _2400;
    wire [11:0] _2446;
    wire _2383;
    wire _2384;
    wire [12:0] _2378;
    wire _8548;
    wire _8549;
    wire [4:0] _8545;
    wire [4:0] _8544;
    wire _8546;
    wire _8541;
    wire _8543;
    wire _8547;
    wire _8550;
    wire [7:0] _8551;
    wire [7:0] _8552;
    wire [7:0] _320;
    reg [7:0] _2375;
    wire _8560;
    wire _8561;
    wire [4:0] _8557;
    wire [4:0] _8556;
    wire _8558;
    wire _8553;
    wire _8555;
    wire _8559;
    wire _8562;
    wire [7:0] _8563;
    wire [7:0] _8564;
    wire [7:0] _321;
    reg [7:0] _2371;
    wire [3:0] _2372;
    wire [11:0] _2376;
    wire [12:0] _2377;
    wire [12:0] f_pkt_addr1;
    wire _2380;
    wire _2381;
    wire _8572;
    wire _8573;
    wire [4:0] _8569;
    wire [4:0] _8568;
    wire _8570;
    wire _8565;
    wire _8567;
    wire _8571;
    wire _8574;
    wire [7:0] _8575;
    wire [7:0] _8576;
    wire [7:0] _322;
    reg [7:0] _2366;
    wire [3:0] _2363;
    wire [11:0] _2367;
    wire [11:0] _8595;
    wire [11:0] _8592;
    wire _8590;
    wire [11:0] _8593;
    wire _2387;
    wire _2391;
    wire f_pkt_wr1;
    wire _8578;
    wire _8580;
    wire _8582;
    wire _323;
    reg f_pkt_wv1;
    wire _3220;
    wire _3222;
    wire _3218;
    wire f_pkt_push1;
    wire _3223;
    wire f_pkt_acc1;
    wire [11:0] _8596;
    wire [11:0] _8598;
    wire [11:0] _324;
    reg [11:0] _2362;
    wire _2368;
    wire _2382;
    wire _2385;
    wire _8623;
    wire _8625;
    wire _8627;
    wire _325;
    reg _2357;
    wire _2358;
    wire _2353;
    wire _8629;
    wire _8631;
    wire _326;
    reg _2342;
    wire _2338;
    wire _2339;
    wire _2343;
    wire _2349;
    wire _2354;
    wire _2359;
    wire f_pkt_tx_req1;
    wire _2392;
    wire _2327;
    wire _2328;
    wire _2329;
    wire f_pkt_g1;
    wire [11:0] _2452;
    wire [11:0] _2458;
    wire [3:0] _8632;
    wire [3:0] _327;
    reg [3:0] _3634;
    reg [7:0] _3651;
    wire [7:0] _8636;
    wire [7:0] _328;
    reg [7:0] _8635;
    wire [7:0] _329;
    wire _8131;
    wire _8132;
    wire [7:0] _8133;
    wire [7:0] _8135;
    wire [7:0] _8136;
    wire [7:0] _8637;
    wire [7:0] _8638;
    wire [7:0] _8639;
    wire [7:0] _8640;
    wire [7:0] _8650;
    wire [7:0] _330;
    reg [7:0] g_byte;
    wire [7:0] _8658;
    wire [7:0] _8656;
    wire [7:0] _8659;
    wire [7:0] _331;
    reg [7:0] _8655;
    wire [7:0] _8735;
    wire [7:0] _8667;
    wire [7:0] _8665;
    wire [7:0] _8668;
    wire [7:0] _8669;
    wire [7:0] _332;
    reg [7:0] _8664;
    wire _6907;
    wire [7:0] _6909;
    wire _6905;
    wire [7:0] _6906;
    wire [7:0] _6910;
    wire [1:0] _6900;
    wire [7:0] _6902;
    wire [1:0] _6898;
    wire [7:0] _6899;
    wire [7:0] _6903;
    wire [2:0] _6893;
    wire [7:0] _6895;
    wire [2:0] _6891;
    wire [7:0] _6892;
    wire [7:0] _6896;
    wire [3:0] _6886;
    wire [7:0] _6888;
    wire [3:0] _6884;
    wire [7:0] _6885;
    wire [7:0] _6889;
    wire [4:0] _6879;
    wire [7:0] _6881;
    wire [4:0] _6877;
    wire [7:0] _6878;
    wire [7:0] _6882;
    wire [5:0] _6872;
    wire [7:0] _6874;
    wire [5:0] _6870;
    wire [7:0] _6871;
    wire [7:0] _6875;
    wire [6:0] _6865;
    wire [7:0] _6867;
    wire [6:0] _6863;
    wire [7:0] _6864;
    wire [7:0] _6868;
    reg _8684;
    wire _8673;
    wire _8675;
    wire _8671;
    wire _8677;
    wire _8678;
    wire _333;
    reg x_o15;
    wire _8685;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _6861;
    wire [2:0] _6859;
    wire [2:0] _6860;
    reg [7:0] _6911;
    wire [7:0] _6912;
    reg [7:0] f_eng_d;
    wire _8666;
    wire _8725;
    wire _8660;
    wire _8661;
    wire _8723;
    reg [3:0] _8712;
    wire [3:0] _8701;
    wire [4:0] _8696;
    wire [4:0] _8695;
    reg [4:0] _8698;
    wire [4:0] _8693;
    wire [4:0] _8699;
    wire _8700;
    wire [3:0] _8703;
    wire _8689;
    wire [3:0] _8691;
    wire _8687;
    wire [3:0] _8704;
    wire _8686;
    wire [3:0] _8705;
    wire [3:0] _8706;
    wire [3:0] _335;
    reg [3:0] x_o14;
    wire [3:0] _8713;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _5711;
    wire _5712;
    wire _5707;
    wire _5706;
    wire f_partial;
    wire _5709;
    wire _5713;
    wire _5704;
    wire _5702;
    wire _5703;
    wire _5705;
    wire _5714;
    wire _5715;
    reg f_eng_push;
    wire _5724;
    wire _5721;
    wire _5722;
    wire _5720;
    wire _5723;
    wire _5725;
    wire _8726;
    wire _1050;
    wire _1051;
    wire _1052;
    wire _1053;
    reg _8720;
    wire _7231;
    reg _8716;
    wire _337;
    wire _8717;
    wire _8721;
    wire _338;
    wire _8728;
    wire _339;
    reg f_eng_wait;
    wire [7:0] _8734;
    wire _8657;
    wire _8732;
    wire _5657;
    wire _5656;
    wire _5658;
    wire _5659;
    wire _5660;
    wire _5652;
    wire _5651;
    wire _5653;
    wire _5654;
    wire _5655;
    wire _5661;
    wire _5648;
    wire _5649;
    wire _3212;
    wire [2:0] _3206;
    wire _3201;
    wire g_tx_bit_0;
    wire _3202;
    wire _3203;
    wire _3204;
    wire [2:0] _3207;
    wire _3209;
    wire _3210;
    wire _3172;
    wire _3171;
    wire _3173;
    wire _3211;
    wire _3213;
    reg _3216;
    wire _3158;
    wire _3159;
    wire _3148;
    wire g_rx_push;
    wire _3160;
    reg g_push_r;
    wire _3217;
    wire _5650;
    wire _5662;
    wire _8651;
    wire _8652;
    wire _8730;
    wire _8733;
    wire _340;
    reg _5647;
    wire _5665;
    wire _5664;
    wire _5666;
    wire [7:0] _8736;
    wire [7:0] _8737;
    wire [7:0] _341;
    wire [7:0] _342;
    wire [8:0] _6926;
    wire [7:0] _8738;
    wire [7:0] _343;
    reg [7:0] _6924;
    wire _8739;
    wire _8122;
    wire _8123;
    wire _8740;
    wire _344;
    reg _6921;
    wire [8:0] _6925;
    wire [8:0] _6927;
    reg [8:0] _6941;
    wire [3:0] _8745;
    wire _8742;
    wire _5884;
    wire _5885;
    wire _5886;
    wire _5887;
    wire _5877;
    wire _5878;
    wire _5879;
    wire _5880;
    wire _5888;
    wire _1038;
    wire _1043;
    wire _1044;
    wire _1045;
    wire _5825;
    wire _5806;
    wire [1:0] _5801;
    wire [1:0] f_a_tx_op;
    wire _5804;
    wire _5807;
    wire _5808;
    wire _5826;
    wire _5827;
    wire _8741;
    wire _345;
    wire _8743;
    wire [3:0] _8746;
    wire [3:0] _346;
    reg [3:0] _6918;
    reg [8:0] _7032;
    wire [7:0] _7033;
    wire _8365;
    wire _8366;
    wire [7:0] _8367;
    wire [7:0] _8369;
    wire [6:0] _8753;
    wire [7:0] _8754;
    wire [6:0] _8751;
    wire [7:0] _8752;
    wire [7:0] _8755;
    wire [7:0] _8756;
    wire [7:0] _8757;
    wire [7:0] _8758;
    wire [7:0] _8759;
    wire [7:0] _8747;
    wire [7:0] _8748;
    wire [7:0] _8749;
    wire [7:0] _8750;
    wire [7:0] _8760;
    wire [7:0] _347;
    reg [7:0] g_byte_0;
    wire [7:0] _8370;
    wire _8371;
    wire [7:0] _8379;
    wire _8364;
    wire [7:0] _8380;
    wire _8381;
    reg _8389;
    wire _7326;
    wire _8771;
    wire _8772;
    wire [4:0] _8767;
    wire _8769;
    wire _8764;
    wire _8766;
    wire _8770;
    wire _8773;
    wire [7:0] _8774;
    wire [7:0] _8775;
    wire [7:0] _348;
    reg [7:0] _8763;
    wire _8786;
    wire _8787;
    wire [4:0] _8782;
    wire _8784;
    wire _8779;
    wire _8781;
    wire _8785;
    wire _8788;
    wire [7:0] _8789;
    wire [7:0] _8790;
    wire [7:0] _349;
    reg [7:0] _8778;
    wire _8801;
    wire _8802;
    wire [4:0] _8797;
    wire _8799;
    wire _8794;
    wire _8796;
    wire _8800;
    wire _8803;
    wire [7:0] _8804;
    wire [7:0] _8805;
    wire [7:0] _350;
    reg [7:0] _8793;
    wire _8816;
    wire _8817;
    wire [4:0] _8812;
    wire _8814;
    wire _8809;
    wire _8811;
    wire _8815;
    wire _8818;
    wire [7:0] _8819;
    wire [7:0] _8820;
    wire [7:0] _351;
    reg [7:0] _8808;
    wire [31:0] _8928;
    wire [30:0] _8921;
    wire [31:0] _8923;
    wire _8914;
    wire _8915;
    wire [31:0] _8917;
    wire [30:0] _8911;
    wire [31:0] _8913;
    wire [31:0] _8918;
    wire [5:0] _8903;
    wire _8908;
    wire _8909;
    wire [9:0] _8898;
    wire _8900;
    wire _8901;
    wire _8897;
    wire _8902;
    wire _8910;
    wire [31:0] _8919;
    wire [31:0] _8920;
    wire [31:0] _8924;
    wire [31:0] _8925;
    wire [31:0] _8926;
    wire _8831;
    wire _8832;
    wire [4:0] _8827;
    wire _8829;
    wire _8824;
    wire _8826;
    wire _8830;
    wire _8833;
    wire [7:0] _8834;
    wire [7:0] _8835;
    wire [7:0] _352;
    reg [7:0] _8823;
    wire _8846;
    wire _8847;
    wire [4:0] _8842;
    wire _8844;
    wire _8839;
    wire _8841;
    wire _8845;
    wire _8848;
    wire [7:0] _8849;
    wire [7:0] _8850;
    wire [7:0] _353;
    reg [7:0] _8838;
    wire _8861;
    wire _8862;
    wire [4:0] _8857;
    wire _8859;
    wire _8854;
    wire _8856;
    wire _8860;
    wire _8863;
    wire [7:0] _8864;
    wire [7:0] _8865;
    wire [7:0] _354;
    reg [7:0] _8853;
    wire _8876;
    wire _8877;
    wire [4:0] _8872;
    wire _8874;
    wire _8869;
    wire _8871;
    wire _8875;
    wire _8878;
    wire [7:0] _8879;
    wire [7:0] _8880;
    wire [7:0] _355;
    reg [7:0] _8868;
    wire [31:0] _8890;
    wire _8887;
    wire _8888;
    wire [31:0] _8891;
    wire [30:0] _8884;
    wire [31:0] _8886;
    wire [31:0] _8892;
    wire [30:0] _8881;
    wire [31:0] _8883;
    wire [31:0] _8893;
    wire [31:0] _8894;
    wire [31:0] _8895;
    wire [31:0] _8896;
    wire [31:0] _8927;
    wire [31:0] _8929;
    wire [31:0] _8931;
    wire [31:0] _356;
    reg [31:0] g_crc_0;
    wire _7325;
    wire _7327;
    wire _8390;
    wire _8391;
    reg _8944;
    wire _8945;
    wire _8946;
    wire _3085;
    wire _3084;
    wire _3083;
    wire _3082;
    wire _3081;
    wire _3080;
    wire _3079;
    wire _3078;
    wire [2:0] _3077;
    reg f_samp1;
    wire _3074;
    wire _3075;
    reg _3071;
    wire _3072;
    wire _3064;
    wire _3063;
    wire _3062;
    wire _3061;
    wire _3060;
    wire _3059;
    wire _3058;
    wire _3057;
    wire [2:0] _3056;
    reg _3065;
    reg _3068;
    wire _3073;
    wire _3055;
    wire _3076;
    wire _3087;
    wire _3186;
    wire _3183;
    wire _3182;
    wire _3184;
    wire _3187;
    wire _3188;
    wire _3181;
    wire _3189;
    wire _3190;
    wire _8938;
    wire _8935;
    wire _8932;
    wire _8933;
    wire _8936;
    wire _8937;
    wire _8939;
    wire _8947;
    wire _8949;
    wire _8951;
    wire _8953;
    wire _8955;
    wire _357;
    reg f_lane1_out;
    wire _4410;
    wire _4411;
    wire _4406;
    wire _4407;
    wire _4403;
    wire _4401;
    wire _4399;
    wire _4400;
    wire _4402;
    wire _4404;
    wire _4408;
    wire _4409;
    wire _4412;
    wire _4413;
    wire _4414;
    wire _4431;
    wire _8958;
    wire _358;
    reg g_ck_slot;
    wire _4435;
    wire _4433;
    wire _4432;
    wire _4434;
    wire _4436;
    wire _4438;
    wire _4442;
    wire _4443;
    wire f_strobe1;
    wire _4498;
    wire _4491;
    wire _8959;
    wire _4467;
    wire _4468;
    wire _4485;
    wire _8961;
    wire _359;
    reg g_ck_slot_0;
    wire _4489;
    wire _4487;
    wire _4486;
    wire _4488;
    wire _4490;
    wire _4492;
    wire _4496;
    wire _4497;
    wire f_strobe0;
    wire _8962;
    wire _360;
    wire [6:0] _9016;
    wire [7:0] _9017;
    wire _9010;
    wire _9005;
    wire _9006;
    wire _9007;
    wire _9008;
    wire _9011;
    wire _9012;
    wire _9013;
    wire _9001;
    wire _8996;
    wire _8997;
    wire _8998;
    wire _8999;
    wire _9002;
    wire _9003;
    wire _9004;
    wire _9014;
    wire _8987;
    wire _8988;
    wire _8989;
    wire _8990;
    wire _8991;
    wire _8992;
    wire _8993;
    wire _8984;
    wire _8979;
    wire _8980;
    wire _8981;
    wire _8982;
    wire _8985;
    wire _8986;
    wire _8994;
    wire _8971;
    wire _8972;
    wire _8973;
    wire _8974;
    wire _8975;
    wire _8976;
    wire _8977;
    wire _8968;
    wire _8963;
    wire _8964;
    wire _8965;
    wire _8966;
    wire _8969;
    wire _8970;
    wire _8978;
    wire _8995;
    wire _9015;
    wire _361;
    wire [7:0] _9019;
    wire [7:0] _362;
    reg [7:0] f_strobes;
    wire _2721;
    wire [2:0] _2717;
    reg f_samp0;
    wire _2714;
    wire _2715;
    reg _2711;
    wire _2712;
    wire _2704;
    wire _2703;
    wire _2702;
    wire _2701;
    wire _2700;
    wire _2699;
    wire _2698;
    wire _2697;
    wire [2:0] _2696;
    reg _2705;
    reg _2708;
    wire _2713;
    wire _2695;
    wire _2716;
    wire _2730;
    wire _2829;
    wire _2826;
    wire _2825;
    wire _2827;
    wire _2830;
    wire _2831;
    wire _2824;
    wire _2832;
    wire _2833;
    wire _2822;
    wire _9447;
    wire _9066;
    wire _2316;
    wire _2317;
    wire [12:0] _2306;
    wire _9027;
    wire _9028;
    wire [4:0] _9023;
    wire _9025;
    wire _9020;
    wire _9022;
    wire _9026;
    wire _9029;
    wire [7:0] _9030;
    wire [7:0] _9031;
    wire [7:0] _363;
    reg [7:0] _2303;
    wire _9039;
    wire _9040;
    wire [4:0] _9035;
    wire _9037;
    wire _9032;
    wire _9034;
    wire _9038;
    wire _9041;
    wire [7:0] _9042;
    wire [7:0] _9043;
    wire [7:0] _364;
    reg [7:0] _2299;
    wire [3:0] _2300;
    wire [11:0] _2304;
    wire [12:0] _2305;
    wire [12:0] f_pkt_addr0;
    wire _2308;
    wire _2309;
    wire _9051;
    wire _9052;
    wire [4:0] _9047;
    wire _9049;
    wire _9044;
    wire _9046;
    wire _9050;
    wire _9053;
    wire [7:0] _9054;
    wire [7:0] _9055;
    wire [7:0] _365;
    reg [7:0] _2294;
    wire [3:0] _2291;
    wire [11:0] _2295;
    wire [11:0] _9061;
    wire [11:0] _9058;
    wire _9056;
    wire [11:0] _9059;
    wire [11:0] _9062;
    wire [11:0] _9064;
    wire [11:0] _366;
    reg [11:0] _2290;
    wire _2296;
    wire _2310;
    wire _2318;
    wire f_pkt_wr0;
    wire _2863;
    wire _2865;
    wire _2861;
    wire f_pkt_push0;
    wire _2866;
    wire f_pkt_acc0;
    wire _9068;
    wire _9070;
    wire _367;
    reg f_pkt_wv0;
    wire _2320;
    wire _2324;
    wire _2325;
    wire f_pkt_g0;
    wire _9071;
    wire _9073;
    wire _9075;
    wire _368;
    reg _2285;
    wire _9440;
    wire _369;
    wire _5844;
    wire _5838;
    wire _5837;
    wire _5839;
    wire _5840;
    wire _5841;
    wire _5842;
    wire _5843;
    wire _5835;
    wire _5836;
    wire _5845;
    wire _5875;
    wire [2:0] _9083;
    wire [2:0] _9084;
    wire [2:0] _9085;
    wire [2:0] _9086;
    wire [2:0] _9087;
    wire [2:0] _9077;
    wire [2:0] _9078;
    wire [2:0] _9079;
    wire [2:0] _9080;
    wire [2:0] _9081;
    wire [2:0] _9088;
    wire [2:0] _9090;
    wire [2:0] _370;
    reg [2:0] g_bitpos;
    wire _5832;
    wire [7:0] _9110;
    wire [7:0] _9111;
    wire [7:0] _371;
    reg [7:0] g_lim;
    wire [15:0] _2770;
    wire _9119;
    wire _9120;
    wire [4:0] _9116;
    wire [4:0] _9115;
    wire _9117;
    wire _9112;
    wire _9114;
    wire _9118;
    wire _9121;
    wire [7:0] _9122;
    wire [7:0] _9123;
    wire [7:0] _372;
    reg [7:0] _2764;
    wire _9131;
    wire _9132;
    wire [4:0] _9128;
    wire [4:0] _9127;
    wire _9129;
    wire _9124;
    wire _9126;
    wire _9130;
    wire _9133;
    wire [7:0] _9134;
    wire [7:0] _9135;
    wire [7:0] _373;
    reg [7:0] _2761;
    wire [15:0] _2765;
    wire [3:0] _9102;
    wire _9143;
    wire _9144;
    wire [4:0] _9140;
    wire [4:0] _9139;
    wire _9141;
    wire _9136;
    wire _9138;
    wire _9142;
    wire _9145;
    wire [7:0] _9146;
    wire [7:0] _9147;
    wire [7:0] _374;
    reg [7:0] _9100;
    wire [3:0] _9101;
    wire _9103;
    wire [3:0] _9104;
    wire [7:0] _9106;
    wire [5:0] _2782;
    wire [7:0] _9096;
    wire [7:0] _9107;
    wire [15:0] _9108;
    wire _9109;
    wire _9181;
    wire _9155;
    wire _9156;
    wire [4:0] _9152;
    wire [4:0] _9151;
    wire _9153;
    wire _9148;
    wire _9150;
    wire _9154;
    wire _9157;
    wire [7:0] _9158;
    wire [7:0] _9159;
    wire [7:0] _375;
    reg [7:0] _8335;
    wire [5:0] _8336;
    wire [5:0] _9167;
    wire _9168;
    wire [9:0] _9163;
    wire _9165;
    wire _9161;
    wire _9160;
    wire _9162;
    wire _9166;
    wire _9169;
    wire _9171;
    wire _9172;
    wire _9173;
    wire _9174;
    wire _9175;
    wire _9177;
    wire _9179;
    wire _376;
    reg g_len_cap;
    wire _9182;
    wire _9184;
    wire _377;
    reg g_len_known;
    wire [15:0] _2771;
    wire [15:0] _9429;
    wire [15:0] _9430;
    wire [15:0] _9431;
    wire [15:0] _9432;
    wire [15:0] _9423;
    wire [15:0] _9424;
    wire [15:0] _9425;
    wire _9195;
    wire _9196;
    wire [4:0] _9192;
    wire [4:0] _9191;
    wire _9193;
    wire _9188;
    wire _9190;
    wire _9194;
    wire _9197;
    wire [7:0] _9198;
    wire [7:0] _9199;
    wire [7:0] _378;
    reg [7:0] _9187;
    wire [5:0] _9418;
    wire [5:0] _9413;
    wire _7417;
    wire _2800;
    wire _9397;
    wire _9207;
    wire _9208;
    wire [4:0] _9204;
    wire [4:0] _9203;
    wire _9205;
    wire _9200;
    wire _9202;
    wire _9206;
    wire _9209;
    wire [7:0] _9210;
    wire [7:0] _9211;
    wire [7:0] _379;
    reg [7:0] _7396;
    wire _9219;
    wire _9220;
    wire [4:0] _9216;
    wire [4:0] _9215;
    wire _9217;
    wire _9212;
    wire _9214;
    wire _9218;
    wire _9221;
    wire [7:0] _9222;
    wire [7:0] _9223;
    wire [7:0] _380;
    reg [7:0] _7393;
    wire [15:0] _7397;
    wire _9231;
    wire _9232;
    wire [4:0] _9227;
    wire _9229;
    wire _9224;
    wire _9226;
    wire _9230;
    wire _9233;
    wire [7:0] _9234;
    wire [7:0] _9235;
    wire [7:0] _381;
    reg [7:0] _7388;
    wire _9243;
    wire _9244;
    wire [4:0] _9240;
    wire [4:0] _9239;
    wire _9241;
    wire _9236;
    wire _9238;
    wire _9242;
    wire _9245;
    wire [7:0] _9246;
    wire [7:0] _9247;
    wire [7:0] _382;
    reg [7:0] _7385;
    wire [15:0] _7389;
    wire _9249;
    wire _9250;
    wire _9251;
    wire _9253;
    wire _383;
    reg g_prev;
    wire _5940;
    wire _9255;
    wire _9256;
    wire _384;
    reg _5936;
    wire _5932;
    wire _2643;
    wire [17:0] _2638;
    wire [18:0] _2634;
    wire [18:0] _2632;
    reg [18:0] _2635;
    wire _2636;
    wire _2637;
    wire [18:0] _2639;
    wire [17:0] _2630;
    wire _2628;
    wire _2629;
    wire [18:0] _2631;
    wire _2640;
    wire [17:0] _2625;
    wire _2620;
    wire _2619;
    wire _2621;
    wire [16:0] _2615;
    wire _2608;
    wire [1:0] _2609;
    wire [3:0] _2610;
    wire [7:0] _2611;
    wire [15:0] _2612;
    wire [16:0] _2613;
    wire [16:0] _2606;
    wire [16:0] _2614;
    wire _2599;
    wire _9340;
    wire _9337;
    wire _9338;
    wire _9339;
    wire _2666;
    wire _2667;
    wire [15:0] _2605;
    wire [15:0] _9322;
    wire [15:0] _9323;
    wire [15:0] _9324;
    wire [15:0] _9326;
    wire [15:0] _9327;
    wire [15:0] _9329;
    wire _9305;
    wire [16:0] _9297;
    reg [16:0] _9300;
    wire [16:0] _9292;
    wire [16:0] _9291;
    wire [16:0] _9293;
    reg [16:0] _9296;
    wire _9267;
    wire _9268;
    wire [4:0] _9263;
    wire _9265;
    wire _9260;
    wire _9262;
    wire _9266;
    wire _9269;
    wire [7:0] _9270;
    wire [7:0] _9271;
    wire [7:0] _385;
    reg [7:0] _9259;
    wire [8:0] _9309;
    wire [7:0] _9311;
    wire [7:0] _9312;
    wire [7:0] _9313;
    wire [7:0] _9315;
    wire [7:0] _386;
    reg [7:0] _9280;
    wire [8:0] _9308;
    wire [8:0] _9310;
    wire _9316;
    wire _9317;
    wire _9318;
    wire _9320;
    wire _387;
    reg g_extra;
    wire [16:0] _9301;
    wire [16:0] _9287;
    wire _9302;
    wire _2669;
    wire _2670;
    wire _9285;
    wire _2663;
    wire _2662;
    wire _2664;
    wire _9284;
    wire _9286;
    wire _9303;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _9306;
    wire _9282;
    wire _9281;
    wire _9283;
    wire _9307;
    wire [15:0] _9331;
    wire _9276;
    wire _9273;
    wire _9272;
    wire _9274;
    wire _9275;
    wire _9277;
    wire [15:0] _9332;
    wire [15:0] _9334;
    wire [15:0] _388;
    reg [15:0] g_ph;
    wire _2665;
    wire _2593;
    wire _2592;
    wire _2591;
    wire _2590;
    wire _2589;
    wire _2588;
    wire _2587;
    wire _2586;
    reg _2594;
    reg _2597;
    wire _2598;
    wire _2617;
    wire _2618;
    wire _2668;
    wire [17:0] _2659;
    wire _2657;
    wire _2658;
    wire [18:0] _2660;
    wire [17:0] _2655;
    wire [14:0] _2646;
    wire [15:0] _2647;
    reg [15:0] _2650;
    wire [18:0] _2652;
    wire _2653;
    wire _2654;
    wire [18:0] _2656;
    wire _2661;
    wire _9335;
    wire _9336;
    wire _9341;
    wire _9342;
    wire _9344;
    wire _389;
    reg g_hoff;
    wire _2600;
    wire [16:0] _2616;
    wire [18:0] _2622;
    wire _2623;
    wire _2624;
    wire [18:0] _2626;
    wire [17:0] _2578;
    wire [18:0] _2571;
    wire _9352;
    wire _9353;
    wire [4:0] _9348;
    wire _9350;
    wire _9345;
    wire _9347;
    wire _9351;
    wire _9354;
    wire [7:0] _9355;
    wire [7:0] _9356;
    wire [7:0] _390;
    reg [7:0] _2565;
    wire _9364;
    wire _9365;
    wire [4:0] _9360;
    wire _9362;
    wire _9357;
    wire _9359;
    wire _9363;
    wire _9366;
    wire [7:0] _9367;
    wire [7:0] _9368;
    wire [7:0] _391;
    reg [7:0] _2562;
    wire [15:0] _2566;
    wire [14:0] _2567;
    wire [18:0] _2569;
    wire [18:0] _2572;
    reg [18:0] _2575;
    wire _2576;
    wire _2577;
    wire [18:0] _2579;
    wire _2627;
    wire _2641;
    wire _1108;
    wire _2557;
    wire _2556;
    wire _2558;
    wire _2642;
    wire _2644;
    wire _9254;
    wire _9370;
    wire _9372;
    wire _9374;
    wire _392;
    reg _5930;
    wire _5926;
    wire _5927;
    wire _5931;
    wire _5933;
    wire _5937;
    wire _5925;
    wire _5941;
    wire [15:0] _9375;
    wire [15:0] _9376;
    wire [15:0] _9377;
    wire [15:0] _9379;
    wire [15:0] _393;
    reg [15:0] g_sr;
    wire [14:0] _7381;
    wire [15:0] _7382;
    wire [15:0] _7390;
    wire [15:0] _7398;
    wire _7400;
    wire _9387;
    wire _9388;
    wire [4:0] _9384;
    wire [4:0] _9383;
    wire _9385;
    wire _9380;
    wire _9382;
    wire _9386;
    wire _9389;
    wire [7:0] _9390;
    wire [7:0] _9391;
    wire [7:0] _394;
    reg [7:0] _2781;
    wire _7375;
    wire _7376;
    wire _7377;
    wire _7401;
    wire _9393;
    wire _9394;
    wire _9395;
    wire _9396;
    wire _9398;
    wire _395;
    reg g_hunt;
    wire _7415;
    wire _7414;
    wire _7416;
    wire _7418;
    wire _7419;
    wire [5:0] _9414;
    wire _2746;
    wire [5:0] _9415;
    wire [5:0] _9416;
    wire [5:0] _9407;
    wire [5:0] _9408;
    wire [5:0] _9409;
    wire [5:0] _9410;
    wire [5:0] _9411;
    wire [5:0] _9417;
    wire [5:0] _9419;
    wire [5:0] _9421;
    wire [5:0] _396;
    reg [5:0] g_left;
    wire _2840;
    wire _2841;
    wire _2835;
    wire _2842;
    wire [15:0] _9426;
    wire [15:0] _9427;
    wire [15:0] _9433;
    wire [15:0] _9435;
    wire [15:0] _397;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _5829;
    wire _5830;
    wire _5833;
    wire _5874;
    wire _5876;
    wire _9436;
    wire _9437;
    wire _9438;
    wire _9442;
    wire _8115;
    wire _8110;
    wire _8111;
    wire _8112;
    wire _8113;
    wire _8116;
    wire _9444;
    wire _8101;
    wire _8102;
    wire _8103;
    wire _8104;
    wire _8105;
    wire _8106;
    wire _8107;
    wire _8098;
    wire _8093;
    wire _8094;
    wire _8095;
    wire _8096;
    wire _8099;
    wire _8100;
    wire _8108;
    wire _8091;
    wire _8086;
    wire _8087;
    wire _8088;
    wire _8089;
    wire _8092;
    wire _8109;
    wire _9446;
    wire _398;
    reg _2280;
    wire _9448;
    wire _399;
    wire _2817;
    wire _2818;
    wire _2273;
    wire _2819;
    wire _2820;
    wire _2821;
    wire _2823;
    wire _2834;
    wire [2:0] _9466;
    wire [2:0] _9484;
    wire [2:0] _9486;
    wire [2:0] _400;
    reg [2:0] g_run;
    wire _2744;
    wire _9494;
    wire _9495;
    wire [4:0] _9491;
    wire [4:0] _9490;
    wire _9492;
    wire _9487;
    wire _9489;
    wire _9493;
    wire _9496;
    wire [7:0] _9497;
    wire [7:0] _9498;
    wire [7:0] _401;
    reg [7:0] _2735;
    wire [1:0] _2736;
    wire _2738;
    wire _2739;
    wire _2745;
    wire _5950;
    wire _9511;
    wire _9500;
    wire _9512;
    wire _9514;
    wire _402;
    reg g_slip;
    wire _2545;
    wire _2541;
    reg _2538;
    wire _2531;
    wire _2530;
    wire _2529;
    wire _2528;
    wire _2527;
    wire _2526;
    wire _2525;
    wire _2524;
    wire _9522;
    wire _9523;
    wire [4:0] _9518;
    wire _9520;
    wire _9515;
    wire _9517;
    wire _9521;
    wire _9524;
    wire [7:0] _9525;
    wire [7:0] _9526;
    wire [7:0] _403;
    reg [7:0] _2522;
    wire [2:0] _2523;
    reg _2532;
    reg _2535;
    wire _2539;
    wire _2540;
    wire _2542;
    wire _2546;
    wire _2547;
    wire _2551;
    wire _2552;
    wire _2694;
    wire _9534;
    wire _9535;
    wire [4:0] _9531;
    wire [4:0] _9530;
    wire _9532;
    wire _9527;
    wire _9529;
    wire _9533;
    wire _9536;
    wire [7:0] _9537;
    wire [7:0] _9538;
    wire [7:0] _404;
    reg [7:0] _2516;
    wire _2517;
    wire _2518;
    wire _2519;
    wire _2731;
    wire [1:0] _2543;
    wire _4460;
    wire _4461;
    wire _2513;
    wire _4457;
    wire _4455;
    wire _9546;
    wire _9547;
    wire [4:0] _9543;
    wire [4:0] _9542;
    wire _9544;
    wire _9539;
    wire _9541;
    wire _9545;
    wire _9548;
    wire [7:0] _9549;
    wire [7:0] _9550;
    wire [7:0] _405;
    reg [7:0] _2264;
    wire _2265;
    wire _4453;
    wire _4454;
    wire _4456;
    wire _4458;
    wire _4462;
    wire _4463;
    wire _4466;
    wire [1:0] _9560;
    wire [1:0] _9614;
    wire _2812;
    wire _2807;
    wire _2808;
    wire _2809;
    wire _2810;
    wire _2813;
    wire [1:0] _9616;
    wire _9404;
    wire _9399;
    wire _9400;
    wire _9401;
    wire _9402;
    wire _9405;
    wire [1:0] _9623;
    wire _2798;
    wire _2793;
    wire _2794;
    wire _2795;
    wire _2796;
    wire _2799;
    wire [1:0] _9630;
    wire _4477;
    wire _4478;
    wire _4479;
    wire _4480;
    wire _4481;
    wire _4482;
    wire _4483;
    wire _4474;
    wire _4469;
    wire _4470;
    wire _4471;
    wire _4472;
    wire _4475;
    wire _4476;
    wire _4484;
    wire [1:0] _9632;
    wire [1:0] _406;
    reg [1:0] g_mode;
    wire _2275;
    wire _2512;
    wire _2732;
    wire _2747;
    wire _2752;
    wire _2773;
    wire _2786;
    wire g_rx_push_0;
    wire _2803;
    reg g_push_r_0;
    wire _2860;
    wire _5602;
    wire _5615;
    wire _7644;
    wire _5603;
    wire _7645;
    wire _407;
    wire _6932;
    wire _6934;
    wire _9633;
    wire [4:0] _9639;
    reg [4:0] _9642;
    wire [4:0] _408;
    wire f_tx_empty;
    wire _5861;
    wire _5853;
    wire _5854;
    wire _5863;
    wire _5882;
    wire [2:0] _9650;
    wire [5:0] _3135;
    wire _3140;
    wire _3141;
    wire [9:0] _3131;
    wire _3133;
    wire _3134;
    wire _3142;
    wire _3143;
    wire [2:0] _9651;
    wire [2:0] _9652;
    wire [2:0] _9653;
    wire [2:0] _9654;
    wire [2:0] _9644;
    wire [2:0] _9645;
    wire [2:0] _9646;
    wire [2:0] _9647;
    wire [2:0] _9648;
    wire [2:0] _9655;
    wire [2:0] _9657;
    wire [2:0] _409;
    reg [2:0] g_bitpos_0;
    wire _5850;
    wire [7:0] _9677;
    wire [7:0] _9678;
    wire [7:0] _410;
    reg [7:0] g_lim_0;
    wire [15:0] _3127;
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
    wire [7:0] _411;
    reg [7:0] _3121;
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
    wire [7:0] _412;
    reg [7:0] _3118;
    wire [15:0] _3122;
    wire [3:0] _9669;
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
    wire [7:0] _413;
    reg [7:0] _9667;
    wire [3:0] _9668;
    wire _9670;
    wire [3:0] _9671;
    wire [7:0] _9673;
    wire [5:0] _3139;
    wire [7:0] _9663;
    wire [7:0] _9674;
    wire [15:0] _9675;
    wire _9676;
    wire _9748;
    wire _9722;
    wire _9723;
    wire [4:0] _9718;
    wire _9720;
    wire _9715;
    wire _9717;
    wire _9721;
    wire _9724;
    wire [7:0] _9725;
    wire [7:0] _9726;
    wire [7:0] _414;
    reg [7:0] _8906;
    wire [5:0] _8907;
    wire [5:0] _9734;
    wire _9735;
    wire [9:0] _9730;
    wire _9732;
    wire _9728;
    wire _9727;
    wire _9729;
    wire _9733;
    wire _9736;
    wire _9738;
    wire _9739;
    wire _9740;
    wire _9741;
    wire _9742;
    wire _9744;
    wire _9746;
    wire _415;
    reg g_len_cap_0;
    wire _9749;
    wire _9751;
    wire _416;
    reg g_len_known_0;
    wire [15:0] _3128;
    wire [15:0] _9996;
    wire _3108;
    wire _3104;
    wire _3109;
    wire _3130;
    wire [15:0] _9997;
    wire [15:0] _9998;
    wire [15:0] _9999;
    wire [15:0] _9990;
    wire [15:0] _9991;
    wire [15:0] _9992;
    wire _9762;
    wire _9763;
    wire [4:0] _9758;
    wire _9760;
    wire _9755;
    wire _9757;
    wire _9761;
    wire _9764;
    wire [7:0] _9765;
    wire [7:0] _9766;
    wire [7:0] _417;
    reg [7:0] _9754;
    wire [5:0] _9985;
    wire [5:0] _9980;
    wire _7319;
    wire _3157;
    wire _9964;
    wire _9774;
    wire _9775;
    wire [4:0] _9770;
    wire _9772;
    wire _9767;
    wire _9769;
    wire _9773;
    wire _9776;
    wire [7:0] _9777;
    wire [7:0] _9778;
    wire [7:0] _418;
    reg [7:0] _7282;
    wire _9786;
    wire _9787;
    wire [4:0] _9782;
    wire _9784;
    wire _9779;
    wire _9781;
    wire _9785;
    wire _9788;
    wire [7:0] _9789;
    wire [7:0] _9790;
    wire [7:0] _419;
    reg [7:0] _7279;
    wire [15:0] _7283;
    wire _9798;
    wire _9799;
    wire [4:0] _9794;
    wire _9796;
    wire _9791;
    wire _9793;
    wire _9797;
    wire _9800;
    wire [7:0] _9801;
    wire [7:0] _9802;
    wire [7:0] _420;
    reg [7:0] _7274;
    wire _9810;
    wire _9811;
    wire [4:0] _9806;
    wire _9808;
    wire _9803;
    wire _9805;
    wire _9809;
    wire _9812;
    wire [7:0] _9813;
    wire [7:0] _9814;
    wire [7:0] _421;
    reg [7:0] _7271;
    wire [15:0] _7275;
    wire _9816;
    wire _9817;
    wire _9818;
    wire _9820;
    wire _422;
    reg g_prev_0;
    wire _5981;
    wire _9822;
    wire _9823;
    wire _423;
    reg _5977;
    wire _5973;
    wire _3003;
    wire [17:0] _2998;
    wire [18:0] _2992;
    reg [18:0] _2995;
    wire _2996;
    wire _2997;
    wire [18:0] _2999;
    wire [17:0] _2990;
    wire _2988;
    wire _2989;
    wire [18:0] _2991;
    wire _3000;
    wire [17:0] _2985;
    wire _2980;
    wire _2979;
    wire _2981;
    wire [16:0] _2975;
    wire _2968;
    wire [1:0] _2969;
    wire [3:0] _2970;
    wire [7:0] _2971;
    wire [15:0] _2972;
    wire [16:0] _2973;
    wire [16:0] _2966;
    wire [16:0] _2974;
    wire _2959;
    wire _9907;
    wire _9904;
    wire _9905;
    wire _9906;
    wire _3026;
    wire _3027;
    wire [15:0] _2965;
    wire [15:0] _9889;
    wire [15:0] _9890;
    wire [15:0] _9891;
    wire [15:0] _9893;
    wire [15:0] _9894;
    wire [15:0] _9896;
    wire _9872;
    wire [16:0] _9864;
    reg [16:0] _9867;
    wire [16:0] _9858;
    wire [16:0] _9860;
    reg [16:0] _9863;
    wire _9834;
    wire _9835;
    wire [4:0] _9830;
    wire _9832;
    wire _9827;
    wire _9829;
    wire _9833;
    wire _9836;
    wire [7:0] _9837;
    wire [7:0] _9838;
    wire [7:0] _424;
    reg [7:0] _9826;
    wire [8:0] _9876;
    wire [7:0] _9878;
    wire [7:0] _9879;
    wire [7:0] _9880;
    wire [7:0] _9882;
    wire [7:0] _425;
    reg [7:0] _9847;
    wire [8:0] _9875;
    wire [8:0] _9877;
    wire _9883;
    wire _9884;
    wire _9885;
    wire _9887;
    wire _426;
    reg g_extra_0;
    wire [16:0] _9868;
    wire [16:0] _9854;
    wire _9869;
    wire _3029;
    wire _3030;
    wire _9852;
    wire _3023;
    wire _3022;
    wire _3024;
    wire _9851;
    wire _9853;
    wire _9870;
    wire _2916;
    wire _2917;
    wire _2918;
    wire _9873;
    wire _9849;
    wire _9848;
    wire _9850;
    wire _9874;
    wire [15:0] _9898;
    wire _9843;
    wire _9840;
    wire _9839;
    wire _9841;
    wire _9842;
    wire _9844;
    wire [15:0] _9899;
    wire [15:0] _9901;
    wire [15:0] _427;
    reg [15:0] g_ph_0;
    wire _3025;
    wire _2953;
    wire _2952;
    wire _2951;
    wire _2950;
    wire _2949;
    wire _2948;
    wire _2947;
    wire [7:0] _429;
    reg [7:0] _2585;
    wire _2946;
    reg _2954;
    reg _2957;
    wire _2958;
    wire _2977;
    wire _2978;
    wire _3028;
    wire [17:0] _3019;
    wire _3017;
    wire _3018;
    wire [18:0] _3020;
    wire [17:0] _3015;
    wire [14:0] _3006;
    wire [15:0] _3007;
    reg [15:0] _3010;
    wire [18:0] _3012;
    wire _3013;
    wire _3014;
    wire [18:0] _3016;
    wire _3021;
    wire _9902;
    wire _9903;
    wire _9908;
    wire _9909;
    wire _9911;
    wire _430;
    reg g_hoff_0;
    wire _2960;
    wire [16:0] _2976;
    wire [18:0] _2982;
    wire _2983;
    wire _2984;
    wire [18:0] _2986;
    wire [17:0] _2941;
    wire [18:0] _2934;
    wire _9919;
    wire _9920;
    wire [4:0] _9915;
    wire _9917;
    wire _9912;
    wire _9914;
    wire _9918;
    wire _9921;
    wire [7:0] _9922;
    wire [7:0] _9923;
    wire [7:0] _431;
    reg [7:0] _2928;
    wire _9931;
    wire _9932;
    wire [4:0] _9927;
    wire _9929;
    wire _9924;
    wire _9926;
    wire _9930;
    wire _9933;
    wire [7:0] _9934;
    wire [7:0] _9935;
    wire [7:0] _432;
    reg [7:0] _2925;
    wire [15:0] _2929;
    wire [14:0] _2930;
    wire [18:0] _2932;
    wire [18:0] _2935;
    reg [18:0] _2938;
    wire _2939;
    wire _2940;
    wire [18:0] _2942;
    wire _2987;
    wire _3001;
    wire _1142;
    wire _2920;
    wire _2919;
    wire _2921;
    wire _3002;
    wire _3004;
    wire _9821;
    wire _9937;
    wire _9939;
    wire _9941;
    wire _433;
    reg _5971;
    wire _5967;
    wire _5968;
    wire _5972;
    wire _5974;
    wire _5978;
    wire _5966;
    wire _5982;
    wire [15:0] _9942;
    wire [15:0] _9943;
    wire [15:0] _9944;
    wire [15:0] _9946;
    wire [15:0] _434;
    reg [15:0] g_sr_0;
    wire [14:0] _7267;
    wire [15:0] _7268;
    wire [15:0] _7276;
    wire [15:0] _7284;
    wire _7286;
    wire _9954;
    wire _9955;
    wire [4:0] _9950;
    wire _9952;
    wire _9947;
    wire _9949;
    wire _9953;
    wire _9956;
    wire [7:0] _9957;
    wire [7:0] _9958;
    wire [7:0] _435;
    reg [7:0] _3138;
    wire _7261;
    wire _7262;
    wire _7263;
    wire _7287;
    wire _9960;
    wire _9961;
    wire _9962;
    wire _9963;
    wire _9965;
    wire _436;
    reg g_hunt_0;
    wire _7317;
    wire _7316;
    wire _7318;
    wire _7320;
    wire _7321;
    wire [5:0] _9981;
    wire _3103;
    wire [5:0] _9982;
    wire [5:0] _9983;
    wire [5:0] _9974;
    wire [5:0] _9975;
    wire [5:0] _9976;
    wire [5:0] _9977;
    wire [5:0] _9978;
    wire [5:0] _9984;
    wire [5:0] _9986;
    wire [5:0] _9988;
    wire [5:0] _437;
    reg [5:0] g_left_0;
    wire _3197;
    wire _3198;
    wire _3192;
    wire _3199;
    wire [15:0] _9993;
    wire [15:0] _9994;
    wire [15:0] _10000;
    wire [15:0] _10002;
    wire [15:0] _438;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _5847;
    wire _5848;
    wire _5851;
    wire _5881;
    wire _5883;
    wire _10003;
    wire _10004;
    wire _10005;
    wire _10009;
    wire _8588;
    wire _8583;
    wire _8584;
    wire _8585;
    wire _8586;
    wire _8589;
    wire _10011;
    wire _8614;
    wire _8615;
    wire _8616;
    wire _8617;
    wire _8618;
    wire _8619;
    wire _8620;
    wire _8611;
    wire _8606;
    wire _8607;
    wire _8608;
    wire _8609;
    wire _8612;
    wire _8613;
    wire _8621;
    wire _8604;
    wire _8599;
    wire _8600;
    wire _8601;
    wire _8602;
    wire _8605;
    wire _8622;
    wire _10013;
    wire _439;
    reg _2352;
    wire _10015;
    wire _440;
    wire _3174;
    wire _10023;
    wire _10024;
    wire [4:0] _10020;
    wire [4:0] _10019;
    wire _10021;
    wire _10016;
    wire _10018;
    wire _10022;
    wire _10025;
    wire [7:0] _10026;
    wire [7:0] _10027;
    wire [7:0] _441;
    reg [7:0] _2332;
    wire _2333;
    wire _3175;
    wire _3176;
    wire _3177;
    wire _3178;
    wire _3180;
    wire _3191;
    wire [2:0] _10045;
    wire [2:0] _10063;
    wire [2:0] _10065;
    wire [2:0] _442;
    reg [2:0] g_run_0;
    wire _3101;
    wire _10073;
    wire _10074;
    wire [4:0] _10069;
    wire _10071;
    wire _10066;
    wire _10068;
    wire _10072;
    wire _10075;
    wire [7:0] _10076;
    wire [7:0] _10077;
    wire [7:0] _443;
    reg [7:0] _3092;
    wire [1:0] _3093;
    wire _3095;
    wire _3096;
    wire _3102;
    wire _5991;
    wire _10090;
    wire _10079;
    wire _10091;
    wire _10093;
    wire _444;
    reg g_slip_0;
    wire [1:0] _2906;
    wire _2908;
    wire _2904;
    reg _2901;
    wire _2894;
    wire _2893;
    wire _2892;
    wire _2891;
    wire _2890;
    wire _2889;
    wire _2888;
    wire _2887;
    wire _10101;
    wire _10102;
    wire [4:0] _10097;
    wire _10099;
    wire _10094;
    wire _10096;
    wire _10100;
    wire _10103;
    wire [7:0] _10104;
    wire [7:0] _10105;
    wire [7:0] _445;
    reg [7:0] _2885;
    wire [2:0] _2886;
    reg _2895;
    reg _2898;
    wire _2902;
    wire _2903;
    wire _2905;
    wire _2909;
    wire _2910;
    wire _2914;
    wire _2915;
    wire _3054;
    wire _10113;
    wire _10114;
    wire [4:0] _10109;
    wire _10111;
    wire _10106;
    wire _10108;
    wire _10112;
    wire _10115;
    wire [7:0] _10116;
    wire [7:0] _10117;
    wire [7:0] _446;
    reg [7:0] _2879;
    wire _2880;
    wire _2881;
    wire _2876;
    wire _2882;
    wire _3088;
    wire _10125;
    wire _10126;
    wire [4:0] _10121;
    wire _10123;
    wire _10118;
    wire _10120;
    wire _10124;
    wire _10127;
    wire [7:0] _10128;
    wire [7:0] _10129;
    wire [7:0] _447;
    reg [7:0] _2336;
    wire _2337;
    wire _2347;
    wire _2875;
    wire _3089;
    wire [1:0] _10197;
    wire _3169;
    wire _3164;
    wire _3165;
    wire _3166;
    wire _3167;
    wire _3170;
    wire [1:0] _10199;
    wire _9971;
    wire _9966;
    wire _9967;
    wire _9968;
    wire _9969;
    wire _9972;
    wire [1:0] _10206;
    wire _3155;
    wire _3150;
    wire _3151;
    wire _3152;
    wire _3153;
    wire _3156;
    wire [1:0] _10213;
    wire _4423;
    wire _4424;
    wire _4425;
    wire _4426;
    wire _4427;
    wire _3906;
    wire _4428;
    wire _4429;
    wire [2:0] _4361;
    wire [2:0] _4360;
    wire [2:0] _4359;
    wire [2:0] _4358;
    reg [2:0] f_w_tx_pin;
    wire _10130;
    wire _10131;
    wire [2:0] _10133;
    wire [2:0] f_lane_cmd;
    wire _4420;
    wire _4415;
    wire _4416;
    wire _4417;
    wire _4418;
    wire _4421;
    wire _4422;
    wire _4430;
    wire [1:0] _10215;
    wire [1:0] _449;
    reg [1:0] g_mode_0;
    wire _2345;
    wire _2348;
    wire [1:0] _10216;
    wire [1:0] _450;
    wire _10224;
    wire _10225;
    wire [4:0] _10220;
    wire _10222;
    wire _10217;
    wire _10219;
    wire _10223;
    wire _10226;
    wire [7:0] _10227;
    wire _6126;
    wire _6127;
    wire [7:0] _10228;
    wire [7:0] _451;
    reg [7:0] _2260;
    wire _2261;
    wire _2267;
    wire _2271;
    wire _2277;
    wire _2282;
    wire _2287;
    wire f_pkt_tx_req0;
    wire _3259;
    wire _3260;
    wire _2249;
    wire _2250;
    wire _2246;
    wire _2247;
    wire _2248;
    wire f_late_leaves;
    wire _2252;
    wire _2244;
    wire _2245;
    wire _2253;
    wire _2240;
    wire _2241;
    wire _2242;
    wire f_fetch_rd;
    wire _2255;
    wire _2256;
    wire _2257;
    wire _3261;
    wire _3264;
    wire _3330;
    wire f_tb_rd;
    wire _3243;
    wire _3235;
    wire _3236;
    wire _3244;
    wire f_tb_store;
    wire _5822;
    wire [1:0] _5799;
    wire [1:0] _5798;
    wire [1:0] _5797;
    wire [1:0] _5796;
    reg [1:0] _5800;
    wire _5820;
    wire _5823;
    wire [1:0] _5815;
    wire _5817;
    wire _5818;
    wire f_tb_load;
    wire [1:0] _6552;
    wire _6554;
    wire f_tb_addr;
    wire [1:0] _6548;
    wire _6550;
    wire _4354;
    wire _4353;
    wire _4352;
    wire _4351;
    reg _4355;
    wire _5813;
    wire _5811;
    wire _5809;
    wire _5812;
    wire _5814;
    wire f_tb_home;
    wire _6556;
    wire _6557;
    wire _6558;
    wire _8074;
    wire _10246;
    wire [3:0] _10235;
    wire [1:0] _10234;
    wire [5:0] _10236;
    wire _10232;
    wire _10230;
    wire _10231;
    wire _10233;
    wire [5:0] _10237;
    wire [5:0] _452;
    reg [5:0] _2414;
    wire _3229;
    wire [2:0] _6569;
    wire _6571;
    wire _6566;
    wire _6567;
    wire _6568;
    wire _6572;
    wire _6573;
    wire f_cmp_ptr;
    wire _10248;
    wire _8503;
    wire _8504;
    wire _10250;
    wire [5:0] _10243;
    wire _10241;
    wire _10239;
    wire _10240;
    wire _10242;
    wire [5:0] _10244;
    wire [5:0] _453;
    reg [5:0] _1037;
    wire _3246;
    wire _3247;
    wire _3248;
    wire _3249;
    wire _6403;
    wire _10252;
    wire _454;
    reg f_tb_infl;
    wire [7:0] _10253;
    wire [7:0] _455;
    reg [7:0] f_tb_q;
    wire [7:0] _6235;
    reg [7:0] _10347;
    wire [3:0] _10337;
    wire [3:0] _10336;
    wire [7:0] _10338;
    wire [1:0] _10334;
    wire [5:0] _10333;
    wire [7:0] _10335;
    wire _10331;
    wire [6:0] _10330;
    wire [7:0] _10332;
    reg [7:0] _10339;
    wire [3:0] _10327;
    wire [3:0] _10326;
    wire [7:0] _10328;
    wire [5:0] _10324;
    wire [1:0] _10323;
    wire [7:0] _10325;
    wire [6:0] _10321;
    reg [7:0] _7565;
    wire [3:0] _7545;
    wire [7:0] _7546;
    wire [5:0] _7541;
    wire [7:0] _7542;
    wire [6:0] _7537;
    wire [7:0] _7538;
    wire _7531;
    wire [1:0] _7532;
    wire [3:0] _7533;
    wire [7:0] _7534;
    wire [7:0] _7535;
    wire _7530;
    wire [7:0] _7539;
    wire _7529;
    wire [7:0] _7543;
    wire _7528;
    wire [7:0] _7547;
    wire [7:0] _7566;
    wire _10320;
    wire [7:0] _10322;
    wire [1:0] _7558;
    wire [4:0] _10263;
    wire [3:0] _10259;
    wire _10261;
    wire _10256;
    wire _10257;
    wire _10254;
    wire _10255;
    wire _10258;
    wire _10262;
    wire [4:0] _10264;
    wire [4:0] _456;
    reg [4:0] _7554;
    wire [2:0] _7555;
    wire [2:0] _7527;
    wire _7556;
    wire [1:0] _7559;
    wire [4:0] _7525;
    wire [4:0] _7524;
    wire [4:0] _7523;
    wire [4:0] _7522;
    wire [4:0] _7521;
    wire [4:0] _7520;
    wire [4:0] _7519;
    wire [4:0] _10275;
    wire [2:0] _10272;
    wire _10274;
    wire [4:0] _10276;
    wire [4:0] _10277;
    wire [4:0] _457;
    reg [4:0] _7516;
    wire [4:0] _10281;
    wire [2:0] _10278;
    wire _10280;
    wire [4:0] _10282;
    wire [4:0] _10283;
    wire [4:0] _458;
    reg [4:0] _7513;
    wire [4:0] _10287;
    wire [2:0] _10284;
    wire _10286;
    wire [4:0] _10288;
    wire [4:0] _10289;
    wire [4:0] _459;
    reg [4:0] _7510;
    wire [4:0] _10293;
    wire [2:0] _10290;
    wire _10292;
    wire [4:0] _10294;
    wire [4:0] _10295;
    wire [4:0] _460;
    reg [4:0] _7507;
    wire [4:0] _10299;
    wire [2:0] _10296;
    wire _10298;
    wire [4:0] _10300;
    wire [4:0] _10301;
    wire [4:0] _461;
    reg [4:0] _7504;
    wire [4:0] _10305;
    wire [2:0] _10302;
    wire _10304;
    wire [4:0] _10306;
    wire [4:0] _10307;
    wire [4:0] _462;
    reg [4:0] _7501;
    wire [4:0] _10311;
    wire [2:0] _10308;
    wire _10310;
    wire [4:0] _10312;
    wire [4:0] _10313;
    wire [4:0] _463;
    reg [4:0] _7498;
    wire [4:0] _10317;
    wire [2:0] _10314;
    wire _10316;
    wire [4:0] _10318;
    wire _10269;
    wire _10270;
    wire _10267;
    wire _10265;
    wire _10266;
    wire _10268;
    wire _10271;
    wire [4:0] _10319;
    wire [4:0] _464;
    reg [4:0] _7495;
    wire [39:0] _7517;
    wire [4:0] _7518;
    wire [2:0] _3233;
    wire [2:0] _3232;
    wire [2:0] _3231;
    wire [2:0] _3230;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _7526;
    wire [1:0] _7548;
    wire _7550;
    wire _7551;
    wire [1:0] _7560;
    reg [7:0] _10329;
    wire [1:0] _3240;
    wire [1:0] _3239;
    wire [1:0] _3238;
    wire [1:0] _3237;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _10340;
    wire [7:0] _10341;
    wire [7:0] _465;
    reg [7:0] x_o12;
    wire [7:0] _10348;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _10368;
    wire [2:0] _10354;
    wire _10356;
    wire _10351;
    wire _10352;
    wire _10353;
    wire _10357;
    wire [7:0] _10358;
    wire [7:0] _10359;
    wire _10349;
    wire [7:0] _10360;
    wire [7:0] _10362;
    wire [7:0] _467;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _10369;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _10389;
    wire [2:0] _10375;
    wire _10377;
    wire _10372;
    wire _10373;
    wire _10374;
    wire _10378;
    wire [7:0] _10379;
    wire [7:0] _10380;
    wire _10370;
    wire [7:0] _10381;
    wire [7:0] _10383;
    wire [7:0] _469;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _10390;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _10410;
    wire [2:0] _10396;
    wire _10398;
    wire _10393;
    wire _10394;
    wire _10395;
    wire _10399;
    wire [7:0] _10400;
    wire [7:0] _10401;
    wire _10391;
    wire [7:0] _10402;
    wire [7:0] _10404;
    wire [7:0] _471;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _10411;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _10431;
    wire [2:0] _10417;
    wire _10419;
    wire _10414;
    wire _10415;
    wire _10416;
    wire _10420;
    wire [7:0] _10421;
    wire [7:0] _10422;
    wire _10412;
    wire [7:0] _10423;
    wire [7:0] _10425;
    wire [7:0] _473;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _10432;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _6223;
    reg [7:0] f_cmp_a;
    wire [8:0] _6244;
    wire [8:0] _6268;
    wire [8:0] _6280;
    wire [7:0] _6281;
    wire [2:0] _6222;
    reg [7:0] f_cmp_res;
    wire _6289;
    reg _10443;
    wire _10434;
    wire _10433;
    wire _10435;
    wire _10437;
    wire _475;
    reg x_o53;
    wire _10444;
    wire f_cmp_z;
    wire x_v53;
    wire _6221;
    wire f_cmp_z1;
    wire [15:0] _6211;
    wire [2:0] _6212;
    reg _6307;
    wire [5:0] _10449;
    wire [5:0] _10450;
    wire [5:0] _10451;
    wire [5:0] _10452;
    wire _10446;
    wire [5:0] _10453;
    wire _10445;
    wire [5:0] _10460;
    wire [5:0] _10462;
    wire [5:0] _477;
    reg [5:0] x_o2;
    wire [5:0] _10466;
    wire [5:0] x_v2;
    wire [99:0] _1298;
    wire [5:0] _1299;
    wire [5:0] _2037;
    wire [99:0] _1286;
    wire [5:0] _1287;
    wire [5:0] _1758;
    wire [5:0] _1545;
    wire [5:0] _1332;
    reg [5:0] _6773;
    wire _6774;
    wire _6775;
    wire [7:0] _10474;
    wire [7:0] _10472;
    wire [7:0] _10475;
    wire _10469;
    wire [7:0] _10470;
    wire _10468;
    wire [7:0] _10476;
    wire _10467;
    wire [7:0] _10477;
    wire [7:0] _10479;
    wire [7:0] _479;
    reg [7:0] x_o7;
    wire [7:0] _10486;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _640;
    wire [7:0] f_changed_all;
    wire [7:0] _1348;
    wire _1350;
    wire _1351;
    wire [7:0] f_chgmask1;
    wire _1347;
    wire _1352;
    wire [7:0] _1341;
    wire [7:0] _1339;
    wire [7:0] _482;
    reg [7:0] _569;
    reg [7:0] f_pins_s;
    wire [7:0] _1340;
    wire [7:0] _1342;
    wire _1344;
    wire [99:0] _1277;
    wire [5:0] _1278;
    wire _1280;
    wire f_valid1;
    wire _1345;
    wire _1353;
    wire _1475;
    wire _1485;
    wire _1530;
    wire _1531;
    wire _1535;
    wire _1536;
    wire f_fire1;
    wire [1:0] _1769;
    wire [1:0] f_winner;
    reg [2:0] _7720;
    wire [2:0] f_a_rst;
    wire _10487;
    wire _3910;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _10488;
    wire [15:0] _10504;
    wire [15:0] _10506;
    wire [15:0] _483;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _10513;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _3557;
    wire [15:0] _3556;
    wire _3558;
    wire [1:0] _3551;
    wire _3553;
    wire _3554;
    wire _3549;
    wire _663;
    wire _660;
    wire _661;
    wire f_late;
    wire _3547;
    wire _3548;
    wire _3550;
    wire _3555;
    wire _3559;
    wire _3561;
    wire _3592;
    wire f_viol_now;
    wire [2:0] _10529;
    wire [2:0] _10532;
    wire _8500;
    wire [23:0] _6219;
    wire [23:0] _6218;
    wire [23:0] _6217;
    wire [23:0] _6216;
    wire [23:0] _6215;
    wire [23:0] _6214;
    wire [23:0] _6213;
    reg [23:0] f_cmp_op;
    wire _8498;
    wire _8501;
    wire [2:0] _10520;
    wire [2:0] _10518;
    wire _6419;
    wire f_cmp_run;
    wire [2:0] _10521;
    wire _10516;
    wire [2:0] _10522;
    wire _10515;
    wire [2:0] _10533;
    wire _10514;
    wire [2:0] _10541;
    wire [2:0] _10543;
    wire [2:0] _485;
    reg [2:0] x_o1;
    wire [2:0] _10550;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _10556;
    wire f_in_compute;
    wire _10554;
    wire _10557;
    wire [127:0] _10558;
    wire _10553;
    wire [127:0] _10559;
    wire _10552;
    wire [127:0] _10562;
    wire _10551;
    wire [127:0] _10564;
    wire [127:0] _487;
    reg [127:0] x_o3;
    wire [127:0] _10568;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _620;
    wire [5:0] _621;
    wire _623;
    wire f_valid0;
    wire _631;
    wire _651;
    wire _1021;
    wire _1204;
    wire _1263;
    wire _1264;
    wire _1270;
    wire _1323;
    wire f_fire0;
    wire _1881;
    wire _1882;
    wire _2044;
    wire _10569;
    wire f_in_eval;
    wire _10570;
    wire _10571;
    wire _10578;
    wire _489;
    reg _3904;
    wire _3905;
    wire _3907;
    reg _3899;
    wire _3900;
    wire _10581;
    wire _10580;
    wire _10582;
    wire _10583;
    wire _490;
    reg _3896;
    wire _3901;
    wire f_stop_me;
    wire [1:0] _10922;
    wire _3888;
    reg _3891;
    wire _3892;
    wire _3882;
    reg _3885;
    wire _10585;
    wire [7:0] _10586;
    wire [7:0] _10587;
    wire [7:0] _491;
    reg [7:0] _2048;
    wire _2049;
    wire [7:0] _10597;
    wire [7:0] _10598;
    wire [3:0] _10593;
    wire _10595;
    wire _10590;
    wire _10591;
    wire _10588;
    wire _10589;
    wire _10592;
    wire _10596;
    wire [7:0] _10599;
    wire [7:0] _492;
    reg [7:0] _599;
    wire _3878;
    wire _3879;
    wire _3880;
    wire [7:0] _3870;
    wire [7:0] _3869;
    wire [7:0] _3871;
    wire _3872;
    wire _3873;
    wire _10600;
    wire [6:0] _10608;
    wire [6:0] _493;
    reg [6:0] _2061;
    wire _3866;
    wire _3867;
    wire [5:0] _10612;
    wire [15:0] _10609;
    wire _10610;
    wire _10611;
    wire [5:0] _10613;
    wire [5:0] _494;
    reg [5:0] _3862;
    wire [6:0] _3863;
    wire _3864;
    wire [6:0] _2067;
    wire _10618;
    wire _10616;
    wire _10619;
    wire [6:0] _10621;
    wire _10614;
    wire [6:0] _10622;
    wire [6:0] _495;
    reg [6:0] _2069;
    wire [5:0] _10626;
    wire [15:0] _10623;
    wire _10624;
    wire _10625;
    wire [5:0] _10627;
    wire [5:0] _496;
    reg [5:0] _3857;
    wire [6:0] _3858;
    wire _3859;
    wire _3865;
    wire _3868;
    wire _3874;
    wire _3854;
    wire _3875;
    wire [7:0] _3850;
    wire _3851;
    wire _3852;
    wire [5:0] _10630;
    wire _10629;
    wire [5:0] _10631;
    wire [5:0] _10632;
    wire [5:0] _497;
    reg [5:0] _3846;
    wire [6:0] _3847;
    wire _3848;
    wire _10637;
    wire [6:0] _10605;
    wire _10604;
    wire [6:0] _10607;
    wire _10635;
    wire _10638;
    wire [6:0] _10640;
    wire _10633;
    wire [6:0] _10641;
    wire [6:0] _498;
    reg [6:0] _2066;
    wire [5:0] _10643;
    wire _10642;
    wire [5:0] _10644;
    wire [5:0] _10645;
    wire [5:0] _499;
    reg [5:0] _3841;
    wire gnd;
    wire [6:0] _3842;
    wire _3843;
    wire _3849;
    wire _3853;
    wire _3876;
    wire [7:0] _10652;
    wire [7:0] _10653;
    wire [7:0] _500;
    reg [7:0] _10648;
    wire [7:0] _10660;
    wire [7:0] _10661;
    wire [7:0] _501;
    reg [7:0] _10656;
    wire [7:0] _10668;
    wire [7:0] _10669;
    wire [7:0] _502;
    reg [7:0] _10664;
    wire [7:0] _10676;
    wire [7:0] _10677;
    wire [7:0] _503;
    reg [7:0] _10672;
    wire [31:0] _10882;
    wire [31:0] _10880;
    wire [31:0] _10792;
    wire [30:0] _10790;
    wire [31:0] _10791;
    wire [31:0] _10793;
    wire [30:0] _10787;
    wire [31:0] _10788;
    wire [30:0] _10780;
    wire [31:0] _10781;
    wire [31:0] _10783;
    wire [30:0] _10777;
    wire [31:0] _10778;
    wire [30:0] _10770;
    wire [31:0] _10771;
    wire [31:0] _10773;
    wire [30:0] _10767;
    wire [31:0] _10768;
    wire [30:0] _10760;
    wire [31:0] _10761;
    wire [31:0] _10763;
    wire [30:0] _10757;
    wire [31:0] _10758;
    wire [30:0] _10750;
    wire [31:0] _10751;
    wire [31:0] _10753;
    wire [30:0] _10747;
    wire [31:0] _10748;
    wire [30:0] _10740;
    wire [31:0] _10741;
    wire [31:0] _10743;
    wire [30:0] _10737;
    wire [31:0] _10738;
    wire [30:0] _10730;
    wire [31:0] _10731;
    wire [31:0] _10733;
    wire [30:0] _10727;
    wire [31:0] _10728;
    wire [30:0] _10720;
    wire [31:0] _10721;
    wire [31:0] _10723;
    wire [30:0] _10717;
    wire [31:0] _10718;
    wire [7:0] _10711;
    wire [7:0] _10710;
    wire [7:0] _10709;
    wire [7:0] _10708;
    wire [7:0] _10707;
    wire [7:0] _10706;
    wire [7:0] _10705;
    wire [7:0] _10704;
    wire [7:0] _10703;
    wire [7:0] _10702;
    wire [7:0] _10701;
    wire [7:0] _10700;
    wire [7:0] _10699;
    wire [7:0] _10698;
    wire [7:0] _10697;
    wire [127:0] _505;
    wire [7:0] _10696;
    wire [3:0] _10693;
    wire [3:0] _10695;
    reg [7:0] _10712;
    wire [31:0] _10713;
    wire _10690;
    wire _10691;
    wire [31:0] _10795;
    wire [31:0] _10688;
    wire [31:0] _10796;
    wire [31:0] _506;
    reg [31:0] _10686;
    wire [31:0] _10714;
    wire _10715;
    wire [31:0] _10724;
    wire _10725;
    wire [31:0] _10734;
    wire _10735;
    wire [31:0] _10744;
    wire _10745;
    wire [31:0] _10754;
    wire _10755;
    wire [31:0] _10764;
    wire _10765;
    wire [31:0] _10774;
    wire _10775;
    wire [31:0] _10784;
    wire _10785;
    wire [31:0] _10794;
    wire [31:0] _10881;
    wire f_sw_match;
    wire _10884;
    wire _10886;
    wire _2237;
    wire _2236;
    wire f_store_we;
    wire _10874;
    wire _10875;
    wire _10877;
    wire _10879;
    wire [7:0] _2311;
    wire _10818;
    wire [7:0] _10809;
    wire [7:0] _10810;
    wire [7:0] _10811;
    wire [7:0] _10812;
    wire [7:0] _10813;
    wire [7:0] _507;
    reg [7:0] _10603;
    wire _10816;
    wire _10819;
    wire [7:0] _10821;
    wire _10814;
    wire [7:0] _10822;
    wire [7:0] _508;
    reg [7:0] _2313;
    wire [12:0] _2315;
    wire [12:0] _10825;
    wire [12:0] _10826;
    wire [12:0] _10824;
    wire [12:0] _10827;
    wire [12:0] _509;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _10870;
    wire [15:0] _10797;
    wire _10798;
    wire _10799;
    wire _10830;
    wire _510;
    reg _6037;
    wire [15:0] _10800;
    wire _10801;
    wire _10802;
    wire _10833;
    wire _511;
    reg _6033;
    wire [15:0] _10803;
    wire _10804;
    wire _10805;
    wire _10836;
    wire _512;
    reg _6029;
    wire _8459;
    wire _8460;
    wire _8461;
    wire [3:0] _10806;
    wire _10808;
    wire _10839;
    wire _10840;
    wire _513;
    reg _6025;
    wire _8458;
    wire f_spec_we;
    wire [3:0] _10649;
    wire _10651;
    wire _10843;
    wire [3:0] _10657;
    wire _10659;
    wire _10845;
    wire [3:0] _10665;
    wire _10667;
    wire _10847;
    wire [3:0] _10673;
    wire _10675;
    wire _10849;
    wire _5900;
    wire _5897;
    wire _5898;
    wire _5899;
    wire _5901;
    wire _10850;
    wire _514;
    reg _10864;
    wire _2503;
    wire _2504;
    wire _10853;
    wire _515;
    reg _2235;
    wire _10861;
    wire _10865;
    wire _10866;
    wire _10867;
    wire _10872;
    wire _10682;
    wire _10856;
    wire _10855;
    wire _10857;
    wire _10858;
    wire _516;
    reg _10680;
    wire _10681;
    wire _10683;
    wire _10860;
    wire _10873;
    wire _517;
    reg f_sweeping;
    wire _10887;
    wire _518;
    reg f_image_valid;
    wire _10890;
    wire [3:0] _5762;
    wire _10889;
    wire _10891;
    wire _5758;
    wire _5759;
    wire _5755;
    wire _5756;
    wire _4674;
    wire _5757;
    wire _5760;
    wire _10892;
    wire _519;
    reg _3834;
    wire _3838;
    wire _3877;
    wire _3881;
    wire _3886;
    wire _10893;
    wire _10894;
    wire _520;
    reg _1041;
    wire f_slot;
    wire _3831;
    wire _3887;
    wire f_start_ok;
    wire [1:0] _10924;
    wire [1:0] _521;
    reg [1:0] x_o0;
    wire _551;
    wire [1:0] _10928;
    wire [1:0] x_v0;
    wire _547;
    wire _559;
    wire _10929;
    wire _523;
    wire _10933;
    wire _10931;
    wire _4669;
    wire _2114;
    wire _2109;
    wire _2115;
    wire _4670;
    wire _10932;
    wire _10934;
    wire [6:0] _10938;
    wire [6:0] _524;
    reg [6:0] _550;
    wire [2:0] _11011;
    wire [7:0] _11014;
    wire [2:0] _11010;
    reg [7:0] _11029;
    wire [12:0] _11007;
    wire [12:0] _11006;
    wire _11008;
    wire [7:0] _11030;
    wire [15:0] _11004;
    wire _11005;
    wire [7:0] _11033;
    wire _11003;
    wire [7:0] _11038;
    wire _11001;
    wire [7:0] _11039;
    wire [13:0] _10998;
    wire [13:0] _10997;
    wire _10999;
    wire [7:0] _11046;
    wire [12:0] _10957;
    wire [15:0] _10959;
    wire [15:0] _10956;
    wire [2:0] _10951;
    wire _10953;
    wire _10950;
    wire _10954;
    wire [15:0] _10960;
    wire [7:0] _10946;
    wire [15:0] _10947;
    wire [7:0] _10943;
    wire [15:0] _10944;
    wire _10942;
    wire [15:0] _10945;
    wire _10940;
    wire [15:0] _10948;
    wire [15:0] _10961;
    wire [15:0] _10962;
    wire [15:0] _525;
    reg [15:0] _2215;
    wire [9:0] _4671;
    wire _4673;
    wire [7:0] _11135;
    wire [2:0] _2116;
    reg [7:0] _11159;
    wire _527;
    reg _2128;
    reg _2131;
    wire [6:0] _10963;
    wire [6:0] _10964;
    wire [6:0] _528;
    reg [6:0] _2125;
    wire [7:0] _2132;
    wire _10970;
    wire [7:0] _10971;
    wire [7:0] _10972;
    wire [7:0] _10974;
    wire [7:0] _529;
    reg [7:0] _2112;
    wire _2113;
    wire [1:0] _10979;
    wire _10976;
    wire _10977;
    wire [1:0] _10980;
    wire _2102;
    wire _2103;
    wire [1:0] _10981;
    wire [1:0] _10983;
    wire [1:0] _530;
    reg [1:0] _2106;
    wire _2108;
    wire _10995;
    wire [7:0] _11160;
    wire [6:0] _10992;
    wire [7:0] _10994;
    wire [2:0] _10985;
    wire _2096;
    wire _2092;
    wire _2097;
    wire [2:0] _10986;
    wire [2:0] _10988;
    wire [2:0] _531;
    reg [2:0] _2100;
    wire _6009;
    wire [7:0] _11161;
    reg _2095;
    wire _533;
    reg _2088;
    reg _2091;
    wire _6002;
    wire _6003;
    wire _6004;
    wire [7:0] _11162;
    wire _10967;
    reg _10966;
    wire _10968;
    wire [7:0] _11166;
    wire [7:0] _534;
    reg [7:0] _10991;
    wire _11167;
    wire vdd;
    wire _536;
    wire _538;
    wire _540;
    reg _2082;
    reg _2084;
    wire _2085;
    wire _11168;
    assign _604 = 24'b000000000000000000000000;
    assign _607 = f_tr_first ? _604 : f_tr_gap;
    assign _608 = _602 ? _607 : _605;
    assign _1 = _608;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _605 <= _604;
        else
            _605 <= _1;
    end
    assign _2181 = { _605,
                     _575 };
    assign _2175 = _45[11:0];
    assign _2172 = _2165 < _2162;
    assign _2173 = f_s2_two & _2172;
    assign _2174 = _2173 ? _2162 : _2165;
    assign _2176 = _2174 < _2175;
    assign _2177 = _2176 ? _2175 : _2174;
    assign _2178 = _2158 ? _2174 : _2177;
    assign _2164 = 12'b000000000000;
    assign _1874 = 12'b111111111111;
    assign _1871 = _1869[11:0];
    assign _1868 = 13'b0000000000000;
    assign _1865 = 9'b000000000;
    assign _1866 = { _1865,
                     _1862 };
    assign _1867 = _1858 - _1866;
    assign _1861 = 4'b0000;
    assign _1833 = f_wt_d[3:0];
    assign _1834 = _616 ? _1833 : _1829;
    assign _2 = _1834;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1862 <= _1861;
        else
            _1862 <= _2;
    end
    assign _1863 = { _1865,
                     _1862 };
    assign _1846 = f_wt_d[17:5];
    assign _1844 = 13'b1111111111111;
    assign _1843 = _1841[12:0];
    assign _1835 = 16'b0001111111111111;
    assign _1842 = _1835 < _1841;
    assign _1845 = _1842 ? _1844 : _1843;
    assign _1847 = _616 ? _1846 : _1845;
    assign _3 = _1847;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1858 <= _1868;
        else
            _1858 <= _3;
    end
    assign _1864 = _1858 < _1863;
    assign _1869 = _1864 ? _1868 : _1867;
    assign _1855 = 13'b0111111111111;
    assign _1870 = _1855 < _1869;
    assign _1873 = _1870 ? _1874 : _1871;
    assign _1853 = 1'b0;
    assign _1850 = f_wt_d[4:4];
    assign _1848 = 16'b1111111111111111;
    assign _1849 = _1841 == _1848;
    assign _1851 = _616 ? _1850 : _1849;
    assign _4 = _1851;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1854 <= _1853;
        else
            _1854 <= _4;
    end
    assign _1875 = _1854 ? _1874 : _1873;
    assign _5 = _1875;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2165 <= _2164;
        else
            _2165 <= _5;
    end
    assign _1878 = _1841[11:0];
    assign _1876 = 16'b0000111111111111;
    assign _1877 = _1876 < _1841;
    assign _1880 = _1877 ? _1874 : _1878;
    assign _6 = _1880;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2162 <= _2164;
        else
            _2162 <= _6;
    end
    assign _2166 = _2162 < _2165;
    assign _2167 = f_s2_two & _2166;
    assign _2168 = _2167 ? _2162 : _2165;
    assign _2159 = _45[23:12];
    assign _2169 = _2159 < _2168;
    assign _2170 = _2169 ? _2159 : _2168;
    assign _2157 = 8'b00000000;
    assign _2158 = _2142 == _2157;
    assign _2171 = _2158 ? _2168 : _2170;
    assign _2155 = 8'b11111111;
    assign _2154 = _2152[7:0];
    assign _2149 = 2'b10;
    assign _2148 = 2'b01;
    assign _7 = _2080;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_s2_two <= _1853;
        else
            f_s2_two <= _7;
    end
    assign _2150 = f_s2_two ? _2149 : _2148;
    assign _2144 = 7'b0000000;
    assign _2151 = { _2144,
                     _2150 };
    assign _2142 = _45[31:24];
    assign _2143 = { gnd,
                     _2142 };
    assign _2152 = _2143 + _2151;
    assign _2153 = _2152[8:8];
    assign _2156 = _2153 ? _2155 : _2154;
    assign _2179 = { _2156,
                     _2171,
                     _2178 };
    assign _2121 = 32'b00000000000000000000000000000000;
    assign _2133 = _2122[31:8];
    assign _2134 = { _2132,
                     _2133 };
    assign _2135 = _2119 ? _2134 : _2122;
    assign _8 = _2135;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2122 <= _2121;
        else
            _2122 <= _8;
    end
    assign _2180 = f_s2_v ? _2179 : _2122;
    assign _2182 = f_tw_v ? _2181 : _2180;
    assign _2200 = f_s2_v | f_host_cov_we;
    assign _2201 = _2200 | f_tw_v;
    assign _2205 = ~ f_tw_v;
    assign _2198 = ~ f_sweeping;
    assign _2193 = ~ f_tw_v;
    assign _2191 = ~ f_wt_v;
    assign _2189 = ~ f_s1_v;
    assign _2187 = ~ f_s2_v;
    assign _2186 = _2185 & _559;
    assign _2188 = _2186 & _2187;
    assign _2190 = _2188 & _2189;
    assign _2192 = _2190 & _2191;
    assign _2194 = _2192 & _2193;
    assign f_host_cov_we = _2194 & _2198;
    assign _2203 = ~ f_host_cov_we;
    assign _2202 = ~ f_s2_v;
    assign _2204 = _2202 & _2203;
    assign _2206 = _2204 & _2205;
    assign _12 = _2209;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2231 <= _2157;
        else
            _2231 <= _12;
    end
    assign _13 = f_s1_addr;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_s2_addr <= _2157;
        else
            f_s2_addr <= _13;
    end
    assign _2219 = _2215[9:2];
    assign _2220 = _2218 ? _2219 : _2212;
    assign _2221 = _2119 ? _2220 : _2212;
    assign _14 = _2221;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2212 <= _2157;
        else
            _2212 <= _14;
    end
    assign _2222 = _2215[9:2];
    assign _2223 = _2185 ? _2212 : _2222;
    assign _2224 = f_s1_v ? f_s1_addr : _2223;
    assign _2228 = f_s2_v ? f_s2_addr : _2224;
    assign _2232 = f_tw_v ? _2231 : _2228;
    assign _2500 = _2492 & _2490;
    assign _2499 = _2492 & _2488;
    assign _2498 = _2492 & _2486;
    assign _2497 = _2492 & _2484;
    assign _2496 = _2492 & _2481;
    assign _2495 = _2492 & _2478;
    assign _2494 = _2492 & _2474;
    assign _2492 = ~ _2465;
    assign _2493 = _2492 & _2470;
    assign _2490 = _2483 & _2480;
    assign _2491 = _2465 & _2490;
    assign _2488 = _2483 & _2477;
    assign _2489 = _2465 & _2488;
    assign _2486 = _2483 & _2473;
    assign _2487 = _2465 & _2486;
    assign _2483 = ~ _2466;
    assign _2484 = _2483 & _2469;
    assign _2485 = _2465 & _2484;
    assign _2480 = _2476 & _2472;
    assign _2481 = _2466 & _2480;
    assign _2482 = _2465 & _2481;
    assign _2476 = ~ _2467;
    assign _2477 = _2476 & _2468;
    assign _2478 = _2466 & _2477;
    assign _2479 = _2465 & _2478;
    assign _2472 = ~ _2468;
    assign _2473 = _2467 & _2472;
    assign _2474 = _2466 & _2473;
    assign _2475 = _2465 & _2474;
    assign _2468 = _2464[0:0];
    assign _2467 = _2464[1:1];
    assign _2469 = _2467 & _2468;
    assign _2466 = _2464[2:2];
    assign _2470 = _2466 & _2469;
    assign _2463 = _2462[3:0];
    assign _2459 = _2458[3:0];
    assign _2464 = f_store_we ? _2463 : _2459;
    assign _2465 = _2464[3:3];
    assign _2471 = _2465 & _2470;
    assign _2501 = { _2471,
                     _2475,
                     _2479,
                     _2482,
                     _2485,
                     _2487,
                     _2489,
                     _2491,
                     _2493,
                     _2494,
                     _2495,
                     _2496,
                     _2497,
                     _2498,
                     _2499,
                     _2500 };
    assign _2508 = _2504 ? _2132 : _2507;
    assign _17 = _2508;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2507 <= _2157;
        else
            _2507 <= _17;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2871 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2871;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wd0 <= _2157;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _3228 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _3228;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wd1 <= _2157;
        else
            f_pkt_wd1 <= _21;
    end
    assign _3271 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _3271;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_w <= _2157;
        else
            f_tb_w <= _22;
    end
    assign _3278 = _3274 ? _2132 : _3277;
    assign _23 = _3278;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3277 <= _2157;
        else
            _3277 <= _23;
    end
    assign _3300 = _3296 ? _3277 : _3299;
    assign _24 = _3300;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3299 <= _2157;
        else
            _3299 <= _24;
    end
    assign _3301 = f_tb_wv ? f_tb_w : _3299;
    assign _3302 = f_pkt_g1 ? f_pkt_wd1 : _3301;
    assign _3303 = f_pkt_g0 ? f_pkt_wd0 : _3302;
    assign _3304 = f_store_we ? _2507 : _3303;
    assign _3305 = { _3304,
                     _3304 };
    assign _3306 = { _3305,
                     _3305 };
    assign _3307 = { _3306,
                     _3306 };
    assign _3308 = { _3307,
                     _3307 };
    assign _3326 = f_store_we | _3325;
    assign _3324 = f_pkt_gh & _3323;
    assign _3310 = f_pkt_g1 & _2391;
    assign _3309 = f_pkt_g0 & _2324;
    assign _3311 = _3309 | _3310;
    assign _3312 = _3311 | f_tb_wr;
    assign _3325 = _3312 | _3324;
    assign _3334 = ~ _3325;
    assign _3328 = f_pkt_g0 | f_pkt_g1;
    assign _3332 = _3328 | f_tb_rd;
    assign _3333 = _3332 | f_pkt_gh;
    assign _3335 = _3333 & _3334;
    assign _3327 = f_fetch_rd | f_sweeping;
    assign _3336 = _3327 | _3335;
    assign _3349 = f_beat[0:0];
    assign _3347 = f_beat[1:1];
    assign _3348 = _3347 ? _2071 : _2063;
    assign _3350 = { _3348,
                     _3349 };
    assign _3345 = f_sw_cnt[11:4];
    assign _3337 = _2215[11:0];
    assign _3338 = _2504 ? _3337 : _2462;
    assign _28 = _3338;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2462 <= _2164;
        else
            _2462 <= _28;
    end
    assign _3340 = _2462[11:4];
    assign _3339 = _2458[11:4];
    assign _3341 = f_store_we ? _3340 : _3339;
    assign _3346 = f_sweeping ? _3345 : _3341;
    assign _3351 = f_fetch_rd ? _3350 : _3346;
    assign _3498 = _3365 & _3497;
    assign _3499 = ~ _3498;
    assign _3500 = f_poe & _3499;
    assign _3501 = ~ _3365;
    assign _3502 = _3497 & _3501;
    assign _3583 = { _3576,
                     _3579,
                     _3582 };
    assign _3546 = { _3519,
                     _3541,
                     _3545,
                     _189 };
    assign _3509 = _3507[5:4];
    assign _3515 = { _3509,
                     _3514 };
    assign _3508 = _3507[3:0];
    assign _3503 = _2048[5:4];
    always @* begin
        case (_3503)
        0:
            _3584 = _3508;
        1:
            _3584 = _3515;
        2:
            _3584 = _3546;
        default:
            _3584 = _3583;
        endcase
    end
    assign _11164 = ~ _162;
    assign _11163 = ~ _163;
    assign _11165 = { _173,
                      _172,
                      _171,
                      _164,
                      _11163,
                      _11164,
                      _161,
                      _160 };
    assign _3652 = _3628 ? _3651 : _3631;
    assign _36 = _3652;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3631 <= _2157;
        else
            _3631 <= _36;
    end
    assign _37 = _3631;
    assign _11158 = _8433 ? _2157 : _37;
    assign _3771 = 4'b1111;
    assign _3772 = _38 == _3771;
    assign _3773 = _3656 & _3772;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3774 <= _2157;
        else
            if (_3773)
                _3774 <= _341;
    end
    assign _3765 = 4'b1110;
    assign _3766 = _38 == _3765;
    assign _3767 = _3656 & _3766;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3768 <= _2157;
        else
            if (_3767)
                _3768 <= _341;
    end
    assign _3759 = 4'b1101;
    assign _3760 = _38 == _3759;
    assign _3761 = _3656 & _3760;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3762 <= _2157;
        else
            if (_3761)
                _3762 <= _341;
    end
    assign _3753 = 4'b1100;
    assign _3754 = _38 == _3753;
    assign _3755 = _3656 & _3754;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3756 <= _2157;
        else
            if (_3755)
                _3756 <= _341;
    end
    assign _3747 = 4'b1011;
    assign _3748 = _38 == _3747;
    assign _3749 = _3656 & _3748;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3750 <= _2157;
        else
            if (_3749)
                _3750 <= _341;
    end
    assign _3741 = 4'b1010;
    assign _3742 = _38 == _3741;
    assign _3743 = _3656 & _3742;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3744 <= _2157;
        else
            if (_3743)
                _3744 <= _341;
    end
    assign _3735 = 4'b1001;
    assign _3736 = _38 == _3735;
    assign _3737 = _3656 & _3736;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3738 <= _2157;
        else
            if (_3737)
                _3738 <= _341;
    end
    assign _3729 = 4'b1000;
    assign _3730 = _38 == _3729;
    assign _3731 = _3656 & _3730;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3732 <= _2157;
        else
            if (_3731)
                _3732 <= _341;
    end
    assign _3723 = 4'b0111;
    assign _3724 = _38 == _3723;
    assign _3725 = _3656 & _3724;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3726 <= _2157;
        else
            if (_3725)
                _3726 <= _341;
    end
    assign _3717 = 4'b0110;
    assign _3718 = _38 == _3717;
    assign _3719 = _3656 & _3718;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3720 <= _2157;
        else
            if (_3719)
                _3720 <= _341;
    end
    assign _3711 = 4'b0101;
    assign _3712 = _38 == _3711;
    assign _3713 = _3656 & _3712;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3714 <= _2157;
        else
            if (_3713)
                _3714 <= _341;
    end
    assign _3705 = 4'b0100;
    assign _3706 = _38 == _3705;
    assign _3707 = _3656 & _3706;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3708 <= _2157;
        else
            if (_3707)
                _3708 <= _341;
    end
    assign _3699 = 4'b0011;
    assign _3700 = _38 == _3699;
    assign _3701 = _3656 & _3700;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3702 <= _2157;
        else
            if (_3701)
                _3702 <= _341;
    end
    assign _3693 = 4'b0010;
    assign _3694 = _38 == _3693;
    assign _3695 = _3656 & _3694;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3696 <= _2157;
        else
            if (_3695)
                _3696 <= _341;
    end
    assign _3687 = 4'b0001;
    assign _3688 = _38 == _3687;
    assign _3689 = _3656 & _3688;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3690 <= _2157;
        else
            if (_3689)
                _3690 <= _341;
    end
    assign _3663 = f_rx_rc[3:0];
    assign _3664 = _3662 + _3663;
    assign _3658 = _38 + _3687;
    assign _3659 = _3656 ? _3658 : _38;
    assign _3665 = _338 ? _3664 : _3659;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3668 <= _1861;
        else
            _3668 <= _3665;
    end
    assign _38 = _3668;
    assign _3682 = _38 == _1861;
    assign _3683 = _3656 & _3682;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3684 <= _2157;
        else
            if (_3683)
                _3684 <= _341;
    end
    assign _3677 = _3662 + _3687;
    assign _3678 = _3675 ? _3677 : _3662;
    assign _39 = _3678;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3662 <= _1861;
        else
            _3662 <= _39;
    end
    always @* begin
        case (_3662)
        0:
            _3775 = _3684;
        1:
            _3775 = _3690;
        2:
            _3775 = _3696;
        3:
            _3775 = _3702;
        4:
            _3775 = _3708;
        5:
            _3775 = _3714;
        6:
            _3775 = _3720;
        7:
            _3775 = _3726;
        8:
            _3775 = _3732;
        9:
            _3775 = _3738;
        10:
            _3775 = _3744;
        11:
            _3775 = _3750;
        12:
            _3775 = _3756;
        13:
            _3775 = _3762;
        14:
            _3775 = _3768;
        default:
            _3775 = _3774;
        endcase
    end
    assign _40 = _3775;
    assign _11155 = _163 ? _2157 : _40;
    assign _11149 = _43[47:40];
    assign _11148 = _43[39:32];
    assign _11147 = _43[31:24];
    assign _11146 = _43[23:16];
    assign _11145 = _43[15:8];
    assign _3817 = 2'b11;
    assign _3818 = _3782 == _3817;
    assign _3819 = _3779 & _3818;
    assign _3816 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3820 <= _3816;
        else
            if (_3819)
                _3820 <= _97;
    end
    assign _3812 = _3782 == _2149;
    assign _3813 = _3779 & _3812;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3814 <= _3816;
        else
            if (_3813)
                _3814 <= _97;
    end
    assign _3806 = _3782 == _2148;
    assign _3807 = _3779 & _3806;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3808 <= _3816;
        else
            if (_3807)
                _3808 <= _97;
    end
    assign _3799 = 2'b00;
    assign _3784 = _3782 + _2148;
    assign _3785 = _3779 ? _3784 : _3782;
    assign _41 = _3785;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3782 <= _3799;
        else
            _3782 <= _41;
    end
    assign _3800 = _3782 == _3799;
    assign _3801 = _3779 & _3800;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3802 <= _3816;
        else
            if (_3801)
                _3802 <= _97;
    end
    assign _3795 = _3793 + _2148;
    assign _3796 = _3790 ? _3795 : _3793;
    assign _42 = _3796;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3793 <= _3799;
        else
            _3793 <= _42;
    end
    always @* begin
        case (_3793)
        0:
            _3821 = _3802;
        1:
            _3821 = _3808;
        2:
            _3821 = _3814;
        default:
            _3821 = _3820;
        endcase
    end
    assign _43 = _3821;
    assign _11144 = _43[7:0];
    assign _11143 = _2215[2:0];
    always @* begin
        case (_11143)
        0:
            _11150 = _11144;
        1:
            _11150 = _11145;
        2:
            _11150 = _11146;
        3:
            _11150 = _11147;
        4:
            _11150 = _11148;
        default:
            _11150 = _11149;
        endcase
    end
    assign _11152 = _162 ? _2157 : _11150;
    assign _11141 = _46[31:24];
    assign _11140 = _46[23:16];
    assign _11139 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _3822 = ~ f_sweeping;
    assign _3823 = _559 & _3822;
    assign _3825 = _3823 ? _45 : _2121;
    assign _46 = _3825;
    assign _11138 = _46[7:0];
    assign _11137 = _2215[1:0];
    always @* begin
        case (_11137)
        0:
            _11142 = _11138;
        1:
            _11142 = _11139;
        2:
            _11142 = _11140;
        default:
            _11142 = _11141;
        endcase
    end
    assign _4722 = _48 == _2157;
    assign _4723 = ~ _4722;
    assign _4720 = _205 == _2148;
    assign _4724 = _4720 & _4723;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4714 <= _2157;
        else
            _4714 <= _3365;
    end
    assign _4705 = _3365 & _58;
    assign _4706 = ~ _4705;
    assign _3360 = ~ _3358;
    assign _3361 = _3360 & _47;
    assign _4344 = _4340 == _2149;
    assign _4340 = _4054[1:0];
    assign _4342 = _4340 == _2148;
    assign _4345 = _4342 | _4344;
    assign _4338 = _4334 == _2149;
    assign _4334 = _4054[3:2];
    assign _4336 = _4334 == _2148;
    assign _4339 = _4336 | _4338;
    assign _4332 = _4328 == _2149;
    assign _4328 = _4054[5:4];
    assign _4330 = _4328 == _2148;
    assign _4333 = _4330 | _4332;
    assign _4326 = _4322 == _2149;
    assign _4322 = _4054[7:6];
    assign _4324 = _4322 == _2148;
    assign _4327 = _4324 | _4326;
    assign _4320 = _4316 == _2149;
    assign _4316 = _4054[9:8];
    assign _4318 = _4316 == _2148;
    assign _4321 = _4318 | _4320;
    assign _4314 = _4310 == _2149;
    assign _4310 = _4054[11:10];
    assign _4312 = _4310 == _2148;
    assign _4315 = _4312 | _4314;
    assign _4308 = _4304 == _2149;
    assign _4304 = _4054[13:12];
    assign _4306 = _4304 == _2148;
    assign _4309 = _4306 | _4308;
    assign _4302 = _4298 == _2149;
    assign _4298 = _4054[15:14];
    assign _4300 = _4298 == _2148;
    assign _4303 = _4300 | _4302;
    assign _4346 = { _4303,
                     _4309,
                     _4315,
                     _4321,
                     _4327,
                     _4333,
                     _4339,
                     _4345 };
    assign _4294 = _4290 == _2149;
    assign _4290 = _4019[1:0];
    assign _4292 = _4290 == _2148;
    assign _4295 = _4292 | _4294;
    assign _4288 = _4284 == _2149;
    assign _4284 = _4019[3:2];
    assign _4286 = _4284 == _2148;
    assign _4289 = _4286 | _4288;
    assign _4282 = _4278 == _2149;
    assign _4278 = _4019[5:4];
    assign _4280 = _4278 == _2148;
    assign _4283 = _4280 | _4282;
    assign _4276 = _4272 == _2149;
    assign _4272 = _4019[7:6];
    assign _4274 = _4272 == _2148;
    assign _4277 = _4274 | _4276;
    assign _4270 = _4266 == _2149;
    assign _4266 = _4019[9:8];
    assign _4268 = _4266 == _2148;
    assign _4271 = _4268 | _4270;
    assign _4264 = _4260 == _2149;
    assign _4260 = _4019[11:10];
    assign _4262 = _4260 == _2148;
    assign _4265 = _4262 | _4264;
    assign _4258 = _4254 == _2149;
    assign _4254 = _4019[13:12];
    assign _4256 = _4254 == _2148;
    assign _4259 = _4256 | _4258;
    assign _4252 = _4248 == _2149;
    assign _4248 = _4019[15:14];
    assign _4250 = _4248 == _2148;
    assign _4253 = _4250 | _4252;
    assign _4296 = { _4253,
                     _4259,
                     _4265,
                     _4271,
                     _4277,
                     _4283,
                     _4289,
                     _4295 };
    assign _4245 = _4241 == _2149;
    assign _4241 = _3985[1:0];
    assign _4243 = _4241 == _2148;
    assign _4246 = _4243 | _4245;
    assign _4239 = _4235 == _2149;
    assign _4235 = _3985[3:2];
    assign _4237 = _4235 == _2148;
    assign _4240 = _4237 | _4239;
    assign _4233 = _4229 == _2149;
    assign _4229 = _3985[5:4];
    assign _4231 = _4229 == _2148;
    assign _4234 = _4231 | _4233;
    assign _4227 = _4223 == _2149;
    assign _4223 = _3985[7:6];
    assign _4225 = _4223 == _2148;
    assign _4228 = _4225 | _4227;
    assign _4221 = _4217 == _2149;
    assign _4217 = _3985[9:8];
    assign _4219 = _4217 == _2148;
    assign _4222 = _4219 | _4221;
    assign _4215 = _4211 == _2149;
    assign _4211 = _3985[11:10];
    assign _4213 = _4211 == _2148;
    assign _4216 = _4213 | _4215;
    assign _4209 = _4205 == _2149;
    assign _4205 = _3985[13:12];
    assign _4207 = _4205 == _2148;
    assign _4210 = _4207 | _4209;
    assign _4203 = _4199 == _2149;
    assign _4199 = _3985[15:14];
    assign _4201 = _4199 == _2148;
    assign _4204 = _4201 | _4203;
    assign _4247 = { _4204,
                     _4210,
                     _4216,
                     _4222,
                     _4228,
                     _4234,
                     _4240,
                     _4246 };
    assign _4196 = _4192 == _2149;
    assign _4192 = _3951[1:0];
    assign _4194 = _4192 == _2148;
    assign _4197 = _4194 | _4196;
    assign _4190 = _4186 == _2149;
    assign _4186 = _3951[3:2];
    assign _4188 = _4186 == _2148;
    assign _4191 = _4188 | _4190;
    assign _4184 = _4180 == _2149;
    assign _4180 = _3951[5:4];
    assign _4182 = _4180 == _2148;
    assign _4185 = _4182 | _4184;
    assign _4178 = _4174 == _2149;
    assign _4174 = _3951[7:6];
    assign _4176 = _4174 == _2148;
    assign _4179 = _4176 | _4178;
    assign _4172 = _4168 == _2149;
    assign _4168 = _3951[9:8];
    assign _4170 = _4168 == _2148;
    assign _4173 = _4170 | _4172;
    assign _4166 = _4162 == _2149;
    assign _4162 = _3951[11:10];
    assign _4164 = _4162 == _2148;
    assign _4167 = _4164 | _4166;
    assign _4160 = _4156 == _2149;
    assign _4156 = _3951[13:12];
    assign _4158 = _4156 == _2148;
    assign _4161 = _4158 | _4160;
    assign _4154 = _4150 == _2149;
    assign _4150 = _3951[15:14];
    assign _4152 = _4150 == _2148;
    assign _4155 = _4152 | _4154;
    assign _4198 = { _4155,
                     _4161,
                     _4167,
                     _4173,
                     _4179,
                     _4185,
                     _4191,
                     _4197 };
    assign _4147 = _4143 == _2149;
    assign _4143 = _3917[1:0];
    assign _4145 = _4143 == _2148;
    assign _4148 = _4145 | _4147;
    assign _4141 = _4137 == _2149;
    assign _4137 = _3917[3:2];
    assign _4139 = _4137 == _2148;
    assign _4142 = _4139 | _4141;
    assign _4135 = _4131 == _2149;
    assign _4131 = _3917[5:4];
    assign _4133 = _4131 == _2148;
    assign _4136 = _4133 | _4135;
    assign _4129 = _4125 == _2149;
    assign _4125 = _3917[7:6];
    assign _4127 = _4125 == _2148;
    assign _4130 = _4127 | _4129;
    assign _4123 = _4119 == _2149;
    assign _4119 = _3917[9:8];
    assign _4121 = _4119 == _2148;
    assign _4124 = _4121 | _4123;
    assign _4117 = _4113 == _2149;
    assign _4113 = _3917[11:10];
    assign _4115 = _4113 == _2148;
    assign _4118 = _4115 | _4117;
    assign _4111 = _4107 == _2149;
    assign _4107 = _3917[13:12];
    assign _4109 = _4107 == _2148;
    assign _4112 = _4109 | _4111;
    assign _4105 = _4101 == _2149;
    assign _4101 = _3917[15:14];
    assign _4103 = _4101 == _2148;
    assign _4106 = _4103 | _4105;
    assign _4149 = { _4106,
                     _4112,
                     _4118,
                     _4124,
                     _4130,
                     _4136,
                     _4142,
                     _4148 };
    always @* begin
        case (f_winner)
        0:
            _4297 = _4149;
        1:
            _4297 = _4198;
        2:
            _4297 = _4247;
        default:
            _4297 = _4296;
        endcase
    end
    assign _4347 = f_entry_now ? _4346 : _4297;
    assign _4348 = _4347 & f_a_mask;
    assign _4099 = ~ f_a_mask;
    assign _4100 = _48 & _4099;
    assign _4349 = _4100 | _4348;
    assign _4390 = _4349 | _4389;
    assign _3828 = ~ f_slot;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3829 <= _2157;
        else
            if (_3828)
                _3829 <= _49;
    end
    assign _47 = _3829;
    assign _3830 = f_slot ? _50 : _47;
    assign _48 = _3830;
    assign _4391 = _3916 ? _4390 : _48;
    assign _4393 = f_stop_me ? _2157 : _4391;
    assign _4395 = f_start_ok ? _2157 : _4393;
    assign _49 = _4395;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4398 <= _2157;
        else
            if (f_slot)
                _4398 <= _49;
    end
    assign _50 = _4398;
    assign _3355 = { _551,
                     _551 };
    assign _3356 = { _3355,
                     _3355 };
    assign _3357 = { _3356,
                     _3356 };
    assign _3358 = _3354 & _3357;
    assign _3359 = _3358 & _50;
    assign f_poe = _3359 | _3361;
    assign _4707 = f_poe & _4706;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4710 <= _2157;
        else
            _4710 <= _4707;
    end
    assign _4700 = ~ _3365;
    always @* begin
        case (_3486)
        0:
            _3495 = f_lane0_ck;
        1:
            _3495 = f_lane1_ck;
        default:
            _3495 = _3487;
        endcase
    end
    assign _3493 = f_lane1_out & _3487;
    assign _3492 = ~ f_lane1_out;
    assign _3490 = ~ f_lane0_out;
    assign _3491 = _3490 & _3487;
    assign _3489 = f_lane0_out & _3487;
    assign _3488 = ~ f_lane0_out;
    assign _3487 = f_pout[0:0];
    assign _3486 = _3379[2:0];
    always @* begin
        case (_3486)
        0:
            _3494 = _3487;
        1:
            _3494 = f_lane0_out;
        2:
            _3494 = _3488;
        3:
            _3494 = _3489;
        4:
            _3494 = _3491;
        5:
            _3494 = f_lane1_out;
        6:
            _3494 = _3492;
        default:
            _3494 = _3493;
        endcase
    end
    assign _3485 = _3368[0:0];
    assign _3496 = _3485 ? _3495 : _3494;
    always @* begin
        case (_3474)
        0:
            _3483 = f_lane0_ck;
        1:
            _3483 = f_lane1_ck;
        default:
            _3483 = _3475;
        endcase
    end
    assign _3481 = f_lane1_out & _3475;
    assign _3480 = ~ f_lane1_out;
    assign _3478 = ~ f_lane0_out;
    assign _3479 = _3478 & _3475;
    assign _3477 = f_lane0_out & _3475;
    assign _3476 = ~ f_lane0_out;
    assign _3475 = f_pout[1:1];
    assign _3474 = _3379[5:3];
    always @* begin
        case (_3474)
        0:
            _3482 = _3475;
        1:
            _3482 = f_lane0_out;
        2:
            _3482 = _3476;
        3:
            _3482 = _3477;
        4:
            _3482 = _3479;
        5:
            _3482 = f_lane1_out;
        6:
            _3482 = _3480;
        default:
            _3482 = _3481;
        endcase
    end
    assign _3473 = _3368[1:1];
    assign _3484 = _3473 ? _3483 : _3482;
    always @* begin
        case (_3462)
        0:
            _3471 = f_lane0_ck;
        1:
            _3471 = f_lane1_ck;
        default:
            _3471 = _3463;
        endcase
    end
    assign _3469 = f_lane1_out & _3463;
    assign _3468 = ~ f_lane1_out;
    assign _3466 = ~ f_lane0_out;
    assign _3467 = _3466 & _3463;
    assign _3465 = f_lane0_out & _3463;
    assign _3464 = ~ f_lane0_out;
    assign _3463 = f_pout[2:2];
    assign _3462 = _3379[8:6];
    always @* begin
        case (_3462)
        0:
            _3470 = _3463;
        1:
            _3470 = f_lane0_out;
        2:
            _3470 = _3464;
        3:
            _3470 = _3465;
        4:
            _3470 = _3467;
        5:
            _3470 = f_lane1_out;
        6:
            _3470 = _3468;
        default:
            _3470 = _3469;
        endcase
    end
    assign _3461 = _3368[2:2];
    assign _3472 = _3461 ? _3471 : _3470;
    always @* begin
        case (_3450)
        0:
            _3459 = f_lane0_ck;
        1:
            _3459 = f_lane1_ck;
        default:
            _3459 = _3451;
        endcase
    end
    assign _3457 = f_lane1_out & _3451;
    assign _3456 = ~ f_lane1_out;
    assign _3454 = ~ f_lane0_out;
    assign _3455 = _3454 & _3451;
    assign _3453 = f_lane0_out & _3451;
    assign _3452 = ~ f_lane0_out;
    assign _3451 = f_pout[3:3];
    assign _3450 = _3379[11:9];
    always @* begin
        case (_3450)
        0:
            _3458 = _3451;
        1:
            _3458 = f_lane0_out;
        2:
            _3458 = _3452;
        3:
            _3458 = _3453;
        4:
            _3458 = _3455;
        5:
            _3458 = f_lane1_out;
        6:
            _3458 = _3456;
        default:
            _3458 = _3457;
        endcase
    end
    assign _3449 = _3368[3:3];
    assign _3460 = _3449 ? _3459 : _3458;
    always @* begin
        case (_3438)
        0:
            _3447 = f_lane0_ck;
        1:
            _3447 = f_lane1_ck;
        default:
            _3447 = _3439;
        endcase
    end
    assign _3445 = f_lane1_out & _3439;
    assign _3444 = ~ f_lane1_out;
    assign _3442 = ~ f_lane0_out;
    assign _3443 = _3442 & _3439;
    assign _3441 = f_lane0_out & _3439;
    assign _3440 = ~ f_lane0_out;
    assign _3439 = f_pout[4:4];
    assign _3438 = _3379[14:12];
    always @* begin
        case (_3438)
        0:
            _3446 = _3439;
        1:
            _3446 = f_lane0_out;
        2:
            _3446 = _3440;
        3:
            _3446 = _3441;
        4:
            _3446 = _3443;
        5:
            _3446 = f_lane1_out;
        6:
            _3446 = _3444;
        default:
            _3446 = _3445;
        endcase
    end
    assign _3437 = _3368[4:4];
    assign _3448 = _3437 ? _3447 : _3446;
    always @* begin
        case (_3426)
        0:
            _3435 = f_lane0_ck;
        1:
            _3435 = f_lane1_ck;
        default:
            _3435 = _3427;
        endcase
    end
    assign _3433 = f_lane1_out & _3427;
    assign _3432 = ~ f_lane1_out;
    assign _3430 = ~ f_lane0_out;
    assign _3431 = _3430 & _3427;
    assign _3429 = f_lane0_out & _3427;
    assign _3428 = ~ f_lane0_out;
    assign _3427 = f_pout[5:5];
    assign _3426 = _3379[17:15];
    always @* begin
        case (_3426)
        0:
            _3434 = _3427;
        1:
            _3434 = f_lane0_out;
        2:
            _3434 = _3428;
        3:
            _3434 = _3429;
        4:
            _3434 = _3431;
        5:
            _3434 = f_lane1_out;
        6:
            _3434 = _3432;
        default:
            _3434 = _3433;
        endcase
    end
    assign _3425 = _3368[5:5];
    assign _3436 = _3425 ? _3435 : _3434;
    always @* begin
        case (_3414)
        0:
            _3423 = f_lane0_ck;
        1:
            _3423 = f_lane1_ck;
        default:
            _3423 = _3415;
        endcase
    end
    assign _3421 = f_lane1_out & _3415;
    assign _3420 = ~ f_lane1_out;
    assign _3418 = ~ f_lane0_out;
    assign _3419 = _3418 & _3415;
    assign _3417 = f_lane0_out & _3415;
    assign _3416 = ~ f_lane0_out;
    assign _3415 = f_pout[6:6];
    assign _3414 = _3379[20:18];
    always @* begin
        case (_3414)
        0:
            _3422 = _3415;
        1:
            _3422 = f_lane0_out;
        2:
            _3422 = _3416;
        3:
            _3422 = _3417;
        4:
            _3422 = _3419;
        5:
            _3422 = f_lane1_out;
        6:
            _3422 = _3420;
        default:
            _3422 = _3421;
        endcase
    end
    assign _3413 = _3368[6:6];
    assign _3424 = _3413 ? _3423 : _3422;
    assign _4449 = _3199 & _4446;
    assign _4446 = _2879[2:2];
    assign _4447 = ~ _4446;
    assign _4448 = f_strobe1 ? _4447 : _3409;
    assign _4450 = _4437 ? _4449 : _4448;
    assign _4452 = _4431 ? _1853 : _4450;
    assign _51 = _4452;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3409 <= _1853;
        else
            _3409 <= _51;
    end
    assign _3406 = _2879[1:1];
    assign f_lane1_ck = _3406 ^ _3409;
    assign _4503 = _2842 & _4500;
    assign _4500 = _2516[2:2];
    assign _4501 = ~ _4500;
    assign _4502 = f_strobe0 ? _4501 : _3404;
    assign _4504 = _4491 ? _4503 : _4502;
    assign _4506 = _4485 ? _1853 : _4504;
    assign _52 = _4506;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3404 <= _1853;
        else
            _3404 <= _52;
    end
    assign _3401 = _2516[1:1];
    assign f_lane0_ck = _3401 ^ _3404;
    always @* begin
        case (_3380)
        0:
            _3411 = f_lane0_ck;
        1:
            _3411 = f_lane1_ck;
        default:
            _3411 = _3389;
        endcase
    end
    assign _3399 = f_lane1_out & _3389;
    assign _3398 = ~ f_lane1_out;
    assign _3394 = ~ f_lane0_out;
    assign _3395 = _3394 & _3389;
    assign _3393 = f_lane0_out & _3389;
    assign _3392 = ~ f_lane0_out;
    assign _3386 = ~ _3384;
    assign _3387 = _3386 & _53;
    assign _4656 = _4655[3:0];
    assign _4658 = { _4656,
                     _1861 };
    assign _4652 = _4651[5:0];
    assign _4654 = { _4652,
                     _3799 };
    assign _4648 = f_tx_sr[6:0];
    assign _4650 = { _4648,
                     _1853 };
    assign _4647 = f_w_tx_pin[0:0];
    assign _4651 = _4647 ? _4650 : f_tx_sr;
    assign _4646 = f_w_tx_pin[1:1];
    assign _4655 = _4646 ? _4654 : _4651;
    assign _4645 = f_w_tx_pin[2:2];
    assign _4659 = _4645 ? _4658 : _4655;
    assign _4660 = _4659 & _4389;
    assign _4389 = _4388 & _4097;
    assign _4643 = ~ _4389;
    assign _4636 = _4054[1:0];
    assign _4638 = _4636 == _2149;
    assign _4633 = _4054[3:2];
    assign _4635 = _4633 == _2149;
    assign _4630 = _4054[5:4];
    assign _4632 = _4630 == _2149;
    assign _4627 = _4054[7:6];
    assign _4629 = _4627 == _2149;
    assign _4624 = _4054[9:8];
    assign _4626 = _4624 == _2149;
    assign _4621 = _4054[11:10];
    assign _4623 = _4621 == _2149;
    assign _4618 = _4054[13:12];
    assign _4620 = _4618 == _2149;
    assign _4615 = _4054[15:14];
    assign _4617 = _4615 == _2149;
    assign _4639 = { _4617,
                     _4620,
                     _4623,
                     _4626,
                     _4629,
                     _4632,
                     _4635,
                     _4638 };
    assign _4610 = _4019[1:0];
    assign _4612 = _4610 == _2149;
    assign _4607 = _4019[3:2];
    assign _4609 = _4607 == _2149;
    assign _4604 = _4019[5:4];
    assign _4606 = _4604 == _2149;
    assign _4601 = _4019[7:6];
    assign _4603 = _4601 == _2149;
    assign _4598 = _4019[9:8];
    assign _4600 = _4598 == _2149;
    assign _4595 = _4019[11:10];
    assign _4597 = _4595 == _2149;
    assign _4592 = _4019[13:12];
    assign _4594 = _4592 == _2149;
    assign _4589 = _4019[15:14];
    assign _4591 = _4589 == _2149;
    assign _4613 = { _4591,
                     _4594,
                     _4597,
                     _4600,
                     _4603,
                     _4606,
                     _4609,
                     _4612 };
    assign _4585 = _3985[1:0];
    assign _4587 = _4585 == _2149;
    assign _4582 = _3985[3:2];
    assign _4584 = _4582 == _2149;
    assign _4579 = _3985[5:4];
    assign _4581 = _4579 == _2149;
    assign _4576 = _3985[7:6];
    assign _4578 = _4576 == _2149;
    assign _4573 = _3985[9:8];
    assign _4575 = _4573 == _2149;
    assign _4570 = _3985[11:10];
    assign _4572 = _4570 == _2149;
    assign _4567 = _3985[13:12];
    assign _4569 = _4567 == _2149;
    assign _4564 = _3985[15:14];
    assign _4566 = _4564 == _2149;
    assign _4588 = { _4566,
                     _4569,
                     _4572,
                     _4575,
                     _4578,
                     _4581,
                     _4584,
                     _4587 };
    assign _4560 = _3951[1:0];
    assign _4562 = _4560 == _2149;
    assign _4557 = _3951[3:2];
    assign _4559 = _4557 == _2149;
    assign _4554 = _3951[5:4];
    assign _4556 = _4554 == _2149;
    assign _4551 = _3951[7:6];
    assign _4553 = _4551 == _2149;
    assign _4548 = _3951[9:8];
    assign _4550 = _4548 == _2149;
    assign _4545 = _3951[11:10];
    assign _4547 = _4545 == _2149;
    assign _4542 = _3951[13:12];
    assign _4544 = _4542 == _2149;
    assign _4539 = _3951[15:14];
    assign _4541 = _4539 == _2149;
    assign _4563 = { _4541,
                     _4544,
                     _4547,
                     _4550,
                     _4553,
                     _4556,
                     _4559,
                     _4562 };
    assign _4535 = _3917[1:0];
    assign _4537 = _4535 == _2149;
    assign _4532 = _3917[3:2];
    assign _4534 = _4532 == _2149;
    assign _4529 = _3917[5:4];
    assign _4531 = _4529 == _2149;
    assign _4526 = _3917[7:6];
    assign _4528 = _4526 == _2149;
    assign _4523 = _3917[9:8];
    assign _4525 = _4523 == _2149;
    assign _4520 = _3917[11:10];
    assign _4522 = _4520 == _2149;
    assign _4517 = _3917[13:12];
    assign _4519 = _4517 == _2149;
    assign _4514 = _3917[15:14];
    assign _4516 = _4514 == _2149;
    assign _4538 = { _4516,
                     _4519,
                     _4522,
                     _4525,
                     _4528,
                     _4531,
                     _4534,
                     _4537 };
    always @* begin
        case (f_winner)
        0:
            _4614 = _4538;
        1:
            _4614 = _4563;
        2:
            _4614 = _4588;
        default:
            _4614 = _4613;
        endcase
    end
    assign _4640 = f_entry_now ? _4639 : _4614;
    assign _4641 = _4640 & f_a_mask;
    assign f_a_mask = _4088 & _4097;
    assign _4512 = ~ f_a_mask;
    assign _4513 = _54 & _4512;
    assign _4642 = _4513 | _4641;
    assign _4644 = _4642 & _4643;
    assign _4661 = _4644 | _4660;
    assign _4509 = ~ f_slot;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4510 <= _2157;
        else
            if (_4509)
                _4510 <= _55;
    end
    assign _53 = _4510;
    assign _4511 = f_slot ? _56 : _53;
    assign _54 = _4511;
    assign _3916 = f_act_en & f_drive;
    assign _4662 = _3916 ? _4661 : _54;
    assign _4664 = f_start_ok ? _2157 : _4662;
    assign _55 = _4664;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4667 <= _2157;
        else
            if (f_slot)
                _4667 <= _55;
    end
    assign _56 = _4667;
    assign _3381 = { _551,
                     _551 };
    assign _3382 = { _3381,
                     _3381 };
    assign _3383 = { _3382,
                     _3382 };
    assign _3384 = _3354 & _3383;
    assign _3385 = _3384 & _56;
    assign f_pout = _3385 | _3387;
    assign _3389 = f_pout[7:7];
    assign _3379 = { _3372,
                     _3375,
                     _3378 };
    assign _3380 = _3379[23:21];
    always @* begin
        case (_3380)
        0:
            _3400 = _3389;
        1:
            _3400 = f_lane0_out;
        2:
            _3400 = _3392;
        3:
            _3400 = _3393;
        4:
            _3400 = _3395;
        5:
            _3400 = f_lane1_out;
        6:
            _3400 = _3398;
        default:
            _3400 = _3399;
        endcase
    end
    assign _4676 = 6'b111110;
    assign _4675 = _2215[5:0];
    assign _4677 = _4675 == _4676;
    assign _4678 = _4674 & _4677;
    assign _4679 = _4678 ? _2132 : _3368;
    assign _57 = _4679;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3368 <= _2157;
        else
            _3368 <= _57;
    end
    assign _3369 = _3368[7:7];
    assign _3412 = _3369 ? _3411 : _3400;
    assign _3497 = { _3412,
                     _3424,
                     _3436,
                     _3448,
                     _3460,
                     _3472,
                     _3484,
                     _3496 };
    assign _58 = _3497;
    assign _4701 = _58 & _4700;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4704 <= _2157;
        else
            _4704 <= _4701;
    end
    assign _4711 = _4704 & _4710;
    assign _4715 = _4711 & _4714;
    assign _4717 = _4715 == _2157;
    assign _4718 = ~ _4717;
    assign _4696 = 3'b100;
    assign _4697 = _4696 < f_beat;
    assign _4698 = f_in_fetch & _4697;
    assign _4693 = 3'b111;
    assign _4694 = f_beat == _4693;
    assign _4695 = f_in_compute & _4694;
    assign _4699 = _4695 | _4698;
    assign _4690 = f_rx_used < f_rx_rc;
    assign _4688 = 5'b10000;
    assign _4689 = _4688 < f_rx_used;
    assign _4691 = _4689 | _4690;
    assign _4687 = _4688 < _408;
    assign _4692 = _4687 | _4691;
    assign f_trip_now = { _4692,
                          _4699,
                          _4718,
                          _4724 };
    assign _4726 = trip_r | f_trip_now;
    assign _4728 = _4682 ? _1861 : _4726;
    assign _59 = _4728;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            trip_r <= _1861;
        else
            trip_r <= _59;
    end
    assign _60 = trip_r;
    assign _4732 = 1'b1;
    assign _4733 = tr_full ? _4732 : _4731;
    assign _4734 = _602 ? _4733 : _4731;
    assign _4736 = _3887 ? _1853 : _4734;
    assign _61 = _4736;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4731 <= _1853;
        else
            _4731 <= _61;
    end
    assign _62 = _4731;
    assign _63 = tr_full;
    assign _11131 = { _63,
                      _62,
                      _3799,
                      _60 };
    assign _11129 = _99[31:24];
    assign _11128 = _99[23:16];
    assign _11127 = _99[15:8];
    assign _5583 = 32'b00000000010000000000000000000111;
    assign _5581 = _5577[31:31];
    assign _5584 = _5581 ? _5583 : _2121;
    assign _5573 = _5569[31:31];
    assign _5576 = _5573 ? _5583 : _2121;
    assign _5565 = _5561[31:31];
    assign _5568 = _5565 ? _5583 : _2121;
    assign _5557 = _5553[31:31];
    assign _5560 = _5557 ? _5583 : _2121;
    assign _5549 = _5545[31:31];
    assign _5552 = _5549 ? _5583 : _2121;
    assign _5541 = _5537[31:31];
    assign _5544 = _5541 ? _5583 : _2121;
    assign _5533 = _5529[31:31];
    assign _5536 = _5533 ? _5583 : _2121;
    assign _5525 = _5521[31:31];
    assign _5528 = _5525 ? _5583 : _2121;
    assign _5517 = _5513[31:31];
    assign _5520 = _5517 ? _5583 : _2121;
    assign _5509 = _5505[31:31];
    assign _5512 = _5509 ? _5583 : _2121;
    assign _5501 = _5497[31:31];
    assign _5504 = _5501 ? _5583 : _2121;
    assign _5493 = _5489[31:31];
    assign _5496 = _5493 ? _5583 : _2121;
    assign _5485 = _5481[31:31];
    assign _5488 = _5485 ? _5583 : _2121;
    assign _5477 = _5473[31:31];
    assign _5480 = _5477 ? _5583 : _2121;
    assign _5469 = _5465[31:31];
    assign _5472 = _5469 ? _5583 : _2121;
    assign _5461 = _5457[31:31];
    assign _5464 = _5461 ? _5583 : _2121;
    assign _5453 = _5449[31:31];
    assign _5456 = _5453 ? _5583 : _2121;
    assign _5445 = _5441[31:31];
    assign _5448 = _5445 ? _5583 : _2121;
    assign _5437 = _5433[31:31];
    assign _5440 = _5437 ? _5583 : _2121;
    assign _5429 = _5425[31:31];
    assign _5432 = _5429 ? _5583 : _2121;
    assign _5421 = _97[7:0];
    assign _5405 = _5402[30:0];
    assign _5401 = _5288 - _5396;
    assign _4744 = 27'b000000000000000000000000000;
    assign _4746 = 27'b000000000000000000000000001;
    assign _4747 = ts_hi_m1_n - _4746;
    assign _4741 = 5'b11111;
    assign _4740 = ts_reg[4:0];
    assign _4742 = _4740 == _4741;
    assign _4748 = _4742 ? _4747 : ts_hi_m1_n;
    assign _64 = _4748;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            ts_hi_m1_n <= _4744;
        else
            ts_hi_m1_n <= _64;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5398 = ts_reg[31:5];
    assign _5395 = { _5393,
                     gnd };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4784 <= _1861;
        else
            _4784 <= x_o46;
    end
    assign _4776 = _4765 ? _4767 : x_v46;
    assign _4777 = _4760 ? _3687 : _4776;
    assign _4772 = _4765 ? _4767 : x_v46;
    assign _4773 = _4760 ? _3687 : _4772;
    assign _4774 = f_late ? _4773 : x_v46;
    assign _4767 = x_v46 + _3687;
    assign _4763 = x_v46 == _3771;
    assign _4764 = ~ _4763;
    assign _4761 = x_v38[0:0];
    assign _4765 = _4761 & _4764;
    assign _4768 = _4765 ? _4767 : x_v46;
    assign _4758 = x_v38[0:0];
    assign _4759 = ~ _4758;
    assign _4756 = f_changed[0:0];
    assign _4755 = f_chg_now[0:0];
    assign _4757 = _4755 & _4756;
    assign _4760 = _4757 & _4759;
    assign _4770 = _4760 ? _3687 : _4768;
    assign _4754 = x_v0 == _3817;
    assign _4771 = _4754 ? _4770 : x_v46;
    assign _4752 = x_v0 == _2149;
    assign _4775 = _4752 ? _4774 : _4771;
    assign _4750 = x_v0 == _2148;
    assign _4778 = _4750 ? _4777 : _4775;
    assign _65 = _4778;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o46 <= _1861;
        else
            x_o46 <= _65;
    end
    assign _4785 = _551 ? _4784 : x_o46;
    assign x_v46 = _4785;
    assign _5386 = x_v38[0:0];
    assign _5388 = _5386 ? x_v46 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4818 <= _1861;
        else
            _4818 <= x_o45;
    end
    assign _4810 = _4799 ? _4801 : x_v45;
    assign _4811 = _4794 ? _3687 : _4810;
    assign _4806 = _4799 ? _4801 : x_v45;
    assign _4807 = _4794 ? _3687 : _4806;
    assign _4808 = f_late ? _4807 : x_v45;
    assign _4801 = x_v45 + _3687;
    assign _4797 = x_v45 == _3771;
    assign _4798 = ~ _4797;
    assign _4795 = x_v38[1:1];
    assign _4799 = _4795 & _4798;
    assign _4802 = _4799 ? _4801 : x_v45;
    assign _4792 = x_v38[1:1];
    assign _4793 = ~ _4792;
    assign _4790 = f_changed[1:1];
    assign _4789 = f_chg_now[1:1];
    assign _4791 = _4789 & _4790;
    assign _4794 = _4791 & _4793;
    assign _4804 = _4794 ? _3687 : _4802;
    assign _4788 = x_v0 == _3817;
    assign _4805 = _4788 ? _4804 : x_v45;
    assign _4787 = x_v0 == _2149;
    assign _4809 = _4787 ? _4808 : _4805;
    assign _4786 = x_v0 == _2148;
    assign _4812 = _4786 ? _4811 : _4809;
    assign _67 = _4812;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o45 <= _1861;
        else
            x_o45 <= _67;
    end
    assign _4819 = _551 ? _4818 : x_o45;
    assign x_v45 = _4819;
    assign _5383 = x_v38[1:1];
    assign _5385 = _5383 ? x_v45 : _1861;
    assign _5389 = _5345 ? _5388 : _5385;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4852 <= _1861;
        else
            _4852 <= x_o44;
    end
    assign _4844 = _4833 ? _4835 : x_v44;
    assign _4845 = _4828 ? _3687 : _4844;
    assign _4840 = _4833 ? _4835 : x_v44;
    assign _4841 = _4828 ? _3687 : _4840;
    assign _4842 = f_late ? _4841 : x_v44;
    assign _4835 = x_v44 + _3687;
    assign _4831 = x_v44 == _3771;
    assign _4832 = ~ _4831;
    assign _4829 = x_v38[2:2];
    assign _4833 = _4829 & _4832;
    assign _4836 = _4833 ? _4835 : x_v44;
    assign _4826 = x_v38[2:2];
    assign _4827 = ~ _4826;
    assign _4824 = f_changed[2:2];
    assign _4823 = f_chg_now[2:2];
    assign _4825 = _4823 & _4824;
    assign _4828 = _4825 & _4827;
    assign _4838 = _4828 ? _3687 : _4836;
    assign _4822 = x_v0 == _3817;
    assign _4839 = _4822 ? _4838 : x_v44;
    assign _4821 = x_v0 == _2149;
    assign _4843 = _4821 ? _4842 : _4839;
    assign _4820 = x_v0 == _2148;
    assign _4846 = _4820 ? _4845 : _4843;
    assign _69 = _4846;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o44 <= _1861;
        else
            x_o44 <= _69;
    end
    assign _4853 = _551 ? _4852 : x_o44;
    assign x_v44 = _4853;
    assign _5379 = x_v38[2:2];
    assign _5381 = _5379 ? x_v44 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4886 <= _1861;
        else
            _4886 <= x_o43;
    end
    assign _4878 = _4867 ? _4869 : x_v43;
    assign _4879 = _4862 ? _3687 : _4878;
    assign _4874 = _4867 ? _4869 : x_v43;
    assign _4875 = _4862 ? _3687 : _4874;
    assign _4876 = f_late ? _4875 : x_v43;
    assign _4869 = x_v43 + _3687;
    assign _4865 = x_v43 == _3771;
    assign _4866 = ~ _4865;
    assign _4863 = x_v38[3:3];
    assign _4867 = _4863 & _4866;
    assign _4870 = _4867 ? _4869 : x_v43;
    assign _4860 = x_v38[3:3];
    assign _4861 = ~ _4860;
    assign _4858 = f_changed[3:3];
    assign _4857 = f_chg_now[3:3];
    assign _4859 = _4857 & _4858;
    assign _4862 = _4859 & _4861;
    assign _4872 = _4862 ? _3687 : _4870;
    assign _4856 = x_v0 == _3817;
    assign _4873 = _4856 ? _4872 : x_v43;
    assign _4855 = x_v0 == _2149;
    assign _4877 = _4855 ? _4876 : _4873;
    assign _4854 = x_v0 == _2148;
    assign _4880 = _4854 ? _4879 : _4877;
    assign _71 = _4880;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o43 <= _1861;
        else
            x_o43 <= _71;
    end
    assign _4887 = _551 ? _4886 : x_o43;
    assign x_v43 = _4887;
    assign _5376 = x_v38[3:3];
    assign _5378 = _5376 ? x_v43 : _1861;
    assign _5382 = _5348 ? _5381 : _5378;
    assign _5390 = _5347 ? _5389 : _5382;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4920 <= _1861;
        else
            _4920 <= x_o42;
    end
    assign _4912 = _4901 ? _4903 : x_v42;
    assign _4913 = _4896 ? _3687 : _4912;
    assign _4908 = _4901 ? _4903 : x_v42;
    assign _4909 = _4896 ? _3687 : _4908;
    assign _4910 = f_late ? _4909 : x_v42;
    assign _4903 = x_v42 + _3687;
    assign _4899 = x_v42 == _3771;
    assign _4900 = ~ _4899;
    assign _4897 = x_v38[4:4];
    assign _4901 = _4897 & _4900;
    assign _4904 = _4901 ? _4903 : x_v42;
    assign _4894 = x_v38[4:4];
    assign _4895 = ~ _4894;
    assign _4892 = f_changed[4:4];
    assign _4891 = f_chg_now[4:4];
    assign _4893 = _4891 & _4892;
    assign _4896 = _4893 & _4895;
    assign _4906 = _4896 ? _3687 : _4904;
    assign _4890 = x_v0 == _3817;
    assign _4907 = _4890 ? _4906 : x_v42;
    assign _4889 = x_v0 == _2149;
    assign _4911 = _4889 ? _4910 : _4907;
    assign _4888 = x_v0 == _2148;
    assign _4914 = _4888 ? _4913 : _4911;
    assign _73 = _4914;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o42 <= _1861;
        else
            x_o42 <= _73;
    end
    assign _4921 = _551 ? _4920 : x_o42;
    assign x_v42 = _4921;
    assign _5371 = x_v38[4:4];
    assign _5373 = _5371 ? x_v42 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4954 <= _1861;
        else
            _4954 <= x_o41;
    end
    assign _4946 = _4935 ? _4937 : x_v41;
    assign _4947 = _4930 ? _3687 : _4946;
    assign _4942 = _4935 ? _4937 : x_v41;
    assign _4943 = _4930 ? _3687 : _4942;
    assign _4944 = f_late ? _4943 : x_v41;
    assign _4937 = x_v41 + _3687;
    assign _4933 = x_v41 == _3771;
    assign _4934 = ~ _4933;
    assign _4931 = x_v38[5:5];
    assign _4935 = _4931 & _4934;
    assign _4938 = _4935 ? _4937 : x_v41;
    assign _4928 = x_v38[5:5];
    assign _4929 = ~ _4928;
    assign _4926 = f_changed[5:5];
    assign _4925 = f_chg_now[5:5];
    assign _4927 = _4925 & _4926;
    assign _4930 = _4927 & _4929;
    assign _4940 = _4930 ? _3687 : _4938;
    assign _4924 = x_v0 == _3817;
    assign _4941 = _4924 ? _4940 : x_v41;
    assign _4923 = x_v0 == _2149;
    assign _4945 = _4923 ? _4944 : _4941;
    assign _4922 = x_v0 == _2148;
    assign _4948 = _4922 ? _4947 : _4945;
    assign _75 = _4948;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o41 <= _1861;
        else
            x_o41 <= _75;
    end
    assign _4955 = _551 ? _4954 : x_o41;
    assign x_v41 = _4955;
    assign _5368 = x_v38[5:5];
    assign _5370 = _5368 ? x_v41 : _1861;
    assign _5374 = _5352 ? _5373 : _5370;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4988 <= _1861;
        else
            _4988 <= x_o40;
    end
    assign _4980 = _4969 ? _4971 : x_v40;
    assign _4981 = _4964 ? _3687 : _4980;
    assign _4976 = _4969 ? _4971 : x_v40;
    assign _4977 = _4964 ? _3687 : _4976;
    assign _4978 = f_late ? _4977 : x_v40;
    assign _4971 = x_v40 + _3687;
    assign _4967 = x_v40 == _3771;
    assign _4968 = ~ _4967;
    assign _4965 = x_v38[6:6];
    assign _4969 = _4965 & _4968;
    assign _4972 = _4969 ? _4971 : x_v40;
    assign _4962 = x_v38[6:6];
    assign _4963 = ~ _4962;
    assign _4960 = f_changed[6:6];
    assign _4959 = f_chg_now[6:6];
    assign _4961 = _4959 & _4960;
    assign _4964 = _4961 & _4963;
    assign _4974 = _4964 ? _3687 : _4972;
    assign _4958 = x_v0 == _3817;
    assign _4975 = _4958 ? _4974 : x_v40;
    assign _4957 = x_v0 == _2149;
    assign _4979 = _4957 ? _4978 : _4975;
    assign _4956 = x_v0 == _2148;
    assign _4982 = _4956 ? _4981 : _4979;
    assign _77 = _4982;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o40 <= _1861;
        else
            x_o40 <= _77;
    end
    assign _4989 = _551 ? _4988 : x_o40;
    assign x_v40 = _4989;
    assign _5364 = x_v38[6:6];
    assign _5366 = _5364 ? x_v40 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5022 <= _1861;
        else
            _5022 <= x_o39;
    end
    assign _5014 = _5003 ? _5005 : x_v39;
    assign _5015 = _4998 ? _3687 : _5014;
    assign _5010 = _5003 ? _5005 : x_v39;
    assign _5011 = _4998 ? _3687 : _5010;
    assign _5012 = f_late ? _5011 : x_v39;
    assign _5005 = x_v39 + _3687;
    assign _5001 = x_v39 == _3771;
    assign _5002 = ~ _5001;
    assign _4999 = x_v38[7:7];
    assign _5003 = _4999 & _5002;
    assign _5006 = _5003 ? _5005 : x_v39;
    assign _4996 = x_v38[7:7];
    assign _4997 = ~ _4996;
    assign _4994 = f_changed[7:7];
    assign _4993 = f_chg_now[7:7];
    assign _4995 = _4993 & _4994;
    assign _4998 = _4995 & _4997;
    assign _5008 = _4998 ? _3687 : _5006;
    assign _4992 = x_v0 == _3817;
    assign _5009 = _4992 ? _5008 : x_v39;
    assign _4991 = x_v0 == _2149;
    assign _5013 = _4991 ? _5012 : _5009;
    assign _4990 = x_v0 == _2148;
    assign _5016 = _4990 ? _5015 : _5013;
    assign _79 = _5016;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o39 <= _1861;
        else
            x_o39 <= _79;
    end
    assign _5023 = _551 ? _5022 : x_o39;
    assign x_v39 = _5023;
    assign _5361 = x_v38[7:7];
    assign _5363 = _5361 ? x_v39 : _1861;
    assign _5367 = _5355 ? _5366 : _5363;
    assign _5375 = _5354 ? _5374 : _5367;
    assign _5391 = _5351 ? _5390 : _5375;
    assign _5356 = _1310[7:7];
    assign _5355 = _1310[6:6];
    assign _5357 = _5355 | _5356;
    assign _5353 = _1310[5:5];
    assign _5352 = _1310[4:4];
    assign _5354 = _5352 | _5353;
    assign _5358 = _5354 | _5357;
    assign _5349 = _1310[3:3];
    assign _5348 = _1310[2:2];
    assign _5350 = _5348 | _5349;
    assign _5346 = _1310[1:1];
    assign _5345 = _1310[0:0];
    assign _5347 = _5345 | _5346;
    assign _5351 = _5347 | _5350;
    assign _5359 = _5351 | _5358;
    assign _5392 = _5359 ? _5391 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5055 <= _1861;
        else
            _5055 <= x_o29;
    end
    assign _5047 = _5035 ? _5037 : f_age0;
    assign _5048 = _5030 ? _3687 : _5047;
    assign _5043 = _5035 ? _5037 : f_age0;
    assign _5044 = _5030 ? _3687 : _5043;
    assign _5045 = f_late ? _5044 : _1861;
    assign _5037 = f_age0 + _3687;
    assign _5033 = f_age0 == _3771;
    assign _5034 = ~ _5033;
    assign _5031 = f_changed[0:0];
    assign _5035 = _5031 & _5034;
    assign _5038 = _5035 ? _5037 : f_age0;
    assign _5028 = f_changed[0:0];
    assign _5029 = ~ _5028;
    assign _5027 = f_chg_now[0:0];
    assign _5030 = _5027 & _5029;
    assign _5040 = _5030 ? _3687 : _5038;
    assign _5026 = x_v0 == _3817;
    assign _5041 = _5026 ? _5040 : f_age0;
    assign _5025 = x_v0 == _2149;
    assign _5046 = _5025 ? _5045 : _5041;
    assign _5024 = x_v0 == _2148;
    assign _5049 = _5024 ? _5048 : _5046;
    assign _81 = _5049;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o29 <= _1861;
        else
            x_o29 <= _81;
    end
    assign _5056 = _551 ? _5055 : x_o29;
    assign f_age0 = _5056;
    assign _5334 = f_watch[0:0];
    assign _5333 = f_changed[0:0];
    assign _5335 = _5333 & _5334;
    assign _5337 = _5335 ? f_age0 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5088 <= _1861;
        else
            _5088 <= x_o28;
    end
    assign _5080 = _5068 ? _5070 : f_age1;
    assign _5081 = _5063 ? _3687 : _5080;
    assign _5076 = _5068 ? _5070 : f_age1;
    assign _5077 = _5063 ? _3687 : _5076;
    assign _5078 = f_late ? _5077 : _1861;
    assign _5070 = f_age1 + _3687;
    assign _5066 = f_age1 == _3771;
    assign _5067 = ~ _5066;
    assign _5064 = f_changed[1:1];
    assign _5068 = _5064 & _5067;
    assign _5071 = _5068 ? _5070 : f_age1;
    assign _5061 = f_changed[1:1];
    assign _5062 = ~ _5061;
    assign _5060 = f_chg_now[1:1];
    assign _5063 = _5060 & _5062;
    assign _5073 = _5063 ? _3687 : _5071;
    assign _5059 = x_v0 == _3817;
    assign _5074 = _5059 ? _5073 : f_age1;
    assign _5058 = x_v0 == _2149;
    assign _5079 = _5058 ? _5078 : _5074;
    assign _5057 = x_v0 == _2148;
    assign _5082 = _5057 ? _5081 : _5079;
    assign _83 = _5082;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o28 <= _1861;
        else
            x_o28 <= _83;
    end
    assign _5089 = _551 ? _5088 : x_o28;
    assign f_age1 = _5089;
    assign _5329 = f_watch[1:1];
    assign _5328 = f_changed[1:1];
    assign _5330 = _5328 & _5329;
    assign _5332 = _5330 ? f_age1 : _1861;
    assign _5338 = _5332 < _5337;
    assign _5339 = _5338 ? _5337 : _5332;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5121 <= _1861;
        else
            _5121 <= x_o27;
    end
    assign _5113 = _5101 ? _5103 : f_age2;
    assign _5114 = _5096 ? _3687 : _5113;
    assign _5109 = _5101 ? _5103 : f_age2;
    assign _5110 = _5096 ? _3687 : _5109;
    assign _5111 = f_late ? _5110 : _1861;
    assign _5103 = f_age2 + _3687;
    assign _5099 = f_age2 == _3771;
    assign _5100 = ~ _5099;
    assign _5097 = f_changed[2:2];
    assign _5101 = _5097 & _5100;
    assign _5104 = _5101 ? _5103 : f_age2;
    assign _5094 = f_changed[2:2];
    assign _5095 = ~ _5094;
    assign _5093 = f_chg_now[2:2];
    assign _5096 = _5093 & _5095;
    assign _5106 = _5096 ? _3687 : _5104;
    assign _5092 = x_v0 == _3817;
    assign _5107 = _5092 ? _5106 : f_age2;
    assign _5091 = x_v0 == _2149;
    assign _5112 = _5091 ? _5111 : _5107;
    assign _5090 = x_v0 == _2148;
    assign _5115 = _5090 ? _5114 : _5112;
    assign _85 = _5115;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o27 <= _1861;
        else
            x_o27 <= _85;
    end
    assign _5122 = _551 ? _5121 : x_o27;
    assign f_age2 = _5122;
    assign _5322 = f_watch[2:2];
    assign _5321 = f_changed[2:2];
    assign _5323 = _5321 & _5322;
    assign _5325 = _5323 ? f_age2 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5154 <= _1861;
        else
            _5154 <= x_o26;
    end
    assign _5146 = _5134 ? _5136 : f_age3;
    assign _5147 = _5129 ? _3687 : _5146;
    assign _5142 = _5134 ? _5136 : f_age3;
    assign _5143 = _5129 ? _3687 : _5142;
    assign _5144 = f_late ? _5143 : _1861;
    assign _5136 = f_age3 + _3687;
    assign _5132 = f_age3 == _3771;
    assign _5133 = ~ _5132;
    assign _5130 = f_changed[3:3];
    assign _5134 = _5130 & _5133;
    assign _5137 = _5134 ? _5136 : f_age3;
    assign _5127 = f_changed[3:3];
    assign _5128 = ~ _5127;
    assign _5126 = f_chg_now[3:3];
    assign _5129 = _5126 & _5128;
    assign _5139 = _5129 ? _3687 : _5137;
    assign _5125 = x_v0 == _3817;
    assign _5140 = _5125 ? _5139 : f_age3;
    assign _5124 = x_v0 == _2149;
    assign _5145 = _5124 ? _5144 : _5140;
    assign _5123 = x_v0 == _2148;
    assign _5148 = _5123 ? _5147 : _5145;
    assign _87 = _5148;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o26 <= _1861;
        else
            x_o26 <= _87;
    end
    assign _5155 = _551 ? _5154 : x_o26;
    assign f_age3 = _5155;
    assign _5317 = f_watch[3:3];
    assign _5316 = f_changed[3:3];
    assign _5318 = _5316 & _5317;
    assign _5320 = _5318 ? f_age3 : _1861;
    assign _5326 = _5320 < _5325;
    assign _5327 = _5326 ? _5325 : _5320;
    assign _5340 = _5327 < _5339;
    assign _5341 = _5340 ? _5339 : _5327;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5187 <= _1861;
        else
            _5187 <= x_o25;
    end
    assign _5179 = _5167 ? _5169 : f_age4;
    assign _5180 = _5162 ? _3687 : _5179;
    assign _5175 = _5167 ? _5169 : f_age4;
    assign _5176 = _5162 ? _3687 : _5175;
    assign _5177 = f_late ? _5176 : _1861;
    assign _5169 = f_age4 + _3687;
    assign _5165 = f_age4 == _3771;
    assign _5166 = ~ _5165;
    assign _5163 = f_changed[4:4];
    assign _5167 = _5163 & _5166;
    assign _5170 = _5167 ? _5169 : f_age4;
    assign _5160 = f_changed[4:4];
    assign _5161 = ~ _5160;
    assign _5159 = f_chg_now[4:4];
    assign _5162 = _5159 & _5161;
    assign _5172 = _5162 ? _3687 : _5170;
    assign _5158 = x_v0 == _3817;
    assign _5173 = _5158 ? _5172 : f_age4;
    assign _5157 = x_v0 == _2149;
    assign _5178 = _5157 ? _5177 : _5173;
    assign _5156 = x_v0 == _2148;
    assign _5181 = _5156 ? _5180 : _5178;
    assign _89 = _5181;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o25 <= _1861;
        else
            x_o25 <= _89;
    end
    assign _5188 = _551 ? _5187 : x_o25;
    assign f_age4 = _5188;
    assign _5308 = f_watch[4:4];
    assign _5307 = f_changed[4:4];
    assign _5309 = _5307 & _5308;
    assign _5311 = _5309 ? f_age4 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5220 <= _1861;
        else
            _5220 <= x_o24;
    end
    assign _5212 = _5200 ? _5202 : f_age5;
    assign _5213 = _5195 ? _3687 : _5212;
    assign _5208 = _5200 ? _5202 : f_age5;
    assign _5209 = _5195 ? _3687 : _5208;
    assign _5210 = f_late ? _5209 : _1861;
    assign _5202 = f_age5 + _3687;
    assign _5198 = f_age5 == _3771;
    assign _5199 = ~ _5198;
    assign _5196 = f_changed[5:5];
    assign _5200 = _5196 & _5199;
    assign _5203 = _5200 ? _5202 : f_age5;
    assign _5193 = f_changed[5:5];
    assign _5194 = ~ _5193;
    assign _5192 = f_chg_now[5:5];
    assign _5195 = _5192 & _5194;
    assign _5205 = _5195 ? _3687 : _5203;
    assign _5191 = x_v0 == _3817;
    assign _5206 = _5191 ? _5205 : f_age5;
    assign _5190 = x_v0 == _2149;
    assign _5211 = _5190 ? _5210 : _5206;
    assign _5189 = x_v0 == _2148;
    assign _5214 = _5189 ? _5213 : _5211;
    assign _91 = _5214;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o24 <= _1861;
        else
            x_o24 <= _91;
    end
    assign _5221 = _551 ? _5220 : x_o24;
    assign f_age5 = _5221;
    assign _5303 = f_watch[5:5];
    assign _5302 = f_changed[5:5];
    assign _5304 = _5302 & _5303;
    assign _5306 = _5304 ? f_age5 : _1861;
    assign _5312 = _5306 < _5311;
    assign _5313 = _5312 ? _5311 : _5306;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5253 <= _1861;
        else
            _5253 <= x_o23;
    end
    assign _5245 = _5233 ? _5235 : f_age6;
    assign _5246 = _5228 ? _3687 : _5245;
    assign _5241 = _5233 ? _5235 : f_age6;
    assign _5242 = _5228 ? _3687 : _5241;
    assign _5243 = f_late ? _5242 : _1861;
    assign _5235 = f_age6 + _3687;
    assign _5231 = f_age6 == _3771;
    assign _5232 = ~ _5231;
    assign _5229 = f_changed[6:6];
    assign _5233 = _5229 & _5232;
    assign _5236 = _5233 ? _5235 : f_age6;
    assign _5226 = f_changed[6:6];
    assign _5227 = ~ _5226;
    assign _5225 = f_chg_now[6:6];
    assign _5228 = _5225 & _5227;
    assign _5238 = _5228 ? _3687 : _5236;
    assign _5224 = x_v0 == _3817;
    assign _5239 = _5224 ? _5238 : f_age6;
    assign _5223 = x_v0 == _2149;
    assign _5244 = _5223 ? _5243 : _5239;
    assign _5222 = x_v0 == _2148;
    assign _5247 = _5222 ? _5246 : _5244;
    assign _93 = _5247;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o23 <= _1861;
        else
            x_o23 <= _93;
    end
    assign _5254 = _551 ? _5253 : x_o23;
    assign f_age6 = _5254;
    assign _5296 = f_watch[6:6];
    assign _5295 = f_changed[6:6];
    assign _5297 = _5295 & _5296;
    assign _5299 = _5297 ? f_age6 : _1861;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5286 <= _1861;
        else
            _5286 <= x_o22;
    end
    assign _5278 = _5266 ? _5268 : f_age7;
    assign _5279 = _5261 ? _3687 : _5278;
    assign _5274 = _5266 ? _5268 : f_age7;
    assign _5275 = _5261 ? _3687 : _5274;
    assign _5276 = f_late ? _5275 : _1861;
    assign _5268 = f_age7 + _3687;
    assign _5264 = f_age7 == _3771;
    assign _5265 = ~ _5264;
    assign _5262 = f_changed[7:7];
    assign _5266 = _5262 & _5265;
    assign _5269 = _5266 ? _5268 : f_age7;
    assign _5259 = f_changed[7:7];
    assign _5260 = ~ _5259;
    assign _5258 = f_chg_now[7:7];
    assign _5261 = _5258 & _5260;
    assign _5271 = _5261 ? _3687 : _5269;
    assign _5257 = x_v0 == _3817;
    assign _5272 = _5257 ? _5271 : f_age7;
    assign _5256 = x_v0 == _2149;
    assign _5277 = _5256 ? _5276 : _5272;
    assign _5255 = x_v0 == _2148;
    assign _5280 = _5255 ? _5279 : _5277;
    assign _95 = _5280;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o22 <= _1861;
        else
            x_o22 <= _95;
    end
    assign _5287 = _551 ? _5286 : x_o22;
    assign f_age7 = _5287;
    assign _5291 = f_watch[7:7];
    assign _5290 = f_changed[7:7];
    assign _5292 = _5290 & _5291;
    assign _5294 = _5292 ? f_age7 : _1861;
    assign _5300 = _5294 < _5299;
    assign _5301 = _5300 ? _5299 : _5294;
    assign _5314 = _5301 < _5313;
    assign _5315 = _5314 ? _5313 : _5301;
    assign _5342 = _5315 < _5341;
    assign _5343 = _5342 ? _5341 : _5315;
    assign _5344 = f_unexp_now ? _5343 : _1861;
    assign _5393 = f_amb_now ? _5392 : _5344;
    assign _5394 = { gnd,
                     _5393 };
    assign _5396 = _551 ? _5395 : _5394;
    assign _5288 = ts_reg[4:0];
    assign _5397 = _5288 < _5396;
    assign _5400 = _5397 ? ts_hi_m1 : _5398;
    assign _5402 = { _5400,
                     _5401 };
    assign _5403 = _5402[31:31];
    assign _5404 = _551 ? f_slot : _5403;
    assign _5406 = { _5404,
                     _5405,
                     x_v2,
                     _3573,
                     f_pins_s };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5409 <= _3816;
        else
            _5409 <= _5406;
    end
    assign _97 = _5409;
    assign _5420 = _97[15:10];
    assign _5418 = { _3519,
                     _3519 };
    assign _3510 = { gnd,
                     f_cmp_no };
    assign _3511 = f_cmp_fire ? _3510 : f_winner;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3514 <= _3799;
        else
            _3514 <= _3511;
    end
    assign _5419 = _3514 & _5418;
    assign _3571 = { _3561,
                     f_unexp_now };
    assign _3573 = f_amb_now ? _3799 : _3571;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3576 <= _3799;
        else
            _3576 <= _3573;
    end
    assign _5422 = { _3519,
                     _3596,
                     _3576,
                     _5419,
                     _5420,
                     _5421 };
    assign _5424 = { _5422,
                     _2164 };
    assign _5425 = _5417 ^ _5424;
    assign _5426 = _5425[30:0];
    assign _5428 = { _5426,
                     _1853 };
    assign _5433 = _5428 ^ _5432;
    assign _5434 = _5433[30:0];
    assign _5436 = { _5434,
                     _1853 };
    assign _5441 = _5436 ^ _5440;
    assign _5442 = _5441[30:0];
    assign _5444 = { _5442,
                     _1853 };
    assign _5449 = _5444 ^ _5448;
    assign _5450 = _5449[30:0];
    assign _5452 = { _5450,
                     _1853 };
    assign _5457 = _5452 ^ _5456;
    assign _5458 = _5457[30:0];
    assign _5460 = { _5458,
                     _1853 };
    assign _5465 = _5460 ^ _5464;
    assign _5466 = _5465[30:0];
    assign _5468 = { _5466,
                     _1853 };
    assign _5473 = _5468 ^ _5472;
    assign _5474 = _5473[30:0];
    assign _5476 = { _5474,
                     _1853 };
    assign _5481 = _5476 ^ _5480;
    assign _5482 = _5481[30:0];
    assign _5484 = { _5482,
                     _1853 };
    assign _5489 = _5484 ^ _5488;
    assign _5490 = _5489[30:0];
    assign _5492 = { _5490,
                     _1853 };
    assign _5497 = _5492 ^ _5496;
    assign _5498 = _5497[30:0];
    assign _5500 = { _5498,
                     _1853 };
    assign _5505 = _5500 ^ _5504;
    assign _5506 = _5505[30:0];
    assign _5508 = { _5506,
                     _1853 };
    assign _5513 = _5508 ^ _5512;
    assign _5514 = _5513[30:0];
    assign _5516 = { _5514,
                     _1853 };
    assign _5521 = _5516 ^ _5520;
    assign _5522 = _5521[30:0];
    assign _5524 = { _5522,
                     _1853 };
    assign _5529 = _5524 ^ _5528;
    assign _5530 = _5529[30:0];
    assign _5532 = { _5530,
                     _1853 };
    assign _5537 = _5532 ^ _5536;
    assign _5538 = _5537[30:0];
    assign _5540 = { _5538,
                     _1853 };
    assign _5545 = _5540 ^ _5544;
    assign _5546 = _5545[30:0];
    assign _5548 = { _5546,
                     _1853 };
    assign _5553 = _5548 ^ _5552;
    assign _5554 = _5553[30:0];
    assign _5556 = { _5554,
                     _1853 };
    assign _5561 = _5556 ^ _5560;
    assign _5562 = _5561[30:0];
    assign _5564 = { _5562,
                     _1853 };
    assign _5569 = _5564 ^ _5568;
    assign _5570 = _5569[30:0];
    assign _5572 = { _5570,
                     _1853 };
    assign _5577 = _5572 ^ _5576;
    assign _5578 = _5577[30:0];
    assign _5580 = { _5578,
                     _1853 };
    assign _5585 = _5580 ^ _5584;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3596 <= _1853;
        else
            _3596 <= f_viol_now;
    end
    assign _3516 = _2044 | f_cmp_fire;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3519 <= _1853;
        else
            _3519 <= _3516;
    end
    assign _5414 = _3519 | _3596;
    assign _5586 = _5414 ? _5585 : _5417;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5412 <= _1853;
        else
            _5412 <= f_start_ok;
    end
    assign _5413 = f_start_ok | _5412;
    assign _5588 = _5413 ? _2121 : _5586;
    assign _98 = _5588;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5417 <= _2121;
        else
            _5417 <= _98;
    end
    assign _99 = _5417;
    assign _11126 = _99[7:0];
    assign _11125 = _2215[2:0];
    always @* begin
        case (_11125)
        0:
            _11132 = _11126;
        1:
            _11132 = _11127;
        2:
            _11132 = _11128;
        3:
            _11132 = _11129;
        4:
            _11132 = _11131;
        5:
            _11132 = _1196;
        6:
            _11132 = _3368;
        default:
            _11132 = _1099;
        endcase
    end
    assign _11122 = 3'b000;
    assign _11123 = { _11122,
                      _7495 };
    assign _11121 = { _11122,
                      _7498 };
    assign _11119 = { _11122,
                      _7501 };
    assign _11117 = { _11122,
                      _7504 };
    assign _11115 = { _11122,
                      _7507 };
    assign _11113 = { _11122,
                      _7510 };
    assign _11111 = { _11122,
                      _7513 };
    assign _11109 = { _11122,
                      _7516 };
    assign _11107 = _2215[2:0];
    always @* begin
        case (_11107)
        0:
            _11124 = _11109;
        1:
            _11124 = _11111;
        2:
            _11124 = _11113;
        3:
            _11124 = _11115;
        4:
            _11124 = _11117;
        5:
            _11124 = _11119;
        6:
            _11124 = _11121;
        default:
            _11124 = _11123;
        endcase
    end
    assign _11106 = _2215[3:3];
    assign _11133 = _11106 ? _11132 : _11124;
    assign _100 = _2209;
    assign _11103 = { _11122,
                      _7554 };
    assign _11101 = _101[15:8];
    assign _101 = _5591;
    assign _11100 = _101[7:0];
    assign _5595 = f_slot ? x_o16 : x_v16;
    assign _102 = _5595;
    assign _11098 = _103[23:20];
    assign _11099 = { _1861,
                      _11098 };
    assign _11096 = _103[19:12];
    assign _11094 = _103[11:8];
    assign _11095 = { _1861,
                      _11094 };
    assign _5596 = { _2362,
                     _2290 };
    assign _103 = _5596;
    assign _11092 = _103[7:0];
    assign _11091 = _110[39:32];
    assign _11090 = _110[31:24];
    assign _11089 = _110[23:16];
    assign _11088 = _110[15:8];
    assign _5640 = 8'b00000001;
    assign _5641 = _5635 + _5640;
    assign _5637 = _5635 == _2155;
    assign _5638 = ~ _5637;
    assign _5629 = ~ g_rx_push_0;
    assign _5626 = _2850 == _11122;
    assign _5627 = ~ _5626;
    assign _5623 = _2275 | _1108;
    assign _5620 = ~ _2813;
    assign _5621 = _4484 & _5620;
    assign _5622 = _5621 & _2265;
    assign _5624 = _5622 & _5623;
    assign _5628 = _5624 & _5627;
    assign _5630 = _5628 & _5629;
    assign _5619 = _5615 & _5618;
    assign _5631 = _5619 | _5630;
    assign _5632 = _5631 | _155;
    assign _5639 = _5632 & _5638;
    assign _5642 = _5639 ? _5641 : _5635;
    assign _5644 = _5599 ? _2157 : _5642;
    assign _104 = _5644;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5635 <= _2157;
        else
            _5635 <= _104;
    end
    assign _5692 = _5686 + _5640;
    assign _5688 = _5686 == _2155;
    assign _5689 = ~ _5688;
    assign _5680 = ~ g_rx_push;
    assign _5677 = _3207 == _11122;
    assign _5678 = ~ _5677;
    assign _5674 = _2347 | _1142;
    assign _5671 = ~ _3170;
    assign _5672 = _4430 & _5671;
    assign _5673 = _5672 & _2337;
    assign _5675 = _5673 & _5674;
    assign _5679 = _5675 & _5678;
    assign _5681 = _5679 & _5680;
    assign _5618 = _5603 ? _5617 : _1049;
    assign _5669 = _5666 & _5618;
    assign _5670 = _5668 | _5669;
    assign _5682 = _5670 | _5681;
    assign _5683 = _5682 | _154;
    assign _5690 = _5683 & _5689;
    assign _5693 = _5690 ? _5692 : _5686;
    assign _5695 = _5599 ? _2157 : _5693;
    assign _105 = _5695;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5686 <= _2157;
        else
            _5686 <= _105;
    end
    assign _5738 = _5732 + _5640;
    assign _5734 = _5732 == _2155;
    assign _5735 = ~ _5734;
    assign _5728 = _5725 & _1049;
    assign _5729 = _5727 | _5728;
    assign _5736 = _5729 & _5735;
    assign _5739 = _5736 ? _5738 : _5732;
    assign _5741 = _5599 ? _2157 : _5739;
    assign _106 = _5741;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5732 <= _2157;
        else
            _5732 <= _106;
    end
    assign _5751 = _5745 + _5640;
    assign _5747 = _5745 == _2155;
    assign _5748 = ~ _5747;
    assign _5749 = _5742 & _5748;
    assign _5752 = _5749 ? _5751 : _5745;
    assign _5754 = _5599 ? _2157 : _5752;
    assign _107 = _5754;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5745 <= _2157;
        else
            _5745 <= _107;
    end
    assign _5791 = _5785 + _5640;
    assign _5787 = _5785 == _2155;
    assign _5788 = ~ _5787;
    assign _5782 = f_cov_drop | _5781;
    assign _5789 = _5782 & _5788;
    assign _5792 = _5789 ? _5791 : _5785;
    assign _5765 = _2132[5:5];
    assign _5764 = _5762 == _1861;
    assign _5766 = _5764 ? _5765 : _1853;
    assign _5767 = _5760 ? _5766 : _1853;
    assign _108 = _5767;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5599 <= _1853;
        else
            _5599 <= _108;
    end
    assign _5794 = _5599 ? _2157 : _5792;
    assign _109 = _5794;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5785 <= _2157;
        else
            _5785 <= _109;
    end
    assign _5795 = { _5785,
                     _5745,
                     _5732,
                     _5686,
                     _5635 };
    assign _110 = _5795;
    assign _11087 = _110[7:0];
    assign _11086 = _2215[3:0];
    always @* begin
        case (_11086)
        0:
            _11104 = _11087;
        1:
            _11104 = _11088;
        2:
            _11104 = _11089;
        3:
            _11104 = _11090;
        4:
            _11104 = _11091;
        5:
            _11104 = _11092;
        6:
            _11104 = _11095;
        7:
            _11104 = _11096;
        8:
            _11104 = _11099;
        9:
            _11104 = _102;
        10:
            _11104 = _11100;
        11:
            _11104 = _11101;
        12:
            _11104 = _11103;
        13:
            _11104 = _599;
        14:
            _11104 = _579;
        default:
            _11104 = _100;
        endcase
    end
    assign _11082 = 5'b00000;
    assign _11083 = { _11082,
                      _1164 };
    assign _111 = _2313;
    assign _11081 = { _11122,
                      _3610 };
    assign _11078 = _3599[4:0];
    assign _11076 = _3599[5:5];
    assign _11079 = { _11076,
                      _3799,
                      _11078 };
    assign _11075 = 8'b01000000;
    assign _11074 = 8'b00100000;
    assign _11073 = 8'b00100100;
    assign _11072 = 8'b00000101;
    assign _5865 = _5846 | _5864;
    assign _5828 = _5827 & f_tx_empty;
    assign _5866 = _5828 | _5865;
    assign _5871 = _5866 ? _4732 : _5869;
    assign _5873 = _4682 ? _1853 : _5871;
    assign _112 = _5873;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5869 <= _1853;
        else
            _5869 <= _112;
    end
    assign _113 = _5869;
    assign _5889 = _5827 & _5888;
    assign _5894 = _5889 ? _4732 : _5892;
    assign _5896 = _4682 ? _1853 : _5894;
    assign _114 = _5896;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5892 <= _1853;
        else
            _5892 <= _114;
    end
    assign _115 = _5892;
    assign _116 = f_sweeping;
    assign _117 = f_image_valid;
    assign _11071 = { _117,
                      _116,
                      _115,
                      _113,
                      _1861 };
    assign _5902 = _2215[3:0];
    assign _5904 = _5902 == _3693;
    assign _5905 = _5904 ? _2132 : _3372;
    assign _5906 = _5901 ? _5905 : _3372;
    assign _118 = _5906;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3372 <= _2157;
        else
            _3372 <= _118;
    end
    assign _5907 = _2215[3:0];
    assign _5909 = _5907 == _3687;
    assign _5910 = _5909 ? _2132 : _3375;
    assign _5911 = _5901 ? _5910 : _3375;
    assign _119 = _5911;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3375 <= _2157;
        else
            _3375 <= _119;
    end
    assign _5912 = _2215[3:0];
    assign _5914 = _5912 == _1861;
    assign _5915 = _5914 ? _2132 : _3378;
    assign _5916 = _5901 ? _5915 : _3378;
    assign _120 = _5916;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3378 <= _2157;
        else
            _3378 <= _120;
    end
    assign _11069 = _2215[3:0];
    always @* begin
        case (_11069)
        0:
            _11084 = _3378;
        1:
            _11084 = _3375;
        2:
            _11084 = _3372;
        3:
            _11084 = _11071;
        4:
            _11084 = _11072;
        5:
            _11084 = _11073;
        6:
            _11084 = _11074;
        7:
            _11084 = _11075;
        8:
            _11084 = _10648;
        9:
            _11084 = _10656;
        10:
            _11084 = _10664;
        11:
            _11084 = _10672;
        12:
            _11084 = _11079;
        13:
            _11084 = _11081;
        14:
            _11084 = _111;
        default:
            _11084 = _11083;
        endcase
    end
    assign _11067 = _123[15:8];
    assign _5951 = 3'b001;
    assign _5952 = _5950 ? _5951 : _5923;
    assign _5920 = 3'b010;
    assign _5922 = f_lane0_out ? _4696 : _5920;
    assign _5923 = _4466 ? _5922 : _5919;
    assign _5953 = _2732 ? _5952 : _5923;
    assign _5955 = _2799 ? _11122 : _5953;
    assign _5957 = _4484 ? _11122 : _5955;
    assign _121 = _5957;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5919 <= _11122;
        else
            _5919 <= _121;
    end
    assign _6000 = { _1108,
                     _1116,
                     _1124,
                     _1132,
                     gnd,
                     _5919 };
    assign _5993 = _5991 ? _5951 : _5964;
    assign _5963 = f_lane1_out ? _4696 : _5920;
    assign _5964 = _4412 ? _5963 : _5960;
    assign _5994 = _3089 ? _5993 : _5964;
    assign _5996 = _3156 ? _11122 : _5994;
    assign _5998 = _4430 ? _11122 : _5996;
    assign _122 = _5998;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5960 <= _11122;
        else
            _5960 <= _122;
    end
    assign _5999 = { _1142,
                     _1150,
                     _1171,
                     _1188,
                     gnd,
                     _5960 };
    assign _6001 = { _5999,
                     _6000 };
    assign _123 = _6001;
    assign _11066 = _123[7:0];
    assign _11065 = _6007[23:16];
    assign _11064 = _6007[15:8];
    assign _6017 = _126[31:8];
    assign _6014 = 16'b0000000000001000;
    assign _6015 = _2215 == _6014;
    assign _6012 = _2116 == _11122;
    assign _6010 = _2108 & _2113;
    assign _6013 = _6010 & _6012;
    assign _6016 = _6013 & _6015;
    assign _6018 = _6016 ? _6017 : _6007;
    assign _6019 = _6009 ? _6018 : _6007;
    assign _6020 = _6004 ? _6019 : _6007;
    assign _124 = _6020;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6007 <= _604;
        else
            _6007 <= _124;
    end
    assign _11063 = _6007[7:0];
    assign _6021 = 32'b00000000000000000000000000000001;
    assign _6022 = ts_reg + _6021;
    assign _125 = _6022;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            ts_reg <= _2121;
        else
            ts_reg <= _125;
    end
    assign _126 = ts_reg;
    assign _11062 = _126[7:0];
    assign _3507 = f_slot ? x_o2 : x_v2;
    assign _127 = _3507;
    assign _11061 = { _3799,
                      _127 };
    assign _6122 = _6118 ? _6110 : _6121;
    assign _6124 = _4682 ? _11122 : _6122;
    assign _128 = _6124;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6121 <= _11122;
        else
            _6121 <= _128;
    end
    assign _129 = _6121;
    assign _6117 = ~ _6116;
    assign _6107 = _6048 ? _5951 : _5920;
    assign _6103 = 3'b011;
    assign _6104 = _6076 ? _6103 : _4696;
    assign _6108 = _6068 ? _6107 : _6104;
    assign _6099 = 3'b101;
    assign _6098 = 3'b110;
    assign _6100 = _6088 ? _6099 : _6098;
    assign _6101 = _6093 ? _6100 : _4693;
    assign _6109 = _6084 ? _6108 : _6101;
    assign _6092 = _6091 & _5603;
    assign _6085 = _2235 | _2185;
    assign _6086 = _6085 | _6056;
    assign _6087 = _6086 | _3281;
    assign _6088 = f_sweeping & _6087;
    assign _6093 = _6088 | _6092;
    assign _6094 = _6093 | _3292;
    assign _6078 = _3878 & _2049;
    assign _6079 = ~ _6078;
    assign _6077 = f_image_valid & _3876;
    assign _6080 = _6077 & _6079;
    assign _6081 = ~ _6080;
    assign _6082 = _3834 & _6081;
    assign _6074 = _6071[1:1];
    assign _6075 = _6074 & _2348;
    assign _6132 = _2215[5:5];
    assign _6134 = _6132 == _1853;
    assign _6136 = _6134 ? _2148 : _3799;
    assign _6129 = _2215[5:5];
    assign _6131 = _6129 == _4732;
    assign _6138 = _6131 ? _2149 : _6136;
    assign _6139 = _6127 ? _6138 : _3799;
    assign _130 = _6139;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6071 <= _3799;
        else
            _6071 <= _130;
    end
    assign _6072 = _6071[0:0];
    assign _6073 = _6072 & _2276;
    assign _6076 = _6073 | _6075;
    assign _6083 = _6076 | _6082;
    assign _131 = _602;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tw_v <= _1853;
        else
            f_tw_v <= _131;
    end
    assign _6065 = _2185 | _6056;
    assign _6066 = _6065 & f_tw_v;
    assign _132 = f_s1_v;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_s2_v <= _1853;
        else
            f_s2_v <= _132;
    end
    assign _6061 = f_s1_v | f_s2_v;
    assign _6062 = _6061 | f_wt_v;
    assign _6060 = _2185 & _559;
    assign _6063 = _6060 & _6062;
    assign _6058 = ~ _559;
    assign _6055 = _2116 == _5920;
    assign _6050 = _2100 == _11122;
    assign _6051 = _6004 & _6050;
    assign _6052 = _6051 & _2108;
    assign _6053 = _6052 & _2113;
    assign _6056 = _6053 & _6055;
    assign _2216 = _2215[1:0];
    assign _2218 = _2216 == _3817;
    assign _6142 = _2218 ? _4732 : _1853;
    assign _2118 = _2116 == _5920;
    assign _2119 = _2115 & _2118;
    assign _6143 = _2119 ? _6142 : _1853;
    assign _133 = _6143;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2185 <= _1853;
        else
            _2185 <= _133;
    end
    assign _6057 = _2185 | _6056;
    assign _6059 = _6057 & _6058;
    assign _6064 = _6059 | _6063;
    assign _6067 = _6064 | _6066;
    assign _6047 = ~ _559;
    assign _6149 = 16'b0000000001010010;
    assign _6150 = _2215 == _6149;
    assign _6146 = 16'b0000000001010001;
    assign _6147 = _2215 == _6146;
    assign _6144 = 16'b0000000001010000;
    assign _6145 = _2215 == _6144;
    assign _6148 = _6145 | _6147;
    assign _6151 = _6148 | _6150;
    assign _6152 = _4670 & _6151;
    assign _6155 = _6152 ? _4732 : _1853;
    assign _134 = _6155;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6045 <= _1853;
        else
            _6045 <= _134;
    end
    assign _6158 = 16'b0000000001001001;
    assign _6159 = _2215 == _6158;
    assign _6156 = 16'b0000000001001000;
    assign _6157 = _2215 == _6156;
    assign _6160 = _6157 | _6159;
    assign _6161 = _4670 & _6160;
    assign _6164 = _6161 ? _4732 : _1853;
    assign _135 = _6164;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6041 <= _1853;
        else
            _6041 <= _135;
    end
    assign _6026 = _2235 | _6025;
    assign _6030 = _6026 | _6029;
    assign _6034 = _6030 | _6033;
    assign _6038 = _6034 | _6037;
    assign _6042 = _6038 | _6041;
    assign _6046 = _6042 | _6045;
    assign _6048 = _6046 & _6047;
    assign _6068 = _6048 | _6067;
    assign _6084 = _6068 | _6083;
    assign _6095 = _6084 | _6094;
    assign _6110 = _6095 ? _6109 : _11122;
    assign _6112 = _6110 == _11122;
    assign _6113 = ~ _6112;
    assign _6118 = _6113 & _6117;
    assign _6166 = _6118 ? _4732 : _6116;
    assign _6168 = _4682 ? _1853 : _6166;
    assign _136 = _6168;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6116 <= _1853;
        else
            _6116 <= _136;
    end
    assign _137 = _6116;
    assign _138 = f_tx_empty;
    assign _6320 = _3887 ? _1853 : _6318;
    assign _5780 = ~ _600;
    assign _6170 = _2209 + _5640;
    assign _6171 = _602 ? _6170 : _2209;
    assign _6173 = _3887 ? _2157 : _6171;
    assign _139 = _6173;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2209 <= _2157;
        else
            _2209 <= _139;
    end
    assign _6180 = _2209 == _2155;
    assign _6182 = _6180 ? _4732 : tr_full;
    assign _600 = _599[6:6];
    assign _596 = ~ tr_full;
    assign _601 = _596 | _600;
    assign _589 = 24'b111111111111111111111111;
    assign _6176 = 24'b000000000000000000000001;
    assign _6175 = f_tr_gap + _6176;
    assign _6177 = _592 ? _6176 : _6175;
    assign _6178 = _561 ? _6177 : f_tr_gap;
    assign _140 = _6178;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tr_gap <= _604;
        else
            f_tr_gap <= _140;
    end
    assign _590 = f_tr_gap == _589;
    assign _585 = f_tr_first | _584;
    assign _591 = _585 | _590;
    assign _592 = _561 & _591;
    assign _602 = _592 & _601;
    assign _6183 = _602 ? _6182 : tr_full;
    assign _6185 = _3887 ? _1853 : _6183;
    assign _141 = _6185;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            tr_full <= _1853;
        else
            tr_full <= _141;
    end
    assign _6191 = _2215[3:0];
    assign _6193 = _6191 == _3765;
    assign _6188 = _2215[4:4];
    assign _6189 = ~ _6188;
    assign _6186 = _2215[5:5];
    assign _6187 = _4674 & _6186;
    assign _6190 = _6187 & _6189;
    assign _6194 = _6190 & _6193;
    assign _6195 = _6194 ? _2132 : _579;
    assign _142 = _6195;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _579 <= _2155;
        else
            _579 <= _142;
    end
    assign _576 = f_pins_s ^ _575;
    assign _580 = _576 & _579;
    assign _582 = _580 == _2157;
    assign _583 = ~ _582;
    assign _6197 = _561 ? _1853 : f_tr_first;
    assign _6199 = _3887 ? _4732 : _6197;
    assign _143 = _6199;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tr_first <= _1853;
        else
            f_tr_first <= _143;
    end
    assign _565 = ~ f_tr_first;
    assign _560 = ~ _559;
    assign _561 = f_tr_on & _560;
    assign _566 = _561 & _565;
    assign _584 = _566 & _583;
    assign _5779 = _584 & tr_full;
    assign _5781 = _5779 & _5780;
    assign _5777 = ~ _5776;
    assign _5770 = f_s1_v | f_wt_v;
    assign _1831 = 26'b00000000000000000000000000;
    assign _1826 = ~ f_in_compute;
    assign _1827 = { _1826,
                     _1826 };
    assign _1828 = { _1827,
                     _1827 };
    always @* begin
        case (f_winner)
        0:
            _1823 = f_adjage0;
        1:
            _1823 = f_adjage1;
        2:
            _1823 = f_adjage2;
        default:
            _1823 = f_adjage3;
        endcase
    end
    assign _1829 = _1823 & _1828;
    assign _6206 = _1841 == _1848;
    assign _6202 = _1841[12:0];
    assign _1838 = ~ f_in_compute;
    assign _1839 = { _1838,
                     _1838 };
    always @* begin
        case (f_winner)
        0:
            _1837 = _652;
        1:
            _1837 = _1354;
        2:
            _1837 = _1567;
        default:
            _1837 = _1836;
        endcase
    end
    assign _1840 = _1837 & _1839;
    always @* begin
        case (_1840)
        0:
            _1841 = f_clk0;
        1:
            _1841 = x_v9;
        2:
            _1841 = x_v8;
        default:
            _1841 = x_v8;
        endcase
    end
    assign _6201 = _1835 < _1841;
    assign _6204 = _6201 ? _1844 : _6202;
    assign _6207 = { f_cov_addr,
                     _6204,
                     _6206,
                     _1829 };
    assign _6208 = _5776 ? _6207 : f_wt_d;
    assign _144 = _6208;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_wt_d <= _1831;
        else
            f_wt_d <= _144;
    end
    assign _6209 = f_wt_d[25:18];
    assign _6210 = _616 ? _6209 : f_cov_addr;
    assign _145 = _6210;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_s1_addr <= _2157;
        else
            f_s1_addr <= _145;
    end
    assign _6308 = ~ _6307;
    assign f_cmp_no = _6308;
    assign _2073 = f_winner[0:0];
    assign _2074 = f_in_compute ? f_cmp_no : _2073;
    assign _2070 = f_slot ? _2069 : _2066;
    assign _2071 = _2063 + _2070;
    assign _2062 = f_slot ? _2061 : _2144;
    assign _2057 = { gnd,
                     x_v2 };
    assign _2063 = _2057 + _2062;
    assign _2055 = ~ f_in_compute;
    assign _2054 = f_winner[1:1];
    assign _2056 = _2054 & _2055;
    assign _2072 = _2056 ? _2071 : _2063;
    assign f_cov_addr = { _2072,
                          _2074 };
    assign _2079 = f_cov_addr == f_s1_addr;
    assign _6313 = ~ f_s1_v;
    assign _6309 = ~ _616;
    assign _6310 = f_wt_v & _6309;
    assign _615 = ~ f_s1_v;
    assign _616 = f_wt_v & _615;
    assign _5774 = ~ f_wt_v;
    assign _5775 = _5774 | _616;
    assign _5772 = _550[4:4];
    assign _5773 = _5771 & _5772;
    assign _5776 = _5773 & _5775;
    assign _6311 = _5776 | _6310;
    assign _147 = _6311;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_wt_v <= _1853;
        else
            f_wt_v <= _147;
    end
    assign _6312 = f_cov_fire | f_wt_v;
    assign _6314 = _6312 & _6313;
    assign _148 = _6314;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_s1_v <= _1853;
        else
            f_s1_v <= _148;
    end
    assign _2053 = f_cov_fire & f_s1_v;
    assign _2080 = _2053 & _2079;
    assign _5768 = ~ _2080;
    assign _6315 = _3887 ? _3878 : f_tr_on;
    assign _149 = _6315;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tr_on <= _1853;
        else
            f_tr_on <= _149;
    end
    assign _2051 = ~ f_tr_on;
    assign _2045 = _2044 | f_cmp_fire;
    assign _2050 = _2045 & _2049;
    assign f_cov_fire = _2050 & _2051;
    assign _5769 = f_cov_fire & _5768;
    assign _5771 = _5769 & _5770;
    assign f_cov_drop = _5771 & _5777;
    assign _6316 = f_cov_drop | _5781;
    assign _6318 = _6316 ? _4732 : _3582;
    assign _6321 = f_start_ok ? _6320 : _6318;
    assign _150 = _6321;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3582 <= _1853;
        else
            _3582 <= _150;
    end
    assign _151 = _3582;
    assign _6328 = _3887 ? _1853 : _6326;
    assign _5742 = _337 & _3777;
    assign _6326 = _5742 ? _4732 : _6324;
    assign _6329 = f_start_ok ? _6328 : _6326;
    assign _152 = _6329;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6324 <= _1853;
        else
            _6324 <= _152;
    end
    assign _153 = _6324;
    assign _6344 = _3887 ? _1853 : _6342;
    assign _6330 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _6330;
    assign _154 = f_pkt_drop1;
    assign _6332 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _6332;
    assign _155 = f_pkt_drop0;
    assign _6339 = _155 | _154;
    assign _6337 = _407 & _5617;
    assign _5726 = ~ _5725;
    assign _5719 = f_eng_wait & f_eng_push;
    assign _5727 = _5719 & _5726;
    assign _5667 = ~ _5666;
    assign _5663 = _5647 & _5662;
    assign _5668 = _5663 & _5667;
    assign _6334 = _5668 | _5727;
    assign _156 = _6334;
    assign _6335 = f_rx_push & _1049;
    assign _6336 = _6335 | _156;
    assign _6338 = _6336 | _6337;
    assign _6340 = _6338 | _6339;
    assign _6342 = _6340 ? _4732 : _3579;
    assign _6345 = f_start_ok ? _6344 : _6342;
    assign _157 = _6345;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3579 <= _1853;
        else
            _3579 <= _157;
    end
    assign _158 = _3579;
    assign _11059 = { _158,
                      _153,
                      _151,
                      _138,
                      _137,
                      _129 };
    assign _6347 = _5762 == _3705;
    assign _6348 = _6347 ? _2132 : _3365;
    assign _6349 = _5760 ? _6348 : _3365;
    assign _159 = _6349;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3365 <= _2157;
        else
            _3365 <= _159;
    end
    assign _11058 = { _3799,
                      _3846 };
    assign _11056 = { _1213,
                      _3841 };
    assign _3588 = f_slot ? x_o0 : x_v0;
    assign _3590 = _3588 == _3817;
    assign _3585 = f_slot ? x_o0 : x_v0;
    assign _3587 = _3585 == _2148;
    assign _3591 = _3587 | _3590;
    assign _160 = _3591;
    assign _161 = _5617;
    assign _162 = _3616;
    assign _11054 = ~ _162;
    assign _163 = _3673;
    assign _11053 = ~ _163;
    assign _3538 = f_slot ? x_o6 : x_v6;
    assign _3534 = f_slot ? x_o5 : x_v5;
    assign _3530 = f_slot ? x_o4 : x_v4;
    assign _3526 = f_slot ? x_o3 : x_v3;
    assign _3539 = { _3526,
                     _3530,
                     _3534,
                     _3538 };
    assign _3540 = _3539[51:51];
    assign _3520 = f_slot ? x_o0 : x_v0;
    assign _3522 = _3520 == _2149;
    assign _3541 = _3522 & _3540;
    assign _164 = _3541;
    assign _6365 = _3887 ? _1853 : _6363;
    assign _6358 = f_rec[52:52];
    assign _6359 = f_entry_now & _6358;
    assign _6361 = _6359 ? _4732 : _3624;
    assign _6352 = _2132[2:2];
    assign _6351 = _5762 == _1861;
    assign _6353 = _6351 ? _6352 : _1853;
    assign _6354 = _5760 ? _6353 : _1853;
    assign _165 = _6354;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6357 <= _1853;
        else
            _6357 <= _165;
    end
    assign _6363 = _6357 ? _1853 : _6361;
    assign _6366 = f_start_ok ? _6365 : _6363;
    assign _166 = _6366;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3624 <= _1853;
        else
            _3624 <= _166;
    end
    assign _3620 = _551 & _192;
    assign _6383 = _168 + _5951;
    assign _6381 = _168 - _5951;
    assign _6384 = _3779 ? _6383 : _6381;
    assign _3789 = ~ _3616;
    assign _6372 = _2215[2:0];
    assign _6374 = _6372 == _6099;
    assign _6370 = _2116 == _6103;
    assign _6371 = _6368 & _6370;
    assign _6375 = _6371 & _6374;
    assign _6378 = _6375 ? _4732 : _1853;
    assign _167 = _6378;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3788 <= _1853;
        else
            _3788 <= _167;
    end
    assign _3790 = _3788 & _3789;
    assign _3777 = _168 == _4696;
    assign _3778 = ~ _3777;
    assign _3779 = _337 & _3778;
    assign _6379 = _3779 ^ _3790;
    assign _6385 = _6379 ? _6384 : _168;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6388 <= _11122;
        else
            _6388 <= _6385;
    end
    assign _168 = _6388;
    assign _3616 = _168 == _11122;
    assign _3617 = ~ _3616;
    assign _6392 = _2132[4:0];
    assign _6389 = _2215[3:0];
    assign _6391 = _6389 == _3759;
    assign _6393 = _6391 ? _6392 : _3610;
    assign _6394 = _5901 ? _6393 : _3610;
    assign _169 = _6394;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3610 <= _11082;
        else
            _3610 <= _169;
    end
    assign _3611 = _3610 < _408;
    assign _3612 = ~ _3611;
    assign _3607 = _3599[5:5];
    assign _3613 = _3607 & _3612;
    assign _3603 = 5'b00001;
    assign _3598 = 6'b000000;
    assign _6399 = _2132[4:0];
    assign _6398 = _2132[7:7];
    assign _6400 = { _6398,
                     _6399 };
    assign _6395 = _2215[3:0];
    assign _6397 = _6395 == _3753;
    assign _6401 = _6397 ? _6400 : _3599;
    assign _6402 = _5901 ? _6401 : _3599;
    assign _170 = _6402;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3599 <= _3598;
        else
            _3599 <= _170;
    end
    assign _3600 = _3599[4:0];
    assign _3602 = _3600 == _11082;
    assign _3604 = _3602 ? _3603 : _3600;
    assign _3605 = f_rx_rc < _3604;
    assign _3606 = ~ _3605;
    assign _3614 = _3606 | _3613;
    assign _3618 = _3614 | _3617;
    assign _3619 = _3618 | _189;
    assign _3621 = _3619 | _3620;
    assign _3625 = _3621 | _3624;
    assign _171 = _3625;
    assign _172 = _189;
    assign _3542 = f_slot ? x_o0 : x_v0;
    assign _3544 = _3542 == _3799;
    assign _3545 = ~ _3544;
    assign _173 = _3545;
    assign _11055 = { _173,
                      _172,
                      _171,
                      _164,
                      _11053,
                      _11054,
                      _161,
                      _160 };
    assign _11052 = _2215[3:0];
    always @* begin
        case (_11052)
        0:
            _11068 = _11055;
        1:
            _11068 = _2048;
        2:
            _11068 = _11056;
        3:
            _11068 = _11058;
        4:
            _11068 = _3365;
        5:
            _11068 = _1091;
        6:
            _11068 = _11059;
        7:
            _11068 = _11061;
        8:
            _11068 = _11062;
        9:
            _11068 = _11063;
        10:
            _11068 = _11064;
        11:
            _11068 = _11065;
        12:
            _11068 = _11066;
        13:
            _11068 = _11067;
        14:
            _11068 = _8037;
        default:
            _11068 = _8030;
        endcase
    end
    assign _11051 = _2215[4:4];
    assign _11085 = _11051 ? _11084 : _11068;
    assign _11050 = _2215[5:5];
    assign _11105 = _11050 ? _11104 : _11085;
    assign _11048 = _2215[4:4];
    assign _11047 = _2215[5:5];
    assign _11049 = _11047 & _11048;
    assign _11134 = _11049 ? _11133 : _11105;
    assign _174 = _2069;
    assign _11043 = { gnd,
                      _174 };
    assign _175 = _2061;
    assign _11042 = { gnd,
                      _175 };
    assign _176 = _2066;
    assign _11041 = { gnd,
                      _176 };
    assign _11040 = _2215[1:0];
    always @* begin
        case (_11040)
        0:
            _11045 = _11041;
        1:
            _11045 = _11042;
        2:
            _11045 = _11043;
        default:
            _11045 = _2157;
        endcase
    end
    assign _11036 = _2414[3:0];
    assign _11034 = _2414[5:4];
    assign _11037 = { _11034,
                      _3799,
                      _11036 };
    assign _6414 = _6408 + _3687;
    assign _6410 = _6408 == _3771;
    assign _6411 = ~ _6410;
    assign _6412 = f_tb_lost & _6411;
    assign _6415 = _6412 ? _6414 : _6408;
    assign _6417 = _6403 ? _1861 : _6415;
    assign _177 = _6417;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6408 <= _1861;
        else
            _6408 <= _177;
    end
    assign _178 = _6408;
    assign _6404 = ~ f_tb_acc;
    assign f_tb_lost = _3253 & _6404;
    assign _6442 = ~ f_tb_ok;
    assign f_cmp_tbl = _6439 & _3249;
    assign _6418 = f_tb_load & _3249;
    assign _6441 = _6418 | f_cmp_tbl;
    assign _6443 = _6441 & _6442;
    assign _6444 = _6443 | f_tb_lost;
    assign _6449 = _6444 ? _4732 : _6447;
    assign _6451 = _6403 ? _1853 : _6449;
    assign _179 = _6451;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6447 <= _1853;
        else
            _6447 <= _179;
    end
    assign _180 = _6447;
    assign _11032 = { _180,
                      _11122,
                      _178 };
    assign _11027 = _182[2:0];
    assign _6674 = { f_slot,
                     _11122 };
    assign _6672 = { f_slot,
                     _5951 };
    assign _6675 = _6459 ? _6674 : _6672;
    assign _6669 = { f_slot,
                     _5920 };
    assign _6667 = { f_slot,
                     _6103 };
    assign _6670 = _6471 ? _6669 : _6667;
    assign _6676 = _6465 ? _6675 : _6670;
    assign _6663 = { f_slot,
                     _4696 };
    assign _6661 = { f_slot,
                     _6099 };
    assign _6664 = _6547 ? _6663 : _6661;
    assign _6656 = _1037[2:2];
    assign _6658 = { _6656,
                     _5951 };
    assign _6653 = _1037[2:2];
    assign _6655 = { _6653,
                     _5920 };
    assign _6659 = _6589 ? _6658 : _6655;
    assign _6665 = _6578 ? _6664 : _6659;
    assign _6677 = _6518 ? _6676 : _6665;
    assign _6649 = _1037[3:3];
    assign _6651 = { _6649,
                     _5951 };
    assign _6646 = _1037[3:3];
    assign _6648 = { _6646,
                     _5920 };
    assign _6652 = _6619 ? _6651 : _6648;
    assign _6678 = _6608 ? _6677 : _6652;
    assign _6679 = _6642 ? _6678 : _6645;
    assign _6681 = _4682 ? _1861 : _6679;
    assign _181 = _6681;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6645 <= _1861;
        else
            _6645 <= _181;
    end
    assign _182 = _6645;
    assign _11025 = _182[3:3];
    assign _6641 = ~ _6640;
    assign _6629 = _1037[3:3];
    assign _6628 = _1037[0:0];
    assign _6630 = _6628 ^ _6629;
    assign _6631 = _551 & _6630;
    assign _6632 = ~ _6631;
    assign _6624 = _1037[3:3];
    assign _6623 = _1037[1:1];
    assign _6625 = _6623 ^ _6624;
    assign _6626 = _551 & _6625;
    assign _6627 = ~ _6626;
    assign _6633 = _5603 ? _6632 : _6627;
    assign _6634 = ~ _6633;
    assign _6620 = _2333 & _2337;
    assign _6621 = ~ _6620;
    assign _6622 = _3217 & _6621;
    assign _6635 = _6622 & _6634;
    assign _6614 = _1037[3:3];
    assign _6613 = _1037[0:0];
    assign _6615 = _6613 ^ _6614;
    assign _6616 = _551 & _6615;
    assign _6617 = ~ _6616;
    assign _6618 = ~ _6617;
    assign _6609 = ~ _2337;
    assign _6610 = _2333 & _6609;
    assign _6611 = ~ _6610;
    assign _5852 = _3191 & _5851;
    assign _5864 = _5852 & _5863;
    assign _6612 = _5864 & _6611;
    assign _6619 = _6612 & _6618;
    assign _6636 = _6619 | _6635;
    assign _6599 = _1037[2:2];
    assign _6598 = _1037[0:0];
    assign _6600 = _6598 ^ _6599;
    assign _6601 = _551 & _6600;
    assign _6602 = ~ _6601;
    assign _6594 = _1037[2:2];
    assign _6593 = _1037[1:1];
    assign _6595 = _6593 ^ _6594;
    assign _6596 = _551 & _6595;
    assign _6597 = ~ _6596;
    assign _6603 = _5603 ? _6602 : _6597;
    assign _6604 = ~ _6603;
    assign _6590 = _2261 & _2265;
    assign _6591 = ~ _6590;
    assign _6592 = _2860 & _6591;
    assign _6605 = _6592 & _6604;
    assign _6584 = _1037[2:2];
    assign _6583 = _1037[0:0];
    assign _6585 = _6583 ^ _6584;
    assign _6586 = _551 & _6585;
    assign _6587 = ~ _6586;
    assign _6588 = ~ _6587;
    assign _6579 = ~ _2265;
    assign _6580 = _2261 & _6579;
    assign _6581 = ~ _6580;
    assign _5834 = _2834 & _5833;
    assign _5846 = _5834 & _5845;
    assign _6582 = _5846 & _6581;
    assign _6589 = _6582 & _6588;
    assign _6606 = _6589 | _6605;
    assign _6576 = ~ _3249;
    assign _6435 = _6222 == _4693;
    assign _6436 = ~ _6435;
    assign _6432 = ~ _6236;
    assign _6429 = f_cmp_op[12:10];
    assign _6431 = _6429 == _6099;
    assign _6433 = _6431 & _6432;
    assign _6437 = _6433 & _6436;
    assign _6426 = _6222 == _6098;
    assign _6427 = ~ _6426;
    assign _6422 = f_cmp_op[9:7];
    assign _6424 = _6422 == _6099;
    assign _6428 = _6424 & _6427;
    assign _6438 = _6428 | _6437;
    assign _6421 = f_cmp_run & _3229;
    assign _6439 = _6421 & _6438;
    assign _6561 = _5800 == _3817;
    assign _6559 = f_tb_home | f_tb_addr;
    assign _6562 = _6559 & _6561;
    assign _6563 = ~ _6562;
    assign _6564 = _6558 & _6563;
    assign _6574 = _6564 | _6573;
    assign _6575 = _6574 | _6439;
    assign _6577 = _6575 & _6576;
    assign _6541 = _1037[3:3];
    assign _6542 = _6541 ^ f_slot;
    assign _6543 = _551 & _6542;
    assign _6544 = ~ _6543;
    assign _6545 = ~ _6544;
    assign _6539 = f_lane_cmd == _4693;
    assign _6540 = _2044 & _6539;
    assign _6546 = _6540 & _6545;
    assign _6531 = _1037[3:3];
    assign _6532 = _6531 ^ f_slot;
    assign _6533 = _551 & _6532;
    assign _6534 = ~ _6533;
    assign _6535 = ~ _6534;
    assign _6529 = f_lane_cmd == _6098;
    assign _6530 = _2044 & _6529;
    assign _6536 = _6530 & _6535;
    assign _6522 = _1037[3:3];
    assign _6523 = _6522 ^ f_slot;
    assign _6524 = _551 & _6523;
    assign _6525 = ~ _6524;
    assign _6526 = ~ _6525;
    assign _6520 = f_lane_cmd == _6099;
    assign _6521 = _2044 & _6520;
    assign _6527 = _6521 & _6526;
    assign _6537 = _6527 | _6536;
    assign _6547 = _6537 | _6546;
    assign _6578 = _6547 | _6577;
    assign _6607 = _6578 | _6606;
    assign _6509 = _1037[2:2];
    assign _6510 = _6509 ^ f_slot;
    assign _6511 = _551 & _6510;
    assign _6512 = ~ _6511;
    assign _6513 = ~ _6512;
    assign _6507 = f_lane_cmd == _6103;
    assign _6508 = _2044 & _6507;
    assign _6514 = _6508 & _6513;
    assign _6499 = _1037[2:2];
    assign _6500 = _6499 ^ f_slot;
    assign _6501 = _551 & _6500;
    assign _6502 = ~ _6501;
    assign _6503 = ~ _6502;
    assign _6497 = f_lane_cmd == _5920;
    assign _6498 = _2044 & _6497;
    assign _6504 = _6498 & _6503;
    assign _6490 = _1037[2:2];
    assign _6491 = _6490 ^ f_slot;
    assign _6492 = _551 & _6491;
    assign _6493 = ~ _6492;
    assign _6494 = ~ _6493;
    assign _6488 = f_lane_cmd == _5951;
    assign _6489 = _2044 & _6488;
    assign _6495 = _6489 & _6494;
    assign _6505 = _6495 | _6504;
    assign _6515 = _6505 | _6514;
    assign _6481 = _1037[2:2];
    assign _6482 = _6481 ^ f_slot;
    assign _6483 = _551 & _6482;
    assign _6484 = ~ _6483;
    assign _6485 = ~ _6484;
    assign _6475 = _1037[3:3];
    assign _6476 = _6475 ^ f_slot;
    assign _6477 = _551 & _6476;
    assign _6478 = ~ _6477;
    assign _6479 = ~ _6478;
    assign _6473 = f_lane_cmd == _4696;
    assign _6474 = _2044 & _6473;
    assign _6480 = _6474 & _6479;
    assign _6486 = _6480 & _6485;
    assign _6516 = _6486 | _6515;
    assign _6469 = _205 == _2148;
    assign _6470 = ~ _6469;
    assign _6466 = ~ _1053;
    assign _6467 = _5714 & _6466;
    assign _6471 = _6467 & _6470;
    assign _6517 = _6471 | _6516;
    assign _6463 = ~ _1045;
    assign _6461 = ~ f_tb_load;
    assign _6460 = f_act_en & _5807;
    assign _6462 = _6460 & _6461;
    assign _6464 = _6462 & _6463;
    assign _4092 = { f_slot,
                     f_slot };
    assign _4093 = { _4092,
                     _4092 };
    assign _4094 = { _4093,
                     _4093 };
    assign _4095 = _3354 ^ _4094;
    assign _4089 = { _551,
                     _551 };
    assign _4090 = { _4089,
                     _4089 };
    assign _4091 = { _4090,
                     _4090 };
    assign _4096 = _4091 & _4095;
    assign _4097 = ~ _4096;
    assign _6454 = ~ _4097;
    assign _4384 = _4383[3:0];
    assign _4386 = { _4384,
                     _1861 };
    assign _4380 = _4379[5:0];
    assign _4382 = { _4380,
                     _3799 };
    assign _4376 = _4375[6:0];
    assign _4378 = { _4376,
                     _1853 };
    assign _4373 = 8'b00001111;
    assign _4372 = 8'b00000011;
    always @* begin
        case (_4370)
        0:
            _4375 = _5640;
        1:
            _4375 = _4372;
        2:
            _4375 = _4373;
        default:
            _4375 = _2155;
        endcase
    end
    assign _4365 = f_w_tx_pin[0:0];
    assign _4379 = _4365 ? _4378 : _4375;
    assign _4364 = f_w_tx_pin[1:1];
    assign _4383 = _4364 ? _4382 : _4379;
    assign _4363 = f_w_tx_pin[2:2];
    assign _4387 = _4363 ? _4386 : _4383;
    assign _4350 = ~ f_entry_now;
    assign f_a_tx_en = _4350 & _4355;
    assign _4388 = f_a_tx_en ? _4387 : _2157;
    assign _4083 = _4054[1:0];
    assign _4085 = _4083 == _3799;
    assign _4086 = ~ _4085;
    assign _4079 = _4054[3:2];
    assign _4081 = _4079 == _3799;
    assign _4082 = ~ _4081;
    assign _4075 = _4054[5:4];
    assign _4077 = _4075 == _3799;
    assign _4078 = ~ _4077;
    assign _4071 = _4054[7:6];
    assign _4073 = _4071 == _3799;
    assign _4074 = ~ _4073;
    assign _4067 = _4054[9:8];
    assign _4069 = _4067 == _3799;
    assign _4070 = ~ _4069;
    assign _4063 = _4054[11:10];
    assign _4065 = _4063 == _3799;
    assign _4066 = ~ _4065;
    assign _4059 = _4054[13:12];
    assign _4061 = _4059 == _3799;
    assign _4062 = ~ _4061;
    assign _4054 = f_rec[15:0];
    assign _4055 = _4054[15:14];
    assign _4057 = _4055 == _3799;
    assign _4058 = ~ _4057;
    assign _4087 = { _4058,
                     _4062,
                     _4066,
                     _4070,
                     _4074,
                     _4078,
                     _4082,
                     _4086 };
    assign _4048 = _4019[1:0];
    assign _4050 = _4048 == _3799;
    assign _4051 = ~ _4050;
    assign _4044 = _4019[3:2];
    assign _4046 = _4044 == _3799;
    assign _4047 = ~ _4046;
    assign _4040 = _4019[5:4];
    assign _4042 = _4040 == _3799;
    assign _4043 = ~ _4042;
    assign _4036 = _4019[7:6];
    assign _4038 = _4036 == _3799;
    assign _4039 = ~ _4038;
    assign _4032 = _4019[9:8];
    assign _4034 = _4032 == _3799;
    assign _4035 = ~ _4034;
    assign _4028 = _4019[11:10];
    assign _4030 = _4028 == _3799;
    assign _4031 = ~ _4030;
    assign _4024 = _4019[13:12];
    assign _4026 = _4024 == _3799;
    assign _4027 = ~ _4026;
    assign _4019 = _1298[77:62];
    assign _4020 = _4019[15:14];
    assign _4022 = _4020 == _3799;
    assign _4023 = ~ _4022;
    assign _4052 = { _4023,
                     _4027,
                     _4031,
                     _4035,
                     _4039,
                     _4043,
                     _4047,
                     _4051 };
    assign _4014 = _3985[1:0];
    assign _4016 = _4014 == _3799;
    assign _4017 = ~ _4016;
    assign _4010 = _3985[3:2];
    assign _4012 = _4010 == _3799;
    assign _4013 = ~ _4012;
    assign _4006 = _3985[5:4];
    assign _4008 = _4006 == _3799;
    assign _4009 = ~ _4008;
    assign _4002 = _3985[7:6];
    assign _4004 = _4002 == _3799;
    assign _4005 = ~ _4004;
    assign _3998 = _3985[9:8];
    assign _4000 = _3998 == _3799;
    assign _4001 = ~ _4000;
    assign _3994 = _3985[11:10];
    assign _3996 = _3994 == _3799;
    assign _3997 = ~ _3996;
    assign _3990 = _3985[13:12];
    assign _3992 = _3990 == _3799;
    assign _3993 = ~ _3992;
    assign _3985 = _1286[77:62];
    assign _3986 = _3985[15:14];
    assign _3988 = _3986 == _3799;
    assign _3989 = ~ _3988;
    assign _4018 = { _3989,
                     _3993,
                     _3997,
                     _4001,
                     _4005,
                     _4009,
                     _4013,
                     _4017 };
    assign _3980 = _3951[1:0];
    assign _3982 = _3980 == _3799;
    assign _3983 = ~ _3982;
    assign _3976 = _3951[3:2];
    assign _3978 = _3976 == _3799;
    assign _3979 = ~ _3978;
    assign _3972 = _3951[5:4];
    assign _3974 = _3972 == _3799;
    assign _3975 = ~ _3974;
    assign _3968 = _3951[7:6];
    assign _3970 = _3968 == _3799;
    assign _3971 = ~ _3970;
    assign _3964 = _3951[9:8];
    assign _3966 = _3964 == _3799;
    assign _3967 = ~ _3966;
    assign _3960 = _3951[11:10];
    assign _3962 = _3960 == _3799;
    assign _3963 = ~ _3962;
    assign _3956 = _3951[13:12];
    assign _3958 = _3956 == _3799;
    assign _3959 = ~ _3958;
    assign _3951 = _1277[77:62];
    assign _3952 = _3951[15:14];
    assign _3954 = _3952 == _3799;
    assign _3955 = ~ _3954;
    assign _3984 = { _3955,
                     _3959,
                     _3963,
                     _3967,
                     _3971,
                     _3975,
                     _3979,
                     _3983 };
    assign _3946 = _3917[1:0];
    assign _3948 = _3946 == _3799;
    assign _3949 = ~ _3948;
    assign _3942 = _3917[3:2];
    assign _3944 = _3942 == _3799;
    assign _3945 = ~ _3944;
    assign _3938 = _3917[5:4];
    assign _3940 = _3938 == _3799;
    assign _3941 = ~ _3940;
    assign _3934 = _3917[7:6];
    assign _3936 = _3934 == _3799;
    assign _3937 = ~ _3936;
    assign _3930 = _3917[9:8];
    assign _3932 = _3930 == _3799;
    assign _3933 = ~ _3932;
    assign _3926 = _3917[11:10];
    assign _3928 = _3926 == _3799;
    assign _3929 = ~ _3928;
    assign _3922 = _3917[13:12];
    assign _3924 = _3922 == _3799;
    assign _3925 = ~ _3924;
    assign _3917 = _620[77:62];
    assign _3918 = _3917[15:14];
    assign _3920 = _3918 == _3799;
    assign _3921 = ~ _3920;
    assign _3950 = { _3921,
                     _3925,
                     _3929,
                     _3933,
                     _3937,
                     _3941,
                     _3945,
                     _3949 };
    always @* begin
        case (f_winner)
        0:
            _4053 = _3950;
        1:
            _4053 = _3984;
        2:
            _4053 = _4018;
        default:
            _4053 = _4052;
        endcase
    end
    assign _4088 = f_entry_now ? _4087 : _4053;
    assign _6453 = _4088 | _4388;
    assign _6455 = _6453 & _6454;
    assign _6457 = _6455 == _2157;
    assign _6458 = ~ _6457;
    assign _3914 = _205 == _3799;
    assign f_drive = _3914 | _1206;
    assign _6452 = f_act_en & f_drive;
    assign _6459 = _6452 & _6458;
    assign _6465 = _6459 | _6464;
    assign _6518 = _6465 | _6517;
    assign _6608 = _6518 | _6607;
    assign _6637 = _6608 | _6636;
    assign _6642 = _6637 & _6641;
    assign _6688 = _6642 ? _4732 : _6640;
    assign _6684 = _2132[3:3];
    assign _6683 = _5762 == _1861;
    assign _6685 = _6683 ? _6684 : _1853;
    assign _6686 = _5760 ? _6685 : _1853;
    assign _183 = _6686;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _4682 <= _1853;
        else
            _4682 <= _183;
    end
    assign _6690 = _4682 ? _1853 : _6688;
    assign _184 = _6690;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6640 <= _1853;
        else
            _6640 <= _184;
    end
    assign _185 = _6640;
    assign _11028 = { _185,
                      _11025,
                      _11122,
                      _11027 };
    assign _6694 = f_slot ? x_v2 : x_o2;
    assign _6691 = { _551,
                     _551 };
    assign _6692 = { _6691,
                     _6691 };
    assign _6693 = { _6692,
                     _6691 };
    assign _6695 = _6693 & _6694;
    assign _186 = _6695;
    assign _11024 = { _3799,
                      _186 };
    assign _6699 = f_slot ? x_v0 : x_o0;
    assign _6701 = _6699 == _3817;
    assign _6696 = f_slot ? x_v0 : x_o0;
    assign _6698 = _6696 == _2148;
    assign _6702 = _6698 | _6701;
    assign _6703 = _551 & _6702;
    assign _187 = _6703;
    assign _6711 = f_slot ? x_v6 : x_o6;
    assign _6710 = f_slot ? x_v5 : x_o5;
    assign _6709 = f_slot ? x_v4 : x_o4;
    assign _6708 = f_slot ? x_v3 : x_o3;
    assign _6712 = { _6708,
                     _6709,
                     _6710,
                     _6711 };
    assign _6713 = _6712[51:51];
    assign _6704 = f_slot ? x_v0 : x_o0;
    assign _6706 = _6704 == _2149;
    assign _6707 = _551 & _6706;
    assign _6714 = _6707 & _6713;
    assign _188 = _6714;
    assign _6724 = f_policy == _3817;
    assign _6726 = _6724 ? _4732 : _190;
    assign _6722 = f_policy == _3799;
    assign _6728 = _6722 ? _4732 : _6726;
    assign _6729 = f_viol_now ? _6728 : _190;
    assign _6730 = _2044 ? _190 : _6729;
    assign _6717 = ~ f_slot;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6718 <= _1853;
        else
            if (_6717)
                _6718 <= _191;
    end
    assign _189 = _6718;
    assign _6719 = f_slot ? _192 : _189;
    assign _190 = _6719;
    assign _6720 = x_v0 == _2149;
    assign _6731 = _6720 ? _6730 : _190;
    assign _6733 = f_start_ok ? _1853 : _6731;
    assign _191 = _6733;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6736 <= _1853;
        else
            if (f_slot)
                _6736 <= _191;
    end
    assign _192 = _6736;
    assign _6737 = _551 & _192;
    assign _193 = _6737;
    assign _6738 = f_slot ? x_v0 : x_o0;
    assign _6740 = _6738 == _3799;
    assign _6741 = ~ _6740;
    assign _6742 = _551 & _6741;
    assign _194 = _6742;
    assign _11022 = { _194,
                      _193,
                      _188,
                      _187,
                      _1861 };
    assign _11020 = { _3799,
                      _3862 };
    assign _11018 = { _3799,
                      _3857 };
    assign _11016 = { _3799,
                      _1037 };
    assign _6746 = ~ _523;
    assign _6744 = _2215 == _6146;
    assign _6745 = _4670 & _6744;
    assign _6747 = _6745 & _6746;
    assign _6748 = _6747 ? _2132 : _3354;
    assign _195 = _6748;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3354 <= _2157;
        else
            _3354 <= _195;
    end
    assign _11013 = _550[3:0];
    assign _10936 = _2132[3:0];
    assign _10935 = _2132[7:5];
    assign _10937 = { _10935,
                      _10936 };
    assign _557 = x_o0 == _3799;
    assign _552 = ~ _551;
    assign _558 = _552 | _557;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10927 <= _3799;
        else
            _10927 <= x_o0;
    end
    assign _10918 = _10537 ? _3817 : _2149;
    assign _10919 = f_entry_now ? _10918 : x_v0;
    assign _10913 = _6775 ? _2148 : x_v0;
    assign _10904 = f_policy == _3817;
    assign _10906 = _10904 ? _3799 : x_v0;
    assign _10903 = f_policy == _2149;
    assign _10908 = _10903 ? _2148 : _10906;
    assign _10902 = f_policy == _3799;
    assign _10910 = _10902 ? _3799 : _10908;
    assign _10911 = f_viol_now ? _10910 : x_v0;
    assign _10914 = _2044 ? _10913 : _10911;
    assign _10899 = _8501 ? _2148 : x_v0;
    assign _10900 = f_cmp_run ? _10899 : x_v0;
    assign _10897 = x_v0 == _3817;
    assign _10901 = _10897 ? _10900 : x_v0;
    assign _10896 = x_v0 == _2149;
    assign _10915 = _10896 ? _10914 : _10901;
    assign _10895 = x_v0 == _2148;
    assign _10920 = _10895 ? _10919 : _10915;
    assign _10575 = f_policy == _2149;
    assign _10573 = f_policy == _2148;
    assign _10576 = _10573 | _10575;
    assign _10577 = ~ _10576;
    assign _2038 = _2037 == x_v2;
    assign _2039 = ~ _2038;
    assign _2036 = f_chgmask3 == _2157;
    assign _2040 = _2036 | _2039;
    assign _2031 = ~ f_chgmask3;
    assign _2030 = f_changed & f_watch;
    assign _2032 = _2030 & _2031;
    assign _2034 = _2032 == _2157;
    assign _2041 = _2034 & _2040;
    assign _2029 = ~ f_late;
    assign _2042 = _2029 | _2041;
    assign _2024 = f_chgmask3 & f_multi_eff;
    assign _2026 = _2024 == _2157;
    assign _2017 = _1970 == _1848;
    assign _2012 = 16'b0000000000000000;
    assign _2013 = _1970 == _2012;
    assign _2014 = _2013 & _1995;
    assign _2011 = _1901 == _1959;
    assign _2015 = _2011 | _2014;
    assign _2018 = _1900 ? _2017 : _2015;
    assign _2010 = _1249 == _1861;
    assign _2019 = _2010 | _2018;
    assign _2007 = _1970 == _1848;
    assign _2003 = _1970 == _2012;
    assign _2004 = _2003 & _1995;
    assign _2001 = _1901 == _1959;
    assign _2005 = _2001 | _2004;
    assign _2008 = _1900 ? _2007 : _2005;
    assign _1999 = _1934 == _1848;
    assign _1994 = { _2164,
                     f_adjage3 };
    assign _1995 = _1898 < _1994;
    assign _1992 = _1934 == _2012;
    assign _1996 = _1992 & _1995;
    assign _1990 = _1901 == _1927;
    assign _1997 = _1990 | _1996;
    assign _2000 = _1900 ? _1999 : _1997;
    assign _1989 = f_slot ? _1214 : _1213;
    always @* begin
        case (_1989)
        0:
            _2020 = vdd;
        1:
            _2020 = _2000;
        2:
            _2020 = _2008;
        default:
            _2020 = _2019;
        endcase
    end
    assign _1987 = _1970 == _1848;
    assign _1985 = ~ _1206;
    assign _1988 = _1985 | _1987;
    assign _2021 = _1988 | _2020;
    assign _1978 = _1298[61:61];
    assign _1977 = _1975 == _1861;
    assign _1979 = _1977 & _1978;
    assign _1980 = _1979 & f_tx_last;
    assign _1981 = ~ _1980;
    assign _1975 = _1298[60:57];
    always @* begin
        case (_1975)
        0:
            _1982 = _1981;
        1:
            _1982 = _1030;
        2:
            _1982 = _1031;
        3:
            _1982 = _1032;
        4:
            _1982 = _1047;
        5:
            _1982 = _1054;
        6:
            _1982 = f_flag6;
        7:
            _1982 = f_match_a;
        8:
            _1982 = _1113;
        9:
            _1982 = _1121;
        10:
            _1982 = _1129;
        11:
            _1982 = _1137;
        12:
            _1982 = _1147;
        13:
            _1982 = f_flag13;
        14:
            _1982 = _1185;
        default:
            _1982 = f_flag15;
        endcase
    end
    assign _1983 = _1982 ^ _1978;
    assign _1967 = { _1963,
                     gnd };
    assign _1966 = { gnd,
                     _1963 };
    assign _1968 = _1930 ? _1967 : _1966;
    assign _1964 = 15'b111111111111111;
    assign _1963 = _1298[37:23];
    assign _1965 = _1963 == _1964;
    assign _1970 = _1965 ? _1848 : _1968;
    assign _1972 = _1970 == _1848;
    assign _1957 = 17'b00000000000000000;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1958 <= _1957;
        else
            _1958 <= _1955;
    end
    assign _1947 = { _1943,
                     gnd };
    assign _1946 = { gnd,
                     _1943 };
    assign _1948 = _1907 ? _1947 : _1946;
    assign _1942 = _673[65:51];
    assign _1941 = x_v3[65:51];
    assign _1939 = f_beat == _4696;
    assign _1940 = _665 & _1939;
    assign _1943 = _1940 ? _1942 : _1941;
    assign _1945 = _1943 == _1964;
    assign _1950 = _1945 ? _1848 : _1948;
    assign _1951 = { gnd,
                     _1950 };
    assign _1952 = _1951 + _1919;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1955 <= _1957;
        else
            _1955 <= _1952;
    end
    assign _1959 = _551 ? _1958 : _1955;
    assign _1960 = _1959 < _1901;
    assign _1961 = ~ _1960;
    assign _1933 = { _1931,
                     gnd };
    assign _1931 = _1298[22:8];
    assign _1932 = { gnd,
                     _1931 };
    assign _1930 = _1298[38:38];
    assign _1934 = _1930 ? _1933 : _1932;
    assign _1936 = _1934 == _2012;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1926 <= _1957;
        else
            _1926 <= _1923;
    end
    assign _1919 = { _1868,
                     _1815 };
    assign _1915 = { _1913,
                     gnd };
    assign _1912 = _673[50:36];
    assign _1911 = x_v3[50:36];
    assign _1909 = f_beat == _4696;
    assign _1910 = _665 & _1909;
    assign _1913 = _1910 ? _1912 : _1911;
    assign _1914 = { gnd,
                     _1913 };
    assign _1906 = _673[66:66];
    assign _1905 = x_v3[66:66];
    assign _1903 = f_beat == _4696;
    assign _1904 = _665 & _1903;
    assign _1907 = _1904 ? _1906 : _1905;
    assign _1916 = _1907 ? _1915 : _1914;
    assign _1917 = { gnd,
                     _1916 };
    assign _1920 = _1917 + _1919;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1923 <= _1957;
        else
            _1923 <= _1920;
    end
    assign _1927 = _551 ? _1926 : _1923;
    assign _1901 = { gnd,
                     _1898 };
    assign _1928 = _1901 < _1927;
    assign _1929 = ~ _1928;
    assign _1937 = _1929 | _1936;
    assign _1962 = _1937 & _1961;
    assign _1836 = _1298[56:55];
    always @* begin
        case (_1836)
        0:
            _1898 = f_clk0;
        1:
            _1898 = x_v9;
        2:
            _1898 = x_v8;
        default:
            _1898 = x_v8;
        endcase
    end
    assign _1900 = _1898 == _1848;
    assign _1973 = _1900 ? _1972 : _1962;
    assign _1892 = f_changed_all & f_chgmask3;
    assign _1894 = _1892 == _2157;
    assign _1895 = ~ _1894;
    assign _1891 = f_chgmask3 == _2157;
    assign _1896 = _1891 | _1895;
    assign _1885 = _1298[46:39];
    assign _1883 = _1298[54:47];
    assign _1884 = f_pins_s ^ _1883;
    assign _1886 = _1884 & _1885;
    assign _1888 = _1886 == _2157;
    assign _1889 = f_valid3 & _1888;
    assign _1897 = _1889 & _1896;
    assign _1974 = _1897 & _1973;
    assign _1984 = _1974 & _1983;
    assign _2022 = _1984 & _2021;
    assign _2023 = f_in_eval & _2022;
    assign _2027 = _2023 & _2026;
    assign _2028 = _2027 & _1322;
    assign f_fire3 = _2028 & _2042;
    assign _1333 = _1332 == x_v2;
    assign _1334 = ~ _1333;
    assign _1331 = f_chgmask0 == _2157;
    assign _1335 = _1331 | _1334;
    assign _1326 = ~ f_chgmask0;
    assign _1325 = f_changed & f_watch;
    assign _1327 = _1325 & _1326;
    assign _1329 = _1327 == _2157;
    assign _1336 = _1329 & _1335;
    assign _1324 = ~ f_late;
    assign _1337 = _1324 | _1336;
    assign _1267 = f_chgmask0 & f_multi_eff;
    assign _1269 = _1267 == _2157;
    assign _1258 = _1017 == _1848;
    assign _1254 = _1017 == _2012;
    assign _1255 = _1254 & _1228;
    assign _1252 = _657 == _1006;
    assign _1256 = _1252 | _1255;
    assign _1259 = _655 ? _1258 : _1256;
    assign _1251 = _1249 == _1861;
    assign _1260 = _1251 | _1259;
    assign _1240 = _1017 == _1848;
    assign _1236 = _1017 == _2012;
    assign _1237 = _1236 & _1228;
    assign _1234 = _657 == _1006;
    assign _1238 = _1234 | _1237;
    assign _1241 = _655 ? _1240 : _1238;
    assign _1232 = _981 == _1848;
    assign _1227 = { _2164,
                     f_adjage0 };
    assign _1228 = _653 < _1227;
    assign _1218 = _981 == _2012;
    assign _1229 = _1218 & _1228;
    assign _1216 = _657 == _974;
    assign _1230 = _1216 | _1229;
    assign _1233 = _655 ? _1232 : _1230;
    assign _1215 = f_slot ? _1214 : _1213;
    always @* begin
        case (_1215)
        0:
            _1261 = vdd;
        1:
            _1261 = _1233;
        2:
            _1261 = _1241;
        default:
            _1261 = _1260;
        endcase
    end
    assign _1209 = _1017 == _1848;
    assign _1207 = ~ _1206;
    assign _1210 = _1207 | _1209;
    assign _1262 = _1210 | _1261;
    assign _1025 = _620[61:61];
    assign _1024 = _1022 == _1861;
    assign _1026 = _1024 & _1025;
    assign _1027 = _1026 & f_tx_last;
    assign _1028 = ~ _1027;
    assign _1022 = _620[60:57];
    always @* begin
        case (_1022)
        0:
            _1202 = _1028;
        1:
            _1202 = _1030;
        2:
            _1202 = _1031;
        3:
            _1202 = _1032;
        4:
            _1202 = _1047;
        5:
            _1202 = _1054;
        6:
            _1202 = f_flag6;
        7:
            _1202 = f_match_a;
        8:
            _1202 = _1113;
        9:
            _1202 = _1121;
        10:
            _1202 = _1129;
        11:
            _1202 = _1137;
        12:
            _1202 = _1147;
        13:
            _1202 = f_flag13;
        14:
            _1202 = _1185;
        default:
            _1202 = f_flag15;
        endcase
    end
    assign _1203 = _1202 ^ _1025;
    assign _1014 = { _1010,
                     gnd };
    assign _1013 = { gnd,
                     _1010 };
    assign _1015 = _977 ? _1014 : _1013;
    assign _1010 = _620[37:23];
    assign _1012 = _1010 == _1964;
    assign _1017 = _1012 ? _1848 : _1015;
    assign _1019 = _1017 == _1848;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1005 <= _1957;
        else
            _1005 <= _1002;
    end
    assign _994 = { _990,
                    gnd };
    assign _993 = { gnd,
                    _990 };
    assign _995 = _675 ? _994 : _993;
    assign _989 = _673[93:79];
    assign _988 = x_v6[93:79];
    assign _986 = f_beat == _5951;
    assign _987 = _665 & _986;
    assign _990 = _987 ? _989 : _988;
    assign _992 = _990 == _1964;
    assign _997 = _992 ? _1848 : _995;
    assign _998 = { gnd,
                    _997 };
    assign _999 = _998 + _966;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1002 <= _1957;
        else
            _1002 <= _999;
    end
    assign _1006 = _551 ? _1005 : _1002;
    assign _1007 = _1006 < _657;
    assign _1008 = ~ _1007;
    assign _980 = { _978,
                    gnd };
    assign _978 = _620[22:8];
    assign _979 = { gnd,
                    _978 };
    assign _977 = _620[38:38];
    assign _981 = _977 ? _980 : _979;
    assign _983 = _981 == _2012;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _973 <= _1957;
        else
            _973 <= _970;
    end
    assign _966 = { _1868,
                    _965 };
    assign _683 = { _681,
                    gnd };
    assign _680 = _673[78:64];
    assign _679 = x_v6[78:64];
    assign _677 = f_beat == _5951;
    assign _678 = _665 & _677;
    assign _681 = _678 ? _680 : _679;
    assign _682 = { gnd,
                    _681 };
    assign _674 = _673[94:94];
    assign _669 = x_v6[94:94];
    assign _667 = f_beat == _5951;
    assign _668 = _665 & _667;
    assign _675 = _668 ? _674 : _669;
    assign _684 = _675 ? _683 : _682;
    assign _685 = { gnd,
                    _684 };
    assign _967 = _685 + _966;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _970 <= _1957;
        else
            _970 <= _967;
    end
    assign _974 = _551 ? _973 : _970;
    assign _657 = { gnd,
                    _653 };
    assign _975 = _657 < _974;
    assign _976 = ~ _975;
    assign _984 = _976 | _983;
    assign _1009 = _984 & _1008;
    assign _652 = _620[56:55];
    always @* begin
        case (_652)
        0:
            _653 = f_clk0;
        1:
            _653 = x_v9;
        2:
            _653 = x_v8;
        default:
            _653 = x_v8;
        endcase
    end
    assign _655 = _653 == _1848;
    assign _1020 = _655 ? _1019 : _1009;
    assign _646 = f_changed_all & f_chgmask0;
    assign _648 = _646 == _2157;
    assign _649 = ~ _648;
    assign _634 = f_chgmask0 == _2157;
    assign _650 = _634 | _649;
    assign _627 = _620[46:39];
    assign _625 = _620[54:47];
    assign _626 = f_pins_s ^ _625;
    assign _628 = _626 & _627;
    assign _630 = _628 == _2157;
    assign _10566 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10567 <= _10566;
        else
            _10567 <= x_o3;
    end
    assign _10563 = _10557 ? _673 : x_v3;
    assign _10560 = _10557 ? _673 : x_v3;
    assign _10561 = f_late ? _10560 : x_v3;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10549 <= _11122;
        else
            _10549 <= x_o1;
    end
    assign _10537 = f_policy == _3817;
    assign _10539 = _10537 ? _11122 : _10535;
    assign _10535 = f_beat + _5951;
    assign _10540 = f_entry_now ? _10539 : _10535;
    assign _10531 = _6775 ? _11122 : _10525;
    assign _10526 = f_policy == _2149;
    assign _10528 = _10526 ? _11122 : _10525;
    assign _10524 = f_beat + _5951;
    assign _10525 = f_late ? _10524 : f_beat;
    assign _3566 = f_changed_all & f_watch;
    assign _3568 = _3566 == _2157;
    assign _3569 = ~ _3568;
    assign _3564 = ~ _2044;
    assign _3562 = ~ f_late;
    assign _3563 = f_in_eval & _3562;
    assign _3565 = _3563 & _3564;
    assign f_unexp_now = _3565 & _3569;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6763 <= _1853;
        else
            _6763 <= x_o17;
    end
    assign _6752 = ~ f_amb_now;
    assign _6753 = _3561 & _6752;
    assign _6755 = _6753 ? _4732 : _6751;
    assign _6756 = _2044 ? _6751 : _6755;
    assign _6751 = f_act_en ? _1853 : x_v17;
    assign _6749 = x_v0 == _2149;
    assign _6757 = _6749 ? _6756 : _6751;
    assign _196 = _6757;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o17 <= _1853;
        else
            x_o17 <= _196;
    end
    assign _6764 = _551 ? _6763 : x_o17;
    assign x_v17 = _6764;
    assign _3560 = ~ x_v17;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10512 <= _2012;
        else
            _10512 <= ck0_reg;
    end
    assign _10503 = { _2164,
                      _7741 };
    assign _10499 = f_pre_fix & f_tick;
    assign _10498 = 15'b000000000000000;
    assign _10500 = { _10498,
                      _10499 };
    assign _10495 = 16'b0000000000000001;
    assign _10496 = f_clk0 + _10495;
    assign _10492 = f_clk0 == _1848;
    assign _10493 = ~ _10492;
    assign _10494 = f_tick & _10493;
    assign _10497 = _10494 ? _10496 : f_clk0;
    assign _10489 = f_ent_rst[0:0];
    assign _10490 = f_pre_fix & _10489;
    assign _10501 = _10490 ? _10500 : _10497;
    assign _7721 = f_rec[18:16];
    assign _7719 = _1298[84:82];
    assign _7718 = _1286[84:82];
    assign _7717 = _1277[84:82];
    assign _7716 = _620[84:82];
    assign _1759 = _1758 == x_v2;
    assign _1760 = ~ _1759;
    assign _1757 = f_chgmask2 == _2157;
    assign _1761 = _1757 | _1760;
    assign _1752 = ~ f_chgmask2;
    assign _1751 = f_changed & f_watch;
    assign _1753 = _1751 & _1752;
    assign _1755 = _1753 == _2157;
    assign _1762 = _1755 & _1761;
    assign _1750 = ~ f_late;
    assign _1763 = _1750 | _1762;
    assign _1745 = f_chgmask2 & f_multi_eff;
    assign _1747 = _1745 == _2157;
    assign _1738 = _1684 == _1848;
    assign _1734 = _1684 == _2012;
    assign _1735 = _1734 & _1716;
    assign _1732 = _1571 == _1673;
    assign _1736 = _1732 | _1735;
    assign _1739 = _1570 ? _1738 : _1736;
    assign _1731 = _1249 == _1861;
    assign _1740 = _1731 | _1739;
    assign _1728 = _1684 == _1848;
    assign _1724 = _1684 == _2012;
    assign _1725 = _1724 & _1716;
    assign _1722 = _1571 == _1673;
    assign _1726 = _1722 | _1725;
    assign _1729 = _1570 ? _1728 : _1726;
    assign _1720 = _1648 == _1848;
    assign _1715 = { _2164,
                     f_adjage2 };
    assign _1716 = _1568 < _1715;
    assign _1706 = _1648 == _2012;
    assign _1717 = _1706 & _1716;
    assign _1704 = _1571 == _1641;
    assign _1718 = _1704 | _1717;
    assign _1721 = _1570 ? _1720 : _1718;
    assign _1703 = f_slot ? _1214 : _1213;
    always @* begin
        case (_1703)
        0:
            _1741 = vdd;
        1:
            _1741 = _1721;
        2:
            _1741 = _1729;
        default:
            _1741 = _1740;
        endcase
    end
    assign _1701 = _1684 == _1848;
    assign _1699 = ~ _1206;
    assign _1702 = _1699 | _1701;
    assign _1742 = _1702 | _1741;
    assign _1692 = _1286[61:61];
    assign _1691 = _1689 == _1861;
    assign _1693 = _1691 & _1692;
    assign _1694 = _1693 & f_tx_last;
    assign _1695 = ~ _1694;
    assign _1689 = _1286[60:57];
    always @* begin
        case (_1689)
        0:
            _1696 = _1695;
        1:
            _1696 = _1030;
        2:
            _1696 = _1031;
        3:
            _1696 = _1032;
        4:
            _1696 = _1047;
        5:
            _1696 = _1054;
        6:
            _1696 = f_flag6;
        7:
            _1696 = f_match_a;
        8:
            _1696 = _1113;
        9:
            _1696 = _1121;
        10:
            _1696 = _1129;
        11:
            _1696 = _1137;
        12:
            _1696 = _1147;
        13:
            _1696 = f_flag13;
        14:
            _1696 = _1185;
        default:
            _1696 = f_flag15;
        endcase
    end
    assign _1697 = _1696 ^ _1692;
    assign _1681 = { _1677,
                     gnd };
    assign _1680 = { gnd,
                     _1677 };
    assign _1682 = _1644 ? _1681 : _1680;
    assign _1677 = _1286[37:23];
    assign _1679 = _1677 == _1964;
    assign _1684 = _1679 ? _1848 : _1682;
    assign _1686 = _1684 == _1848;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1672 <= _1957;
        else
            _1672 <= _1669;
    end
    assign _1661 = { _1657,
                     gnd };
    assign _1660 = { gnd,
                     _1657 };
    assign _1662 = _1577 ? _1661 : _1660;
    assign _1656 = _673[93:79];
    assign _1655 = x_v4[93:79];
    assign _1653 = f_beat == _6103;
    assign _1654 = _665 & _1653;
    assign _1657 = _1654 ? _1656 : _1655;
    assign _1659 = _1657 == _1964;
    assign _1664 = _1659 ? _1848 : _1662;
    assign _1665 = { gnd,
                     _1664 };
    assign _1666 = _1665 + _1633;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1669 <= _1957;
        else
            _1669 <= _1666;
    end
    assign _1673 = _551 ? _1672 : _1669;
    assign _1674 = _1673 < _1571;
    assign _1675 = ~ _1674;
    assign _1647 = { _1645,
                     gnd };
    assign _1645 = _1286[22:8];
    assign _1646 = { gnd,
                     _1645 };
    assign _1644 = _1286[38:38];
    assign _1648 = _1644 ? _1647 : _1646;
    assign _1650 = _1648 == _2012;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1640 <= _1957;
        else
            _1640 <= _1637;
    end
    assign _1633 = { _1868,
                     _1632 };
    assign _1585 = { _1583,
                     gnd };
    assign _1582 = _673[78:64];
    assign _1581 = x_v4[78:64];
    assign _1579 = f_beat == _6103;
    assign _1580 = _665 & _1579;
    assign _1583 = _1580 ? _1582 : _1581;
    assign _1584 = { gnd,
                     _1583 };
    assign _1576 = _673[94:94];
    assign _1575 = x_v4[94:94];
    assign _1573 = f_beat == _6103;
    assign _1574 = _665 & _1573;
    assign _1577 = _1574 ? _1576 : _1575;
    assign _1586 = _1577 ? _1585 : _1584;
    assign _1587 = { gnd,
                     _1586 };
    assign _1634 = _1587 + _1633;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1637 <= _1957;
        else
            _1637 <= _1634;
    end
    assign _1641 = _551 ? _1640 : _1637;
    assign _1571 = { gnd,
                     _1568 };
    assign _1642 = _1571 < _1641;
    assign _1643 = ~ _1642;
    assign _1651 = _1643 | _1650;
    assign _1676 = _1651 & _1675;
    assign _1567 = _1286[56:55];
    always @* begin
        case (_1567)
        0:
            _1568 = f_clk0;
        1:
            _1568 = x_v9;
        2:
            _1568 = x_v8;
        default:
            _1568 = x_v8;
        endcase
    end
    assign _1570 = _1568 == _1848;
    assign _1687 = _1570 ? _1686 : _1676;
    assign _1561 = f_changed_all & f_chgmask2;
    assign _1563 = _1561 == _2157;
    assign _1564 = ~ _1563;
    assign _1560 = f_chgmask2 == _2157;
    assign _1565 = _1560 | _1564;
    assign _1554 = _1286[46:39];
    assign _1552 = _1286[54:47];
    assign _1553 = f_pins_s ^ _1552;
    assign _1555 = _1553 & _1554;
    assign _1557 = _1555 == _2157;
    assign _1558 = f_valid2 & _1557;
    assign _1566 = _1558 & _1565;
    assign _1688 = _1566 & _1687;
    assign _1698 = _1688 & _1697;
    assign _1743 = _1698 & _1742;
    assign _1744 = f_in_eval & _1743;
    assign _1748 = _1744 & _1747;
    assign _1749 = _1748 & _1322;
    assign f_fire2 = _1749 & _1763;
    assign _1767 = f_fire2 ? _2149 : _3817;
    assign _1546 = _1545 == x_v2;
    assign _1547 = ~ _1546;
    assign _1544 = f_chgmask1 == _2157;
    assign _1548 = _1544 | _1547;
    assign _1539 = ~ f_chgmask1;
    assign _1538 = f_changed & f_watch;
    assign _1540 = _1538 & _1539;
    assign _1542 = _1540 == _2157;
    assign _1549 = _1542 & _1548;
    assign _1537 = ~ f_late;
    assign _1550 = _1537 | _1549;
    assign _1321 = _1310 == _2157;
    assign _1318 = f_policy == _2148;
    assign _1304 = ~ f_late;
    assign _1301 = _1299 == _3598;
    assign _1302 = ~ _1301;
    assign _1303 = _1302 & _660;
    assign f_valid3 = _1303 & _1304;
    assign _1308 = f_valid3 ? f_chgmask3 : _2157;
    assign _1292 = ~ f_late;
    assign _1289 = _1287 == _3598;
    assign _1290 = ~ _1289;
    assign _1291 = _1290 & _660;
    assign f_valid2 = _1291 & _1292;
    assign _1296 = f_valid2 ? f_chgmask2 : _2157;
    assign _1284 = f_valid1 ? f_chgmask1 : _2157;
    assign _1275 = f_valid0 ? f_chgmask0 : _2157;
    assign _1276 = f_watch | _1275;
    assign _1285 = _1276 | _1284;
    assign _1297 = _1285 | _1296;
    assign f_relevant = _1297 | _1308;
    assign _1310 = f_multi_eff & f_relevant;
    assign _1312 = _1310 == _2157;
    assign _1313 = ~ _1312;
    assign _1271 = ~ f_late;
    assign _1272 = f_in_eval & _1271;
    assign f_amb_now = _1272 & _1313;
    assign _1315 = ~ f_amb_now;
    assign _1319 = _1315 | _1318;
    assign _1322 = f_late ? _1321 : _1319;
    assign _1265 = f_changed & f_chg_now;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6788 <= _2157;
        else
            _6788 <= x_o38;
    end
    assign _6777 = _6775 ? _2157 : _6772;
    assign _6772 = f_late ? _6769 : _2157;
    assign _6778 = _2044 ? _6777 : _6772;
    assign _6768 = f_changed & f_chg_now;
    assign _6769 = x_v38 | _6768;
    assign _6767 = x_v0 == _3817;
    assign _6770 = _6767 ? _6769 : x_v38;
    assign _6766 = x_v0 == _2149;
    assign _6779 = _6766 ? _6778 : _6770;
    assign _6765 = x_v0 == _2148;
    assign _6780 = _6765 ? _6769 : _6779;
    assign _6782 = f_start_ok ? _2157 : _6780;
    assign _198 = _6782;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o38 <= _2157;
        else
            x_o38 <= _198;
    end
    assign _6789 = _551 ? _6788 : x_o38;
    assign x_v38 = _6789;
    assign f_multi_eff = x_v38 | _1265;
    assign _1532 = f_chgmask1 & f_multi_eff;
    assign _1534 = _1532 == _2157;
    assign _1525 = _1471 == _1848;
    assign _1521 = _1471 == _2012;
    assign _1522 = _1521 & _1503;
    assign _1519 = _1358 == _1460;
    assign _1523 = _1519 | _1522;
    assign _1526 = _1357 ? _1525 : _1523;
    assign _1247 = _1244[7:4];
    assign _1246 = _1244[15:12];
    assign _1248 = _1246 ^ _1247;
    assign _1242 = 16'b1010110011100001;
    assign _6794 = _1244[10:10];
    assign _6793 = _1244[12:12];
    assign _6795 = _6793 ^ _6794;
    assign _6792 = _1244[13:13];
    assign _6796 = _6792 ^ _6795;
    assign _6791 = _1244[15:15];
    assign _6797 = _6791 ^ _6796;
    assign _6790 = _1244[14:0];
    assign _6798 = { _6790,
                     _6797 };
    assign _200 = _6798;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1244 <= _1242;
        else
            _1244 <= _200;
    end
    assign _1245 = _1244[3:0];
    assign _1249 = f_slot ? _1248 : _1245;
    assign _1518 = _1249 == _1861;
    assign _1527 = _1518 | _1526;
    assign _1515 = _1471 == _1848;
    assign _1511 = _1471 == _2012;
    assign _1512 = _1511 & _1503;
    assign _1509 = _1358 == _1460;
    assign _1513 = _1509 | _1512;
    assign _1516 = _1357 ? _1515 : _1513;
    assign _1507 = _1435 == _1848;
    assign _1502 = { _2164,
                     f_adjage1 };
    assign _1503 = _1355 < _1502;
    assign _1493 = _1435 == _2012;
    assign _1504 = _1493 & _1503;
    assign _1491 = _1358 == _1428;
    assign _1505 = _1491 | _1504;
    assign _1508 = _1357 ? _1507 : _1505;
    assign _1214 = _550[3:2];
    assign _6801 = _2132[7:6];
    assign _6800 = _5762 == _3693;
    assign _6802 = _6800 ? _6801 : _1213;
    assign _6803 = _5760 ? _6802 : _1213;
    assign _201 = _6803;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1213 <= _3799;
        else
            _1213 <= _201;
    end
    assign _1490 = f_slot ? _1214 : _1213;
    always @* begin
        case (_1490)
        0:
            _1528 = vdd;
        1:
            _1528 = _1508;
        2:
            _1528 = _1516;
        default:
            _1528 = _1527;
        endcase
    end
    assign _1488 = _1471 == _1848;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6806 <= _3799;
        else
            if (f_slot)
                _6806 <= _203;
    end
    assign _202 = _6806;
    assign _6813 = ~ f_slot;
    assign _6808 = _550[1:0];
    assign _6807 = _2048[1:0];
    assign _6809 = f_slot ? _6808 : _6807;
    assign _6810 = f_start_ok ? _6809 : _205;
    assign _203 = _6810;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6814 <= _3799;
        else
            if (_6813)
                _6814 <= _203;
    end
    assign _204 = _6814;
    assign _6815 = f_slot ? _202 : _204;
    assign _205 = _6815;
    assign _1206 = _205 == _2149;
    assign _1486 = ~ _1206;
    assign _1489 = _1486 | _1488;
    assign _1529 = _1489 | _1528;
    assign _6817 = 6'b111101;
    assign _6816 = _2215[5:0];
    assign _6818 = _6816 == _6817;
    assign _6819 = _4674 & _6818;
    assign _6820 = _6819 ? _2132 : _1196;
    assign _206 = _6820;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1196 <= _2157;
        else
            _1196 <= _206;
    end
    assign _1197 = f_rx_sr ^ _1196;
    assign _1198 = _1197 & _1099;
    assign _1200 = _1198 == _2157;
    assign _1189 = _1037[3:3];
    assign _1190 = _1189 ^ f_slot;
    assign _1191 = _551 & _1190;
    assign _1192 = ~ _1191;
    assign _6824 = _5991 ? _4732 : _6822;
    assign _6822 = _4412 ? _4732 : _1188;
    assign _6825 = _3089 ? _6824 : _6822;
    assign _6827 = _3156 ? _1853 : _6825;
    assign _6829 = _4430 ? _1853 : _6827;
    assign _207 = _6829;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1188 <= _1853;
        else
            _1188 <= _207;
    end
    assign _1193 = _1188 & _1192;
    assign f_flag15 = _1088 ? _1200 : _1193;
    assign _7255 = _6854[7:0];
    assign _7256 = _7255 == _7046;
    assign _7213 = _6854[7:0];
    assign _7214 = _7213 + _7046;
    assign _7215 = { _2157,
                     _7214 };
    assign _7209 = 16'b1010000000000001;
    assign _7207 = _7201[15:1];
    assign _7208 = { _1853,
                     _7207 };
    assign _7210 = _7208 ^ _7209;
    assign _7204 = _7201[15:1];
    assign _7205 = { _1853,
                     _7204 };
    assign _7197 = _7191[15:1];
    assign _7198 = { _1853,
                     _7197 };
    assign _7200 = _7198 ^ _7209;
    assign _7194 = _7191[15:1];
    assign _7195 = { _1853,
                     _7194 };
    assign _7187 = _7181[15:1];
    assign _7188 = { _1853,
                     _7187 };
    assign _7190 = _7188 ^ _7209;
    assign _7184 = _7181[15:1];
    assign _7185 = { _1853,
                     _7184 };
    assign _7177 = _7171[15:1];
    assign _7178 = { _1853,
                     _7177 };
    assign _7180 = _7178 ^ _7209;
    assign _7174 = _7171[15:1];
    assign _7175 = { _1853,
                     _7174 };
    assign _7167 = _7161[15:1];
    assign _7168 = { _1853,
                     _7167 };
    assign _7170 = _7168 ^ _7209;
    assign _7164 = _7161[15:1];
    assign _7165 = { _1853,
                     _7164 };
    assign _7157 = _7151[15:1];
    assign _7158 = { _1853,
                     _7157 };
    assign _7160 = _7158 ^ _7209;
    assign _7154 = _7151[15:1];
    assign _7155 = { _1853,
                     _7154 };
    assign _7147 = _7141[15:1];
    assign _7148 = { _1853,
                     _7147 };
    assign _7150 = _7148 ^ _7209;
    assign _7144 = _7141[15:1];
    assign _7145 = { _1853,
                     _7144 };
    assign _7137 = _7131[15:1];
    assign _7138 = { _1853,
                     _7137 };
    assign _7140 = _7138 ^ _7209;
    assign _7134 = _7131[15:1];
    assign _7135 = { _1853,
                     _7134 };
    assign _7130 = { _2157,
                     _7046 };
    assign _7131 = _6854 ^ _7130;
    assign _7132 = _7131[0:0];
    assign _7141 = _7132 ? _7140 : _7135;
    assign _7142 = _7141[0:0];
    assign _7151 = _7142 ? _7150 : _7145;
    assign _7152 = _7151[0:0];
    assign _7161 = _7152 ? _7160 : _7155;
    assign _7162 = _7161[0:0];
    assign _7171 = _7162 ? _7170 : _7165;
    assign _7172 = _7171[0:0];
    assign _7181 = _7172 ? _7180 : _7175;
    assign _7182 = _7181[0:0];
    assign _7191 = _7182 ? _7190 : _7185;
    assign _7192 = _7191[0:0];
    assign _7201 = _7192 ? _7200 : _7195;
    assign _7202 = _7201[0:0];
    assign _7211 = _7202 ? _7210 : _7205;
    assign _7125 = 8'b00000111;
    assign _7122 = _7117[6:0];
    assign _7124 = { _7122,
                     _1853 };
    assign _7126 = _7124 ^ _7125;
    assign _7119 = _7117[6:0];
    assign _7121 = { _7119,
                     _1853 };
    assign _7112 = _7107[6:0];
    assign _7114 = { _7112,
                     _1853 };
    assign _7116 = _7114 ^ _7125;
    assign _7109 = _7107[6:0];
    assign _7111 = { _7109,
                     _1853 };
    assign _7102 = _7097[6:0];
    assign _7104 = { _7102,
                     _1853 };
    assign _7106 = _7104 ^ _7125;
    assign _7099 = _7097[6:0];
    assign _7101 = { _7099,
                     _1853 };
    assign _7092 = _7087[6:0];
    assign _7094 = { _7092,
                     _1853 };
    assign _7096 = _7094 ^ _7125;
    assign _7089 = _7087[6:0];
    assign _7091 = { _7089,
                     _1853 };
    assign _7082 = _7077[6:0];
    assign _7084 = { _7082,
                     _1853 };
    assign _7086 = _7084 ^ _7125;
    assign _7079 = _7077[6:0];
    assign _7081 = { _7079,
                     _1853 };
    assign _7072 = _7067[6:0];
    assign _7074 = { _7072,
                     _1853 };
    assign _7076 = _7074 ^ _7125;
    assign _7069 = _7067[6:0];
    assign _7071 = { _7069,
                     _1853 };
    assign _7062 = _7057[6:0];
    assign _7064 = { _7062,
                     _1853 };
    assign _7066 = _7064 ^ _7125;
    assign _7059 = _7057[6:0];
    assign _7061 = { _7059,
                     _1853 };
    assign _7052 = _7047[6:0];
    assign _7054 = { _7052,
                     _1853 };
    assign _7056 = _7054 ^ _7125;
    assign _7049 = _7047[6:0];
    assign _7051 = { _7049,
                     _1853 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7045 <= _2157;
        else
            _7045 <= _7042;
    end
    assign _6857 = _1164[2:2];
    assign _7046 = _6857 ? _7045 : f_eng_d;
    assign _6856 = _6854[7:0];
    assign _7047 = _6856 ^ _7046;
    assign _7048 = _7047[7:7];
    assign _7057 = _7048 ? _7056 : _7051;
    assign _7058 = _7057[7:7];
    assign _7067 = _7058 ? _7066 : _7061;
    assign _7068 = _7067[7:7];
    assign _7077 = _7068 ? _7076 : _7071;
    assign _7078 = _7077[7:7];
    assign _7087 = _7078 ? _7086 : _7081;
    assign _7088 = _7087[7:7];
    assign _7097 = _7088 ? _7096 : _7091;
    assign _7098 = _7097[7:7];
    assign _7107 = _7098 ? _7106 : _7101;
    assign _7108 = _7107[7:7];
    assign _7117 = _7108 ? _7116 : _7111;
    assign _7118 = _7117[7:7];
    assign _7127 = _7118 ? _7126 : _7121;
    assign _7128 = { _2157,
                     _7127 };
    assign _6850 = _6831 == _2149;
    assign _6853 = _6850 ? _1848 : _2012;
    assign _7219 = _6831 == _3799;
    assign _7221 = _7219 ? _2012 : _6853;
    assign _7217 = _6845 ? _7216 : _5591;
    assign _7222 = _6834 ? _7221 : _7217;
    assign _208 = _7222;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5591 <= _2012;
        else
            _5591 <= _208;
    end
    assign _7246 = _6845 ? _1853 : _6848;
    assign _7242 = f_w_rx_pin[2:2];
    assign _7240 = f_w_rx_op == _3799;
    assign _7238 = _1183 & _2044;
    assign _7241 = _7238 & _7240;
    assign _7243 = _7241 & _7242;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7235 <= _1853;
        else
            _7235 <= _1183;
    end
    assign _7232 = _337 & _7231;
    assign _7236 = _7232 & _7235;
    assign _7227 = _7226 & _1183;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7230 <= _1853;
        else
            _7230 <= _7227;
    end
    assign _7237 = _7230 | _7236;
    assign _7244 = _7237 | _7243;
    assign _7248 = _7244 ? _4732 : _7246;
    assign _7250 = _6834 ? _1853 : _7248;
    assign _209 = _7250;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6848 <= _1853;
        else
            _6848 <= _209;
    end
    assign _6854 = _6848 ? _6853 : _5591;
    always @* begin
        case (_6831)
        0:
            _7216 = _6854;
        1:
            _7216 = _7128;
        2:
            _7216 = _7211;
        default:
            _7216 = _7215;
        endcase
    end
    assign _7254 = _7216 == _2012;
    assign _7252 = _6831 == _3817;
    assign _7257 = _7252 ? _7256 : _7254;
    assign _6840 = f_act_en & _5807;
    assign _6841 = _6840 & _1183;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6844 <= _1853;
        else
            _6844 <= _6841;
    end
    assign _6836 = _5714 & _1183;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6839 <= _1853;
        else
            _6839 <= _6836;
    end
    assign _6835 = _1164[2:2];
    assign _6845 = _6835 ? _6844 : _6839;
    assign _7258 = _6845 ? _7257 : _1179;
    assign _6831 = _1164[1:0];
    assign _6833 = _6831 == _3799;
    assign _1180 = _1037[5:5];
    assign _1181 = _1180 ^ f_slot;
    assign _1182 = _551 & _1181;
    assign _1183 = ~ _1182;
    assign _6830 = f_start_ok & _1183;
    assign _6834 = _6830 | _6833;
    assign _7260 = _6834 ? _1853 : _7258;
    assign _210 = _7260;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1179 <= _1853;
        else
            _1179 <= _210;
    end
    assign _1184 = _1179 & _1183;
    assign _1172 = _1037[3:3];
    assign _1173 = _1172 ^ f_slot;
    assign _1174 = _551 & _1173;
    assign _1175 = ~ _1174;
    assign _7289 = _7287 ? _4732 : _1171;
    assign _7290 = _3103 ? _7289 : _1171;
    assign _7291 = _5991 ? _1171 : _7290;
    assign _7292 = _3089 ? _7291 : _1171;
    assign _7294 = _3156 ? _1853 : _7292;
    assign _7296 = _4430 ? _1853 : _7294;
    assign _211 = _7296;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1171 <= _1853;
        else
            _1171 <= _211;
    end
    assign _1176 = _1171 & _1175;
    assign _7300 = _2132[2:0];
    assign _7297 = _2215[3:0];
    assign _7299 = _7297 == _3771;
    assign _7301 = _7299 ? _7300 : _1164;
    assign _7302 = _5901 ? _7301 : _1164;
    assign _212 = _7302;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1164 <= _11122;
        else
            _1164 <= _212;
    end
    assign _1165 = _1164[1:0];
    assign _1167 = _1165 == _3799;
    assign _1168 = ~ _1167;
    assign _1185 = _1168 ? _1184 : _1176;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7311 <= _2157;
        else
            _7311 <= x_o13;
    end
    assign _7303 = _5714 ? _6912 : f_prev_rx;
    assign _7305 = f_start_ok ? _2157 : _7303;
    assign _213 = _7305;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o13 <= _2157;
        else
            x_o13 <= _213;
    end
    assign _7312 = _551 ? _7311 : x_o13;
    assign f_prev_rx = _7312;
    assign _1156 = ~ f_prev_rx;
    assign _1157 = f_rx_sr ^ _1156;
    assign _1158 = _1157 & _1099;
    assign _1160 = _1158 == _2157;
    assign _1151 = _1037[3:3];
    assign _1152 = _1151 ^ f_slot;
    assign _1153 = _551 & _1152;
    assign _1154 = ~ _1153;
    assign _7358 = 32'b11000111000001001101110101111011;
    assign _7359 = g_crc_0 == _7358;
    assign _7353 = g_crc_0[31:16];
    assign _7354 = _7353 ^ _7275;
    assign _7355 = _7354 & _7283;
    assign _7357 = _7355 == _2012;
    assign _7360 = _3157 ? _7359 : _7357;
    assign _7328 = _5982 == _7327;
    assign _7329 = ~ _7328;
    assign _7331 = _7321 ? _7330 : g_crc_bad;
    assign _7332 = _3103 ? _7331 : g_crc_bad;
    assign _7333 = _5991 ? g_crc_bad : _7332;
    assign _7334 = _3089 ? _7333 : g_crc_bad;
    assign _7336 = _3156 ? _1853 : _7334;
    assign _215 = _7336;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_crc_bad <= _1853;
        else
            g_crc_bad <= _215;
    end
    assign _7330 = g_crc_bad | _7329;
    assign _7347 = ~ _7330;
    assign _7345 = 6'b000001;
    assign _7346 = g_left_0 == _7345;
    assign _7348 = _7346 ? _7347 : _1150;
    assign _7349 = _7321 ? _7348 : _1150;
    assign _7350 = _3103 ? _7349 : _1150;
    assign _7351 = _5991 ? _1150 : _7350;
    assign _7352 = _3089 ? _7351 : _1150;
    assign _7340 = ~ _4430;
    assign _7338 = ~ _3156;
    assign _7337 = g_rx_push & _7261;
    assign _7339 = _7337 & _7338;
    assign _7341 = _7339 & _7340;
    assign _216 = _7341;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_resid_chk <= _1853;
        else
            g_resid_chk <= _216;
    end
    assign _7361 = g_resid_chk ? _7360 : _7352;
    assign _7363 = _3156 ? _1853 : _7361;
    assign _7365 = _4430 ? _1853 : _7363;
    assign _217 = _7365;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1150 <= _1853;
        else
            _1150 <= _217;
    end
    assign _1155 = _1150 & _1154;
    assign f_flag13 = _1088 ? _1160 : _1155;
    assign _1143 = _1037[3:3];
    assign _1144 = _1143 ^ f_slot;
    assign _1145 = _551 & _1144;
    assign _1146 = ~ _1145;
    assign _1147 = _1142 & _1146;
    assign _1133 = _1037[2:2];
    assign _1134 = _1133 ^ f_slot;
    assign _1135 = _551 & _1134;
    assign _1136 = ~ _1135;
    assign _7369 = _5950 ? _4732 : _7367;
    assign _7367 = _4466 ? _4732 : _1132;
    assign _7370 = _2732 ? _7369 : _7367;
    assign _7372 = _2799 ? _1853 : _7370;
    assign _7374 = _4484 ? _1853 : _7372;
    assign _218 = _7374;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1132 <= _1853;
        else
            _1132 <= _218;
    end
    assign _1137 = _1132 & _1136;
    assign _1125 = _1037[2:2];
    assign _1126 = _1125 ^ f_slot;
    assign _1127 = _551 & _1126;
    assign _1128 = ~ _1127;
    assign _7403 = _7401 ? _4732 : _1124;
    assign _7404 = _2746 ? _7403 : _1124;
    assign _7405 = _5950 ? _1124 : _7404;
    assign _7406 = _2732 ? _7405 : _1124;
    assign _7408 = _2799 ? _1853 : _7406;
    assign _7410 = _4484 ? _1853 : _7408;
    assign _219 = _7410;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1124 <= _1853;
        else
            _1124 <= _219;
    end
    assign _1129 = _1124 & _1128;
    assign _1117 = _1037[2:2];
    assign _1118 = _1117 ^ f_slot;
    assign _1119 = _551 & _1118;
    assign _1120 = ~ _1119;
    assign _7457 = g_crc == _7358;
    assign _7451 = g_crc[31:16];
    assign _7452 = _7451 ^ _7389;
    assign _7453 = _7452 & _7397;
    assign _7455 = _7453 == _2012;
    assign _7458 = _2800 ? _7457 : _7455;
    assign _7426 = _5941 == _7425;
    assign _7427 = ~ _7426;
    assign _7429 = _7419 ? _7428 : g_crc_bad_0;
    assign _7430 = _2746 ? _7429 : g_crc_bad_0;
    assign _7431 = _5950 ? g_crc_bad_0 : _7430;
    assign _7432 = _2732 ? _7431 : g_crc_bad_0;
    assign _7434 = _2799 ? _1853 : _7432;
    assign _220 = _7434;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_crc_bad_0 <= _1853;
        else
            g_crc_bad_0 <= _220;
    end
    assign _7428 = g_crc_bad_0 | _7427;
    assign _7445 = ~ _7428;
    assign _7444 = g_left == _7345;
    assign _7446 = _7444 ? _7445 : _1116;
    assign _7447 = _7419 ? _7446 : _1116;
    assign _7448 = _2746 ? _7447 : _1116;
    assign _7449 = _5950 ? _1116 : _7448;
    assign _7450 = _2732 ? _7449 : _1116;
    assign _7438 = ~ _4484;
    assign _7436 = ~ _2799;
    assign _7435 = g_rx_push_0 & _7375;
    assign _7437 = _7435 & _7436;
    assign _7439 = _7437 & _7438;
    assign _221 = _7439;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_resid_chk_0 <= _1853;
        else
            g_resid_chk_0 <= _221;
    end
    assign _7459 = g_resid_chk_0 ? _7458 : _7450;
    assign _7461 = _2799 ? _1853 : _7459;
    assign _7463 = _4484 ? _1853 : _7461;
    assign _222 = _7463;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1116 <= _1853;
        else
            _1116 <= _222;
    end
    assign _1121 = _1116 & _1120;
    assign _1109 = _1037[2:2];
    assign _1110 = _1109 ^ f_slot;
    assign _1111 = _551 & _1110;
    assign _1112 = ~ _1111;
    assign _1113 = _1108 & _1112;
    assign _7465 = 6'b111111;
    assign _7464 = _2215[5:0];
    assign _7466 = _7464 == _7465;
    assign _7467 = _4674 & _7466;
    assign _7468 = _7467 ? _2132 : _1099;
    assign _223 = _7468;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1099 <= _2155;
        else
            _1099 <= _223;
    end
    assign _1096 = 8'b11111110;
    assign _1100 = _1088 ? _1099 : _1096;
    assign _7470 = _5762 == _3711;
    assign _7471 = _7470 ? _2132 : _1091;
    assign _7472 = _5760 ? _7471 : _1091;
    assign _224 = _7472;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1091 <= _2157;
        else
            _1091 <= _224;
    end
    assign _1092 = _1091[6:0];
    assign _1093 = { _1092,
                     gnd };
    assign _1088 = _599[7:7];
    assign _1094 = _1088 ? _1091 : _1093;
    assign _1095 = f_rx_sr ^ _1094;
    assign _1101 = _1095 & _1100;
    assign f_match_a = _1101 == _2157;
    assign _1084 = x_v20[7:7];
    assign _1082 = x_v20[6:6];
    assign _1080 = x_v20[5:5];
    assign _1078 = x_v20[4:4];
    assign _1076 = x_v20[3:3];
    assign _1074 = x_v20[2:2];
    assign _1072 = x_v20[1:1];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7575 <= _2157;
        else
            _7575 <= x_o20;
    end
    assign _7489 = f_w_rx_op == _2149;
    assign _7487 = f_w_rx_op == _2148;
    assign _7490 = _7487 | _7489;
    assign _7491 = _2044 & _7490;
    assign _7567 = _7491 ? _7566 : _2157;
    assign _7569 = _7485 ? _2157 : _7567;
    assign _225 = _7569;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o20 <= _2157;
        else
            x_o20 <= _225;
    end
    assign _7576 = _551 ? _7575 : x_o20;
    assign x_v20 = _7576;
    assign _1071 = x_v20[0:0];
    assign _1073 = _1071 ^ _1072;
    assign _1075 = _1073 ^ _1074;
    assign _1077 = _1075 ^ _1076;
    assign _1079 = _1077 ^ _1078;
    assign _1081 = _1079 ^ _1080;
    assign _1083 = _1081 ^ _1082;
    assign _1085 = _1083 ^ _1084;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7584 <= _1853;
        else
            _7584 <= x_o19;
    end
    assign _7481 = ~ _3244;
    assign _7479 = f_w_rx_pin[1:1];
    assign _7478 = f_w_rx_op == _3817;
    assign _7480 = _7478 & _7479;
    assign _7482 = _7480 & _7481;
    assign _7475 = f_w_rx_pin[2:2];
    assign _7474 = f_w_rx_op == _3799;
    assign _7476 = _7474 & _7475;
    assign _7483 = _7476 | _7482;
    assign _7484 = _2044 & _7483;
    assign _7485 = f_start_ok | _7484;
    assign _7578 = _7485 ? _1853 : _1086;
    assign _227 = _7578;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o19 <= _1853;
        else
            x_o19 <= _227;
    end
    assign _7585 = _551 ? _7584 : x_o19;
    assign x_v19 = _7585;
    assign _1086 = x_v19 ^ _1085;
    assign _1069 = f_rx_sr[7:7];
    assign _1067 = f_rx_sr[6:6];
    assign _1065 = f_rx_sr[5:5];
    assign _1063 = f_rx_sr[4:4];
    assign _1061 = f_rx_sr[3:3];
    assign _1059 = f_rx_sr[2:2];
    assign _1057 = f_rx_sr[1:1];
    assign _1056 = f_rx_sr[0:0];
    assign _1058 = _1056 ^ _1057;
    assign _1060 = _1058 ^ _1059;
    assign _1062 = _1060 ^ _1061;
    assign _1064 = _1062 ^ _1063;
    assign _1066 = _1064 ^ _1065;
    assign _1068 = _1066 ^ _1067;
    assign _1070 = _1068 ^ _1069;
    assign _1055 = _599[3:3];
    assign f_flag6 = _1055 ? _1086 : _1070;
    assign _7627 = f_rx_used + _3603;
    assign _7625 = f_rx_used - _3603;
    assign _7628 = _3656 ? _7627 : _7625;
    assign _7621 = f_rx_rc - _3603;
    assign _7622 = _3675 ? _7621 : f_rx_rc;
    assign _7617 = ~ _338;
    assign _7611 = ~ f_eng_push;
    assign _7612 = _7594 & _7611;
    assign _7600 = _7594 & f_eng_push;
    assign _7599 = _7598 | _7594;
    assign _7601 = _5725 ? _7600 : _7599;
    assign _7590 = ~ _5725;
    assign _7595 = _7590 & _7594;
    assign _7602 = f_eng_wait ? _7601 : _7595;
    assign _7587 = ~ f_eng_push;
    assign _7586 = ~ f_eng_wait;
    assign _7588 = _7586 & _7587;
    assign _7589 = _338 | _7588;
    assign _7604 = _7589 ? _1853 : _7602;
    assign _229 = _7604;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7598 <= _1853;
        else
            _7598 <= _229;
    end
    assign _7613 = _7598 | _7612;
    assign _7610 = f_eng_wait & _5725;
    assign _7614 = _7610 & _7613;
    assign _7607 = ~ f_eng_push;
    assign _7608 = _7607 | _5725;
    assign _7225 = f_w_rx_pin[1:1];
    assign _7223 = ~ f_entry_now;
    assign _7224 = _5705 & _7223;
    assign _7226 = _7224 & _7225;
    assign _7591 = _7226 & _1053;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7594 <= _1853;
        else
            _7594 <= _7591;
    end
    assign _7605 = ~ f_eng_wait;
    assign _7606 = _7605 & _7594;
    assign _7609 = _7606 & _7608;
    assign _7615 = _7609 | _7614;
    assign _230 = _7615;
    assign _7618 = _230 & _7617;
    assign _7616 = ~ _7231;
    assign _7619 = _7616 | _7618;
    assign _7630 = _7619 ? _7629 : _7622;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7633 <= _11082;
        else
            _7633 <= _7630;
    end
    assign f_rx_rc = _7633;
    assign _3673 = f_rx_rc == _11082;
    assign _3674 = ~ _3673;
    assign _7635 = _2116 == _6099;
    assign _6367 = _2103 & _2108;
    assign _6368 = _6367 & _2113;
    assign _7636 = _6368 & _7635;
    assign _7639 = _7636 ? _4732 : _1853;
    assign _232 = _7639;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3671 <= _1853;
        else
            _3671 <= _232;
    end
    assign _3675 = _3671 & _3674;
    assign _3655 = ~ _338;
    assign _3653 = ~ _1049;
    assign _7646 = ~ _7645;
    assign _7642 = f_eng_wait | f_eng_push;
    assign _7640 = _5647 | _5662;
    assign _7641 = _5615 | _7640;
    assign _7643 = _7641 | _7642;
    assign _7647 = _7643 & _7646;
    assign f_rx_push = _7647;
    assign _3654 = f_rx_push & _3653;
    assign _3656 = _3654 & _3655;
    assign _7623 = _3656 ^ _3675;
    assign _7629 = _7623 ? _7628 : f_rx_used;
    assign _7648 = _338 ? _7622 : _7629;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7651 <= _11082;
        else
            _7651 <= _7648;
    end
    assign f_rx_used = _7651;
    assign _1049 = f_rx_used == _4688;
    assign _1054 = _1049 & _1053;
    assign _1032 = f_rx_sr[0:0];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7693 <= _2157;
        else
            _7693 <= x_o11;
    end
    assign _7681 = f_cmp_op[6:4];
    assign _7683 = _7681 == _4696;
    assign _7678 = _6222 == _5920;
    assign _7679 = ~ _7678;
    assign _7680 = f_cmp_run & _7679;
    assign _7684 = _7680 & _7683;
    assign _7685 = _7684 ? f_cmp_res : _7676;
    assign _7686 = f_cmp_run ? _7685 : _7676;
    assign _7672 = f_tx_sr[7:1];
    assign _7673 = { vdd,
                     _7672 };
    assign _7668 = f_tx_sr[7:4];
    assign _7669 = { _3771,
                     _7668 };
    assign _7665 = f_tx_sr[7:2];
    assign _7666 = { _3817,
                     _7665 };
    assign _7662 = f_tx_sr[7:1];
    assign _7663 = { vdd,
                     _7662 };
    assign _4369 = f_w_rx_pin[1:0];
    assign _4367 = f_w_rx_op == _3799;
    assign _4370 = _4367 ? _4369 : _3799;
    always @* begin
        case (_4370)
        0:
            _7671 = _7663;
        1:
            _7671 = _7666;
        2:
            _7671 = _7669;
        default:
            _7671 = _2155;
        endcase
    end
    assign _7674 = f_entry_now ? _7673 : _7671;
    assign _7660 = _7042[7:7];
    assign _7659 = _7042[6:6];
    assign _7658 = _7042[5:5];
    assign _7657 = _7042[4:4];
    assign _7656 = _7042[3:3];
    assign _7655 = _7042[2:2];
    assign _7654 = _7042[1:1];
    assign _7653 = _7042[0:0];
    assign _7661 = { _7653,
                     _7654,
                     _7655,
                     _7656,
                     _7657,
                     _7658,
                     _7659,
                     _7660 };
    assign _7036 = f_tb_ok & _3249;
    assign _7037 = ~ _7036;
    assign _7038 = { _7037,
                     _7037 };
    assign _7039 = { _7038,
                     _7038 };
    assign _7040 = { _7039,
                     _7039 };
    assign _7041 = f_tb_q | _7040;
    assign _7035 = _1047 ? _2155 : _7033;
    assign _7042 = f_tb_load ? _7041 : _7035;
    always @* begin
        case (f_a_tx_op)
        0:
            _7675 = f_tx_sr;
        1:
            _7675 = _7042;
        2:
            _7675 = _7661;
        default:
            _7675 = _7674;
        endcase
    end
    assign _7676 = f_act_en ? _7675 : f_tx_sr;
    assign _7652 = x_v0 == _3817;
    assign _7687 = _7652 ? _7686 : _7676;
    assign _235 = _7687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o11 <= _2157;
        else
            x_o11 <= _235;
    end
    assign _7694 = _551 ? _7693 : x_o11;
    assign f_tx_sr = _7694;
    assign _1031 = f_tx_sr[0:0];
    assign _1030 = x_v16 == _2157;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7714 <= _1853;
        else
            _7714 <= x_o18;
    end
    assign f_tx_head_mark = _7032[8:8];
    assign _7705 = { f_tx_head_mark,
                     _7033 };
    assign _7706 = _7705[8:8];
    assign _1046 = ~ _1045;
    assign _1047 = f_tx_empty | _1046;
    assign _7702 = ~ _1047;
    assign _7701 = ~ f_tb_load;
    assign _7703 = _7701 & _7702;
    assign _7707 = _7703 & _7706;
    assign _7698 = f_a_tx_op == _2149;
    assign _7696 = f_a_tx_op == _2148;
    assign _7699 = _7696 | _7698;
    assign _7700 = f_act_en & _7699;
    assign _7708 = _7700 ? _7707 : f_tx_last;
    assign _237 = _7708;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o18 <= _1853;
        else
            x_o18 <= _237;
    end
    assign _7715 = _551 ? _7714 : x_o18;
    assign f_tx_last = _7715;
    assign _1479 = _1277[61:61];
    assign _1478 = _1476 == _1861;
    assign _1480 = _1478 & _1479;
    assign _1481 = _1480 & f_tx_last;
    assign _1482 = ~ _1481;
    assign _1476 = _1277[60:57];
    always @* begin
        case (_1476)
        0:
            _1483 = _1482;
        1:
            _1483 = _1030;
        2:
            _1483 = _1031;
        3:
            _1483 = _1032;
        4:
            _1483 = _1047;
        5:
            _1483 = _1054;
        6:
            _1483 = f_flag6;
        7:
            _1483 = f_match_a;
        8:
            _1483 = _1113;
        9:
            _1483 = _1121;
        10:
            _1483 = _1129;
        11:
            _1483 = _1137;
        12:
            _1483 = _1147;
        13:
            _1483 = f_flag13;
        14:
            _1483 = _1185;
        default:
            _1483 = f_flag15;
        endcase
    end
    assign _1484 = _1483 ^ _1479;
    assign _1468 = { _1464,
                     gnd };
    assign _1467 = { gnd,
                     _1464 };
    assign _1469 = _1431 ? _1468 : _1467;
    assign _1464 = _1277[37:23];
    assign _1466 = _1464 == _1964;
    assign _1471 = _1466 ? _1848 : _1469;
    assign _1473 = _1471 == _1848;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1459 <= _1957;
        else
            _1459 <= _1456;
    end
    assign _1448 = { _1444,
                     gnd };
    assign _1447 = { gnd,
                     _1444 };
    assign _1449 = _1364 ? _1448 : _1447;
    assign _1443 = _673[65:51];
    assign _1442 = x_v5[65:51];
    assign _1440 = f_beat == _5920;
    assign _1441 = _665 & _1440;
    assign _1444 = _1441 ? _1443 : _1442;
    assign _1446 = _1444 == _1964;
    assign _1451 = _1446 ? _1848 : _1449;
    assign _1452 = { gnd,
                     _1451 };
    assign _1453 = _1452 + _1420;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1456 <= _1957;
        else
            _1456 <= _1453;
    end
    assign _1460 = _551 ? _1459 : _1456;
    assign _1461 = _1460 < _1358;
    assign _1462 = ~ _1461;
    assign _1434 = { _1432,
                     gnd };
    assign _1432 = _1277[22:8];
    assign _1433 = { gnd,
                     _1432 };
    assign _1431 = _1277[38:38];
    assign _1435 = _1431 ? _1434 : _1433;
    assign _1437 = _1435 == _2012;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1427 <= _1957;
        else
            _1427 <= _1424;
    end
    assign _1420 = { _1868,
                     _1419 };
    assign _1372 = { _1370,
                     gnd };
    assign _1369 = _673[50:36];
    assign _1368 = x_v5[50:36];
    assign _1366 = f_beat == _5920;
    assign _1367 = _665 & _1366;
    assign _1370 = _1367 ? _1369 : _1368;
    assign _1371 = { gnd,
                     _1370 };
    assign _1363 = _673[66:66];
    assign _1362 = x_v5[66:66];
    assign _1360 = f_beat == _5920;
    assign _1361 = _665 & _1360;
    assign _1364 = _1361 ? _1363 : _1362;
    assign _1373 = _1364 ? _1372 : _1371;
    assign _1374 = { gnd,
                     _1373 };
    assign _1421 = _1374 + _1420;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1424 <= _1957;
        else
            _1424 <= _1421;
    end
    assign _1428 = _551 ? _1427 : _1424;
    assign _1358 = { gnd,
                     _1355 };
    assign _1429 = _1358 < _1428;
    assign _1430 = ~ _1429;
    assign _1438 = _1430 | _1437;
    assign _1463 = _1438 & _1462;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7751 <= _2012;
        else
            _7751 <= x_o8;
    end
    assign _7742 = { _2164,
                     _7741 };
    assign _7735 = f_pre_fix & f_tick;
    assign _7736 = { _10498,
                     _7735 };
    assign _7732 = x_v8 + _10495;
    assign _7728 = x_v8 == _1848;
    assign _7729 = ~ _7728;
    assign _7730 = f_tick & _7729;
    assign _7733 = _7730 ? _7732 : x_v8;
    assign _7725 = f_ent_rst[2:2];
    assign _7726 = f_pre_fix & _7725;
    assign _7737 = _7726 ? _7736 : _7733;
    assign _7723 = f_a_rst[2:2];
    assign _7724 = f_act_en & _7723;
    assign _7743 = _7724 ? _7742 : _7737;
    assign _7745 = f_start_ok ? _2012 : _7743;
    assign _239 = _7745;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o8 <= _2012;
        else
            x_o8 <= _239;
    end
    assign _7752 = _551 ? _7751 : x_o8;
    assign x_v8 = _7752;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7975 <= _2012;
        else
            _7975 <= x_o9;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1821 <= _1861;
        else
            _1821 <= _1818;
    end
    assign _1807 = _1777[0:0];
    assign _1809 = _1807 ? _958 : _1861;
    assign _1804 = _1777[1:1];
    assign _1806 = _1804 ? _928 : _1861;
    assign _1810 = _1806 < _1809;
    assign _1811 = _1810 ? _1809 : _1806;
    assign _1799 = _1777[2:2];
    assign _1801 = _1799 ? _896 : _1861;
    assign _1796 = _1777[3:3];
    assign _1798 = _1796 ? _866 : _1861;
    assign _1802 = _1798 < _1801;
    assign _1803 = _1802 ? _1801 : _1798;
    assign _1812 = _1803 < _1811;
    assign _1813 = _1812 ? _1811 : _1803;
    assign _1789 = _1777[4:4];
    assign _1791 = _1789 ? _832 : _1861;
    assign _1786 = _1777[5:5];
    assign _1788 = _1786 ? _802 : _1861;
    assign _1792 = _1788 < _1791;
    assign _1793 = _1792 ? _1791 : _1788;
    assign _1781 = _1777[6:6];
    assign _1783 = _1781 ? _770 : _1861;
    assign _1776 = _673[35:28];
    assign _1775 = x_v3[35:28];
    assign _1773 = f_beat == _4696;
    assign _1774 = _665 & _1773;
    assign _1777 = _1774 ? _1776 : _1775;
    assign _1778 = _1777[7:7];
    assign _1780 = _1778 ? _740 : _1861;
    assign _1784 = _1780 < _1783;
    assign _1785 = _1784 ? _1783 : _1780;
    assign _1794 = _1785 < _1793;
    assign _1795 = _1794 ? _1793 : _1785;
    assign _1814 = _1795 < _1813;
    assign _1815 = _1814 ? _1813 : _1795;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1818 <= _1861;
        else
            _1818 <= _1815;
    end
    assign f_adjage3 = _551 ? _1821 : _1818;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1713 <= _1861;
        else
            _1713 <= _1710;
    end
    assign _1624 = _1594[0:0];
    assign _1626 = _1624 ? _958 : _1861;
    assign _1621 = _1594[1:1];
    assign _1623 = _1621 ? _928 : _1861;
    assign _1627 = _1623 < _1626;
    assign _1628 = _1627 ? _1626 : _1623;
    assign _1616 = _1594[2:2];
    assign _1618 = _1616 ? _896 : _1861;
    assign _1613 = _1594[3:3];
    assign _1615 = _1613 ? _866 : _1861;
    assign _1619 = _1615 < _1618;
    assign _1620 = _1619 ? _1618 : _1615;
    assign _1629 = _1620 < _1628;
    assign _1630 = _1629 ? _1628 : _1620;
    assign _1606 = _1594[4:4];
    assign _1608 = _1606 ? _832 : _1861;
    assign _1603 = _1594[5:5];
    assign _1605 = _1603 ? _802 : _1861;
    assign _1609 = _1605 < _1608;
    assign _1610 = _1609 ? _1608 : _1605;
    assign _1598 = _1594[6:6];
    assign _1600 = _1598 ? _770 : _1861;
    assign _1593 = _673[63:56];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7769 <= _10566;
        else
            _7769 <= x_o4;
    end
    assign _7765 = _7759 ? _673 : x_v4;
    assign _7762 = _7759 ? _673 : x_v4;
    assign _7763 = f_late ? _7762 : x_v4;
    assign _7758 = f_beat == _6103;
    assign _7756 = ~ f_in_compute;
    assign _7759 = _7756 & _7758;
    assign _7760 = _7759 ? _673 : x_v4;
    assign _7755 = x_v0 == _3817;
    assign _7761 = _7755 ? _7760 : x_v4;
    assign _7754 = x_v0 == _2149;
    assign _7764 = _7754 ? _7763 : _7761;
    assign _7753 = x_v0 == _2148;
    assign _7766 = _7753 ? _7765 : _7764;
    assign _241 = _7766;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o4 <= _10566;
        else
            x_o4 <= _241;
    end
    assign _7770 = _551 ? _7769 : x_o4;
    assign x_v4 = _7770;
    assign _1592 = x_v4[63:56];
    assign _1590 = f_beat == _6103;
    assign _1591 = _665 & _1590;
    assign _1594 = _1591 ? _1593 : _1592;
    assign _1595 = _1594[7:7];
    assign _1597 = _1595 ? _740 : _1861;
    assign _1601 = _1597 < _1600;
    assign _1602 = _1601 ? _1600 : _1597;
    assign _1611 = _1602 < _1610;
    assign _1612 = _1611 ? _1610 : _1602;
    assign _1631 = _1612 < _1630;
    assign _1632 = _1631 ? _1630 : _1612;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1710 <= _1861;
        else
            _1710 <= _1632;
    end
    assign f_adjage2 = _551 ? _1713 : _1710;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1500 <= _1861;
        else
            _1500 <= _1497;
    end
    assign _1411 = _1381[0:0];
    assign _1413 = _1411 ? _958 : _1861;
    assign _1408 = _1381[1:1];
    assign _1410 = _1408 ? _928 : _1861;
    assign _1414 = _1410 < _1413;
    assign _1415 = _1414 ? _1413 : _1410;
    assign _1403 = _1381[2:2];
    assign _1405 = _1403 ? _896 : _1861;
    assign _1400 = _1381[3:3];
    assign _1402 = _1400 ? _866 : _1861;
    assign _1406 = _1402 < _1405;
    assign _1407 = _1406 ? _1405 : _1402;
    assign _1416 = _1407 < _1415;
    assign _1417 = _1416 ? _1415 : _1407;
    assign _1393 = _1381[4:4];
    assign _1395 = _1393 ? _832 : _1861;
    assign _1390 = _1381[5:5];
    assign _1392 = _1390 ? _802 : _1861;
    assign _1396 = _1392 < _1395;
    assign _1397 = _1396 ? _1395 : _1392;
    assign _1385 = _1381[6:6];
    assign _1387 = _1385 ? _770 : _1861;
    assign _1380 = _673[35:28];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7787 <= _10566;
        else
            _7787 <= x_o5;
    end
    assign _7783 = _7777 ? _673 : x_v5;
    assign _7780 = _7777 ? _673 : x_v5;
    assign _7781 = f_late ? _7780 : x_v5;
    assign _7776 = f_beat == _5920;
    assign _7774 = ~ f_in_compute;
    assign _7777 = _7774 & _7776;
    assign _7778 = _7777 ? _673 : x_v5;
    assign _7773 = x_v0 == _3817;
    assign _7779 = _7773 ? _7778 : x_v5;
    assign _7772 = x_v0 == _2149;
    assign _7782 = _7772 ? _7781 : _7779;
    assign _7771 = x_v0 == _2148;
    assign _7784 = _7771 ? _7783 : _7782;
    assign _243 = _7784;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o5 <= _10566;
        else
            x_o5 <= _243;
    end
    assign _7788 = _551 ? _7787 : x_o5;
    assign x_v5 = _7788;
    assign _1379 = x_v5[35:28];
    assign _1377 = f_beat == _5920;
    assign _1378 = _665 & _1377;
    assign _1381 = _1378 ? _1380 : _1379;
    assign _1382 = _1381[7:7];
    assign _1384 = _1382 ? _740 : _1861;
    assign _1388 = _1384 < _1387;
    assign _1389 = _1388 ? _1387 : _1384;
    assign _1398 = _1389 < _1397;
    assign _1399 = _1398 ? _1397 : _1389;
    assign _1418 = _1399 < _1417;
    assign _1419 = _1418 ? _1417 : _1399;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1497 <= _1861;
        else
            _1497 <= _1419;
    end
    assign f_adjage1 = _551 ? _1500 : _1497;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1225 <= _1861;
        else
            _1225 <= _1222;
    end
    assign _956 = { _11122,
                    f_tick };
    assign _953 = { _11122,
                    f_tick };
    assign _950 = f_tage0 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7802 <= _1861;
        else
            _7802 <= x_o37;
    end
    assign _7794 = f_late ? _957 : _1861;
    assign _7791 = x_v0 == _3817;
    assign _7792 = _7791 ? _957 : f_tage0;
    assign _7790 = x_v0 == _2149;
    assign _7795 = _7790 ? _7794 : _7792;
    assign _7789 = x_v0 == _2148;
    assign _7796 = _7789 ? _957 : _7795;
    assign _245 = _7796;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o37 <= _1861;
        else
            x_o37 <= _245;
    end
    assign _7803 = _551 ? _7802 : x_o37;
    assign f_tage0 = _7803;
    assign _945 = f_tage0 == _3771;
    assign _946 = ~ _945;
    assign _943 = f_changed[0:0];
    assign _947 = _943 & _946;
    assign _948 = _947 & f_tick;
    assign _951 = _948 ? _950 : f_tage0;
    assign _940 = f_changed[0:0];
    assign _941 = ~ _940;
    assign _939 = f_chg_now[0:0];
    assign _942 = _939 & _941;
    assign _954 = _942 ? _953 : _951;
    assign _936 = f_changed[0:0];
    assign _935 = f_chg_now[0:0];
    assign _937 = _935 | _936;
    assign _938 = f_pre_fix & _937;
    assign _957 = _938 ? _956 : _954;
    assign _932 = f_changed_all[0:0];
    assign _933 = _665 & _932;
    assign _958 = _933 ? _957 : _1861;
    assign _930 = _692[0:0];
    assign _959 = _930 ? _958 : _1861;
    assign _926 = { _11122,
                    f_tick };
    assign _923 = { _11122,
                    f_tick };
    assign _920 = f_tage1 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7817 <= _1861;
        else
            _7817 <= x_o36;
    end
    assign _7809 = f_late ? _927 : _1861;
    assign _7806 = x_v0 == _3817;
    assign _7807 = _7806 ? _927 : f_tage1;
    assign _7805 = x_v0 == _2149;
    assign _7810 = _7805 ? _7809 : _7807;
    assign _7804 = x_v0 == _2148;
    assign _7811 = _7804 ? _927 : _7810;
    assign _247 = _7811;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o36 <= _1861;
        else
            x_o36 <= _247;
    end
    assign _7818 = _551 ? _7817 : x_o36;
    assign f_tage1 = _7818;
    assign _915 = f_tage1 == _3771;
    assign _916 = ~ _915;
    assign _913 = f_changed[1:1];
    assign _917 = _913 & _916;
    assign _918 = _917 & f_tick;
    assign _921 = _918 ? _920 : f_tage1;
    assign _910 = f_changed[1:1];
    assign _911 = ~ _910;
    assign _909 = f_chg_now[1:1];
    assign _912 = _909 & _911;
    assign _924 = _912 ? _923 : _921;
    assign _906 = f_changed[1:1];
    assign _905 = f_chg_now[1:1];
    assign _907 = _905 | _906;
    assign _908 = f_pre_fix & _907;
    assign _927 = _908 ? _926 : _924;
    assign _902 = f_changed_all[1:1];
    assign _903 = _665 & _902;
    assign _928 = _903 ? _927 : _1861;
    assign _900 = _692[1:1];
    assign _929 = _900 ? _928 : _1861;
    assign _960 = _929 < _959;
    assign _961 = _960 ? _959 : _929;
    assign _894 = { _11122,
                    f_tick };
    assign _891 = { _11122,
                    f_tick };
    assign _888 = f_tage2 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7832 <= _1861;
        else
            _7832 <= x_o35;
    end
    assign _7824 = f_late ? _895 : _1861;
    assign _7821 = x_v0 == _3817;
    assign _7822 = _7821 ? _895 : f_tage2;
    assign _7820 = x_v0 == _2149;
    assign _7825 = _7820 ? _7824 : _7822;
    assign _7819 = x_v0 == _2148;
    assign _7826 = _7819 ? _895 : _7825;
    assign _249 = _7826;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o35 <= _1861;
        else
            x_o35 <= _249;
    end
    assign _7833 = _551 ? _7832 : x_o35;
    assign f_tage2 = _7833;
    assign _883 = f_tage2 == _3771;
    assign _884 = ~ _883;
    assign _881 = f_changed[2:2];
    assign _885 = _881 & _884;
    assign _886 = _885 & f_tick;
    assign _889 = _886 ? _888 : f_tage2;
    assign _878 = f_changed[2:2];
    assign _879 = ~ _878;
    assign _877 = f_chg_now[2:2];
    assign _880 = _877 & _879;
    assign _892 = _880 ? _891 : _889;
    assign _874 = f_changed[2:2];
    assign _873 = f_chg_now[2:2];
    assign _875 = _873 | _874;
    assign _876 = f_pre_fix & _875;
    assign _895 = _876 ? _894 : _892;
    assign _870 = f_changed_all[2:2];
    assign _871 = _665 & _870;
    assign _896 = _871 ? _895 : _1861;
    assign _868 = _692[2:2];
    assign _897 = _868 ? _896 : _1861;
    assign _864 = { _11122,
                    f_tick };
    assign _861 = { _11122,
                    f_tick };
    assign _858 = f_tage3 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7847 <= _1861;
        else
            _7847 <= x_o34;
    end
    assign _7839 = f_late ? _865 : _1861;
    assign _7836 = x_v0 == _3817;
    assign _7837 = _7836 ? _865 : f_tage3;
    assign _7835 = x_v0 == _2149;
    assign _7840 = _7835 ? _7839 : _7837;
    assign _7834 = x_v0 == _2148;
    assign _7841 = _7834 ? _865 : _7840;
    assign _251 = _7841;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o34 <= _1861;
        else
            x_o34 <= _251;
    end
    assign _7848 = _551 ? _7847 : x_o34;
    assign f_tage3 = _7848;
    assign _853 = f_tage3 == _3771;
    assign _854 = ~ _853;
    assign _851 = f_changed[3:3];
    assign _855 = _851 & _854;
    assign _856 = _855 & f_tick;
    assign _859 = _856 ? _858 : f_tage3;
    assign _848 = f_changed[3:3];
    assign _849 = ~ _848;
    assign _847 = f_chg_now[3:3];
    assign _850 = _847 & _849;
    assign _862 = _850 ? _861 : _859;
    assign _844 = f_changed[3:3];
    assign _843 = f_chg_now[3:3];
    assign _845 = _843 | _844;
    assign _846 = f_pre_fix & _845;
    assign _865 = _846 ? _864 : _862;
    assign _840 = f_changed_all[3:3];
    assign _841 = _665 & _840;
    assign _866 = _841 ? _865 : _1861;
    assign _838 = _692[3:3];
    assign _867 = _838 ? _866 : _1861;
    assign _898 = _867 < _897;
    assign _899 = _898 ? _897 : _867;
    assign _962 = _899 < _961;
    assign _963 = _962 ? _961 : _899;
    assign _830 = { _11122,
                    f_tick };
    assign _827 = { _11122,
                    f_tick };
    assign _824 = f_tage4 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7862 <= _1861;
        else
            _7862 <= x_o33;
    end
    assign _7854 = f_late ? _831 : _1861;
    assign _7851 = x_v0 == _3817;
    assign _7852 = _7851 ? _831 : f_tage4;
    assign _7850 = x_v0 == _2149;
    assign _7855 = _7850 ? _7854 : _7852;
    assign _7849 = x_v0 == _2148;
    assign _7856 = _7849 ? _831 : _7855;
    assign _253 = _7856;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o33 <= _1861;
        else
            x_o33 <= _253;
    end
    assign _7863 = _551 ? _7862 : x_o33;
    assign f_tage4 = _7863;
    assign _819 = f_tage4 == _3771;
    assign _820 = ~ _819;
    assign _817 = f_changed[4:4];
    assign _821 = _817 & _820;
    assign _822 = _821 & f_tick;
    assign _825 = _822 ? _824 : f_tage4;
    assign _814 = f_changed[4:4];
    assign _815 = ~ _814;
    assign _813 = f_chg_now[4:4];
    assign _816 = _813 & _815;
    assign _828 = _816 ? _827 : _825;
    assign _810 = f_changed[4:4];
    assign _809 = f_chg_now[4:4];
    assign _811 = _809 | _810;
    assign _812 = f_pre_fix & _811;
    assign _831 = _812 ? _830 : _828;
    assign _806 = f_changed_all[4:4];
    assign _807 = _665 & _806;
    assign _832 = _807 ? _831 : _1861;
    assign _804 = _692[4:4];
    assign _833 = _804 ? _832 : _1861;
    assign _800 = { _11122,
                    f_tick };
    assign _797 = { _11122,
                    f_tick };
    assign _794 = f_tage5 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7877 <= _1861;
        else
            _7877 <= x_o32;
    end
    assign _7869 = f_late ? _801 : _1861;
    assign _7866 = x_v0 == _3817;
    assign _7867 = _7866 ? _801 : f_tage5;
    assign _7865 = x_v0 == _2149;
    assign _7870 = _7865 ? _7869 : _7867;
    assign _7864 = x_v0 == _2148;
    assign _7871 = _7864 ? _801 : _7870;
    assign _255 = _7871;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o32 <= _1861;
        else
            x_o32 <= _255;
    end
    assign _7878 = _551 ? _7877 : x_o32;
    assign f_tage5 = _7878;
    assign _789 = f_tage5 == _3771;
    assign _790 = ~ _789;
    assign _787 = f_changed[5:5];
    assign _791 = _787 & _790;
    assign _792 = _791 & f_tick;
    assign _795 = _792 ? _794 : f_tage5;
    assign _784 = f_changed[5:5];
    assign _785 = ~ _784;
    assign _783 = f_chg_now[5:5];
    assign _786 = _783 & _785;
    assign _798 = _786 ? _797 : _795;
    assign _780 = f_changed[5:5];
    assign _779 = f_chg_now[5:5];
    assign _781 = _779 | _780;
    assign _782 = f_pre_fix & _781;
    assign _801 = _782 ? _800 : _798;
    assign _776 = f_changed_all[5:5];
    assign _777 = _665 & _776;
    assign _802 = _777 ? _801 : _1861;
    assign _774 = _692[5:5];
    assign _803 = _774 ? _802 : _1861;
    assign _834 = _803 < _833;
    assign _835 = _834 ? _833 : _803;
    assign _768 = { _11122,
                    f_tick };
    assign _765 = { _11122,
                    f_tick };
    assign _762 = f_tage6 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7892 <= _1861;
        else
            _7892 <= x_o31;
    end
    assign _7884 = f_late ? _769 : _1861;
    assign _7881 = x_v0 == _3817;
    assign _7882 = _7881 ? _769 : f_tage6;
    assign _7880 = x_v0 == _2149;
    assign _7885 = _7880 ? _7884 : _7882;
    assign _7879 = x_v0 == _2148;
    assign _7886 = _7879 ? _769 : _7885;
    assign _257 = _7886;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o31 <= _1861;
        else
            x_o31 <= _257;
    end
    assign _7893 = _551 ? _7892 : x_o31;
    assign f_tage6 = _7893;
    assign _757 = f_tage6 == _3771;
    assign _758 = ~ _757;
    assign _755 = f_changed[6:6];
    assign _759 = _755 & _758;
    assign _760 = _759 & f_tick;
    assign _763 = _760 ? _762 : f_tage6;
    assign _752 = f_changed[6:6];
    assign _753 = ~ _752;
    assign _751 = f_chg_now[6:6];
    assign _754 = _751 & _753;
    assign _766 = _754 ? _765 : _763;
    assign _748 = f_changed[6:6];
    assign _747 = f_chg_now[6:6];
    assign _749 = _747 | _748;
    assign _750 = f_pre_fix & _749;
    assign _769 = _750 ? _768 : _766;
    assign _744 = f_changed_all[6:6];
    assign _745 = _665 & _744;
    assign _770 = _745 ? _769 : _1861;
    assign _742 = _692[6:6];
    assign _771 = _742 ? _770 : _1861;
    assign _738 = { _11122,
                    f_tick };
    assign _735 = { _11122,
                    f_tick };
    assign _732 = f_tage7 + _3687;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7907 <= _1861;
        else
            _7907 <= x_o30;
    end
    assign _7899 = f_late ? _739 : _1861;
    assign _7896 = x_v0 == _3817;
    assign _7897 = _7896 ? _739 : f_tage7;
    assign _7895 = x_v0 == _2149;
    assign _7900 = _7895 ? _7899 : _7897;
    assign _7894 = x_v0 == _2148;
    assign _7901 = _7894 ? _739 : _7900;
    assign _259 = _7901;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o30 <= _1861;
        else
            x_o30 <= _259;
    end
    assign _7908 = _551 ? _7907 : x_o30;
    assign f_tage7 = _7908;
    assign _718 = f_tage7 == _3771;
    assign _719 = ~ _718;
    assign _716 = f_changed[7:7];
    assign _720 = _716 & _719;
    assign _730 = _720 & f_tick;
    assign _733 = _730 ? _732 : f_tage7;
    assign _713 = f_changed[7:7];
    assign _714 = ~ _713;
    assign _712 = f_chg_now[7:7];
    assign _715 = _712 & _714;
    assign _736 = _715 ? _735 : _733;
    assign _709 = f_changed[7:7];
    assign _708 = f_chg_now[7:7];
    assign _710 = _708 | _709;
    assign _711 = f_pre_fix & _710;
    assign _739 = _711 ? _738 : _736;
    assign _695 = f_changed_all[7:7];
    assign _696 = _665 & _695;
    assign _740 = _696 ? _739 : _1861;
    assign _691 = _673[63:56];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7925 <= _10566;
        else
            _7925 <= x_o6;
    end
    assign _7921 = _7915 ? _673 : x_v6;
    assign _7918 = _7915 ? _673 : x_v6;
    assign _7919 = f_late ? _7918 : x_v6;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _672 <= _10566;
        else
            _672 <= _505;
    end
    assign _673 = _551 ? _672 : _505;
    assign _7914 = f_beat == _5951;
    assign _7912 = ~ f_in_compute;
    assign _7915 = _7912 & _7914;
    assign _7916 = _7915 ? _673 : x_v6;
    assign _7911 = x_v0 == _3817;
    assign _7917 = _7911 ? _7916 : x_v6;
    assign _7910 = x_v0 == _2149;
    assign _7920 = _7910 ? _7919 : _7917;
    assign _7909 = x_v0 == _2148;
    assign _7922 = _7909 ? _7921 : _7920;
    assign _261 = _7922;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o6 <= _10566;
        else
            x_o6 <= _261;
    end
    assign _7926 = _551 ? _7925 : x_o6;
    assign x_v6 = _7926;
    assign _690 = x_v6[63:56];
    assign _688 = f_beat == _5951;
    assign _665 = f_in_fetch | f_late;
    assign _689 = _665 & _688;
    assign _692 = _689 ? _691 : _690;
    assign _693 = _692[7:7];
    assign _741 = _693 ? _740 : _1861;
    assign _772 = _741 < _771;
    assign _773 = _772 ? _771 : _741;
    assign _836 = _773 < _835;
    assign _837 = _836 ? _835 : _773;
    assign _964 = _837 < _963;
    assign _965 = _964 ? _963 : _837;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1222 <= _1861;
        else
            _1222 <= _965;
    end
    assign f_adjage0 = _551 ? _1225 : _1222;
    always @* begin
        case (f_winner)
        0:
            _7739 = f_adjage0;
        1:
            _7739 = f_adjage1;
        2:
            _7739 = f_adjage2;
        default:
            _7739 = f_adjage3;
        endcase
    end
    assign _7741 = f_entry_now ? _1861 : _7739;
    assign _7966 = { _2164,
                     _7741 };
    assign _7962 = f_pre_fix & f_tick;
    assign _7963 = { _10498,
                     _7962 };
    assign _7959 = x_v9 + _10495;
    assign _7955 = x_v9 == _1848;
    assign _7956 = ~ _7955;
    assign _727 = 9'b111111111;
    assign _728 = x_v21 == _727;
    assign _724 = x_v21[5:0];
    assign _726 = _724 == _7465;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7936 <= _1865;
        else
            _7936 <= x_o21;
    end
    assign _7927 = 9'b000000001;
    assign _7928 = x_v21 + _7927;
    assign _7930 = f_start_ok ? _1865 : _7928;
    assign _263 = _7930;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o21 <= _1865;
        else
            x_o21 <= _263;
    end
    assign _7937 = _551 ? _7936 : x_o21;
    assign x_v21 = _7937;
    assign _721 = x_v21[2:0];
    assign _723 = _721 == _4693;
    always @* begin
        case (_703)
        0:
            f_tick = vdd;
        1:
            f_tick = _723;
        2:
            f_tick = _726;
        default:
            f_tick = _728;
        endcase
    end
    assign _7957 = f_tick & _7956;
    assign _7960 = _7957 ? _7959 : x_v9;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7948 <= _11122;
        else
            _7948 <= x_o48;
    end
    assign _7939 = _2044 ? _7720 : _11122;
    assign _7940 = f_in_eval ? _7939 : f_ent_rst;
    assign _7942 = f_start_ok ? _4693 : _7940;
    assign _265 = _7942;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o48 <= _11122;
        else
            x_o48 <= _265;
    end
    assign _7949 = _551 ? _7948 : x_o48;
    assign f_ent_rst = _7949;
    assign _7952 = f_ent_rst[1:1];
    assign _703 = f_rec[54:53];
    assign _705 = _703 == _3799;
    assign _706 = ~ _705;
    assign _701 = f_beat == _5920;
    assign _698 = _599[4:4];
    assign _699 = _698 & f_in_fetch;
    assign _702 = _699 & _701;
    assign f_pre_fix = _702 & _706;
    assign _7953 = f_pre_fix & _7952;
    assign _7964 = _7953 ? _7963 : _7960;
    assign _7950 = f_a_rst[1:1];
    assign _7951 = f_act_en & _7950;
    assign _7967 = _7951 ? _7966 : _7964;
    assign _7969 = f_start_ok ? _2012 : _7967;
    assign _267 = _7969;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o9 <= _2012;
        else
            x_o9 <= _267;
    end
    assign _7976 = _551 ? _7975 : x_o9;
    assign x_v9 = _7976;
    assign _1354 = _1277[56:55];
    always @* begin
        case (_1354)
        0:
            _1355 = f_clk0;
        1:
            _1355 = x_v9;
        2:
            _1355 = x_v8;
        default:
            _1355 = x_v8;
        endcase
    end
    assign _1357 = _1355 == _1848;
    assign _1474 = _1357 ? _1473 : _1463;
    assign _641 = { f_in_eval,
                    f_in_eval };
    assign _642 = { _641,
                    _641 };
    assign _643 = { _642,
                    _642 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7993 <= _2157;
        else
            _7993 <= _7990;
    end
    assign f_chgmask3 = _1298[7:0];
    assign f_chgmask2 = _1286[7:0];
    assign f_chgmask0 = _620[7:0];
    always @* begin
        case (f_winner)
        0:
            _7983 = f_chgmask0;
        1:
            _7983 = f_chgmask1;
        2:
            _7983 = f_chgmask2;
        default:
            _7983 = f_chgmask3;
        endcase
    end
    assign _7984 = _2044 ? _7983 : _2157;
    assign _7985 = ~ _7984;
    assign f_watch = f_rec[48:41];
    assign _7980 = ~ f_watch;
    assign _7981 = f_changed_all & _7980;
    assign _7986 = _7981 & _7985;
    assign _7977 = _599[0:0];
    assign _7978 = f_in_eval & _7977;
    assign _7987 = _7978 ? _7986 : _2157;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7990 <= _2157;
        else
            _7990 <= _7987;
    end
    assign _7994 = _551 ? _7993 : _7990;
    assign f_kept = _7994;
    assign _644 = f_kept & _643;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _637 <= _2157;
        else
            _637 <= _575;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _575 <= _2157;
        else
            _575 <= f_pins_s;
    end
    assign _638 = _551 ? _637 : _575;
    assign f_chg_now = f_pins_s ^ _638;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10485 <= _2157;
        else
            _10485 <= x_o7;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10465 <= _3598;
        else
            _10465 <= x_o2;
    end
    assign _10461 = f_slot ? _3857 : _3841;
    assign _10458 = _6775 ? _6773 : x_v2;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8002 <= _3598;
        else
            _8002 <= x_o47;
    end
    assign _7995 = f_slot ? _3862 : _3846;
    assign _7996 = f_start_ok ? _7995 : x_v47;
    assign _270 = _7996;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o47 <= _3598;
        else
            x_o47 <= _270;
    end
    assign _8003 = _551 ? _8002 : x_o47;
    assign x_v47 = _8003;
    assign f_policy = f_rec[50:49];
    assign _10455 = f_policy == _2149;
    assign _10456 = _10455 ? x_v47 : x_v2;
    assign _10457 = f_viol_now ? _10456 : x_v2;
    assign _10459 = _2044 ? _10458 : _10457;
    assign _10448 = _6211[9:4];
    assign _10447 = _6211[15:10];
    assign _6306 = ~ f_cmp_n1;
    assign _6304 = f_cmp_res[7:7];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8014 <= _1853;
        else
            _8014 <= x_o55;
    end
    assign _8005 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _8004 = x_v0 == _3817;
    assign _8006 = _8004 ? _8005 : f_cmp_n;
    assign _8008 = f_start_ok ? _1853 : _8006;
    assign _272 = _8008;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o55 <= _1853;
        else
            x_o55 <= _272;
    end
    assign _8015 = _551 ? _8014 : x_o55;
    assign f_cmp_n = _8015;
    assign f_cmp_n1 = _6221 ? _6304 : f_cmp_n;
    assign _6303 = ~ f_cmp_c1;
    assign _6291 = ~ f_cmp_z1;
    assign _6285 = f_cmp_a[7:1];
    assign _6284 = _6274 & f_cmp_c;
    assign _6286 = { _6284,
                     _6285 };
    assign _6283 = f_cmp_a ^ f_cmp_b;
    assign _6282 = f_cmp_a & f_cmp_b;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8026 <= _1853;
        else
            _8026 <= x_o54;
    end
    assign _6300 = f_cmp_a[0:0];
    assign _6298 = _6280[8:8];
    assign _6299 = _6298 ^ _6262;
    assign _6301 = _6295 ? _6300 : _6299;
    assign _6295 = _6222 == _4693;
    assign _6292 = _6222[2:2];
    assign _6293 = ~ _6292;
    assign _6296 = _6293 | _6295;
    assign _6297 = _6221 & _6296;
    assign f_cmp_c1 = _6297 ? _6301 : f_cmp_c;
    assign _8017 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _8016 = x_v0 == _3817;
    assign _8018 = _8016 ? _8017 : f_cmp_c;
    assign _8020 = f_start_ok ? _1853 : _8018;
    assign _274 = _8020;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o54 <= _1853;
        else
            x_o54 <= _274;
    end
    assign _8027 = _551 ? _8026 : x_o54;
    assign f_cmp_c = _8027;
    assign _6277 = f_cmp_c ^ _6262;
    assign _6274 = f_cmp_op[3:3];
    assign _6273 = _6222 == _5951;
    assign _6275 = _6273 & _6274;
    assign _6271 = _6222 == _6103;
    assign _6276 = _6271 | _6275;
    assign _6278 = _6276 ? _6277 : _6262;
    assign _6279 = { _2157,
                     _6278 };
    assign _6261 = _6222 == _5920;
    assign _6259 = _6222 == _5951;
    assign _6262 = _6259 | _6261;
    assign _6263 = { _6262,
                     _6262 };
    assign _6264 = { _6263,
                     _6263 };
    assign _6265 = { _6264,
                     _6264 };
    assign _6256 = f_cmp_op[21:14];
    assign _6253 = f_clk0[15:8];
    assign _6252 = f_clk0[7:0];
    assign _6254 = _6239 ? _6253 : _6252;
    assign _6246 = f_tb_ok & _3249;
    assign _6247 = ~ _6246;
    assign _6248 = { _6247,
                     _6247 };
    assign _6249 = { _6248,
                     _6248 };
    assign _6250 = { _6249,
                     _6249 };
    assign _6251 = f_tb_q | _6250;
    assign _6245 = f_cmp_op[12:10];
    always @* begin
        case (_6245)
        0:
            _6255 = f_cmp_r0;
        1:
            _6255 = f_cmp_r1;
        2:
            _6255 = f_cmp_r2;
        3:
            _6255 = f_cmp_r3;
        4:
            _6255 = f_rx_sr;
        5:
            _6255 = _6251;
        6:
            _6255 = x_v16;
        default:
            _6255 = _6254;
        endcase
    end
    assign f_cmp_b = _6236 ? _6256 : _6255;
    assign _6266 = f_cmp_b ^ _6265;
    assign _6267 = { gnd,
                     _6266 };
    assign _6241 = f_clk0[15:8];
    assign _6240 = f_clk0[7:0];
    assign _6238 = f_cmp_op[14:14];
    assign _6236 = f_cmp_op[13:13];
    assign _6237 = ~ _6236;
    assign _6239 = _6237 & _6238;
    assign _6242 = _6239 ? _6241 : _6240;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8071 <= _2157;
        else
            _8071 <= x_o16;
    end
    assign _8062 = f_cmp_op[6:4];
    assign _8064 = _8062 == _6099;
    assign _8059 = _6222 == _5920;
    assign _8060 = ~ _8059;
    assign _8061 = f_cmp_run & _8060;
    assign _8065 = _8061 & _8064;
    assign _8066 = _8065 ? f_cmp_res : _8057;
    assign _8067 = f_cmp_run ? _8066 : _8057;
    assign _8028 = 8'b00001000;
    assign _8032 = _5762 == _3771;
    assign _8033 = _8032 ? _2132 : _8030;
    assign _8034 = _5760 ? _8033 : _8030;
    assign _276 = _8034;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8030 <= _8028;
        else
            _8030 <= _276;
    end
    assign _8054 = x_v16 + _5640;
    assign _8039 = _5762 == _3765;
    assign _8040 = _8039 ? _2132 : _8037;
    assign _8041 = _5760 ? _8040 : _8037;
    assign _277 = _8041;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8037 <= _7125;
        else
            _8037 <= _277;
    end
    assign _8052 = _2048[7:7];
    assign _8055 = _8052 ? _8054 : _8037;
    assign _8051 = x_v16 - _5640;
    assign _8048 = f_rec[22:21];
    assign _8046 = _1298[90:89];
    assign _8045 = _1286[90:89];
    assign _8044 = _1277[90:89];
    assign _8043 = _620[90:89];
    always @* begin
        case (f_winner)
        0:
            _8047 = _8043;
        1:
            _8047 = _8044;
        2:
            _8047 = _8045;
        default:
            _8047 = _8046;
        endcase
    end
    assign _8049 = f_entry_now ? _8048 : _8047;
    always @* begin
        case (_8049)
        0:
            _8056 = x_v16;
        1:
            _8056 = _8051;
        2:
            _8056 = _8055;
        default:
            _8056 = _8030;
        endcase
    end
    assign _8057 = f_act_en ? _8056 : x_v16;
    assign _8042 = x_v0 == _3817;
    assign _8068 = _8042 ? _8067 : _8057;
    assign _278 = _8068;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o16 <= _2157;
        else
            x_o16 <= _278;
    end
    assign _8072 = _551 ? _8071 : x_o16;
    assign x_v16 = _8072;
    assign _8079 = f_tb_infl ? _4732 : f_tb_ok;
    assign _8081 = _8074 ? _1853 : _8079;
    assign _8083 = f_cmp_ptr ? _1853 : _8081;
    assign _8085 = _6403 ? _1853 : _8083;
    assign _280 = _8085;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_ok <= _1853;
        else
            f_tb_ok <= _280;
    end
    assign _6230 = f_tb_ok & _3249;
    assign _6231 = ~ _6230;
    assign _6232 = { _6231,
                     _6231 };
    assign _6233 = { _6232,
                     _6232 };
    assign _6234 = { _6233,
                     _6233 };
    assign _3329 = ~ f_tb_wv;
    assign _3262 = f_pkt_tx_req1 | _2391;
    assign _3263 = ~ _3262;
    assign _2286 = ~ _2285;
    assign _2281 = ~ _2280;
    assign _8118 = _8116 ? _4732 : _2270;
    assign _8120 = _8109 ? _1853 : _8118;
    assign _281 = _8120;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2270 <= _1853;
        else
            _2270 <= _281;
    end
    assign _2266 = ~ _2265;
    assign _2276 = _2273 | _2275;
    assign _10207 = ~ _2882;
    assign _10208 = _2337 & _10207;
    assign _10209 = _10208 | _3175;
    assign _10212 = _10209 ? _2148 : _2149;
    assign _10200 = ~ _3199;
    assign _10201 = _3191 & _10200;
    assign _10202 = _1142 | _10201;
    assign _10203 = _10202 | _10192;
    assign _10205 = _10203 ? _2149 : _10199;
    assign _10186 = g_run_0 + _5951;
    assign _10183 = g_run_0 + _5951;
    assign _10179 = vdd == g_last_0;
    assign _10177 = g_run_0 == _11122;
    assign _10178 = ~ _10177;
    assign _10180 = _10178 & _10179;
    assign _10184 = _10180 ? _10183 : _5951;
    assign _10175 = _3093 == _2149;
    assign _10187 = _10175 ? _10186 : _10184;
    assign _10188 = _10187 == _3100;
    assign _10169 = g_run_0 + _5951;
    assign _10165 = gnd == g_last_0;
    assign _10163 = g_run_0 == _11122;
    assign _10164 = ~ _10163;
    assign _10166 = _10164 & _10165;
    assign _10170 = _10166 ? _10169 : _5951;
    assign _10161 = _3093 == _2149;
    assign _10172 = _10161 ? _11122 : _10170;
    assign _10173 = _10172 == _3100;
    assign _10189 = _5982 ? _10188 : _10173;
    assign _10190 = _3096 & _10189;
    assign _10191 = ~ _10190;
    assign _10157 = g_left_0 == _7345;
    assign _10155 = g_left_0 == _3598;
    assign _10158 = _7321 ? _10157 : _10155;
    assign _10150 = g_cnt_0 + _10495;
    assign _10151 = _10150 == _3128;
    assign _10148 = g_cnt_0 == _3128;
    assign _10152 = _3130 ? _10151 : _10148;
    assign _10146 = ~ _5991;
    assign _10144 = ~ g_hunt_0;
    assign _10145 = _3089 & _10144;
    assign _10147 = _10145 & _10146;
    assign _10153 = _10147 & _10152;
    assign _10159 = _10153 & _10158;
    assign _10192 = _10159 & _10191;
    assign _10194 = _10192 ? _3817 : _10143;
    assign _10196 = _5991 ? _3799 : _10194;
    assign _10140 = _3199 ? _10138 : _3817;
    assign _10134 = _2345 & _2905;
    assign _10136 = _10134 ? _2149 : g_mode_0;
    assign _10138 = _3177 ? _2149 : _10136;
    assign _10141 = _3191 ? _10140 : _10138;
    assign _10143 = _4412 ? _3799 : _10141;
    assign _3052 = _3046 == _2012;
    assign _3049 = _2965 == _3046;
    assign _3040 = _2929[15:2];
    assign _3041 = { _3799,
                     _3040 };
    assign _3037 = _2929[15:1];
    assign _3038 = { _1853,
                     _3037 };
    assign _3042 = _3038 + _3041;
    assign _3034 = _2929[15:1];
    assign _3035 = { _1853,
                     _3034 };
    assign _3032 = _2337 & _2908;
    assign _3043 = _3032 ? _3042 : _3035;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3046 <= _2012;
        else
            _3046 <= _3043;
    end
    assign _3047 = g_ph_0 == _3046;
    assign _3031 = ~ _3030;
    assign _3048 = _3031 & _3047;
    assign _3050 = _3024 ? _3049 : _3048;
    assign _3053 = _2918 ? _3052 : _3050;
    assign _10086 = ~ _3004;
    assign _10084 = ~ _5971;
    assign _10082 = ~ _2882;
    assign _10083 = _2908 & _10082;
    assign _10085 = _10083 & _10084;
    assign _10087 = _10085 & _10086;
    assign _10080 = ~ _7286;
    assign _10081 = g_hunt_0 & _10080;
    assign _10088 = _10081 & _10087;
    assign _10089 = _3103 ? _10088 : _10079;
    assign _5989 = _5982 == _5988;
    assign _5990 = ~ _5989;
    assign _3100 = _3092[4:2];
    assign _10059 = g_run_0 + _5951;
    assign _10060 = _5982 ? _10059 : _11122;
    assign _10055 = g_run_0 + _5951;
    assign _10051 = _5982 == g_last_0;
    assign _10049 = g_run_0 == _11122;
    assign _10050 = ~ _10049;
    assign _10052 = _10050 & _10051;
    assign _10056 = _10052 ? _10055 : _5951;
    assign _10047 = _3093 == _2149;
    assign _10061 = _10047 ? _10060 : _10056;
    assign _10062 = _5991 ? _10045 : _10061;
    assign _10041 = g_run_0 + _5951;
    assign _10042 = _8391 ? _10041 : _11122;
    assign _10037 = g_run_0 + _5951;
    assign _10033 = _8391 == g_last_0;
    assign _10031 = g_run_0 == _11122;
    assign _10032 = ~ _10031;
    assign _10034 = _10032 & _10033;
    assign _10038 = _10034 ? _10037 : _5951;
    assign _10029 = _3093 == _2149;
    assign _10043 = _10029 ? _10042 : _10038;
    assign _10044 = _3199 ? _10043 : g_run_0;
    assign _3179 = ~ _2337;
    assign _10014 = ~ _2385;
    assign _10007 = _2357 ? _4732 : _2352;
    assign _282 = _2352;
    assign _5862 = ~ _282;
    assign _5856 = _1037[3:3];
    assign _5855 = _1037[0:0];
    assign _5857 = _5855 ^ _5856;
    assign _5858 = _551 & _5857;
    assign _5859 = ~ _5858;
    assign _5860 = ~ _5859;
    assign _9637 = _408 + _3603;
    assign _9635 = _408 - _3603;
    assign _9638 = _6934 ? _9637 : _9635;
    assign _5617 = _408 == _4688;
    assign _6933 = ~ _5617;
    assign _6930 = ~ _5603;
    assign _8126 = _8123 ? _4732 : _1853;
    assign _283 = _8126;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6091 <= _1853;
        else
            _6091 <= _283;
    end
    assign _6931 = _6091 & _6930;
    assign _5610 = _1037[2:2];
    assign _5609 = _1037[0:0];
    assign _5611 = _5609 ^ _5610;
    assign _5612 = _551 & _5611;
    assign _5613 = ~ _5612;
    assign _5605 = _1037[2:2];
    assign _5604 = _1037[1:1];
    assign _5606 = _5604 ^ _5605;
    assign _5607 = _551 & _5606;
    assign _5608 = ~ _5607;
    assign _5614 = _5603 ? _5613 : _5608;
    assign _5600 = _2261 & _2265;
    assign _5601 = ~ _5600;
    assign _2855 = ~ g_rx_push_0;
    assign _2849 = g_bitpos + _5951;
    assign _2844 = ~ _2745;
    assign g_tx_bit = _2834 & _2842;
    assign _2845 = g_tx_bit & _2844;
    assign _2846 = _2845 & g_data_left;
    assign _2847 = _2786 | _2846;
    assign _2850 = _2847 ? _2849 : g_bitpos;
    assign _2852 = _2850 == _11122;
    assign _2853 = ~ _2852;
    assign _2815 = ~ _2800;
    assign _2814 = _2813 & _2265;
    assign _2816 = _2814 & _2815;
    assign _2854 = _2816 & _2853;
    assign _2856 = _2854 & _2855;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2859 <= _1853;
        else
            _2859 <= _2856;
    end
    assign _2801 = _2799 & _2800;
    assign _2802 = ~ _2801;
    assign _2791 = g_bitpos == _4693;
    assign _2778 = g_cnt[5:0];
    assign _2783 = _2778 < _2782;
    assign _2784 = ~ _2783;
    assign _2775 = 10'b0000000000;
    assign _2774 = g_cnt[15:6];
    assign _2776 = _2774 == _2775;
    assign _2777 = ~ _2776;
    assign _2785 = _2777 | _2784;
    assign _2751 = ~ g_hunt;
    assign _9624 = ~ _2519;
    assign _9625 = _2265 & _9624;
    assign _9626 = _9625 | _2818;
    assign _9629 = _9626 ? _2148 : _2149;
    assign _9617 = ~ _2842;
    assign _9618 = _2834 & _9617;
    assign _9619 = _1108 | _9618;
    assign _9620 = _9619 | _9609;
    assign _9622 = _9620 ? _2149 : _9616;
    assign _9603 = g_run + _5951;
    assign _9600 = g_run + _5951;
    assign _9596 = vdd == g_last;
    assign _9594 = g_run == _11122;
    assign _9595 = ~ _9594;
    assign _9597 = _9595 & _9596;
    assign _9601 = _9597 ? _9600 : _5951;
    assign _9592 = _2736 == _2149;
    assign _9604 = _9592 ? _9603 : _9601;
    assign _9605 = _9604 == _2743;
    assign _9586 = g_run + _5951;
    assign _9582 = gnd == g_last;
    assign _9580 = g_run == _11122;
    assign _9581 = ~ _9580;
    assign _9583 = _9581 & _9582;
    assign _9587 = _9583 ? _9586 : _5951;
    assign _9578 = _2736 == _2149;
    assign _9589 = _9578 ? _11122 : _9587;
    assign _9590 = _9589 == _2743;
    assign _9606 = _5941 ? _9605 : _9590;
    assign _9607 = _2739 & _9606;
    assign _9608 = ~ _9607;
    assign _9574 = g_left == _7345;
    assign _9572 = g_left == _3598;
    assign _9575 = _7419 ? _9574 : _9572;
    assign _9567 = g_cnt + _10495;
    assign _9568 = _9567 == _2771;
    assign _9565 = g_cnt == _2771;
    assign _9569 = _2773 ? _9568 : _9565;
    assign _9563 = ~ _5950;
    assign _9561 = ~ g_hunt;
    assign _9562 = _2732 & _9561;
    assign _9564 = _9562 & _9563;
    assign _9570 = _9564 & _9569;
    assign _9576 = _9570 & _9575;
    assign _9609 = _9576 & _9608;
    assign _9611 = _9609 ? _3817 : _9560;
    assign _9613 = _5950 ? _3799 : _9611;
    assign _9557 = _2842 ? _9555 : _3817;
    assign _9551 = _2273 & _2542;
    assign _9553 = _9551 ? _2149 : g_mode;
    assign _9555 = _2820 ? _2149 : _9553;
    assign _9558 = _2834 ? _9557 : _9555;
    assign _8158 = _2842 ? _8157 : _8129;
    assign _8159 = _2834 ? _8158 : _8129;
    assign _284 = _8159;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8129 <= _1853;
        else
            _8129 <= _284;
    end
    assign _8171 = ~ _8157;
    assign _8169 = ~ f_lane0_out;
    assign _8170 = _8157 ? f_lane0_out : _8169;
    always @* begin
        case (_2543)
        0:
            _8172 = _8157;
        1:
            _8172 = _8170;
        2:
            _8172 = _8171;
        default:
            _8172 = _8157;
        endcase
    end
    assign _8173 = _2842 ? _8172 : _4732;
    assign _8174 = _2834 ? _8173 : f_lane0_out;
    assign _8166 = ~ _2833;
    assign _8163 = _2543 == _2149;
    assign _8160 = ~ _2265;
    assign _8161 = _2275 & _8160;
    assign _8164 = _8161 & _8163;
    assign _8165 = _8164 & _2731;
    assign _8167 = _8165 & _8166;
    assign _8175 = _8167 ? _8129 : _8174;
    assign _8177 = _4466 ? _4732 : _8175;
    assign _8179 = _2813 ? _4732 : _8177;
    assign _8181 = _2799 ? _4732 : _8179;
    assign _8183 = _4484 ? _4732 : _8181;
    assign _285 = _8183;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _285;
    end
    assign _4464 = _2535 == f_lane0_out;
    assign _4465 = ~ _4464;
    assign _2692 = _2686 == _2012;
    assign _2689 = _2605 == _2686;
    assign _2680 = _2566[15:2];
    assign _2681 = { _3799,
                     _2680 };
    assign _2677 = _2566[15:1];
    assign _2678 = { _1853,
                     _2677 };
    assign _2682 = _2678 + _2681;
    assign _2674 = _2566[15:1];
    assign _2675 = { _1853,
                     _2674 };
    assign _2672 = _2265 & _2545;
    assign _2683 = _2672 ? _2682 : _2675;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2686 <= _2012;
        else
            _2686 <= _2683;
    end
    assign _2687 = g_ph == _2686;
    assign _2671 = ~ _2670;
    assign _2688 = _2671 & _2687;
    assign _2690 = _2664 ? _2689 : _2688;
    assign _2693 = _2555 ? _2692 : _2690;
    assign _9507 = ~ _2644;
    assign _9505 = ~ _5930;
    assign _9503 = ~ _2519;
    assign _9504 = _2545 & _9503;
    assign _9506 = _9504 & _9505;
    assign _9508 = _9506 & _9507;
    assign _9501 = ~ _7400;
    assign _9502 = g_hunt & _9501;
    assign _9509 = _9502 & _9508;
    assign _9510 = _2746 ? _9509 : _9500;
    assign _5948 = _5941 == _5947;
    assign _5949 = ~ _5948;
    assign _2743 = _2735[4:2];
    assign _9480 = g_run + _5951;
    assign _9481 = _5941 ? _9480 : _11122;
    assign _9476 = g_run + _5951;
    assign _9472 = _5941 == g_last;
    assign _9470 = g_run == _11122;
    assign _9471 = ~ _9470;
    assign _9473 = _9471 & _9472;
    assign _9477 = _9473 ? _9476 : _5951;
    assign _9468 = _2736 == _2149;
    assign _9482 = _9468 ? _9481 : _9477;
    assign _9483 = _5950 ? _9466 : _9482;
    assign _9462 = g_run + _5951;
    assign _9463 = _8157 ? _9462 : _11122;
    assign _9458 = g_run + _5951;
    assign _8186 = _5950 ? _8185 : _5941;
    assign _8184 = _2842 ? _8157 : g_last;
    assign _8185 = _2834 ? _8184 : g_last;
    assign _8187 = _2732 ? _8186 : _8185;
    assign _8189 = _2799 ? _4732 : _8187;
    assign _286 = _8189;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_last <= vdd;
        else
            g_last <= _286;
    end
    assign _5946 = ~ g_last;
    assign _5943 = _2736 == _2148;
    assign _5947 = _5943 ? _5946 : gnd;
    assign _8154 = _8146[7:7];
    assign _8153 = _8146[6:6];
    assign _8152 = _8146[5:5];
    assign _8151 = _8146[4:4];
    assign _8150 = _8146[3:3];
    assign _8149 = _8146[2:2];
    assign _8148 = _8146[1:1];
    assign _8144 = _8136[7:7];
    assign _8143 = _8136[6:6];
    assign _8142 = _8136[5:5];
    assign _8141 = _8136[4:4];
    assign _8140 = _8136[3:3];
    assign _8139 = _8136[2:2];
    assign _8138 = _8136[1:1];
    assign _8137 = _8136[0:0];
    assign _8145 = { _8137,
                     _8138,
                     _8139,
                     _8140,
                     _8141,
                     _8142,
                     _8143,
                     _8144 };
    assign _8146 = _8130 ? _8136 : _8145;
    assign _8147 = _8146[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _8155 = _8147;
        1:
            _8155 = _8148;
        2:
            _8155 = _8149;
        3:
            _8155 = _8150;
        4:
            _8155 = _8151;
        5:
            _8155 = _8152;
        6:
            _8155 = _8153;
        default:
            _8155 = _8154;
        endcase
    end
    assign _7424 = _2264[7:7];
    assign _8200 = _450[0:0];
    assign _8201 = ~ _8200;
    assign _8197 = 5'b01100;
    assign _8196 = _2215[4:0];
    assign _8198 = _8196 == _8197;
    assign _8193 = _2215[5:5];
    assign _8195 = _8193 == _1853;
    assign _8199 = _8195 & _8198;
    assign _8202 = _8199 & _8201;
    assign _8203 = _8202 ? _2132 : _8192;
    assign _8204 = _6127 ? _8203 : _8192;
    assign _287 = _8204;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8192 <= _2157;
        else
            _8192 <= _287;
    end
    assign _8215 = _450[0:0];
    assign _8216 = ~ _8215;
    assign _8212 = 5'b01101;
    assign _8211 = _2215[4:0];
    assign _8213 = _8211 == _8212;
    assign _8208 = _2215[5:5];
    assign _8210 = _8208 == _1853;
    assign _8214 = _8210 & _8213;
    assign _8217 = _8214 & _8216;
    assign _8218 = _8217 ? _2132 : _8207;
    assign _8219 = _6127 ? _8218 : _8207;
    assign _288 = _8219;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8207 <= _2157;
        else
            _8207 <= _288;
    end
    assign _8230 = _450[0:0];
    assign _8231 = ~ _8230;
    assign _8227 = 5'b01110;
    assign _8226 = _2215[4:0];
    assign _8228 = _8226 == _8227;
    assign _8223 = _2215[5:5];
    assign _8225 = _8223 == _1853;
    assign _8229 = _8225 & _8228;
    assign _8232 = _8229 & _8231;
    assign _8233 = _8232 ? _2132 : _8222;
    assign _8234 = _6127 ? _8233 : _8222;
    assign _289 = _8234;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8222 <= _2157;
        else
            _8222 <= _289;
    end
    assign _8245 = _450[0:0];
    assign _8246 = ~ _8245;
    assign _8242 = 5'b01111;
    assign _8241 = _2215[4:0];
    assign _8243 = _8241 == _8242;
    assign _8238 = _2215[5:5];
    assign _8240 = _8238 == _1853;
    assign _8244 = _8240 & _8243;
    assign _8247 = _8244 & _8246;
    assign _8248 = _8247 ? _2132 : _8237;
    assign _8249 = _6127 ? _8248 : _8237;
    assign _290 = _8249;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8237 <= _2157;
        else
            _8237 <= _290;
    end
    assign _8357 = { _8237,
                     _8222,
                     _8207,
                     _8192 };
    assign _8350 = g_crc[30:0];
    assign _8352 = { _8350,
                     _1853 };
    assign _8343 = g_crc[31:31];
    assign _8344 = _5941 ^ _8343;
    assign _8346 = _8344 ? _8319 : _2121;
    assign _8340 = g_crc[30:0];
    assign _8342 = { _8340,
                     _1853 };
    assign _8347 = _8342 ^ _8346;
    assign _8332 = g_cnt[5:0];
    assign _8337 = _8332 < _8336;
    assign _8338 = ~ _8337;
    assign _8327 = g_cnt[15:6];
    assign _8329 = _8327 == _2775;
    assign _8330 = ~ _8329;
    assign _8326 = ~ _7375;
    assign _8331 = _8326 | _8330;
    assign _8339 = _8331 | _8338;
    assign _8348 = _8339 ? _8347 : _8325;
    assign _8349 = _2773 ? _8348 : _8325;
    assign _8353 = _7419 ? _8352 : _8349;
    assign _8354 = _2746 ? _8353 : _8325;
    assign _8355 = _5950 ? _8325 : _8354;
    assign _8260 = _450[0:0];
    assign _8261 = ~ _8260;
    assign _8257 = 5'b01000;
    assign _8256 = _2215[4:0];
    assign _8258 = _8256 == _8257;
    assign _8253 = _2215[5:5];
    assign _8255 = _8253 == _1853;
    assign _8259 = _8255 & _8258;
    assign _8262 = _8259 & _8261;
    assign _8263 = _8262 ? _2132 : _8252;
    assign _8264 = _6127 ? _8263 : _8252;
    assign _291 = _8264;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8252 <= _2157;
        else
            _8252 <= _291;
    end
    assign _8275 = _450[0:0];
    assign _8276 = ~ _8275;
    assign _8272 = 5'b01001;
    assign _8271 = _2215[4:0];
    assign _8273 = _8271 == _8272;
    assign _8268 = _2215[5:5];
    assign _8270 = _8268 == _1853;
    assign _8274 = _8270 & _8273;
    assign _8277 = _8274 & _8276;
    assign _8278 = _8277 ? _2132 : _8267;
    assign _8279 = _6127 ? _8278 : _8267;
    assign _292 = _8279;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8267 <= _2157;
        else
            _8267 <= _292;
    end
    assign _8290 = _450[0:0];
    assign _8291 = ~ _8290;
    assign _8287 = 5'b01010;
    assign _8286 = _2215[4:0];
    assign _8288 = _8286 == _8287;
    assign _8283 = _2215[5:5];
    assign _8285 = _8283 == _1853;
    assign _8289 = _8285 & _8288;
    assign _8292 = _8289 & _8291;
    assign _8293 = _8292 ? _2132 : _8282;
    assign _8294 = _6127 ? _8293 : _8282;
    assign _293 = _8294;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8282 <= _2157;
        else
            _8282 <= _293;
    end
    assign _8305 = _450[0:0];
    assign _8306 = ~ _8305;
    assign _8302 = 5'b01011;
    assign _8301 = _2215[4:0];
    assign _8303 = _8301 == _8302;
    assign _8298 = _2215[5:5];
    assign _8300 = _8298 == _1853;
    assign _8304 = _8300 & _8303;
    assign _8307 = _8304 & _8306;
    assign _8308 = _8307 ? _2132 : _8297;
    assign _8309 = _6127 ? _8308 : _8297;
    assign _294 = _8309;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8297 <= _2157;
        else
            _8297 <= _294;
    end
    assign _8319 = { _8297,
                     _8282,
                     _8267,
                     _8252 };
    assign _8316 = g_crc[31:31];
    assign _8317 = _8157 ^ _8316;
    assign _8320 = _8317 ? _8319 : _2121;
    assign _8313 = g_crc[30:0];
    assign _8315 = { _8313,
                     _1853 };
    assign _8321 = _8315 ^ _8320;
    assign _8310 = g_crc[30:0];
    assign _8312 = { _8310,
                     _1853 };
    assign _8322 = g_data_left ? _8321 : _8312;
    assign _8323 = _2745 ? g_crc : _8322;
    assign _8324 = _2842 ? _8323 : g_crc;
    assign _8325 = _2834 ? _8324 : g_crc;
    assign _8356 = _2732 ? _8355 : _8325;
    assign _8358 = _2799 ? _8357 : _8356;
    assign _8360 = _4484 ? _2121 : _8358;
    assign _295 = _8360;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_crc <= _2121;
        else
            g_crc <= _295;
    end
    assign _7423 = g_crc[31:31];
    assign _7425 = _7423 ^ _7424;
    assign _8156 = g_data_left ? _8155 : _7425;
    assign _8157 = _2745 ? _5947 : _8156;
    assign _9454 = _8157 == g_last;
    assign _9452 = g_run == _11122;
    assign _9453 = ~ _9452;
    assign _9455 = _9453 & _9454;
    assign _9459 = _9455 ? _9458 : _5951;
    assign _9450 = _2736 == _2149;
    assign _9464 = _9450 ? _9463 : _9459;
    assign _9465 = _2842 ? _9464 : g_run;
    assign _2728 = f_strobes[7:7];
    assign _2727 = f_strobes[6:6];
    assign _2726 = f_strobes[5:5];
    assign _2725 = f_strobes[4:4];
    assign _2724 = f_strobes[3:3];
    assign _2723 = f_strobes[2:2];
    assign _2722 = f_strobes[1:1];
    assign _4444 = ~ _3190;
    assign _4437 = _3191 & _4436;
    assign _8956 = _4437 ? _3199 : g_ck_slot;
    assign _8392 = _3199 ? _8391 : _8363;
    assign _8393 = _3191 ? _8392 : _8363;
    assign _296 = _8393;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8363 <= _1853;
        else
            _8363 <= _296;
    end
    assign _8943 = ~ _8391;
    assign _8941 = ~ f_lane1_out;
    assign _8942 = _8391 ? f_lane1_out : _8941;
    assign _8396 = _5991 ? _8395 : _5982;
    assign _8394 = _3199 ? _8391 : g_last_0;
    assign _8395 = _3191 ? _8394 : g_last_0;
    assign _8397 = _3089 ? _8396 : _8395;
    assign _8399 = _3156 ? _4732 : _8397;
    assign _297 = _8399;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_last_0 <= vdd;
        else
            g_last_0 <= _297;
    end
    assign _5987 = ~ g_last_0;
    assign _5984 = _3093 == _2148;
    assign _5988 = _5984 ? _5987 : gnd;
    assign _8388 = _8380[7:7];
    assign _8387 = _8380[6:6];
    assign _8386 = _8380[5:5];
    assign _8385 = _8380[4:4];
    assign _8384 = _8380[3:3];
    assign _8383 = _8380[2:2];
    assign _8382 = _8380[1:1];
    assign _8378 = _8370[7:7];
    assign _8377 = _8370[6:6];
    assign _8376 = _8370[5:5];
    assign _8375 = _8370[4:4];
    assign _8374 = _8370[3:3];
    assign _8373 = _8370[2:2];
    assign _8372 = _8370[1:1];
    assign _8403 = _2357 ? _3651 : _8402;
    assign _298 = _8403;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8402 <= _2157;
        else
            _8402 <= _298;
    end
    assign _299 = _8402;
    assign _7029 = _6937 == _3771;
    assign _7030 = _6934 & _7029;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7031 <= _1865;
        else
            if (_7030)
                _7031 <= _6927;
    end
    assign _7023 = _6937 == _3765;
    assign _7024 = _6934 & _7023;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7025 <= _1865;
        else
            if (_7024)
                _7025 <= _6927;
    end
    assign _7017 = _6937 == _3759;
    assign _7018 = _6934 & _7017;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7019 <= _1865;
        else
            if (_7018)
                _7019 <= _6927;
    end
    assign _7011 = _6937 == _3753;
    assign _7012 = _6934 & _7011;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7013 <= _1865;
        else
            if (_7012)
                _7013 <= _6927;
    end
    assign _7005 = _6937 == _3747;
    assign _7006 = _6934 & _7005;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7007 <= _1865;
        else
            if (_7006)
                _7007 <= _6927;
    end
    assign _6999 = _6937 == _3741;
    assign _7000 = _6934 & _6999;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7001 <= _1865;
        else
            if (_7000)
                _7001 <= _6927;
    end
    assign _6993 = _6937 == _3735;
    assign _6994 = _6934 & _6993;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6995 <= _1865;
        else
            if (_6994)
                _6995 <= _6927;
    end
    assign _6987 = _6937 == _3729;
    assign _6988 = _6934 & _6987;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6989 <= _1865;
        else
            if (_6988)
                _6989 <= _6927;
    end
    assign _6981 = _6937 == _3723;
    assign _6982 = _6934 & _6981;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6983 <= _1865;
        else
            if (_6982)
                _6983 <= _6927;
    end
    assign _6975 = _6937 == _3717;
    assign _6976 = _6934 & _6975;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6977 <= _1865;
        else
            if (_6976)
                _6977 <= _6927;
    end
    assign _6969 = _6937 == _3711;
    assign _6970 = _6934 & _6969;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6971 <= _1865;
        else
            if (_6970)
                _6971 <= _6927;
    end
    assign _6963 = _6937 == _3705;
    assign _6964 = _6934 & _6963;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6965 <= _1865;
        else
            if (_6964)
                _6965 <= _6927;
    end
    assign _6957 = _6937 == _3699;
    assign _6958 = _6934 & _6957;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6959 <= _1865;
        else
            if (_6958)
                _6959 <= _6927;
    end
    assign _6951 = _6937 == _3693;
    assign _6952 = _6934 & _6951;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6953 <= _1865;
        else
            if (_6952)
                _6953 <= _6927;
    end
    assign _6945 = _6937 == _3687;
    assign _6946 = _6934 & _6945;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6947 <= _1865;
        else
            if (_6946)
                _6947 <= _6927;
    end
    assign _8405 = _6937 + _3687;
    assign _8406 = _6934 ? _8405 : _6937;
    assign _300 = _8406;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6937 <= _1861;
        else
            _6937 <= _300;
    end
    assign _6939 = _6937 == _1861;
    assign _6940 = _6934 & _6939;
    assign _8643 = g_byte[7:1];
    assign _8644 = { _5941,
                     _8643 };
    assign _8641 = g_byte[6:0];
    assign _8642 = { _8641,
                     _5941 };
    assign _8130 = _2264[5:5];
    assign _8645 = _8130 ? _8644 : _8642;
    assign _8646 = _2786 ? _8645 : _8640;
    assign _8647 = _2773 ? _8646 : _8640;
    assign _8648 = _2746 ? _8647 : _8640;
    assign _8649 = _5950 ? _8640 : _8648;
    assign _3650 = _505[127:120];
    assign _3649 = _505[119:112];
    assign _3648 = _505[111:104];
    assign _3647 = _505[103:96];
    assign _3646 = _505[95:88];
    assign _3645 = _505[87:80];
    assign _3644 = _505[79:72];
    assign _3643 = _505[71:64];
    assign _3642 = _505[63:56];
    assign _3641 = _505[55:48];
    assign _3640 = _505[47:40];
    assign _3639 = _505[39:32];
    assign _3638 = _505[31:24];
    assign _3637 = _505[23:16];
    assign _3636 = _505[15:8];
    assign _3635 = _505[7:0];
    assign _2456 = f_pkt_addr0[11:0];
    assign _8407 = f_pkt_addr0[11:0];
    assign _8408 = f_pkt_acc0 ? _8407 : f_pkt_wa0;
    assign _301 = _8408;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wa0 <= _2164;
        else
            f_pkt_wa0 <= _301;
    end
    assign _2457 = f_pkt_tx_req0 ? _2456 : f_pkt_wa0;
    assign _2450 = f_pkt_addr1[11:0];
    assign _8409 = f_pkt_addr1[11:0];
    assign _8410 = f_pkt_acc1 ? _8409 : f_pkt_wa1;
    assign _302 = _8410;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wa1 <= _2164;
        else
            f_pkt_wa1 <= _302;
    end
    assign _2451 = f_pkt_tx_req1 ? _2450 : f_pkt_wa1;
    assign _8411 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _303 = _8411;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_wa <= _2164;
        else
            f_tb_wa <= _303;
    end
    assign _2445 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3295 = ~ f_sweeping;
    assign _8436 = 12'b000000000001;
    assign _8437 = _8421 + _8436;
    assign _8438 = _8435 ? _8437 : _8426;
    assign _8439 = _6009 ? _8438 : _8426;
    assign _8425 = _8423 + _8436;
    assign _8426 = _8418 ? _8425 : _8421;
    assign _8440 = _6004 ? _8439 : _8426;
    assign _304 = _8440;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8421 <= _2164;
        else
            _8421 <= _304;
    end
    assign _8444 = _8435 ? _8421 : _8443;
    assign _8445 = _6009 ? _8444 : _8443;
    assign _8422 = _2215[11:8];
    assign _8423 = { _8422,
                     _2132 };
    assign _8441 = _2215[11:0];
    assign _8442 = _3274 ? _8441 : _3287;
    assign _8443 = _8418 ? _8423 : _8442;
    assign _8446 = _6004 ? _8445 : _8443;
    assign _305 = _8446;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3287 <= _2164;
        else
            _3287 <= _305;
    end
    assign _3288 = { gnd,
                     _3287 };
    assign _3289 = _3288 < _2315;
    assign _3290 = _3284 & _3289;
    assign _8452 = _8435 ? _1853 : _8450;
    assign _8453 = _6009 ? _8452 : _8450;
    assign _8448 = _3274 ? _4732 : _3284;
    assign _8450 = _8418 ? _1853 : _8448;
    assign _8454 = _6004 ? _8453 : _8450;
    assign _306 = _8454;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3284 <= _1853;
        else
            _3284 <= _306;
    end
    assign _8455 = _3296 ? _3284 : _3323;
    assign _307 = _8455;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3323 <= _1853;
        else
            _3323 <= _307;
    end
    assign _8456 = ~ _3323;
    assign _8457 = f_pkt_gh & _8456;
    assign _308 = _8457;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3628 <= _1853;
        else
            _3628 <= _308;
    end
    assign _3315 = ~ f_tb_rv;
    assign _3313 = ~ f_tb_wv;
    assign _3314 = _3264 & _3313;
    assign _3316 = _3314 & _3315;
    assign f_pkt_gh = _3316 & f_pkt_host_v;
    assign _8464 = f_pkt_gh ? _1853 : f_pkt_host_v;
    assign _8466 = _3296 ? _4732 : _8464;
    assign _8468 = f_spec_we ? _1853 : _8466;
    assign _309 = _8468;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_host_v <= _1853;
        else
            f_pkt_host_v <= _309;
    end
    assign _8469 = f_pkt_host_v | _3628;
    assign _310 = _8469;
    assign _3291 = _310 | _3290;
    assign _3292 = _3281 & _3291;
    assign _3293 = ~ _3292;
    assign _8473 = _2108 ? _1853 : _8471;
    assign _8474 = _6009 ? _8473 : _8471;
    assign _8471 = _8418 ? _4732 : _8433;
    assign _8475 = _6004 ? _8474 : _8471;
    assign _311 = _8475;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8433 <= _1853;
        else
            _8433 <= _311;
    end
    assign _8434 = ~ _8433;
    assign _8429 = _2116 == _4693;
    assign _8427 = _2108 & _2113;
    assign _8430 = _8427 & _8429;
    assign _8435 = _8430 & _8434;
    assign _8482 = _8435 ? _4732 : _8480;
    assign _8483 = _6009 ? _8482 : _8480;
    assign _3273 = _2116 == _4693;
    assign _3274 = _2115 & _3273;
    assign _8478 = _3274 ? _4732 : _1853;
    assign _8417 = _2116 == _4693;
    assign _8413 = _2106 == _2149;
    assign _8414 = _2103 & _8413;
    assign _8415 = _8414 & _2113;
    assign _8418 = _8415 & _8417;
    assign _8480 = _8418 ? _4732 : _8478;
    assign _8484 = _6004 ? _8483 : _8480;
    assign _312 = _8484;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3281 <= _1853;
        else
            _3281 <= _312;
    end
    assign _3294 = _3281 & _3293;
    assign _3296 = _3294 & _3295;
    assign _8485 = _3296 ? _3287 : _2403;
    assign _313 = _8485;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2403 <= _2164;
        else
            _2403 <= _313;
    end
    assign _8506 = f_tb_rd ? _1853 : f_tb_rv;
    assign _8508 = _8074 ? _4732 : _8506;
    assign _8510 = f_cmp_ptr ? _1853 : _8508;
    assign _8493 = f_cmp_ptr ? _4732 : f_tb_moved;
    assign _8495 = f_cmp_ask ? _1853 : _8493;
    assign _8497 = _6403 ? _1853 : _8495;
    assign _314 = _8497;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_moved <= _1853;
        else
            f_tb_moved <= _314;
    end
    assign _8490 = f_cmp_ptr | f_tb_moved;
    assign _8502 = f_cmp_run & _8501;
    assign f_cmp_fire = _8502;
    assign _8486 = f_cmp_fire & _3249;
    assign f_cmp_ask = _8486 & _8490;
    assign _8512 = f_cmp_ask ? _4732 : _8510;
    assign _8514 = _8504 ? _1853 : _8512;
    assign _8515 = _6403 ? _3229 : _8514;
    assign _316 = _8515;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_rv <= _1853;
        else
            f_tb_rv <= _316;
    end
    assign _8536 = f_tb_wr ? _1853 : f_tb_wv;
    assign f_tb_wr = _3264 & f_tb_wv;
    assign _3258 = ~ f_tb_wv;
    assign _3266 = _3258 | f_tb_wr;
    assign _2435 = _2415 < _3711;
    assign _2436 = ~ _2435;
    assign _2432 = _2415 < _3717;
    assign _2433 = ~ _2432;
    assign _2429 = _2415 < _3723;
    assign _2430 = ~ _2429;
    assign _2426 = _2415 < _3729;
    assign _2427 = ~ _2426;
    assign _2423 = _2415 < _3735;
    assign _2424 = ~ _2423;
    assign _2420 = _2415 < _3741;
    assign _2421 = ~ _2420;
    assign _2415 = _2414[3:0];
    assign _2417 = _2415 < _3747;
    assign _2418 = ~ _2417;
    assign _2438 = { _2418,
                     _2421,
                     _2424,
                     _2427,
                     _2430,
                     _2433,
                     _2436,
                     _3771 };
    assign _2410 = 11'b00000000000;
    assign _8524 = f_tb_ptr[2:0];
    assign _8525 = { _8524,
                     f_cmp_res };
    assign _8518 = f_tb_ptr[2:0];
    assign _8519 = { _8518,
                     f_rx_sr };
    assign _8516 = 11'b00000000001;
    assign _8517 = f_tb_ptr + _8516;
    assign _8520 = f_tb_addr ? _8519 : _8517;
    assign _8522 = f_tb_home ? _2410 : _8520;
    assign _8523 = _8074 ? _8522 : f_tb_ptr;
    assign _8526 = f_cmp_ptr ? _8525 : _8523;
    assign _8528 = _6403 ? _2410 : _8526;
    assign _317 = _8528;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_ptr <= _2410;
        else
            f_tb_ptr <= _317;
    end
    assign _2439 = f_tb_ptr & _2438;
    assign _2440 = { gnd,
                     _2439 };
    assign _8532 = ~ _523;
    assign _8530 = _2215 == _6156;
    assign _8531 = _4670 & _8530;
    assign _8533 = _8531 & _8532;
    assign _8534 = _8533 ? _2132 : _2406;
    assign _318 = _8534;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2406 <= _2157;
        else
            _2406 <= _318;
    end
    assign _2408 = { _2406,
                     _1861 };
    assign f_tb_addr_now = _2408 | _2440;
    assign _3254 = { gnd,
                     f_tb_addr_now };
    assign _3255 = _3254 < _2315;
    assign _3256 = ~ _3255;
    assign _3251 = _2414[4:4];
    assign _3252 = ~ _3251;
    assign _3250 = f_tb_store & _3249;
    assign _3253 = _3250 & _3252;
    assign _3257 = _3253 & _3256;
    assign f_tb_acc = _3257 & _3266;
    assign _8538 = f_tb_acc ? _4732 : _8536;
    assign _8540 = f_spec_we ? _1853 : _8538;
    assign _319 = _8540;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_wv <= _1853;
        else
            f_tb_wv <= _319;
    end
    assign _2400 = f_tb_wv | f_tb_rv;
    assign _2446 = _2400 ? _2445 : _2403;
    assign _2383 = f_pkt_addr1 < _2315;
    assign _2384 = ~ _2383;
    assign _2378 = { gnd,
                     _2362 };
    assign _8548 = _450[1:1];
    assign _8549 = ~ _8548;
    assign _8545 = 5'b11000;
    assign _8544 = _2215[4:0];
    assign _8546 = _8544 == _8545;
    assign _8541 = _2215[5:5];
    assign _8543 = _8541 == _4732;
    assign _8547 = _8543 & _8546;
    assign _8550 = _8547 & _8549;
    assign _8551 = _8550 ? _2132 : _2375;
    assign _8552 = _6127 ? _8551 : _2375;
    assign _320 = _8552;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2375 <= _2157;
        else
            _2375 <= _320;
    end
    assign _8560 = _450[1:1];
    assign _8561 = ~ _8560;
    assign _8557 = 5'b11001;
    assign _8556 = _2215[4:0];
    assign _8558 = _8556 == _8557;
    assign _8553 = _2215[5:5];
    assign _8555 = _8553 == _4732;
    assign _8559 = _8555 & _8558;
    assign _8562 = _8559 & _8561;
    assign _8563 = _8562 ? _2132 : _2371;
    assign _8564 = _6127 ? _8563 : _2371;
    assign _321 = _8564;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2371 <= _2157;
        else
            _2371 <= _321;
    end
    assign _2372 = _2371[3:0];
    assign _2376 = { _2372,
                     _2375 };
    assign _2377 = { gnd,
                     _2376 };
    assign f_pkt_addr1 = _2377 + _2378;
    assign _2380 = f_pkt_addr1[12:12];
    assign _2381 = ~ _2380;
    assign _8572 = _450[1:1];
    assign _8573 = ~ _8572;
    assign _8569 = 5'b11010;
    assign _8568 = _2215[4:0];
    assign _8570 = _8568 == _8569;
    assign _8565 = _2215[5:5];
    assign _8567 = _8565 == _4732;
    assign _8571 = _8567 & _8570;
    assign _8574 = _8571 & _8573;
    assign _8575 = _8574 ? _2132 : _2366;
    assign _8576 = _6127 ? _8575 : _2366;
    assign _322 = _8576;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2366 <= _2157;
        else
            _2366 <= _322;
    end
    assign _2363 = _2332[3:0];
    assign _2367 = { _2363,
                     _2366 };
    assign _8595 = _2362 + _8436;
    assign _8592 = _2362 + _8436;
    assign _8590 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8593 = _8590 ? _8592 : _2362;
    assign _2387 = _2333 & _2337;
    assign _2391 = _2387 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2391;
    assign _8578 = f_pkt_wr1 ? _1853 : f_pkt_wv1;
    assign _8580 = f_pkt_acc1 ? _4732 : _8578;
    assign _8582 = f_spec_we ? _1853 : _8580;
    assign _323 = _8582;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wv1 <= _1853;
        else
            f_pkt_wv1 <= _323;
    end
    assign _3220 = ~ f_pkt_wv1;
    assign _3222 = _3220 | f_pkt_wr1;
    assign _3218 = _2333 & _2337;
    assign f_pkt_push1 = _3217 & _3218;
    assign _3223 = f_pkt_push1 & _3222;
    assign f_pkt_acc1 = _3223 & _2385;
    assign _8596 = f_pkt_acc1 ? _8595 : _8593;
    assign _8598 = _8589 ? _2164 : _8596;
    assign _324 = _8598;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2362 <= _2164;
        else
            _2362 <= _324;
    end
    assign _2368 = _2362 < _2367;
    assign _2382 = _2368 & _2381;
    assign _2385 = _2382 & _2384;
    assign _8623 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8625 = _8589 ? _1853 : _8623;
    assign _8627 = _8622 ? _1853 : _8625;
    assign _325 = _8627;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2357 <= _1853;
        else
            _2357 <= _325;
    end
    assign _2358 = ~ _2357;
    assign _2353 = ~ _2352;
    assign _8629 = _8589 ? _4732 : _2342;
    assign _8631 = _8622 ? _1853 : _8629;
    assign _326 = _8631;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2342 <= _1853;
        else
            _2342 <= _326;
    end
    assign _2338 = ~ _2337;
    assign _2339 = _2333 & _2338;
    assign _2343 = _2339 & _2342;
    assign _2349 = _2343 & _2348;
    assign _2354 = _2349 & _2353;
    assign _2359 = _2354 & _2358;
    assign f_pkt_tx_req1 = _2359 & _2385;
    assign _2392 = f_pkt_tx_req1 | _2391;
    assign _2327 = f_pkt_tx_req0 | _2324;
    assign _2328 = ~ _2327;
    assign _2329 = _2257 & _2328;
    assign f_pkt_g1 = _2329 & _2392;
    assign _2452 = f_pkt_g1 ? _2451 : _2446;
    assign _2458 = f_pkt_g0 ? _2457 : _2452;
    assign _8632 = _2458[3:0];
    assign _327 = _8632;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3634 <= _1861;
        else
            _3634 <= _327;
    end
    always @* begin
        case (_3634)
        0:
            _3651 = _3635;
        1:
            _3651 = _3636;
        2:
            _3651 = _3637;
        3:
            _3651 = _3638;
        4:
            _3651 = _3639;
        5:
            _3651 = _3640;
        6:
            _3651 = _3641;
        7:
            _3651 = _3642;
        8:
            _3651 = _3643;
        9:
            _3651 = _3644;
        10:
            _3651 = _3645;
        11:
            _3651 = _3646;
        12:
            _3651 = _3647;
        13:
            _3651 = _3648;
        14:
            _3651 = _3649;
        default:
            _3651 = _3650;
        endcase
    end
    assign _8636 = _2285 ? _3651 : _8635;
    assign _328 = _8636;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8635 <= _2157;
        else
            _8635 <= _328;
    end
    assign _329 = _8635;
    assign _8131 = ~ _2265;
    assign _8132 = _2261 & _8131;
    assign _8133 = _8132 ? _329 : _7033;
    assign _8135 = _5845 ? _2155 : _8133;
    assign _8136 = _5833 ? _8135 : g_byte;
    assign _8637 = g_data_left ? _8136 : g_byte;
    assign _8638 = _2745 ? g_byte : _8637;
    assign _8639 = _2842 ? _8638 : g_byte;
    assign _8640 = _2834 ? _8639 : g_byte;
    assign _8650 = _2732 ? _8649 : _8640;
    assign _330 = _8650;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_byte <= _2157;
        else
            g_byte <= _330;
    end
    assign _8658 = _8657 ? g_byte_0 : _8655;
    assign _8656 = _8652 ? g_byte_0 : _8655;
    assign _8659 = _5666 ? _8658 : _8656;
    assign _331 = _8659;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8655 <= _2157;
        else
            _8655 <= _331;
    end
    assign _8735 = _5647 ? _8655 : g_byte_0;
    assign _8667 = _8666 ? f_eng_d : _8664;
    assign _8665 = _8661 ? f_eng_d : _8664;
    assign _8668 = _5725 ? _8667 : _8665;
    assign _8669 = _338 ? _8664 : _8668;
    assign _332 = _8669;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8664 <= _2157;
        else
            _8664 <= _332;
    end
    assign _6907 = f_rx_sr[0:0];
    assign _6909 = { _6907,
                     _2144 };
    assign _6905 = f_rx_sr[7:7];
    assign _6906 = { _2144,
                     _6905 };
    assign _6910 = f_rx_msb ? _6909 : _6906;
    assign _6900 = f_rx_sr[1:0];
    assign _6902 = { _6900,
                     _3598 };
    assign _6898 = f_rx_sr[7:6];
    assign _6899 = { _3598,
                     _6898 };
    assign _6903 = f_rx_msb ? _6902 : _6899;
    assign _6893 = f_rx_sr[2:0];
    assign _6895 = { _6893,
                     _11082 };
    assign _6891 = f_rx_sr[7:5];
    assign _6892 = { _11082,
                     _6891 };
    assign _6896 = f_rx_msb ? _6895 : _6892;
    assign _6886 = f_rx_sr[3:0];
    assign _6888 = { _6886,
                     _1861 };
    assign _6884 = f_rx_sr[7:4];
    assign _6885 = { _1861,
                     _6884 };
    assign _6889 = f_rx_msb ? _6888 : _6885;
    assign _6879 = f_rx_sr[4:0];
    assign _6881 = { _6879,
                     _11122 };
    assign _6877 = f_rx_sr[7:3];
    assign _6878 = { _11122,
                     _6877 };
    assign _6882 = f_rx_msb ? _6881 : _6878;
    assign _6872 = f_rx_sr[5:0];
    assign _6874 = { _6872,
                     _3799 };
    assign _6870 = f_rx_sr[7:2];
    assign _6871 = { _3799,
                     _6870 };
    assign _6875 = f_rx_msb ? _6874 : _6871;
    assign _6865 = f_rx_sr[6:0];
    assign _6867 = { _6865,
                     _1853 };
    assign _6863 = f_rx_sr[7:1];
    assign _6864 = { _1853,
                     _6863 };
    assign _6868 = f_rx_msb ? _6867 : _6864;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8684 <= _1853;
        else
            _8684 <= x_o15;
    end
    assign _8673 = f_a_rx_op == _2149;
    assign _8675 = _8673 ? _4732 : f_rx_msb;
    assign _8671 = f_a_rx_op == _2148;
    assign _8677 = _8671 ? _1853 : _8675;
    assign _8678 = f_act_en ? _8677 : f_rx_msb;
    assign _333 = _8678;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o15 <= _1853;
        else
            x_o15 <= _333;
    end
    assign _8685 = _551 ? _8684 : x_o15;
    assign f_rx_msb = _8685;
    assign _6861 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6859 = f_rx_n[2:0];
    assign _6860 = _11122 - _6859;
    always @* begin
        case (_6860)
        0:
            _6911 = _6861;
        1:
            _6911 = _6868;
        2:
            _6911 = _6875;
        3:
            _6911 = _6882;
        4:
            _6911 = _6889;
        5:
            _6911 = _6896;
        6:
            _6911 = _6903;
        default:
            _6911 = _6910;
        endcase
    end
    assign _6912 = f_partial ? _6911 : f_rx_sr;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_eng_d <= _2157;
        else
            f_eng_d <= _6912;
    end
    assign _8666 = f_eng_wait & f_eng_push;
    assign _8725 = _8666 ? f_eng_wait : _1853;
    assign _8660 = ~ f_eng_wait;
    assign _8661 = _8660 & f_eng_push;
    assign _8723 = _8661 ? _4732 : f_eng_wait;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8712 <= _1861;
        else
            _8712 <= x_o14;
    end
    assign _8701 = _8699[3:0];
    assign _8696 = 5'b00100;
    assign _8695 = 5'b00010;
    always @* begin
        case (_7560)
        0:
            _8698 = _3603;
        1:
            _8698 = _8695;
        2:
            _8698 = _8696;
        default:
            _8698 = _8257;
        endcase
    end
    assign _8693 = { gnd,
                     f_rx_n };
    assign _8699 = _8693 + _8698;
    assign _8700 = _8257 < _8699;
    assign _8703 = _8700 ? _3729 : _8701;
    assign _8689 = f_a_rx_op == _3817;
    assign _8691 = _8689 ? _1861 : f_rx_n;
    assign _8687 = f_a_rx_op == _2149;
    assign _8704 = _8687 ? _8703 : _8691;
    assign _8686 = f_a_rx_op == _2148;
    assign _8705 = _8686 ? _8703 : _8704;
    assign _8706 = f_act_en ? _8705 : f_rx_n;
    assign _335 = _8706;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o14 <= _1861;
        else
            x_o14 <= _335;
    end
    assign _8713 = _551 ? _8712 : x_o14;
    assign f_rx_n = _8713;
    assign _5711 = f_rx_n == _1861;
    assign _5712 = ~ _5711;
    assign _5707 = f_w_rx_pin[0:0];
    assign _5706 = ~ f_entry_now;
    assign f_partial = _5706 & _5707;
    assign _5709 = ~ f_partial;
    assign _5713 = _5709 | _5712;
    assign _5704 = ~ f_tb_store;
    assign _5702 = f_a_rx_op == _3817;
    assign _5703 = f_act_en & _5702;
    assign _5705 = _5703 & _5704;
    assign _5714 = _5705 & _5713;
    assign _5715 = _5714 & _1053;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_eng_push <= _1853;
        else
            f_eng_push <= _5715;
    end
    assign _5724 = f_eng_wait | f_eng_push;
    assign _5721 = _5647 | _5662;
    assign _5722 = ~ _5721;
    assign _5720 = ~ _5615;
    assign _5723 = _5720 & _5722;
    assign _5725 = _5723 & _5724;
    assign _8726 = _5725 ? _8725 : _8723;
    assign _1050 = _1037[1:1];
    assign _1051 = _1050 ^ f_slot;
    assign _1052 = _551 & _1051;
    assign _1053 = ~ _1052;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8720 <= _1853;
        else
            _8720 <= _1053;
    end
    assign _7231 = _2048[6:6];
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8716 <= _1853;
        else
            _8716 <= f_viol_now;
    end
    assign _337 = _8716;
    assign _8717 = _337 & _7231;
    assign _8721 = _8717 & _8720;
    assign _338 = _8721;
    assign _8728 = _338 ? _1853 : _8726;
    assign _339 = _8728;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_eng_wait <= _1853;
        else
            f_eng_wait <= _339;
    end
    assign _8734 = f_eng_wait ? _8664 : f_eng_d;
    assign _8657 = _5647 & _5662;
    assign _8732 = _8657 ? _5647 : _1853;
    assign _5657 = _1037[3:3];
    assign _5656 = _1037[0:0];
    assign _5658 = _5656 ^ _5657;
    assign _5659 = _551 & _5658;
    assign _5660 = ~ _5659;
    assign _5652 = _1037[3:3];
    assign _5651 = _1037[1:1];
    assign _5653 = _5651 ^ _5652;
    assign _5654 = _551 & _5653;
    assign _5655 = ~ _5654;
    assign _5661 = _5603 ? _5660 : _5655;
    assign _5648 = _2333 & _2337;
    assign _5649 = ~ _5648;
    assign _3212 = ~ g_rx_push;
    assign _3206 = g_bitpos_0 + _5951;
    assign _3201 = ~ _3102;
    assign g_tx_bit_0 = _3191 & _3199;
    assign _3202 = g_tx_bit_0 & _3201;
    assign _3203 = _3202 & g_data_left_0;
    assign _3204 = _3143 | _3203;
    assign _3207 = _3204 ? _3206 : g_bitpos_0;
    assign _3209 = _3207 == _11122;
    assign _3210 = ~ _3209;
    assign _3172 = ~ _3157;
    assign _3171 = _3170 & _2337;
    assign _3173 = _3171 & _3172;
    assign _3211 = _3173 & _3210;
    assign _3213 = _3211 & _3212;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3216 <= _1853;
        else
            _3216 <= _3213;
    end
    assign _3158 = _3156 & _3157;
    assign _3159 = ~ _3158;
    assign _3148 = g_bitpos_0 == _4693;
    assign g_rx_push = _3143 & _3148;
    assign _3160 = g_rx_push & _3159;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_push_r <= _1853;
        else
            g_push_r <= _3160;
    end
    assign _3217 = g_push_r | _3216;
    assign _5650 = _3217 & _5649;
    assign _5662 = _5650 & _5661;
    assign _8651 = ~ _5647;
    assign _8652 = _8651 & _5662;
    assign _8730 = _8652 ? _4732 : _5647;
    assign _8733 = _5666 ? _8732 : _8730;
    assign _340 = _8733;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5647 <= _1853;
        else
            _5647 <= _340;
    end
    assign _5665 = _5647 | _5662;
    assign _5664 = ~ _5615;
    assign _5666 = _5664 & _5665;
    assign _8736 = _5666 ? _8735 : _8734;
    assign _8737 = _5615 ? g_byte : _8736;
    assign _341 = _8737;
    assign _342 = _341;
    assign _6926 = { gnd,
                     _342 };
    assign _8738 = _8123 ? _2132 : _6924;
    assign _343 = _8738;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6924 <= _2157;
        else
            _6924 <= _343;
    end
    assign _8739 = _2215[15:15];
    assign _8122 = _2116 == _4696;
    assign _8123 = _2115 & _8122;
    assign _8740 = _8123 ? _8739 : _6921;
    assign _344 = _8740;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6921 <= _1853;
        else
            _6921 <= _344;
    end
    assign _6925 = { _6921,
                     _6924 };
    assign _6927 = _407 ? _6926 : _6925;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6941 <= _1865;
        else
            if (_6940)
                _6941 <= _6927;
    end
    assign _8745 = _6918 + _3687;
    assign _8742 = ~ f_tx_empty;
    assign _5884 = ~ _2337;
    assign _5885 = _2333 & _5884;
    assign _5886 = ~ _5885;
    assign _5887 = _5883 & _5886;
    assign _5877 = ~ _2265;
    assign _5878 = _2261 & _5877;
    assign _5879 = ~ _5878;
    assign _5880 = _5876 & _5879;
    assign _5888 = _5880 | _5887;
    assign _1038 = _1037[0:0];
    assign _1043 = _1038 ^ f_slot;
    assign _1044 = _551 & _1043;
    assign _1045 = ~ _1044;
    assign _5825 = ~ f_tb_load;
    assign _5806 = f_a_tx_op == _2149;
    assign _5801 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _5801 : _5800;
    assign _5804 = f_a_tx_op == _2148;
    assign _5807 = _5804 | _5806;
    assign _5808 = f_act_en & _5807;
    assign _5826 = _5808 & _5825;
    assign _5827 = _5826 & _1045;
    assign _8741 = _5827 | _5888;
    assign _345 = _8741;
    assign _8743 = _345 & _8742;
    assign _8746 = _8743 ? _8745 : _6918;
    assign _346 = _8746;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6918 <= _1861;
        else
            _6918 <= _346;
    end
    always @* begin
        case (_6918)
        0:
            _7032 = _6941;
        1:
            _7032 = _6947;
        2:
            _7032 = _6953;
        3:
            _7032 = _6959;
        4:
            _7032 = _6965;
        5:
            _7032 = _6971;
        6:
            _7032 = _6977;
        7:
            _7032 = _6983;
        8:
            _7032 = _6989;
        9:
            _7032 = _6995;
        10:
            _7032 = _7001;
        11:
            _7032 = _7007;
        12:
            _7032 = _7013;
        13:
            _7032 = _7019;
        14:
            _7032 = _7025;
        default:
            _7032 = _7031;
        endcase
    end
    assign _7033 = _7032[7:0];
    assign _8365 = ~ _2337;
    assign _8366 = _2333 & _8365;
    assign _8367 = _8366 ? _299 : _7033;
    assign _8369 = _5863 ? _2155 : _8367;
    assign _8753 = g_byte_0[7:1];
    assign _8754 = { _5982,
                     _8753 };
    assign _8751 = g_byte_0[6:0];
    assign _8752 = { _8751,
                     _5982 };
    assign _8755 = _8364 ? _8754 : _8752;
    assign _8756 = _3143 ? _8755 : _8750;
    assign _8757 = _3130 ? _8756 : _8750;
    assign _8758 = _3103 ? _8757 : _8750;
    assign _8759 = _5991 ? _8750 : _8758;
    assign _8747 = g_data_left_0 ? _8370 : g_byte_0;
    assign _8748 = _3102 ? g_byte_0 : _8747;
    assign _8749 = _3199 ? _8748 : g_byte_0;
    assign _8750 = _3191 ? _8749 : g_byte_0;
    assign _8760 = _3089 ? _8759 : _8750;
    assign _347 = _8760;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_byte_0 <= _2157;
        else
            g_byte_0 <= _347;
    end
    assign _8370 = _5851 ? _8369 : g_byte_0;
    assign _8371 = _8370[0:0];
    assign _8379 = { _8371,
                     _8372,
                     _8373,
                     _8374,
                     _8375,
                     _8376,
                     _8377,
                     _8378 };
    assign _8364 = _2336[5:5];
    assign _8380 = _8364 ? _8370 : _8379;
    assign _8381 = _8380[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _8389 = _8381;
        1:
            _8389 = _8382;
        2:
            _8389 = _8383;
        3:
            _8389 = _8384;
        4:
            _8389 = _8385;
        5:
            _8389 = _8386;
        6:
            _8389 = _8387;
        default:
            _8389 = _8388;
        endcase
    end
    assign _7326 = _2336[7:7];
    assign _8771 = _450[1:1];
    assign _8772 = ~ _8771;
    assign _8767 = _2215[4:0];
    assign _8769 = _8767 == _8197;
    assign _8764 = _2215[5:5];
    assign _8766 = _8764 == _4732;
    assign _8770 = _8766 & _8769;
    assign _8773 = _8770 & _8772;
    assign _8774 = _8773 ? _2132 : _8763;
    assign _8775 = _6127 ? _8774 : _8763;
    assign _348 = _8775;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8763 <= _2157;
        else
            _8763 <= _348;
    end
    assign _8786 = _450[1:1];
    assign _8787 = ~ _8786;
    assign _8782 = _2215[4:0];
    assign _8784 = _8782 == _8212;
    assign _8779 = _2215[5:5];
    assign _8781 = _8779 == _4732;
    assign _8785 = _8781 & _8784;
    assign _8788 = _8785 & _8787;
    assign _8789 = _8788 ? _2132 : _8778;
    assign _8790 = _6127 ? _8789 : _8778;
    assign _349 = _8790;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8778 <= _2157;
        else
            _8778 <= _349;
    end
    assign _8801 = _450[1:1];
    assign _8802 = ~ _8801;
    assign _8797 = _2215[4:0];
    assign _8799 = _8797 == _8227;
    assign _8794 = _2215[5:5];
    assign _8796 = _8794 == _4732;
    assign _8800 = _8796 & _8799;
    assign _8803 = _8800 & _8802;
    assign _8804 = _8803 ? _2132 : _8793;
    assign _8805 = _6127 ? _8804 : _8793;
    assign _350 = _8805;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8793 <= _2157;
        else
            _8793 <= _350;
    end
    assign _8816 = _450[1:1];
    assign _8817 = ~ _8816;
    assign _8812 = _2215[4:0];
    assign _8814 = _8812 == _8242;
    assign _8809 = _2215[5:5];
    assign _8811 = _8809 == _4732;
    assign _8815 = _8811 & _8814;
    assign _8818 = _8815 & _8817;
    assign _8819 = _8818 ? _2132 : _8808;
    assign _8820 = _6127 ? _8819 : _8808;
    assign _351 = _8820;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8808 <= _2157;
        else
            _8808 <= _351;
    end
    assign _8928 = { _8808,
                     _8793,
                     _8778,
                     _8763 };
    assign _8921 = g_crc_0[30:0];
    assign _8923 = { _8921,
                     _1853 };
    assign _8914 = g_crc_0[31:31];
    assign _8915 = _5982 ^ _8914;
    assign _8917 = _8915 ? _8890 : _2121;
    assign _8911 = g_crc_0[30:0];
    assign _8913 = { _8911,
                     _1853 };
    assign _8918 = _8913 ^ _8917;
    assign _8903 = g_cnt_0[5:0];
    assign _8908 = _8903 < _8907;
    assign _8909 = ~ _8908;
    assign _8898 = g_cnt_0[15:6];
    assign _8900 = _8898 == _2775;
    assign _8901 = ~ _8900;
    assign _8897 = ~ _7261;
    assign _8902 = _8897 | _8901;
    assign _8910 = _8902 | _8909;
    assign _8919 = _8910 ? _8918 : _8896;
    assign _8920 = _3130 ? _8919 : _8896;
    assign _8924 = _7321 ? _8923 : _8920;
    assign _8925 = _3103 ? _8924 : _8896;
    assign _8926 = _5991 ? _8896 : _8925;
    assign _8831 = _450[1:1];
    assign _8832 = ~ _8831;
    assign _8827 = _2215[4:0];
    assign _8829 = _8827 == _8257;
    assign _8824 = _2215[5:5];
    assign _8826 = _8824 == _4732;
    assign _8830 = _8826 & _8829;
    assign _8833 = _8830 & _8832;
    assign _8834 = _8833 ? _2132 : _8823;
    assign _8835 = _6127 ? _8834 : _8823;
    assign _352 = _8835;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8823 <= _2157;
        else
            _8823 <= _352;
    end
    assign _8846 = _450[1:1];
    assign _8847 = ~ _8846;
    assign _8842 = _2215[4:0];
    assign _8844 = _8842 == _8272;
    assign _8839 = _2215[5:5];
    assign _8841 = _8839 == _4732;
    assign _8845 = _8841 & _8844;
    assign _8848 = _8845 & _8847;
    assign _8849 = _8848 ? _2132 : _8838;
    assign _8850 = _6127 ? _8849 : _8838;
    assign _353 = _8850;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8838 <= _2157;
        else
            _8838 <= _353;
    end
    assign _8861 = _450[1:1];
    assign _8862 = ~ _8861;
    assign _8857 = _2215[4:0];
    assign _8859 = _8857 == _8287;
    assign _8854 = _2215[5:5];
    assign _8856 = _8854 == _4732;
    assign _8860 = _8856 & _8859;
    assign _8863 = _8860 & _8862;
    assign _8864 = _8863 ? _2132 : _8853;
    assign _8865 = _6127 ? _8864 : _8853;
    assign _354 = _8865;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8853 <= _2157;
        else
            _8853 <= _354;
    end
    assign _8876 = _450[1:1];
    assign _8877 = ~ _8876;
    assign _8872 = _2215[4:0];
    assign _8874 = _8872 == _8302;
    assign _8869 = _2215[5:5];
    assign _8871 = _8869 == _4732;
    assign _8875 = _8871 & _8874;
    assign _8878 = _8875 & _8877;
    assign _8879 = _8878 ? _2132 : _8868;
    assign _8880 = _6127 ? _8879 : _8868;
    assign _355 = _8880;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8868 <= _2157;
        else
            _8868 <= _355;
    end
    assign _8890 = { _8868,
                     _8853,
                     _8838,
                     _8823 };
    assign _8887 = g_crc_0[31:31];
    assign _8888 = _8391 ^ _8887;
    assign _8891 = _8888 ? _8890 : _2121;
    assign _8884 = g_crc_0[30:0];
    assign _8886 = { _8884,
                     _1853 };
    assign _8892 = _8886 ^ _8891;
    assign _8881 = g_crc_0[30:0];
    assign _8883 = { _8881,
                     _1853 };
    assign _8893 = g_data_left_0 ? _8892 : _8883;
    assign _8894 = _3102 ? g_crc_0 : _8893;
    assign _8895 = _3199 ? _8894 : g_crc_0;
    assign _8896 = _3191 ? _8895 : g_crc_0;
    assign _8927 = _3089 ? _8926 : _8896;
    assign _8929 = _3156 ? _8928 : _8927;
    assign _8931 = _4430 ? _2121 : _8929;
    assign _356 = _8931;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_crc_0 <= _2121;
        else
            g_crc_0 <= _356;
    end
    assign _7325 = g_crc_0[31:31];
    assign _7327 = _7325 ^ _7326;
    assign _8390 = g_data_left_0 ? _8389 : _7327;
    assign _8391 = _3102 ? _5988 : _8390;
    always @* begin
        case (_2906)
        0:
            _8944 = _8391;
        1:
            _8944 = _8942;
        2:
            _8944 = _8943;
        default:
            _8944 = _8391;
        endcase
    end
    assign _8945 = _3199 ? _8944 : _4732;
    assign _8946 = _3191 ? _8945 : f_lane1_out;
    assign _3085 = f_strobes[7:7];
    assign _3084 = f_strobes[6:6];
    assign _3083 = f_strobes[5:5];
    assign _3082 = f_strobes[4:4];
    assign _3081 = f_strobes[3:3];
    assign _3080 = f_strobes[2:2];
    assign _3079 = f_strobes[1:1];
    assign _3078 = f_strobes[0:0];
    assign _3077 = _2879[6:4];
    always @* begin
        case (_3077)
        0:
            f_samp1 = _3078;
        1:
            f_samp1 = _3079;
        2:
            f_samp1 = _3080;
        3:
            f_samp1 = _3081;
        4:
            f_samp1 = _3082;
        5:
            f_samp1 = _3083;
        6:
            f_samp1 = _3084;
        default:
            f_samp1 = _3085;
        endcase
    end
    assign _3074 = ~ _3068;
    assign _3075 = _3071 & _3074;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3071 <= _1853;
        else
            _3071 <= _3068;
    end
    assign _3072 = ~ _3071;
    assign _3064 = _569[7:7];
    assign _3063 = _569[6:6];
    assign _3062 = _569[5:5];
    assign _3061 = _569[4:4];
    assign _3060 = _569[3:3];
    assign _3059 = _569[2:2];
    assign _3058 = _569[1:1];
    assign _3057 = _569[0:0];
    assign _3056 = _2885[2:0];
    always @* begin
        case (_3056)
        0:
            _3065 = _3057;
        1:
            _3065 = _3058;
        2:
            _3065 = _3059;
        3:
            _3065 = _3060;
        4:
            _3065 = _3061;
        5:
            _3065 = _3062;
        6:
            _3065 = _3063;
        default:
            _3065 = _3064;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3068 <= _1853;
        else
            _3068 <= _3065;
    end
    assign _3073 = _3068 & _3072;
    assign _3055 = _2336[2:2];
    assign _3076 = _3055 ? _3075 : _3073;
    assign _3087 = _2881 ? f_samp1 : _3076;
    assign _3186 = g_ph_0 == _2012;
    assign _3183 = ~ _3030;
    assign _3182 = ~ _3024;
    assign _3184 = _3182 & _3183;
    assign _3187 = _3184 & _3186;
    assign _3188 = _2918 ? vdd : _3187;
    assign _3181 = ~ _2914;
    assign _3189 = _3181 & _3188;
    assign _3190 = _2882 ? _3087 : _3189;
    assign _8938 = ~ _3190;
    assign _8935 = _2906 == _2149;
    assign _8932 = ~ _2337;
    assign _8933 = _2347 & _8932;
    assign _8936 = _8933 & _8935;
    assign _8937 = _8936 & _3088;
    assign _8939 = _8937 & _8938;
    assign _8947 = _8939 ? _8363 : _8946;
    assign _8949 = _4412 ? _4732 : _8947;
    assign _8951 = _3170 ? _4732 : _8949;
    assign _8953 = _3156 ? _4732 : _8951;
    assign _8955 = _4430 ? _4732 : _8953;
    assign _357 = _8955;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _357;
    end
    assign _4410 = _2898 == f_lane1_out;
    assign _4411 = ~ _4410;
    assign _4406 = _2906 == _2149;
    assign _4407 = ~ _4406;
    assign _4403 = ~ _2876;
    assign _4401 = _2336[6:6];
    assign _4399 = ~ _2337;
    assign _4400 = _2347 & _4399;
    assign _4402 = _4400 & _4401;
    assign _4404 = _4402 & _4403;
    assign _4408 = _4404 & _4407;
    assign _4409 = _4408 & _3088;
    assign _4412 = _4409 & _4411;
    assign _4413 = _4412 | _3170;
    assign _4414 = _4413 | _3156;
    assign _4431 = _4414 | _4430;
    assign _8958 = _4431 ? _1853 : _8956;
    assign _358 = _8958;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_ck_slot <= _1853;
        else
            g_ck_slot <= _358;
    end
    assign _4435 = ~ _2876;
    assign _4433 = _2879[0:0];
    assign _4432 = ~ _2337;
    assign _4434 = _4432 & _4433;
    assign _4436 = _4434 & _4435;
    assign _4438 = _4436 & _2347;
    assign _4442 = _4438 & g_ck_slot;
    assign _4443 = _4442 & _3088;
    assign f_strobe1 = _4443 & _4444;
    assign _4498 = ~ _2833;
    assign _4491 = _2834 & _4490;
    assign _8959 = _4491 ? _2842 : g_ck_slot_0;
    assign _4467 = _4466 | _2813;
    assign _4468 = _4467 | _2799;
    assign _4485 = _4468 | _4484;
    assign _8961 = _4485 ? _1853 : _8959;
    assign _359 = _8961;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_ck_slot_0 <= _1853;
        else
            g_ck_slot_0 <= _359;
    end
    assign _4489 = ~ _2513;
    assign _4487 = _2516[0:0];
    assign _4486 = ~ _2265;
    assign _4488 = _4486 & _4487;
    assign _4490 = _4488 & _4489;
    assign _4492 = _4490 & _2275;
    assign _4496 = _4492 & g_ck_slot_0;
    assign _4497 = _4496 & _2731;
    assign f_strobe0 = _4497 & _4498;
    assign _8962 = f_strobe0 | f_strobe1;
    assign _360 = _8962;
    assign _9016 = f_strobes[6:0];
    assign _9017 = { _9016,
                     _360 };
    assign _9010 = f_lane_cmd == _6099;
    assign _9005 = _1037[3:3];
    assign _9006 = _9005 ^ f_slot;
    assign _9007 = _551 & _9006;
    assign _9008 = ~ _9007;
    assign _9011 = _9008 & _9010;
    assign _9012 = _9011 & _2337;
    assign _9013 = _9012 & _2880;
    assign _9001 = f_lane_cmd == _5951;
    assign _8996 = _1037[2:2];
    assign _8997 = _8996 ^ f_slot;
    assign _8998 = _551 & _8997;
    assign _8999 = ~ _8998;
    assign _9002 = _8999 & _9001;
    assign _9003 = _9002 & _2265;
    assign _9004 = _9003 & _2517;
    assign _9014 = _9004 | _9013;
    assign _8987 = _1037[3:3];
    assign _8988 = _8987 ^ f_slot;
    assign _8989 = _551 & _8988;
    assign _8990 = ~ _8989;
    assign _8991 = ~ _8990;
    assign _8992 = _3906 | _8991;
    assign _8993 = _3905 & _8992;
    assign _8984 = f_lane_cmd == _4696;
    assign _8979 = _1037[3:3];
    assign _8980 = _8979 ^ f_slot;
    assign _8981 = _551 & _8980;
    assign _8982 = ~ _8981;
    assign _8985 = _8982 & _8984;
    assign _8986 = _8985 | _3901;
    assign _8994 = _8986 | _8993;
    assign _8971 = _1037[2:2];
    assign _8972 = _8971 ^ f_slot;
    assign _8973 = _551 & _8972;
    assign _8974 = ~ _8973;
    assign _8975 = ~ _8974;
    assign _8976 = _3906 | _8975;
    assign _8977 = _3905 & _8976;
    assign _8968 = f_lane_cmd == _4696;
    assign _8963 = _1037[2:2];
    assign _8964 = _8963 ^ f_slot;
    assign _8965 = _551 & _8964;
    assign _8966 = ~ _8965;
    assign _8969 = _8966 & _8968;
    assign _8970 = _8969 | _3901;
    assign _8978 = _8970 | _8977;
    assign _8995 = _8978 | _8994;
    assign _9015 = _8995 | _9014;
    assign _361 = _9015;
    assign _9019 = _361 ? _2157 : _9017;
    assign _362 = _9019;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_strobes <= _2157;
        else
            f_strobes <= _362;
    end
    assign _2721 = f_strobes[0:0];
    assign _2717 = _2516[6:4];
    always @* begin
        case (_2717)
        0:
            f_samp0 = _2721;
        1:
            f_samp0 = _2722;
        2:
            f_samp0 = _2723;
        3:
            f_samp0 = _2724;
        4:
            f_samp0 = _2725;
        5:
            f_samp0 = _2726;
        6:
            f_samp0 = _2727;
        default:
            f_samp0 = _2728;
        endcase
    end
    assign _2714 = ~ _2708;
    assign _2715 = _2711 & _2714;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2711 <= _1853;
        else
            _2711 <= _2708;
    end
    assign _2712 = ~ _2711;
    assign _2704 = _569[7:7];
    assign _2703 = _569[6:6];
    assign _2702 = _569[5:5];
    assign _2701 = _569[4:4];
    assign _2700 = _569[3:3];
    assign _2699 = _569[2:2];
    assign _2698 = _569[1:1];
    assign _2697 = _569[0:0];
    assign _2696 = _2522[2:0];
    always @* begin
        case (_2696)
        0:
            _2705 = _2697;
        1:
            _2705 = _2698;
        2:
            _2705 = _2699;
        3:
            _2705 = _2700;
        4:
            _2705 = _2701;
        5:
            _2705 = _2702;
        6:
            _2705 = _2703;
        default:
            _2705 = _2704;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2708 <= _1853;
        else
            _2708 <= _2705;
    end
    assign _2713 = _2708 & _2712;
    assign _2695 = _2264[2:2];
    assign _2716 = _2695 ? _2715 : _2713;
    assign _2730 = _2518 ? f_samp0 : _2716;
    assign _2829 = g_ph == _2012;
    assign _2826 = ~ _2670;
    assign _2825 = ~ _2664;
    assign _2827 = _2825 & _2826;
    assign _2830 = _2827 & _2829;
    assign _2831 = _2555 ? vdd : _2830;
    assign _2824 = ~ _2551;
    assign _2832 = _2824 & _2831;
    assign _2833 = _2519 ? _2730 : _2832;
    assign _2822 = ~ _2265;
    assign _9447 = ~ _2318;
    assign _9066 = f_pkt_wr0 ? _1853 : f_pkt_wv0;
    assign _2316 = f_pkt_addr0 < _2315;
    assign _2317 = ~ _2316;
    assign _2306 = { gnd,
                     _2290 };
    assign _9027 = _450[0:0];
    assign _9028 = ~ _9027;
    assign _9023 = _2215[4:0];
    assign _9025 = _9023 == _8545;
    assign _9020 = _2215[5:5];
    assign _9022 = _9020 == _1853;
    assign _9026 = _9022 & _9025;
    assign _9029 = _9026 & _9028;
    assign _9030 = _9029 ? _2132 : _2303;
    assign _9031 = _6127 ? _9030 : _2303;
    assign _363 = _9031;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2303 <= _2157;
        else
            _2303 <= _363;
    end
    assign _9039 = _450[0:0];
    assign _9040 = ~ _9039;
    assign _9035 = _2215[4:0];
    assign _9037 = _9035 == _8557;
    assign _9032 = _2215[5:5];
    assign _9034 = _9032 == _1853;
    assign _9038 = _9034 & _9037;
    assign _9041 = _9038 & _9040;
    assign _9042 = _9041 ? _2132 : _2299;
    assign _9043 = _6127 ? _9042 : _2299;
    assign _364 = _9043;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2299 <= _2157;
        else
            _2299 <= _364;
    end
    assign _2300 = _2299[3:0];
    assign _2304 = { _2300,
                     _2303 };
    assign _2305 = { gnd,
                     _2304 };
    assign f_pkt_addr0 = _2305 + _2306;
    assign _2308 = f_pkt_addr0[12:12];
    assign _2309 = ~ _2308;
    assign _9051 = _450[0:0];
    assign _9052 = ~ _9051;
    assign _9047 = _2215[4:0];
    assign _9049 = _9047 == _8569;
    assign _9044 = _2215[5:5];
    assign _9046 = _9044 == _1853;
    assign _9050 = _9046 & _9049;
    assign _9053 = _9050 & _9052;
    assign _9054 = _9053 ? _2132 : _2294;
    assign _9055 = _6127 ? _9054 : _2294;
    assign _365 = _9055;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2294 <= _2157;
        else
            _2294 <= _365;
    end
    assign _2291 = _2260[3:0];
    assign _2295 = { _2291,
                     _2294 };
    assign _9061 = _2290 + _8436;
    assign _9058 = _2290 + _8436;
    assign _9056 = f_pkt_g0 & f_pkt_tx_req0;
    assign _9059 = _9056 ? _9058 : _2290;
    assign _9062 = f_pkt_acc0 ? _9061 : _9059;
    assign _9064 = _8116 ? _2164 : _9062;
    assign _366 = _9064;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2290 <= _2164;
        else
            _2290 <= _366;
    end
    assign _2296 = _2290 < _2295;
    assign _2310 = _2296 & _2309;
    assign _2318 = _2310 & _2317;
    assign f_pkt_wr0 = f_pkt_g0 & _2324;
    assign _2863 = ~ f_pkt_wv0;
    assign _2865 = _2863 | f_pkt_wr0;
    assign _2861 = _2261 & _2265;
    assign f_pkt_push0 = _2860 & _2861;
    assign _2866 = f_pkt_push0 & _2865;
    assign f_pkt_acc0 = _2866 & _2318;
    assign _9068 = f_pkt_acc0 ? _4732 : _9066;
    assign _9070 = f_spec_we ? _1853 : _9068;
    assign _367 = _9070;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pkt_wv0 <= _1853;
        else
            f_pkt_wv0 <= _367;
    end
    assign _2320 = _2261 & _2265;
    assign _2324 = _2320 & f_pkt_wv0;
    assign _2325 = f_pkt_tx_req0 | _2324;
    assign f_pkt_g0 = _2257 & _2325;
    assign _9071 = f_pkt_g0 & f_pkt_tx_req0;
    assign _9073 = _8116 ? _1853 : _9071;
    assign _9075 = _8109 ? _1853 : _9073;
    assign _368 = _9075;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2285 <= _1853;
        else
            _2285 <= _368;
    end
    assign _9440 = _2285 ? _4732 : _2280;
    assign _369 = _2280;
    assign _5844 = ~ _369;
    assign _5838 = _1037[2:2];
    assign _5837 = _1037[0:0];
    assign _5839 = _5837 ^ _5838;
    assign _5840 = _551 & _5839;
    assign _5841 = ~ _5840;
    assign _5842 = ~ _5841;
    assign _5843 = f_tx_empty | _5842;
    assign _5835 = ~ _2265;
    assign _5836 = _2261 & _5835;
    assign _5845 = _5836 ? _5844 : _5843;
    assign _5875 = ~ _5845;
    assign _9083 = g_bitpos + _5951;
    assign _9084 = _2786 ? _9083 : _9081;
    assign _9085 = _2773 ? _9084 : _9081;
    assign _9086 = _2746 ? _9085 : _9081;
    assign _9087 = _5950 ? _9081 : _9086;
    assign _9077 = g_bitpos + _5951;
    assign _9078 = g_data_left ? _9077 : g_bitpos;
    assign _9079 = _2745 ? g_bitpos : _9078;
    assign _9080 = _2842 ? _9079 : g_bitpos;
    assign _9081 = _2834 ? _9080 : g_bitpos;
    assign _9088 = _2732 ? _9087 : _9081;
    assign _9090 = _2799 ? _11122 : _9088;
    assign _370 = _9090;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_bitpos <= _11122;
        else
            g_bitpos <= _370;
    end
    assign _5832 = g_bitpos == _11122;
    assign _9110 = _9109 ? _9107 : g_lim;
    assign _9111 = g_len_cap ? _9110 : g_lim;
    assign _371 = _9111;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_lim <= _2157;
        else
            g_lim <= _371;
    end
    assign _2770 = { _2157,
                     g_lim };
    assign _9119 = _450[0:0];
    assign _9120 = ~ _9119;
    assign _9116 = 5'b10100;
    assign _9115 = _2215[4:0];
    assign _9117 = _9115 == _9116;
    assign _9112 = _2215[5:5];
    assign _9114 = _9112 == _1853;
    assign _9118 = _9114 & _9117;
    assign _9121 = _9118 & _9120;
    assign _9122 = _9121 ? _2132 : _2764;
    assign _9123 = _6127 ? _9122 : _2764;
    assign _372 = _9123;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2764 <= _2157;
        else
            _2764 <= _372;
    end
    assign _9131 = _450[0:0];
    assign _9132 = ~ _9131;
    assign _9128 = 5'b10101;
    assign _9127 = _2215[4:0];
    assign _9129 = _9127 == _9128;
    assign _9124 = _2215[5:5];
    assign _9126 = _9124 == _1853;
    assign _9130 = _9126 & _9129;
    assign _9133 = _9130 & _9132;
    assign _9134 = _9133 ? _2132 : _2761;
    assign _9135 = _6127 ? _9134 : _2761;
    assign _373 = _9135;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2761 <= _2157;
        else
            _2761 <= _373;
    end
    assign _2765 = { _2761,
                     _2764 };
    assign _9102 = g_sr[3:0];
    assign _9143 = _450[0:0];
    assign _9144 = ~ _9143;
    assign _9140 = 5'b10111;
    assign _9139 = _2215[4:0];
    assign _9141 = _9139 == _9140;
    assign _9136 = _2215[5:5];
    assign _9138 = _9136 == _1853;
    assign _9142 = _9138 & _9141;
    assign _9145 = _9142 & _9144;
    assign _9146 = _9145 ? _2132 : _9100;
    assign _9147 = _6127 ? _9146 : _9100;
    assign _374 = _9147;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9100 <= _2157;
        else
            _9100 <= _374;
    end
    assign _9101 = _9100[3:0];
    assign _9103 = _9101 < _9102;
    assign _9104 = _9103 ? _9101 : _9102;
    assign _9106 = { _1853,
                     _9104,
                     _11122 };
    assign _2782 = _2781[5:0];
    assign _9096 = { _3799,
                     _2782 };
    assign _9107 = _9096 + _9106;
    assign _9108 = { _2157,
                     _9107 };
    assign _9109 = _9108 < _2765;
    assign _9181 = _9109 ? _4732 : g_len_known;
    assign _9155 = _450[0:0];
    assign _9156 = ~ _9155;
    assign _9152 = 5'b10110;
    assign _9151 = _2215[4:0];
    assign _9153 = _9151 == _9152;
    assign _9148 = _2215[5:5];
    assign _9150 = _9148 == _1853;
    assign _9154 = _9150 & _9153;
    assign _9157 = _9154 & _9156;
    assign _9158 = _9157 ? _2132 : _8335;
    assign _9159 = _6127 ? _9158 : _8335;
    assign _375 = _9159;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8335 <= _2157;
        else
            _8335 <= _375;
    end
    assign _8336 = _8335[5:0];
    assign _9167 = g_cnt[5:0];
    assign _9168 = _9167 == _8336;
    assign _9163 = g_cnt[15:6];
    assign _9165 = _9163 == _2775;
    assign _9161 = ~ _7375;
    assign _9160 = _2781[7:7];
    assign _9162 = _9160 & _9161;
    assign _9166 = _9162 & _9165;
    assign _9169 = _9166 & _9168;
    assign _9171 = _9169 ? _4732 : g_len_cap;
    assign _9172 = _2773 ? _9171 : g_len_cap;
    assign _9173 = _2746 ? _9172 : g_len_cap;
    assign _9174 = _5950 ? g_len_cap : _9173;
    assign _9175 = _2732 ? _9174 : g_len_cap;
    assign _9177 = g_len_cap ? _1853 : _9175;
    assign _9179 = _2799 ? _1853 : _9177;
    assign _376 = _9179;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_len_cap <= _1853;
        else
            g_len_cap <= _376;
    end
    assign _9182 = g_len_cap ? _9181 : g_len_known;
    assign _9184 = _2799 ? _1853 : _9182;
    assign _377 = _9184;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_len_known <= _1853;
        else
            g_len_known <= _377;
    end
    assign _2771 = g_len_known ? _2770 : _2765;
    assign _9429 = g_cnt + _10495;
    assign _9430 = _2773 ? _9429 : _9427;
    assign _9431 = _2746 ? _9430 : _9427;
    assign _9432 = _5950 ? _9427 : _9431;
    assign _9423 = g_cnt + _10495;
    assign _9424 = g_data_left ? _9423 : g_cnt;
    assign _9425 = _2745 ? g_cnt : _9424;
    assign _9195 = _450[0:0];
    assign _9196 = ~ _9195;
    assign _9192 = 5'b00110;
    assign _9191 = _2215[4:0];
    assign _9193 = _9191 == _9192;
    assign _9188 = _2215[5:5];
    assign _9190 = _9188 == _1853;
    assign _9194 = _9190 & _9193;
    assign _9197 = _9194 & _9196;
    assign _9198 = _9197 ? _2132 : _9187;
    assign _9199 = _6127 ? _9198 : _9187;
    assign _378 = _9199;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9187 <= _2157;
        else
            _9187 <= _378;
    end
    assign _9418 = _9187[5:0];
    assign _9413 = g_left - _7345;
    assign _7417 = ~ g_data_left;
    assign _2800 = _2516[7:7];
    assign _9397 = _2265 & _2800;
    assign _9207 = _450[0:0];
    assign _9208 = ~ _9207;
    assign _9204 = 5'b10010;
    assign _9203 = _2215[4:0];
    assign _9205 = _9203 == _9204;
    assign _9200 = _2215[5:5];
    assign _9202 = _9200 == _1853;
    assign _9206 = _9202 & _9205;
    assign _9209 = _9206 & _9208;
    assign _9210 = _9209 ? _2132 : _7396;
    assign _9211 = _6127 ? _9210 : _7396;
    assign _379 = _9211;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7396 <= _2157;
        else
            _7396 <= _379;
    end
    assign _9219 = _450[0:0];
    assign _9220 = ~ _9219;
    assign _9216 = 5'b10011;
    assign _9215 = _2215[4:0];
    assign _9217 = _9215 == _9216;
    assign _9212 = _2215[5:5];
    assign _9214 = _9212 == _1853;
    assign _9218 = _9214 & _9217;
    assign _9221 = _9218 & _9220;
    assign _9222 = _9221 ? _2132 : _7393;
    assign _9223 = _6127 ? _9222 : _7393;
    assign _380 = _9223;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7393 <= _2157;
        else
            _7393 <= _380;
    end
    assign _7397 = { _7393,
                     _7396 };
    assign _9231 = _450[0:0];
    assign _9232 = ~ _9231;
    assign _9227 = _2215[4:0];
    assign _9229 = _9227 == _4688;
    assign _9224 = _2215[5:5];
    assign _9226 = _9224 == _1853;
    assign _9230 = _9226 & _9229;
    assign _9233 = _9230 & _9232;
    assign _9234 = _9233 ? _2132 : _7388;
    assign _9235 = _6127 ? _9234 : _7388;
    assign _381 = _9235;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7388 <= _2157;
        else
            _7388 <= _381;
    end
    assign _9243 = _450[0:0];
    assign _9244 = ~ _9243;
    assign _9240 = 5'b10001;
    assign _9239 = _2215[4:0];
    assign _9241 = _9239 == _9240;
    assign _9236 = _2215[5:5];
    assign _9238 = _9236 == _1853;
    assign _9242 = _9238 & _9241;
    assign _9245 = _9242 & _9244;
    assign _9246 = _9245 ? _2132 : _7385;
    assign _9247 = _6127 ? _9246 : _7385;
    assign _382 = _9247;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7385 <= _2157;
        else
            _7385 <= _382;
    end
    assign _7389 = { _7385,
                     _7388 };
    assign _9249 = _2543 == _2148;
    assign _9250 = _9249 ? _2535 : g_prev;
    assign _9251 = _2732 ? _9250 : g_prev;
    assign _9253 = _2799 ? _4732 : _9251;
    assign _383 = _9253;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_prev <= vdd;
        else
            g_prev <= _383;
    end
    assign _5940 = _2535 == g_prev;
    assign _9255 = _9254 ? _2535 : _5936;
    assign _9256 = _2732 ? _5936 : _9255;
    assign _384 = _9256;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5936 <= _1853;
        else
            _5936 <= _384;
    end
    assign _5932 = ~ _2644;
    assign _2643 = ~ g_slip;
    assign _2638 = _2635[17:0];
    assign _2634 = 19'b0000000000000000000;
    assign _2632 = _2569 + _2571;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2635 <= _2634;
        else
            _2635 <= _2632;
    end
    assign _2636 = _2635[18:18];
    assign _2637 = ~ _2636;
    assign _2639 = { _2637,
                     _2638 };
    assign _2630 = _2622[17:0];
    assign _2628 = _2622[18:18];
    assign _2629 = ~ _2628;
    assign _2631 = { _2629,
                     _2630 };
    assign _2640 = _2631 < _2639;
    assign _2625 = _2622[17:0];
    assign _2620 = ~ _2600;
    assign _2619 = ~ _2618;
    assign _2621 = _2619 & _2620;
    assign _2615 = { gnd,
                     g_ph };
    assign _2608 = g_ph == _2012;
    assign _2609 = { _2608,
                     _2608 };
    assign _2610 = { _2609,
                     _2609 };
    assign _2611 = { _2610,
                     _2610 };
    assign _2612 = { _2611,
                     _2611 };
    assign _2613 = { _2612,
                     _2608 };
    assign _2606 = { gnd,
                     _2605 };
    assign _2614 = _2606 | _2613;
    assign _2599 = ~ _2598;
    assign _9340 = ~ g_hoff;
    assign _9337 = _2273 & _2542;
    assign _9338 = _9337 & _2545;
    assign _9339 = _9338 ? _2598 : g_hoff;
    assign _2666 = _2650 < g_ph;
    assign _2667 = ~ _2666;
    assign _2605 = g_ph - _10495;
    assign _9322 = g_ph + _10495;
    assign _9323 = _2670 ? _9322 : g_ph;
    assign _9324 = _2664 ? _2605 : _9323;
    assign _9326 = _2555 ? _2012 : _9324;
    assign _9327 = _2551 ? _2650 : _9326;
    assign _9329 = _9327 + _10495;
    assign _9305 = _9301 == _1957;
    assign _9297 = { gnd,
                     _2566 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9300 <= _1957;
        else
            _9300 <= _9297;
    end
    assign _9292 = 17'b00000000000000001;
    assign _9291 = { gnd,
                     _2566 };
    assign _9293 = _9291 - _9292;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9296 <= _1957;
        else
            _9296 <= _9293;
    end
    assign _9267 = _450[0:0];
    assign _9268 = ~ _9267;
    assign _9263 = _2215[4:0];
    assign _9265 = _9263 == _8695;
    assign _9260 = _2215[5:5];
    assign _9262 = _9260 == _1853;
    assign _9266 = _9262 & _9265;
    assign _9269 = _9266 & _9268;
    assign _9270 = _9269 ? _2132 : _9259;
    assign _9271 = _6127 ? _9270 : _9259;
    assign _385 = _9271;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9259 <= _2157;
        else
            _9259 <= _385;
    end
    assign _9309 = { gnd,
                     _9259 };
    assign _9311 = _9310[7:0];
    assign _9312 = _9307 ? _9311 : _9280;
    assign _9313 = _9277 ? _9312 : _9280;
    assign _9315 = _2799 ? _2157 : _9313;
    assign _386 = _9315;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9280 <= _2157;
        else
            _9280 <= _386;
    end
    assign _9308 = { gnd,
                     _9280 };
    assign _9310 = _9308 + _9309;
    assign _9316 = _9310[8:8];
    assign _9317 = _9307 ? _9316 : g_extra;
    assign _9318 = _9277 ? _9317 : g_extra;
    assign _9320 = _2799 ? _1853 : _9318;
    assign _387 = _9320;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_extra <= _1853;
        else
            g_extra <= _387;
    end
    assign _9301 = g_extra ? _9300 : _9296;
    assign _9287 = { gnd,
                     g_ph };
    assign _9302 = _9287 == _9301;
    assign _2669 = _2644 & _2668;
    assign _2670 = _2669 & g_hoff;
    assign _9285 = ~ _2670;
    assign _2663 = ~ g_hoff;
    assign _2662 = _2644 & _2661;
    assign _2664 = _2662 & _2663;
    assign _9284 = ~ _2664;
    assign _9286 = _9284 & _9285;
    assign _9303 = _9286 & _9302;
    assign _2553 = ~ _2545;
    assign _2554 = _2273 | _2553;
    assign _2555 = _2542 & _2554;
    assign _9306 = _2555 ? _9305 : _9303;
    assign _9282 = ~ _2551;
    assign _9281 = ~ _2519;
    assign _9283 = _9281 & _9282;
    assign _9307 = _9283 & _9306;
    assign _9331 = _9307 ? _2012 : _9329;
    assign _9276 = ~ _2519;
    assign _9273 = _2273 & _2542;
    assign _9272 = _2275 | _1108;
    assign _9274 = _9272 | _9273;
    assign _9275 = _9274 | _2820;
    assign _9277 = _9275 & _9276;
    assign _9332 = _9277 ? _9331 : g_ph;
    assign _9334 = _2799 ? _2012 : _9332;
    assign _388 = _9334;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_ph <= _2012;
        else
            g_ph <= _388;
    end
    assign _2665 = g_ph < _2650;
    assign _2593 = _2585[7:7];
    assign _2592 = _2585[6:6];
    assign _2591 = _2585[5:5];
    assign _2590 = _2585[4:4];
    assign _2589 = _2585[3:3];
    assign _2588 = _2585[2:2];
    assign _2587 = _2585[1:1];
    assign _2586 = _2585[0:0];
    always @* begin
        case (_2523)
        0:
            _2594 = _2586;
        1:
            _2594 = _2587;
        2:
            _2594 = _2588;
        3:
            _2594 = _2589;
        4:
            _2594 = _2590;
        5:
            _2594 = _2591;
        6:
            _2594 = _2592;
        default:
            _2594 = _2593;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2597 <= _1853;
        else
            _2597 <= _2594;
    end
    assign _2598 = _2597 == _2535;
    assign _2617 = ~ g_hoff;
    assign _2618 = _2617 & _2598;
    assign _2668 = _2618 ? _2667 : _2665;
    assign _2659 = _2622[17:0];
    assign _2657 = _2622[18:18];
    assign _2658 = ~ _2657;
    assign _2660 = { _2658,
                     _2659 };
    assign _2655 = _2652[17:0];
    assign _2646 = _2566[15:1];
    assign _2647 = { _1853,
                     _2646 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2650 <= _2012;
        else
            _2650 <= _2647;
    end
    assign _2652 = { gnd,
                     _2650,
                     _2148 };
    assign _2653 = _2652[18:18];
    assign _2654 = ~ _2653;
    assign _2656 = { _2654,
                     _2655 };
    assign _2661 = _2656 < _2660;
    assign _9335 = _2661 | _2668;
    assign _9336 = _2644 & _9335;
    assign _9341 = _9336 ? _9340 : _9339;
    assign _9342 = _2551 ? _2598 : _9341;
    assign _9344 = _2799 ? _1853 : _9342;
    assign _389 = _9344;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_hoff <= _1853;
        else
            g_hoff <= _389;
    end
    assign _2600 = g_hoff & _2599;
    assign _2616 = _2600 ? _2615 : _2614;
    assign _2622 = { _2616,
                     _2621,
                     vdd };
    assign _2623 = _2622[18:18];
    assign _2624 = ~ _2623;
    assign _2626 = { _2624,
                     _2625 };
    assign _2578 = _2575[17:0];
    assign _2571 = { _11122,
                     _2566 };
    assign _9352 = _450[0:0];
    assign _9353 = ~ _9352;
    assign _9348 = _2215[4:0];
    assign _9350 = _9348 == _11082;
    assign _9345 = _2215[5:5];
    assign _9347 = _9345 == _1853;
    assign _9351 = _9347 & _9350;
    assign _9354 = _9351 & _9353;
    assign _9355 = _9354 ? _2132 : _2565;
    assign _9356 = _6127 ? _9355 : _2565;
    assign _390 = _9356;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2565 <= _2157;
        else
            _2565 <= _390;
    end
    assign _9364 = _450[0:0];
    assign _9365 = ~ _9364;
    assign _9360 = _2215[4:0];
    assign _9362 = _9360 == _3603;
    assign _9357 = _2215[5:5];
    assign _9359 = _9357 == _1853;
    assign _9363 = _9359 & _9362;
    assign _9366 = _9363 & _9365;
    assign _9367 = _9366 ? _2132 : _2562;
    assign _9368 = _6127 ? _9367 : _2562;
    assign _391 = _9368;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2562 <= _2157;
        else
            _2562 <= _391;
    end
    assign _2566 = { _2562,
                     _2565 };
    assign _2567 = _2566[15:1];
    assign _2569 = { _3799,
                     _2567,
                     _3799 };
    assign _2572 = _2569 - _2571;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2575 <= _2634;
        else
            _2575 <= _2572;
    end
    assign _2576 = _2575[18:18];
    assign _2577 = ~ _2576;
    assign _2579 = { _2577,
                     _2578 };
    assign _2627 = _2579 < _2626;
    assign _2641 = _2627 & _2640;
    assign _1108 = g_mode == _3817;
    assign _2557 = _2275 | _1108;
    assign _2556 = _2542 & _2545;
    assign _2558 = _2556 & _2557;
    assign _2642 = _2558 & _2641;
    assign _2644 = _2642 & _2643;
    assign _9254 = _2644 | _2551;
    assign _9370 = _9254 ? _4732 : _5930;
    assign _9372 = _2732 ? _1853 : _9370;
    assign _9374 = _2799 ? _1853 : _9372;
    assign _392 = _9374;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5930 <= _1853;
        else
            _5930 <= _392;
    end
    assign _5926 = ~ _2519;
    assign _5927 = _2545 & _5926;
    assign _5931 = _5927 & _5930;
    assign _5933 = _5931 & _5932;
    assign _5937 = _5933 ? _5936 : _2535;
    assign _5925 = _2543 == _2148;
    assign _5941 = _5925 ? _5940 : _5937;
    assign _9375 = _2746 ? _7382 : g_sr;
    assign _9376 = _5950 ? g_sr : _9375;
    assign _9377 = _2732 ? _9376 : g_sr;
    assign _9379 = _2799 ? _2012 : _9377;
    assign _393 = _9379;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_sr <= _2012;
        else
            g_sr <= _393;
    end
    assign _7381 = g_sr[14:0];
    assign _7382 = { _7381,
                     _5941 };
    assign _7390 = _7382 ^ _7389;
    assign _7398 = _7390 & _7397;
    assign _7400 = _7398 == _2012;
    assign _9387 = _450[0:0];
    assign _9388 = ~ _9387;
    assign _9384 = 5'b00111;
    assign _9383 = _2215[4:0];
    assign _9385 = _9383 == _9384;
    assign _9380 = _2215[5:5];
    assign _9382 = _9380 == _1853;
    assign _9386 = _9382 & _9385;
    assign _9389 = _9386 & _9388;
    assign _9390 = _9389 ? _2132 : _2781;
    assign _9391 = _6127 ? _9390 : _2781;
    assign _394 = _9391;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2781 <= _2157;
        else
            _2781 <= _394;
    end
    assign _7375 = _2781[6:6];
    assign _7376 = ~ _7375;
    assign _7377 = _7376 | g_hunt;
    assign _7401 = _7377 & _7400;
    assign _9393 = _7401 ? _1853 : g_hunt;
    assign _9394 = _2746 ? _9393 : g_hunt;
    assign _9395 = _5950 ? g_hunt : _9394;
    assign _9396 = _2732 ? _9395 : g_hunt;
    assign _9398 = _2799 ? _9397 : _9396;
    assign _395 = _9398;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_hunt <= _1853;
        else
            g_hunt <= _395;
    end
    assign _7415 = ~ g_hunt;
    assign _7414 = _2732 & _2746;
    assign _7416 = _7414 & _7415;
    assign _7418 = _7416 & _7417;
    assign _7419 = _7418 & _2841;
    assign _9414 = _7419 ? _9413 : _9411;
    assign _2746 = ~ _2745;
    assign _9415 = _2746 ? _9414 : _9411;
    assign _9416 = _5950 ? _9411 : _9415;
    assign _9407 = g_left - _7345;
    assign _9408 = g_data_left ? g_left : _9407;
    assign _9409 = _2745 ? g_left : _9408;
    assign _9410 = _2842 ? _9409 : g_left;
    assign _9411 = _2834 ? _9410 : g_left;
    assign _9417 = _2732 ? _9416 : _9411;
    assign _9419 = _9405 ? _9418 : _9417;
    assign _9421 = _2799 ? _3598 : _9419;
    assign _396 = _9421;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_left <= _3598;
        else
            g_left <= _396;
    end
    assign _2840 = g_left == _3598;
    assign _2841 = ~ _2840;
    assign _2835 = _2745 | g_data_left;
    assign _2842 = _2835 | _2841;
    assign _9426 = _2842 ? _9425 : g_cnt;
    assign _9427 = _2834 ? _9426 : g_cnt;
    assign _9433 = _2732 ? _9432 : _9427;
    assign _9435 = _2799 ? _2012 : _9433;
    assign _397 = _9435;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_cnt <= _2012;
        else
            g_cnt <= _397;
    end
    assign g_data_left = g_cnt < _2771;
    assign _5829 = ~ _2745;
    assign _5830 = _5829 & g_data_left;
    assign _5833 = _5830 & _5832;
    assign _5874 = _2834 & _5833;
    assign _5876 = _5874 & _5875;
    assign _9436 = ~ _2265;
    assign _9437 = _2261 & _9436;
    assign _9438 = _9437 & _5876;
    assign _9442 = _9438 ? _1853 : _9440;
    assign _8115 = f_lane_cmd == _5951;
    assign _8110 = _1037[2:2];
    assign _8111 = _8110 ^ f_slot;
    assign _8112 = _551 & _8111;
    assign _8113 = ~ _8112;
    assign _8116 = _8113 & _8115;
    assign _9444 = _8116 ? _1853 : _9442;
    assign _8101 = _1037[2:2];
    assign _8102 = _8101 ^ f_slot;
    assign _8103 = _551 & _8102;
    assign _8104 = ~ _8103;
    assign _8105 = ~ _8104;
    assign _8106 = _3906 | _8105;
    assign _8107 = _3905 & _8106;
    assign _8098 = f_lane_cmd == _4696;
    assign _8093 = _1037[2:2];
    assign _8094 = _8093 ^ f_slot;
    assign _8095 = _551 & _8094;
    assign _8096 = ~ _8095;
    assign _8099 = _8096 & _8098;
    assign _8100 = _8099 | _3901;
    assign _8108 = _8100 | _8107;
    assign _8091 = f_lane_cmd == _5920;
    assign _8086 = _1037[2:2];
    assign _8087 = _8086 ^ f_slot;
    assign _8088 = _551 & _8087;
    assign _8089 = ~ _8088;
    assign _8092 = _8089 & _8091;
    assign _8109 = _8092 | _8108;
    assign _9446 = _8109 ? _1853 : _9444;
    assign _398 = _9446;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2280 <= _1853;
        else
            _2280 <= _398;
    end
    assign _9448 = _2280 | _9447;
    assign _399 = _9448;
    assign _2817 = ~ _2265;
    assign _2818 = _2261 & _2817;
    assign _2273 = g_mode == _2148;
    assign _2819 = _2273 & _2818;
    assign _2820 = _2819 & _399;
    assign _2821 = _2275 | _2820;
    assign _2823 = _2821 & _2822;
    assign _2834 = _2823 & _2833;
    assign _9466 = _2834 ? _9465 : g_run;
    assign _9484 = _2732 ? _9483 : _9466;
    assign _9486 = _2799 ? _11122 : _9484;
    assign _400 = _9486;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_run <= _11122;
        else
            g_run <= _400;
    end
    assign _2744 = g_run == _2743;
    assign _9494 = _450[0:0];
    assign _9495 = ~ _9494;
    assign _9491 = 5'b00101;
    assign _9490 = _2215[4:0];
    assign _9492 = _9490 == _9491;
    assign _9487 = _2215[5:5];
    assign _9489 = _9487 == _1853;
    assign _9493 = _9489 & _9492;
    assign _9496 = _9493 & _9495;
    assign _9497 = _9496 ? _2132 : _2735;
    assign _9498 = _6127 ? _9497 : _2735;
    assign _401 = _9498;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2735 <= _2157;
        else
            _2735 <= _401;
    end
    assign _2736 = _2735[1:0];
    assign _2738 = _2736 == _3799;
    assign _2739 = ~ _2738;
    assign _2745 = _2739 & _2744;
    assign _5950 = _2745 & _5949;
    assign _9511 = _5950 ? _9500 : _9510;
    assign _9500 = _2551 ? _1853 : g_slip;
    assign _9512 = _2732 ? _9511 : _9500;
    assign _9514 = _2799 ? _1853 : _9512;
    assign _402 = _9514;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_slip <= _1853;
        else
            g_slip <= _402;
    end
    assign _2545 = _2543 == _2149;
    assign _2541 = ~ _2519;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2538 <= _1853;
        else
            _2538 <= _2535;
    end
    assign _2531 = _569[7:7];
    assign _2530 = _569[6:6];
    assign _2529 = _569[5:5];
    assign _2528 = _569[4:4];
    assign _2527 = _569[3:3];
    assign _2526 = _569[2:2];
    assign _2525 = _569[1:1];
    assign _2524 = _569[0:0];
    assign _9522 = _450[0:0];
    assign _9523 = ~ _9522;
    assign _9518 = _2215[4:0];
    assign _9520 = _9518 == _8696;
    assign _9515 = _2215[5:5];
    assign _9517 = _9515 == _1853;
    assign _9521 = _9517 & _9520;
    assign _9524 = _9521 & _9523;
    assign _9525 = _9524 ? _2132 : _2522;
    assign _9526 = _6127 ? _9525 : _2522;
    assign _403 = _9526;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2522 <= _2157;
        else
            _2522 <= _403;
    end
    assign _2523 = _2522[5:3];
    always @* begin
        case (_2523)
        0:
            _2532 = _2524;
        1:
            _2532 = _2525;
        2:
            _2532 = _2526;
        3:
            _2532 = _2527;
        4:
            _2532 = _2528;
        5:
            _2532 = _2529;
        6:
            _2532 = _2530;
        default:
            _2532 = _2531;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2535 <= _1853;
        else
            _2535 <= _2532;
    end
    assign _2539 = _2535 ^ _2538;
    assign _2540 = _2265 & _2539;
    assign _2542 = _2540 & _2541;
    assign _2546 = _2542 & _2545;
    assign _2547 = _2546 & _2275;
    assign _2551 = _2547 & g_slip;
    assign _2552 = ~ _2551;
    assign _2694 = _2552 & _2693;
    assign _9534 = _450[0:0];
    assign _9535 = ~ _9534;
    assign _9531 = 5'b11100;
    assign _9530 = _2215[4:0];
    assign _9532 = _9530 == _9531;
    assign _9527 = _2215[5:5];
    assign _9529 = _9527 == _1853;
    assign _9533 = _9529 & _9532;
    assign _9536 = _9533 & _9535;
    assign _9537 = _9536 ? _2132 : _2516;
    assign _9538 = _6127 ? _9537 : _2516;
    assign _404 = _9538;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2516 <= _2157;
        else
            _2516 <= _404;
    end
    assign _2517 = _2516[3:3];
    assign _2518 = _2265 & _2517;
    assign _2519 = _2513 | _2518;
    assign _2731 = _2519 ? _2730 : _2694;
    assign _2543 = _2264[4:3];
    assign _4460 = _2543 == _2149;
    assign _4461 = ~ _4460;
    assign _2513 = _2264[1:1];
    assign _4457 = ~ _2513;
    assign _4455 = _2264[6:6];
    assign _9546 = _450[0:0];
    assign _9547 = ~ _9546;
    assign _9543 = 5'b00011;
    assign _9542 = _2215[4:0];
    assign _9544 = _9542 == _9543;
    assign _9539 = _2215[5:5];
    assign _9541 = _9539 == _1853;
    assign _9545 = _9541 & _9544;
    assign _9548 = _9545 & _9547;
    assign _9549 = _9548 ? _2132 : _2264;
    assign _9550 = _6127 ? _9549 : _2264;
    assign _405 = _9550;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2264 <= _2157;
        else
            _2264 <= _405;
    end
    assign _2265 = _2264[0:0];
    assign _4453 = ~ _2265;
    assign _4454 = _2275 & _4453;
    assign _4456 = _4454 & _4455;
    assign _4458 = _4456 & _4457;
    assign _4462 = _4458 & _4461;
    assign _4463 = _4462 & _2731;
    assign _4466 = _4463 & _4465;
    assign _9560 = _4466 ? _3799 : _9558;
    assign _9614 = _2732 ? _9613 : _9560;
    assign _2812 = f_lane_cmd == _5920;
    assign _2807 = _1037[2:2];
    assign _2808 = _2807 ^ f_slot;
    assign _2809 = _551 & _2808;
    assign _2810 = ~ _2809;
    assign _2813 = _2810 & _2812;
    assign _9616 = _2813 ? _3799 : _9614;
    assign _9404 = f_lane_cmd == _6103;
    assign _9399 = _1037[2:2];
    assign _9400 = _9399 ^ f_slot;
    assign _9401 = _551 & _9400;
    assign _9402 = ~ _9401;
    assign _9405 = _9402 & _9404;
    assign _9623 = _9405 ? _9622 : _9616;
    assign _2798 = f_lane_cmd == _5951;
    assign _2793 = _1037[2:2];
    assign _2794 = _2793 ^ f_slot;
    assign _2795 = _551 & _2794;
    assign _2796 = ~ _2795;
    assign _2799 = _2796 & _2798;
    assign _9630 = _2799 ? _9629 : _9623;
    assign _4477 = _1037[2:2];
    assign _4478 = _4477 ^ f_slot;
    assign _4479 = _551 & _4478;
    assign _4480 = ~ _4479;
    assign _4481 = ~ _4480;
    assign _4482 = _3906 | _4481;
    assign _4483 = _3905 & _4482;
    assign _4474 = f_lane_cmd == _4696;
    assign _4469 = _1037[2:2];
    assign _4470 = _4469 ^ f_slot;
    assign _4471 = _551 & _4470;
    assign _4472 = ~ _4471;
    assign _4475 = _4472 & _4474;
    assign _4476 = _4475 | _3901;
    assign _4484 = _4476 | _4483;
    assign _9632 = _4484 ? _3799 : _9630;
    assign _406 = _9632;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_mode <= _3799;
        else
            g_mode <= _406;
    end
    assign _2275 = g_mode == _2149;
    assign _2512 = _2275 & _2265;
    assign _2732 = _2512 & _2731;
    assign _2747 = _2732 & _2746;
    assign _2752 = _2747 & _2751;
    assign _2773 = _2752 & g_data_left;
    assign _2786 = _2773 & _2785;
    assign g_rx_push_0 = _2786 & _2791;
    assign _2803 = g_rx_push_0 & _2802;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_push_r_0 <= _1853;
        else
            g_push_r_0 <= _2803;
    end
    assign _2860 = g_push_r_0 | _2859;
    assign _5602 = _2860 & _5601;
    assign _5615 = _5602 & _5614;
    assign _7644 = _5615 | _5666;
    assign _5603 = _2048[3:3];
    assign _7645 = _5603 & _7644;
    assign _407 = _7645;
    assign _6932 = _407 | _6931;
    assign _6934 = _6932 & _6933;
    assign _9633 = _6934 ^ _8743;
    assign _9639 = _9633 ? _9638 : _408;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9642 <= _11082;
        else
            _9642 <= _9639;
    end
    assign _408 = _9642;
    assign f_tx_empty = _408 == _11082;
    assign _5861 = f_tx_empty | _5860;
    assign _5853 = ~ _2337;
    assign _5854 = _2333 & _5853;
    assign _5863 = _5854 ? _5862 : _5861;
    assign _5882 = ~ _5863;
    assign _9650 = g_bitpos_0 + _5951;
    assign _3135 = g_cnt_0[5:0];
    assign _3140 = _3135 < _3139;
    assign _3141 = ~ _3140;
    assign _3131 = g_cnt_0[15:6];
    assign _3133 = _3131 == _2775;
    assign _3134 = ~ _3133;
    assign _3142 = _3134 | _3141;
    assign _3143 = _3130 & _3142;
    assign _9651 = _3143 ? _9650 : _9648;
    assign _9652 = _3130 ? _9651 : _9648;
    assign _9653 = _3103 ? _9652 : _9648;
    assign _9654 = _5991 ? _9648 : _9653;
    assign _9644 = g_bitpos_0 + _5951;
    assign _9645 = g_data_left_0 ? _9644 : g_bitpos_0;
    assign _9646 = _3102 ? g_bitpos_0 : _9645;
    assign _9647 = _3199 ? _9646 : g_bitpos_0;
    assign _9648 = _3191 ? _9647 : g_bitpos_0;
    assign _9655 = _3089 ? _9654 : _9648;
    assign _9657 = _3156 ? _11122 : _9655;
    assign _409 = _9657;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_bitpos_0 <= _11122;
        else
            g_bitpos_0 <= _409;
    end
    assign _5850 = g_bitpos_0 == _11122;
    assign _9677 = _9676 ? _9674 : g_lim_0;
    assign _9678 = g_len_cap_0 ? _9677 : g_lim_0;
    assign _410 = _9678;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_lim_0 <= _2157;
        else
            g_lim_0 <= _410;
    end
    assign _3127 = { _2157,
                     g_lim_0 };
    assign _9686 = _450[1:1];
    assign _9687 = ~ _9686;
    assign _9682 = _2215[4:0];
    assign _9684 = _9682 == _9116;
    assign _9679 = _2215[5:5];
    assign _9681 = _9679 == _4732;
    assign _9685 = _9681 & _9684;
    assign _9688 = _9685 & _9687;
    assign _9689 = _9688 ? _2132 : _3121;
    assign _9690 = _6127 ? _9689 : _3121;
    assign _411 = _9690;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3121 <= _2157;
        else
            _3121 <= _411;
    end
    assign _9698 = _450[1:1];
    assign _9699 = ~ _9698;
    assign _9694 = _2215[4:0];
    assign _9696 = _9694 == _9128;
    assign _9691 = _2215[5:5];
    assign _9693 = _9691 == _4732;
    assign _9697 = _9693 & _9696;
    assign _9700 = _9697 & _9699;
    assign _9701 = _9700 ? _2132 : _3118;
    assign _9702 = _6127 ? _9701 : _3118;
    assign _412 = _9702;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3118 <= _2157;
        else
            _3118 <= _412;
    end
    assign _3122 = { _3118,
                     _3121 };
    assign _9669 = g_sr_0[3:0];
    assign _9710 = _450[1:1];
    assign _9711 = ~ _9710;
    assign _9706 = _2215[4:0];
    assign _9708 = _9706 == _9140;
    assign _9703 = _2215[5:5];
    assign _9705 = _9703 == _4732;
    assign _9709 = _9705 & _9708;
    assign _9712 = _9709 & _9711;
    assign _9713 = _9712 ? _2132 : _9667;
    assign _9714 = _6127 ? _9713 : _9667;
    assign _413 = _9714;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9667 <= _2157;
        else
            _9667 <= _413;
    end
    assign _9668 = _9667[3:0];
    assign _9670 = _9668 < _9669;
    assign _9671 = _9670 ? _9668 : _9669;
    assign _9673 = { _1853,
                     _9671,
                     _11122 };
    assign _3139 = _3138[5:0];
    assign _9663 = { _3799,
                     _3139 };
    assign _9674 = _9663 + _9673;
    assign _9675 = { _2157,
                     _9674 };
    assign _9676 = _9675 < _3122;
    assign _9748 = _9676 ? _4732 : g_len_known_0;
    assign _9722 = _450[1:1];
    assign _9723 = ~ _9722;
    assign _9718 = _2215[4:0];
    assign _9720 = _9718 == _9152;
    assign _9715 = _2215[5:5];
    assign _9717 = _9715 == _4732;
    assign _9721 = _9717 & _9720;
    assign _9724 = _9721 & _9723;
    assign _9725 = _9724 ? _2132 : _8906;
    assign _9726 = _6127 ? _9725 : _8906;
    assign _414 = _9726;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _8906 <= _2157;
        else
            _8906 <= _414;
    end
    assign _8907 = _8906[5:0];
    assign _9734 = g_cnt_0[5:0];
    assign _9735 = _9734 == _8907;
    assign _9730 = g_cnt_0[15:6];
    assign _9732 = _9730 == _2775;
    assign _9728 = ~ _7261;
    assign _9727 = _3138[7:7];
    assign _9729 = _9727 & _9728;
    assign _9733 = _9729 & _9732;
    assign _9736 = _9733 & _9735;
    assign _9738 = _9736 ? _4732 : g_len_cap_0;
    assign _9739 = _3130 ? _9738 : g_len_cap_0;
    assign _9740 = _3103 ? _9739 : g_len_cap_0;
    assign _9741 = _5991 ? g_len_cap_0 : _9740;
    assign _9742 = _3089 ? _9741 : g_len_cap_0;
    assign _9744 = g_len_cap_0 ? _1853 : _9742;
    assign _9746 = _3156 ? _1853 : _9744;
    assign _415 = _9746;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_len_cap_0 <= _1853;
        else
            g_len_cap_0 <= _415;
    end
    assign _9749 = g_len_cap_0 ? _9748 : g_len_known_0;
    assign _9751 = _3156 ? _1853 : _9749;
    assign _416 = _9751;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_len_known_0 <= _1853;
        else
            g_len_known_0 <= _416;
    end
    assign _3128 = g_len_known_0 ? _3127 : _3122;
    assign _9996 = g_cnt_0 + _10495;
    assign _3108 = ~ g_hunt_0;
    assign _3104 = _3089 & _3103;
    assign _3109 = _3104 & _3108;
    assign _3130 = _3109 & g_data_left_0;
    assign _9997 = _3130 ? _9996 : _9994;
    assign _9998 = _3103 ? _9997 : _9994;
    assign _9999 = _5991 ? _9994 : _9998;
    assign _9990 = g_cnt_0 + _10495;
    assign _9991 = g_data_left_0 ? _9990 : g_cnt_0;
    assign _9992 = _3102 ? g_cnt_0 : _9991;
    assign _9762 = _450[1:1];
    assign _9763 = ~ _9762;
    assign _9758 = _2215[4:0];
    assign _9760 = _9758 == _9192;
    assign _9755 = _2215[5:5];
    assign _9757 = _9755 == _4732;
    assign _9761 = _9757 & _9760;
    assign _9764 = _9761 & _9763;
    assign _9765 = _9764 ? _2132 : _9754;
    assign _9766 = _6127 ? _9765 : _9754;
    assign _417 = _9766;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9754 <= _2157;
        else
            _9754 <= _417;
    end
    assign _9985 = _9754[5:0];
    assign _9980 = g_left_0 - _7345;
    assign _7319 = ~ g_data_left_0;
    assign _3157 = _2879[7:7];
    assign _9964 = _2337 & _3157;
    assign _9774 = _450[1:1];
    assign _9775 = ~ _9774;
    assign _9770 = _2215[4:0];
    assign _9772 = _9770 == _9204;
    assign _9767 = _2215[5:5];
    assign _9769 = _9767 == _4732;
    assign _9773 = _9769 & _9772;
    assign _9776 = _9773 & _9775;
    assign _9777 = _9776 ? _2132 : _7282;
    assign _9778 = _6127 ? _9777 : _7282;
    assign _418 = _9778;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7282 <= _2157;
        else
            _7282 <= _418;
    end
    assign _9786 = _450[1:1];
    assign _9787 = ~ _9786;
    assign _9782 = _2215[4:0];
    assign _9784 = _9782 == _9216;
    assign _9779 = _2215[5:5];
    assign _9781 = _9779 == _4732;
    assign _9785 = _9781 & _9784;
    assign _9788 = _9785 & _9787;
    assign _9789 = _9788 ? _2132 : _7279;
    assign _9790 = _6127 ? _9789 : _7279;
    assign _419 = _9790;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7279 <= _2157;
        else
            _7279 <= _419;
    end
    assign _7283 = { _7279,
                     _7282 };
    assign _9798 = _450[1:1];
    assign _9799 = ~ _9798;
    assign _9794 = _2215[4:0];
    assign _9796 = _9794 == _4688;
    assign _9791 = _2215[5:5];
    assign _9793 = _9791 == _4732;
    assign _9797 = _9793 & _9796;
    assign _9800 = _9797 & _9799;
    assign _9801 = _9800 ? _2132 : _7274;
    assign _9802 = _6127 ? _9801 : _7274;
    assign _420 = _9802;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7274 <= _2157;
        else
            _7274 <= _420;
    end
    assign _9810 = _450[1:1];
    assign _9811 = ~ _9810;
    assign _9806 = _2215[4:0];
    assign _9808 = _9806 == _9240;
    assign _9803 = _2215[5:5];
    assign _9805 = _9803 == _4732;
    assign _9809 = _9805 & _9808;
    assign _9812 = _9809 & _9811;
    assign _9813 = _9812 ? _2132 : _7271;
    assign _9814 = _6127 ? _9813 : _7271;
    assign _421 = _9814;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7271 <= _2157;
        else
            _7271 <= _421;
    end
    assign _7275 = { _7271,
                     _7274 };
    assign _9816 = _2906 == _2148;
    assign _9817 = _9816 ? _2898 : g_prev_0;
    assign _9818 = _3089 ? _9817 : g_prev_0;
    assign _9820 = _3156 ? _4732 : _9818;
    assign _422 = _9820;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _422;
    end
    assign _5981 = _2898 == g_prev_0;
    assign _9822 = _9821 ? _2898 : _5977;
    assign _9823 = _3089 ? _5977 : _9822;
    assign _423 = _9823;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5977 <= _1853;
        else
            _5977 <= _423;
    end
    assign _5973 = ~ _3004;
    assign _3003 = ~ g_slip_0;
    assign _2998 = _2995[17:0];
    assign _2992 = _2932 + _2934;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2995 <= _2634;
        else
            _2995 <= _2992;
    end
    assign _2996 = _2995[18:18];
    assign _2997 = ~ _2996;
    assign _2999 = { _2997,
                     _2998 };
    assign _2990 = _2982[17:0];
    assign _2988 = _2982[18:18];
    assign _2989 = ~ _2988;
    assign _2991 = { _2989,
                     _2990 };
    assign _3000 = _2991 < _2999;
    assign _2985 = _2982[17:0];
    assign _2980 = ~ _2960;
    assign _2979 = ~ _2978;
    assign _2981 = _2979 & _2980;
    assign _2975 = { gnd,
                     g_ph_0 };
    assign _2968 = g_ph_0 == _2012;
    assign _2969 = { _2968,
                     _2968 };
    assign _2970 = { _2969,
                     _2969 };
    assign _2971 = { _2970,
                     _2970 };
    assign _2972 = { _2971,
                     _2971 };
    assign _2973 = { _2972,
                     _2968 };
    assign _2966 = { gnd,
                     _2965 };
    assign _2974 = _2966 | _2973;
    assign _2959 = ~ _2958;
    assign _9907 = ~ g_hoff_0;
    assign _9904 = _2345 & _2905;
    assign _9905 = _9904 & _2908;
    assign _9906 = _9905 ? _2958 : g_hoff_0;
    assign _3026 = _3010 < g_ph_0;
    assign _3027 = ~ _3026;
    assign _2965 = g_ph_0 - _10495;
    assign _9889 = g_ph_0 + _10495;
    assign _9890 = _3030 ? _9889 : g_ph_0;
    assign _9891 = _3024 ? _2965 : _9890;
    assign _9893 = _2918 ? _2012 : _9891;
    assign _9894 = _2914 ? _3010 : _9893;
    assign _9896 = _9894 + _10495;
    assign _9872 = _9868 == _1957;
    assign _9864 = { gnd,
                     _2929 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9867 <= _1957;
        else
            _9867 <= _9864;
    end
    assign _9858 = { gnd,
                     _2929 };
    assign _9860 = _9858 - _9292;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9863 <= _1957;
        else
            _9863 <= _9860;
    end
    assign _9834 = _450[1:1];
    assign _9835 = ~ _9834;
    assign _9830 = _2215[4:0];
    assign _9832 = _9830 == _8695;
    assign _9827 = _2215[5:5];
    assign _9829 = _9827 == _4732;
    assign _9833 = _9829 & _9832;
    assign _9836 = _9833 & _9835;
    assign _9837 = _9836 ? _2132 : _9826;
    assign _9838 = _6127 ? _9837 : _9826;
    assign _424 = _9838;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9826 <= _2157;
        else
            _9826 <= _424;
    end
    assign _9876 = { gnd,
                     _9826 };
    assign _9878 = _9877[7:0];
    assign _9879 = _9874 ? _9878 : _9847;
    assign _9880 = _9844 ? _9879 : _9847;
    assign _9882 = _3156 ? _2157 : _9880;
    assign _425 = _9882;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _9847 <= _2157;
        else
            _9847 <= _425;
    end
    assign _9875 = { gnd,
                     _9847 };
    assign _9877 = _9875 + _9876;
    assign _9883 = _9877[8:8];
    assign _9884 = _9874 ? _9883 : g_extra_0;
    assign _9885 = _9844 ? _9884 : g_extra_0;
    assign _9887 = _3156 ? _1853 : _9885;
    assign _426 = _9887;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_extra_0 <= _1853;
        else
            g_extra_0 <= _426;
    end
    assign _9868 = g_extra_0 ? _9867 : _9863;
    assign _9854 = { gnd,
                     g_ph_0 };
    assign _9869 = _9854 == _9868;
    assign _3029 = _3004 & _3028;
    assign _3030 = _3029 & g_hoff_0;
    assign _9852 = ~ _3030;
    assign _3023 = ~ g_hoff_0;
    assign _3022 = _3004 & _3021;
    assign _3024 = _3022 & _3023;
    assign _9851 = ~ _3024;
    assign _9853 = _9851 & _9852;
    assign _9870 = _9853 & _9869;
    assign _2916 = ~ _2908;
    assign _2917 = _2345 | _2916;
    assign _2918 = _2905 & _2917;
    assign _9873 = _2918 ? _9872 : _9870;
    assign _9849 = ~ _2914;
    assign _9848 = ~ _2882;
    assign _9850 = _9848 & _9849;
    assign _9874 = _9850 & _9873;
    assign _9898 = _9874 ? _2012 : _9896;
    assign _9843 = ~ _2882;
    assign _9840 = _2345 & _2905;
    assign _9839 = _2347 | _1142;
    assign _9841 = _9839 | _9840;
    assign _9842 = _9841 | _3177;
    assign _9844 = _9842 & _9843;
    assign _9899 = _9844 ? _9898 : g_ph_0;
    assign _9901 = _3156 ? _2012 : _9899;
    assign _427 = _9901;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_ph_0 <= _2012;
        else
            g_ph_0 <= _427;
    end
    assign _3025 = g_ph_0 < _3010;
    assign _2953 = _2585[7:7];
    assign _2952 = _2585[6:6];
    assign _2951 = _2585[5:5];
    assign _2950 = _2585[4:4];
    assign _2949 = _2585[3:3];
    assign _2948 = _2585[2:2];
    assign _2947 = _2585[1:1];
    assign _429 = pins_hn;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2585 <= _2157;
        else
            _2585 <= _429;
    end
    assign _2946 = _2585[0:0];
    always @* begin
        case (_2886)
        0:
            _2954 = _2946;
        1:
            _2954 = _2947;
        2:
            _2954 = _2948;
        3:
            _2954 = _2949;
        4:
            _2954 = _2950;
        5:
            _2954 = _2951;
        6:
            _2954 = _2952;
        default:
            _2954 = _2953;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2957 <= _1853;
        else
            _2957 <= _2954;
    end
    assign _2958 = _2957 == _2898;
    assign _2977 = ~ g_hoff_0;
    assign _2978 = _2977 & _2958;
    assign _3028 = _2978 ? _3027 : _3025;
    assign _3019 = _2982[17:0];
    assign _3017 = _2982[18:18];
    assign _3018 = ~ _3017;
    assign _3020 = { _3018,
                     _3019 };
    assign _3015 = _3012[17:0];
    assign _3006 = _2929[15:1];
    assign _3007 = { _1853,
                     _3006 };
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3010 <= _2012;
        else
            _3010 <= _3007;
    end
    assign _3012 = { gnd,
                     _3010,
                     _2148 };
    assign _3013 = _3012[18:18];
    assign _3014 = ~ _3013;
    assign _3016 = { _3014,
                     _3015 };
    assign _3021 = _3016 < _3020;
    assign _9902 = _3021 | _3028;
    assign _9903 = _3004 & _9902;
    assign _9908 = _9903 ? _9907 : _9906;
    assign _9909 = _2914 ? _2958 : _9908;
    assign _9911 = _3156 ? _1853 : _9909;
    assign _430 = _9911;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_hoff_0 <= _1853;
        else
            g_hoff_0 <= _430;
    end
    assign _2960 = g_hoff_0 & _2959;
    assign _2976 = _2960 ? _2975 : _2974;
    assign _2982 = { _2976,
                     _2981,
                     vdd };
    assign _2983 = _2982[18:18];
    assign _2984 = ~ _2983;
    assign _2986 = { _2984,
                     _2985 };
    assign _2941 = _2938[17:0];
    assign _2934 = { _11122,
                     _2929 };
    assign _9919 = _450[1:1];
    assign _9920 = ~ _9919;
    assign _9915 = _2215[4:0];
    assign _9917 = _9915 == _11082;
    assign _9912 = _2215[5:5];
    assign _9914 = _9912 == _4732;
    assign _9918 = _9914 & _9917;
    assign _9921 = _9918 & _9920;
    assign _9922 = _9921 ? _2132 : _2928;
    assign _9923 = _6127 ? _9922 : _2928;
    assign _431 = _9923;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2928 <= _2157;
        else
            _2928 <= _431;
    end
    assign _9931 = _450[1:1];
    assign _9932 = ~ _9931;
    assign _9927 = _2215[4:0];
    assign _9929 = _9927 == _3603;
    assign _9924 = _2215[5:5];
    assign _9926 = _9924 == _4732;
    assign _9930 = _9926 & _9929;
    assign _9933 = _9930 & _9932;
    assign _9934 = _9933 ? _2132 : _2925;
    assign _9935 = _6127 ? _9934 : _2925;
    assign _432 = _9935;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2925 <= _2157;
        else
            _2925 <= _432;
    end
    assign _2929 = { _2925,
                     _2928 };
    assign _2930 = _2929[15:1];
    assign _2932 = { _3799,
                     _2930,
                     _3799 };
    assign _2935 = _2932 - _2934;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2938 <= _2634;
        else
            _2938 <= _2935;
    end
    assign _2939 = _2938[18:18];
    assign _2940 = ~ _2939;
    assign _2942 = { _2940,
                     _2941 };
    assign _2987 = _2942 < _2986;
    assign _3001 = _2987 & _3000;
    assign _1142 = g_mode_0 == _3817;
    assign _2920 = _2347 | _1142;
    assign _2919 = _2905 & _2908;
    assign _2921 = _2919 & _2920;
    assign _3002 = _2921 & _3001;
    assign _3004 = _3002 & _3003;
    assign _9821 = _3004 | _2914;
    assign _9937 = _9821 ? _4732 : _5971;
    assign _9939 = _3089 ? _1853 : _9937;
    assign _9941 = _3156 ? _1853 : _9939;
    assign _433 = _9941;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _5971 <= _1853;
        else
            _5971 <= _433;
    end
    assign _5967 = ~ _2882;
    assign _5968 = _2908 & _5967;
    assign _5972 = _5968 & _5971;
    assign _5974 = _5972 & _5973;
    assign _5978 = _5974 ? _5977 : _2898;
    assign _5966 = _2906 == _2148;
    assign _5982 = _5966 ? _5981 : _5978;
    assign _9942 = _3103 ? _7268 : g_sr_0;
    assign _9943 = _5991 ? g_sr_0 : _9942;
    assign _9944 = _3089 ? _9943 : g_sr_0;
    assign _9946 = _3156 ? _2012 : _9944;
    assign _434 = _9946;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_sr_0 <= _2012;
        else
            g_sr_0 <= _434;
    end
    assign _7267 = g_sr_0[14:0];
    assign _7268 = { _7267,
                     _5982 };
    assign _7276 = _7268 ^ _7275;
    assign _7284 = _7276 & _7283;
    assign _7286 = _7284 == _2012;
    assign _9954 = _450[1:1];
    assign _9955 = ~ _9954;
    assign _9950 = _2215[4:0];
    assign _9952 = _9950 == _9384;
    assign _9947 = _2215[5:5];
    assign _9949 = _9947 == _4732;
    assign _9953 = _9949 & _9952;
    assign _9956 = _9953 & _9955;
    assign _9957 = _9956 ? _2132 : _3138;
    assign _9958 = _6127 ? _9957 : _3138;
    assign _435 = _9958;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3138 <= _2157;
        else
            _3138 <= _435;
    end
    assign _7261 = _3138[6:6];
    assign _7262 = ~ _7261;
    assign _7263 = _7262 | g_hunt_0;
    assign _7287 = _7263 & _7286;
    assign _9960 = _7287 ? _1853 : g_hunt_0;
    assign _9961 = _3103 ? _9960 : g_hunt_0;
    assign _9962 = _5991 ? g_hunt_0 : _9961;
    assign _9963 = _3089 ? _9962 : g_hunt_0;
    assign _9965 = _3156 ? _9964 : _9963;
    assign _436 = _9965;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_hunt_0 <= _1853;
        else
            g_hunt_0 <= _436;
    end
    assign _7317 = ~ g_hunt_0;
    assign _7316 = _3089 & _3103;
    assign _7318 = _7316 & _7317;
    assign _7320 = _7318 & _7319;
    assign _7321 = _7320 & _3198;
    assign _9981 = _7321 ? _9980 : _9978;
    assign _3103 = ~ _3102;
    assign _9982 = _3103 ? _9981 : _9978;
    assign _9983 = _5991 ? _9978 : _9982;
    assign _9974 = g_left_0 - _7345;
    assign _9975 = g_data_left_0 ? g_left_0 : _9974;
    assign _9976 = _3102 ? g_left_0 : _9975;
    assign _9977 = _3199 ? _9976 : g_left_0;
    assign _9978 = _3191 ? _9977 : g_left_0;
    assign _9984 = _3089 ? _9983 : _9978;
    assign _9986 = _9972 ? _9985 : _9984;
    assign _9988 = _3156 ? _3598 : _9986;
    assign _437 = _9988;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_left_0 <= _3598;
        else
            g_left_0 <= _437;
    end
    assign _3197 = g_left_0 == _3598;
    assign _3198 = ~ _3197;
    assign _3192 = _3102 | g_data_left_0;
    assign _3199 = _3192 | _3198;
    assign _9993 = _3199 ? _9992 : g_cnt_0;
    assign _9994 = _3191 ? _9993 : g_cnt_0;
    assign _10000 = _3089 ? _9999 : _9994;
    assign _10002 = _3156 ? _2012 : _10000;
    assign _438 = _10002;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_cnt_0 <= _2012;
        else
            g_cnt_0 <= _438;
    end
    assign g_data_left_0 = g_cnt_0 < _3128;
    assign _5847 = ~ _3102;
    assign _5848 = _5847 & g_data_left_0;
    assign _5851 = _5848 & _5850;
    assign _5881 = _3191 & _5851;
    assign _5883 = _5881 & _5882;
    assign _10003 = ~ _2337;
    assign _10004 = _2333 & _10003;
    assign _10005 = _10004 & _5883;
    assign _10009 = _10005 ? _1853 : _10007;
    assign _8588 = f_lane_cmd == _6099;
    assign _8583 = _1037[3:3];
    assign _8584 = _8583 ^ f_slot;
    assign _8585 = _551 & _8584;
    assign _8586 = ~ _8585;
    assign _8589 = _8586 & _8588;
    assign _10011 = _8589 ? _1853 : _10009;
    assign _8614 = _1037[3:3];
    assign _8615 = _8614 ^ f_slot;
    assign _8616 = _551 & _8615;
    assign _8617 = ~ _8616;
    assign _8618 = ~ _8617;
    assign _8619 = _3906 | _8618;
    assign _8620 = _3905 & _8619;
    assign _8611 = f_lane_cmd == _4696;
    assign _8606 = _1037[3:3];
    assign _8607 = _8606 ^ f_slot;
    assign _8608 = _551 & _8607;
    assign _8609 = ~ _8608;
    assign _8612 = _8609 & _8611;
    assign _8613 = _8612 | _3901;
    assign _8621 = _8613 | _8620;
    assign _8604 = f_lane_cmd == _6098;
    assign _8599 = _1037[3:3];
    assign _8600 = _8599 ^ f_slot;
    assign _8601 = _551 & _8600;
    assign _8602 = ~ _8601;
    assign _8605 = _8602 & _8604;
    assign _8622 = _8605 | _8621;
    assign _10013 = _8622 ? _1853 : _10011;
    assign _439 = _10013;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2352 <= _1853;
        else
            _2352 <= _439;
    end
    assign _10015 = _2352 | _10014;
    assign _440 = _10015;
    assign _3174 = ~ _2337;
    assign _10023 = _450[1:1];
    assign _10024 = ~ _10023;
    assign _10020 = 5'b11011;
    assign _10019 = _2215[4:0];
    assign _10021 = _10019 == _10020;
    assign _10016 = _2215[5:5];
    assign _10018 = _10016 == _4732;
    assign _10022 = _10018 & _10021;
    assign _10025 = _10022 & _10024;
    assign _10026 = _10025 ? _2132 : _2332;
    assign _10027 = _6127 ? _10026 : _2332;
    assign _441 = _10027;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2332 <= _2157;
        else
            _2332 <= _441;
    end
    assign _2333 = _2332[7:7];
    assign _3175 = _2333 & _3174;
    assign _3176 = _2345 & _3175;
    assign _3177 = _3176 & _440;
    assign _3178 = _2347 | _3177;
    assign _3180 = _3178 & _3179;
    assign _3191 = _3180 & _3190;
    assign _10045 = _3191 ? _10044 : g_run_0;
    assign _10063 = _3089 ? _10062 : _10045;
    assign _10065 = _3156 ? _11122 : _10063;
    assign _442 = _10065;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_run_0 <= _11122;
        else
            g_run_0 <= _442;
    end
    assign _3101 = g_run_0 == _3100;
    assign _10073 = _450[1:1];
    assign _10074 = ~ _10073;
    assign _10069 = _2215[4:0];
    assign _10071 = _10069 == _9491;
    assign _10066 = _2215[5:5];
    assign _10068 = _10066 == _4732;
    assign _10072 = _10068 & _10071;
    assign _10075 = _10072 & _10074;
    assign _10076 = _10075 ? _2132 : _3092;
    assign _10077 = _6127 ? _10076 : _3092;
    assign _443 = _10077;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3092 <= _2157;
        else
            _3092 <= _443;
    end
    assign _3093 = _3092[1:0];
    assign _3095 = _3093 == _3799;
    assign _3096 = ~ _3095;
    assign _3102 = _3096 & _3101;
    assign _5991 = _3102 & _5990;
    assign _10090 = _5991 ? _10079 : _10089;
    assign _10079 = _2914 ? _1853 : g_slip_0;
    assign _10091 = _3089 ? _10090 : _10079;
    assign _10093 = _3156 ? _1853 : _10091;
    assign _444 = _10093;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_slip_0 <= _1853;
        else
            g_slip_0 <= _444;
    end
    assign _2906 = _2336[4:3];
    assign _2908 = _2906 == _2149;
    assign _2904 = ~ _2882;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2901 <= _1853;
        else
            _2901 <= _2898;
    end
    assign _2894 = _569[7:7];
    assign _2893 = _569[6:6];
    assign _2892 = _569[5:5];
    assign _2891 = _569[4:4];
    assign _2890 = _569[3:3];
    assign _2889 = _569[2:2];
    assign _2888 = _569[1:1];
    assign _2887 = _569[0:0];
    assign _10101 = _450[1:1];
    assign _10102 = ~ _10101;
    assign _10097 = _2215[4:0];
    assign _10099 = _10097 == _8696;
    assign _10094 = _2215[5:5];
    assign _10096 = _10094 == _4732;
    assign _10100 = _10096 & _10099;
    assign _10103 = _10100 & _10102;
    assign _10104 = _10103 ? _2132 : _2885;
    assign _10105 = _6127 ? _10104 : _2885;
    assign _445 = _10105;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2885 <= _2157;
        else
            _2885 <= _445;
    end
    assign _2886 = _2885[5:3];
    always @* begin
        case (_2886)
        0:
            _2895 = _2887;
        1:
            _2895 = _2888;
        2:
            _2895 = _2889;
        3:
            _2895 = _2890;
        4:
            _2895 = _2891;
        5:
            _2895 = _2892;
        6:
            _2895 = _2893;
        default:
            _2895 = _2894;
        endcase
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2898 <= _1853;
        else
            _2898 <= _2895;
    end
    assign _2902 = _2898 ^ _2901;
    assign _2903 = _2337 & _2902;
    assign _2905 = _2903 & _2904;
    assign _2909 = _2905 & _2908;
    assign _2910 = _2909 & _2347;
    assign _2914 = _2910 & g_slip_0;
    assign _2915 = ~ _2914;
    assign _3054 = _2915 & _3053;
    assign _10113 = _450[1:1];
    assign _10114 = ~ _10113;
    assign _10109 = _2215[4:0];
    assign _10111 = _10109 == _9531;
    assign _10106 = _2215[5:5];
    assign _10108 = _10106 == _4732;
    assign _10112 = _10108 & _10111;
    assign _10115 = _10112 & _10114;
    assign _10116 = _10115 ? _2132 : _2879;
    assign _10117 = _6127 ? _10116 : _2879;
    assign _446 = _10117;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2879 <= _2157;
        else
            _2879 <= _446;
    end
    assign _2880 = _2879[3:3];
    assign _2881 = _2337 & _2880;
    assign _2876 = _2336[1:1];
    assign _2882 = _2876 | _2881;
    assign _3088 = _2882 ? _3087 : _3054;
    assign _10125 = _450[1:1];
    assign _10126 = ~ _10125;
    assign _10121 = _2215[4:0];
    assign _10123 = _10121 == _9543;
    assign _10118 = _2215[5:5];
    assign _10120 = _10118 == _4732;
    assign _10124 = _10120 & _10123;
    assign _10127 = _10124 & _10126;
    assign _10128 = _10127 ? _2132 : _2336;
    assign _10129 = _6127 ? _10128 : _2336;
    assign _447 = _10129;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2336 <= _2157;
        else
            _2336 <= _447;
    end
    assign _2337 = _2336[0:0];
    assign _2347 = g_mode_0 == _2149;
    assign _2875 = _2347 & _2337;
    assign _3089 = _2875 & _3088;
    assign _10197 = _3089 ? _10196 : _10143;
    assign _3169 = f_lane_cmd == _6098;
    assign _3164 = _1037[3:3];
    assign _3165 = _3164 ^ f_slot;
    assign _3166 = _551 & _3165;
    assign _3167 = ~ _3166;
    assign _3170 = _3167 & _3169;
    assign _10199 = _3170 ? _3799 : _10197;
    assign _9971 = f_lane_cmd == _4693;
    assign _9966 = _1037[3:3];
    assign _9967 = _9966 ^ f_slot;
    assign _9968 = _551 & _9967;
    assign _9969 = ~ _9968;
    assign _9972 = _9969 & _9971;
    assign _10206 = _9972 ? _10205 : _10199;
    assign _3155 = f_lane_cmd == _6099;
    assign _3150 = _1037[3:3];
    assign _3151 = _3150 ^ f_slot;
    assign _3152 = _551 & _3151;
    assign _3153 = ~ _3152;
    assign _3156 = _3153 & _3155;
    assign _10213 = _3156 ? _10212 : _10206;
    assign _4423 = _1037[3:3];
    assign _4424 = _4423 ^ f_slot;
    assign _4425 = _551 & _4424;
    assign _4426 = ~ _4425;
    assign _4427 = ~ _4426;
    assign _3906 = _550[5:5];
    assign _4428 = _3906 | _4427;
    assign _4429 = _3905 & _4428;
    assign _4361 = _1298[81:79];
    assign _4360 = _1286[81:79];
    assign _4359 = _1277[81:79];
    assign _4358 = _620[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4358;
        1:
            f_w_tx_pin = _4359;
        2:
            f_w_tx_pin = _4360;
        default:
            f_w_tx_pin = _4361;
        endcase
    end
    assign _10130 = ~ _4355;
    assign _10131 = _2044 & _10130;
    assign _10133 = _10131 ? f_w_tx_pin : _11122;
    assign f_lane_cmd = _10133;
    assign _4420 = f_lane_cmd == _4696;
    assign _4415 = _1037[3:3];
    assign _4416 = _4415 ^ f_slot;
    assign _4417 = _551 & _4416;
    assign _4418 = ~ _4417;
    assign _4421 = _4418 & _4420;
    assign _4422 = _4421 | _3901;
    assign _4430 = _4422 | _4429;
    assign _10215 = _4430 ? _3799 : _10213;
    assign _449 = _10215;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            g_mode_0 <= _3799;
        else
            g_mode_0 <= _449;
    end
    assign _2345 = g_mode_0 == _2148;
    assign _2348 = _2345 | _2347;
    assign _10216 = { _2348,
                      _2276 };
    assign _450 = _10216;
    assign _10224 = _450[0:0];
    assign _10225 = ~ _10224;
    assign _10220 = _2215[4:0];
    assign _10222 = _10220 == _10020;
    assign _10217 = _2215[5:5];
    assign _10219 = _10217 == _1853;
    assign _10223 = _10219 & _10222;
    assign _10226 = _10223 & _10225;
    assign _10227 = _10226 ? _2132 : _2260;
    assign _6126 = _2116 == _6098;
    assign _6127 = _2115 & _6126;
    assign _10228 = _6127 ? _10227 : _2260;
    assign _451 = _10228;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2260 <= _2157;
        else
            _2260 <= _451;
    end
    assign _2261 = _2260[7:7];
    assign _2267 = _2261 & _2266;
    assign _2271 = _2267 & _2270;
    assign _2277 = _2271 & _2276;
    assign _2282 = _2277 & _2281;
    assign _2287 = _2282 & _2286;
    assign f_pkt_tx_req0 = _2287 & _2318;
    assign _3259 = f_pkt_tx_req0 | _2324;
    assign _3260 = ~ _3259;
    assign _2249 = _1332 == x_v2;
    assign _2250 = ~ _2249;
    assign _2246 = _1545 == x_v2;
    assign _2247 = ~ _2246;
    assign _2248 = f_fire1 & _2247;
    assign f_late_leaves = f_fire0 ? _2250 : _2248;
    assign _2252 = ~ f_late_leaves;
    assign _2244 = f_beat == _6103;
    assign _2245 = f_late & _2244;
    assign _2253 = _2245 & _2252;
    assign _2240 = f_beat < _5920;
    assign _2241 = _2240 | _660;
    assign _2242 = f_in_fetch & _2241;
    assign f_fetch_rd = _2242 | _2253;
    assign _2255 = f_fetch_rd | f_sweeping;
    assign _2256 = _2255 | f_store_we;
    assign _2257 = ~ _2256;
    assign _3261 = _2257 & _3260;
    assign _3264 = _3261 & _3263;
    assign _3330 = _3264 & _3329;
    assign f_tb_rd = _3330 & f_tb_rv;
    assign _3243 = f_w_rx_op == _3817;
    assign _3235 = f_w_rx_pin[2:2];
    assign _3236 = _3229 & _3235;
    assign _3244 = _3236 & _3243;
    assign f_tb_store = _3244 & _2044;
    assign _5822 = _5800 == _2149;
    assign _5799 = _1298[86:85];
    assign _5798 = _1286[86:85];
    assign _5797 = _1277[86:85];
    assign _5796 = _620[86:85];
    always @* begin
        case (f_winner)
        0:
            _5800 = _5796;
        1:
            _5800 = _5797;
        2:
            _5800 = _5798;
        default:
            _5800 = _5799;
        endcase
    end
    assign _5820 = _5800 == _2148;
    assign _5823 = _5820 | _5822;
    assign _5815 = f_w_rx_pin[1:0];
    assign _5817 = _5815 == _3817;
    assign _5818 = _5814 & _5817;
    assign f_tb_load = _5818 & _5823;
    assign _6552 = f_w_rx_pin[1:0];
    assign _6554 = _6552 == _2149;
    assign f_tb_addr = _5814 & _6554;
    assign _6548 = f_w_rx_pin[1:0];
    assign _6550 = _6548 == _2148;
    assign _4354 = _1298[78:78];
    assign _4353 = _1286[78:78];
    assign _4352 = _1277[78:78];
    assign _4351 = _620[78:78];
    always @* begin
        case (f_winner)
        0:
            _4355 = _4351;
        1:
            _4355 = _4352;
        2:
            _4355 = _4353;
        default:
            _4355 = _4354;
        endcase
    end
    assign _5813 = ~ _4355;
    assign _5811 = f_w_rx_op == _3799;
    assign _5809 = _3229 & _2044;
    assign _5812 = _5809 & _5811;
    assign _5814 = _5812 & _5813;
    assign f_tb_home = _5814 & _6550;
    assign _6556 = f_tb_home | f_tb_addr;
    assign _6557 = _6556 | f_tb_load;
    assign _6558 = _6557 | f_tb_store;
    assign _8074 = _6558 & _3249;
    assign _10246 = _8074 ? _1853 : f_tb_rd;
    assign _10235 = _2132[3:0];
    assign _10234 = _2132[7:6];
    assign _10236 = { _10234,
                      _10235 };
    assign _10232 = ~ _523;
    assign _10230 = _2215 == _6158;
    assign _10231 = _4670 & _10230;
    assign _10233 = _10231 & _10232;
    assign _10237 = _10233 ? _10236 : _2414;
    assign _452 = _10237;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2414 <= _3598;
        else
            _2414 <= _452;
    end
    assign _3229 = _2414[5:5];
    assign _6569 = f_cmp_op[6:4];
    assign _6571 = _6569 == _6098;
    assign _6566 = _6222 == _5920;
    assign _6567 = ~ _6566;
    assign _6568 = f_cmp_run & _6567;
    assign _6572 = _6568 & _6571;
    assign _6573 = _6572 & _3229;
    assign f_cmp_ptr = _6573 & _3249;
    assign _10248 = f_cmp_ptr ? _1853 : _10246;
    assign _8503 = f_stop_me | _489;
    assign _8504 = _3249 & _8503;
    assign _10250 = _8504 ? _1853 : _10248;
    assign _10243 = _2132[5:0];
    assign _10241 = ~ _523;
    assign _10239 = _2215 == _6149;
    assign _10240 = _4670 & _10239;
    assign _10242 = _10240 & _10241;
    assign _10244 = _10242 ? _10243 : _1037;
    assign _453 = _10244;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1037 <= _3598;
        else
            _1037 <= _453;
    end
    assign _3246 = _1037[4:4];
    assign _3247 = _3246 ^ f_slot;
    assign _3248 = _551 & _3247;
    assign _3249 = ~ _3248;
    assign _6403 = f_start_ok & _3249;
    assign _10252 = _6403 ? _1853 : _10250;
    assign _454 = _10252;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_infl <= _1853;
        else
            f_tb_infl <= _454;
    end
    assign _10253 = f_tb_infl ? _3651 : f_tb_q;
    assign _455 = _10253;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_tb_q <= _2157;
        else
            f_tb_q <= _455;
    end
    assign _6235 = f_tb_q | _6234;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10347 <= _2157;
        else
            _10347 <= x_o12;
    end
    assign _10337 = _7566[3:0];
    assign _10336 = f_rx_sr[3:0];
    assign _10338 = { _10336,
                      _10337 };
    assign _10334 = _7566[1:0];
    assign _10333 = f_rx_sr[5:0];
    assign _10335 = { _10333,
                      _10334 };
    assign _10331 = _7566[0:0];
    assign _10330 = f_rx_sr[6:0];
    assign _10332 = { _10330,
                      _10331 };
    always @* begin
        case (_7560)
        0:
            _10339 = _10332;
        1:
            _10339 = _10335;
        2:
            _10339 = _10338;
        default:
            _10339 = _7566;
        endcase
    end
    assign _10327 = f_rx_sr[7:4];
    assign _10326 = _7566[3:0];
    assign _10328 = { _10326,
                      _10327 };
    assign _10324 = f_rx_sr[7:2];
    assign _10323 = _7566[1:0];
    assign _10325 = { _10323,
                      _10324 };
    assign _10321 = f_rx_sr[7:1];
    always @* begin
        case (_7560)
        0:
            _7565 = _5640;
        1:
            _7565 = _4372;
        2:
            _7565 = _4373;
        default:
            _7565 = _2155;
        endcase
    end
    assign _7545 = _7543[7:4];
    assign _7546 = { _1861,
                     _7545 };
    assign _7541 = _7539[7:2];
    assign _7542 = { _3799,
                     _7541 };
    assign _7537 = _7535[7:1];
    assign _7538 = { _1853,
                     _7537 };
    assign _7531 = _599[2:2];
    assign _7532 = { _7531,
                     _7531 };
    assign _7533 = { _7532,
                     _7532 };
    assign _7534 = { _7533,
                     _7533 };
    assign _7535 = f_pins_s ^ _7534;
    assign _7530 = _7527[0:0];
    assign _7539 = _7530 ? _7538 : _7535;
    assign _7529 = _7527[1:1];
    assign _7543 = _7529 ? _7542 : _7539;
    assign _7528 = _7527[2:2];
    assign _7547 = _7528 ? _7546 : _7543;
    assign _7566 = _7547 & _7565;
    assign _10320 = _7566[0:0];
    assign _10322 = { _10320,
                      _10321 };
    assign _7558 = _7554[4:3];
    assign _10263 = _2132[4:0];
    assign _10259 = _2215[3:0];
    assign _10261 = _10259 == _3753;
    assign _10256 = _2215[4:4];
    assign _10257 = ~ _10256;
    assign _10254 = _2215[5:5];
    assign _10255 = _4674 & _10254;
    assign _10258 = _10255 & _10257;
    assign _10262 = _10258 & _10261;
    assign _10264 = _10262 ? _10263 : _7554;
    assign _456 = _10264;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7554 <= _11082;
        else
            _7554 <= _456;
    end
    assign _7555 = _7554[2:0];
    assign _7527 = _7526[2:0];
    assign _7556 = _7527 == _7555;
    assign _7559 = _7556 ? _7558 : _3799;
    assign _7525 = _7517[39:35];
    assign _7524 = _7517[34:30];
    assign _7523 = _7517[29:25];
    assign _7522 = _7517[24:20];
    assign _7521 = _7517[19:15];
    assign _7520 = _7517[14:10];
    assign _7519 = _7517[9:5];
    assign _10275 = _2132[4:0];
    assign _10272 = _2215[2:0];
    assign _10274 = _10272 == _11122;
    assign _10276 = _10274 ? _10275 : _7516;
    assign _10277 = _10271 ? _10276 : _7516;
    assign _457 = _10277;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7516 <= _11082;
        else
            _7516 <= _457;
    end
    assign _10281 = _2132[4:0];
    assign _10278 = _2215[2:0];
    assign _10280 = _10278 == _5951;
    assign _10282 = _10280 ? _10281 : _7513;
    assign _10283 = _10271 ? _10282 : _7513;
    assign _458 = _10283;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7513 <= _3603;
        else
            _7513 <= _458;
    end
    assign _10287 = _2132[4:0];
    assign _10284 = _2215[2:0];
    assign _10286 = _10284 == _5920;
    assign _10288 = _10286 ? _10287 : _7510;
    assign _10289 = _10271 ? _10288 : _7510;
    assign _459 = _10289;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7510 <= _8695;
        else
            _7510 <= _459;
    end
    assign _10293 = _2132[4:0];
    assign _10290 = _2215[2:0];
    assign _10292 = _10290 == _6103;
    assign _10294 = _10292 ? _10293 : _7507;
    assign _10295 = _10271 ? _10294 : _7507;
    assign _460 = _10295;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7507 <= _9543;
        else
            _7507 <= _460;
    end
    assign _10299 = _2132[4:0];
    assign _10296 = _2215[2:0];
    assign _10298 = _10296 == _4696;
    assign _10300 = _10298 ? _10299 : _7504;
    assign _10301 = _10271 ? _10300 : _7504;
    assign _461 = _10301;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7504 <= _8696;
        else
            _7504 <= _461;
    end
    assign _10305 = _2132[4:0];
    assign _10302 = _2215[2:0];
    assign _10304 = _10302 == _6099;
    assign _10306 = _10304 ? _10305 : _7501;
    assign _10307 = _10271 ? _10306 : _7501;
    assign _462 = _10307;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7501 <= _9491;
        else
            _7501 <= _462;
    end
    assign _10311 = _2132[4:0];
    assign _10308 = _2215[2:0];
    assign _10310 = _10308 == _6098;
    assign _10312 = _10310 ? _10311 : _7498;
    assign _10313 = _10271 ? _10312 : _7498;
    assign _463 = _10313;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7498 <= _9192;
        else
            _7498 <= _463;
    end
    assign _10317 = _2132[4:0];
    assign _10314 = _2215[2:0];
    assign _10316 = _10314 == _4693;
    assign _10318 = _10316 ? _10317 : _7495;
    assign _10269 = _2215[3:3];
    assign _10270 = ~ _10269;
    assign _10267 = _2215[4:4];
    assign _10265 = _2215[5:5];
    assign _10266 = _4674 & _10265;
    assign _10268 = _10266 & _10267;
    assign _10271 = _10268 & _10270;
    assign _10319 = _10271 ? _10318 : _7495;
    assign _464 = _10319;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _7495 <= _9384;
        else
            _7495 <= _464;
    end
    assign _7517 = { _7495,
                     _7498,
                     _7501,
                     _7504,
                     _7507,
                     _7510,
                     _7513,
                     _7516 };
    assign _7518 = _7517[4:0];
    assign _3233 = _1298[93:91];
    assign _3232 = _1286[93:91];
    assign _3231 = _1277[93:91];
    assign _3230 = _620[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3230;
        1:
            f_w_rx_pin = _3231;
        2:
            f_w_rx_pin = _3232;
        default:
            f_w_rx_pin = _3233;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _7526 = _7518;
        1:
            _7526 = _7519;
        2:
            _7526 = _7520;
        3:
            _7526 = _7521;
        4:
            _7526 = _7522;
        5:
            _7526 = _7523;
        6:
            _7526 = _7524;
        default:
            _7526 = _7525;
        endcase
    end
    assign _7548 = _7526[4:3];
    assign _7550 = _7548 == _3799;
    assign _7551 = ~ _7550;
    assign _7560 = _7551 ? _7548 : _7559;
    always @* begin
        case (_7560)
        0:
            _10329 = _10322;
        1:
            _10329 = _10325;
        2:
            _10329 = _10328;
        default:
            _10329 = _7566;
        endcase
    end
    assign _3240 = _1298[88:87];
    assign _3239 = _1286[88:87];
    assign _3238 = _1277[88:87];
    assign _3237 = _620[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3237;
        1:
            f_w_rx_op = _3238;
        2:
            f_w_rx_op = _3239;
        default:
            f_w_rx_op = _3240;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3799 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _10340 = f_rx_sr;
        1:
            _10340 = _10329;
        2:
            _10340 = _10339;
        default:
            _10340 = f_rx_sr;
        endcase
    end
    assign _10341 = f_act_en ? _10340 : f_rx_sr;
    assign _465 = _10341;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o12 <= _2157;
        else
            x_o12 <= _465;
    end
    assign _10348 = _551 ? _10347 : x_o12;
    assign f_rx_sr = _10348;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10368 <= _2157;
        else
            _10368 <= f_cmp_o3;
    end
    assign _10354 = f_cmp_op[6:4];
    assign _10356 = _10354 == _6103;
    assign _10351 = _6222 == _5920;
    assign _10352 = ~ _10351;
    assign _10353 = f_cmp_run & _10352;
    assign _10357 = _10353 & _10356;
    assign _10358 = _10357 ? f_cmp_res : f_cmp_r3;
    assign _10359 = f_cmp_run ? _10358 : f_cmp_r3;
    assign _10349 = x_v0 == _3817;
    assign _10360 = _10349 ? _10359 : f_cmp_r3;
    assign _10362 = f_start_ok ? _2157 : _10360;
    assign _467 = _10362;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_cmp_o3 <= _2157;
        else
            f_cmp_o3 <= _467;
    end
    assign _10369 = _551 ? _10368 : f_cmp_o3;
    assign f_cmp_r3 = _10369;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10389 <= _2157;
        else
            _10389 <= f_cmp_o2;
    end
    assign _10375 = f_cmp_op[6:4];
    assign _10377 = _10375 == _5920;
    assign _10372 = _6222 == _5920;
    assign _10373 = ~ _10372;
    assign _10374 = f_cmp_run & _10373;
    assign _10378 = _10374 & _10377;
    assign _10379 = _10378 ? f_cmp_res : f_cmp_r2;
    assign _10380 = f_cmp_run ? _10379 : f_cmp_r2;
    assign _10370 = x_v0 == _3817;
    assign _10381 = _10370 ? _10380 : f_cmp_r2;
    assign _10383 = f_start_ok ? _2157 : _10381;
    assign _469 = _10383;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_cmp_o2 <= _2157;
        else
            f_cmp_o2 <= _469;
    end
    assign _10390 = _551 ? _10389 : f_cmp_o2;
    assign f_cmp_r2 = _10390;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10410 <= _2157;
        else
            _10410 <= f_cmp_o1;
    end
    assign _10396 = f_cmp_op[6:4];
    assign _10398 = _10396 == _5951;
    assign _10393 = _6222 == _5920;
    assign _10394 = ~ _10393;
    assign _10395 = f_cmp_run & _10394;
    assign _10399 = _10395 & _10398;
    assign _10400 = _10399 ? f_cmp_res : f_cmp_r1;
    assign _10401 = f_cmp_run ? _10400 : f_cmp_r1;
    assign _10391 = x_v0 == _3817;
    assign _10402 = _10391 ? _10401 : f_cmp_r1;
    assign _10404 = f_start_ok ? _2157 : _10402;
    assign _471 = _10404;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_cmp_o1 <= _2157;
        else
            f_cmp_o1 <= _471;
    end
    assign _10411 = _551 ? _10410 : f_cmp_o1;
    assign f_cmp_r1 = _10411;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10431 <= _2157;
        else
            _10431 <= f_cmp_o0;
    end
    assign _10417 = f_cmp_op[6:4];
    assign _10419 = _10417 == _11122;
    assign _10414 = _6222 == _5920;
    assign _10415 = ~ _10414;
    assign _10416 = f_cmp_run & _10415;
    assign _10420 = _10416 & _10419;
    assign _10421 = _10420 ? f_cmp_res : f_cmp_r0;
    assign _10422 = f_cmp_run ? _10421 : f_cmp_r0;
    assign _10412 = x_v0 == _3817;
    assign _10423 = _10412 ? _10422 : f_cmp_r0;
    assign _10425 = f_start_ok ? _2157 : _10423;
    assign _473 = _10425;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_cmp_o0 <= _2157;
        else
            f_cmp_o0 <= _473;
    end
    assign _10432 = _551 ? _10431 : f_cmp_o0;
    assign f_cmp_r0 = _10432;
    assign _6223 = f_cmp_op[9:7];
    always @* begin
        case (_6223)
        0:
            f_cmp_a = f_cmp_r0;
        1:
            f_cmp_a = f_cmp_r1;
        2:
            f_cmp_a = f_cmp_r2;
        3:
            f_cmp_a = f_cmp_r3;
        4:
            f_cmp_a = f_rx_sr;
        5:
            f_cmp_a = _6235;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _6242;
        endcase
    end
    assign _6244 = { gnd,
                     f_cmp_a };
    assign _6268 = _6244 + _6267;
    assign _6280 = _6268 + _6279;
    assign _6281 = _6280[7:0];
    assign _6222 = f_cmp_op[2:0];
    always @* begin
        case (_6222)
        0:
            f_cmp_res = _6281;
        1:
            f_cmp_res = _6281;
        2:
            f_cmp_res = _6281;
        3:
            f_cmp_res = _6281;
        4:
            f_cmp_res = _6282;
        5:
            f_cmp_res = _6283;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _6286;
        endcase
    end
    assign _6289 = f_cmp_res == _2157;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10443 <= _1853;
        else
            _10443 <= x_o53;
    end
    assign _10434 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _10433 = x_v0 == _3817;
    assign _10435 = _10433 ? _10434 : f_cmp_z;
    assign _10437 = f_start_ok ? _1853 : _10435;
    assign _475 = _10437;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o53 <= _1853;
        else
            x_o53 <= _475;
    end
    assign _10444 = _551 ? _10443 : x_o53;
    assign f_cmp_z = _10444;
    assign _6221 = f_cmp_op[22:22];
    assign f_cmp_z1 = _6221 ? _6289 : f_cmp_z;
    assign _6211 = f_rec[239:224];
    assign _6212 = _6211[2:0];
    always @* begin
        case (_6212)
        0:
            _6307 = vdd;
        1:
            _6307 = f_cmp_z1;
        2:
            _6307 = _6291;
        3:
            _6307 = f_cmp_c1;
        4:
            _6307 = _6303;
        5:
            _6307 = f_cmp_n1;
        6:
            _6307 = _6306;
        default:
            _6307 = gnd;
        endcase
    end
    assign _10449 = _6307 ? _10448 : _10447;
    assign _10450 = ~ _10449;
    assign _10451 = _8501 ? _10450 : x_v2;
    assign _10452 = f_cmp_run ? _10451 : x_v2;
    assign _10446 = x_v0 == _3817;
    assign _10453 = _10446 ? _10452 : x_v2;
    assign _10445 = x_v0 == _2149;
    assign _10460 = _10445 ? _10459 : _10453;
    assign _10462 = f_start_ok ? _10461 : _10460;
    assign _477 = _10462;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o2 <= _3598;
        else
            x_o2 <= _477;
    end
    assign _10466 = _551 ? _10465 : x_o2;
    assign x_v2 = _10466;
    assign _1298 = f_rec[511:412];
    assign _1299 = _1298[99:94];
    assign _2037 = ~ _1299;
    assign _1286 = f_rec[411:312];
    assign _1287 = _1286[99:94];
    assign _1758 = ~ _1287;
    assign _1545 = ~ _1278;
    assign _1332 = ~ _621;
    always @* begin
        case (f_winner)
        0:
            _6773 = _1332;
        1:
            _6773 = _1545;
        2:
            _6773 = _1758;
        default:
            _6773 = _2037;
        endcase
    end
    assign _6774 = _6773 == x_v2;
    assign _6775 = ~ _6774;
    assign _10474 = _6775 ? _2157 : _10472;
    assign _10472 = f_late ? f_changed_all : _2157;
    assign _10475 = _2044 ? _10474 : _10472;
    assign _10469 = x_v0 == _3817;
    assign _10470 = _10469 ? f_changed_all : f_changed;
    assign _10468 = x_v0 == _2149;
    assign _10476 = _10468 ? _10475 : _10470;
    assign _10467 = x_v0 == _2148;
    assign _10477 = _10467 ? f_changed_all : _10476;
    assign _10479 = f_start_ok ? _2157 : _10477;
    assign _479 = _10479;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o7 <= _2157;
        else
            x_o7 <= _479;
    end
    assign _10486 = _551 ? _10485 : x_o7;
    assign f_changed = _10486;
    assign _640 = f_changed | f_chg_now;
    assign f_changed_all = _640 | _644;
    assign _1348 = f_changed_all & f_chgmask1;
    assign _1350 = _1348 == _2157;
    assign _1351 = ~ _1350;
    assign f_chgmask1 = _1277[7:0];
    assign _1347 = f_chgmask1 == _2157;
    assign _1352 = _1347 | _1351;
    assign _1341 = _1277[46:39];
    assign _1339 = _1277[54:47];
    assign _482 = pins_in;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _569 <= _2157;
        else
            _569 <= _482;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_pins_s <= _2157;
        else
            f_pins_s <= _569;
    end
    assign _1340 = f_pins_s ^ _1339;
    assign _1342 = _1340 & _1341;
    assign _1344 = _1342 == _2157;
    assign _1277 = f_rec[255:156];
    assign _1278 = _1277[99:94];
    assign _1280 = _1278 == _3598;
    assign f_valid1 = ~ _1280;
    assign _1345 = f_valid1 & _1344;
    assign _1353 = _1345 & _1352;
    assign _1475 = _1353 & _1474;
    assign _1485 = _1475 & _1484;
    assign _1530 = _1485 & _1529;
    assign _1531 = f_in_eval & _1530;
    assign _1535 = _1531 & _1534;
    assign _1536 = _1535 & _1322;
    assign f_fire1 = _1536 & _1550;
    assign _1769 = f_fire1 ? _2148 : _1767;
    assign f_winner = f_fire0 ? _3799 : _1769;
    always @* begin
        case (f_winner)
        0:
            _7720 = _7716;
        1:
            _7720 = _7717;
        2:
            _7720 = _7718;
        default:
            _7720 = _7719;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7721 : _7720;
    assign _10487 = f_a_rst[0:0];
    assign _3910 = f_beat == _5920;
    assign f_in_fetch = x_v0 == _2148;
    assign f_entry_now = f_in_fetch & _3910;
    assign f_act_en = f_entry_now | _2044;
    assign _10488 = f_act_en & _10487;
    assign _10504 = _10488 ? _10503 : _10501;
    assign _10506 = f_start_ok ? _2012 : _10504;
    assign _483 = _10506;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            ck0_reg <= _2012;
        else
            ck0_reg <= _483;
    end
    assign _10513 = _551 ? _10512 : ck0_reg;
    assign f_clk0 = _10513;
    always @* begin
        case (_3551)
        0:
            _3557 = f_clk0;
        1:
            _3557 = x_v9;
        2:
            _3557 = x_v8;
        default:
            _3557 = x_v8;
        endcase
    end
    assign _3556 = f_rec[40:25];
    assign _3558 = _3556 < _3557;
    assign _3551 = f_rec[24:23];
    assign _3553 = _3551 == _3817;
    assign _3554 = ~ _3553;
    assign _3549 = ~ _2044;
    assign _663 = f_beat < _6099;
    assign _660 = f_rec[55:55];
    assign _661 = f_in_eval & _660;
    assign f_late = _661 & _663;
    assign _3547 = ~ f_late;
    assign _3548 = f_in_eval & _3547;
    assign _3550 = _3548 & _3549;
    assign _3555 = _3550 & _3554;
    assign _3559 = _3555 & _3558;
    assign _3561 = _3559 & _3560;
    assign _3592 = _3561 | f_unexp_now;
    assign f_viol_now = _3592 | f_amb_now;
    assign _10529 = f_viol_now ? _10528 : _10525;
    assign _10532 = _2044 ? _10531 : _10529;
    assign _8500 = f_beat == _6098;
    assign _6219 = f_rec[223:200];
    assign _6218 = f_rec[199:176];
    assign _6217 = f_rec[175:152];
    assign _6216 = f_rec[151:128];
    assign _6215 = f_rec[127:104];
    assign _6214 = f_rec[103:80];
    assign _6213 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _6213;
        1:
            f_cmp_op = _6214;
        2:
            f_cmp_op = _6215;
        3:
            f_cmp_op = _6216;
        4:
            f_cmp_op = _6217;
        5:
            f_cmp_op = _6218;
        default:
            f_cmp_op = _6219;
        endcase
    end
    assign _8498 = f_cmp_op[23:23];
    assign _8501 = _8498 | _8500;
    assign _10520 = _8501 ? _11122 : _10518;
    assign _10518 = f_beat + _5951;
    assign _6419 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _6419;
    assign _10521 = f_cmp_run ? _10520 : _10518;
    assign _10516 = x_v0 == _3817;
    assign _10522 = _10516 ? _10521 : f_beat;
    assign _10515 = x_v0 == _2149;
    assign _10533 = _10515 ? _10532 : _10522;
    assign _10514 = x_v0 == _2148;
    assign _10541 = _10514 ? _10540 : _10533;
    assign _10543 = f_start_ok ? _11122 : _10541;
    assign _485 = _10543;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o1 <= _11122;
        else
            x_o1 <= _485;
    end
    assign _10550 = _551 ? _10549 : x_o1;
    assign f_beat = _10550;
    assign _10556 = f_beat == _4696;
    assign f_in_compute = x_v0 == _3817;
    assign _10554 = ~ f_in_compute;
    assign _10557 = _10554 & _10556;
    assign _10558 = _10557 ? _673 : x_v3;
    assign _10553 = x_v0 == _3817;
    assign _10559 = _10553 ? _10558 : x_v3;
    assign _10552 = x_v0 == _2149;
    assign _10562 = _10552 ? _10561 : _10559;
    assign _10551 = x_v0 == _2148;
    assign _10564 = _10551 ? _10563 : _10562;
    assign _487 = _10564;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o3 <= _10566;
        else
            x_o3 <= _487;
    end
    assign _10568 = _551 ? _10567 : x_o3;
    assign x_v3 = _10568;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _620 = f_rec[155:56];
    assign _621 = _620[99:94];
    assign _623 = _621 == _3598;
    assign f_valid0 = ~ _623;
    assign _631 = f_valid0 & _630;
    assign _651 = _631 & _650;
    assign _1021 = _651 & _1020;
    assign _1204 = _1021 & _1203;
    assign _1263 = _1204 & _1262;
    assign _1264 = f_in_eval & _1263;
    assign _1270 = _1264 & _1269;
    assign _1323 = _1270 & _1322;
    assign f_fire0 = _1323 & _1337;
    assign _1881 = f_fire0 | f_fire1;
    assign _1882 = _1881 | f_fire2;
    assign _2044 = _1882 | f_fire3;
    assign _10569 = ~ _2044;
    assign f_in_eval = x_v0 == _2149;
    assign _10570 = f_in_eval & _10569;
    assign _10571 = _10570 & f_viol_now;
    assign _10578 = _10571 & _10577;
    assign _489 = _10578;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3904 <= _1853;
        else
            _3904 <= _489;
    end
    assign _3905 = _551 & _3904;
    assign _3907 = _3905 & _3906;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3899 <= _1853;
        else
            _3899 <= _3896;
    end
    assign _3900 = _551 & _3899;
    assign _10581 = _2132[1:1];
    assign _10580 = _5762 == _1861;
    assign _10582 = _10580 ? _10581 : _1853;
    assign _10583 = _5760 ? _10582 : _1853;
    assign _490 = _10583;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3896 <= _1853;
        else
            _3896 <= _490;
    end
    assign _3901 = _3896 | _3900;
    assign f_stop_me = _3901 | _3907;
    assign _10922 = f_stop_me ? _3799 : _10920;
    assign _3888 = _3887 & _551;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3891 <= _1853;
        else
            _3891 <= _3888;
    end
    assign _3892 = f_slot & _3891;
    assign _3882 = _3881 & f_slot;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3885 <= _1853;
        else
            _3885 <= _3882;
    end
    assign _10585 = _5762 == _3687;
    assign _10586 = _10585 ? _2132 : _2048;
    assign _10587 = _5760 ? _10586 : _2048;
    assign _491 = _10587;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2048 <= _2157;
        else
            _2048 <= _491;
    end
    assign _2049 = _2048[2:2];
    assign _10597 = 8'b11111101;
    assign _10598 = _2132 & _10597;
    assign _10593 = _2215[3:0];
    assign _10595 = _10593 == _3759;
    assign _10590 = _2215[4:4];
    assign _10591 = ~ _10590;
    assign _10588 = _2215[5:5];
    assign _10589 = _4674 & _10588;
    assign _10592 = _10589 & _10591;
    assign _10596 = _10592 & _10595;
    assign _10599 = _10596 ? _10598 : _599;
    assign _492 = _10599;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _599 <= _2157;
        else
            _599 <= _492;
    end
    assign _3878 = _599[5:5];
    assign _3879 = _3878 & _2049;
    assign _3880 = ~ _3879;
    assign _3870 = { gnd,
                     _2069 };
    assign _3869 = { gnd,
                     _2061 };
    assign _3871 = _3869 + _3870;
    assign _3872 = _2313 < _3871;
    assign _3873 = ~ _3872;
    assign _10600 = _6033 & _559;
    assign _10608 = _10600 ? _10607 : _2061;
    assign _493 = _10608;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2061 <= _2144;
        else
            _2061 <= _493;
    end
    assign _3866 = _2061 < _2066;
    assign _3867 = ~ _3866;
    assign _10612 = _2132[5:0];
    assign _10609 = 16'b0000000001010100;
    assign _10610 = _2215 == _10609;
    assign _10611 = _4670 & _10610;
    assign _10613 = _10611 ? _10612 : _3862;
    assign _494 = _10613;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3862 <= _3598;
        else
            _3862 <= _494;
    end
    assign _3863 = { gnd,
                     _3862 };
    assign _3864 = _3863 < _2069;
    assign _2067 = 7'b1000000;
    assign _10618 = _2067 < _10607;
    assign _10616 = _10607 == _2144;
    assign _10619 = _10616 | _10618;
    assign _10621 = _10619 ? _2067 : _10607;
    assign _10614 = _6037 & _559;
    assign _10622 = _10614 ? _10621 : _2069;
    assign _495 = _10622;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2069 <= _2067;
        else
            _2069 <= _495;
    end
    assign _10626 = _2132[5:0];
    assign _10623 = 16'b0000000001010011;
    assign _10624 = _2215 == _10623;
    assign _10625 = _4670 & _10624;
    assign _10627 = _10625 ? _10626 : _3857;
    assign _496 = _10627;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3857 <= _3598;
        else
            _3857 <= _496;
    end
    assign _3858 = { gnd,
                     _3857 };
    assign _3859 = _3858 < _2069;
    assign _3865 = _3859 & _3864;
    assign _3868 = _3865 & _3867;
    assign _3874 = _3868 & _3873;
    assign _3854 = ~ _551;
    assign _3875 = _3854 | _3874;
    assign _3850 = { gnd,
                     _2066 };
    assign _3851 = _2313 < _3850;
    assign _3852 = ~ _3851;
    assign _10630 = _2132[5:0];
    assign _10629 = _5762 == _3699;
    assign _10631 = _10629 ? _10630 : _3846;
    assign _10632 = _5760 ? _10631 : _3846;
    assign _497 = _10632;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3846 <= _3598;
        else
            _3846 <= _497;
    end
    assign _3847 = { gnd,
                     _3846 };
    assign _3848 = _3847 < _2066;
    assign _10637 = _2067 < _10607;
    assign _10605 = _10603[6:0];
    assign _10604 = _10603[7:7];
    assign _10607 = _10604 ? _2144 : _10605;
    assign _10635 = _10607 == _2144;
    assign _10638 = _10635 | _10637;
    assign _10640 = _10638 ? _2067 : _10607;
    assign _10633 = _6029 & _559;
    assign _10641 = _10633 ? _10640 : _2066;
    assign _498 = _10641;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2066 <= _2067;
        else
            _2066 <= _498;
    end
    assign _10643 = _2132[5:0];
    assign _10642 = _5762 == _3693;
    assign _10644 = _10642 ? _10643 : _3841;
    assign _10645 = _5760 ? _10644 : _3841;
    assign _499 = _10645;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3841 <= _3598;
        else
            _3841 <= _499;
    end
    assign gnd = 1'b0;
    assign _3842 = { gnd,
                     _3841 };
    assign _3843 = _3842 < _2066;
    assign _3849 = _3843 & _3848;
    assign _3853 = _3849 & _3852;
    assign _3876 = _3853 & _3875;
    assign _10652 = _10651 ? _2132 : _10648;
    assign _10653 = _5901 ? _10652 : _10648;
    assign _500 = _10653;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10648 <= _2157;
        else
            _10648 <= _500;
    end
    assign _10660 = _10659 ? _2132 : _10656;
    assign _10661 = _5901 ? _10660 : _10656;
    assign _501 = _10661;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10656 <= _2157;
        else
            _10656 <= _501;
    end
    assign _10668 = _10667 ? _2132 : _10664;
    assign _10669 = _5901 ? _10668 : _10664;
    assign _502 = _10669;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10664 <= _2157;
        else
            _10664 <= _502;
    end
    assign _10676 = _10675 ? _2132 : _10672;
    assign _10677 = _5901 ? _10676 : _10672;
    assign _503 = _10677;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10672 <= _2157;
        else
            _10672 <= _503;
    end
    assign _10882 = { _10672,
                      _10664,
                      _10656,
                      _10648 };
    assign _10880 = 32'b11111111111111111111111111111111;
    assign _10792 = 32'b11101101101110001000001100100000;
    assign _10790 = _10784[31:1];
    assign _10791 = { _1853,
                      _10790 };
    assign _10793 = _10791 ^ _10792;
    assign _10787 = _10784[31:1];
    assign _10788 = { _1853,
                      _10787 };
    assign _10780 = _10774[31:1];
    assign _10781 = { _1853,
                      _10780 };
    assign _10783 = _10781 ^ _10792;
    assign _10777 = _10774[31:1];
    assign _10778 = { _1853,
                      _10777 };
    assign _10770 = _10764[31:1];
    assign _10771 = { _1853,
                      _10770 };
    assign _10773 = _10771 ^ _10792;
    assign _10767 = _10764[31:1];
    assign _10768 = { _1853,
                      _10767 };
    assign _10760 = _10754[31:1];
    assign _10761 = { _1853,
                      _10760 };
    assign _10763 = _10761 ^ _10792;
    assign _10757 = _10754[31:1];
    assign _10758 = { _1853,
                      _10757 };
    assign _10750 = _10744[31:1];
    assign _10751 = { _1853,
                      _10750 };
    assign _10753 = _10751 ^ _10792;
    assign _10747 = _10744[31:1];
    assign _10748 = { _1853,
                      _10747 };
    assign _10740 = _10734[31:1];
    assign _10741 = { _1853,
                      _10740 };
    assign _10743 = _10741 ^ _10792;
    assign _10737 = _10734[31:1];
    assign _10738 = { _1853,
                      _10737 };
    assign _10730 = _10724[31:1];
    assign _10731 = { _1853,
                      _10730 };
    assign _10733 = _10731 ^ _10792;
    assign _10727 = _10724[31:1];
    assign _10728 = { _1853,
                      _10727 };
    assign _10720 = _10714[31:1];
    assign _10721 = { _1853,
                      _10720 };
    assign _10723 = _10721 ^ _10792;
    assign _10717 = _10714[31:1];
    assign _10718 = { _1853,
                      _10717 };
    assign _10711 = _505[127:120];
    assign _10710 = _505[119:112];
    assign _10709 = _505[111:104];
    assign _10708 = _505[103:96];
    assign _10707 = _505[95:88];
    assign _10706 = _505[87:80];
    assign _10705 = _505[79:72];
    assign _10704 = _505[71:64];
    assign _10703 = _505[63:56];
    assign _10702 = _505[55:48];
    assign _10701 = _505[47:40];
    assign _10700 = _505[39:32];
    assign _10699 = _505[31:24];
    assign _10698 = _505[23:16];
    assign _10697 = _505[15:8];
    assign _505 = ram_rec_rdata;
    assign _10696 = _505[7:0];
    assign _10693 = f_sw_cnt[3:0];
    assign _10695 = _10693 - _3687;
    always @* begin
        case (_10695)
        0:
            _10712 = _10696;
        1:
            _10712 = _10697;
        2:
            _10712 = _10698;
        3:
            _10712 = _10699;
        4:
            _10712 = _10700;
        5:
            _10712 = _10701;
        6:
            _10712 = _10702;
        7:
            _10712 = _10703;
        8:
            _10712 = _10704;
        9:
            _10712 = _10705;
        10:
            _10712 = _10706;
        11:
            _10712 = _10707;
        12:
            _10712 = _10708;
        13:
            _10712 = _10709;
        14:
            _10712 = _10710;
        default:
            _10712 = _10711;
        endcase
    end
    assign _10713 = { _604,
                      _10712 };
    assign _10690 = f_sw_cnt == _1868;
    assign _10691 = ~ _10690;
    assign _10795 = _10691 ? _10794 : _10688;
    assign _10688 = _10683 ? _10880 : _10686;
    assign _10796 = f_sweeping ? _10795 : _10688;
    assign _506 = _10796;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10686 <= _10880;
        else
            _10686 <= _506;
    end
    assign _10714 = _10686 ^ _10713;
    assign _10715 = _10714[0:0];
    assign _10724 = _10715 ? _10723 : _10718;
    assign _10725 = _10724[0:0];
    assign _10734 = _10725 ? _10733 : _10728;
    assign _10735 = _10734[0:0];
    assign _10744 = _10735 ? _10743 : _10738;
    assign _10745 = _10744[0:0];
    assign _10754 = _10745 ? _10753 : _10748;
    assign _10755 = _10754[0:0];
    assign _10764 = _10755 ? _10763 : _10758;
    assign _10765 = _10764[0:0];
    assign _10774 = _10765 ? _10773 : _10768;
    assign _10775 = _10774[0:0];
    assign _10784 = _10775 ? _10783 : _10778;
    assign _10785 = _10784[0:0];
    assign _10794 = _10785 ? _10793 : _10788;
    assign _10881 = _10794 ^ _10880;
    assign f_sw_match = _10881 == _10882;
    assign _10884 = f_sw_last ? f_sw_match : _10879;
    assign _10886 = _10867 ? _1853 : _10884;
    assign _2237 = ~ f_sweeping;
    assign _2236 = _2235 & _559;
    assign f_store_we = _2236 & _2237;
    assign _10874 = f_store_we | _10864;
    assign _10875 = _10874 | f_spec_we;
    assign _10877 = _10875 ? _1853 : f_image_valid;
    assign _10879 = _10683 ? _1853 : _10877;
    assign _2311 = 8'b10000000;
    assign _10818 = _2311 < _10603;
    assign _10809 = _10808 ? _2132 : _10603;
    assign _10810 = _5901 ? _10809 : _10603;
    assign _10811 = _10805 ? _2132 : _10810;
    assign _10812 = _10802 ? _2132 : _10811;
    assign _10813 = _10799 ? _2132 : _10812;
    assign _507 = _10813;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10603 <= _2157;
        else
            _10603 <= _507;
    end
    assign _10816 = _10603 == _2157;
    assign _10819 = _10816 | _10818;
    assign _10821 = _10819 ? _2311 : _10603;
    assign _10814 = _6025 & _559;
    assign _10822 = _10814 ? _10821 : _2313;
    assign _508 = _10822;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2313 <= _2311;
        else
            _2313 <= _508;
    end
    assign _2315 = { _2313,
                     _11082 };
    assign _10825 = 13'b0000000000001;
    assign _10826 = f_sw_cnt + _10825;
    assign _10824 = _10683 ? _1868 : f_sw_cnt;
    assign _10827 = f_sweeping ? _10826 : _10824;
    assign _509 = _10827;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_sw_cnt <= _1868;
        else
            f_sw_cnt <= _509;
    end
    assign f_sw_last = f_sw_cnt == _2315;
    assign _10870 = f_sw_last ? _1853 : _10860;
    assign _10797 = 16'b0000000001000010;
    assign _10798 = _2215 == _10797;
    assign _10799 = _4670 & _10798;
    assign _10830 = _10799 ? _4732 : _1853;
    assign _510 = _10830;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6037 <= _1853;
        else
            _6037 <= _510;
    end
    assign _10800 = 16'b0000000001000001;
    assign _10801 = _2215 == _10800;
    assign _10802 = _4670 & _10801;
    assign _10833 = _10802 ? _4732 : _1853;
    assign _511 = _10833;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6033 <= _1853;
        else
            _6033 <= _511;
    end
    assign _10803 = 16'b0000000001000000;
    assign _10804 = _2215 == _10803;
    assign _10805 = _4670 & _10804;
    assign _10836 = _10805 ? _4732 : _1853;
    assign _512 = _10836;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6029 <= _1853;
        else
            _6029 <= _512;
    end
    assign _8459 = _6029 | _6033;
    assign _8460 = _8459 | _6037;
    assign _8461 = _8460 & _559;
    assign _10806 = _2215[3:0];
    assign _10808 = _10806 == _3765;
    assign _10839 = _10808 ? _4732 : _1853;
    assign _10840 = _5901 ? _10839 : _1853;
    assign _513 = _10840;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _6025 <= _1853;
        else
            _6025 <= _513;
    end
    assign _8458 = _6025 & _559;
    assign f_spec_we = _8458 | _8461;
    assign _10649 = _2215[3:0];
    assign _10651 = _10649 == _3729;
    assign _10843 = _10651 ? _4732 : _1853;
    assign _10657 = _2215[3:0];
    assign _10659 = _10657 == _3735;
    assign _10845 = _10659 ? _4732 : _10843;
    assign _10665 = _2215[3:0];
    assign _10667 = _10665 == _3741;
    assign _10847 = _10667 ? _4732 : _10845;
    assign _10673 = _2215[3:0];
    assign _10675 = _10673 == _3747;
    assign _10849 = _10675 ? _4732 : _10847;
    assign _5900 = _2215[4:4];
    assign _5897 = _2215[5:5];
    assign _5898 = ~ _5897;
    assign _5899 = _4674 & _5898;
    assign _5901 = _5899 & _5900;
    assign _10850 = _5901 ? _10849 : _1853;
    assign _514 = _10850;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10864 <= _1853;
        else
            _10864 <= _514;
    end
    assign _2503 = _2116 == _5951;
    assign _2504 = _2115 & _2503;
    assign _10853 = _2504 ? _4732 : _1853;
    assign _515 = _10853;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2235 <= _1853;
        else
            _2235 <= _515;
    end
    assign _10861 = _3834 | _2235;
    assign _10865 = _10861 | _10864;
    assign _10866 = _10865 | f_spec_we;
    assign _10867 = f_sweeping & _10866;
    assign _10872 = _10867 ? _1853 : _10870;
    assign _10682 = ~ f_sweeping;
    assign _10856 = _2132[4:4];
    assign _10855 = _5762 == _1861;
    assign _10857 = _10855 ? _10856 : _1853;
    assign _10858 = _5760 ? _10857 : _1853;
    assign _516 = _10858;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10680 <= _1853;
        else
            _10680 <= _516;
    end
    assign _10681 = _10680 & _559;
    assign _10683 = _10681 & _10682;
    assign _10860 = _10683 ? _4732 : f_sweeping;
    assign _10873 = f_sweeping ? _10872 : _10860;
    assign _517 = _10873;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_sweeping <= _1853;
        else
            f_sweeping <= _517;
    end
    assign _10887 = f_sweeping ? _10886 : _10879;
    assign _518 = _10887;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            f_image_valid <= _1853;
        else
            f_image_valid <= _518;
    end
    assign _10890 = _2132[0:0];
    assign _5762 = _2215[3:0];
    assign _10889 = _5762 == _1861;
    assign _10891 = _10889 ? _10890 : _1853;
    assign _5758 = _2215[4:4];
    assign _5759 = ~ _5758;
    assign _5755 = _2215[5:5];
    assign _5756 = ~ _5755;
    assign _4674 = _4670 & _4673;
    assign _5757 = _4674 & _5756;
    assign _5760 = _5757 & _5759;
    assign _10892 = _5760 ? _10891 : _1853;
    assign _519 = _10892;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _3834 <= _1853;
        else
            _3834 <= _519;
    end
    assign _3838 = _3834 & f_image_valid;
    assign _3877 = _3838 & _3876;
    assign _3881 = _3877 & _3880;
    assign _3886 = _3881 | _3885;
    assign _10893 = ~ _1041;
    assign _10894 = _551 & _10893;
    assign _520 = _10894;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _1041 <= _1853;
        else
            _1041 <= _520;
    end
    assign f_slot = _551 & _1041;
    assign _3831 = ~ f_slot;
    assign _3887 = _3831 & _3886;
    assign f_start_ok = _3887 | _3892;
    assign _10924 = f_start_ok ? _2148 : _10922;
    assign _521 = _10924;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            x_o0 <= _3799;
        else
            x_o0 <= _521;
    end
    assign _551 = _550[6:6];
    assign _10928 = _551 ? _10927 : x_o0;
    assign x_v0 = _10928;
    assign _547 = x_v0 == _3799;
    assign _559 = _547 & _558;
    assign _10929 = ~ _559;
    assign _523 = _10929;
    assign _10933 = ~ _523;
    assign _10931 = _2215 == _6144;
    assign _4669 = _2116 == _11122;
    assign _2114 = ~ _2113;
    assign _2109 = _2103 & _2108;
    assign _2115 = _2109 & _2114;
    assign _4670 = _2115 & _4669;
    assign _10932 = _4670 & _10931;
    assign _10934 = _10932 & _10933;
    assign _10938 = _10934 ? _10937 : _550;
    assign _524 = _10938;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _550 <= _2144;
        else
            _550 <= _524;
    end
    assign _11011 = _550[6:4];
    assign _11014 = { _11011,
                      _1853,
                      _11013 };
    assign _11010 = _2215[2:0];
    always @* begin
        case (_11010)
        0:
            _11029 = _11014;
        1:
            _11029 = _3354;
        2:
            _11029 = _11016;
        3:
            _11029 = _11018;
        4:
            _11029 = _11020;
        5:
            _11029 = _11022;
        6:
            _11029 = _11024;
        default:
            _11029 = _11028;
        endcase
    end
    assign _11007 = 13'b0000000001010;
    assign _11006 = _2215[15:3];
    assign _11008 = _11006 == _11007;
    assign _11030 = _11008 ? _11029 : _2157;
    assign _11004 = 16'b0000000001001010;
    assign _11005 = _2215 == _11004;
    assign _11033 = _11005 ? _11032 : _11030;
    assign _11003 = _2215 == _6158;
    assign _11038 = _11003 ? _11037 : _11033;
    assign _11001 = _2215 == _6156;
    assign _11039 = _11001 ? _2406 : _11038;
    assign _10998 = 14'b00000000010000;
    assign _10997 = _2215[15:2];
    assign _10999 = _10997 == _10998;
    assign _11046 = _10999 ? _11045 : _11039;
    assign _10957 = _2215[15:3];
    assign _10959 = { _10957,
                      _11122 };
    assign _10956 = _2215 + _10495;
    assign _10951 = _2215[2:0];
    assign _10953 = _10951 == _6099;
    assign _10950 = _2116 == _6103;
    assign _10954 = _10950 & _10953;
    assign _10960 = _10954 ? _10959 : _10956;
    assign _10946 = _2215[15:8];
    assign _10947 = { _10946,
                      _2132 };
    assign _10943 = _2215[7:0];
    assign _10944 = { _2132,
                      _10943 };
    assign _10942 = _2106 == _2148;
    assign _10945 = _10942 ? _10944 : _2215;
    assign _10940 = _2106 == _2149;
    assign _10948 = _10940 ? _10947 : _10945;
    assign _10961 = _2108 ? _10960 : _10948;
    assign _10962 = _2103 ? _10961 : _2215;
    assign _525 = _10962;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2215 <= _2012;
        else
            _2215 <= _525;
    end
    assign _4671 = _2215[15:6];
    assign _4673 = _4671 == _2775;
    assign _11135 = _4673 ? _11134 : _11046;
    assign _2116 = _2112[2:0];
    always @* begin
        case (_2116)
        0:
            _11159 = _11135;
        1:
            _11159 = _2157;
        2:
            _11159 = _11142;
        3:
            _11159 = _11152;
        4:
            _11159 = _2157;
        5:
            _11159 = _11155;
        6:
            _11159 = _2157;
        default:
            _11159 = _11158;
        endcase
    end
    assign _527 = mosi;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2128 <= _1853;
        else
            _2128 <= _527;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2131 <= _1853;
        else
            _2131 <= _2128;
    end
    assign _10963 = _2132[6:0];
    assign _10964 = _2097 ? _10963 : _2125;
    assign _528 = _10964;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2125 <= _2144;
        else
            _2125 <= _528;
    end
    assign _2132 = { _2125,
                     _2131 };
    assign _10970 = _2106 == _3799;
    assign _10971 = _10970 ? _2132 : _2112;
    assign _10972 = _2103 ? _10971 : _2112;
    assign _10974 = _10968 ? _2157 : _10972;
    assign _529 = _10974;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2112 <= _2157;
        else
            _2112 <= _529;
    end
    assign _2113 = _2112[7:7];
    assign _10979 = _2106 + _2148;
    assign _10976 = _2106 == _3817;
    assign _10977 = ~ _10976;
    assign _10980 = _10977 ? _10979 : _2106;
    assign _2102 = _2100 == _4693;
    assign _2103 = _2097 & _2102;
    assign _10981 = _2103 ? _10980 : _2106;
    assign _10983 = _10968 ? _3799 : _10981;
    assign _530 = _10983;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2106 <= _3799;
        else
            _2106 <= _530;
    end
    assign _2108 = _2106 == _3817;
    assign _10995 = _2108 & _2113;
    assign _11160 = _10995 ? _11159 : _2157;
    assign _10992 = _10991[6:0];
    assign _10994 = { _10992,
                      _1853 };
    assign _10985 = _2100 + _5951;
    assign _2096 = ~ _2095;
    assign _2092 = _2085 & _2091;
    assign _2097 = _2092 & _2096;
    assign _10986 = _2097 ? _10985 : _2100;
    assign _10988 = _10968 ? _11122 : _10986;
    assign _531 = _10988;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2100 <= _11122;
        else
            _2100 <= _531;
    end
    assign _6009 = _2100 == _11122;
    assign _11161 = _6009 ? _11160 : _10994;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2095 <= _1853;
        else
            _2095 <= _2091;
    end
    assign _533 = sck;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2088 <= _1853;
        else
            _2088 <= _533;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2091 <= _1853;
        else
            _2091 <= _2088;
    end
    assign _6002 = ~ _2091;
    assign _6003 = _2085 & _6002;
    assign _6004 = _6003 & _2095;
    assign _11162 = _6004 ? _11161 : _10991;
    assign _10967 = ~ _2084;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10966 <= vdd;
        else
            _10966 <= _2084;
    end
    assign _10968 = _10966 & _10967;
    assign _11166 = _10968 ? _11165 : _11162;
    assign _534 = _11166;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _10991 <= _2157;
        else
            _10991 <= _534;
    end
    assign _11167 = _10991[7:7];
    assign vdd = 1'b1;
    assign _536 = clear;
    assign _538 = clock;
    assign _540 = cs_n;
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2082 <= vdd;
        else
            _2082 <= _540;
    end
    always @(posedge _538 or posedge _536) begin
        if (_536)
            _2084 <= vdd;
        else
            _2084 <= _2082;
    end
    assign _2085 = ~ _2084;
    assign _11168 = _2085 & _11167;
    assign x_v29 = f_age0;
    assign x_v28 = f_age1;
    assign x_v27 = f_age2;
    assign x_v26 = f_age3;
    assign x_v25 = f_age4;
    assign x_v24 = f_age5;
    assign x_v23 = f_age6;
    assign x_v22 = f_age7;
    assign tr_gap = f_tr_gap;
    assign x_v13 = f_prev_rx;
    assign x_v11 = f_tx_sr;
    assign x_v18 = f_tx_last;
    assign x_v37 = f_tage0;
    assign x_v36 = f_tage1;
    assign x_v35 = f_tage2;
    assign x_v34 = f_tage3;
    assign x_v33 = f_tage4;
    assign x_v32 = f_tage5;
    assign x_v31 = f_tage6;
    assign x_v30 = f_tage7;
    assign x_v48 = f_ent_rst;
    assign x_v55 = f_cmp_n;
    assign x_v54 = f_cmp_c;
    assign x_v15 = f_rx_msb;
    assign x_v14 = f_rx_n;
    assign x_v12 = f_rx_sr;
    assign x_o49 = f_cmp_o3;
    assign x_v49 = f_cmp_r3;
    assign x_o50 = f_cmp_o2;
    assign x_v50 = f_cmp_r2;
    assign x_o51 = f_cmp_o1;
    assign x_v51 = f_cmp_r1;
    assign x_o52 = f_cmp_o0;
    assign x_v52 = f_cmp_r0;
    assign x_v53 = f_cmp_z;
    assign x_v7 = f_changed;
    assign x_o10 = ck0_reg;
    assign x_v10 = f_clk0;
    assign x_v1 = f_beat;
    assign miso = _11168;
    assign irq = _3625;
    assign viol = _3596;
    assign entry = _3591;
    assign dbg = _3584;
    assign pins_out = _3502;
    assign pins_oe = _3500;
    assign ram_rec_addr = _3351;
    assign ram_rec_re = _3336;
    assign ram_rec_we = _3326;
    assign ram_rec_wdata = _3308;
    assign ram_rec_bm = _2501;
    assign ram_cov_addr = _2232;
    assign ram_cov_re = _2206;
    assign ram_cov_we = _2201;
    assign ram_cov_wdata = _2182;

endmodule
