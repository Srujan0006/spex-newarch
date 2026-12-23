module spex_lane (
    cfg_cpha,
    cfg_ck_en,
    cfg_cpol,
    cfg_readback,
    cfg_stuff_len,
    tx_head,
    tx_empty,
    cfg_lsb_first,
    cfg_crc_inv,
    cfg_init,
    cfg_poly,
    cfg_crc_width,
    cfg_frame_bits,
    cfg_len_max,
    cfg_skip,
    cfg_len_pos,
    cfg_len_en,
    cfg_align,
    cfg_sync_mask,
    cfg_sync,
    cfg_crc_resid,
    samp,
    cfg_clk_pin,
    cfg_clk_edge,
    cfg_div_frac,
    hsync,
    cfg_div_int,
    pkt_ready,
    pkt_tx,
    cfg_stuff,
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
    input cfg_readback;
    input [2:0] cfg_stuff_len;
    input [7:0] tx_head;
    input tx_empty;
    input cfg_lsb_first;
    input cfg_crc_inv;
    input [31:0] cfg_init;
    input [31:0] cfg_poly;
    input [5:0] cfg_crc_width;
    input [15:0] cfg_frame_bits;
    input [3:0] cfg_len_max;
    input [5:0] cfg_skip;
    input [5:0] cfg_len_pos;
    input cfg_len_en;
    input cfg_align;
    input [15:0] cfg_sync_mask;
    input [15:0] cfg_sync;
    input cfg_crc_resid;
    input samp;
    input [2:0] cfg_clk_pin;
    input cfg_clk_edge;
    input [7:0] cfg_div_frac;
    input [7:0] hsync;
    input [15:0] cfg_div_int;
    input pkt_ready;
    input pkt_tx;
    input [1:0] cfg_stuff;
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

    wire _405;
    wire _409;
    wire _3;
    wire _407;
    wire _345;
    wire _401;
    wire _403;
    wire _4;
    reg g_ck_slot;
    wire _140;
    wire _144;
    wire _334;
    wire _346;
    wire _408;
    wire _132;
    wire _6;
    wire _130;
    wire _131;
    wire _133;
    wire _371;
    wire _410;
    wire _362;
    wire _363;
    wire _364;
    wire _412;
    wire _7;
    reg _406;
    wire _9;
    wire _413;
    wire _456;
    wire [2:0] _449;
    wire _450;
    wire _451;
    wire _417;
    wire _414;
    wire _415;
    wire _416;
    wire _418;
    wire _452;
    wire _457;
    wire _463;
    wire _464;
    wire _465;
    wire [2:0] _500;
    wire [2:0] _501;
    wire [2:0] _470;
    wire [2:0] _469;
    wire [2:0] _471;
    wire [2:0] _472;
    wire [2:0] _502;
    wire [2:0] _504;
    wire [2:0] _506;
    wire [2:0] _14;
    reg [2:0] _468;
    wire _512;
    wire _513;
    wire _511;
    wire _514;
    wire _516;
    wire _518;
    wire _16;
    reg _509;
    wire _535;
    wire _536;
    wire _537;
    wire _538;
    wire _540;
    wire _542;
    wire _18;
    reg _521;
    wire [31:0] _590;
    wire _591;
    wire [15:0] _588;
    wire [15:0] _585;
    wire [15:0] _586;
    wire [15:0] _587;
    wire _589;
    wire _592;
    wire _557;
    wire _558;
    wire _560;
    wire _561;
    wire _562;
    wire _563;
    wire _565;
    wire _20;
    reg g_crc_bad;
    wire _559;
    wire _579;
    wire [5:0] _577;
    wire _578;
    wire _580;
    wire _581;
    wire _582;
    wire _583;
    wire _584;
    wire _569;
    wire _567;
    wire _566;
    wire _568;
    wire _570;
    wire _21;
    reg g_resid_chk;
    wire _593;
    wire _595;
    wire _597;
    wire _22;
    reg _576;
    wire _614;
    wire [2:0] _447;
    wire _439;
    wire g_tx_bit;
    wire _440;
    wire _441;
    wire _442;
    wire [2:0] _448;
    wire _611;
    wire _612;
    wire _608;
    wire _607;
    wire _609;
    wire _613;
    wire _615;
    reg _618;
    wire _601;
    wire _602;
    wire [2:0] _453;
    wire _454;
    wire g_rx_push;
    wire _603;
    reg g_push_r;
    wire _619;
    wire _621;
    wire _620;
    wire _622;
    wire _650;
    wire _651;
    wire _28;
    reg _625;
    wire _1049;
    wire _1047;
    wire _1048;
    reg _1050;
    wire _1051;
    wire _1052;
    wire _1044;
    wire [1:0] _1040;
    wire _1041;
    wire _1038;
    wire _1039;
    wire _1042;
    wire _1043;
    wire _1045;
    wire _1053;
    wire _359;
    wire _360;
    wire _353;
    wire _354;
    wire _350;
    wire _30;
    wire _347;
    wire [1:0] _135;
    wire [1:0] _1033;
    wire _1029;
    wire _1030;
    wire _1031;
    wire [1:0] _1034;
    wire _1022;
    wire _1023;
    wire _1024;
    wire _1025;
    wire [1:0] _1027;
    wire [1:0] _1015;
    wire [2:0] _1008;
    wire [2:0] _1005;
    wire _1001;
    wire _999;
    wire _1000;
    wire _1002;
    wire [2:0] _1006;
    wire _997;
    wire [2:0] _1009;
    wire _1010;
    wire [2:0] _991;
    wire _987;
    wire _985;
    wire _986;
    wire _988;
    wire [2:0] _992;
    wire _983;
    wire [2:0] _994;
    wire _995;
    wire _1011;
    wire _1012;
    wire _1013;
    wire _979;
    wire [5:0] _976;
    wire _977;
    wire _980;
    wire [15:0] _971;
    wire [15:0] _972;
    wire _973;
    wire _970;
    wire _974;
    wire _968;
    wire _966;
    wire _967;
    wire _969;
    wire _975;
    wire _981;
    wire _1014;
    wire [1:0] _1016;
    wire [1:0] _1018;
    wire [1:0] _962;
    wire _956;
    wire [1:0] _958;
    wire [1:0] _960;
    wire [1:0] _963;
    wire [1:0] _965;
    wire _309;
    wire _306;
    wire [13:0] _297;
    wire [15:0] _298;
    wire [14:0] _294;
    wire [15:0] _295;
    wire [15:0] _299;
    wire [14:0] _291;
    wire [15:0] _292;
    wire _289;
    wire [15:0] _300;
    reg [15:0] _303;
    wire _304;
    wire _288;
    wire _305;
    wire _307;
    wire _310;
    wire _948;
    wire _946;
    wire _944;
    wire _945;
    wire _947;
    wire _949;
    wire _942;
    wire _943;
    wire _950;
    wire _951;
    wire _497;
    wire _498;
    wire [2:0] _32;
    wire [2:0] _933;
    wire [2:0] _934;
    wire [2:0] _929;
    wire _925;
    wire _923;
    wire _924;
    wire _926;
    wire [2:0] _930;
    wire _921;
    wire [2:0] _935;
    wire [2:0] _936;
    wire [2:0] _915;
    wire [2:0] _916;
    wire [2:0] _911;
    wire _654;
    wire _652;
    wire _653;
    wire _655;
    wire _657;
    wire _33;
    reg g_last;
    wire _495;
    wire _492;
    wire _496;
    wire _646;
    wire _645;
    wire _644;
    wire _643;
    wire _642;
    wire _641;
    wire _640;
    wire _636;
    wire _635;
    wire _634;
    wire _633;
    wire _632;
    wire _631;
    wire _630;
    wire [7:0] _626;
    wire [7:0] _35;
    wire _37;
    wire [7:0] _627;
    wire [7:0] _599;
    wire [6:0] _664;
    wire [7:0] _665;
    wire [6:0] _662;
    wire [7:0] _663;
    wire [7:0] _666;
    wire [7:0] _667;
    wire [7:0] _668;
    wire [7:0] _669;
    wire [7:0] _670;
    wire [7:0] _658;
    wire [7:0] _659;
    wire [7:0] _660;
    wire [7:0] _661;
    wire [7:0] _671;
    wire [7:0] _38;
    reg [7:0] g_byte;
    wire _461;
    wire _458;
    wire _459;
    wire _462;
    wire [7:0] _628;
    wire _629;
    wire [7:0] _637;
    wire _40;
    wire [7:0] _638;
    wire _639;
    wire [2:0] _679;
    wire [5:0] _433;
    wire _434;
    wire _435;
    wire [9:0] _430;
    wire [9:0] _429;
    wire _431;
    wire _432;
    wire _436;
    wire _437;
    wire [2:0] _680;
    wire [2:0] _681;
    wire [2:0] _682;
    wire [2:0] _683;
    wire [2:0] _673;
    wire [2:0] _674;
    wire [2:0] _675;
    wire [2:0] _676;
    wire [2:0] _677;
    wire [2:0] _684;
    wire [2:0] _686;
    wire [2:0] _41;
    reg [2:0] g_bitpos;
    reg _647;
    wire _43;
    wire [31:0] _553;
    wire [31:0] _45;
    wire [30:0] _722;
    wire [31:0] _724;
    wire _715;
    wire _716;
    wire [31:0] _718;
    wire [30:0] _712;
    wire [31:0] _714;
    wire [31:0] _719;
    wire [5:0] _708;
    wire _709;
    wire _710;
    wire [9:0] _703;
    wire _705;
    wire _706;
    wire _702;
    wire _707;
    wire _711;
    wire [31:0] _720;
    wire [31:0] _721;
    wire [31:0] _725;
    wire [31:0] _726;
    wire [31:0] _727;
    wire [31:0] _47;
    wire _693;
    wire _694;
    wire [31:0] _696;
    wire [30:0] _690;
    wire [31:0] _692;
    wire [31:0] _697;
    wire [30:0] _687;
    wire [31:0] _689;
    wire [31:0] _698;
    wire [31:0] _699;
    wire [31:0] _700;
    wire [31:0] _701;
    wire [31:0] _728;
    wire [31:0] _729;
    wire [31:0] _731;
    wire [31:0] _48;
    reg [31:0] g_crc;
    wire _555;
    wire _556;
    wire _648;
    wire _649;
    wire _907;
    wire _905;
    wire _906;
    wire _908;
    wire [2:0] _912;
    wire _903;
    wire [2:0] _917;
    wire [5:0] _50;
    wire [5:0] _739;
    wire _549;
    wire _547;
    wire _546;
    wire _548;
    wire _550;
    wire _551;
    wire [5:0] _740;
    wire [5:0] _741;
    wire [5:0] _742;
    wire [5:0] _733;
    wire [5:0] _734;
    wire [5:0] _735;
    wire [5:0] _736;
    wire [5:0] _737;
    wire [5:0] _743;
    wire [5:0] _744;
    wire [5:0] _746;
    wire [5:0] _51;
    reg [5:0] g_left;
    wire _398;
    wire _399;
    wire [7:0] _762;
    wire [7:0] _763;
    wire [7:0] _52;
    reg [7:0] g_lim;
    wire [15:0] _390;
    wire [15:0] _54;
    wire [3:0] _754;
    wire [3:0] _56;
    wire _755;
    wire [3:0] _756;
    wire [7:0] _758;
    wire [5:0] _58;
    wire [7:0] _752;
    wire [7:0] _759;
    wire [15:0] _760;
    wire _761;
    wire _784;
    wire [5:0] _60;
    wire [5:0] _770;
    wire _771;
    wire [9:0] _766;
    wire _768;
    wire _764;
    wire _62;
    wire _765;
    wire _769;
    wire _772;
    wire _774;
    wire _775;
    wire _776;
    wire _777;
    wire _778;
    wire _780;
    wire _782;
    wire _63;
    reg g_len_cap;
    wire _785;
    wire _787;
    wire _64;
    reg g_len_known;
    wire [15:0] _391;
    wire [15:0] _822;
    wire _66;
    wire _813;
    wire [15:0] _68;
    wire [15:0] _70;
    wire _789;
    wire _790;
    wire _791;
    wire _793;
    wire _71;
    reg g_prev;
    wire _489;
    wire _795;
    wire _796;
    wire _72;
    reg _485;
    wire _481;
    wire _794;
    wire _798;
    wire _800;
    wire _802;
    wire _73;
    reg _479;
    wire _475;
    wire _476;
    wire _480;
    wire _482;
    wire _486;
    wire _474;
    wire _490;
    wire [15:0] _803;
    wire [15:0] _804;
    wire [15:0] _805;
    wire [15:0] _807;
    wire [15:0] _74;
    reg [15:0] g_sr;
    wire [14:0] _527;
    wire [15:0] _528;
    wire [15:0] _529;
    wire [15:0] _530;
    wire _532;
    wire _76;
    wire _522;
    wire _523;
    wire _533;
    wire _809;
    wire _810;
    wire _811;
    wire _812;
    wire _814;
    wire _77;
    reg g_hunt;
    wire _426;
    wire _422;
    wire _427;
    wire _428;
    wire [15:0] _823;
    wire _421;
    wire [15:0] _824;
    wire [15:0] _825;
    wire [15:0] _816;
    wire [15:0] _817;
    wire [15:0] _818;
    wire [15:0] _819;
    wire [15:0] _820;
    wire [15:0] _826;
    wire [15:0] _828;
    wire [15:0] _78;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _393;
    wire _400;
    wire [2:0] _918;
    wire _80;
    wire _329;
    wire _330;
    reg _326;
    wire _327;
    wire _319;
    wire _318;
    wire _317;
    wire _316;
    wire _315;
    wire _314;
    wire _313;
    wire _312;
    wire [2:0] _82;
    reg _320;
    reg _323;
    wire _328;
    wire _84;
    wire _331;
    wire _332;
    wire _340;
    wire _337;
    wire _280;
    wire _260;
    wire [17:0] _255;
    wire [18:0] _251;
    wire [18:0] _249;
    reg [18:0] _252;
    wire _253;
    wire _254;
    wire [18:0] _256;
    wire [17:0] _247;
    wire _245;
    wire _246;
    wire [18:0] _248;
    wire _257;
    wire [17:0] _242;
    wire _237;
    wire _236;
    wire _238;
    wire [16:0] _232;
    wire _225;
    wire [1:0] _226;
    wire [3:0] _227;
    wire [7:0] _228;
    wire [15:0] _229;
    wire [16:0] _230;
    wire [16:0] _223;
    wire [16:0] _231;
    wire _215;
    wire _897;
    wire _894;
    wire _895;
    wire _896;
    wire _283;
    wire _284;
    wire [15:0] _222;
    wire [15:0] _879;
    wire [15:0] _880;
    wire [15:0] _881;
    wire [15:0] _883;
    wire [15:0] _884;
    wire [15:0] _886;
    wire [16:0] _861;
    wire _862;
    wire [16:0] _854;
    reg [16:0] _857;
    wire [16:0] _849;
    wire [16:0] _848;
    wire [16:0] _850;
    reg [16:0] _853;
    wire [7:0] _86;
    wire [8:0] _866;
    wire [7:0] _868;
    wire [7:0] _869;
    wire [7:0] _870;
    wire [7:0] _872;
    wire [7:0] _87;
    reg [7:0] _837;
    wire [8:0] _865;
    wire [8:0] _867;
    wire _873;
    wire _874;
    wire _875;
    wire _877;
    wire _88;
    reg g_extra;
    wire [16:0] _858;
    wire [16:0] _844;
    wire _859;
    wire _286;
    wire _287;
    wire _842;
    wire _841;
    wire _843;
    wire _860;
    wire _863;
    wire _839;
    wire _838;
    wire _840;
    wire _864;
    wire [15:0] _888;
    wire _833;
    wire _830;
    wire _829;
    wire _831;
    wire _832;
    wire _834;
    wire [15:0] _889;
    wire [15:0] _891;
    wire [15:0] _89;
    reg [15:0] g_ph;
    wire _282;
    wire _209;
    wire _208;
    wire _207;
    wire _206;
    wire _205;
    wire _204;
    wire _203;
    wire [7:0] _91;
    wire _202;
    reg _210;
    reg _213;
    wire _214;
    wire _234;
    wire _235;
    wire _285;
    wire [17:0] _276;
    wire _274;
    wire _275;
    wire [18:0] _277;
    wire [17:0] _272;
    wire [14:0] _263;
    wire [15:0] _264;
    reg [15:0] _267;
    wire gnd;
    wire [18:0] _269;
    wire _270;
    wire _271;
    wire [18:0] _273;
    wire _278;
    wire _892;
    wire _893;
    wire _898;
    wire _899;
    wire _901;
    wire _92;
    reg g_hoff;
    wire _216;
    wire [16:0] _233;
    wire [18:0] _239;
    wire _240;
    wire _241;
    wire [18:0] _243;
    wire [17:0] _197;
    wire [18:0] _190;
    wire [15:0] _94;
    wire [14:0] _186;
    wire [18:0] _188;
    wire [18:0] _191;
    reg [18:0] _194;
    wire _195;
    wire _196;
    wire [18:0] _198;
    wire _244;
    wire _258;
    wire _182;
    wire _183;
    wire _180;
    wire _184;
    wire _259;
    wire _261;
    wire _279;
    wire _281;
    wire _336;
    wire _338;
    wire _341;
    wire _177;
    wire _178;
    wire _179;
    wire _342;
    wire _335;
    wire _343;
    wire _344;
    wire _368;
    wire _96;
    wire _98;
    wire _176;
    wire _365;
    wire _366;
    wire _367;
    wire _369;
    wire _370;
    wire [2:0] _919;
    wire [2:0] _937;
    wire [2:0] _939;
    wire [2:0] _99;
    reg [2:0] g_run;
    wire _378;
    wire [1:0] _101;
    wire _373;
    wire _374;
    wire _379;
    wire _499;
    wire _952;
    wire _941;
    wire _953;
    wire _955;
    wire _102;
    reg g_slip;
    wire [1:0] _104;
    wire _167;
    wire _164;
    reg _161;
    wire vdd;
    wire _106;
    wire _108;
    wire _154;
    wire _153;
    wire _152;
    wire _151;
    wire _150;
    wire _149;
    wire _148;
    wire [7:0] _110;
    wire _147;
    wire [2:0] _112;
    reg _155;
    reg _158;
    wire _162;
    wire _163;
    wire _165;
    wire _168;
    wire _169;
    wire _173;
    wire _174;
    wire _311;
    wire _114;
    wire _145;
    wire _116;
    wire _146;
    wire _333;
    wire _118;
    wire _419;
    wire _420;
    wire [1:0] _1019;
    wire [1:0] _1021;
    wire _120;
    wire [1:0] _1028;
    wire [1:0] _1035;
    wire [1:0] _1037;
    wire [1:0] _121;
    reg [1:0] g_mode;
    wire _139;
    wire _348;
    wire _349;
    wire _351;
    wire _355;
    wire _356;
    wire _361;
    wire _1055;
    wire _123;
    wire _1057;
    wire _125;
    wire _1059;
    wire _127;
    wire _1061;
    wire _128;
    reg _358;
    assign _405 = 1'b0;
    assign _409 = _400 & _3;
    assign _3 = cfg_cpha;
    assign _407 = ~ _3;
    assign _345 = ~ _344;
    assign _401 = _371 ? _400 : g_ck_slot;
    assign _403 = _364 ? _405 : _401;
    assign _4 = _403;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_ck_slot <= _405;
        else
            g_ck_slot <= _4;
    end
    assign _140 = _133 & _139;
    assign _144 = _140 & g_ck_slot;
    assign _334 = _144 & _333;
    assign _346 = _334 & _345;
    assign _408 = _346 ? _407 : _406;
    assign _132 = ~ _116;
    assign _6 = cfg_ck_en;
    assign _130 = ~ _118;
    assign _131 = _130 & _6;
    assign _133 = _131 & _132;
    assign _371 = _370 & _133;
    assign _410 = _371 ? _409 : _408;
    assign _362 = _361 | _123;
    assign _363 = _362 | _125;
    assign _364 = _363 | _127;
    assign _412 = _364 ? _405 : _410;
    assign _7 = _412;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _406 <= _405;
        else
            _406 <= _7;
    end
    assign _9 = cfg_cpol;
    assign _413 = _9 ^ _406;
    assign _456 = ~ g_rx_push;
    assign _449 = 3'b000;
    assign _450 = _448 == _449;
    assign _451 = ~ _450;
    assign _417 = _139 | _182;
    assign _414 = ~ _123;
    assign _415 = _127 & _414;
    assign _416 = _415 & _118;
    assign _418 = _416 & _417;
    assign _452 = _418 & _451;
    assign _457 = _452 & _456;
    assign _463 = _370 & _462;
    assign _464 = _463 & _37;
    assign _465 = _176 | _139;
    assign _500 = 3'b001;
    assign _501 = _499 ? _500 : _472;
    assign _470 = 3'b100;
    assign _469 = 3'b010;
    assign _471 = _358 ? _470 : _469;
    assign _472 = _361 ? _471 : _468;
    assign _502 = _420 ? _501 : _472;
    assign _504 = _125 ? _449 : _502;
    assign _506 = _127 ? _449 : _504;
    assign _14 = _506;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _468 <= _449;
        else
            _468 <= _14;
    end
    assign _512 = 1'b1;
    assign _513 = _499 ? _512 : _511;
    assign _511 = _361 ? _512 : _509;
    assign _514 = _420 ? _513 : _511;
    assign _516 = _125 ? _405 : _514;
    assign _518 = _127 ? _405 : _516;
    assign _16 = _518;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _509 <= _405;
        else
            _509 <= _16;
    end
    assign _535 = _533 ? _512 : _521;
    assign _536 = _421 ? _535 : _521;
    assign _537 = _499 ? _521 : _536;
    assign _538 = _420 ? _537 : _521;
    assign _540 = _125 ? _405 : _538;
    assign _542 = _127 ? _405 : _540;
    assign _18 = _542;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _521 <= _405;
        else
            _521 <= _18;
    end
    assign _590 = 32'b11000111000001001101110101111011;
    assign _591 = g_crc == _590;
    assign _588 = 16'b0000000000000000;
    assign _585 = g_crc[31:16];
    assign _586 = _585 ^ _70;
    assign _587 = _586 & _68;
    assign _589 = _587 == _588;
    assign _592 = _66 ? _591 : _589;
    assign _557 = _490 == _556;
    assign _558 = ~ _557;
    assign _560 = _551 ? _559 : g_crc_bad;
    assign _561 = _421 ? _560 : g_crc_bad;
    assign _562 = _499 ? g_crc_bad : _561;
    assign _563 = _420 ? _562 : g_crc_bad;
    assign _565 = _125 ? _405 : _563;
    assign _20 = _565;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_crc_bad <= _405;
        else
            g_crc_bad <= _20;
    end
    assign _559 = g_crc_bad | _558;
    assign _579 = ~ _559;
    assign _577 = 6'b000001;
    assign _578 = g_left == _577;
    assign _580 = _578 ? _579 : _576;
    assign _581 = _551 ? _580 : _576;
    assign _582 = _421 ? _581 : _576;
    assign _583 = _499 ? _576 : _582;
    assign _584 = _420 ? _583 : _576;
    assign _569 = ~ _127;
    assign _567 = ~ _125;
    assign _566 = g_rx_push & _76;
    assign _568 = _566 & _567;
    assign _570 = _568 & _569;
    assign _21 = _570;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_resid_chk <= _405;
        else
            g_resid_chk <= _21;
    end
    assign _593 = g_resid_chk ? _592 : _584;
    assign _595 = _125 ? _405 : _593;
    assign _597 = _127 ? _405 : _595;
    assign _22 = _597;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _576 <= _405;
        else
            _576 <= _22;
    end
    assign _614 = ~ g_rx_push;
    assign _447 = g_bitpos + _500;
    assign _439 = ~ _379;
    assign g_tx_bit = _370 & _400;
    assign _440 = g_tx_bit & _439;
    assign _441 = _440 & g_data_left;
    assign _442 = _437 | _441;
    assign _448 = _442 ? _447 : g_bitpos;
    assign _611 = _448 == _449;
    assign _612 = ~ _611;
    assign _608 = ~ _66;
    assign _607 = _123 & _118;
    assign _609 = _607 & _608;
    assign _613 = _609 & _612;
    assign _615 = _613 & _614;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _618 <= _405;
        else
            _618 <= _615;
    end
    assign _601 = _125 & _66;
    assign _602 = ~ _601;
    assign _453 = 3'b111;
    assign _454 = g_bitpos == _453;
    assign g_rx_push = _437 & _454;
    assign _603 = g_rx_push & _602;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_push_r <= _405;
        else
            g_push_r <= _603;
    end
    assign _619 = g_push_r | _618;
    assign _621 = ~ _37;
    assign _620 = _370 & _462;
    assign _622 = _620 & _621;
    assign _650 = _400 ? _649 : _625;
    assign _651 = _370 ? _650 : _625;
    assign _28 = _651;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _625 <= _405;
        else
            _625 <= _28;
    end
    assign _1049 = ~ _649;
    assign _1047 = ~ _358;
    assign _1048 = _649 ? _358 : _1047;
    always @* begin
        case (_104)
        0:
            _1050 = _649;
        1:
            _1050 = _1048;
        2:
            _1050 = _1049;
        default:
            _1050 = _649;
        endcase
    end
    assign _1051 = _400 ? _1050 : _512;
    assign _1052 = _370 ? _1051 : _358;
    assign _1044 = ~ _344;
    assign _1040 = 2'b10;
    assign _1041 = _104 == _1040;
    assign _1038 = ~ _118;
    assign _1039 = _139 & _1038;
    assign _1042 = _1039 & _1041;
    assign _1043 = _1042 & _333;
    assign _1045 = _1043 & _1044;
    assign _1053 = _1045 ? _625 : _1052;
    assign _359 = _158 == _358;
    assign _360 = ~ _359;
    assign _353 = _104 == _1040;
    assign _354 = ~ _353;
    assign _350 = ~ _116;
    assign _30 = cfg_readback;
    assign _347 = ~ _118;
    assign _135 = 2'b00;
    assign _1033 = 2'b01;
    assign _1029 = ~ _146;
    assign _1030 = _118 & _1029;
    assign _1031 = _1030 | _98;
    assign _1034 = _1031 ? _1033 : _1040;
    assign _1022 = ~ _400;
    assign _1023 = _370 & _1022;
    assign _1024 = _182 | _1023;
    assign _1025 = _1024 | _1014;
    assign _1027 = _1025 ? _1040 : _1021;
    assign _1015 = 2'b11;
    assign _1008 = g_run + _500;
    assign _1005 = g_run + _500;
    assign _1001 = vdd == g_last;
    assign _999 = g_run == _449;
    assign _1000 = ~ _999;
    assign _1002 = _1000 & _1001;
    assign _1006 = _1002 ? _1005 : _500;
    assign _997 = _101 == _1040;
    assign _1009 = _997 ? _1008 : _1006;
    assign _1010 = _1009 == _32;
    assign _991 = g_run + _500;
    assign _987 = gnd == g_last;
    assign _985 = g_run == _449;
    assign _986 = ~ _985;
    assign _988 = _986 & _987;
    assign _992 = _988 ? _991 : _500;
    assign _983 = _101 == _1040;
    assign _994 = _983 ? _449 : _992;
    assign _995 = _994 == _32;
    assign _1011 = _490 ? _1010 : _995;
    assign _1012 = _374 & _1011;
    assign _1013 = ~ _1012;
    assign _979 = g_left == _577;
    assign _976 = 6'b000000;
    assign _977 = g_left == _976;
    assign _980 = _551 ? _979 : _977;
    assign _971 = 16'b0000000000000001;
    assign _972 = g_cnt + _971;
    assign _973 = _972 == _391;
    assign _970 = g_cnt == _391;
    assign _974 = _428 ? _973 : _970;
    assign _968 = ~ _499;
    assign _966 = ~ g_hunt;
    assign _967 = _420 & _966;
    assign _969 = _967 & _968;
    assign _975 = _969 & _974;
    assign _981 = _975 & _980;
    assign _1014 = _981 & _1013;
    assign _1016 = _1014 ? _1015 : _965;
    assign _1018 = _499 ? _135 : _1016;
    assign _962 = _400 ? _960 : _1015;
    assign _956 = _176 & _165;
    assign _958 = _956 ? _1040 : g_mode;
    assign _960 = _366 ? _1040 : _958;
    assign _963 = _370 ? _962 : _960;
    assign _965 = _361 ? _135 : _963;
    assign _309 = _303 == _588;
    assign _306 = _222 == _303;
    assign _297 = _94[15:2];
    assign _298 = { _135,
                    _297 };
    assign _294 = _94[15:1];
    assign _295 = { _405,
                    _294 };
    assign _299 = _295 + _298;
    assign _291 = _94[15:1];
    assign _292 = { _405,
                    _291 };
    assign _289 = _118 & _167;
    assign _300 = _289 ? _299 : _292;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _303 <= _588;
        else
            _303 <= _300;
    end
    assign _304 = g_ph == _303;
    assign _288 = ~ _287;
    assign _305 = _288 & _304;
    assign _307 = _281 ? _306 : _305;
    assign _310 = _179 ? _309 : _307;
    assign _948 = ~ _261;
    assign _946 = ~ _479;
    assign _944 = ~ _146;
    assign _945 = _167 & _944;
    assign _947 = _945 & _946;
    assign _949 = _947 & _948;
    assign _942 = ~ _532;
    assign _943 = g_hunt & _942;
    assign _950 = _943 & _949;
    assign _951 = _421 ? _950 : _941;
    assign _497 = _490 == _496;
    assign _498 = ~ _497;
    assign _32 = cfg_stuff_len;
    assign _933 = g_run + _500;
    assign _934 = _490 ? _933 : _449;
    assign _929 = g_run + _500;
    assign _925 = _490 == g_last;
    assign _923 = g_run == _449;
    assign _924 = ~ _923;
    assign _926 = _924 & _925;
    assign _930 = _926 ? _929 : _500;
    assign _921 = _101 == _1040;
    assign _935 = _921 ? _934 : _930;
    assign _936 = _499 ? _919 : _935;
    assign _915 = g_run + _500;
    assign _916 = _649 ? _915 : _449;
    assign _911 = g_run + _500;
    assign _654 = _499 ? _653 : _490;
    assign _652 = _400 ? _649 : g_last;
    assign _653 = _370 ? _652 : g_last;
    assign _655 = _420 ? _654 : _653;
    assign _657 = _125 ? _512 : _655;
    assign _33 = _657;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_last <= vdd;
        else
            g_last <= _33;
    end
    assign _495 = ~ g_last;
    assign _492 = _101 == _1033;
    assign _496 = _492 ? _495 : gnd;
    assign _646 = _638[7:7];
    assign _645 = _638[6:6];
    assign _644 = _638[5:5];
    assign _643 = _638[4:4];
    assign _642 = _638[3:3];
    assign _641 = _638[2:2];
    assign _640 = _638[1:1];
    assign _636 = _628[7:7];
    assign _635 = _628[6:6];
    assign _634 = _628[5:5];
    assign _633 = _628[4:4];
    assign _632 = _628[3:3];
    assign _631 = _628[2:2];
    assign _630 = _628[1:1];
    assign _626 = 8'b11111111;
    assign _35 = tx_head;
    assign _37 = tx_empty;
    assign _627 = _37 ? _626 : _35;
    assign _599 = 8'b00000000;
    assign _664 = g_byte[7:1];
    assign _665 = { _490,
                    _664 };
    assign _662 = g_byte[6:0];
    assign _663 = { _662,
                    _490 };
    assign _666 = _40 ? _665 : _663;
    assign _667 = _437 ? _666 : _661;
    assign _668 = _428 ? _667 : _661;
    assign _669 = _421 ? _668 : _661;
    assign _670 = _499 ? _661 : _669;
    assign _658 = g_data_left ? _628 : g_byte;
    assign _659 = _379 ? g_byte : _658;
    assign _660 = _400 ? _659 : g_byte;
    assign _661 = _370 ? _660 : g_byte;
    assign _671 = _420 ? _670 : _661;
    assign _38 = _671;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_byte <= _599;
        else
            g_byte <= _38;
    end
    assign _461 = g_bitpos == _449;
    assign _458 = ~ _379;
    assign _459 = _458 & g_data_left;
    assign _462 = _459 & _461;
    assign _628 = _462 ? _627 : g_byte;
    assign _629 = _628[0:0];
    assign _637 = { _629,
                    _630,
                    _631,
                    _632,
                    _633,
                    _634,
                    _635,
                    _636 };
    assign _40 = cfg_lsb_first;
    assign _638 = _40 ? _628 : _637;
    assign _639 = _638[0:0];
    assign _679 = g_bitpos + _500;
    assign _433 = g_cnt[5:0];
    assign _434 = _433 < _58;
    assign _435 = ~ _434;
    assign _430 = 10'b0000000000;
    assign _429 = g_cnt[15:6];
    assign _431 = _429 == _430;
    assign _432 = ~ _431;
    assign _436 = _432 | _435;
    assign _437 = _428 & _436;
    assign _680 = _437 ? _679 : _677;
    assign _681 = _428 ? _680 : _677;
    assign _682 = _421 ? _681 : _677;
    assign _683 = _499 ? _677 : _682;
    assign _673 = g_bitpos + _500;
    assign _674 = g_data_left ? _673 : g_bitpos;
    assign _675 = _379 ? g_bitpos : _674;
    assign _676 = _400 ? _675 : g_bitpos;
    assign _677 = _370 ? _676 : g_bitpos;
    assign _684 = _420 ? _683 : _677;
    assign _686 = _125 ? _449 : _684;
    assign _41 = _686;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_bitpos <= _449;
        else
            g_bitpos <= _41;
    end
    always @* begin
        case (g_bitpos)
        0:
            _647 = _639;
        1:
            _647 = _640;
        2:
            _647 = _641;
        3:
            _647 = _642;
        4:
            _647 = _643;
        5:
            _647 = _644;
        6:
            _647 = _645;
        default:
            _647 = _646;
        endcase
    end
    assign _43 = cfg_crc_inv;
    assign _553 = 32'b00000000000000000000000000000000;
    assign _45 = cfg_init;
    assign _722 = g_crc[30:0];
    assign _724 = { _722,
                    _405 };
    assign _715 = g_crc[31:31];
    assign _716 = _490 ^ _715;
    assign _718 = _716 ? _47 : _553;
    assign _712 = g_crc[30:0];
    assign _714 = { _712,
                    _405 };
    assign _719 = _714 ^ _718;
    assign _708 = g_cnt[5:0];
    assign _709 = _708 < _60;
    assign _710 = ~ _709;
    assign _703 = g_cnt[15:6];
    assign _705 = _703 == _430;
    assign _706 = ~ _705;
    assign _702 = ~ _76;
    assign _707 = _702 | _706;
    assign _711 = _707 | _710;
    assign _720 = _711 ? _719 : _701;
    assign _721 = _428 ? _720 : _701;
    assign _725 = _551 ? _724 : _721;
    assign _726 = _421 ? _725 : _701;
    assign _727 = _499 ? _701 : _726;
    assign _47 = cfg_poly;
    assign _693 = g_crc[31:31];
    assign _694 = _649 ^ _693;
    assign _696 = _694 ? _47 : _553;
    assign _690 = g_crc[30:0];
    assign _692 = { _690,
                    _405 };
    assign _697 = _692 ^ _696;
    assign _687 = g_crc[30:0];
    assign _689 = { _687,
                    _405 };
    assign _698 = g_data_left ? _697 : _689;
    assign _699 = _379 ? g_crc : _698;
    assign _700 = _400 ? _699 : g_crc;
    assign _701 = _370 ? _700 : g_crc;
    assign _728 = _420 ? _727 : _701;
    assign _729 = _125 ? _45 : _728;
    assign _731 = _127 ? _553 : _729;
    assign _48 = _731;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_crc <= _553;
        else
            g_crc <= _48;
    end
    assign _555 = g_crc[31:31];
    assign _556 = _555 ^ _43;
    assign _648 = g_data_left ? _647 : _556;
    assign _649 = _379 ? _496 : _648;
    assign _907 = _649 == g_last;
    assign _905 = g_run == _449;
    assign _906 = ~ _905;
    assign _908 = _906 & _907;
    assign _912 = _908 ? _911 : _500;
    assign _903 = _101 == _1040;
    assign _917 = _903 ? _916 : _912;
    assign _50 = cfg_crc_width;
    assign _739 = g_left - _577;
    assign _549 = ~ g_data_left;
    assign _547 = ~ g_hunt;
    assign _546 = _420 & _421;
    assign _548 = _546 & _547;
    assign _550 = _548 & _549;
    assign _551 = _550 & _399;
    assign _740 = _551 ? _739 : _737;
    assign _741 = _421 ? _740 : _737;
    assign _742 = _499 ? _737 : _741;
    assign _733 = g_left - _577;
    assign _734 = g_data_left ? g_left : _733;
    assign _735 = _379 ? g_left : _734;
    assign _736 = _400 ? _735 : g_left;
    assign _737 = _370 ? _736 : g_left;
    assign _743 = _420 ? _742 : _737;
    assign _744 = _120 ? _50 : _743;
    assign _746 = _125 ? _976 : _744;
    assign _51 = _746;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_left <= _976;
        else
            g_left <= _51;
    end
    assign _398 = g_left == _976;
    assign _399 = ~ _398;
    assign _762 = _761 ? _759 : g_lim;
    assign _763 = g_len_cap ? _762 : g_lim;
    assign _52 = _763;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_lim <= _599;
        else
            g_lim <= _52;
    end
    assign _390 = { _599,
                    g_lim };
    assign _54 = cfg_frame_bits;
    assign _754 = g_sr[3:0];
    assign _56 = cfg_len_max;
    assign _755 = _56 < _754;
    assign _756 = _755 ? _56 : _754;
    assign _758 = { _405,
                    _756,
                    _449 };
    assign _58 = cfg_skip;
    assign _752 = { _135,
                    _58 };
    assign _759 = _752 + _758;
    assign _760 = { _599,
                    _759 };
    assign _761 = _760 < _54;
    assign _784 = _761 ? _512 : g_len_known;
    assign _60 = cfg_len_pos;
    assign _770 = g_cnt[5:0];
    assign _771 = _770 == _60;
    assign _766 = g_cnt[15:6];
    assign _768 = _766 == _430;
    assign _764 = ~ _76;
    assign _62 = cfg_len_en;
    assign _765 = _62 & _764;
    assign _769 = _765 & _768;
    assign _772 = _769 & _771;
    assign _774 = _772 ? _512 : g_len_cap;
    assign _775 = _428 ? _774 : g_len_cap;
    assign _776 = _421 ? _775 : g_len_cap;
    assign _777 = _499 ? g_len_cap : _776;
    assign _778 = _420 ? _777 : g_len_cap;
    assign _780 = g_len_cap ? _405 : _778;
    assign _782 = _125 ? _405 : _780;
    assign _63 = _782;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_len_cap <= _405;
        else
            g_len_cap <= _63;
    end
    assign _785 = g_len_cap ? _784 : g_len_known;
    assign _787 = _125 ? _405 : _785;
    assign _64 = _787;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_len_known <= _405;
        else
            g_len_known <= _64;
    end
    assign _391 = g_len_known ? _390 : _54;
    assign _822 = g_cnt + _971;
    assign _66 = cfg_align;
    assign _813 = _118 & _66;
    assign _68 = cfg_sync_mask;
    assign _70 = cfg_sync;
    assign _789 = _104 == _1033;
    assign _790 = _789 ? _158 : g_prev;
    assign _791 = _420 ? _790 : g_prev;
    assign _793 = _125 ? _512 : _791;
    assign _71 = _793;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_prev <= vdd;
        else
            g_prev <= _71;
    end
    assign _489 = _158 == g_prev;
    assign _795 = _794 ? _158 : _485;
    assign _796 = _420 ? _485 : _795;
    assign _72 = _796;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _485 <= _405;
        else
            _485 <= _72;
    end
    assign _481 = ~ _261;
    assign _794 = _261 | _173;
    assign _798 = _794 ? _512 : _479;
    assign _800 = _420 ? _405 : _798;
    assign _802 = _125 ? _405 : _800;
    assign _73 = _802;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _479 <= _405;
        else
            _479 <= _73;
    end
    assign _475 = ~ _146;
    assign _476 = _167 & _475;
    assign _480 = _476 & _479;
    assign _482 = _480 & _481;
    assign _486 = _482 ? _485 : _158;
    assign _474 = _104 == _1033;
    assign _490 = _474 ? _489 : _486;
    assign _803 = _421 ? _528 : g_sr;
    assign _804 = _499 ? g_sr : _803;
    assign _805 = _420 ? _804 : g_sr;
    assign _807 = _125 ? _588 : _805;
    assign _74 = _807;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_sr <= _588;
        else
            g_sr <= _74;
    end
    assign _527 = g_sr[14:0];
    assign _528 = { _527,
                    _490 };
    assign _529 = _528 ^ _70;
    assign _530 = _529 & _68;
    assign _532 = _530 == _588;
    assign _76 = cfg_crc_resid;
    assign _522 = ~ _76;
    assign _523 = _522 | g_hunt;
    assign _533 = _523 & _532;
    assign _809 = _533 ? _405 : g_hunt;
    assign _810 = _421 ? _809 : g_hunt;
    assign _811 = _499 ? g_hunt : _810;
    assign _812 = _420 ? _811 : g_hunt;
    assign _814 = _125 ? _813 : _812;
    assign _77 = _814;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_hunt <= _405;
        else
            g_hunt <= _77;
    end
    assign _426 = ~ g_hunt;
    assign _422 = _420 & _421;
    assign _427 = _422 & _426;
    assign _428 = _427 & g_data_left;
    assign _823 = _428 ? _822 : _820;
    assign _421 = ~ _379;
    assign _824 = _421 ? _823 : _820;
    assign _825 = _499 ? _820 : _824;
    assign _816 = g_cnt + _971;
    assign _817 = g_data_left ? _816 : g_cnt;
    assign _818 = _379 ? g_cnt : _817;
    assign _819 = _400 ? _818 : g_cnt;
    assign _820 = _370 ? _819 : g_cnt;
    assign _826 = _420 ? _825 : _820;
    assign _828 = _125 ? _588 : _826;
    assign _78 = _828;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_cnt <= _588;
        else
            g_cnt <= _78;
    end
    assign g_data_left = g_cnt < _391;
    assign _393 = _379 | g_data_left;
    assign _400 = _393 | _399;
    assign _918 = _400 ? _917 : g_run;
    assign _80 = samp;
    assign _329 = ~ _323;
    assign _330 = _326 & _329;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _326 <= _405;
        else
            _326 <= _323;
    end
    assign _327 = ~ _326;
    assign _319 = _110[7:7];
    assign _318 = _110[6:6];
    assign _317 = _110[5:5];
    assign _316 = _110[4:4];
    assign _315 = _110[3:3];
    assign _314 = _110[2:2];
    assign _313 = _110[1:1];
    assign _312 = _110[0:0];
    assign _82 = cfg_clk_pin;
    always @* begin
        case (_82)
        0:
            _320 = _312;
        1:
            _320 = _313;
        2:
            _320 = _314;
        3:
            _320 = _315;
        4:
            _320 = _316;
        5:
            _320 = _317;
        6:
            _320 = _318;
        default:
            _320 = _319;
        endcase
    end
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _323 <= _405;
        else
            _323 <= _320;
    end
    assign _328 = _323 & _327;
    assign _84 = cfg_clk_edge;
    assign _331 = _84 ? _330 : _328;
    assign _332 = _145 ? _80 : _331;
    assign _340 = g_ph == _588;
    assign _337 = ~ _287;
    assign _280 = ~ g_hoff;
    assign _260 = ~ g_slip;
    assign _255 = _252[17:0];
    assign _251 = 19'b0000000000000000000;
    assign _249 = _188 + _190;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _252 <= _251;
        else
            _252 <= _249;
    end
    assign _253 = _252[18:18];
    assign _254 = ~ _253;
    assign _256 = { _254,
                    _255 };
    assign _247 = _239[17:0];
    assign _245 = _239[18:18];
    assign _246 = ~ _245;
    assign _248 = { _246,
                    _247 };
    assign _257 = _248 < _256;
    assign _242 = _239[17:0];
    assign _237 = ~ _216;
    assign _236 = ~ _235;
    assign _238 = _236 & _237;
    assign _232 = { gnd,
                    g_ph };
    assign _225 = g_ph == _588;
    assign _226 = { _225,
                    _225 };
    assign _227 = { _226,
                    _226 };
    assign _228 = { _227,
                    _227 };
    assign _229 = { _228,
                    _228 };
    assign _230 = { _229,
                    _225 };
    assign _223 = { gnd,
                    _222 };
    assign _231 = _223 | _230;
    assign _215 = ~ _214;
    assign _897 = ~ g_hoff;
    assign _894 = _176 & _165;
    assign _895 = _894 & _167;
    assign _896 = _895 ? _214 : g_hoff;
    assign _283 = _267 < g_ph;
    assign _284 = ~ _283;
    assign _222 = g_ph - _971;
    assign _879 = g_ph + _971;
    assign _880 = _287 ? _879 : g_ph;
    assign _881 = _281 ? _222 : _880;
    assign _883 = _179 ? _588 : _881;
    assign _884 = _173 ? _267 : _883;
    assign _886 = _884 + _971;
    assign _861 = 17'b00000000000000000;
    assign _862 = _858 == _861;
    assign _854 = { gnd,
                    _94 };
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _857 <= _861;
        else
            _857 <= _854;
    end
    assign _849 = 17'b00000000000000001;
    assign _848 = { gnd,
                    _94 };
    assign _850 = _848 - _849;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _853 <= _861;
        else
            _853 <= _850;
    end
    assign _86 = cfg_div_frac;
    assign _866 = { gnd,
                    _86 };
    assign _868 = _867[7:0];
    assign _869 = _864 ? _868 : _837;
    assign _870 = _834 ? _869 : _837;
    assign _872 = _125 ? _599 : _870;
    assign _87 = _872;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _837 <= _599;
        else
            _837 <= _87;
    end
    assign _865 = { gnd,
                    _837 };
    assign _867 = _865 + _866;
    assign _873 = _867[8:8];
    assign _874 = _864 ? _873 : g_extra;
    assign _875 = _834 ? _874 : g_extra;
    assign _877 = _125 ? _405 : _875;
    assign _88 = _877;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_extra <= _405;
        else
            g_extra <= _88;
    end
    assign _858 = g_extra ? _857 : _853;
    assign _844 = { gnd,
                    g_ph };
    assign _859 = _844 == _858;
    assign _286 = _261 & _285;
    assign _287 = _286 & g_hoff;
    assign _842 = ~ _287;
    assign _841 = ~ _281;
    assign _843 = _841 & _842;
    assign _860 = _843 & _859;
    assign _863 = _179 ? _862 : _860;
    assign _839 = ~ _173;
    assign _838 = ~ _146;
    assign _840 = _838 & _839;
    assign _864 = _840 & _863;
    assign _888 = _864 ? _588 : _886;
    assign _833 = ~ _146;
    assign _830 = _176 & _165;
    assign _829 = _139 | _182;
    assign _831 = _829 | _830;
    assign _832 = _831 | _366;
    assign _834 = _832 & _833;
    assign _889 = _834 ? _888 : g_ph;
    assign _891 = _125 ? _588 : _889;
    assign _89 = _891;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_ph <= _588;
        else
            g_ph <= _89;
    end
    assign _282 = g_ph < _267;
    assign _209 = _91[7:7];
    assign _208 = _91[6:6];
    assign _207 = _91[5:5];
    assign _206 = _91[4:4];
    assign _205 = _91[3:3];
    assign _204 = _91[2:2];
    assign _203 = _91[1:1];
    assign _91 = hsync;
    assign _202 = _91[0:0];
    always @* begin
        case (_112)
        0:
            _210 = _202;
        1:
            _210 = _203;
        2:
            _210 = _204;
        3:
            _210 = _205;
        4:
            _210 = _206;
        5:
            _210 = _207;
        6:
            _210 = _208;
        default:
            _210 = _209;
        endcase
    end
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _213 <= _405;
        else
            _213 <= _210;
    end
    assign _214 = _213 == _158;
    assign _234 = ~ g_hoff;
    assign _235 = _234 & _214;
    assign _285 = _235 ? _284 : _282;
    assign _276 = _239[17:0];
    assign _274 = _239[18:18];
    assign _275 = ~ _274;
    assign _277 = { _275,
                    _276 };
    assign _272 = _269[17:0];
    assign _263 = _94[15:1];
    assign _264 = { _405,
                    _263 };
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _267 <= _588;
        else
            _267 <= _264;
    end
    assign gnd = 1'b0;
    assign _269 = { gnd,
                    _267,
                    _1033 };
    assign _270 = _269[18:18];
    assign _271 = ~ _270;
    assign _273 = { _271,
                    _272 };
    assign _278 = _273 < _277;
    assign _892 = _278 | _285;
    assign _893 = _261 & _892;
    assign _898 = _893 ? _897 : _896;
    assign _899 = _173 ? _214 : _898;
    assign _901 = _125 ? _405 : _899;
    assign _92 = _901;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_hoff <= _405;
        else
            g_hoff <= _92;
    end
    assign _216 = g_hoff & _215;
    assign _233 = _216 ? _232 : _231;
    assign _239 = { _233,
                    _238,
                    vdd };
    assign _240 = _239[18:18];
    assign _241 = ~ _240;
    assign _243 = { _241,
                    _242 };
    assign _197 = _194[17:0];
    assign _190 = { _449,
                    _94 };
    assign _94 = cfg_div_int;
    assign _186 = _94[15:1];
    assign _188 = { _135,
                    _186,
                    _135 };
    assign _191 = _188 - _190;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _194 <= _251;
        else
            _194 <= _191;
    end
    assign _195 = _194[18:18];
    assign _196 = ~ _195;
    assign _198 = { _196,
                    _197 };
    assign _244 = _198 < _243;
    assign _258 = _244 & _257;
    assign _182 = g_mode == _1015;
    assign _183 = _139 | _182;
    assign _180 = _165 & _167;
    assign _184 = _180 & _183;
    assign _259 = _184 & _258;
    assign _261 = _259 & _260;
    assign _279 = _261 & _278;
    assign _281 = _279 & _280;
    assign _336 = ~ _281;
    assign _338 = _336 & _337;
    assign _341 = _338 & _340;
    assign _177 = ~ _167;
    assign _178 = _176 | _177;
    assign _179 = _165 & _178;
    assign _342 = _179 ? vdd : _341;
    assign _335 = ~ _173;
    assign _343 = _335 & _342;
    assign _344 = _146 ? _332 : _343;
    assign _368 = ~ _118;
    assign _96 = pkt_ready;
    assign _98 = pkt_tx;
    assign _176 = g_mode == _1033;
    assign _365 = _176 & _98;
    assign _366 = _365 & _96;
    assign _367 = _139 | _366;
    assign _369 = _367 & _368;
    assign _370 = _369 & _344;
    assign _919 = _370 ? _918 : g_run;
    assign _937 = _420 ? _936 : _919;
    assign _939 = _125 ? _449 : _937;
    assign _99 = _939;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_run <= _449;
        else
            g_run <= _99;
    end
    assign _378 = g_run == _32;
    assign _101 = cfg_stuff;
    assign _373 = _101 == _135;
    assign _374 = ~ _373;
    assign _379 = _374 & _378;
    assign _499 = _379 & _498;
    assign _952 = _499 ? _941 : _951;
    assign _941 = _173 ? _405 : g_slip;
    assign _953 = _420 ? _952 : _941;
    assign _955 = _125 ? _405 : _953;
    assign _102 = _955;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_slip <= _405;
        else
            g_slip <= _102;
    end
    assign _104 = cfg_code;
    assign _167 = _104 == _1040;
    assign _164 = ~ _146;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _161 <= _405;
        else
            _161 <= _158;
    end
    assign vdd = 1'b1;
    assign _106 = clear;
    assign _108 = clock;
    assign _154 = _110[7:7];
    assign _153 = _110[6:6];
    assign _152 = _110[5:5];
    assign _151 = _110[4:4];
    assign _150 = _110[3:3];
    assign _149 = _110[2:2];
    assign _148 = _110[1:1];
    assign _110 = sync1;
    assign _147 = _110[0:0];
    assign _112 = cfg_data_pin;
    always @* begin
        case (_112)
        0:
            _155 = _147;
        1:
            _155 = _148;
        2:
            _155 = _149;
        3:
            _155 = _150;
        4:
            _155 = _151;
        5:
            _155 = _152;
        6:
            _155 = _153;
        default:
            _155 = _154;
        endcase
    end
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _158 <= _405;
        else
            _158 <= _155;
    end
    assign _162 = _158 ^ _161;
    assign _163 = _118 & _162;
    assign _165 = _163 & _164;
    assign _168 = _165 & _167;
    assign _169 = _168 & _139;
    assign _173 = _169 & g_slip;
    assign _174 = ~ _173;
    assign _311 = _174 & _310;
    assign _114 = cfg_samp_lane;
    assign _145 = _118 & _114;
    assign _116 = cfg_clk_pin_en;
    assign _146 = _116 | _145;
    assign _333 = _146 ? _332 : _311;
    assign _118 = cfg_dir;
    assign _419 = _139 & _118;
    assign _420 = _419 & _333;
    assign _1019 = _420 ? _1018 : _965;
    assign _1021 = _123 ? _135 : _1019;
    assign _120 = crc_cmd;
    assign _1028 = _120 ? _1027 : _1021;
    assign _1035 = _125 ? _1034 : _1028;
    assign _1037 = _127 ? _135 : _1035;
    assign _121 = _1037;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            g_mode <= _135;
        else
            g_mode <= _121;
    end
    assign _139 = g_mode == _1040;
    assign _348 = _139 & _347;
    assign _349 = _348 & _30;
    assign _351 = _349 & _350;
    assign _355 = _351 & _354;
    assign _356 = _355 & _333;
    assign _361 = _356 & _360;
    assign _1055 = _361 ? _512 : _1053;
    assign _123 = end_;
    assign _1057 = _123 ? _512 : _1055;
    assign _125 = go;
    assign _1059 = _125 ? _512 : _1057;
    assign _127 = reset;
    assign _1061 = _127 ? _512 : _1059;
    assign _128 = _1061;
    always @(posedge _108 or posedge _106) begin
        if (_106)
            _358 <= vdd;
        else
            _358 <= _128;
    end
    assign out = _358;
    assign pop = _622;
    assign push = _619;
    assign push_data = g_byte;
    assign done_ = _182;
    assign crc_ok = _576;
    assign sync_hit = _521;
    assign error = _509;
    assign err_kind = _468;
    assign active = _465;
    assign under = _464;
    assign lost = _457;
    assign ck = _413;
    assign strobe = _346;

endmodule
