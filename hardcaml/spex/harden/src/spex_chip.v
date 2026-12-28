module spex_chip (
    ram_cov_rdata,
    pins_hn,
    ui_in,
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
    input [4:0] ui_in;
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

    wire [23:0] _613;
    wire [23:0] _616;
    wire [23:0] _617;
    wire [23:0] _1;
    reg [23:0] _614;
    wire [31:0] _2232;
    wire [11:0] _2226;
    wire _2223;
    wire _2224;
    wire [11:0] _2225;
    wire _2227;
    wire [11:0] _2228;
    wire [11:0] _2229;
    wire [11:0] _2215;
    wire [11:0] _1925;
    wire [11:0] _1922;
    wire [12:0] _1919;
    wire [8:0] _1916;
    wire [12:0] _1917;
    wire [12:0] _1918;
    wire [3:0] _1912;
    wire [3:0] _1884;
    wire [3:0] _1885;
    wire [3:0] _2;
    reg [3:0] _1913;
    wire [12:0] _1914;
    wire [12:0] _1897;
    wire [12:0] _1895;
    wire [12:0] _1894;
    wire [15:0] _1886;
    wire _1893;
    wire [12:0] _1896;
    wire [12:0] _1898;
    wire [12:0] _3;
    reg [12:0] _1909;
    wire _1915;
    wire [12:0] _1920;
    wire [12:0] _1906;
    wire _1921;
    wire [11:0] _1924;
    wire _1904;
    wire _1901;
    wire [15:0] _1899;
    wire _1900;
    wire _1902;
    wire _4;
    reg _1905;
    wire [11:0] _1926;
    wire [11:0] _5;
    reg [11:0] _2216;
    wire [11:0] _1929;
    wire [15:0] _1927;
    wire _1928;
    wire [11:0] _1931;
    wire [11:0] _6;
    reg [11:0] _2213;
    wire _2217;
    wire _2218;
    wire [11:0] _2219;
    wire [11:0] _2210;
    wire _2220;
    wire [11:0] _2221;
    wire [7:0] _2208;
    wire _2209;
    wire [11:0] _2222;
    wire [7:0] _2206;
    wire [7:0] _2205;
    wire [1:0] _2200;
    wire [1:0] _2199;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2201;
    wire [6:0] _2195;
    wire [8:0] _2202;
    wire [7:0] _2193;
    wire [8:0] _2194;
    wire [8:0] _2203;
    wire _2204;
    wire [7:0] _2207;
    wire [31:0] _2230;
    wire [31:0] _2172;
    wire [23:0] _2184;
    wire [31:0] _2185;
    wire [31:0] _2186;
    wire [31:0] _8;
    reg [31:0] _2173;
    wire [31:0] _2231;
    wire [31:0] _2233;
    wire _2251;
    wire _2252;
    wire _2256;
    wire _2249;
    wire _2244;
    wire _2242;
    wire _2240;
    wire _2238;
    wire _2237;
    wire _2239;
    wire _2241;
    wire _2243;
    wire _2245;
    wire f_host_cov_we;
    wire _2254;
    wire _2253;
    wire _2255;
    wire _2257;
    wire [7:0] _12;
    reg [7:0] _2282;
    wire [7:0] _13;
    reg [7:0] f_s2_addr;
    wire [7:0] _2270;
    wire [7:0] _2271;
    wire [7:0] _2272;
    wire [7:0] _14;
    reg [7:0] _2263;
    wire [7:0] _2273;
    wire [7:0] _2274;
    wire [7:0] _2275;
    wire [7:0] _2279;
    wire [7:0] _2283;
    wire _2551;
    wire _2550;
    wire _2549;
    wire _2548;
    wire _2547;
    wire _2546;
    wire _2545;
    wire _2543;
    wire _2544;
    wire _2541;
    wire _2542;
    wire _2539;
    wire _2540;
    wire _2537;
    wire _2538;
    wire _2534;
    wire _2535;
    wire _2536;
    wire _2531;
    wire _2532;
    wire _2533;
    wire _2527;
    wire _2528;
    wire _2529;
    wire _2530;
    wire _2523;
    wire _2524;
    wire _2525;
    wire _2526;
    wire _2519;
    wire _2518;
    wire _2520;
    wire _2517;
    wire _2521;
    wire [3:0] _2514;
    wire [3:0] _2510;
    wire [3:0] _2515;
    wire _2516;
    wire _2522;
    wire [15:0] _2552;
    wire [7:0] _2559;
    wire [7:0] _17;
    reg [7:0] _2558;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2930;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3295;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3338;
    wire [7:0] _22;
    reg [7:0] f_tb_w;
    wire [7:0] _3345;
    wire [7:0] _23;
    reg [7:0] _3344;
    wire [7:0] _3367;
    wire [7:0] _24;
    reg [7:0] _3366;
    wire [7:0] _3368;
    wire [7:0] _3369;
    wire [7:0] _3370;
    wire [7:0] _3371;
    wire [15:0] _3372;
    wire [31:0] _3373;
    wire [63:0] _3374;
    wire [127:0] _3375;
    wire _3393;
    wire _3391;
    wire _3377;
    wire _3376;
    wire _3378;
    wire _3379;
    wire _3392;
    wire _3401;
    wire _3395;
    wire _3399;
    wire _3400;
    wire _3402;
    wire _3394;
    wire _3403;
    wire _3416;
    wire _3414;
    wire [6:0] _3415;
    wire [7:0] _3417;
    wire [7:0] _3412;
    wire [11:0] _3404;
    wire [11:0] _3405;
    wire [11:0] _28;
    reg [11:0] _2513;
    wire [7:0] _3407;
    wire [7:0] _3406;
    wire [7:0] _3408;
    wire [7:0] _3413;
    wire [7:0] _3418;
    wire [7:0] _3597;
    wire [7:0] _3598;
    wire [7:0] _3599;
    wire [7:0] _3600;
    wire [7:0] _3601;
    wire [2:0] _3913;
    reg _3914;
    wire _3911;
    wire _3910;
    wire _3908;
    wire _3909;
    wire _3907;
    wire _3906;
    wire _3903;
    wire _3902;
    wire _3901;
    wire _3900;
    reg _3904;
    wire _3898;
    wire _3897;
    wire _3896;
    wire _3895;
    reg _3899;
    wire _3905;
    wire [2:0] _3894;
    reg _3912;
    wire [2:0] _3890;
    wire _3889;
    wire [3:0] _3891;
    wire [2:0] _3887;
    wire _3886;
    wire [3:0] _3888;
    wire [2:0] _3884;
    wire _3883;
    wire [3:0] _3885;
    wire [2:0] _3881;
    wire _3880;
    wire [3:0] _3882;
    reg [3:0] _3892;
    wire _3893;
    wire _3915;
    wire _3875;
    wire _3874;
    wire _3873;
    wire _3872;
    reg _3876;
    wire _3877;
    wire _3870;
    wire _3869;
    wire _3868;
    wire _3867;
    wire [1:0] _3866;
    reg _3871;
    wire _3865;
    wire _3878;
    wire _3879;
    wire _3916;
    wire _3864;
    wire _3917;
    wire [2:0] _3859;
    reg _3860;
    wire _3857;
    wire _3856;
    wire _3854;
    wire _3855;
    wire _3853;
    wire _3852;
    wire _3849;
    wire _3848;
    wire _3847;
    wire _3846;
    reg _3850;
    wire _3844;
    wire _3843;
    wire _3842;
    wire _3841;
    reg _3845;
    wire _3851;
    wire [2:0] _3840;
    reg _3858;
    wire [2:0] _3836;
    wire _3835;
    wire [3:0] _3837;
    wire [2:0] _3833;
    wire _3832;
    wire [3:0] _3834;
    wire [2:0] _3830;
    wire _3829;
    wire [3:0] _3831;
    wire [2:0] _3827;
    wire _3826;
    wire [3:0] _3828;
    reg [3:0] _3838;
    wire _3839;
    wire _3861;
    wire _3821;
    wire _3820;
    wire _3819;
    wire _3818;
    reg _3822;
    wire _3823;
    wire _3816;
    wire _3815;
    wire _3814;
    wire _3813;
    wire [1:0] _3812;
    reg _3817;
    wire _3811;
    wire _3824;
    wire _3825;
    wire _3862;
    wire _3810;
    wire _3863;
    wire [2:0] _3805;
    reg _3806;
    wire _3803;
    wire _3802;
    wire _3800;
    wire _3801;
    wire _3799;
    wire _3798;
    wire _3795;
    wire _3794;
    wire _3793;
    wire _3792;
    reg _3796;
    wire _3790;
    wire _3789;
    wire _3788;
    wire _3787;
    reg _3791;
    wire _3797;
    wire [2:0] _3786;
    reg _3804;
    wire [2:0] _3782;
    wire _3781;
    wire [3:0] _3783;
    wire [2:0] _3779;
    wire _3778;
    wire [3:0] _3780;
    wire [2:0] _3776;
    wire _3775;
    wire [3:0] _3777;
    wire [2:0] _3773;
    wire _3772;
    wire [3:0] _3774;
    reg [3:0] _3784;
    wire _3785;
    wire _3807;
    wire _3767;
    wire _3766;
    wire _3765;
    wire _3764;
    reg _3768;
    wire _3769;
    wire _3762;
    wire _3761;
    wire _3760;
    wire _3759;
    wire [1:0] _3758;
    reg _3763;
    wire _3757;
    wire _3770;
    wire _3771;
    wire _3808;
    wire _3756;
    wire _3809;
    wire [2:0] _3751;
    reg _3752;
    wire _3749;
    wire _3748;
    wire _3746;
    wire _3747;
    wire _3745;
    wire _3744;
    wire _3741;
    wire _3740;
    wire _3739;
    wire _3738;
    reg _3742;
    wire _3736;
    wire _3735;
    wire _3734;
    wire _3733;
    reg _3737;
    wire _3743;
    wire [2:0] _3732;
    reg _3750;
    wire [2:0] _3728;
    wire _3727;
    wire [3:0] _3729;
    wire [2:0] _3725;
    wire _3724;
    wire [3:0] _3726;
    wire [2:0] _3722;
    wire _3721;
    wire [3:0] _3723;
    wire [2:0] _3719;
    wire _3718;
    wire [3:0] _3720;
    reg [3:0] _3730;
    wire _3731;
    wire _3753;
    wire _3713;
    wire _3712;
    wire _3711;
    wire _3710;
    reg _3714;
    wire _3715;
    wire _3708;
    wire _3707;
    wire _3706;
    wire _3705;
    wire [1:0] _3704;
    reg _3709;
    wire _3703;
    wire _3716;
    wire _3717;
    wire _3754;
    wire _3702;
    wire _3755;
    wire [3:0] _3918;
    wire [3:0] _3697;
    wire _3698;
    wire [3:0] _3695;
    wire _3696;
    wire [3:0] _3693;
    wire _3694;
    wire [3:0] _3691;
    wire _3692;
    wire [3:0] _3699;
    wire [3:0] _3700;
    wire [3:0] _3682;
    wire [3:0] _3645;
    wire [1:0] _3608;
    wire [3:0] _3614;
    wire [3:0] _3607;
    wire [1:0] _3602;
    reg [3:0] _3683;
    wire [3:0] _3701;
    wire [3:0] _3919;
    wire _11731;
    wire _11730;
    wire [7:0] _11732;
    wire [7:0] _3987;
    wire [7:0] _36;
    reg [7:0] _3966;
    wire [7:0] _37;
    wire [7:0] _11725;
    wire [3:0] _4106;
    wire _4107;
    wire _4108;
    reg [7:0] _4109;
    wire [3:0] _4100;
    wire _4101;
    wire _4102;
    reg [7:0] _4103;
    wire [3:0] _4094;
    wire _4095;
    wire _4096;
    reg [7:0] _4097;
    wire [3:0] _4088;
    wire _4089;
    wire _4090;
    reg [7:0] _4091;
    wire [3:0] _4082;
    wire _4083;
    wire _4084;
    reg [7:0] _4085;
    wire [3:0] _4076;
    wire _4077;
    wire _4078;
    reg [7:0] _4079;
    wire [3:0] _4070;
    wire _4071;
    wire _4072;
    reg [7:0] _4073;
    wire [3:0] _4064;
    wire _4065;
    wire _4066;
    reg [7:0] _4067;
    wire [3:0] _4058;
    wire _4059;
    wire _4060;
    reg [7:0] _4061;
    wire [3:0] _4052;
    wire _4053;
    wire _4054;
    reg [7:0] _4055;
    wire [3:0] _4046;
    wire _4047;
    wire _4048;
    reg [7:0] _4049;
    wire [3:0] _4040;
    wire _4041;
    wire _4042;
    reg [7:0] _4043;
    wire [3:0] _4034;
    wire _4035;
    wire _4036;
    reg [7:0] _4037;
    wire [3:0] _4028;
    wire _4029;
    wire _4030;
    reg [7:0] _4031;
    wire [3:0] _4022;
    wire _4023;
    wire _4024;
    reg [7:0] _4025;
    wire [3:0] _3998;
    wire [3:0] _3999;
    wire [3:0] _3993;
    wire [3:0] _3994;
    wire [3:0] _4000;
    reg [3:0] _4003;
    wire [3:0] _38;
    wire _4017;
    wire _4018;
    reg [7:0] _4019;
    wire [3:0] _4012;
    wire [3:0] _4013;
    wire [3:0] _39;
    reg [3:0] _3997;
    reg [7:0] _4110;
    wire [7:0] _40;
    wire [7:0] _11722;
    wire [7:0] _11716;
    wire [7:0] _11715;
    wire [7:0] _11714;
    wire [7:0] _11713;
    wire [7:0] _11712;
    wire [1:0] _4152;
    wire _4153;
    wire _4154;
    wire [47:0] _4151;
    reg [47:0] _4155;
    wire _4147;
    wire _4148;
    reg [47:0] _4149;
    wire _4141;
    wire _4142;
    reg [47:0] _4143;
    wire [1:0] _4134;
    wire [1:0] _4119;
    wire [1:0] _4120;
    wire [1:0] _41;
    reg [1:0] _4117;
    wire _4135;
    wire _4136;
    reg [47:0] _4137;
    wire [1:0] _4130;
    wire [1:0] _4131;
    wire [1:0] _42;
    reg [1:0] _4128;
    reg [47:0] _4156;
    wire [47:0] _43;
    wire [7:0] _11711;
    wire [2:0] _11710;
    reg [7:0] _11717;
    wire [7:0] _11719;
    wire [7:0] _11708;
    wire [7:0] _11707;
    wire [7:0] _11706;
    wire [31:0] _45;
    wire _4157;
    wire _4158;
    wire [31:0] _4160;
    wire [31:0] _46;
    wire [7:0] _11705;
    wire [1:0] _11704;
    reg [7:0] _11709;
    wire _5216;
    wire _5217;
    wire _5214;
    wire _5218;
    reg [7:0] _5208;
    wire [7:0] _5199;
    wire [7:0] _5200;
    wire [7:0] _3427;
    wire [7:0] _3428;
    wire _4838;
    wire [1:0] _4834;
    wire _4836;
    wire _4839;
    wire _4832;
    wire [1:0] _4828;
    wire _4830;
    wire _4833;
    wire _4826;
    wire [1:0] _4822;
    wire _4824;
    wire _4827;
    wire _4820;
    wire [1:0] _4816;
    wire _4818;
    wire _4821;
    wire _4814;
    wire [1:0] _4810;
    wire _4812;
    wire _4815;
    wire _4808;
    wire [1:0] _4804;
    wire _4806;
    wire _4809;
    wire _4802;
    wire [1:0] _4798;
    wire _4800;
    wire _4803;
    wire _4796;
    wire [1:0] _4792;
    wire _4794;
    wire _4797;
    wire [7:0] _4840;
    wire _4788;
    wire [1:0] _4784;
    wire _4786;
    wire _4789;
    wire _4782;
    wire [1:0] _4778;
    wire _4780;
    wire _4783;
    wire _4776;
    wire [1:0] _4772;
    wire _4774;
    wire _4777;
    wire _4770;
    wire [1:0] _4766;
    wire _4768;
    wire _4771;
    wire _4764;
    wire [1:0] _4760;
    wire _4762;
    wire _4765;
    wire _4758;
    wire [1:0] _4754;
    wire _4756;
    wire _4759;
    wire _4752;
    wire [1:0] _4748;
    wire _4750;
    wire _4753;
    wire _4746;
    wire [1:0] _4742;
    wire _4744;
    wire _4747;
    wire [7:0] _4790;
    wire _4739;
    wire [1:0] _4735;
    wire _4737;
    wire _4740;
    wire _4733;
    wire [1:0] _4729;
    wire _4731;
    wire _4734;
    wire _4727;
    wire [1:0] _4723;
    wire _4725;
    wire _4728;
    wire _4721;
    wire [1:0] _4717;
    wire _4719;
    wire _4722;
    wire _4715;
    wire [1:0] _4711;
    wire _4713;
    wire _4716;
    wire _4709;
    wire [1:0] _4705;
    wire _4707;
    wire _4710;
    wire _4703;
    wire [1:0] _4699;
    wire _4701;
    wire _4704;
    wire _4697;
    wire [1:0] _4693;
    wire _4695;
    wire _4698;
    wire [7:0] _4741;
    wire _4690;
    wire [1:0] _4686;
    wire _4688;
    wire _4691;
    wire _4684;
    wire [1:0] _4680;
    wire _4682;
    wire _4685;
    wire _4678;
    wire [1:0] _4674;
    wire _4676;
    wire _4679;
    wire _4672;
    wire [1:0] _4668;
    wire _4670;
    wire _4673;
    wire _4666;
    wire [1:0] _4662;
    wire _4664;
    wire _4667;
    wire _4660;
    wire [1:0] _4656;
    wire _4658;
    wire _4661;
    wire _4654;
    wire [1:0] _4650;
    wire _4652;
    wire _4655;
    wire _4648;
    wire [1:0] _4644;
    wire _4646;
    wire _4649;
    wire [7:0] _4692;
    wire _4641;
    wire [1:0] _4637;
    wire _4639;
    wire _4642;
    wire _4635;
    wire [1:0] _4631;
    wire _4633;
    wire _4636;
    wire _4629;
    wire [1:0] _4625;
    wire _4627;
    wire _4630;
    wire _4623;
    wire [1:0] _4619;
    wire _4621;
    wire _4624;
    wire _4617;
    wire [1:0] _4613;
    wire _4615;
    wire _4618;
    wire _4611;
    wire [1:0] _4607;
    wire _4609;
    wire _4612;
    wire _4605;
    wire [1:0] _4601;
    wire _4603;
    wire _4606;
    wire _4599;
    wire [1:0] _4595;
    wire _4597;
    wire _4600;
    wire [7:0] _4643;
    reg [7:0] _4791;
    wire [7:0] _4841;
    wire [7:0] _4842;
    wire [7:0] _4593;
    wire [7:0] _4594;
    wire [7:0] _4843;
    wire [7:0] _4884;
    wire _4163;
    reg [7:0] _4164;
    wire [7:0] _47;
    wire [7:0] _4165;
    wire [7:0] _48;
    wire [7:0] _4885;
    wire [7:0] _4887;
    wire [7:0] _4889;
    wire [7:0] _49;
    reg [7:0] _4892;
    wire [7:0] _50;
    wire [1:0] _3422;
    wire [3:0] _3423;
    wire [7:0] _3424;
    wire [7:0] _3425;
    wire [7:0] _3426;
    wire [7:0] f_poe;
    wire [7:0] _5201;
    reg [7:0] _5204;
    wire [7:0] _5194;
    wire [2:0] _3593;
    reg _3594;
    wire _3591;
    wire _3590;
    wire _3588;
    wire _3589;
    wire _3587;
    wire _3586;
    wire _3585;
    wire [2:0] _3584;
    reg _3592;
    wire [2:0] _3581;
    wire _3580;
    wire [3:0] _3582;
    wire _3583;
    wire _3595;
    wire [2:0] _3577;
    reg _3578;
    wire _3575;
    wire _3574;
    wire _3572;
    wire _3573;
    wire _3571;
    wire _3570;
    wire _3569;
    wire [2:0] _3568;
    reg _3576;
    wire [2:0] _3565;
    wire _3564;
    wire [3:0] _3566;
    wire _3567;
    wire _3579;
    wire [2:0] _3561;
    reg _3562;
    wire _3559;
    wire _3558;
    wire _3556;
    wire _3557;
    wire _3555;
    wire _3554;
    wire _3553;
    wire [2:0] _3552;
    reg _3560;
    wire [2:0] _3549;
    wire _3548;
    wire [3:0] _3550;
    wire _3551;
    wire _3563;
    wire [2:0] _3545;
    reg _3546;
    wire _3543;
    wire _3542;
    wire _3540;
    wire _3541;
    wire _3539;
    wire _3538;
    wire _3537;
    wire [2:0] _3536;
    reg _3544;
    wire [2:0] _3533;
    wire _3532;
    wire [3:0] _3534;
    wire _3535;
    wire _3547;
    wire [2:0] _3529;
    reg _3530;
    wire _3527;
    wire _3526;
    wire _3524;
    wire _3525;
    wire _3523;
    wire _3522;
    wire _3521;
    wire [2:0] _3520;
    reg _3528;
    wire [2:0] _3517;
    wire _3516;
    wire [3:0] _3518;
    wire _3519;
    wire _3531;
    wire [2:0] _3513;
    reg _3514;
    wire _3511;
    wire _3510;
    wire _3508;
    wire _3509;
    wire _3507;
    wire _3506;
    wire _3505;
    wire [2:0] _3504;
    reg _3512;
    wire [2:0] _3501;
    wire _3500;
    wire [3:0] _3502;
    wire _3503;
    wire _3515;
    wire [2:0] _3497;
    reg _3498;
    wire _3495;
    wire _3494;
    wire _3492;
    wire _3493;
    wire _3491;
    wire _3490;
    wire _3489;
    wire [2:0] _3488;
    reg _3496;
    wire [2:0] _3485;
    wire _3484;
    wire [3:0] _3486;
    wire _3487;
    wire _3499;
    wire _4943;
    wire _4940;
    wire _4941;
    wire _4942;
    wire _4944;
    wire _4946;
    wire _51;
    reg _3480;
    wire _3477;
    wire f_lane1_ck;
    wire _4997;
    wire _4994;
    wire _4995;
    wire _4996;
    wire _4998;
    wire _5000;
    wire _52;
    reg _3475;
    wire _3472;
    wire f_lane0_ck;
    wire [2:0] _3471;
    reg _3482;
    wire _3469;
    wire _3468;
    wire _3464;
    wire _3465;
    wire _3463;
    wire _3462;
    wire [7:0] _3456;
    wire [7:0] _3457;
    wire [3:0] _5150;
    wire [7:0] _5152;
    wire [5:0] _5146;
    wire [7:0] _5148;
    wire [6:0] _5142;
    wire [7:0] _5144;
    wire _5141;
    wire [7:0] _5145;
    wire _5140;
    wire [7:0] _5149;
    wire _5139;
    wire [7:0] _5153;
    wire [7:0] _5154;
    wire [7:0] _4883;
    wire [7:0] _5137;
    wire [1:0] _5130;
    wire _5132;
    wire [1:0] _5127;
    wire _5129;
    wire [1:0] _5124;
    wire _5126;
    wire [1:0] _5121;
    wire _5123;
    wire [1:0] _5118;
    wire _5120;
    wire [1:0] _5115;
    wire _5117;
    wire [1:0] _5112;
    wire _5114;
    wire [1:0] _5109;
    wire _5111;
    wire [7:0] _5133;
    wire [1:0] _5104;
    wire _5106;
    wire [1:0] _5101;
    wire _5103;
    wire [1:0] _5098;
    wire _5100;
    wire [1:0] _5095;
    wire _5097;
    wire [1:0] _5092;
    wire _5094;
    wire [1:0] _5089;
    wire _5091;
    wire [1:0] _5086;
    wire _5088;
    wire [1:0] _5083;
    wire _5085;
    wire [7:0] _5107;
    wire [1:0] _5079;
    wire _5081;
    wire [1:0] _5076;
    wire _5078;
    wire [1:0] _5073;
    wire _5075;
    wire [1:0] _5070;
    wire _5072;
    wire [1:0] _5067;
    wire _5069;
    wire [1:0] _5064;
    wire _5066;
    wire [1:0] _5061;
    wire _5063;
    wire [1:0] _5058;
    wire _5060;
    wire [7:0] _5082;
    wire [1:0] _5054;
    wire _5056;
    wire [1:0] _5051;
    wire _5053;
    wire [1:0] _5048;
    wire _5050;
    wire [1:0] _5045;
    wire _5047;
    wire [1:0] _5042;
    wire _5044;
    wire [1:0] _5039;
    wire _5041;
    wire [1:0] _5036;
    wire _5038;
    wire [1:0] _5033;
    wire _5035;
    wire [7:0] _5057;
    wire [1:0] _5029;
    wire _5031;
    wire [1:0] _5026;
    wire _5028;
    wire [1:0] _5023;
    wire _5025;
    wire [1:0] _5020;
    wire _5022;
    wire [1:0] _5017;
    wire _5019;
    wire [1:0] _5014;
    wire _5016;
    wire [1:0] _5011;
    wire _5013;
    wire [1:0] _5008;
    wire _5010;
    wire [7:0] _5032;
    reg [7:0] _5108;
    wire [7:0] _5134;
    wire [7:0] _5135;
    wire [7:0] f_a_mask;
    wire [7:0] _5006;
    wire [7:0] _5007;
    wire [7:0] _5136;
    wire [7:0] _5138;
    wire [7:0] _5155;
    wire _5003;
    reg [7:0] _5004;
    wire [7:0] _53;
    wire [7:0] _5005;
    wire [7:0] _54;
    wire _4251;
    wire [7:0] _5156;
    wire [7:0] _5158;
    wire [7:0] _55;
    reg [7:0] _5161;
    wire [7:0] _56;
    wire [1:0] _3451;
    wire [3:0] _3452;
    wire [7:0] _3453;
    wire [7:0] _3454;
    wire [7:0] _3455;
    wire [7:0] f_pout;
    wire _3459;
    wire [2:0] _3450;
    reg _3470;
    wire [23:0] _3446;
    wire [2:0] _3447;
    wire [5:0] _5170;
    wire [5:0] _5169;
    wire _5171;
    wire _5172;
    wire [7:0] _5173;
    wire [7:0] _57;
    reg [7:0] _3435;
    wire _3436;
    wire [3:0] _3448;
    wire _3449;
    wire _3483;
    wire [7:0] _3596;
    wire [7:0] _58;
    wire [7:0] _5195;
    reg [7:0] _5198;
    wire [7:0] _5205;
    wire [7:0] _5209;
    wire _5211;
    wire _5212;
    wire [2:0] _5190;
    wire _5191;
    wire _5192;
    wire [2:0] _5187;
    wire _5188;
    wire _5189;
    wire _5193;
    wire _5184;
    wire [4:0] _5182;
    wire _5183;
    wire _5185;
    wire _5181;
    wire _5186;
    wire [3:0] f_trip_now;
    wire [3:0] _5220;
    wire [3:0] _5222;
    wire [3:0] _59;
    reg [3:0] trip_r;
    wire [3:0] _60;
    wire _5226;
    wire _5227;
    wire _5228;
    wire _5230;
    wire _61;
    reg _5225;
    wire _62;
    wire _63;
    wire [7:0] _11698;
    wire [7:0] _11696;
    wire [7:0] _11695;
    wire [7:0] _11694;
    wire [31:0] _6077;
    wire _6075;
    wire [31:0] _6078;
    wire _6067;
    wire [31:0] _6070;
    wire _6059;
    wire [31:0] _6062;
    wire _6051;
    wire [31:0] _6054;
    wire _6043;
    wire [31:0] _6046;
    wire _6035;
    wire [31:0] _6038;
    wire _6027;
    wire [31:0] _6030;
    wire _6019;
    wire [31:0] _6022;
    wire _6011;
    wire [31:0] _6014;
    wire _6003;
    wire [31:0] _6006;
    wire _5995;
    wire [31:0] _5998;
    wire _5987;
    wire [31:0] _5990;
    wire _5979;
    wire [31:0] _5982;
    wire _5971;
    wire [31:0] _5974;
    wire _5963;
    wire [31:0] _5966;
    wire _5955;
    wire [31:0] _5958;
    wire _5947;
    wire [31:0] _5950;
    wire _5939;
    wire [31:0] _5942;
    wire _5931;
    wire [31:0] _5934;
    wire _5923;
    wire [31:0] _5926;
    wire [7:0] _5915;
    wire [30:0] _5899;
    wire [4:0] _5895;
    wire [26:0] _5238;
    wire [26:0] _5240;
    wire [26:0] _5241;
    wire [4:0] _5235;
    wire [4:0] _5234;
    wire _5236;
    wire [26:0] _5242;
    wire [26:0] _64;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5892;
    wire [4:0] _5889;
    reg [3:0] _5278;
    wire [3:0] _5270;
    wire [3:0] _5271;
    wire [3:0] _5266;
    wire [3:0] _5267;
    wire [3:0] _5268;
    wire [3:0] _5261;
    wire _5257;
    wire _5258;
    wire _5255;
    wire _5259;
    wire [3:0] _5262;
    wire _5252;
    wire _5253;
    wire _5250;
    wire _5249;
    wire _5251;
    wire _5254;
    wire [3:0] _5264;
    wire _5248;
    wire [3:0] _5265;
    wire _5246;
    wire [3:0] _5269;
    wire _5244;
    wire [3:0] _5272;
    wire [3:0] _65;
    reg [3:0] x_o46;
    wire [3:0] _5279;
    wire [3:0] x_v46;
    wire _5880;
    wire [3:0] _5882;
    reg [3:0] _5312;
    wire [3:0] _5304;
    wire [3:0] _5305;
    wire [3:0] _5300;
    wire [3:0] _5301;
    wire [3:0] _5302;
    wire [3:0] _5295;
    wire _5291;
    wire _5292;
    wire _5289;
    wire _5293;
    wire [3:0] _5296;
    wire _5286;
    wire _5287;
    wire _5284;
    wire _5283;
    wire _5285;
    wire _5288;
    wire [3:0] _5298;
    wire _5282;
    wire [3:0] _5299;
    wire _5281;
    wire [3:0] _5303;
    wire _5280;
    wire [3:0] _5306;
    wire [3:0] _67;
    reg [3:0] x_o45;
    wire [3:0] _5313;
    wire [3:0] x_v45;
    wire _5877;
    wire [3:0] _5879;
    wire [3:0] _5883;
    reg [3:0] _5346;
    wire [3:0] _5338;
    wire [3:0] _5339;
    wire [3:0] _5334;
    wire [3:0] _5335;
    wire [3:0] _5336;
    wire [3:0] _5329;
    wire _5325;
    wire _5326;
    wire _5323;
    wire _5327;
    wire [3:0] _5330;
    wire _5320;
    wire _5321;
    wire _5318;
    wire _5317;
    wire _5319;
    wire _5322;
    wire [3:0] _5332;
    wire _5316;
    wire [3:0] _5333;
    wire _5315;
    wire [3:0] _5337;
    wire _5314;
    wire [3:0] _5340;
    wire [3:0] _69;
    reg [3:0] x_o44;
    wire [3:0] _5347;
    wire [3:0] x_v44;
    wire _5873;
    wire [3:0] _5875;
    reg [3:0] _5380;
    wire [3:0] _5372;
    wire [3:0] _5373;
    wire [3:0] _5368;
    wire [3:0] _5369;
    wire [3:0] _5370;
    wire [3:0] _5363;
    wire _5359;
    wire _5360;
    wire _5357;
    wire _5361;
    wire [3:0] _5364;
    wire _5354;
    wire _5355;
    wire _5352;
    wire _5351;
    wire _5353;
    wire _5356;
    wire [3:0] _5366;
    wire _5350;
    wire [3:0] _5367;
    wire _5349;
    wire [3:0] _5371;
    wire _5348;
    wire [3:0] _5374;
    wire [3:0] _71;
    reg [3:0] x_o43;
    wire [3:0] _5381;
    wire [3:0] x_v43;
    wire _5870;
    wire [3:0] _5872;
    wire [3:0] _5876;
    wire [3:0] _5884;
    reg [3:0] _5414;
    wire [3:0] _5406;
    wire [3:0] _5407;
    wire [3:0] _5402;
    wire [3:0] _5403;
    wire [3:0] _5404;
    wire [3:0] _5397;
    wire _5393;
    wire _5394;
    wire _5391;
    wire _5395;
    wire [3:0] _5398;
    wire _5388;
    wire _5389;
    wire _5386;
    wire _5385;
    wire _5387;
    wire _5390;
    wire [3:0] _5400;
    wire _5384;
    wire [3:0] _5401;
    wire _5383;
    wire [3:0] _5405;
    wire _5382;
    wire [3:0] _5408;
    wire [3:0] _73;
    reg [3:0] x_o42;
    wire [3:0] _5415;
    wire [3:0] x_v42;
    wire _5865;
    wire [3:0] _5867;
    reg [3:0] _5448;
    wire [3:0] _5440;
    wire [3:0] _5441;
    wire [3:0] _5436;
    wire [3:0] _5437;
    wire [3:0] _5438;
    wire [3:0] _5431;
    wire _5427;
    wire _5428;
    wire _5425;
    wire _5429;
    wire [3:0] _5432;
    wire _5422;
    wire _5423;
    wire _5420;
    wire _5419;
    wire _5421;
    wire _5424;
    wire [3:0] _5434;
    wire _5418;
    wire [3:0] _5435;
    wire _5417;
    wire [3:0] _5439;
    wire _5416;
    wire [3:0] _5442;
    wire [3:0] _75;
    reg [3:0] x_o41;
    wire [3:0] _5449;
    wire [3:0] x_v41;
    wire _5862;
    wire [3:0] _5864;
    wire [3:0] _5868;
    reg [3:0] _5482;
    wire [3:0] _5474;
    wire [3:0] _5475;
    wire [3:0] _5470;
    wire [3:0] _5471;
    wire [3:0] _5472;
    wire [3:0] _5465;
    wire _5461;
    wire _5462;
    wire _5459;
    wire _5463;
    wire [3:0] _5466;
    wire _5456;
    wire _5457;
    wire _5454;
    wire _5453;
    wire _5455;
    wire _5458;
    wire [3:0] _5468;
    wire _5452;
    wire [3:0] _5469;
    wire _5451;
    wire [3:0] _5473;
    wire _5450;
    wire [3:0] _5476;
    wire [3:0] _77;
    reg [3:0] x_o40;
    wire [3:0] _5483;
    wire [3:0] x_v40;
    wire _5858;
    wire [3:0] _5860;
    reg [3:0] _5516;
    wire [3:0] _5508;
    wire [3:0] _5509;
    wire [3:0] _5504;
    wire [3:0] _5505;
    wire [3:0] _5506;
    wire [3:0] _5499;
    wire _5495;
    wire _5496;
    wire _5493;
    wire _5497;
    wire [3:0] _5500;
    wire _5490;
    wire _5491;
    wire _5488;
    wire _5487;
    wire _5489;
    wire _5492;
    wire [3:0] _5502;
    wire _5486;
    wire [3:0] _5503;
    wire _5485;
    wire [3:0] _5507;
    wire _5484;
    wire [3:0] _5510;
    wire [3:0] _79;
    reg [3:0] x_o39;
    wire [3:0] _5517;
    wire [3:0] x_v39;
    wire _5855;
    wire [3:0] _5857;
    wire [3:0] _5861;
    wire [3:0] _5869;
    wire [3:0] _5885;
    wire _5850;
    wire _5849;
    wire _5851;
    wire _5847;
    wire _5846;
    wire _5848;
    wire _5852;
    wire _5843;
    wire _5842;
    wire _5844;
    wire _5840;
    wire _5839;
    wire _5841;
    wire _5845;
    wire _5853;
    wire [3:0] _5886;
    reg [3:0] _5549;
    wire [3:0] _5541;
    wire [3:0] _5542;
    wire [3:0] _5537;
    wire [3:0] _5538;
    wire [3:0] _5539;
    wire [3:0] _5531;
    wire _5527;
    wire _5528;
    wire _5525;
    wire _5529;
    wire [3:0] _5532;
    wire _5522;
    wire _5523;
    wire _5521;
    wire _5524;
    wire [3:0] _5534;
    wire _5520;
    wire [3:0] _5535;
    wire _5519;
    wire [3:0] _5540;
    wire _5518;
    wire [3:0] _5543;
    wire [3:0] _81;
    reg [3:0] x_o29;
    wire [3:0] _5550;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5828;
    wire _5827;
    wire _5829;
    wire [3:0] _5831;
    reg [3:0] _5582;
    wire [3:0] _5574;
    wire [3:0] _5575;
    wire [3:0] _5570;
    wire [3:0] _5571;
    wire [3:0] _5572;
    wire [3:0] _5564;
    wire _5560;
    wire _5561;
    wire _5558;
    wire _5562;
    wire [3:0] _5565;
    wire _5555;
    wire _5556;
    wire _5554;
    wire _5557;
    wire [3:0] _5567;
    wire _5553;
    wire [3:0] _5568;
    wire _5552;
    wire [3:0] _5573;
    wire _5551;
    wire [3:0] _5576;
    wire [3:0] _83;
    reg [3:0] x_o28;
    wire [3:0] _5583;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5823;
    wire _5822;
    wire _5824;
    wire [3:0] _5826;
    wire _5832;
    wire [3:0] _5833;
    reg [3:0] _5615;
    wire [3:0] _5607;
    wire [3:0] _5608;
    wire [3:0] _5603;
    wire [3:0] _5604;
    wire [3:0] _5605;
    wire [3:0] _5597;
    wire _5593;
    wire _5594;
    wire _5591;
    wire _5595;
    wire [3:0] _5598;
    wire _5588;
    wire _5589;
    wire _5587;
    wire _5590;
    wire [3:0] _5600;
    wire _5586;
    wire [3:0] _5601;
    wire _5585;
    wire [3:0] _5606;
    wire _5584;
    wire [3:0] _5609;
    wire [3:0] _85;
    reg [3:0] x_o27;
    wire [3:0] _5616;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5816;
    wire _5815;
    wire _5817;
    wire [3:0] _5819;
    reg [3:0] _5648;
    wire [3:0] _5640;
    wire [3:0] _5641;
    wire [3:0] _5636;
    wire [3:0] _5637;
    wire [3:0] _5638;
    wire [3:0] _5630;
    wire _5626;
    wire _5627;
    wire _5624;
    wire _5628;
    wire [3:0] _5631;
    wire _5621;
    wire _5622;
    wire _5620;
    wire _5623;
    wire [3:0] _5633;
    wire _5619;
    wire [3:0] _5634;
    wire _5618;
    wire [3:0] _5639;
    wire _5617;
    wire [3:0] _5642;
    wire [3:0] _87;
    reg [3:0] x_o26;
    wire [3:0] _5649;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5811;
    wire _5810;
    wire _5812;
    wire [3:0] _5814;
    wire _5820;
    wire [3:0] _5821;
    wire _5834;
    wire [3:0] _5835;
    reg [3:0] _5681;
    wire [3:0] _5673;
    wire [3:0] _5674;
    wire [3:0] _5669;
    wire [3:0] _5670;
    wire [3:0] _5671;
    wire [3:0] _5663;
    wire _5659;
    wire _5660;
    wire _5657;
    wire _5661;
    wire [3:0] _5664;
    wire _5654;
    wire _5655;
    wire _5653;
    wire _5656;
    wire [3:0] _5666;
    wire _5652;
    wire [3:0] _5667;
    wire _5651;
    wire [3:0] _5672;
    wire _5650;
    wire [3:0] _5675;
    wire [3:0] _89;
    reg [3:0] x_o25;
    wire [3:0] _5682;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5802;
    wire _5801;
    wire _5803;
    wire [3:0] _5805;
    reg [3:0] _5714;
    wire [3:0] _5706;
    wire [3:0] _5707;
    wire [3:0] _5702;
    wire [3:0] _5703;
    wire [3:0] _5704;
    wire [3:0] _5696;
    wire _5692;
    wire _5693;
    wire _5690;
    wire _5694;
    wire [3:0] _5697;
    wire _5687;
    wire _5688;
    wire _5686;
    wire _5689;
    wire [3:0] _5699;
    wire _5685;
    wire [3:0] _5700;
    wire _5684;
    wire [3:0] _5705;
    wire _5683;
    wire [3:0] _5708;
    wire [3:0] _91;
    reg [3:0] x_o24;
    wire [3:0] _5715;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5797;
    wire _5796;
    wire _5798;
    wire [3:0] _5800;
    wire _5806;
    wire [3:0] _5807;
    reg [3:0] _5747;
    wire [3:0] _5739;
    wire [3:0] _5740;
    wire [3:0] _5735;
    wire [3:0] _5736;
    wire [3:0] _5737;
    wire [3:0] _5729;
    wire _5725;
    wire _5726;
    wire _5723;
    wire _5727;
    wire [3:0] _5730;
    wire _5720;
    wire _5721;
    wire _5719;
    wire _5722;
    wire [3:0] _5732;
    wire _5718;
    wire [3:0] _5733;
    wire _5717;
    wire [3:0] _5738;
    wire _5716;
    wire [3:0] _5741;
    wire [3:0] _93;
    reg [3:0] x_o23;
    wire [3:0] _5748;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5790;
    wire _5789;
    wire _5791;
    wire [3:0] _5793;
    reg [3:0] _5780;
    wire [3:0] _5772;
    wire [3:0] _5773;
    wire [3:0] _5768;
    wire [3:0] _5769;
    wire [3:0] _5770;
    wire [3:0] _5762;
    wire _5758;
    wire _5759;
    wire _5756;
    wire _5760;
    wire [3:0] _5763;
    wire _5753;
    wire _5754;
    wire _5752;
    wire _5755;
    wire [3:0] _5765;
    wire _5751;
    wire [3:0] _5766;
    wire _5750;
    wire [3:0] _5771;
    wire _5749;
    wire [3:0] _5774;
    wire [3:0] _95;
    reg [3:0] x_o22;
    wire [3:0] _5781;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5785;
    wire _5784;
    wire _5786;
    wire [3:0] _5788;
    wire _5794;
    wire [3:0] _5795;
    wire _5808;
    wire [3:0] _5809;
    wire _5836;
    wire [3:0] _5837;
    wire [3:0] _5838;
    wire [3:0] _5887;
    wire [4:0] _5888;
    wire [4:0] _5890;
    wire [4:0] _5782;
    wire _5891;
    wire [26:0] _5894;
    wire [31:0] _5896;
    wire _5897;
    wire _5898;
    wire [47:0] _5900;
    reg [47:0] _5903;
    wire [47:0] _97;
    wire [5:0] _5914;
    wire [1:0] _5912;
    wire [1:0] _3609;
    wire [1:0] _3610;
    reg [1:0] _3613;
    wire [1:0] _5913;
    wire [1:0] _3670;
    wire [1:0] _3672;
    reg [1:0] _3675;
    wire [19:0] _5916;
    wire [31:0] _5918;
    wire [31:0] _5919;
    wire [30:0] _5920;
    wire [31:0] _5922;
    wire [31:0] _5927;
    wire [30:0] _5928;
    wire [31:0] _5930;
    wire [31:0] _5935;
    wire [30:0] _5936;
    wire [31:0] _5938;
    wire [31:0] _5943;
    wire [30:0] _5944;
    wire [31:0] _5946;
    wire [31:0] _5951;
    wire [30:0] _5952;
    wire [31:0] _5954;
    wire [31:0] _5959;
    wire [30:0] _5960;
    wire [31:0] _5962;
    wire [31:0] _5967;
    wire [30:0] _5968;
    wire [31:0] _5970;
    wire [31:0] _5975;
    wire [30:0] _5976;
    wire [31:0] _5978;
    wire [31:0] _5983;
    wire [30:0] _5984;
    wire [31:0] _5986;
    wire [31:0] _5991;
    wire [30:0] _5992;
    wire [31:0] _5994;
    wire [31:0] _5999;
    wire [30:0] _6000;
    wire [31:0] _6002;
    wire [31:0] _6007;
    wire [30:0] _6008;
    wire [31:0] _6010;
    wire [31:0] _6015;
    wire [30:0] _6016;
    wire [31:0] _6018;
    wire [31:0] _6023;
    wire [30:0] _6024;
    wire [31:0] _6026;
    wire [31:0] _6031;
    wire [30:0] _6032;
    wire [31:0] _6034;
    wire [31:0] _6039;
    wire [30:0] _6040;
    wire [31:0] _6042;
    wire [31:0] _6047;
    wire [30:0] _6048;
    wire [31:0] _6050;
    wire [31:0] _6055;
    wire [30:0] _6056;
    wire [31:0] _6058;
    wire [31:0] _6063;
    wire [30:0] _6064;
    wire [31:0] _6066;
    wire [31:0] _6071;
    wire [30:0] _6072;
    wire [31:0] _6074;
    wire [31:0] _6079;
    reg _3931;
    wire _3615;
    reg _3618;
    wire _5908;
    wire [31:0] _6080;
    reg _5906;
    wire _5907;
    wire [31:0] _6082;
    wire [31:0] _98;
    reg [31:0] _5911;
    wire [31:0] _99;
    wire [7:0] _11693;
    wire [2:0] _11692;
    reg [7:0] _11699;
    wire [2:0] _11689;
    wire [7:0] _11690;
    wire [7:0] _11688;
    wire [7:0] _11686;
    wire [7:0] _11684;
    wire [7:0] _11682;
    wire [7:0] _11680;
    wire [7:0] _11678;
    wire [7:0] _11676;
    wire [2:0] _11674;
    reg [7:0] _11691;
    wire _11673;
    wire [7:0] _11700;
    wire [7:0] _100;
    wire [7:0] _11670;
    wire [7:0] _11668;
    wire [15:0] _101;
    wire [7:0] _11667;
    wire [7:0] _6089;
    wire [7:0] _102;
    wire [3:0] _11665;
    wire [7:0] _11666;
    wire [7:0] _11663;
    wire [3:0] _11661;
    wire [7:0] _11662;
    wire [23:0] _6090;
    wire [23:0] _103;
    wire [7:0] _11659;
    wire [7:0] _11658;
    wire [7:0] _11657;
    wire [7:0] _11656;
    wire [7:0] _11655;
    wire [7:0] _6134;
    wire [7:0] _6135;
    wire _6131;
    wire _6132;
    wire _6123;
    wire _6120;
    wire _6121;
    wire _6117;
    wire _6114;
    wire _6115;
    wire _6116;
    wire _6118;
    wire _6122;
    wire _6124;
    wire _6113;
    wire _6125;
    wire _6126;
    wire _6133;
    wire [7:0] _6136;
    wire [7:0] _6138;
    wire [7:0] _104;
    reg [7:0] _6129;
    wire [7:0] _6186;
    wire _6182;
    wire _6183;
    wire _6174;
    wire _6171;
    wire _6172;
    wire _6168;
    wire _6165;
    wire _6166;
    wire _6167;
    wire _6169;
    wire _6173;
    wire _6175;
    wire _6112;
    wire _6163;
    wire _6164;
    wire _6176;
    wire _6177;
    wire _6184;
    wire [7:0] _6187;
    wire [7:0] _6189;
    wire [7:0] _105;
    reg [7:0] _6180;
    wire [7:0] _6232;
    wire _6228;
    wire _6229;
    wire _6222;
    wire _6223;
    wire _6230;
    wire [7:0] _6233;
    wire [7:0] _6235;
    wire [7:0] _106;
    reg [7:0] _6226;
    wire [7:0] _6245;
    wire _6241;
    wire _6242;
    wire _6243;
    wire [7:0] _6246;
    wire [7:0] _6248;
    wire [7:0] _107;
    reg [7:0] _6239;
    wire [7:0] _6285;
    wire _6281;
    wire _6282;
    wire _6276;
    wire _6283;
    wire [7:0] _6286;
    wire _6259;
    wire _6258;
    wire _6260;
    wire _6261;
    wire _108;
    reg _6093;
    wire [7:0] _6288;
    wire [7:0] _109;
    reg [7:0] _6279;
    wire [39:0] _6289;
    wire [39:0] _110;
    wire [7:0] _11654;
    wire [3:0] _11653;
    reg [7:0] _11671;
    wire [4:0] _11649;
    wire [7:0] _11650;
    wire [7:0] _111;
    wire [7:0] _11648;
    wire [4:0] _11645;
    wire _11643;
    wire [7:0] _11646;
    wire [7:0] _11642;
    wire [7:0] _11641;
    wire [7:0] _11640;
    wire [7:0] _11639;
    wire _6359;
    wire _6322;
    wire _6360;
    wire _6365;
    wire _6367;
    wire _112;
    reg _6363;
    wire _113;
    wire _6383;
    wire _6388;
    wire _6390;
    wire _114;
    reg _6386;
    wire _115;
    wire _116;
    wire _117;
    wire [7:0] _11638;
    wire [3:0] _6396;
    wire _6398;
    wire [7:0] _6399;
    wire [7:0] _6400;
    wire [7:0] _118;
    reg [7:0] _3439;
    wire [3:0] _6401;
    wire _6403;
    wire [7:0] _6404;
    wire [7:0] _6405;
    wire [7:0] _119;
    reg [7:0] _3442;
    wire [3:0] _6406;
    wire _6408;
    wire [7:0] _6409;
    wire [7:0] _6410;
    wire [7:0] _120;
    reg [7:0] _3445;
    wire [3:0] _11636;
    reg [7:0] _11651;
    wire [7:0] _11634;
    wire [2:0] _6445;
    wire [2:0] _6446;
    wire [2:0] _6414;
    wire [2:0] _6416;
    wire [2:0] _6417;
    wire [2:0] _6447;
    wire [2:0] _6449;
    wire [2:0] _6451;
    wire [2:0] _121;
    reg [2:0] _6413;
    wire [7:0] _6494;
    wire [2:0] _6487;
    wire [2:0] _6457;
    wire [2:0] _6458;
    wire [2:0] _6488;
    wire [2:0] _6490;
    wire [2:0] _6492;
    wire [2:0] _122;
    reg [2:0] _6454;
    wire [7:0] _6493;
    wire [15:0] _6495;
    wire [15:0] _123;
    wire [7:0] _11633;
    wire [7:0] _11632;
    wire [7:0] _11631;
    wire [23:0] _6511;
    wire [15:0] _6508;
    wire _6509;
    wire _6506;
    wire _6504;
    wire _6507;
    wire _6510;
    wire [23:0] _6512;
    wire [23:0] _6513;
    wire [23:0] _6514;
    wire [23:0] _124;
    reg [23:0] _6501;
    wire [7:0] _11630;
    wire [31:0] _6515;
    wire [31:0] _6516;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [31:0] _126;
    wire [7:0] _11629;
    wire [5:0] _3606;
    wire [5:0] _127;
    wire [7:0] _11628;
    wire [2:0] _6616;
    wire [2:0] _6618;
    wire [2:0] _128;
    reg [2:0] _6615;
    wire [2:0] _129;
    wire _6611;
    wire [2:0] _6601;
    wire [2:0] _6597;
    wire [2:0] _6598;
    wire [2:0] _6602;
    wire [2:0] _6593;
    wire [2:0] _6592;
    wire [2:0] _6594;
    wire [2:0] _6595;
    wire [2:0] _6603;
    wire _6586;
    wire _6579;
    wire _6580;
    wire _6581;
    wire _6582;
    wire _6587;
    wire _6588;
    wire _6572;
    wire _6573;
    wire _6571;
    wire _6574;
    wire _6575;
    wire _6576;
    wire _6568;
    wire _6569;
    wire _6626;
    wire _6628;
    wire [1:0] _6630;
    wire _6623;
    wire _6625;
    wire [1:0] _6632;
    wire [1:0] _6633;
    wire [1:0] _130;
    reg [1:0] _6565;
    wire _6566;
    wire _6567;
    wire _6570;
    wire _6577;
    wire _131;
    reg f_tw_v;
    wire _6559;
    wire _6560;
    wire _132;
    reg f_s2_v;
    wire _6555;
    wire _6556;
    wire _6554;
    wire _6557;
    wire _6552;
    wire _6549;
    wire _6544;
    wire _6545;
    wire _6546;
    wire _6547;
    wire _6550;
    wire [1:0] _2267;
    wire _2269;
    wire _6636;
    wire _2169;
    wire _2170;
    wire _6637;
    wire _133;
    reg _2236;
    wire _6551;
    wire _6553;
    wire _6558;
    wire _6561;
    wire _6541;
    wire [15:0] _6650;
    wire _6651;
    wire [15:0] _6647;
    wire _6648;
    wire [15:0] _6645;
    wire _6646;
    wire _6649;
    wire _6652;
    wire _6653;
    wire _6656;
    wire [13:0] _6641;
    wire [13:0] _6640;
    wire _6642;
    wire [15:0] _6638;
    wire _6639;
    wire _6643;
    wire _6644;
    wire _6658;
    wire _134;
    reg _6539;
    wire [15:0] _6661;
    wire _6662;
    wire [15:0] _6659;
    wire _6660;
    wire _6663;
    wire _6664;
    wire _6667;
    wire _135;
    reg _6535;
    wire _6520;
    wire _6524;
    wire _6528;
    wire _6532;
    wire _6536;
    wire _6540;
    wire _6542;
    wire _6562;
    wire _6578;
    wire _6589;
    wire [2:0] _6604;
    wire _6606;
    wire _6607;
    wire _6612;
    wire _6669;
    wire _6671;
    wire _136;
    reg _6610;
    wire _137;
    wire _138;
    wire _6823;
    wire _6274;
    wire [7:0] _6673;
    wire [7:0] _6674;
    wire [7:0] _6676;
    wire [7:0] _139;
    reg [7:0] _2260;
    wire _6683;
    wire _6685;
    wire _609;
    wire _605;
    wire _610;
    wire [23:0] _598;
    wire [23:0] _6679;
    wire [23:0] _6678;
    wire [23:0] _6680;
    wire [23:0] _6681;
    wire [23:0] _140;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _599;
    wire _594;
    wire _600;
    wire _601;
    wire _611;
    wire _6686;
    wire _6688;
    wire _141;
    reg tr_full;
    wire [3:0] _6694;
    wire _6696;
    wire _6691;
    wire _6692;
    wire _6689;
    wire _6690;
    wire _6693;
    wire _6697;
    wire [7:0] _6698;
    wire [7:0] _142;
    reg [7:0] _588;
    wire [7:0] _585;
    wire [7:0] _589;
    wire _591;
    wire _592;
    wire _6700;
    wire _6702;
    wire _143;
    reg f_tr_first;
    wire _574;
    wire _569;
    wire _570;
    wire _575;
    wire _593;
    wire _6273;
    wire _6275;
    wire _6271;
    wire _6264;
    wire [25:0] _1882;
    wire _1877;
    wire [1:0] _1878;
    wire [3:0] _1879;
    reg [3:0] _1874;
    wire [3:0] _1880;
    wire _6709;
    wire [12:0] _6705;
    wire _1889;
    wire [1:0] _1890;
    reg [1:0] _1888;
    wire [1:0] _1891;
    reg [15:0] _1892;
    wire _6704;
    wire [12:0] _6707;
    wire [25:0] _6710;
    wire [25:0] _6711;
    wire [25:0] _144;
    reg [25:0] f_wt_d;
    wire [7:0] _6712;
    wire [7:0] _6713;
    wire [7:0] _145;
    reg [7:0] f_s1_addr;
    wire _6811;
    wire f_cmp_no;
    wire _2124;
    wire _2125;
    wire [6:0] _2121;
    wire [6:0] _2122;
    wire [6:0] _2113;
    wire [6:0] _2108;
    wire [6:0] _2114;
    wire _2106;
    wire _2105;
    wire _2107;
    wire [6:0] _2123;
    wire [7:0] f_cov_addr;
    wire _2130;
    wire _6816;
    wire _6812;
    wire _6813;
    wire _624;
    wire _625;
    wire _6268;
    wire _6269;
    wire _6266;
    wire _6267;
    wire _6270;
    wire _6814;
    wire _147;
    reg f_wt_v;
    wire _6815;
    wire _6817;
    wire _148;
    reg f_s1_v;
    wire _2104;
    wire _2131;
    wire _6262;
    wire _6818;
    wire _149;
    reg f_tr_on;
    wire _2102;
    wire _2096;
    wire _2101;
    wire f_cov_fire;
    wire _6263;
    wire _6265;
    wire f_cov_drop;
    wire _6819;
    wire _6821;
    wire _6824;
    wire _150;
    reg _3681;
    wire _151;
    wire _6831;
    wire _6236;
    wire _6829;
    wire _6832;
    wire _152;
    reg _6827;
    wire _153;
    wire _6847;
    wire _6833;
    wire f_pkt_drop1;
    wire _154;
    wire _6835;
    wire f_pkt_drop0;
    wire _155;
    wire _6842;
    wire _6840;
    wire _6220;
    wire _6213;
    wire _6221;
    wire _6161;
    wire _6157;
    wire _6162;
    wire _6837;
    wire _156;
    wire _6838;
    wire _6839;
    wire _6841;
    wire _6843;
    wire _6845;
    wire _6848;
    wire _157;
    reg _3678;
    wire _158;
    wire [7:0] _11626;
    wire _6850;
    wire [7:0] _6851;
    wire [7:0] _6852;
    wire [7:0] _159;
    reg [7:0] _3432;
    wire [7:0] _11625;
    wire [7:0] _11623;
    wire [1:0] _3923;
    wire _3925;
    wire [1:0] _3920;
    wire _3922;
    wire _3926;
    wire _160;
    wire _161;
    wire _162;
    wire _11621;
    wire _163;
    wire _11620;
    wire [127:0] _3637;
    wire [127:0] _3633;
    wire [127:0] _3629;
    wire [127:0] _3625;
    wire [511:0] _3638;
    wire _3639;
    wire [1:0] _3619;
    wire _3621;
    wire _3640;
    wire _164;
    wire _6868;
    wire _6861;
    wire _6862;
    wire _6864;
    wire _6855;
    wire _6854;
    wire _6856;
    wire _6857;
    wire _165;
    reg _6860;
    wire _6866;
    wire _6869;
    wire _166;
    reg _3959;
    wire _3955;
    wire [2:0] _6886;
    wire [2:0] _6884;
    wire [2:0] _6887;
    wire _4124;
    wire [2:0] _6875;
    wire _6877;
    wire _6873;
    wire _6874;
    wire _6878;
    wire _6881;
    wire _167;
    reg _4123;
    wire _4125;
    wire _4112;
    wire _4113;
    wire _4114;
    wire _6882;
    wire [2:0] _6888;
    reg [2:0] _6891;
    wire [2:0] _168;
    wire _3951;
    wire _3952;
    wire [4:0] _6895;
    wire [3:0] _6892;
    wire _6894;
    wire [4:0] _6896;
    wire [4:0] _6897;
    wire [4:0] _169;
    reg [4:0] _3945;
    wire _3946;
    wire _3947;
    wire _3942;
    wire _3948;
    wire [4:0] _3938;
    wire [5:0] _3933;
    wire [4:0] _6902;
    wire _6901;
    wire [5:0] _6903;
    wire [3:0] _6898;
    wire _6900;
    wire [5:0] _6904;
    wire [5:0] _6905;
    wire [5:0] _170;
    reg [5:0] _3934;
    wire [4:0] _3935;
    wire _3937;
    wire [4:0] _3939;
    wire _3940;
    wire _3941;
    wire _3949;
    wire _3953;
    wire _3954;
    wire _3956;
    wire _3960;
    wire _171;
    wire _172;
    wire [1:0] _3641;
    wire _3643;
    wire _3644;
    wire _173;
    wire [7:0] _11622;
    wire [3:0] _11619;
    reg [7:0] _11635;
    wire _11618;
    wire [7:0] _11652;
    wire _11617;
    wire [7:0] _11672;
    wire _11615;
    wire _11614;
    wire _11616;
    wire [7:0] _11701;
    wire [6:0] _174;
    wire [7:0] _11611;
    wire [6:0] _175;
    wire [7:0] _11610;
    wire [6:0] _176;
    wire [7:0] _11609;
    wire [1:0] _11608;
    reg [7:0] _11612;
    wire [7:0] _11605;
    wire [1:0] _11603;
    reg [7:0] _11606;
    wire [3:0] _11599;
    wire [1:0] _11597;
    wire [7:0] _11600;
    wire [3:0] _6917;
    wire _6913;
    wire _6914;
    wire _6915;
    wire [3:0] _6918;
    wire [3:0] _6920;
    wire [3:0] _177;
    reg [3:0] _6911;
    wire [3:0] _178;
    wire _6907;
    wire f_tb_lost;
    wire _6945;
    wire f_cmp_tbl;
    wire _6921;
    wire _6944;
    wire _6946;
    wire _6947;
    wire _6952;
    wire _6954;
    wire _179;
    reg _6950;
    wire _180;
    wire [7:0] _11595;
    wire [2:0] _11590;
    wire [3:0] _7177;
    wire [3:0] _7175;
    wire [3:0] _7178;
    wire [3:0] _7172;
    wire [3:0] _7170;
    wire [3:0] _7173;
    wire [3:0] _7179;
    wire [3:0] _7166;
    wire [3:0] _7164;
    wire [3:0] _7167;
    wire _7159;
    wire [3:0] _7161;
    wire _7156;
    wire [3:0] _7158;
    wire [3:0] _7162;
    wire [3:0] _7168;
    wire [3:0] _7180;
    wire _7152;
    wire [3:0] _7154;
    wire _7149;
    wire [3:0] _7151;
    wire [3:0] _7155;
    wire [3:0] _7181;
    wire [3:0] _7182;
    wire [3:0] _7184;
    wire [3:0] _181;
    reg [3:0] _7148;
    wire [3:0] _182;
    wire _11588;
    wire _7144;
    wire _7132;
    wire _7131;
    wire _7133;
    wire _7134;
    wire _7135;
    wire _7127;
    wire _7126;
    wire _7128;
    wire _7129;
    wire _7130;
    wire _7136;
    wire _7137;
    wire _7123;
    wire _7124;
    wire _7125;
    wire _7138;
    wire _7117;
    wire _7116;
    wire _7118;
    wire _7119;
    wire _7120;
    wire _7121;
    wire _7112;
    wire _7113;
    wire _7114;
    wire _6346;
    wire _6358;
    wire _7115;
    wire _7122;
    wire _7139;
    wire _7102;
    wire _7101;
    wire _7103;
    wire _7104;
    wire _7105;
    wire _7097;
    wire _7096;
    wire _7098;
    wire _7099;
    wire _7100;
    wire _7106;
    wire _7107;
    wire _7093;
    wire _7094;
    wire _7095;
    wire _7108;
    wire _7087;
    wire _7086;
    wire _7088;
    wire _7089;
    wire _7090;
    wire _7091;
    wire _7082;
    wire _7083;
    wire _7084;
    wire _6328;
    wire _6340;
    wire _7085;
    wire _7092;
    wire _7109;
    wire _7079;
    wire _6938;
    wire _6939;
    wire _6935;
    wire [2:0] _6932;
    wire _6934;
    wire _6936;
    wire _6940;
    wire _6929;
    wire _6930;
    wire [2:0] _6925;
    wire _6927;
    wire _6931;
    wire _6941;
    wire _6924;
    wire _6942;
    wire _7064;
    wire _7062;
    wire _7065;
    wire _7066;
    wire _7067;
    wire _7077;
    wire _7078;
    wire _7080;
    wire _7044;
    wire _7045;
    wire _7046;
    wire _7047;
    wire _7048;
    wire _7042;
    wire _7043;
    wire _7049;
    wire _7034;
    wire _7035;
    wire _7036;
    wire _7037;
    wire _7038;
    wire _7032;
    wire _7033;
    wire _7039;
    wire _7025;
    wire _7026;
    wire _7027;
    wire _7028;
    wire _7029;
    wire _7023;
    wire _7024;
    wire _7030;
    wire _7040;
    wire _7050;
    wire _7081;
    wire _7110;
    wire _7012;
    wire _7013;
    wire _7014;
    wire _7015;
    wire _7016;
    wire _7010;
    wire _7011;
    wire _7017;
    wire _7002;
    wire _7003;
    wire _7004;
    wire _7005;
    wire _7006;
    wire _7000;
    wire _7001;
    wire _7007;
    wire _6993;
    wire _6994;
    wire _6995;
    wire _6996;
    wire _6997;
    wire _6991;
    wire _6992;
    wire _6998;
    wire _7008;
    wire _7018;
    wire _6984;
    wire _6985;
    wire _6986;
    wire _6987;
    wire _6988;
    wire _6978;
    wire _6979;
    wire _6980;
    wire _6981;
    wire _6982;
    wire _6976;
    wire _6977;
    wire _6983;
    wire _6989;
    wire _7019;
    wire _6972;
    wire _6973;
    wire _6969;
    wire _6970;
    wire _6974;
    wire _7020;
    wire _6966;
    wire _6964;
    wire _6963;
    wire _6965;
    wire _6967;
    wire [1:0] _4585;
    wire _4587;
    wire _4582;
    wire _4583;
    wire [3:0] _4580;
    wire _4581;
    wire _4584;
    wire _4588;
    wire [1:0] _4575;
    wire _4577;
    wire _4572;
    wire _4573;
    wire [3:0] _4570;
    wire _4571;
    wire _4574;
    wire _4578;
    wire [1:0] _4565;
    wire _4567;
    wire _4562;
    wire _4563;
    wire [3:0] _4560;
    wire _4561;
    wire _4564;
    wire _4568;
    wire [1:0] _4556;
    wire _4558;
    wire _4553;
    wire _4554;
    wire [3:0] _4551;
    wire _4552;
    wire _4555;
    wire _4559;
    wire _4569;
    wire _4579;
    wire _4589;
    wire [1:0] _4546;
    wire _4548;
    wire _4543;
    wire _4544;
    wire [3:0] _4541;
    wire _4542;
    wire _4545;
    wire _4549;
    wire [1:0] _4536;
    wire _4538;
    wire _4533;
    wire _4534;
    wire [3:0] _4531;
    wire _4532;
    wire _4535;
    wire _4539;
    wire [1:0] _4526;
    wire _4528;
    wire _4523;
    wire _4524;
    wire [3:0] _4521;
    wire _4522;
    wire _4525;
    wire _4529;
    wire [1:0] _4517;
    wire _4519;
    wire _4514;
    wire _4515;
    wire [3:0] _4512;
    wire _4513;
    wire _4516;
    wire _4520;
    wire _4530;
    wire _4540;
    wire _4550;
    wire [1:0] _4507;
    wire _4509;
    wire _4504;
    wire _4505;
    wire [3:0] _4502;
    wire _4503;
    wire _4506;
    wire _4510;
    wire [1:0] _4497;
    wire _4499;
    wire _4494;
    wire _4495;
    wire [3:0] _4492;
    wire _4493;
    wire _4496;
    wire _4500;
    wire [1:0] _4487;
    wire _4489;
    wire _4484;
    wire _4485;
    wire [3:0] _4482;
    wire _4483;
    wire _4486;
    wire _4490;
    wire [1:0] _4478;
    wire _4480;
    wire _4475;
    wire _4476;
    wire [3:0] _4473;
    wire _4474;
    wire _4477;
    wire _4481;
    wire _4491;
    wire _4501;
    wire _4511;
    wire [1:0] _4468;
    wire _4470;
    wire _4465;
    wire _4466;
    wire [3:0] _4463;
    wire _4464;
    wire _4467;
    wire _4471;
    wire [1:0] _4458;
    wire _4460;
    wire _4455;
    wire _4456;
    wire [3:0] _4453;
    wire _4454;
    wire _4457;
    wire _4461;
    wire [1:0] _4448;
    wire _4450;
    wire _4445;
    wire _4446;
    wire [3:0] _4443;
    wire _4444;
    wire _4447;
    wire _4451;
    wire [1:0] _4439;
    wire _4441;
    wire _4436;
    wire _4437;
    wire _7188;
    wire [15:0] _7185;
    wire _7186;
    wire _7187;
    wire _7189;
    wire [7:0] _7190;
    wire [7:0] _183;
    reg [7:0] _3689;
    wire _7194;
    wire [15:0] _7191;
    wire _7192;
    wire _7193;
    wire _7195;
    wire [7:0] _7196;
    wire [7:0] _184;
    reg [7:0] _3686;
    wire [15:0] _3690;
    wire [3:0] _4434;
    wire _4435;
    wire _4438;
    wire _4442;
    wire _4452;
    wire _4462;
    wire _4472;
    wire [7:0] _4590;
    wire [1:0] _4427;
    wire [3:0] _4428;
    wire [7:0] _4429;
    wire [7:0] _4430;
    wire [1:0] _4424;
    wire [3:0] _4425;
    wire [7:0] _4426;
    wire [7:0] _4431;
    wire [7:0] _4432;
    wire [7:0] _4591;
    wire [7:0] _6957;
    wire [3:0] _4878;
    wire [7:0] _4880;
    wire [5:0] _4874;
    wire [7:0] _4876;
    wire [6:0] _4870;
    wire [7:0] _4872;
    wire [7:0] _4867;
    wire [7:0] _4866;
    reg [7:0] _4869;
    wire _4859;
    wire [7:0] _4873;
    wire _4858;
    wire [7:0] _4877;
    wire _4857;
    wire [7:0] _4881;
    wire _4844;
    wire f_a_tx_en;
    wire [7:0] _4882;
    wire [1:0] _4418;
    wire _4420;
    wire _4421;
    wire [1:0] _4414;
    wire _4416;
    wire _4417;
    wire [1:0] _4410;
    wire _4412;
    wire _4413;
    wire [1:0] _4406;
    wire _4408;
    wire _4409;
    wire [1:0] _4402;
    wire _4404;
    wire _4405;
    wire [1:0] _4398;
    wire _4400;
    wire _4401;
    wire [1:0] _4394;
    wire _4396;
    wire _4397;
    wire [15:0] _4389;
    wire [1:0] _4390;
    wire _4392;
    wire _4393;
    wire [7:0] _4422;
    wire [1:0] _4383;
    wire _4385;
    wire _4386;
    wire [1:0] _4379;
    wire _4381;
    wire _4382;
    wire [1:0] _4375;
    wire _4377;
    wire _4378;
    wire [1:0] _4371;
    wire _4373;
    wire _4374;
    wire [1:0] _4367;
    wire _4369;
    wire _4370;
    wire [1:0] _4363;
    wire _4365;
    wire _4366;
    wire [1:0] _4359;
    wire _4361;
    wire _4362;
    wire [15:0] _4354;
    wire [1:0] _4355;
    wire _4357;
    wire _4358;
    wire [7:0] _4387;
    wire [1:0] _4349;
    wire _4351;
    wire _4352;
    wire [1:0] _4345;
    wire _4347;
    wire _4348;
    wire [1:0] _4341;
    wire _4343;
    wire _4344;
    wire [1:0] _4337;
    wire _4339;
    wire _4340;
    wire [1:0] _4333;
    wire _4335;
    wire _4336;
    wire [1:0] _4329;
    wire _4331;
    wire _4332;
    wire [1:0] _4325;
    wire _4327;
    wire _4328;
    wire [15:0] _4320;
    wire [1:0] _4321;
    wire _4323;
    wire _4324;
    wire [7:0] _4353;
    wire [1:0] _4315;
    wire _4317;
    wire _4318;
    wire [1:0] _4311;
    wire _4313;
    wire _4314;
    wire [1:0] _4307;
    wire _4309;
    wire _4310;
    wire [1:0] _4303;
    wire _4305;
    wire _4306;
    wire [1:0] _4299;
    wire _4301;
    wire _4302;
    wire [1:0] _4295;
    wire _4297;
    wire _4298;
    wire [1:0] _4291;
    wire _4293;
    wire _4294;
    wire [15:0] _4286;
    wire [1:0] _4287;
    wire _4289;
    wire _4290;
    wire [7:0] _4319;
    wire [1:0] _4281;
    wire _4283;
    wire _4284;
    wire [1:0] _4277;
    wire _4279;
    wire _4280;
    wire [1:0] _4273;
    wire _4275;
    wire _4276;
    wire [1:0] _4269;
    wire _4271;
    wire _4272;
    wire [1:0] _4265;
    wire _4267;
    wire _4268;
    wire [1:0] _4261;
    wire _4263;
    wire _4264;
    wire [1:0] _4257;
    wire _4259;
    wire _4260;
    wire [15:0] _4252;
    wire [1:0] _4253;
    wire _4255;
    wire _4256;
    wire [7:0] _4285;
    reg [7:0] _4388;
    wire [7:0] _4423;
    wire [7:0] _6956;
    wire [7:0] _6958;
    wire _6960;
    wire _6961;
    wire _4249;
    wire f_drive;
    wire _6955;
    wire _6962;
    wire _6968;
    wire _7021;
    wire _7111;
    wire _7140;
    wire _7145;
    wire _7203;
    wire _7199;
    wire _7198;
    wire _7200;
    wire _7201;
    wire _185;
    reg _5176;
    wire _7205;
    wire _186;
    reg _7143;
    wire _187;
    wire [7:0] _11591;
    wire [5:0] _7209;
    wire [1:0] _7206;
    wire [3:0] _7207;
    wire [5:0] _7208;
    wire [5:0] _7210;
    wire [5:0] _188;
    wire [7:0] _11587;
    wire [1:0] _7214;
    wire _7216;
    wire [1:0] _7211;
    wire _7213;
    wire _7217;
    wire _7218;
    wire _189;
    wire [127:0] _7226;
    wire [127:0] _7225;
    wire [127:0] _7224;
    wire [127:0] _7223;
    wire [511:0] _7227;
    wire _7228;
    wire [1:0] _7219;
    wire _7221;
    wire _7222;
    wire _7229;
    wire _190;
    wire _7239;
    wire _7241;
    wire _7237;
    wire _7243;
    wire _7244;
    wire _7245;
    wire _7232;
    reg _7233;
    wire _191;
    wire _7234;
    wire _192;
    wire _7235;
    wire _7246;
    wire _7248;
    wire _193;
    reg _7251;
    wire _194;
    wire _7252;
    wire _195;
    wire [1:0] _7253;
    wire _7255;
    wire _7256;
    wire _7257;
    wire _196;
    wire [7:0] _11585;
    wire [7:0] _11583;
    wire [7:0] _11581;
    wire [7:0] _11579;
    wire _7261;
    wire _7259;
    wire _7260;
    wire _7262;
    wire [7:0] _7263;
    wire [7:0] _197;
    reg [7:0] _3421;
    wire [3:0] _11576;
    wire [3:0] _11496;
    wire [2:0] _11495;
    wire [6:0] _11497;
    wire _566;
    wire _561;
    wire _567;
    reg [1:0] _11487;
    wire [1:0] _11478;
    wire [1:0] _11479;
    wire [1:0] _11473;
    wire _11464;
    wire [1:0] _11466;
    wire _11463;
    wire [1:0] _11468;
    wire _11462;
    wire [1:0] _11470;
    wire [1:0] _11471;
    wire [1:0] _11474;
    wire [1:0] _11459;
    wire [1:0] _11460;
    wire _11457;
    wire [1:0] _11461;
    wire _11456;
    wire [1:0] _11475;
    wire _11455;
    wire [1:0] _11480;
    wire _11135;
    wire _11133;
    wire _11136;
    wire _11137;
    wire _2089;
    wire _2090;
    wire _2087;
    wire _2091;
    wire [7:0] _2082;
    wire [7:0] _2081;
    wire [7:0] _2083;
    wire _2085;
    wire _2092;
    wire _2080;
    wire _2093;
    wire [7:0] _2075;
    wire _2077;
    wire _2068;
    wire [15:0] _2063;
    wire _2064;
    wire _2065;
    wire _2062;
    wire _2066;
    wire _2069;
    wire _2061;
    wire _2070;
    wire _2058;
    wire _2054;
    wire _2055;
    wire _2052;
    wire _2056;
    wire _2059;
    wire _2050;
    wire [15:0] _2045;
    wire _2046;
    wire _2043;
    wire _2047;
    wire _2041;
    wire _2048;
    wire _2051;
    wire [1:0] _2040;
    reg _2071;
    wire _2038;
    wire _2036;
    wire _2039;
    wire _2072;
    wire _2029;
    wire _2028;
    wire _2030;
    wire _2031;
    wire _2032;
    wire [3:0] _2026;
    reg _2033;
    wire _2034;
    wire [15:0] _2018;
    wire [15:0] _2017;
    wire [15:0] _2019;
    wire [14:0] _2015;
    wire [14:0] _2014;
    wire _2016;
    wire [15:0] _2021;
    wire _2023;
    wire [16:0] _2008;
    reg [16:0] _2009;
    wire [15:0] _1998;
    wire [15:0] _1997;
    wire [15:0] _1999;
    wire [14:0] _1993;
    wire [14:0] _1992;
    wire _1990;
    wire _1991;
    wire [14:0] _1994;
    wire _1996;
    wire [15:0] _2001;
    wire [16:0] _2002;
    wire [16:0] _2003;
    reg [16:0] _2006;
    wire [16:0] _2010;
    wire _2011;
    wire _2012;
    wire [15:0] _1984;
    wire [14:0] _1982;
    wire [15:0] _1983;
    wire _1981;
    wire [15:0] _1985;
    wire _1987;
    reg [16:0] _1977;
    wire [16:0] _1970;
    wire [15:0] _1966;
    wire [14:0] _1963;
    wire [14:0] _1962;
    wire _1960;
    wire _1961;
    wire [14:0] _1964;
    wire [15:0] _1965;
    wire _1957;
    wire _1956;
    wire _1954;
    wire _1955;
    wire _1958;
    wire [15:0] _1967;
    wire [16:0] _1968;
    wire [16:0] _1971;
    reg [16:0] _1974;
    wire [16:0] _1978;
    wire [16:0] _1952;
    wire _1979;
    wire _1980;
    wire _1988;
    wire _2013;
    wire [1:0] _1887;
    reg [15:0] _1949;
    wire _1951;
    wire _2024;
    wire [7:0] _1943;
    wire _1945;
    wire _1946;
    wire _1942;
    wire _1947;
    wire [7:0] _1936;
    wire [7:0] _1934;
    wire [7:0] _1935;
    wire [7:0] _1937;
    wire _1939;
    wire _1940;
    wire _1948;
    wire _2025;
    wire _2035;
    wire _2073;
    wire _2074;
    wire _2078;
    wire _2079;
    wire f_fire3;
    wire _1384;
    wire _1385;
    wire _1382;
    wire _1386;
    wire [7:0] _1377;
    wire [7:0] _1376;
    wire [7:0] _1378;
    wire _1380;
    wire _1387;
    wire _1375;
    wire _1388;
    wire [7:0] _1318;
    wire _1320;
    wire _1309;
    wire _1305;
    wire _1306;
    wire _1303;
    wire _1307;
    wire _1310;
    wire _1302;
    wire _1311;
    wire _1291;
    wire _1287;
    wire _1288;
    wire _1285;
    wire _1289;
    wire _1292;
    wire _1283;
    wire [15:0] _1278;
    wire _1279;
    wire _1269;
    wire _1280;
    wire _1267;
    wire _1281;
    wire _1284;
    wire [1:0] _1266;
    reg _1312;
    wire _1260;
    wire _1258;
    wire _1261;
    wire _1313;
    wire _1080;
    wire _1079;
    wire _1081;
    wire _1082;
    wire _1083;
    wire [3:0] _1077;
    reg _1253;
    wire _1254;
    wire [15:0] _1069;
    wire [15:0] _1068;
    wire [15:0] _1070;
    wire [14:0] _1065;
    wire _1067;
    wire [15:0] _1072;
    wire _1074;
    reg [16:0] _1060;
    wire [15:0] _1049;
    wire [15:0] _1048;
    wire [15:0] _1050;
    wire [14:0] _1044;
    wire [14:0] _1043;
    wire _1041;
    wire _1042;
    wire [14:0] _1045;
    wire _1047;
    wire [15:0] _1052;
    wire [16:0] _1053;
    wire [16:0] _1054;
    reg [16:0] _1057;
    wire [16:0] _1061;
    wire _1062;
    wire _1063;
    wire [15:0] _1035;
    wire [14:0] _1033;
    wire [15:0] _1034;
    wire _1032;
    wire [15:0] _1036;
    wire _1038;
    reg [16:0] _1028;
    wire [16:0] _1021;
    wire [15:0] _738;
    wire [14:0] _735;
    wire [14:0] _734;
    wire _732;
    wire _733;
    wire [14:0] _736;
    wire [15:0] _737;
    wire _729;
    wire _724;
    wire _722;
    wire _723;
    wire _730;
    wire [15:0] _739;
    wire [16:0] _740;
    wire [16:0] _1022;
    reg [16:0] _1025;
    wire [16:0] _1029;
    wire [16:0] _712;
    wire _1030;
    wire _1031;
    wire _1039;
    wire _1064;
    wire [1:0] _707;
    reg [15:0] _708;
    wire _710;
    wire _1075;
    wire [7:0] _701;
    wire _703;
    wire _704;
    wire _668;
    wire _705;
    wire [7:0] _661;
    wire [7:0] _659;
    wire [7:0] _660;
    wire [7:0] _662;
    wire _664;
    wire [127:0] _11126;
    reg [127:0] _11127;
    wire [127:0] _11123;
    wire [127:0] _11120;
    wire [127:0] _11121;
    reg [2:0] _11109;
    wire _11097;
    wire [2:0] _11099;
    wire [2:0] _11095;
    wire [2:0] _11100;
    wire [2:0] _11091;
    wire _11086;
    wire [2:0] _11088;
    wire [2:0] _11084;
    wire [2:0] _11085;
    wire [7:0] _3665;
    wire _3667;
    wire _3668;
    wire _3663;
    wire _3661;
    wire _3662;
    wire _3664;
    wire f_unexp_now;
    reg _7278;
    wire _7267;
    wire _7268;
    wire _7270;
    wire _7271;
    wire _7266;
    wire _7264;
    wire _7272;
    wire _198;
    reg x_o17;
    wire _7279;
    wire x_v17;
    wire _3659;
    reg [15:0] _11072;
    wire [15:0] _11063;
    wire _11059;
    wire [14:0] _11058;
    wire [15:0] _11060;
    wire [15:0] _11055;
    wire [15:0] _11056;
    wire _11052;
    wire _11053;
    wire _11054;
    wire [15:0] _11057;
    wire _11049;
    wire _11050;
    wire [15:0] _11061;
    wire [2:0] _8236;
    wire [2:0] _8234;
    wire [2:0] _8233;
    wire [2:0] _8232;
    wire [2:0] _8231;
    wire _1810;
    wire _1811;
    wire _1808;
    wire _1812;
    wire [7:0] _1803;
    wire [7:0] _1802;
    wire [7:0] _1804;
    wire _1806;
    wire _1813;
    wire _1801;
    wire _1814;
    wire [7:0] _1796;
    wire _1798;
    wire _1789;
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
    wire _1757;
    wire _1768;
    wire _1755;
    wire _1769;
    wire _1772;
    wire [1:0] _1754;
    reg _1792;
    wire _1752;
    wire _1750;
    wire _1753;
    wire _1793;
    wire _1743;
    wire _1742;
    wire _1744;
    wire _1745;
    wire _1746;
    wire [3:0] _1740;
    reg _1747;
    wire _1748;
    wire [15:0] _1732;
    wire [15:0] _1731;
    wire [15:0] _1733;
    wire [14:0] _1728;
    wire _1730;
    wire [15:0] _1735;
    wire _1737;
    reg [16:0] _1723;
    wire [15:0] _1712;
    wire [15:0] _1711;
    wire [15:0] _1713;
    wire [14:0] _1707;
    wire [14:0] _1706;
    wire _1704;
    wire _1705;
    wire [14:0] _1708;
    wire _1710;
    wire [15:0] _1715;
    wire [16:0] _1716;
    wire [16:0] _1717;
    reg [16:0] _1720;
    wire [16:0] _1724;
    wire _1725;
    wire _1726;
    wire [15:0] _1698;
    wire [14:0] _1696;
    wire [15:0] _1697;
    wire _1695;
    wire [15:0] _1699;
    wire _1701;
    reg [16:0] _1691;
    wire [16:0] _1684;
    wire [15:0] _1636;
    wire [14:0] _1633;
    wire [14:0] _1632;
    wire _1630;
    wire _1631;
    wire [14:0] _1634;
    wire [15:0] _1635;
    wire _1627;
    wire _1626;
    wire _1624;
    wire _1625;
    wire _1628;
    wire [15:0] _1637;
    wire [16:0] _1638;
    wire [16:0] _1685;
    reg [16:0] _1688;
    wire [16:0] _1692;
    wire [16:0] _1622;
    wire _1693;
    wire _1694;
    wire _1702;
    wire _1727;
    wire [1:0] _1618;
    reg [15:0] _1619;
    wire _1621;
    wire _1738;
    wire [7:0] _1612;
    wire _1614;
    wire _1615;
    wire _1611;
    wire _1616;
    wire [7:0] _1605;
    wire [7:0] _1603;
    wire [7:0] _1604;
    wire [7:0] _1606;
    wire _1608;
    wire _1609;
    wire _1617;
    wire _1739;
    wire _1749;
    wire _1794;
    wire _1795;
    wire _1799;
    wire _1800;
    wire f_fire2;
    wire [1:0] _1818;
    wire _1597;
    wire _1598;
    wire _1595;
    wire _1599;
    wire [7:0] _1590;
    wire [7:0] _1589;
    wire [7:0] _1591;
    wire _1593;
    wire _1600;
    wire _1588;
    wire _1601;
    wire _1372;
    wire _1369;
    wire _1355;
    wire _1352;
    wire _1353;
    wire _1354;
    wire f_valid3;
    wire [7:0] _1359;
    wire _1343;
    wire _1340;
    wire _1341;
    wire _1342;
    wire f_valid2;
    wire [7:0] _1347;
    wire [7:0] _1335;
    wire [7:0] _1326;
    wire [7:0] _1327;
    wire [7:0] _1336;
    wire [7:0] _1348;
    wire [7:0] f_relevant;
    wire [7:0] _1361;
    wire _1363;
    wire _1364;
    wire _1322;
    wire _1323;
    wire f_amb_now;
    wire _1366;
    wire _1370;
    wire _1373;
    wire [7:0] _1316;
    reg [7:0] _7303;
    wire [7:0] _7292;
    wire [7:0] _7287;
    wire [7:0] _7293;
    wire [7:0] _7283;
    wire [7:0] _7284;
    wire _7282;
    wire [7:0] _7285;
    wire _7281;
    wire [7:0] _7294;
    wire _7280;
    wire [7:0] _7295;
    wire [7:0] _7297;
    wire [7:0] _200;
    reg [7:0] x_o38;
    wire [7:0] _7304;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1583;
    wire _1585;
    wire _1576;
    wire _1572;
    wire _1573;
    wire _1570;
    wire _1574;
    wire _1577;
    wire [3:0] _1298;
    wire [3:0] _1297;
    wire [3:0] _1299;
    wire [15:0] _1293;
    wire _7309;
    wire _7308;
    wire _7310;
    wire _7307;
    wire _7311;
    wire _7306;
    wire _7312;
    wire [14:0] _7305;
    wire [15:0] _7313;
    wire [15:0] _202;
    reg [15:0] _1295;
    wire [3:0] _1296;
    wire [3:0] _1300;
    wire _1569;
    wire _1578;
    wire _1566;
    wire _1562;
    wire _1563;
    wire _1560;
    wire _1564;
    wire _1567;
    wire _1558;
    wire [15:0] _1553;
    wire _1554;
    wire _1544;
    wire _1555;
    wire _1542;
    wire _1556;
    wire _1559;
    wire [1:0] _1265;
    wire [1:0] _7316;
    wire _7315;
    wire [1:0] _7317;
    wire [1:0] _7318;
    wire [1:0] _203;
    reg [1:0] _1264;
    wire [1:0] _1541;
    reg _1579;
    wire _1539;
    reg [1:0] _7321;
    wire [1:0] _204;
    wire _7328;
    wire [1:0] _7323;
    wire [1:0] _7322;
    wire [1:0] _7324;
    wire [1:0] _7325;
    wire [1:0] _205;
    reg [1:0] _7329;
    wire [1:0] _206;
    wire [1:0] _7330;
    wire [1:0] _207;
    wire _1257;
    wire _1537;
    wire _1540;
    wire _1580;
    wire [5:0] _7332;
    wire [5:0] _7331;
    wire _7333;
    wire _7334;
    wire [7:0] _7335;
    wire [7:0] _208;
    reg [7:0] _1247;
    wire [7:0] _1248;
    wire [7:0] _1249;
    wire _1251;
    wire _1240;
    wire _1241;
    wire _1242;
    wire _1243;
    wire _7339;
    wire _7337;
    wire _7340;
    wire _7342;
    wire _7344;
    wire _209;
    reg _1239;
    wire _1244;
    wire f_flag15;
    wire [7:0] _7770;
    wire _7771;
    wire [7:0] _7728;
    wire [7:0] _7729;
    wire [15:0] _7730;
    wire [15:0] _7724;
    wire [14:0] _7722;
    wire [15:0] _7723;
    wire [15:0] _7725;
    wire [14:0] _7719;
    wire [15:0] _7720;
    wire [14:0] _7712;
    wire [15:0] _7713;
    wire [15:0] _7715;
    wire [14:0] _7709;
    wire [15:0] _7710;
    wire [14:0] _7702;
    wire [15:0] _7703;
    wire [15:0] _7705;
    wire [14:0] _7699;
    wire [15:0] _7700;
    wire [14:0] _7692;
    wire [15:0] _7693;
    wire [15:0] _7695;
    wire [14:0] _7689;
    wire [15:0] _7690;
    wire [14:0] _7682;
    wire [15:0] _7683;
    wire [15:0] _7685;
    wire [14:0] _7679;
    wire [15:0] _7680;
    wire [14:0] _7672;
    wire [15:0] _7673;
    wire [15:0] _7675;
    wire [14:0] _7669;
    wire [15:0] _7670;
    wire [14:0] _7662;
    wire [15:0] _7663;
    wire [15:0] _7665;
    wire [14:0] _7659;
    wire [15:0] _7660;
    wire [14:0] _7652;
    wire [15:0] _7653;
    wire [15:0] _7655;
    wire [14:0] _7649;
    wire [15:0] _7650;
    wire [15:0] _7645;
    wire [15:0] _7646;
    wire _7647;
    wire [15:0] _7656;
    wire _7657;
    wire [15:0] _7666;
    wire _7667;
    wire [15:0] _7676;
    wire _7677;
    wire [15:0] _7686;
    wire _7687;
    wire [15:0] _7696;
    wire _7697;
    wire [15:0] _7706;
    wire _7707;
    wire [15:0] _7716;
    wire _7717;
    wire [15:0] _7726;
    wire [7:0] _7640;
    wire [6:0] _7637;
    wire [7:0] _7639;
    wire [7:0] _7641;
    wire [6:0] _7634;
    wire [7:0] _7636;
    wire [6:0] _7627;
    wire [7:0] _7629;
    wire [7:0] _7631;
    wire [6:0] _7624;
    wire [7:0] _7626;
    wire [6:0] _7617;
    wire [7:0] _7619;
    wire [7:0] _7621;
    wire [6:0] _7614;
    wire [7:0] _7616;
    wire [6:0] _7607;
    wire [7:0] _7609;
    wire [7:0] _7611;
    wire [6:0] _7604;
    wire [7:0] _7606;
    wire [6:0] _7597;
    wire [7:0] _7599;
    wire [7:0] _7601;
    wire [6:0] _7594;
    wire [7:0] _7596;
    wire [6:0] _7587;
    wire [7:0] _7589;
    wire [7:0] _7591;
    wire [6:0] _7584;
    wire [7:0] _7586;
    wire [6:0] _7577;
    wire [7:0] _7579;
    wire [7:0] _7581;
    wire [6:0] _7574;
    wire [7:0] _7576;
    wire [6:0] _7567;
    wire [7:0] _7569;
    wire [7:0] _7571;
    wire [6:0] _7564;
    wire [7:0] _7566;
    reg [7:0] _7560;
    wire _7372;
    wire [7:0] _7561;
    wire [7:0] _7371;
    wire [7:0] _7562;
    wire _7563;
    wire [7:0] _7572;
    wire _7573;
    wire [7:0] _7582;
    wire _7583;
    wire [7:0] _7592;
    wire _7593;
    wire [7:0] _7602;
    wire _7603;
    wire [7:0] _7612;
    wire _7613;
    wire [7:0] _7622;
    wire _7623;
    wire [7:0] _7632;
    wire _7633;
    wire [7:0] _7642;
    wire [15:0] _7643;
    wire _7365;
    wire [15:0] _7368;
    wire _7734;
    wire [15:0] _7736;
    wire [15:0] _7732;
    wire [15:0] _7737;
    wire [15:0] _210;
    reg [15:0] _6085;
    wire _7761;
    wire _7757;
    wire _7755;
    wire _7753;
    wire _7756;
    wire _7758;
    reg _7750;
    wire _7747;
    wire _7751;
    wire _7742;
    reg _7745;
    wire _7752;
    wire _7759;
    wire _7763;
    wire _7765;
    wire _211;
    reg _7363;
    wire [15:0] _7369;
    reg [15:0] _7731;
    wire _7769;
    wire _7767;
    wire _7772;
    wire _7355;
    wire _7356;
    reg _7359;
    wire _7351;
    reg _7354;
    wire _7350;
    wire _7360;
    wire _7773;
    wire [1:0] _7346;
    wire _7348;
    wire _1231;
    wire _1232;
    wire _1233;
    wire _1234;
    wire _7345;
    wire _7349;
    wire _7775;
    wire _212;
    reg _1230;
    wire _1235;
    wire _1223;
    wire _1224;
    wire _1225;
    wire _1226;
    wire _7804;
    wire _7805;
    wire _7806;
    wire _7807;
    wire _7809;
    wire _7811;
    wire _213;
    reg _1222;
    wire _1227;
    wire [2:0] _7815;
    wire [3:0] _7812;
    wire _7814;
    wire [2:0] _7816;
    wire [2:0] _7817;
    wire [2:0] _214;
    reg [2:0] _1215;
    wire [1:0] _1216;
    wire _1218;
    wire _1219;
    wire _1236;
    reg [7:0] _7826;
    wire [7:0] _7818;
    wire [7:0] _7820;
    wire [7:0] _215;
    reg [7:0] x_o13;
    wire [7:0] _7827;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1207;
    wire [7:0] _1208;
    wire [7:0] _1209;
    wire _1211;
    wire _1202;
    wire _1203;
    wire _1204;
    wire _1205;
    wire [31:0] _7873;
    wire _7874;
    wire [15:0] _7868;
    wire [15:0] _7869;
    wire [15:0] _7870;
    wire _7872;
    wire _7875;
    wire _7843;
    wire _7844;
    wire _7846;
    wire _7847;
    wire _7848;
    wire _7849;
    wire _7851;
    wire _217;
    reg g_crc_bad;
    wire _7845;
    wire _7862;
    wire [5:0] _7860;
    wire _7861;
    wire _7863;
    wire _7864;
    wire _7865;
    wire _7866;
    wire _7867;
    wire _7855;
    wire _7853;
    wire _7852;
    wire _7854;
    wire _7856;
    wire _218;
    reg g_resid_chk;
    wire _7876;
    wire _7878;
    wire _7880;
    wire _219;
    reg _1201;
    wire _1206;
    wire f_flag13;
    wire _1194;
    wire _1195;
    wire _1196;
    wire _1197;
    wire _1198;
    wire _1184;
    wire _1185;
    wire _1186;
    wire _1187;
    wire _7884;
    wire _7882;
    wire _7885;
    wire _7887;
    wire _7889;
    wire _220;
    reg _1183;
    wire _1188;
    wire _1176;
    wire _1177;
    wire _1178;
    wire _1179;
    wire _7918;
    wire _7919;
    wire _7920;
    wire _7921;
    wire _7923;
    wire _7925;
    wire _221;
    reg _1175;
    wire _1180;
    wire _1168;
    wire _1169;
    wire _1170;
    wire _1171;
    wire _7972;
    wire [15:0] _7966;
    wire [15:0] _7967;
    wire [15:0] _7968;
    wire _7970;
    wire _7973;
    wire _7941;
    wire _7942;
    wire _7944;
    wire _7945;
    wire _7946;
    wire _7947;
    wire _7949;
    wire _222;
    reg g_crc_bad_0;
    wire _7943;
    wire _7960;
    wire _7959;
    wire _7961;
    wire _7962;
    wire _7963;
    wire _7964;
    wire _7965;
    wire _7953;
    wire _7951;
    wire _7950;
    wire _7952;
    wire _7954;
    wire _223;
    reg g_resid_chk_0;
    wire _7974;
    wire _7976;
    wire _7978;
    wire _224;
    reg _1167;
    wire _1172;
    wire _1160;
    wire _1161;
    wire _1162;
    wire _1163;
    wire _1164;
    wire [5:0] _7980;
    wire [5:0] _7979;
    wire _7981;
    wire _7982;
    wire [7:0] _7983;
    wire [7:0] _225;
    reg [7:0] _1150;
    wire [7:0] _1147;
    wire [7:0] _1151;
    wire _7985;
    wire [7:0] _7986;
    wire [7:0] _7987;
    wire [7:0] _226;
    reg [7:0] _1142;
    wire [6:0] _1143;
    wire [7:0] _1144;
    wire _1139;
    wire [7:0] _1145;
    wire [7:0] _1146;
    wire [7:0] _1152;
    wire f_match_a;
    wire _1135;
    wire _1133;
    wire _1131;
    wire _1129;
    wire _1127;
    wire _1125;
    wire _1123;
    reg [7:0] _8090;
    wire _8004;
    wire _8002;
    wire _8005;
    wire _8006;
    wire [7:0] _8082;
    wire [7:0] _8084;
    wire [7:0] _227;
    reg [7:0] x_o20;
    wire [7:0] _8091;
    wire [7:0] x_v20;
    wire _1122;
    wire _1124;
    wire _1126;
    wire _1128;
    wire _1130;
    wire _1132;
    wire _1134;
    wire _1136;
    reg _8099;
    wire _7996;
    wire _7994;
    wire _7993;
    wire _7995;
    wire _7997;
    wire _7990;
    wire _7989;
    wire _7991;
    wire _7998;
    wire _7999;
    wire _8000;
    wire _8093;
    wire _229;
    reg x_o19;
    wire _8100;
    wire x_v19;
    wire _1137;
    wire _1120;
    wire _1118;
    wire _1116;
    wire _1114;
    wire _1112;
    wire _1110;
    wire _1108;
    wire _1107;
    wire _1109;
    wire _1111;
    wire _1113;
    wire _1115;
    wire _1117;
    wire _1119;
    wire _1121;
    wire _1106;
    wire f_flag6;
    wire [4:0] _8142;
    wire [4:0] _8140;
    wire [4:0] _8143;
    wire [4:0] _8136;
    wire [4:0] _8137;
    wire _8132;
    wire _8126;
    wire _8127;
    wire _8115;
    wire _8114;
    wire _8116;
    wire _8105;
    wire _8110;
    wire _8117;
    wire _8102;
    wire _8101;
    wire _8103;
    wire _8104;
    wire _8119;
    wire _231;
    reg _8113;
    wire _8128;
    wire _8125;
    wire _8129;
    wire _8122;
    wire _8123;
    wire _7740;
    wire _7738;
    wire _7739;
    wire _7741;
    wire _8106;
    reg _8109;
    wire _8120;
    wire _8121;
    wire _8124;
    wire _8130;
    wire _232;
    wire _8133;
    wire _8131;
    wire _8134;
    wire [4:0] _8145;
    reg [4:0] _8148;
    wire [4:0] f_rx_rc;
    wire _4008;
    wire _4009;
    wire _8150;
    wire _6870;
    wire _6871;
    wire _8151;
    wire _8154;
    wire _234;
    reg _4006;
    wire _4010;
    wire _3990;
    wire _3988;
    wire _8161;
    wire _8157;
    wire _8155;
    wire _8156;
    wire _8158;
    wire _8162;
    wire f_rx_push;
    wire _3989;
    wire _3991;
    wire _8138;
    wire [4:0] _8144;
    wire [4:0] _8163;
    reg [4:0] _8166;
    wire [4:0] f_rx_used;
    wire _1100;
    wire _1105;
    wire _1087;
    reg [7:0] _8208;
    wire [2:0] _8196;
    wire _8198;
    wire _8193;
    wire _8194;
    wire _8195;
    wire _8199;
    wire [7:0] _8200;
    wire [7:0] _8201;
    wire [6:0] _8187;
    wire [7:0] _8188;
    wire [3:0] _8183;
    wire [7:0] _8184;
    wire [5:0] _8180;
    wire [7:0] _8181;
    wire [6:0] _8177;
    wire [7:0] _8178;
    wire [1:0] _4863;
    wire _4861;
    wire [1:0] _4864;
    reg [7:0] _8186;
    wire [7:0] _8189;
    wire _8175;
    wire _8174;
    wire _8173;
    wire _8172;
    wire _8171;
    wire _8170;
    wire _8169;
    wire _8168;
    wire [7:0] _8176;
    wire _7551;
    wire _7552;
    wire [1:0] _7553;
    wire [3:0] _7554;
    wire [7:0] _7555;
    wire [7:0] _7556;
    wire [7:0] _7550;
    wire [7:0] _7557;
    reg [7:0] _8190;
    wire [7:0] _8191;
    wire _8167;
    wire [7:0] _8202;
    wire [7:0] _237;
    reg [7:0] x_o11;
    wire [7:0] _8209;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1086;
    wire _1085;
    reg _8229;
    wire f_tx_head_mark;
    wire [8:0] _8220;
    wire _8221;
    wire _1097;
    wire _1098;
    wire _8217;
    wire _8216;
    wire _8218;
    wire _8222;
    wire _8213;
    wire _8211;
    wire _8214;
    wire _8215;
    wire _8223;
    wire _239;
    reg x_o18;
    wire _8230;
    wire f_tx_last;
    wire x_v18;
    wire _1530;
    wire _1529;
    wire _1531;
    wire _1532;
    wire _1533;
    wire [3:0] _1527;
    reg _1534;
    wire _1535;
    wire [15:0] _1519;
    wire [15:0] _1518;
    wire [15:0] _1520;
    wire [14:0] _1515;
    wire _1517;
    wire [15:0] _1522;
    wire _1524;
    reg [16:0] _1510;
    wire [15:0] _1499;
    wire [15:0] _1498;
    wire [15:0] _1500;
    wire [14:0] _1494;
    wire [14:0] _1493;
    wire _1491;
    wire _1492;
    wire [14:0] _1495;
    wire _1497;
    wire [15:0] _1502;
    wire [16:0] _1503;
    wire [16:0] _1504;
    reg [16:0] _1507;
    wire [16:0] _1511;
    wire _1512;
    wire _1513;
    wire [15:0] _1485;
    wire [14:0] _1483;
    wire [15:0] _1484;
    wire _1482;
    wire [15:0] _1486;
    wire _1488;
    reg [16:0] _1478;
    wire [16:0] _1471;
    wire [15:0] _1423;
    wire [14:0] _1420;
    wire [14:0] _1419;
    wire _1417;
    wire _1418;
    wire [14:0] _1421;
    wire [15:0] _1422;
    wire _1414;
    wire _1413;
    wire _1411;
    wire _1412;
    wire _1415;
    wire [15:0] _1424;
    wire [16:0] _1425;
    wire [16:0] _1472;
    reg [16:0] _1475;
    wire [16:0] _1479;
    wire [16:0] _1409;
    wire _1480;
    wire _1481;
    wire _1489;
    wire _1514;
    reg [15:0] _8266;
    wire [15:0] _8257;
    wire _8250;
    wire [15:0] _8251;
    wire [15:0] _8247;
    wire _8243;
    wire _8244;
    wire _8245;
    wire [15:0] _8248;
    wire _8240;
    wire _8241;
    wire [15:0] _8252;
    wire _8238;
    wire _8239;
    wire [15:0] _8258;
    wire [15:0] _8260;
    wire [15:0] _241;
    reg [15:0] x_o8;
    wire [15:0] _8267;
    wire [15:0] x_v8;
    reg [15:0] _8490;
    reg [3:0] _1872;
    wire _1858;
    wire [3:0] _1860;
    wire _1855;
    wire [3:0] _1857;
    wire _1861;
    wire [3:0] _1862;
    wire _1850;
    wire [3:0] _1852;
    wire _1847;
    wire [3:0] _1849;
    wire _1853;
    wire [3:0] _1854;
    wire _1863;
    wire [3:0] _1864;
    wire _1840;
    wire [3:0] _1842;
    wire _1837;
    wire [3:0] _1839;
    wire _1843;
    wire [3:0] _1844;
    wire _1832;
    wire [3:0] _1834;
    wire [7:0] _1827;
    wire [7:0] _1826;
    wire _1824;
    wire _1825;
    wire [7:0] _1828;
    wire _1829;
    wire [3:0] _1831;
    wire _1835;
    wire [3:0] _1836;
    wire _1845;
    wire [3:0] _1846;
    wire _1865;
    wire [3:0] _1866;
    reg [3:0] _1869;
    wire [3:0] f_adjage3;
    reg [3:0] _1764;
    wire _1675;
    wire [3:0] _1677;
    wire _1672;
    wire [3:0] _1674;
    wire _1678;
    wire [3:0] _1679;
    wire _1667;
    wire [3:0] _1669;
    wire _1664;
    wire [3:0] _1666;
    wire _1670;
    wire [3:0] _1671;
    wire _1680;
    wire [3:0] _1681;
    wire _1657;
    wire [3:0] _1659;
    wire _1654;
    wire [3:0] _1656;
    wire _1660;
    wire [3:0] _1661;
    wire _1649;
    wire [3:0] _1651;
    wire [7:0] _1644;
    reg [127:0] _8284;
    wire [127:0] _8280;
    wire [127:0] _8277;
    wire [127:0] _8278;
    wire _8273;
    wire _8271;
    wire _8274;
    wire [127:0] _8275;
    wire _8270;
    wire [127:0] _8276;
    wire _8269;
    wire [127:0] _8279;
    wire _8268;
    wire [127:0] _8281;
    wire [127:0] _243;
    reg [127:0] x_o4;
    wire [127:0] _8285;
    wire [127:0] x_v4;
    wire [7:0] _1643;
    wire _1641;
    wire _1642;
    wire [7:0] _1645;
    wire _1646;
    wire [3:0] _1648;
    wire _1652;
    wire [3:0] _1653;
    wire _1662;
    wire [3:0] _1663;
    wire _1682;
    wire [3:0] _1683;
    reg [3:0] _1761;
    wire [3:0] f_adjage2;
    reg [3:0] _1551;
    wire _1462;
    wire [3:0] _1464;
    wire _1459;
    wire [3:0] _1461;
    wire _1465;
    wire [3:0] _1466;
    wire _1454;
    wire [3:0] _1456;
    wire _1451;
    wire [3:0] _1453;
    wire _1457;
    wire [3:0] _1458;
    wire _1467;
    wire [3:0] _1468;
    wire _1444;
    wire [3:0] _1446;
    wire _1441;
    wire [3:0] _1443;
    wire _1447;
    wire [3:0] _1448;
    wire _1436;
    wire [3:0] _1438;
    wire [7:0] _1431;
    reg [127:0] _8302;
    wire [127:0] _8298;
    wire [127:0] _8295;
    wire [127:0] _8296;
    wire _8291;
    wire _8289;
    wire _8292;
    wire [127:0] _8293;
    wire _8288;
    wire [127:0] _8294;
    wire _8287;
    wire [127:0] _8297;
    wire _8286;
    wire [127:0] _8299;
    wire [127:0] _245;
    reg [127:0] x_o5;
    wire [127:0] _8303;
    wire [127:0] x_v5;
    wire [7:0] _1430;
    wire _1428;
    wire _1429;
    wire [7:0] _1432;
    wire _1433;
    wire [3:0] _1435;
    wire _1439;
    wire [3:0] _1440;
    wire _1449;
    wire [3:0] _1450;
    wire _1469;
    wire [3:0] _1470;
    reg [3:0] _1548;
    wire [3:0] f_adjage1;
    reg [3:0] _1276;
    wire [3:0] _1011;
    wire [3:0] _1008;
    wire [3:0] _1005;
    reg [3:0] _8317;
    wire [3:0] _8309;
    wire _8306;
    wire [3:0] _8307;
    wire _8305;
    wire [3:0] _8310;
    wire _8304;
    wire [3:0] _8311;
    wire [3:0] _247;
    reg [3:0] x_o37;
    wire [3:0] _8318;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
    wire _1000;
    wire _1001;
    wire _998;
    wire _1002;
    wire _1003;
    wire [3:0] _1006;
    wire _995;
    wire _996;
    wire _994;
    wire _997;
    wire [3:0] _1009;
    wire _991;
    wire _990;
    wire _992;
    wire _993;
    wire [3:0] _1012;
    wire _987;
    wire _988;
    wire [3:0] _1013;
    wire _985;
    wire [3:0] _1014;
    wire [3:0] _981;
    wire [3:0] _978;
    wire [3:0] _975;
    reg [3:0] _8332;
    wire [3:0] _8324;
    wire _8321;
    wire [3:0] _8322;
    wire _8320;
    wire [3:0] _8325;
    wire _8319;
    wire [3:0] _8326;
    wire [3:0] _249;
    reg [3:0] x_o36;
    wire [3:0] _8333;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
    wire _970;
    wire _971;
    wire _968;
    wire _972;
    wire _973;
    wire [3:0] _976;
    wire _965;
    wire _966;
    wire _964;
    wire _967;
    wire [3:0] _979;
    wire _961;
    wire _960;
    wire _962;
    wire _963;
    wire [3:0] _982;
    wire _957;
    wire _958;
    wire [3:0] _983;
    wire _955;
    wire [3:0] _984;
    wire _1015;
    wire [3:0] _1016;
    wire [3:0] _949;
    wire [3:0] _946;
    wire [3:0] _943;
    reg [3:0] _8347;
    wire [3:0] _8339;
    wire _8336;
    wire [3:0] _8337;
    wire _8335;
    wire [3:0] _8340;
    wire _8334;
    wire [3:0] _8341;
    wire [3:0] _251;
    reg [3:0] x_o35;
    wire [3:0] _8348;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _938;
    wire _939;
    wire _936;
    wire _940;
    wire _941;
    wire [3:0] _944;
    wire _933;
    wire _934;
    wire _932;
    wire _935;
    wire [3:0] _947;
    wire _929;
    wire _928;
    wire _930;
    wire _931;
    wire [3:0] _950;
    wire _925;
    wire _926;
    wire [3:0] _951;
    wire _923;
    wire [3:0] _952;
    wire [3:0] _919;
    wire [3:0] _916;
    wire [3:0] _913;
    reg [3:0] _8362;
    wire [3:0] _8354;
    wire _8351;
    wire [3:0] _8352;
    wire _8350;
    wire [3:0] _8355;
    wire _8349;
    wire [3:0] _8356;
    wire [3:0] _253;
    reg [3:0] x_o34;
    wire [3:0] _8363;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _908;
    wire _909;
    wire _906;
    wire _910;
    wire _911;
    wire [3:0] _914;
    wire _903;
    wire _904;
    wire _902;
    wire _905;
    wire [3:0] _917;
    wire _899;
    wire _898;
    wire _900;
    wire _901;
    wire [3:0] _920;
    wire _895;
    wire _896;
    wire [3:0] _921;
    wire _893;
    wire [3:0] _922;
    wire _953;
    wire [3:0] _954;
    wire _1017;
    wire [3:0] _1018;
    wire [3:0] _885;
    wire [3:0] _882;
    wire [3:0] _879;
    reg [3:0] _8377;
    wire [3:0] _8369;
    wire _8366;
    wire [3:0] _8367;
    wire _8365;
    wire [3:0] _8370;
    wire _8364;
    wire [3:0] _8371;
    wire [3:0] _255;
    reg [3:0] x_o33;
    wire [3:0] _8378;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
    wire _874;
    wire _875;
    wire _872;
    wire _876;
    wire _877;
    wire [3:0] _880;
    wire _869;
    wire _870;
    wire _868;
    wire _871;
    wire [3:0] _883;
    wire _865;
    wire _864;
    wire _866;
    wire _867;
    wire [3:0] _886;
    wire _861;
    wire _862;
    wire [3:0] _887;
    wire _859;
    wire [3:0] _888;
    wire [3:0] _855;
    wire [3:0] _852;
    wire [3:0] _849;
    reg [3:0] _8392;
    wire [3:0] _8384;
    wire _8381;
    wire [3:0] _8382;
    wire _8380;
    wire [3:0] _8385;
    wire _8379;
    wire [3:0] _8386;
    wire [3:0] _257;
    reg [3:0] x_o32;
    wire [3:0] _8393;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _844;
    wire _845;
    wire _842;
    wire _846;
    wire _847;
    wire [3:0] _850;
    wire _839;
    wire _840;
    wire _838;
    wire _841;
    wire [3:0] _853;
    wire _835;
    wire _834;
    wire _836;
    wire _837;
    wire [3:0] _856;
    wire _831;
    wire _832;
    wire [3:0] _857;
    wire _829;
    wire [3:0] _858;
    wire _889;
    wire [3:0] _890;
    wire [3:0] _823;
    wire [3:0] _820;
    wire [3:0] _817;
    reg [3:0] _8407;
    wire [3:0] _8399;
    wire _8396;
    wire [3:0] _8397;
    wire _8395;
    wire [3:0] _8400;
    wire _8394;
    wire [3:0] _8401;
    wire [3:0] _259;
    reg [3:0] x_o31;
    wire [3:0] _8408;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _812;
    wire _813;
    wire _810;
    wire _814;
    wire _815;
    wire [3:0] _818;
    wire _807;
    wire _808;
    wire _806;
    wire _809;
    wire [3:0] _821;
    wire _803;
    wire _802;
    wire _804;
    wire _805;
    wire [3:0] _824;
    wire _799;
    wire _800;
    wire [3:0] _825;
    wire _797;
    wire [3:0] _826;
    wire [3:0] _793;
    wire [3:0] _790;
    wire [3:0] _787;
    reg [3:0] _8422;
    wire [3:0] _8414;
    wire _8411;
    wire [3:0] _8412;
    wire _8410;
    wire [3:0] _8415;
    wire _8409;
    wire [3:0] _8416;
    wire [3:0] _261;
    reg [3:0] x_o30;
    wire [3:0] _8423;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _773;
    wire _774;
    wire _771;
    wire _775;
    wire _785;
    wire [3:0] _788;
    wire _768;
    wire _769;
    wire _767;
    wire _770;
    wire [3:0] _791;
    wire _764;
    wire _763;
    wire _765;
    wire _766;
    wire [3:0] _794;
    wire _750;
    wire _751;
    wire [3:0] _795;
    wire [7:0] _746;
    reg [127:0] _8440;
    wire [127:0] _8436;
    wire [127:0] _8433;
    wire [127:0] _8434;
    reg [127:0] _727;
    wire [127:0] _728;
    wire _8429;
    wire _8427;
    wire _8430;
    wire [127:0] _8431;
    wire _8426;
    wire [127:0] _8432;
    wire _8425;
    wire [127:0] _8435;
    wire _8424;
    wire [127:0] _8437;
    wire [127:0] _263;
    reg [127:0] x_o6;
    wire [127:0] _8441;
    wire [127:0] x_v6;
    wire [7:0] _745;
    wire _743;
    wire _720;
    wire _744;
    wire [7:0] _747;
    wire _748;
    wire [3:0] _796;
    wire _827;
    wire [3:0] _828;
    wire _891;
    wire [3:0] _892;
    wire _1019;
    wire [3:0] _1020;
    reg [3:0] _1273;
    wire [3:0] f_adjage0;
    reg [3:0] _8254;
    wire [3:0] _8256;
    wire [15:0] _8481;
    wire _8477;
    wire [15:0] _8478;
    wire [15:0] _8474;
    wire _8470;
    wire _8471;
    wire [8:0] _782;
    wire _783;
    wire [5:0] _779;
    wire _781;
    reg [8:0] _8451;
    wire [8:0] _8442;
    wire [8:0] _8443;
    wire [8:0] _8445;
    wire [8:0] _265;
    reg [8:0] x_o21;
    wire [8:0] _8452;
    wire [8:0] x_v21;
    wire [2:0] _776;
    wire _778;
    reg f_tick;
    wire _8472;
    wire [15:0] _8475;
    reg [2:0] _8463;
    wire [2:0] _8454;
    wire [2:0] _8455;
    wire [2:0] _8457;
    wire [2:0] _267;
    reg [2:0] x_o48;
    wire [2:0] _8464;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _8467;
    wire [1:0] _758;
    wire _760;
    wire _761;
    wire _756;
    wire _753;
    wire _754;
    wire _757;
    wire f_pre_fix;
    wire _8468;
    wire [15:0] _8479;
    wire _8465;
    wire _8466;
    wire [15:0] _8482;
    wire [15:0] _8484;
    wire [15:0] _269;
    reg [15:0] x_o9;
    wire [15:0] _8491;
    wire [15:0] x_v9;
    wire [1:0] _1405;
    reg [15:0] _1406;
    wire _1408;
    wire _1525;
    wire [1:0] _696;
    wire [3:0] _697;
    wire [7:0] _698;
    reg [7:0] _8508;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8498;
    wire [7:0] _8499;
    wire [7:0] _8500;
    wire [7:0] f_watch;
    wire [7:0] _8495;
    wire [7:0] _8496;
    wire [7:0] _8501;
    wire _8492;
    wire _8493;
    wire [7:0] _8502;
    reg [7:0] _8505;
    wire [7:0] _8509;
    wire [7:0] f_kept;
    wire [7:0] _699;
    wire [4:0] _686;
    wire [2:0] _683;
    wire [2:0] _685;
    wire [7:0] _687;
    reg [7:0] _690;
    wire [4:0] _678;
    wire [2:0] _675;
    wire f_chip_idle;
    wire [2:0] _677;
    wire [7:0] _679;
    reg [7:0] _682;
    wire [7:0] _691;
    wire [7:0] _692;
    wire [7:0] _673;
    reg [7:0] _671;
    reg [7:0] _584;
    wire [7:0] _672;
    wire [7:0] _674;
    wire [7:0] _693;
    wire [7:0] f_chg_now;
    reg [7:0] _8528;
    wire [7:0] _8517;
    wire [7:0] _8515;
    wire [7:0] _8518;
    wire _8512;
    wire [7:0] _8513;
    wire _8511;
    wire [7:0] _8519;
    wire _8510;
    wire [7:0] _8520;
    wire [7:0] _8522;
    wire [7:0] _273;
    reg [7:0] x_o7;
    wire [7:0] _8529;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _695;
    wire [7:0] f_changed_all;
    wire [7:0] _1399;
    wire _1401;
    wire _1402;
    wire [7:0] f_chgmask1;
    wire _1398;
    wire _1403;
    wire [7:0] _1392;
    wire [7:0] _1390;
    reg [4:0] _655;
    wire [6:0] _6788;
    wire _6787;
    wire [7:0] _6789;
    wire [7:0] _6786;
    wire [7:0] _6785;
    wire _6780;
    wire _6777;
    wire _6776;
    wire _6778;
    wire _6774;
    wire _6779;
    wire _6781;
    wire [8:0] _6782;
    wire [1:0] _6766;
    wire [3:0] _6767;
    wire [7:0] _6768;
    wire [7:0] _6759;
    wire [7:0] _6756;
    wire [7:0] _6755;
    wire [7:0] _6757;
    wire _6749;
    wire _6750;
    wire [1:0] _6751;
    wire [3:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6754;
    wire [2:0] _6748;
    reg [7:0] _6758;
    wire [7:0] f_cmp_b;
    wire [7:0] _6769;
    wire [8:0] _6770;
    wire [7:0] _6744;
    wire [7:0] _6743;
    wire _6741;
    wire _6739;
    wire _6740;
    wire _6742;
    wire [7:0] _6745;
    reg [7:0] _8573;
    wire [2:0] _8564;
    wire _8566;
    wire _8561;
    wire _8562;
    wire _8563;
    wire _8567;
    wire [7:0] _8568;
    wire [7:0] _8569;
    wire [7:0] _8530;
    wire _8534;
    wire [7:0] _8535;
    wire [7:0] _8536;
    wire [7:0] _275;
    reg [7:0] _8532;
    wire [7:0] _8556;
    wire _8541;
    wire [7:0] _8542;
    wire [7:0] _8543;
    wire [7:0] _276;
    reg [7:0] _8539;
    wire _8554;
    wire [7:0] _8557;
    wire [7:0] _8553;
    wire [1:0] _8550;
    wire [1:0] _8548;
    wire [1:0] _8547;
    wire [1:0] _8546;
    wire [1:0] _8545;
    reg [1:0] _8549;
    wire [1:0] _8551;
    reg [7:0] _8558;
    wire [7:0] _8559;
    wire _8544;
    wire [7:0] _8570;
    wire [7:0] _277;
    reg [7:0] x_o16;
    wire [7:0] _8574;
    wire [7:0] x_v16;
    wire _8581;
    wire _8583;
    wire _8585;
    wire _8587;
    wire _279;
    reg f_tb_ok;
    wire _6733;
    wire _6734;
    wire [1:0] _6735;
    wire [3:0] _6736;
    wire [7:0] _6737;
    wire _3396;
    wire _3329;
    wire _3330;
    wire _2337;
    wire _2332;
    wire _8620;
    wire _8622;
    wire _280;
    reg _2321;
    wire _2317;
    wire _2327;
    wire _10709;
    wire _10710;
    wire _10711;
    wire [1:0] _10714;
    wire _10702;
    wire _10703;
    wire _10704;
    wire _10705;
    wire [1:0] _10707;
    wire [2:0] _10688;
    wire [2:0] _10685;
    wire _10681;
    wire _10679;
    wire _10680;
    wire _10682;
    wire [2:0] _10686;
    wire _10677;
    wire [2:0] _10689;
    wire _10690;
    wire [2:0] _10671;
    wire _10667;
    wire _10665;
    wire _10666;
    wire _10668;
    wire [2:0] _10672;
    wire _10663;
    wire [2:0] _10674;
    wire _10675;
    wire _10691;
    wire _10692;
    wire _10693;
    wire _10659;
    wire _10657;
    wire _10660;
    wire [15:0] _10652;
    wire _10653;
    wire _10650;
    wire _10654;
    wire _10648;
    wire _10646;
    wire _10647;
    wire _10649;
    wire _10655;
    wire _10661;
    wire _10694;
    wire [1:0] _10696;
    wire [1:0] _10698;
    wire [1:0] _10642;
    wire _10636;
    wire [1:0] _10638;
    wire [1:0] _10640;
    wire [1:0] _10643;
    wire [1:0] _10645;
    wire _3119;
    wire _3116;
    wire [13:0] _3107;
    wire [15:0] _3108;
    wire [14:0] _3104;
    wire [15:0] _3105;
    wire [15:0] _3109;
    wire [14:0] _3101;
    wire [15:0] _3102;
    wire _3099;
    wire [15:0] _3110;
    reg [15:0] _3113;
    wire _3114;
    wire _3098;
    wire _3115;
    wire _3117;
    wire _3120;
    wire _10588;
    wire _10586;
    wire _10584;
    wire _10585;
    wire _10587;
    wire _10589;
    wire _10582;
    wire _10583;
    wire _10590;
    wire _10591;
    wire _6483;
    wire _6484;
    wire [2:0] _3167;
    wire [2:0] _10561;
    wire [2:0] _10562;
    wire [2:0] _10557;
    wire _10553;
    wire _10551;
    wire _10552;
    wire _10554;
    wire [2:0] _10558;
    wire _10549;
    wire [2:0] _10563;
    wire [2:0] _10564;
    wire [2:0] _10543;
    wire [2:0] _10544;
    wire [2:0] _10539;
    wire _10535;
    wire _10533;
    wire _10534;
    wire _10536;
    wire [2:0] _10540;
    wire _10531;
    wire [2:0] _10545;
    wire [2:0] _10546;
    wire _3246;
    wire _10516;
    wire _10509;
    wire _281;
    wire _6356;
    wire _6350;
    wire _6349;
    wire _6351;
    wire _6352;
    wire _6353;
    wire _6354;
    wire [4:0] _10139;
    wire [4:0] _10137;
    wire [4:0] _10140;
    wire _6111;
    wire _7448;
    wire _7445;
    wire _8628;
    wire _282;
    reg _6585;
    wire _7446;
    wire _6104;
    wire _6103;
    wire _6105;
    wire _6106;
    wire _6107;
    wire _6099;
    wire _6098;
    wire _6100;
    wire _6101;
    wire _6102;
    wire _6108;
    wire _6094;
    wire _6095;
    wire _2914;
    wire [2:0] _2908;
    wire _2903;
    wire g_tx_bit;
    wire _2904;
    wire _2905;
    wire _2906;
    wire [2:0] _2909;
    wire _2911;
    wire _2912;
    wire _2874;
    wire _2873;
    wire _2875;
    wire _2913;
    wire _2915;
    reg _2918;
    wire _2860;
    wire _2861;
    wire _2850;
    wire [5:0] _2837;
    wire _2842;
    wire _2843;
    wire [9:0] _2834;
    wire [9:0] _2833;
    wire _2835;
    wire _2836;
    wire _2844;
    wire _2810;
    wire _10126;
    wire _10127;
    wire _10128;
    wire [1:0] _10131;
    wire _10119;
    wire _10120;
    wire _10121;
    wire _10122;
    wire [1:0] _10124;
    wire [2:0] _10105;
    wire [2:0] _10102;
    wire _10098;
    wire _10096;
    wire _10097;
    wire _10099;
    wire [2:0] _10103;
    wire _10094;
    wire [2:0] _10106;
    wire _10107;
    wire [2:0] _10088;
    wire _10084;
    wire _10082;
    wire _10083;
    wire _10085;
    wire [2:0] _10089;
    wire _10080;
    wire [2:0] _10091;
    wire _10092;
    wire _10108;
    wire _10109;
    wire _10110;
    wire _10076;
    wire _10074;
    wire _10077;
    wire [15:0] _10069;
    wire _10070;
    wire _10067;
    wire _10071;
    wire _10065;
    wire _10063;
    wire _10064;
    wire _10066;
    wire _10072;
    wire _10078;
    wire _10111;
    wire [1:0] _10113;
    wire [1:0] _10115;
    wire [1:0] _10059;
    wire _10053;
    wire [1:0] _10055;
    wire [1:0] _10057;
    wire [1:0] _10060;
    wire _8660;
    wire _8661;
    wire _283;
    reg _8631;
    wire _8673;
    wire _8671;
    wire _8672;
    reg _8674;
    wire _8675;
    wire _8676;
    wire _8668;
    wire _8665;
    wire _8662;
    wire _8663;
    wire _8666;
    wire _8667;
    wire _8669;
    wire _8677;
    wire _8679;
    wire _8681;
    wire _8683;
    wire _8685;
    wire _284;
    reg f_lane0_out;
    wire _4958;
    wire _4959;
    wire _2751;
    wire _2748;
    wire [13:0] _2739;
    wire [15:0] _2740;
    wire [14:0] _2736;
    wire [15:0] _2737;
    wire [15:0] _2741;
    wire [14:0] _2733;
    wire [15:0] _2734;
    wire _2731;
    wire [15:0] _2742;
    reg [15:0] _2745;
    wire _2746;
    wire _2730;
    wire _2747;
    wire _2749;
    wire _2752;
    wire _10009;
    wire _10007;
    wire _10005;
    wire _10006;
    wire _10008;
    wire _10010;
    wire _10003;
    wire _10004;
    wire _10011;
    wire _10012;
    wire _6442;
    wire _6443;
    wire [2:0] _2802;
    wire [2:0] _9982;
    wire [2:0] _9983;
    wire [2:0] _9978;
    wire _9974;
    wire _9972;
    wire _9973;
    wire _9975;
    wire [2:0] _9979;
    wire _9970;
    wire [2:0] _9984;
    wire [2:0] _9985;
    wire [2:0] _9964;
    wire [2:0] _9965;
    wire [2:0] _9960;
    wire _8688;
    wire _8686;
    wire _8687;
    wire _8689;
    wire _8691;
    wire _285;
    reg g_last;
    wire _6440;
    wire _6437;
    wire _6441;
    wire _8656;
    wire _8655;
    wire _8654;
    wire _8653;
    wire _8652;
    wire _8651;
    wire _8650;
    wire _8646;
    wire _8645;
    wire _8644;
    wire _8643;
    wire _8642;
    wire _8641;
    wire _8640;
    wire _8639;
    wire [7:0] _8647;
    wire [7:0] _8648;
    wire _8649;
    reg _8657;
    wire _7939;
    wire _8702;
    wire _8703;
    wire [4:0] _8699;
    wire [4:0] _8698;
    wire _8700;
    wire _8695;
    wire _8697;
    wire _8701;
    wire _8704;
    wire [7:0] _8705;
    wire [7:0] _8706;
    wire [7:0] _286;
    reg [7:0] _8694;
    wire _8717;
    wire _8718;
    wire [4:0] _8714;
    wire [4:0] _8713;
    wire _8715;
    wire _8710;
    wire _8712;
    wire _8716;
    wire _8719;
    wire [7:0] _8720;
    wire [7:0] _8721;
    wire [7:0] _287;
    reg [7:0] _8709;
    wire _8732;
    wire _8733;
    wire [4:0] _8729;
    wire [4:0] _8728;
    wire _8730;
    wire _8725;
    wire _8727;
    wire _8731;
    wire _8734;
    wire [7:0] _8735;
    wire [7:0] _8736;
    wire [7:0] _288;
    reg [7:0] _8724;
    wire _8747;
    wire _8748;
    wire [4:0] _8744;
    wire [4:0] _8743;
    wire _8745;
    wire _8740;
    wire _8742;
    wire _8746;
    wire _8749;
    wire [7:0] _8750;
    wire [7:0] _8751;
    wire [7:0] _289;
    reg [7:0] _8739;
    wire [31:0] _8859;
    wire [30:0] _8852;
    wire [31:0] _8854;
    wire _8845;
    wire _8846;
    wire [31:0] _8848;
    wire [30:0] _8842;
    wire [31:0] _8844;
    wire [31:0] _8849;
    wire [5:0] _8834;
    wire _8839;
    wire _8840;
    wire [9:0] _8829;
    wire _8831;
    wire _8832;
    wire _8828;
    wire _8833;
    wire _8841;
    wire [31:0] _8850;
    wire [31:0] _8851;
    wire [31:0] _8855;
    wire [31:0] _8856;
    wire [31:0] _8857;
    wire _8762;
    wire _8763;
    wire [4:0] _8759;
    wire [4:0] _8758;
    wire _8760;
    wire _8755;
    wire _8757;
    wire _8761;
    wire _8764;
    wire [7:0] _8765;
    wire [7:0] _8766;
    wire [7:0] _290;
    reg [7:0] _8754;
    wire _8777;
    wire _8778;
    wire [4:0] _8774;
    wire [4:0] _8773;
    wire _8775;
    wire _8770;
    wire _8772;
    wire _8776;
    wire _8779;
    wire [7:0] _8780;
    wire [7:0] _8781;
    wire [7:0] _291;
    reg [7:0] _8769;
    wire _8792;
    wire _8793;
    wire [4:0] _8789;
    wire [4:0] _8788;
    wire _8790;
    wire _8785;
    wire _8787;
    wire _8791;
    wire _8794;
    wire [7:0] _8795;
    wire [7:0] _8796;
    wire [7:0] _292;
    reg [7:0] _8784;
    wire _8807;
    wire _8808;
    wire [4:0] _8804;
    wire [4:0] _8803;
    wire _8805;
    wire _8800;
    wire _8802;
    wire _8806;
    wire _8809;
    wire [7:0] _8810;
    wire [7:0] _8811;
    wire [7:0] _293;
    reg [7:0] _8799;
    wire [31:0] _8821;
    wire _8818;
    wire _8819;
    wire [31:0] _8822;
    wire [30:0] _8815;
    wire [31:0] _8817;
    wire [31:0] _8823;
    wire [30:0] _8812;
    wire [31:0] _8814;
    wire [31:0] _8824;
    wire [31:0] _8825;
    wire [31:0] _8826;
    wire [31:0] _8827;
    wire [31:0] _8858;
    wire [31:0] _8860;
    wire [31:0] _8862;
    wire [31:0] _294;
    reg [31:0] g_crc;
    wire _7938;
    wire _7940;
    wire _8658;
    wire _8659;
    wire _9956;
    wire _9954;
    wire _9955;
    wire _9957;
    wire [2:0] _9961;
    wire _9952;
    wire [2:0] _9966;
    wire [2:0] _9967;
    wire _2787;
    wire _2786;
    wire _2785;
    wire _2784;
    wire _2783;
    wire _2782;
    wire _2781;
    wire _4938;
    wire _4931;
    wire _9458;
    wire _8894;
    wire _8895;
    wire _295;
    reg _8865;
    wire _9445;
    wire _9443;
    wire _9444;
    wire _8898;
    wire _8896;
    wire _8897;
    wire _8899;
    wire _8901;
    wire _296;
    reg g_last_0;
    wire _6481;
    wire _6478;
    wire _6482;
    wire _8890;
    wire _8889;
    wire _8888;
    wire _8887;
    wire _8886;
    wire _8885;
    wire _8884;
    wire _8880;
    wire _8879;
    wire _8878;
    wire _8877;
    wire _8876;
    wire _8875;
    wire _8874;
    wire [7:0] _8905;
    wire [7:0] _297;
    reg [7:0] _8904;
    wire [7:0] _298;
    wire _7544;
    wire _7545;
    reg [8:0] _7546;
    wire _7538;
    wire _7539;
    reg [8:0] _7540;
    wire _7532;
    wire _7533;
    reg [8:0] _7534;
    wire _7526;
    wire _7527;
    reg [8:0] _7528;
    wire _7520;
    wire _7521;
    reg [8:0] _7522;
    wire _7514;
    wire _7515;
    reg [8:0] _7516;
    wire _7508;
    wire _7509;
    reg [8:0] _7510;
    wire _7502;
    wire _7503;
    reg [8:0] _7504;
    wire _7496;
    wire _7497;
    reg [8:0] _7498;
    wire _7490;
    wire _7491;
    reg [8:0] _7492;
    wire _7484;
    wire _7485;
    reg [8:0] _7486;
    wire _7478;
    wire _7479;
    reg [8:0] _7480;
    wire _7472;
    wire _7473;
    reg [8:0] _7474;
    wire _7466;
    wire _7467;
    reg [8:0] _7468;
    wire _7460;
    wire _7461;
    reg [8:0] _7462;
    wire [3:0] _8907;
    wire [3:0] _8908;
    wire [3:0] _299;
    reg [3:0] _7452;
    wire _7454;
    wire _7455;
    wire [6:0] _9145;
    wire [7:0] _9146;
    wire [6:0] _9143;
    wire [7:0] _9144;
    wire _8632;
    wire [7:0] _9147;
    wire [7:0] _9148;
    wire [7:0] _9149;
    wire [7:0] _9150;
    wire [7:0] _9151;
    wire [7:0] _3985;
    wire [7:0] _3984;
    wire [7:0] _3983;
    wire [7:0] _3982;
    wire [7:0] _3981;
    wire [7:0] _3980;
    wire [7:0] _3979;
    wire [7:0] _3978;
    wire [7:0] _3977;
    wire [7:0] _3976;
    wire [7:0] _3975;
    wire [7:0] _3974;
    wire [7:0] _3973;
    wire [7:0] _3972;
    wire [7:0] _3971;
    wire [7:0] _3970;
    wire [11:0] _2507;
    wire [11:0] _8909;
    wire [11:0] _8910;
    wire [11:0] _300;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2508;
    wire [11:0] _2501;
    wire [11:0] _8911;
    wire [11:0] _8912;
    wire [11:0] _301;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2502;
    wire [11:0] _8913;
    wire [11:0] _302;
    reg [11:0] f_tb_wa;
    wire [11:0] _2496;
    wire _3362;
    wire [11:0] _8938;
    wire [11:0] _8939;
    wire [11:0] _8940;
    wire [11:0] _8941;
    wire [11:0] _8927;
    wire [11:0] _8928;
    wire [11:0] _8942;
    wire [11:0] _303;
    reg [11:0] _8923;
    wire [11:0] _8946;
    wire [11:0] _8947;
    wire [3:0] _8924;
    wire [11:0] _8925;
    wire [11:0] _8943;
    wire [11:0] _8944;
    wire [11:0] _8945;
    wire [11:0] _8948;
    wire [11:0] _304;
    reg [11:0] _3354;
    wire [12:0] _3355;
    wire _3356;
    wire _3357;
    wire _8954;
    wire _8955;
    wire _8950;
    wire _8952;
    wire _8956;
    wire _305;
    reg _3351;
    wire _8957;
    wire _306;
    reg _3390;
    wire _8958;
    wire _8959;
    wire _307;
    reg _3963;
    wire _3382;
    wire _3380;
    wire _3381;
    wire _3383;
    wire f_pkt_gh;
    wire _8966;
    wire _8968;
    wire _8970;
    wire _308;
    reg f_pkt_host_v;
    wire _8971;
    wire _309;
    wire _3358;
    wire _3359;
    wire _3360;
    wire _8975;
    wire _8976;
    wire _8973;
    wire _8977;
    wire _310;
    reg _8935;
    wire _8936;
    wire _8931;
    wire _8929;
    wire _8932;
    wire _8937;
    wire _8984;
    wire _8985;
    wire _3340;
    wire _3341;
    wire _8980;
    wire _8919;
    wire _8915;
    wire _8916;
    wire _8917;
    wire _8920;
    wire _8982;
    wire _8986;
    wire _311;
    reg _3348;
    wire _3361;
    wire _3363;
    wire [11:0] _8987;
    wire [11:0] _312;
    reg [11:0] _2454;
    wire _9008;
    wire _9010;
    wire _9012;
    wire _8995;
    wire _8997;
    wire _8999;
    wire _313;
    reg f_tb_moved;
    wire _8992;
    wire _9004;
    wire f_cmp_fire;
    wire _8988;
    wire f_cmp_ask;
    wire _9014;
    wire _9016;
    wire _9017;
    wire _315;
    reg f_tb_rv;
    wire _9038;
    wire f_tb_wr;
    wire _3325;
    wire _3333;
    wire _2486;
    wire _2487;
    wire _2483;
    wire _2484;
    wire _2480;
    wire _2481;
    wire _2477;
    wire _2478;
    wire _2474;
    wire _2475;
    wire _2471;
    wire _2472;
    wire [3:0] _2466;
    wire _2468;
    wire _2469;
    wire [10:0] _2489;
    wire [10:0] _2461;
    wire [2:0] _9026;
    wire [10:0] _9027;
    wire [2:0] _9020;
    wire [10:0] _9021;
    wire [10:0] _9018;
    wire [10:0] _9019;
    wire [10:0] _9022;
    wire [10:0] _9024;
    wire [10:0] _9025;
    wire [10:0] _9028;
    wire [10:0] _9030;
    wire [10:0] _316;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2490;
    wire [11:0] _2491;
    wire _9034;
    wire _9032;
    wire _9033;
    wire _9035;
    wire [7:0] _9036;
    wire [7:0] _317;
    reg [7:0] _2457;
    wire [11:0] _2459;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3321;
    wire _3322;
    wire _3323;
    wire _3318;
    wire _3319;
    wire _3317;
    wire _3320;
    wire _3324;
    wire f_tb_acc;
    wire _9040;
    wire _9042;
    wire _318;
    reg f_tb_wv;
    wire _2451;
    wire [11:0] _2497;
    wire _2434;
    wire _2435;
    wire [12:0] _2429;
    wire _9050;
    wire _9051;
    wire [4:0] _9047;
    wire [4:0] _9046;
    wire _9048;
    wire _9043;
    wire _9045;
    wire _9049;
    wire _9052;
    wire [7:0] _9053;
    wire [7:0] _9054;
    wire [7:0] _319;
    reg [7:0] _2426;
    wire _9062;
    wire _9063;
    wire [4:0] _9059;
    wire [4:0] _9058;
    wire _9060;
    wire _9055;
    wire _9057;
    wire _9061;
    wire _9064;
    wire [7:0] _9065;
    wire [7:0] _9066;
    wire [7:0] _320;
    reg [7:0] _2422;
    wire [3:0] _2423;
    wire [11:0] _2427;
    wire [12:0] _2428;
    wire [12:0] f_pkt_addr1;
    wire _2431;
    wire _2432;
    wire _9074;
    wire _9075;
    wire [4:0] _9071;
    wire [4:0] _9070;
    wire _9072;
    wire _9067;
    wire _9069;
    wire _9073;
    wire _9076;
    wire [7:0] _9077;
    wire [7:0] _9078;
    wire [7:0] _321;
    reg [7:0] _2417;
    wire [3:0] _2414;
    wire [11:0] _2418;
    wire [11:0] _9097;
    wire [11:0] _9094;
    wire _9092;
    wire [11:0] _9095;
    wire _2438;
    wire _2442;
    wire f_pkt_wr1;
    wire _9080;
    wire _9082;
    wire _9084;
    wire _322;
    reg f_pkt_wv1;
    wire _3287;
    wire _3289;
    wire _3285;
    wire f_pkt_push1;
    wire _3290;
    wire f_pkt_acc1;
    wire [11:0] _9098;
    wire [11:0] _9100;
    wire [11:0] _323;
    reg [11:0] _2413;
    wire _2419;
    wire _2433;
    wire _2436;
    wire _9125;
    wire _9127;
    wire _9129;
    wire _324;
    reg _2408;
    wire _2409;
    wire _2404;
    wire _9131;
    wire _9133;
    wire _325;
    reg _2393;
    wire _2389;
    wire _2390;
    wire _2394;
    wire _2400;
    wire _2405;
    wire _2410;
    wire f_pkt_tx_req1;
    wire _2443;
    wire _2378;
    wire _2379;
    wire _2380;
    wire f_pkt_g1;
    wire [11:0] _2503;
    wire [11:0] _2509;
    wire [3:0] _9134;
    wire [3:0] _326;
    reg [3:0] _3969;
    reg [7:0] _3986;
    wire [7:0] _9138;
    wire [7:0] _327;
    reg [7:0] _9137;
    wire [7:0] _328;
    wire _8633;
    wire _8634;
    wire [7:0] _8635;
    wire [7:0] _8637;
    wire [7:0] _8638;
    wire [7:0] _9139;
    wire [7:0] _9140;
    wire [7:0] _9141;
    wire [7:0] _9142;
    wire [7:0] _9152;
    wire [7:0] _329;
    reg [7:0] g_byte;
    wire [7:0] _9160;
    wire [7:0] _9158;
    wire [7:0] _9161;
    wire [7:0] _330;
    reg [7:0] _9157;
    wire [7:0] _9237;
    wire [7:0] _9169;
    wire [7:0] _9167;
    wire [7:0] _9170;
    wire [7:0] _9171;
    wire [7:0] _331;
    reg [7:0] _9166;
    wire _7422;
    wire [7:0] _7424;
    wire _7420;
    wire [7:0] _7421;
    wire [7:0] _7425;
    wire [1:0] _7415;
    wire [7:0] _7417;
    wire [1:0] _7413;
    wire [7:0] _7414;
    wire [7:0] _7418;
    wire [2:0] _7408;
    wire [7:0] _7410;
    wire [2:0] _7406;
    wire [7:0] _7407;
    wire [7:0] _7411;
    wire [3:0] _7401;
    wire [7:0] _7403;
    wire [3:0] _7399;
    wire [7:0] _7400;
    wire [7:0] _7404;
    wire [4:0] _7394;
    wire [7:0] _7396;
    wire [4:0] _7392;
    wire [7:0] _7393;
    wire [7:0] _7397;
    wire [5:0] _7387;
    wire [7:0] _7389;
    wire [5:0] _7385;
    wire [7:0] _7386;
    wire [7:0] _7390;
    wire [6:0] _7380;
    wire [7:0] _7382;
    wire [6:0] _7378;
    wire [7:0] _7379;
    wire [7:0] _7383;
    reg _9186;
    wire _9175;
    wire _9177;
    wire _9173;
    wire _9179;
    wire _9180;
    wire _332;
    reg x_o15;
    wire _9187;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _7376;
    wire [2:0] _7374;
    wire [2:0] _7375;
    reg [7:0] _7426;
    wire [7:0] _7427;
    reg [7:0] f_eng_d;
    wire _9168;
    wire _9227;
    wire _9162;
    wire _9163;
    wire _9225;
    reg [3:0] _9214;
    wire [3:0] _9203;
    wire [4:0] _9198;
    wire [4:0] _9197;
    reg [4:0] _9200;
    wire [4:0] _9195;
    wire [4:0] _9201;
    wire _9202;
    wire [3:0] _9205;
    wire _9191;
    wire [3:0] _9193;
    wire _9189;
    wire [3:0] _9206;
    wire _9188;
    wire [3:0] _9207;
    wire [3:0] _9208;
    wire [3:0] _334;
    reg [3:0] x_o14;
    wire [3:0] _9215;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _6205;
    wire _6206;
    wire _6201;
    wire _6200;
    wire f_partial;
    wire _6203;
    wire _6207;
    wire _6198;
    wire _6196;
    wire _6197;
    wire _6199;
    wire _6208;
    wire _6209;
    reg f_eng_push;
    wire _6218;
    wire _6215;
    wire _6216;
    wire _6214;
    wire _6217;
    wire _6219;
    wire _9228;
    wire _1101;
    wire _1102;
    wire _1103;
    wire _1104;
    reg _9222;
    wire _7746;
    reg _9218;
    wire _336;
    wire _9219;
    wire _9223;
    wire _337;
    wire _9230;
    wire _338;
    reg f_eng_wait;
    wire [7:0] _9236;
    wire _9159;
    wire _9234;
    wire _6151;
    wire _6150;
    wire _6152;
    wire _6153;
    wire _6154;
    wire _6146;
    wire _6145;
    wire _6147;
    wire _6148;
    wire _6149;
    wire _6155;
    wire _6142;
    wire _6143;
    wire _3279;
    wire [2:0] _3273;
    wire _3268;
    wire g_tx_bit_0;
    wire _3269;
    wire _3270;
    wire _3271;
    wire [2:0] _3274;
    wire _3276;
    wire _3277;
    wire _3239;
    wire _3238;
    wire _3240;
    wire _3278;
    wire _3280;
    reg _3283;
    wire _3225;
    wire _3226;
    wire _3215;
    wire g_rx_push;
    wire _3227;
    reg g_push_r;
    wire _3284;
    wire _6144;
    wire _6156;
    wire _9153;
    wire _9154;
    wire _9232;
    wire _9235;
    wire _339;
    reg _6141;
    wire _6159;
    wire _6158;
    wire _6160;
    wire [7:0] _9238;
    wire [7:0] _9239;
    wire [7:0] _340;
    wire [7:0] _341;
    wire [8:0] _7441;
    wire [7:0] _9240;
    wire [7:0] _342;
    reg [7:0] _7439;
    wire _9241;
    wire _8624;
    wire _8625;
    wire _9242;
    wire _343;
    reg _7436;
    wire [8:0] _7440;
    wire [8:0] _7442;
    reg [8:0] _7456;
    wire [3:0] _9247;
    wire _9244;
    wire _6378;
    wire _6379;
    wire _6380;
    wire _6381;
    wire _6371;
    wire _6372;
    wire _6373;
    wire _6374;
    wire _6382;
    wire _1093;
    wire _1094;
    wire _1095;
    wire _1096;
    wire _6319;
    wire _6300;
    wire [1:0] _6295;
    wire [1:0] f_a_tx_op;
    wire _6298;
    wire _6301;
    wire _6302;
    wire _6320;
    wire _6321;
    wire _9243;
    wire _344;
    wire _9245;
    wire [3:0] _9248;
    wire [3:0] _345;
    reg [3:0] _7433;
    reg [8:0] _7547;
    wire [7:0] _7548;
    wire _8867;
    wire _8868;
    wire [7:0] _8869;
    wire [7:0] _8871;
    wire [6:0] _9255;
    wire [7:0] _9256;
    wire [6:0] _9253;
    wire [7:0] _9254;
    wire [7:0] _9257;
    wire [7:0] _9258;
    wire [7:0] _9259;
    wire [7:0] _9260;
    wire [7:0] _9261;
    wire [7:0] _9249;
    wire [7:0] _9250;
    wire [7:0] _9251;
    wire [7:0] _9252;
    wire [7:0] _9262;
    wire [7:0] _346;
    reg [7:0] g_byte_0;
    wire [7:0] _8872;
    wire _8873;
    wire [7:0] _8881;
    wire _8866;
    wire [7:0] _8882;
    wire _8883;
    reg _8891;
    wire _7841;
    wire _9273;
    wire _9274;
    wire [4:0] _9269;
    wire _9271;
    wire _9266;
    wire _9268;
    wire _9272;
    wire _9275;
    wire [7:0] _9276;
    wire [7:0] _9277;
    wire [7:0] _347;
    reg [7:0] _9265;
    wire _9288;
    wire _9289;
    wire [4:0] _9284;
    wire _9286;
    wire _9281;
    wire _9283;
    wire _9287;
    wire _9290;
    wire [7:0] _9291;
    wire [7:0] _9292;
    wire [7:0] _348;
    reg [7:0] _9280;
    wire _9303;
    wire _9304;
    wire [4:0] _9299;
    wire _9301;
    wire _9296;
    wire _9298;
    wire _9302;
    wire _9305;
    wire [7:0] _9306;
    wire [7:0] _9307;
    wire [7:0] _349;
    reg [7:0] _9295;
    wire _9318;
    wire _9319;
    wire [4:0] _9314;
    wire _9316;
    wire _9311;
    wire _9313;
    wire _9317;
    wire _9320;
    wire [7:0] _9321;
    wire [7:0] _9322;
    wire [7:0] _350;
    reg [7:0] _9310;
    wire [31:0] _9430;
    wire [30:0] _9423;
    wire [31:0] _9425;
    wire _9416;
    wire _9417;
    wire [31:0] _9419;
    wire [30:0] _9413;
    wire [31:0] _9415;
    wire [31:0] _9420;
    wire [5:0] _9405;
    wire _9410;
    wire _9411;
    wire [9:0] _9400;
    wire _9402;
    wire _9403;
    wire _9399;
    wire _9404;
    wire _9412;
    wire [31:0] _9421;
    wire [31:0] _9422;
    wire [31:0] _9426;
    wire [31:0] _9427;
    wire [31:0] _9428;
    wire _9333;
    wire _9334;
    wire [4:0] _9329;
    wire _9331;
    wire _9326;
    wire _9328;
    wire _9332;
    wire _9335;
    wire [7:0] _9336;
    wire [7:0] _9337;
    wire [7:0] _351;
    reg [7:0] _9325;
    wire _9348;
    wire _9349;
    wire [4:0] _9344;
    wire _9346;
    wire _9341;
    wire _9343;
    wire _9347;
    wire _9350;
    wire [7:0] _9351;
    wire [7:0] _9352;
    wire [7:0] _352;
    reg [7:0] _9340;
    wire _9363;
    wire _9364;
    wire [4:0] _9359;
    wire _9361;
    wire _9356;
    wire _9358;
    wire _9362;
    wire _9365;
    wire [7:0] _9366;
    wire [7:0] _9367;
    wire [7:0] _353;
    reg [7:0] _9355;
    wire _9378;
    wire _9379;
    wire [4:0] _9374;
    wire _9376;
    wire _9371;
    wire _9373;
    wire _9377;
    wire _9380;
    wire [7:0] _9381;
    wire [7:0] _9382;
    wire [7:0] _354;
    reg [7:0] _9370;
    wire [31:0] _9392;
    wire _9389;
    wire _9390;
    wire [31:0] _9393;
    wire [30:0] _9386;
    wire [31:0] _9388;
    wire [31:0] _9394;
    wire [30:0] _9383;
    wire [31:0] _9385;
    wire [31:0] _9395;
    wire [31:0] _9396;
    wire [31:0] _9397;
    wire [31:0] _9398;
    wire [31:0] _9429;
    wire [31:0] _9431;
    wire [31:0] _9433;
    wire [31:0] _355;
    reg [31:0] g_crc_0;
    wire _7840;
    wire _7842;
    wire _8892;
    wire _8893;
    reg _9446;
    wire _9447;
    wire _9448;
    wire _3152;
    wire _3151;
    wire _3150;
    wire _3149;
    wire _3148;
    wire _3147;
    wire _3146;
    wire _3145;
    wire [2:0] _3144;
    reg f_samp1;
    wire _3141;
    wire _3142;
    reg _3138;
    wire _3139;
    wire _3131;
    wire _3130;
    wire _3129;
    wire _3128;
    wire _3127;
    wire _3126;
    wire _3125;
    wire _3124;
    wire [2:0] _3123;
    reg _3132;
    reg _3135;
    wire _3140;
    wire _3122;
    wire _3143;
    wire _3154;
    wire _3253;
    wire _3250;
    wire _3249;
    wire _3251;
    wire _3254;
    wire _3255;
    wire _3248;
    wire _3256;
    wire _3257;
    wire _9440;
    wire _9437;
    wire _9434;
    wire _9435;
    wire _9438;
    wire _9439;
    wire _9441;
    wire _9449;
    wire _9451;
    wire _9453;
    wire _9455;
    wire _9457;
    wire _356;
    reg f_lane1_out;
    wire _4904;
    wire _4905;
    wire _4900;
    wire _4901;
    wire _4897;
    wire _4895;
    wire _4893;
    wire _4894;
    wire _4896;
    wire _4898;
    wire _4902;
    wire _4903;
    wire _4906;
    wire _4907;
    wire _4908;
    wire _4925;
    wire _9460;
    wire _357;
    reg g_ck_slot;
    wire _4929;
    wire _4927;
    wire _4926;
    wire _4928;
    wire _4930;
    wire _4932;
    wire _4936;
    wire _4937;
    wire f_strobe1;
    wire _4992;
    wire _4985;
    wire _9461;
    wire _4961;
    wire _4962;
    wire _4979;
    wire _9463;
    wire _358;
    reg g_ck_slot_0;
    wire _4983;
    wire _4981;
    wire _4980;
    wire _4982;
    wire _4984;
    wire _4986;
    wire _4990;
    wire _4991;
    wire f_strobe0;
    wire _9464;
    wire _359;
    wire [6:0] _9518;
    wire [7:0] _9519;
    wire _9512;
    wire _9507;
    wire _9508;
    wire _9509;
    wire _9510;
    wire _9513;
    wire _9514;
    wire _9515;
    wire _9503;
    wire _9498;
    wire _9499;
    wire _9500;
    wire _9501;
    wire _9504;
    wire _9505;
    wire _9506;
    wire _9516;
    wire _9489;
    wire _9490;
    wire _9491;
    wire _9492;
    wire _9493;
    wire _9494;
    wire _9495;
    wire _9486;
    wire _9481;
    wire _9482;
    wire _9483;
    wire _9484;
    wire _9487;
    wire _9488;
    wire _9496;
    wire _9473;
    wire _9474;
    wire _9475;
    wire _9476;
    wire _9477;
    wire _9478;
    wire _9479;
    wire _9470;
    wire _9465;
    wire _9466;
    wire _9467;
    wire _9468;
    wire _9471;
    wire _9472;
    wire _9480;
    wire _9497;
    wire _9517;
    wire _360;
    wire [7:0] _9521;
    wire [7:0] _361;
    reg [7:0] f_strobes;
    wire _2780;
    wire [2:0] _2776;
    reg f_samp0;
    wire _2773;
    wire _2774;
    reg _2770;
    wire _2771;
    wire _2763;
    wire _2762;
    wire _2761;
    wire _2760;
    wire _2759;
    wire _2758;
    wire _2757;
    wire _2756;
    wire [2:0] _2755;
    reg _2764;
    reg _2767;
    wire _2772;
    wire _2754;
    wire _2775;
    wire _2789;
    wire _2888;
    wire _2885;
    wire _2884;
    wire _2886;
    wire _2889;
    wire _2890;
    wire _2883;
    wire _2891;
    wire _2892;
    wire _2881;
    wire _9949;
    wire _9568;
    wire _2367;
    wire _2368;
    wire [12:0] _2357;
    wire _9529;
    wire _9530;
    wire [4:0] _9525;
    wire _9527;
    wire _9522;
    wire _9524;
    wire _9528;
    wire _9531;
    wire [7:0] _9532;
    wire [7:0] _9533;
    wire [7:0] _362;
    reg [7:0] _2354;
    wire _9541;
    wire _9542;
    wire [4:0] _9537;
    wire _9539;
    wire _9534;
    wire _9536;
    wire _9540;
    wire _9543;
    wire [7:0] _9544;
    wire [7:0] _9545;
    wire [7:0] _363;
    reg [7:0] _2350;
    wire [3:0] _2351;
    wire [11:0] _2355;
    wire [12:0] _2356;
    wire [12:0] f_pkt_addr0;
    wire _2359;
    wire _2360;
    wire _9553;
    wire _9554;
    wire [4:0] _9549;
    wire _9551;
    wire _9546;
    wire _9548;
    wire _9552;
    wire _9555;
    wire [7:0] _9556;
    wire [7:0] _9557;
    wire [7:0] _364;
    reg [7:0] _2345;
    wire [3:0] _2342;
    wire [11:0] _2346;
    wire [11:0] _9563;
    wire [11:0] _9560;
    wire _9558;
    wire [11:0] _9561;
    wire [11:0] _9564;
    wire [11:0] _9566;
    wire [11:0] _365;
    reg [11:0] _2341;
    wire _2347;
    wire _2361;
    wire _2369;
    wire f_pkt_wr0;
    wire _2922;
    wire _2924;
    wire _2920;
    wire f_pkt_push0;
    wire _2925;
    wire f_pkt_acc0;
    wire _9570;
    wire _9572;
    wire _366;
    reg f_pkt_wv0;
    wire _2371;
    wire _2375;
    wire _2376;
    wire f_pkt_g0;
    wire _9573;
    wire _9575;
    wire _9577;
    wire _367;
    reg _2336;
    wire _9942;
    wire _368;
    wire _6338;
    wire _6332;
    wire _6331;
    wire _6333;
    wire _6334;
    wire _6335;
    wire _6336;
    wire _6337;
    wire _6329;
    wire _6330;
    wire _6339;
    wire _6369;
    wire [2:0] _9585;
    wire [2:0] _9586;
    wire [2:0] _9587;
    wire [2:0] _9588;
    wire [2:0] _9589;
    wire [2:0] _9579;
    wire [2:0] _9580;
    wire [2:0] _9581;
    wire [2:0] _9582;
    wire [2:0] _9583;
    wire [2:0] _9590;
    wire [2:0] _9592;
    wire [2:0] _369;
    reg [2:0] g_bitpos;
    wire _6326;
    wire [7:0] _9612;
    wire [7:0] _9613;
    wire [7:0] _370;
    reg [7:0] g_lim;
    wire [15:0] _2829;
    wire _9621;
    wire _9622;
    wire [4:0] _9618;
    wire [4:0] _9617;
    wire _9619;
    wire _9614;
    wire _9616;
    wire _9620;
    wire _9623;
    wire [7:0] _9624;
    wire [7:0] _9625;
    wire [7:0] _371;
    reg [7:0] _2823;
    wire _9633;
    wire _9634;
    wire [4:0] _9630;
    wire [4:0] _9629;
    wire _9631;
    wire _9626;
    wire _9628;
    wire _9632;
    wire _9635;
    wire [7:0] _9636;
    wire [7:0] _9637;
    wire [7:0] _372;
    reg [7:0] _2820;
    wire [15:0] _2824;
    wire [3:0] _9604;
    wire _9645;
    wire _9646;
    wire [4:0] _9642;
    wire [4:0] _9641;
    wire _9643;
    wire _9638;
    wire _9640;
    wire _9644;
    wire _9647;
    wire [7:0] _9648;
    wire [7:0] _9649;
    wire [7:0] _373;
    reg [7:0] _9602;
    wire [3:0] _9603;
    wire _9605;
    wire [3:0] _9606;
    wire [7:0] _9608;
    wire [5:0] _2841;
    wire [7:0] _9598;
    wire [7:0] _9609;
    wire [15:0] _9610;
    wire _9611;
    wire _9683;
    wire _9657;
    wire _9658;
    wire [4:0] _9654;
    wire [4:0] _9653;
    wire _9655;
    wire _9650;
    wire _9652;
    wire _9656;
    wire _9659;
    wire [7:0] _9660;
    wire [7:0] _9661;
    wire [7:0] _374;
    reg [7:0] _8837;
    wire [5:0] _8838;
    wire [5:0] _9669;
    wire _9670;
    wire [9:0] _9665;
    wire _9667;
    wire _9663;
    wire _9662;
    wire _9664;
    wire _9668;
    wire _9671;
    wire _9673;
    wire _9674;
    wire _9675;
    wire _9676;
    wire _9677;
    wire _9679;
    wire _9681;
    wire _375;
    reg g_len_cap;
    wire _9684;
    wire _9686;
    wire _376;
    reg g_len_known;
    wire [15:0] _2830;
    wire [15:0] _9931;
    wire [15:0] _9932;
    wire [15:0] _9933;
    wire [15:0] _9934;
    wire [15:0] _9925;
    wire [15:0] _9926;
    wire [15:0] _9927;
    wire _9697;
    wire _9698;
    wire [4:0] _9694;
    wire [4:0] _9693;
    wire _9695;
    wire _9690;
    wire _9692;
    wire _9696;
    wire _9699;
    wire [7:0] _9700;
    wire [7:0] _9701;
    wire [7:0] _377;
    reg [7:0] _9689;
    wire [5:0] _9920;
    wire [5:0] _9915;
    wire _7932;
    wire _2859;
    wire _9899;
    wire _9709;
    wire _9710;
    wire [4:0] _9706;
    wire [4:0] _9705;
    wire _9707;
    wire _9702;
    wire _9704;
    wire _9708;
    wire _9711;
    wire [7:0] _9712;
    wire [7:0] _9713;
    wire [7:0] _378;
    reg [7:0] _7911;
    wire _9721;
    wire _9722;
    wire [4:0] _9718;
    wire [4:0] _9717;
    wire _9719;
    wire _9714;
    wire _9716;
    wire _9720;
    wire _9723;
    wire [7:0] _9724;
    wire [7:0] _9725;
    wire [7:0] _379;
    reg [7:0] _7908;
    wire [15:0] _7912;
    wire _9733;
    wire _9734;
    wire [4:0] _9729;
    wire _9731;
    wire _9726;
    wire _9728;
    wire _9732;
    wire _9735;
    wire [7:0] _9736;
    wire [7:0] _9737;
    wire [7:0] _380;
    reg [7:0] _7903;
    wire _9745;
    wire _9746;
    wire [4:0] _9742;
    wire [4:0] _9741;
    wire _9743;
    wire _9738;
    wire _9740;
    wire _9744;
    wire _9747;
    wire [7:0] _9748;
    wire [7:0] _9749;
    wire [7:0] _381;
    reg [7:0] _7900;
    wire [15:0] _7904;
    wire _9751;
    wire _9752;
    wire _9753;
    wire _9755;
    wire _382;
    reg g_prev;
    wire _6434;
    wire _9757;
    wire _9758;
    wire _383;
    reg _6430;
    wire _6426;
    wire _2702;
    wire [17:0] _2697;
    wire [18:0] _2693;
    wire [18:0] _2691;
    reg [18:0] _2694;
    wire _2695;
    wire _2696;
    wire [18:0] _2698;
    wire [17:0] _2689;
    wire _2687;
    wire _2688;
    wire [18:0] _2690;
    wire _2699;
    wire [17:0] _2684;
    wire _2679;
    wire _2678;
    wire _2680;
    wire [16:0] _2674;
    wire _2667;
    wire [1:0] _2668;
    wire [3:0] _2669;
    wire [7:0] _2670;
    wire [15:0] _2671;
    wire [16:0] _2672;
    wire [16:0] _2665;
    wire [16:0] _2673;
    wire _2658;
    wire _9842;
    wire _9839;
    wire _9840;
    wire _9841;
    wire _2725;
    wire _2726;
    wire [15:0] _2664;
    wire [15:0] _9824;
    wire [15:0] _9825;
    wire [15:0] _9826;
    wire [15:0] _9828;
    wire [15:0] _9829;
    wire [15:0] _9831;
    wire _9807;
    wire [16:0] _9799;
    reg [16:0] _9802;
    wire [16:0] _9794;
    wire [16:0] _9793;
    wire [16:0] _9795;
    reg [16:0] _9798;
    wire _9769;
    wire _9770;
    wire [4:0] _9765;
    wire _9767;
    wire _9762;
    wire _9764;
    wire _9768;
    wire _9771;
    wire [7:0] _9772;
    wire [7:0] _9773;
    wire [7:0] _384;
    reg [7:0] _9761;
    wire [8:0] _9811;
    wire [7:0] _9813;
    wire [7:0] _9814;
    wire [7:0] _9815;
    wire [7:0] _9817;
    wire [7:0] _385;
    reg [7:0] _9782;
    wire [8:0] _9810;
    wire [8:0] _9812;
    wire _9818;
    wire _9819;
    wire _9820;
    wire _9822;
    wire _386;
    reg g_extra;
    wire [16:0] _9803;
    wire [16:0] _9789;
    wire _9804;
    wire _2728;
    wire _2729;
    wire _9787;
    wire _2722;
    wire _2721;
    wire _2723;
    wire _9786;
    wire _9788;
    wire _9805;
    wire _2612;
    wire _2613;
    wire _2614;
    wire _9808;
    wire _9784;
    wire _9783;
    wire _9785;
    wire _9809;
    wire [15:0] _9833;
    wire _9778;
    wire _9775;
    wire _9774;
    wire _9776;
    wire _9777;
    wire _9779;
    wire [15:0] _9834;
    wire [15:0] _9836;
    wire [15:0] _387;
    reg [15:0] g_ph;
    wire _2724;
    wire _2652;
    wire _2651;
    wire _2650;
    wire _2649;
    wire _2648;
    wire _2647;
    wire _2646;
    wire _2645;
    reg _2653;
    reg _2656;
    wire _2657;
    wire _2676;
    wire _2677;
    wire _2727;
    wire [17:0] _2718;
    wire _2716;
    wire _2717;
    wire [18:0] _2719;
    wire [17:0] _2714;
    wire [14:0] _2705;
    wire [15:0] _2706;
    reg [15:0] _2709;
    wire [18:0] _2711;
    wire _2712;
    wire _2713;
    wire [18:0] _2715;
    wire _2720;
    wire _9837;
    wire _9838;
    wire _9843;
    wire _9844;
    wire _9846;
    wire _388;
    reg g_hoff;
    wire _2659;
    wire [16:0] _2675;
    wire [18:0] _2681;
    wire _2682;
    wire _2683;
    wire [18:0] _2685;
    wire [17:0] _2637;
    wire [18:0] _2630;
    wire _9854;
    wire _9855;
    wire [4:0] _9850;
    wire _9852;
    wire _9847;
    wire _9849;
    wire _9853;
    wire _9856;
    wire [7:0] _9857;
    wire [7:0] _9858;
    wire [7:0] _389;
    reg [7:0] _2624;
    wire _9866;
    wire _9867;
    wire [4:0] _9862;
    wire _9864;
    wire _9859;
    wire _9861;
    wire _9865;
    wire _9868;
    wire [7:0] _9869;
    wire [7:0] _9870;
    wire [7:0] _390;
    reg [7:0] _2621;
    wire [15:0] _2625;
    wire [14:0] _2626;
    wire [18:0] _2628;
    wire [18:0] _2631;
    reg [18:0] _2634;
    wire _2635;
    wire _2636;
    wire [18:0] _2638;
    wire _2686;
    wire _2700;
    wire _1159;
    wire _2616;
    wire _2615;
    wire _2617;
    wire _2701;
    wire _2703;
    wire _9756;
    wire _9872;
    wire _9874;
    wire _9876;
    wire _391;
    reg _6424;
    wire _6420;
    wire _6421;
    wire _6425;
    wire _6427;
    wire _6431;
    wire _6419;
    wire _6435;
    wire [15:0] _9877;
    wire [15:0] _9878;
    wire [15:0] _9879;
    wire [15:0] _9881;
    wire [15:0] _392;
    reg [15:0] g_sr;
    wire [14:0] _7896;
    wire [15:0] _7897;
    wire [15:0] _7905;
    wire [15:0] _7913;
    wire _7915;
    wire _9889;
    wire _9890;
    wire [4:0] _9886;
    wire [4:0] _9885;
    wire _9887;
    wire _9882;
    wire _9884;
    wire _9888;
    wire _9891;
    wire [7:0] _9892;
    wire [7:0] _9893;
    wire [7:0] _393;
    reg [7:0] _2840;
    wire _7890;
    wire _7891;
    wire _7892;
    wire _7916;
    wire _9895;
    wire _9896;
    wire _9897;
    wire _9898;
    wire _9900;
    wire _394;
    reg g_hunt;
    wire _7930;
    wire _7929;
    wire _7931;
    wire _7933;
    wire _7934;
    wire [5:0] _9916;
    wire _2805;
    wire [5:0] _9917;
    wire [5:0] _9918;
    wire [5:0] _9909;
    wire [5:0] _9910;
    wire [5:0] _9911;
    wire [5:0] _9912;
    wire [5:0] _9913;
    wire [5:0] _9919;
    wire [5:0] _9921;
    wire [5:0] _9923;
    wire [5:0] _395;
    reg [5:0] g_left;
    wire _2899;
    wire _2900;
    wire _2894;
    wire _2901;
    wire [15:0] _9928;
    wire [15:0] _9929;
    wire [15:0] _9935;
    wire [15:0] _9937;
    wire [15:0] _396;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _6323;
    wire _6324;
    wire _6327;
    wire _6368;
    wire _6370;
    wire _9938;
    wire _9939;
    wire _9940;
    wire _9944;
    wire _8617;
    wire _8612;
    wire _8613;
    wire _8614;
    wire _8615;
    wire _8618;
    wire _9946;
    wire _8603;
    wire _8604;
    wire _8605;
    wire _8606;
    wire _8607;
    wire _8608;
    wire _8609;
    wire _8600;
    wire _8595;
    wire _8596;
    wire _8597;
    wire _8598;
    wire _8601;
    wire _8602;
    wire _8610;
    wire _8593;
    wire _8588;
    wire _8589;
    wire _8590;
    wire _8591;
    wire _8594;
    wire _8611;
    wire _9948;
    wire _397;
    reg _2331;
    wire _9950;
    wire _398;
    wire _2876;
    wire _2877;
    wire _2324;
    wire _2878;
    wire _2879;
    wire _2880;
    wire _2882;
    wire _2893;
    wire [2:0] _9968;
    wire [2:0] _9986;
    wire [2:0] _9988;
    wire [2:0] _399;
    reg [2:0] g_run;
    wire _2803;
    wire _9996;
    wire _9997;
    wire [4:0] _9993;
    wire [4:0] _9992;
    wire _9994;
    wire _9989;
    wire _9991;
    wire _9995;
    wire _9998;
    wire [7:0] _9999;
    wire [7:0] _10000;
    wire [7:0] _400;
    reg [7:0] _2794;
    wire [1:0] _2795;
    wire _2797;
    wire _2798;
    wire _2804;
    wire _6444;
    wire _10013;
    wire _10002;
    wire _10014;
    wire _10016;
    wire _401;
    reg g_slip;
    wire _2604;
    wire _2600;
    reg _2597;
    wire _2590;
    wire _2589;
    wire _2588;
    wire _2587;
    wire _2586;
    wire _2585;
    wire _2584;
    wire [7:0] _2580;
    wire [7:0] _2581;
    wire _2575;
    wire _2576;
    wire [7:0] _2577;
    wire [7:0] _2578;
    wire [7:0] _2579;
    wire [7:0] _2582;
    wire _2583;
    wire _10024;
    wire _10025;
    wire [4:0] _10020;
    wire _10022;
    wire _10017;
    wire _10019;
    wire _10023;
    wire _10026;
    wire [7:0] _10027;
    wire [7:0] _10028;
    wire [7:0] _402;
    reg [7:0] _2573;
    wire [2:0] _2574;
    reg _2591;
    reg _2594;
    wire _2598;
    wire _2599;
    wire _2601;
    wire _2605;
    wire _2606;
    wire _2610;
    wire _2611;
    wire _2753;
    wire _10036;
    wire _10037;
    wire [4:0] _10033;
    wire [4:0] _10032;
    wire _10034;
    wire _10029;
    wire _10031;
    wire _10035;
    wire _10038;
    wire [7:0] _10039;
    wire [7:0] _10040;
    wire [7:0] _403;
    reg [7:0] _2567;
    wire _2568;
    wire _2569;
    wire _2570;
    wire _2790;
    wire [1:0] _2602;
    wire _4954;
    wire _4955;
    wire _2564;
    wire _4951;
    wire _4949;
    wire _10048;
    wire _10049;
    wire [4:0] _10045;
    wire [4:0] _10044;
    wire _10046;
    wire _10041;
    wire _10043;
    wire _10047;
    wire _10050;
    wire [7:0] _10051;
    wire [7:0] _10052;
    wire [7:0] _404;
    reg [7:0] _2315;
    wire _2316;
    wire _4947;
    wire _4948;
    wire _4950;
    wire _4952;
    wire _4956;
    wire _4957;
    wire _4960;
    wire [1:0] _10062;
    wire [1:0] _10116;
    wire _2871;
    wire _2866;
    wire _2867;
    wire _2868;
    wire _2869;
    wire _2872;
    wire [1:0] _10118;
    wire _9906;
    wire _9901;
    wire _9902;
    wire _9903;
    wire _9904;
    wire _9907;
    wire [1:0] _10125;
    wire _2857;
    wire _2852;
    wire _2853;
    wire _2854;
    wire _2855;
    wire _2858;
    wire [1:0] _10132;
    wire _4971;
    wire _4972;
    wire _4973;
    wire _4974;
    wire _4975;
    wire _4976;
    wire _4977;
    wire _4968;
    wire _4963;
    wire _4964;
    wire _4965;
    wire _4966;
    wire _4969;
    wire _4970;
    wire _4978;
    wire [1:0] _10134;
    wire [1:0] _405;
    reg [1:0] g_mode;
    wire _2326;
    wire _2563;
    wire _2791;
    wire _2806;
    wire _2811;
    wire _2832;
    wire _2845;
    wire g_rx_push_0;
    wire _2862;
    reg g_push_r_0;
    wire _2919;
    wire _6096;
    wire _6109;
    wire _8159;
    wire _6097;
    wire _8160;
    wire _406;
    wire _7447;
    wire _7449;
    wire _10135;
    wire [4:0] _10141;
    reg [4:0] _10144;
    wire [4:0] _407;
    wire f_tx_empty;
    wire _6355;
    wire _6347;
    wire _6348;
    wire _6357;
    wire _6376;
    wire [2:0] _10152;
    wire [5:0] _3202;
    wire _3207;
    wire _3208;
    wire [9:0] _3198;
    wire _3200;
    wire _3201;
    wire _3209;
    wire _3210;
    wire [2:0] _10153;
    wire [2:0] _10154;
    wire [2:0] _10155;
    wire [2:0] _10156;
    wire [2:0] _10146;
    wire [2:0] _10147;
    wire [2:0] _10148;
    wire [2:0] _10149;
    wire [2:0] _10150;
    wire [2:0] _10157;
    wire [2:0] _10159;
    wire [2:0] _408;
    reg [2:0] g_bitpos_0;
    wire _6344;
    wire [7:0] _10179;
    wire [7:0] _10180;
    wire [7:0] _409;
    reg [7:0] g_lim_0;
    wire [15:0] _3194;
    wire _10188;
    wire _10189;
    wire [4:0] _10184;
    wire _10186;
    wire _10181;
    wire _10183;
    wire _10187;
    wire _10190;
    wire [7:0] _10191;
    wire [7:0] _10192;
    wire [7:0] _410;
    reg [7:0] _3188;
    wire _10200;
    wire _10201;
    wire [4:0] _10196;
    wire _10198;
    wire _10193;
    wire _10195;
    wire _10199;
    wire _10202;
    wire [7:0] _10203;
    wire [7:0] _10204;
    wire [7:0] _411;
    reg [7:0] _3185;
    wire [15:0] _3189;
    wire [3:0] _10171;
    wire _10212;
    wire _10213;
    wire [4:0] _10208;
    wire _10210;
    wire _10205;
    wire _10207;
    wire _10211;
    wire _10214;
    wire [7:0] _10215;
    wire [7:0] _10216;
    wire [7:0] _412;
    reg [7:0] _10169;
    wire [3:0] _10170;
    wire _10172;
    wire [3:0] _10173;
    wire [7:0] _10175;
    wire [5:0] _3206;
    wire [7:0] _10165;
    wire [7:0] _10176;
    wire [15:0] _10177;
    wire _10178;
    wire _10250;
    wire _10224;
    wire _10225;
    wire [4:0] _10220;
    wire _10222;
    wire _10217;
    wire _10219;
    wire _10223;
    wire _10226;
    wire [7:0] _10227;
    wire [7:0] _10228;
    wire [7:0] _413;
    reg [7:0] _9408;
    wire [5:0] _9409;
    wire [5:0] _10236;
    wire _10237;
    wire [9:0] _10232;
    wire _10234;
    wire _10230;
    wire _10229;
    wire _10231;
    wire _10235;
    wire _10238;
    wire _10240;
    wire _10241;
    wire _10242;
    wire _10243;
    wire _10244;
    wire _10246;
    wire _10248;
    wire _414;
    reg g_len_cap_0;
    wire _10251;
    wire _10253;
    wire _415;
    reg g_len_known_0;
    wire [15:0] _3195;
    wire [15:0] _10498;
    wire _3175;
    wire _3171;
    wire _3176;
    wire _3197;
    wire [15:0] _10499;
    wire [15:0] _10500;
    wire [15:0] _10501;
    wire [15:0] _10492;
    wire [15:0] _10493;
    wire [15:0] _10494;
    wire _10264;
    wire _10265;
    wire [4:0] _10260;
    wire _10262;
    wire _10257;
    wire _10259;
    wire _10263;
    wire _10266;
    wire [7:0] _10267;
    wire [7:0] _10268;
    wire [7:0] _416;
    reg [7:0] _10256;
    wire [5:0] _10487;
    wire [5:0] _10482;
    wire _7834;
    wire _3224;
    wire _10466;
    wire _10276;
    wire _10277;
    wire [4:0] _10272;
    wire _10274;
    wire _10269;
    wire _10271;
    wire _10275;
    wire _10278;
    wire [7:0] _10279;
    wire [7:0] _10280;
    wire [7:0] _417;
    reg [7:0] _7797;
    wire _10288;
    wire _10289;
    wire [4:0] _10284;
    wire _10286;
    wire _10281;
    wire _10283;
    wire _10287;
    wire _10290;
    wire [7:0] _10291;
    wire [7:0] _10292;
    wire [7:0] _418;
    reg [7:0] _7794;
    wire [15:0] _7798;
    wire _10300;
    wire _10301;
    wire [4:0] _10296;
    wire _10298;
    wire _10293;
    wire _10295;
    wire _10299;
    wire _10302;
    wire [7:0] _10303;
    wire [7:0] _10304;
    wire [7:0] _419;
    reg [7:0] _7789;
    wire _10312;
    wire _10313;
    wire [4:0] _10308;
    wire _10310;
    wire _10305;
    wire _10307;
    wire _10311;
    wire _10314;
    wire [7:0] _10315;
    wire [7:0] _10316;
    wire [7:0] _420;
    reg [7:0] _7786;
    wire [15:0] _7790;
    wire _10318;
    wire _10319;
    wire _10320;
    wire _10322;
    wire _421;
    reg g_prev_0;
    wire _6475;
    wire _10324;
    wire _10325;
    wire _422;
    reg _6471;
    wire _6467;
    wire _3070;
    wire [17:0] _3065;
    wire [18:0] _3059;
    reg [18:0] _3062;
    wire _3063;
    wire _3064;
    wire [18:0] _3066;
    wire [17:0] _3057;
    wire _3055;
    wire _3056;
    wire [18:0] _3058;
    wire _3067;
    wire [17:0] _3052;
    wire _3047;
    wire _3046;
    wire _3048;
    wire [16:0] _3042;
    wire _3035;
    wire [1:0] _3036;
    wire [3:0] _3037;
    wire [7:0] _3038;
    wire [15:0] _3039;
    wire [16:0] _3040;
    wire [16:0] _3033;
    wire [16:0] _3041;
    wire _3026;
    wire _10409;
    wire _10406;
    wire _10407;
    wire _10408;
    wire _3093;
    wire _3094;
    wire [15:0] _3032;
    wire [15:0] _10391;
    wire [15:0] _10392;
    wire [15:0] _10393;
    wire [15:0] _10395;
    wire [15:0] _10396;
    wire [15:0] _10398;
    wire _10374;
    wire [16:0] _10366;
    reg [16:0] _10369;
    wire [16:0] _10360;
    wire [16:0] _10362;
    reg [16:0] _10365;
    wire _10336;
    wire _10337;
    wire [4:0] _10332;
    wire _10334;
    wire _10329;
    wire _10331;
    wire _10335;
    wire _10338;
    wire [7:0] _10339;
    wire [7:0] _10340;
    wire [7:0] _423;
    reg [7:0] _10328;
    wire [8:0] _10378;
    wire [7:0] _10380;
    wire [7:0] _10381;
    wire [7:0] _10382;
    wire [7:0] _10384;
    wire [7:0] _424;
    reg [7:0] _10349;
    wire [8:0] _10377;
    wire [8:0] _10379;
    wire _10385;
    wire _10386;
    wire _10387;
    wire _10389;
    wire _425;
    reg g_extra_0;
    wire [16:0] _10370;
    wire [16:0] _10356;
    wire _10371;
    wire _3096;
    wire _3097;
    wire _10354;
    wire _3090;
    wire _3089;
    wire _3091;
    wire _10353;
    wire _10355;
    wire _10372;
    wire _2983;
    wire _2984;
    wire _2985;
    wire _10375;
    wire _10351;
    wire _10350;
    wire _10352;
    wire _10376;
    wire [15:0] _10400;
    wire _10345;
    wire _10342;
    wire _10341;
    wire _10343;
    wire _10344;
    wire _10346;
    wire [15:0] _10401;
    wire [15:0] _10403;
    wire [15:0] _426;
    reg [15:0] g_ph_0;
    wire _3092;
    wire _3020;
    wire _3019;
    wire _3018;
    wire _3017;
    wire _3016;
    wire _3015;
    wire _3014;
    wire [7:0] _428;
    reg [7:0] _2644;
    wire _3013;
    reg _3021;
    reg _3024;
    wire _3025;
    wire _3044;
    wire _3045;
    wire _3095;
    wire [17:0] _3086;
    wire _3084;
    wire _3085;
    wire [18:0] _3087;
    wire [17:0] _3082;
    wire [14:0] _3073;
    wire [15:0] _3074;
    reg [15:0] _3077;
    wire [18:0] _3079;
    wire _3080;
    wire _3081;
    wire [18:0] _3083;
    wire _3088;
    wire _10404;
    wire _10405;
    wire _10410;
    wire _10411;
    wire _10413;
    wire _429;
    reg g_hoff_0;
    wire _3027;
    wire [16:0] _3043;
    wire [18:0] _3049;
    wire _3050;
    wire _3051;
    wire [18:0] _3053;
    wire [17:0] _3008;
    wire [18:0] _3001;
    wire _10421;
    wire _10422;
    wire [4:0] _10417;
    wire _10419;
    wire _10414;
    wire _10416;
    wire _10420;
    wire _10423;
    wire [7:0] _10424;
    wire [7:0] _10425;
    wire [7:0] _430;
    reg [7:0] _2995;
    wire _10433;
    wire _10434;
    wire [4:0] _10429;
    wire _10431;
    wire _10426;
    wire _10428;
    wire _10432;
    wire _10435;
    wire [7:0] _10436;
    wire [7:0] _10437;
    wire [7:0] _431;
    reg [7:0] _2992;
    wire [15:0] _2996;
    wire [14:0] _2997;
    wire [18:0] _2999;
    wire [18:0] _3002;
    reg [18:0] _3005;
    wire _3006;
    wire _3007;
    wire [18:0] _3009;
    wire _3054;
    wire _3068;
    wire _1193;
    wire _2987;
    wire _2986;
    wire _2988;
    wire _3069;
    wire _3071;
    wire _10323;
    wire _10439;
    wire _10441;
    wire _10443;
    wire _432;
    reg _6465;
    wire _6461;
    wire _6462;
    wire _6466;
    wire _6468;
    wire _6472;
    wire _6460;
    wire _6476;
    wire [15:0] _10444;
    wire [15:0] _10445;
    wire [15:0] _10446;
    wire [15:0] _10448;
    wire [15:0] _433;
    reg [15:0] g_sr_0;
    wire [14:0] _7782;
    wire [15:0] _7783;
    wire [15:0] _7791;
    wire [15:0] _7799;
    wire _7801;
    wire _10456;
    wire _10457;
    wire [4:0] _10452;
    wire _10454;
    wire _10449;
    wire _10451;
    wire _10455;
    wire _10458;
    wire [7:0] _10459;
    wire [7:0] _10460;
    wire [7:0] _434;
    reg [7:0] _3205;
    wire _7776;
    wire _7777;
    wire _7778;
    wire _7802;
    wire _10462;
    wire _10463;
    wire _10464;
    wire _10465;
    wire _10467;
    wire _435;
    reg g_hunt_0;
    wire _7832;
    wire _7831;
    wire _7833;
    wire _7835;
    wire _7836;
    wire [5:0] _10483;
    wire _3170;
    wire [5:0] _10484;
    wire [5:0] _10485;
    wire [5:0] _10476;
    wire [5:0] _10477;
    wire [5:0] _10478;
    wire [5:0] _10479;
    wire [5:0] _10480;
    wire [5:0] _10486;
    wire [5:0] _10488;
    wire [5:0] _10490;
    wire [5:0] _436;
    reg [5:0] g_left_0;
    wire _3264;
    wire _3265;
    wire _3259;
    wire _3266;
    wire [15:0] _10495;
    wire [15:0] _10496;
    wire [15:0] _10502;
    wire [15:0] _10504;
    wire [15:0] _437;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _6341;
    wire _6342;
    wire _6345;
    wire _6375;
    wire _6377;
    wire _10505;
    wire _10506;
    wire _10507;
    wire _10511;
    wire _9090;
    wire _9085;
    wire _9086;
    wire _9087;
    wire _9088;
    wire _9091;
    wire _10513;
    wire _9116;
    wire _9117;
    wire _9118;
    wire _9119;
    wire _9120;
    wire _9121;
    wire _9122;
    wire _9113;
    wire _9108;
    wire _9109;
    wire _9110;
    wire _9111;
    wire _9114;
    wire _9115;
    wire _9123;
    wire _9106;
    wire _9101;
    wire _9102;
    wire _9103;
    wire _9104;
    wire _9107;
    wire _9124;
    wire _10515;
    wire _438;
    reg _2403;
    wire _10517;
    wire _439;
    wire _3241;
    wire _10525;
    wire _10526;
    wire [4:0] _10522;
    wire [4:0] _10521;
    wire _10523;
    wire _10518;
    wire _10520;
    wire _10524;
    wire _10527;
    wire [7:0] _10528;
    wire [7:0] _10529;
    wire [7:0] _440;
    reg [7:0] _2383;
    wire _2384;
    wire _3242;
    wire _3243;
    wire _3244;
    wire _3245;
    wire _3247;
    wire _3258;
    wire [2:0] _10547;
    wire [2:0] _10565;
    wire [2:0] _10567;
    wire [2:0] _441;
    reg [2:0] g_run_0;
    wire _3168;
    wire _10575;
    wire _10576;
    wire [4:0] _10571;
    wire _10573;
    wire _10568;
    wire _10570;
    wire _10574;
    wire _10577;
    wire [7:0] _10578;
    wire [7:0] _10579;
    wire [7:0] _442;
    reg [7:0] _3159;
    wire [1:0] _3160;
    wire _3162;
    wire _3163;
    wire _3169;
    wire _6485;
    wire _10592;
    wire _10581;
    wire _10593;
    wire _10595;
    wire _443;
    reg g_slip_0;
    wire [1:0] _2973;
    wire _2975;
    wire _2971;
    reg _2968;
    wire _2961;
    wire _2960;
    wire _2959;
    wire _2958;
    wire _2957;
    wire _2956;
    wire _2955;
    wire [4:0] _445;
    reg [4:0] _652;
    wire [7:0] _2951;
    wire [7:0] _2952;
    wire _2946;
    wire _2947;
    wire [7:0] _2948;
    wire [7:0] _2949;
    wire [7:0] _2950;
    wire [7:0] _2953;
    wire _2954;
    wire _10603;
    wire _10604;
    wire [4:0] _10599;
    wire _10601;
    wire _10596;
    wire _10598;
    wire _10602;
    wire _10605;
    wire [7:0] _10606;
    wire [7:0] _10607;
    wire [7:0] _446;
    reg [7:0] _2944;
    wire [2:0] _2945;
    reg _2962;
    reg _2965;
    wire _2969;
    wire _2970;
    wire _2972;
    wire _2976;
    wire _2977;
    wire _2981;
    wire _2982;
    wire _3121;
    wire _10615;
    wire _10616;
    wire [4:0] _10611;
    wire _10613;
    wire _10608;
    wire _10610;
    wire _10614;
    wire _10617;
    wire [7:0] _10618;
    wire [7:0] _10619;
    wire [7:0] _447;
    reg [7:0] _2938;
    wire _2939;
    wire _2940;
    wire _2935;
    wire _2941;
    wire _3155;
    wire _10627;
    wire _10628;
    wire [4:0] _10623;
    wire _10625;
    wire _10620;
    wire _10622;
    wire _10626;
    wire _10629;
    wire [7:0] _10630;
    wire [7:0] _10631;
    wire [7:0] _448;
    reg [7:0] _2387;
    wire _2388;
    wire _2398;
    wire _2934;
    wire _3156;
    wire [1:0] _10699;
    wire _3236;
    wire _3231;
    wire _3232;
    wire _3233;
    wire _3234;
    wire _3237;
    wire [1:0] _10701;
    wire _10473;
    wire _10468;
    wire _10469;
    wire _10470;
    wire _10471;
    wire _10474;
    wire [1:0] _10708;
    wire _3222;
    wire _3217;
    wire _3218;
    wire _3219;
    wire _3220;
    wire _3223;
    wire [1:0] _10715;
    wire _4917;
    wire _4918;
    wire _4919;
    wire _4920;
    wire _4921;
    wire _4241;
    wire _4922;
    wire _4923;
    wire [2:0] _4855;
    wire [2:0] _4854;
    wire [2:0] _4853;
    wire [2:0] _4852;
    reg [2:0] f_w_tx_pin;
    wire _10632;
    wire _10633;
    wire [2:0] _10635;
    wire [2:0] f_lane_cmd;
    wire _4914;
    wire _4909;
    wire _4910;
    wire _4911;
    wire _4912;
    wire _4915;
    wire _4916;
    wire _4924;
    wire [1:0] _10717;
    wire [1:0] _450;
    reg [1:0] g_mode_0;
    wire _2396;
    wire _2399;
    wire [1:0] _10718;
    wire [1:0] _451;
    wire _10726;
    wire _10727;
    wire [4:0] _10722;
    wire _10724;
    wire _10719;
    wire _10721;
    wire _10725;
    wire _10728;
    wire [7:0] _10729;
    wire _6620;
    wire _6621;
    wire [7:0] _10730;
    wire [7:0] _452;
    reg [7:0] _2311;
    wire _2312;
    wire _2318;
    wire _2322;
    wire _2328;
    wire _2333;
    wire _2338;
    wire f_pkt_tx_req0;
    wire _3326;
    wire _3327;
    wire _2300;
    wire _2301;
    reg [5:0] _10796;
    wire [5:0] _10792;
    wire [5:0] _1350;
    wire [5:0] _2088;
    wire [5:0] _1338;
    wire [5:0] _1809;
    wire [5:0] _1383;
    reg [5:0] _7288;
    wire _7289;
    wire _7290;
    wire [5:0] _10789;
    reg [5:0] _10738;
    wire [5:0] _10731;
    wire [5:0] _10732;
    wire [5:0] _453;
    reg [5:0] x_o47;
    wire [5:0] _10739;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _10786;
    wire [5:0] _10787;
    wire [5:0] _10788;
    wire [5:0] _10790;
    wire [5:0] _10779;
    wire [5:0] _10778;
    wire _6809;
    wire _6807;
    reg _10750;
    wire _10741;
    wire _10740;
    wire _10742;
    wire _10744;
    wire _455;
    reg x_o55;
    wire _10751;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _6806;
    wire _6803;
    wire _6764;
    wire _6762;
    wire _6765;
    wire _6801;
    wire _6802;
    wire _6804;
    reg _10762;
    wire _10753;
    wire _10752;
    wire _10754;
    wire _10756;
    wire _457;
    reg x_o54;
    wire _10763;
    wire f_cmp_c;
    wire x_v54;
    wire _6798;
    wire _6795;
    wire _6796;
    wire _6799;
    wire _6800;
    wire f_cmp_c1;
    wire _6794;
    wire _6792;
    reg _10774;
    wire _10765;
    wire _10764;
    wire _10766;
    wire _10768;
    wire _459;
    reg x_o53;
    wire _10775;
    wire f_cmp_z;
    wire x_v53;
    wire _6724;
    wire f_cmp_z1;
    wire [15:0] _6714;
    wire [2:0] _6715;
    reg _6810;
    wire [5:0] _10780;
    wire [5:0] _10781;
    wire [5:0] _10782;
    wire [5:0] _10783;
    wire _10777;
    wire [5:0] _10784;
    wire _10776;
    wire [5:0] _10791;
    wire [5:0] _10793;
    wire [5:0] _461;
    reg [5:0] x_o2;
    wire [5:0] _10797;
    wire [5:0] x_v2;
    wire [5:0] _1596;
    wire _2297;
    wire _2298;
    wire _2299;
    wire f_late_leaves;
    wire _2303;
    wire _2295;
    wire _2296;
    wire _2304;
    wire _2291;
    wire _2292;
    wire _2293;
    wire f_fetch_rd;
    wire _2306;
    wire _2307;
    wire _2308;
    wire _3328;
    wire _3331;
    wire _3397;
    wire f_tb_rd;
    wire _3310;
    wire _3302;
    wire _3303;
    wire _3311;
    wire f_tb_store;
    wire _6316;
    wire [1:0] _6293;
    wire [1:0] _6292;
    wire [1:0] _6291;
    wire [1:0] _6290;
    reg [1:0] _6294;
    wire _6314;
    wire _6317;
    wire [1:0] _6309;
    wire _6311;
    wire _6312;
    wire f_tb_load;
    wire [1:0] _7055;
    wire _7057;
    wire f_tb_addr;
    wire [1:0] _7051;
    wire _7053;
    wire _4848;
    wire _4847;
    wire _4846;
    wire _4845;
    reg _4849;
    wire _6307;
    wire _6305;
    wire _6303;
    wire _6306;
    wire _6308;
    wire f_tb_home;
    wire _7059;
    wire _7060;
    wire _7061;
    wire _8576;
    wire _10815;
    wire [3:0] _10804;
    wire [1:0] _10803;
    wire [5:0] _10805;
    wire _10801;
    wire _10799;
    wire _10800;
    wire _10802;
    wire [5:0] _10806;
    wire [5:0] _463;
    reg [5:0] _2465;
    wire _3296;
    wire [2:0] _7072;
    wire _7074;
    wire _7069;
    wire _7070;
    wire _7071;
    wire _7075;
    wire _7076;
    wire f_cmp_ptr;
    wire _10817;
    wire _9005;
    wire _9006;
    wire _10819;
    wire [5:0] _10812;
    wire _10810;
    wire _10808;
    wire _10809;
    wire _10811;
    wire [5:0] _10813;
    wire [5:0] _464;
    reg [5:0] _1092;
    wire _3313;
    wire _3314;
    wire _3315;
    wire _3316;
    wire _6906;
    wire _10821;
    wire _465;
    reg f_tb_infl;
    wire [7:0] _10822;
    wire [7:0] _466;
    reg [7:0] f_tb_q;
    wire [7:0] _6738;
    reg [7:0] _10916;
    wire [3:0] _10906;
    wire [3:0] _10905;
    wire [7:0] _10907;
    wire [1:0] _10903;
    wire [5:0] _10902;
    wire [7:0] _10904;
    wire _10900;
    wire [6:0] _10899;
    wire [7:0] _10901;
    reg [7:0] _10908;
    wire [3:0] _10896;
    wire [3:0] _10895;
    wire [7:0] _10897;
    wire [5:0] _10893;
    wire [1:0] _10892;
    wire [7:0] _10894;
    wire [6:0] _10890;
    reg [7:0] _8080;
    wire [3:0] _8060;
    wire [7:0] _8061;
    wire [5:0] _8056;
    wire [7:0] _8057;
    wire [6:0] _8052;
    wire [7:0] _8053;
    wire _8046;
    wire [1:0] _8047;
    wire [3:0] _8048;
    wire [7:0] _8049;
    wire [7:0] _8050;
    wire _8045;
    wire [7:0] _8054;
    wire _8044;
    wire [7:0] _8058;
    wire _8043;
    wire [7:0] _8062;
    wire [7:0] _8081;
    wire _10889;
    wire [7:0] _10891;
    wire [1:0] _8073;
    wire [4:0] _10832;
    wire [3:0] _10828;
    wire _10830;
    wire _10825;
    wire _10826;
    wire _10823;
    wire _10824;
    wire _10827;
    wire _10831;
    wire [4:0] _10833;
    wire [4:0] _467;
    reg [4:0] _8069;
    wire [2:0] _8070;
    wire [2:0] _8042;
    wire _8071;
    wire [1:0] _8074;
    wire [4:0] _8040;
    wire [4:0] _8039;
    wire [4:0] _8038;
    wire [4:0] _8037;
    wire [4:0] _8036;
    wire [4:0] _8035;
    wire [4:0] _8034;
    wire [4:0] _10844;
    wire [2:0] _10841;
    wire _10843;
    wire [4:0] _10845;
    wire [4:0] _10846;
    wire [4:0] _468;
    reg [4:0] _8031;
    wire [4:0] _10850;
    wire [2:0] _10847;
    wire _10849;
    wire [4:0] _10851;
    wire [4:0] _10852;
    wire [4:0] _469;
    reg [4:0] _8028;
    wire [4:0] _10856;
    wire [2:0] _10853;
    wire _10855;
    wire [4:0] _10857;
    wire [4:0] _10858;
    wire [4:0] _470;
    reg [4:0] _8025;
    wire [4:0] _10862;
    wire [2:0] _10859;
    wire _10861;
    wire [4:0] _10863;
    wire [4:0] _10864;
    wire [4:0] _471;
    reg [4:0] _8022;
    wire [4:0] _10868;
    wire [2:0] _10865;
    wire _10867;
    wire [4:0] _10869;
    wire [4:0] _10870;
    wire [4:0] _472;
    reg [4:0] _8019;
    wire [4:0] _10874;
    wire [2:0] _10871;
    wire _10873;
    wire [4:0] _10875;
    wire [4:0] _10876;
    wire [4:0] _473;
    reg [4:0] _8016;
    wire [4:0] _10880;
    wire [2:0] _10877;
    wire _10879;
    wire [4:0] _10881;
    wire [4:0] _10882;
    wire [4:0] _474;
    reg [4:0] _8013;
    wire [4:0] _10886;
    wire [2:0] _10883;
    wire _10885;
    wire [4:0] _10887;
    wire _10838;
    wire _10839;
    wire _10836;
    wire _10834;
    wire _10835;
    wire _10837;
    wire _10840;
    wire [4:0] _10888;
    wire [4:0] _475;
    reg [4:0] _8010;
    wire [39:0] _8032;
    wire [4:0] _8033;
    wire [2:0] _3300;
    wire [2:0] _3299;
    wire [2:0] _3298;
    wire [2:0] _3297;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _8041;
    wire [1:0] _8063;
    wire _8065;
    wire _8066;
    wire [1:0] _8075;
    reg [7:0] _10898;
    wire [99:0] _1349;
    wire [1:0] _3307;
    wire [99:0] _1337;
    wire [1:0] _3306;
    wire [1:0] _3305;
    wire [1:0] _3304;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _10909;
    wire [7:0] _10910;
    wire [7:0] _476;
    reg [7:0] x_o12;
    wire [7:0] _10917;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _10937;
    wire [2:0] _10923;
    wire _10925;
    wire _10920;
    wire _10921;
    wire _10922;
    wire _10926;
    wire [7:0] _10927;
    wire [7:0] _10928;
    wire _10918;
    wire [7:0] _10929;
    wire [7:0] _10931;
    wire [7:0] _478;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _10938;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _10958;
    wire [2:0] _10944;
    wire _10946;
    wire _10941;
    wire _10942;
    wire _10943;
    wire _10947;
    wire [7:0] _10948;
    wire [7:0] _10949;
    wire _10939;
    wire [7:0] _10950;
    wire [7:0] _10952;
    wire [7:0] _480;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _10959;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _10979;
    wire [2:0] _10965;
    wire _10967;
    wire _10962;
    wire _10963;
    wire _10964;
    wire _10968;
    wire [7:0] _10969;
    wire [7:0] _10970;
    wire _10960;
    wire [7:0] _10971;
    wire [7:0] _10973;
    wire [7:0] _482;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _10980;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _11000;
    wire [2:0] _10986;
    wire _10988;
    wire _10983;
    wire _10984;
    wire _10985;
    wire _10989;
    wire [7:0] _10990;
    wire [7:0] _10991;
    wire _10981;
    wire [7:0] _10992;
    wire [7:0] _10994;
    wire [7:0] _484;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _11001;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _6726;
    reg [7:0] f_cmp_a;
    wire [8:0] _6747;
    wire [8:0] _6771;
    wire [8:0] _6783;
    wire [7:0] _6784;
    reg [7:0] f_cmp_res;
    wire [2:0] _11029;
    wire [2:0] _11030;
    wire [1:0] _11022;
    wire [2:0] _11023;
    wire [2:0] _11010;
    wire _11005;
    wire [15:0] _11002;
    wire _11003;
    wire _11004;
    wire _11006;
    wire [2:0] _11011;
    wire [2:0] _486;
    reg [2:0] _11009;
    wire [2:0] _11024;
    wire [1:0] _11020;
    wire [2:0] _11021;
    wire [2:0] _11025;
    wire [2:0] _11026;
    wire [2:0] _11027;
    wire [2:0] _11028;
    wire [2:0] _11031;
    wire [2:0] _11016;
    wire _11018;
    wire [2:0] _6725;
    wire _11013;
    wire _11014;
    wire _11015;
    wire _11019;
    wire [2:0] _11032;
    wire [2:0] _11034;
    wire [2:0] _487;
    reg [2:0] f_wires;
    wire [7:0] _656;
    wire [7:0] _657;
    wire _11038;
    wire [15:0] _11035;
    wire _11036;
    wire _11037;
    wire _11039;
    wire [7:0] _11040;
    wire [7:0] _488;
    reg [7:0] _643;
    wire _11044;
    wire _11042;
    wire _11043;
    wire _11045;
    wire [7:0] _11046;
    wire [7:0] _489;
    reg [7:0] _640;
    wire [7:0] f_alt;
    wire [7:0] _645;
    wire [7:0] _491;
    reg [7:0] _578;
    reg [7:0] f_pins_c;
    wire [7:0] _646;
    wire [7:0] f_pins_s;
    wire [7:0] _1391;
    wire [7:0] _1393;
    wire _1395;
    wire [99:0] _1328;
    wire [5:0] _1329;
    wire _1331;
    wire f_valid1;
    wire _1396;
    wire _1404;
    wire _1526;
    wire _1536;
    wire _1581;
    wire _1582;
    wire _1586;
    wire _1587;
    wire f_fire1;
    wire [1:0] _1820;
    wire [1:0] f_winner;
    reg [2:0] _8235;
    wire [2:0] f_a_rst;
    wire _11047;
    wire _4245;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _11048;
    wire [15:0] _11064;
    wire [15:0] _11066;
    wire [15:0] _492;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _11073;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _3656;
    wire [15:0] _3655;
    wire _3657;
    wire [1:0] _3650;
    wire _3652;
    wire _3653;
    wire _3648;
    wire _718;
    wire _715;
    wire _716;
    wire f_late;
    wire _3646;
    wire _3647;
    wire _3649;
    wire _3654;
    wire _3658;
    wire _3660;
    wire _3927;
    wire f_viol_now;
    wire [2:0] _11089;
    wire [2:0] _11092;
    wire _9002;
    wire [23:0] _6722;
    wire [23:0] _6721;
    wire [23:0] _6720;
    wire [23:0] _6719;
    wire [23:0] _6718;
    wire [23:0] _6717;
    wire [23:0] _6716;
    reg [23:0] f_cmp_op;
    wire _9000;
    wire _9003;
    wire [2:0] _11080;
    wire [2:0] _11078;
    wire _6922;
    wire f_cmp_run;
    wire [2:0] _11081;
    wire _11076;
    wire [2:0] _11082;
    wire _11075;
    wire [2:0] _11093;
    wire _11074;
    wire [2:0] _11101;
    wire [2:0] _11103;
    wire [2:0] _494;
    reg [2:0] x_o1;
    wire [2:0] _11110;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _11116;
    wire f_in_compute;
    wire _11114;
    wire _11117;
    wire [127:0] _11118;
    wire _11113;
    wire [127:0] _11119;
    wire _11112;
    wire [127:0] _11122;
    wire _11111;
    wire [127:0] _11124;
    wire [127:0] _496;
    reg [127:0] x_o3;
    wire [127:0] _11128;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _629;
    wire [5:0] _630;
    wire _632;
    wire f_valid0;
    wire _665;
    wire _706;
    wire _1076;
    wire _1255;
    wire _1314;
    wire _1315;
    wire _1321;
    wire _1374;
    wire f_fire0;
    wire _1932;
    wire _1933;
    wire _2095;
    wire _11129;
    wire f_in_eval;
    wire _11130;
    wire _11131;
    wire _11138;
    wire _498;
    reg _4239;
    wire _4240;
    wire _4242;
    reg _4234;
    wire _4235;
    wire _11141;
    wire _11140;
    wire _11142;
    wire _11143;
    wire _499;
    reg _4231;
    wire _4236;
    wire f_stop_me;
    wire [1:0] _11482;
    wire _4223;
    reg _4226;
    wire _4227;
    wire _4217;
    reg _4220;
    wire _11145;
    wire [7:0] _11146;
    wire [7:0] _11147;
    wire [7:0] _500;
    reg [7:0] _2099;
    wire _2100;
    wire [7:0] _11157;
    wire [7:0] _11158;
    wire [3:0] _11153;
    wire _11155;
    wire _11150;
    wire _11151;
    wire _11148;
    wire _11149;
    wire _11152;
    wire _11156;
    wire [7:0] _11159;
    wire [7:0] _501;
    reg [7:0] _608;
    wire _4213;
    wire _4214;
    wire _4215;
    wire [7:0] _4205;
    wire [7:0] _4204;
    wire [7:0] _4206;
    wire _4207;
    wire _4208;
    wire _11160;
    wire [6:0] _11168;
    wire [6:0] _502;
    reg [6:0] _2112;
    wire _4201;
    wire _4202;
    wire [5:0] _11172;
    wire [15:0] _11169;
    wire _11170;
    wire _11171;
    wire [5:0] _11173;
    wire [5:0] _503;
    reg [5:0] _4197;
    wire [6:0] _4198;
    wire _4199;
    wire [6:0] _2118;
    wire _11178;
    wire _11176;
    wire _11179;
    wire [6:0] _11181;
    wire _11174;
    wire [6:0] _11182;
    wire [6:0] _504;
    reg [6:0] _2120;
    wire [5:0] _11186;
    wire [15:0] _11183;
    wire _11184;
    wire _11185;
    wire [5:0] _11187;
    wire [5:0] _505;
    reg [5:0] _4192;
    wire [6:0] _4193;
    wire _4194;
    wire _4200;
    wire _4203;
    wire _4209;
    wire _4189;
    wire _4210;
    wire [7:0] _4185;
    wire _4186;
    wire _4187;
    wire [5:0] _11190;
    wire _11189;
    wire [5:0] _11191;
    wire [5:0] _11192;
    wire [5:0] _506;
    reg [5:0] _4181;
    wire [6:0] _4182;
    wire _4183;
    wire _11197;
    wire [6:0] _11165;
    wire _11164;
    wire [6:0] _11167;
    wire _11195;
    wire _11198;
    wire [6:0] _11200;
    wire _11193;
    wire [6:0] _11201;
    wire [6:0] _507;
    reg [6:0] _2117;
    wire [5:0] _11203;
    wire _11202;
    wire [5:0] _11204;
    wire [5:0] _11205;
    wire [5:0] _508;
    reg [5:0] _4176;
    wire gnd;
    wire [6:0] _4177;
    wire _4178;
    wire _4184;
    wire _4188;
    wire _4211;
    wire [7:0] _11212;
    wire [7:0] _11213;
    wire [7:0] _509;
    reg [7:0] _11208;
    wire [7:0] _11220;
    wire [7:0] _11221;
    wire [7:0] _510;
    reg [7:0] _11216;
    wire [7:0] _11228;
    wire [7:0] _11229;
    wire [7:0] _511;
    reg [7:0] _11224;
    wire [7:0] _11236;
    wire [7:0] _11237;
    wire [7:0] _512;
    reg [7:0] _11232;
    wire [31:0] _11442;
    wire [31:0] _11440;
    wire [31:0] _11352;
    wire [30:0] _11350;
    wire [31:0] _11351;
    wire [31:0] _11353;
    wire [30:0] _11347;
    wire [31:0] _11348;
    wire [30:0] _11340;
    wire [31:0] _11341;
    wire [31:0] _11343;
    wire [30:0] _11337;
    wire [31:0] _11338;
    wire [30:0] _11330;
    wire [31:0] _11331;
    wire [31:0] _11333;
    wire [30:0] _11327;
    wire [31:0] _11328;
    wire [30:0] _11320;
    wire [31:0] _11321;
    wire [31:0] _11323;
    wire [30:0] _11317;
    wire [31:0] _11318;
    wire [30:0] _11310;
    wire [31:0] _11311;
    wire [31:0] _11313;
    wire [30:0] _11307;
    wire [31:0] _11308;
    wire [30:0] _11300;
    wire [31:0] _11301;
    wire [31:0] _11303;
    wire [30:0] _11297;
    wire [31:0] _11298;
    wire [30:0] _11290;
    wire [31:0] _11291;
    wire [31:0] _11293;
    wire [30:0] _11287;
    wire [31:0] _11288;
    wire [30:0] _11280;
    wire [31:0] _11281;
    wire [31:0] _11283;
    wire [30:0] _11277;
    wire [31:0] _11278;
    wire [7:0] _11271;
    wire [7:0] _11270;
    wire [7:0] _11269;
    wire [7:0] _11268;
    wire [7:0] _11267;
    wire [7:0] _11266;
    wire [7:0] _11265;
    wire [7:0] _11264;
    wire [7:0] _11263;
    wire [7:0] _11262;
    wire [7:0] _11261;
    wire [7:0] _11260;
    wire [7:0] _11259;
    wire [7:0] _11258;
    wire [7:0] _11257;
    wire [127:0] _514;
    wire [7:0] _11256;
    wire [3:0] _11253;
    wire [3:0] _11255;
    reg [7:0] _11272;
    wire [31:0] _11273;
    wire _11250;
    wire _11251;
    wire [31:0] _11355;
    wire [31:0] _11248;
    wire [31:0] _11356;
    wire [31:0] _515;
    reg [31:0] _11246;
    wire [31:0] _11274;
    wire _11275;
    wire [31:0] _11284;
    wire _11285;
    wire [31:0] _11294;
    wire _11295;
    wire [31:0] _11304;
    wire _11305;
    wire [31:0] _11314;
    wire _11315;
    wire [31:0] _11324;
    wire _11325;
    wire [31:0] _11334;
    wire _11335;
    wire [31:0] _11344;
    wire _11345;
    wire [31:0] _11354;
    wire [31:0] _11441;
    wire f_sw_match;
    wire _11444;
    wire _11446;
    wire _2288;
    wire _2287;
    wire f_store_we;
    wire _11434;
    wire _11435;
    wire _11437;
    wire _11439;
    wire [7:0] _2362;
    wire _11378;
    wire [7:0] _11369;
    wire [7:0] _11370;
    wire [7:0] _11371;
    wire [7:0] _11372;
    wire [7:0] _11373;
    wire [7:0] _516;
    reg [7:0] _11163;
    wire _11376;
    wire _11379;
    wire [7:0] _11381;
    wire _11374;
    wire [7:0] _11382;
    wire [7:0] _517;
    reg [7:0] _2364;
    wire [12:0] _2366;
    wire [12:0] _11385;
    wire [12:0] _11386;
    wire [12:0] _11384;
    wire [12:0] _11387;
    wire [12:0] _518;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _11430;
    wire [15:0] _11357;
    wire _11358;
    wire _11359;
    wire _11390;
    wire _519;
    reg _6531;
    wire [15:0] _11360;
    wire _11361;
    wire _11362;
    wire _11393;
    wire _520;
    reg _6527;
    wire [15:0] _11363;
    wire _11364;
    wire _11365;
    wire _11396;
    wire _521;
    reg _6523;
    wire _8961;
    wire _8962;
    wire _8963;
    wire [3:0] _11366;
    wire _11368;
    wire _11399;
    wire _11400;
    wire _522;
    reg _6519;
    wire _8960;
    wire f_spec_we;
    wire [3:0] _11209;
    wire _11211;
    wire _11403;
    wire [3:0] _11217;
    wire _11219;
    wire _11405;
    wire [3:0] _11225;
    wire _11227;
    wire _11407;
    wire [3:0] _11233;
    wire _11235;
    wire _11409;
    wire _6394;
    wire _6391;
    wire _6392;
    wire _6393;
    wire _6395;
    wire _11410;
    wire _523;
    reg _11424;
    wire _2554;
    wire _2555;
    wire _11413;
    wire _524;
    reg _2286;
    wire _11421;
    wire _11425;
    wire _11426;
    wire _11427;
    wire _11432;
    wire _11242;
    wire _11416;
    wire _11415;
    wire _11417;
    wire _11418;
    wire _525;
    reg _11240;
    wire _11241;
    wire _11243;
    wire _11420;
    wire _11433;
    wire _526;
    reg f_sweeping;
    wire _11447;
    wire _527;
    reg f_image_valid;
    wire _11450;
    wire [3:0] _6256;
    wire _11449;
    wire _11451;
    wire _6252;
    wire _6253;
    wire _6249;
    wire _6250;
    wire _5168;
    wire _6251;
    wire _6254;
    wire _11452;
    wire _528;
    reg _4169;
    wire _4173;
    wire _4212;
    wire _4216;
    wire _4221;
    wire _11453;
    wire _11454;
    wire _529;
    reg _636;
    wire f_slot;
    wire _4166;
    wire _4222;
    wire f_start_ok;
    wire [1:0] _11484;
    wire [1:0] _530;
    reg [1:0] x_o0;
    wire _560;
    wire [1:0] _11488;
    wire [1:0] x_v0;
    wire _556;
    wire _568;
    wire _11489;
    wire _532;
    wire _11493;
    wire _11491;
    wire _5163;
    wire _2165;
    wire _2160;
    wire _2166;
    wire _5164;
    wire _11492;
    wire _11494;
    wire [6:0] _11498;
    wire [6:0] _533;
    reg [6:0] _559;
    wire [2:0] _11574;
    wire [7:0] _11577;
    wire [2:0] _11573;
    reg [7:0] _11592;
    wire [12:0] _11570;
    wire [12:0] _11569;
    wire _11571;
    wire [7:0] _11593;
    wire [15:0] _11567;
    wire _11568;
    wire [7:0] _11596;
    wire _11566;
    wire [7:0] _11601;
    wire _11564;
    wire [7:0] _11602;
    wire [13:0] _11560;
    wire _11562;
    wire [7:0] _11607;
    wire [13:0] _11558;
    wire [13:0] _11557;
    wire _11559;
    wire [7:0] _11613;
    wire [12:0] _11517;
    wire [15:0] _11519;
    wire [15:0] _11516;
    wire [2:0] _11511;
    wire _11513;
    wire _11510;
    wire _11514;
    wire [15:0] _11520;
    wire [7:0] _11506;
    wire [15:0] _11507;
    wire [7:0] _11503;
    wire [15:0] _11504;
    wire _11502;
    wire [15:0] _11505;
    wire _11500;
    wire [15:0] _11508;
    wire [15:0] _11521;
    wire [15:0] _11522;
    wire [15:0] _534;
    reg [15:0] _2266;
    wire [9:0] _5165;
    wire _5167;
    wire [7:0] _11702;
    wire [2:0] _2167;
    reg [7:0] _11726;
    wire _536;
    reg _2179;
    reg _2182;
    wire [6:0] _11523;
    wire [6:0] _11524;
    wire [6:0] _537;
    reg [6:0] _2176;
    wire [7:0] _2183;
    wire _11530;
    wire [7:0] _11531;
    wire [7:0] _11532;
    wire [7:0] _11534;
    wire [7:0] _538;
    reg [7:0] _2163;
    wire _2164;
    wire [1:0] _11539;
    wire _11536;
    wire _11537;
    wire [1:0] _11540;
    wire _2153;
    wire _2154;
    wire [1:0] _11541;
    wire [1:0] _11543;
    wire [1:0] _539;
    reg [1:0] _2157;
    wire _2159;
    wire _11555;
    wire [7:0] _11727;
    wire [6:0] _11552;
    wire [7:0] _11554;
    wire [2:0] _11545;
    wire _2147;
    wire _2143;
    wire _2148;
    wire [2:0] _11546;
    wire [2:0] _11548;
    wire [2:0] _540;
    reg [2:0] _2151;
    wire _6503;
    wire [7:0] _11728;
    reg _2146;
    wire _542;
    reg _2139;
    reg _2142;
    wire _6496;
    wire _6497;
    wire _6498;
    wire [7:0] _11729;
    wire _11527;
    reg _11526;
    wire _11528;
    wire [7:0] _11733;
    wire [7:0] _543;
    reg [7:0] _11551;
    wire _11734;
    wire vdd;
    wire _545;
    wire _547;
    wire _549;
    reg _2133;
    reg _2135;
    wire _2136;
    wire _11735;
    assign _613 = 24'b000000000000000000000000;
    assign _616 = f_tr_first ? _613 : f_tr_gap;
    assign _617 = _611 ? _616 : _614;
    assign _1 = _617;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _614 <= _613;
        else
            _614 <= _1;
    end
    assign _2232 = { _614,
                     _584 };
    assign _2226 = _45[11:0];
    assign _2223 = _2216 < _2213;
    assign _2224 = f_s2_two & _2223;
    assign _2225 = _2224 ? _2213 : _2216;
    assign _2227 = _2225 < _2226;
    assign _2228 = _2227 ? _2226 : _2225;
    assign _2229 = _2209 ? _2225 : _2228;
    assign _2215 = 12'b000000000000;
    assign _1925 = 12'b111111111111;
    assign _1922 = _1920[11:0];
    assign _1919 = 13'b0000000000000;
    assign _1916 = 9'b000000000;
    assign _1917 = { _1916,
                     _1913 };
    assign _1918 = _1909 - _1917;
    assign _1912 = 4'b0000;
    assign _1884 = f_wt_d[3:0];
    assign _1885 = _625 ? _1884 : _1880;
    assign _2 = _1885;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1913 <= _1912;
        else
            _1913 <= _2;
    end
    assign _1914 = { _1916,
                     _1913 };
    assign _1897 = f_wt_d[17:5];
    assign _1895 = 13'b1111111111111;
    assign _1894 = _1892[12:0];
    assign _1886 = 16'b0001111111111111;
    assign _1893 = _1886 < _1892;
    assign _1896 = _1893 ? _1895 : _1894;
    assign _1898 = _625 ? _1897 : _1896;
    assign _3 = _1898;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1909 <= _1919;
        else
            _1909 <= _3;
    end
    assign _1915 = _1909 < _1914;
    assign _1920 = _1915 ? _1919 : _1918;
    assign _1906 = 13'b0111111111111;
    assign _1921 = _1906 < _1920;
    assign _1924 = _1921 ? _1925 : _1922;
    assign _1904 = 1'b0;
    assign _1901 = f_wt_d[4:4];
    assign _1899 = 16'b1111111111111111;
    assign _1900 = _1892 == _1899;
    assign _1902 = _625 ? _1901 : _1900;
    assign _4 = _1902;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1905 <= _1904;
        else
            _1905 <= _4;
    end
    assign _1926 = _1905 ? _1925 : _1924;
    assign _5 = _1926;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2216 <= _2215;
        else
            _2216 <= _5;
    end
    assign _1929 = _1892[11:0];
    assign _1927 = 16'b0000111111111111;
    assign _1928 = _1927 < _1892;
    assign _1931 = _1928 ? _1925 : _1929;
    assign _6 = _1931;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2213 <= _2215;
        else
            _2213 <= _6;
    end
    assign _2217 = _2213 < _2216;
    assign _2218 = f_s2_two & _2217;
    assign _2219 = _2218 ? _2213 : _2216;
    assign _2210 = _45[23:12];
    assign _2220 = _2210 < _2219;
    assign _2221 = _2220 ? _2210 : _2219;
    assign _2208 = 8'b00000000;
    assign _2209 = _2193 == _2208;
    assign _2222 = _2209 ? _2219 : _2221;
    assign _2206 = 8'b11111111;
    assign _2205 = _2203[7:0];
    assign _2200 = 2'b10;
    assign _2199 = 2'b01;
    assign _7 = _2131;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_s2_two <= _1904;
        else
            f_s2_two <= _7;
    end
    assign _2201 = f_s2_two ? _2200 : _2199;
    assign _2195 = 7'b0000000;
    assign _2202 = { _2195,
                     _2201 };
    assign _2193 = _45[31:24];
    assign _2194 = { gnd,
                     _2193 };
    assign _2203 = _2194 + _2202;
    assign _2204 = _2203[8:8];
    assign _2207 = _2204 ? _2206 : _2205;
    assign _2230 = { _2207,
                     _2222,
                     _2229 };
    assign _2172 = 32'b00000000000000000000000000000000;
    assign _2184 = _2173[31:8];
    assign _2185 = { _2183,
                     _2184 };
    assign _2186 = _2170 ? _2185 : _2173;
    assign _8 = _2186;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2173 <= _2172;
        else
            _2173 <= _8;
    end
    assign _2231 = f_s2_v ? _2230 : _2173;
    assign _2233 = f_tw_v ? _2232 : _2231;
    assign _2251 = f_s2_v | f_host_cov_we;
    assign _2252 = _2251 | f_tw_v;
    assign _2256 = ~ f_tw_v;
    assign _2249 = ~ f_sweeping;
    assign _2244 = ~ f_tw_v;
    assign _2242 = ~ f_wt_v;
    assign _2240 = ~ f_s1_v;
    assign _2238 = ~ f_s2_v;
    assign _2237 = _2236 & _568;
    assign _2239 = _2237 & _2238;
    assign _2241 = _2239 & _2240;
    assign _2243 = _2241 & _2242;
    assign _2245 = _2243 & _2244;
    assign f_host_cov_we = _2245 & _2249;
    assign _2254 = ~ f_host_cov_we;
    assign _2253 = ~ f_s2_v;
    assign _2255 = _2253 & _2254;
    assign _2257 = _2255 & _2256;
    assign _12 = _2260;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2282 <= _2208;
        else
            _2282 <= _12;
    end
    assign _13 = f_s1_addr;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_s2_addr <= _2208;
        else
            f_s2_addr <= _13;
    end
    assign _2270 = _2266[9:2];
    assign _2271 = _2269 ? _2270 : _2263;
    assign _2272 = _2170 ? _2271 : _2263;
    assign _14 = _2272;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2263 <= _2208;
        else
            _2263 <= _14;
    end
    assign _2273 = _2266[9:2];
    assign _2274 = _2236 ? _2263 : _2273;
    assign _2275 = f_s1_v ? f_s1_addr : _2274;
    assign _2279 = f_s2_v ? f_s2_addr : _2275;
    assign _2283 = f_tw_v ? _2282 : _2279;
    assign _2551 = _2543 & _2541;
    assign _2550 = _2543 & _2539;
    assign _2549 = _2543 & _2537;
    assign _2548 = _2543 & _2535;
    assign _2547 = _2543 & _2532;
    assign _2546 = _2543 & _2529;
    assign _2545 = _2543 & _2525;
    assign _2543 = ~ _2516;
    assign _2544 = _2543 & _2521;
    assign _2541 = _2534 & _2531;
    assign _2542 = _2516 & _2541;
    assign _2539 = _2534 & _2528;
    assign _2540 = _2516 & _2539;
    assign _2537 = _2534 & _2524;
    assign _2538 = _2516 & _2537;
    assign _2534 = ~ _2517;
    assign _2535 = _2534 & _2520;
    assign _2536 = _2516 & _2535;
    assign _2531 = _2527 & _2523;
    assign _2532 = _2517 & _2531;
    assign _2533 = _2516 & _2532;
    assign _2527 = ~ _2518;
    assign _2528 = _2527 & _2519;
    assign _2529 = _2517 & _2528;
    assign _2530 = _2516 & _2529;
    assign _2523 = ~ _2519;
    assign _2524 = _2518 & _2523;
    assign _2525 = _2517 & _2524;
    assign _2526 = _2516 & _2525;
    assign _2519 = _2515[0:0];
    assign _2518 = _2515[1:1];
    assign _2520 = _2518 & _2519;
    assign _2517 = _2515[2:2];
    assign _2521 = _2517 & _2520;
    assign _2514 = _2513[3:0];
    assign _2510 = _2509[3:0];
    assign _2515 = f_store_we ? _2514 : _2510;
    assign _2516 = _2515[3:3];
    assign _2522 = _2516 & _2521;
    assign _2552 = { _2522,
                     _2526,
                     _2530,
                     _2533,
                     _2536,
                     _2538,
                     _2540,
                     _2542,
                     _2544,
                     _2545,
                     _2546,
                     _2547,
                     _2548,
                     _2549,
                     _2550,
                     _2551 };
    assign _2559 = _2555 ? _2183 : _2558;
    assign _17 = _2559;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2558 <= _2208;
        else
            _2558 <= _17;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2930 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2930;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wd0 <= _2208;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _3295 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _3295;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wd1 <= _2208;
        else
            f_pkt_wd1 <= _21;
    end
    assign _3338 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _22 = _3338;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_w <= _2208;
        else
            f_tb_w <= _22;
    end
    assign _3345 = _3341 ? _2183 : _3344;
    assign _23 = _3345;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3344 <= _2208;
        else
            _3344 <= _23;
    end
    assign _3367 = _3363 ? _3344 : _3366;
    assign _24 = _3367;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3366 <= _2208;
        else
            _3366 <= _24;
    end
    assign _3368 = f_tb_wv ? f_tb_w : _3366;
    assign _3369 = f_pkt_g1 ? f_pkt_wd1 : _3368;
    assign _3370 = f_pkt_g0 ? f_pkt_wd0 : _3369;
    assign _3371 = f_store_we ? _2558 : _3370;
    assign _3372 = { _3371,
                     _3371 };
    assign _3373 = { _3372,
                     _3372 };
    assign _3374 = { _3373,
                     _3373 };
    assign _3375 = { _3374,
                     _3374 };
    assign _3393 = f_store_we | _3392;
    assign _3391 = f_pkt_gh & _3390;
    assign _3377 = f_pkt_g1 & _2442;
    assign _3376 = f_pkt_g0 & _2375;
    assign _3378 = _3376 | _3377;
    assign _3379 = _3378 | f_tb_wr;
    assign _3392 = _3379 | _3391;
    assign _3401 = ~ _3392;
    assign _3395 = f_pkt_g0 | f_pkt_g1;
    assign _3399 = _3395 | f_tb_rd;
    assign _3400 = _3399 | f_pkt_gh;
    assign _3402 = _3400 & _3401;
    assign _3394 = f_fetch_rd | f_sweeping;
    assign _3403 = _3394 | _3402;
    assign _3416 = f_beat[0:0];
    assign _3414 = f_beat[1:1];
    assign _3415 = _3414 ? _2122 : _2114;
    assign _3417 = { _3415,
                     _3416 };
    assign _3412 = f_sw_cnt[11:4];
    assign _3404 = _2266[11:0];
    assign _3405 = _2555 ? _3404 : _2513;
    assign _28 = _3405;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2513 <= _2215;
        else
            _2513 <= _28;
    end
    assign _3407 = _2513[11:4];
    assign _3406 = _2509[11:4];
    assign _3408 = f_store_we ? _3407 : _3406;
    assign _3413 = f_sweeping ? _3412 : _3408;
    assign _3418 = f_fetch_rd ? _3417 : _3413;
    assign _3597 = _3432 & _3596;
    assign _3598 = ~ _3597;
    assign _3599 = f_poe & _3598;
    assign _3600 = ~ _3432;
    assign _3601 = _3596 & _3600;
    assign _3913 = _3892[2:0];
    always @* begin
        case (_3913)
        0:
            _3914 = f_lane0_ck;
        1:
            _3914 = f_lane1_ck;
        default:
            _3914 = _3905;
        endcase
    end
    assign _3911 = f_lane1_out & _3905;
    assign _3910 = ~ f_lane1_out;
    assign _3908 = ~ f_lane0_out;
    assign _3909 = _3908 & _3905;
    assign _3907 = f_lane0_out & _3905;
    assign _3906 = ~ f_lane0_out;
    assign _3903 = _56[3:3];
    assign _3902 = _56[2:2];
    assign _3901 = _56[1:1];
    assign _3900 = _56[0:0];
    always @* begin
        case (_3866)
        0:
            _3904 = _3900;
        1:
            _3904 = _3901;
        2:
            _3904 = _3902;
        default:
            _3904 = _3903;
        endcase
    end
    assign _3898 = _53[3:3];
    assign _3897 = _53[2:2];
    assign _3896 = _53[1:1];
    assign _3895 = _53[0:0];
    always @* begin
        case (_3866)
        0:
            _3899 = _3895;
        1:
            _3899 = _3896;
        2:
            _3899 = _3897;
        default:
            _3899 = _3898;
        endcase
    end
    assign _3905 = _3865 ? _3904 : _3899;
    assign _3894 = _3892[2:0];
    always @* begin
        case (_3894)
        0:
            _3912 = _3905;
        1:
            _3912 = f_lane0_out;
        2:
            _3912 = _3906;
        3:
            _3912 = _3907;
        4:
            _3912 = _3909;
        5:
            _3912 = f_lane1_out;
        6:
            _3912 = _3910;
        default:
            _3912 = _3911;
        endcase
    end
    assign _3890 = _3446[11:9];
    assign _3889 = _3435[3:3];
    assign _3891 = { _3889,
                     _3890 };
    assign _3887 = _3446[8:6];
    assign _3886 = _3435[2:2];
    assign _3888 = { _3886,
                     _3887 };
    assign _3884 = _3446[5:3];
    assign _3883 = _3435[1:1];
    assign _3885 = { _3883,
                     _3884 };
    assign _3881 = _3446[2:0];
    assign _3880 = _3435[0:0];
    assign _3882 = { _3880,
                     _3881 };
    always @* begin
        case (_3866)
        0:
            _3892 = _3882;
        1:
            _3892 = _3885;
        2:
            _3892 = _3888;
        default:
            _3892 = _3891;
        endcase
    end
    assign _3893 = _3892[3:3];
    assign _3915 = _3893 ? _3914 : _3912;
    assign _3875 = _50[3:3];
    assign _3874 = _50[2:2];
    assign _3873 = _50[1:1];
    assign _3872 = _50[0:0];
    always @* begin
        case (_3866)
        0:
            _3876 = _3872;
        1:
            _3876 = _3873;
        2:
            _3876 = _3874;
        default:
            _3876 = _3875;
        endcase
    end
    assign _3877 = _560 & _3876;
    assign _3870 = _47[3:3];
    assign _3869 = _47[2:2];
    assign _3868 = _47[1:1];
    assign _3867 = _47[0:0];
    assign _3866 = _3697[1:0];
    always @* begin
        case (_3866)
        0:
            _3871 = _3867;
        1:
            _3871 = _3868;
        2:
            _3871 = _3869;
        default:
            _3871 = _3870;
        endcase
    end
    assign _3865 = _3697[2:2];
    assign _3878 = _3865 ? _3877 : _3871;
    assign _3879 = ~ _3878;
    assign _3916 = _3879 | _3915;
    assign _3864 = _3697[3:3];
    assign _3917 = _3864 & _3916;
    assign _3859 = _3838[2:0];
    always @* begin
        case (_3859)
        0:
            _3860 = f_lane0_ck;
        1:
            _3860 = f_lane1_ck;
        default:
            _3860 = _3851;
        endcase
    end
    assign _3857 = f_lane1_out & _3851;
    assign _3856 = ~ f_lane1_out;
    assign _3854 = ~ f_lane0_out;
    assign _3855 = _3854 & _3851;
    assign _3853 = f_lane0_out & _3851;
    assign _3852 = ~ f_lane0_out;
    assign _3849 = _56[3:3];
    assign _3848 = _56[2:2];
    assign _3847 = _56[1:1];
    assign _3846 = _56[0:0];
    always @* begin
        case (_3812)
        0:
            _3850 = _3846;
        1:
            _3850 = _3847;
        2:
            _3850 = _3848;
        default:
            _3850 = _3849;
        endcase
    end
    assign _3844 = _53[3:3];
    assign _3843 = _53[2:2];
    assign _3842 = _53[1:1];
    assign _3841 = _53[0:0];
    always @* begin
        case (_3812)
        0:
            _3845 = _3841;
        1:
            _3845 = _3842;
        2:
            _3845 = _3843;
        default:
            _3845 = _3844;
        endcase
    end
    assign _3851 = _3811 ? _3850 : _3845;
    assign _3840 = _3838[2:0];
    always @* begin
        case (_3840)
        0:
            _3858 = _3851;
        1:
            _3858 = f_lane0_out;
        2:
            _3858 = _3852;
        3:
            _3858 = _3853;
        4:
            _3858 = _3855;
        5:
            _3858 = f_lane1_out;
        6:
            _3858 = _3856;
        default:
            _3858 = _3857;
        endcase
    end
    assign _3836 = _3446[11:9];
    assign _3835 = _3435[3:3];
    assign _3837 = { _3835,
                     _3836 };
    assign _3833 = _3446[8:6];
    assign _3832 = _3435[2:2];
    assign _3834 = { _3832,
                     _3833 };
    assign _3830 = _3446[5:3];
    assign _3829 = _3435[1:1];
    assign _3831 = { _3829,
                     _3830 };
    assign _3827 = _3446[2:0];
    assign _3826 = _3435[0:0];
    assign _3828 = { _3826,
                     _3827 };
    always @* begin
        case (_3812)
        0:
            _3838 = _3828;
        1:
            _3838 = _3831;
        2:
            _3838 = _3834;
        default:
            _3838 = _3837;
        endcase
    end
    assign _3839 = _3838[3:3];
    assign _3861 = _3839 ? _3860 : _3858;
    assign _3821 = _50[3:3];
    assign _3820 = _50[2:2];
    assign _3819 = _50[1:1];
    assign _3818 = _50[0:0];
    always @* begin
        case (_3812)
        0:
            _3822 = _3818;
        1:
            _3822 = _3819;
        2:
            _3822 = _3820;
        default:
            _3822 = _3821;
        endcase
    end
    assign _3823 = _560 & _3822;
    assign _3816 = _47[3:3];
    assign _3815 = _47[2:2];
    assign _3814 = _47[1:1];
    assign _3813 = _47[0:0];
    assign _3812 = _3695[1:0];
    always @* begin
        case (_3812)
        0:
            _3817 = _3813;
        1:
            _3817 = _3814;
        2:
            _3817 = _3815;
        default:
            _3817 = _3816;
        endcase
    end
    assign _3811 = _3695[2:2];
    assign _3824 = _3811 ? _3823 : _3817;
    assign _3825 = ~ _3824;
    assign _3862 = _3825 | _3861;
    assign _3810 = _3695[3:3];
    assign _3863 = _3810 & _3862;
    assign _3805 = _3784[2:0];
    always @* begin
        case (_3805)
        0:
            _3806 = f_lane0_ck;
        1:
            _3806 = f_lane1_ck;
        default:
            _3806 = _3797;
        endcase
    end
    assign _3803 = f_lane1_out & _3797;
    assign _3802 = ~ f_lane1_out;
    assign _3800 = ~ f_lane0_out;
    assign _3801 = _3800 & _3797;
    assign _3799 = f_lane0_out & _3797;
    assign _3798 = ~ f_lane0_out;
    assign _3795 = _56[3:3];
    assign _3794 = _56[2:2];
    assign _3793 = _56[1:1];
    assign _3792 = _56[0:0];
    always @* begin
        case (_3758)
        0:
            _3796 = _3792;
        1:
            _3796 = _3793;
        2:
            _3796 = _3794;
        default:
            _3796 = _3795;
        endcase
    end
    assign _3790 = _53[3:3];
    assign _3789 = _53[2:2];
    assign _3788 = _53[1:1];
    assign _3787 = _53[0:0];
    always @* begin
        case (_3758)
        0:
            _3791 = _3787;
        1:
            _3791 = _3788;
        2:
            _3791 = _3789;
        default:
            _3791 = _3790;
        endcase
    end
    assign _3797 = _3757 ? _3796 : _3791;
    assign _3786 = _3784[2:0];
    always @* begin
        case (_3786)
        0:
            _3804 = _3797;
        1:
            _3804 = f_lane0_out;
        2:
            _3804 = _3798;
        3:
            _3804 = _3799;
        4:
            _3804 = _3801;
        5:
            _3804 = f_lane1_out;
        6:
            _3804 = _3802;
        default:
            _3804 = _3803;
        endcase
    end
    assign _3782 = _3446[11:9];
    assign _3781 = _3435[3:3];
    assign _3783 = { _3781,
                     _3782 };
    assign _3779 = _3446[8:6];
    assign _3778 = _3435[2:2];
    assign _3780 = { _3778,
                     _3779 };
    assign _3776 = _3446[5:3];
    assign _3775 = _3435[1:1];
    assign _3777 = { _3775,
                     _3776 };
    assign _3773 = _3446[2:0];
    assign _3772 = _3435[0:0];
    assign _3774 = { _3772,
                     _3773 };
    always @* begin
        case (_3758)
        0:
            _3784 = _3774;
        1:
            _3784 = _3777;
        2:
            _3784 = _3780;
        default:
            _3784 = _3783;
        endcase
    end
    assign _3785 = _3784[3:3];
    assign _3807 = _3785 ? _3806 : _3804;
    assign _3767 = _50[3:3];
    assign _3766 = _50[2:2];
    assign _3765 = _50[1:1];
    assign _3764 = _50[0:0];
    always @* begin
        case (_3758)
        0:
            _3768 = _3764;
        1:
            _3768 = _3765;
        2:
            _3768 = _3766;
        default:
            _3768 = _3767;
        endcase
    end
    assign _3769 = _560 & _3768;
    assign _3762 = _47[3:3];
    assign _3761 = _47[2:2];
    assign _3760 = _47[1:1];
    assign _3759 = _47[0:0];
    assign _3758 = _3693[1:0];
    always @* begin
        case (_3758)
        0:
            _3763 = _3759;
        1:
            _3763 = _3760;
        2:
            _3763 = _3761;
        default:
            _3763 = _3762;
        endcase
    end
    assign _3757 = _3693[2:2];
    assign _3770 = _3757 ? _3769 : _3763;
    assign _3771 = ~ _3770;
    assign _3808 = _3771 | _3807;
    assign _3756 = _3693[3:3];
    assign _3809 = _3756 & _3808;
    assign _3751 = _3730[2:0];
    always @* begin
        case (_3751)
        0:
            _3752 = f_lane0_ck;
        1:
            _3752 = f_lane1_ck;
        default:
            _3752 = _3743;
        endcase
    end
    assign _3749 = f_lane1_out & _3743;
    assign _3748 = ~ f_lane1_out;
    assign _3746 = ~ f_lane0_out;
    assign _3747 = _3746 & _3743;
    assign _3745 = f_lane0_out & _3743;
    assign _3744 = ~ f_lane0_out;
    assign _3741 = _56[3:3];
    assign _3740 = _56[2:2];
    assign _3739 = _56[1:1];
    assign _3738 = _56[0:0];
    always @* begin
        case (_3704)
        0:
            _3742 = _3738;
        1:
            _3742 = _3739;
        2:
            _3742 = _3740;
        default:
            _3742 = _3741;
        endcase
    end
    assign _3736 = _53[3:3];
    assign _3735 = _53[2:2];
    assign _3734 = _53[1:1];
    assign _3733 = _53[0:0];
    always @* begin
        case (_3704)
        0:
            _3737 = _3733;
        1:
            _3737 = _3734;
        2:
            _3737 = _3735;
        default:
            _3737 = _3736;
        endcase
    end
    assign _3743 = _3703 ? _3742 : _3737;
    assign _3732 = _3730[2:0];
    always @* begin
        case (_3732)
        0:
            _3750 = _3743;
        1:
            _3750 = f_lane0_out;
        2:
            _3750 = _3744;
        3:
            _3750 = _3745;
        4:
            _3750 = _3747;
        5:
            _3750 = f_lane1_out;
        6:
            _3750 = _3748;
        default:
            _3750 = _3749;
        endcase
    end
    assign _3728 = _3446[11:9];
    assign _3727 = _3435[3:3];
    assign _3729 = { _3727,
                     _3728 };
    assign _3725 = _3446[8:6];
    assign _3724 = _3435[2:2];
    assign _3726 = { _3724,
                     _3725 };
    assign _3722 = _3446[5:3];
    assign _3721 = _3435[1:1];
    assign _3723 = { _3721,
                     _3722 };
    assign _3719 = _3446[2:0];
    assign _3718 = _3435[0:0];
    assign _3720 = { _3718,
                     _3719 };
    always @* begin
        case (_3704)
        0:
            _3730 = _3720;
        1:
            _3730 = _3723;
        2:
            _3730 = _3726;
        default:
            _3730 = _3729;
        endcase
    end
    assign _3731 = _3730[3:3];
    assign _3753 = _3731 ? _3752 : _3750;
    assign _3713 = _50[3:3];
    assign _3712 = _50[2:2];
    assign _3711 = _50[1:1];
    assign _3710 = _50[0:0];
    always @* begin
        case (_3704)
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
    assign _3715 = _560 & _3714;
    assign _3708 = _47[3:3];
    assign _3707 = _47[2:2];
    assign _3706 = _47[1:1];
    assign _3705 = _47[0:0];
    assign _3704 = _3691[1:0];
    always @* begin
        case (_3704)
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
    assign _3703 = _3691[2:2];
    assign _3716 = _3703 ? _3715 : _3709;
    assign _3717 = ~ _3716;
    assign _3754 = _3717 | _3753;
    assign _3702 = _3691[3:3];
    assign _3755 = _3702 & _3754;
    assign _3918 = { _3755,
                     _3809,
                     _3863,
                     _3917 };
    assign _3697 = _3690[3:0];
    assign _3698 = _3697[3:3];
    assign _3695 = _3690[7:4];
    assign _3696 = _3695[3:3];
    assign _3693 = _3690[11:8];
    assign _3694 = _3693[3:3];
    assign _3691 = _3690[15:12];
    assign _3692 = _3691[3:3];
    assign _3699 = { _3692,
                     _3694,
                     _3696,
                     _3698 };
    assign _3700 = ~ _3699;
    assign _3682 = { _3675,
                     _3678,
                     _3681 };
    assign _3645 = { _3618,
                     _3640,
                     _3644,
                     _191 };
    assign _3608 = _3606[5:4];
    assign _3614 = { _3608,
                     _3613 };
    assign _3607 = _3606[3:0];
    assign _3602 = _2099[5:4];
    always @* begin
        case (_3602)
        0:
            _3683 = _3607;
        1:
            _3683 = _3614;
        2:
            _3683 = _3645;
        default:
            _3683 = _3682;
        endcase
    end
    assign _3701 = _3683 & _3700;
    assign _3919 = _3701 | _3918;
    assign _11731 = ~ _162;
    assign _11730 = ~ _163;
    assign _11732 = { _173,
                      _172,
                      _171,
                      _164,
                      _11730,
                      _11731,
                      _161,
                      _160 };
    assign _3987 = _3963 ? _3986 : _3966;
    assign _36 = _3987;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3966 <= _2208;
        else
            _3966 <= _36;
    end
    assign _37 = _3966;
    assign _11725 = _8935 ? _2208 : _37;
    assign _4106 = 4'b1111;
    assign _4107 = _38 == _4106;
    assign _4108 = _3991 & _4107;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4109 <= _2208;
        else
            if (_4108)
                _4109 <= _340;
    end
    assign _4100 = 4'b1110;
    assign _4101 = _38 == _4100;
    assign _4102 = _3991 & _4101;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4103 <= _2208;
        else
            if (_4102)
                _4103 <= _340;
    end
    assign _4094 = 4'b1101;
    assign _4095 = _38 == _4094;
    assign _4096 = _3991 & _4095;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4097 <= _2208;
        else
            if (_4096)
                _4097 <= _340;
    end
    assign _4088 = 4'b1100;
    assign _4089 = _38 == _4088;
    assign _4090 = _3991 & _4089;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4091 <= _2208;
        else
            if (_4090)
                _4091 <= _340;
    end
    assign _4082 = 4'b1011;
    assign _4083 = _38 == _4082;
    assign _4084 = _3991 & _4083;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4085 <= _2208;
        else
            if (_4084)
                _4085 <= _340;
    end
    assign _4076 = 4'b1010;
    assign _4077 = _38 == _4076;
    assign _4078 = _3991 & _4077;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4079 <= _2208;
        else
            if (_4078)
                _4079 <= _340;
    end
    assign _4070 = 4'b1001;
    assign _4071 = _38 == _4070;
    assign _4072 = _3991 & _4071;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4073 <= _2208;
        else
            if (_4072)
                _4073 <= _340;
    end
    assign _4064 = 4'b1000;
    assign _4065 = _38 == _4064;
    assign _4066 = _3991 & _4065;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4067 <= _2208;
        else
            if (_4066)
                _4067 <= _340;
    end
    assign _4058 = 4'b0111;
    assign _4059 = _38 == _4058;
    assign _4060 = _3991 & _4059;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4061 <= _2208;
        else
            if (_4060)
                _4061 <= _340;
    end
    assign _4052 = 4'b0110;
    assign _4053 = _38 == _4052;
    assign _4054 = _3991 & _4053;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4055 <= _2208;
        else
            if (_4054)
                _4055 <= _340;
    end
    assign _4046 = 4'b0101;
    assign _4047 = _38 == _4046;
    assign _4048 = _3991 & _4047;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4049 <= _2208;
        else
            if (_4048)
                _4049 <= _340;
    end
    assign _4040 = 4'b0100;
    assign _4041 = _38 == _4040;
    assign _4042 = _3991 & _4041;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4043 <= _2208;
        else
            if (_4042)
                _4043 <= _340;
    end
    assign _4034 = 4'b0011;
    assign _4035 = _38 == _4034;
    assign _4036 = _3991 & _4035;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4037 <= _2208;
        else
            if (_4036)
                _4037 <= _340;
    end
    assign _4028 = 4'b0010;
    assign _4029 = _38 == _4028;
    assign _4030 = _3991 & _4029;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4031 <= _2208;
        else
            if (_4030)
                _4031 <= _340;
    end
    assign _4022 = 4'b0001;
    assign _4023 = _38 == _4022;
    assign _4024 = _3991 & _4023;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4025 <= _2208;
        else
            if (_4024)
                _4025 <= _340;
    end
    assign _3998 = f_rx_rc[3:0];
    assign _3999 = _3997 + _3998;
    assign _3993 = _38 + _4022;
    assign _3994 = _3991 ? _3993 : _38;
    assign _4000 = _337 ? _3999 : _3994;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4003 <= _1912;
        else
            _4003 <= _4000;
    end
    assign _38 = _4003;
    assign _4017 = _38 == _1912;
    assign _4018 = _3991 & _4017;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4019 <= _2208;
        else
            if (_4018)
                _4019 <= _340;
    end
    assign _4012 = _3997 + _4022;
    assign _4013 = _4010 ? _4012 : _3997;
    assign _39 = _4013;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3997 <= _1912;
        else
            _3997 <= _39;
    end
    always @* begin
        case (_3997)
        0:
            _4110 = _4019;
        1:
            _4110 = _4025;
        2:
            _4110 = _4031;
        3:
            _4110 = _4037;
        4:
            _4110 = _4043;
        5:
            _4110 = _4049;
        6:
            _4110 = _4055;
        7:
            _4110 = _4061;
        8:
            _4110 = _4067;
        9:
            _4110 = _4073;
        10:
            _4110 = _4079;
        11:
            _4110 = _4085;
        12:
            _4110 = _4091;
        13:
            _4110 = _4097;
        14:
            _4110 = _4103;
        default:
            _4110 = _4109;
        endcase
    end
    assign _40 = _4110;
    assign _11722 = _163 ? _2208 : _40;
    assign _11716 = _43[47:40];
    assign _11715 = _43[39:32];
    assign _11714 = _43[31:24];
    assign _11713 = _43[23:16];
    assign _11712 = _43[15:8];
    assign _4152 = 2'b11;
    assign _4153 = _4117 == _4152;
    assign _4154 = _4114 & _4153;
    assign _4151 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4155 <= _4151;
        else
            if (_4154)
                _4155 <= _97;
    end
    assign _4147 = _4117 == _2200;
    assign _4148 = _4114 & _4147;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4149 <= _4151;
        else
            if (_4148)
                _4149 <= _97;
    end
    assign _4141 = _4117 == _2199;
    assign _4142 = _4114 & _4141;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4143 <= _4151;
        else
            if (_4142)
                _4143 <= _97;
    end
    assign _4134 = 2'b00;
    assign _4119 = _4117 + _2199;
    assign _4120 = _4114 ? _4119 : _4117;
    assign _41 = _4120;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4117 <= _4134;
        else
            _4117 <= _41;
    end
    assign _4135 = _4117 == _4134;
    assign _4136 = _4114 & _4135;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4137 <= _4151;
        else
            if (_4136)
                _4137 <= _97;
    end
    assign _4130 = _4128 + _2199;
    assign _4131 = _4125 ? _4130 : _4128;
    assign _42 = _4131;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4128 <= _4134;
        else
            _4128 <= _42;
    end
    always @* begin
        case (_4128)
        0:
            _4156 = _4137;
        1:
            _4156 = _4143;
        2:
            _4156 = _4149;
        default:
            _4156 = _4155;
        endcase
    end
    assign _43 = _4156;
    assign _11711 = _43[7:0];
    assign _11710 = _2266[2:0];
    always @* begin
        case (_11710)
        0:
            _11717 = _11711;
        1:
            _11717 = _11712;
        2:
            _11717 = _11713;
        3:
            _11717 = _11714;
        4:
            _11717 = _11715;
        default:
            _11717 = _11716;
        endcase
    end
    assign _11719 = _162 ? _2208 : _11717;
    assign _11708 = _46[31:24];
    assign _11707 = _46[23:16];
    assign _11706 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _4157 = ~ f_sweeping;
    assign _4158 = _568 & _4157;
    assign _4160 = _4158 ? _45 : _2172;
    assign _46 = _4160;
    assign _11705 = _46[7:0];
    assign _11704 = _2266[1:0];
    always @* begin
        case (_11704)
        0:
            _11709 = _11705;
        1:
            _11709 = _11706;
        2:
            _11709 = _11707;
        default:
            _11709 = _11708;
        endcase
    end
    assign _5216 = _48 == _2208;
    assign _5217 = ~ _5216;
    assign _5214 = _207 == _2199;
    assign _5218 = _5214 & _5217;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5208 <= _2208;
        else
            _5208 <= _3432;
    end
    assign _5199 = _3432 & _58;
    assign _5200 = ~ _5199;
    assign _3427 = ~ _3425;
    assign _3428 = _3427 & _47;
    assign _4838 = _4834 == _2200;
    assign _4834 = _4389[1:0];
    assign _4836 = _4834 == _2199;
    assign _4839 = _4836 | _4838;
    assign _4832 = _4828 == _2200;
    assign _4828 = _4389[3:2];
    assign _4830 = _4828 == _2199;
    assign _4833 = _4830 | _4832;
    assign _4826 = _4822 == _2200;
    assign _4822 = _4389[5:4];
    assign _4824 = _4822 == _2199;
    assign _4827 = _4824 | _4826;
    assign _4820 = _4816 == _2200;
    assign _4816 = _4389[7:6];
    assign _4818 = _4816 == _2199;
    assign _4821 = _4818 | _4820;
    assign _4814 = _4810 == _2200;
    assign _4810 = _4389[9:8];
    assign _4812 = _4810 == _2199;
    assign _4815 = _4812 | _4814;
    assign _4808 = _4804 == _2200;
    assign _4804 = _4389[11:10];
    assign _4806 = _4804 == _2199;
    assign _4809 = _4806 | _4808;
    assign _4802 = _4798 == _2200;
    assign _4798 = _4389[13:12];
    assign _4800 = _4798 == _2199;
    assign _4803 = _4800 | _4802;
    assign _4796 = _4792 == _2200;
    assign _4792 = _4389[15:14];
    assign _4794 = _4792 == _2199;
    assign _4797 = _4794 | _4796;
    assign _4840 = { _4797,
                     _4803,
                     _4809,
                     _4815,
                     _4821,
                     _4827,
                     _4833,
                     _4839 };
    assign _4788 = _4784 == _2200;
    assign _4784 = _4354[1:0];
    assign _4786 = _4784 == _2199;
    assign _4789 = _4786 | _4788;
    assign _4782 = _4778 == _2200;
    assign _4778 = _4354[3:2];
    assign _4780 = _4778 == _2199;
    assign _4783 = _4780 | _4782;
    assign _4776 = _4772 == _2200;
    assign _4772 = _4354[5:4];
    assign _4774 = _4772 == _2199;
    assign _4777 = _4774 | _4776;
    assign _4770 = _4766 == _2200;
    assign _4766 = _4354[7:6];
    assign _4768 = _4766 == _2199;
    assign _4771 = _4768 | _4770;
    assign _4764 = _4760 == _2200;
    assign _4760 = _4354[9:8];
    assign _4762 = _4760 == _2199;
    assign _4765 = _4762 | _4764;
    assign _4758 = _4754 == _2200;
    assign _4754 = _4354[11:10];
    assign _4756 = _4754 == _2199;
    assign _4759 = _4756 | _4758;
    assign _4752 = _4748 == _2200;
    assign _4748 = _4354[13:12];
    assign _4750 = _4748 == _2199;
    assign _4753 = _4750 | _4752;
    assign _4746 = _4742 == _2200;
    assign _4742 = _4354[15:14];
    assign _4744 = _4742 == _2199;
    assign _4747 = _4744 | _4746;
    assign _4790 = { _4747,
                     _4753,
                     _4759,
                     _4765,
                     _4771,
                     _4777,
                     _4783,
                     _4789 };
    assign _4739 = _4735 == _2200;
    assign _4735 = _4320[1:0];
    assign _4737 = _4735 == _2199;
    assign _4740 = _4737 | _4739;
    assign _4733 = _4729 == _2200;
    assign _4729 = _4320[3:2];
    assign _4731 = _4729 == _2199;
    assign _4734 = _4731 | _4733;
    assign _4727 = _4723 == _2200;
    assign _4723 = _4320[5:4];
    assign _4725 = _4723 == _2199;
    assign _4728 = _4725 | _4727;
    assign _4721 = _4717 == _2200;
    assign _4717 = _4320[7:6];
    assign _4719 = _4717 == _2199;
    assign _4722 = _4719 | _4721;
    assign _4715 = _4711 == _2200;
    assign _4711 = _4320[9:8];
    assign _4713 = _4711 == _2199;
    assign _4716 = _4713 | _4715;
    assign _4709 = _4705 == _2200;
    assign _4705 = _4320[11:10];
    assign _4707 = _4705 == _2199;
    assign _4710 = _4707 | _4709;
    assign _4703 = _4699 == _2200;
    assign _4699 = _4320[13:12];
    assign _4701 = _4699 == _2199;
    assign _4704 = _4701 | _4703;
    assign _4697 = _4693 == _2200;
    assign _4693 = _4320[15:14];
    assign _4695 = _4693 == _2199;
    assign _4698 = _4695 | _4697;
    assign _4741 = { _4698,
                     _4704,
                     _4710,
                     _4716,
                     _4722,
                     _4728,
                     _4734,
                     _4740 };
    assign _4690 = _4686 == _2200;
    assign _4686 = _4286[1:0];
    assign _4688 = _4686 == _2199;
    assign _4691 = _4688 | _4690;
    assign _4684 = _4680 == _2200;
    assign _4680 = _4286[3:2];
    assign _4682 = _4680 == _2199;
    assign _4685 = _4682 | _4684;
    assign _4678 = _4674 == _2200;
    assign _4674 = _4286[5:4];
    assign _4676 = _4674 == _2199;
    assign _4679 = _4676 | _4678;
    assign _4672 = _4668 == _2200;
    assign _4668 = _4286[7:6];
    assign _4670 = _4668 == _2199;
    assign _4673 = _4670 | _4672;
    assign _4666 = _4662 == _2200;
    assign _4662 = _4286[9:8];
    assign _4664 = _4662 == _2199;
    assign _4667 = _4664 | _4666;
    assign _4660 = _4656 == _2200;
    assign _4656 = _4286[11:10];
    assign _4658 = _4656 == _2199;
    assign _4661 = _4658 | _4660;
    assign _4654 = _4650 == _2200;
    assign _4650 = _4286[13:12];
    assign _4652 = _4650 == _2199;
    assign _4655 = _4652 | _4654;
    assign _4648 = _4644 == _2200;
    assign _4644 = _4286[15:14];
    assign _4646 = _4644 == _2199;
    assign _4649 = _4646 | _4648;
    assign _4692 = { _4649,
                     _4655,
                     _4661,
                     _4667,
                     _4673,
                     _4679,
                     _4685,
                     _4691 };
    assign _4641 = _4637 == _2200;
    assign _4637 = _4252[1:0];
    assign _4639 = _4637 == _2199;
    assign _4642 = _4639 | _4641;
    assign _4635 = _4631 == _2200;
    assign _4631 = _4252[3:2];
    assign _4633 = _4631 == _2199;
    assign _4636 = _4633 | _4635;
    assign _4629 = _4625 == _2200;
    assign _4625 = _4252[5:4];
    assign _4627 = _4625 == _2199;
    assign _4630 = _4627 | _4629;
    assign _4623 = _4619 == _2200;
    assign _4619 = _4252[7:6];
    assign _4621 = _4619 == _2199;
    assign _4624 = _4621 | _4623;
    assign _4617 = _4613 == _2200;
    assign _4613 = _4252[9:8];
    assign _4615 = _4613 == _2199;
    assign _4618 = _4615 | _4617;
    assign _4611 = _4607 == _2200;
    assign _4607 = _4252[11:10];
    assign _4609 = _4607 == _2199;
    assign _4612 = _4609 | _4611;
    assign _4605 = _4601 == _2200;
    assign _4601 = _4252[13:12];
    assign _4603 = _4601 == _2199;
    assign _4606 = _4603 | _4605;
    assign _4599 = _4595 == _2200;
    assign _4595 = _4252[15:14];
    assign _4597 = _4595 == _2199;
    assign _4600 = _4597 | _4599;
    assign _4643 = { _4600,
                     _4606,
                     _4612,
                     _4618,
                     _4624,
                     _4630,
                     _4636,
                     _4642 };
    always @* begin
        case (f_winner)
        0:
            _4791 = _4643;
        1:
            _4791 = _4692;
        2:
            _4791 = _4741;
        default:
            _4791 = _4790;
        endcase
    end
    assign _4841 = f_entry_now ? _4840 : _4791;
    assign _4842 = _4841 & f_a_mask;
    assign _4593 = ~ f_a_mask;
    assign _4594 = _48 & _4593;
    assign _4843 = _4594 | _4842;
    assign _4884 = _4843 | _4883;
    assign _4163 = ~ f_slot;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4164 <= _2208;
        else
            if (_4163)
                _4164 <= _49;
    end
    assign _47 = _4164;
    assign _4165 = f_slot ? _50 : _47;
    assign _48 = _4165;
    assign _4885 = _4251 ? _4884 : _48;
    assign _4887 = f_stop_me ? _2208 : _4885;
    assign _4889 = f_start_ok ? _2208 : _4887;
    assign _49 = _4889;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4892 <= _2208;
        else
            if (f_slot)
                _4892 <= _49;
    end
    assign _50 = _4892;
    assign _3422 = { _560,
                     _560 };
    assign _3423 = { _3422,
                     _3422 };
    assign _3424 = { _3423,
                     _3423 };
    assign _3425 = _3421 & _3424;
    assign _3426 = _3425 & _50;
    assign f_poe = _3426 | _3428;
    assign _5201 = f_poe & _5200;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5204 <= _2208;
        else
            _5204 <= _5201;
    end
    assign _5194 = ~ _3432;
    assign _3593 = _3582[2:0];
    always @* begin
        case (_3593)
        0:
            _3594 = f_lane0_ck;
        1:
            _3594 = f_lane1_ck;
        default:
            _3594 = _3585;
        endcase
    end
    assign _3591 = f_lane1_out & _3585;
    assign _3590 = ~ f_lane1_out;
    assign _3588 = ~ f_lane0_out;
    assign _3589 = _3588 & _3585;
    assign _3587 = f_lane0_out & _3585;
    assign _3586 = ~ f_lane0_out;
    assign _3585 = f_pout[0:0];
    assign _3584 = _3582[2:0];
    always @* begin
        case (_3584)
        0:
            _3592 = _3585;
        1:
            _3592 = f_lane0_out;
        2:
            _3592 = _3586;
        3:
            _3592 = _3587;
        4:
            _3592 = _3589;
        5:
            _3592 = f_lane1_out;
        6:
            _3592 = _3590;
        default:
            _3592 = _3591;
        endcase
    end
    assign _3581 = _3446[2:0];
    assign _3580 = _3435[0:0];
    assign _3582 = { _3580,
                     _3581 };
    assign _3583 = _3582[3:3];
    assign _3595 = _3583 ? _3594 : _3592;
    assign _3577 = _3566[2:0];
    always @* begin
        case (_3577)
        0:
            _3578 = f_lane0_ck;
        1:
            _3578 = f_lane1_ck;
        default:
            _3578 = _3569;
        endcase
    end
    assign _3575 = f_lane1_out & _3569;
    assign _3574 = ~ f_lane1_out;
    assign _3572 = ~ f_lane0_out;
    assign _3573 = _3572 & _3569;
    assign _3571 = f_lane0_out & _3569;
    assign _3570 = ~ f_lane0_out;
    assign _3569 = f_pout[1:1];
    assign _3568 = _3566[2:0];
    always @* begin
        case (_3568)
        0:
            _3576 = _3569;
        1:
            _3576 = f_lane0_out;
        2:
            _3576 = _3570;
        3:
            _3576 = _3571;
        4:
            _3576 = _3573;
        5:
            _3576 = f_lane1_out;
        6:
            _3576 = _3574;
        default:
            _3576 = _3575;
        endcase
    end
    assign _3565 = _3446[5:3];
    assign _3564 = _3435[1:1];
    assign _3566 = { _3564,
                     _3565 };
    assign _3567 = _3566[3:3];
    assign _3579 = _3567 ? _3578 : _3576;
    assign _3561 = _3550[2:0];
    always @* begin
        case (_3561)
        0:
            _3562 = f_lane0_ck;
        1:
            _3562 = f_lane1_ck;
        default:
            _3562 = _3553;
        endcase
    end
    assign _3559 = f_lane1_out & _3553;
    assign _3558 = ~ f_lane1_out;
    assign _3556 = ~ f_lane0_out;
    assign _3557 = _3556 & _3553;
    assign _3555 = f_lane0_out & _3553;
    assign _3554 = ~ f_lane0_out;
    assign _3553 = f_pout[2:2];
    assign _3552 = _3550[2:0];
    always @* begin
        case (_3552)
        0:
            _3560 = _3553;
        1:
            _3560 = f_lane0_out;
        2:
            _3560 = _3554;
        3:
            _3560 = _3555;
        4:
            _3560 = _3557;
        5:
            _3560 = f_lane1_out;
        6:
            _3560 = _3558;
        default:
            _3560 = _3559;
        endcase
    end
    assign _3549 = _3446[8:6];
    assign _3548 = _3435[2:2];
    assign _3550 = { _3548,
                     _3549 };
    assign _3551 = _3550[3:3];
    assign _3563 = _3551 ? _3562 : _3560;
    assign _3545 = _3534[2:0];
    always @* begin
        case (_3545)
        0:
            _3546 = f_lane0_ck;
        1:
            _3546 = f_lane1_ck;
        default:
            _3546 = _3537;
        endcase
    end
    assign _3543 = f_lane1_out & _3537;
    assign _3542 = ~ f_lane1_out;
    assign _3540 = ~ f_lane0_out;
    assign _3541 = _3540 & _3537;
    assign _3539 = f_lane0_out & _3537;
    assign _3538 = ~ f_lane0_out;
    assign _3537 = f_pout[3:3];
    assign _3536 = _3534[2:0];
    always @* begin
        case (_3536)
        0:
            _3544 = _3537;
        1:
            _3544 = f_lane0_out;
        2:
            _3544 = _3538;
        3:
            _3544 = _3539;
        4:
            _3544 = _3541;
        5:
            _3544 = f_lane1_out;
        6:
            _3544 = _3542;
        default:
            _3544 = _3543;
        endcase
    end
    assign _3533 = _3446[11:9];
    assign _3532 = _3435[3:3];
    assign _3534 = { _3532,
                     _3533 };
    assign _3535 = _3534[3:3];
    assign _3547 = _3535 ? _3546 : _3544;
    assign _3529 = _3518[2:0];
    always @* begin
        case (_3529)
        0:
            _3530 = f_lane0_ck;
        1:
            _3530 = f_lane1_ck;
        default:
            _3530 = _3521;
        endcase
    end
    assign _3527 = f_lane1_out & _3521;
    assign _3526 = ~ f_lane1_out;
    assign _3524 = ~ f_lane0_out;
    assign _3525 = _3524 & _3521;
    assign _3523 = f_lane0_out & _3521;
    assign _3522 = ~ f_lane0_out;
    assign _3521 = f_pout[4:4];
    assign _3520 = _3518[2:0];
    always @* begin
        case (_3520)
        0:
            _3528 = _3521;
        1:
            _3528 = f_lane0_out;
        2:
            _3528 = _3522;
        3:
            _3528 = _3523;
        4:
            _3528 = _3525;
        5:
            _3528 = f_lane1_out;
        6:
            _3528 = _3526;
        default:
            _3528 = _3527;
        endcase
    end
    assign _3517 = _3446[14:12];
    assign _3516 = _3435[4:4];
    assign _3518 = { _3516,
                     _3517 };
    assign _3519 = _3518[3:3];
    assign _3531 = _3519 ? _3530 : _3528;
    assign _3513 = _3502[2:0];
    always @* begin
        case (_3513)
        0:
            _3514 = f_lane0_ck;
        1:
            _3514 = f_lane1_ck;
        default:
            _3514 = _3505;
        endcase
    end
    assign _3511 = f_lane1_out & _3505;
    assign _3510 = ~ f_lane1_out;
    assign _3508 = ~ f_lane0_out;
    assign _3509 = _3508 & _3505;
    assign _3507 = f_lane0_out & _3505;
    assign _3506 = ~ f_lane0_out;
    assign _3505 = f_pout[5:5];
    assign _3504 = _3502[2:0];
    always @* begin
        case (_3504)
        0:
            _3512 = _3505;
        1:
            _3512 = f_lane0_out;
        2:
            _3512 = _3506;
        3:
            _3512 = _3507;
        4:
            _3512 = _3509;
        5:
            _3512 = f_lane1_out;
        6:
            _3512 = _3510;
        default:
            _3512 = _3511;
        endcase
    end
    assign _3501 = _3446[17:15];
    assign _3500 = _3435[5:5];
    assign _3502 = { _3500,
                     _3501 };
    assign _3503 = _3502[3:3];
    assign _3515 = _3503 ? _3514 : _3512;
    assign _3497 = _3486[2:0];
    always @* begin
        case (_3497)
        0:
            _3498 = f_lane0_ck;
        1:
            _3498 = f_lane1_ck;
        default:
            _3498 = _3489;
        endcase
    end
    assign _3495 = f_lane1_out & _3489;
    assign _3494 = ~ f_lane1_out;
    assign _3492 = ~ f_lane0_out;
    assign _3493 = _3492 & _3489;
    assign _3491 = f_lane0_out & _3489;
    assign _3490 = ~ f_lane0_out;
    assign _3489 = f_pout[6:6];
    assign _3488 = _3486[2:0];
    always @* begin
        case (_3488)
        0:
            _3496 = _3489;
        1:
            _3496 = f_lane0_out;
        2:
            _3496 = _3490;
        3:
            _3496 = _3491;
        4:
            _3496 = _3493;
        5:
            _3496 = f_lane1_out;
        6:
            _3496 = _3494;
        default:
            _3496 = _3495;
        endcase
    end
    assign _3485 = _3446[20:18];
    assign _3484 = _3435[6:6];
    assign _3486 = { _3484,
                     _3485 };
    assign _3487 = _3486[3:3];
    assign _3499 = _3487 ? _3498 : _3496;
    assign _4943 = _3266 & _4940;
    assign _4940 = _2938[2:2];
    assign _4941 = ~ _4940;
    assign _4942 = f_strobe1 ? _4941 : _3480;
    assign _4944 = _4931 ? _4943 : _4942;
    assign _4946 = _4925 ? _1904 : _4944;
    assign _51 = _4946;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3480 <= _1904;
        else
            _3480 <= _51;
    end
    assign _3477 = _2938[1:1];
    assign f_lane1_ck = _3477 ^ _3480;
    assign _4997 = _2901 & _4994;
    assign _4994 = _2567[2:2];
    assign _4995 = ~ _4994;
    assign _4996 = f_strobe0 ? _4995 : _3475;
    assign _4998 = _4985 ? _4997 : _4996;
    assign _5000 = _4979 ? _1904 : _4998;
    assign _52 = _5000;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3475 <= _1904;
        else
            _3475 <= _52;
    end
    assign _3472 = _2567[1:1];
    assign f_lane0_ck = _3472 ^ _3475;
    assign _3471 = _3448[2:0];
    always @* begin
        case (_3471)
        0:
            _3482 = f_lane0_ck;
        1:
            _3482 = f_lane1_ck;
        default:
            _3482 = _3459;
        endcase
    end
    assign _3469 = f_lane1_out & _3459;
    assign _3468 = ~ f_lane1_out;
    assign _3464 = ~ f_lane0_out;
    assign _3465 = _3464 & _3459;
    assign _3463 = f_lane0_out & _3459;
    assign _3462 = ~ f_lane0_out;
    assign _3456 = ~ _3454;
    assign _3457 = _3456 & _53;
    assign _5150 = _5149[3:0];
    assign _5152 = { _5150,
                     _1912 };
    assign _5146 = _5145[5:0];
    assign _5148 = { _5146,
                     _4134 };
    assign _5142 = f_tx_sr[6:0];
    assign _5144 = { _5142,
                     _1904 };
    assign _5141 = f_w_tx_pin[0:0];
    assign _5145 = _5141 ? _5144 : f_tx_sr;
    assign _5140 = f_w_tx_pin[1:1];
    assign _5149 = _5140 ? _5148 : _5145;
    assign _5139 = f_w_tx_pin[2:2];
    assign _5153 = _5139 ? _5152 : _5149;
    assign _5154 = _5153 & _4883;
    assign _4883 = _4882 & _4591;
    assign _5137 = ~ _4883;
    assign _5130 = _4389[1:0];
    assign _5132 = _5130 == _2200;
    assign _5127 = _4389[3:2];
    assign _5129 = _5127 == _2200;
    assign _5124 = _4389[5:4];
    assign _5126 = _5124 == _2200;
    assign _5121 = _4389[7:6];
    assign _5123 = _5121 == _2200;
    assign _5118 = _4389[9:8];
    assign _5120 = _5118 == _2200;
    assign _5115 = _4389[11:10];
    assign _5117 = _5115 == _2200;
    assign _5112 = _4389[13:12];
    assign _5114 = _5112 == _2200;
    assign _5109 = _4389[15:14];
    assign _5111 = _5109 == _2200;
    assign _5133 = { _5111,
                     _5114,
                     _5117,
                     _5120,
                     _5123,
                     _5126,
                     _5129,
                     _5132 };
    assign _5104 = _4354[1:0];
    assign _5106 = _5104 == _2200;
    assign _5101 = _4354[3:2];
    assign _5103 = _5101 == _2200;
    assign _5098 = _4354[5:4];
    assign _5100 = _5098 == _2200;
    assign _5095 = _4354[7:6];
    assign _5097 = _5095 == _2200;
    assign _5092 = _4354[9:8];
    assign _5094 = _5092 == _2200;
    assign _5089 = _4354[11:10];
    assign _5091 = _5089 == _2200;
    assign _5086 = _4354[13:12];
    assign _5088 = _5086 == _2200;
    assign _5083 = _4354[15:14];
    assign _5085 = _5083 == _2200;
    assign _5107 = { _5085,
                     _5088,
                     _5091,
                     _5094,
                     _5097,
                     _5100,
                     _5103,
                     _5106 };
    assign _5079 = _4320[1:0];
    assign _5081 = _5079 == _2200;
    assign _5076 = _4320[3:2];
    assign _5078 = _5076 == _2200;
    assign _5073 = _4320[5:4];
    assign _5075 = _5073 == _2200;
    assign _5070 = _4320[7:6];
    assign _5072 = _5070 == _2200;
    assign _5067 = _4320[9:8];
    assign _5069 = _5067 == _2200;
    assign _5064 = _4320[11:10];
    assign _5066 = _5064 == _2200;
    assign _5061 = _4320[13:12];
    assign _5063 = _5061 == _2200;
    assign _5058 = _4320[15:14];
    assign _5060 = _5058 == _2200;
    assign _5082 = { _5060,
                     _5063,
                     _5066,
                     _5069,
                     _5072,
                     _5075,
                     _5078,
                     _5081 };
    assign _5054 = _4286[1:0];
    assign _5056 = _5054 == _2200;
    assign _5051 = _4286[3:2];
    assign _5053 = _5051 == _2200;
    assign _5048 = _4286[5:4];
    assign _5050 = _5048 == _2200;
    assign _5045 = _4286[7:6];
    assign _5047 = _5045 == _2200;
    assign _5042 = _4286[9:8];
    assign _5044 = _5042 == _2200;
    assign _5039 = _4286[11:10];
    assign _5041 = _5039 == _2200;
    assign _5036 = _4286[13:12];
    assign _5038 = _5036 == _2200;
    assign _5033 = _4286[15:14];
    assign _5035 = _5033 == _2200;
    assign _5057 = { _5035,
                     _5038,
                     _5041,
                     _5044,
                     _5047,
                     _5050,
                     _5053,
                     _5056 };
    assign _5029 = _4252[1:0];
    assign _5031 = _5029 == _2200;
    assign _5026 = _4252[3:2];
    assign _5028 = _5026 == _2200;
    assign _5023 = _4252[5:4];
    assign _5025 = _5023 == _2200;
    assign _5020 = _4252[7:6];
    assign _5022 = _5020 == _2200;
    assign _5017 = _4252[9:8];
    assign _5019 = _5017 == _2200;
    assign _5014 = _4252[11:10];
    assign _5016 = _5014 == _2200;
    assign _5011 = _4252[13:12];
    assign _5013 = _5011 == _2200;
    assign _5008 = _4252[15:14];
    assign _5010 = _5008 == _2200;
    assign _5032 = { _5010,
                     _5013,
                     _5016,
                     _5019,
                     _5022,
                     _5025,
                     _5028,
                     _5031 };
    always @* begin
        case (f_winner)
        0:
            _5108 = _5032;
        1:
            _5108 = _5057;
        2:
            _5108 = _5082;
        default:
            _5108 = _5107;
        endcase
    end
    assign _5134 = f_entry_now ? _5133 : _5108;
    assign _5135 = _5134 & f_a_mask;
    assign f_a_mask = _4423 & _4591;
    assign _5006 = ~ f_a_mask;
    assign _5007 = _54 & _5006;
    assign _5136 = _5007 | _5135;
    assign _5138 = _5136 & _5137;
    assign _5155 = _5138 | _5154;
    assign _5003 = ~ f_slot;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5004 <= _2208;
        else
            if (_5003)
                _5004 <= _55;
    end
    assign _53 = _5004;
    assign _5005 = f_slot ? _56 : _53;
    assign _54 = _5005;
    assign _4251 = f_act_en & f_drive;
    assign _5156 = _4251 ? _5155 : _54;
    assign _5158 = f_start_ok ? _2208 : _5156;
    assign _55 = _5158;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5161 <= _2208;
        else
            if (f_slot)
                _5161 <= _55;
    end
    assign _56 = _5161;
    assign _3451 = { _560,
                     _560 };
    assign _3452 = { _3451,
                     _3451 };
    assign _3453 = { _3452,
                     _3452 };
    assign _3454 = _3421 & _3453;
    assign _3455 = _3454 & _56;
    assign f_pout = _3455 | _3457;
    assign _3459 = f_pout[7:7];
    assign _3450 = _3448[2:0];
    always @* begin
        case (_3450)
        0:
            _3470 = _3459;
        1:
            _3470 = f_lane0_out;
        2:
            _3470 = _3462;
        3:
            _3470 = _3463;
        4:
            _3470 = _3465;
        5:
            _3470 = f_lane1_out;
        6:
            _3470 = _3468;
        default:
            _3470 = _3469;
        endcase
    end
    assign _3446 = { _3439,
                     _3442,
                     _3445 };
    assign _3447 = _3446[23:21];
    assign _5170 = 6'b111110;
    assign _5169 = _2266[5:0];
    assign _5171 = _5169 == _5170;
    assign _5172 = _5168 & _5171;
    assign _5173 = _5172 ? _2183 : _3435;
    assign _57 = _5173;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3435 <= _2208;
        else
            _3435 <= _57;
    end
    assign _3436 = _3435[7:7];
    assign _3448 = { _3436,
                     _3447 };
    assign _3449 = _3448[3:3];
    assign _3483 = _3449 ? _3482 : _3470;
    assign _3596 = { _3483,
                     _3499,
                     _3515,
                     _3531,
                     _3547,
                     _3563,
                     _3579,
                     _3595 };
    assign _58 = _3596;
    assign _5195 = _58 & _5194;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5198 <= _2208;
        else
            _5198 <= _5195;
    end
    assign _5205 = _5198 & _5204;
    assign _5209 = _5205 & _5208;
    assign _5211 = _5209 == _2208;
    assign _5212 = ~ _5211;
    assign _5190 = 3'b100;
    assign _5191 = _5190 < f_beat;
    assign _5192 = f_in_fetch & _5191;
    assign _5187 = 3'b111;
    assign _5188 = f_beat == _5187;
    assign _5189 = f_in_compute & _5188;
    assign _5193 = _5189 | _5192;
    assign _5184 = f_rx_used < f_rx_rc;
    assign _5182 = 5'b10000;
    assign _5183 = _5182 < f_rx_used;
    assign _5185 = _5183 | _5184;
    assign _5181 = _5182 < _407;
    assign _5186 = _5181 | _5185;
    assign f_trip_now = { _5186,
                          _5193,
                          _5212,
                          _5218 };
    assign _5220 = trip_r | f_trip_now;
    assign _5222 = _5176 ? _1912 : _5220;
    assign _59 = _5222;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            trip_r <= _1912;
        else
            trip_r <= _59;
    end
    assign _60 = trip_r;
    assign _5226 = 1'b1;
    assign _5227 = tr_full ? _5226 : _5225;
    assign _5228 = _611 ? _5227 : _5225;
    assign _5230 = _4222 ? _1904 : _5228;
    assign _61 = _5230;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5225 <= _1904;
        else
            _5225 <= _61;
    end
    assign _62 = _5225;
    assign _63 = tr_full;
    assign _11698 = { _63,
                      _62,
                      _4134,
                      _60 };
    assign _11696 = _99[31:24];
    assign _11695 = _99[23:16];
    assign _11694 = _99[15:8];
    assign _6077 = 32'b00000000010000000000000000000111;
    assign _6075 = _6071[31:31];
    assign _6078 = _6075 ? _6077 : _2172;
    assign _6067 = _6063[31:31];
    assign _6070 = _6067 ? _6077 : _2172;
    assign _6059 = _6055[31:31];
    assign _6062 = _6059 ? _6077 : _2172;
    assign _6051 = _6047[31:31];
    assign _6054 = _6051 ? _6077 : _2172;
    assign _6043 = _6039[31:31];
    assign _6046 = _6043 ? _6077 : _2172;
    assign _6035 = _6031[31:31];
    assign _6038 = _6035 ? _6077 : _2172;
    assign _6027 = _6023[31:31];
    assign _6030 = _6027 ? _6077 : _2172;
    assign _6019 = _6015[31:31];
    assign _6022 = _6019 ? _6077 : _2172;
    assign _6011 = _6007[31:31];
    assign _6014 = _6011 ? _6077 : _2172;
    assign _6003 = _5999[31:31];
    assign _6006 = _6003 ? _6077 : _2172;
    assign _5995 = _5991[31:31];
    assign _5998 = _5995 ? _6077 : _2172;
    assign _5987 = _5983[31:31];
    assign _5990 = _5987 ? _6077 : _2172;
    assign _5979 = _5975[31:31];
    assign _5982 = _5979 ? _6077 : _2172;
    assign _5971 = _5967[31:31];
    assign _5974 = _5971 ? _6077 : _2172;
    assign _5963 = _5959[31:31];
    assign _5966 = _5963 ? _6077 : _2172;
    assign _5955 = _5951[31:31];
    assign _5958 = _5955 ? _6077 : _2172;
    assign _5947 = _5943[31:31];
    assign _5950 = _5947 ? _6077 : _2172;
    assign _5939 = _5935[31:31];
    assign _5942 = _5939 ? _6077 : _2172;
    assign _5931 = _5927[31:31];
    assign _5934 = _5931 ? _6077 : _2172;
    assign _5923 = _5919[31:31];
    assign _5926 = _5923 ? _6077 : _2172;
    assign _5915 = _97[7:0];
    assign _5899 = _5896[30:0];
    assign _5895 = _5782 - _5890;
    assign _5238 = 27'b000000000000000000000000000;
    assign _5240 = 27'b000000000000000000000000001;
    assign _5241 = ts_hi_m1_n - _5240;
    assign _5235 = 5'b11111;
    assign _5234 = ts_reg[4:0];
    assign _5236 = _5234 == _5235;
    assign _5242 = _5236 ? _5241 : ts_hi_m1_n;
    assign _64 = _5242;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            ts_hi_m1_n <= _5238;
        else
            ts_hi_m1_n <= _64;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5892 = ts_reg[31:5];
    assign _5889 = { _5887,
                     gnd };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5278 <= _1912;
        else
            _5278 <= x_o46;
    end
    assign _5270 = _5259 ? _5261 : x_v46;
    assign _5271 = _5254 ? _4022 : _5270;
    assign _5266 = _5259 ? _5261 : x_v46;
    assign _5267 = _5254 ? _4022 : _5266;
    assign _5268 = f_late ? _5267 : x_v46;
    assign _5261 = x_v46 + _4022;
    assign _5257 = x_v46 == _4106;
    assign _5258 = ~ _5257;
    assign _5255 = x_v38[0:0];
    assign _5259 = _5255 & _5258;
    assign _5262 = _5259 ? _5261 : x_v46;
    assign _5252 = x_v38[0:0];
    assign _5253 = ~ _5252;
    assign _5250 = f_changed[0:0];
    assign _5249 = f_chg_now[0:0];
    assign _5251 = _5249 & _5250;
    assign _5254 = _5251 & _5253;
    assign _5264 = _5254 ? _4022 : _5262;
    assign _5248 = x_v0 == _4152;
    assign _5265 = _5248 ? _5264 : x_v46;
    assign _5246 = x_v0 == _2200;
    assign _5269 = _5246 ? _5268 : _5265;
    assign _5244 = x_v0 == _2199;
    assign _5272 = _5244 ? _5271 : _5269;
    assign _65 = _5272;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o46 <= _1912;
        else
            x_o46 <= _65;
    end
    assign _5279 = _560 ? _5278 : x_o46;
    assign x_v46 = _5279;
    assign _5880 = x_v38[0:0];
    assign _5882 = _5880 ? x_v46 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5312 <= _1912;
        else
            _5312 <= x_o45;
    end
    assign _5304 = _5293 ? _5295 : x_v45;
    assign _5305 = _5288 ? _4022 : _5304;
    assign _5300 = _5293 ? _5295 : x_v45;
    assign _5301 = _5288 ? _4022 : _5300;
    assign _5302 = f_late ? _5301 : x_v45;
    assign _5295 = x_v45 + _4022;
    assign _5291 = x_v45 == _4106;
    assign _5292 = ~ _5291;
    assign _5289 = x_v38[1:1];
    assign _5293 = _5289 & _5292;
    assign _5296 = _5293 ? _5295 : x_v45;
    assign _5286 = x_v38[1:1];
    assign _5287 = ~ _5286;
    assign _5284 = f_changed[1:1];
    assign _5283 = f_chg_now[1:1];
    assign _5285 = _5283 & _5284;
    assign _5288 = _5285 & _5287;
    assign _5298 = _5288 ? _4022 : _5296;
    assign _5282 = x_v0 == _4152;
    assign _5299 = _5282 ? _5298 : x_v45;
    assign _5281 = x_v0 == _2200;
    assign _5303 = _5281 ? _5302 : _5299;
    assign _5280 = x_v0 == _2199;
    assign _5306 = _5280 ? _5305 : _5303;
    assign _67 = _5306;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o45 <= _1912;
        else
            x_o45 <= _67;
    end
    assign _5313 = _560 ? _5312 : x_o45;
    assign x_v45 = _5313;
    assign _5877 = x_v38[1:1];
    assign _5879 = _5877 ? x_v45 : _1912;
    assign _5883 = _5839 ? _5882 : _5879;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5346 <= _1912;
        else
            _5346 <= x_o44;
    end
    assign _5338 = _5327 ? _5329 : x_v44;
    assign _5339 = _5322 ? _4022 : _5338;
    assign _5334 = _5327 ? _5329 : x_v44;
    assign _5335 = _5322 ? _4022 : _5334;
    assign _5336 = f_late ? _5335 : x_v44;
    assign _5329 = x_v44 + _4022;
    assign _5325 = x_v44 == _4106;
    assign _5326 = ~ _5325;
    assign _5323 = x_v38[2:2];
    assign _5327 = _5323 & _5326;
    assign _5330 = _5327 ? _5329 : x_v44;
    assign _5320 = x_v38[2:2];
    assign _5321 = ~ _5320;
    assign _5318 = f_changed[2:2];
    assign _5317 = f_chg_now[2:2];
    assign _5319 = _5317 & _5318;
    assign _5322 = _5319 & _5321;
    assign _5332 = _5322 ? _4022 : _5330;
    assign _5316 = x_v0 == _4152;
    assign _5333 = _5316 ? _5332 : x_v44;
    assign _5315 = x_v0 == _2200;
    assign _5337 = _5315 ? _5336 : _5333;
    assign _5314 = x_v0 == _2199;
    assign _5340 = _5314 ? _5339 : _5337;
    assign _69 = _5340;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o44 <= _1912;
        else
            x_o44 <= _69;
    end
    assign _5347 = _560 ? _5346 : x_o44;
    assign x_v44 = _5347;
    assign _5873 = x_v38[2:2];
    assign _5875 = _5873 ? x_v44 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5380 <= _1912;
        else
            _5380 <= x_o43;
    end
    assign _5372 = _5361 ? _5363 : x_v43;
    assign _5373 = _5356 ? _4022 : _5372;
    assign _5368 = _5361 ? _5363 : x_v43;
    assign _5369 = _5356 ? _4022 : _5368;
    assign _5370 = f_late ? _5369 : x_v43;
    assign _5363 = x_v43 + _4022;
    assign _5359 = x_v43 == _4106;
    assign _5360 = ~ _5359;
    assign _5357 = x_v38[3:3];
    assign _5361 = _5357 & _5360;
    assign _5364 = _5361 ? _5363 : x_v43;
    assign _5354 = x_v38[3:3];
    assign _5355 = ~ _5354;
    assign _5352 = f_changed[3:3];
    assign _5351 = f_chg_now[3:3];
    assign _5353 = _5351 & _5352;
    assign _5356 = _5353 & _5355;
    assign _5366 = _5356 ? _4022 : _5364;
    assign _5350 = x_v0 == _4152;
    assign _5367 = _5350 ? _5366 : x_v43;
    assign _5349 = x_v0 == _2200;
    assign _5371 = _5349 ? _5370 : _5367;
    assign _5348 = x_v0 == _2199;
    assign _5374 = _5348 ? _5373 : _5371;
    assign _71 = _5374;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o43 <= _1912;
        else
            x_o43 <= _71;
    end
    assign _5381 = _560 ? _5380 : x_o43;
    assign x_v43 = _5381;
    assign _5870 = x_v38[3:3];
    assign _5872 = _5870 ? x_v43 : _1912;
    assign _5876 = _5842 ? _5875 : _5872;
    assign _5884 = _5841 ? _5883 : _5876;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5414 <= _1912;
        else
            _5414 <= x_o42;
    end
    assign _5406 = _5395 ? _5397 : x_v42;
    assign _5407 = _5390 ? _4022 : _5406;
    assign _5402 = _5395 ? _5397 : x_v42;
    assign _5403 = _5390 ? _4022 : _5402;
    assign _5404 = f_late ? _5403 : x_v42;
    assign _5397 = x_v42 + _4022;
    assign _5393 = x_v42 == _4106;
    assign _5394 = ~ _5393;
    assign _5391 = x_v38[4:4];
    assign _5395 = _5391 & _5394;
    assign _5398 = _5395 ? _5397 : x_v42;
    assign _5388 = x_v38[4:4];
    assign _5389 = ~ _5388;
    assign _5386 = f_changed[4:4];
    assign _5385 = f_chg_now[4:4];
    assign _5387 = _5385 & _5386;
    assign _5390 = _5387 & _5389;
    assign _5400 = _5390 ? _4022 : _5398;
    assign _5384 = x_v0 == _4152;
    assign _5401 = _5384 ? _5400 : x_v42;
    assign _5383 = x_v0 == _2200;
    assign _5405 = _5383 ? _5404 : _5401;
    assign _5382 = x_v0 == _2199;
    assign _5408 = _5382 ? _5407 : _5405;
    assign _73 = _5408;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o42 <= _1912;
        else
            x_o42 <= _73;
    end
    assign _5415 = _560 ? _5414 : x_o42;
    assign x_v42 = _5415;
    assign _5865 = x_v38[4:4];
    assign _5867 = _5865 ? x_v42 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5448 <= _1912;
        else
            _5448 <= x_o41;
    end
    assign _5440 = _5429 ? _5431 : x_v41;
    assign _5441 = _5424 ? _4022 : _5440;
    assign _5436 = _5429 ? _5431 : x_v41;
    assign _5437 = _5424 ? _4022 : _5436;
    assign _5438 = f_late ? _5437 : x_v41;
    assign _5431 = x_v41 + _4022;
    assign _5427 = x_v41 == _4106;
    assign _5428 = ~ _5427;
    assign _5425 = x_v38[5:5];
    assign _5429 = _5425 & _5428;
    assign _5432 = _5429 ? _5431 : x_v41;
    assign _5422 = x_v38[5:5];
    assign _5423 = ~ _5422;
    assign _5420 = f_changed[5:5];
    assign _5419 = f_chg_now[5:5];
    assign _5421 = _5419 & _5420;
    assign _5424 = _5421 & _5423;
    assign _5434 = _5424 ? _4022 : _5432;
    assign _5418 = x_v0 == _4152;
    assign _5435 = _5418 ? _5434 : x_v41;
    assign _5417 = x_v0 == _2200;
    assign _5439 = _5417 ? _5438 : _5435;
    assign _5416 = x_v0 == _2199;
    assign _5442 = _5416 ? _5441 : _5439;
    assign _75 = _5442;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o41 <= _1912;
        else
            x_o41 <= _75;
    end
    assign _5449 = _560 ? _5448 : x_o41;
    assign x_v41 = _5449;
    assign _5862 = x_v38[5:5];
    assign _5864 = _5862 ? x_v41 : _1912;
    assign _5868 = _5846 ? _5867 : _5864;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5482 <= _1912;
        else
            _5482 <= x_o40;
    end
    assign _5474 = _5463 ? _5465 : x_v40;
    assign _5475 = _5458 ? _4022 : _5474;
    assign _5470 = _5463 ? _5465 : x_v40;
    assign _5471 = _5458 ? _4022 : _5470;
    assign _5472 = f_late ? _5471 : x_v40;
    assign _5465 = x_v40 + _4022;
    assign _5461 = x_v40 == _4106;
    assign _5462 = ~ _5461;
    assign _5459 = x_v38[6:6];
    assign _5463 = _5459 & _5462;
    assign _5466 = _5463 ? _5465 : x_v40;
    assign _5456 = x_v38[6:6];
    assign _5457 = ~ _5456;
    assign _5454 = f_changed[6:6];
    assign _5453 = f_chg_now[6:6];
    assign _5455 = _5453 & _5454;
    assign _5458 = _5455 & _5457;
    assign _5468 = _5458 ? _4022 : _5466;
    assign _5452 = x_v0 == _4152;
    assign _5469 = _5452 ? _5468 : x_v40;
    assign _5451 = x_v0 == _2200;
    assign _5473 = _5451 ? _5472 : _5469;
    assign _5450 = x_v0 == _2199;
    assign _5476 = _5450 ? _5475 : _5473;
    assign _77 = _5476;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o40 <= _1912;
        else
            x_o40 <= _77;
    end
    assign _5483 = _560 ? _5482 : x_o40;
    assign x_v40 = _5483;
    assign _5858 = x_v38[6:6];
    assign _5860 = _5858 ? x_v40 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5516 <= _1912;
        else
            _5516 <= x_o39;
    end
    assign _5508 = _5497 ? _5499 : x_v39;
    assign _5509 = _5492 ? _4022 : _5508;
    assign _5504 = _5497 ? _5499 : x_v39;
    assign _5505 = _5492 ? _4022 : _5504;
    assign _5506 = f_late ? _5505 : x_v39;
    assign _5499 = x_v39 + _4022;
    assign _5495 = x_v39 == _4106;
    assign _5496 = ~ _5495;
    assign _5493 = x_v38[7:7];
    assign _5497 = _5493 & _5496;
    assign _5500 = _5497 ? _5499 : x_v39;
    assign _5490 = x_v38[7:7];
    assign _5491 = ~ _5490;
    assign _5488 = f_changed[7:7];
    assign _5487 = f_chg_now[7:7];
    assign _5489 = _5487 & _5488;
    assign _5492 = _5489 & _5491;
    assign _5502 = _5492 ? _4022 : _5500;
    assign _5486 = x_v0 == _4152;
    assign _5503 = _5486 ? _5502 : x_v39;
    assign _5485 = x_v0 == _2200;
    assign _5507 = _5485 ? _5506 : _5503;
    assign _5484 = x_v0 == _2199;
    assign _5510 = _5484 ? _5509 : _5507;
    assign _79 = _5510;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o39 <= _1912;
        else
            x_o39 <= _79;
    end
    assign _5517 = _560 ? _5516 : x_o39;
    assign x_v39 = _5517;
    assign _5855 = x_v38[7:7];
    assign _5857 = _5855 ? x_v39 : _1912;
    assign _5861 = _5849 ? _5860 : _5857;
    assign _5869 = _5848 ? _5868 : _5861;
    assign _5885 = _5845 ? _5884 : _5869;
    assign _5850 = _1361[7:7];
    assign _5849 = _1361[6:6];
    assign _5851 = _5849 | _5850;
    assign _5847 = _1361[5:5];
    assign _5846 = _1361[4:4];
    assign _5848 = _5846 | _5847;
    assign _5852 = _5848 | _5851;
    assign _5843 = _1361[3:3];
    assign _5842 = _1361[2:2];
    assign _5844 = _5842 | _5843;
    assign _5840 = _1361[1:1];
    assign _5839 = _1361[0:0];
    assign _5841 = _5839 | _5840;
    assign _5845 = _5841 | _5844;
    assign _5853 = _5845 | _5852;
    assign _5886 = _5853 ? _5885 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5549 <= _1912;
        else
            _5549 <= x_o29;
    end
    assign _5541 = _5529 ? _5531 : f_age0;
    assign _5542 = _5524 ? _4022 : _5541;
    assign _5537 = _5529 ? _5531 : f_age0;
    assign _5538 = _5524 ? _4022 : _5537;
    assign _5539 = f_late ? _5538 : _1912;
    assign _5531 = f_age0 + _4022;
    assign _5527 = f_age0 == _4106;
    assign _5528 = ~ _5527;
    assign _5525 = f_changed[0:0];
    assign _5529 = _5525 & _5528;
    assign _5532 = _5529 ? _5531 : f_age0;
    assign _5522 = f_changed[0:0];
    assign _5523 = ~ _5522;
    assign _5521 = f_chg_now[0:0];
    assign _5524 = _5521 & _5523;
    assign _5534 = _5524 ? _4022 : _5532;
    assign _5520 = x_v0 == _4152;
    assign _5535 = _5520 ? _5534 : f_age0;
    assign _5519 = x_v0 == _2200;
    assign _5540 = _5519 ? _5539 : _5535;
    assign _5518 = x_v0 == _2199;
    assign _5543 = _5518 ? _5542 : _5540;
    assign _81 = _5543;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o29 <= _1912;
        else
            x_o29 <= _81;
    end
    assign _5550 = _560 ? _5549 : x_o29;
    assign f_age0 = _5550;
    assign _5828 = f_watch[0:0];
    assign _5827 = f_changed[0:0];
    assign _5829 = _5827 & _5828;
    assign _5831 = _5829 ? f_age0 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5582 <= _1912;
        else
            _5582 <= x_o28;
    end
    assign _5574 = _5562 ? _5564 : f_age1;
    assign _5575 = _5557 ? _4022 : _5574;
    assign _5570 = _5562 ? _5564 : f_age1;
    assign _5571 = _5557 ? _4022 : _5570;
    assign _5572 = f_late ? _5571 : _1912;
    assign _5564 = f_age1 + _4022;
    assign _5560 = f_age1 == _4106;
    assign _5561 = ~ _5560;
    assign _5558 = f_changed[1:1];
    assign _5562 = _5558 & _5561;
    assign _5565 = _5562 ? _5564 : f_age1;
    assign _5555 = f_changed[1:1];
    assign _5556 = ~ _5555;
    assign _5554 = f_chg_now[1:1];
    assign _5557 = _5554 & _5556;
    assign _5567 = _5557 ? _4022 : _5565;
    assign _5553 = x_v0 == _4152;
    assign _5568 = _5553 ? _5567 : f_age1;
    assign _5552 = x_v0 == _2200;
    assign _5573 = _5552 ? _5572 : _5568;
    assign _5551 = x_v0 == _2199;
    assign _5576 = _5551 ? _5575 : _5573;
    assign _83 = _5576;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o28 <= _1912;
        else
            x_o28 <= _83;
    end
    assign _5583 = _560 ? _5582 : x_o28;
    assign f_age1 = _5583;
    assign _5823 = f_watch[1:1];
    assign _5822 = f_changed[1:1];
    assign _5824 = _5822 & _5823;
    assign _5826 = _5824 ? f_age1 : _1912;
    assign _5832 = _5826 < _5831;
    assign _5833 = _5832 ? _5831 : _5826;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5615 <= _1912;
        else
            _5615 <= x_o27;
    end
    assign _5607 = _5595 ? _5597 : f_age2;
    assign _5608 = _5590 ? _4022 : _5607;
    assign _5603 = _5595 ? _5597 : f_age2;
    assign _5604 = _5590 ? _4022 : _5603;
    assign _5605 = f_late ? _5604 : _1912;
    assign _5597 = f_age2 + _4022;
    assign _5593 = f_age2 == _4106;
    assign _5594 = ~ _5593;
    assign _5591 = f_changed[2:2];
    assign _5595 = _5591 & _5594;
    assign _5598 = _5595 ? _5597 : f_age2;
    assign _5588 = f_changed[2:2];
    assign _5589 = ~ _5588;
    assign _5587 = f_chg_now[2:2];
    assign _5590 = _5587 & _5589;
    assign _5600 = _5590 ? _4022 : _5598;
    assign _5586 = x_v0 == _4152;
    assign _5601 = _5586 ? _5600 : f_age2;
    assign _5585 = x_v0 == _2200;
    assign _5606 = _5585 ? _5605 : _5601;
    assign _5584 = x_v0 == _2199;
    assign _5609 = _5584 ? _5608 : _5606;
    assign _85 = _5609;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o27 <= _1912;
        else
            x_o27 <= _85;
    end
    assign _5616 = _560 ? _5615 : x_o27;
    assign f_age2 = _5616;
    assign _5816 = f_watch[2:2];
    assign _5815 = f_changed[2:2];
    assign _5817 = _5815 & _5816;
    assign _5819 = _5817 ? f_age2 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5648 <= _1912;
        else
            _5648 <= x_o26;
    end
    assign _5640 = _5628 ? _5630 : f_age3;
    assign _5641 = _5623 ? _4022 : _5640;
    assign _5636 = _5628 ? _5630 : f_age3;
    assign _5637 = _5623 ? _4022 : _5636;
    assign _5638 = f_late ? _5637 : _1912;
    assign _5630 = f_age3 + _4022;
    assign _5626 = f_age3 == _4106;
    assign _5627 = ~ _5626;
    assign _5624 = f_changed[3:3];
    assign _5628 = _5624 & _5627;
    assign _5631 = _5628 ? _5630 : f_age3;
    assign _5621 = f_changed[3:3];
    assign _5622 = ~ _5621;
    assign _5620 = f_chg_now[3:3];
    assign _5623 = _5620 & _5622;
    assign _5633 = _5623 ? _4022 : _5631;
    assign _5619 = x_v0 == _4152;
    assign _5634 = _5619 ? _5633 : f_age3;
    assign _5618 = x_v0 == _2200;
    assign _5639 = _5618 ? _5638 : _5634;
    assign _5617 = x_v0 == _2199;
    assign _5642 = _5617 ? _5641 : _5639;
    assign _87 = _5642;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o26 <= _1912;
        else
            x_o26 <= _87;
    end
    assign _5649 = _560 ? _5648 : x_o26;
    assign f_age3 = _5649;
    assign _5811 = f_watch[3:3];
    assign _5810 = f_changed[3:3];
    assign _5812 = _5810 & _5811;
    assign _5814 = _5812 ? f_age3 : _1912;
    assign _5820 = _5814 < _5819;
    assign _5821 = _5820 ? _5819 : _5814;
    assign _5834 = _5821 < _5833;
    assign _5835 = _5834 ? _5833 : _5821;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5681 <= _1912;
        else
            _5681 <= x_o25;
    end
    assign _5673 = _5661 ? _5663 : f_age4;
    assign _5674 = _5656 ? _4022 : _5673;
    assign _5669 = _5661 ? _5663 : f_age4;
    assign _5670 = _5656 ? _4022 : _5669;
    assign _5671 = f_late ? _5670 : _1912;
    assign _5663 = f_age4 + _4022;
    assign _5659 = f_age4 == _4106;
    assign _5660 = ~ _5659;
    assign _5657 = f_changed[4:4];
    assign _5661 = _5657 & _5660;
    assign _5664 = _5661 ? _5663 : f_age4;
    assign _5654 = f_changed[4:4];
    assign _5655 = ~ _5654;
    assign _5653 = f_chg_now[4:4];
    assign _5656 = _5653 & _5655;
    assign _5666 = _5656 ? _4022 : _5664;
    assign _5652 = x_v0 == _4152;
    assign _5667 = _5652 ? _5666 : f_age4;
    assign _5651 = x_v0 == _2200;
    assign _5672 = _5651 ? _5671 : _5667;
    assign _5650 = x_v0 == _2199;
    assign _5675 = _5650 ? _5674 : _5672;
    assign _89 = _5675;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o25 <= _1912;
        else
            x_o25 <= _89;
    end
    assign _5682 = _560 ? _5681 : x_o25;
    assign f_age4 = _5682;
    assign _5802 = f_watch[4:4];
    assign _5801 = f_changed[4:4];
    assign _5803 = _5801 & _5802;
    assign _5805 = _5803 ? f_age4 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5714 <= _1912;
        else
            _5714 <= x_o24;
    end
    assign _5706 = _5694 ? _5696 : f_age5;
    assign _5707 = _5689 ? _4022 : _5706;
    assign _5702 = _5694 ? _5696 : f_age5;
    assign _5703 = _5689 ? _4022 : _5702;
    assign _5704 = f_late ? _5703 : _1912;
    assign _5696 = f_age5 + _4022;
    assign _5692 = f_age5 == _4106;
    assign _5693 = ~ _5692;
    assign _5690 = f_changed[5:5];
    assign _5694 = _5690 & _5693;
    assign _5697 = _5694 ? _5696 : f_age5;
    assign _5687 = f_changed[5:5];
    assign _5688 = ~ _5687;
    assign _5686 = f_chg_now[5:5];
    assign _5689 = _5686 & _5688;
    assign _5699 = _5689 ? _4022 : _5697;
    assign _5685 = x_v0 == _4152;
    assign _5700 = _5685 ? _5699 : f_age5;
    assign _5684 = x_v0 == _2200;
    assign _5705 = _5684 ? _5704 : _5700;
    assign _5683 = x_v0 == _2199;
    assign _5708 = _5683 ? _5707 : _5705;
    assign _91 = _5708;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o24 <= _1912;
        else
            x_o24 <= _91;
    end
    assign _5715 = _560 ? _5714 : x_o24;
    assign f_age5 = _5715;
    assign _5797 = f_watch[5:5];
    assign _5796 = f_changed[5:5];
    assign _5798 = _5796 & _5797;
    assign _5800 = _5798 ? f_age5 : _1912;
    assign _5806 = _5800 < _5805;
    assign _5807 = _5806 ? _5805 : _5800;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5747 <= _1912;
        else
            _5747 <= x_o23;
    end
    assign _5739 = _5727 ? _5729 : f_age6;
    assign _5740 = _5722 ? _4022 : _5739;
    assign _5735 = _5727 ? _5729 : f_age6;
    assign _5736 = _5722 ? _4022 : _5735;
    assign _5737 = f_late ? _5736 : _1912;
    assign _5729 = f_age6 + _4022;
    assign _5725 = f_age6 == _4106;
    assign _5726 = ~ _5725;
    assign _5723 = f_changed[6:6];
    assign _5727 = _5723 & _5726;
    assign _5730 = _5727 ? _5729 : f_age6;
    assign _5720 = f_changed[6:6];
    assign _5721 = ~ _5720;
    assign _5719 = f_chg_now[6:6];
    assign _5722 = _5719 & _5721;
    assign _5732 = _5722 ? _4022 : _5730;
    assign _5718 = x_v0 == _4152;
    assign _5733 = _5718 ? _5732 : f_age6;
    assign _5717 = x_v0 == _2200;
    assign _5738 = _5717 ? _5737 : _5733;
    assign _5716 = x_v0 == _2199;
    assign _5741 = _5716 ? _5740 : _5738;
    assign _93 = _5741;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o23 <= _1912;
        else
            x_o23 <= _93;
    end
    assign _5748 = _560 ? _5747 : x_o23;
    assign f_age6 = _5748;
    assign _5790 = f_watch[6:6];
    assign _5789 = f_changed[6:6];
    assign _5791 = _5789 & _5790;
    assign _5793 = _5791 ? f_age6 : _1912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5780 <= _1912;
        else
            _5780 <= x_o22;
    end
    assign _5772 = _5760 ? _5762 : f_age7;
    assign _5773 = _5755 ? _4022 : _5772;
    assign _5768 = _5760 ? _5762 : f_age7;
    assign _5769 = _5755 ? _4022 : _5768;
    assign _5770 = f_late ? _5769 : _1912;
    assign _5762 = f_age7 + _4022;
    assign _5758 = f_age7 == _4106;
    assign _5759 = ~ _5758;
    assign _5756 = f_changed[7:7];
    assign _5760 = _5756 & _5759;
    assign _5763 = _5760 ? _5762 : f_age7;
    assign _5753 = f_changed[7:7];
    assign _5754 = ~ _5753;
    assign _5752 = f_chg_now[7:7];
    assign _5755 = _5752 & _5754;
    assign _5765 = _5755 ? _4022 : _5763;
    assign _5751 = x_v0 == _4152;
    assign _5766 = _5751 ? _5765 : f_age7;
    assign _5750 = x_v0 == _2200;
    assign _5771 = _5750 ? _5770 : _5766;
    assign _5749 = x_v0 == _2199;
    assign _5774 = _5749 ? _5773 : _5771;
    assign _95 = _5774;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o22 <= _1912;
        else
            x_o22 <= _95;
    end
    assign _5781 = _560 ? _5780 : x_o22;
    assign f_age7 = _5781;
    assign _5785 = f_watch[7:7];
    assign _5784 = f_changed[7:7];
    assign _5786 = _5784 & _5785;
    assign _5788 = _5786 ? f_age7 : _1912;
    assign _5794 = _5788 < _5793;
    assign _5795 = _5794 ? _5793 : _5788;
    assign _5808 = _5795 < _5807;
    assign _5809 = _5808 ? _5807 : _5795;
    assign _5836 = _5809 < _5835;
    assign _5837 = _5836 ? _5835 : _5809;
    assign _5838 = f_unexp_now ? _5837 : _1912;
    assign _5887 = f_amb_now ? _5886 : _5838;
    assign _5888 = { gnd,
                     _5887 };
    assign _5890 = _560 ? _5889 : _5888;
    assign _5782 = ts_reg[4:0];
    assign _5891 = _5782 < _5890;
    assign _5894 = _5891 ? ts_hi_m1 : _5892;
    assign _5896 = { _5894,
                     _5895 };
    assign _5897 = _5896[31:31];
    assign _5898 = _560 ? f_slot : _5897;
    assign _5900 = { _5898,
                     _5899,
                     x_v2,
                     _3672,
                     f_pins_s };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5903 <= _4151;
        else
            _5903 <= _5900;
    end
    assign _97 = _5903;
    assign _5914 = _97[15:10];
    assign _5912 = { _3618,
                     _3618 };
    assign _3609 = { gnd,
                     f_cmp_no };
    assign _3610 = f_cmp_fire ? _3609 : f_winner;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3613 <= _4134;
        else
            _3613 <= _3610;
    end
    assign _5913 = _3613 & _5912;
    assign _3670 = { _3660,
                     f_unexp_now };
    assign _3672 = f_amb_now ? _4134 : _3670;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3675 <= _4134;
        else
            _3675 <= _3672;
    end
    assign _5916 = { _3618,
                     _3931,
                     _3675,
                     _5913,
                     _5914,
                     _5915 };
    assign _5918 = { _5916,
                     _2215 };
    assign _5919 = _5911 ^ _5918;
    assign _5920 = _5919[30:0];
    assign _5922 = { _5920,
                     _1904 };
    assign _5927 = _5922 ^ _5926;
    assign _5928 = _5927[30:0];
    assign _5930 = { _5928,
                     _1904 };
    assign _5935 = _5930 ^ _5934;
    assign _5936 = _5935[30:0];
    assign _5938 = { _5936,
                     _1904 };
    assign _5943 = _5938 ^ _5942;
    assign _5944 = _5943[30:0];
    assign _5946 = { _5944,
                     _1904 };
    assign _5951 = _5946 ^ _5950;
    assign _5952 = _5951[30:0];
    assign _5954 = { _5952,
                     _1904 };
    assign _5959 = _5954 ^ _5958;
    assign _5960 = _5959[30:0];
    assign _5962 = { _5960,
                     _1904 };
    assign _5967 = _5962 ^ _5966;
    assign _5968 = _5967[30:0];
    assign _5970 = { _5968,
                     _1904 };
    assign _5975 = _5970 ^ _5974;
    assign _5976 = _5975[30:0];
    assign _5978 = { _5976,
                     _1904 };
    assign _5983 = _5978 ^ _5982;
    assign _5984 = _5983[30:0];
    assign _5986 = { _5984,
                     _1904 };
    assign _5991 = _5986 ^ _5990;
    assign _5992 = _5991[30:0];
    assign _5994 = { _5992,
                     _1904 };
    assign _5999 = _5994 ^ _5998;
    assign _6000 = _5999[30:0];
    assign _6002 = { _6000,
                     _1904 };
    assign _6007 = _6002 ^ _6006;
    assign _6008 = _6007[30:0];
    assign _6010 = { _6008,
                     _1904 };
    assign _6015 = _6010 ^ _6014;
    assign _6016 = _6015[30:0];
    assign _6018 = { _6016,
                     _1904 };
    assign _6023 = _6018 ^ _6022;
    assign _6024 = _6023[30:0];
    assign _6026 = { _6024,
                     _1904 };
    assign _6031 = _6026 ^ _6030;
    assign _6032 = _6031[30:0];
    assign _6034 = { _6032,
                     _1904 };
    assign _6039 = _6034 ^ _6038;
    assign _6040 = _6039[30:0];
    assign _6042 = { _6040,
                     _1904 };
    assign _6047 = _6042 ^ _6046;
    assign _6048 = _6047[30:0];
    assign _6050 = { _6048,
                     _1904 };
    assign _6055 = _6050 ^ _6054;
    assign _6056 = _6055[30:0];
    assign _6058 = { _6056,
                     _1904 };
    assign _6063 = _6058 ^ _6062;
    assign _6064 = _6063[30:0];
    assign _6066 = { _6064,
                     _1904 };
    assign _6071 = _6066 ^ _6070;
    assign _6072 = _6071[30:0];
    assign _6074 = { _6072,
                     _1904 };
    assign _6079 = _6074 ^ _6078;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3931 <= _1904;
        else
            _3931 <= f_viol_now;
    end
    assign _3615 = _2095 | f_cmp_fire;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3618 <= _1904;
        else
            _3618 <= _3615;
    end
    assign _5908 = _3618 | _3931;
    assign _6080 = _5908 ? _6079 : _5911;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5906 <= _1904;
        else
            _5906 <= f_start_ok;
    end
    assign _5907 = f_start_ok | _5906;
    assign _6082 = _5907 ? _2172 : _6080;
    assign _98 = _6082;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5911 <= _2172;
        else
            _5911 <= _98;
    end
    assign _99 = _5911;
    assign _11693 = _99[7:0];
    assign _11692 = _2266[2:0];
    always @* begin
        case (_11692)
        0:
            _11699 = _11693;
        1:
            _11699 = _11694;
        2:
            _11699 = _11695;
        3:
            _11699 = _11696;
        4:
            _11699 = _11698;
        5:
            _11699 = _1247;
        6:
            _11699 = _3435;
        default:
            _11699 = _1150;
        endcase
    end
    assign _11689 = 3'b000;
    assign _11690 = { _11689,
                      _8010 };
    assign _11688 = { _11689,
                      _8013 };
    assign _11686 = { _11689,
                      _8016 };
    assign _11684 = { _11689,
                      _8019 };
    assign _11682 = { _11689,
                      _8022 };
    assign _11680 = { _11689,
                      _8025 };
    assign _11678 = { _11689,
                      _8028 };
    assign _11676 = { _11689,
                      _8031 };
    assign _11674 = _2266[2:0];
    always @* begin
        case (_11674)
        0:
            _11691 = _11676;
        1:
            _11691 = _11678;
        2:
            _11691 = _11680;
        3:
            _11691 = _11682;
        4:
            _11691 = _11684;
        5:
            _11691 = _11686;
        6:
            _11691 = _11688;
        default:
            _11691 = _11690;
        endcase
    end
    assign _11673 = _2266[3:3];
    assign _11700 = _11673 ? _11699 : _11691;
    assign _100 = _2260;
    assign _11670 = { _11689,
                      _8069 };
    assign _11668 = _101[15:8];
    assign _101 = _6085;
    assign _11667 = _101[7:0];
    assign _6089 = f_slot ? x_o16 : x_v16;
    assign _102 = _6089;
    assign _11665 = _103[23:20];
    assign _11666 = { _1912,
                      _11665 };
    assign _11663 = _103[19:12];
    assign _11661 = _103[11:8];
    assign _11662 = { _1912,
                      _11661 };
    assign _6090 = { _2413,
                     _2341 };
    assign _103 = _6090;
    assign _11659 = _103[7:0];
    assign _11658 = _110[39:32];
    assign _11657 = _110[31:24];
    assign _11656 = _110[23:16];
    assign _11655 = _110[15:8];
    assign _6134 = 8'b00000001;
    assign _6135 = _6129 + _6134;
    assign _6131 = _6129 == _2206;
    assign _6132 = ~ _6131;
    assign _6123 = ~ g_rx_push_0;
    assign _6120 = _2909 == _11689;
    assign _6121 = ~ _6120;
    assign _6117 = _2326 | _1159;
    assign _6114 = ~ _2872;
    assign _6115 = _4978 & _6114;
    assign _6116 = _6115 & _2316;
    assign _6118 = _6116 & _6117;
    assign _6122 = _6118 & _6121;
    assign _6124 = _6122 & _6123;
    assign _6113 = _6109 & _6112;
    assign _6125 = _6113 | _6124;
    assign _6126 = _6125 | _155;
    assign _6133 = _6126 & _6132;
    assign _6136 = _6133 ? _6135 : _6129;
    assign _6138 = _6093 ? _2208 : _6136;
    assign _104 = _6138;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6129 <= _2208;
        else
            _6129 <= _104;
    end
    assign _6186 = _6180 + _6134;
    assign _6182 = _6180 == _2206;
    assign _6183 = ~ _6182;
    assign _6174 = ~ g_rx_push;
    assign _6171 = _3274 == _11689;
    assign _6172 = ~ _6171;
    assign _6168 = _2398 | _1193;
    assign _6165 = ~ _3237;
    assign _6166 = _4924 & _6165;
    assign _6167 = _6166 & _2388;
    assign _6169 = _6167 & _6168;
    assign _6173 = _6169 & _6172;
    assign _6175 = _6173 & _6174;
    assign _6112 = _6097 ? _6111 : _1100;
    assign _6163 = _6160 & _6112;
    assign _6164 = _6162 | _6163;
    assign _6176 = _6164 | _6175;
    assign _6177 = _6176 | _154;
    assign _6184 = _6177 & _6183;
    assign _6187 = _6184 ? _6186 : _6180;
    assign _6189 = _6093 ? _2208 : _6187;
    assign _105 = _6189;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6180 <= _2208;
        else
            _6180 <= _105;
    end
    assign _6232 = _6226 + _6134;
    assign _6228 = _6226 == _2206;
    assign _6229 = ~ _6228;
    assign _6222 = _6219 & _1100;
    assign _6223 = _6221 | _6222;
    assign _6230 = _6223 & _6229;
    assign _6233 = _6230 ? _6232 : _6226;
    assign _6235 = _6093 ? _2208 : _6233;
    assign _106 = _6235;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6226 <= _2208;
        else
            _6226 <= _106;
    end
    assign _6245 = _6239 + _6134;
    assign _6241 = _6239 == _2206;
    assign _6242 = ~ _6241;
    assign _6243 = _6236 & _6242;
    assign _6246 = _6243 ? _6245 : _6239;
    assign _6248 = _6093 ? _2208 : _6246;
    assign _107 = _6248;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6239 <= _2208;
        else
            _6239 <= _107;
    end
    assign _6285 = _6279 + _6134;
    assign _6281 = _6279 == _2206;
    assign _6282 = ~ _6281;
    assign _6276 = f_cov_drop | _6275;
    assign _6283 = _6276 & _6282;
    assign _6286 = _6283 ? _6285 : _6279;
    assign _6259 = _2183[5:5];
    assign _6258 = _6256 == _1912;
    assign _6260 = _6258 ? _6259 : _1904;
    assign _6261 = _6254 ? _6260 : _1904;
    assign _108 = _6261;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6093 <= _1904;
        else
            _6093 <= _108;
    end
    assign _6288 = _6093 ? _2208 : _6286;
    assign _109 = _6288;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6279 <= _2208;
        else
            _6279 <= _109;
    end
    assign _6289 = { _6279,
                     _6239,
                     _6226,
                     _6180,
                     _6129 };
    assign _110 = _6289;
    assign _11654 = _110[7:0];
    assign _11653 = _2266[3:0];
    always @* begin
        case (_11653)
        0:
            _11671 = _11654;
        1:
            _11671 = _11655;
        2:
            _11671 = _11656;
        3:
            _11671 = _11657;
        4:
            _11671 = _11658;
        5:
            _11671 = _11659;
        6:
            _11671 = _11662;
        7:
            _11671 = _11663;
        8:
            _11671 = _11666;
        9:
            _11671 = _102;
        10:
            _11671 = _11667;
        11:
            _11671 = _11668;
        12:
            _11671 = _11670;
        13:
            _11671 = _608;
        14:
            _11671 = _588;
        default:
            _11671 = _100;
        endcase
    end
    assign _11649 = 5'b00000;
    assign _11650 = { _11649,
                      _1215 };
    assign _111 = _2364;
    assign _11648 = { _11689,
                      _3945 };
    assign _11645 = _3934[4:0];
    assign _11643 = _3934[5:5];
    assign _11646 = { _11643,
                      _4134,
                      _11645 };
    assign _11642 = 8'b01000000;
    assign _11641 = 8'b00100000;
    assign _11640 = 8'b00100100;
    assign _11639 = 8'b00000101;
    assign _6359 = _6340 | _6358;
    assign _6322 = _6321 & f_tx_empty;
    assign _6360 = _6322 | _6359;
    assign _6365 = _6360 ? _5226 : _6363;
    assign _6367 = _5176 ? _1904 : _6365;
    assign _112 = _6367;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6363 <= _1904;
        else
            _6363 <= _112;
    end
    assign _113 = _6363;
    assign _6383 = _6321 & _6382;
    assign _6388 = _6383 ? _5226 : _6386;
    assign _6390 = _5176 ? _1904 : _6388;
    assign _114 = _6390;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6386 <= _1904;
        else
            _6386 <= _114;
    end
    assign _115 = _6386;
    assign _116 = f_sweeping;
    assign _117 = f_image_valid;
    assign _11638 = { _117,
                      _116,
                      _115,
                      _113,
                      _1912 };
    assign _6396 = _2266[3:0];
    assign _6398 = _6396 == _4028;
    assign _6399 = _6398 ? _2183 : _3439;
    assign _6400 = _6395 ? _6399 : _3439;
    assign _118 = _6400;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3439 <= _2208;
        else
            _3439 <= _118;
    end
    assign _6401 = _2266[3:0];
    assign _6403 = _6401 == _4022;
    assign _6404 = _6403 ? _2183 : _3442;
    assign _6405 = _6395 ? _6404 : _3442;
    assign _119 = _6405;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3442 <= _2208;
        else
            _3442 <= _119;
    end
    assign _6406 = _2266[3:0];
    assign _6408 = _6406 == _1912;
    assign _6409 = _6408 ? _2183 : _3445;
    assign _6410 = _6395 ? _6409 : _3445;
    assign _120 = _6410;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3445 <= _2208;
        else
            _3445 <= _120;
    end
    assign _11636 = _2266[3:0];
    always @* begin
        case (_11636)
        0:
            _11651 = _3445;
        1:
            _11651 = _3442;
        2:
            _11651 = _3439;
        3:
            _11651 = _11638;
        4:
            _11651 = _11639;
        5:
            _11651 = _11640;
        6:
            _11651 = _11641;
        7:
            _11651 = _11642;
        8:
            _11651 = _11208;
        9:
            _11651 = _11216;
        10:
            _11651 = _11224;
        11:
            _11651 = _11232;
        12:
            _11651 = _11646;
        13:
            _11651 = _11648;
        14:
            _11651 = _111;
        default:
            _11651 = _11650;
        endcase
    end
    assign _11634 = _123[15:8];
    assign _6445 = 3'b001;
    assign _6446 = _6444 ? _6445 : _6417;
    assign _6414 = 3'b010;
    assign _6416 = f_lane0_out ? _5190 : _6414;
    assign _6417 = _4960 ? _6416 : _6413;
    assign _6447 = _2791 ? _6446 : _6417;
    assign _6449 = _2858 ? _11689 : _6447;
    assign _6451 = _4978 ? _11689 : _6449;
    assign _121 = _6451;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6413 <= _11689;
        else
            _6413 <= _121;
    end
    assign _6494 = { _1159,
                     _1167,
                     _1175,
                     _1183,
                     gnd,
                     _6413 };
    assign _6487 = _6485 ? _6445 : _6458;
    assign _6457 = f_lane1_out ? _5190 : _6414;
    assign _6458 = _4906 ? _6457 : _6454;
    assign _6488 = _3156 ? _6487 : _6458;
    assign _6490 = _3223 ? _11689 : _6488;
    assign _6492 = _4924 ? _11689 : _6490;
    assign _122 = _6492;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6454 <= _11689;
        else
            _6454 <= _122;
    end
    assign _6493 = { _1193,
                     _1201,
                     _1222,
                     _1239,
                     gnd,
                     _6454 };
    assign _6495 = { _6493,
                     _6494 };
    assign _123 = _6495;
    assign _11633 = _123[7:0];
    assign _11632 = _6501[23:16];
    assign _11631 = _6501[15:8];
    assign _6511 = _126[31:8];
    assign _6508 = 16'b0000000000001000;
    assign _6509 = _2266 == _6508;
    assign _6506 = _2167 == _11689;
    assign _6504 = _2159 & _2164;
    assign _6507 = _6504 & _6506;
    assign _6510 = _6507 & _6509;
    assign _6512 = _6510 ? _6511 : _6501;
    assign _6513 = _6503 ? _6512 : _6501;
    assign _6514 = _6498 ? _6513 : _6501;
    assign _124 = _6514;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6501 <= _613;
        else
            _6501 <= _124;
    end
    assign _11630 = _6501[7:0];
    assign _6515 = 32'b00000000000000000000000000000001;
    assign _6516 = ts_reg + _6515;
    assign _125 = _6516;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            ts_reg <= _2172;
        else
            ts_reg <= _125;
    end
    assign _126 = ts_reg;
    assign _11629 = _126[7:0];
    assign _3606 = f_slot ? x_o2 : x_v2;
    assign _127 = _3606;
    assign _11628 = { _4134,
                      _127 };
    assign _6616 = _6612 ? _6604 : _6615;
    assign _6618 = _5176 ? _11689 : _6616;
    assign _128 = _6618;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6615 <= _11689;
        else
            _6615 <= _128;
    end
    assign _129 = _6615;
    assign _6611 = ~ _6610;
    assign _6601 = _6542 ? _6445 : _6414;
    assign _6597 = 3'b011;
    assign _6598 = _6570 ? _6597 : _5190;
    assign _6602 = _6562 ? _6601 : _6598;
    assign _6593 = 3'b101;
    assign _6592 = 3'b110;
    assign _6594 = _6582 ? _6593 : _6592;
    assign _6595 = _6587 ? _6594 : _5187;
    assign _6603 = _6578 ? _6602 : _6595;
    assign _6586 = _6585 & _6097;
    assign _6579 = _2286 | _2236;
    assign _6580 = _6579 | _6550;
    assign _6581 = _6580 | _3348;
    assign _6582 = f_sweeping & _6581;
    assign _6587 = _6582 | _6586;
    assign _6588 = _6587 | _3359;
    assign _6572 = _4213 & _2100;
    assign _6573 = ~ _6572;
    assign _6571 = f_image_valid & _4211;
    assign _6574 = _6571 & _6573;
    assign _6575 = ~ _6574;
    assign _6576 = _4169 & _6575;
    assign _6568 = _6565[1:1];
    assign _6569 = _6568 & _2399;
    assign _6626 = _2266[5:5];
    assign _6628 = _6626 == _1904;
    assign _6630 = _6628 ? _2199 : _4134;
    assign _6623 = _2266[5:5];
    assign _6625 = _6623 == _5226;
    assign _6632 = _6625 ? _2200 : _6630;
    assign _6633 = _6621 ? _6632 : _4134;
    assign _130 = _6633;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6565 <= _4134;
        else
            _6565 <= _130;
    end
    assign _6566 = _6565[0:0];
    assign _6567 = _6566 & _2327;
    assign _6570 = _6567 | _6569;
    assign _6577 = _6570 | _6576;
    assign _131 = _611;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tw_v <= _1904;
        else
            f_tw_v <= _131;
    end
    assign _6559 = _2236 | _6550;
    assign _6560 = _6559 & f_tw_v;
    assign _132 = f_s1_v;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_s2_v <= _1904;
        else
            f_s2_v <= _132;
    end
    assign _6555 = f_s1_v | f_s2_v;
    assign _6556 = _6555 | f_wt_v;
    assign _6554 = _2236 & _568;
    assign _6557 = _6554 & _6556;
    assign _6552 = ~ _568;
    assign _6549 = _2167 == _6414;
    assign _6544 = _2151 == _11689;
    assign _6545 = _6498 & _6544;
    assign _6546 = _6545 & _2159;
    assign _6547 = _6546 & _2164;
    assign _6550 = _6547 & _6549;
    assign _2267 = _2266[1:0];
    assign _2269 = _2267 == _4152;
    assign _6636 = _2269 ? _5226 : _1904;
    assign _2169 = _2167 == _6414;
    assign _2170 = _2166 & _2169;
    assign _6637 = _2170 ? _6636 : _1904;
    assign _133 = _6637;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2236 <= _1904;
        else
            _2236 <= _133;
    end
    assign _6551 = _2236 | _6550;
    assign _6553 = _6551 & _6552;
    assign _6558 = _6553 | _6557;
    assign _6561 = _6558 | _6560;
    assign _6541 = ~ _568;
    assign _6650 = 16'b0000000001010010;
    assign _6651 = _2266 == _6650;
    assign _6647 = 16'b0000000001010001;
    assign _6648 = _2266 == _6647;
    assign _6645 = 16'b0000000001010000;
    assign _6646 = _2266 == _6645;
    assign _6649 = _6646 | _6648;
    assign _6652 = _6649 | _6651;
    assign _6653 = _5164 & _6652;
    assign _6656 = _6653 ? _5226 : _1904;
    assign _6641 = 14'b00000000010001;
    assign _6640 = _2266[15:2];
    assign _6642 = _6640 == _6641;
    assign _6638 = 16'b0000000001000011;
    assign _6639 = _2266 == _6638;
    assign _6643 = _6639 | _6642;
    assign _6644 = _5164 & _6643;
    assign _6658 = _6644 ? _5226 : _6656;
    assign _134 = _6658;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6539 <= _1904;
        else
            _6539 <= _134;
    end
    assign _6661 = 16'b0000000001001001;
    assign _6662 = _2266 == _6661;
    assign _6659 = 16'b0000000001001000;
    assign _6660 = _2266 == _6659;
    assign _6663 = _6660 | _6662;
    assign _6664 = _5164 & _6663;
    assign _6667 = _6664 ? _5226 : _1904;
    assign _135 = _6667;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6535 <= _1904;
        else
            _6535 <= _135;
    end
    assign _6520 = _2286 | _6519;
    assign _6524 = _6520 | _6523;
    assign _6528 = _6524 | _6527;
    assign _6532 = _6528 | _6531;
    assign _6536 = _6532 | _6535;
    assign _6540 = _6536 | _6539;
    assign _6542 = _6540 & _6541;
    assign _6562 = _6542 | _6561;
    assign _6578 = _6562 | _6577;
    assign _6589 = _6578 | _6588;
    assign _6604 = _6589 ? _6603 : _11689;
    assign _6606 = _6604 == _11689;
    assign _6607 = ~ _6606;
    assign _6612 = _6607 & _6611;
    assign _6669 = _6612 ? _5226 : _6610;
    assign _6671 = _5176 ? _1904 : _6669;
    assign _136 = _6671;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6610 <= _1904;
        else
            _6610 <= _136;
    end
    assign _137 = _6610;
    assign _138 = f_tx_empty;
    assign _6823 = _4222 ? _1904 : _6821;
    assign _6274 = ~ _609;
    assign _6673 = _2260 + _6134;
    assign _6674 = _611 ? _6673 : _2260;
    assign _6676 = _4222 ? _2208 : _6674;
    assign _139 = _6676;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2260 <= _2208;
        else
            _2260 <= _139;
    end
    assign _6683 = _2260 == _2206;
    assign _6685 = _6683 ? _5226 : tr_full;
    assign _609 = _608[6:6];
    assign _605 = ~ tr_full;
    assign _610 = _605 | _609;
    assign _598 = 24'b111111111111111111111111;
    assign _6679 = 24'b000000000000000000000001;
    assign _6678 = f_tr_gap + _6679;
    assign _6680 = _601 ? _6679 : _6678;
    assign _6681 = _570 ? _6680 : f_tr_gap;
    assign _140 = _6681;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tr_gap <= _613;
        else
            f_tr_gap <= _140;
    end
    assign _599 = f_tr_gap == _598;
    assign _594 = f_tr_first | _593;
    assign _600 = _594 | _599;
    assign _601 = _570 & _600;
    assign _611 = _601 & _610;
    assign _6686 = _611 ? _6685 : tr_full;
    assign _6688 = _4222 ? _1904 : _6686;
    assign _141 = _6688;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            tr_full <= _1904;
        else
            tr_full <= _141;
    end
    assign _6694 = _2266[3:0];
    assign _6696 = _6694 == _4100;
    assign _6691 = _2266[4:4];
    assign _6692 = ~ _6691;
    assign _6689 = _2266[5:5];
    assign _6690 = _5168 & _6689;
    assign _6693 = _6690 & _6692;
    assign _6697 = _6693 & _6696;
    assign _6698 = _6697 ? _2183 : _588;
    assign _142 = _6698;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _588 <= _2206;
        else
            _588 <= _142;
    end
    assign _585 = f_pins_c ^ _584;
    assign _589 = _585 & _588;
    assign _591 = _589 == _2208;
    assign _592 = ~ _591;
    assign _6700 = _570 ? _1904 : f_tr_first;
    assign _6702 = _4222 ? _5226 : _6700;
    assign _143 = _6702;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tr_first <= _1904;
        else
            f_tr_first <= _143;
    end
    assign _574 = ~ f_tr_first;
    assign _569 = ~ _568;
    assign _570 = f_tr_on & _569;
    assign _575 = _570 & _574;
    assign _593 = _575 & _592;
    assign _6273 = _593 & tr_full;
    assign _6275 = _6273 & _6274;
    assign _6271 = ~ _6270;
    assign _6264 = f_s1_v | f_wt_v;
    assign _1882 = 26'b00000000000000000000000000;
    assign _1877 = ~ f_in_compute;
    assign _1878 = { _1877,
                     _1877 };
    assign _1879 = { _1878,
                     _1878 };
    always @* begin
        case (f_winner)
        0:
            _1874 = f_adjage0;
        1:
            _1874 = f_adjage1;
        2:
            _1874 = f_adjage2;
        default:
            _1874 = f_adjage3;
        endcase
    end
    assign _1880 = _1874 & _1879;
    assign _6709 = _1892 == _1899;
    assign _6705 = _1892[12:0];
    assign _1889 = ~ f_in_compute;
    assign _1890 = { _1889,
                     _1889 };
    always @* begin
        case (f_winner)
        0:
            _1888 = _707;
        1:
            _1888 = _1405;
        2:
            _1888 = _1618;
        default:
            _1888 = _1887;
        endcase
    end
    assign _1891 = _1888 & _1890;
    always @* begin
        case (_1891)
        0:
            _1892 = f_clk0;
        1:
            _1892 = x_v9;
        2:
            _1892 = x_v8;
        default:
            _1892 = x_v8;
        endcase
    end
    assign _6704 = _1886 < _1892;
    assign _6707 = _6704 ? _1895 : _6705;
    assign _6710 = { f_cov_addr,
                     _6707,
                     _6709,
                     _1880 };
    assign _6711 = _6270 ? _6710 : f_wt_d;
    assign _144 = _6711;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_wt_d <= _1882;
        else
            f_wt_d <= _144;
    end
    assign _6712 = f_wt_d[25:18];
    assign _6713 = _625 ? _6712 : f_cov_addr;
    assign _145 = _6713;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_s1_addr <= _2208;
        else
            f_s1_addr <= _145;
    end
    assign _6811 = ~ _6810;
    assign f_cmp_no = _6811;
    assign _2124 = f_winner[0:0];
    assign _2125 = f_in_compute ? f_cmp_no : _2124;
    assign _2121 = f_slot ? _2120 : _2117;
    assign _2122 = _2114 + _2121;
    assign _2113 = f_slot ? _2112 : _2195;
    assign _2108 = { gnd,
                     x_v2 };
    assign _2114 = _2108 + _2113;
    assign _2106 = ~ f_in_compute;
    assign _2105 = f_winner[1:1];
    assign _2107 = _2105 & _2106;
    assign _2123 = _2107 ? _2122 : _2114;
    assign f_cov_addr = { _2123,
                          _2125 };
    assign _2130 = f_cov_addr == f_s1_addr;
    assign _6816 = ~ f_s1_v;
    assign _6812 = ~ _625;
    assign _6813 = f_wt_v & _6812;
    assign _624 = ~ f_s1_v;
    assign _625 = f_wt_v & _624;
    assign _6268 = ~ f_wt_v;
    assign _6269 = _6268 | _625;
    assign _6266 = _559[4:4];
    assign _6267 = _6265 & _6266;
    assign _6270 = _6267 & _6269;
    assign _6814 = _6270 | _6813;
    assign _147 = _6814;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_wt_v <= _1904;
        else
            f_wt_v <= _147;
    end
    assign _6815 = f_cov_fire | f_wt_v;
    assign _6817 = _6815 & _6816;
    assign _148 = _6817;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_s1_v <= _1904;
        else
            f_s1_v <= _148;
    end
    assign _2104 = f_cov_fire & f_s1_v;
    assign _2131 = _2104 & _2130;
    assign _6262 = ~ _2131;
    assign _6818 = _4222 ? _4213 : f_tr_on;
    assign _149 = _6818;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tr_on <= _1904;
        else
            f_tr_on <= _149;
    end
    assign _2102 = ~ f_tr_on;
    assign _2096 = _2095 | f_cmp_fire;
    assign _2101 = _2096 & _2100;
    assign f_cov_fire = _2101 & _2102;
    assign _6263 = f_cov_fire & _6262;
    assign _6265 = _6263 & _6264;
    assign f_cov_drop = _6265 & _6271;
    assign _6819 = f_cov_drop | _6275;
    assign _6821 = _6819 ? _5226 : _3681;
    assign _6824 = f_start_ok ? _6823 : _6821;
    assign _150 = _6824;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3681 <= _1904;
        else
            _3681 <= _150;
    end
    assign _151 = _3681;
    assign _6831 = _4222 ? _1904 : _6829;
    assign _6236 = _336 & _4112;
    assign _6829 = _6236 ? _5226 : _6827;
    assign _6832 = f_start_ok ? _6831 : _6829;
    assign _152 = _6832;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6827 <= _1904;
        else
            _6827 <= _152;
    end
    assign _153 = _6827;
    assign _6847 = _4222 ? _1904 : _6845;
    assign _6833 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _6833;
    assign _154 = f_pkt_drop1;
    assign _6835 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _6835;
    assign _155 = f_pkt_drop0;
    assign _6842 = _155 | _154;
    assign _6840 = _406 & _6111;
    assign _6220 = ~ _6219;
    assign _6213 = f_eng_wait & f_eng_push;
    assign _6221 = _6213 & _6220;
    assign _6161 = ~ _6160;
    assign _6157 = _6141 & _6156;
    assign _6162 = _6157 & _6161;
    assign _6837 = _6162 | _6221;
    assign _156 = _6837;
    assign _6838 = f_rx_push & _1100;
    assign _6839 = _6838 | _156;
    assign _6841 = _6839 | _6840;
    assign _6843 = _6841 | _6842;
    assign _6845 = _6843 ? _5226 : _3678;
    assign _6848 = f_start_ok ? _6847 : _6845;
    assign _157 = _6848;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3678 <= _1904;
        else
            _3678 <= _157;
    end
    assign _158 = _3678;
    assign _11626 = { _158,
                      _153,
                      _151,
                      _138,
                      _137,
                      _129 };
    assign _6850 = _6256 == _4040;
    assign _6851 = _6850 ? _2183 : _3432;
    assign _6852 = _6254 ? _6851 : _3432;
    assign _159 = _6852;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3432 <= _2208;
        else
            _3432 <= _159;
    end
    assign _11625 = { _4134,
                      _4181 };
    assign _11623 = { _1264,
                      _4176 };
    assign _3923 = f_slot ? x_o0 : x_v0;
    assign _3925 = _3923 == _4152;
    assign _3920 = f_slot ? x_o0 : x_v0;
    assign _3922 = _3920 == _2199;
    assign _3926 = _3922 | _3925;
    assign _160 = _3926;
    assign _161 = _6111;
    assign _162 = _3951;
    assign _11621 = ~ _162;
    assign _163 = _4008;
    assign _11620 = ~ _163;
    assign _3637 = f_slot ? x_o6 : x_v6;
    assign _3633 = f_slot ? x_o5 : x_v5;
    assign _3629 = f_slot ? x_o4 : x_v4;
    assign _3625 = f_slot ? x_o3 : x_v3;
    assign _3638 = { _3625,
                     _3629,
                     _3633,
                     _3637 };
    assign _3639 = _3638[51:51];
    assign _3619 = f_slot ? x_o0 : x_v0;
    assign _3621 = _3619 == _2200;
    assign _3640 = _3621 & _3639;
    assign _164 = _3640;
    assign _6868 = _4222 ? _1904 : _6866;
    assign _6861 = f_rec[52:52];
    assign _6862 = f_entry_now & _6861;
    assign _6864 = _6862 ? _5226 : _3959;
    assign _6855 = _2183[2:2];
    assign _6854 = _6256 == _1912;
    assign _6856 = _6854 ? _6855 : _1904;
    assign _6857 = _6254 ? _6856 : _1904;
    assign _165 = _6857;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6860 <= _1904;
        else
            _6860 <= _165;
    end
    assign _6866 = _6860 ? _1904 : _6864;
    assign _6869 = f_start_ok ? _6868 : _6866;
    assign _166 = _6869;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3959 <= _1904;
        else
            _3959 <= _166;
    end
    assign _3955 = _560 & _194;
    assign _6886 = _168 + _6445;
    assign _6884 = _168 - _6445;
    assign _6887 = _4114 ? _6886 : _6884;
    assign _4124 = ~ _3951;
    assign _6875 = _2266[2:0];
    assign _6877 = _6875 == _6593;
    assign _6873 = _2167 == _6597;
    assign _6874 = _6871 & _6873;
    assign _6878 = _6874 & _6877;
    assign _6881 = _6878 ? _5226 : _1904;
    assign _167 = _6881;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4123 <= _1904;
        else
            _4123 <= _167;
    end
    assign _4125 = _4123 & _4124;
    assign _4112 = _168 == _5190;
    assign _4113 = ~ _4112;
    assign _4114 = _336 & _4113;
    assign _6882 = _4114 ^ _4125;
    assign _6888 = _6882 ? _6887 : _168;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6891 <= _11689;
        else
            _6891 <= _6888;
    end
    assign _168 = _6891;
    assign _3951 = _168 == _11689;
    assign _3952 = ~ _3951;
    assign _6895 = _2183[4:0];
    assign _6892 = _2266[3:0];
    assign _6894 = _6892 == _4094;
    assign _6896 = _6894 ? _6895 : _3945;
    assign _6897 = _6395 ? _6896 : _3945;
    assign _169 = _6897;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3945 <= _11649;
        else
            _3945 <= _169;
    end
    assign _3946 = _3945 < _407;
    assign _3947 = ~ _3946;
    assign _3942 = _3934[5:5];
    assign _3948 = _3942 & _3947;
    assign _3938 = 5'b00001;
    assign _3933 = 6'b000000;
    assign _6902 = _2183[4:0];
    assign _6901 = _2183[7:7];
    assign _6903 = { _6901,
                     _6902 };
    assign _6898 = _2266[3:0];
    assign _6900 = _6898 == _4088;
    assign _6904 = _6900 ? _6903 : _3934;
    assign _6905 = _6395 ? _6904 : _3934;
    assign _170 = _6905;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3934 <= _3933;
        else
            _3934 <= _170;
    end
    assign _3935 = _3934[4:0];
    assign _3937 = _3935 == _11649;
    assign _3939 = _3937 ? _3938 : _3935;
    assign _3940 = f_rx_rc < _3939;
    assign _3941 = ~ _3940;
    assign _3949 = _3941 | _3948;
    assign _3953 = _3949 | _3952;
    assign _3954 = _3953 | _191;
    assign _3956 = _3954 | _3955;
    assign _3960 = _3956 | _3959;
    assign _171 = _3960;
    assign _172 = _191;
    assign _3641 = f_slot ? x_o0 : x_v0;
    assign _3643 = _3641 == _4134;
    assign _3644 = ~ _3643;
    assign _173 = _3644;
    assign _11622 = { _173,
                      _172,
                      _171,
                      _164,
                      _11620,
                      _11621,
                      _161,
                      _160 };
    assign _11619 = _2266[3:0];
    always @* begin
        case (_11619)
        0:
            _11635 = _11622;
        1:
            _11635 = _2099;
        2:
            _11635 = _11623;
        3:
            _11635 = _11625;
        4:
            _11635 = _3432;
        5:
            _11635 = _1142;
        6:
            _11635 = _11626;
        7:
            _11635 = _11628;
        8:
            _11635 = _11629;
        9:
            _11635 = _11630;
        10:
            _11635 = _11631;
        11:
            _11635 = _11632;
        12:
            _11635 = _11633;
        13:
            _11635 = _11634;
        14:
            _11635 = _8539;
        default:
            _11635 = _8532;
        endcase
    end
    assign _11618 = _2266[4:4];
    assign _11652 = _11618 ? _11651 : _11635;
    assign _11617 = _2266[5:5];
    assign _11672 = _11617 ? _11671 : _11652;
    assign _11615 = _2266[4:4];
    assign _11614 = _2266[5:5];
    assign _11616 = _11614 & _11615;
    assign _11701 = _11616 ? _11700 : _11672;
    assign _174 = _2120;
    assign _11611 = { gnd,
                      _174 };
    assign _175 = _2112;
    assign _11610 = { gnd,
                      _175 };
    assign _176 = _2117;
    assign _11609 = { gnd,
                      _176 };
    assign _11608 = _2266[1:0];
    always @* begin
        case (_11608)
        0:
            _11612 = _11609;
        1:
            _11612 = _11610;
        2:
            _11612 = _11611;
        default:
            _11612 = _640;
        endcase
    end
    assign _11605 = { _11649,
                      _11009 };
    assign _11603 = _2266[1:0];
    always @* begin
        case (_11603)
        0:
            _11606 = _643;
        1:
            _11606 = _3689;
        2:
            _11606 = _3686;
        default:
            _11606 = _11605;
        endcase
    end
    assign _11599 = _2465[3:0];
    assign _11597 = _2465[5:4];
    assign _11600 = { _11597,
                      _4134,
                      _11599 };
    assign _6917 = _6911 + _4022;
    assign _6913 = _6911 == _4106;
    assign _6914 = ~ _6913;
    assign _6915 = f_tb_lost & _6914;
    assign _6918 = _6915 ? _6917 : _6911;
    assign _6920 = _6906 ? _1912 : _6918;
    assign _177 = _6920;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6911 <= _1912;
        else
            _6911 <= _177;
    end
    assign _178 = _6911;
    assign _6907 = ~ f_tb_acc;
    assign f_tb_lost = _3320 & _6907;
    assign _6945 = ~ f_tb_ok;
    assign f_cmp_tbl = _6942 & _3316;
    assign _6921 = f_tb_load & _3316;
    assign _6944 = _6921 | f_cmp_tbl;
    assign _6946 = _6944 & _6945;
    assign _6947 = _6946 | f_tb_lost;
    assign _6952 = _6947 ? _5226 : _6950;
    assign _6954 = _6906 ? _1904 : _6952;
    assign _179 = _6954;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6950 <= _1904;
        else
            _6950 <= _179;
    end
    assign _180 = _6950;
    assign _11595 = { _180,
                      _11689,
                      _178 };
    assign _11590 = _182[2:0];
    assign _7177 = { f_slot,
                     _11689 };
    assign _7175 = { f_slot,
                     _6445 };
    assign _7178 = _6962 ? _7177 : _7175;
    assign _7172 = { f_slot,
                     _6414 };
    assign _7170 = { f_slot,
                     _6597 };
    assign _7173 = _6974 ? _7172 : _7170;
    assign _7179 = _6968 ? _7178 : _7173;
    assign _7166 = { f_slot,
                     _5190 };
    assign _7164 = { f_slot,
                     _6593 };
    assign _7167 = _7050 ? _7166 : _7164;
    assign _7159 = _1092[2:2];
    assign _7161 = { _7159,
                     _6445 };
    assign _7156 = _1092[2:2];
    assign _7158 = { _7156,
                     _6414 };
    assign _7162 = _7092 ? _7161 : _7158;
    assign _7168 = _7081 ? _7167 : _7162;
    assign _7180 = _7021 ? _7179 : _7168;
    assign _7152 = _1092[3:3];
    assign _7154 = { _7152,
                     _6445 };
    assign _7149 = _1092[3:3];
    assign _7151 = { _7149,
                     _6414 };
    assign _7155 = _7122 ? _7154 : _7151;
    assign _7181 = _7111 ? _7180 : _7155;
    assign _7182 = _7145 ? _7181 : _7148;
    assign _7184 = _5176 ? _1912 : _7182;
    assign _181 = _7184;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7148 <= _1912;
        else
            _7148 <= _181;
    end
    assign _182 = _7148;
    assign _11588 = _182[3:3];
    assign _7144 = ~ _7143;
    assign _7132 = _1092[3:3];
    assign _7131 = _1092[0:0];
    assign _7133 = _7131 ^ _7132;
    assign _7134 = _560 & _7133;
    assign _7135 = ~ _7134;
    assign _7127 = _1092[3:3];
    assign _7126 = _1092[1:1];
    assign _7128 = _7126 ^ _7127;
    assign _7129 = _560 & _7128;
    assign _7130 = ~ _7129;
    assign _7136 = _6097 ? _7135 : _7130;
    assign _7137 = ~ _7136;
    assign _7123 = _2384 & _2388;
    assign _7124 = ~ _7123;
    assign _7125 = _3284 & _7124;
    assign _7138 = _7125 & _7137;
    assign _7117 = _1092[3:3];
    assign _7116 = _1092[0:0];
    assign _7118 = _7116 ^ _7117;
    assign _7119 = _560 & _7118;
    assign _7120 = ~ _7119;
    assign _7121 = ~ _7120;
    assign _7112 = ~ _2388;
    assign _7113 = _2384 & _7112;
    assign _7114 = ~ _7113;
    assign _6346 = _3258 & _6345;
    assign _6358 = _6346 & _6357;
    assign _7115 = _6358 & _7114;
    assign _7122 = _7115 & _7121;
    assign _7139 = _7122 | _7138;
    assign _7102 = _1092[2:2];
    assign _7101 = _1092[0:0];
    assign _7103 = _7101 ^ _7102;
    assign _7104 = _560 & _7103;
    assign _7105 = ~ _7104;
    assign _7097 = _1092[2:2];
    assign _7096 = _1092[1:1];
    assign _7098 = _7096 ^ _7097;
    assign _7099 = _560 & _7098;
    assign _7100 = ~ _7099;
    assign _7106 = _6097 ? _7105 : _7100;
    assign _7107 = ~ _7106;
    assign _7093 = _2312 & _2316;
    assign _7094 = ~ _7093;
    assign _7095 = _2919 & _7094;
    assign _7108 = _7095 & _7107;
    assign _7087 = _1092[2:2];
    assign _7086 = _1092[0:0];
    assign _7088 = _7086 ^ _7087;
    assign _7089 = _560 & _7088;
    assign _7090 = ~ _7089;
    assign _7091 = ~ _7090;
    assign _7082 = ~ _2316;
    assign _7083 = _2312 & _7082;
    assign _7084 = ~ _7083;
    assign _6328 = _2893 & _6327;
    assign _6340 = _6328 & _6339;
    assign _7085 = _6340 & _7084;
    assign _7092 = _7085 & _7091;
    assign _7109 = _7092 | _7108;
    assign _7079 = ~ _3316;
    assign _6938 = _6725 == _5187;
    assign _6939 = ~ _6938;
    assign _6935 = ~ _6739;
    assign _6932 = f_cmp_op[12:10];
    assign _6934 = _6932 == _6593;
    assign _6936 = _6934 & _6935;
    assign _6940 = _6936 & _6939;
    assign _6929 = _6725 == _6592;
    assign _6930 = ~ _6929;
    assign _6925 = f_cmp_op[9:7];
    assign _6927 = _6925 == _6593;
    assign _6931 = _6927 & _6930;
    assign _6941 = _6931 | _6940;
    assign _6924 = f_cmp_run & _3296;
    assign _6942 = _6924 & _6941;
    assign _7064 = _6294 == _4152;
    assign _7062 = f_tb_home | f_tb_addr;
    assign _7065 = _7062 & _7064;
    assign _7066 = ~ _7065;
    assign _7067 = _7061 & _7066;
    assign _7077 = _7067 | _7076;
    assign _7078 = _7077 | _6942;
    assign _7080 = _7078 & _7079;
    assign _7044 = _1092[3:3];
    assign _7045 = _7044 ^ f_slot;
    assign _7046 = _560 & _7045;
    assign _7047 = ~ _7046;
    assign _7048 = ~ _7047;
    assign _7042 = f_lane_cmd == _5187;
    assign _7043 = _2095 & _7042;
    assign _7049 = _7043 & _7048;
    assign _7034 = _1092[3:3];
    assign _7035 = _7034 ^ f_slot;
    assign _7036 = _560 & _7035;
    assign _7037 = ~ _7036;
    assign _7038 = ~ _7037;
    assign _7032 = f_lane_cmd == _6592;
    assign _7033 = _2095 & _7032;
    assign _7039 = _7033 & _7038;
    assign _7025 = _1092[3:3];
    assign _7026 = _7025 ^ f_slot;
    assign _7027 = _560 & _7026;
    assign _7028 = ~ _7027;
    assign _7029 = ~ _7028;
    assign _7023 = f_lane_cmd == _6593;
    assign _7024 = _2095 & _7023;
    assign _7030 = _7024 & _7029;
    assign _7040 = _7030 | _7039;
    assign _7050 = _7040 | _7049;
    assign _7081 = _7050 | _7080;
    assign _7110 = _7081 | _7109;
    assign _7012 = _1092[2:2];
    assign _7013 = _7012 ^ f_slot;
    assign _7014 = _560 & _7013;
    assign _7015 = ~ _7014;
    assign _7016 = ~ _7015;
    assign _7010 = f_lane_cmd == _6597;
    assign _7011 = _2095 & _7010;
    assign _7017 = _7011 & _7016;
    assign _7002 = _1092[2:2];
    assign _7003 = _7002 ^ f_slot;
    assign _7004 = _560 & _7003;
    assign _7005 = ~ _7004;
    assign _7006 = ~ _7005;
    assign _7000 = f_lane_cmd == _6414;
    assign _7001 = _2095 & _7000;
    assign _7007 = _7001 & _7006;
    assign _6993 = _1092[2:2];
    assign _6994 = _6993 ^ f_slot;
    assign _6995 = _560 & _6994;
    assign _6996 = ~ _6995;
    assign _6997 = ~ _6996;
    assign _6991 = f_lane_cmd == _6445;
    assign _6992 = _2095 & _6991;
    assign _6998 = _6992 & _6997;
    assign _7008 = _6998 | _7007;
    assign _7018 = _7008 | _7017;
    assign _6984 = _1092[2:2];
    assign _6985 = _6984 ^ f_slot;
    assign _6986 = _560 & _6985;
    assign _6987 = ~ _6986;
    assign _6988 = ~ _6987;
    assign _6978 = _1092[3:3];
    assign _6979 = _6978 ^ f_slot;
    assign _6980 = _560 & _6979;
    assign _6981 = ~ _6980;
    assign _6982 = ~ _6981;
    assign _6976 = f_lane_cmd == _5190;
    assign _6977 = _2095 & _6976;
    assign _6983 = _6977 & _6982;
    assign _6989 = _6983 & _6988;
    assign _7019 = _6989 | _7018;
    assign _6972 = _207 == _2199;
    assign _6973 = ~ _6972;
    assign _6969 = ~ _1104;
    assign _6970 = _6208 & _6969;
    assign _6974 = _6970 & _6973;
    assign _7020 = _6974 | _7019;
    assign _6966 = ~ _1096;
    assign _6964 = ~ f_tb_load;
    assign _6963 = f_act_en & _6301;
    assign _6965 = _6963 & _6964;
    assign _6967 = _6965 & _6966;
    assign _4585 = _4580[1:0];
    assign _4587 = _4585 == _4134;
    assign _4582 = _4580[2:2];
    assign _4583 = _4582 == f_slot;
    assign _4580 = _3690[15:12];
    assign _4581 = _4580[3:3];
    assign _4584 = _4581 & _4583;
    assign _4588 = _4584 & _4587;
    assign _4575 = _4570[1:0];
    assign _4577 = _4575 == _4134;
    assign _4572 = _4570[2:2];
    assign _4573 = _4572 == f_slot;
    assign _4570 = _3690[11:8];
    assign _4571 = _4570[3:3];
    assign _4574 = _4571 & _4573;
    assign _4578 = _4574 & _4577;
    assign _4565 = _4560[1:0];
    assign _4567 = _4565 == _4134;
    assign _4562 = _4560[2:2];
    assign _4563 = _4562 == f_slot;
    assign _4560 = _3690[7:4];
    assign _4561 = _4560[3:3];
    assign _4564 = _4561 & _4563;
    assign _4568 = _4564 & _4567;
    assign _4556 = _4551[1:0];
    assign _4558 = _4556 == _4134;
    assign _4553 = _4551[2:2];
    assign _4554 = _4553 == f_slot;
    assign _4551 = _3690[3:0];
    assign _4552 = _4551[3:3];
    assign _4555 = _4552 & _4554;
    assign _4559 = _4555 & _4558;
    assign _4569 = _4559 | _4568;
    assign _4579 = _4569 | _4578;
    assign _4589 = _4579 | _4588;
    assign _4546 = _4541[1:0];
    assign _4548 = _4546 == _2199;
    assign _4543 = _4541[2:2];
    assign _4544 = _4543 == f_slot;
    assign _4541 = _3690[15:12];
    assign _4542 = _4541[3:3];
    assign _4545 = _4542 & _4544;
    assign _4549 = _4545 & _4548;
    assign _4536 = _4531[1:0];
    assign _4538 = _4536 == _2199;
    assign _4533 = _4531[2:2];
    assign _4534 = _4533 == f_slot;
    assign _4531 = _3690[11:8];
    assign _4532 = _4531[3:3];
    assign _4535 = _4532 & _4534;
    assign _4539 = _4535 & _4538;
    assign _4526 = _4521[1:0];
    assign _4528 = _4526 == _2199;
    assign _4523 = _4521[2:2];
    assign _4524 = _4523 == f_slot;
    assign _4521 = _3690[7:4];
    assign _4522 = _4521[3:3];
    assign _4525 = _4522 & _4524;
    assign _4529 = _4525 & _4528;
    assign _4517 = _4512[1:0];
    assign _4519 = _4517 == _2199;
    assign _4514 = _4512[2:2];
    assign _4515 = _4514 == f_slot;
    assign _4512 = _3690[3:0];
    assign _4513 = _4512[3:3];
    assign _4516 = _4513 & _4515;
    assign _4520 = _4516 & _4519;
    assign _4530 = _4520 | _4529;
    assign _4540 = _4530 | _4539;
    assign _4550 = _4540 | _4549;
    assign _4507 = _4502[1:0];
    assign _4509 = _4507 == _2200;
    assign _4504 = _4502[2:2];
    assign _4505 = _4504 == f_slot;
    assign _4502 = _3690[15:12];
    assign _4503 = _4502[3:3];
    assign _4506 = _4503 & _4505;
    assign _4510 = _4506 & _4509;
    assign _4497 = _4492[1:0];
    assign _4499 = _4497 == _2200;
    assign _4494 = _4492[2:2];
    assign _4495 = _4494 == f_slot;
    assign _4492 = _3690[11:8];
    assign _4493 = _4492[3:3];
    assign _4496 = _4493 & _4495;
    assign _4500 = _4496 & _4499;
    assign _4487 = _4482[1:0];
    assign _4489 = _4487 == _2200;
    assign _4484 = _4482[2:2];
    assign _4485 = _4484 == f_slot;
    assign _4482 = _3690[7:4];
    assign _4483 = _4482[3:3];
    assign _4486 = _4483 & _4485;
    assign _4490 = _4486 & _4489;
    assign _4478 = _4473[1:0];
    assign _4480 = _4478 == _2200;
    assign _4475 = _4473[2:2];
    assign _4476 = _4475 == f_slot;
    assign _4473 = _3690[3:0];
    assign _4474 = _4473[3:3];
    assign _4477 = _4474 & _4476;
    assign _4481 = _4477 & _4480;
    assign _4491 = _4481 | _4490;
    assign _4501 = _4491 | _4500;
    assign _4511 = _4501 | _4510;
    assign _4468 = _4463[1:0];
    assign _4470 = _4468 == _4152;
    assign _4465 = _4463[2:2];
    assign _4466 = _4465 == f_slot;
    assign _4463 = _3690[15:12];
    assign _4464 = _4463[3:3];
    assign _4467 = _4464 & _4466;
    assign _4471 = _4467 & _4470;
    assign _4458 = _4453[1:0];
    assign _4460 = _4458 == _4152;
    assign _4455 = _4453[2:2];
    assign _4456 = _4455 == f_slot;
    assign _4453 = _3690[11:8];
    assign _4454 = _4453[3:3];
    assign _4457 = _4454 & _4456;
    assign _4461 = _4457 & _4460;
    assign _4448 = _4443[1:0];
    assign _4450 = _4448 == _4152;
    assign _4445 = _4443[2:2];
    assign _4446 = _4445 == f_slot;
    assign _4443 = _3690[7:4];
    assign _4444 = _4443[3:3];
    assign _4447 = _4444 & _4446;
    assign _4451 = _4447 & _4450;
    assign _4439 = _4434[1:0];
    assign _4441 = _4439 == _4152;
    assign _4436 = _4434[2:2];
    assign _4437 = _4436 == f_slot;
    assign _7188 = ~ _532;
    assign _7185 = 16'b0000000001000101;
    assign _7186 = _2266 == _7185;
    assign _7187 = _5164 & _7186;
    assign _7189 = _7187 & _7188;
    assign _7190 = _7189 ? _2183 : _3689;
    assign _183 = _7190;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3689 <= _2208;
        else
            _3689 <= _183;
    end
    assign _7194 = ~ _532;
    assign _7191 = 16'b0000000001000110;
    assign _7192 = _2266 == _7191;
    assign _7193 = _5164 & _7192;
    assign _7195 = _7193 & _7194;
    assign _7196 = _7195 ? _2183 : _3686;
    assign _184 = _7196;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3686 <= _2208;
        else
            _3686 <= _184;
    end
    assign _3690 = { _3686,
                     _3689 };
    assign _4434 = _3690[3:0];
    assign _4435 = _4434[3:3];
    assign _4438 = _4435 & _4437;
    assign _4442 = _4438 & _4441;
    assign _4452 = _4442 | _4451;
    assign _4462 = _4452 | _4461;
    assign _4472 = _4462 | _4471;
    assign _4590 = { _1912,
                     _4472,
                     _4511,
                     _4550,
                     _4589 };
    assign _4427 = { f_slot,
                     f_slot };
    assign _4428 = { _4427,
                     _4427 };
    assign _4429 = { _4428,
                     _4428 };
    assign _4430 = _3421 ^ _4429;
    assign _4424 = { _560,
                     _560 };
    assign _4425 = { _4424,
                     _4424 };
    assign _4426 = { _4425,
                     _4425 };
    assign _4431 = _4426 & _4430;
    assign _4432 = ~ _4431;
    assign _4591 = _4432 | _4590;
    assign _6957 = ~ _4591;
    assign _4878 = _4877[3:0];
    assign _4880 = { _4878,
                     _1912 };
    assign _4874 = _4873[5:0];
    assign _4876 = { _4874,
                     _4134 };
    assign _4870 = _4869[6:0];
    assign _4872 = { _4870,
                     _1904 };
    assign _4867 = 8'b00001111;
    assign _4866 = 8'b00000011;
    always @* begin
        case (_4864)
        0:
            _4869 = _6134;
        1:
            _4869 = _4866;
        2:
            _4869 = _4867;
        default:
            _4869 = _2206;
        endcase
    end
    assign _4859 = f_w_tx_pin[0:0];
    assign _4873 = _4859 ? _4872 : _4869;
    assign _4858 = f_w_tx_pin[1:1];
    assign _4877 = _4858 ? _4876 : _4873;
    assign _4857 = f_w_tx_pin[2:2];
    assign _4881 = _4857 ? _4880 : _4877;
    assign _4844 = ~ f_entry_now;
    assign f_a_tx_en = _4844 & _4849;
    assign _4882 = f_a_tx_en ? _4881 : _2208;
    assign _4418 = _4389[1:0];
    assign _4420 = _4418 == _4134;
    assign _4421 = ~ _4420;
    assign _4414 = _4389[3:2];
    assign _4416 = _4414 == _4134;
    assign _4417 = ~ _4416;
    assign _4410 = _4389[5:4];
    assign _4412 = _4410 == _4134;
    assign _4413 = ~ _4412;
    assign _4406 = _4389[7:6];
    assign _4408 = _4406 == _4134;
    assign _4409 = ~ _4408;
    assign _4402 = _4389[9:8];
    assign _4404 = _4402 == _4134;
    assign _4405 = ~ _4404;
    assign _4398 = _4389[11:10];
    assign _4400 = _4398 == _4134;
    assign _4401 = ~ _4400;
    assign _4394 = _4389[13:12];
    assign _4396 = _4394 == _4134;
    assign _4397 = ~ _4396;
    assign _4389 = f_rec[15:0];
    assign _4390 = _4389[15:14];
    assign _4392 = _4390 == _4134;
    assign _4393 = ~ _4392;
    assign _4422 = { _4393,
                     _4397,
                     _4401,
                     _4405,
                     _4409,
                     _4413,
                     _4417,
                     _4421 };
    assign _4383 = _4354[1:0];
    assign _4385 = _4383 == _4134;
    assign _4386 = ~ _4385;
    assign _4379 = _4354[3:2];
    assign _4381 = _4379 == _4134;
    assign _4382 = ~ _4381;
    assign _4375 = _4354[5:4];
    assign _4377 = _4375 == _4134;
    assign _4378 = ~ _4377;
    assign _4371 = _4354[7:6];
    assign _4373 = _4371 == _4134;
    assign _4374 = ~ _4373;
    assign _4367 = _4354[9:8];
    assign _4369 = _4367 == _4134;
    assign _4370 = ~ _4369;
    assign _4363 = _4354[11:10];
    assign _4365 = _4363 == _4134;
    assign _4366 = ~ _4365;
    assign _4359 = _4354[13:12];
    assign _4361 = _4359 == _4134;
    assign _4362 = ~ _4361;
    assign _4354 = _1349[77:62];
    assign _4355 = _4354[15:14];
    assign _4357 = _4355 == _4134;
    assign _4358 = ~ _4357;
    assign _4387 = { _4358,
                     _4362,
                     _4366,
                     _4370,
                     _4374,
                     _4378,
                     _4382,
                     _4386 };
    assign _4349 = _4320[1:0];
    assign _4351 = _4349 == _4134;
    assign _4352 = ~ _4351;
    assign _4345 = _4320[3:2];
    assign _4347 = _4345 == _4134;
    assign _4348 = ~ _4347;
    assign _4341 = _4320[5:4];
    assign _4343 = _4341 == _4134;
    assign _4344 = ~ _4343;
    assign _4337 = _4320[7:6];
    assign _4339 = _4337 == _4134;
    assign _4340 = ~ _4339;
    assign _4333 = _4320[9:8];
    assign _4335 = _4333 == _4134;
    assign _4336 = ~ _4335;
    assign _4329 = _4320[11:10];
    assign _4331 = _4329 == _4134;
    assign _4332 = ~ _4331;
    assign _4325 = _4320[13:12];
    assign _4327 = _4325 == _4134;
    assign _4328 = ~ _4327;
    assign _4320 = _1337[77:62];
    assign _4321 = _4320[15:14];
    assign _4323 = _4321 == _4134;
    assign _4324 = ~ _4323;
    assign _4353 = { _4324,
                     _4328,
                     _4332,
                     _4336,
                     _4340,
                     _4344,
                     _4348,
                     _4352 };
    assign _4315 = _4286[1:0];
    assign _4317 = _4315 == _4134;
    assign _4318 = ~ _4317;
    assign _4311 = _4286[3:2];
    assign _4313 = _4311 == _4134;
    assign _4314 = ~ _4313;
    assign _4307 = _4286[5:4];
    assign _4309 = _4307 == _4134;
    assign _4310 = ~ _4309;
    assign _4303 = _4286[7:6];
    assign _4305 = _4303 == _4134;
    assign _4306 = ~ _4305;
    assign _4299 = _4286[9:8];
    assign _4301 = _4299 == _4134;
    assign _4302 = ~ _4301;
    assign _4295 = _4286[11:10];
    assign _4297 = _4295 == _4134;
    assign _4298 = ~ _4297;
    assign _4291 = _4286[13:12];
    assign _4293 = _4291 == _4134;
    assign _4294 = ~ _4293;
    assign _4286 = _1328[77:62];
    assign _4287 = _4286[15:14];
    assign _4289 = _4287 == _4134;
    assign _4290 = ~ _4289;
    assign _4319 = { _4290,
                     _4294,
                     _4298,
                     _4302,
                     _4306,
                     _4310,
                     _4314,
                     _4318 };
    assign _4281 = _4252[1:0];
    assign _4283 = _4281 == _4134;
    assign _4284 = ~ _4283;
    assign _4277 = _4252[3:2];
    assign _4279 = _4277 == _4134;
    assign _4280 = ~ _4279;
    assign _4273 = _4252[5:4];
    assign _4275 = _4273 == _4134;
    assign _4276 = ~ _4275;
    assign _4269 = _4252[7:6];
    assign _4271 = _4269 == _4134;
    assign _4272 = ~ _4271;
    assign _4265 = _4252[9:8];
    assign _4267 = _4265 == _4134;
    assign _4268 = ~ _4267;
    assign _4261 = _4252[11:10];
    assign _4263 = _4261 == _4134;
    assign _4264 = ~ _4263;
    assign _4257 = _4252[13:12];
    assign _4259 = _4257 == _4134;
    assign _4260 = ~ _4259;
    assign _4252 = _629[77:62];
    assign _4253 = _4252[15:14];
    assign _4255 = _4253 == _4134;
    assign _4256 = ~ _4255;
    assign _4285 = { _4256,
                     _4260,
                     _4264,
                     _4268,
                     _4272,
                     _4276,
                     _4280,
                     _4284 };
    always @* begin
        case (f_winner)
        0:
            _4388 = _4285;
        1:
            _4388 = _4319;
        2:
            _4388 = _4353;
        default:
            _4388 = _4387;
        endcase
    end
    assign _4423 = f_entry_now ? _4422 : _4388;
    assign _6956 = _4423 | _4882;
    assign _6958 = _6956 & _6957;
    assign _6960 = _6958 == _2208;
    assign _6961 = ~ _6960;
    assign _4249 = _207 == _4134;
    assign f_drive = _4249 | _1257;
    assign _6955 = f_act_en & f_drive;
    assign _6962 = _6955 & _6961;
    assign _6968 = _6962 | _6967;
    assign _7021 = _6968 | _7020;
    assign _7111 = _7021 | _7110;
    assign _7140 = _7111 | _7139;
    assign _7145 = _7140 & _7144;
    assign _7203 = _7145 ? _5226 : _7143;
    assign _7199 = _2183[3:3];
    assign _7198 = _6256 == _1912;
    assign _7200 = _7198 ? _7199 : _1904;
    assign _7201 = _6254 ? _7200 : _1904;
    assign _185 = _7201;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _5176 <= _1904;
        else
            _5176 <= _185;
    end
    assign _7205 = _5176 ? _1904 : _7203;
    assign _186 = _7205;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7143 <= _1904;
        else
            _7143 <= _186;
    end
    assign _187 = _7143;
    assign _11591 = { _187,
                      _11588,
                      _11689,
                      _11590 };
    assign _7209 = f_slot ? x_v2 : x_o2;
    assign _7206 = { _560,
                     _560 };
    assign _7207 = { _7206,
                     _7206 };
    assign _7208 = { _7207,
                     _7206 };
    assign _7210 = _7208 & _7209;
    assign _188 = _7210;
    assign _11587 = { _4134,
                      _188 };
    assign _7214 = f_slot ? x_v0 : x_o0;
    assign _7216 = _7214 == _4152;
    assign _7211 = f_slot ? x_v0 : x_o0;
    assign _7213 = _7211 == _2199;
    assign _7217 = _7213 | _7216;
    assign _7218 = _560 & _7217;
    assign _189 = _7218;
    assign _7226 = f_slot ? x_v6 : x_o6;
    assign _7225 = f_slot ? x_v5 : x_o5;
    assign _7224 = f_slot ? x_v4 : x_o4;
    assign _7223 = f_slot ? x_v3 : x_o3;
    assign _7227 = { _7223,
                     _7224,
                     _7225,
                     _7226 };
    assign _7228 = _7227[51:51];
    assign _7219 = f_slot ? x_v0 : x_o0;
    assign _7221 = _7219 == _2200;
    assign _7222 = _560 & _7221;
    assign _7229 = _7222 & _7228;
    assign _190 = _7229;
    assign _7239 = f_policy == _4152;
    assign _7241 = _7239 ? _5226 : _192;
    assign _7237 = f_policy == _4134;
    assign _7243 = _7237 ? _5226 : _7241;
    assign _7244 = f_viol_now ? _7243 : _192;
    assign _7245 = _2095 ? _192 : _7244;
    assign _7232 = ~ f_slot;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7233 <= _1904;
        else
            if (_7232)
                _7233 <= _193;
    end
    assign _191 = _7233;
    assign _7234 = f_slot ? _194 : _191;
    assign _192 = _7234;
    assign _7235 = x_v0 == _2200;
    assign _7246 = _7235 ? _7245 : _192;
    assign _7248 = f_start_ok ? _1904 : _7246;
    assign _193 = _7248;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7251 <= _1904;
        else
            if (f_slot)
                _7251 <= _193;
    end
    assign _194 = _7251;
    assign _7252 = _560 & _194;
    assign _195 = _7252;
    assign _7253 = f_slot ? x_v0 : x_o0;
    assign _7255 = _7253 == _4134;
    assign _7256 = ~ _7255;
    assign _7257 = _560 & _7256;
    assign _196 = _7257;
    assign _11585 = { _196,
                      _195,
                      _190,
                      _189,
                      _1912 };
    assign _11583 = { _4134,
                      _4197 };
    assign _11581 = { _4134,
                      _4192 };
    assign _11579 = { _4134,
                      _1092 };
    assign _7261 = ~ _532;
    assign _7259 = _2266 == _6647;
    assign _7260 = _5164 & _7259;
    assign _7262 = _7260 & _7261;
    assign _7263 = _7262 ? _2183 : _3421;
    assign _197 = _7263;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3421 <= _2208;
        else
            _3421 <= _197;
    end
    assign _11576 = _559[3:0];
    assign _11496 = _2183[3:0];
    assign _11495 = _2183[7:5];
    assign _11497 = { _11495,
                      _11496 };
    assign _566 = x_o0 == _4134;
    assign _561 = ~ _560;
    assign _567 = _561 | _566;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11487 <= _4134;
        else
            _11487 <= x_o0;
    end
    assign _11478 = _11097 ? _4152 : _2200;
    assign _11479 = f_entry_now ? _11478 : x_v0;
    assign _11473 = _7290 ? _2199 : x_v0;
    assign _11464 = f_policy == _4152;
    assign _11466 = _11464 ? _4134 : x_v0;
    assign _11463 = f_policy == _2200;
    assign _11468 = _11463 ? _2199 : _11466;
    assign _11462 = f_policy == _4134;
    assign _11470 = _11462 ? _4134 : _11468;
    assign _11471 = f_viol_now ? _11470 : x_v0;
    assign _11474 = _2095 ? _11473 : _11471;
    assign _11459 = _9003 ? _2199 : x_v0;
    assign _11460 = f_cmp_run ? _11459 : x_v0;
    assign _11457 = x_v0 == _4152;
    assign _11461 = _11457 ? _11460 : x_v0;
    assign _11456 = x_v0 == _2200;
    assign _11475 = _11456 ? _11474 : _11461;
    assign _11455 = x_v0 == _2199;
    assign _11480 = _11455 ? _11479 : _11475;
    assign _11135 = f_policy == _2200;
    assign _11133 = f_policy == _2199;
    assign _11136 = _11133 | _11135;
    assign _11137 = ~ _11136;
    assign _2089 = _2088 == x_v2;
    assign _2090 = ~ _2089;
    assign _2087 = f_chgmask3 == _2208;
    assign _2091 = _2087 | _2090;
    assign _2082 = ~ f_chgmask3;
    assign _2081 = f_changed & f_watch;
    assign _2083 = _2081 & _2082;
    assign _2085 = _2083 == _2208;
    assign _2092 = _2085 & _2091;
    assign _2080 = ~ f_late;
    assign _2093 = _2080 | _2092;
    assign _2075 = f_chgmask3 & f_multi_eff;
    assign _2077 = _2075 == _2208;
    assign _2068 = _2021 == _1899;
    assign _2063 = 16'b0000000000000000;
    assign _2064 = _2021 == _2063;
    assign _2065 = _2064 & _2046;
    assign _2062 = _1952 == _2010;
    assign _2066 = _2062 | _2065;
    assign _2069 = _1951 ? _2068 : _2066;
    assign _2061 = _1300 == _1912;
    assign _2070 = _2061 | _2069;
    assign _2058 = _2021 == _1899;
    assign _2054 = _2021 == _2063;
    assign _2055 = _2054 & _2046;
    assign _2052 = _1952 == _2010;
    assign _2056 = _2052 | _2055;
    assign _2059 = _1951 ? _2058 : _2056;
    assign _2050 = _1985 == _1899;
    assign _2045 = { _2215,
                     f_adjage3 };
    assign _2046 = _1949 < _2045;
    assign _2043 = _1985 == _2063;
    assign _2047 = _2043 & _2046;
    assign _2041 = _1952 == _1978;
    assign _2048 = _2041 | _2047;
    assign _2051 = _1951 ? _2050 : _2048;
    assign _2040 = f_slot ? _1265 : _1264;
    always @* begin
        case (_2040)
        0:
            _2071 = vdd;
        1:
            _2071 = _2051;
        2:
            _2071 = _2059;
        default:
            _2071 = _2070;
        endcase
    end
    assign _2038 = _2021 == _1899;
    assign _2036 = ~ _1257;
    assign _2039 = _2036 | _2038;
    assign _2072 = _2039 | _2071;
    assign _2029 = _1349[61:61];
    assign _2028 = _2026 == _1912;
    assign _2030 = _2028 & _2029;
    assign _2031 = _2030 & f_tx_last;
    assign _2032 = ~ _2031;
    assign _2026 = _1349[60:57];
    always @* begin
        case (_2026)
        0:
            _2033 = _2032;
        1:
            _2033 = _1085;
        2:
            _2033 = _1086;
        3:
            _2033 = _1087;
        4:
            _2033 = _1098;
        5:
            _2033 = _1105;
        6:
            _2033 = f_flag6;
        7:
            _2033 = f_match_a;
        8:
            _2033 = _1164;
        9:
            _2033 = _1172;
        10:
            _2033 = _1180;
        11:
            _2033 = _1188;
        12:
            _2033 = _1198;
        13:
            _2033 = f_flag13;
        14:
            _2033 = _1236;
        default:
            _2033 = f_flag15;
        endcase
    end
    assign _2034 = _2033 ^ _2029;
    assign _2018 = { _2014,
                     gnd };
    assign _2017 = { gnd,
                     _2014 };
    assign _2019 = _1981 ? _2018 : _2017;
    assign _2015 = 15'b111111111111111;
    assign _2014 = _1349[37:23];
    assign _2016 = _2014 == _2015;
    assign _2021 = _2016 ? _1899 : _2019;
    assign _2023 = _2021 == _1899;
    assign _2008 = 17'b00000000000000000;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2009 <= _2008;
        else
            _2009 <= _2006;
    end
    assign _1998 = { _1994,
                     gnd };
    assign _1997 = { gnd,
                     _1994 };
    assign _1999 = _1958 ? _1998 : _1997;
    assign _1993 = _728[65:51];
    assign _1992 = x_v3[65:51];
    assign _1990 = f_beat == _5190;
    assign _1991 = _720 & _1990;
    assign _1994 = _1991 ? _1993 : _1992;
    assign _1996 = _1994 == _2015;
    assign _2001 = _1996 ? _1899 : _1999;
    assign _2002 = { gnd,
                     _2001 };
    assign _2003 = _2002 + _1970;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2006 <= _2008;
        else
            _2006 <= _2003;
    end
    assign _2010 = _560 ? _2009 : _2006;
    assign _2011 = _2010 < _1952;
    assign _2012 = ~ _2011;
    assign _1984 = { _1982,
                     gnd };
    assign _1982 = _1349[22:8];
    assign _1983 = { gnd,
                     _1982 };
    assign _1981 = _1349[38:38];
    assign _1985 = _1981 ? _1984 : _1983;
    assign _1987 = _1985 == _2063;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1977 <= _2008;
        else
            _1977 <= _1974;
    end
    assign _1970 = { _1919,
                     _1866 };
    assign _1966 = { _1964,
                     gnd };
    assign _1963 = _728[50:36];
    assign _1962 = x_v3[50:36];
    assign _1960 = f_beat == _5190;
    assign _1961 = _720 & _1960;
    assign _1964 = _1961 ? _1963 : _1962;
    assign _1965 = { gnd,
                     _1964 };
    assign _1957 = _728[66:66];
    assign _1956 = x_v3[66:66];
    assign _1954 = f_beat == _5190;
    assign _1955 = _720 & _1954;
    assign _1958 = _1955 ? _1957 : _1956;
    assign _1967 = _1958 ? _1966 : _1965;
    assign _1968 = { gnd,
                     _1967 };
    assign _1971 = _1968 + _1970;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1974 <= _2008;
        else
            _1974 <= _1971;
    end
    assign _1978 = _560 ? _1977 : _1974;
    assign _1952 = { gnd,
                     _1949 };
    assign _1979 = _1952 < _1978;
    assign _1980 = ~ _1979;
    assign _1988 = _1980 | _1987;
    assign _2013 = _1988 & _2012;
    assign _1887 = _1349[56:55];
    always @* begin
        case (_1887)
        0:
            _1949 = f_clk0;
        1:
            _1949 = x_v9;
        2:
            _1949 = x_v8;
        default:
            _1949 = x_v8;
        endcase
    end
    assign _1951 = _1949 == _1899;
    assign _2024 = _1951 ? _2023 : _2013;
    assign _1943 = f_changed_all & f_chgmask3;
    assign _1945 = _1943 == _2208;
    assign _1946 = ~ _1945;
    assign _1942 = f_chgmask3 == _2208;
    assign _1947 = _1942 | _1946;
    assign _1936 = _1349[46:39];
    assign _1934 = _1349[54:47];
    assign _1935 = f_pins_s ^ _1934;
    assign _1937 = _1935 & _1936;
    assign _1939 = _1937 == _2208;
    assign _1940 = f_valid3 & _1939;
    assign _1948 = _1940 & _1947;
    assign _2025 = _1948 & _2024;
    assign _2035 = _2025 & _2034;
    assign _2073 = _2035 & _2072;
    assign _2074 = f_in_eval & _2073;
    assign _2078 = _2074 & _2077;
    assign _2079 = _2078 & _1373;
    assign f_fire3 = _2079 & _2093;
    assign _1384 = _1383 == x_v2;
    assign _1385 = ~ _1384;
    assign _1382 = f_chgmask0 == _2208;
    assign _1386 = _1382 | _1385;
    assign _1377 = ~ f_chgmask0;
    assign _1376 = f_changed & f_watch;
    assign _1378 = _1376 & _1377;
    assign _1380 = _1378 == _2208;
    assign _1387 = _1380 & _1386;
    assign _1375 = ~ f_late;
    assign _1388 = _1375 | _1387;
    assign _1318 = f_chgmask0 & f_multi_eff;
    assign _1320 = _1318 == _2208;
    assign _1309 = _1072 == _1899;
    assign _1305 = _1072 == _2063;
    assign _1306 = _1305 & _1279;
    assign _1303 = _712 == _1061;
    assign _1307 = _1303 | _1306;
    assign _1310 = _710 ? _1309 : _1307;
    assign _1302 = _1300 == _1912;
    assign _1311 = _1302 | _1310;
    assign _1291 = _1072 == _1899;
    assign _1287 = _1072 == _2063;
    assign _1288 = _1287 & _1279;
    assign _1285 = _712 == _1061;
    assign _1289 = _1285 | _1288;
    assign _1292 = _710 ? _1291 : _1289;
    assign _1283 = _1036 == _1899;
    assign _1278 = { _2215,
                     f_adjage0 };
    assign _1279 = _708 < _1278;
    assign _1269 = _1036 == _2063;
    assign _1280 = _1269 & _1279;
    assign _1267 = _712 == _1029;
    assign _1281 = _1267 | _1280;
    assign _1284 = _710 ? _1283 : _1281;
    assign _1266 = f_slot ? _1265 : _1264;
    always @* begin
        case (_1266)
        0:
            _1312 = vdd;
        1:
            _1312 = _1284;
        2:
            _1312 = _1292;
        default:
            _1312 = _1311;
        endcase
    end
    assign _1260 = _1072 == _1899;
    assign _1258 = ~ _1257;
    assign _1261 = _1258 | _1260;
    assign _1313 = _1261 | _1312;
    assign _1080 = _629[61:61];
    assign _1079 = _1077 == _1912;
    assign _1081 = _1079 & _1080;
    assign _1082 = _1081 & f_tx_last;
    assign _1083 = ~ _1082;
    assign _1077 = _629[60:57];
    always @* begin
        case (_1077)
        0:
            _1253 = _1083;
        1:
            _1253 = _1085;
        2:
            _1253 = _1086;
        3:
            _1253 = _1087;
        4:
            _1253 = _1098;
        5:
            _1253 = _1105;
        6:
            _1253 = f_flag6;
        7:
            _1253 = f_match_a;
        8:
            _1253 = _1164;
        9:
            _1253 = _1172;
        10:
            _1253 = _1180;
        11:
            _1253 = _1188;
        12:
            _1253 = _1198;
        13:
            _1253 = f_flag13;
        14:
            _1253 = _1236;
        default:
            _1253 = f_flag15;
        endcase
    end
    assign _1254 = _1253 ^ _1080;
    assign _1069 = { _1065,
                     gnd };
    assign _1068 = { gnd,
                     _1065 };
    assign _1070 = _1032 ? _1069 : _1068;
    assign _1065 = _629[37:23];
    assign _1067 = _1065 == _2015;
    assign _1072 = _1067 ? _1899 : _1070;
    assign _1074 = _1072 == _1899;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1060 <= _2008;
        else
            _1060 <= _1057;
    end
    assign _1049 = { _1045,
                     gnd };
    assign _1048 = { gnd,
                     _1045 };
    assign _1050 = _730 ? _1049 : _1048;
    assign _1044 = _728[93:79];
    assign _1043 = x_v6[93:79];
    assign _1041 = f_beat == _6445;
    assign _1042 = _720 & _1041;
    assign _1045 = _1042 ? _1044 : _1043;
    assign _1047 = _1045 == _2015;
    assign _1052 = _1047 ? _1899 : _1050;
    assign _1053 = { gnd,
                     _1052 };
    assign _1054 = _1053 + _1021;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1057 <= _2008;
        else
            _1057 <= _1054;
    end
    assign _1061 = _560 ? _1060 : _1057;
    assign _1062 = _1061 < _712;
    assign _1063 = ~ _1062;
    assign _1035 = { _1033,
                     gnd };
    assign _1033 = _629[22:8];
    assign _1034 = { gnd,
                     _1033 };
    assign _1032 = _629[38:38];
    assign _1036 = _1032 ? _1035 : _1034;
    assign _1038 = _1036 == _2063;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1028 <= _2008;
        else
            _1028 <= _1025;
    end
    assign _1021 = { _1919,
                     _1020 };
    assign _738 = { _736,
                    gnd };
    assign _735 = _728[78:64];
    assign _734 = x_v6[78:64];
    assign _732 = f_beat == _6445;
    assign _733 = _720 & _732;
    assign _736 = _733 ? _735 : _734;
    assign _737 = { gnd,
                    _736 };
    assign _729 = _728[94:94];
    assign _724 = x_v6[94:94];
    assign _722 = f_beat == _6445;
    assign _723 = _720 & _722;
    assign _730 = _723 ? _729 : _724;
    assign _739 = _730 ? _738 : _737;
    assign _740 = { gnd,
                    _739 };
    assign _1022 = _740 + _1021;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1025 <= _2008;
        else
            _1025 <= _1022;
    end
    assign _1029 = _560 ? _1028 : _1025;
    assign _712 = { gnd,
                    _708 };
    assign _1030 = _712 < _1029;
    assign _1031 = ~ _1030;
    assign _1039 = _1031 | _1038;
    assign _1064 = _1039 & _1063;
    assign _707 = _629[56:55];
    always @* begin
        case (_707)
        0:
            _708 = f_clk0;
        1:
            _708 = x_v9;
        2:
            _708 = x_v8;
        default:
            _708 = x_v8;
        endcase
    end
    assign _710 = _708 == _1899;
    assign _1075 = _710 ? _1074 : _1064;
    assign _701 = f_changed_all & f_chgmask0;
    assign _703 = _701 == _2208;
    assign _704 = ~ _703;
    assign _668 = f_chgmask0 == _2208;
    assign _705 = _668 | _704;
    assign _661 = _629[46:39];
    assign _659 = _629[54:47];
    assign _660 = f_pins_s ^ _659;
    assign _662 = _660 & _661;
    assign _664 = _662 == _2208;
    assign _11126 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11127 <= _11126;
        else
            _11127 <= x_o3;
    end
    assign _11123 = _11117 ? _728 : x_v3;
    assign _11120 = _11117 ? _728 : x_v3;
    assign _11121 = f_late ? _11120 : x_v3;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11109 <= _11689;
        else
            _11109 <= x_o1;
    end
    assign _11097 = f_policy == _4152;
    assign _11099 = _11097 ? _11689 : _11095;
    assign _11095 = f_beat + _6445;
    assign _11100 = f_entry_now ? _11099 : _11095;
    assign _11091 = _7290 ? _11689 : _11085;
    assign _11086 = f_policy == _2200;
    assign _11088 = _11086 ? _11689 : _11085;
    assign _11084 = f_beat + _6445;
    assign _11085 = f_late ? _11084 : f_beat;
    assign _3665 = f_changed_all & f_watch;
    assign _3667 = _3665 == _2208;
    assign _3668 = ~ _3667;
    assign _3663 = ~ _2095;
    assign _3661 = ~ f_late;
    assign _3662 = f_in_eval & _3661;
    assign _3664 = _3662 & _3663;
    assign f_unexp_now = _3664 & _3668;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7278 <= _1904;
        else
            _7278 <= x_o17;
    end
    assign _7267 = ~ f_amb_now;
    assign _7268 = _3660 & _7267;
    assign _7270 = _7268 ? _5226 : _7266;
    assign _7271 = _2095 ? _7266 : _7270;
    assign _7266 = f_act_en ? _1904 : x_v17;
    assign _7264 = x_v0 == _2200;
    assign _7272 = _7264 ? _7271 : _7266;
    assign _198 = _7272;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o17 <= _1904;
        else
            x_o17 <= _198;
    end
    assign _7279 = _560 ? _7278 : x_o17;
    assign x_v17 = _7279;
    assign _3659 = ~ x_v17;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11072 <= _2063;
        else
            _11072 <= ck0_reg;
    end
    assign _11063 = { _2215,
                      _8256 };
    assign _11059 = f_pre_fix & f_tick;
    assign _11058 = 15'b000000000000000;
    assign _11060 = { _11058,
                      _11059 };
    assign _11055 = 16'b0000000000000001;
    assign _11056 = f_clk0 + _11055;
    assign _11052 = f_clk0 == _1899;
    assign _11053 = ~ _11052;
    assign _11054 = f_tick & _11053;
    assign _11057 = _11054 ? _11056 : f_clk0;
    assign _11049 = f_ent_rst[0:0];
    assign _11050 = f_pre_fix & _11049;
    assign _11061 = _11050 ? _11060 : _11057;
    assign _8236 = f_rec[18:16];
    assign _8234 = _1349[84:82];
    assign _8233 = _1337[84:82];
    assign _8232 = _1328[84:82];
    assign _8231 = _629[84:82];
    assign _1810 = _1809 == x_v2;
    assign _1811 = ~ _1810;
    assign _1808 = f_chgmask2 == _2208;
    assign _1812 = _1808 | _1811;
    assign _1803 = ~ f_chgmask2;
    assign _1802 = f_changed & f_watch;
    assign _1804 = _1802 & _1803;
    assign _1806 = _1804 == _2208;
    assign _1813 = _1806 & _1812;
    assign _1801 = ~ f_late;
    assign _1814 = _1801 | _1813;
    assign _1796 = f_chgmask2 & f_multi_eff;
    assign _1798 = _1796 == _2208;
    assign _1789 = _1735 == _1899;
    assign _1785 = _1735 == _2063;
    assign _1786 = _1785 & _1767;
    assign _1783 = _1622 == _1724;
    assign _1787 = _1783 | _1786;
    assign _1790 = _1621 ? _1789 : _1787;
    assign _1782 = _1300 == _1912;
    assign _1791 = _1782 | _1790;
    assign _1779 = _1735 == _1899;
    assign _1775 = _1735 == _2063;
    assign _1776 = _1775 & _1767;
    assign _1773 = _1622 == _1724;
    assign _1777 = _1773 | _1776;
    assign _1780 = _1621 ? _1779 : _1777;
    assign _1771 = _1699 == _1899;
    assign _1766 = { _2215,
                     f_adjage2 };
    assign _1767 = _1619 < _1766;
    assign _1757 = _1699 == _2063;
    assign _1768 = _1757 & _1767;
    assign _1755 = _1622 == _1692;
    assign _1769 = _1755 | _1768;
    assign _1772 = _1621 ? _1771 : _1769;
    assign _1754 = f_slot ? _1265 : _1264;
    always @* begin
        case (_1754)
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
    assign _1752 = _1735 == _1899;
    assign _1750 = ~ _1257;
    assign _1753 = _1750 | _1752;
    assign _1793 = _1753 | _1792;
    assign _1743 = _1337[61:61];
    assign _1742 = _1740 == _1912;
    assign _1744 = _1742 & _1743;
    assign _1745 = _1744 & f_tx_last;
    assign _1746 = ~ _1745;
    assign _1740 = _1337[60:57];
    always @* begin
        case (_1740)
        0:
            _1747 = _1746;
        1:
            _1747 = _1085;
        2:
            _1747 = _1086;
        3:
            _1747 = _1087;
        4:
            _1747 = _1098;
        5:
            _1747 = _1105;
        6:
            _1747 = f_flag6;
        7:
            _1747 = f_match_a;
        8:
            _1747 = _1164;
        9:
            _1747 = _1172;
        10:
            _1747 = _1180;
        11:
            _1747 = _1188;
        12:
            _1747 = _1198;
        13:
            _1747 = f_flag13;
        14:
            _1747 = _1236;
        default:
            _1747 = f_flag15;
        endcase
    end
    assign _1748 = _1747 ^ _1743;
    assign _1732 = { _1728,
                     gnd };
    assign _1731 = { gnd,
                     _1728 };
    assign _1733 = _1695 ? _1732 : _1731;
    assign _1728 = _1337[37:23];
    assign _1730 = _1728 == _2015;
    assign _1735 = _1730 ? _1899 : _1733;
    assign _1737 = _1735 == _1899;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1723 <= _2008;
        else
            _1723 <= _1720;
    end
    assign _1712 = { _1708,
                     gnd };
    assign _1711 = { gnd,
                     _1708 };
    assign _1713 = _1628 ? _1712 : _1711;
    assign _1707 = _728[93:79];
    assign _1706 = x_v4[93:79];
    assign _1704 = f_beat == _6597;
    assign _1705 = _720 & _1704;
    assign _1708 = _1705 ? _1707 : _1706;
    assign _1710 = _1708 == _2015;
    assign _1715 = _1710 ? _1899 : _1713;
    assign _1716 = { gnd,
                     _1715 };
    assign _1717 = _1716 + _1684;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1720 <= _2008;
        else
            _1720 <= _1717;
    end
    assign _1724 = _560 ? _1723 : _1720;
    assign _1725 = _1724 < _1622;
    assign _1726 = ~ _1725;
    assign _1698 = { _1696,
                     gnd };
    assign _1696 = _1337[22:8];
    assign _1697 = { gnd,
                     _1696 };
    assign _1695 = _1337[38:38];
    assign _1699 = _1695 ? _1698 : _1697;
    assign _1701 = _1699 == _2063;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1691 <= _2008;
        else
            _1691 <= _1688;
    end
    assign _1684 = { _1919,
                     _1683 };
    assign _1636 = { _1634,
                     gnd };
    assign _1633 = _728[78:64];
    assign _1632 = x_v4[78:64];
    assign _1630 = f_beat == _6597;
    assign _1631 = _720 & _1630;
    assign _1634 = _1631 ? _1633 : _1632;
    assign _1635 = { gnd,
                     _1634 };
    assign _1627 = _728[94:94];
    assign _1626 = x_v4[94:94];
    assign _1624 = f_beat == _6597;
    assign _1625 = _720 & _1624;
    assign _1628 = _1625 ? _1627 : _1626;
    assign _1637 = _1628 ? _1636 : _1635;
    assign _1638 = { gnd,
                     _1637 };
    assign _1685 = _1638 + _1684;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1688 <= _2008;
        else
            _1688 <= _1685;
    end
    assign _1692 = _560 ? _1691 : _1688;
    assign _1622 = { gnd,
                     _1619 };
    assign _1693 = _1622 < _1692;
    assign _1694 = ~ _1693;
    assign _1702 = _1694 | _1701;
    assign _1727 = _1702 & _1726;
    assign _1618 = _1337[56:55];
    always @* begin
        case (_1618)
        0:
            _1619 = f_clk0;
        1:
            _1619 = x_v9;
        2:
            _1619 = x_v8;
        default:
            _1619 = x_v8;
        endcase
    end
    assign _1621 = _1619 == _1899;
    assign _1738 = _1621 ? _1737 : _1727;
    assign _1612 = f_changed_all & f_chgmask2;
    assign _1614 = _1612 == _2208;
    assign _1615 = ~ _1614;
    assign _1611 = f_chgmask2 == _2208;
    assign _1616 = _1611 | _1615;
    assign _1605 = _1337[46:39];
    assign _1603 = _1337[54:47];
    assign _1604 = f_pins_s ^ _1603;
    assign _1606 = _1604 & _1605;
    assign _1608 = _1606 == _2208;
    assign _1609 = f_valid2 & _1608;
    assign _1617 = _1609 & _1616;
    assign _1739 = _1617 & _1738;
    assign _1749 = _1739 & _1748;
    assign _1794 = _1749 & _1793;
    assign _1795 = f_in_eval & _1794;
    assign _1799 = _1795 & _1798;
    assign _1800 = _1799 & _1373;
    assign f_fire2 = _1800 & _1814;
    assign _1818 = f_fire2 ? _2200 : _4152;
    assign _1597 = _1596 == x_v2;
    assign _1598 = ~ _1597;
    assign _1595 = f_chgmask1 == _2208;
    assign _1599 = _1595 | _1598;
    assign _1590 = ~ f_chgmask1;
    assign _1589 = f_changed & f_watch;
    assign _1591 = _1589 & _1590;
    assign _1593 = _1591 == _2208;
    assign _1600 = _1593 & _1599;
    assign _1588 = ~ f_late;
    assign _1601 = _1588 | _1600;
    assign _1372 = _1361 == _2208;
    assign _1369 = f_policy == _2199;
    assign _1355 = ~ f_late;
    assign _1352 = _1350 == _3933;
    assign _1353 = ~ _1352;
    assign _1354 = _1353 & _715;
    assign f_valid3 = _1354 & _1355;
    assign _1359 = f_valid3 ? f_chgmask3 : _2208;
    assign _1343 = ~ f_late;
    assign _1340 = _1338 == _3933;
    assign _1341 = ~ _1340;
    assign _1342 = _1341 & _715;
    assign f_valid2 = _1342 & _1343;
    assign _1347 = f_valid2 ? f_chgmask2 : _2208;
    assign _1335 = f_valid1 ? f_chgmask1 : _2208;
    assign _1326 = f_valid0 ? f_chgmask0 : _2208;
    assign _1327 = f_watch | _1326;
    assign _1336 = _1327 | _1335;
    assign _1348 = _1336 | _1347;
    assign f_relevant = _1348 | _1359;
    assign _1361 = f_multi_eff & f_relevant;
    assign _1363 = _1361 == _2208;
    assign _1364 = ~ _1363;
    assign _1322 = ~ f_late;
    assign _1323 = f_in_eval & _1322;
    assign f_amb_now = _1323 & _1364;
    assign _1366 = ~ f_amb_now;
    assign _1370 = _1366 | _1369;
    assign _1373 = f_late ? _1372 : _1370;
    assign _1316 = f_changed & f_chg_now;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7303 <= _2208;
        else
            _7303 <= x_o38;
    end
    assign _7292 = _7290 ? _2208 : _7287;
    assign _7287 = f_late ? _7284 : _2208;
    assign _7293 = _2095 ? _7292 : _7287;
    assign _7283 = f_changed & f_chg_now;
    assign _7284 = x_v38 | _7283;
    assign _7282 = x_v0 == _4152;
    assign _7285 = _7282 ? _7284 : x_v38;
    assign _7281 = x_v0 == _2200;
    assign _7294 = _7281 ? _7293 : _7285;
    assign _7280 = x_v0 == _2199;
    assign _7295 = _7280 ? _7284 : _7294;
    assign _7297 = f_start_ok ? _2208 : _7295;
    assign _200 = _7297;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o38 <= _2208;
        else
            x_o38 <= _200;
    end
    assign _7304 = _560 ? _7303 : x_o38;
    assign x_v38 = _7304;
    assign f_multi_eff = x_v38 | _1316;
    assign _1583 = f_chgmask1 & f_multi_eff;
    assign _1585 = _1583 == _2208;
    assign _1576 = _1522 == _1899;
    assign _1572 = _1522 == _2063;
    assign _1573 = _1572 & _1554;
    assign _1570 = _1409 == _1511;
    assign _1574 = _1570 | _1573;
    assign _1577 = _1408 ? _1576 : _1574;
    assign _1298 = _1295[7:4];
    assign _1297 = _1295[15:12];
    assign _1299 = _1297 ^ _1298;
    assign _1293 = 16'b1010110011100001;
    assign _7309 = _1295[10:10];
    assign _7308 = _1295[12:12];
    assign _7310 = _7308 ^ _7309;
    assign _7307 = _1295[13:13];
    assign _7311 = _7307 ^ _7310;
    assign _7306 = _1295[15:15];
    assign _7312 = _7306 ^ _7311;
    assign _7305 = _1295[14:0];
    assign _7313 = { _7305,
                     _7312 };
    assign _202 = _7313;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1295 <= _1293;
        else
            _1295 <= _202;
    end
    assign _1296 = _1295[3:0];
    assign _1300 = f_slot ? _1299 : _1296;
    assign _1569 = _1300 == _1912;
    assign _1578 = _1569 | _1577;
    assign _1566 = _1522 == _1899;
    assign _1562 = _1522 == _2063;
    assign _1563 = _1562 & _1554;
    assign _1560 = _1409 == _1511;
    assign _1564 = _1560 | _1563;
    assign _1567 = _1408 ? _1566 : _1564;
    assign _1558 = _1486 == _1899;
    assign _1553 = { _2215,
                     f_adjage1 };
    assign _1554 = _1406 < _1553;
    assign _1544 = _1486 == _2063;
    assign _1555 = _1544 & _1554;
    assign _1542 = _1409 == _1479;
    assign _1556 = _1542 | _1555;
    assign _1559 = _1408 ? _1558 : _1556;
    assign _1265 = _559[3:2];
    assign _7316 = _2183[7:6];
    assign _7315 = _6256 == _4028;
    assign _7317 = _7315 ? _7316 : _1264;
    assign _7318 = _6254 ? _7317 : _1264;
    assign _203 = _7318;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1264 <= _4134;
        else
            _1264 <= _203;
    end
    assign _1541 = f_slot ? _1265 : _1264;
    always @* begin
        case (_1541)
        0:
            _1579 = vdd;
        1:
            _1579 = _1559;
        2:
            _1579 = _1567;
        default:
            _1579 = _1578;
        endcase
    end
    assign _1539 = _1522 == _1899;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7321 <= _4134;
        else
            if (f_slot)
                _7321 <= _205;
    end
    assign _204 = _7321;
    assign _7328 = ~ f_slot;
    assign _7323 = _559[1:0];
    assign _7322 = _2099[1:0];
    assign _7324 = f_slot ? _7323 : _7322;
    assign _7325 = f_start_ok ? _7324 : _207;
    assign _205 = _7325;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7329 <= _4134;
        else
            if (_7328)
                _7329 <= _205;
    end
    assign _206 = _7329;
    assign _7330 = f_slot ? _204 : _206;
    assign _207 = _7330;
    assign _1257 = _207 == _2200;
    assign _1537 = ~ _1257;
    assign _1540 = _1537 | _1539;
    assign _1580 = _1540 | _1579;
    assign _7332 = 6'b111101;
    assign _7331 = _2266[5:0];
    assign _7333 = _7331 == _7332;
    assign _7334 = _5168 & _7333;
    assign _7335 = _7334 ? _2183 : _1247;
    assign _208 = _7335;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1247 <= _2208;
        else
            _1247 <= _208;
    end
    assign _1248 = f_rx_sr ^ _1247;
    assign _1249 = _1248 & _1150;
    assign _1251 = _1249 == _2208;
    assign _1240 = _1092[3:3];
    assign _1241 = _1240 ^ f_slot;
    assign _1242 = _560 & _1241;
    assign _1243 = ~ _1242;
    assign _7339 = _6485 ? _5226 : _7337;
    assign _7337 = _4906 ? _5226 : _1239;
    assign _7340 = _3156 ? _7339 : _7337;
    assign _7342 = _3223 ? _1904 : _7340;
    assign _7344 = _4924 ? _1904 : _7342;
    assign _209 = _7344;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1239 <= _1904;
        else
            _1239 <= _209;
    end
    assign _1244 = _1239 & _1243;
    assign f_flag15 = _1139 ? _1251 : _1244;
    assign _7770 = _7369[7:0];
    assign _7771 = _7770 == _7561;
    assign _7728 = _7369[7:0];
    assign _7729 = _7728 + _7561;
    assign _7730 = { _2208,
                     _7729 };
    assign _7724 = 16'b1010000000000001;
    assign _7722 = _7716[15:1];
    assign _7723 = { _1904,
                     _7722 };
    assign _7725 = _7723 ^ _7724;
    assign _7719 = _7716[15:1];
    assign _7720 = { _1904,
                     _7719 };
    assign _7712 = _7706[15:1];
    assign _7713 = { _1904,
                     _7712 };
    assign _7715 = _7713 ^ _7724;
    assign _7709 = _7706[15:1];
    assign _7710 = { _1904,
                     _7709 };
    assign _7702 = _7696[15:1];
    assign _7703 = { _1904,
                     _7702 };
    assign _7705 = _7703 ^ _7724;
    assign _7699 = _7696[15:1];
    assign _7700 = { _1904,
                     _7699 };
    assign _7692 = _7686[15:1];
    assign _7693 = { _1904,
                     _7692 };
    assign _7695 = _7693 ^ _7724;
    assign _7689 = _7686[15:1];
    assign _7690 = { _1904,
                     _7689 };
    assign _7682 = _7676[15:1];
    assign _7683 = { _1904,
                     _7682 };
    assign _7685 = _7683 ^ _7724;
    assign _7679 = _7676[15:1];
    assign _7680 = { _1904,
                     _7679 };
    assign _7672 = _7666[15:1];
    assign _7673 = { _1904,
                     _7672 };
    assign _7675 = _7673 ^ _7724;
    assign _7669 = _7666[15:1];
    assign _7670 = { _1904,
                     _7669 };
    assign _7662 = _7656[15:1];
    assign _7663 = { _1904,
                     _7662 };
    assign _7665 = _7663 ^ _7724;
    assign _7659 = _7656[15:1];
    assign _7660 = { _1904,
                     _7659 };
    assign _7652 = _7646[15:1];
    assign _7653 = { _1904,
                     _7652 };
    assign _7655 = _7653 ^ _7724;
    assign _7649 = _7646[15:1];
    assign _7650 = { _1904,
                     _7649 };
    assign _7645 = { _2208,
                     _7561 };
    assign _7646 = _7369 ^ _7645;
    assign _7647 = _7646[0:0];
    assign _7656 = _7647 ? _7655 : _7650;
    assign _7657 = _7656[0:0];
    assign _7666 = _7657 ? _7665 : _7660;
    assign _7667 = _7666[0:0];
    assign _7676 = _7667 ? _7675 : _7670;
    assign _7677 = _7676[0:0];
    assign _7686 = _7677 ? _7685 : _7680;
    assign _7687 = _7686[0:0];
    assign _7696 = _7687 ? _7695 : _7690;
    assign _7697 = _7696[0:0];
    assign _7706 = _7697 ? _7705 : _7700;
    assign _7707 = _7706[0:0];
    assign _7716 = _7707 ? _7715 : _7710;
    assign _7717 = _7716[0:0];
    assign _7726 = _7717 ? _7725 : _7720;
    assign _7640 = 8'b00000111;
    assign _7637 = _7632[6:0];
    assign _7639 = { _7637,
                     _1904 };
    assign _7641 = _7639 ^ _7640;
    assign _7634 = _7632[6:0];
    assign _7636 = { _7634,
                     _1904 };
    assign _7627 = _7622[6:0];
    assign _7629 = { _7627,
                     _1904 };
    assign _7631 = _7629 ^ _7640;
    assign _7624 = _7622[6:0];
    assign _7626 = { _7624,
                     _1904 };
    assign _7617 = _7612[6:0];
    assign _7619 = { _7617,
                     _1904 };
    assign _7621 = _7619 ^ _7640;
    assign _7614 = _7612[6:0];
    assign _7616 = { _7614,
                     _1904 };
    assign _7607 = _7602[6:0];
    assign _7609 = { _7607,
                     _1904 };
    assign _7611 = _7609 ^ _7640;
    assign _7604 = _7602[6:0];
    assign _7606 = { _7604,
                     _1904 };
    assign _7597 = _7592[6:0];
    assign _7599 = { _7597,
                     _1904 };
    assign _7601 = _7599 ^ _7640;
    assign _7594 = _7592[6:0];
    assign _7596 = { _7594,
                     _1904 };
    assign _7587 = _7582[6:0];
    assign _7589 = { _7587,
                     _1904 };
    assign _7591 = _7589 ^ _7640;
    assign _7584 = _7582[6:0];
    assign _7586 = { _7584,
                     _1904 };
    assign _7577 = _7572[6:0];
    assign _7579 = { _7577,
                     _1904 };
    assign _7581 = _7579 ^ _7640;
    assign _7574 = _7572[6:0];
    assign _7576 = { _7574,
                     _1904 };
    assign _7567 = _7562[6:0];
    assign _7569 = { _7567,
                     _1904 };
    assign _7571 = _7569 ^ _7640;
    assign _7564 = _7562[6:0];
    assign _7566 = { _7564,
                     _1904 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7560 <= _2208;
        else
            _7560 <= _7557;
    end
    assign _7372 = _1215[2:2];
    assign _7561 = _7372 ? _7560 : f_eng_d;
    assign _7371 = _7369[7:0];
    assign _7562 = _7371 ^ _7561;
    assign _7563 = _7562[7:7];
    assign _7572 = _7563 ? _7571 : _7566;
    assign _7573 = _7572[7:7];
    assign _7582 = _7573 ? _7581 : _7576;
    assign _7583 = _7582[7:7];
    assign _7592 = _7583 ? _7591 : _7586;
    assign _7593 = _7592[7:7];
    assign _7602 = _7593 ? _7601 : _7596;
    assign _7603 = _7602[7:7];
    assign _7612 = _7603 ? _7611 : _7606;
    assign _7613 = _7612[7:7];
    assign _7622 = _7613 ? _7621 : _7616;
    assign _7623 = _7622[7:7];
    assign _7632 = _7623 ? _7631 : _7626;
    assign _7633 = _7632[7:7];
    assign _7642 = _7633 ? _7641 : _7636;
    assign _7643 = { _2208,
                     _7642 };
    assign _7365 = _7346 == _2200;
    assign _7368 = _7365 ? _1899 : _2063;
    assign _7734 = _7346 == _4134;
    assign _7736 = _7734 ? _2063 : _7368;
    assign _7732 = _7360 ? _7731 : _6085;
    assign _7737 = _7349 ? _7736 : _7732;
    assign _210 = _7737;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6085 <= _2063;
        else
            _6085 <= _210;
    end
    assign _7761 = _7360 ? _1904 : _7363;
    assign _7757 = f_w_rx_pin[2:2];
    assign _7755 = f_w_rx_op == _4134;
    assign _7753 = _1234 & _2095;
    assign _7756 = _7753 & _7755;
    assign _7758 = _7756 & _7757;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7750 <= _1904;
        else
            _7750 <= _1234;
    end
    assign _7747 = _336 & _7746;
    assign _7751 = _7747 & _7750;
    assign _7742 = _7741 & _1234;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7745 <= _1904;
        else
            _7745 <= _7742;
    end
    assign _7752 = _7745 | _7751;
    assign _7759 = _7752 | _7758;
    assign _7763 = _7759 ? _5226 : _7761;
    assign _7765 = _7349 ? _1904 : _7763;
    assign _211 = _7765;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7363 <= _1904;
        else
            _7363 <= _211;
    end
    assign _7369 = _7363 ? _7368 : _6085;
    always @* begin
        case (_7346)
        0:
            _7731 = _7369;
        1:
            _7731 = _7643;
        2:
            _7731 = _7726;
        default:
            _7731 = _7730;
        endcase
    end
    assign _7769 = _7731 == _2063;
    assign _7767 = _7346 == _4152;
    assign _7772 = _7767 ? _7771 : _7769;
    assign _7355 = f_act_en & _6301;
    assign _7356 = _7355 & _1234;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7359 <= _1904;
        else
            _7359 <= _7356;
    end
    assign _7351 = _6208 & _1234;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7354 <= _1904;
        else
            _7354 <= _7351;
    end
    assign _7350 = _1215[2:2];
    assign _7360 = _7350 ? _7359 : _7354;
    assign _7773 = _7360 ? _7772 : _1230;
    assign _7346 = _1215[1:0];
    assign _7348 = _7346 == _4134;
    assign _1231 = _1092[5:5];
    assign _1232 = _1231 ^ f_slot;
    assign _1233 = _560 & _1232;
    assign _1234 = ~ _1233;
    assign _7345 = f_start_ok & _1234;
    assign _7349 = _7345 | _7348;
    assign _7775 = _7349 ? _1904 : _7773;
    assign _212 = _7775;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1230 <= _1904;
        else
            _1230 <= _212;
    end
    assign _1235 = _1230 & _1234;
    assign _1223 = _1092[3:3];
    assign _1224 = _1223 ^ f_slot;
    assign _1225 = _560 & _1224;
    assign _1226 = ~ _1225;
    assign _7804 = _7802 ? _5226 : _1222;
    assign _7805 = _3170 ? _7804 : _1222;
    assign _7806 = _6485 ? _1222 : _7805;
    assign _7807 = _3156 ? _7806 : _1222;
    assign _7809 = _3223 ? _1904 : _7807;
    assign _7811 = _4924 ? _1904 : _7809;
    assign _213 = _7811;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1222 <= _1904;
        else
            _1222 <= _213;
    end
    assign _1227 = _1222 & _1226;
    assign _7815 = _2183[2:0];
    assign _7812 = _2266[3:0];
    assign _7814 = _7812 == _4106;
    assign _7816 = _7814 ? _7815 : _1215;
    assign _7817 = _6395 ? _7816 : _1215;
    assign _214 = _7817;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1215 <= _11689;
        else
            _1215 <= _214;
    end
    assign _1216 = _1215[1:0];
    assign _1218 = _1216 == _4134;
    assign _1219 = ~ _1218;
    assign _1236 = _1219 ? _1235 : _1227;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7826 <= _2208;
        else
            _7826 <= x_o13;
    end
    assign _7818 = _6208 ? _7427 : f_prev_rx;
    assign _7820 = f_start_ok ? _2208 : _7818;
    assign _215 = _7820;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o13 <= _2208;
        else
            x_o13 <= _215;
    end
    assign _7827 = _560 ? _7826 : x_o13;
    assign f_prev_rx = _7827;
    assign _1207 = ~ f_prev_rx;
    assign _1208 = f_rx_sr ^ _1207;
    assign _1209 = _1208 & _1150;
    assign _1211 = _1209 == _2208;
    assign _1202 = _1092[3:3];
    assign _1203 = _1202 ^ f_slot;
    assign _1204 = _560 & _1203;
    assign _1205 = ~ _1204;
    assign _7873 = 32'b11000111000001001101110101111011;
    assign _7874 = g_crc_0 == _7873;
    assign _7868 = g_crc_0[31:16];
    assign _7869 = _7868 ^ _7790;
    assign _7870 = _7869 & _7798;
    assign _7872 = _7870 == _2063;
    assign _7875 = _3224 ? _7874 : _7872;
    assign _7843 = _6476 == _7842;
    assign _7844 = ~ _7843;
    assign _7846 = _7836 ? _7845 : g_crc_bad;
    assign _7847 = _3170 ? _7846 : g_crc_bad;
    assign _7848 = _6485 ? g_crc_bad : _7847;
    assign _7849 = _3156 ? _7848 : g_crc_bad;
    assign _7851 = _3223 ? _1904 : _7849;
    assign _217 = _7851;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_crc_bad <= _1904;
        else
            g_crc_bad <= _217;
    end
    assign _7845 = g_crc_bad | _7844;
    assign _7862 = ~ _7845;
    assign _7860 = 6'b000001;
    assign _7861 = g_left_0 == _7860;
    assign _7863 = _7861 ? _7862 : _1201;
    assign _7864 = _7836 ? _7863 : _1201;
    assign _7865 = _3170 ? _7864 : _1201;
    assign _7866 = _6485 ? _1201 : _7865;
    assign _7867 = _3156 ? _7866 : _1201;
    assign _7855 = ~ _4924;
    assign _7853 = ~ _3223;
    assign _7852 = g_rx_push & _7776;
    assign _7854 = _7852 & _7853;
    assign _7856 = _7854 & _7855;
    assign _218 = _7856;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_resid_chk <= _1904;
        else
            g_resid_chk <= _218;
    end
    assign _7876 = g_resid_chk ? _7875 : _7867;
    assign _7878 = _3223 ? _1904 : _7876;
    assign _7880 = _4924 ? _1904 : _7878;
    assign _219 = _7880;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1201 <= _1904;
        else
            _1201 <= _219;
    end
    assign _1206 = _1201 & _1205;
    assign f_flag13 = _1139 ? _1211 : _1206;
    assign _1194 = _1092[3:3];
    assign _1195 = _1194 ^ f_slot;
    assign _1196 = _560 & _1195;
    assign _1197 = ~ _1196;
    assign _1198 = _1193 & _1197;
    assign _1184 = _1092[2:2];
    assign _1185 = _1184 ^ f_slot;
    assign _1186 = _560 & _1185;
    assign _1187 = ~ _1186;
    assign _7884 = _6444 ? _5226 : _7882;
    assign _7882 = _4960 ? _5226 : _1183;
    assign _7885 = _2791 ? _7884 : _7882;
    assign _7887 = _2858 ? _1904 : _7885;
    assign _7889 = _4978 ? _1904 : _7887;
    assign _220 = _7889;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1183 <= _1904;
        else
            _1183 <= _220;
    end
    assign _1188 = _1183 & _1187;
    assign _1176 = _1092[2:2];
    assign _1177 = _1176 ^ f_slot;
    assign _1178 = _560 & _1177;
    assign _1179 = ~ _1178;
    assign _7918 = _7916 ? _5226 : _1175;
    assign _7919 = _2805 ? _7918 : _1175;
    assign _7920 = _6444 ? _1175 : _7919;
    assign _7921 = _2791 ? _7920 : _1175;
    assign _7923 = _2858 ? _1904 : _7921;
    assign _7925 = _4978 ? _1904 : _7923;
    assign _221 = _7925;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1175 <= _1904;
        else
            _1175 <= _221;
    end
    assign _1180 = _1175 & _1179;
    assign _1168 = _1092[2:2];
    assign _1169 = _1168 ^ f_slot;
    assign _1170 = _560 & _1169;
    assign _1171 = ~ _1170;
    assign _7972 = g_crc == _7873;
    assign _7966 = g_crc[31:16];
    assign _7967 = _7966 ^ _7904;
    assign _7968 = _7967 & _7912;
    assign _7970 = _7968 == _2063;
    assign _7973 = _2859 ? _7972 : _7970;
    assign _7941 = _6435 == _7940;
    assign _7942 = ~ _7941;
    assign _7944 = _7934 ? _7943 : g_crc_bad_0;
    assign _7945 = _2805 ? _7944 : g_crc_bad_0;
    assign _7946 = _6444 ? g_crc_bad_0 : _7945;
    assign _7947 = _2791 ? _7946 : g_crc_bad_0;
    assign _7949 = _2858 ? _1904 : _7947;
    assign _222 = _7949;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_crc_bad_0 <= _1904;
        else
            g_crc_bad_0 <= _222;
    end
    assign _7943 = g_crc_bad_0 | _7942;
    assign _7960 = ~ _7943;
    assign _7959 = g_left == _7860;
    assign _7961 = _7959 ? _7960 : _1167;
    assign _7962 = _7934 ? _7961 : _1167;
    assign _7963 = _2805 ? _7962 : _1167;
    assign _7964 = _6444 ? _1167 : _7963;
    assign _7965 = _2791 ? _7964 : _1167;
    assign _7953 = ~ _4978;
    assign _7951 = ~ _2858;
    assign _7950 = g_rx_push_0 & _7890;
    assign _7952 = _7950 & _7951;
    assign _7954 = _7952 & _7953;
    assign _223 = _7954;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_resid_chk_0 <= _1904;
        else
            g_resid_chk_0 <= _223;
    end
    assign _7974 = g_resid_chk_0 ? _7973 : _7965;
    assign _7976 = _2858 ? _1904 : _7974;
    assign _7978 = _4978 ? _1904 : _7976;
    assign _224 = _7978;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1167 <= _1904;
        else
            _1167 <= _224;
    end
    assign _1172 = _1167 & _1171;
    assign _1160 = _1092[2:2];
    assign _1161 = _1160 ^ f_slot;
    assign _1162 = _560 & _1161;
    assign _1163 = ~ _1162;
    assign _1164 = _1159 & _1163;
    assign _7980 = 6'b111111;
    assign _7979 = _2266[5:0];
    assign _7981 = _7979 == _7980;
    assign _7982 = _5168 & _7981;
    assign _7983 = _7982 ? _2183 : _1150;
    assign _225 = _7983;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1150 <= _2206;
        else
            _1150 <= _225;
    end
    assign _1147 = 8'b11111110;
    assign _1151 = _1139 ? _1150 : _1147;
    assign _7985 = _6256 == _4046;
    assign _7986 = _7985 ? _2183 : _1142;
    assign _7987 = _6254 ? _7986 : _1142;
    assign _226 = _7987;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1142 <= _2208;
        else
            _1142 <= _226;
    end
    assign _1143 = _1142[6:0];
    assign _1144 = { _1143,
                     gnd };
    assign _1139 = _608[7:7];
    assign _1145 = _1139 ? _1142 : _1144;
    assign _1146 = f_rx_sr ^ _1145;
    assign _1152 = _1146 & _1151;
    assign f_match_a = _1152 == _2208;
    assign _1135 = x_v20[7:7];
    assign _1133 = x_v20[6:6];
    assign _1131 = x_v20[5:5];
    assign _1129 = x_v20[4:4];
    assign _1127 = x_v20[3:3];
    assign _1125 = x_v20[2:2];
    assign _1123 = x_v20[1:1];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8090 <= _2208;
        else
            _8090 <= x_o20;
    end
    assign _8004 = f_w_rx_op == _2200;
    assign _8002 = f_w_rx_op == _2199;
    assign _8005 = _8002 | _8004;
    assign _8006 = _2095 & _8005;
    assign _8082 = _8006 ? _8081 : _2208;
    assign _8084 = _8000 ? _2208 : _8082;
    assign _227 = _8084;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o20 <= _2208;
        else
            x_o20 <= _227;
    end
    assign _8091 = _560 ? _8090 : x_o20;
    assign x_v20 = _8091;
    assign _1122 = x_v20[0:0];
    assign _1124 = _1122 ^ _1123;
    assign _1126 = _1124 ^ _1125;
    assign _1128 = _1126 ^ _1127;
    assign _1130 = _1128 ^ _1129;
    assign _1132 = _1130 ^ _1131;
    assign _1134 = _1132 ^ _1133;
    assign _1136 = _1134 ^ _1135;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8099 <= _1904;
        else
            _8099 <= x_o19;
    end
    assign _7996 = ~ _3311;
    assign _7994 = f_w_rx_pin[1:1];
    assign _7993 = f_w_rx_op == _4152;
    assign _7995 = _7993 & _7994;
    assign _7997 = _7995 & _7996;
    assign _7990 = f_w_rx_pin[2:2];
    assign _7989 = f_w_rx_op == _4134;
    assign _7991 = _7989 & _7990;
    assign _7998 = _7991 | _7997;
    assign _7999 = _2095 & _7998;
    assign _8000 = f_start_ok | _7999;
    assign _8093 = _8000 ? _1904 : _1137;
    assign _229 = _8093;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o19 <= _1904;
        else
            x_o19 <= _229;
    end
    assign _8100 = _560 ? _8099 : x_o19;
    assign x_v19 = _8100;
    assign _1137 = x_v19 ^ _1136;
    assign _1120 = f_rx_sr[7:7];
    assign _1118 = f_rx_sr[6:6];
    assign _1116 = f_rx_sr[5:5];
    assign _1114 = f_rx_sr[4:4];
    assign _1112 = f_rx_sr[3:3];
    assign _1110 = f_rx_sr[2:2];
    assign _1108 = f_rx_sr[1:1];
    assign _1107 = f_rx_sr[0:0];
    assign _1109 = _1107 ^ _1108;
    assign _1111 = _1109 ^ _1110;
    assign _1113 = _1111 ^ _1112;
    assign _1115 = _1113 ^ _1114;
    assign _1117 = _1115 ^ _1116;
    assign _1119 = _1117 ^ _1118;
    assign _1121 = _1119 ^ _1120;
    assign _1106 = _608[3:3];
    assign f_flag6 = _1106 ? _1137 : _1121;
    assign _8142 = f_rx_used + _3938;
    assign _8140 = f_rx_used - _3938;
    assign _8143 = _3991 ? _8142 : _8140;
    assign _8136 = f_rx_rc - _3938;
    assign _8137 = _4010 ? _8136 : f_rx_rc;
    assign _8132 = ~ _337;
    assign _8126 = ~ f_eng_push;
    assign _8127 = _8109 & _8126;
    assign _8115 = _8109 & f_eng_push;
    assign _8114 = _8113 | _8109;
    assign _8116 = _6219 ? _8115 : _8114;
    assign _8105 = ~ _6219;
    assign _8110 = _8105 & _8109;
    assign _8117 = f_eng_wait ? _8116 : _8110;
    assign _8102 = ~ f_eng_push;
    assign _8101 = ~ f_eng_wait;
    assign _8103 = _8101 & _8102;
    assign _8104 = _337 | _8103;
    assign _8119 = _8104 ? _1904 : _8117;
    assign _231 = _8119;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8113 <= _1904;
        else
            _8113 <= _231;
    end
    assign _8128 = _8113 | _8127;
    assign _8125 = f_eng_wait & _6219;
    assign _8129 = _8125 & _8128;
    assign _8122 = ~ f_eng_push;
    assign _8123 = _8122 | _6219;
    assign _7740 = f_w_rx_pin[1:1];
    assign _7738 = ~ f_entry_now;
    assign _7739 = _6199 & _7738;
    assign _7741 = _7739 & _7740;
    assign _8106 = _7741 & _1104;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8109 <= _1904;
        else
            _8109 <= _8106;
    end
    assign _8120 = ~ f_eng_wait;
    assign _8121 = _8120 & _8109;
    assign _8124 = _8121 & _8123;
    assign _8130 = _8124 | _8129;
    assign _232 = _8130;
    assign _8133 = _232 & _8132;
    assign _8131 = ~ _7746;
    assign _8134 = _8131 | _8133;
    assign _8145 = _8134 ? _8144 : _8137;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8148 <= _11649;
        else
            _8148 <= _8145;
    end
    assign f_rx_rc = _8148;
    assign _4008 = f_rx_rc == _11649;
    assign _4009 = ~ _4008;
    assign _8150 = _2167 == _6593;
    assign _6870 = _2154 & _2159;
    assign _6871 = _6870 & _2164;
    assign _8151 = _6871 & _8150;
    assign _8154 = _8151 ? _5226 : _1904;
    assign _234 = _8154;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4006 <= _1904;
        else
            _4006 <= _234;
    end
    assign _4010 = _4006 & _4009;
    assign _3990 = ~ _337;
    assign _3988 = ~ _1100;
    assign _8161 = ~ _8160;
    assign _8157 = f_eng_wait | f_eng_push;
    assign _8155 = _6141 | _6156;
    assign _8156 = _6109 | _8155;
    assign _8158 = _8156 | _8157;
    assign _8162 = _8158 & _8161;
    assign f_rx_push = _8162;
    assign _3989 = f_rx_push & _3988;
    assign _3991 = _3989 & _3990;
    assign _8138 = _3991 ^ _4010;
    assign _8144 = _8138 ? _8143 : f_rx_used;
    assign _8163 = _337 ? _8137 : _8144;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8166 <= _11649;
        else
            _8166 <= _8163;
    end
    assign f_rx_used = _8166;
    assign _1100 = f_rx_used == _5182;
    assign _1105 = _1100 & _1104;
    assign _1087 = f_rx_sr[0:0];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8208 <= _2208;
        else
            _8208 <= x_o11;
    end
    assign _8196 = f_cmp_op[6:4];
    assign _8198 = _8196 == _5190;
    assign _8193 = _6725 == _6414;
    assign _8194 = ~ _8193;
    assign _8195 = f_cmp_run & _8194;
    assign _8199 = _8195 & _8198;
    assign _8200 = _8199 ? f_cmp_res : _8191;
    assign _8201 = f_cmp_run ? _8200 : _8191;
    assign _8187 = f_tx_sr[7:1];
    assign _8188 = { vdd,
                     _8187 };
    assign _8183 = f_tx_sr[7:4];
    assign _8184 = { _4106,
                     _8183 };
    assign _8180 = f_tx_sr[7:2];
    assign _8181 = { _4152,
                     _8180 };
    assign _8177 = f_tx_sr[7:1];
    assign _8178 = { vdd,
                     _8177 };
    assign _4863 = f_w_rx_pin[1:0];
    assign _4861 = f_w_rx_op == _4134;
    assign _4864 = _4861 ? _4863 : _4134;
    always @* begin
        case (_4864)
        0:
            _8186 = _8178;
        1:
            _8186 = _8181;
        2:
            _8186 = _8184;
        default:
            _8186 = _2206;
        endcase
    end
    assign _8189 = f_entry_now ? _8188 : _8186;
    assign _8175 = _7557[7:7];
    assign _8174 = _7557[6:6];
    assign _8173 = _7557[5:5];
    assign _8172 = _7557[4:4];
    assign _8171 = _7557[3:3];
    assign _8170 = _7557[2:2];
    assign _8169 = _7557[1:1];
    assign _8168 = _7557[0:0];
    assign _8176 = { _8168,
                     _8169,
                     _8170,
                     _8171,
                     _8172,
                     _8173,
                     _8174,
                     _8175 };
    assign _7551 = f_tb_ok & _3316;
    assign _7552 = ~ _7551;
    assign _7553 = { _7552,
                     _7552 };
    assign _7554 = { _7553,
                     _7553 };
    assign _7555 = { _7554,
                     _7554 };
    assign _7556 = f_tb_q | _7555;
    assign _7550 = _1098 ? _2206 : _7548;
    assign _7557 = f_tb_load ? _7556 : _7550;
    always @* begin
        case (f_a_tx_op)
        0:
            _8190 = f_tx_sr;
        1:
            _8190 = _7557;
        2:
            _8190 = _8176;
        default:
            _8190 = _8189;
        endcase
    end
    assign _8191 = f_act_en ? _8190 : f_tx_sr;
    assign _8167 = x_v0 == _4152;
    assign _8202 = _8167 ? _8201 : _8191;
    assign _237 = _8202;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o11 <= _2208;
        else
            x_o11 <= _237;
    end
    assign _8209 = _560 ? _8208 : x_o11;
    assign f_tx_sr = _8209;
    assign _1086 = f_tx_sr[0:0];
    assign _1085 = x_v16 == _2208;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8229 <= _1904;
        else
            _8229 <= x_o18;
    end
    assign f_tx_head_mark = _7547[8:8];
    assign _8220 = { f_tx_head_mark,
                     _7548 };
    assign _8221 = _8220[8:8];
    assign _1097 = ~ _1096;
    assign _1098 = f_tx_empty | _1097;
    assign _8217 = ~ _1098;
    assign _8216 = ~ f_tb_load;
    assign _8218 = _8216 & _8217;
    assign _8222 = _8218 & _8221;
    assign _8213 = f_a_tx_op == _2200;
    assign _8211 = f_a_tx_op == _2199;
    assign _8214 = _8211 | _8213;
    assign _8215 = f_act_en & _8214;
    assign _8223 = _8215 ? _8222 : f_tx_last;
    assign _239 = _8223;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o18 <= _1904;
        else
            x_o18 <= _239;
    end
    assign _8230 = _560 ? _8229 : x_o18;
    assign f_tx_last = _8230;
    assign _1530 = _1328[61:61];
    assign _1529 = _1527 == _1912;
    assign _1531 = _1529 & _1530;
    assign _1532 = _1531 & f_tx_last;
    assign _1533 = ~ _1532;
    assign _1527 = _1328[60:57];
    always @* begin
        case (_1527)
        0:
            _1534 = _1533;
        1:
            _1534 = _1085;
        2:
            _1534 = _1086;
        3:
            _1534 = _1087;
        4:
            _1534 = _1098;
        5:
            _1534 = _1105;
        6:
            _1534 = f_flag6;
        7:
            _1534 = f_match_a;
        8:
            _1534 = _1164;
        9:
            _1534 = _1172;
        10:
            _1534 = _1180;
        11:
            _1534 = _1188;
        12:
            _1534 = _1198;
        13:
            _1534 = f_flag13;
        14:
            _1534 = _1236;
        default:
            _1534 = f_flag15;
        endcase
    end
    assign _1535 = _1534 ^ _1530;
    assign _1519 = { _1515,
                     gnd };
    assign _1518 = { gnd,
                     _1515 };
    assign _1520 = _1482 ? _1519 : _1518;
    assign _1515 = _1328[37:23];
    assign _1517 = _1515 == _2015;
    assign _1522 = _1517 ? _1899 : _1520;
    assign _1524 = _1522 == _1899;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1510 <= _2008;
        else
            _1510 <= _1507;
    end
    assign _1499 = { _1495,
                     gnd };
    assign _1498 = { gnd,
                     _1495 };
    assign _1500 = _1415 ? _1499 : _1498;
    assign _1494 = _728[65:51];
    assign _1493 = x_v5[65:51];
    assign _1491 = f_beat == _6414;
    assign _1492 = _720 & _1491;
    assign _1495 = _1492 ? _1494 : _1493;
    assign _1497 = _1495 == _2015;
    assign _1502 = _1497 ? _1899 : _1500;
    assign _1503 = { gnd,
                     _1502 };
    assign _1504 = _1503 + _1471;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1507 <= _2008;
        else
            _1507 <= _1504;
    end
    assign _1511 = _560 ? _1510 : _1507;
    assign _1512 = _1511 < _1409;
    assign _1513 = ~ _1512;
    assign _1485 = { _1483,
                     gnd };
    assign _1483 = _1328[22:8];
    assign _1484 = { gnd,
                     _1483 };
    assign _1482 = _1328[38:38];
    assign _1486 = _1482 ? _1485 : _1484;
    assign _1488 = _1486 == _2063;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1478 <= _2008;
        else
            _1478 <= _1475;
    end
    assign _1471 = { _1919,
                     _1470 };
    assign _1423 = { _1421,
                     gnd };
    assign _1420 = _728[50:36];
    assign _1419 = x_v5[50:36];
    assign _1417 = f_beat == _6414;
    assign _1418 = _720 & _1417;
    assign _1421 = _1418 ? _1420 : _1419;
    assign _1422 = { gnd,
                     _1421 };
    assign _1414 = _728[66:66];
    assign _1413 = x_v5[66:66];
    assign _1411 = f_beat == _6414;
    assign _1412 = _720 & _1411;
    assign _1415 = _1412 ? _1414 : _1413;
    assign _1424 = _1415 ? _1423 : _1422;
    assign _1425 = { gnd,
                     _1424 };
    assign _1472 = _1425 + _1471;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1475 <= _2008;
        else
            _1475 <= _1472;
    end
    assign _1479 = _560 ? _1478 : _1475;
    assign _1409 = { gnd,
                     _1406 };
    assign _1480 = _1409 < _1479;
    assign _1481 = ~ _1480;
    assign _1489 = _1481 | _1488;
    assign _1514 = _1489 & _1513;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8266 <= _2063;
        else
            _8266 <= x_o8;
    end
    assign _8257 = { _2215,
                     _8256 };
    assign _8250 = f_pre_fix & f_tick;
    assign _8251 = { _11058,
                     _8250 };
    assign _8247 = x_v8 + _11055;
    assign _8243 = x_v8 == _1899;
    assign _8244 = ~ _8243;
    assign _8245 = f_tick & _8244;
    assign _8248 = _8245 ? _8247 : x_v8;
    assign _8240 = f_ent_rst[2:2];
    assign _8241 = f_pre_fix & _8240;
    assign _8252 = _8241 ? _8251 : _8248;
    assign _8238 = f_a_rst[2:2];
    assign _8239 = f_act_en & _8238;
    assign _8258 = _8239 ? _8257 : _8252;
    assign _8260 = f_start_ok ? _2063 : _8258;
    assign _241 = _8260;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o8 <= _2063;
        else
            x_o8 <= _241;
    end
    assign _8267 = _560 ? _8266 : x_o8;
    assign x_v8 = _8267;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8490 <= _2063;
        else
            _8490 <= x_o9;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1872 <= _1912;
        else
            _1872 <= _1869;
    end
    assign _1858 = _1828[0:0];
    assign _1860 = _1858 ? _1013 : _1912;
    assign _1855 = _1828[1:1];
    assign _1857 = _1855 ? _983 : _1912;
    assign _1861 = _1857 < _1860;
    assign _1862 = _1861 ? _1860 : _1857;
    assign _1850 = _1828[2:2];
    assign _1852 = _1850 ? _951 : _1912;
    assign _1847 = _1828[3:3];
    assign _1849 = _1847 ? _921 : _1912;
    assign _1853 = _1849 < _1852;
    assign _1854 = _1853 ? _1852 : _1849;
    assign _1863 = _1854 < _1862;
    assign _1864 = _1863 ? _1862 : _1854;
    assign _1840 = _1828[4:4];
    assign _1842 = _1840 ? _887 : _1912;
    assign _1837 = _1828[5:5];
    assign _1839 = _1837 ? _857 : _1912;
    assign _1843 = _1839 < _1842;
    assign _1844 = _1843 ? _1842 : _1839;
    assign _1832 = _1828[6:6];
    assign _1834 = _1832 ? _825 : _1912;
    assign _1827 = _728[35:28];
    assign _1826 = x_v3[35:28];
    assign _1824 = f_beat == _5190;
    assign _1825 = _720 & _1824;
    assign _1828 = _1825 ? _1827 : _1826;
    assign _1829 = _1828[7:7];
    assign _1831 = _1829 ? _795 : _1912;
    assign _1835 = _1831 < _1834;
    assign _1836 = _1835 ? _1834 : _1831;
    assign _1845 = _1836 < _1844;
    assign _1846 = _1845 ? _1844 : _1836;
    assign _1865 = _1846 < _1864;
    assign _1866 = _1865 ? _1864 : _1846;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1869 <= _1912;
        else
            _1869 <= _1866;
    end
    assign f_adjage3 = _560 ? _1872 : _1869;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1764 <= _1912;
        else
            _1764 <= _1761;
    end
    assign _1675 = _1645[0:0];
    assign _1677 = _1675 ? _1013 : _1912;
    assign _1672 = _1645[1:1];
    assign _1674 = _1672 ? _983 : _1912;
    assign _1678 = _1674 < _1677;
    assign _1679 = _1678 ? _1677 : _1674;
    assign _1667 = _1645[2:2];
    assign _1669 = _1667 ? _951 : _1912;
    assign _1664 = _1645[3:3];
    assign _1666 = _1664 ? _921 : _1912;
    assign _1670 = _1666 < _1669;
    assign _1671 = _1670 ? _1669 : _1666;
    assign _1680 = _1671 < _1679;
    assign _1681 = _1680 ? _1679 : _1671;
    assign _1657 = _1645[4:4];
    assign _1659 = _1657 ? _887 : _1912;
    assign _1654 = _1645[5:5];
    assign _1656 = _1654 ? _857 : _1912;
    assign _1660 = _1656 < _1659;
    assign _1661 = _1660 ? _1659 : _1656;
    assign _1649 = _1645[6:6];
    assign _1651 = _1649 ? _825 : _1912;
    assign _1644 = _728[63:56];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8284 <= _11126;
        else
            _8284 <= x_o4;
    end
    assign _8280 = _8274 ? _728 : x_v4;
    assign _8277 = _8274 ? _728 : x_v4;
    assign _8278 = f_late ? _8277 : x_v4;
    assign _8273 = f_beat == _6597;
    assign _8271 = ~ f_in_compute;
    assign _8274 = _8271 & _8273;
    assign _8275 = _8274 ? _728 : x_v4;
    assign _8270 = x_v0 == _4152;
    assign _8276 = _8270 ? _8275 : x_v4;
    assign _8269 = x_v0 == _2200;
    assign _8279 = _8269 ? _8278 : _8276;
    assign _8268 = x_v0 == _2199;
    assign _8281 = _8268 ? _8280 : _8279;
    assign _243 = _8281;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o4 <= _11126;
        else
            x_o4 <= _243;
    end
    assign _8285 = _560 ? _8284 : x_o4;
    assign x_v4 = _8285;
    assign _1643 = x_v4[63:56];
    assign _1641 = f_beat == _6597;
    assign _1642 = _720 & _1641;
    assign _1645 = _1642 ? _1644 : _1643;
    assign _1646 = _1645[7:7];
    assign _1648 = _1646 ? _795 : _1912;
    assign _1652 = _1648 < _1651;
    assign _1653 = _1652 ? _1651 : _1648;
    assign _1662 = _1653 < _1661;
    assign _1663 = _1662 ? _1661 : _1653;
    assign _1682 = _1663 < _1681;
    assign _1683 = _1682 ? _1681 : _1663;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1761 <= _1912;
        else
            _1761 <= _1683;
    end
    assign f_adjage2 = _560 ? _1764 : _1761;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1551 <= _1912;
        else
            _1551 <= _1548;
    end
    assign _1462 = _1432[0:0];
    assign _1464 = _1462 ? _1013 : _1912;
    assign _1459 = _1432[1:1];
    assign _1461 = _1459 ? _983 : _1912;
    assign _1465 = _1461 < _1464;
    assign _1466 = _1465 ? _1464 : _1461;
    assign _1454 = _1432[2:2];
    assign _1456 = _1454 ? _951 : _1912;
    assign _1451 = _1432[3:3];
    assign _1453 = _1451 ? _921 : _1912;
    assign _1457 = _1453 < _1456;
    assign _1458 = _1457 ? _1456 : _1453;
    assign _1467 = _1458 < _1466;
    assign _1468 = _1467 ? _1466 : _1458;
    assign _1444 = _1432[4:4];
    assign _1446 = _1444 ? _887 : _1912;
    assign _1441 = _1432[5:5];
    assign _1443 = _1441 ? _857 : _1912;
    assign _1447 = _1443 < _1446;
    assign _1448 = _1447 ? _1446 : _1443;
    assign _1436 = _1432[6:6];
    assign _1438 = _1436 ? _825 : _1912;
    assign _1431 = _728[35:28];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8302 <= _11126;
        else
            _8302 <= x_o5;
    end
    assign _8298 = _8292 ? _728 : x_v5;
    assign _8295 = _8292 ? _728 : x_v5;
    assign _8296 = f_late ? _8295 : x_v5;
    assign _8291 = f_beat == _6414;
    assign _8289 = ~ f_in_compute;
    assign _8292 = _8289 & _8291;
    assign _8293 = _8292 ? _728 : x_v5;
    assign _8288 = x_v0 == _4152;
    assign _8294 = _8288 ? _8293 : x_v5;
    assign _8287 = x_v0 == _2200;
    assign _8297 = _8287 ? _8296 : _8294;
    assign _8286 = x_v0 == _2199;
    assign _8299 = _8286 ? _8298 : _8297;
    assign _245 = _8299;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o5 <= _11126;
        else
            x_o5 <= _245;
    end
    assign _8303 = _560 ? _8302 : x_o5;
    assign x_v5 = _8303;
    assign _1430 = x_v5[35:28];
    assign _1428 = f_beat == _6414;
    assign _1429 = _720 & _1428;
    assign _1432 = _1429 ? _1431 : _1430;
    assign _1433 = _1432[7:7];
    assign _1435 = _1433 ? _795 : _1912;
    assign _1439 = _1435 < _1438;
    assign _1440 = _1439 ? _1438 : _1435;
    assign _1449 = _1440 < _1448;
    assign _1450 = _1449 ? _1448 : _1440;
    assign _1469 = _1450 < _1468;
    assign _1470 = _1469 ? _1468 : _1450;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1548 <= _1912;
        else
            _1548 <= _1470;
    end
    assign f_adjage1 = _560 ? _1551 : _1548;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1276 <= _1912;
        else
            _1276 <= _1273;
    end
    assign _1011 = { _11689,
                     f_tick };
    assign _1008 = { _11689,
                     f_tick };
    assign _1005 = f_tage0 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8317 <= _1912;
        else
            _8317 <= x_o37;
    end
    assign _8309 = f_late ? _1012 : _1912;
    assign _8306 = x_v0 == _4152;
    assign _8307 = _8306 ? _1012 : f_tage0;
    assign _8305 = x_v0 == _2200;
    assign _8310 = _8305 ? _8309 : _8307;
    assign _8304 = x_v0 == _2199;
    assign _8311 = _8304 ? _1012 : _8310;
    assign _247 = _8311;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o37 <= _1912;
        else
            x_o37 <= _247;
    end
    assign _8318 = _560 ? _8317 : x_o37;
    assign f_tage0 = _8318;
    assign _1000 = f_tage0 == _4106;
    assign _1001 = ~ _1000;
    assign _998 = f_changed[0:0];
    assign _1002 = _998 & _1001;
    assign _1003 = _1002 & f_tick;
    assign _1006 = _1003 ? _1005 : f_tage0;
    assign _995 = f_changed[0:0];
    assign _996 = ~ _995;
    assign _994 = f_chg_now[0:0];
    assign _997 = _994 & _996;
    assign _1009 = _997 ? _1008 : _1006;
    assign _991 = f_changed[0:0];
    assign _990 = f_chg_now[0:0];
    assign _992 = _990 | _991;
    assign _993 = f_pre_fix & _992;
    assign _1012 = _993 ? _1011 : _1009;
    assign _987 = f_changed_all[0:0];
    assign _988 = _720 & _987;
    assign _1013 = _988 ? _1012 : _1912;
    assign _985 = _747[0:0];
    assign _1014 = _985 ? _1013 : _1912;
    assign _981 = { _11689,
                    f_tick };
    assign _978 = { _11689,
                    f_tick };
    assign _975 = f_tage1 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8332 <= _1912;
        else
            _8332 <= x_o36;
    end
    assign _8324 = f_late ? _982 : _1912;
    assign _8321 = x_v0 == _4152;
    assign _8322 = _8321 ? _982 : f_tage1;
    assign _8320 = x_v0 == _2200;
    assign _8325 = _8320 ? _8324 : _8322;
    assign _8319 = x_v0 == _2199;
    assign _8326 = _8319 ? _982 : _8325;
    assign _249 = _8326;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o36 <= _1912;
        else
            x_o36 <= _249;
    end
    assign _8333 = _560 ? _8332 : x_o36;
    assign f_tage1 = _8333;
    assign _970 = f_tage1 == _4106;
    assign _971 = ~ _970;
    assign _968 = f_changed[1:1];
    assign _972 = _968 & _971;
    assign _973 = _972 & f_tick;
    assign _976 = _973 ? _975 : f_tage1;
    assign _965 = f_changed[1:1];
    assign _966 = ~ _965;
    assign _964 = f_chg_now[1:1];
    assign _967 = _964 & _966;
    assign _979 = _967 ? _978 : _976;
    assign _961 = f_changed[1:1];
    assign _960 = f_chg_now[1:1];
    assign _962 = _960 | _961;
    assign _963 = f_pre_fix & _962;
    assign _982 = _963 ? _981 : _979;
    assign _957 = f_changed_all[1:1];
    assign _958 = _720 & _957;
    assign _983 = _958 ? _982 : _1912;
    assign _955 = _747[1:1];
    assign _984 = _955 ? _983 : _1912;
    assign _1015 = _984 < _1014;
    assign _1016 = _1015 ? _1014 : _984;
    assign _949 = { _11689,
                    f_tick };
    assign _946 = { _11689,
                    f_tick };
    assign _943 = f_tage2 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8347 <= _1912;
        else
            _8347 <= x_o35;
    end
    assign _8339 = f_late ? _950 : _1912;
    assign _8336 = x_v0 == _4152;
    assign _8337 = _8336 ? _950 : f_tage2;
    assign _8335 = x_v0 == _2200;
    assign _8340 = _8335 ? _8339 : _8337;
    assign _8334 = x_v0 == _2199;
    assign _8341 = _8334 ? _950 : _8340;
    assign _251 = _8341;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o35 <= _1912;
        else
            x_o35 <= _251;
    end
    assign _8348 = _560 ? _8347 : x_o35;
    assign f_tage2 = _8348;
    assign _938 = f_tage2 == _4106;
    assign _939 = ~ _938;
    assign _936 = f_changed[2:2];
    assign _940 = _936 & _939;
    assign _941 = _940 & f_tick;
    assign _944 = _941 ? _943 : f_tage2;
    assign _933 = f_changed[2:2];
    assign _934 = ~ _933;
    assign _932 = f_chg_now[2:2];
    assign _935 = _932 & _934;
    assign _947 = _935 ? _946 : _944;
    assign _929 = f_changed[2:2];
    assign _928 = f_chg_now[2:2];
    assign _930 = _928 | _929;
    assign _931 = f_pre_fix & _930;
    assign _950 = _931 ? _949 : _947;
    assign _925 = f_changed_all[2:2];
    assign _926 = _720 & _925;
    assign _951 = _926 ? _950 : _1912;
    assign _923 = _747[2:2];
    assign _952 = _923 ? _951 : _1912;
    assign _919 = { _11689,
                    f_tick };
    assign _916 = { _11689,
                    f_tick };
    assign _913 = f_tage3 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8362 <= _1912;
        else
            _8362 <= x_o34;
    end
    assign _8354 = f_late ? _920 : _1912;
    assign _8351 = x_v0 == _4152;
    assign _8352 = _8351 ? _920 : f_tage3;
    assign _8350 = x_v0 == _2200;
    assign _8355 = _8350 ? _8354 : _8352;
    assign _8349 = x_v0 == _2199;
    assign _8356 = _8349 ? _920 : _8355;
    assign _253 = _8356;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o34 <= _1912;
        else
            x_o34 <= _253;
    end
    assign _8363 = _560 ? _8362 : x_o34;
    assign f_tage3 = _8363;
    assign _908 = f_tage3 == _4106;
    assign _909 = ~ _908;
    assign _906 = f_changed[3:3];
    assign _910 = _906 & _909;
    assign _911 = _910 & f_tick;
    assign _914 = _911 ? _913 : f_tage3;
    assign _903 = f_changed[3:3];
    assign _904 = ~ _903;
    assign _902 = f_chg_now[3:3];
    assign _905 = _902 & _904;
    assign _917 = _905 ? _916 : _914;
    assign _899 = f_changed[3:3];
    assign _898 = f_chg_now[3:3];
    assign _900 = _898 | _899;
    assign _901 = f_pre_fix & _900;
    assign _920 = _901 ? _919 : _917;
    assign _895 = f_changed_all[3:3];
    assign _896 = _720 & _895;
    assign _921 = _896 ? _920 : _1912;
    assign _893 = _747[3:3];
    assign _922 = _893 ? _921 : _1912;
    assign _953 = _922 < _952;
    assign _954 = _953 ? _952 : _922;
    assign _1017 = _954 < _1016;
    assign _1018 = _1017 ? _1016 : _954;
    assign _885 = { _11689,
                    f_tick };
    assign _882 = { _11689,
                    f_tick };
    assign _879 = f_tage4 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8377 <= _1912;
        else
            _8377 <= x_o33;
    end
    assign _8369 = f_late ? _886 : _1912;
    assign _8366 = x_v0 == _4152;
    assign _8367 = _8366 ? _886 : f_tage4;
    assign _8365 = x_v0 == _2200;
    assign _8370 = _8365 ? _8369 : _8367;
    assign _8364 = x_v0 == _2199;
    assign _8371 = _8364 ? _886 : _8370;
    assign _255 = _8371;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o33 <= _1912;
        else
            x_o33 <= _255;
    end
    assign _8378 = _560 ? _8377 : x_o33;
    assign f_tage4 = _8378;
    assign _874 = f_tage4 == _4106;
    assign _875 = ~ _874;
    assign _872 = f_changed[4:4];
    assign _876 = _872 & _875;
    assign _877 = _876 & f_tick;
    assign _880 = _877 ? _879 : f_tage4;
    assign _869 = f_changed[4:4];
    assign _870 = ~ _869;
    assign _868 = f_chg_now[4:4];
    assign _871 = _868 & _870;
    assign _883 = _871 ? _882 : _880;
    assign _865 = f_changed[4:4];
    assign _864 = f_chg_now[4:4];
    assign _866 = _864 | _865;
    assign _867 = f_pre_fix & _866;
    assign _886 = _867 ? _885 : _883;
    assign _861 = f_changed_all[4:4];
    assign _862 = _720 & _861;
    assign _887 = _862 ? _886 : _1912;
    assign _859 = _747[4:4];
    assign _888 = _859 ? _887 : _1912;
    assign _855 = { _11689,
                    f_tick };
    assign _852 = { _11689,
                    f_tick };
    assign _849 = f_tage5 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8392 <= _1912;
        else
            _8392 <= x_o32;
    end
    assign _8384 = f_late ? _856 : _1912;
    assign _8381 = x_v0 == _4152;
    assign _8382 = _8381 ? _856 : f_tage5;
    assign _8380 = x_v0 == _2200;
    assign _8385 = _8380 ? _8384 : _8382;
    assign _8379 = x_v0 == _2199;
    assign _8386 = _8379 ? _856 : _8385;
    assign _257 = _8386;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o32 <= _1912;
        else
            x_o32 <= _257;
    end
    assign _8393 = _560 ? _8392 : x_o32;
    assign f_tage5 = _8393;
    assign _844 = f_tage5 == _4106;
    assign _845 = ~ _844;
    assign _842 = f_changed[5:5];
    assign _846 = _842 & _845;
    assign _847 = _846 & f_tick;
    assign _850 = _847 ? _849 : f_tage5;
    assign _839 = f_changed[5:5];
    assign _840 = ~ _839;
    assign _838 = f_chg_now[5:5];
    assign _841 = _838 & _840;
    assign _853 = _841 ? _852 : _850;
    assign _835 = f_changed[5:5];
    assign _834 = f_chg_now[5:5];
    assign _836 = _834 | _835;
    assign _837 = f_pre_fix & _836;
    assign _856 = _837 ? _855 : _853;
    assign _831 = f_changed_all[5:5];
    assign _832 = _720 & _831;
    assign _857 = _832 ? _856 : _1912;
    assign _829 = _747[5:5];
    assign _858 = _829 ? _857 : _1912;
    assign _889 = _858 < _888;
    assign _890 = _889 ? _888 : _858;
    assign _823 = { _11689,
                    f_tick };
    assign _820 = { _11689,
                    f_tick };
    assign _817 = f_tage6 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8407 <= _1912;
        else
            _8407 <= x_o31;
    end
    assign _8399 = f_late ? _824 : _1912;
    assign _8396 = x_v0 == _4152;
    assign _8397 = _8396 ? _824 : f_tage6;
    assign _8395 = x_v0 == _2200;
    assign _8400 = _8395 ? _8399 : _8397;
    assign _8394 = x_v0 == _2199;
    assign _8401 = _8394 ? _824 : _8400;
    assign _259 = _8401;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o31 <= _1912;
        else
            x_o31 <= _259;
    end
    assign _8408 = _560 ? _8407 : x_o31;
    assign f_tage6 = _8408;
    assign _812 = f_tage6 == _4106;
    assign _813 = ~ _812;
    assign _810 = f_changed[6:6];
    assign _814 = _810 & _813;
    assign _815 = _814 & f_tick;
    assign _818 = _815 ? _817 : f_tage6;
    assign _807 = f_changed[6:6];
    assign _808 = ~ _807;
    assign _806 = f_chg_now[6:6];
    assign _809 = _806 & _808;
    assign _821 = _809 ? _820 : _818;
    assign _803 = f_changed[6:6];
    assign _802 = f_chg_now[6:6];
    assign _804 = _802 | _803;
    assign _805 = f_pre_fix & _804;
    assign _824 = _805 ? _823 : _821;
    assign _799 = f_changed_all[6:6];
    assign _800 = _720 & _799;
    assign _825 = _800 ? _824 : _1912;
    assign _797 = _747[6:6];
    assign _826 = _797 ? _825 : _1912;
    assign _793 = { _11689,
                    f_tick };
    assign _790 = { _11689,
                    f_tick };
    assign _787 = f_tage7 + _4022;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8422 <= _1912;
        else
            _8422 <= x_o30;
    end
    assign _8414 = f_late ? _794 : _1912;
    assign _8411 = x_v0 == _4152;
    assign _8412 = _8411 ? _794 : f_tage7;
    assign _8410 = x_v0 == _2200;
    assign _8415 = _8410 ? _8414 : _8412;
    assign _8409 = x_v0 == _2199;
    assign _8416 = _8409 ? _794 : _8415;
    assign _261 = _8416;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o30 <= _1912;
        else
            x_o30 <= _261;
    end
    assign _8423 = _560 ? _8422 : x_o30;
    assign f_tage7 = _8423;
    assign _773 = f_tage7 == _4106;
    assign _774 = ~ _773;
    assign _771 = f_changed[7:7];
    assign _775 = _771 & _774;
    assign _785 = _775 & f_tick;
    assign _788 = _785 ? _787 : f_tage7;
    assign _768 = f_changed[7:7];
    assign _769 = ~ _768;
    assign _767 = f_chg_now[7:7];
    assign _770 = _767 & _769;
    assign _791 = _770 ? _790 : _788;
    assign _764 = f_changed[7:7];
    assign _763 = f_chg_now[7:7];
    assign _765 = _763 | _764;
    assign _766 = f_pre_fix & _765;
    assign _794 = _766 ? _793 : _791;
    assign _750 = f_changed_all[7:7];
    assign _751 = _720 & _750;
    assign _795 = _751 ? _794 : _1912;
    assign _746 = _728[63:56];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8440 <= _11126;
        else
            _8440 <= x_o6;
    end
    assign _8436 = _8430 ? _728 : x_v6;
    assign _8433 = _8430 ? _728 : x_v6;
    assign _8434 = f_late ? _8433 : x_v6;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _727 <= _11126;
        else
            _727 <= _514;
    end
    assign _728 = _560 ? _727 : _514;
    assign _8429 = f_beat == _6445;
    assign _8427 = ~ f_in_compute;
    assign _8430 = _8427 & _8429;
    assign _8431 = _8430 ? _728 : x_v6;
    assign _8426 = x_v0 == _4152;
    assign _8432 = _8426 ? _8431 : x_v6;
    assign _8425 = x_v0 == _2200;
    assign _8435 = _8425 ? _8434 : _8432;
    assign _8424 = x_v0 == _2199;
    assign _8437 = _8424 ? _8436 : _8435;
    assign _263 = _8437;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o6 <= _11126;
        else
            x_o6 <= _263;
    end
    assign _8441 = _560 ? _8440 : x_o6;
    assign x_v6 = _8441;
    assign _745 = x_v6[63:56];
    assign _743 = f_beat == _6445;
    assign _720 = f_in_fetch | f_late;
    assign _744 = _720 & _743;
    assign _747 = _744 ? _746 : _745;
    assign _748 = _747[7:7];
    assign _796 = _748 ? _795 : _1912;
    assign _827 = _796 < _826;
    assign _828 = _827 ? _826 : _796;
    assign _891 = _828 < _890;
    assign _892 = _891 ? _890 : _828;
    assign _1019 = _892 < _1018;
    assign _1020 = _1019 ? _1018 : _892;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1273 <= _1912;
        else
            _1273 <= _1020;
    end
    assign f_adjage0 = _560 ? _1276 : _1273;
    always @* begin
        case (f_winner)
        0:
            _8254 = f_adjage0;
        1:
            _8254 = f_adjage1;
        2:
            _8254 = f_adjage2;
        default:
            _8254 = f_adjage3;
        endcase
    end
    assign _8256 = f_entry_now ? _1912 : _8254;
    assign _8481 = { _2215,
                     _8256 };
    assign _8477 = f_pre_fix & f_tick;
    assign _8478 = { _11058,
                     _8477 };
    assign _8474 = x_v9 + _11055;
    assign _8470 = x_v9 == _1899;
    assign _8471 = ~ _8470;
    assign _782 = 9'b111111111;
    assign _783 = x_v21 == _782;
    assign _779 = x_v21[5:0];
    assign _781 = _779 == _7980;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8451 <= _1916;
        else
            _8451 <= x_o21;
    end
    assign _8442 = 9'b000000001;
    assign _8443 = x_v21 + _8442;
    assign _8445 = f_start_ok ? _1916 : _8443;
    assign _265 = _8445;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o21 <= _1916;
        else
            x_o21 <= _265;
    end
    assign _8452 = _560 ? _8451 : x_o21;
    assign x_v21 = _8452;
    assign _776 = x_v21[2:0];
    assign _778 = _776 == _5187;
    always @* begin
        case (_758)
        0:
            f_tick = vdd;
        1:
            f_tick = _778;
        2:
            f_tick = _781;
        default:
            f_tick = _783;
        endcase
    end
    assign _8472 = f_tick & _8471;
    assign _8475 = _8472 ? _8474 : x_v9;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8463 <= _11689;
        else
            _8463 <= x_o48;
    end
    assign _8454 = _2095 ? _8235 : _11689;
    assign _8455 = f_in_eval ? _8454 : f_ent_rst;
    assign _8457 = f_start_ok ? _5187 : _8455;
    assign _267 = _8457;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o48 <= _11689;
        else
            x_o48 <= _267;
    end
    assign _8464 = _560 ? _8463 : x_o48;
    assign f_ent_rst = _8464;
    assign _8467 = f_ent_rst[1:1];
    assign _758 = f_rec[54:53];
    assign _760 = _758 == _4134;
    assign _761 = ~ _760;
    assign _756 = f_beat == _6414;
    assign _753 = _608[4:4];
    assign _754 = _753 & f_in_fetch;
    assign _757 = _754 & _756;
    assign f_pre_fix = _757 & _761;
    assign _8468 = f_pre_fix & _8467;
    assign _8479 = _8468 ? _8478 : _8475;
    assign _8465 = f_a_rst[1:1];
    assign _8466 = f_act_en & _8465;
    assign _8482 = _8466 ? _8481 : _8479;
    assign _8484 = f_start_ok ? _2063 : _8482;
    assign _269 = _8484;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o9 <= _2063;
        else
            x_o9 <= _269;
    end
    assign _8491 = _560 ? _8490 : x_o9;
    assign x_v9 = _8491;
    assign _1405 = _1328[56:55];
    always @* begin
        case (_1405)
        0:
            _1406 = f_clk0;
        1:
            _1406 = x_v9;
        2:
            _1406 = x_v8;
        default:
            _1406 = x_v8;
        endcase
    end
    assign _1408 = _1406 == _1899;
    assign _1525 = _1408 ? _1524 : _1514;
    assign _696 = { f_in_eval,
                    f_in_eval };
    assign _697 = { _696,
                    _696 };
    assign _698 = { _697,
                    _697 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8508 <= _2208;
        else
            _8508 <= _8505;
    end
    assign f_chgmask3 = _1349[7:0];
    assign f_chgmask2 = _1337[7:0];
    assign f_chgmask0 = _629[7:0];
    always @* begin
        case (f_winner)
        0:
            _8498 = f_chgmask0;
        1:
            _8498 = f_chgmask1;
        2:
            _8498 = f_chgmask2;
        default:
            _8498 = f_chgmask3;
        endcase
    end
    assign _8499 = _2095 ? _8498 : _2208;
    assign _8500 = ~ _8499;
    assign f_watch = f_rec[48:41];
    assign _8495 = ~ f_watch;
    assign _8496 = f_changed_all & _8495;
    assign _8501 = _8496 & _8500;
    assign _8492 = _608[0:0];
    assign _8493 = f_in_eval & _8492;
    assign _8502 = _8493 ? _8501 : _2208;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8505 <= _2208;
        else
            _8505 <= _8502;
    end
    assign _8509 = _560 ? _8508 : _8505;
    assign f_kept = _8509;
    assign _699 = f_kept & _698;
    assign _686 = _682[4:0];
    assign _683 = _682[7:5];
    assign _685 = f_chip_idle ? _11689 : _683;
    assign _687 = { _685,
                    _686 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _690 <= _2208;
        else
            _690 <= _687;
    end
    assign _678 = _656[4:0];
    assign _675 = _656[7:5];
    assign f_chip_idle = _568;
    assign _677 = f_chip_idle ? _11689 : _675;
    assign _679 = { _677,
                    _678 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _682 <= _2208;
        else
            _682 <= _679;
    end
    assign _691 = _560 ? _690 : _682;
    assign _692 = _691 & f_alt;
    assign _673 = ~ f_alt;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _671 <= _2208;
        else
            _671 <= _584;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _584 <= _2208;
        else
            _584 <= f_pins_c;
    end
    assign _672 = _560 ? _671 : _584;
    assign _674 = _672 & _673;
    assign _693 = _674 | _692;
    assign f_chg_now = f_pins_s ^ _693;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8528 <= _2208;
        else
            _8528 <= x_o7;
    end
    assign _8517 = _7290 ? _2208 : _8515;
    assign _8515 = f_late ? f_changed_all : _2208;
    assign _8518 = _2095 ? _8517 : _8515;
    assign _8512 = x_v0 == _4152;
    assign _8513 = _8512 ? f_changed_all : f_changed;
    assign _8511 = x_v0 == _2200;
    assign _8519 = _8511 ? _8518 : _8513;
    assign _8510 = x_v0 == _2199;
    assign _8520 = _8510 ? f_changed_all : _8519;
    assign _8522 = f_start_ok ? _2208 : _8520;
    assign _273 = _8522;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o7 <= _2208;
        else
            x_o7 <= _273;
    end
    assign _8529 = _560 ? _8528 : x_o7;
    assign f_changed = _8529;
    assign _695 = f_changed | f_chg_now;
    assign f_changed_all = _695 | _699;
    assign _1399 = f_changed_all & f_chgmask1;
    assign _1401 = _1399 == _2208;
    assign _1402 = ~ _1401;
    assign f_chgmask1 = _1328[7:0];
    assign _1398 = f_chgmask1 == _2208;
    assign _1403 = _1398 | _1402;
    assign _1392 = _1328[46:39];
    assign _1390 = _1328[54:47];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _655 <= _11649;
        else
            _655 <= _652;
    end
    assign _6788 = f_cmp_a[7:1];
    assign _6787 = _6777 & f_cmp_c;
    assign _6789 = { _6787,
                     _6788 };
    assign _6786 = f_cmp_a ^ f_cmp_b;
    assign _6785 = f_cmp_a & f_cmp_b;
    assign _6780 = f_cmp_c ^ _6765;
    assign _6777 = f_cmp_op[3:3];
    assign _6776 = _6725 == _6445;
    assign _6778 = _6776 & _6777;
    assign _6774 = _6725 == _6597;
    assign _6779 = _6774 | _6778;
    assign _6781 = _6779 ? _6780 : _6765;
    assign _6782 = { _2208,
                     _6781 };
    assign _6766 = { _6765,
                     _6765 };
    assign _6767 = { _6766,
                     _6766 };
    assign _6768 = { _6767,
                     _6767 };
    assign _6759 = f_cmp_op[21:14];
    assign _6756 = f_clk0[15:8];
    assign _6755 = f_clk0[7:0];
    assign _6757 = _6742 ? _6756 : _6755;
    assign _6749 = f_tb_ok & _3316;
    assign _6750 = ~ _6749;
    assign _6751 = { _6750,
                     _6750 };
    assign _6752 = { _6751,
                     _6751 };
    assign _6753 = { _6752,
                     _6752 };
    assign _6754 = f_tb_q | _6753;
    assign _6748 = f_cmp_op[12:10];
    always @* begin
        case (_6748)
        0:
            _6758 = f_cmp_r0;
        1:
            _6758 = f_cmp_r1;
        2:
            _6758 = f_cmp_r2;
        3:
            _6758 = f_cmp_r3;
        4:
            _6758 = f_rx_sr;
        5:
            _6758 = _6754;
        6:
            _6758 = x_v16;
        default:
            _6758 = _6757;
        endcase
    end
    assign f_cmp_b = _6739 ? _6759 : _6758;
    assign _6769 = f_cmp_b ^ _6768;
    assign _6770 = { gnd,
                     _6769 };
    assign _6744 = f_clk0[15:8];
    assign _6743 = f_clk0[7:0];
    assign _6741 = f_cmp_op[14:14];
    assign _6739 = f_cmp_op[13:13];
    assign _6740 = ~ _6739;
    assign _6742 = _6740 & _6741;
    assign _6745 = _6742 ? _6744 : _6743;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8573 <= _2208;
        else
            _8573 <= x_o16;
    end
    assign _8564 = f_cmp_op[6:4];
    assign _8566 = _8564 == _6593;
    assign _8561 = _6725 == _6414;
    assign _8562 = ~ _8561;
    assign _8563 = f_cmp_run & _8562;
    assign _8567 = _8563 & _8566;
    assign _8568 = _8567 ? f_cmp_res : _8559;
    assign _8569 = f_cmp_run ? _8568 : _8559;
    assign _8530 = 8'b00001000;
    assign _8534 = _6256 == _4106;
    assign _8535 = _8534 ? _2183 : _8532;
    assign _8536 = _6254 ? _8535 : _8532;
    assign _275 = _8536;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8532 <= _8530;
        else
            _8532 <= _275;
    end
    assign _8556 = x_v16 + _6134;
    assign _8541 = _6256 == _4100;
    assign _8542 = _8541 ? _2183 : _8539;
    assign _8543 = _6254 ? _8542 : _8539;
    assign _276 = _8543;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8539 <= _7640;
        else
            _8539 <= _276;
    end
    assign _8554 = _2099[7:7];
    assign _8557 = _8554 ? _8556 : _8539;
    assign _8553 = x_v16 - _6134;
    assign _8550 = f_rec[22:21];
    assign _8548 = _1349[90:89];
    assign _8547 = _1337[90:89];
    assign _8546 = _1328[90:89];
    assign _8545 = _629[90:89];
    always @* begin
        case (f_winner)
        0:
            _8549 = _8545;
        1:
            _8549 = _8546;
        2:
            _8549 = _8547;
        default:
            _8549 = _8548;
        endcase
    end
    assign _8551 = f_entry_now ? _8550 : _8549;
    always @* begin
        case (_8551)
        0:
            _8558 = x_v16;
        1:
            _8558 = _8553;
        2:
            _8558 = _8557;
        default:
            _8558 = _8532;
        endcase
    end
    assign _8559 = f_act_en ? _8558 : x_v16;
    assign _8544 = x_v0 == _4152;
    assign _8570 = _8544 ? _8569 : _8559;
    assign _277 = _8570;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o16 <= _2208;
        else
            x_o16 <= _277;
    end
    assign _8574 = _560 ? _8573 : x_o16;
    assign x_v16 = _8574;
    assign _8581 = f_tb_infl ? _5226 : f_tb_ok;
    assign _8583 = _8576 ? _1904 : _8581;
    assign _8585 = f_cmp_ptr ? _1904 : _8583;
    assign _8587 = _6906 ? _1904 : _8585;
    assign _279 = _8587;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_ok <= _1904;
        else
            f_tb_ok <= _279;
    end
    assign _6733 = f_tb_ok & _3316;
    assign _6734 = ~ _6733;
    assign _6735 = { _6734,
                     _6734 };
    assign _6736 = { _6735,
                     _6735 };
    assign _6737 = { _6736,
                     _6736 };
    assign _3396 = ~ f_tb_wv;
    assign _3329 = f_pkt_tx_req1 | _2442;
    assign _3330 = ~ _3329;
    assign _2337 = ~ _2336;
    assign _2332 = ~ _2331;
    assign _8620 = _8618 ? _5226 : _2321;
    assign _8622 = _8611 ? _1904 : _8620;
    assign _280 = _8622;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2321 <= _1904;
        else
            _2321 <= _280;
    end
    assign _2317 = ~ _2316;
    assign _2327 = _2324 | _2326;
    assign _10709 = ~ _2941;
    assign _10710 = _2388 & _10709;
    assign _10711 = _10710 | _3242;
    assign _10714 = _10711 ? _2199 : _2200;
    assign _10702 = ~ _3266;
    assign _10703 = _3258 & _10702;
    assign _10704 = _1193 | _10703;
    assign _10705 = _10704 | _10694;
    assign _10707 = _10705 ? _2200 : _10701;
    assign _10688 = g_run_0 + _6445;
    assign _10685 = g_run_0 + _6445;
    assign _10681 = vdd == g_last_0;
    assign _10679 = g_run_0 == _11689;
    assign _10680 = ~ _10679;
    assign _10682 = _10680 & _10681;
    assign _10686 = _10682 ? _10685 : _6445;
    assign _10677 = _3160 == _2200;
    assign _10689 = _10677 ? _10688 : _10686;
    assign _10690 = _10689 == _3167;
    assign _10671 = g_run_0 + _6445;
    assign _10667 = gnd == g_last_0;
    assign _10665 = g_run_0 == _11689;
    assign _10666 = ~ _10665;
    assign _10668 = _10666 & _10667;
    assign _10672 = _10668 ? _10671 : _6445;
    assign _10663 = _3160 == _2200;
    assign _10674 = _10663 ? _11689 : _10672;
    assign _10675 = _10674 == _3167;
    assign _10691 = _6476 ? _10690 : _10675;
    assign _10692 = _3163 & _10691;
    assign _10693 = ~ _10692;
    assign _10659 = g_left_0 == _7860;
    assign _10657 = g_left_0 == _3933;
    assign _10660 = _7836 ? _10659 : _10657;
    assign _10652 = g_cnt_0 + _11055;
    assign _10653 = _10652 == _3195;
    assign _10650 = g_cnt_0 == _3195;
    assign _10654 = _3197 ? _10653 : _10650;
    assign _10648 = ~ _6485;
    assign _10646 = ~ g_hunt_0;
    assign _10647 = _3156 & _10646;
    assign _10649 = _10647 & _10648;
    assign _10655 = _10649 & _10654;
    assign _10661 = _10655 & _10660;
    assign _10694 = _10661 & _10693;
    assign _10696 = _10694 ? _4152 : _10645;
    assign _10698 = _6485 ? _4134 : _10696;
    assign _10642 = _3266 ? _10640 : _4152;
    assign _10636 = _2396 & _2972;
    assign _10638 = _10636 ? _2200 : g_mode_0;
    assign _10640 = _3244 ? _2200 : _10638;
    assign _10643 = _3258 ? _10642 : _10640;
    assign _10645 = _4906 ? _4134 : _10643;
    assign _3119 = _3113 == _2063;
    assign _3116 = _3032 == _3113;
    assign _3107 = _2996[15:2];
    assign _3108 = { _4134,
                     _3107 };
    assign _3104 = _2996[15:1];
    assign _3105 = { _1904,
                     _3104 };
    assign _3109 = _3105 + _3108;
    assign _3101 = _2996[15:1];
    assign _3102 = { _1904,
                     _3101 };
    assign _3099 = _2388 & _2975;
    assign _3110 = _3099 ? _3109 : _3102;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3113 <= _2063;
        else
            _3113 <= _3110;
    end
    assign _3114 = g_ph_0 == _3113;
    assign _3098 = ~ _3097;
    assign _3115 = _3098 & _3114;
    assign _3117 = _3091 ? _3116 : _3115;
    assign _3120 = _2985 ? _3119 : _3117;
    assign _10588 = ~ _3071;
    assign _10586 = ~ _6465;
    assign _10584 = ~ _2941;
    assign _10585 = _2975 & _10584;
    assign _10587 = _10585 & _10586;
    assign _10589 = _10587 & _10588;
    assign _10582 = ~ _7801;
    assign _10583 = g_hunt_0 & _10582;
    assign _10590 = _10583 & _10589;
    assign _10591 = _3170 ? _10590 : _10581;
    assign _6483 = _6476 == _6482;
    assign _6484 = ~ _6483;
    assign _3167 = _3159[4:2];
    assign _10561 = g_run_0 + _6445;
    assign _10562 = _6476 ? _10561 : _11689;
    assign _10557 = g_run_0 + _6445;
    assign _10553 = _6476 == g_last_0;
    assign _10551 = g_run_0 == _11689;
    assign _10552 = ~ _10551;
    assign _10554 = _10552 & _10553;
    assign _10558 = _10554 ? _10557 : _6445;
    assign _10549 = _3160 == _2200;
    assign _10563 = _10549 ? _10562 : _10558;
    assign _10564 = _6485 ? _10547 : _10563;
    assign _10543 = g_run_0 + _6445;
    assign _10544 = _8893 ? _10543 : _11689;
    assign _10539 = g_run_0 + _6445;
    assign _10535 = _8893 == g_last_0;
    assign _10533 = g_run_0 == _11689;
    assign _10534 = ~ _10533;
    assign _10536 = _10534 & _10535;
    assign _10540 = _10536 ? _10539 : _6445;
    assign _10531 = _3160 == _2200;
    assign _10545 = _10531 ? _10544 : _10540;
    assign _10546 = _3266 ? _10545 : g_run_0;
    assign _3246 = ~ _2388;
    assign _10516 = ~ _2436;
    assign _10509 = _2408 ? _5226 : _2403;
    assign _281 = _2403;
    assign _6356 = ~ _281;
    assign _6350 = _1092[3:3];
    assign _6349 = _1092[0:0];
    assign _6351 = _6349 ^ _6350;
    assign _6352 = _560 & _6351;
    assign _6353 = ~ _6352;
    assign _6354 = ~ _6353;
    assign _10139 = _407 + _3938;
    assign _10137 = _407 - _3938;
    assign _10140 = _7449 ? _10139 : _10137;
    assign _6111 = _407 == _5182;
    assign _7448 = ~ _6111;
    assign _7445 = ~ _6097;
    assign _8628 = _8625 ? _5226 : _1904;
    assign _282 = _8628;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6585 <= _1904;
        else
            _6585 <= _282;
    end
    assign _7446 = _6585 & _7445;
    assign _6104 = _1092[2:2];
    assign _6103 = _1092[0:0];
    assign _6105 = _6103 ^ _6104;
    assign _6106 = _560 & _6105;
    assign _6107 = ~ _6106;
    assign _6099 = _1092[2:2];
    assign _6098 = _1092[1:1];
    assign _6100 = _6098 ^ _6099;
    assign _6101 = _560 & _6100;
    assign _6102 = ~ _6101;
    assign _6108 = _6097 ? _6107 : _6102;
    assign _6094 = _2312 & _2316;
    assign _6095 = ~ _6094;
    assign _2914 = ~ g_rx_push_0;
    assign _2908 = g_bitpos + _6445;
    assign _2903 = ~ _2804;
    assign g_tx_bit = _2893 & _2901;
    assign _2904 = g_tx_bit & _2903;
    assign _2905 = _2904 & g_data_left;
    assign _2906 = _2845 | _2905;
    assign _2909 = _2906 ? _2908 : g_bitpos;
    assign _2911 = _2909 == _11689;
    assign _2912 = ~ _2911;
    assign _2874 = ~ _2859;
    assign _2873 = _2872 & _2316;
    assign _2875 = _2873 & _2874;
    assign _2913 = _2875 & _2912;
    assign _2915 = _2913 & _2914;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2918 <= _1904;
        else
            _2918 <= _2915;
    end
    assign _2860 = _2858 & _2859;
    assign _2861 = ~ _2860;
    assign _2850 = g_bitpos == _5187;
    assign _2837 = g_cnt[5:0];
    assign _2842 = _2837 < _2841;
    assign _2843 = ~ _2842;
    assign _2834 = 10'b0000000000;
    assign _2833 = g_cnt[15:6];
    assign _2835 = _2833 == _2834;
    assign _2836 = ~ _2835;
    assign _2844 = _2836 | _2843;
    assign _2810 = ~ g_hunt;
    assign _10126 = ~ _2570;
    assign _10127 = _2316 & _10126;
    assign _10128 = _10127 | _2877;
    assign _10131 = _10128 ? _2199 : _2200;
    assign _10119 = ~ _2901;
    assign _10120 = _2893 & _10119;
    assign _10121 = _1159 | _10120;
    assign _10122 = _10121 | _10111;
    assign _10124 = _10122 ? _2200 : _10118;
    assign _10105 = g_run + _6445;
    assign _10102 = g_run + _6445;
    assign _10098 = vdd == g_last;
    assign _10096 = g_run == _11689;
    assign _10097 = ~ _10096;
    assign _10099 = _10097 & _10098;
    assign _10103 = _10099 ? _10102 : _6445;
    assign _10094 = _2795 == _2200;
    assign _10106 = _10094 ? _10105 : _10103;
    assign _10107 = _10106 == _2802;
    assign _10088 = g_run + _6445;
    assign _10084 = gnd == g_last;
    assign _10082 = g_run == _11689;
    assign _10083 = ~ _10082;
    assign _10085 = _10083 & _10084;
    assign _10089 = _10085 ? _10088 : _6445;
    assign _10080 = _2795 == _2200;
    assign _10091 = _10080 ? _11689 : _10089;
    assign _10092 = _10091 == _2802;
    assign _10108 = _6435 ? _10107 : _10092;
    assign _10109 = _2798 & _10108;
    assign _10110 = ~ _10109;
    assign _10076 = g_left == _7860;
    assign _10074 = g_left == _3933;
    assign _10077 = _7934 ? _10076 : _10074;
    assign _10069 = g_cnt + _11055;
    assign _10070 = _10069 == _2830;
    assign _10067 = g_cnt == _2830;
    assign _10071 = _2832 ? _10070 : _10067;
    assign _10065 = ~ _6444;
    assign _10063 = ~ g_hunt;
    assign _10064 = _2791 & _10063;
    assign _10066 = _10064 & _10065;
    assign _10072 = _10066 & _10071;
    assign _10078 = _10072 & _10077;
    assign _10111 = _10078 & _10110;
    assign _10113 = _10111 ? _4152 : _10062;
    assign _10115 = _6444 ? _4134 : _10113;
    assign _10059 = _2901 ? _10057 : _4152;
    assign _10053 = _2324 & _2601;
    assign _10055 = _10053 ? _2200 : g_mode;
    assign _10057 = _2879 ? _2200 : _10055;
    assign _10060 = _2893 ? _10059 : _10057;
    assign _8660 = _2901 ? _8659 : _8631;
    assign _8661 = _2893 ? _8660 : _8631;
    assign _283 = _8661;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8631 <= _1904;
        else
            _8631 <= _283;
    end
    assign _8673 = ~ _8659;
    assign _8671 = ~ f_lane0_out;
    assign _8672 = _8659 ? f_lane0_out : _8671;
    always @* begin
        case (_2602)
        0:
            _8674 = _8659;
        1:
            _8674 = _8672;
        2:
            _8674 = _8673;
        default:
            _8674 = _8659;
        endcase
    end
    assign _8675 = _2901 ? _8674 : _5226;
    assign _8676 = _2893 ? _8675 : f_lane0_out;
    assign _8668 = ~ _2892;
    assign _8665 = _2602 == _2200;
    assign _8662 = ~ _2316;
    assign _8663 = _2326 & _8662;
    assign _8666 = _8663 & _8665;
    assign _8667 = _8666 & _2790;
    assign _8669 = _8667 & _8668;
    assign _8677 = _8669 ? _8631 : _8676;
    assign _8679 = _4960 ? _5226 : _8677;
    assign _8681 = _2872 ? _5226 : _8679;
    assign _8683 = _2858 ? _5226 : _8681;
    assign _8685 = _4978 ? _5226 : _8683;
    assign _284 = _8685;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _284;
    end
    assign _4958 = _2594 == f_lane0_out;
    assign _4959 = ~ _4958;
    assign _2751 = _2745 == _2063;
    assign _2748 = _2664 == _2745;
    assign _2739 = _2625[15:2];
    assign _2740 = { _4134,
                     _2739 };
    assign _2736 = _2625[15:1];
    assign _2737 = { _1904,
                     _2736 };
    assign _2741 = _2737 + _2740;
    assign _2733 = _2625[15:1];
    assign _2734 = { _1904,
                     _2733 };
    assign _2731 = _2316 & _2604;
    assign _2742 = _2731 ? _2741 : _2734;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2745 <= _2063;
        else
            _2745 <= _2742;
    end
    assign _2746 = g_ph == _2745;
    assign _2730 = ~ _2729;
    assign _2747 = _2730 & _2746;
    assign _2749 = _2723 ? _2748 : _2747;
    assign _2752 = _2614 ? _2751 : _2749;
    assign _10009 = ~ _2703;
    assign _10007 = ~ _6424;
    assign _10005 = ~ _2570;
    assign _10006 = _2604 & _10005;
    assign _10008 = _10006 & _10007;
    assign _10010 = _10008 & _10009;
    assign _10003 = ~ _7915;
    assign _10004 = g_hunt & _10003;
    assign _10011 = _10004 & _10010;
    assign _10012 = _2805 ? _10011 : _10002;
    assign _6442 = _6435 == _6441;
    assign _6443 = ~ _6442;
    assign _2802 = _2794[4:2];
    assign _9982 = g_run + _6445;
    assign _9983 = _6435 ? _9982 : _11689;
    assign _9978 = g_run + _6445;
    assign _9974 = _6435 == g_last;
    assign _9972 = g_run == _11689;
    assign _9973 = ~ _9972;
    assign _9975 = _9973 & _9974;
    assign _9979 = _9975 ? _9978 : _6445;
    assign _9970 = _2795 == _2200;
    assign _9984 = _9970 ? _9983 : _9979;
    assign _9985 = _6444 ? _9968 : _9984;
    assign _9964 = g_run + _6445;
    assign _9965 = _8659 ? _9964 : _11689;
    assign _9960 = g_run + _6445;
    assign _8688 = _6444 ? _8687 : _6435;
    assign _8686 = _2901 ? _8659 : g_last;
    assign _8687 = _2893 ? _8686 : g_last;
    assign _8689 = _2791 ? _8688 : _8687;
    assign _8691 = _2858 ? _5226 : _8689;
    assign _285 = _8691;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_last <= vdd;
        else
            g_last <= _285;
    end
    assign _6440 = ~ g_last;
    assign _6437 = _2795 == _2199;
    assign _6441 = _6437 ? _6440 : gnd;
    assign _8656 = _8648[7:7];
    assign _8655 = _8648[6:6];
    assign _8654 = _8648[5:5];
    assign _8653 = _8648[4:4];
    assign _8652 = _8648[3:3];
    assign _8651 = _8648[2:2];
    assign _8650 = _8648[1:1];
    assign _8646 = _8638[7:7];
    assign _8645 = _8638[6:6];
    assign _8644 = _8638[5:5];
    assign _8643 = _8638[4:4];
    assign _8642 = _8638[3:3];
    assign _8641 = _8638[2:2];
    assign _8640 = _8638[1:1];
    assign _8639 = _8638[0:0];
    assign _8647 = { _8639,
                     _8640,
                     _8641,
                     _8642,
                     _8643,
                     _8644,
                     _8645,
                     _8646 };
    assign _8648 = _8632 ? _8638 : _8647;
    assign _8649 = _8648[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _8657 = _8649;
        1:
            _8657 = _8650;
        2:
            _8657 = _8651;
        3:
            _8657 = _8652;
        4:
            _8657 = _8653;
        5:
            _8657 = _8654;
        6:
            _8657 = _8655;
        default:
            _8657 = _8656;
        endcase
    end
    assign _7939 = _2315[7:7];
    assign _8702 = _451[0:0];
    assign _8703 = ~ _8702;
    assign _8699 = 5'b01100;
    assign _8698 = _2266[4:0];
    assign _8700 = _8698 == _8699;
    assign _8695 = _2266[5:5];
    assign _8697 = _8695 == _1904;
    assign _8701 = _8697 & _8700;
    assign _8704 = _8701 & _8703;
    assign _8705 = _8704 ? _2183 : _8694;
    assign _8706 = _6621 ? _8705 : _8694;
    assign _286 = _8706;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8694 <= _2208;
        else
            _8694 <= _286;
    end
    assign _8717 = _451[0:0];
    assign _8718 = ~ _8717;
    assign _8714 = 5'b01101;
    assign _8713 = _2266[4:0];
    assign _8715 = _8713 == _8714;
    assign _8710 = _2266[5:5];
    assign _8712 = _8710 == _1904;
    assign _8716 = _8712 & _8715;
    assign _8719 = _8716 & _8718;
    assign _8720 = _8719 ? _2183 : _8709;
    assign _8721 = _6621 ? _8720 : _8709;
    assign _287 = _8721;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8709 <= _2208;
        else
            _8709 <= _287;
    end
    assign _8732 = _451[0:0];
    assign _8733 = ~ _8732;
    assign _8729 = 5'b01110;
    assign _8728 = _2266[4:0];
    assign _8730 = _8728 == _8729;
    assign _8725 = _2266[5:5];
    assign _8727 = _8725 == _1904;
    assign _8731 = _8727 & _8730;
    assign _8734 = _8731 & _8733;
    assign _8735 = _8734 ? _2183 : _8724;
    assign _8736 = _6621 ? _8735 : _8724;
    assign _288 = _8736;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8724 <= _2208;
        else
            _8724 <= _288;
    end
    assign _8747 = _451[0:0];
    assign _8748 = ~ _8747;
    assign _8744 = 5'b01111;
    assign _8743 = _2266[4:0];
    assign _8745 = _8743 == _8744;
    assign _8740 = _2266[5:5];
    assign _8742 = _8740 == _1904;
    assign _8746 = _8742 & _8745;
    assign _8749 = _8746 & _8748;
    assign _8750 = _8749 ? _2183 : _8739;
    assign _8751 = _6621 ? _8750 : _8739;
    assign _289 = _8751;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8739 <= _2208;
        else
            _8739 <= _289;
    end
    assign _8859 = { _8739,
                     _8724,
                     _8709,
                     _8694 };
    assign _8852 = g_crc[30:0];
    assign _8854 = { _8852,
                     _1904 };
    assign _8845 = g_crc[31:31];
    assign _8846 = _6435 ^ _8845;
    assign _8848 = _8846 ? _8821 : _2172;
    assign _8842 = g_crc[30:0];
    assign _8844 = { _8842,
                     _1904 };
    assign _8849 = _8844 ^ _8848;
    assign _8834 = g_cnt[5:0];
    assign _8839 = _8834 < _8838;
    assign _8840 = ~ _8839;
    assign _8829 = g_cnt[15:6];
    assign _8831 = _8829 == _2834;
    assign _8832 = ~ _8831;
    assign _8828 = ~ _7890;
    assign _8833 = _8828 | _8832;
    assign _8841 = _8833 | _8840;
    assign _8850 = _8841 ? _8849 : _8827;
    assign _8851 = _2832 ? _8850 : _8827;
    assign _8855 = _7934 ? _8854 : _8851;
    assign _8856 = _2805 ? _8855 : _8827;
    assign _8857 = _6444 ? _8827 : _8856;
    assign _8762 = _451[0:0];
    assign _8763 = ~ _8762;
    assign _8759 = 5'b01000;
    assign _8758 = _2266[4:0];
    assign _8760 = _8758 == _8759;
    assign _8755 = _2266[5:5];
    assign _8757 = _8755 == _1904;
    assign _8761 = _8757 & _8760;
    assign _8764 = _8761 & _8763;
    assign _8765 = _8764 ? _2183 : _8754;
    assign _8766 = _6621 ? _8765 : _8754;
    assign _290 = _8766;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8754 <= _2208;
        else
            _8754 <= _290;
    end
    assign _8777 = _451[0:0];
    assign _8778 = ~ _8777;
    assign _8774 = 5'b01001;
    assign _8773 = _2266[4:0];
    assign _8775 = _8773 == _8774;
    assign _8770 = _2266[5:5];
    assign _8772 = _8770 == _1904;
    assign _8776 = _8772 & _8775;
    assign _8779 = _8776 & _8778;
    assign _8780 = _8779 ? _2183 : _8769;
    assign _8781 = _6621 ? _8780 : _8769;
    assign _291 = _8781;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8769 <= _2208;
        else
            _8769 <= _291;
    end
    assign _8792 = _451[0:0];
    assign _8793 = ~ _8792;
    assign _8789 = 5'b01010;
    assign _8788 = _2266[4:0];
    assign _8790 = _8788 == _8789;
    assign _8785 = _2266[5:5];
    assign _8787 = _8785 == _1904;
    assign _8791 = _8787 & _8790;
    assign _8794 = _8791 & _8793;
    assign _8795 = _8794 ? _2183 : _8784;
    assign _8796 = _6621 ? _8795 : _8784;
    assign _292 = _8796;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8784 <= _2208;
        else
            _8784 <= _292;
    end
    assign _8807 = _451[0:0];
    assign _8808 = ~ _8807;
    assign _8804 = 5'b01011;
    assign _8803 = _2266[4:0];
    assign _8805 = _8803 == _8804;
    assign _8800 = _2266[5:5];
    assign _8802 = _8800 == _1904;
    assign _8806 = _8802 & _8805;
    assign _8809 = _8806 & _8808;
    assign _8810 = _8809 ? _2183 : _8799;
    assign _8811 = _6621 ? _8810 : _8799;
    assign _293 = _8811;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8799 <= _2208;
        else
            _8799 <= _293;
    end
    assign _8821 = { _8799,
                     _8784,
                     _8769,
                     _8754 };
    assign _8818 = g_crc[31:31];
    assign _8819 = _8659 ^ _8818;
    assign _8822 = _8819 ? _8821 : _2172;
    assign _8815 = g_crc[30:0];
    assign _8817 = { _8815,
                     _1904 };
    assign _8823 = _8817 ^ _8822;
    assign _8812 = g_crc[30:0];
    assign _8814 = { _8812,
                     _1904 };
    assign _8824 = g_data_left ? _8823 : _8814;
    assign _8825 = _2804 ? g_crc : _8824;
    assign _8826 = _2901 ? _8825 : g_crc;
    assign _8827 = _2893 ? _8826 : g_crc;
    assign _8858 = _2791 ? _8857 : _8827;
    assign _8860 = _2858 ? _8859 : _8858;
    assign _8862 = _4978 ? _2172 : _8860;
    assign _294 = _8862;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_crc <= _2172;
        else
            g_crc <= _294;
    end
    assign _7938 = g_crc[31:31];
    assign _7940 = _7938 ^ _7939;
    assign _8658 = g_data_left ? _8657 : _7940;
    assign _8659 = _2804 ? _6441 : _8658;
    assign _9956 = _8659 == g_last;
    assign _9954 = g_run == _11689;
    assign _9955 = ~ _9954;
    assign _9957 = _9955 & _9956;
    assign _9961 = _9957 ? _9960 : _6445;
    assign _9952 = _2795 == _2200;
    assign _9966 = _9952 ? _9965 : _9961;
    assign _9967 = _2901 ? _9966 : g_run;
    assign _2787 = f_strobes[7:7];
    assign _2786 = f_strobes[6:6];
    assign _2785 = f_strobes[5:5];
    assign _2784 = f_strobes[4:4];
    assign _2783 = f_strobes[3:3];
    assign _2782 = f_strobes[2:2];
    assign _2781 = f_strobes[1:1];
    assign _4938 = ~ _3257;
    assign _4931 = _3258 & _4930;
    assign _9458 = _4931 ? _3266 : g_ck_slot;
    assign _8894 = _3266 ? _8893 : _8865;
    assign _8895 = _3258 ? _8894 : _8865;
    assign _295 = _8895;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8865 <= _1904;
        else
            _8865 <= _295;
    end
    assign _9445 = ~ _8893;
    assign _9443 = ~ f_lane1_out;
    assign _9444 = _8893 ? f_lane1_out : _9443;
    assign _8898 = _6485 ? _8897 : _6476;
    assign _8896 = _3266 ? _8893 : g_last_0;
    assign _8897 = _3258 ? _8896 : g_last_0;
    assign _8899 = _3156 ? _8898 : _8897;
    assign _8901 = _3223 ? _5226 : _8899;
    assign _296 = _8901;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_last_0 <= vdd;
        else
            g_last_0 <= _296;
    end
    assign _6481 = ~ g_last_0;
    assign _6478 = _3160 == _2199;
    assign _6482 = _6478 ? _6481 : gnd;
    assign _8890 = _8882[7:7];
    assign _8889 = _8882[6:6];
    assign _8888 = _8882[5:5];
    assign _8887 = _8882[4:4];
    assign _8886 = _8882[3:3];
    assign _8885 = _8882[2:2];
    assign _8884 = _8882[1:1];
    assign _8880 = _8872[7:7];
    assign _8879 = _8872[6:6];
    assign _8878 = _8872[5:5];
    assign _8877 = _8872[4:4];
    assign _8876 = _8872[3:3];
    assign _8875 = _8872[2:2];
    assign _8874 = _8872[1:1];
    assign _8905 = _2408 ? _3986 : _8904;
    assign _297 = _8905;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8904 <= _2208;
        else
            _8904 <= _297;
    end
    assign _298 = _8904;
    assign _7544 = _7452 == _4106;
    assign _7545 = _7449 & _7544;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7546 <= _1916;
        else
            if (_7545)
                _7546 <= _7442;
    end
    assign _7538 = _7452 == _4100;
    assign _7539 = _7449 & _7538;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7540 <= _1916;
        else
            if (_7539)
                _7540 <= _7442;
    end
    assign _7532 = _7452 == _4094;
    assign _7533 = _7449 & _7532;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7534 <= _1916;
        else
            if (_7533)
                _7534 <= _7442;
    end
    assign _7526 = _7452 == _4088;
    assign _7527 = _7449 & _7526;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7528 <= _1916;
        else
            if (_7527)
                _7528 <= _7442;
    end
    assign _7520 = _7452 == _4082;
    assign _7521 = _7449 & _7520;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7522 <= _1916;
        else
            if (_7521)
                _7522 <= _7442;
    end
    assign _7514 = _7452 == _4076;
    assign _7515 = _7449 & _7514;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7516 <= _1916;
        else
            if (_7515)
                _7516 <= _7442;
    end
    assign _7508 = _7452 == _4070;
    assign _7509 = _7449 & _7508;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7510 <= _1916;
        else
            if (_7509)
                _7510 <= _7442;
    end
    assign _7502 = _7452 == _4064;
    assign _7503 = _7449 & _7502;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7504 <= _1916;
        else
            if (_7503)
                _7504 <= _7442;
    end
    assign _7496 = _7452 == _4058;
    assign _7497 = _7449 & _7496;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7498 <= _1916;
        else
            if (_7497)
                _7498 <= _7442;
    end
    assign _7490 = _7452 == _4052;
    assign _7491 = _7449 & _7490;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7492 <= _1916;
        else
            if (_7491)
                _7492 <= _7442;
    end
    assign _7484 = _7452 == _4046;
    assign _7485 = _7449 & _7484;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7486 <= _1916;
        else
            if (_7485)
                _7486 <= _7442;
    end
    assign _7478 = _7452 == _4040;
    assign _7479 = _7449 & _7478;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7480 <= _1916;
        else
            if (_7479)
                _7480 <= _7442;
    end
    assign _7472 = _7452 == _4034;
    assign _7473 = _7449 & _7472;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7474 <= _1916;
        else
            if (_7473)
                _7474 <= _7442;
    end
    assign _7466 = _7452 == _4028;
    assign _7467 = _7449 & _7466;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7468 <= _1916;
        else
            if (_7467)
                _7468 <= _7442;
    end
    assign _7460 = _7452 == _4022;
    assign _7461 = _7449 & _7460;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7462 <= _1916;
        else
            if (_7461)
                _7462 <= _7442;
    end
    assign _8907 = _7452 + _4022;
    assign _8908 = _7449 ? _8907 : _7452;
    assign _299 = _8908;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7452 <= _1912;
        else
            _7452 <= _299;
    end
    assign _7454 = _7452 == _1912;
    assign _7455 = _7449 & _7454;
    assign _9145 = g_byte[7:1];
    assign _9146 = { _6435,
                     _9145 };
    assign _9143 = g_byte[6:0];
    assign _9144 = { _9143,
                     _6435 };
    assign _8632 = _2315[5:5];
    assign _9147 = _8632 ? _9146 : _9144;
    assign _9148 = _2845 ? _9147 : _9142;
    assign _9149 = _2832 ? _9148 : _9142;
    assign _9150 = _2805 ? _9149 : _9142;
    assign _9151 = _6444 ? _9142 : _9150;
    assign _3985 = _514[127:120];
    assign _3984 = _514[119:112];
    assign _3983 = _514[111:104];
    assign _3982 = _514[103:96];
    assign _3981 = _514[95:88];
    assign _3980 = _514[87:80];
    assign _3979 = _514[79:72];
    assign _3978 = _514[71:64];
    assign _3977 = _514[63:56];
    assign _3976 = _514[55:48];
    assign _3975 = _514[47:40];
    assign _3974 = _514[39:32];
    assign _3973 = _514[31:24];
    assign _3972 = _514[23:16];
    assign _3971 = _514[15:8];
    assign _3970 = _514[7:0];
    assign _2507 = f_pkt_addr0[11:0];
    assign _8909 = f_pkt_addr0[11:0];
    assign _8910 = f_pkt_acc0 ? _8909 : f_pkt_wa0;
    assign _300 = _8910;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wa0 <= _2215;
        else
            f_pkt_wa0 <= _300;
    end
    assign _2508 = f_pkt_tx_req0 ? _2507 : f_pkt_wa0;
    assign _2501 = f_pkt_addr1[11:0];
    assign _8911 = f_pkt_addr1[11:0];
    assign _8912 = f_pkt_acc1 ? _8911 : f_pkt_wa1;
    assign _301 = _8912;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wa1 <= _2215;
        else
            f_pkt_wa1 <= _301;
    end
    assign _2502 = f_pkt_tx_req1 ? _2501 : f_pkt_wa1;
    assign _8913 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _302 = _8913;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_wa <= _2215;
        else
            f_tb_wa <= _302;
    end
    assign _2496 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3362 = ~ f_sweeping;
    assign _8938 = 12'b000000000001;
    assign _8939 = _8923 + _8938;
    assign _8940 = _8937 ? _8939 : _8928;
    assign _8941 = _6503 ? _8940 : _8928;
    assign _8927 = _8925 + _8938;
    assign _8928 = _8920 ? _8927 : _8923;
    assign _8942 = _6498 ? _8941 : _8928;
    assign _303 = _8942;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8923 <= _2215;
        else
            _8923 <= _303;
    end
    assign _8946 = _8937 ? _8923 : _8945;
    assign _8947 = _6503 ? _8946 : _8945;
    assign _8924 = _2266[11:8];
    assign _8925 = { _8924,
                     _2183 };
    assign _8943 = _2266[11:0];
    assign _8944 = _3341 ? _8943 : _3354;
    assign _8945 = _8920 ? _8925 : _8944;
    assign _8948 = _6498 ? _8947 : _8945;
    assign _304 = _8948;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3354 <= _2215;
        else
            _3354 <= _304;
    end
    assign _3355 = { gnd,
                     _3354 };
    assign _3356 = _3355 < _2366;
    assign _3357 = _3351 & _3356;
    assign _8954 = _8937 ? _1904 : _8952;
    assign _8955 = _6503 ? _8954 : _8952;
    assign _8950 = _3341 ? _5226 : _3351;
    assign _8952 = _8920 ? _1904 : _8950;
    assign _8956 = _6498 ? _8955 : _8952;
    assign _305 = _8956;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3351 <= _1904;
        else
            _3351 <= _305;
    end
    assign _8957 = _3363 ? _3351 : _3390;
    assign _306 = _8957;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3390 <= _1904;
        else
            _3390 <= _306;
    end
    assign _8958 = ~ _3390;
    assign _8959 = f_pkt_gh & _8958;
    assign _307 = _8959;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3963 <= _1904;
        else
            _3963 <= _307;
    end
    assign _3382 = ~ f_tb_rv;
    assign _3380 = ~ f_tb_wv;
    assign _3381 = _3331 & _3380;
    assign _3383 = _3381 & _3382;
    assign f_pkt_gh = _3383 & f_pkt_host_v;
    assign _8966 = f_pkt_gh ? _1904 : f_pkt_host_v;
    assign _8968 = _3363 ? _5226 : _8966;
    assign _8970 = f_spec_we ? _1904 : _8968;
    assign _308 = _8970;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_host_v <= _1904;
        else
            f_pkt_host_v <= _308;
    end
    assign _8971 = f_pkt_host_v | _3963;
    assign _309 = _8971;
    assign _3358 = _309 | _3357;
    assign _3359 = _3348 & _3358;
    assign _3360 = ~ _3359;
    assign _8975 = _2159 ? _1904 : _8973;
    assign _8976 = _6503 ? _8975 : _8973;
    assign _8973 = _8920 ? _5226 : _8935;
    assign _8977 = _6498 ? _8976 : _8973;
    assign _310 = _8977;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8935 <= _1904;
        else
            _8935 <= _310;
    end
    assign _8936 = ~ _8935;
    assign _8931 = _2167 == _5187;
    assign _8929 = _2159 & _2164;
    assign _8932 = _8929 & _8931;
    assign _8937 = _8932 & _8936;
    assign _8984 = _8937 ? _5226 : _8982;
    assign _8985 = _6503 ? _8984 : _8982;
    assign _3340 = _2167 == _5187;
    assign _3341 = _2166 & _3340;
    assign _8980 = _3341 ? _5226 : _1904;
    assign _8919 = _2167 == _5187;
    assign _8915 = _2157 == _2200;
    assign _8916 = _2154 & _8915;
    assign _8917 = _8916 & _2164;
    assign _8920 = _8917 & _8919;
    assign _8982 = _8920 ? _5226 : _8980;
    assign _8986 = _6498 ? _8985 : _8982;
    assign _311 = _8986;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3348 <= _1904;
        else
            _3348 <= _311;
    end
    assign _3361 = _3348 & _3360;
    assign _3363 = _3361 & _3362;
    assign _8987 = _3363 ? _3354 : _2454;
    assign _312 = _8987;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2454 <= _2215;
        else
            _2454 <= _312;
    end
    assign _9008 = f_tb_rd ? _1904 : f_tb_rv;
    assign _9010 = _8576 ? _5226 : _9008;
    assign _9012 = f_cmp_ptr ? _1904 : _9010;
    assign _8995 = f_cmp_ptr ? _5226 : f_tb_moved;
    assign _8997 = f_cmp_ask ? _1904 : _8995;
    assign _8999 = _6906 ? _1904 : _8997;
    assign _313 = _8999;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_moved <= _1904;
        else
            f_tb_moved <= _313;
    end
    assign _8992 = f_cmp_ptr | f_tb_moved;
    assign _9004 = f_cmp_run & _9003;
    assign f_cmp_fire = _9004;
    assign _8988 = f_cmp_fire & _3316;
    assign f_cmp_ask = _8988 & _8992;
    assign _9014 = f_cmp_ask ? _5226 : _9012;
    assign _9016 = _9006 ? _1904 : _9014;
    assign _9017 = _6906 ? _3296 : _9016;
    assign _315 = _9017;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_rv <= _1904;
        else
            f_tb_rv <= _315;
    end
    assign _9038 = f_tb_wr ? _1904 : f_tb_wv;
    assign f_tb_wr = _3331 & f_tb_wv;
    assign _3325 = ~ f_tb_wv;
    assign _3333 = _3325 | f_tb_wr;
    assign _2486 = _2466 < _4046;
    assign _2487 = ~ _2486;
    assign _2483 = _2466 < _4052;
    assign _2484 = ~ _2483;
    assign _2480 = _2466 < _4058;
    assign _2481 = ~ _2480;
    assign _2477 = _2466 < _4064;
    assign _2478 = ~ _2477;
    assign _2474 = _2466 < _4070;
    assign _2475 = ~ _2474;
    assign _2471 = _2466 < _4076;
    assign _2472 = ~ _2471;
    assign _2466 = _2465[3:0];
    assign _2468 = _2466 < _4082;
    assign _2469 = ~ _2468;
    assign _2489 = { _2469,
                     _2472,
                     _2475,
                     _2478,
                     _2481,
                     _2484,
                     _2487,
                     _4106 };
    assign _2461 = 11'b00000000000;
    assign _9026 = f_tb_ptr[2:0];
    assign _9027 = { _9026,
                     f_cmp_res };
    assign _9020 = f_tb_ptr[2:0];
    assign _9021 = { _9020,
                     f_rx_sr };
    assign _9018 = 11'b00000000001;
    assign _9019 = f_tb_ptr + _9018;
    assign _9022 = f_tb_addr ? _9021 : _9019;
    assign _9024 = f_tb_home ? _2461 : _9022;
    assign _9025 = _8576 ? _9024 : f_tb_ptr;
    assign _9028 = f_cmp_ptr ? _9027 : _9025;
    assign _9030 = _6906 ? _2461 : _9028;
    assign _316 = _9030;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_ptr <= _2461;
        else
            f_tb_ptr <= _316;
    end
    assign _2490 = f_tb_ptr & _2489;
    assign _2491 = { gnd,
                     _2490 };
    assign _9034 = ~ _532;
    assign _9032 = _2266 == _6659;
    assign _9033 = _5164 & _9032;
    assign _9035 = _9033 & _9034;
    assign _9036 = _9035 ? _2183 : _2457;
    assign _317 = _9036;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2457 <= _2208;
        else
            _2457 <= _317;
    end
    assign _2459 = { _2457,
                     _1912 };
    assign f_tb_addr_now = _2459 | _2491;
    assign _3321 = { gnd,
                     f_tb_addr_now };
    assign _3322 = _3321 < _2366;
    assign _3323 = ~ _3322;
    assign _3318 = _2465[4:4];
    assign _3319 = ~ _3318;
    assign _3317 = f_tb_store & _3316;
    assign _3320 = _3317 & _3319;
    assign _3324 = _3320 & _3323;
    assign f_tb_acc = _3324 & _3333;
    assign _9040 = f_tb_acc ? _5226 : _9038;
    assign _9042 = f_spec_we ? _1904 : _9040;
    assign _318 = _9042;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_wv <= _1904;
        else
            f_tb_wv <= _318;
    end
    assign _2451 = f_tb_wv | f_tb_rv;
    assign _2497 = _2451 ? _2496 : _2454;
    assign _2434 = f_pkt_addr1 < _2366;
    assign _2435 = ~ _2434;
    assign _2429 = { gnd,
                     _2413 };
    assign _9050 = _451[1:1];
    assign _9051 = ~ _9050;
    assign _9047 = 5'b11000;
    assign _9046 = _2266[4:0];
    assign _9048 = _9046 == _9047;
    assign _9043 = _2266[5:5];
    assign _9045 = _9043 == _5226;
    assign _9049 = _9045 & _9048;
    assign _9052 = _9049 & _9051;
    assign _9053 = _9052 ? _2183 : _2426;
    assign _9054 = _6621 ? _9053 : _2426;
    assign _319 = _9054;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2426 <= _2208;
        else
            _2426 <= _319;
    end
    assign _9062 = _451[1:1];
    assign _9063 = ~ _9062;
    assign _9059 = 5'b11001;
    assign _9058 = _2266[4:0];
    assign _9060 = _9058 == _9059;
    assign _9055 = _2266[5:5];
    assign _9057 = _9055 == _5226;
    assign _9061 = _9057 & _9060;
    assign _9064 = _9061 & _9063;
    assign _9065 = _9064 ? _2183 : _2422;
    assign _9066 = _6621 ? _9065 : _2422;
    assign _320 = _9066;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2422 <= _2208;
        else
            _2422 <= _320;
    end
    assign _2423 = _2422[3:0];
    assign _2427 = { _2423,
                     _2426 };
    assign _2428 = { gnd,
                     _2427 };
    assign f_pkt_addr1 = _2428 + _2429;
    assign _2431 = f_pkt_addr1[12:12];
    assign _2432 = ~ _2431;
    assign _9074 = _451[1:1];
    assign _9075 = ~ _9074;
    assign _9071 = 5'b11010;
    assign _9070 = _2266[4:0];
    assign _9072 = _9070 == _9071;
    assign _9067 = _2266[5:5];
    assign _9069 = _9067 == _5226;
    assign _9073 = _9069 & _9072;
    assign _9076 = _9073 & _9075;
    assign _9077 = _9076 ? _2183 : _2417;
    assign _9078 = _6621 ? _9077 : _2417;
    assign _321 = _9078;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2417 <= _2208;
        else
            _2417 <= _321;
    end
    assign _2414 = _2383[3:0];
    assign _2418 = { _2414,
                     _2417 };
    assign _9097 = _2413 + _8938;
    assign _9094 = _2413 + _8938;
    assign _9092 = f_pkt_g1 & f_pkt_tx_req1;
    assign _9095 = _9092 ? _9094 : _2413;
    assign _2438 = _2384 & _2388;
    assign _2442 = _2438 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2442;
    assign _9080 = f_pkt_wr1 ? _1904 : f_pkt_wv1;
    assign _9082 = f_pkt_acc1 ? _5226 : _9080;
    assign _9084 = f_spec_we ? _1904 : _9082;
    assign _322 = _9084;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wv1 <= _1904;
        else
            f_pkt_wv1 <= _322;
    end
    assign _3287 = ~ f_pkt_wv1;
    assign _3289 = _3287 | f_pkt_wr1;
    assign _3285 = _2384 & _2388;
    assign f_pkt_push1 = _3284 & _3285;
    assign _3290 = f_pkt_push1 & _3289;
    assign f_pkt_acc1 = _3290 & _2436;
    assign _9098 = f_pkt_acc1 ? _9097 : _9095;
    assign _9100 = _9091 ? _2215 : _9098;
    assign _323 = _9100;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2413 <= _2215;
        else
            _2413 <= _323;
    end
    assign _2419 = _2413 < _2418;
    assign _2433 = _2419 & _2432;
    assign _2436 = _2433 & _2435;
    assign _9125 = f_pkt_g1 & f_pkt_tx_req1;
    assign _9127 = _9091 ? _1904 : _9125;
    assign _9129 = _9124 ? _1904 : _9127;
    assign _324 = _9129;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2408 <= _1904;
        else
            _2408 <= _324;
    end
    assign _2409 = ~ _2408;
    assign _2404 = ~ _2403;
    assign _9131 = _9091 ? _5226 : _2393;
    assign _9133 = _9124 ? _1904 : _9131;
    assign _325 = _9133;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2393 <= _1904;
        else
            _2393 <= _325;
    end
    assign _2389 = ~ _2388;
    assign _2390 = _2384 & _2389;
    assign _2394 = _2390 & _2393;
    assign _2400 = _2394 & _2399;
    assign _2405 = _2400 & _2404;
    assign _2410 = _2405 & _2409;
    assign f_pkt_tx_req1 = _2410 & _2436;
    assign _2443 = f_pkt_tx_req1 | _2442;
    assign _2378 = f_pkt_tx_req0 | _2375;
    assign _2379 = ~ _2378;
    assign _2380 = _2308 & _2379;
    assign f_pkt_g1 = _2380 & _2443;
    assign _2503 = f_pkt_g1 ? _2502 : _2497;
    assign _2509 = f_pkt_g0 ? _2508 : _2503;
    assign _9134 = _2509[3:0];
    assign _326 = _9134;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3969 <= _1912;
        else
            _3969 <= _326;
    end
    always @* begin
        case (_3969)
        0:
            _3986 = _3970;
        1:
            _3986 = _3971;
        2:
            _3986 = _3972;
        3:
            _3986 = _3973;
        4:
            _3986 = _3974;
        5:
            _3986 = _3975;
        6:
            _3986 = _3976;
        7:
            _3986 = _3977;
        8:
            _3986 = _3978;
        9:
            _3986 = _3979;
        10:
            _3986 = _3980;
        11:
            _3986 = _3981;
        12:
            _3986 = _3982;
        13:
            _3986 = _3983;
        14:
            _3986 = _3984;
        default:
            _3986 = _3985;
        endcase
    end
    assign _9138 = _2336 ? _3986 : _9137;
    assign _327 = _9138;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9137 <= _2208;
        else
            _9137 <= _327;
    end
    assign _328 = _9137;
    assign _8633 = ~ _2316;
    assign _8634 = _2312 & _8633;
    assign _8635 = _8634 ? _328 : _7548;
    assign _8637 = _6339 ? _2206 : _8635;
    assign _8638 = _6327 ? _8637 : g_byte;
    assign _9139 = g_data_left ? _8638 : g_byte;
    assign _9140 = _2804 ? g_byte : _9139;
    assign _9141 = _2901 ? _9140 : g_byte;
    assign _9142 = _2893 ? _9141 : g_byte;
    assign _9152 = _2791 ? _9151 : _9142;
    assign _329 = _9152;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_byte <= _2208;
        else
            g_byte <= _329;
    end
    assign _9160 = _9159 ? g_byte_0 : _9157;
    assign _9158 = _9154 ? g_byte_0 : _9157;
    assign _9161 = _6160 ? _9160 : _9158;
    assign _330 = _9161;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9157 <= _2208;
        else
            _9157 <= _330;
    end
    assign _9237 = _6141 ? _9157 : g_byte_0;
    assign _9169 = _9168 ? f_eng_d : _9166;
    assign _9167 = _9163 ? f_eng_d : _9166;
    assign _9170 = _6219 ? _9169 : _9167;
    assign _9171 = _337 ? _9166 : _9170;
    assign _331 = _9171;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9166 <= _2208;
        else
            _9166 <= _331;
    end
    assign _7422 = f_rx_sr[0:0];
    assign _7424 = { _7422,
                     _2195 };
    assign _7420 = f_rx_sr[7:7];
    assign _7421 = { _2195,
                     _7420 };
    assign _7425 = f_rx_msb ? _7424 : _7421;
    assign _7415 = f_rx_sr[1:0];
    assign _7417 = { _7415,
                     _3933 };
    assign _7413 = f_rx_sr[7:6];
    assign _7414 = { _3933,
                     _7413 };
    assign _7418 = f_rx_msb ? _7417 : _7414;
    assign _7408 = f_rx_sr[2:0];
    assign _7410 = { _7408,
                     _11649 };
    assign _7406 = f_rx_sr[7:5];
    assign _7407 = { _11649,
                     _7406 };
    assign _7411 = f_rx_msb ? _7410 : _7407;
    assign _7401 = f_rx_sr[3:0];
    assign _7403 = { _7401,
                     _1912 };
    assign _7399 = f_rx_sr[7:4];
    assign _7400 = { _1912,
                     _7399 };
    assign _7404 = f_rx_msb ? _7403 : _7400;
    assign _7394 = f_rx_sr[4:0];
    assign _7396 = { _7394,
                     _11689 };
    assign _7392 = f_rx_sr[7:3];
    assign _7393 = { _11689,
                     _7392 };
    assign _7397 = f_rx_msb ? _7396 : _7393;
    assign _7387 = f_rx_sr[5:0];
    assign _7389 = { _7387,
                     _4134 };
    assign _7385 = f_rx_sr[7:2];
    assign _7386 = { _4134,
                     _7385 };
    assign _7390 = f_rx_msb ? _7389 : _7386;
    assign _7380 = f_rx_sr[6:0];
    assign _7382 = { _7380,
                     _1904 };
    assign _7378 = f_rx_sr[7:1];
    assign _7379 = { _1904,
                     _7378 };
    assign _7383 = f_rx_msb ? _7382 : _7379;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9186 <= _1904;
        else
            _9186 <= x_o15;
    end
    assign _9175 = f_a_rx_op == _2200;
    assign _9177 = _9175 ? _5226 : f_rx_msb;
    assign _9173 = f_a_rx_op == _2199;
    assign _9179 = _9173 ? _1904 : _9177;
    assign _9180 = f_act_en ? _9179 : f_rx_msb;
    assign _332 = _9180;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o15 <= _1904;
        else
            x_o15 <= _332;
    end
    assign _9187 = _560 ? _9186 : x_o15;
    assign f_rx_msb = _9187;
    assign _7376 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _7374 = f_rx_n[2:0];
    assign _7375 = _11689 - _7374;
    always @* begin
        case (_7375)
        0:
            _7426 = _7376;
        1:
            _7426 = _7383;
        2:
            _7426 = _7390;
        3:
            _7426 = _7397;
        4:
            _7426 = _7404;
        5:
            _7426 = _7411;
        6:
            _7426 = _7418;
        default:
            _7426 = _7425;
        endcase
    end
    assign _7427 = f_partial ? _7426 : f_rx_sr;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_eng_d <= _2208;
        else
            f_eng_d <= _7427;
    end
    assign _9168 = f_eng_wait & f_eng_push;
    assign _9227 = _9168 ? f_eng_wait : _1904;
    assign _9162 = ~ f_eng_wait;
    assign _9163 = _9162 & f_eng_push;
    assign _9225 = _9163 ? _5226 : f_eng_wait;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9214 <= _1912;
        else
            _9214 <= x_o14;
    end
    assign _9203 = _9201[3:0];
    assign _9198 = 5'b00100;
    assign _9197 = 5'b00010;
    always @* begin
        case (_8075)
        0:
            _9200 = _3938;
        1:
            _9200 = _9197;
        2:
            _9200 = _9198;
        default:
            _9200 = _8759;
        endcase
    end
    assign _9195 = { gnd,
                     f_rx_n };
    assign _9201 = _9195 + _9200;
    assign _9202 = _8759 < _9201;
    assign _9205 = _9202 ? _4064 : _9203;
    assign _9191 = f_a_rx_op == _4152;
    assign _9193 = _9191 ? _1912 : f_rx_n;
    assign _9189 = f_a_rx_op == _2200;
    assign _9206 = _9189 ? _9205 : _9193;
    assign _9188 = f_a_rx_op == _2199;
    assign _9207 = _9188 ? _9205 : _9206;
    assign _9208 = f_act_en ? _9207 : f_rx_n;
    assign _334 = _9208;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o14 <= _1912;
        else
            x_o14 <= _334;
    end
    assign _9215 = _560 ? _9214 : x_o14;
    assign f_rx_n = _9215;
    assign _6205 = f_rx_n == _1912;
    assign _6206 = ~ _6205;
    assign _6201 = f_w_rx_pin[0:0];
    assign _6200 = ~ f_entry_now;
    assign f_partial = _6200 & _6201;
    assign _6203 = ~ f_partial;
    assign _6207 = _6203 | _6206;
    assign _6198 = ~ f_tb_store;
    assign _6196 = f_a_rx_op == _4152;
    assign _6197 = f_act_en & _6196;
    assign _6199 = _6197 & _6198;
    assign _6208 = _6199 & _6207;
    assign _6209 = _6208 & _1104;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_eng_push <= _1904;
        else
            f_eng_push <= _6209;
    end
    assign _6218 = f_eng_wait | f_eng_push;
    assign _6215 = _6141 | _6156;
    assign _6216 = ~ _6215;
    assign _6214 = ~ _6109;
    assign _6217 = _6214 & _6216;
    assign _6219 = _6217 & _6218;
    assign _9228 = _6219 ? _9227 : _9225;
    assign _1101 = _1092[1:1];
    assign _1102 = _1101 ^ f_slot;
    assign _1103 = _560 & _1102;
    assign _1104 = ~ _1103;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9222 <= _1904;
        else
            _9222 <= _1104;
    end
    assign _7746 = _2099[6:6];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9218 <= _1904;
        else
            _9218 <= f_viol_now;
    end
    assign _336 = _9218;
    assign _9219 = _336 & _7746;
    assign _9223 = _9219 & _9222;
    assign _337 = _9223;
    assign _9230 = _337 ? _1904 : _9228;
    assign _338 = _9230;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_eng_wait <= _1904;
        else
            f_eng_wait <= _338;
    end
    assign _9236 = f_eng_wait ? _9166 : f_eng_d;
    assign _9159 = _6141 & _6156;
    assign _9234 = _9159 ? _6141 : _1904;
    assign _6151 = _1092[3:3];
    assign _6150 = _1092[0:0];
    assign _6152 = _6150 ^ _6151;
    assign _6153 = _560 & _6152;
    assign _6154 = ~ _6153;
    assign _6146 = _1092[3:3];
    assign _6145 = _1092[1:1];
    assign _6147 = _6145 ^ _6146;
    assign _6148 = _560 & _6147;
    assign _6149 = ~ _6148;
    assign _6155 = _6097 ? _6154 : _6149;
    assign _6142 = _2384 & _2388;
    assign _6143 = ~ _6142;
    assign _3279 = ~ g_rx_push;
    assign _3273 = g_bitpos_0 + _6445;
    assign _3268 = ~ _3169;
    assign g_tx_bit_0 = _3258 & _3266;
    assign _3269 = g_tx_bit_0 & _3268;
    assign _3270 = _3269 & g_data_left_0;
    assign _3271 = _3210 | _3270;
    assign _3274 = _3271 ? _3273 : g_bitpos_0;
    assign _3276 = _3274 == _11689;
    assign _3277 = ~ _3276;
    assign _3239 = ~ _3224;
    assign _3238 = _3237 & _2388;
    assign _3240 = _3238 & _3239;
    assign _3278 = _3240 & _3277;
    assign _3280 = _3278 & _3279;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3283 <= _1904;
        else
            _3283 <= _3280;
    end
    assign _3225 = _3223 & _3224;
    assign _3226 = ~ _3225;
    assign _3215 = g_bitpos_0 == _5187;
    assign g_rx_push = _3210 & _3215;
    assign _3227 = g_rx_push & _3226;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_push_r <= _1904;
        else
            g_push_r <= _3227;
    end
    assign _3284 = g_push_r | _3283;
    assign _6144 = _3284 & _6143;
    assign _6156 = _6144 & _6155;
    assign _9153 = ~ _6141;
    assign _9154 = _9153 & _6156;
    assign _9232 = _9154 ? _5226 : _6141;
    assign _9235 = _6160 ? _9234 : _9232;
    assign _339 = _9235;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6141 <= _1904;
        else
            _6141 <= _339;
    end
    assign _6159 = _6141 | _6156;
    assign _6158 = ~ _6109;
    assign _6160 = _6158 & _6159;
    assign _9238 = _6160 ? _9237 : _9236;
    assign _9239 = _6109 ? g_byte : _9238;
    assign _340 = _9239;
    assign _341 = _340;
    assign _7441 = { gnd,
                     _341 };
    assign _9240 = _8625 ? _2183 : _7439;
    assign _342 = _9240;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7439 <= _2208;
        else
            _7439 <= _342;
    end
    assign _9241 = _2266[15:15];
    assign _8624 = _2167 == _5190;
    assign _8625 = _2166 & _8624;
    assign _9242 = _8625 ? _9241 : _7436;
    assign _343 = _9242;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7436 <= _1904;
        else
            _7436 <= _343;
    end
    assign _7440 = { _7436,
                     _7439 };
    assign _7442 = _406 ? _7441 : _7440;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7456 <= _1916;
        else
            if (_7455)
                _7456 <= _7442;
    end
    assign _9247 = _7433 + _4022;
    assign _9244 = ~ f_tx_empty;
    assign _6378 = ~ _2388;
    assign _6379 = _2384 & _6378;
    assign _6380 = ~ _6379;
    assign _6381 = _6377 & _6380;
    assign _6371 = ~ _2316;
    assign _6372 = _2312 & _6371;
    assign _6373 = ~ _6372;
    assign _6374 = _6370 & _6373;
    assign _6382 = _6374 | _6381;
    assign _1093 = _1092[0:0];
    assign _1094 = _1093 ^ f_slot;
    assign _1095 = _560 & _1094;
    assign _1096 = ~ _1095;
    assign _6319 = ~ f_tb_load;
    assign _6300 = f_a_tx_op == _2200;
    assign _6295 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _6295 : _6294;
    assign _6298 = f_a_tx_op == _2199;
    assign _6301 = _6298 | _6300;
    assign _6302 = f_act_en & _6301;
    assign _6320 = _6302 & _6319;
    assign _6321 = _6320 & _1096;
    assign _9243 = _6321 | _6382;
    assign _344 = _9243;
    assign _9245 = _344 & _9244;
    assign _9248 = _9245 ? _9247 : _7433;
    assign _345 = _9248;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7433 <= _1912;
        else
            _7433 <= _345;
    end
    always @* begin
        case (_7433)
        0:
            _7547 = _7456;
        1:
            _7547 = _7462;
        2:
            _7547 = _7468;
        3:
            _7547 = _7474;
        4:
            _7547 = _7480;
        5:
            _7547 = _7486;
        6:
            _7547 = _7492;
        7:
            _7547 = _7498;
        8:
            _7547 = _7504;
        9:
            _7547 = _7510;
        10:
            _7547 = _7516;
        11:
            _7547 = _7522;
        12:
            _7547 = _7528;
        13:
            _7547 = _7534;
        14:
            _7547 = _7540;
        default:
            _7547 = _7546;
        endcase
    end
    assign _7548 = _7547[7:0];
    assign _8867 = ~ _2388;
    assign _8868 = _2384 & _8867;
    assign _8869 = _8868 ? _298 : _7548;
    assign _8871 = _6357 ? _2206 : _8869;
    assign _9255 = g_byte_0[7:1];
    assign _9256 = { _6476,
                     _9255 };
    assign _9253 = g_byte_0[6:0];
    assign _9254 = { _9253,
                     _6476 };
    assign _9257 = _8866 ? _9256 : _9254;
    assign _9258 = _3210 ? _9257 : _9252;
    assign _9259 = _3197 ? _9258 : _9252;
    assign _9260 = _3170 ? _9259 : _9252;
    assign _9261 = _6485 ? _9252 : _9260;
    assign _9249 = g_data_left_0 ? _8872 : g_byte_0;
    assign _9250 = _3169 ? g_byte_0 : _9249;
    assign _9251 = _3266 ? _9250 : g_byte_0;
    assign _9252 = _3258 ? _9251 : g_byte_0;
    assign _9262 = _3156 ? _9261 : _9252;
    assign _346 = _9262;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_byte_0 <= _2208;
        else
            g_byte_0 <= _346;
    end
    assign _8872 = _6345 ? _8871 : g_byte_0;
    assign _8873 = _8872[0:0];
    assign _8881 = { _8873,
                     _8874,
                     _8875,
                     _8876,
                     _8877,
                     _8878,
                     _8879,
                     _8880 };
    assign _8866 = _2387[5:5];
    assign _8882 = _8866 ? _8872 : _8881;
    assign _8883 = _8882[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _8891 = _8883;
        1:
            _8891 = _8884;
        2:
            _8891 = _8885;
        3:
            _8891 = _8886;
        4:
            _8891 = _8887;
        5:
            _8891 = _8888;
        6:
            _8891 = _8889;
        default:
            _8891 = _8890;
        endcase
    end
    assign _7841 = _2387[7:7];
    assign _9273 = _451[1:1];
    assign _9274 = ~ _9273;
    assign _9269 = _2266[4:0];
    assign _9271 = _9269 == _8699;
    assign _9266 = _2266[5:5];
    assign _9268 = _9266 == _5226;
    assign _9272 = _9268 & _9271;
    assign _9275 = _9272 & _9274;
    assign _9276 = _9275 ? _2183 : _9265;
    assign _9277 = _6621 ? _9276 : _9265;
    assign _347 = _9277;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9265 <= _2208;
        else
            _9265 <= _347;
    end
    assign _9288 = _451[1:1];
    assign _9289 = ~ _9288;
    assign _9284 = _2266[4:0];
    assign _9286 = _9284 == _8714;
    assign _9281 = _2266[5:5];
    assign _9283 = _9281 == _5226;
    assign _9287 = _9283 & _9286;
    assign _9290 = _9287 & _9289;
    assign _9291 = _9290 ? _2183 : _9280;
    assign _9292 = _6621 ? _9291 : _9280;
    assign _348 = _9292;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9280 <= _2208;
        else
            _9280 <= _348;
    end
    assign _9303 = _451[1:1];
    assign _9304 = ~ _9303;
    assign _9299 = _2266[4:0];
    assign _9301 = _9299 == _8729;
    assign _9296 = _2266[5:5];
    assign _9298 = _9296 == _5226;
    assign _9302 = _9298 & _9301;
    assign _9305 = _9302 & _9304;
    assign _9306 = _9305 ? _2183 : _9295;
    assign _9307 = _6621 ? _9306 : _9295;
    assign _349 = _9307;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9295 <= _2208;
        else
            _9295 <= _349;
    end
    assign _9318 = _451[1:1];
    assign _9319 = ~ _9318;
    assign _9314 = _2266[4:0];
    assign _9316 = _9314 == _8744;
    assign _9311 = _2266[5:5];
    assign _9313 = _9311 == _5226;
    assign _9317 = _9313 & _9316;
    assign _9320 = _9317 & _9319;
    assign _9321 = _9320 ? _2183 : _9310;
    assign _9322 = _6621 ? _9321 : _9310;
    assign _350 = _9322;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9310 <= _2208;
        else
            _9310 <= _350;
    end
    assign _9430 = { _9310,
                     _9295,
                     _9280,
                     _9265 };
    assign _9423 = g_crc_0[30:0];
    assign _9425 = { _9423,
                     _1904 };
    assign _9416 = g_crc_0[31:31];
    assign _9417 = _6476 ^ _9416;
    assign _9419 = _9417 ? _9392 : _2172;
    assign _9413 = g_crc_0[30:0];
    assign _9415 = { _9413,
                     _1904 };
    assign _9420 = _9415 ^ _9419;
    assign _9405 = g_cnt_0[5:0];
    assign _9410 = _9405 < _9409;
    assign _9411 = ~ _9410;
    assign _9400 = g_cnt_0[15:6];
    assign _9402 = _9400 == _2834;
    assign _9403 = ~ _9402;
    assign _9399 = ~ _7776;
    assign _9404 = _9399 | _9403;
    assign _9412 = _9404 | _9411;
    assign _9421 = _9412 ? _9420 : _9398;
    assign _9422 = _3197 ? _9421 : _9398;
    assign _9426 = _7836 ? _9425 : _9422;
    assign _9427 = _3170 ? _9426 : _9398;
    assign _9428 = _6485 ? _9398 : _9427;
    assign _9333 = _451[1:1];
    assign _9334 = ~ _9333;
    assign _9329 = _2266[4:0];
    assign _9331 = _9329 == _8759;
    assign _9326 = _2266[5:5];
    assign _9328 = _9326 == _5226;
    assign _9332 = _9328 & _9331;
    assign _9335 = _9332 & _9334;
    assign _9336 = _9335 ? _2183 : _9325;
    assign _9337 = _6621 ? _9336 : _9325;
    assign _351 = _9337;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9325 <= _2208;
        else
            _9325 <= _351;
    end
    assign _9348 = _451[1:1];
    assign _9349 = ~ _9348;
    assign _9344 = _2266[4:0];
    assign _9346 = _9344 == _8774;
    assign _9341 = _2266[5:5];
    assign _9343 = _9341 == _5226;
    assign _9347 = _9343 & _9346;
    assign _9350 = _9347 & _9349;
    assign _9351 = _9350 ? _2183 : _9340;
    assign _9352 = _6621 ? _9351 : _9340;
    assign _352 = _9352;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9340 <= _2208;
        else
            _9340 <= _352;
    end
    assign _9363 = _451[1:1];
    assign _9364 = ~ _9363;
    assign _9359 = _2266[4:0];
    assign _9361 = _9359 == _8789;
    assign _9356 = _2266[5:5];
    assign _9358 = _9356 == _5226;
    assign _9362 = _9358 & _9361;
    assign _9365 = _9362 & _9364;
    assign _9366 = _9365 ? _2183 : _9355;
    assign _9367 = _6621 ? _9366 : _9355;
    assign _353 = _9367;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9355 <= _2208;
        else
            _9355 <= _353;
    end
    assign _9378 = _451[1:1];
    assign _9379 = ~ _9378;
    assign _9374 = _2266[4:0];
    assign _9376 = _9374 == _8804;
    assign _9371 = _2266[5:5];
    assign _9373 = _9371 == _5226;
    assign _9377 = _9373 & _9376;
    assign _9380 = _9377 & _9379;
    assign _9381 = _9380 ? _2183 : _9370;
    assign _9382 = _6621 ? _9381 : _9370;
    assign _354 = _9382;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9370 <= _2208;
        else
            _9370 <= _354;
    end
    assign _9392 = { _9370,
                     _9355,
                     _9340,
                     _9325 };
    assign _9389 = g_crc_0[31:31];
    assign _9390 = _8893 ^ _9389;
    assign _9393 = _9390 ? _9392 : _2172;
    assign _9386 = g_crc_0[30:0];
    assign _9388 = { _9386,
                     _1904 };
    assign _9394 = _9388 ^ _9393;
    assign _9383 = g_crc_0[30:0];
    assign _9385 = { _9383,
                     _1904 };
    assign _9395 = g_data_left_0 ? _9394 : _9385;
    assign _9396 = _3169 ? g_crc_0 : _9395;
    assign _9397 = _3266 ? _9396 : g_crc_0;
    assign _9398 = _3258 ? _9397 : g_crc_0;
    assign _9429 = _3156 ? _9428 : _9398;
    assign _9431 = _3223 ? _9430 : _9429;
    assign _9433 = _4924 ? _2172 : _9431;
    assign _355 = _9433;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_crc_0 <= _2172;
        else
            g_crc_0 <= _355;
    end
    assign _7840 = g_crc_0[31:31];
    assign _7842 = _7840 ^ _7841;
    assign _8892 = g_data_left_0 ? _8891 : _7842;
    assign _8893 = _3169 ? _6482 : _8892;
    always @* begin
        case (_2973)
        0:
            _9446 = _8893;
        1:
            _9446 = _9444;
        2:
            _9446 = _9445;
        default:
            _9446 = _8893;
        endcase
    end
    assign _9447 = _3266 ? _9446 : _5226;
    assign _9448 = _3258 ? _9447 : f_lane1_out;
    assign _3152 = f_strobes[7:7];
    assign _3151 = f_strobes[6:6];
    assign _3150 = f_strobes[5:5];
    assign _3149 = f_strobes[4:4];
    assign _3148 = f_strobes[3:3];
    assign _3147 = f_strobes[2:2];
    assign _3146 = f_strobes[1:1];
    assign _3145 = f_strobes[0:0];
    assign _3144 = _2938[6:4];
    always @* begin
        case (_3144)
        0:
            f_samp1 = _3145;
        1:
            f_samp1 = _3146;
        2:
            f_samp1 = _3147;
        3:
            f_samp1 = _3148;
        4:
            f_samp1 = _3149;
        5:
            f_samp1 = _3150;
        6:
            f_samp1 = _3151;
        default:
            f_samp1 = _3152;
        endcase
    end
    assign _3141 = ~ _3135;
    assign _3142 = _3138 & _3141;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3138 <= _1904;
        else
            _3138 <= _3135;
    end
    assign _3139 = ~ _3138;
    assign _3131 = _2953[7:7];
    assign _3130 = _2953[6:6];
    assign _3129 = _2953[5:5];
    assign _3128 = _2953[4:4];
    assign _3127 = _2953[3:3];
    assign _3126 = _2953[2:2];
    assign _3125 = _2953[1:1];
    assign _3124 = _2953[0:0];
    assign _3123 = _2944[2:0];
    always @* begin
        case (_3123)
        0:
            _3132 = _3124;
        1:
            _3132 = _3125;
        2:
            _3132 = _3126;
        3:
            _3132 = _3127;
        4:
            _3132 = _3128;
        5:
            _3132 = _3129;
        6:
            _3132 = _3130;
        default:
            _3132 = _3131;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3135 <= _1904;
        else
            _3135 <= _3132;
    end
    assign _3140 = _3135 & _3139;
    assign _3122 = _2387[2:2];
    assign _3143 = _3122 ? _3142 : _3140;
    assign _3154 = _2940 ? f_samp1 : _3143;
    assign _3253 = g_ph_0 == _2063;
    assign _3250 = ~ _3097;
    assign _3249 = ~ _3091;
    assign _3251 = _3249 & _3250;
    assign _3254 = _3251 & _3253;
    assign _3255 = _2985 ? vdd : _3254;
    assign _3248 = ~ _2981;
    assign _3256 = _3248 & _3255;
    assign _3257 = _2941 ? _3154 : _3256;
    assign _9440 = ~ _3257;
    assign _9437 = _2973 == _2200;
    assign _9434 = ~ _2388;
    assign _9435 = _2398 & _9434;
    assign _9438 = _9435 & _9437;
    assign _9439 = _9438 & _3155;
    assign _9441 = _9439 & _9440;
    assign _9449 = _9441 ? _8865 : _9448;
    assign _9451 = _4906 ? _5226 : _9449;
    assign _9453 = _3237 ? _5226 : _9451;
    assign _9455 = _3223 ? _5226 : _9453;
    assign _9457 = _4924 ? _5226 : _9455;
    assign _356 = _9457;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _356;
    end
    assign _4904 = _2965 == f_lane1_out;
    assign _4905 = ~ _4904;
    assign _4900 = _2973 == _2200;
    assign _4901 = ~ _4900;
    assign _4897 = ~ _2935;
    assign _4895 = _2387[6:6];
    assign _4893 = ~ _2388;
    assign _4894 = _2398 & _4893;
    assign _4896 = _4894 & _4895;
    assign _4898 = _4896 & _4897;
    assign _4902 = _4898 & _4901;
    assign _4903 = _4902 & _3155;
    assign _4906 = _4903 & _4905;
    assign _4907 = _4906 | _3237;
    assign _4908 = _4907 | _3223;
    assign _4925 = _4908 | _4924;
    assign _9460 = _4925 ? _1904 : _9458;
    assign _357 = _9460;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_ck_slot <= _1904;
        else
            g_ck_slot <= _357;
    end
    assign _4929 = ~ _2935;
    assign _4927 = _2938[0:0];
    assign _4926 = ~ _2388;
    assign _4928 = _4926 & _4927;
    assign _4930 = _4928 & _4929;
    assign _4932 = _4930 & _2398;
    assign _4936 = _4932 & g_ck_slot;
    assign _4937 = _4936 & _3155;
    assign f_strobe1 = _4937 & _4938;
    assign _4992 = ~ _2892;
    assign _4985 = _2893 & _4984;
    assign _9461 = _4985 ? _2901 : g_ck_slot_0;
    assign _4961 = _4960 | _2872;
    assign _4962 = _4961 | _2858;
    assign _4979 = _4962 | _4978;
    assign _9463 = _4979 ? _1904 : _9461;
    assign _358 = _9463;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_ck_slot_0 <= _1904;
        else
            g_ck_slot_0 <= _358;
    end
    assign _4983 = ~ _2564;
    assign _4981 = _2567[0:0];
    assign _4980 = ~ _2316;
    assign _4982 = _4980 & _4981;
    assign _4984 = _4982 & _4983;
    assign _4986 = _4984 & _2326;
    assign _4990 = _4986 & g_ck_slot_0;
    assign _4991 = _4990 & _2790;
    assign f_strobe0 = _4991 & _4992;
    assign _9464 = f_strobe0 | f_strobe1;
    assign _359 = _9464;
    assign _9518 = f_strobes[6:0];
    assign _9519 = { _9518,
                     _359 };
    assign _9512 = f_lane_cmd == _6593;
    assign _9507 = _1092[3:3];
    assign _9508 = _9507 ^ f_slot;
    assign _9509 = _560 & _9508;
    assign _9510 = ~ _9509;
    assign _9513 = _9510 & _9512;
    assign _9514 = _9513 & _2388;
    assign _9515 = _9514 & _2939;
    assign _9503 = f_lane_cmd == _6445;
    assign _9498 = _1092[2:2];
    assign _9499 = _9498 ^ f_slot;
    assign _9500 = _560 & _9499;
    assign _9501 = ~ _9500;
    assign _9504 = _9501 & _9503;
    assign _9505 = _9504 & _2316;
    assign _9506 = _9505 & _2568;
    assign _9516 = _9506 | _9515;
    assign _9489 = _1092[3:3];
    assign _9490 = _9489 ^ f_slot;
    assign _9491 = _560 & _9490;
    assign _9492 = ~ _9491;
    assign _9493 = ~ _9492;
    assign _9494 = _4241 | _9493;
    assign _9495 = _4240 & _9494;
    assign _9486 = f_lane_cmd == _5190;
    assign _9481 = _1092[3:3];
    assign _9482 = _9481 ^ f_slot;
    assign _9483 = _560 & _9482;
    assign _9484 = ~ _9483;
    assign _9487 = _9484 & _9486;
    assign _9488 = _9487 | _4236;
    assign _9496 = _9488 | _9495;
    assign _9473 = _1092[2:2];
    assign _9474 = _9473 ^ f_slot;
    assign _9475 = _560 & _9474;
    assign _9476 = ~ _9475;
    assign _9477 = ~ _9476;
    assign _9478 = _4241 | _9477;
    assign _9479 = _4240 & _9478;
    assign _9470 = f_lane_cmd == _5190;
    assign _9465 = _1092[2:2];
    assign _9466 = _9465 ^ f_slot;
    assign _9467 = _560 & _9466;
    assign _9468 = ~ _9467;
    assign _9471 = _9468 & _9470;
    assign _9472 = _9471 | _4236;
    assign _9480 = _9472 | _9479;
    assign _9497 = _9480 | _9496;
    assign _9517 = _9497 | _9516;
    assign _360 = _9517;
    assign _9521 = _360 ? _2208 : _9519;
    assign _361 = _9521;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_strobes <= _2208;
        else
            f_strobes <= _361;
    end
    assign _2780 = f_strobes[0:0];
    assign _2776 = _2567[6:4];
    always @* begin
        case (_2776)
        0:
            f_samp0 = _2780;
        1:
            f_samp0 = _2781;
        2:
            f_samp0 = _2782;
        3:
            f_samp0 = _2783;
        4:
            f_samp0 = _2784;
        5:
            f_samp0 = _2785;
        6:
            f_samp0 = _2786;
        default:
            f_samp0 = _2787;
        endcase
    end
    assign _2773 = ~ _2767;
    assign _2774 = _2770 & _2773;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2770 <= _1904;
        else
            _2770 <= _2767;
    end
    assign _2771 = ~ _2770;
    assign _2763 = _2582[7:7];
    assign _2762 = _2582[6:6];
    assign _2761 = _2582[5:5];
    assign _2760 = _2582[4:4];
    assign _2759 = _2582[3:3];
    assign _2758 = _2582[2:2];
    assign _2757 = _2582[1:1];
    assign _2756 = _2582[0:0];
    assign _2755 = _2573[2:0];
    always @* begin
        case (_2755)
        0:
            _2764 = _2756;
        1:
            _2764 = _2757;
        2:
            _2764 = _2758;
        3:
            _2764 = _2759;
        4:
            _2764 = _2760;
        5:
            _2764 = _2761;
        6:
            _2764 = _2762;
        default:
            _2764 = _2763;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2767 <= _1904;
        else
            _2767 <= _2764;
    end
    assign _2772 = _2767 & _2771;
    assign _2754 = _2315[2:2];
    assign _2775 = _2754 ? _2774 : _2772;
    assign _2789 = _2569 ? f_samp0 : _2775;
    assign _2888 = g_ph == _2063;
    assign _2885 = ~ _2729;
    assign _2884 = ~ _2723;
    assign _2886 = _2884 & _2885;
    assign _2889 = _2886 & _2888;
    assign _2890 = _2614 ? vdd : _2889;
    assign _2883 = ~ _2610;
    assign _2891 = _2883 & _2890;
    assign _2892 = _2570 ? _2789 : _2891;
    assign _2881 = ~ _2316;
    assign _9949 = ~ _2369;
    assign _9568 = f_pkt_wr0 ? _1904 : f_pkt_wv0;
    assign _2367 = f_pkt_addr0 < _2366;
    assign _2368 = ~ _2367;
    assign _2357 = { gnd,
                     _2341 };
    assign _9529 = _451[0:0];
    assign _9530 = ~ _9529;
    assign _9525 = _2266[4:0];
    assign _9527 = _9525 == _9047;
    assign _9522 = _2266[5:5];
    assign _9524 = _9522 == _1904;
    assign _9528 = _9524 & _9527;
    assign _9531 = _9528 & _9530;
    assign _9532 = _9531 ? _2183 : _2354;
    assign _9533 = _6621 ? _9532 : _2354;
    assign _362 = _9533;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2354 <= _2208;
        else
            _2354 <= _362;
    end
    assign _9541 = _451[0:0];
    assign _9542 = ~ _9541;
    assign _9537 = _2266[4:0];
    assign _9539 = _9537 == _9059;
    assign _9534 = _2266[5:5];
    assign _9536 = _9534 == _1904;
    assign _9540 = _9536 & _9539;
    assign _9543 = _9540 & _9542;
    assign _9544 = _9543 ? _2183 : _2350;
    assign _9545 = _6621 ? _9544 : _2350;
    assign _363 = _9545;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2350 <= _2208;
        else
            _2350 <= _363;
    end
    assign _2351 = _2350[3:0];
    assign _2355 = { _2351,
                     _2354 };
    assign _2356 = { gnd,
                     _2355 };
    assign f_pkt_addr0 = _2356 + _2357;
    assign _2359 = f_pkt_addr0[12:12];
    assign _2360 = ~ _2359;
    assign _9553 = _451[0:0];
    assign _9554 = ~ _9553;
    assign _9549 = _2266[4:0];
    assign _9551 = _9549 == _9071;
    assign _9546 = _2266[5:5];
    assign _9548 = _9546 == _1904;
    assign _9552 = _9548 & _9551;
    assign _9555 = _9552 & _9554;
    assign _9556 = _9555 ? _2183 : _2345;
    assign _9557 = _6621 ? _9556 : _2345;
    assign _364 = _9557;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2345 <= _2208;
        else
            _2345 <= _364;
    end
    assign _2342 = _2311[3:0];
    assign _2346 = { _2342,
                     _2345 };
    assign _9563 = _2341 + _8938;
    assign _9560 = _2341 + _8938;
    assign _9558 = f_pkt_g0 & f_pkt_tx_req0;
    assign _9561 = _9558 ? _9560 : _2341;
    assign _9564 = f_pkt_acc0 ? _9563 : _9561;
    assign _9566 = _8618 ? _2215 : _9564;
    assign _365 = _9566;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2341 <= _2215;
        else
            _2341 <= _365;
    end
    assign _2347 = _2341 < _2346;
    assign _2361 = _2347 & _2360;
    assign _2369 = _2361 & _2368;
    assign f_pkt_wr0 = f_pkt_g0 & _2375;
    assign _2922 = ~ f_pkt_wv0;
    assign _2924 = _2922 | f_pkt_wr0;
    assign _2920 = _2312 & _2316;
    assign f_pkt_push0 = _2919 & _2920;
    assign _2925 = f_pkt_push0 & _2924;
    assign f_pkt_acc0 = _2925 & _2369;
    assign _9570 = f_pkt_acc0 ? _5226 : _9568;
    assign _9572 = f_spec_we ? _1904 : _9570;
    assign _366 = _9572;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pkt_wv0 <= _1904;
        else
            f_pkt_wv0 <= _366;
    end
    assign _2371 = _2312 & _2316;
    assign _2375 = _2371 & f_pkt_wv0;
    assign _2376 = f_pkt_tx_req0 | _2375;
    assign f_pkt_g0 = _2308 & _2376;
    assign _9573 = f_pkt_g0 & f_pkt_tx_req0;
    assign _9575 = _8618 ? _1904 : _9573;
    assign _9577 = _8611 ? _1904 : _9575;
    assign _367 = _9577;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2336 <= _1904;
        else
            _2336 <= _367;
    end
    assign _9942 = _2336 ? _5226 : _2331;
    assign _368 = _2331;
    assign _6338 = ~ _368;
    assign _6332 = _1092[2:2];
    assign _6331 = _1092[0:0];
    assign _6333 = _6331 ^ _6332;
    assign _6334 = _560 & _6333;
    assign _6335 = ~ _6334;
    assign _6336 = ~ _6335;
    assign _6337 = f_tx_empty | _6336;
    assign _6329 = ~ _2316;
    assign _6330 = _2312 & _6329;
    assign _6339 = _6330 ? _6338 : _6337;
    assign _6369 = ~ _6339;
    assign _9585 = g_bitpos + _6445;
    assign _9586 = _2845 ? _9585 : _9583;
    assign _9587 = _2832 ? _9586 : _9583;
    assign _9588 = _2805 ? _9587 : _9583;
    assign _9589 = _6444 ? _9583 : _9588;
    assign _9579 = g_bitpos + _6445;
    assign _9580 = g_data_left ? _9579 : g_bitpos;
    assign _9581 = _2804 ? g_bitpos : _9580;
    assign _9582 = _2901 ? _9581 : g_bitpos;
    assign _9583 = _2893 ? _9582 : g_bitpos;
    assign _9590 = _2791 ? _9589 : _9583;
    assign _9592 = _2858 ? _11689 : _9590;
    assign _369 = _9592;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_bitpos <= _11689;
        else
            g_bitpos <= _369;
    end
    assign _6326 = g_bitpos == _11689;
    assign _9612 = _9611 ? _9609 : g_lim;
    assign _9613 = g_len_cap ? _9612 : g_lim;
    assign _370 = _9613;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_lim <= _2208;
        else
            g_lim <= _370;
    end
    assign _2829 = { _2208,
                     g_lim };
    assign _9621 = _451[0:0];
    assign _9622 = ~ _9621;
    assign _9618 = 5'b10100;
    assign _9617 = _2266[4:0];
    assign _9619 = _9617 == _9618;
    assign _9614 = _2266[5:5];
    assign _9616 = _9614 == _1904;
    assign _9620 = _9616 & _9619;
    assign _9623 = _9620 & _9622;
    assign _9624 = _9623 ? _2183 : _2823;
    assign _9625 = _6621 ? _9624 : _2823;
    assign _371 = _9625;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2823 <= _2208;
        else
            _2823 <= _371;
    end
    assign _9633 = _451[0:0];
    assign _9634 = ~ _9633;
    assign _9630 = 5'b10101;
    assign _9629 = _2266[4:0];
    assign _9631 = _9629 == _9630;
    assign _9626 = _2266[5:5];
    assign _9628 = _9626 == _1904;
    assign _9632 = _9628 & _9631;
    assign _9635 = _9632 & _9634;
    assign _9636 = _9635 ? _2183 : _2820;
    assign _9637 = _6621 ? _9636 : _2820;
    assign _372 = _9637;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2820 <= _2208;
        else
            _2820 <= _372;
    end
    assign _2824 = { _2820,
                     _2823 };
    assign _9604 = g_sr[3:0];
    assign _9645 = _451[0:0];
    assign _9646 = ~ _9645;
    assign _9642 = 5'b10111;
    assign _9641 = _2266[4:0];
    assign _9643 = _9641 == _9642;
    assign _9638 = _2266[5:5];
    assign _9640 = _9638 == _1904;
    assign _9644 = _9640 & _9643;
    assign _9647 = _9644 & _9646;
    assign _9648 = _9647 ? _2183 : _9602;
    assign _9649 = _6621 ? _9648 : _9602;
    assign _373 = _9649;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9602 <= _2208;
        else
            _9602 <= _373;
    end
    assign _9603 = _9602[3:0];
    assign _9605 = _9603 < _9604;
    assign _9606 = _9605 ? _9603 : _9604;
    assign _9608 = { _1904,
                     _9606,
                     _11689 };
    assign _2841 = _2840[5:0];
    assign _9598 = { _4134,
                     _2841 };
    assign _9609 = _9598 + _9608;
    assign _9610 = { _2208,
                     _9609 };
    assign _9611 = _9610 < _2824;
    assign _9683 = _9611 ? _5226 : g_len_known;
    assign _9657 = _451[0:0];
    assign _9658 = ~ _9657;
    assign _9654 = 5'b10110;
    assign _9653 = _2266[4:0];
    assign _9655 = _9653 == _9654;
    assign _9650 = _2266[5:5];
    assign _9652 = _9650 == _1904;
    assign _9656 = _9652 & _9655;
    assign _9659 = _9656 & _9658;
    assign _9660 = _9659 ? _2183 : _8837;
    assign _9661 = _6621 ? _9660 : _8837;
    assign _374 = _9661;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8837 <= _2208;
        else
            _8837 <= _374;
    end
    assign _8838 = _8837[5:0];
    assign _9669 = g_cnt[5:0];
    assign _9670 = _9669 == _8838;
    assign _9665 = g_cnt[15:6];
    assign _9667 = _9665 == _2834;
    assign _9663 = ~ _7890;
    assign _9662 = _2840[7:7];
    assign _9664 = _9662 & _9663;
    assign _9668 = _9664 & _9667;
    assign _9671 = _9668 & _9670;
    assign _9673 = _9671 ? _5226 : g_len_cap;
    assign _9674 = _2832 ? _9673 : g_len_cap;
    assign _9675 = _2805 ? _9674 : g_len_cap;
    assign _9676 = _6444 ? g_len_cap : _9675;
    assign _9677 = _2791 ? _9676 : g_len_cap;
    assign _9679 = g_len_cap ? _1904 : _9677;
    assign _9681 = _2858 ? _1904 : _9679;
    assign _375 = _9681;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_len_cap <= _1904;
        else
            g_len_cap <= _375;
    end
    assign _9684 = g_len_cap ? _9683 : g_len_known;
    assign _9686 = _2858 ? _1904 : _9684;
    assign _376 = _9686;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_len_known <= _1904;
        else
            g_len_known <= _376;
    end
    assign _2830 = g_len_known ? _2829 : _2824;
    assign _9931 = g_cnt + _11055;
    assign _9932 = _2832 ? _9931 : _9929;
    assign _9933 = _2805 ? _9932 : _9929;
    assign _9934 = _6444 ? _9929 : _9933;
    assign _9925 = g_cnt + _11055;
    assign _9926 = g_data_left ? _9925 : g_cnt;
    assign _9927 = _2804 ? g_cnt : _9926;
    assign _9697 = _451[0:0];
    assign _9698 = ~ _9697;
    assign _9694 = 5'b00110;
    assign _9693 = _2266[4:0];
    assign _9695 = _9693 == _9694;
    assign _9690 = _2266[5:5];
    assign _9692 = _9690 == _1904;
    assign _9696 = _9692 & _9695;
    assign _9699 = _9696 & _9698;
    assign _9700 = _9699 ? _2183 : _9689;
    assign _9701 = _6621 ? _9700 : _9689;
    assign _377 = _9701;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9689 <= _2208;
        else
            _9689 <= _377;
    end
    assign _9920 = _9689[5:0];
    assign _9915 = g_left - _7860;
    assign _7932 = ~ g_data_left;
    assign _2859 = _2567[7:7];
    assign _9899 = _2316 & _2859;
    assign _9709 = _451[0:0];
    assign _9710 = ~ _9709;
    assign _9706 = 5'b10010;
    assign _9705 = _2266[4:0];
    assign _9707 = _9705 == _9706;
    assign _9702 = _2266[5:5];
    assign _9704 = _9702 == _1904;
    assign _9708 = _9704 & _9707;
    assign _9711 = _9708 & _9710;
    assign _9712 = _9711 ? _2183 : _7911;
    assign _9713 = _6621 ? _9712 : _7911;
    assign _378 = _9713;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7911 <= _2208;
        else
            _7911 <= _378;
    end
    assign _9721 = _451[0:0];
    assign _9722 = ~ _9721;
    assign _9718 = 5'b10011;
    assign _9717 = _2266[4:0];
    assign _9719 = _9717 == _9718;
    assign _9714 = _2266[5:5];
    assign _9716 = _9714 == _1904;
    assign _9720 = _9716 & _9719;
    assign _9723 = _9720 & _9722;
    assign _9724 = _9723 ? _2183 : _7908;
    assign _9725 = _6621 ? _9724 : _7908;
    assign _379 = _9725;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7908 <= _2208;
        else
            _7908 <= _379;
    end
    assign _7912 = { _7908,
                     _7911 };
    assign _9733 = _451[0:0];
    assign _9734 = ~ _9733;
    assign _9729 = _2266[4:0];
    assign _9731 = _9729 == _5182;
    assign _9726 = _2266[5:5];
    assign _9728 = _9726 == _1904;
    assign _9732 = _9728 & _9731;
    assign _9735 = _9732 & _9734;
    assign _9736 = _9735 ? _2183 : _7903;
    assign _9737 = _6621 ? _9736 : _7903;
    assign _380 = _9737;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7903 <= _2208;
        else
            _7903 <= _380;
    end
    assign _9745 = _451[0:0];
    assign _9746 = ~ _9745;
    assign _9742 = 5'b10001;
    assign _9741 = _2266[4:0];
    assign _9743 = _9741 == _9742;
    assign _9738 = _2266[5:5];
    assign _9740 = _9738 == _1904;
    assign _9744 = _9740 & _9743;
    assign _9747 = _9744 & _9746;
    assign _9748 = _9747 ? _2183 : _7900;
    assign _9749 = _6621 ? _9748 : _7900;
    assign _381 = _9749;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7900 <= _2208;
        else
            _7900 <= _381;
    end
    assign _7904 = { _7900,
                     _7903 };
    assign _9751 = _2602 == _2199;
    assign _9752 = _9751 ? _2594 : g_prev;
    assign _9753 = _2791 ? _9752 : g_prev;
    assign _9755 = _2858 ? _5226 : _9753;
    assign _382 = _9755;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_prev <= vdd;
        else
            g_prev <= _382;
    end
    assign _6434 = _2594 == g_prev;
    assign _9757 = _9756 ? _2594 : _6430;
    assign _9758 = _2791 ? _6430 : _9757;
    assign _383 = _9758;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6430 <= _1904;
        else
            _6430 <= _383;
    end
    assign _6426 = ~ _2703;
    assign _2702 = ~ g_slip;
    assign _2697 = _2694[17:0];
    assign _2693 = 19'b0000000000000000000;
    assign _2691 = _2628 + _2630;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2694 <= _2693;
        else
            _2694 <= _2691;
    end
    assign _2695 = _2694[18:18];
    assign _2696 = ~ _2695;
    assign _2698 = { _2696,
                     _2697 };
    assign _2689 = _2681[17:0];
    assign _2687 = _2681[18:18];
    assign _2688 = ~ _2687;
    assign _2690 = { _2688,
                     _2689 };
    assign _2699 = _2690 < _2698;
    assign _2684 = _2681[17:0];
    assign _2679 = ~ _2659;
    assign _2678 = ~ _2677;
    assign _2680 = _2678 & _2679;
    assign _2674 = { gnd,
                     g_ph };
    assign _2667 = g_ph == _2063;
    assign _2668 = { _2667,
                     _2667 };
    assign _2669 = { _2668,
                     _2668 };
    assign _2670 = { _2669,
                     _2669 };
    assign _2671 = { _2670,
                     _2670 };
    assign _2672 = { _2671,
                     _2667 };
    assign _2665 = { gnd,
                     _2664 };
    assign _2673 = _2665 | _2672;
    assign _2658 = ~ _2657;
    assign _9842 = ~ g_hoff;
    assign _9839 = _2324 & _2601;
    assign _9840 = _9839 & _2604;
    assign _9841 = _9840 ? _2657 : g_hoff;
    assign _2725 = _2709 < g_ph;
    assign _2726 = ~ _2725;
    assign _2664 = g_ph - _11055;
    assign _9824 = g_ph + _11055;
    assign _9825 = _2729 ? _9824 : g_ph;
    assign _9826 = _2723 ? _2664 : _9825;
    assign _9828 = _2614 ? _2063 : _9826;
    assign _9829 = _2610 ? _2709 : _9828;
    assign _9831 = _9829 + _11055;
    assign _9807 = _9803 == _2008;
    assign _9799 = { gnd,
                     _2625 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9802 <= _2008;
        else
            _9802 <= _9799;
    end
    assign _9794 = 17'b00000000000000001;
    assign _9793 = { gnd,
                     _2625 };
    assign _9795 = _9793 - _9794;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9798 <= _2008;
        else
            _9798 <= _9795;
    end
    assign _9769 = _451[0:0];
    assign _9770 = ~ _9769;
    assign _9765 = _2266[4:0];
    assign _9767 = _9765 == _9197;
    assign _9762 = _2266[5:5];
    assign _9764 = _9762 == _1904;
    assign _9768 = _9764 & _9767;
    assign _9771 = _9768 & _9770;
    assign _9772 = _9771 ? _2183 : _9761;
    assign _9773 = _6621 ? _9772 : _9761;
    assign _384 = _9773;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9761 <= _2208;
        else
            _9761 <= _384;
    end
    assign _9811 = { gnd,
                     _9761 };
    assign _9813 = _9812[7:0];
    assign _9814 = _9809 ? _9813 : _9782;
    assign _9815 = _9779 ? _9814 : _9782;
    assign _9817 = _2858 ? _2208 : _9815;
    assign _385 = _9817;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9782 <= _2208;
        else
            _9782 <= _385;
    end
    assign _9810 = { gnd,
                     _9782 };
    assign _9812 = _9810 + _9811;
    assign _9818 = _9812[8:8];
    assign _9819 = _9809 ? _9818 : g_extra;
    assign _9820 = _9779 ? _9819 : g_extra;
    assign _9822 = _2858 ? _1904 : _9820;
    assign _386 = _9822;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_extra <= _1904;
        else
            g_extra <= _386;
    end
    assign _9803 = g_extra ? _9802 : _9798;
    assign _9789 = { gnd,
                     g_ph };
    assign _9804 = _9789 == _9803;
    assign _2728 = _2703 & _2727;
    assign _2729 = _2728 & g_hoff;
    assign _9787 = ~ _2729;
    assign _2722 = ~ g_hoff;
    assign _2721 = _2703 & _2720;
    assign _2723 = _2721 & _2722;
    assign _9786 = ~ _2723;
    assign _9788 = _9786 & _9787;
    assign _9805 = _9788 & _9804;
    assign _2612 = ~ _2604;
    assign _2613 = _2324 | _2612;
    assign _2614 = _2601 & _2613;
    assign _9808 = _2614 ? _9807 : _9805;
    assign _9784 = ~ _2610;
    assign _9783 = ~ _2570;
    assign _9785 = _9783 & _9784;
    assign _9809 = _9785 & _9808;
    assign _9833 = _9809 ? _2063 : _9831;
    assign _9778 = ~ _2570;
    assign _9775 = _2324 & _2601;
    assign _9774 = _2326 | _1159;
    assign _9776 = _9774 | _9775;
    assign _9777 = _9776 | _2879;
    assign _9779 = _9777 & _9778;
    assign _9834 = _9779 ? _9833 : g_ph;
    assign _9836 = _2858 ? _2063 : _9834;
    assign _387 = _9836;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_ph <= _2063;
        else
            g_ph <= _387;
    end
    assign _2724 = g_ph < _2709;
    assign _2652 = _2644[7:7];
    assign _2651 = _2644[6:6];
    assign _2650 = _2644[5:5];
    assign _2649 = _2644[4:4];
    assign _2648 = _2644[3:3];
    assign _2647 = _2644[2:2];
    assign _2646 = _2644[1:1];
    assign _2645 = _2644[0:0];
    always @* begin
        case (_2574)
        0:
            _2653 = _2645;
        1:
            _2653 = _2646;
        2:
            _2653 = _2647;
        3:
            _2653 = _2648;
        4:
            _2653 = _2649;
        5:
            _2653 = _2650;
        6:
            _2653 = _2651;
        default:
            _2653 = _2652;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2656 <= _1904;
        else
            _2656 <= _2653;
    end
    assign _2657 = _2656 == _2594;
    assign _2676 = ~ g_hoff;
    assign _2677 = _2676 & _2657;
    assign _2727 = _2677 ? _2726 : _2724;
    assign _2718 = _2681[17:0];
    assign _2716 = _2681[18:18];
    assign _2717 = ~ _2716;
    assign _2719 = { _2717,
                     _2718 };
    assign _2714 = _2711[17:0];
    assign _2705 = _2625[15:1];
    assign _2706 = { _1904,
                     _2705 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2709 <= _2063;
        else
            _2709 <= _2706;
    end
    assign _2711 = { gnd,
                     _2709,
                     _2199 };
    assign _2712 = _2711[18:18];
    assign _2713 = ~ _2712;
    assign _2715 = { _2713,
                     _2714 };
    assign _2720 = _2715 < _2719;
    assign _9837 = _2720 | _2727;
    assign _9838 = _2703 & _9837;
    assign _9843 = _9838 ? _9842 : _9841;
    assign _9844 = _2610 ? _2657 : _9843;
    assign _9846 = _2858 ? _1904 : _9844;
    assign _388 = _9846;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_hoff <= _1904;
        else
            g_hoff <= _388;
    end
    assign _2659 = g_hoff & _2658;
    assign _2675 = _2659 ? _2674 : _2673;
    assign _2681 = { _2675,
                     _2680,
                     vdd };
    assign _2682 = _2681[18:18];
    assign _2683 = ~ _2682;
    assign _2685 = { _2683,
                     _2684 };
    assign _2637 = _2634[17:0];
    assign _2630 = { _11689,
                     _2625 };
    assign _9854 = _451[0:0];
    assign _9855 = ~ _9854;
    assign _9850 = _2266[4:0];
    assign _9852 = _9850 == _11649;
    assign _9847 = _2266[5:5];
    assign _9849 = _9847 == _1904;
    assign _9853 = _9849 & _9852;
    assign _9856 = _9853 & _9855;
    assign _9857 = _9856 ? _2183 : _2624;
    assign _9858 = _6621 ? _9857 : _2624;
    assign _389 = _9858;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2624 <= _2208;
        else
            _2624 <= _389;
    end
    assign _9866 = _451[0:0];
    assign _9867 = ~ _9866;
    assign _9862 = _2266[4:0];
    assign _9864 = _9862 == _3938;
    assign _9859 = _2266[5:5];
    assign _9861 = _9859 == _1904;
    assign _9865 = _9861 & _9864;
    assign _9868 = _9865 & _9867;
    assign _9869 = _9868 ? _2183 : _2621;
    assign _9870 = _6621 ? _9869 : _2621;
    assign _390 = _9870;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2621 <= _2208;
        else
            _2621 <= _390;
    end
    assign _2625 = { _2621,
                     _2624 };
    assign _2626 = _2625[15:1];
    assign _2628 = { _4134,
                     _2626,
                     _4134 };
    assign _2631 = _2628 - _2630;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2634 <= _2693;
        else
            _2634 <= _2631;
    end
    assign _2635 = _2634[18:18];
    assign _2636 = ~ _2635;
    assign _2638 = { _2636,
                     _2637 };
    assign _2686 = _2638 < _2685;
    assign _2700 = _2686 & _2699;
    assign _1159 = g_mode == _4152;
    assign _2616 = _2326 | _1159;
    assign _2615 = _2601 & _2604;
    assign _2617 = _2615 & _2616;
    assign _2701 = _2617 & _2700;
    assign _2703 = _2701 & _2702;
    assign _9756 = _2703 | _2610;
    assign _9872 = _9756 ? _5226 : _6424;
    assign _9874 = _2791 ? _1904 : _9872;
    assign _9876 = _2858 ? _1904 : _9874;
    assign _391 = _9876;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6424 <= _1904;
        else
            _6424 <= _391;
    end
    assign _6420 = ~ _2570;
    assign _6421 = _2604 & _6420;
    assign _6425 = _6421 & _6424;
    assign _6427 = _6425 & _6426;
    assign _6431 = _6427 ? _6430 : _2594;
    assign _6419 = _2602 == _2199;
    assign _6435 = _6419 ? _6434 : _6431;
    assign _9877 = _2805 ? _7897 : g_sr;
    assign _9878 = _6444 ? g_sr : _9877;
    assign _9879 = _2791 ? _9878 : g_sr;
    assign _9881 = _2858 ? _2063 : _9879;
    assign _392 = _9881;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_sr <= _2063;
        else
            g_sr <= _392;
    end
    assign _7896 = g_sr[14:0];
    assign _7897 = { _7896,
                     _6435 };
    assign _7905 = _7897 ^ _7904;
    assign _7913 = _7905 & _7912;
    assign _7915 = _7913 == _2063;
    assign _9889 = _451[0:0];
    assign _9890 = ~ _9889;
    assign _9886 = 5'b00111;
    assign _9885 = _2266[4:0];
    assign _9887 = _9885 == _9886;
    assign _9882 = _2266[5:5];
    assign _9884 = _9882 == _1904;
    assign _9888 = _9884 & _9887;
    assign _9891 = _9888 & _9890;
    assign _9892 = _9891 ? _2183 : _2840;
    assign _9893 = _6621 ? _9892 : _2840;
    assign _393 = _9893;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2840 <= _2208;
        else
            _2840 <= _393;
    end
    assign _7890 = _2840[6:6];
    assign _7891 = ~ _7890;
    assign _7892 = _7891 | g_hunt;
    assign _7916 = _7892 & _7915;
    assign _9895 = _7916 ? _1904 : g_hunt;
    assign _9896 = _2805 ? _9895 : g_hunt;
    assign _9897 = _6444 ? g_hunt : _9896;
    assign _9898 = _2791 ? _9897 : g_hunt;
    assign _9900 = _2858 ? _9899 : _9898;
    assign _394 = _9900;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_hunt <= _1904;
        else
            g_hunt <= _394;
    end
    assign _7930 = ~ g_hunt;
    assign _7929 = _2791 & _2805;
    assign _7931 = _7929 & _7930;
    assign _7933 = _7931 & _7932;
    assign _7934 = _7933 & _2900;
    assign _9916 = _7934 ? _9915 : _9913;
    assign _2805 = ~ _2804;
    assign _9917 = _2805 ? _9916 : _9913;
    assign _9918 = _6444 ? _9913 : _9917;
    assign _9909 = g_left - _7860;
    assign _9910 = g_data_left ? g_left : _9909;
    assign _9911 = _2804 ? g_left : _9910;
    assign _9912 = _2901 ? _9911 : g_left;
    assign _9913 = _2893 ? _9912 : g_left;
    assign _9919 = _2791 ? _9918 : _9913;
    assign _9921 = _9907 ? _9920 : _9919;
    assign _9923 = _2858 ? _3933 : _9921;
    assign _395 = _9923;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_left <= _3933;
        else
            g_left <= _395;
    end
    assign _2899 = g_left == _3933;
    assign _2900 = ~ _2899;
    assign _2894 = _2804 | g_data_left;
    assign _2901 = _2894 | _2900;
    assign _9928 = _2901 ? _9927 : g_cnt;
    assign _9929 = _2893 ? _9928 : g_cnt;
    assign _9935 = _2791 ? _9934 : _9929;
    assign _9937 = _2858 ? _2063 : _9935;
    assign _396 = _9937;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_cnt <= _2063;
        else
            g_cnt <= _396;
    end
    assign g_data_left = g_cnt < _2830;
    assign _6323 = ~ _2804;
    assign _6324 = _6323 & g_data_left;
    assign _6327 = _6324 & _6326;
    assign _6368 = _2893 & _6327;
    assign _6370 = _6368 & _6369;
    assign _9938 = ~ _2316;
    assign _9939 = _2312 & _9938;
    assign _9940 = _9939 & _6370;
    assign _9944 = _9940 ? _1904 : _9942;
    assign _8617 = f_lane_cmd == _6445;
    assign _8612 = _1092[2:2];
    assign _8613 = _8612 ^ f_slot;
    assign _8614 = _560 & _8613;
    assign _8615 = ~ _8614;
    assign _8618 = _8615 & _8617;
    assign _9946 = _8618 ? _1904 : _9944;
    assign _8603 = _1092[2:2];
    assign _8604 = _8603 ^ f_slot;
    assign _8605 = _560 & _8604;
    assign _8606 = ~ _8605;
    assign _8607 = ~ _8606;
    assign _8608 = _4241 | _8607;
    assign _8609 = _4240 & _8608;
    assign _8600 = f_lane_cmd == _5190;
    assign _8595 = _1092[2:2];
    assign _8596 = _8595 ^ f_slot;
    assign _8597 = _560 & _8596;
    assign _8598 = ~ _8597;
    assign _8601 = _8598 & _8600;
    assign _8602 = _8601 | _4236;
    assign _8610 = _8602 | _8609;
    assign _8593 = f_lane_cmd == _6414;
    assign _8588 = _1092[2:2];
    assign _8589 = _8588 ^ f_slot;
    assign _8590 = _560 & _8589;
    assign _8591 = ~ _8590;
    assign _8594 = _8591 & _8593;
    assign _8611 = _8594 | _8610;
    assign _9948 = _8611 ? _1904 : _9946;
    assign _397 = _9948;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2331 <= _1904;
        else
            _2331 <= _397;
    end
    assign _9950 = _2331 | _9949;
    assign _398 = _9950;
    assign _2876 = ~ _2316;
    assign _2877 = _2312 & _2876;
    assign _2324 = g_mode == _2199;
    assign _2878 = _2324 & _2877;
    assign _2879 = _2878 & _398;
    assign _2880 = _2326 | _2879;
    assign _2882 = _2880 & _2881;
    assign _2893 = _2882 & _2892;
    assign _9968 = _2893 ? _9967 : g_run;
    assign _9986 = _2791 ? _9985 : _9968;
    assign _9988 = _2858 ? _11689 : _9986;
    assign _399 = _9988;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_run <= _11689;
        else
            g_run <= _399;
    end
    assign _2803 = g_run == _2802;
    assign _9996 = _451[0:0];
    assign _9997 = ~ _9996;
    assign _9993 = 5'b00101;
    assign _9992 = _2266[4:0];
    assign _9994 = _9992 == _9993;
    assign _9989 = _2266[5:5];
    assign _9991 = _9989 == _1904;
    assign _9995 = _9991 & _9994;
    assign _9998 = _9995 & _9997;
    assign _9999 = _9998 ? _2183 : _2794;
    assign _10000 = _6621 ? _9999 : _2794;
    assign _400 = _10000;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2794 <= _2208;
        else
            _2794 <= _400;
    end
    assign _2795 = _2794[1:0];
    assign _2797 = _2795 == _4134;
    assign _2798 = ~ _2797;
    assign _2804 = _2798 & _2803;
    assign _6444 = _2804 & _6443;
    assign _10013 = _6444 ? _10002 : _10012;
    assign _10002 = _2610 ? _1904 : g_slip;
    assign _10014 = _2791 ? _10013 : _10002;
    assign _10016 = _2858 ? _1904 : _10014;
    assign _401 = _10016;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_slip <= _1904;
        else
            g_slip <= _401;
    end
    assign _2604 = _2602 == _2200;
    assign _2600 = ~ _2570;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2597 <= _1904;
        else
            _2597 <= _2594;
    end
    assign _2590 = _2582[7:7];
    assign _2589 = _2582[6:6];
    assign _2588 = _2582[5:5];
    assign _2587 = _2582[4:4];
    assign _2586 = _2582[3:3];
    assign _2585 = _2582[2:2];
    assign _2584 = _2582[1:1];
    assign _2580 = { f_wires,
                     _652 };
    assign _2581 = _2580 & _2577;
    assign _2575 = _1092[2:2];
    assign _2576 = _560 & _2575;
    assign _2577 = _2576 ? _643 : _640;
    assign _2578 = ~ _2577;
    assign _2579 = _578 & _2578;
    assign _2582 = _2579 | _2581;
    assign _2583 = _2582[0:0];
    assign _10024 = _451[0:0];
    assign _10025 = ~ _10024;
    assign _10020 = _2266[4:0];
    assign _10022 = _10020 == _9198;
    assign _10017 = _2266[5:5];
    assign _10019 = _10017 == _1904;
    assign _10023 = _10019 & _10022;
    assign _10026 = _10023 & _10025;
    assign _10027 = _10026 ? _2183 : _2573;
    assign _10028 = _6621 ? _10027 : _2573;
    assign _402 = _10028;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2573 <= _2208;
        else
            _2573 <= _402;
    end
    assign _2574 = _2573[5:3];
    always @* begin
        case (_2574)
        0:
            _2591 = _2583;
        1:
            _2591 = _2584;
        2:
            _2591 = _2585;
        3:
            _2591 = _2586;
        4:
            _2591 = _2587;
        5:
            _2591 = _2588;
        6:
            _2591 = _2589;
        default:
            _2591 = _2590;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2594 <= _1904;
        else
            _2594 <= _2591;
    end
    assign _2598 = _2594 ^ _2597;
    assign _2599 = _2316 & _2598;
    assign _2601 = _2599 & _2600;
    assign _2605 = _2601 & _2604;
    assign _2606 = _2605 & _2326;
    assign _2610 = _2606 & g_slip;
    assign _2611 = ~ _2610;
    assign _2753 = _2611 & _2752;
    assign _10036 = _451[0:0];
    assign _10037 = ~ _10036;
    assign _10033 = 5'b11100;
    assign _10032 = _2266[4:0];
    assign _10034 = _10032 == _10033;
    assign _10029 = _2266[5:5];
    assign _10031 = _10029 == _1904;
    assign _10035 = _10031 & _10034;
    assign _10038 = _10035 & _10037;
    assign _10039 = _10038 ? _2183 : _2567;
    assign _10040 = _6621 ? _10039 : _2567;
    assign _403 = _10040;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2567 <= _2208;
        else
            _2567 <= _403;
    end
    assign _2568 = _2567[3:3];
    assign _2569 = _2316 & _2568;
    assign _2570 = _2564 | _2569;
    assign _2790 = _2570 ? _2789 : _2753;
    assign _2602 = _2315[4:3];
    assign _4954 = _2602 == _2200;
    assign _4955 = ~ _4954;
    assign _2564 = _2315[1:1];
    assign _4951 = ~ _2564;
    assign _4949 = _2315[6:6];
    assign _10048 = _451[0:0];
    assign _10049 = ~ _10048;
    assign _10045 = 5'b00011;
    assign _10044 = _2266[4:0];
    assign _10046 = _10044 == _10045;
    assign _10041 = _2266[5:5];
    assign _10043 = _10041 == _1904;
    assign _10047 = _10043 & _10046;
    assign _10050 = _10047 & _10049;
    assign _10051 = _10050 ? _2183 : _2315;
    assign _10052 = _6621 ? _10051 : _2315;
    assign _404 = _10052;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2315 <= _2208;
        else
            _2315 <= _404;
    end
    assign _2316 = _2315[0:0];
    assign _4947 = ~ _2316;
    assign _4948 = _2326 & _4947;
    assign _4950 = _4948 & _4949;
    assign _4952 = _4950 & _4951;
    assign _4956 = _4952 & _4955;
    assign _4957 = _4956 & _2790;
    assign _4960 = _4957 & _4959;
    assign _10062 = _4960 ? _4134 : _10060;
    assign _10116 = _2791 ? _10115 : _10062;
    assign _2871 = f_lane_cmd == _6414;
    assign _2866 = _1092[2:2];
    assign _2867 = _2866 ^ f_slot;
    assign _2868 = _560 & _2867;
    assign _2869 = ~ _2868;
    assign _2872 = _2869 & _2871;
    assign _10118 = _2872 ? _4134 : _10116;
    assign _9906 = f_lane_cmd == _6597;
    assign _9901 = _1092[2:2];
    assign _9902 = _9901 ^ f_slot;
    assign _9903 = _560 & _9902;
    assign _9904 = ~ _9903;
    assign _9907 = _9904 & _9906;
    assign _10125 = _9907 ? _10124 : _10118;
    assign _2857 = f_lane_cmd == _6445;
    assign _2852 = _1092[2:2];
    assign _2853 = _2852 ^ f_slot;
    assign _2854 = _560 & _2853;
    assign _2855 = ~ _2854;
    assign _2858 = _2855 & _2857;
    assign _10132 = _2858 ? _10131 : _10125;
    assign _4971 = _1092[2:2];
    assign _4972 = _4971 ^ f_slot;
    assign _4973 = _560 & _4972;
    assign _4974 = ~ _4973;
    assign _4975 = ~ _4974;
    assign _4976 = _4241 | _4975;
    assign _4977 = _4240 & _4976;
    assign _4968 = f_lane_cmd == _5190;
    assign _4963 = _1092[2:2];
    assign _4964 = _4963 ^ f_slot;
    assign _4965 = _560 & _4964;
    assign _4966 = ~ _4965;
    assign _4969 = _4966 & _4968;
    assign _4970 = _4969 | _4236;
    assign _4978 = _4970 | _4977;
    assign _10134 = _4978 ? _4134 : _10132;
    assign _405 = _10134;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_mode <= _4134;
        else
            g_mode <= _405;
    end
    assign _2326 = g_mode == _2200;
    assign _2563 = _2326 & _2316;
    assign _2791 = _2563 & _2790;
    assign _2806 = _2791 & _2805;
    assign _2811 = _2806 & _2810;
    assign _2832 = _2811 & g_data_left;
    assign _2845 = _2832 & _2844;
    assign g_rx_push_0 = _2845 & _2850;
    assign _2862 = g_rx_push_0 & _2861;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_push_r_0 <= _1904;
        else
            g_push_r_0 <= _2862;
    end
    assign _2919 = g_push_r_0 | _2918;
    assign _6096 = _2919 & _6095;
    assign _6109 = _6096 & _6108;
    assign _8159 = _6109 | _6160;
    assign _6097 = _2099[3:3];
    assign _8160 = _6097 & _8159;
    assign _406 = _8160;
    assign _7447 = _406 | _7446;
    assign _7449 = _7447 & _7448;
    assign _10135 = _7449 ^ _9245;
    assign _10141 = _10135 ? _10140 : _407;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10144 <= _11649;
        else
            _10144 <= _10141;
    end
    assign _407 = _10144;
    assign f_tx_empty = _407 == _11649;
    assign _6355 = f_tx_empty | _6354;
    assign _6347 = ~ _2388;
    assign _6348 = _2384 & _6347;
    assign _6357 = _6348 ? _6356 : _6355;
    assign _6376 = ~ _6357;
    assign _10152 = g_bitpos_0 + _6445;
    assign _3202 = g_cnt_0[5:0];
    assign _3207 = _3202 < _3206;
    assign _3208 = ~ _3207;
    assign _3198 = g_cnt_0[15:6];
    assign _3200 = _3198 == _2834;
    assign _3201 = ~ _3200;
    assign _3209 = _3201 | _3208;
    assign _3210 = _3197 & _3209;
    assign _10153 = _3210 ? _10152 : _10150;
    assign _10154 = _3197 ? _10153 : _10150;
    assign _10155 = _3170 ? _10154 : _10150;
    assign _10156 = _6485 ? _10150 : _10155;
    assign _10146 = g_bitpos_0 + _6445;
    assign _10147 = g_data_left_0 ? _10146 : g_bitpos_0;
    assign _10148 = _3169 ? g_bitpos_0 : _10147;
    assign _10149 = _3266 ? _10148 : g_bitpos_0;
    assign _10150 = _3258 ? _10149 : g_bitpos_0;
    assign _10157 = _3156 ? _10156 : _10150;
    assign _10159 = _3223 ? _11689 : _10157;
    assign _408 = _10159;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_bitpos_0 <= _11689;
        else
            g_bitpos_0 <= _408;
    end
    assign _6344 = g_bitpos_0 == _11689;
    assign _10179 = _10178 ? _10176 : g_lim_0;
    assign _10180 = g_len_cap_0 ? _10179 : g_lim_0;
    assign _409 = _10180;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_lim_0 <= _2208;
        else
            g_lim_0 <= _409;
    end
    assign _3194 = { _2208,
                     g_lim_0 };
    assign _10188 = _451[1:1];
    assign _10189 = ~ _10188;
    assign _10184 = _2266[4:0];
    assign _10186 = _10184 == _9618;
    assign _10181 = _2266[5:5];
    assign _10183 = _10181 == _5226;
    assign _10187 = _10183 & _10186;
    assign _10190 = _10187 & _10189;
    assign _10191 = _10190 ? _2183 : _3188;
    assign _10192 = _6621 ? _10191 : _3188;
    assign _410 = _10192;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3188 <= _2208;
        else
            _3188 <= _410;
    end
    assign _10200 = _451[1:1];
    assign _10201 = ~ _10200;
    assign _10196 = _2266[4:0];
    assign _10198 = _10196 == _9630;
    assign _10193 = _2266[5:5];
    assign _10195 = _10193 == _5226;
    assign _10199 = _10195 & _10198;
    assign _10202 = _10199 & _10201;
    assign _10203 = _10202 ? _2183 : _3185;
    assign _10204 = _6621 ? _10203 : _3185;
    assign _411 = _10204;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3185 <= _2208;
        else
            _3185 <= _411;
    end
    assign _3189 = { _3185,
                     _3188 };
    assign _10171 = g_sr_0[3:0];
    assign _10212 = _451[1:1];
    assign _10213 = ~ _10212;
    assign _10208 = _2266[4:0];
    assign _10210 = _10208 == _9642;
    assign _10205 = _2266[5:5];
    assign _10207 = _10205 == _5226;
    assign _10211 = _10207 & _10210;
    assign _10214 = _10211 & _10213;
    assign _10215 = _10214 ? _2183 : _10169;
    assign _10216 = _6621 ? _10215 : _10169;
    assign _412 = _10216;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10169 <= _2208;
        else
            _10169 <= _412;
    end
    assign _10170 = _10169[3:0];
    assign _10172 = _10170 < _10171;
    assign _10173 = _10172 ? _10170 : _10171;
    assign _10175 = { _1904,
                      _10173,
                      _11689 };
    assign _3206 = _3205[5:0];
    assign _10165 = { _4134,
                      _3206 };
    assign _10176 = _10165 + _10175;
    assign _10177 = { _2208,
                      _10176 };
    assign _10178 = _10177 < _3189;
    assign _10250 = _10178 ? _5226 : g_len_known_0;
    assign _10224 = _451[1:1];
    assign _10225 = ~ _10224;
    assign _10220 = _2266[4:0];
    assign _10222 = _10220 == _9654;
    assign _10217 = _2266[5:5];
    assign _10219 = _10217 == _5226;
    assign _10223 = _10219 & _10222;
    assign _10226 = _10223 & _10225;
    assign _10227 = _10226 ? _2183 : _9408;
    assign _10228 = _6621 ? _10227 : _9408;
    assign _413 = _10228;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _9408 <= _2208;
        else
            _9408 <= _413;
    end
    assign _9409 = _9408[5:0];
    assign _10236 = g_cnt_0[5:0];
    assign _10237 = _10236 == _9409;
    assign _10232 = g_cnt_0[15:6];
    assign _10234 = _10232 == _2834;
    assign _10230 = ~ _7776;
    assign _10229 = _3205[7:7];
    assign _10231 = _10229 & _10230;
    assign _10235 = _10231 & _10234;
    assign _10238 = _10235 & _10237;
    assign _10240 = _10238 ? _5226 : g_len_cap_0;
    assign _10241 = _3197 ? _10240 : g_len_cap_0;
    assign _10242 = _3170 ? _10241 : g_len_cap_0;
    assign _10243 = _6485 ? g_len_cap_0 : _10242;
    assign _10244 = _3156 ? _10243 : g_len_cap_0;
    assign _10246 = g_len_cap_0 ? _1904 : _10244;
    assign _10248 = _3223 ? _1904 : _10246;
    assign _414 = _10248;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_len_cap_0 <= _1904;
        else
            g_len_cap_0 <= _414;
    end
    assign _10251 = g_len_cap_0 ? _10250 : g_len_known_0;
    assign _10253 = _3223 ? _1904 : _10251;
    assign _415 = _10253;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_len_known_0 <= _1904;
        else
            g_len_known_0 <= _415;
    end
    assign _3195 = g_len_known_0 ? _3194 : _3189;
    assign _10498 = g_cnt_0 + _11055;
    assign _3175 = ~ g_hunt_0;
    assign _3171 = _3156 & _3170;
    assign _3176 = _3171 & _3175;
    assign _3197 = _3176 & g_data_left_0;
    assign _10499 = _3197 ? _10498 : _10496;
    assign _10500 = _3170 ? _10499 : _10496;
    assign _10501 = _6485 ? _10496 : _10500;
    assign _10492 = g_cnt_0 + _11055;
    assign _10493 = g_data_left_0 ? _10492 : g_cnt_0;
    assign _10494 = _3169 ? g_cnt_0 : _10493;
    assign _10264 = _451[1:1];
    assign _10265 = ~ _10264;
    assign _10260 = _2266[4:0];
    assign _10262 = _10260 == _9694;
    assign _10257 = _2266[5:5];
    assign _10259 = _10257 == _5226;
    assign _10263 = _10259 & _10262;
    assign _10266 = _10263 & _10265;
    assign _10267 = _10266 ? _2183 : _10256;
    assign _10268 = _6621 ? _10267 : _10256;
    assign _416 = _10268;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10256 <= _2208;
        else
            _10256 <= _416;
    end
    assign _10487 = _10256[5:0];
    assign _10482 = g_left_0 - _7860;
    assign _7834 = ~ g_data_left_0;
    assign _3224 = _2938[7:7];
    assign _10466 = _2388 & _3224;
    assign _10276 = _451[1:1];
    assign _10277 = ~ _10276;
    assign _10272 = _2266[4:0];
    assign _10274 = _10272 == _9706;
    assign _10269 = _2266[5:5];
    assign _10271 = _10269 == _5226;
    assign _10275 = _10271 & _10274;
    assign _10278 = _10275 & _10277;
    assign _10279 = _10278 ? _2183 : _7797;
    assign _10280 = _6621 ? _10279 : _7797;
    assign _417 = _10280;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7797 <= _2208;
        else
            _7797 <= _417;
    end
    assign _10288 = _451[1:1];
    assign _10289 = ~ _10288;
    assign _10284 = _2266[4:0];
    assign _10286 = _10284 == _9718;
    assign _10281 = _2266[5:5];
    assign _10283 = _10281 == _5226;
    assign _10287 = _10283 & _10286;
    assign _10290 = _10287 & _10289;
    assign _10291 = _10290 ? _2183 : _7794;
    assign _10292 = _6621 ? _10291 : _7794;
    assign _418 = _10292;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7794 <= _2208;
        else
            _7794 <= _418;
    end
    assign _7798 = { _7794,
                     _7797 };
    assign _10300 = _451[1:1];
    assign _10301 = ~ _10300;
    assign _10296 = _2266[4:0];
    assign _10298 = _10296 == _5182;
    assign _10293 = _2266[5:5];
    assign _10295 = _10293 == _5226;
    assign _10299 = _10295 & _10298;
    assign _10302 = _10299 & _10301;
    assign _10303 = _10302 ? _2183 : _7789;
    assign _10304 = _6621 ? _10303 : _7789;
    assign _419 = _10304;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7789 <= _2208;
        else
            _7789 <= _419;
    end
    assign _10312 = _451[1:1];
    assign _10313 = ~ _10312;
    assign _10308 = _2266[4:0];
    assign _10310 = _10308 == _9742;
    assign _10305 = _2266[5:5];
    assign _10307 = _10305 == _5226;
    assign _10311 = _10307 & _10310;
    assign _10314 = _10311 & _10313;
    assign _10315 = _10314 ? _2183 : _7786;
    assign _10316 = _6621 ? _10315 : _7786;
    assign _420 = _10316;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _7786 <= _2208;
        else
            _7786 <= _420;
    end
    assign _7790 = { _7786,
                     _7789 };
    assign _10318 = _2973 == _2199;
    assign _10319 = _10318 ? _2965 : g_prev_0;
    assign _10320 = _3156 ? _10319 : g_prev_0;
    assign _10322 = _3223 ? _5226 : _10320;
    assign _421 = _10322;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _421;
    end
    assign _6475 = _2965 == g_prev_0;
    assign _10324 = _10323 ? _2965 : _6471;
    assign _10325 = _3156 ? _6471 : _10324;
    assign _422 = _10325;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6471 <= _1904;
        else
            _6471 <= _422;
    end
    assign _6467 = ~ _3071;
    assign _3070 = ~ g_slip_0;
    assign _3065 = _3062[17:0];
    assign _3059 = _2999 + _3001;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3062 <= _2693;
        else
            _3062 <= _3059;
    end
    assign _3063 = _3062[18:18];
    assign _3064 = ~ _3063;
    assign _3066 = { _3064,
                     _3065 };
    assign _3057 = _3049[17:0];
    assign _3055 = _3049[18:18];
    assign _3056 = ~ _3055;
    assign _3058 = { _3056,
                     _3057 };
    assign _3067 = _3058 < _3066;
    assign _3052 = _3049[17:0];
    assign _3047 = ~ _3027;
    assign _3046 = ~ _3045;
    assign _3048 = _3046 & _3047;
    assign _3042 = { gnd,
                     g_ph_0 };
    assign _3035 = g_ph_0 == _2063;
    assign _3036 = { _3035,
                     _3035 };
    assign _3037 = { _3036,
                     _3036 };
    assign _3038 = { _3037,
                     _3037 };
    assign _3039 = { _3038,
                     _3038 };
    assign _3040 = { _3039,
                     _3035 };
    assign _3033 = { gnd,
                     _3032 };
    assign _3041 = _3033 | _3040;
    assign _3026 = ~ _3025;
    assign _10409 = ~ g_hoff_0;
    assign _10406 = _2396 & _2972;
    assign _10407 = _10406 & _2975;
    assign _10408 = _10407 ? _3025 : g_hoff_0;
    assign _3093 = _3077 < g_ph_0;
    assign _3094 = ~ _3093;
    assign _3032 = g_ph_0 - _11055;
    assign _10391 = g_ph_0 + _11055;
    assign _10392 = _3097 ? _10391 : g_ph_0;
    assign _10393 = _3091 ? _3032 : _10392;
    assign _10395 = _2985 ? _2063 : _10393;
    assign _10396 = _2981 ? _3077 : _10395;
    assign _10398 = _10396 + _11055;
    assign _10374 = _10370 == _2008;
    assign _10366 = { gnd,
                      _2996 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10369 <= _2008;
        else
            _10369 <= _10366;
    end
    assign _10360 = { gnd,
                      _2996 };
    assign _10362 = _10360 - _9794;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10365 <= _2008;
        else
            _10365 <= _10362;
    end
    assign _10336 = _451[1:1];
    assign _10337 = ~ _10336;
    assign _10332 = _2266[4:0];
    assign _10334 = _10332 == _9197;
    assign _10329 = _2266[5:5];
    assign _10331 = _10329 == _5226;
    assign _10335 = _10331 & _10334;
    assign _10338 = _10335 & _10337;
    assign _10339 = _10338 ? _2183 : _10328;
    assign _10340 = _6621 ? _10339 : _10328;
    assign _423 = _10340;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10328 <= _2208;
        else
            _10328 <= _423;
    end
    assign _10378 = { gnd,
                      _10328 };
    assign _10380 = _10379[7:0];
    assign _10381 = _10376 ? _10380 : _10349;
    assign _10382 = _10346 ? _10381 : _10349;
    assign _10384 = _3223 ? _2208 : _10382;
    assign _424 = _10384;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10349 <= _2208;
        else
            _10349 <= _424;
    end
    assign _10377 = { gnd,
                      _10349 };
    assign _10379 = _10377 + _10378;
    assign _10385 = _10379[8:8];
    assign _10386 = _10376 ? _10385 : g_extra_0;
    assign _10387 = _10346 ? _10386 : g_extra_0;
    assign _10389 = _3223 ? _1904 : _10387;
    assign _425 = _10389;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_extra_0 <= _1904;
        else
            g_extra_0 <= _425;
    end
    assign _10370 = g_extra_0 ? _10369 : _10365;
    assign _10356 = { gnd,
                      g_ph_0 };
    assign _10371 = _10356 == _10370;
    assign _3096 = _3071 & _3095;
    assign _3097 = _3096 & g_hoff_0;
    assign _10354 = ~ _3097;
    assign _3090 = ~ g_hoff_0;
    assign _3089 = _3071 & _3088;
    assign _3091 = _3089 & _3090;
    assign _10353 = ~ _3091;
    assign _10355 = _10353 & _10354;
    assign _10372 = _10355 & _10371;
    assign _2983 = ~ _2975;
    assign _2984 = _2396 | _2983;
    assign _2985 = _2972 & _2984;
    assign _10375 = _2985 ? _10374 : _10372;
    assign _10351 = ~ _2981;
    assign _10350 = ~ _2941;
    assign _10352 = _10350 & _10351;
    assign _10376 = _10352 & _10375;
    assign _10400 = _10376 ? _2063 : _10398;
    assign _10345 = ~ _2941;
    assign _10342 = _2396 & _2972;
    assign _10341 = _2398 | _1193;
    assign _10343 = _10341 | _10342;
    assign _10344 = _10343 | _3244;
    assign _10346 = _10344 & _10345;
    assign _10401 = _10346 ? _10400 : g_ph_0;
    assign _10403 = _3223 ? _2063 : _10401;
    assign _426 = _10403;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_ph_0 <= _2063;
        else
            g_ph_0 <= _426;
    end
    assign _3092 = g_ph_0 < _3077;
    assign _3020 = _2644[7:7];
    assign _3019 = _2644[6:6];
    assign _3018 = _2644[5:5];
    assign _3017 = _2644[4:4];
    assign _3016 = _2644[3:3];
    assign _3015 = _2644[2:2];
    assign _3014 = _2644[1:1];
    assign _428 = pins_hn;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2644 <= _2208;
        else
            _2644 <= _428;
    end
    assign _3013 = _2644[0:0];
    always @* begin
        case (_2945)
        0:
            _3021 = _3013;
        1:
            _3021 = _3014;
        2:
            _3021 = _3015;
        3:
            _3021 = _3016;
        4:
            _3021 = _3017;
        5:
            _3021 = _3018;
        6:
            _3021 = _3019;
        default:
            _3021 = _3020;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3024 <= _1904;
        else
            _3024 <= _3021;
    end
    assign _3025 = _3024 == _2965;
    assign _3044 = ~ g_hoff_0;
    assign _3045 = _3044 & _3025;
    assign _3095 = _3045 ? _3094 : _3092;
    assign _3086 = _3049[17:0];
    assign _3084 = _3049[18:18];
    assign _3085 = ~ _3084;
    assign _3087 = { _3085,
                     _3086 };
    assign _3082 = _3079[17:0];
    assign _3073 = _2996[15:1];
    assign _3074 = { _1904,
                     _3073 };
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3077 <= _2063;
        else
            _3077 <= _3074;
    end
    assign _3079 = { gnd,
                     _3077,
                     _2199 };
    assign _3080 = _3079[18:18];
    assign _3081 = ~ _3080;
    assign _3083 = { _3081,
                     _3082 };
    assign _3088 = _3083 < _3087;
    assign _10404 = _3088 | _3095;
    assign _10405 = _3071 & _10404;
    assign _10410 = _10405 ? _10409 : _10408;
    assign _10411 = _2981 ? _3025 : _10410;
    assign _10413 = _3223 ? _1904 : _10411;
    assign _429 = _10413;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_hoff_0 <= _1904;
        else
            g_hoff_0 <= _429;
    end
    assign _3027 = g_hoff_0 & _3026;
    assign _3043 = _3027 ? _3042 : _3041;
    assign _3049 = { _3043,
                     _3048,
                     vdd };
    assign _3050 = _3049[18:18];
    assign _3051 = ~ _3050;
    assign _3053 = { _3051,
                     _3052 };
    assign _3008 = _3005[17:0];
    assign _3001 = { _11689,
                     _2996 };
    assign _10421 = _451[1:1];
    assign _10422 = ~ _10421;
    assign _10417 = _2266[4:0];
    assign _10419 = _10417 == _11649;
    assign _10414 = _2266[5:5];
    assign _10416 = _10414 == _5226;
    assign _10420 = _10416 & _10419;
    assign _10423 = _10420 & _10422;
    assign _10424 = _10423 ? _2183 : _2995;
    assign _10425 = _6621 ? _10424 : _2995;
    assign _430 = _10425;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2995 <= _2208;
        else
            _2995 <= _430;
    end
    assign _10433 = _451[1:1];
    assign _10434 = ~ _10433;
    assign _10429 = _2266[4:0];
    assign _10431 = _10429 == _3938;
    assign _10426 = _2266[5:5];
    assign _10428 = _10426 == _5226;
    assign _10432 = _10428 & _10431;
    assign _10435 = _10432 & _10434;
    assign _10436 = _10435 ? _2183 : _2992;
    assign _10437 = _6621 ? _10436 : _2992;
    assign _431 = _10437;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2992 <= _2208;
        else
            _2992 <= _431;
    end
    assign _2996 = { _2992,
                     _2995 };
    assign _2997 = _2996[15:1];
    assign _2999 = { _4134,
                     _2997,
                     _4134 };
    assign _3002 = _2999 - _3001;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3005 <= _2693;
        else
            _3005 <= _3002;
    end
    assign _3006 = _3005[18:18];
    assign _3007 = ~ _3006;
    assign _3009 = { _3007,
                     _3008 };
    assign _3054 = _3009 < _3053;
    assign _3068 = _3054 & _3067;
    assign _1193 = g_mode_0 == _4152;
    assign _2987 = _2398 | _1193;
    assign _2986 = _2972 & _2975;
    assign _2988 = _2986 & _2987;
    assign _3069 = _2988 & _3068;
    assign _3071 = _3069 & _3070;
    assign _10323 = _3071 | _2981;
    assign _10439 = _10323 ? _5226 : _6465;
    assign _10441 = _3156 ? _1904 : _10439;
    assign _10443 = _3223 ? _1904 : _10441;
    assign _432 = _10443;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6465 <= _1904;
        else
            _6465 <= _432;
    end
    assign _6461 = ~ _2941;
    assign _6462 = _2975 & _6461;
    assign _6466 = _6462 & _6465;
    assign _6468 = _6466 & _6467;
    assign _6472 = _6468 ? _6471 : _2965;
    assign _6460 = _2973 == _2199;
    assign _6476 = _6460 ? _6475 : _6472;
    assign _10444 = _3170 ? _7783 : g_sr_0;
    assign _10445 = _6485 ? g_sr_0 : _10444;
    assign _10446 = _3156 ? _10445 : g_sr_0;
    assign _10448 = _3223 ? _2063 : _10446;
    assign _433 = _10448;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_sr_0 <= _2063;
        else
            g_sr_0 <= _433;
    end
    assign _7782 = g_sr_0[14:0];
    assign _7783 = { _7782,
                     _6476 };
    assign _7791 = _7783 ^ _7790;
    assign _7799 = _7791 & _7798;
    assign _7801 = _7799 == _2063;
    assign _10456 = _451[1:1];
    assign _10457 = ~ _10456;
    assign _10452 = _2266[4:0];
    assign _10454 = _10452 == _9886;
    assign _10449 = _2266[5:5];
    assign _10451 = _10449 == _5226;
    assign _10455 = _10451 & _10454;
    assign _10458 = _10455 & _10457;
    assign _10459 = _10458 ? _2183 : _3205;
    assign _10460 = _6621 ? _10459 : _3205;
    assign _434 = _10460;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3205 <= _2208;
        else
            _3205 <= _434;
    end
    assign _7776 = _3205[6:6];
    assign _7777 = ~ _7776;
    assign _7778 = _7777 | g_hunt_0;
    assign _7802 = _7778 & _7801;
    assign _10462 = _7802 ? _1904 : g_hunt_0;
    assign _10463 = _3170 ? _10462 : g_hunt_0;
    assign _10464 = _6485 ? g_hunt_0 : _10463;
    assign _10465 = _3156 ? _10464 : g_hunt_0;
    assign _10467 = _3223 ? _10466 : _10465;
    assign _435 = _10467;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_hunt_0 <= _1904;
        else
            g_hunt_0 <= _435;
    end
    assign _7832 = ~ g_hunt_0;
    assign _7831 = _3156 & _3170;
    assign _7833 = _7831 & _7832;
    assign _7835 = _7833 & _7834;
    assign _7836 = _7835 & _3265;
    assign _10483 = _7836 ? _10482 : _10480;
    assign _3170 = ~ _3169;
    assign _10484 = _3170 ? _10483 : _10480;
    assign _10485 = _6485 ? _10480 : _10484;
    assign _10476 = g_left_0 - _7860;
    assign _10477 = g_data_left_0 ? g_left_0 : _10476;
    assign _10478 = _3169 ? g_left_0 : _10477;
    assign _10479 = _3266 ? _10478 : g_left_0;
    assign _10480 = _3258 ? _10479 : g_left_0;
    assign _10486 = _3156 ? _10485 : _10480;
    assign _10488 = _10474 ? _10487 : _10486;
    assign _10490 = _3223 ? _3933 : _10488;
    assign _436 = _10490;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_left_0 <= _3933;
        else
            g_left_0 <= _436;
    end
    assign _3264 = g_left_0 == _3933;
    assign _3265 = ~ _3264;
    assign _3259 = _3169 | g_data_left_0;
    assign _3266 = _3259 | _3265;
    assign _10495 = _3266 ? _10494 : g_cnt_0;
    assign _10496 = _3258 ? _10495 : g_cnt_0;
    assign _10502 = _3156 ? _10501 : _10496;
    assign _10504 = _3223 ? _2063 : _10502;
    assign _437 = _10504;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_cnt_0 <= _2063;
        else
            g_cnt_0 <= _437;
    end
    assign g_data_left_0 = g_cnt_0 < _3195;
    assign _6341 = ~ _3169;
    assign _6342 = _6341 & g_data_left_0;
    assign _6345 = _6342 & _6344;
    assign _6375 = _3258 & _6345;
    assign _6377 = _6375 & _6376;
    assign _10505 = ~ _2388;
    assign _10506 = _2384 & _10505;
    assign _10507 = _10506 & _6377;
    assign _10511 = _10507 ? _1904 : _10509;
    assign _9090 = f_lane_cmd == _6593;
    assign _9085 = _1092[3:3];
    assign _9086 = _9085 ^ f_slot;
    assign _9087 = _560 & _9086;
    assign _9088 = ~ _9087;
    assign _9091 = _9088 & _9090;
    assign _10513 = _9091 ? _1904 : _10511;
    assign _9116 = _1092[3:3];
    assign _9117 = _9116 ^ f_slot;
    assign _9118 = _560 & _9117;
    assign _9119 = ~ _9118;
    assign _9120 = ~ _9119;
    assign _9121 = _4241 | _9120;
    assign _9122 = _4240 & _9121;
    assign _9113 = f_lane_cmd == _5190;
    assign _9108 = _1092[3:3];
    assign _9109 = _9108 ^ f_slot;
    assign _9110 = _560 & _9109;
    assign _9111 = ~ _9110;
    assign _9114 = _9111 & _9113;
    assign _9115 = _9114 | _4236;
    assign _9123 = _9115 | _9122;
    assign _9106 = f_lane_cmd == _6592;
    assign _9101 = _1092[3:3];
    assign _9102 = _9101 ^ f_slot;
    assign _9103 = _560 & _9102;
    assign _9104 = ~ _9103;
    assign _9107 = _9104 & _9106;
    assign _9124 = _9107 | _9123;
    assign _10515 = _9124 ? _1904 : _10513;
    assign _438 = _10515;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2403 <= _1904;
        else
            _2403 <= _438;
    end
    assign _10517 = _2403 | _10516;
    assign _439 = _10517;
    assign _3241 = ~ _2388;
    assign _10525 = _451[1:1];
    assign _10526 = ~ _10525;
    assign _10522 = 5'b11011;
    assign _10521 = _2266[4:0];
    assign _10523 = _10521 == _10522;
    assign _10518 = _2266[5:5];
    assign _10520 = _10518 == _5226;
    assign _10524 = _10520 & _10523;
    assign _10527 = _10524 & _10526;
    assign _10528 = _10527 ? _2183 : _2383;
    assign _10529 = _6621 ? _10528 : _2383;
    assign _440 = _10529;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2383 <= _2208;
        else
            _2383 <= _440;
    end
    assign _2384 = _2383[7:7];
    assign _3242 = _2384 & _3241;
    assign _3243 = _2396 & _3242;
    assign _3244 = _3243 & _439;
    assign _3245 = _2398 | _3244;
    assign _3247 = _3245 & _3246;
    assign _3258 = _3247 & _3257;
    assign _10547 = _3258 ? _10546 : g_run_0;
    assign _10565 = _3156 ? _10564 : _10547;
    assign _10567 = _3223 ? _11689 : _10565;
    assign _441 = _10567;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_run_0 <= _11689;
        else
            g_run_0 <= _441;
    end
    assign _3168 = g_run_0 == _3167;
    assign _10575 = _451[1:1];
    assign _10576 = ~ _10575;
    assign _10571 = _2266[4:0];
    assign _10573 = _10571 == _9993;
    assign _10568 = _2266[5:5];
    assign _10570 = _10568 == _5226;
    assign _10574 = _10570 & _10573;
    assign _10577 = _10574 & _10576;
    assign _10578 = _10577 ? _2183 : _3159;
    assign _10579 = _6621 ? _10578 : _3159;
    assign _442 = _10579;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _3159 <= _2208;
        else
            _3159 <= _442;
    end
    assign _3160 = _3159[1:0];
    assign _3162 = _3160 == _4134;
    assign _3163 = ~ _3162;
    assign _3169 = _3163 & _3168;
    assign _6485 = _3169 & _6484;
    assign _10592 = _6485 ? _10581 : _10591;
    assign _10581 = _2981 ? _1904 : g_slip_0;
    assign _10593 = _3156 ? _10592 : _10581;
    assign _10595 = _3223 ? _1904 : _10593;
    assign _443 = _10595;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_slip_0 <= _1904;
        else
            g_slip_0 <= _443;
    end
    assign _2973 = _2387[4:3];
    assign _2975 = _2973 == _2200;
    assign _2971 = ~ _2941;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2968 <= _1904;
        else
            _2968 <= _2965;
    end
    assign _2961 = _2953[7:7];
    assign _2960 = _2953[6:6];
    assign _2959 = _2953[5:5];
    assign _2958 = _2953[4:4];
    assign _2957 = _2953[3:3];
    assign _2956 = _2953[2:2];
    assign _2955 = _2953[1:1];
    assign _445 = ui_in;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _652 <= _11649;
        else
            _652 <= _445;
    end
    assign _2951 = { f_wires,
                     _652 };
    assign _2952 = _2951 & _2948;
    assign _2946 = _1092[3:3];
    assign _2947 = _560 & _2946;
    assign _2948 = _2947 ? _643 : _640;
    assign _2949 = ~ _2948;
    assign _2950 = _578 & _2949;
    assign _2953 = _2950 | _2952;
    assign _2954 = _2953[0:0];
    assign _10603 = _451[1:1];
    assign _10604 = ~ _10603;
    assign _10599 = _2266[4:0];
    assign _10601 = _10599 == _9198;
    assign _10596 = _2266[5:5];
    assign _10598 = _10596 == _5226;
    assign _10602 = _10598 & _10601;
    assign _10605 = _10602 & _10604;
    assign _10606 = _10605 ? _2183 : _2944;
    assign _10607 = _6621 ? _10606 : _2944;
    assign _446 = _10607;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2944 <= _2208;
        else
            _2944 <= _446;
    end
    assign _2945 = _2944[5:3];
    always @* begin
        case (_2945)
        0:
            _2962 = _2954;
        1:
            _2962 = _2955;
        2:
            _2962 = _2956;
        3:
            _2962 = _2957;
        4:
            _2962 = _2958;
        5:
            _2962 = _2959;
        6:
            _2962 = _2960;
        default:
            _2962 = _2961;
        endcase
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2965 <= _1904;
        else
            _2965 <= _2962;
    end
    assign _2969 = _2965 ^ _2968;
    assign _2970 = _2388 & _2969;
    assign _2972 = _2970 & _2971;
    assign _2976 = _2972 & _2975;
    assign _2977 = _2976 & _2398;
    assign _2981 = _2977 & g_slip_0;
    assign _2982 = ~ _2981;
    assign _3121 = _2982 & _3120;
    assign _10615 = _451[1:1];
    assign _10616 = ~ _10615;
    assign _10611 = _2266[4:0];
    assign _10613 = _10611 == _10033;
    assign _10608 = _2266[5:5];
    assign _10610 = _10608 == _5226;
    assign _10614 = _10610 & _10613;
    assign _10617 = _10614 & _10616;
    assign _10618 = _10617 ? _2183 : _2938;
    assign _10619 = _6621 ? _10618 : _2938;
    assign _447 = _10619;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2938 <= _2208;
        else
            _2938 <= _447;
    end
    assign _2939 = _2938[3:3];
    assign _2940 = _2388 & _2939;
    assign _2935 = _2387[1:1];
    assign _2941 = _2935 | _2940;
    assign _3155 = _2941 ? _3154 : _3121;
    assign _10627 = _451[1:1];
    assign _10628 = ~ _10627;
    assign _10623 = _2266[4:0];
    assign _10625 = _10623 == _10045;
    assign _10620 = _2266[5:5];
    assign _10622 = _10620 == _5226;
    assign _10626 = _10622 & _10625;
    assign _10629 = _10626 & _10628;
    assign _10630 = _10629 ? _2183 : _2387;
    assign _10631 = _6621 ? _10630 : _2387;
    assign _448 = _10631;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2387 <= _2208;
        else
            _2387 <= _448;
    end
    assign _2388 = _2387[0:0];
    assign _2398 = g_mode_0 == _2200;
    assign _2934 = _2398 & _2388;
    assign _3156 = _2934 & _3155;
    assign _10699 = _3156 ? _10698 : _10645;
    assign _3236 = f_lane_cmd == _6592;
    assign _3231 = _1092[3:3];
    assign _3232 = _3231 ^ f_slot;
    assign _3233 = _560 & _3232;
    assign _3234 = ~ _3233;
    assign _3237 = _3234 & _3236;
    assign _10701 = _3237 ? _4134 : _10699;
    assign _10473 = f_lane_cmd == _5187;
    assign _10468 = _1092[3:3];
    assign _10469 = _10468 ^ f_slot;
    assign _10470 = _560 & _10469;
    assign _10471 = ~ _10470;
    assign _10474 = _10471 & _10473;
    assign _10708 = _10474 ? _10707 : _10701;
    assign _3222 = f_lane_cmd == _6593;
    assign _3217 = _1092[3:3];
    assign _3218 = _3217 ^ f_slot;
    assign _3219 = _560 & _3218;
    assign _3220 = ~ _3219;
    assign _3223 = _3220 & _3222;
    assign _10715 = _3223 ? _10714 : _10708;
    assign _4917 = _1092[3:3];
    assign _4918 = _4917 ^ f_slot;
    assign _4919 = _560 & _4918;
    assign _4920 = ~ _4919;
    assign _4921 = ~ _4920;
    assign _4241 = _559[5:5];
    assign _4922 = _4241 | _4921;
    assign _4923 = _4240 & _4922;
    assign _4855 = _1349[81:79];
    assign _4854 = _1337[81:79];
    assign _4853 = _1328[81:79];
    assign _4852 = _629[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4852;
        1:
            f_w_tx_pin = _4853;
        2:
            f_w_tx_pin = _4854;
        default:
            f_w_tx_pin = _4855;
        endcase
    end
    assign _10632 = ~ _4849;
    assign _10633 = _2095 & _10632;
    assign _10635 = _10633 ? f_w_tx_pin : _11689;
    assign f_lane_cmd = _10635;
    assign _4914 = f_lane_cmd == _5190;
    assign _4909 = _1092[3:3];
    assign _4910 = _4909 ^ f_slot;
    assign _4911 = _560 & _4910;
    assign _4912 = ~ _4911;
    assign _4915 = _4912 & _4914;
    assign _4916 = _4915 | _4236;
    assign _4924 = _4916 | _4923;
    assign _10717 = _4924 ? _4134 : _10715;
    assign _450 = _10717;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            g_mode_0 <= _4134;
        else
            g_mode_0 <= _450;
    end
    assign _2396 = g_mode_0 == _2199;
    assign _2399 = _2396 | _2398;
    assign _10718 = { _2399,
                      _2327 };
    assign _451 = _10718;
    assign _10726 = _451[0:0];
    assign _10727 = ~ _10726;
    assign _10722 = _2266[4:0];
    assign _10724 = _10722 == _10522;
    assign _10719 = _2266[5:5];
    assign _10721 = _10719 == _1904;
    assign _10725 = _10721 & _10724;
    assign _10728 = _10725 & _10727;
    assign _10729 = _10728 ? _2183 : _2311;
    assign _6620 = _2167 == _6592;
    assign _6621 = _2166 & _6620;
    assign _10730 = _6621 ? _10729 : _2311;
    assign _452 = _10730;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2311 <= _2208;
        else
            _2311 <= _452;
    end
    assign _2312 = _2311[7:7];
    assign _2318 = _2312 & _2317;
    assign _2322 = _2318 & _2321;
    assign _2328 = _2322 & _2327;
    assign _2333 = _2328 & _2332;
    assign _2338 = _2333 & _2337;
    assign f_pkt_tx_req0 = _2338 & _2369;
    assign _3326 = f_pkt_tx_req0 | _2375;
    assign _3327 = ~ _3326;
    assign _2300 = _1383 == x_v2;
    assign _2301 = ~ _2300;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10796 <= _3933;
        else
            _10796 <= x_o2;
    end
    assign _10792 = f_slot ? _4192 : _4176;
    assign _1350 = _1349[99:94];
    assign _2088 = ~ _1350;
    assign _1338 = _1337[99:94];
    assign _1809 = ~ _1338;
    assign _1383 = ~ _630;
    always @* begin
        case (f_winner)
        0:
            _7288 = _1383;
        1:
            _7288 = _1596;
        2:
            _7288 = _1809;
        default:
            _7288 = _2088;
        endcase
    end
    assign _7289 = _7288 == x_v2;
    assign _7290 = ~ _7289;
    assign _10789 = _7290 ? _7288 : x_v2;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10738 <= _3933;
        else
            _10738 <= x_o47;
    end
    assign _10731 = f_slot ? _4197 : _4181;
    assign _10732 = f_start_ok ? _10731 : x_v47;
    assign _453 = _10732;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o47 <= _3933;
        else
            x_o47 <= _453;
    end
    assign _10739 = _560 ? _10738 : x_o47;
    assign x_v47 = _10739;
    assign f_policy = f_rec[50:49];
    assign _10786 = f_policy == _2200;
    assign _10787 = _10786 ? x_v47 : x_v2;
    assign _10788 = f_viol_now ? _10787 : x_v2;
    assign _10790 = _2095 ? _10789 : _10788;
    assign _10779 = _6714[9:4];
    assign _10778 = _6714[15:10];
    assign _6809 = ~ f_cmp_n1;
    assign _6807 = f_cmp_res[7:7];
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10750 <= _1904;
        else
            _10750 <= x_o55;
    end
    assign _10741 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _10740 = x_v0 == _4152;
    assign _10742 = _10740 ? _10741 : f_cmp_n;
    assign _10744 = f_start_ok ? _1904 : _10742;
    assign _455 = _10744;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o55 <= _1904;
        else
            x_o55 <= _455;
    end
    assign _10751 = _560 ? _10750 : x_o55;
    assign f_cmp_n = _10751;
    assign f_cmp_n1 = _6724 ? _6807 : f_cmp_n;
    assign _6806 = ~ f_cmp_c1;
    assign _6803 = f_cmp_a[0:0];
    assign _6764 = _6725 == _6414;
    assign _6762 = _6725 == _6445;
    assign _6765 = _6762 | _6764;
    assign _6801 = _6783[8:8];
    assign _6802 = _6801 ^ _6765;
    assign _6804 = _6798 ? _6803 : _6802;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10762 <= _1904;
        else
            _10762 <= x_o54;
    end
    assign _10753 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _10752 = x_v0 == _4152;
    assign _10754 = _10752 ? _10753 : f_cmp_c;
    assign _10756 = f_start_ok ? _1904 : _10754;
    assign _457 = _10756;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o54 <= _1904;
        else
            x_o54 <= _457;
    end
    assign _10763 = _560 ? _10762 : x_o54;
    assign f_cmp_c = _10763;
    assign _6798 = _6725 == _5187;
    assign _6795 = _6725[2:2];
    assign _6796 = ~ _6795;
    assign _6799 = _6796 | _6798;
    assign _6800 = _6724 & _6799;
    assign f_cmp_c1 = _6800 ? _6804 : f_cmp_c;
    assign _6794 = ~ f_cmp_z1;
    assign _6792 = f_cmp_res == _2208;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10774 <= _1904;
        else
            _10774 <= x_o53;
    end
    assign _10765 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _10764 = x_v0 == _4152;
    assign _10766 = _10764 ? _10765 : f_cmp_z;
    assign _10768 = f_start_ok ? _1904 : _10766;
    assign _459 = _10768;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o53 <= _1904;
        else
            x_o53 <= _459;
    end
    assign _10775 = _560 ? _10774 : x_o53;
    assign f_cmp_z = _10775;
    assign _6724 = f_cmp_op[22:22];
    assign f_cmp_z1 = _6724 ? _6792 : f_cmp_z;
    assign _6714 = f_rec[239:224];
    assign _6715 = _6714[2:0];
    always @* begin
        case (_6715)
        0:
            _6810 = vdd;
        1:
            _6810 = f_cmp_z1;
        2:
            _6810 = _6794;
        3:
            _6810 = f_cmp_c1;
        4:
            _6810 = _6806;
        5:
            _6810 = f_cmp_n1;
        6:
            _6810 = _6809;
        default:
            _6810 = gnd;
        endcase
    end
    assign _10780 = _6810 ? _10779 : _10778;
    assign _10781 = ~ _10780;
    assign _10782 = _9003 ? _10781 : x_v2;
    assign _10783 = f_cmp_run ? _10782 : x_v2;
    assign _10777 = x_v0 == _4152;
    assign _10784 = _10777 ? _10783 : x_v2;
    assign _10776 = x_v0 == _2200;
    assign _10791 = _10776 ? _10790 : _10784;
    assign _10793 = f_start_ok ? _10792 : _10791;
    assign _461 = _10793;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o2 <= _3933;
        else
            x_o2 <= _461;
    end
    assign _10797 = _560 ? _10796 : x_o2;
    assign x_v2 = _10797;
    assign _1596 = ~ _1329;
    assign _2297 = _1596 == x_v2;
    assign _2298 = ~ _2297;
    assign _2299 = f_fire1 & _2298;
    assign f_late_leaves = f_fire0 ? _2301 : _2299;
    assign _2303 = ~ f_late_leaves;
    assign _2295 = f_beat == _6597;
    assign _2296 = f_late & _2295;
    assign _2304 = _2296 & _2303;
    assign _2291 = f_beat < _6414;
    assign _2292 = _2291 | _715;
    assign _2293 = f_in_fetch & _2292;
    assign f_fetch_rd = _2293 | _2304;
    assign _2306 = f_fetch_rd | f_sweeping;
    assign _2307 = _2306 | f_store_we;
    assign _2308 = ~ _2307;
    assign _3328 = _2308 & _3327;
    assign _3331 = _3328 & _3330;
    assign _3397 = _3331 & _3396;
    assign f_tb_rd = _3397 & f_tb_rv;
    assign _3310 = f_w_rx_op == _4152;
    assign _3302 = f_w_rx_pin[2:2];
    assign _3303 = _3296 & _3302;
    assign _3311 = _3303 & _3310;
    assign f_tb_store = _3311 & _2095;
    assign _6316 = _6294 == _2200;
    assign _6293 = _1349[86:85];
    assign _6292 = _1337[86:85];
    assign _6291 = _1328[86:85];
    assign _6290 = _629[86:85];
    always @* begin
        case (f_winner)
        0:
            _6294 = _6290;
        1:
            _6294 = _6291;
        2:
            _6294 = _6292;
        default:
            _6294 = _6293;
        endcase
    end
    assign _6314 = _6294 == _2199;
    assign _6317 = _6314 | _6316;
    assign _6309 = f_w_rx_pin[1:0];
    assign _6311 = _6309 == _4152;
    assign _6312 = _6308 & _6311;
    assign f_tb_load = _6312 & _6317;
    assign _7055 = f_w_rx_pin[1:0];
    assign _7057 = _7055 == _2200;
    assign f_tb_addr = _6308 & _7057;
    assign _7051 = f_w_rx_pin[1:0];
    assign _7053 = _7051 == _2199;
    assign _4848 = _1349[78:78];
    assign _4847 = _1337[78:78];
    assign _4846 = _1328[78:78];
    assign _4845 = _629[78:78];
    always @* begin
        case (f_winner)
        0:
            _4849 = _4845;
        1:
            _4849 = _4846;
        2:
            _4849 = _4847;
        default:
            _4849 = _4848;
        endcase
    end
    assign _6307 = ~ _4849;
    assign _6305 = f_w_rx_op == _4134;
    assign _6303 = _3296 & _2095;
    assign _6306 = _6303 & _6305;
    assign _6308 = _6306 & _6307;
    assign f_tb_home = _6308 & _7053;
    assign _7059 = f_tb_home | f_tb_addr;
    assign _7060 = _7059 | f_tb_load;
    assign _7061 = _7060 | f_tb_store;
    assign _8576 = _7061 & _3316;
    assign _10815 = _8576 ? _1904 : f_tb_rd;
    assign _10804 = _2183[3:0];
    assign _10803 = _2183[7:6];
    assign _10805 = { _10803,
                      _10804 };
    assign _10801 = ~ _532;
    assign _10799 = _2266 == _6661;
    assign _10800 = _5164 & _10799;
    assign _10802 = _10800 & _10801;
    assign _10806 = _10802 ? _10805 : _2465;
    assign _463 = _10806;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2465 <= _3933;
        else
            _2465 <= _463;
    end
    assign _3296 = _2465[5:5];
    assign _7072 = f_cmp_op[6:4];
    assign _7074 = _7072 == _6592;
    assign _7069 = _6725 == _6414;
    assign _7070 = ~ _7069;
    assign _7071 = f_cmp_run & _7070;
    assign _7075 = _7071 & _7074;
    assign _7076 = _7075 & _3296;
    assign f_cmp_ptr = _7076 & _3316;
    assign _10817 = f_cmp_ptr ? _1904 : _10815;
    assign _9005 = f_stop_me | _498;
    assign _9006 = _3316 & _9005;
    assign _10819 = _9006 ? _1904 : _10817;
    assign _10812 = _2183[5:0];
    assign _10810 = ~ _532;
    assign _10808 = _2266 == _6650;
    assign _10809 = _5164 & _10808;
    assign _10811 = _10809 & _10810;
    assign _10813 = _10811 ? _10812 : _1092;
    assign _464 = _10813;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _1092 <= _3933;
        else
            _1092 <= _464;
    end
    assign _3313 = _1092[4:4];
    assign _3314 = _3313 ^ f_slot;
    assign _3315 = _560 & _3314;
    assign _3316 = ~ _3315;
    assign _6906 = f_start_ok & _3316;
    assign _10821 = _6906 ? _1904 : _10819;
    assign _465 = _10821;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_infl <= _1904;
        else
            f_tb_infl <= _465;
    end
    assign _10822 = f_tb_infl ? _3986 : f_tb_q;
    assign _466 = _10822;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_tb_q <= _2208;
        else
            f_tb_q <= _466;
    end
    assign _6738 = f_tb_q | _6737;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10916 <= _2208;
        else
            _10916 <= x_o12;
    end
    assign _10906 = _8081[3:0];
    assign _10905 = f_rx_sr[3:0];
    assign _10907 = { _10905,
                      _10906 };
    assign _10903 = _8081[1:0];
    assign _10902 = f_rx_sr[5:0];
    assign _10904 = { _10902,
                      _10903 };
    assign _10900 = _8081[0:0];
    assign _10899 = f_rx_sr[6:0];
    assign _10901 = { _10899,
                      _10900 };
    always @* begin
        case (_8075)
        0:
            _10908 = _10901;
        1:
            _10908 = _10904;
        2:
            _10908 = _10907;
        default:
            _10908 = _8081;
        endcase
    end
    assign _10896 = f_rx_sr[7:4];
    assign _10895 = _8081[3:0];
    assign _10897 = { _10895,
                      _10896 };
    assign _10893 = f_rx_sr[7:2];
    assign _10892 = _8081[1:0];
    assign _10894 = { _10892,
                      _10893 };
    assign _10890 = f_rx_sr[7:1];
    always @* begin
        case (_8075)
        0:
            _8080 = _6134;
        1:
            _8080 = _4866;
        2:
            _8080 = _4867;
        default:
            _8080 = _2206;
        endcase
    end
    assign _8060 = _8058[7:4];
    assign _8061 = { _1912,
                     _8060 };
    assign _8056 = _8054[7:2];
    assign _8057 = { _4134,
                     _8056 };
    assign _8052 = _8050[7:1];
    assign _8053 = { _1904,
                     _8052 };
    assign _8046 = _608[2:2];
    assign _8047 = { _8046,
                     _8046 };
    assign _8048 = { _8047,
                     _8047 };
    assign _8049 = { _8048,
                     _8048 };
    assign _8050 = f_pins_s ^ _8049;
    assign _8045 = _8042[0:0];
    assign _8054 = _8045 ? _8053 : _8050;
    assign _8044 = _8042[1:1];
    assign _8058 = _8044 ? _8057 : _8054;
    assign _8043 = _8042[2:2];
    assign _8062 = _8043 ? _8061 : _8058;
    assign _8081 = _8062 & _8080;
    assign _10889 = _8081[0:0];
    assign _10891 = { _10889,
                      _10890 };
    assign _8073 = _8069[4:3];
    assign _10832 = _2183[4:0];
    assign _10828 = _2266[3:0];
    assign _10830 = _10828 == _4088;
    assign _10825 = _2266[4:4];
    assign _10826 = ~ _10825;
    assign _10823 = _2266[5:5];
    assign _10824 = _5168 & _10823;
    assign _10827 = _10824 & _10826;
    assign _10831 = _10827 & _10830;
    assign _10833 = _10831 ? _10832 : _8069;
    assign _467 = _10833;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8069 <= _11649;
        else
            _8069 <= _467;
    end
    assign _8070 = _8069[2:0];
    assign _8042 = _8041[2:0];
    assign _8071 = _8042 == _8070;
    assign _8074 = _8071 ? _8073 : _4134;
    assign _8040 = _8032[39:35];
    assign _8039 = _8032[34:30];
    assign _8038 = _8032[29:25];
    assign _8037 = _8032[24:20];
    assign _8036 = _8032[19:15];
    assign _8035 = _8032[14:10];
    assign _8034 = _8032[9:5];
    assign _10844 = _2183[4:0];
    assign _10841 = _2266[2:0];
    assign _10843 = _10841 == _11689;
    assign _10845 = _10843 ? _10844 : _8031;
    assign _10846 = _10840 ? _10845 : _8031;
    assign _468 = _10846;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8031 <= _11649;
        else
            _8031 <= _468;
    end
    assign _10850 = _2183[4:0];
    assign _10847 = _2266[2:0];
    assign _10849 = _10847 == _6445;
    assign _10851 = _10849 ? _10850 : _8028;
    assign _10852 = _10840 ? _10851 : _8028;
    assign _469 = _10852;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8028 <= _3938;
        else
            _8028 <= _469;
    end
    assign _10856 = _2183[4:0];
    assign _10853 = _2266[2:0];
    assign _10855 = _10853 == _6414;
    assign _10857 = _10855 ? _10856 : _8025;
    assign _10858 = _10840 ? _10857 : _8025;
    assign _470 = _10858;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8025 <= _9197;
        else
            _8025 <= _470;
    end
    assign _10862 = _2183[4:0];
    assign _10859 = _2266[2:0];
    assign _10861 = _10859 == _6597;
    assign _10863 = _10861 ? _10862 : _8022;
    assign _10864 = _10840 ? _10863 : _8022;
    assign _471 = _10864;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8022 <= _10045;
        else
            _8022 <= _471;
    end
    assign _10868 = _2183[4:0];
    assign _10865 = _2266[2:0];
    assign _10867 = _10865 == _5190;
    assign _10869 = _10867 ? _10868 : _8019;
    assign _10870 = _10840 ? _10869 : _8019;
    assign _472 = _10870;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8019 <= _9198;
        else
            _8019 <= _472;
    end
    assign _10874 = _2183[4:0];
    assign _10871 = _2266[2:0];
    assign _10873 = _10871 == _6593;
    assign _10875 = _10873 ? _10874 : _8016;
    assign _10876 = _10840 ? _10875 : _8016;
    assign _473 = _10876;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8016 <= _9993;
        else
            _8016 <= _473;
    end
    assign _10880 = _2183[4:0];
    assign _10877 = _2266[2:0];
    assign _10879 = _10877 == _6592;
    assign _10881 = _10879 ? _10880 : _8013;
    assign _10882 = _10840 ? _10881 : _8013;
    assign _474 = _10882;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8013 <= _9694;
        else
            _8013 <= _474;
    end
    assign _10886 = _2183[4:0];
    assign _10883 = _2266[2:0];
    assign _10885 = _10883 == _5187;
    assign _10887 = _10885 ? _10886 : _8010;
    assign _10838 = _2266[3:3];
    assign _10839 = ~ _10838;
    assign _10836 = _2266[4:4];
    assign _10834 = _2266[5:5];
    assign _10835 = _5168 & _10834;
    assign _10837 = _10835 & _10836;
    assign _10840 = _10837 & _10839;
    assign _10888 = _10840 ? _10887 : _8010;
    assign _475 = _10888;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _8010 <= _9886;
        else
            _8010 <= _475;
    end
    assign _8032 = { _8010,
                     _8013,
                     _8016,
                     _8019,
                     _8022,
                     _8025,
                     _8028,
                     _8031 };
    assign _8033 = _8032[4:0];
    assign _3300 = _1349[93:91];
    assign _3299 = _1337[93:91];
    assign _3298 = _1328[93:91];
    assign _3297 = _629[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3297;
        1:
            f_w_rx_pin = _3298;
        2:
            f_w_rx_pin = _3299;
        default:
            f_w_rx_pin = _3300;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _8041 = _8033;
        1:
            _8041 = _8034;
        2:
            _8041 = _8035;
        3:
            _8041 = _8036;
        4:
            _8041 = _8037;
        5:
            _8041 = _8038;
        6:
            _8041 = _8039;
        default:
            _8041 = _8040;
        endcase
    end
    assign _8063 = _8041[4:3];
    assign _8065 = _8063 == _4134;
    assign _8066 = ~ _8065;
    assign _8075 = _8066 ? _8063 : _8074;
    always @* begin
        case (_8075)
        0:
            _10898 = _10891;
        1:
            _10898 = _10894;
        2:
            _10898 = _10897;
        default:
            _10898 = _8081;
        endcase
    end
    assign _1349 = f_rec[511:412];
    assign _3307 = _1349[88:87];
    assign _1337 = f_rec[411:312];
    assign _3306 = _1337[88:87];
    assign _3305 = _1328[88:87];
    assign _3304 = _629[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3304;
        1:
            f_w_rx_op = _3305;
        2:
            f_w_rx_op = _3306;
        default:
            f_w_rx_op = _3307;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _4134 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _10909 = f_rx_sr;
        1:
            _10909 = _10898;
        2:
            _10909 = _10908;
        default:
            _10909 = f_rx_sr;
        endcase
    end
    assign _10910 = f_act_en ? _10909 : f_rx_sr;
    assign _476 = _10910;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o12 <= _2208;
        else
            x_o12 <= _476;
    end
    assign _10917 = _560 ? _10916 : x_o12;
    assign f_rx_sr = _10917;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10937 <= _2208;
        else
            _10937 <= f_cmp_o3;
    end
    assign _10923 = f_cmp_op[6:4];
    assign _10925 = _10923 == _6597;
    assign _10920 = _6725 == _6414;
    assign _10921 = ~ _10920;
    assign _10922 = f_cmp_run & _10921;
    assign _10926 = _10922 & _10925;
    assign _10927 = _10926 ? f_cmp_res : f_cmp_r3;
    assign _10928 = f_cmp_run ? _10927 : f_cmp_r3;
    assign _10918 = x_v0 == _4152;
    assign _10929 = _10918 ? _10928 : f_cmp_r3;
    assign _10931 = f_start_ok ? _2208 : _10929;
    assign _478 = _10931;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_cmp_o3 <= _2208;
        else
            f_cmp_o3 <= _478;
    end
    assign _10938 = _560 ? _10937 : f_cmp_o3;
    assign f_cmp_r3 = _10938;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10958 <= _2208;
        else
            _10958 <= f_cmp_o2;
    end
    assign _10944 = f_cmp_op[6:4];
    assign _10946 = _10944 == _6414;
    assign _10941 = _6725 == _6414;
    assign _10942 = ~ _10941;
    assign _10943 = f_cmp_run & _10942;
    assign _10947 = _10943 & _10946;
    assign _10948 = _10947 ? f_cmp_res : f_cmp_r2;
    assign _10949 = f_cmp_run ? _10948 : f_cmp_r2;
    assign _10939 = x_v0 == _4152;
    assign _10950 = _10939 ? _10949 : f_cmp_r2;
    assign _10952 = f_start_ok ? _2208 : _10950;
    assign _480 = _10952;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_cmp_o2 <= _2208;
        else
            f_cmp_o2 <= _480;
    end
    assign _10959 = _560 ? _10958 : f_cmp_o2;
    assign f_cmp_r2 = _10959;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _10979 <= _2208;
        else
            _10979 <= f_cmp_o1;
    end
    assign _10965 = f_cmp_op[6:4];
    assign _10967 = _10965 == _6445;
    assign _10962 = _6725 == _6414;
    assign _10963 = ~ _10962;
    assign _10964 = f_cmp_run & _10963;
    assign _10968 = _10964 & _10967;
    assign _10969 = _10968 ? f_cmp_res : f_cmp_r1;
    assign _10970 = f_cmp_run ? _10969 : f_cmp_r1;
    assign _10960 = x_v0 == _4152;
    assign _10971 = _10960 ? _10970 : f_cmp_r1;
    assign _10973 = f_start_ok ? _2208 : _10971;
    assign _482 = _10973;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_cmp_o1 <= _2208;
        else
            f_cmp_o1 <= _482;
    end
    assign _10980 = _560 ? _10979 : f_cmp_o1;
    assign f_cmp_r1 = _10980;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11000 <= _2208;
        else
            _11000 <= f_cmp_o0;
    end
    assign _10986 = f_cmp_op[6:4];
    assign _10988 = _10986 == _11689;
    assign _10983 = _6725 == _6414;
    assign _10984 = ~ _10983;
    assign _10985 = f_cmp_run & _10984;
    assign _10989 = _10985 & _10988;
    assign _10990 = _10989 ? f_cmp_res : f_cmp_r0;
    assign _10991 = f_cmp_run ? _10990 : f_cmp_r0;
    assign _10981 = x_v0 == _4152;
    assign _10992 = _10981 ? _10991 : f_cmp_r0;
    assign _10994 = f_start_ok ? _2208 : _10992;
    assign _484 = _10994;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_cmp_o0 <= _2208;
        else
            f_cmp_o0 <= _484;
    end
    assign _11001 = _560 ? _11000 : f_cmp_o0;
    assign f_cmp_r0 = _11001;
    assign _6726 = f_cmp_op[9:7];
    always @* begin
        case (_6726)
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
            f_cmp_a = _6738;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _6745;
        endcase
    end
    assign _6747 = { gnd,
                     f_cmp_a };
    assign _6771 = _6747 + _6770;
    assign _6783 = _6771 + _6782;
    assign _6784 = _6783[7:0];
    always @* begin
        case (_6725)
        0:
            f_cmp_res = _6784;
        1:
            f_cmp_res = _6784;
        2:
            f_cmp_res = _6784;
        3:
            f_cmp_res = _6784;
        4:
            f_cmp_res = _6785;
        5:
            f_cmp_res = _6786;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _6789;
        endcase
    end
    assign _11029 = f_cmp_res[2:0];
    assign _11030 = _11029 & _11026;
    assign _11022 = { f_slot,
                      f_slot };
    assign _11023 = { _11022,
                      f_slot };
    assign _11010 = _2183[2:0];
    assign _11005 = ~ _532;
    assign _11002 = 16'b0000000001000111;
    assign _11003 = _2266 == _11002;
    assign _11004 = _5164 & _11003;
    assign _11006 = _11004 & _11005;
    assign _11011 = _11006 ? _11010 : _11009;
    assign _486 = _11011;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11009 <= _11689;
        else
            _11009 <= _486;
    end
    assign _11024 = _11009 ^ _11023;
    assign _11020 = { _560,
                      _560 };
    assign _11021 = { _11020,
                      _560 };
    assign _11025 = _11021 & _11024;
    assign _11026 = ~ _11025;
    assign _11027 = ~ _11026;
    assign _11028 = f_wires & _11027;
    assign _11031 = _11028 | _11030;
    assign _11016 = f_cmp_op[6:4];
    assign _11018 = _11016 == _5187;
    assign _6725 = f_cmp_op[2:0];
    assign _11013 = _6725 == _6414;
    assign _11014 = ~ _11013;
    assign _11015 = f_cmp_run & _11014;
    assign _11019 = _11015 & _11018;
    assign _11032 = _11019 ? _11031 : f_wires;
    assign _11034 = _568 ? _11689 : _11032;
    assign _487 = _11034;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_wires <= _11689;
        else
            f_wires <= _487;
    end
    assign _656 = { f_wires,
                    _655 };
    assign _657 = _656 & f_alt;
    assign _11038 = ~ _532;
    assign _11035 = 16'b0000000001000100;
    assign _11036 = _2266 == _11035;
    assign _11037 = _5164 & _11036;
    assign _11039 = _11037 & _11038;
    assign _11040 = _11039 ? _2183 : _643;
    assign _488 = _11040;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _643 <= _2208;
        else
            _643 <= _488;
    end
    assign _11044 = ~ _532;
    assign _11042 = _2266 == _6638;
    assign _11043 = _5164 & _11042;
    assign _11045 = _11043 & _11044;
    assign _11046 = _11045 ? _2183 : _640;
    assign _489 = _11046;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _640 <= _2208;
        else
            _640 <= _489;
    end
    assign f_alt = f_slot ? _643 : _640;
    assign _645 = ~ f_alt;
    assign _491 = pins_in;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _578 <= _2208;
        else
            _578 <= _491;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_pins_c <= _2208;
        else
            f_pins_c <= _578;
    end
    assign _646 = f_pins_c & _645;
    assign f_pins_s = _646 | _657;
    assign _1391 = f_pins_s ^ _1390;
    assign _1393 = _1391 & _1392;
    assign _1395 = _1393 == _2208;
    assign _1328 = f_rec[255:156];
    assign _1329 = _1328[99:94];
    assign _1331 = _1329 == _3933;
    assign f_valid1 = ~ _1331;
    assign _1396 = f_valid1 & _1395;
    assign _1404 = _1396 & _1403;
    assign _1526 = _1404 & _1525;
    assign _1536 = _1526 & _1535;
    assign _1581 = _1536 & _1580;
    assign _1582 = f_in_eval & _1581;
    assign _1586 = _1582 & _1585;
    assign _1587 = _1586 & _1373;
    assign f_fire1 = _1587 & _1601;
    assign _1820 = f_fire1 ? _2199 : _1818;
    assign f_winner = f_fire0 ? _4134 : _1820;
    always @* begin
        case (f_winner)
        0:
            _8235 = _8231;
        1:
            _8235 = _8232;
        2:
            _8235 = _8233;
        default:
            _8235 = _8234;
        endcase
    end
    assign f_a_rst = f_entry_now ? _8236 : _8235;
    assign _11047 = f_a_rst[0:0];
    assign _4245 = f_beat == _6414;
    assign f_in_fetch = x_v0 == _2199;
    assign f_entry_now = f_in_fetch & _4245;
    assign f_act_en = f_entry_now | _2095;
    assign _11048 = f_act_en & _11047;
    assign _11064 = _11048 ? _11063 : _11061;
    assign _11066 = f_start_ok ? _2063 : _11064;
    assign _492 = _11066;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            ck0_reg <= _2063;
        else
            ck0_reg <= _492;
    end
    assign _11073 = _560 ? _11072 : ck0_reg;
    assign f_clk0 = _11073;
    always @* begin
        case (_3650)
        0:
            _3656 = f_clk0;
        1:
            _3656 = x_v9;
        2:
            _3656 = x_v8;
        default:
            _3656 = x_v8;
        endcase
    end
    assign _3655 = f_rec[40:25];
    assign _3657 = _3655 < _3656;
    assign _3650 = f_rec[24:23];
    assign _3652 = _3650 == _4152;
    assign _3653 = ~ _3652;
    assign _3648 = ~ _2095;
    assign _718 = f_beat < _6593;
    assign _715 = f_rec[55:55];
    assign _716 = f_in_eval & _715;
    assign f_late = _716 & _718;
    assign _3646 = ~ f_late;
    assign _3647 = f_in_eval & _3646;
    assign _3649 = _3647 & _3648;
    assign _3654 = _3649 & _3653;
    assign _3658 = _3654 & _3657;
    assign _3660 = _3658 & _3659;
    assign _3927 = _3660 | f_unexp_now;
    assign f_viol_now = _3927 | f_amb_now;
    assign _11089 = f_viol_now ? _11088 : _11085;
    assign _11092 = _2095 ? _11091 : _11089;
    assign _9002 = f_beat == _6592;
    assign _6722 = f_rec[223:200];
    assign _6721 = f_rec[199:176];
    assign _6720 = f_rec[175:152];
    assign _6719 = f_rec[151:128];
    assign _6718 = f_rec[127:104];
    assign _6717 = f_rec[103:80];
    assign _6716 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _6716;
        1:
            f_cmp_op = _6717;
        2:
            f_cmp_op = _6718;
        3:
            f_cmp_op = _6719;
        4:
            f_cmp_op = _6720;
        5:
            f_cmp_op = _6721;
        default:
            f_cmp_op = _6722;
        endcase
    end
    assign _9000 = f_cmp_op[23:23];
    assign _9003 = _9000 | _9002;
    assign _11080 = _9003 ? _11689 : _11078;
    assign _11078 = f_beat + _6445;
    assign _6922 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _6922;
    assign _11081 = f_cmp_run ? _11080 : _11078;
    assign _11076 = x_v0 == _4152;
    assign _11082 = _11076 ? _11081 : f_beat;
    assign _11075 = x_v0 == _2200;
    assign _11093 = _11075 ? _11092 : _11082;
    assign _11074 = x_v0 == _2199;
    assign _11101 = _11074 ? _11100 : _11093;
    assign _11103 = f_start_ok ? _11689 : _11101;
    assign _494 = _11103;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o1 <= _11689;
        else
            x_o1 <= _494;
    end
    assign _11110 = _560 ? _11109 : x_o1;
    assign f_beat = _11110;
    assign _11116 = f_beat == _5190;
    assign f_in_compute = x_v0 == _4152;
    assign _11114 = ~ f_in_compute;
    assign _11117 = _11114 & _11116;
    assign _11118 = _11117 ? _728 : x_v3;
    assign _11113 = x_v0 == _4152;
    assign _11119 = _11113 ? _11118 : x_v3;
    assign _11112 = x_v0 == _2200;
    assign _11122 = _11112 ? _11121 : _11119;
    assign _11111 = x_v0 == _2199;
    assign _11124 = _11111 ? _11123 : _11122;
    assign _496 = _11124;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o3 <= _11126;
        else
            x_o3 <= _496;
    end
    assign _11128 = _560 ? _11127 : x_o3;
    assign x_v3 = _11128;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _629 = f_rec[155:56];
    assign _630 = _629[99:94];
    assign _632 = _630 == _3933;
    assign f_valid0 = ~ _632;
    assign _665 = f_valid0 & _664;
    assign _706 = _665 & _705;
    assign _1076 = _706 & _1075;
    assign _1255 = _1076 & _1254;
    assign _1314 = _1255 & _1313;
    assign _1315 = f_in_eval & _1314;
    assign _1321 = _1315 & _1320;
    assign _1374 = _1321 & _1373;
    assign f_fire0 = _1374 & _1388;
    assign _1932 = f_fire0 | f_fire1;
    assign _1933 = _1932 | f_fire2;
    assign _2095 = _1933 | f_fire3;
    assign _11129 = ~ _2095;
    assign f_in_eval = x_v0 == _2200;
    assign _11130 = f_in_eval & _11129;
    assign _11131 = _11130 & f_viol_now;
    assign _11138 = _11131 & _11137;
    assign _498 = _11138;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4239 <= _1904;
        else
            _4239 <= _498;
    end
    assign _4240 = _560 & _4239;
    assign _4242 = _4240 & _4241;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4234 <= _1904;
        else
            _4234 <= _4231;
    end
    assign _4235 = _560 & _4234;
    assign _11141 = _2183[1:1];
    assign _11140 = _6256 == _1912;
    assign _11142 = _11140 ? _11141 : _1904;
    assign _11143 = _6254 ? _11142 : _1904;
    assign _499 = _11143;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4231 <= _1904;
        else
            _4231 <= _499;
    end
    assign _4236 = _4231 | _4235;
    assign f_stop_me = _4236 | _4242;
    assign _11482 = f_stop_me ? _4134 : _11480;
    assign _4223 = _4222 & _560;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4226 <= _1904;
        else
            _4226 <= _4223;
    end
    assign _4227 = f_slot & _4226;
    assign _4217 = _4216 & f_slot;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4220 <= _1904;
        else
            _4220 <= _4217;
    end
    assign _11145 = _6256 == _4022;
    assign _11146 = _11145 ? _2183 : _2099;
    assign _11147 = _6254 ? _11146 : _2099;
    assign _500 = _11147;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2099 <= _2208;
        else
            _2099 <= _500;
    end
    assign _2100 = _2099[2:2];
    assign _11157 = 8'b11111101;
    assign _11158 = _2183 & _11157;
    assign _11153 = _2266[3:0];
    assign _11155 = _11153 == _4094;
    assign _11150 = _2266[4:4];
    assign _11151 = ~ _11150;
    assign _11148 = _2266[5:5];
    assign _11149 = _5168 & _11148;
    assign _11152 = _11149 & _11151;
    assign _11156 = _11152 & _11155;
    assign _11159 = _11156 ? _11158 : _608;
    assign _501 = _11159;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _608 <= _2208;
        else
            _608 <= _501;
    end
    assign _4213 = _608[5:5];
    assign _4214 = _4213 & _2100;
    assign _4215 = ~ _4214;
    assign _4205 = { gnd,
                     _2120 };
    assign _4204 = { gnd,
                     _2112 };
    assign _4206 = _4204 + _4205;
    assign _4207 = _2364 < _4206;
    assign _4208 = ~ _4207;
    assign _11160 = _6527 & _568;
    assign _11168 = _11160 ? _11167 : _2112;
    assign _502 = _11168;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2112 <= _2195;
        else
            _2112 <= _502;
    end
    assign _4201 = _2112 < _2117;
    assign _4202 = ~ _4201;
    assign _11172 = _2183[5:0];
    assign _11169 = 16'b0000000001010100;
    assign _11170 = _2266 == _11169;
    assign _11171 = _5164 & _11170;
    assign _11173 = _11171 ? _11172 : _4197;
    assign _503 = _11173;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4197 <= _3933;
        else
            _4197 <= _503;
    end
    assign _4198 = { gnd,
                     _4197 };
    assign _4199 = _4198 < _2120;
    assign _2118 = 7'b1000000;
    assign _11178 = _2118 < _11167;
    assign _11176 = _11167 == _2195;
    assign _11179 = _11176 | _11178;
    assign _11181 = _11179 ? _2118 : _11167;
    assign _11174 = _6531 & _568;
    assign _11182 = _11174 ? _11181 : _2120;
    assign _504 = _11182;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2120 <= _2118;
        else
            _2120 <= _504;
    end
    assign _11186 = _2183[5:0];
    assign _11183 = 16'b0000000001010011;
    assign _11184 = _2266 == _11183;
    assign _11185 = _5164 & _11184;
    assign _11187 = _11185 ? _11186 : _4192;
    assign _505 = _11187;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4192 <= _3933;
        else
            _4192 <= _505;
    end
    assign _4193 = { gnd,
                     _4192 };
    assign _4194 = _4193 < _2120;
    assign _4200 = _4194 & _4199;
    assign _4203 = _4200 & _4202;
    assign _4209 = _4203 & _4208;
    assign _4189 = ~ _560;
    assign _4210 = _4189 | _4209;
    assign _4185 = { gnd,
                     _2117 };
    assign _4186 = _2364 < _4185;
    assign _4187 = ~ _4186;
    assign _11190 = _2183[5:0];
    assign _11189 = _6256 == _4034;
    assign _11191 = _11189 ? _11190 : _4181;
    assign _11192 = _6254 ? _11191 : _4181;
    assign _506 = _11192;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4181 <= _3933;
        else
            _4181 <= _506;
    end
    assign _4182 = { gnd,
                     _4181 };
    assign _4183 = _4182 < _2117;
    assign _11197 = _2118 < _11167;
    assign _11165 = _11163[6:0];
    assign _11164 = _11163[7:7];
    assign _11167 = _11164 ? _2195 : _11165;
    assign _11195 = _11167 == _2195;
    assign _11198 = _11195 | _11197;
    assign _11200 = _11198 ? _2118 : _11167;
    assign _11193 = _6523 & _568;
    assign _11201 = _11193 ? _11200 : _2117;
    assign _507 = _11201;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2117 <= _2118;
        else
            _2117 <= _507;
    end
    assign _11203 = _2183[5:0];
    assign _11202 = _6256 == _4028;
    assign _11204 = _11202 ? _11203 : _4176;
    assign _11205 = _6254 ? _11204 : _4176;
    assign _508 = _11205;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4176 <= _3933;
        else
            _4176 <= _508;
    end
    assign gnd = 1'b0;
    assign _4177 = { gnd,
                     _4176 };
    assign _4178 = _4177 < _2117;
    assign _4184 = _4178 & _4183;
    assign _4188 = _4184 & _4187;
    assign _4211 = _4188 & _4210;
    assign _11212 = _11211 ? _2183 : _11208;
    assign _11213 = _6395 ? _11212 : _11208;
    assign _509 = _11213;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11208 <= _2208;
        else
            _11208 <= _509;
    end
    assign _11220 = _11219 ? _2183 : _11216;
    assign _11221 = _6395 ? _11220 : _11216;
    assign _510 = _11221;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11216 <= _2208;
        else
            _11216 <= _510;
    end
    assign _11228 = _11227 ? _2183 : _11224;
    assign _11229 = _6395 ? _11228 : _11224;
    assign _511 = _11229;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11224 <= _2208;
        else
            _11224 <= _511;
    end
    assign _11236 = _11235 ? _2183 : _11232;
    assign _11237 = _6395 ? _11236 : _11232;
    assign _512 = _11237;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11232 <= _2208;
        else
            _11232 <= _512;
    end
    assign _11442 = { _11232,
                      _11224,
                      _11216,
                      _11208 };
    assign _11440 = 32'b11111111111111111111111111111111;
    assign _11352 = 32'b11101101101110001000001100100000;
    assign _11350 = _11344[31:1];
    assign _11351 = { _1904,
                      _11350 };
    assign _11353 = _11351 ^ _11352;
    assign _11347 = _11344[31:1];
    assign _11348 = { _1904,
                      _11347 };
    assign _11340 = _11334[31:1];
    assign _11341 = { _1904,
                      _11340 };
    assign _11343 = _11341 ^ _11352;
    assign _11337 = _11334[31:1];
    assign _11338 = { _1904,
                      _11337 };
    assign _11330 = _11324[31:1];
    assign _11331 = { _1904,
                      _11330 };
    assign _11333 = _11331 ^ _11352;
    assign _11327 = _11324[31:1];
    assign _11328 = { _1904,
                      _11327 };
    assign _11320 = _11314[31:1];
    assign _11321 = { _1904,
                      _11320 };
    assign _11323 = _11321 ^ _11352;
    assign _11317 = _11314[31:1];
    assign _11318 = { _1904,
                      _11317 };
    assign _11310 = _11304[31:1];
    assign _11311 = { _1904,
                      _11310 };
    assign _11313 = _11311 ^ _11352;
    assign _11307 = _11304[31:1];
    assign _11308 = { _1904,
                      _11307 };
    assign _11300 = _11294[31:1];
    assign _11301 = { _1904,
                      _11300 };
    assign _11303 = _11301 ^ _11352;
    assign _11297 = _11294[31:1];
    assign _11298 = { _1904,
                      _11297 };
    assign _11290 = _11284[31:1];
    assign _11291 = { _1904,
                      _11290 };
    assign _11293 = _11291 ^ _11352;
    assign _11287 = _11284[31:1];
    assign _11288 = { _1904,
                      _11287 };
    assign _11280 = _11274[31:1];
    assign _11281 = { _1904,
                      _11280 };
    assign _11283 = _11281 ^ _11352;
    assign _11277 = _11274[31:1];
    assign _11278 = { _1904,
                      _11277 };
    assign _11271 = _514[127:120];
    assign _11270 = _514[119:112];
    assign _11269 = _514[111:104];
    assign _11268 = _514[103:96];
    assign _11267 = _514[95:88];
    assign _11266 = _514[87:80];
    assign _11265 = _514[79:72];
    assign _11264 = _514[71:64];
    assign _11263 = _514[63:56];
    assign _11262 = _514[55:48];
    assign _11261 = _514[47:40];
    assign _11260 = _514[39:32];
    assign _11259 = _514[31:24];
    assign _11258 = _514[23:16];
    assign _11257 = _514[15:8];
    assign _514 = ram_rec_rdata;
    assign _11256 = _514[7:0];
    assign _11253 = f_sw_cnt[3:0];
    assign _11255 = _11253 - _4022;
    always @* begin
        case (_11255)
        0:
            _11272 = _11256;
        1:
            _11272 = _11257;
        2:
            _11272 = _11258;
        3:
            _11272 = _11259;
        4:
            _11272 = _11260;
        5:
            _11272 = _11261;
        6:
            _11272 = _11262;
        7:
            _11272 = _11263;
        8:
            _11272 = _11264;
        9:
            _11272 = _11265;
        10:
            _11272 = _11266;
        11:
            _11272 = _11267;
        12:
            _11272 = _11268;
        13:
            _11272 = _11269;
        14:
            _11272 = _11270;
        default:
            _11272 = _11271;
        endcase
    end
    assign _11273 = { _613,
                      _11272 };
    assign _11250 = f_sw_cnt == _1919;
    assign _11251 = ~ _11250;
    assign _11355 = _11251 ? _11354 : _11248;
    assign _11248 = _11243 ? _11440 : _11246;
    assign _11356 = f_sweeping ? _11355 : _11248;
    assign _515 = _11356;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11246 <= _11440;
        else
            _11246 <= _515;
    end
    assign _11274 = _11246 ^ _11273;
    assign _11275 = _11274[0:0];
    assign _11284 = _11275 ? _11283 : _11278;
    assign _11285 = _11284[0:0];
    assign _11294 = _11285 ? _11293 : _11288;
    assign _11295 = _11294[0:0];
    assign _11304 = _11295 ? _11303 : _11298;
    assign _11305 = _11304[0:0];
    assign _11314 = _11305 ? _11313 : _11308;
    assign _11315 = _11314[0:0];
    assign _11324 = _11315 ? _11323 : _11318;
    assign _11325 = _11324[0:0];
    assign _11334 = _11325 ? _11333 : _11328;
    assign _11335 = _11334[0:0];
    assign _11344 = _11335 ? _11343 : _11338;
    assign _11345 = _11344[0:0];
    assign _11354 = _11345 ? _11353 : _11348;
    assign _11441 = _11354 ^ _11440;
    assign f_sw_match = _11441 == _11442;
    assign _11444 = f_sw_last ? f_sw_match : _11439;
    assign _11446 = _11427 ? _1904 : _11444;
    assign _2288 = ~ f_sweeping;
    assign _2287 = _2286 & _568;
    assign f_store_we = _2287 & _2288;
    assign _11434 = f_store_we | _11424;
    assign _11435 = _11434 | f_spec_we;
    assign _11437 = _11435 ? _1904 : f_image_valid;
    assign _11439 = _11243 ? _1904 : _11437;
    assign _2362 = 8'b10000000;
    assign _11378 = _2362 < _11163;
    assign _11369 = _11368 ? _2183 : _11163;
    assign _11370 = _6395 ? _11369 : _11163;
    assign _11371 = _11365 ? _2183 : _11370;
    assign _11372 = _11362 ? _2183 : _11371;
    assign _11373 = _11359 ? _2183 : _11372;
    assign _516 = _11373;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11163 <= _2208;
        else
            _11163 <= _516;
    end
    assign _11376 = _11163 == _2208;
    assign _11379 = _11376 | _11378;
    assign _11381 = _11379 ? _2362 : _11163;
    assign _11374 = _6519 & _568;
    assign _11382 = _11374 ? _11381 : _2364;
    assign _517 = _11382;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2364 <= _2362;
        else
            _2364 <= _517;
    end
    assign _2366 = { _2364,
                     _11649 };
    assign _11385 = 13'b0000000000001;
    assign _11386 = f_sw_cnt + _11385;
    assign _11384 = _11243 ? _1919 : f_sw_cnt;
    assign _11387 = f_sweeping ? _11386 : _11384;
    assign _518 = _11387;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_sw_cnt <= _1919;
        else
            f_sw_cnt <= _518;
    end
    assign f_sw_last = f_sw_cnt == _2366;
    assign _11430 = f_sw_last ? _1904 : _11420;
    assign _11357 = 16'b0000000001000010;
    assign _11358 = _2266 == _11357;
    assign _11359 = _5164 & _11358;
    assign _11390 = _11359 ? _5226 : _1904;
    assign _519 = _11390;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6531 <= _1904;
        else
            _6531 <= _519;
    end
    assign _11360 = 16'b0000000001000001;
    assign _11361 = _2266 == _11360;
    assign _11362 = _5164 & _11361;
    assign _11393 = _11362 ? _5226 : _1904;
    assign _520 = _11393;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6527 <= _1904;
        else
            _6527 <= _520;
    end
    assign _11363 = 16'b0000000001000000;
    assign _11364 = _2266 == _11363;
    assign _11365 = _5164 & _11364;
    assign _11396 = _11365 ? _5226 : _1904;
    assign _521 = _11396;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6523 <= _1904;
        else
            _6523 <= _521;
    end
    assign _8961 = _6523 | _6527;
    assign _8962 = _8961 | _6531;
    assign _8963 = _8962 & _568;
    assign _11366 = _2266[3:0];
    assign _11368 = _11366 == _4100;
    assign _11399 = _11368 ? _5226 : _1904;
    assign _11400 = _6395 ? _11399 : _1904;
    assign _522 = _11400;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _6519 <= _1904;
        else
            _6519 <= _522;
    end
    assign _8960 = _6519 & _568;
    assign f_spec_we = _8960 | _8963;
    assign _11209 = _2266[3:0];
    assign _11211 = _11209 == _4064;
    assign _11403 = _11211 ? _5226 : _1904;
    assign _11217 = _2266[3:0];
    assign _11219 = _11217 == _4070;
    assign _11405 = _11219 ? _5226 : _11403;
    assign _11225 = _2266[3:0];
    assign _11227 = _11225 == _4076;
    assign _11407 = _11227 ? _5226 : _11405;
    assign _11233 = _2266[3:0];
    assign _11235 = _11233 == _4082;
    assign _11409 = _11235 ? _5226 : _11407;
    assign _6394 = _2266[4:4];
    assign _6391 = _2266[5:5];
    assign _6392 = ~ _6391;
    assign _6393 = _5168 & _6392;
    assign _6395 = _6393 & _6394;
    assign _11410 = _6395 ? _11409 : _1904;
    assign _523 = _11410;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11424 <= _1904;
        else
            _11424 <= _523;
    end
    assign _2554 = _2167 == _6445;
    assign _2555 = _2166 & _2554;
    assign _11413 = _2555 ? _5226 : _1904;
    assign _524 = _11413;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2286 <= _1904;
        else
            _2286 <= _524;
    end
    assign _11421 = _4169 | _2286;
    assign _11425 = _11421 | _11424;
    assign _11426 = _11425 | f_spec_we;
    assign _11427 = f_sweeping & _11426;
    assign _11432 = _11427 ? _1904 : _11430;
    assign _11242 = ~ f_sweeping;
    assign _11416 = _2183[4:4];
    assign _11415 = _6256 == _1912;
    assign _11417 = _11415 ? _11416 : _1904;
    assign _11418 = _6254 ? _11417 : _1904;
    assign _525 = _11418;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11240 <= _1904;
        else
            _11240 <= _525;
    end
    assign _11241 = _11240 & _568;
    assign _11243 = _11241 & _11242;
    assign _11420 = _11243 ? _5226 : f_sweeping;
    assign _11433 = f_sweeping ? _11432 : _11420;
    assign _526 = _11433;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_sweeping <= _1904;
        else
            f_sweeping <= _526;
    end
    assign _11447 = f_sweeping ? _11446 : _11439;
    assign _527 = _11447;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            f_image_valid <= _1904;
        else
            f_image_valid <= _527;
    end
    assign _11450 = _2183[0:0];
    assign _6256 = _2266[3:0];
    assign _11449 = _6256 == _1912;
    assign _11451 = _11449 ? _11450 : _1904;
    assign _6252 = _2266[4:4];
    assign _6253 = ~ _6252;
    assign _6249 = _2266[5:5];
    assign _6250 = ~ _6249;
    assign _5168 = _5164 & _5167;
    assign _6251 = _5168 & _6250;
    assign _6254 = _6251 & _6253;
    assign _11452 = _6254 ? _11451 : _1904;
    assign _528 = _11452;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _4169 <= _1904;
        else
            _4169 <= _528;
    end
    assign _4173 = _4169 & f_image_valid;
    assign _4212 = _4173 & _4211;
    assign _4216 = _4212 & _4215;
    assign _4221 = _4216 | _4220;
    assign _11453 = ~ _636;
    assign _11454 = _560 & _11453;
    assign _529 = _11454;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _636 <= _1904;
        else
            _636 <= _529;
    end
    assign f_slot = _560 & _636;
    assign _4166 = ~ f_slot;
    assign _4222 = _4166 & _4221;
    assign f_start_ok = _4222 | _4227;
    assign _11484 = f_start_ok ? _2199 : _11482;
    assign _530 = _11484;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            x_o0 <= _4134;
        else
            x_o0 <= _530;
    end
    assign _560 = _559[6:6];
    assign _11488 = _560 ? _11487 : x_o0;
    assign x_v0 = _11488;
    assign _556 = x_v0 == _4134;
    assign _568 = _556 & _567;
    assign _11489 = ~ _568;
    assign _532 = _11489;
    assign _11493 = ~ _532;
    assign _11491 = _2266 == _6645;
    assign _5163 = _2167 == _11689;
    assign _2165 = ~ _2164;
    assign _2160 = _2154 & _2159;
    assign _2166 = _2160 & _2165;
    assign _5164 = _2166 & _5163;
    assign _11492 = _5164 & _11491;
    assign _11494 = _11492 & _11493;
    assign _11498 = _11494 ? _11497 : _559;
    assign _533 = _11498;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _559 <= _2195;
        else
            _559 <= _533;
    end
    assign _11574 = _559[6:4];
    assign _11577 = { _11574,
                      _1904,
                      _11576 };
    assign _11573 = _2266[2:0];
    always @* begin
        case (_11573)
        0:
            _11592 = _11577;
        1:
            _11592 = _3421;
        2:
            _11592 = _11579;
        3:
            _11592 = _11581;
        4:
            _11592 = _11583;
        5:
            _11592 = _11585;
        6:
            _11592 = _11587;
        default:
            _11592 = _11591;
        endcase
    end
    assign _11570 = 13'b0000000001010;
    assign _11569 = _2266[15:3];
    assign _11571 = _11569 == _11570;
    assign _11593 = _11571 ? _11592 : _2208;
    assign _11567 = 16'b0000000001001010;
    assign _11568 = _2266 == _11567;
    assign _11596 = _11568 ? _11595 : _11593;
    assign _11566 = _2266 == _6661;
    assign _11601 = _11566 ? _11600 : _11596;
    assign _11564 = _2266 == _6659;
    assign _11602 = _11564 ? _2457 : _11601;
    assign _11560 = _2266[15:2];
    assign _11562 = _11560 == _6641;
    assign _11607 = _11562 ? _11606 : _11602;
    assign _11558 = 14'b00000000010000;
    assign _11557 = _2266[15:2];
    assign _11559 = _11557 == _11558;
    assign _11613 = _11559 ? _11612 : _11607;
    assign _11517 = _2266[15:3];
    assign _11519 = { _11517,
                      _11689 };
    assign _11516 = _2266 + _11055;
    assign _11511 = _2266[2:0];
    assign _11513 = _11511 == _6593;
    assign _11510 = _2167 == _6597;
    assign _11514 = _11510 & _11513;
    assign _11520 = _11514 ? _11519 : _11516;
    assign _11506 = _2266[15:8];
    assign _11507 = { _11506,
                      _2183 };
    assign _11503 = _2266[7:0];
    assign _11504 = { _2183,
                      _11503 };
    assign _11502 = _2157 == _2199;
    assign _11505 = _11502 ? _11504 : _2266;
    assign _11500 = _2157 == _2200;
    assign _11508 = _11500 ? _11507 : _11505;
    assign _11521 = _2159 ? _11520 : _11508;
    assign _11522 = _2154 ? _11521 : _2266;
    assign _534 = _11522;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2266 <= _2063;
        else
            _2266 <= _534;
    end
    assign _5165 = _2266[15:6];
    assign _5167 = _5165 == _2834;
    assign _11702 = _5167 ? _11701 : _11613;
    assign _2167 = _2163[2:0];
    always @* begin
        case (_2167)
        0:
            _11726 = _11702;
        1:
            _11726 = _2208;
        2:
            _11726 = _11709;
        3:
            _11726 = _11719;
        4:
            _11726 = _2208;
        5:
            _11726 = _11722;
        6:
            _11726 = _2208;
        default:
            _11726 = _11725;
        endcase
    end
    assign _536 = mosi;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2179 <= _1904;
        else
            _2179 <= _536;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2182 <= _1904;
        else
            _2182 <= _2179;
    end
    assign _11523 = _2183[6:0];
    assign _11524 = _2148 ? _11523 : _2176;
    assign _537 = _11524;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2176 <= _2195;
        else
            _2176 <= _537;
    end
    assign _2183 = { _2176,
                     _2182 };
    assign _11530 = _2157 == _4134;
    assign _11531 = _11530 ? _2183 : _2163;
    assign _11532 = _2154 ? _11531 : _2163;
    assign _11534 = _11528 ? _2208 : _11532;
    assign _538 = _11534;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2163 <= _2208;
        else
            _2163 <= _538;
    end
    assign _2164 = _2163[7:7];
    assign _11539 = _2157 + _2199;
    assign _11536 = _2157 == _4152;
    assign _11537 = ~ _11536;
    assign _11540 = _11537 ? _11539 : _2157;
    assign _2153 = _2151 == _5187;
    assign _2154 = _2148 & _2153;
    assign _11541 = _2154 ? _11540 : _2157;
    assign _11543 = _11528 ? _4134 : _11541;
    assign _539 = _11543;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2157 <= _4134;
        else
            _2157 <= _539;
    end
    assign _2159 = _2157 == _4152;
    assign _11555 = _2159 & _2164;
    assign _11727 = _11555 ? _11726 : _2208;
    assign _11552 = _11551[6:0];
    assign _11554 = { _11552,
                      _1904 };
    assign _11545 = _2151 + _6445;
    assign _2147 = ~ _2146;
    assign _2143 = _2136 & _2142;
    assign _2148 = _2143 & _2147;
    assign _11546 = _2148 ? _11545 : _2151;
    assign _11548 = _11528 ? _11689 : _11546;
    assign _540 = _11548;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2151 <= _11689;
        else
            _2151 <= _540;
    end
    assign _6503 = _2151 == _11689;
    assign _11728 = _6503 ? _11727 : _11554;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2146 <= _1904;
        else
            _2146 <= _2142;
    end
    assign _542 = sck;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2139 <= _1904;
        else
            _2139 <= _542;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2142 <= _1904;
        else
            _2142 <= _2139;
    end
    assign _6496 = ~ _2142;
    assign _6497 = _2136 & _6496;
    assign _6498 = _6497 & _2146;
    assign _11729 = _6498 ? _11728 : _11551;
    assign _11527 = ~ _2135;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11526 <= vdd;
        else
            _11526 <= _2135;
    end
    assign _11528 = _11526 & _11527;
    assign _11733 = _11528 ? _11732 : _11729;
    assign _543 = _11733;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _11551 <= _2208;
        else
            _11551 <= _543;
    end
    assign _11734 = _11551[7:7];
    assign vdd = 1'b1;
    assign _545 = clear;
    assign _547 = clock;
    assign _549 = cs_n;
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2133 <= vdd;
        else
            _2133 <= _549;
    end
    always @(posedge _547 or posedge _545) begin
        if (_545)
            _2135 <= vdd;
        else
            _2135 <= _2133;
    end
    assign _2136 = ~ _2135;
    assign _11735 = _2136 & _11734;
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
    assign x_v7 = f_changed;
    assign x_v15 = f_rx_msb;
    assign x_v14 = f_rx_n;
    assign x_v55 = f_cmp_n;
    assign x_v54 = f_cmp_c;
    assign x_v53 = f_cmp_z;
    assign x_v12 = f_rx_sr;
    assign x_o49 = f_cmp_o3;
    assign x_v49 = f_cmp_r3;
    assign x_o50 = f_cmp_o2;
    assign x_v50 = f_cmp_r2;
    assign x_o51 = f_cmp_o1;
    assign x_v51 = f_cmp_r1;
    assign x_o52 = f_cmp_o0;
    assign x_v52 = f_cmp_r0;
    assign x_o10 = ck0_reg;
    assign x_v10 = f_clk0;
    assign x_v1 = f_beat;
    assign miso = _11735;
    assign irq = _3960;
    assign viol = _3931;
    assign entry = _3926;
    assign dbg = _3919;
    assign pins_out = _3601;
    assign pins_oe = _3599;
    assign ram_rec_addr = _3418;
    assign ram_rec_re = _3403;
    assign ram_rec_we = _3393;
    assign ram_rec_wdata = _3375;
    assign ram_rec_bm = _2552;
    assign ram_cov_addr = _2283;
    assign ram_cov_re = _2257;
    assign ram_cov_we = _2252;
    assign ram_cov_wdata = _2233;

endmodule
