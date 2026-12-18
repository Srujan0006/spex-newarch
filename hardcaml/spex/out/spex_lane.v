module spex_lane (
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
    cfg_clk_pin_en,
    cfg_dir,
    crc_cmd,
    end_,
    go,
    reset,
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
    lost
);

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
    input cfg_clk_pin_en;
    input cfg_dir;
    input crc_cmd;
    input end_;
    input go;
    input reset;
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

    wire _374;
    wire [2:0] _367;
    wire _368;
    wire _369;
    wire _123;
    wire _112;
    wire _113;
    wire _114;
    wire _124;
    wire _370;
    wire _375;
    wire _381;
    wire _382;
    wire _383;
    wire [2:0] _433;
    wire [2:0] _434;
    wire [2:0] _403;
    wire [2:0] _402;
    wire [2:0] _404;
    wire [2:0] _405;
    wire [2:0] _435;
    wire [2:0] _437;
    wire [2:0] _439;
    wire [2:0] _4;
    reg [2:0] _401;
    wire _441;
    wire _445;
    wire _446;
    wire _444;
    wire _447;
    wire _449;
    wire _451;
    wire _6;
    reg _442;
    wire [15:0] _463;
    wire [15:0] _461;
    wire [15:0] _462;
    wire _464;
    wire _455;
    wire _465;
    wire _467;
    wire _468;
    wire _469;
    wire _470;
    wire _472;
    wire _474;
    wire _8;
    reg _454;
    wire [15:0] _11;
    wire [15:0] _13;
    wire [15:0] _515;
    wire [15:0] _516;
    wire [15:0] _517;
    wire _519;
    wire _487;
    wire _488;
    wire _490;
    wire _491;
    wire _492;
    wire _493;
    wire _495;
    wire _14;
    reg g_crc_bad;
    wire _489;
    wire _509;
    wire [5:0] _507;
    wire _508;
    wire _510;
    wire _511;
    wire _512;
    wire _513;
    wire _514;
    wire _499;
    wire _497;
    wire _496;
    wire _498;
    wire _500;
    wire _15;
    reg g_resid_chk;
    wire _520;
    wire _522;
    wire _524;
    wire _16;
    reg _506;
    wire _536;
    wire [2:0] _365;
    wire _357;
    wire g_tx_bit;
    wire _358;
    wire _359;
    wire _360;
    wire [2:0] _366;
    wire _533;
    wire _534;
    wire _531;
    wire _535;
    wire _537;
    reg _540;
    wire [2:0] _371;
    wire _372;
    wire g_rx_push;
    reg g_push_r;
    wire _541;
    wire _543;
    wire _542;
    wire _544;
    wire _572;
    wire _573;
    wire _22;
    reg _547;
    wire _941;
    wire _939;
    wire _940;
    reg _942;
    wire _943;
    wire _944;
    wire _936;
    wire [1:0] _932;
    wire _933;
    wire _930;
    wire _931;
    wire _934;
    wire _935;
    wire _937;
    wire _945;
    wire _396;
    wire _397;
    wire _390;
    wire _391;
    wire _387;
    wire _24;
    wire _384;
    wire [1:0] _116;
    wire [1:0] _925;
    wire _921;
    wire _922;
    wire _923;
    wire [1:0] _926;
    wire _914;
    wire _915;
    wire _916;
    wire _917;
    wire [1:0] _919;
    wire [1:0] _907;
    wire [2:0] _900;
    wire [2:0] _897;
    wire _893;
    wire _891;
    wire _892;
    wire _894;
    wire [2:0] _898;
    wire _889;
    wire [2:0] _901;
    wire _902;
    wire [2:0] _883;
    wire _879;
    wire _877;
    wire _878;
    wire _880;
    wire [2:0] _884;
    wire _875;
    wire [2:0] _886;
    wire _887;
    wire _903;
    wire _904;
    wire _905;
    wire _871;
    wire [5:0] _868;
    wire _869;
    wire _872;
    wire [15:0] _863;
    wire [15:0] _864;
    wire _865;
    wire _862;
    wire _866;
    wire _860;
    wire _861;
    wire _867;
    wire _873;
    wire _906;
    wire [1:0] _908;
    wire [1:0] _910;
    wire [2:0] _26;
    wire [2:0] _774;
    wire [2:0] _775;
    wire [2:0] _770;
    wire _766;
    wire _764;
    wire _765;
    wire _767;
    wire [2:0] _771;
    wire _762;
    wire [2:0] _776;
    wire [2:0] _777;
    wire [2:0] _756;
    wire [2:0] _757;
    wire [2:0] _752;
    wire _568;
    wire _567;
    wire _566;
    wire _565;
    wire _564;
    wire _563;
    wire _562;
    wire _558;
    wire _557;
    wire _556;
    wire _555;
    wire _554;
    wire _553;
    wire _552;
    wire [7:0] _548;
    wire [7:0] _28;
    wire _30;
    wire [7:0] _549;
    wire [7:0] _526;
    wire [6:0] _580;
    wire [7:0] _581;
    wire [6:0] _578;
    wire [7:0] _579;
    wire [7:0] _582;
    wire [7:0] _583;
    wire [7:0] _584;
    wire [7:0] _585;
    wire [7:0] _586;
    wire [7:0] _574;
    wire [7:0] _575;
    wire [7:0] _576;
    wire [7:0] _577;
    wire [7:0] _587;
    wire [7:0] _31;
    reg [7:0] g_byte;
    wire _379;
    wire _376;
    wire _377;
    wire _380;
    wire [7:0] _550;
    wire _551;
    wire [7:0] _559;
    wire _33;
    wire [7:0] _560;
    wire _561;
    wire [2:0] _595;
    wire [5:0] _329;
    wire _330;
    wire _331;
    wire [9:0] _326;
    wire [9:0] _325;
    wire _327;
    wire _328;
    wire _332;
    wire _333;
    wire [2:0] _596;
    wire [2:0] _597;
    wire [2:0] _598;
    wire [2:0] _599;
    wire [2:0] _589;
    wire [2:0] _590;
    wire [2:0] _591;
    wire [2:0] _592;
    wire [2:0] _593;
    wire [2:0] _600;
    wire [2:0] _602;
    wire [2:0] _34;
    reg [2:0] g_bitpos;
    reg _569;
    wire _36;
    wire [31:0] _483;
    wire [31:0] _38;
    wire [30:0] _653;
    wire [31:0] _655;
    wire _646;
    wire _647;
    wire [31:0] _649;
    wire [30:0] _643;
    wire [31:0] _645;
    wire [31:0] _650;
    wire [5:0] _639;
    wire _640;
    wire _641;
    wire [9:0] _634;
    wire _636;
    wire _637;
    wire _633;
    wire _638;
    wire _642;
    wire [31:0] _651;
    wire [31:0] _652;
    wire [5:0] _40;
    wire [5:0] _610;
    wire [5:0] _611;
    wire [5:0] _612;
    wire [5:0] _613;
    wire [5:0] _604;
    wire [5:0] _605;
    wire [5:0] _606;
    wire [5:0] _607;
    wire [5:0] _608;
    wire [5:0] _614;
    wire [5:0] _615;
    wire [5:0] _617;
    wire [5:0] _41;
    reg [5:0] g_left;
    wire _353;
    wire _354;
    wire _479;
    wire _478;
    wire _480;
    wire _481;
    wire [31:0] _656;
    wire [31:0] _657;
    wire [31:0] _658;
    wire [31:0] _43;
    wire _624;
    wire _625;
    wire [31:0] _627;
    wire [30:0] _621;
    wire [31:0] _623;
    wire [31:0] _628;
    wire [30:0] _618;
    wire [31:0] _620;
    wire [31:0] _629;
    wire [31:0] _630;
    wire [31:0] _631;
    wire [31:0] _632;
    wire [31:0] _659;
    wire [31:0] _660;
    wire [31:0] _662;
    wire [31:0] _44;
    reg [31:0] g_crc;
    wire _485;
    wire _486;
    wire [7:0] _678;
    wire [7:0] _679;
    wire [7:0] _45;
    reg [7:0] g_lim;
    wire [15:0] _321;
    wire [15:0] _47;
    wire [14:0] _459;
    wire [15:0] _460;
    wire [15:0] _680;
    wire [15:0] _681;
    wire [15:0] _682;
    wire [15:0] _684;
    wire [15:0] _48;
    reg [15:0] g_sr;
    wire [3:0] _670;
    wire [3:0] _50;
    wire _671;
    wire [3:0] _672;
    wire [7:0] _674;
    wire [5:0] _52;
    wire [7:0] _668;
    wire [7:0] _675;
    wire [15:0] _676;
    wire _677;
    wire _705;
    wire [5:0] _54;
    wire [5:0] _691;
    wire _692;
    wire [9:0] _687;
    wire _689;
    wire _56;
    wire _685;
    wire _58;
    wire _686;
    wire _690;
    wire _693;
    wire _695;
    wire _696;
    wire _697;
    wire _698;
    wire _699;
    wire _701;
    wire _703;
    wire _59;
    reg g_len_cap;
    wire _706;
    wire _708;
    wire _60;
    reg g_len_known;
    wire [15:0] _322;
    wire [15:0] _736;
    wire _310;
    wire _324;
    wire [15:0] _737;
    wire _309;
    wire [15:0] _738;
    wire _711;
    wire _709;
    wire _710;
    wire _712;
    wire _714;
    wire _61;
    reg g_last;
    wire _428;
    wire _425;
    wire _429;
    wire _716;
    wire _717;
    wire _718;
    wire _720;
    wire _62;
    reg g_prev;
    wire _422;
    wire _721;
    wire _722;
    wire _63;
    reg _418;
    wire _414;
    wire _724;
    wire _726;
    wire _728;
    wire _64;
    reg _412;
    wire _408;
    wire _409;
    wire _413;
    wire _415;
    wire _419;
    wire _407;
    wire _423;
    wire _430;
    wire _431;
    wire _432;
    wire [15:0] _739;
    wire [15:0] _730;
    wire [15:0] _731;
    wire [15:0] _732;
    wire [15:0] _733;
    wire [15:0] _734;
    wire [15:0] _740;
    wire [15:0] _742;
    wire [15:0] _65;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _570;
    wire _571;
    wire _748;
    wire _746;
    wire _747;
    wire _749;
    wire [2:0] _753;
    wire _744;
    wire [2:0] _758;
    wire [2:0] _759;
    wire [2:0] _760;
    wire [2:0] _778;
    wire [2:0] _780;
    wire [2:0] _66;
    reg [2:0] g_run;
    wire _307;
    wire [1:0] _68;
    wire _302;
    wire _303;
    wire _308;
    wire _348;
    wire _355;
    wire [1:0] _856;
    wire _850;
    wire [1:0] _852;
    wire [1:0] _854;
    wire _343;
    wire _340;
    wire _339;
    wire _341;
    wire _344;
    wire _345;
    wire _346;
    wire _337;
    wire _336;
    wire _338;
    wire _347;
    wire [1:0] _857;
    wire [1:0] _859;
    wire _296;
    wire _297;
    reg _293;
    wire _294;
    wire _286;
    wire _285;
    wire _284;
    wire _283;
    wire _282;
    wire _281;
    wire _280;
    wire _279;
    wire [2:0] _70;
    reg _287;
    reg _290;
    wire _295;
    wire _72;
    wire _298;
    wire _277;
    wire _274;
    wire [13:0] _265;
    wire [15:0] _266;
    wire [14:0] _262;
    wire [15:0] _263;
    wire [15:0] _267;
    wire [14:0] _259;
    wire [15:0] _260;
    wire _257;
    wire [15:0] _268;
    reg [15:0] _271;
    wire _272;
    wire _256;
    wire _273;
    wire _248;
    wire [17:0] _225;
    wire [18:0] _221;
    wire [18:0] _219;
    reg [18:0] _222;
    wire _223;
    wire _224;
    wire [18:0] _226;
    wire [17:0] _217;
    wire _215;
    wire _216;
    wire [18:0] _218;
    wire _227;
    wire [17:0] _212;
    wire _207;
    wire _206;
    wire _208;
    wire [16:0] _202;
    wire _195;
    wire [1:0] _196;
    wire [3:0] _197;
    wire [7:0] _198;
    wire [15:0] _199;
    wire [16:0] _200;
    wire [16:0] _193;
    wire [16:0] _201;
    wire _185;
    wire _846;
    wire _843;
    wire _844;
    wire _845;
    wire _251;
    wire _252;
    wire [15:0] _192;
    wire [15:0] _829;
    wire [15:0] _830;
    wire [15:0] _831;
    wire [15:0] _833;
    wire [15:0] _835;
    wire [16:0] _811;
    wire _812;
    wire [16:0] _804;
    reg [16:0] _807;
    wire [16:0] _799;
    wire [16:0] _798;
    wire [16:0] _800;
    reg [16:0] _803;
    wire [7:0] _74;
    wire [8:0] _816;
    wire [7:0] _818;
    wire [7:0] _819;
    wire [7:0] _820;
    wire [7:0] _822;
    wire [7:0] _75;
    reg [7:0] _789;
    wire [8:0] _815;
    wire [8:0] _817;
    wire _823;
    wire _824;
    wire _825;
    wire _827;
    wire _76;
    reg g_extra;
    wire [16:0] _808;
    wire [16:0] _794;
    wire _809;
    wire _254;
    wire _255;
    wire _792;
    wire _791;
    wire _793;
    wire _810;
    wire _813;
    wire _790;
    wire _814;
    wire [15:0] _837;
    wire _785;
    wire _78;
    wire _80;
    wire _334;
    wire _335;
    wire _782;
    wire _781;
    wire _783;
    wire _784;
    wire _786;
    wire [15:0] _838;
    wire [15:0] _840;
    wire [15:0] _81;
    reg [15:0] g_ph;
    wire _250;
    wire _179;
    wire _178;
    wire _177;
    wire _176;
    wire _175;
    wire _174;
    wire _173;
    wire [7:0] _83;
    wire _172;
    reg _180;
    reg _183;
    wire _184;
    wire _204;
    wire _205;
    wire _253;
    wire [17:0] _244;
    wire _242;
    wire _243;
    wire [18:0] _245;
    wire [17:0] _240;
    wire [14:0] _231;
    wire [15:0] _232;
    reg [15:0] _235;
    wire gnd;
    wire [18:0] _237;
    wire _238;
    wire _239;
    wire [18:0] _241;
    wire _246;
    wire _841;
    wire _842;
    wire _847;
    wire _849;
    wire _84;
    reg g_hoff;
    wire _186;
    wire [16:0] _203;
    wire [18:0] _209;
    wire _210;
    wire _211;
    wire [18:0] _213;
    wire [17:0] _167;
    wire [18:0] _160;
    wire [15:0] _86;
    wire [14:0] _156;
    wire [18:0] _158;
    wire [18:0] _161;
    reg [18:0] _164;
    wire _165;
    wire _166;
    wire [18:0] _168;
    wire _214;
    wire _228;
    wire _122;
    wire _153;
    wire _152;
    wire _154;
    wire _229;
    wire _247;
    wire _249;
    wire _275;
    wire [1:0] _88;
    wire _148;
    wire _149;
    wire _146;
    wire _150;
    wire _143;
    reg _140;
    wire vdd;
    wire _90;
    wire _92;
    wire _133;
    wire _132;
    wire _131;
    wire _130;
    wire _129;
    wire _128;
    wire _127;
    wire [7:0] _94;
    wire _126;
    wire [2:0] _96;
    reg _134;
    reg _137;
    wire _141;
    wire _142;
    wire _144;
    wire _151;
    wire _278;
    wire _98;
    wire _299;
    wire _100;
    wire _125;
    wire _300;
    wire [1:0] _911;
    wire [1:0] _913;
    wire _102;
    wire [1:0] _920;
    wire [1:0] _927;
    wire [1:0] _929;
    wire [1:0] _103;
    reg [1:0] g_mode;
    wire _120;
    wire _385;
    wire _386;
    wire _388;
    wire _392;
    wire _393;
    wire _398;
    wire _947;
    wire _105;
    wire _949;
    wire _107;
    wire _951;
    wire _109;
    wire _953;
    wire _110;
    reg _395;
    assign _374 = ~ g_rx_push;
    assign _367 = 3'b000;
    assign _368 = _366 == _367;
    assign _369 = ~ _368;
    assign _123 = _120 | _122;
    assign _112 = ~ _105;
    assign _113 = _109 & _112;
    assign _114 = _113 & _100;
    assign _124 = _114 & _123;
    assign _370 = _124 & _369;
    assign _375 = _370 & _374;
    assign _381 = _347 & _380;
    assign _382 = _381 & _30;
    assign _383 = _146 | _120;
    assign _433 = 3'b001;
    assign _434 = _432 ? _433 : _405;
    assign _403 = 3'b100;
    assign _402 = 3'b010;
    assign _404 = _395 ? _403 : _402;
    assign _405 = _398 ? _404 : _401;
    assign _435 = _300 ? _434 : _405;
    assign _437 = _107 ? _367 : _435;
    assign _439 = _109 ? _367 : _437;
    assign _4 = _439;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _401 <= _367;
        else
            _401 <= _4;
    end
    assign _441 = 1'b0;
    assign _445 = 1'b1;
    assign _446 = _432 ? _445 : _444;
    assign _444 = _398 ? _445 : _442;
    assign _447 = _300 ? _446 : _444;
    assign _449 = _107 ? _441 : _447;
    assign _451 = _109 ? _441 : _449;
    assign _6 = _451;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _442 <= _441;
        else
            _442 <= _6;
    end
    assign _463 = 16'b0000000000000000;
    assign _461 = _460 ^ _13;
    assign _462 = _461 & _11;
    assign _464 = _462 == _463;
    assign _455 = ~ _56;
    assign _465 = _455 & _464;
    assign _467 = _465 ? _445 : _454;
    assign _468 = _309 ? _467 : _454;
    assign _469 = _432 ? _454 : _468;
    assign _470 = _300 ? _469 : _454;
    assign _472 = _107 ? _441 : _470;
    assign _474 = _109 ? _441 : _472;
    assign _8 = _474;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _454 <= _441;
        else
            _454 <= _8;
    end
    assign _11 = cfg_sync_mask;
    assign _13 = cfg_sync;
    assign _515 = g_crc[31:16];
    assign _516 = _515 ^ _13;
    assign _517 = _516 & _11;
    assign _519 = _517 == _463;
    assign _487 = _423 == _486;
    assign _488 = ~ _487;
    assign _490 = _481 ? _489 : g_crc_bad;
    assign _491 = _309 ? _490 : g_crc_bad;
    assign _492 = _432 ? g_crc_bad : _491;
    assign _493 = _300 ? _492 : g_crc_bad;
    assign _495 = _107 ? _441 : _493;
    assign _14 = _495;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_crc_bad <= _441;
        else
            g_crc_bad <= _14;
    end
    assign _489 = g_crc_bad | _488;
    assign _509 = ~ _489;
    assign _507 = 6'b000001;
    assign _508 = g_left == _507;
    assign _510 = _508 ? _509 : _506;
    assign _511 = _481 ? _510 : _506;
    assign _512 = _309 ? _511 : _506;
    assign _513 = _432 ? _506 : _512;
    assign _514 = _300 ? _513 : _506;
    assign _499 = ~ _109;
    assign _497 = ~ _107;
    assign _496 = g_rx_push & _56;
    assign _498 = _496 & _497;
    assign _500 = _498 & _499;
    assign _15 = _500;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_resid_chk <= _441;
        else
            g_resid_chk <= _15;
    end
    assign _520 = g_resid_chk ? _519 : _514;
    assign _522 = _107 ? _441 : _520;
    assign _524 = _109 ? _441 : _522;
    assign _16 = _524;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _506 <= _441;
        else
            _506 <= _16;
    end
    assign _536 = ~ g_rx_push;
    assign _365 = g_bitpos + _433;
    assign _357 = ~ _308;
    assign g_tx_bit = _347 & _355;
    assign _358 = g_tx_bit & _357;
    assign _359 = _358 & g_data_left;
    assign _360 = _333 | _359;
    assign _366 = _360 ? _365 : g_bitpos;
    assign _533 = _366 == _367;
    assign _534 = ~ _533;
    assign _531 = _105 & _100;
    assign _535 = _531 & _534;
    assign _537 = _535 & _536;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _540 <= _441;
        else
            _540 <= _537;
    end
    assign _371 = 3'b111;
    assign _372 = g_bitpos == _371;
    assign g_rx_push = _333 & _372;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_push_r <= _441;
        else
            g_push_r <= g_rx_push;
    end
    assign _541 = g_push_r | _540;
    assign _543 = ~ _30;
    assign _542 = _347 & _380;
    assign _544 = _542 & _543;
    assign _572 = _355 ? _571 : _547;
    assign _573 = _347 ? _572 : _547;
    assign _22 = _573;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _547 <= _441;
        else
            _547 <= _22;
    end
    assign _941 = ~ _571;
    assign _939 = ~ _395;
    assign _940 = _571 ? _395 : _939;
    always @* begin
        case (_88)
        0:
            _942 = _571;
        1:
            _942 = _940;
        2:
            _942 = _941;
        default:
            _942 = _571;
        endcase
    end
    assign _943 = _355 ? _942 : _445;
    assign _944 = _347 ? _943 : _395;
    assign _936 = ~ _346;
    assign _932 = 2'b10;
    assign _933 = _88 == _932;
    assign _930 = ~ _100;
    assign _931 = _120 & _930;
    assign _934 = _931 & _933;
    assign _935 = _934 & _299;
    assign _937 = _935 & _936;
    assign _945 = _937 ? _547 : _944;
    assign _396 = _137 == _395;
    assign _397 = ~ _396;
    assign _390 = _88 == _932;
    assign _391 = ~ _390;
    assign _387 = ~ _98;
    assign _24 = cfg_readback;
    assign _384 = ~ _100;
    assign _116 = 2'b00;
    assign _925 = 2'b01;
    assign _921 = ~ _98;
    assign _922 = _100 & _921;
    assign _923 = _922 | _80;
    assign _926 = _923 ? _925 : _932;
    assign _914 = ~ _355;
    assign _915 = _347 & _914;
    assign _916 = _122 | _915;
    assign _917 = _916 | _906;
    assign _919 = _917 ? _932 : _913;
    assign _907 = 2'b11;
    assign _900 = g_run + _433;
    assign _897 = g_run + _433;
    assign _893 = vdd == g_last;
    assign _891 = g_run == _367;
    assign _892 = ~ _891;
    assign _894 = _892 & _893;
    assign _898 = _894 ? _897 : _433;
    assign _889 = _68 == _932;
    assign _901 = _889 ? _900 : _898;
    assign _902 = _901 == _26;
    assign _883 = g_run + _433;
    assign _879 = gnd == g_last;
    assign _877 = g_run == _367;
    assign _878 = ~ _877;
    assign _880 = _878 & _879;
    assign _884 = _880 ? _883 : _433;
    assign _875 = _68 == _932;
    assign _886 = _875 ? _367 : _884;
    assign _887 = _886 == _26;
    assign _903 = _423 ? _902 : _887;
    assign _904 = _303 & _903;
    assign _905 = ~ _904;
    assign _871 = g_left == _507;
    assign _868 = 6'b000000;
    assign _869 = g_left == _868;
    assign _872 = _481 ? _871 : _869;
    assign _863 = 16'b0000000000000001;
    assign _864 = g_cnt + _863;
    assign _865 = _864 == _322;
    assign _862 = g_cnt == _322;
    assign _866 = _324 ? _865 : _862;
    assign _860 = ~ _432;
    assign _861 = _300 & _860;
    assign _867 = _861 & _866;
    assign _873 = _867 & _872;
    assign _906 = _873 & _905;
    assign _908 = _906 ? _907 : _859;
    assign _910 = _432 ? _116 : _908;
    assign _26 = cfg_stuff_len;
    assign _774 = g_run + _433;
    assign _775 = _423 ? _774 : _367;
    assign _770 = g_run + _433;
    assign _766 = _423 == g_last;
    assign _764 = g_run == _367;
    assign _765 = ~ _764;
    assign _767 = _765 & _766;
    assign _771 = _767 ? _770 : _433;
    assign _762 = _68 == _932;
    assign _776 = _762 ? _775 : _771;
    assign _777 = _432 ? _760 : _776;
    assign _756 = g_run + _433;
    assign _757 = _571 ? _756 : _367;
    assign _752 = g_run + _433;
    assign _568 = _560[7:7];
    assign _567 = _560[6:6];
    assign _566 = _560[5:5];
    assign _565 = _560[4:4];
    assign _564 = _560[3:3];
    assign _563 = _560[2:2];
    assign _562 = _560[1:1];
    assign _558 = _550[7:7];
    assign _557 = _550[6:6];
    assign _556 = _550[5:5];
    assign _555 = _550[4:4];
    assign _554 = _550[3:3];
    assign _553 = _550[2:2];
    assign _552 = _550[1:1];
    assign _548 = 8'b11111111;
    assign _28 = tx_head;
    assign _30 = tx_empty;
    assign _549 = _30 ? _548 : _28;
    assign _526 = 8'b00000000;
    assign _580 = g_byte[7:1];
    assign _581 = { _423,
                    _580 };
    assign _578 = g_byte[6:0];
    assign _579 = { _578,
                    _423 };
    assign _582 = _33 ? _581 : _579;
    assign _583 = _333 ? _582 : _577;
    assign _584 = _324 ? _583 : _577;
    assign _585 = _309 ? _584 : _577;
    assign _586 = _432 ? _577 : _585;
    assign _574 = g_data_left ? _550 : g_byte;
    assign _575 = _308 ? g_byte : _574;
    assign _576 = _355 ? _575 : g_byte;
    assign _577 = _347 ? _576 : g_byte;
    assign _587 = _300 ? _586 : _577;
    assign _31 = _587;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_byte <= _526;
        else
            g_byte <= _31;
    end
    assign _379 = g_bitpos == _367;
    assign _376 = ~ _308;
    assign _377 = _376 & g_data_left;
    assign _380 = _377 & _379;
    assign _550 = _380 ? _549 : g_byte;
    assign _551 = _550[0:0];
    assign _559 = { _551,
                    _552,
                    _553,
                    _554,
                    _555,
                    _556,
                    _557,
                    _558 };
    assign _33 = cfg_lsb_first;
    assign _560 = _33 ? _550 : _559;
    assign _561 = _560[0:0];
    assign _595 = g_bitpos + _433;
    assign _329 = g_cnt[5:0];
    assign _330 = _329 < _52;
    assign _331 = ~ _330;
    assign _326 = 10'b0000000000;
    assign _325 = g_cnt[15:6];
    assign _327 = _325 == _326;
    assign _328 = ~ _327;
    assign _332 = _328 | _331;
    assign _333 = _324 & _332;
    assign _596 = _333 ? _595 : _593;
    assign _597 = _324 ? _596 : _593;
    assign _598 = _309 ? _597 : _593;
    assign _599 = _432 ? _593 : _598;
    assign _589 = g_bitpos + _433;
    assign _590 = g_data_left ? _589 : g_bitpos;
    assign _591 = _308 ? g_bitpos : _590;
    assign _592 = _355 ? _591 : g_bitpos;
    assign _593 = _347 ? _592 : g_bitpos;
    assign _600 = _300 ? _599 : _593;
    assign _602 = _107 ? _367 : _600;
    assign _34 = _602;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_bitpos <= _367;
        else
            g_bitpos <= _34;
    end
    always @* begin
        case (g_bitpos)
        0:
            _569 = _561;
        1:
            _569 = _562;
        2:
            _569 = _563;
        3:
            _569 = _564;
        4:
            _569 = _565;
        5:
            _569 = _566;
        6:
            _569 = _567;
        default:
            _569 = _568;
        endcase
    end
    assign _36 = cfg_crc_inv;
    assign _483 = 32'b00000000000000000000000000000000;
    assign _38 = cfg_init;
    assign _653 = g_crc[30:0];
    assign _655 = { _653,
                    _441 };
    assign _646 = g_crc[31:31];
    assign _647 = _423 ^ _646;
    assign _649 = _647 ? _43 : _483;
    assign _643 = g_crc[30:0];
    assign _645 = { _643,
                    _441 };
    assign _650 = _645 ^ _649;
    assign _639 = g_cnt[5:0];
    assign _640 = _639 < _54;
    assign _641 = ~ _640;
    assign _634 = g_cnt[15:6];
    assign _636 = _634 == _326;
    assign _637 = ~ _636;
    assign _633 = ~ _56;
    assign _638 = _633 | _637;
    assign _642 = _638 | _641;
    assign _651 = _642 ? _650 : _632;
    assign _652 = _324 ? _651 : _632;
    assign _40 = cfg_crc_width;
    assign _610 = g_left - _507;
    assign _611 = _481 ? _610 : _608;
    assign _612 = _309 ? _611 : _608;
    assign _613 = _432 ? _608 : _612;
    assign _604 = g_left - _507;
    assign _605 = g_data_left ? g_left : _604;
    assign _606 = _308 ? g_left : _605;
    assign _607 = _355 ? _606 : g_left;
    assign _608 = _347 ? _607 : g_left;
    assign _614 = _300 ? _613 : _608;
    assign _615 = _102 ? _40 : _614;
    assign _617 = _107 ? _868 : _615;
    assign _41 = _617;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_left <= _868;
        else
            g_left <= _41;
    end
    assign _353 = g_left == _868;
    assign _354 = ~ _353;
    assign _479 = ~ g_data_left;
    assign _478 = _300 & _309;
    assign _480 = _478 & _479;
    assign _481 = _480 & _354;
    assign _656 = _481 ? _655 : _652;
    assign _657 = _309 ? _656 : _632;
    assign _658 = _432 ? _632 : _657;
    assign _43 = cfg_poly;
    assign _624 = g_crc[31:31];
    assign _625 = _571 ^ _624;
    assign _627 = _625 ? _43 : _483;
    assign _621 = g_crc[30:0];
    assign _623 = { _621,
                    _441 };
    assign _628 = _623 ^ _627;
    assign _618 = g_crc[30:0];
    assign _620 = { _618,
                    _441 };
    assign _629 = g_data_left ? _628 : _620;
    assign _630 = _308 ? g_crc : _629;
    assign _631 = _355 ? _630 : g_crc;
    assign _632 = _347 ? _631 : g_crc;
    assign _659 = _300 ? _658 : _632;
    assign _660 = _107 ? _38 : _659;
    assign _662 = _109 ? _483 : _660;
    assign _44 = _662;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_crc <= _483;
        else
            g_crc <= _44;
    end
    assign _485 = g_crc[31:31];
    assign _486 = _485 ^ _36;
    assign _678 = _677 ? _675 : g_lim;
    assign _679 = g_len_cap ? _678 : g_lim;
    assign _45 = _679;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_lim <= _526;
        else
            g_lim <= _45;
    end
    assign _321 = { _526,
                    g_lim };
    assign _47 = cfg_frame_bits;
    assign _459 = g_sr[14:0];
    assign _460 = { _459,
                    _423 };
    assign _680 = _309 ? _460 : g_sr;
    assign _681 = _432 ? g_sr : _680;
    assign _682 = _300 ? _681 : g_sr;
    assign _684 = _107 ? _463 : _682;
    assign _48 = _684;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_sr <= _463;
        else
            g_sr <= _48;
    end
    assign _670 = g_sr[3:0];
    assign _50 = cfg_len_max;
    assign _671 = _50 < _670;
    assign _672 = _671 ? _50 : _670;
    assign _674 = { _441,
                    _672,
                    _367 };
    assign _52 = cfg_skip;
    assign _668 = { _116,
                    _52 };
    assign _675 = _668 + _674;
    assign _676 = { _526,
                    _675 };
    assign _677 = _676 < _47;
    assign _705 = _677 ? _445 : g_len_known;
    assign _54 = cfg_len_pos;
    assign _691 = g_cnt[5:0];
    assign _692 = _691 == _54;
    assign _687 = g_cnt[15:6];
    assign _689 = _687 == _326;
    assign _56 = cfg_crc_resid;
    assign _685 = ~ _56;
    assign _58 = cfg_len_en;
    assign _686 = _58 & _685;
    assign _690 = _686 & _689;
    assign _693 = _690 & _692;
    assign _695 = _693 ? _445 : g_len_cap;
    assign _696 = _324 ? _695 : g_len_cap;
    assign _697 = _309 ? _696 : g_len_cap;
    assign _698 = _432 ? g_len_cap : _697;
    assign _699 = _300 ? _698 : g_len_cap;
    assign _701 = g_len_cap ? _441 : _699;
    assign _703 = _107 ? _441 : _701;
    assign _59 = _703;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_len_cap <= _441;
        else
            g_len_cap <= _59;
    end
    assign _706 = g_len_cap ? _705 : g_len_known;
    assign _708 = _107 ? _441 : _706;
    assign _60 = _708;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_len_known <= _441;
        else
            g_len_known <= _60;
    end
    assign _322 = g_len_known ? _321 : _47;
    assign _736 = g_cnt + _863;
    assign _310 = _300 & _309;
    assign _324 = _310 & g_data_left;
    assign _737 = _324 ? _736 : _734;
    assign _309 = ~ _308;
    assign _738 = _309 ? _737 : _734;
    assign _711 = _432 ? _710 : _423;
    assign _709 = _355 ? _571 : g_last;
    assign _710 = _347 ? _709 : g_last;
    assign _712 = _300 ? _711 : _710;
    assign _714 = _107 ? _445 : _712;
    assign _61 = _714;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_last <= vdd;
        else
            g_last <= _61;
    end
    assign _428 = ~ g_last;
    assign _425 = _68 == _925;
    assign _429 = _425 ? _428 : gnd;
    assign _716 = _88 == _925;
    assign _717 = _716 ? _137 : g_prev;
    assign _718 = _300 ? _717 : g_prev;
    assign _720 = _107 ? _445 : _718;
    assign _62 = _720;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_prev <= vdd;
        else
            g_prev <= _62;
    end
    assign _422 = _137 == g_prev;
    assign _721 = _229 ? _137 : _418;
    assign _722 = _300 ? _418 : _721;
    assign _63 = _722;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _418 <= _441;
        else
            _418 <= _63;
    end
    assign _414 = ~ _229;
    assign _724 = _229 ? _445 : _412;
    assign _726 = _300 ? _441 : _724;
    assign _728 = _107 ? _441 : _726;
    assign _64 = _728;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _412 <= _441;
        else
            _412 <= _64;
    end
    assign _408 = ~ _98;
    assign _409 = _148 & _408;
    assign _413 = _409 & _412;
    assign _415 = _413 & _414;
    assign _419 = _415 ? _418 : _137;
    assign _407 = _88 == _925;
    assign _423 = _407 ? _422 : _419;
    assign _430 = _423 == _429;
    assign _431 = ~ _430;
    assign _432 = _308 & _431;
    assign _739 = _432 ? _734 : _738;
    assign _730 = g_cnt + _863;
    assign _731 = g_data_left ? _730 : g_cnt;
    assign _732 = _308 ? g_cnt : _731;
    assign _733 = _355 ? _732 : g_cnt;
    assign _734 = _347 ? _733 : g_cnt;
    assign _740 = _300 ? _739 : _734;
    assign _742 = _107 ? _463 : _740;
    assign _65 = _742;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_cnt <= _463;
        else
            g_cnt <= _65;
    end
    assign g_data_left = g_cnt < _322;
    assign _570 = g_data_left ? _569 : _486;
    assign _571 = _308 ? _429 : _570;
    assign _748 = _571 == g_last;
    assign _746 = g_run == _367;
    assign _747 = ~ _746;
    assign _749 = _747 & _748;
    assign _753 = _749 ? _752 : _433;
    assign _744 = _68 == _932;
    assign _758 = _744 ? _757 : _753;
    assign _759 = _355 ? _758 : g_run;
    assign _760 = _347 ? _759 : g_run;
    assign _778 = _300 ? _777 : _760;
    assign _780 = _107 ? _367 : _778;
    assign _66 = _780;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_run <= _367;
        else
            g_run <= _66;
    end
    assign _307 = g_run == _26;
    assign _68 = cfg_stuff;
    assign _302 = _68 == _116;
    assign _303 = ~ _302;
    assign _308 = _303 & _307;
    assign _348 = _308 | g_data_left;
    assign _355 = _348 | _354;
    assign _856 = _355 ? _854 : _907;
    assign _850 = _146 & _144;
    assign _852 = _850 ? _932 : g_mode;
    assign _854 = _335 ? _932 : _852;
    assign _343 = g_ph == _463;
    assign _340 = ~ _255;
    assign _339 = ~ _249;
    assign _341 = _339 & _340;
    assign _344 = _341 & _343;
    assign _345 = _151 ? vdd : _344;
    assign _346 = _98 ? _298 : _345;
    assign _337 = ~ _100;
    assign _336 = _120 | _335;
    assign _338 = _336 & _337;
    assign _347 = _338 & _346;
    assign _857 = _347 ? _856 : _854;
    assign _859 = _398 ? _116 : _857;
    assign _296 = ~ _290;
    assign _297 = _293 & _296;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _293 <= _441;
        else
            _293 <= _290;
    end
    assign _294 = ~ _293;
    assign _286 = _94[7:7];
    assign _285 = _94[6:6];
    assign _284 = _94[5:5];
    assign _283 = _94[4:4];
    assign _282 = _94[3:3];
    assign _281 = _94[2:2];
    assign _280 = _94[1:1];
    assign _279 = _94[0:0];
    assign _70 = cfg_clk_pin;
    always @* begin
        case (_70)
        0:
            _287 = _279;
        1:
            _287 = _280;
        2:
            _287 = _281;
        3:
            _287 = _282;
        4:
            _287 = _283;
        5:
            _287 = _284;
        6:
            _287 = _285;
        default:
            _287 = _286;
        endcase
    end
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _290 <= _441;
        else
            _290 <= _287;
    end
    assign _295 = _290 & _294;
    assign _72 = cfg_clk_edge;
    assign _298 = _72 ? _297 : _295;
    assign _277 = _271 == _463;
    assign _274 = _192 == _271;
    assign _265 = _86[15:2];
    assign _266 = { _116,
                    _265 };
    assign _262 = _86[15:1];
    assign _263 = { _441,
                    _262 };
    assign _267 = _263 + _266;
    assign _259 = _86[15:1];
    assign _260 = { _441,
                    _259 };
    assign _257 = _100 & _148;
    assign _268 = _257 ? _267 : _260;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _271 <= _463;
        else
            _271 <= _268;
    end
    assign _272 = g_ph == _271;
    assign _256 = ~ _255;
    assign _273 = _256 & _272;
    assign _248 = ~ g_hoff;
    assign _225 = _222[17:0];
    assign _221 = 19'b0000000000000000000;
    assign _219 = _158 + _160;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _222 <= _221;
        else
            _222 <= _219;
    end
    assign _223 = _222[18:18];
    assign _224 = ~ _223;
    assign _226 = { _224,
                    _225 };
    assign _217 = _209[17:0];
    assign _215 = _209[18:18];
    assign _216 = ~ _215;
    assign _218 = { _216,
                    _217 };
    assign _227 = _218 < _226;
    assign _212 = _209[17:0];
    assign _207 = ~ _186;
    assign _206 = ~ _205;
    assign _208 = _206 & _207;
    assign _202 = { gnd,
                    g_ph };
    assign _195 = g_ph == _463;
    assign _196 = { _195,
                    _195 };
    assign _197 = { _196,
                    _196 };
    assign _198 = { _197,
                    _197 };
    assign _199 = { _198,
                    _198 };
    assign _200 = { _199,
                    _195 };
    assign _193 = { gnd,
                    _192 };
    assign _201 = _193 | _200;
    assign _185 = ~ _184;
    assign _846 = ~ g_hoff;
    assign _843 = _146 & _144;
    assign _844 = _843 & _148;
    assign _845 = _844 ? _184 : g_hoff;
    assign _251 = _235 < g_ph;
    assign _252 = ~ _251;
    assign _192 = g_ph - _863;
    assign _829 = g_ph + _863;
    assign _830 = _255 ? _829 : g_ph;
    assign _831 = _249 ? _192 : _830;
    assign _833 = _151 ? _463 : _831;
    assign _835 = _833 + _863;
    assign _811 = 17'b00000000000000000;
    assign _812 = _808 == _811;
    assign _804 = { gnd,
                    _86 };
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _807 <= _811;
        else
            _807 <= _804;
    end
    assign _799 = 17'b00000000000000001;
    assign _798 = { gnd,
                    _86 };
    assign _800 = _798 - _799;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _803 <= _811;
        else
            _803 <= _800;
    end
    assign _74 = cfg_div_frac;
    assign _816 = { gnd,
                    _74 };
    assign _818 = _817[7:0];
    assign _819 = _814 ? _818 : _789;
    assign _820 = _786 ? _819 : _789;
    assign _822 = _107 ? _526 : _820;
    assign _75 = _822;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _789 <= _526;
        else
            _789 <= _75;
    end
    assign _815 = { gnd,
                    _789 };
    assign _817 = _815 + _816;
    assign _823 = _817[8:8];
    assign _824 = _814 ? _823 : g_extra;
    assign _825 = _786 ? _824 : g_extra;
    assign _827 = _107 ? _441 : _825;
    assign _76 = _827;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_extra <= _441;
        else
            g_extra <= _76;
    end
    assign _808 = g_extra ? _807 : _803;
    assign _794 = { gnd,
                    g_ph };
    assign _809 = _794 == _808;
    assign _254 = _229 & _253;
    assign _255 = _254 & g_hoff;
    assign _792 = ~ _255;
    assign _791 = ~ _249;
    assign _793 = _791 & _792;
    assign _810 = _793 & _809;
    assign _813 = _151 ? _812 : _810;
    assign _790 = ~ _98;
    assign _814 = _790 & _813;
    assign _837 = _814 ? _463 : _835;
    assign _785 = ~ _98;
    assign _78 = pkt_ready;
    assign _80 = pkt_tx;
    assign _334 = _146 & _80;
    assign _335 = _334 & _78;
    assign _782 = _146 & _144;
    assign _781 = _120 | _122;
    assign _783 = _781 | _782;
    assign _784 = _783 | _335;
    assign _786 = _784 & _785;
    assign _838 = _786 ? _837 : g_ph;
    assign _840 = _107 ? _463 : _838;
    assign _81 = _840;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_ph <= _463;
        else
            g_ph <= _81;
    end
    assign _250 = g_ph < _235;
    assign _179 = _83[7:7];
    assign _178 = _83[6:6];
    assign _177 = _83[5:5];
    assign _176 = _83[4:4];
    assign _175 = _83[3:3];
    assign _174 = _83[2:2];
    assign _173 = _83[1:1];
    assign _83 = hsync;
    assign _172 = _83[0:0];
    always @* begin
        case (_96)
        0:
            _180 = _172;
        1:
            _180 = _173;
        2:
            _180 = _174;
        3:
            _180 = _175;
        4:
            _180 = _176;
        5:
            _180 = _177;
        6:
            _180 = _178;
        default:
            _180 = _179;
        endcase
    end
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _183 <= _441;
        else
            _183 <= _180;
    end
    assign _184 = _183 == _137;
    assign _204 = ~ g_hoff;
    assign _205 = _204 & _184;
    assign _253 = _205 ? _252 : _250;
    assign _244 = _209[17:0];
    assign _242 = _209[18:18];
    assign _243 = ~ _242;
    assign _245 = { _243,
                    _244 };
    assign _240 = _237[17:0];
    assign _231 = _86[15:1];
    assign _232 = { _441,
                    _231 };
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _235 <= _463;
        else
            _235 <= _232;
    end
    assign gnd = 1'b0;
    assign _237 = { gnd,
                    _235,
                    _925 };
    assign _238 = _237[18:18];
    assign _239 = ~ _238;
    assign _241 = { _239,
                    _240 };
    assign _246 = _241 < _245;
    assign _841 = _246 | _253;
    assign _842 = _229 & _841;
    assign _847 = _842 ? _846 : _845;
    assign _849 = _107 ? _441 : _847;
    assign _84 = _849;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_hoff <= _441;
        else
            g_hoff <= _84;
    end
    assign _186 = g_hoff & _185;
    assign _203 = _186 ? _202 : _201;
    assign _209 = { _203,
                    _208,
                    vdd };
    assign _210 = _209[18:18];
    assign _211 = ~ _210;
    assign _213 = { _211,
                    _212 };
    assign _167 = _164[17:0];
    assign _160 = { _367,
                    _86 };
    assign _86 = cfg_div_int;
    assign _156 = _86[15:1];
    assign _158 = { _116,
                    _156,
                    _116 };
    assign _161 = _158 - _160;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _164 <= _221;
        else
            _164 <= _161;
    end
    assign _165 = _164[18:18];
    assign _166 = ~ _165;
    assign _168 = { _166,
                    _167 };
    assign _214 = _168 < _213;
    assign _228 = _214 & _227;
    assign _122 = g_mode == _907;
    assign _153 = _120 | _122;
    assign _152 = _144 & _148;
    assign _154 = _152 & _153;
    assign _229 = _154 & _228;
    assign _247 = _229 & _246;
    assign _249 = _247 & _248;
    assign _275 = _249 ? _274 : _273;
    assign _88 = cfg_code;
    assign _148 = _88 == _932;
    assign _149 = ~ _148;
    assign _146 = g_mode == _925;
    assign _150 = _146 | _149;
    assign _143 = ~ _98;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _140 <= _441;
        else
            _140 <= _137;
    end
    assign vdd = 1'b1;
    assign _90 = clear;
    assign _92 = clock;
    assign _133 = _94[7:7];
    assign _132 = _94[6:6];
    assign _131 = _94[5:5];
    assign _130 = _94[4:4];
    assign _129 = _94[3:3];
    assign _128 = _94[2:2];
    assign _127 = _94[1:1];
    assign _94 = sync1;
    assign _126 = _94[0:0];
    assign _96 = cfg_data_pin;
    always @* begin
        case (_96)
        0:
            _134 = _126;
        1:
            _134 = _127;
        2:
            _134 = _128;
        3:
            _134 = _129;
        4:
            _134 = _130;
        5:
            _134 = _131;
        6:
            _134 = _132;
        default:
            _134 = _133;
        endcase
    end
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _137 <= _441;
        else
            _137 <= _134;
    end
    assign _141 = _137 ^ _140;
    assign _142 = _100 & _141;
    assign _144 = _142 & _143;
    assign _151 = _144 & _150;
    assign _278 = _151 ? _277 : _275;
    assign _98 = cfg_clk_pin_en;
    assign _299 = _98 ? _298 : _278;
    assign _100 = cfg_dir;
    assign _125 = _120 & _100;
    assign _300 = _125 & _299;
    assign _911 = _300 ? _910 : _859;
    assign _913 = _105 ? _116 : _911;
    assign _102 = crc_cmd;
    assign _920 = _102 ? _919 : _913;
    assign _927 = _107 ? _926 : _920;
    assign _929 = _109 ? _116 : _927;
    assign _103 = _929;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            g_mode <= _116;
        else
            g_mode <= _103;
    end
    assign _120 = g_mode == _932;
    assign _385 = _120 & _384;
    assign _386 = _385 & _24;
    assign _388 = _386 & _387;
    assign _392 = _388 & _391;
    assign _393 = _392 & _299;
    assign _398 = _393 & _397;
    assign _947 = _398 ? _445 : _945;
    assign _105 = end_;
    assign _949 = _105 ? _445 : _947;
    assign _107 = go;
    assign _951 = _107 ? _445 : _949;
    assign _109 = reset;
    assign _953 = _109 ? _445 : _951;
    assign _110 = _953;
    always @(posedge _92 or posedge _90) begin
        if (_90)
            _395 <= vdd;
        else
            _395 <= _110;
    end
    assign out = _395;
    assign pop = _544;
    assign push = _541;
    assign push_data = g_byte;
    assign done_ = _122;
    assign crc_ok = _506;
    assign sync_hit = _454;
    assign error = _442;
    assign err_kind = _401;
    assign active = _383;
    assign under = _382;
    assign lost = _375;

endmodule
