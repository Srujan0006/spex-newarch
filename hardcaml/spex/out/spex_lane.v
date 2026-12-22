module spex_lane (
    cfg_cpha,
    cfg_ck_en,
    cfg_cpol,
    cfg_sync_mask,
    cfg_sync,
    cfg_readback,
    cfg_stuff_len,
    tx_head,
    tx_empty,
    cfg_lsb_first,
    cfg_crc_inv,
    cfg_init,
    cfg_crc_width,
    cfg_poly,
    cfg_frame_bits,
    cfg_len_max,
    cfg_skip,
    cfg_len_pos,
    cfg_crc_resid,
    cfg_len_en,
    cfg_stuff,
    samp,
    cfg_clk_pin,
    cfg_clk_edge,
    cfg_div_frac,
    pkt_ready,
    pkt_tx,
    hsync,
    cfg_div_int,
    cfg_code,
    clear,
    clock,
    sync1,
    cfg_data_pin,
    cfg_samp_lane,
    cfg_clk_pin_en,
    cfg_dir,
    crc_cmd,
    end_,
    go,
    reset,
    cfg_samp_dly,
    out,
    pop,
    push,
    push_data,
    done_,
    crc_ok,
    sync_hit,
    error,
    err_kind,
    active,
    under,
    lost,
    ck,
    strobe
);

    input cfg_cpha;
    input cfg_ck_en;
    input cfg_cpol;
    input [15:0] cfg_sync_mask;
    input [15:0] cfg_sync;
    input cfg_readback;
    input [2:0] cfg_stuff_len;
    input [7:0] tx_head;
    input tx_empty;
    input cfg_lsb_first;
    input cfg_crc_inv;
    input [31:0] cfg_init;
    input [5:0] cfg_crc_width;
    input [31:0] cfg_poly;
    input [15:0] cfg_frame_bits;
    input [3:0] cfg_len_max;
    input [5:0] cfg_skip;
    input [5:0] cfg_len_pos;
    input cfg_crc_resid;
    input cfg_len_en;
    input [1:0] cfg_stuff;
    input samp;
    input [2:0] cfg_clk_pin;
    input cfg_clk_edge;
    input [7:0] cfg_div_frac;
    input pkt_ready;
    input pkt_tx;
    input [7:0] hsync;
    input [15:0] cfg_div_int;
    input [1:0] cfg_code;
    input clear;
    input clock;
    input [7:0] sync1;
    input [2:0] cfg_data_pin;
    input cfg_samp_lane;
    input cfg_clk_pin_en;
    input cfg_dir;
    input crc_cmd;
    input end_;
    input go;
    input reset;
    input [2:0] cfg_samp_dly;
    output out;
    output pop;
    output push;
    output [7:0] push_data;
    output done_;
    output crc_ok;
    output sync_hit;
    output error;
    output [2:0] err_kind;
    output active;
    output under;
    output lost;
    output ck;
    output strobe;

    wire _389;
    wire _393;
    wire _3;
    wire _391;
    wire _329;
    wire _385;
    wire _387;
    wire _4;
    reg g_ck_slot;
    wire _136;
    wire _140;
    wire _320;
    wire _330;
    wire _392;
    wire _128;
    wire _6;
    wire _126;
    wire _127;
    wire _129;
    wire _355;
    wire _394;
    wire _346;
    wire _347;
    wire _348;
    wire _396;
    wire _7;
    reg _390;
    wire _9;
    wire _397;
    wire _435;
    wire [2:0] _428;
    wire _429;
    wire _430;
    wire _401;
    wire _398;
    wire _399;
    wire _400;
    wire _402;
    wire _431;
    wire _436;
    wire _442;
    wire _443;
    wire _444;
    wire [2:0] _479;
    wire [2:0] _480;
    wire [2:0] _449;
    wire [2:0] _448;
    wire [2:0] _450;
    wire [2:0] _451;
    wire [2:0] _481;
    wire [2:0] _483;
    wire [2:0] _485;
    wire [2:0] _14;
    reg [2:0] _447;
    wire _491;
    wire _492;
    wire _490;
    wire _493;
    wire _495;
    wire _497;
    wire _16;
    reg _488;
    wire [15:0] _509;
    wire [15:0] _507;
    wire [15:0] _508;
    wire _510;
    wire _501;
    wire _511;
    wire _513;
    wire _514;
    wire _515;
    wire _516;
    wire _518;
    wire _520;
    wire _18;
    reg _500;
    wire [15:0] _21;
    wire [15:0] _23;
    wire [15:0] _561;
    wire [15:0] _562;
    wire [15:0] _563;
    wire _565;
    wire _533;
    wire _534;
    wire _536;
    wire _537;
    wire _538;
    wire _539;
    wire _541;
    wire _24;
    reg g_crc_bad;
    wire _535;
    wire _555;
    wire [5:0] _553;
    wire _554;
    wire _556;
    wire _557;
    wire _558;
    wire _559;
    wire _560;
    wire _545;
    wire _543;
    wire _542;
    wire _544;
    wire _546;
    wire _25;
    reg g_resid_chk;
    wire _566;
    wire _568;
    wire _570;
    wire _26;
    reg _552;
    wire _582;
    wire [2:0] _426;
    wire _418;
    wire g_tx_bit;
    wire _419;
    wire _420;
    wire _421;
    wire [2:0] _427;
    wire _579;
    wire _580;
    wire _577;
    wire _581;
    wire _583;
    reg _586;
    wire [2:0] _432;
    wire _433;
    wire g_rx_push;
    reg g_push_r;
    wire _587;
    wire _589;
    wire _588;
    wire _590;
    wire _618;
    wire _619;
    wire _32;
    reg _593;
    wire _987;
    wire _985;
    wire _986;
    reg _988;
    wire _989;
    wire _990;
    wire _982;
    wire [1:0] _978;
    wire _979;
    wire _976;
    wire _977;
    wire _980;
    wire _981;
    wire _983;
    wire _991;
    wire _343;
    wire _344;
    wire _337;
    wire _338;
    wire _334;
    wire _34;
    wire _331;
    wire [1:0] _131;
    wire [1:0] _971;
    wire _967;
    wire _968;
    wire _969;
    wire [1:0] _972;
    wire _960;
    wire _961;
    wire _962;
    wire _963;
    wire [1:0] _965;
    wire [1:0] _953;
    wire [2:0] _946;
    wire [2:0] _943;
    wire _939;
    wire _937;
    wire _938;
    wire _940;
    wire [2:0] _944;
    wire _935;
    wire [2:0] _947;
    wire _948;
    wire [2:0] _929;
    wire _925;
    wire _923;
    wire _924;
    wire _926;
    wire [2:0] _930;
    wire _921;
    wire [2:0] _932;
    wire _933;
    wire _949;
    wire _950;
    wire _951;
    wire _917;
    wire [5:0] _914;
    wire _915;
    wire _918;
    wire [15:0] _909;
    wire [15:0] _910;
    wire _911;
    wire _908;
    wire _912;
    wire _906;
    wire _907;
    wire _913;
    wire _919;
    wire _952;
    wire [1:0] _954;
    wire [1:0] _956;
    wire [2:0] _36;
    wire [2:0] _820;
    wire [2:0] _821;
    wire [2:0] _816;
    wire _812;
    wire _810;
    wire _811;
    wire _813;
    wire [2:0] _817;
    wire _808;
    wire [2:0] _822;
    wire [2:0] _823;
    wire [2:0] _802;
    wire [2:0] _803;
    wire [2:0] _798;
    wire _614;
    wire _613;
    wire _612;
    wire _611;
    wire _610;
    wire _609;
    wire _608;
    wire _604;
    wire _603;
    wire _602;
    wire _601;
    wire _600;
    wire _599;
    wire _598;
    wire [7:0] _594;
    wire [7:0] _38;
    wire _40;
    wire [7:0] _595;
    wire [7:0] _572;
    wire [6:0] _626;
    wire [7:0] _627;
    wire [6:0] _624;
    wire [7:0] _625;
    wire [7:0] _628;
    wire [7:0] _629;
    wire [7:0] _630;
    wire [7:0] _631;
    wire [7:0] _632;
    wire [7:0] _620;
    wire [7:0] _621;
    wire [7:0] _622;
    wire [7:0] _623;
    wire [7:0] _633;
    wire [7:0] _41;
    reg [7:0] g_byte;
    wire _440;
    wire _437;
    wire _438;
    wire _441;
    wire [7:0] _596;
    wire _597;
    wire [7:0] _605;
    wire _43;
    wire [7:0] _606;
    wire _607;
    wire [2:0] _641;
    wire [5:0] _412;
    wire _413;
    wire _414;
    wire [9:0] _409;
    wire [9:0] _408;
    wire _410;
    wire _411;
    wire _415;
    wire _416;
    wire [2:0] _642;
    wire [2:0] _643;
    wire [2:0] _644;
    wire [2:0] _645;
    wire [2:0] _635;
    wire [2:0] _636;
    wire [2:0] _637;
    wire [2:0] _638;
    wire [2:0] _639;
    wire [2:0] _646;
    wire [2:0] _648;
    wire [2:0] _44;
    reg [2:0] g_bitpos;
    reg _615;
    wire _46;
    wire [31:0] _529;
    wire [31:0] _48;
    wire [30:0] _699;
    wire [31:0] _701;
    wire _692;
    wire _693;
    wire [31:0] _695;
    wire [30:0] _689;
    wire [31:0] _691;
    wire [31:0] _696;
    wire [5:0] _685;
    wire _686;
    wire _687;
    wire [9:0] _680;
    wire _682;
    wire _683;
    wire _679;
    wire _684;
    wire _688;
    wire [31:0] _697;
    wire [31:0] _698;
    wire [5:0] _50;
    wire [5:0] _656;
    wire [5:0] _657;
    wire [5:0] _658;
    wire [5:0] _659;
    wire [5:0] _650;
    wire [5:0] _651;
    wire [5:0] _652;
    wire [5:0] _653;
    wire [5:0] _654;
    wire [5:0] _660;
    wire [5:0] _661;
    wire [5:0] _663;
    wire [5:0] _51;
    reg [5:0] g_left;
    wire _382;
    wire _383;
    wire _525;
    wire _524;
    wire _526;
    wire _527;
    wire [31:0] _702;
    wire [31:0] _703;
    wire [31:0] _704;
    wire [31:0] _53;
    wire _670;
    wire _671;
    wire [31:0] _673;
    wire [30:0] _667;
    wire [31:0] _669;
    wire [31:0] _674;
    wire [30:0] _664;
    wire [31:0] _666;
    wire [31:0] _675;
    wire [31:0] _676;
    wire [31:0] _677;
    wire [31:0] _678;
    wire [31:0] _705;
    wire [31:0] _706;
    wire [31:0] _708;
    wire [31:0] _54;
    reg [31:0] g_crc;
    wire _531;
    wire _532;
    wire [7:0] _724;
    wire [7:0] _725;
    wire [7:0] _55;
    reg [7:0] g_lim;
    wire [15:0] _374;
    wire [15:0] _57;
    wire [14:0] _505;
    wire [15:0] _506;
    wire [15:0] _726;
    wire [15:0] _727;
    wire [15:0] _728;
    wire [15:0] _730;
    wire [15:0] _58;
    reg [15:0] g_sr;
    wire [3:0] _716;
    wire [3:0] _60;
    wire _717;
    wire [3:0] _718;
    wire [7:0] _720;
    wire [5:0] _62;
    wire [7:0] _714;
    wire [7:0] _721;
    wire [15:0] _722;
    wire _723;
    wire _751;
    wire [5:0] _64;
    wire [5:0] _737;
    wire _738;
    wire [9:0] _733;
    wire _735;
    wire _66;
    wire _731;
    wire _68;
    wire _732;
    wire _736;
    wire _739;
    wire _741;
    wire _742;
    wire _743;
    wire _744;
    wire _745;
    wire _747;
    wire _749;
    wire _69;
    reg g_len_cap;
    wire _752;
    wire _754;
    wire _70;
    reg g_len_known;
    wire [15:0] _375;
    wire [15:0] _782;
    wire _406;
    wire _407;
    wire [15:0] _783;
    wire _405;
    wire [15:0] _784;
    wire _757;
    wire _755;
    wire _756;
    wire _758;
    wire _760;
    wire _71;
    reg g_last;
    wire _474;
    wire _471;
    wire _475;
    wire _762;
    wire _763;
    wire _764;
    wire _766;
    wire _72;
    reg g_prev;
    wire _468;
    wire _767;
    wire _768;
    wire _73;
    reg _464;
    wire _460;
    wire _770;
    wire _772;
    wire _774;
    wire _74;
    reg _458;
    wire _454;
    wire _455;
    wire _459;
    wire _461;
    wire _465;
    wire _453;
    wire _469;
    wire _476;
    wire _477;
    wire _478;
    wire [15:0] _785;
    wire [15:0] _776;
    wire [15:0] _777;
    wire [15:0] _778;
    wire [15:0] _779;
    wire [15:0] _780;
    wire [15:0] _786;
    wire [15:0] _788;
    wire [15:0] _75;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _616;
    wire _617;
    wire _794;
    wire _792;
    wire _793;
    wire _795;
    wire [2:0] _799;
    wire _790;
    wire [2:0] _804;
    wire [2:0] _805;
    wire [2:0] _806;
    wire [2:0] _824;
    wire [2:0] _826;
    wire [2:0] _76;
    reg [2:0] g_run;
    wire _362;
    wire [1:0] _78;
    wire _357;
    wire _358;
    wire _363;
    wire _377;
    wire _384;
    wire [1:0] _902;
    wire _896;
    wire [1:0] _898;
    wire [1:0] _900;
    wire _325;
    wire _322;
    wire _321;
    wire _323;
    wire _326;
    wire _327;
    wire _328;
    wire _352;
    wire _351;
    wire _353;
    wire _354;
    wire [1:0] _903;
    wire [1:0] _905;
    wire _80;
    wire _315;
    wire _316;
    reg _312;
    wire _313;
    wire _305;
    wire _304;
    wire _303;
    wire _302;
    wire _301;
    wire _300;
    wire _299;
    wire _298;
    wire [2:0] _82;
    reg _306;
    reg _309;
    wire _314;
    wire _84;
    wire _317;
    wire _318;
    wire _296;
    wire _293;
    wire [13:0] _284;
    wire [15:0] _285;
    wire [14:0] _281;
    wire [15:0] _282;
    wire [15:0] _286;
    wire [14:0] _278;
    wire [15:0] _279;
    wire _276;
    wire [15:0] _287;
    reg [15:0] _290;
    wire _291;
    wire _275;
    wire _292;
    wire _267;
    wire [17:0] _244;
    wire [18:0] _240;
    wire [18:0] _238;
    reg [18:0] _241;
    wire _242;
    wire _243;
    wire [18:0] _245;
    wire [17:0] _236;
    wire _234;
    wire _235;
    wire [18:0] _237;
    wire _246;
    wire [17:0] _231;
    wire _226;
    wire _225;
    wire _227;
    wire [16:0] _221;
    wire _214;
    wire [1:0] _215;
    wire [3:0] _216;
    wire [7:0] _217;
    wire [15:0] _218;
    wire [16:0] _219;
    wire [16:0] _212;
    wire [16:0] _220;
    wire _204;
    wire _892;
    wire _889;
    wire _890;
    wire _891;
    wire _270;
    wire _271;
    wire [15:0] _211;
    wire [15:0] _875;
    wire [15:0] _876;
    wire [15:0] _877;
    wire [15:0] _879;
    wire [15:0] _881;
    wire [16:0] _857;
    wire _858;
    wire [16:0] _850;
    reg [16:0] _853;
    wire [16:0] _845;
    wire [16:0] _844;
    wire [16:0] _846;
    reg [16:0] _849;
    wire [7:0] _86;
    wire [8:0] _862;
    wire [7:0] _864;
    wire [7:0] _865;
    wire [7:0] _866;
    wire [7:0] _868;
    wire [7:0] _87;
    reg [7:0] _835;
    wire [8:0] _861;
    wire [8:0] _863;
    wire _869;
    wire _870;
    wire _871;
    wire _873;
    wire _88;
    reg g_extra;
    wire [16:0] _854;
    wire [16:0] _840;
    wire _855;
    wire _273;
    wire _274;
    wire _838;
    wire _837;
    wire _839;
    wire _856;
    wire _859;
    wire _836;
    wire _860;
    wire [15:0] _883;
    wire _831;
    wire _90;
    wire _92;
    wire _349;
    wire _350;
    wire _828;
    wire _827;
    wire _829;
    wire _830;
    wire _832;
    wire [15:0] _884;
    wire [15:0] _886;
    wire [15:0] _93;
    reg [15:0] g_ph;
    wire _269;
    wire _198;
    wire _197;
    wire _196;
    wire _195;
    wire _194;
    wire _193;
    wire _192;
    wire [7:0] _95;
    wire _191;
    reg _199;
    reg _202;
    wire _203;
    wire _223;
    wire _224;
    wire _272;
    wire [17:0] _263;
    wire _261;
    wire _262;
    wire [18:0] _264;
    wire [17:0] _259;
    wire [14:0] _250;
    wire [15:0] _251;
    reg [15:0] _254;
    wire gnd;
    wire [18:0] _256;
    wire _257;
    wire _258;
    wire [18:0] _260;
    wire _265;
    wire _887;
    wire _888;
    wire _893;
    wire _895;
    wire _96;
    reg g_hoff;
    wire _205;
    wire [16:0] _222;
    wire [18:0] _228;
    wire _229;
    wire _230;
    wire [18:0] _232;
    wire [17:0] _186;
    wire [18:0] _179;
    wire [15:0] _98;
    wire [14:0] _175;
    wire [18:0] _177;
    wire [18:0] _180;
    reg [18:0] _183;
    wire _184;
    wire _185;
    wire [18:0] _187;
    wire _233;
    wire _247;
    wire _171;
    wire _172;
    wire _169;
    wire _173;
    wire _248;
    wire _266;
    wire _268;
    wire _294;
    wire [1:0] _100;
    wire _165;
    wire _166;
    wire _163;
    wire _167;
    wire _160;
    reg _157;
    wire vdd;
    wire _102;
    wire _104;
    wire _150;
    wire _149;
    wire _148;
    wire _147;
    wire _146;
    wire _145;
    wire _144;
    wire [7:0] _106;
    wire _143;
    wire [2:0] _108;
    reg _151;
    reg _154;
    wire _158;
    wire _159;
    wire _161;
    wire _168;
    wire _297;
    wire _110;
    wire _141;
    wire _112;
    wire _142;
    wire _319;
    wire _114;
    wire _403;
    wire _404;
    wire [1:0] _957;
    wire [1:0] _959;
    wire _116;
    wire [1:0] _966;
    wire [1:0] _973;
    wire [1:0] _975;
    wire [1:0] _117;
    reg [1:0] g_mode;
    wire _135;
    wire _332;
    wire _333;
    wire _335;
    wire _339;
    wire _340;
    wire _345;
    wire _993;
    wire _119;
    wire _995;
    wire _121;
    wire _997;
    wire _123;
    wire _999;
    wire _124;
    reg _342;
    assign _389 = 1'b0;
    assign _393 = _384 & _3;
    assign _3 = cfg_cpha;
    assign _391 = ~ _3;
    assign _329 = ~ _328;
    assign _385 = _355 ? _384 : g_ck_slot;
    assign _387 = _348 ? _389 : _385;
    assign _4 = _387;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_ck_slot <= _389;
        else
            g_ck_slot <= _4;
    end
    assign _136 = _129 & _135;
    assign _140 = _136 & g_ck_slot;
    assign _320 = _140 & _319;
    assign _330 = _320 & _329;
    assign _392 = _330 ? _391 : _390;
    assign _128 = ~ _112;
    assign _6 = cfg_ck_en;
    assign _126 = ~ _114;
    assign _127 = _126 & _6;
    assign _129 = _127 & _128;
    assign _355 = _354 & _129;
    assign _394 = _355 ? _393 : _392;
    assign _346 = _345 | _119;
    assign _347 = _346 | _121;
    assign _348 = _347 | _123;
    assign _396 = _348 ? _389 : _394;
    assign _7 = _396;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _390 <= _389;
        else
            _390 <= _7;
    end
    assign _9 = cfg_cpol;
    assign _397 = _9 ^ _390;
    assign _435 = ~ g_rx_push;
    assign _428 = 3'b000;
    assign _429 = _427 == _428;
    assign _430 = ~ _429;
    assign _401 = _135 | _171;
    assign _398 = ~ _119;
    assign _399 = _123 & _398;
    assign _400 = _399 & _114;
    assign _402 = _400 & _401;
    assign _431 = _402 & _430;
    assign _436 = _431 & _435;
    assign _442 = _354 & _441;
    assign _443 = _442 & _40;
    assign _444 = _163 | _135;
    assign _479 = 3'b001;
    assign _480 = _478 ? _479 : _451;
    assign _449 = 3'b100;
    assign _448 = 3'b010;
    assign _450 = _342 ? _449 : _448;
    assign _451 = _345 ? _450 : _447;
    assign _481 = _404 ? _480 : _451;
    assign _483 = _121 ? _428 : _481;
    assign _485 = _123 ? _428 : _483;
    assign _14 = _485;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _447 <= _428;
        else
            _447 <= _14;
    end
    assign _491 = 1'b1;
    assign _492 = _478 ? _491 : _490;
    assign _490 = _345 ? _491 : _488;
    assign _493 = _404 ? _492 : _490;
    assign _495 = _121 ? _389 : _493;
    assign _497 = _123 ? _389 : _495;
    assign _16 = _497;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _488 <= _389;
        else
            _488 <= _16;
    end
    assign _509 = 16'b0000000000000000;
    assign _507 = _506 ^ _23;
    assign _508 = _507 & _21;
    assign _510 = _508 == _509;
    assign _501 = ~ _66;
    assign _511 = _501 & _510;
    assign _513 = _511 ? _491 : _500;
    assign _514 = _405 ? _513 : _500;
    assign _515 = _478 ? _500 : _514;
    assign _516 = _404 ? _515 : _500;
    assign _518 = _121 ? _389 : _516;
    assign _520 = _123 ? _389 : _518;
    assign _18 = _520;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _500 <= _389;
        else
            _500 <= _18;
    end
    assign _21 = cfg_sync_mask;
    assign _23 = cfg_sync;
    assign _561 = g_crc[31:16];
    assign _562 = _561 ^ _23;
    assign _563 = _562 & _21;
    assign _565 = _563 == _509;
    assign _533 = _469 == _532;
    assign _534 = ~ _533;
    assign _536 = _527 ? _535 : g_crc_bad;
    assign _537 = _405 ? _536 : g_crc_bad;
    assign _538 = _478 ? g_crc_bad : _537;
    assign _539 = _404 ? _538 : g_crc_bad;
    assign _541 = _121 ? _389 : _539;
    assign _24 = _541;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_crc_bad <= _389;
        else
            g_crc_bad <= _24;
    end
    assign _535 = g_crc_bad | _534;
    assign _555 = ~ _535;
    assign _553 = 6'b000001;
    assign _554 = g_left == _553;
    assign _556 = _554 ? _555 : _552;
    assign _557 = _527 ? _556 : _552;
    assign _558 = _405 ? _557 : _552;
    assign _559 = _478 ? _552 : _558;
    assign _560 = _404 ? _559 : _552;
    assign _545 = ~ _123;
    assign _543 = ~ _121;
    assign _542 = g_rx_push & _66;
    assign _544 = _542 & _543;
    assign _546 = _544 & _545;
    assign _25 = _546;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_resid_chk <= _389;
        else
            g_resid_chk <= _25;
    end
    assign _566 = g_resid_chk ? _565 : _560;
    assign _568 = _121 ? _389 : _566;
    assign _570 = _123 ? _389 : _568;
    assign _26 = _570;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _552 <= _389;
        else
            _552 <= _26;
    end
    assign _582 = ~ g_rx_push;
    assign _426 = g_bitpos + _479;
    assign _418 = ~ _363;
    assign g_tx_bit = _354 & _384;
    assign _419 = g_tx_bit & _418;
    assign _420 = _419 & g_data_left;
    assign _421 = _416 | _420;
    assign _427 = _421 ? _426 : g_bitpos;
    assign _579 = _427 == _428;
    assign _580 = ~ _579;
    assign _577 = _119 & _114;
    assign _581 = _577 & _580;
    assign _583 = _581 & _582;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _586 <= _389;
        else
            _586 <= _583;
    end
    assign _432 = 3'b111;
    assign _433 = g_bitpos == _432;
    assign g_rx_push = _416 & _433;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_push_r <= _389;
        else
            g_push_r <= g_rx_push;
    end
    assign _587 = g_push_r | _586;
    assign _589 = ~ _40;
    assign _588 = _354 & _441;
    assign _590 = _588 & _589;
    assign _618 = _384 ? _617 : _593;
    assign _619 = _354 ? _618 : _593;
    assign _32 = _619;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _593 <= _389;
        else
            _593 <= _32;
    end
    assign _987 = ~ _617;
    assign _985 = ~ _342;
    assign _986 = _617 ? _342 : _985;
    always @* begin
        case (_100)
        0:
            _988 = _617;
        1:
            _988 = _986;
        2:
            _988 = _987;
        default:
            _988 = _617;
        endcase
    end
    assign _989 = _384 ? _988 : _491;
    assign _990 = _354 ? _989 : _342;
    assign _982 = ~ _328;
    assign _978 = 2'b10;
    assign _979 = _100 == _978;
    assign _976 = ~ _114;
    assign _977 = _135 & _976;
    assign _980 = _977 & _979;
    assign _981 = _980 & _319;
    assign _983 = _981 & _982;
    assign _991 = _983 ? _593 : _990;
    assign _343 = _154 == _342;
    assign _344 = ~ _343;
    assign _337 = _100 == _978;
    assign _338 = ~ _337;
    assign _334 = ~ _112;
    assign _34 = cfg_readback;
    assign _331 = ~ _114;
    assign _131 = 2'b00;
    assign _971 = 2'b01;
    assign _967 = ~ _142;
    assign _968 = _114 & _967;
    assign _969 = _968 | _92;
    assign _972 = _969 ? _971 : _978;
    assign _960 = ~ _384;
    assign _961 = _354 & _960;
    assign _962 = _171 | _961;
    assign _963 = _962 | _952;
    assign _965 = _963 ? _978 : _959;
    assign _953 = 2'b11;
    assign _946 = g_run + _479;
    assign _943 = g_run + _479;
    assign _939 = vdd == g_last;
    assign _937 = g_run == _428;
    assign _938 = ~ _937;
    assign _940 = _938 & _939;
    assign _944 = _940 ? _943 : _479;
    assign _935 = _78 == _978;
    assign _947 = _935 ? _946 : _944;
    assign _948 = _947 == _36;
    assign _929 = g_run + _479;
    assign _925 = gnd == g_last;
    assign _923 = g_run == _428;
    assign _924 = ~ _923;
    assign _926 = _924 & _925;
    assign _930 = _926 ? _929 : _479;
    assign _921 = _78 == _978;
    assign _932 = _921 ? _428 : _930;
    assign _933 = _932 == _36;
    assign _949 = _469 ? _948 : _933;
    assign _950 = _358 & _949;
    assign _951 = ~ _950;
    assign _917 = g_left == _553;
    assign _914 = 6'b000000;
    assign _915 = g_left == _914;
    assign _918 = _527 ? _917 : _915;
    assign _909 = 16'b0000000000000001;
    assign _910 = g_cnt + _909;
    assign _911 = _910 == _375;
    assign _908 = g_cnt == _375;
    assign _912 = _407 ? _911 : _908;
    assign _906 = ~ _478;
    assign _907 = _404 & _906;
    assign _913 = _907 & _912;
    assign _919 = _913 & _918;
    assign _952 = _919 & _951;
    assign _954 = _952 ? _953 : _905;
    assign _956 = _478 ? _131 : _954;
    assign _36 = cfg_stuff_len;
    assign _820 = g_run + _479;
    assign _821 = _469 ? _820 : _428;
    assign _816 = g_run + _479;
    assign _812 = _469 == g_last;
    assign _810 = g_run == _428;
    assign _811 = ~ _810;
    assign _813 = _811 & _812;
    assign _817 = _813 ? _816 : _479;
    assign _808 = _78 == _978;
    assign _822 = _808 ? _821 : _817;
    assign _823 = _478 ? _806 : _822;
    assign _802 = g_run + _479;
    assign _803 = _617 ? _802 : _428;
    assign _798 = g_run + _479;
    assign _614 = _606[7:7];
    assign _613 = _606[6:6];
    assign _612 = _606[5:5];
    assign _611 = _606[4:4];
    assign _610 = _606[3:3];
    assign _609 = _606[2:2];
    assign _608 = _606[1:1];
    assign _604 = _596[7:7];
    assign _603 = _596[6:6];
    assign _602 = _596[5:5];
    assign _601 = _596[4:4];
    assign _600 = _596[3:3];
    assign _599 = _596[2:2];
    assign _598 = _596[1:1];
    assign _594 = 8'b11111111;
    assign _38 = tx_head;
    assign _40 = tx_empty;
    assign _595 = _40 ? _594 : _38;
    assign _572 = 8'b00000000;
    assign _626 = g_byte[7:1];
    assign _627 = { _469,
                    _626 };
    assign _624 = g_byte[6:0];
    assign _625 = { _624,
                    _469 };
    assign _628 = _43 ? _627 : _625;
    assign _629 = _416 ? _628 : _623;
    assign _630 = _407 ? _629 : _623;
    assign _631 = _405 ? _630 : _623;
    assign _632 = _478 ? _623 : _631;
    assign _620 = g_data_left ? _596 : g_byte;
    assign _621 = _363 ? g_byte : _620;
    assign _622 = _384 ? _621 : g_byte;
    assign _623 = _354 ? _622 : g_byte;
    assign _633 = _404 ? _632 : _623;
    assign _41 = _633;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_byte <= _572;
        else
            g_byte <= _41;
    end
    assign _440 = g_bitpos == _428;
    assign _437 = ~ _363;
    assign _438 = _437 & g_data_left;
    assign _441 = _438 & _440;
    assign _596 = _441 ? _595 : g_byte;
    assign _597 = _596[0:0];
    assign _605 = { _597,
                    _598,
                    _599,
                    _600,
                    _601,
                    _602,
                    _603,
                    _604 };
    assign _43 = cfg_lsb_first;
    assign _606 = _43 ? _596 : _605;
    assign _607 = _606[0:0];
    assign _641 = g_bitpos + _479;
    assign _412 = g_cnt[5:0];
    assign _413 = _412 < _62;
    assign _414 = ~ _413;
    assign _409 = 10'b0000000000;
    assign _408 = g_cnt[15:6];
    assign _410 = _408 == _409;
    assign _411 = ~ _410;
    assign _415 = _411 | _414;
    assign _416 = _407 & _415;
    assign _642 = _416 ? _641 : _639;
    assign _643 = _407 ? _642 : _639;
    assign _644 = _405 ? _643 : _639;
    assign _645 = _478 ? _639 : _644;
    assign _635 = g_bitpos + _479;
    assign _636 = g_data_left ? _635 : g_bitpos;
    assign _637 = _363 ? g_bitpos : _636;
    assign _638 = _384 ? _637 : g_bitpos;
    assign _639 = _354 ? _638 : g_bitpos;
    assign _646 = _404 ? _645 : _639;
    assign _648 = _121 ? _428 : _646;
    assign _44 = _648;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_bitpos <= _428;
        else
            g_bitpos <= _44;
    end
    always @* begin
        case (g_bitpos)
        0:
            _615 = _607;
        1:
            _615 = _608;
        2:
            _615 = _609;
        3:
            _615 = _610;
        4:
            _615 = _611;
        5:
            _615 = _612;
        6:
            _615 = _613;
        default:
            _615 = _614;
        endcase
    end
    assign _46 = cfg_crc_inv;
    assign _529 = 32'b00000000000000000000000000000000;
    assign _48 = cfg_init;
    assign _699 = g_crc[30:0];
    assign _701 = { _699,
                    _389 };
    assign _692 = g_crc[31:31];
    assign _693 = _469 ^ _692;
    assign _695 = _693 ? _53 : _529;
    assign _689 = g_crc[30:0];
    assign _691 = { _689,
                    _389 };
    assign _696 = _691 ^ _695;
    assign _685 = g_cnt[5:0];
    assign _686 = _685 < _64;
    assign _687 = ~ _686;
    assign _680 = g_cnt[15:6];
    assign _682 = _680 == _409;
    assign _683 = ~ _682;
    assign _679 = ~ _66;
    assign _684 = _679 | _683;
    assign _688 = _684 | _687;
    assign _697 = _688 ? _696 : _678;
    assign _698 = _407 ? _697 : _678;
    assign _50 = cfg_crc_width;
    assign _656 = g_left - _553;
    assign _657 = _527 ? _656 : _654;
    assign _658 = _405 ? _657 : _654;
    assign _659 = _478 ? _654 : _658;
    assign _650 = g_left - _553;
    assign _651 = g_data_left ? g_left : _650;
    assign _652 = _363 ? g_left : _651;
    assign _653 = _384 ? _652 : g_left;
    assign _654 = _354 ? _653 : g_left;
    assign _660 = _404 ? _659 : _654;
    assign _661 = _116 ? _50 : _660;
    assign _663 = _121 ? _914 : _661;
    assign _51 = _663;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_left <= _914;
        else
            g_left <= _51;
    end
    assign _382 = g_left == _914;
    assign _383 = ~ _382;
    assign _525 = ~ g_data_left;
    assign _524 = _404 & _405;
    assign _526 = _524 & _525;
    assign _527 = _526 & _383;
    assign _702 = _527 ? _701 : _698;
    assign _703 = _405 ? _702 : _678;
    assign _704 = _478 ? _678 : _703;
    assign _53 = cfg_poly;
    assign _670 = g_crc[31:31];
    assign _671 = _617 ^ _670;
    assign _673 = _671 ? _53 : _529;
    assign _667 = g_crc[30:0];
    assign _669 = { _667,
                    _389 };
    assign _674 = _669 ^ _673;
    assign _664 = g_crc[30:0];
    assign _666 = { _664,
                    _389 };
    assign _675 = g_data_left ? _674 : _666;
    assign _676 = _363 ? g_crc : _675;
    assign _677 = _384 ? _676 : g_crc;
    assign _678 = _354 ? _677 : g_crc;
    assign _705 = _404 ? _704 : _678;
    assign _706 = _121 ? _48 : _705;
    assign _708 = _123 ? _529 : _706;
    assign _54 = _708;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_crc <= _529;
        else
            g_crc <= _54;
    end
    assign _531 = g_crc[31:31];
    assign _532 = _531 ^ _46;
    assign _724 = _723 ? _721 : g_lim;
    assign _725 = g_len_cap ? _724 : g_lim;
    assign _55 = _725;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_lim <= _572;
        else
            g_lim <= _55;
    end
    assign _374 = { _572,
                    g_lim };
    assign _57 = cfg_frame_bits;
    assign _505 = g_sr[14:0];
    assign _506 = { _505,
                    _469 };
    assign _726 = _405 ? _506 : g_sr;
    assign _727 = _478 ? g_sr : _726;
    assign _728 = _404 ? _727 : g_sr;
    assign _730 = _121 ? _509 : _728;
    assign _58 = _730;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_sr <= _509;
        else
            g_sr <= _58;
    end
    assign _716 = g_sr[3:0];
    assign _60 = cfg_len_max;
    assign _717 = _60 < _716;
    assign _718 = _717 ? _60 : _716;
    assign _720 = { _389,
                    _718,
                    _428 };
    assign _62 = cfg_skip;
    assign _714 = { _131,
                    _62 };
    assign _721 = _714 + _720;
    assign _722 = { _572,
                    _721 };
    assign _723 = _722 < _57;
    assign _751 = _723 ? _491 : g_len_known;
    assign _64 = cfg_len_pos;
    assign _737 = g_cnt[5:0];
    assign _738 = _737 == _64;
    assign _733 = g_cnt[15:6];
    assign _735 = _733 == _409;
    assign _66 = cfg_crc_resid;
    assign _731 = ~ _66;
    assign _68 = cfg_len_en;
    assign _732 = _68 & _731;
    assign _736 = _732 & _735;
    assign _739 = _736 & _738;
    assign _741 = _739 ? _491 : g_len_cap;
    assign _742 = _407 ? _741 : g_len_cap;
    assign _743 = _405 ? _742 : g_len_cap;
    assign _744 = _478 ? g_len_cap : _743;
    assign _745 = _404 ? _744 : g_len_cap;
    assign _747 = g_len_cap ? _389 : _745;
    assign _749 = _121 ? _389 : _747;
    assign _69 = _749;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_len_cap <= _389;
        else
            g_len_cap <= _69;
    end
    assign _752 = g_len_cap ? _751 : g_len_known;
    assign _754 = _121 ? _389 : _752;
    assign _70 = _754;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_len_known <= _389;
        else
            g_len_known <= _70;
    end
    assign _375 = g_len_known ? _374 : _57;
    assign _782 = g_cnt + _909;
    assign _406 = _404 & _405;
    assign _407 = _406 & g_data_left;
    assign _783 = _407 ? _782 : _780;
    assign _405 = ~ _363;
    assign _784 = _405 ? _783 : _780;
    assign _757 = _478 ? _756 : _469;
    assign _755 = _384 ? _617 : g_last;
    assign _756 = _354 ? _755 : g_last;
    assign _758 = _404 ? _757 : _756;
    assign _760 = _121 ? _491 : _758;
    assign _71 = _760;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_last <= vdd;
        else
            g_last <= _71;
    end
    assign _474 = ~ g_last;
    assign _471 = _78 == _971;
    assign _475 = _471 ? _474 : gnd;
    assign _762 = _100 == _971;
    assign _763 = _762 ? _154 : g_prev;
    assign _764 = _404 ? _763 : g_prev;
    assign _766 = _121 ? _491 : _764;
    assign _72 = _766;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_prev <= vdd;
        else
            g_prev <= _72;
    end
    assign _468 = _154 == g_prev;
    assign _767 = _248 ? _154 : _464;
    assign _768 = _404 ? _464 : _767;
    assign _73 = _768;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _464 <= _389;
        else
            _464 <= _73;
    end
    assign _460 = ~ _248;
    assign _770 = _248 ? _491 : _458;
    assign _772 = _404 ? _389 : _770;
    assign _774 = _121 ? _389 : _772;
    assign _74 = _774;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _458 <= _389;
        else
            _458 <= _74;
    end
    assign _454 = ~ _142;
    assign _455 = _165 & _454;
    assign _459 = _455 & _458;
    assign _461 = _459 & _460;
    assign _465 = _461 ? _464 : _154;
    assign _453 = _100 == _971;
    assign _469 = _453 ? _468 : _465;
    assign _476 = _469 == _475;
    assign _477 = ~ _476;
    assign _478 = _363 & _477;
    assign _785 = _478 ? _780 : _784;
    assign _776 = g_cnt + _909;
    assign _777 = g_data_left ? _776 : g_cnt;
    assign _778 = _363 ? g_cnt : _777;
    assign _779 = _384 ? _778 : g_cnt;
    assign _780 = _354 ? _779 : g_cnt;
    assign _786 = _404 ? _785 : _780;
    assign _788 = _121 ? _509 : _786;
    assign _75 = _788;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_cnt <= _509;
        else
            g_cnt <= _75;
    end
    assign g_data_left = g_cnt < _375;
    assign _616 = g_data_left ? _615 : _532;
    assign _617 = _363 ? _475 : _616;
    assign _794 = _617 == g_last;
    assign _792 = g_run == _428;
    assign _793 = ~ _792;
    assign _795 = _793 & _794;
    assign _799 = _795 ? _798 : _479;
    assign _790 = _78 == _978;
    assign _804 = _790 ? _803 : _799;
    assign _805 = _384 ? _804 : g_run;
    assign _806 = _354 ? _805 : g_run;
    assign _824 = _404 ? _823 : _806;
    assign _826 = _121 ? _428 : _824;
    assign _76 = _826;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_run <= _428;
        else
            g_run <= _76;
    end
    assign _362 = g_run == _36;
    assign _78 = cfg_stuff;
    assign _357 = _78 == _131;
    assign _358 = ~ _357;
    assign _363 = _358 & _362;
    assign _377 = _363 | g_data_left;
    assign _384 = _377 | _383;
    assign _902 = _384 ? _900 : _953;
    assign _896 = _163 & _161;
    assign _898 = _896 ? _978 : g_mode;
    assign _900 = _350 ? _978 : _898;
    assign _325 = g_ph == _509;
    assign _322 = ~ _274;
    assign _321 = ~ _268;
    assign _323 = _321 & _322;
    assign _326 = _323 & _325;
    assign _327 = _168 ? vdd : _326;
    assign _328 = _142 ? _318 : _327;
    assign _352 = ~ _114;
    assign _351 = _135 | _350;
    assign _353 = _351 & _352;
    assign _354 = _353 & _328;
    assign _903 = _354 ? _902 : _900;
    assign _905 = _345 ? _131 : _903;
    assign _80 = samp;
    assign _315 = ~ _309;
    assign _316 = _312 & _315;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _312 <= _389;
        else
            _312 <= _309;
    end
    assign _313 = ~ _312;
    assign _305 = _106[7:7];
    assign _304 = _106[6:6];
    assign _303 = _106[5:5];
    assign _302 = _106[4:4];
    assign _301 = _106[3:3];
    assign _300 = _106[2:2];
    assign _299 = _106[1:1];
    assign _298 = _106[0:0];
    assign _82 = cfg_clk_pin;
    always @* begin
        case (_82)
        0:
            _306 = _298;
        1:
            _306 = _299;
        2:
            _306 = _300;
        3:
            _306 = _301;
        4:
            _306 = _302;
        5:
            _306 = _303;
        6:
            _306 = _304;
        default:
            _306 = _305;
        endcase
    end
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _309 <= _389;
        else
            _309 <= _306;
    end
    assign _314 = _309 & _313;
    assign _84 = cfg_clk_edge;
    assign _317 = _84 ? _316 : _314;
    assign _318 = _141 ? _80 : _317;
    assign _296 = _290 == _509;
    assign _293 = _211 == _290;
    assign _284 = _98[15:2];
    assign _285 = { _131,
                    _284 };
    assign _281 = _98[15:1];
    assign _282 = { _389,
                    _281 };
    assign _286 = _282 + _285;
    assign _278 = _98[15:1];
    assign _279 = { _389,
                    _278 };
    assign _276 = _114 & _165;
    assign _287 = _276 ? _286 : _279;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _290 <= _509;
        else
            _290 <= _287;
    end
    assign _291 = g_ph == _290;
    assign _275 = ~ _274;
    assign _292 = _275 & _291;
    assign _267 = ~ g_hoff;
    assign _244 = _241[17:0];
    assign _240 = 19'b0000000000000000000;
    assign _238 = _177 + _179;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _241 <= _240;
        else
            _241 <= _238;
    end
    assign _242 = _241[18:18];
    assign _243 = ~ _242;
    assign _245 = { _243,
                    _244 };
    assign _236 = _228[17:0];
    assign _234 = _228[18:18];
    assign _235 = ~ _234;
    assign _237 = { _235,
                    _236 };
    assign _246 = _237 < _245;
    assign _231 = _228[17:0];
    assign _226 = ~ _205;
    assign _225 = ~ _224;
    assign _227 = _225 & _226;
    assign _221 = { gnd,
                    g_ph };
    assign _214 = g_ph == _509;
    assign _215 = { _214,
                    _214 };
    assign _216 = { _215,
                    _215 };
    assign _217 = { _216,
                    _216 };
    assign _218 = { _217,
                    _217 };
    assign _219 = { _218,
                    _214 };
    assign _212 = { gnd,
                    _211 };
    assign _220 = _212 | _219;
    assign _204 = ~ _203;
    assign _892 = ~ g_hoff;
    assign _889 = _163 & _161;
    assign _890 = _889 & _165;
    assign _891 = _890 ? _203 : g_hoff;
    assign _270 = _254 < g_ph;
    assign _271 = ~ _270;
    assign _211 = g_ph - _909;
    assign _875 = g_ph + _909;
    assign _876 = _274 ? _875 : g_ph;
    assign _877 = _268 ? _211 : _876;
    assign _879 = _168 ? _509 : _877;
    assign _881 = _879 + _909;
    assign _857 = 17'b00000000000000000;
    assign _858 = _854 == _857;
    assign _850 = { gnd,
                    _98 };
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _853 <= _857;
        else
            _853 <= _850;
    end
    assign _845 = 17'b00000000000000001;
    assign _844 = { gnd,
                    _98 };
    assign _846 = _844 - _845;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _849 <= _857;
        else
            _849 <= _846;
    end
    assign _86 = cfg_div_frac;
    assign _862 = { gnd,
                    _86 };
    assign _864 = _863[7:0];
    assign _865 = _860 ? _864 : _835;
    assign _866 = _832 ? _865 : _835;
    assign _868 = _121 ? _572 : _866;
    assign _87 = _868;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _835 <= _572;
        else
            _835 <= _87;
    end
    assign _861 = { gnd,
                    _835 };
    assign _863 = _861 + _862;
    assign _869 = _863[8:8];
    assign _870 = _860 ? _869 : g_extra;
    assign _871 = _832 ? _870 : g_extra;
    assign _873 = _121 ? _389 : _871;
    assign _88 = _873;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_extra <= _389;
        else
            g_extra <= _88;
    end
    assign _854 = g_extra ? _853 : _849;
    assign _840 = { gnd,
                    g_ph };
    assign _855 = _840 == _854;
    assign _273 = _248 & _272;
    assign _274 = _273 & g_hoff;
    assign _838 = ~ _274;
    assign _837 = ~ _268;
    assign _839 = _837 & _838;
    assign _856 = _839 & _855;
    assign _859 = _168 ? _858 : _856;
    assign _836 = ~ _142;
    assign _860 = _836 & _859;
    assign _883 = _860 ? _509 : _881;
    assign _831 = ~ _142;
    assign _90 = pkt_ready;
    assign _92 = pkt_tx;
    assign _349 = _163 & _92;
    assign _350 = _349 & _90;
    assign _828 = _163 & _161;
    assign _827 = _135 | _171;
    assign _829 = _827 | _828;
    assign _830 = _829 | _350;
    assign _832 = _830 & _831;
    assign _884 = _832 ? _883 : g_ph;
    assign _886 = _121 ? _509 : _884;
    assign _93 = _886;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_ph <= _509;
        else
            g_ph <= _93;
    end
    assign _269 = g_ph < _254;
    assign _198 = _95[7:7];
    assign _197 = _95[6:6];
    assign _196 = _95[5:5];
    assign _195 = _95[4:4];
    assign _194 = _95[3:3];
    assign _193 = _95[2:2];
    assign _192 = _95[1:1];
    assign _95 = hsync;
    assign _191 = _95[0:0];
    always @* begin
        case (_108)
        0:
            _199 = _191;
        1:
            _199 = _192;
        2:
            _199 = _193;
        3:
            _199 = _194;
        4:
            _199 = _195;
        5:
            _199 = _196;
        6:
            _199 = _197;
        default:
            _199 = _198;
        endcase
    end
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _202 <= _389;
        else
            _202 <= _199;
    end
    assign _203 = _202 == _154;
    assign _223 = ~ g_hoff;
    assign _224 = _223 & _203;
    assign _272 = _224 ? _271 : _269;
    assign _263 = _228[17:0];
    assign _261 = _228[18:18];
    assign _262 = ~ _261;
    assign _264 = { _262,
                    _263 };
    assign _259 = _256[17:0];
    assign _250 = _98[15:1];
    assign _251 = { _389,
                    _250 };
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _254 <= _509;
        else
            _254 <= _251;
    end
    assign gnd = 1'b0;
    assign _256 = { gnd,
                    _254,
                    _971 };
    assign _257 = _256[18:18];
    assign _258 = ~ _257;
    assign _260 = { _258,
                    _259 };
    assign _265 = _260 < _264;
    assign _887 = _265 | _272;
    assign _888 = _248 & _887;
    assign _893 = _888 ? _892 : _891;
    assign _895 = _121 ? _389 : _893;
    assign _96 = _895;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_hoff <= _389;
        else
            g_hoff <= _96;
    end
    assign _205 = g_hoff & _204;
    assign _222 = _205 ? _221 : _220;
    assign _228 = { _222,
                    _227,
                    vdd };
    assign _229 = _228[18:18];
    assign _230 = ~ _229;
    assign _232 = { _230,
                    _231 };
    assign _186 = _183[17:0];
    assign _179 = { _428,
                    _98 };
    assign _98 = cfg_div_int;
    assign _175 = _98[15:1];
    assign _177 = { _131,
                    _175,
                    _131 };
    assign _180 = _177 - _179;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _183 <= _240;
        else
            _183 <= _180;
    end
    assign _184 = _183[18:18];
    assign _185 = ~ _184;
    assign _187 = { _185,
                    _186 };
    assign _233 = _187 < _232;
    assign _247 = _233 & _246;
    assign _171 = g_mode == _953;
    assign _172 = _135 | _171;
    assign _169 = _161 & _165;
    assign _173 = _169 & _172;
    assign _248 = _173 & _247;
    assign _266 = _248 & _265;
    assign _268 = _266 & _267;
    assign _294 = _268 ? _293 : _292;
    assign _100 = cfg_code;
    assign _165 = _100 == _978;
    assign _166 = ~ _165;
    assign _163 = g_mode == _971;
    assign _167 = _163 | _166;
    assign _160 = ~ _142;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _157 <= _389;
        else
            _157 <= _154;
    end
    assign vdd = 1'b1;
    assign _102 = clear;
    assign _104 = clock;
    assign _150 = _106[7:7];
    assign _149 = _106[6:6];
    assign _148 = _106[5:5];
    assign _147 = _106[4:4];
    assign _146 = _106[3:3];
    assign _145 = _106[2:2];
    assign _144 = _106[1:1];
    assign _106 = sync1;
    assign _143 = _106[0:0];
    assign _108 = cfg_data_pin;
    always @* begin
        case (_108)
        0:
            _151 = _143;
        1:
            _151 = _144;
        2:
            _151 = _145;
        3:
            _151 = _146;
        4:
            _151 = _147;
        5:
            _151 = _148;
        6:
            _151 = _149;
        default:
            _151 = _150;
        endcase
    end
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _154 <= _389;
        else
            _154 <= _151;
    end
    assign _158 = _154 ^ _157;
    assign _159 = _114 & _158;
    assign _161 = _159 & _160;
    assign _168 = _161 & _167;
    assign _297 = _168 ? _296 : _294;
    assign _110 = cfg_samp_lane;
    assign _141 = _114 & _110;
    assign _112 = cfg_clk_pin_en;
    assign _142 = _112 | _141;
    assign _319 = _142 ? _318 : _297;
    assign _114 = cfg_dir;
    assign _403 = _135 & _114;
    assign _404 = _403 & _319;
    assign _957 = _404 ? _956 : _905;
    assign _959 = _119 ? _131 : _957;
    assign _116 = crc_cmd;
    assign _966 = _116 ? _965 : _959;
    assign _973 = _121 ? _972 : _966;
    assign _975 = _123 ? _131 : _973;
    assign _117 = _975;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            g_mode <= _131;
        else
            g_mode <= _117;
    end
    assign _135 = g_mode == _978;
    assign _332 = _135 & _331;
    assign _333 = _332 & _34;
    assign _335 = _333 & _334;
    assign _339 = _335 & _338;
    assign _340 = _339 & _319;
    assign _345 = _340 & _344;
    assign _993 = _345 ? _491 : _991;
    assign _119 = end_;
    assign _995 = _119 ? _491 : _993;
    assign _121 = go;
    assign _997 = _121 ? _491 : _995;
    assign _123 = reset;
    assign _999 = _123 ? _491 : _997;
    assign _124 = _999;
    always @(posedge _104 or posedge _102) begin
        if (_102)
            _342 <= vdd;
        else
            _342 <= _124;
    end
    assign out = _342;
    assign pop = _590;
    assign push = _587;
    assign push_data = g_byte;
    assign done_ = _171;
    assign crc_ok = _552;
    assign sync_hit = _500;
    assign error = _488;
    assign err_kind = _447;
    assign active = _444;
    assign under = _443;
    assign lost = _436;
    assign ck = _397;
    assign strobe = _330;

endmodule
