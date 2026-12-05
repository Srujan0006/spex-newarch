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
    output lost;

    wire _377;
    wire [2:0] _370;
    wire _371;
    wire _372;
    wire _122;
    wire _111;
    wire _112;
    wire _113;
    wire _123;
    wire _373;
    wire _378;
    wire _379;
    wire [2:0] _429;
    wire [2:0] _430;
    wire [2:0] _399;
    wire [2:0] _398;
    wire [2:0] _400;
    wire [2:0] _401;
    wire [2:0] _431;
    wire [2:0] _433;
    wire [2:0] _435;
    wire [2:0] _3;
    reg [2:0] _397;
    wire _437;
    wire _441;
    wire _442;
    wire _440;
    wire _443;
    wire _445;
    wire _447;
    wire _5;
    reg _438;
    wire [15:0] _459;
    wire [15:0] _457;
    wire [15:0] _458;
    wire _460;
    wire _451;
    wire _461;
    wire _463;
    wire _464;
    wire _465;
    wire _466;
    wire _468;
    wire _470;
    wire _7;
    reg _450;
    wire [15:0] _10;
    wire [15:0] _12;
    wire [15:0] _511;
    wire [15:0] _512;
    wire [15:0] _513;
    wire _515;
    wire _483;
    wire _484;
    wire _486;
    wire _487;
    wire _488;
    wire _489;
    wire _491;
    wire _13;
    reg g_crc_bad;
    wire _485;
    wire _505;
    wire [5:0] _503;
    wire _504;
    wire _506;
    wire _507;
    wire _508;
    wire _509;
    wire _510;
    wire _495;
    wire _493;
    wire _492;
    wire _494;
    wire _496;
    wire _14;
    reg g_resid_chk;
    wire _516;
    wire _518;
    wire _520;
    wire _15;
    reg _502;
    wire [7:0] _529;
    wire _535;
    wire [2:0] _368;
    wire _360;
    wire g_tx_bit;
    wire _361;
    wire _362;
    wire _363;
    wire [2:0] _369;
    wire _532;
    wire _533;
    wire _530;
    wire _534;
    wire _536;
    reg _539;
    wire [2:0] _374;
    wire _375;
    wire _376;
    wire _540;
    wire _547;
    wire _546;
    wire _548;
    wire _576;
    wire _577;
    wire _21;
    reg _551;
    wire _940;
    wire _938;
    wire _939;
    reg _941;
    wire _942;
    wire _943;
    wire _935;
    wire [1:0] _931;
    wire _932;
    wire _929;
    wire _930;
    wire _933;
    wire _934;
    wire _936;
    wire _944;
    wire _392;
    wire _393;
    wire _386;
    wire _387;
    wire _383;
    wire _23;
    wire _380;
    wire [1:0] _115;
    wire [1:0] _924;
    wire _920;
    wire _921;
    wire _922;
    wire [1:0] _925;
    wire _913;
    wire _914;
    wire _915;
    wire _916;
    wire [1:0] _918;
    wire [1:0] _906;
    wire [2:0] _899;
    wire [2:0] _896;
    wire _892;
    wire _890;
    wire _891;
    wire _893;
    wire [2:0] _897;
    wire _888;
    wire [2:0] _900;
    wire _901;
    wire [2:0] _882;
    wire _878;
    wire _876;
    wire _877;
    wire _879;
    wire [2:0] _883;
    wire _874;
    wire [2:0] _885;
    wire _886;
    wire _902;
    wire _903;
    wire _904;
    wire _870;
    wire [5:0] _867;
    wire _868;
    wire _871;
    wire [15:0] _862;
    wire [15:0] _863;
    wire _864;
    wire _861;
    wire _865;
    wire _859;
    wire _860;
    wire _866;
    wire _872;
    wire _905;
    wire [1:0] _907;
    wire [1:0] _909;
    wire [2:0] _25;
    wire [2:0] _773;
    wire [2:0] _774;
    wire [2:0] _769;
    wire _765;
    wire _763;
    wire _764;
    wire _766;
    wire [2:0] _770;
    wire _761;
    wire [2:0] _775;
    wire [2:0] _776;
    wire [2:0] _755;
    wire [2:0] _756;
    wire [2:0] _751;
    wire _572;
    wire _571;
    wire _570;
    wire _569;
    wire _568;
    wire _567;
    wire _566;
    wire _562;
    wire _561;
    wire _560;
    wire _559;
    wire _558;
    wire _557;
    wire _556;
    wire [7:0] _552;
    wire [7:0] _27;
    wire _29;
    wire [7:0] _553;
    wire [7:0] _522;
    wire [6:0] _526;
    wire [7:0] _527;
    wire [6:0] _524;
    wire [7:0] _525;
    wire [7:0] _528;
    wire [7:0] _582;
    wire [7:0] _583;
    wire [7:0] _584;
    wire [7:0] _585;
    wire [7:0] _578;
    wire [7:0] _579;
    wire [7:0] _580;
    wire [7:0] _581;
    wire [7:0] _586;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _544;
    wire _541;
    wire _542;
    wire _545;
    wire [7:0] _554;
    wire _555;
    wire [7:0] _563;
    wire _32;
    wire [7:0] _564;
    wire _565;
    wire [2:0] _594;
    wire [5:0] _332;
    wire _333;
    wire _334;
    wire [9:0] _329;
    wire [9:0] _328;
    wire _330;
    wire _331;
    wire _335;
    wire _336;
    wire [2:0] _595;
    wire [2:0] _596;
    wire [2:0] _597;
    wire [2:0] _598;
    wire [2:0] _588;
    wire [2:0] _589;
    wire [2:0] _590;
    wire [2:0] _591;
    wire [2:0] _592;
    wire [2:0] _599;
    wire [2:0] _601;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _573;
    wire _35;
    wire [31:0] _479;
    wire [31:0] _37;
    wire [30:0] _652;
    wire [31:0] _654;
    wire _645;
    wire _646;
    wire [31:0] _648;
    wire [30:0] _642;
    wire [31:0] _644;
    wire [31:0] _649;
    wire [5:0] _638;
    wire _639;
    wire _640;
    wire [9:0] _633;
    wire _635;
    wire _636;
    wire _632;
    wire _637;
    wire _641;
    wire [31:0] _650;
    wire [31:0] _651;
    wire [5:0] _39;
    wire [5:0] _609;
    wire [5:0] _610;
    wire [5:0] _611;
    wire [5:0] _612;
    wire [5:0] _603;
    wire [5:0] _604;
    wire [5:0] _605;
    wire [5:0] _606;
    wire [5:0] _607;
    wire [5:0] _613;
    wire [5:0] _614;
    wire [5:0] _616;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _356;
    wire _357;
    wire _475;
    wire _474;
    wire _476;
    wire _477;
    wire [31:0] _655;
    wire [31:0] _656;
    wire [31:0] _657;
    wire [31:0] _42;
    wire _623;
    wire _624;
    wire [31:0] _626;
    wire [30:0] _620;
    wire [31:0] _622;
    wire [31:0] _627;
    wire [30:0] _617;
    wire [31:0] _619;
    wire [31:0] _628;
    wire [31:0] _629;
    wire [31:0] _630;
    wire [31:0] _631;
    wire [31:0] _658;
    wire [31:0] _659;
    wire [31:0] _661;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _481;
    wire _482;
    wire [7:0] _677;
    wire [7:0] _678;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _324;
    wire [15:0] _46;
    wire [14:0] _455;
    wire [15:0] _456;
    wire [15:0] _679;
    wire [15:0] _680;
    wire [15:0] _681;
    wire [15:0] _683;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _669;
    wire [3:0] _49;
    wire _670;
    wire [3:0] _671;
    wire [7:0] _673;
    wire [5:0] _51;
    wire [7:0] _667;
    wire [7:0] _674;
    wire [15:0] _675;
    wire _676;
    wire _704;
    wire [5:0] _53;
    wire [5:0] _690;
    wire _691;
    wire [9:0] _686;
    wire _688;
    wire _55;
    wire _684;
    wire _57;
    wire _685;
    wire _689;
    wire _692;
    wire _694;
    wire _695;
    wire _696;
    wire _697;
    wire _698;
    wire _700;
    wire _702;
    wire _58;
    reg g_len_cap;
    wire _705;
    wire _707;
    wire _59;
    reg g_len_known;
    wire [15:0] _325;
    wire [15:0] _735;
    wire _313;
    wire _327;
    wire [15:0] _736;
    wire _312;
    wire [15:0] _737;
    wire _710;
    wire _708;
    wire _709;
    wire _711;
    wire _713;
    wire _60;
    reg g_last;
    wire _424;
    wire _421;
    wire _425;
    wire _715;
    wire _716;
    wire _717;
    wire _719;
    wire _61;
    reg g_prev;
    wire _418;
    wire _720;
    wire _721;
    wire _62;
    reg _414;
    wire _410;
    wire _723;
    wire _725;
    wire _727;
    wire _63;
    reg _408;
    wire _404;
    wire _405;
    wire _409;
    wire _411;
    wire _415;
    wire _403;
    wire _419;
    wire _426;
    wire _427;
    wire _428;
    wire [15:0] _738;
    wire [15:0] _729;
    wire [15:0] _730;
    wire [15:0] _731;
    wire [15:0] _732;
    wire [15:0] _733;
    wire [15:0] _739;
    wire [15:0] _741;
    wire [15:0] _64;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _574;
    wire _575;
    wire _747;
    wire _745;
    wire _746;
    wire _748;
    wire [2:0] _752;
    wire _743;
    wire [2:0] _757;
    wire [2:0] _758;
    wire [2:0] _759;
    wire [2:0] _777;
    wire [2:0] _779;
    wire [2:0] _65;
    reg [2:0] g_run;
    wire _310;
    wire [1:0] _67;
    wire _305;
    wire _306;
    wire _311;
    wire _351;
    wire _358;
    wire [1:0] _855;
    wire _849;
    wire [1:0] _851;
    wire [1:0] _853;
    wire _346;
    wire _343;
    wire _342;
    wire _344;
    wire _347;
    wire _348;
    wire _349;
    wire _340;
    wire _339;
    wire _341;
    wire _350;
    wire [1:0] _856;
    wire [1:0] _858;
    wire _299;
    wire _300;
    reg _296;
    wire _297;
    wire _289;
    wire _288;
    wire _287;
    wire _286;
    wire _285;
    wire _284;
    wire _283;
    wire _282;
    wire [2:0] _69;
    reg _290;
    reg _293;
    wire _298;
    wire _71;
    wire _301;
    wire _280;
    wire _277;
    wire [13:0] _268;
    wire [15:0] _269;
    wire [14:0] _265;
    wire [15:0] _266;
    wire [15:0] _270;
    wire [14:0] _262;
    wire [15:0] _263;
    wire _260;
    wire [15:0] _271;
    reg [15:0] _274;
    wire _275;
    wire _259;
    wire _276;
    wire _251;
    wire [17:0] _228;
    wire [18:0] _224;
    wire [18:0] _222;
    reg [18:0] _225;
    wire _226;
    wire _227;
    wire [18:0] _229;
    wire [17:0] _220;
    wire _218;
    wire _219;
    wire [18:0] _221;
    wire _230;
    wire [17:0] _215;
    wire _210;
    wire _209;
    wire _211;
    wire [16:0] _205;
    wire _198;
    wire [1:0] _199;
    wire [3:0] _200;
    wire [7:0] _201;
    wire [15:0] _202;
    wire [16:0] _203;
    wire [16:0] _196;
    wire [16:0] _204;
    wire _188;
    wire _845;
    wire _842;
    wire _843;
    wire _844;
    wire _254;
    wire _255;
    wire [15:0] _195;
    wire [15:0] _828;
    wire [15:0] _829;
    wire [15:0] _830;
    wire [15:0] _832;
    wire [15:0] _834;
    wire [16:0] _810;
    wire _811;
    wire [16:0] _803;
    reg [16:0] _806;
    wire [16:0] _798;
    wire [16:0] _797;
    wire [16:0] _799;
    reg [16:0] _802;
    wire [7:0] _73;
    wire [8:0] _815;
    wire [7:0] _817;
    wire [7:0] _818;
    wire [7:0] _819;
    wire [7:0] _821;
    wire [7:0] _74;
    reg [7:0] _788;
    wire [8:0] _814;
    wire [8:0] _816;
    wire _822;
    wire _823;
    wire _824;
    wire _826;
    wire _75;
    reg g_extra;
    wire [16:0] _807;
    wire [16:0] _793;
    wire _808;
    wire _257;
    wire _258;
    wire _791;
    wire _790;
    wire _792;
    wire _809;
    wire _812;
    wire _789;
    wire _813;
    wire [15:0] _836;
    wire _784;
    wire _77;
    wire _79;
    wire _337;
    wire _338;
    wire _781;
    wire _780;
    wire _782;
    wire _783;
    wire _785;
    wire [15:0] _837;
    wire [15:0] _839;
    wire [15:0] _80;
    reg [15:0] g_ph;
    wire _253;
    wire _182;
    wire _181;
    wire _180;
    wire _179;
    wire _178;
    wire _177;
    wire _176;
    wire [7:0] _82;
    wire _175;
    reg _183;
    reg _186;
    wire _187;
    wire _207;
    wire _208;
    wire _256;
    wire [17:0] _247;
    wire _245;
    wire _246;
    wire [18:0] _248;
    wire [17:0] _243;
    wire [14:0] _234;
    wire [15:0] _235;
    reg [15:0] _238;
    wire gnd;
    wire [18:0] _240;
    wire _241;
    wire _242;
    wire [18:0] _244;
    wire _249;
    wire _840;
    wire _841;
    wire _846;
    wire _848;
    wire _83;
    reg g_hoff;
    wire _189;
    wire [16:0] _206;
    wire [18:0] _212;
    wire _213;
    wire _214;
    wire [18:0] _216;
    wire [17:0] _170;
    wire [18:0] _163;
    wire [15:0] _85;
    wire [14:0] _156;
    wire [15:0] _157;
    wire [18:0] _158;
    wire [16:0] _159;
    wire [18:0] _161;
    wire [18:0] _164;
    reg [18:0] _167;
    wire _168;
    wire _169;
    wire [18:0] _171;
    wire _217;
    wire _231;
    wire _121;
    wire _152;
    wire _151;
    wire _153;
    wire _232;
    wire _250;
    wire _252;
    wire _278;
    wire [1:0] _87;
    wire _147;
    wire _148;
    wire _145;
    wire _149;
    wire _142;
    reg _139;
    wire vdd;
    wire _89;
    wire _91;
    wire _132;
    wire _131;
    wire _130;
    wire _129;
    wire _128;
    wire _127;
    wire _126;
    wire [7:0] _93;
    wire _125;
    wire [2:0] _95;
    reg _133;
    reg _136;
    wire _140;
    wire _141;
    wire _143;
    wire _150;
    wire _281;
    wire _97;
    wire _302;
    wire _99;
    wire _124;
    wire _303;
    wire [1:0] _910;
    wire [1:0] _912;
    wire _101;
    wire [1:0] _919;
    wire [1:0] _926;
    wire [1:0] _928;
    wire [1:0] _102;
    reg [1:0] g_mode;
    wire _119;
    wire _381;
    wire _382;
    wire _384;
    wire _388;
    wire _389;
    wire _394;
    wire _946;
    wire _104;
    wire _948;
    wire _106;
    wire _950;
    wire _108;
    wire _952;
    wire _109;
    reg _391;
    assign _377 = ~ _376;
    assign _370 = 3'b000;
    assign _371 = _369 == _370;
    assign _372 = ~ _371;
    assign _122 = _119 | _121;
    assign _111 = ~ _104;
    assign _112 = _108 & _111;
    assign _113 = _112 & _99;
    assign _123 = _113 & _122;
    assign _373 = _123 & _372;
    assign _378 = _373 & _377;
    assign _379 = _145 | _119;
    assign _429 = 3'b001;
    assign _430 = _428 ? _429 : _401;
    assign _399 = 3'b100;
    assign _398 = 3'b010;
    assign _400 = _391 ? _399 : _398;
    assign _401 = _394 ? _400 : _397;
    assign _431 = _303 ? _430 : _401;
    assign _433 = _106 ? _370 : _431;
    assign _435 = _108 ? _370 : _433;
    assign _3 = _435;
    always @(posedge _91) begin
        if (_89)
            _397 <= _370;
        else
            _397 <= _3;
    end
    assign _437 = 1'b0;
    assign _441 = 1'b1;
    assign _442 = _428 ? _441 : _440;
    assign _440 = _394 ? _441 : _438;
    assign _443 = _303 ? _442 : _440;
    assign _445 = _106 ? _437 : _443;
    assign _447 = _108 ? _437 : _445;
    assign _5 = _447;
    always @(posedge _91) begin
        if (_89)
            _438 <= _437;
        else
            _438 <= _5;
    end
    assign _459 = 16'b0000000000000000;
    assign _457 = _456 ^ _12;
    assign _458 = _457 & _10;
    assign _460 = _458 == _459;
    assign _451 = ~ _55;
    assign _461 = _451 & _460;
    assign _463 = _461 ? _441 : _450;
    assign _464 = _312 ? _463 : _450;
    assign _465 = _428 ? _450 : _464;
    assign _466 = _303 ? _465 : _450;
    assign _468 = _106 ? _437 : _466;
    assign _470 = _108 ? _437 : _468;
    assign _7 = _470;
    always @(posedge _91) begin
        if (_89)
            _450 <= _437;
        else
            _450 <= _7;
    end
    assign _10 = cfg_sync_mask;
    assign _12 = cfg_sync;
    assign _511 = g_crc[31:16];
    assign _512 = _511 ^ _12;
    assign _513 = _512 & _10;
    assign _515 = _513 == _459;
    assign _483 = _419 == _482;
    assign _484 = ~ _483;
    assign _486 = _477 ? _485 : g_crc_bad;
    assign _487 = _312 ? _486 : g_crc_bad;
    assign _488 = _428 ? g_crc_bad : _487;
    assign _489 = _303 ? _488 : g_crc_bad;
    assign _491 = _106 ? _437 : _489;
    assign _13 = _491;
    always @(posedge _91) begin
        if (_89)
            g_crc_bad <= _437;
        else
            g_crc_bad <= _13;
    end
    assign _485 = g_crc_bad | _484;
    assign _505 = ~ _485;
    assign _503 = 6'b000001;
    assign _504 = g_left == _503;
    assign _506 = _504 ? _505 : _502;
    assign _507 = _477 ? _506 : _502;
    assign _508 = _312 ? _507 : _502;
    assign _509 = _428 ? _502 : _508;
    assign _510 = _303 ? _509 : _502;
    assign _495 = ~ _108;
    assign _493 = ~ _106;
    assign _492 = _376 & _55;
    assign _494 = _492 & _493;
    assign _496 = _494 & _495;
    assign _14 = _496;
    always @(posedge _91) begin
        if (_89)
            g_resid_chk <= _437;
        else
            g_resid_chk <= _14;
    end
    assign _516 = g_resid_chk ? _515 : _510;
    assign _518 = _106 ? _437 : _516;
    assign _520 = _108 ? _437 : _518;
    assign _15 = _520;
    always @(posedge _91) begin
        if (_89)
            _502 <= _437;
        else
            _502 <= _15;
    end
    assign _529 = _376 ? _528 : g_byte;
    assign _535 = ~ _376;
    assign _368 = g_bitpos + _429;
    assign _360 = ~ _311;
    assign g_tx_bit = _350 & _358;
    assign _361 = g_tx_bit & _360;
    assign _362 = _361 & g_data_left;
    assign _363 = _336 | _362;
    assign _369 = _363 ? _368 : g_bitpos;
    assign _532 = _369 == _370;
    assign _533 = ~ _532;
    assign _530 = _104 & _99;
    assign _534 = _530 & _533;
    assign _536 = _534 & _535;
    always @(posedge _91) begin
        if (_89)
            _539 <= _437;
        else
            _539 <= _536;
    end
    assign _374 = 3'b111;
    assign _375 = g_bitpos == _374;
    assign _376 = _336 & _375;
    assign _540 = _376 | _539;
    assign _547 = ~ _29;
    assign _546 = _350 & _545;
    assign _548 = _546 & _547;
    assign _576 = _358 ? _575 : _551;
    assign _577 = _350 ? _576 : _551;
    assign _21 = _577;
    always @(posedge _91) begin
        if (_89)
            _551 <= _437;
        else
            _551 <= _21;
    end
    assign _940 = ~ _575;
    assign _938 = ~ _391;
    assign _939 = _575 ? _391 : _938;
    always @* begin
        case (_87)
        0:
            _941 <= _575;
        1:
            _941 <= _939;
        2:
            _941 <= _940;
        default:
            _941 <= _575;
        endcase
    end
    assign _942 = _358 ? _941 : _441;
    assign _943 = _350 ? _942 : _391;
    assign _935 = ~ _349;
    assign _931 = 2'b10;
    assign _932 = _87 == _931;
    assign _929 = ~ _99;
    assign _930 = _119 & _929;
    assign _933 = _930 & _932;
    assign _934 = _933 & _302;
    assign _936 = _934 & _935;
    assign _944 = _936 ? _551 : _943;
    assign _392 = _136 == _391;
    assign _393 = ~ _392;
    assign _386 = _87 == _931;
    assign _387 = ~ _386;
    assign _383 = ~ _97;
    assign _23 = cfg_readback;
    assign _380 = ~ _99;
    assign _115 = 2'b00;
    assign _924 = 2'b01;
    assign _920 = ~ _97;
    assign _921 = _99 & _920;
    assign _922 = _921 | _79;
    assign _925 = _922 ? _924 : _931;
    assign _913 = ~ _358;
    assign _914 = _350 & _913;
    assign _915 = _121 | _914;
    assign _916 = _915 | _905;
    assign _918 = _916 ? _931 : _912;
    assign _906 = 2'b11;
    assign _899 = g_run + _429;
    assign _896 = g_run + _429;
    assign _892 = vdd == g_last;
    assign _890 = g_run == _370;
    assign _891 = ~ _890;
    assign _893 = _891 & _892;
    assign _897 = _893 ? _896 : _429;
    assign _888 = _67 == _931;
    assign _900 = _888 ? _899 : _897;
    assign _901 = _900 == _25;
    assign _882 = g_run + _429;
    assign _878 = gnd == g_last;
    assign _876 = g_run == _370;
    assign _877 = ~ _876;
    assign _879 = _877 & _878;
    assign _883 = _879 ? _882 : _429;
    assign _874 = _67 == _931;
    assign _885 = _874 ? _370 : _883;
    assign _886 = _885 == _25;
    assign _902 = _419 ? _901 : _886;
    assign _903 = _306 & _902;
    assign _904 = ~ _903;
    assign _870 = g_left == _503;
    assign _867 = 6'b000000;
    assign _868 = g_left == _867;
    assign _871 = _477 ? _870 : _868;
    assign _862 = 16'b0000000000000001;
    assign _863 = g_cnt + _862;
    assign _864 = _863 == _325;
    assign _861 = g_cnt == _325;
    assign _865 = _327 ? _864 : _861;
    assign _859 = ~ _428;
    assign _860 = _303 & _859;
    assign _866 = _860 & _865;
    assign _872 = _866 & _871;
    assign _905 = _872 & _904;
    assign _907 = _905 ? _906 : _858;
    assign _909 = _428 ? _115 : _907;
    assign _25 = cfg_stuff_len;
    assign _773 = g_run + _429;
    assign _774 = _419 ? _773 : _370;
    assign _769 = g_run + _429;
    assign _765 = _419 == g_last;
    assign _763 = g_run == _370;
    assign _764 = ~ _763;
    assign _766 = _764 & _765;
    assign _770 = _766 ? _769 : _429;
    assign _761 = _67 == _931;
    assign _775 = _761 ? _774 : _770;
    assign _776 = _428 ? _759 : _775;
    assign _755 = g_run + _429;
    assign _756 = _575 ? _755 : _370;
    assign _751 = g_run + _429;
    assign _572 = _564[7:7];
    assign _571 = _564[6:6];
    assign _570 = _564[5:5];
    assign _569 = _564[4:4];
    assign _568 = _564[3:3];
    assign _567 = _564[2:2];
    assign _566 = _564[1:1];
    assign _562 = _554[7:7];
    assign _561 = _554[6:6];
    assign _560 = _554[5:5];
    assign _559 = _554[4:4];
    assign _558 = _554[3:3];
    assign _557 = _554[2:2];
    assign _556 = _554[1:1];
    assign _552 = 8'b11111111;
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _553 = _29 ? _552 : _27;
    assign _522 = 8'b00000000;
    assign _526 = g_byte[7:1];
    assign _527 = { _419,
                    _526 };
    assign _524 = g_byte[6:0];
    assign _525 = { _524,
                    _419 };
    assign _528 = _32 ? _527 : _525;
    assign _582 = _336 ? _528 : _581;
    assign _583 = _327 ? _582 : _581;
    assign _584 = _312 ? _583 : _581;
    assign _585 = _428 ? _581 : _584;
    assign _578 = g_data_left ? _554 : g_byte;
    assign _579 = _311 ? g_byte : _578;
    assign _580 = _358 ? _579 : g_byte;
    assign _581 = _350 ? _580 : g_byte;
    assign _586 = _303 ? _585 : _581;
    assign _30 = _586;
    always @(posedge _91) begin
        if (_89)
            g_byte <= _522;
        else
            g_byte <= _30;
    end
    assign _544 = g_bitpos == _370;
    assign _541 = ~ _311;
    assign _542 = _541 & g_data_left;
    assign _545 = _542 & _544;
    assign _554 = _545 ? _553 : g_byte;
    assign _555 = _554[0:0];
    assign _563 = { _555,
                    _556,
                    _557,
                    _558,
                    _559,
                    _560,
                    _561,
                    _562 };
    assign _32 = cfg_lsb_first;
    assign _564 = _32 ? _554 : _563;
    assign _565 = _564[0:0];
    assign _594 = g_bitpos + _429;
    assign _332 = g_cnt[5:0];
    assign _333 = _332 < _51;
    assign _334 = ~ _333;
    assign _329 = 10'b0000000000;
    assign _328 = g_cnt[15:6];
    assign _330 = _328 == _329;
    assign _331 = ~ _330;
    assign _335 = _331 | _334;
    assign _336 = _327 & _335;
    assign _595 = _336 ? _594 : _592;
    assign _596 = _327 ? _595 : _592;
    assign _597 = _312 ? _596 : _592;
    assign _598 = _428 ? _592 : _597;
    assign _588 = g_bitpos + _429;
    assign _589 = g_data_left ? _588 : g_bitpos;
    assign _590 = _311 ? g_bitpos : _589;
    assign _591 = _358 ? _590 : g_bitpos;
    assign _592 = _350 ? _591 : g_bitpos;
    assign _599 = _303 ? _598 : _592;
    assign _601 = _106 ? _370 : _599;
    assign _33 = _601;
    always @(posedge _91) begin
        if (_89)
            g_bitpos <= _370;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _573 <= _565;
        1:
            _573 <= _566;
        2:
            _573 <= _567;
        3:
            _573 <= _568;
        4:
            _573 <= _569;
        5:
            _573 <= _570;
        6:
            _573 <= _571;
        default:
            _573 <= _572;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _479 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _652 = g_crc[30:0];
    assign _654 = { _652,
                    _437 };
    assign _645 = g_crc[31:31];
    assign _646 = _419 ^ _645;
    assign _648 = _646 ? _42 : _479;
    assign _642 = g_crc[30:0];
    assign _644 = { _642,
                    _437 };
    assign _649 = _644 ^ _648;
    assign _638 = g_cnt[5:0];
    assign _639 = _638 < _53;
    assign _640 = ~ _639;
    assign _633 = g_cnt[15:6];
    assign _635 = _633 == _329;
    assign _636 = ~ _635;
    assign _632 = ~ _55;
    assign _637 = _632 | _636;
    assign _641 = _637 | _640;
    assign _650 = _641 ? _649 : _631;
    assign _651 = _327 ? _650 : _631;
    assign _39 = cfg_crc_width;
    assign _609 = g_left - _503;
    assign _610 = _477 ? _609 : _607;
    assign _611 = _312 ? _610 : _607;
    assign _612 = _428 ? _607 : _611;
    assign _603 = g_left - _503;
    assign _604 = g_data_left ? g_left : _603;
    assign _605 = _311 ? g_left : _604;
    assign _606 = _358 ? _605 : g_left;
    assign _607 = _350 ? _606 : g_left;
    assign _613 = _303 ? _612 : _607;
    assign _614 = _101 ? _39 : _613;
    assign _616 = _106 ? _867 : _614;
    assign _40 = _616;
    always @(posedge _91) begin
        if (_89)
            g_left <= _867;
        else
            g_left <= _40;
    end
    assign _356 = g_left == _867;
    assign _357 = ~ _356;
    assign _475 = ~ g_data_left;
    assign _474 = _303 & _312;
    assign _476 = _474 & _475;
    assign _477 = _476 & _357;
    assign _655 = _477 ? _654 : _651;
    assign _656 = _312 ? _655 : _631;
    assign _657 = _428 ? _631 : _656;
    assign _42 = cfg_poly;
    assign _623 = g_crc[31:31];
    assign _624 = _575 ^ _623;
    assign _626 = _624 ? _42 : _479;
    assign _620 = g_crc[30:0];
    assign _622 = { _620,
                    _437 };
    assign _627 = _622 ^ _626;
    assign _617 = g_crc[30:0];
    assign _619 = { _617,
                    _437 };
    assign _628 = g_data_left ? _627 : _619;
    assign _629 = _311 ? g_crc : _628;
    assign _630 = _358 ? _629 : g_crc;
    assign _631 = _350 ? _630 : g_crc;
    assign _658 = _303 ? _657 : _631;
    assign _659 = _106 ? _37 : _658;
    assign _661 = _108 ? _479 : _659;
    assign _43 = _661;
    always @(posedge _91) begin
        if (_89)
            g_crc <= _479;
        else
            g_crc <= _43;
    end
    assign _481 = g_crc[31:31];
    assign _482 = _481 ^ _35;
    assign _677 = _676 ? _674 : g_lim;
    assign _678 = g_len_cap ? _677 : g_lim;
    assign _44 = _678;
    always @(posedge _91) begin
        if (_89)
            g_lim <= _522;
        else
            g_lim <= _44;
    end
    assign _324 = { _522,
                    g_lim };
    assign _46 = cfg_frame_bits;
    assign _455 = g_sr[14:0];
    assign _456 = { _455,
                    _419 };
    assign _679 = _312 ? _456 : g_sr;
    assign _680 = _428 ? g_sr : _679;
    assign _681 = _303 ? _680 : g_sr;
    assign _683 = _106 ? _459 : _681;
    assign _47 = _683;
    always @(posedge _91) begin
        if (_89)
            g_sr <= _459;
        else
            g_sr <= _47;
    end
    assign _669 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _670 = _49 < _669;
    assign _671 = _670 ? _49 : _669;
    assign _673 = { _437,
                    _671,
                    _370 };
    assign _51 = cfg_skip;
    assign _667 = { _115,
                    _51 };
    assign _674 = _667 + _673;
    assign _675 = { _522,
                    _674 };
    assign _676 = _675 < _46;
    assign _704 = _676 ? _441 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _690 = g_cnt[5:0];
    assign _691 = _690 == _53;
    assign _686 = g_cnt[15:6];
    assign _688 = _686 == _329;
    assign _55 = cfg_crc_resid;
    assign _684 = ~ _55;
    assign _57 = cfg_len_en;
    assign _685 = _57 & _684;
    assign _689 = _685 & _688;
    assign _692 = _689 & _691;
    assign _694 = _692 ? _441 : g_len_cap;
    assign _695 = _327 ? _694 : g_len_cap;
    assign _696 = _312 ? _695 : g_len_cap;
    assign _697 = _428 ? g_len_cap : _696;
    assign _698 = _303 ? _697 : g_len_cap;
    assign _700 = g_len_cap ? _437 : _698;
    assign _702 = _106 ? _437 : _700;
    assign _58 = _702;
    always @(posedge _91) begin
        if (_89)
            g_len_cap <= _437;
        else
            g_len_cap <= _58;
    end
    assign _705 = g_len_cap ? _704 : g_len_known;
    assign _707 = _106 ? _437 : _705;
    assign _59 = _707;
    always @(posedge _91) begin
        if (_89)
            g_len_known <= _437;
        else
            g_len_known <= _59;
    end
    assign _325 = g_len_known ? _324 : _46;
    assign _735 = g_cnt + _862;
    assign _313 = _303 & _312;
    assign _327 = _313 & g_data_left;
    assign _736 = _327 ? _735 : _733;
    assign _312 = ~ _311;
    assign _737 = _312 ? _736 : _733;
    assign _710 = _428 ? _709 : _419;
    assign _708 = _358 ? _575 : g_last;
    assign _709 = _350 ? _708 : g_last;
    assign _711 = _303 ? _710 : _709;
    assign _713 = _106 ? _441 : _711;
    assign _60 = _713;
    always @(posedge _91) begin
        if (_89)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _424 = ~ g_last;
    assign _421 = _67 == _924;
    assign _425 = _421 ? _424 : gnd;
    assign _715 = _87 == _924;
    assign _716 = _715 ? _136 : g_prev;
    assign _717 = _303 ? _716 : g_prev;
    assign _719 = _106 ? _441 : _717;
    assign _61 = _719;
    always @(posedge _91) begin
        if (_89)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _418 = _136 == g_prev;
    assign _720 = _232 ? _136 : _414;
    assign _721 = _303 ? _414 : _720;
    assign _62 = _721;
    always @(posedge _91) begin
        if (_89)
            _414 <= _437;
        else
            _414 <= _62;
    end
    assign _410 = ~ _232;
    assign _723 = _232 ? _441 : _408;
    assign _725 = _303 ? _437 : _723;
    assign _727 = _106 ? _437 : _725;
    assign _63 = _727;
    always @(posedge _91) begin
        if (_89)
            _408 <= _437;
        else
            _408 <= _63;
    end
    assign _404 = ~ _97;
    assign _405 = _147 & _404;
    assign _409 = _405 & _408;
    assign _411 = _409 & _410;
    assign _415 = _411 ? _414 : _136;
    assign _403 = _87 == _924;
    assign _419 = _403 ? _418 : _415;
    assign _426 = _419 == _425;
    assign _427 = ~ _426;
    assign _428 = _311 & _427;
    assign _738 = _428 ? _733 : _737;
    assign _729 = g_cnt + _862;
    assign _730 = g_data_left ? _729 : g_cnt;
    assign _731 = _311 ? g_cnt : _730;
    assign _732 = _358 ? _731 : g_cnt;
    assign _733 = _350 ? _732 : g_cnt;
    assign _739 = _303 ? _738 : _733;
    assign _741 = _106 ? _459 : _739;
    assign _64 = _741;
    always @(posedge _91) begin
        if (_89)
            g_cnt <= _459;
        else
            g_cnt <= _64;
    end
    assign g_data_left = g_cnt < _325;
    assign _574 = g_data_left ? _573 : _482;
    assign _575 = _311 ? _425 : _574;
    assign _747 = _575 == g_last;
    assign _745 = g_run == _370;
    assign _746 = ~ _745;
    assign _748 = _746 & _747;
    assign _752 = _748 ? _751 : _429;
    assign _743 = _67 == _931;
    assign _757 = _743 ? _756 : _752;
    assign _758 = _358 ? _757 : g_run;
    assign _759 = _350 ? _758 : g_run;
    assign _777 = _303 ? _776 : _759;
    assign _779 = _106 ? _370 : _777;
    assign _65 = _779;
    always @(posedge _91) begin
        if (_89)
            g_run <= _370;
        else
            g_run <= _65;
    end
    assign _310 = g_run == _25;
    assign _67 = cfg_stuff;
    assign _305 = _67 == _115;
    assign _306 = ~ _305;
    assign _311 = _306 & _310;
    assign _351 = _311 | g_data_left;
    assign _358 = _351 | _357;
    assign _855 = _358 ? _853 : _906;
    assign _849 = _145 & _143;
    assign _851 = _849 ? _931 : g_mode;
    assign _853 = _338 ? _931 : _851;
    assign _346 = g_ph == _459;
    assign _343 = ~ _258;
    assign _342 = ~ _252;
    assign _344 = _342 & _343;
    assign _347 = _344 & _346;
    assign _348 = _150 ? vdd : _347;
    assign _349 = _97 ? _301 : _348;
    assign _340 = ~ _99;
    assign _339 = _119 | _338;
    assign _341 = _339 & _340;
    assign _350 = _341 & _349;
    assign _856 = _350 ? _855 : _853;
    assign _858 = _394 ? _115 : _856;
    assign _299 = ~ _293;
    assign _300 = _296 & _299;
    always @(posedge _91) begin
        if (_89)
            _296 <= _437;
        else
            _296 <= _293;
    end
    assign _297 = ~ _296;
    assign _289 = _93[7:7];
    assign _288 = _93[6:6];
    assign _287 = _93[5:5];
    assign _286 = _93[4:4];
    assign _285 = _93[3:3];
    assign _284 = _93[2:2];
    assign _283 = _93[1:1];
    assign _282 = _93[0:0];
    assign _69 = cfg_clk_pin;
    always @* begin
        case (_69)
        0:
            _290 <= _282;
        1:
            _290 <= _283;
        2:
            _290 <= _284;
        3:
            _290 <= _285;
        4:
            _290 <= _286;
        5:
            _290 <= _287;
        6:
            _290 <= _288;
        default:
            _290 <= _289;
        endcase
    end
    always @(posedge _91) begin
        if (_89)
            _293 <= _437;
        else
            _293 <= _290;
    end
    assign _298 = _293 & _297;
    assign _71 = cfg_clk_edge;
    assign _301 = _71 ? _300 : _298;
    assign _280 = _274 == _459;
    assign _277 = _195 == _274;
    assign _268 = _85[15:2];
    assign _269 = { _115,
                    _268 };
    assign _265 = _85[15:1];
    assign _266 = { _437,
                    _265 };
    assign _270 = _266 + _269;
    assign _262 = _85[15:1];
    assign _263 = { _437,
                    _262 };
    assign _260 = _99 & _147;
    assign _271 = _260 ? _270 : _263;
    always @(posedge _91) begin
        if (_89)
            _274 <= _459;
        else
            _274 <= _271;
    end
    assign _275 = g_ph == _274;
    assign _259 = ~ _258;
    assign _276 = _259 & _275;
    assign _251 = ~ g_hoff;
    assign _228 = _225[17:0];
    assign _224 = 19'b0000000000000000000;
    assign _222 = _161 + _163;
    always @(posedge _91) begin
        if (_89)
            _225 <= _224;
        else
            _225 <= _222;
    end
    assign _226 = _225[18:18];
    assign _227 = ~ _226;
    assign _229 = { _227,
                    _228 };
    assign _220 = _212[17:0];
    assign _218 = _212[18:18];
    assign _219 = ~ _218;
    assign _221 = { _219,
                    _220 };
    assign _230 = _221 < _229;
    assign _215 = _212[17:0];
    assign _210 = ~ _189;
    assign _209 = ~ _208;
    assign _211 = _209 & _210;
    assign _205 = { gnd,
                    g_ph };
    assign _198 = g_ph == _459;
    assign _199 = { _198,
                    _198 };
    assign _200 = { _199,
                    _199 };
    assign _201 = { _200,
                    _200 };
    assign _202 = { _201,
                    _201 };
    assign _203 = { _202,
                    _198 };
    assign _196 = { gnd,
                    _195 };
    assign _204 = _196 | _203;
    assign _188 = ~ _187;
    assign _845 = ~ g_hoff;
    assign _842 = _145 & _143;
    assign _843 = _842 & _147;
    assign _844 = _843 ? _187 : g_hoff;
    assign _254 = _238 < g_ph;
    assign _255 = ~ _254;
    assign _195 = g_ph - _862;
    assign _828 = g_ph + _862;
    assign _829 = _258 ? _828 : g_ph;
    assign _830 = _252 ? _195 : _829;
    assign _832 = _150 ? _459 : _830;
    assign _834 = _832 + _862;
    assign _810 = 17'b00000000000000000;
    assign _811 = _807 == _810;
    assign _803 = { gnd,
                    _85 };
    always @(posedge _91) begin
        if (_89)
            _806 <= _810;
        else
            _806 <= _803;
    end
    assign _798 = 17'b00000000000000001;
    assign _797 = { gnd,
                    _85 };
    assign _799 = _797 - _798;
    always @(posedge _91) begin
        if (_89)
            _802 <= _810;
        else
            _802 <= _799;
    end
    assign _73 = cfg_div_frac;
    assign _815 = { gnd,
                    _73 };
    assign _817 = _816[7:0];
    assign _818 = _813 ? _817 : _788;
    assign _819 = _785 ? _818 : _788;
    assign _821 = _106 ? _522 : _819;
    assign _74 = _821;
    always @(posedge _91) begin
        if (_89)
            _788 <= _522;
        else
            _788 <= _74;
    end
    assign _814 = { gnd,
                    _788 };
    assign _816 = _814 + _815;
    assign _822 = _816[8:8];
    assign _823 = _813 ? _822 : g_extra;
    assign _824 = _785 ? _823 : g_extra;
    assign _826 = _106 ? _437 : _824;
    assign _75 = _826;
    always @(posedge _91) begin
        if (_89)
            g_extra <= _437;
        else
            g_extra <= _75;
    end
    assign _807 = g_extra ? _806 : _802;
    assign _793 = { gnd,
                    g_ph };
    assign _808 = _793 == _807;
    assign _257 = _232 & _256;
    assign _258 = _257 & g_hoff;
    assign _791 = ~ _258;
    assign _790 = ~ _252;
    assign _792 = _790 & _791;
    assign _809 = _792 & _808;
    assign _812 = _150 ? _811 : _809;
    assign _789 = ~ _97;
    assign _813 = _789 & _812;
    assign _836 = _813 ? _459 : _834;
    assign _784 = ~ _97;
    assign _77 = pkt_ready;
    assign _79 = pkt_tx;
    assign _337 = _145 & _79;
    assign _338 = _337 & _77;
    assign _781 = _145 & _143;
    assign _780 = _119 | _121;
    assign _782 = _780 | _781;
    assign _783 = _782 | _338;
    assign _785 = _783 & _784;
    assign _837 = _785 ? _836 : g_ph;
    assign _839 = _106 ? _459 : _837;
    assign _80 = _839;
    always @(posedge _91) begin
        if (_89)
            g_ph <= _459;
        else
            g_ph <= _80;
    end
    assign _253 = g_ph < _238;
    assign _182 = _82[7:7];
    assign _181 = _82[6:6];
    assign _180 = _82[5:5];
    assign _179 = _82[4:4];
    assign _178 = _82[3:3];
    assign _177 = _82[2:2];
    assign _176 = _82[1:1];
    assign _82 = hsync;
    assign _175 = _82[0:0];
    always @* begin
        case (_95)
        0:
            _183 <= _175;
        1:
            _183 <= _176;
        2:
            _183 <= _177;
        3:
            _183 <= _178;
        4:
            _183 <= _179;
        5:
            _183 <= _180;
        6:
            _183 <= _181;
        default:
            _183 <= _182;
        endcase
    end
    always @(posedge _91) begin
        if (_89)
            _186 <= _437;
        else
            _186 <= _183;
    end
    assign _187 = _186 == _136;
    assign _207 = ~ g_hoff;
    assign _208 = _207 & _187;
    assign _256 = _208 ? _255 : _253;
    assign _247 = _212[17:0];
    assign _245 = _212[18:18];
    assign _246 = ~ _245;
    assign _248 = { _246,
                    _247 };
    assign _243 = _240[17:0];
    assign _234 = _85[15:1];
    assign _235 = { _437,
                    _234 };
    always @(posedge _91) begin
        if (_89)
            _238 <= _459;
        else
            _238 <= _235;
    end
    assign gnd = 1'b0;
    assign _240 = { gnd,
                    _238,
                    _924 };
    assign _241 = _240[18:18];
    assign _242 = ~ _241;
    assign _244 = { _242,
                    _243 };
    assign _249 = _244 < _248;
    assign _840 = _249 | _256;
    assign _841 = _232 & _840;
    assign _846 = _841 ? _845 : _844;
    assign _848 = _106 ? _437 : _846;
    assign _83 = _848;
    always @(posedge _91) begin
        if (_89)
            g_hoff <= _437;
        else
            g_hoff <= _83;
    end
    assign _189 = g_hoff & _188;
    assign _206 = _189 ? _205 : _204;
    assign _212 = { _206,
                    _211,
                    vdd };
    assign _213 = _212[18:18];
    assign _214 = ~ _213;
    assign _216 = { _214,
                    _215 };
    assign _170 = _167[17:0];
    assign _163 = { _370,
                    _85 };
    assign _85 = cfg_div_int;
    assign _156 = _85[15:1];
    assign _157 = { _437,
                    _156 };
    assign _158 = { _370,
                    _157 };
    assign _159 = _158[16:0];
    assign _161 = { _159,
                    _115 };
    assign _164 = _161 - _163;
    always @(posedge _91) begin
        if (_89)
            _167 <= _224;
        else
            _167 <= _164;
    end
    assign _168 = _167[18:18];
    assign _169 = ~ _168;
    assign _171 = { _169,
                    _170 };
    assign _217 = _171 < _216;
    assign _231 = _217 & _230;
    assign _121 = g_mode == _906;
    assign _152 = _119 | _121;
    assign _151 = _143 & _147;
    assign _153 = _151 & _152;
    assign _232 = _153 & _231;
    assign _250 = _232 & _249;
    assign _252 = _250 & _251;
    assign _278 = _252 ? _277 : _276;
    assign _87 = cfg_code;
    assign _147 = _87 == _931;
    assign _148 = ~ _147;
    assign _145 = g_mode == _924;
    assign _149 = _145 | _148;
    assign _142 = ~ _97;
    always @(posedge _91) begin
        if (_89)
            _139 <= _437;
        else
            _139 <= _136;
    end
    assign vdd = 1'b1;
    assign _89 = clear;
    assign _91 = clock;
    assign _132 = _93[7:7];
    assign _131 = _93[6:6];
    assign _130 = _93[5:5];
    assign _129 = _93[4:4];
    assign _128 = _93[3:3];
    assign _127 = _93[2:2];
    assign _126 = _93[1:1];
    assign _93 = sync1;
    assign _125 = _93[0:0];
    assign _95 = cfg_data_pin;
    always @* begin
        case (_95)
        0:
            _133 <= _125;
        1:
            _133 <= _126;
        2:
            _133 <= _127;
        3:
            _133 <= _128;
        4:
            _133 <= _129;
        5:
            _133 <= _130;
        6:
            _133 <= _131;
        default:
            _133 <= _132;
        endcase
    end
    always @(posedge _91) begin
        if (_89)
            _136 <= _437;
        else
            _136 <= _133;
    end
    assign _140 = _136 ^ _139;
    assign _141 = _99 & _140;
    assign _143 = _141 & _142;
    assign _150 = _143 & _149;
    assign _281 = _150 ? _280 : _278;
    assign _97 = cfg_clk_pin_en;
    assign _302 = _97 ? _301 : _281;
    assign _99 = cfg_dir;
    assign _124 = _119 & _99;
    assign _303 = _124 & _302;
    assign _910 = _303 ? _909 : _858;
    assign _912 = _104 ? _115 : _910;
    assign _101 = crc_cmd;
    assign _919 = _101 ? _918 : _912;
    assign _926 = _106 ? _925 : _919;
    assign _928 = _108 ? _115 : _926;
    assign _102 = _928;
    always @(posedge _91) begin
        if (_89)
            g_mode <= _115;
        else
            g_mode <= _102;
    end
    assign _119 = g_mode == _931;
    assign _381 = _119 & _380;
    assign _382 = _381 & _23;
    assign _384 = _382 & _383;
    assign _388 = _384 & _387;
    assign _389 = _388 & _302;
    assign _394 = _389 & _393;
    assign _946 = _394 ? _441 : _944;
    assign _104 = end_;
    assign _948 = _104 ? _441 : _946;
    assign _106 = go;
    assign _950 = _106 ? _441 : _948;
    assign _108 = reset;
    assign _952 = _108 ? _441 : _950;
    assign _109 = _952;
    always @(posedge _91) begin
        if (_89)
            _391 <= vdd;
        else
            _391 <= _109;
    end
    assign out = _391;
    assign pop = _548;
    assign push = _540;
    assign push_data = _529;
    assign done_ = _121;
    assign crc_ok = _502;
    assign sync_hit = _450;
    assign error = _438;
    assign err_kind = _397;
    assign active = _379;
    assign lost = _378;

endmodule
