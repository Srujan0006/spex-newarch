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
    wire _532;
    wire [2:0] _368;
    wire _360;
    wire g_tx_bit;
    wire _361;
    wire _362;
    wire _363;
    wire [2:0] _369;
    wire _529;
    wire _530;
    wire _527;
    wire _531;
    wire _533;
    reg _536;
    wire [2:0] _374;
    wire _375;
    wire g_rx_push;
    reg g_push_r;
    wire _537;
    wire _544;
    wire _543;
    wire _545;
    wire _573;
    wire _574;
    wire _21;
    reg _548;
    wire _942;
    wire _940;
    wire _941;
    reg _943;
    wire _944;
    wire _945;
    wire _937;
    wire [1:0] _933;
    wire _934;
    wire _931;
    wire _932;
    wire _935;
    wire _936;
    wire _938;
    wire _946;
    wire _392;
    wire _393;
    wire _386;
    wire _387;
    wire _383;
    wire _23;
    wire _380;
    wire [1:0] _115;
    wire [1:0] _926;
    wire _922;
    wire _923;
    wire _924;
    wire [1:0] _927;
    wire _915;
    wire _916;
    wire _917;
    wire _918;
    wire [1:0] _920;
    wire [1:0] _908;
    wire [2:0] _901;
    wire [2:0] _898;
    wire _894;
    wire _892;
    wire _893;
    wire _895;
    wire [2:0] _899;
    wire _890;
    wire [2:0] _902;
    wire _903;
    wire [2:0] _884;
    wire _880;
    wire _878;
    wire _879;
    wire _881;
    wire [2:0] _885;
    wire _876;
    wire [2:0] _887;
    wire _888;
    wire _904;
    wire _905;
    wire _906;
    wire _872;
    wire [5:0] _869;
    wire _870;
    wire _873;
    wire [15:0] _864;
    wire [15:0] _865;
    wire _866;
    wire _863;
    wire _867;
    wire _861;
    wire _862;
    wire _868;
    wire _874;
    wire _907;
    wire [1:0] _909;
    wire [1:0] _911;
    wire [2:0] _25;
    wire [2:0] _775;
    wire [2:0] _776;
    wire [2:0] _771;
    wire _767;
    wire _765;
    wire _766;
    wire _768;
    wire [2:0] _772;
    wire _763;
    wire [2:0] _777;
    wire [2:0] _778;
    wire [2:0] _757;
    wire [2:0] _758;
    wire [2:0] _753;
    wire _569;
    wire _568;
    wire _567;
    wire _566;
    wire _565;
    wire _564;
    wire _563;
    wire _559;
    wire _558;
    wire _557;
    wire _556;
    wire _555;
    wire _554;
    wire _553;
    wire [7:0] _549;
    wire [7:0] _27;
    wire _29;
    wire [7:0] _550;
    wire [7:0] _522;
    wire [6:0] _581;
    wire [7:0] _582;
    wire [6:0] _579;
    wire [7:0] _580;
    wire [7:0] _583;
    wire [7:0] _584;
    wire [7:0] _585;
    wire [7:0] _586;
    wire [7:0] _587;
    wire [7:0] _575;
    wire [7:0] _576;
    wire [7:0] _577;
    wire [7:0] _578;
    wire [7:0] _588;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _541;
    wire _538;
    wire _539;
    wire _542;
    wire [7:0] _551;
    wire _552;
    wire [7:0] _560;
    wire _32;
    wire [7:0] _561;
    wire _562;
    wire [2:0] _596;
    wire [5:0] _332;
    wire _333;
    wire _334;
    wire [9:0] _329;
    wire [9:0] _328;
    wire _330;
    wire _331;
    wire _335;
    wire _336;
    wire [2:0] _597;
    wire [2:0] _598;
    wire [2:0] _599;
    wire [2:0] _600;
    wire [2:0] _590;
    wire [2:0] _591;
    wire [2:0] _592;
    wire [2:0] _593;
    wire [2:0] _594;
    wire [2:0] _601;
    wire [2:0] _603;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _570;
    wire _35;
    wire [31:0] _479;
    wire [31:0] _37;
    wire [30:0] _654;
    wire [31:0] _656;
    wire _647;
    wire _648;
    wire [31:0] _650;
    wire [30:0] _644;
    wire [31:0] _646;
    wire [31:0] _651;
    wire [5:0] _640;
    wire _641;
    wire _642;
    wire [9:0] _635;
    wire _637;
    wire _638;
    wire _634;
    wire _639;
    wire _643;
    wire [31:0] _652;
    wire [31:0] _653;
    wire [5:0] _39;
    wire [5:0] _611;
    wire [5:0] _612;
    wire [5:0] _613;
    wire [5:0] _614;
    wire [5:0] _605;
    wire [5:0] _606;
    wire [5:0] _607;
    wire [5:0] _608;
    wire [5:0] _609;
    wire [5:0] _615;
    wire [5:0] _616;
    wire [5:0] _618;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _356;
    wire _357;
    wire _475;
    wire _474;
    wire _476;
    wire _477;
    wire [31:0] _657;
    wire [31:0] _658;
    wire [31:0] _659;
    wire [31:0] _42;
    wire _625;
    wire _626;
    wire [31:0] _628;
    wire [30:0] _622;
    wire [31:0] _624;
    wire [31:0] _629;
    wire [30:0] _619;
    wire [31:0] _621;
    wire [31:0] _630;
    wire [31:0] _631;
    wire [31:0] _632;
    wire [31:0] _633;
    wire [31:0] _660;
    wire [31:0] _661;
    wire [31:0] _663;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _481;
    wire _482;
    wire [7:0] _679;
    wire [7:0] _680;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _324;
    wire [15:0] _46;
    wire [14:0] _455;
    wire [15:0] _456;
    wire [15:0] _681;
    wire [15:0] _682;
    wire [15:0] _683;
    wire [15:0] _685;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _671;
    wire [3:0] _49;
    wire _672;
    wire [3:0] _673;
    wire [7:0] _675;
    wire [5:0] _51;
    wire [7:0] _669;
    wire [7:0] _676;
    wire [15:0] _677;
    wire _678;
    wire _706;
    wire [5:0] _53;
    wire [5:0] _692;
    wire _693;
    wire [9:0] _688;
    wire _690;
    wire _55;
    wire _686;
    wire _57;
    wire _687;
    wire _691;
    wire _694;
    wire _696;
    wire _697;
    wire _698;
    wire _699;
    wire _700;
    wire _702;
    wire _704;
    wire _58;
    reg g_len_cap;
    wire _707;
    wire _709;
    wire _59;
    reg g_len_known;
    wire [15:0] _325;
    wire [15:0] _737;
    wire _313;
    wire _327;
    wire [15:0] _738;
    wire _312;
    wire [15:0] _739;
    wire _712;
    wire _710;
    wire _711;
    wire _713;
    wire _715;
    wire _60;
    reg g_last;
    wire _424;
    wire _421;
    wire _425;
    wire _717;
    wire _718;
    wire _719;
    wire _721;
    wire _61;
    reg g_prev;
    wire _418;
    wire _722;
    wire _723;
    wire _62;
    reg _414;
    wire _410;
    wire _725;
    wire _727;
    wire _729;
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
    wire [15:0] _740;
    wire [15:0] _731;
    wire [15:0] _732;
    wire [15:0] _733;
    wire [15:0] _734;
    wire [15:0] _735;
    wire [15:0] _741;
    wire [15:0] _743;
    wire [15:0] _64;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _571;
    wire _572;
    wire _749;
    wire _747;
    wire _748;
    wire _750;
    wire [2:0] _754;
    wire _745;
    wire [2:0] _759;
    wire [2:0] _760;
    wire [2:0] _761;
    wire [2:0] _779;
    wire [2:0] _781;
    wire [2:0] _65;
    reg [2:0] g_run;
    wire _310;
    wire [1:0] _67;
    wire _305;
    wire _306;
    wire _311;
    wire _351;
    wire _358;
    wire [1:0] _857;
    wire _851;
    wire [1:0] _853;
    wire [1:0] _855;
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
    wire [1:0] _858;
    wire [1:0] _860;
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
    wire _847;
    wire _844;
    wire _845;
    wire _846;
    wire _254;
    wire _255;
    wire [15:0] _195;
    wire [15:0] _830;
    wire [15:0] _831;
    wire [15:0] _832;
    wire [15:0] _834;
    wire [15:0] _836;
    wire [16:0] _812;
    wire _813;
    wire [16:0] _805;
    reg [16:0] _808;
    wire [16:0] _800;
    wire [16:0] _799;
    wire [16:0] _801;
    reg [16:0] _804;
    wire [7:0] _73;
    wire [8:0] _817;
    wire [7:0] _819;
    wire [7:0] _820;
    wire [7:0] _821;
    wire [7:0] _823;
    wire [7:0] _74;
    reg [7:0] _790;
    wire [8:0] _816;
    wire [8:0] _818;
    wire _824;
    wire _825;
    wire _826;
    wire _828;
    wire _75;
    reg g_extra;
    wire [16:0] _809;
    wire [16:0] _795;
    wire _810;
    wire _257;
    wire _258;
    wire _793;
    wire _792;
    wire _794;
    wire _811;
    wire _814;
    wire _791;
    wire _815;
    wire [15:0] _838;
    wire _786;
    wire _77;
    wire _79;
    wire _337;
    wire _338;
    wire _783;
    wire _782;
    wire _784;
    wire _785;
    wire _787;
    wire [15:0] _839;
    wire [15:0] _841;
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
    wire _842;
    wire _843;
    wire _848;
    wire _850;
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
    wire [1:0] _912;
    wire [1:0] _914;
    wire _101;
    wire [1:0] _921;
    wire [1:0] _928;
    wire [1:0] _930;
    wire [1:0] _102;
    reg [1:0] g_mode;
    wire _119;
    wire _381;
    wire _382;
    wire _384;
    wire _388;
    wire _389;
    wire _394;
    wire _948;
    wire _104;
    wire _950;
    wire _106;
    wire _952;
    wire _108;
    wire _954;
    wire _109;
    reg _391;
    assign _377 = ~ g_rx_push;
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
    assign _492 = g_rx_push & _55;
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
    assign _532 = ~ g_rx_push;
    assign _368 = g_bitpos + _429;
    assign _360 = ~ _311;
    assign g_tx_bit = _350 & _358;
    assign _361 = g_tx_bit & _360;
    assign _362 = _361 & g_data_left;
    assign _363 = _336 | _362;
    assign _369 = _363 ? _368 : g_bitpos;
    assign _529 = _369 == _370;
    assign _530 = ~ _529;
    assign _527 = _104 & _99;
    assign _531 = _527 & _530;
    assign _533 = _531 & _532;
    always @(posedge _91) begin
        if (_89)
            _536 <= _437;
        else
            _536 <= _533;
    end
    assign _374 = 3'b111;
    assign _375 = g_bitpos == _374;
    assign g_rx_push = _336 & _375;
    always @(posedge _91) begin
        if (_89)
            g_push_r <= _437;
        else
            g_push_r <= g_rx_push;
    end
    assign _537 = g_push_r | _536;
    assign _544 = ~ _29;
    assign _543 = _350 & _542;
    assign _545 = _543 & _544;
    assign _573 = _358 ? _572 : _548;
    assign _574 = _350 ? _573 : _548;
    assign _21 = _574;
    always @(posedge _91) begin
        if (_89)
            _548 <= _437;
        else
            _548 <= _21;
    end
    assign _942 = ~ _572;
    assign _940 = ~ _391;
    assign _941 = _572 ? _391 : _940;
    always @* begin
        case (_87)
        0:
            _943 <= _572;
        1:
            _943 <= _941;
        2:
            _943 <= _942;
        default:
            _943 <= _572;
        endcase
    end
    assign _944 = _358 ? _943 : _441;
    assign _945 = _350 ? _944 : _391;
    assign _937 = ~ _349;
    assign _933 = 2'b10;
    assign _934 = _87 == _933;
    assign _931 = ~ _99;
    assign _932 = _119 & _931;
    assign _935 = _932 & _934;
    assign _936 = _935 & _302;
    assign _938 = _936 & _937;
    assign _946 = _938 ? _548 : _945;
    assign _392 = _136 == _391;
    assign _393 = ~ _392;
    assign _386 = _87 == _933;
    assign _387 = ~ _386;
    assign _383 = ~ _97;
    assign _23 = cfg_readback;
    assign _380 = ~ _99;
    assign _115 = 2'b00;
    assign _926 = 2'b01;
    assign _922 = ~ _97;
    assign _923 = _99 & _922;
    assign _924 = _923 | _79;
    assign _927 = _924 ? _926 : _933;
    assign _915 = ~ _358;
    assign _916 = _350 & _915;
    assign _917 = _121 | _916;
    assign _918 = _917 | _907;
    assign _920 = _918 ? _933 : _914;
    assign _908 = 2'b11;
    assign _901 = g_run + _429;
    assign _898 = g_run + _429;
    assign _894 = vdd == g_last;
    assign _892 = g_run == _370;
    assign _893 = ~ _892;
    assign _895 = _893 & _894;
    assign _899 = _895 ? _898 : _429;
    assign _890 = _67 == _933;
    assign _902 = _890 ? _901 : _899;
    assign _903 = _902 == _25;
    assign _884 = g_run + _429;
    assign _880 = gnd == g_last;
    assign _878 = g_run == _370;
    assign _879 = ~ _878;
    assign _881 = _879 & _880;
    assign _885 = _881 ? _884 : _429;
    assign _876 = _67 == _933;
    assign _887 = _876 ? _370 : _885;
    assign _888 = _887 == _25;
    assign _904 = _419 ? _903 : _888;
    assign _905 = _306 & _904;
    assign _906 = ~ _905;
    assign _872 = g_left == _503;
    assign _869 = 6'b000000;
    assign _870 = g_left == _869;
    assign _873 = _477 ? _872 : _870;
    assign _864 = 16'b0000000000000001;
    assign _865 = g_cnt + _864;
    assign _866 = _865 == _325;
    assign _863 = g_cnt == _325;
    assign _867 = _327 ? _866 : _863;
    assign _861 = ~ _428;
    assign _862 = _303 & _861;
    assign _868 = _862 & _867;
    assign _874 = _868 & _873;
    assign _907 = _874 & _906;
    assign _909 = _907 ? _908 : _860;
    assign _911 = _428 ? _115 : _909;
    assign _25 = cfg_stuff_len;
    assign _775 = g_run + _429;
    assign _776 = _419 ? _775 : _370;
    assign _771 = g_run + _429;
    assign _767 = _419 == g_last;
    assign _765 = g_run == _370;
    assign _766 = ~ _765;
    assign _768 = _766 & _767;
    assign _772 = _768 ? _771 : _429;
    assign _763 = _67 == _933;
    assign _777 = _763 ? _776 : _772;
    assign _778 = _428 ? _761 : _777;
    assign _757 = g_run + _429;
    assign _758 = _572 ? _757 : _370;
    assign _753 = g_run + _429;
    assign _569 = _561[7:7];
    assign _568 = _561[6:6];
    assign _567 = _561[5:5];
    assign _566 = _561[4:4];
    assign _565 = _561[3:3];
    assign _564 = _561[2:2];
    assign _563 = _561[1:1];
    assign _559 = _551[7:7];
    assign _558 = _551[6:6];
    assign _557 = _551[5:5];
    assign _556 = _551[4:4];
    assign _555 = _551[3:3];
    assign _554 = _551[2:2];
    assign _553 = _551[1:1];
    assign _549 = 8'b11111111;
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _550 = _29 ? _549 : _27;
    assign _522 = 8'b00000000;
    assign _581 = g_byte[7:1];
    assign _582 = { _419,
                    _581 };
    assign _579 = g_byte[6:0];
    assign _580 = { _579,
                    _419 };
    assign _583 = _32 ? _582 : _580;
    assign _584 = _336 ? _583 : _578;
    assign _585 = _327 ? _584 : _578;
    assign _586 = _312 ? _585 : _578;
    assign _587 = _428 ? _578 : _586;
    assign _575 = g_data_left ? _551 : g_byte;
    assign _576 = _311 ? g_byte : _575;
    assign _577 = _358 ? _576 : g_byte;
    assign _578 = _350 ? _577 : g_byte;
    assign _588 = _303 ? _587 : _578;
    assign _30 = _588;
    always @(posedge _91) begin
        if (_89)
            g_byte <= _522;
        else
            g_byte <= _30;
    end
    assign _541 = g_bitpos == _370;
    assign _538 = ~ _311;
    assign _539 = _538 & g_data_left;
    assign _542 = _539 & _541;
    assign _551 = _542 ? _550 : g_byte;
    assign _552 = _551[0:0];
    assign _560 = { _552,
                    _553,
                    _554,
                    _555,
                    _556,
                    _557,
                    _558,
                    _559 };
    assign _32 = cfg_lsb_first;
    assign _561 = _32 ? _551 : _560;
    assign _562 = _561[0:0];
    assign _596 = g_bitpos + _429;
    assign _332 = g_cnt[5:0];
    assign _333 = _332 < _51;
    assign _334 = ~ _333;
    assign _329 = 10'b0000000000;
    assign _328 = g_cnt[15:6];
    assign _330 = _328 == _329;
    assign _331 = ~ _330;
    assign _335 = _331 | _334;
    assign _336 = _327 & _335;
    assign _597 = _336 ? _596 : _594;
    assign _598 = _327 ? _597 : _594;
    assign _599 = _312 ? _598 : _594;
    assign _600 = _428 ? _594 : _599;
    assign _590 = g_bitpos + _429;
    assign _591 = g_data_left ? _590 : g_bitpos;
    assign _592 = _311 ? g_bitpos : _591;
    assign _593 = _358 ? _592 : g_bitpos;
    assign _594 = _350 ? _593 : g_bitpos;
    assign _601 = _303 ? _600 : _594;
    assign _603 = _106 ? _370 : _601;
    assign _33 = _603;
    always @(posedge _91) begin
        if (_89)
            g_bitpos <= _370;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _570 <= _562;
        1:
            _570 <= _563;
        2:
            _570 <= _564;
        3:
            _570 <= _565;
        4:
            _570 <= _566;
        5:
            _570 <= _567;
        6:
            _570 <= _568;
        default:
            _570 <= _569;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _479 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _654 = g_crc[30:0];
    assign _656 = { _654,
                    _437 };
    assign _647 = g_crc[31:31];
    assign _648 = _419 ^ _647;
    assign _650 = _648 ? _42 : _479;
    assign _644 = g_crc[30:0];
    assign _646 = { _644,
                    _437 };
    assign _651 = _646 ^ _650;
    assign _640 = g_cnt[5:0];
    assign _641 = _640 < _53;
    assign _642 = ~ _641;
    assign _635 = g_cnt[15:6];
    assign _637 = _635 == _329;
    assign _638 = ~ _637;
    assign _634 = ~ _55;
    assign _639 = _634 | _638;
    assign _643 = _639 | _642;
    assign _652 = _643 ? _651 : _633;
    assign _653 = _327 ? _652 : _633;
    assign _39 = cfg_crc_width;
    assign _611 = g_left - _503;
    assign _612 = _477 ? _611 : _609;
    assign _613 = _312 ? _612 : _609;
    assign _614 = _428 ? _609 : _613;
    assign _605 = g_left - _503;
    assign _606 = g_data_left ? g_left : _605;
    assign _607 = _311 ? g_left : _606;
    assign _608 = _358 ? _607 : g_left;
    assign _609 = _350 ? _608 : g_left;
    assign _615 = _303 ? _614 : _609;
    assign _616 = _101 ? _39 : _615;
    assign _618 = _106 ? _869 : _616;
    assign _40 = _618;
    always @(posedge _91) begin
        if (_89)
            g_left <= _869;
        else
            g_left <= _40;
    end
    assign _356 = g_left == _869;
    assign _357 = ~ _356;
    assign _475 = ~ g_data_left;
    assign _474 = _303 & _312;
    assign _476 = _474 & _475;
    assign _477 = _476 & _357;
    assign _657 = _477 ? _656 : _653;
    assign _658 = _312 ? _657 : _633;
    assign _659 = _428 ? _633 : _658;
    assign _42 = cfg_poly;
    assign _625 = g_crc[31:31];
    assign _626 = _572 ^ _625;
    assign _628 = _626 ? _42 : _479;
    assign _622 = g_crc[30:0];
    assign _624 = { _622,
                    _437 };
    assign _629 = _624 ^ _628;
    assign _619 = g_crc[30:0];
    assign _621 = { _619,
                    _437 };
    assign _630 = g_data_left ? _629 : _621;
    assign _631 = _311 ? g_crc : _630;
    assign _632 = _358 ? _631 : g_crc;
    assign _633 = _350 ? _632 : g_crc;
    assign _660 = _303 ? _659 : _633;
    assign _661 = _106 ? _37 : _660;
    assign _663 = _108 ? _479 : _661;
    assign _43 = _663;
    always @(posedge _91) begin
        if (_89)
            g_crc <= _479;
        else
            g_crc <= _43;
    end
    assign _481 = g_crc[31:31];
    assign _482 = _481 ^ _35;
    assign _679 = _678 ? _676 : g_lim;
    assign _680 = g_len_cap ? _679 : g_lim;
    assign _44 = _680;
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
    assign _681 = _312 ? _456 : g_sr;
    assign _682 = _428 ? g_sr : _681;
    assign _683 = _303 ? _682 : g_sr;
    assign _685 = _106 ? _459 : _683;
    assign _47 = _685;
    always @(posedge _91) begin
        if (_89)
            g_sr <= _459;
        else
            g_sr <= _47;
    end
    assign _671 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _672 = _49 < _671;
    assign _673 = _672 ? _49 : _671;
    assign _675 = { _437,
                    _673,
                    _370 };
    assign _51 = cfg_skip;
    assign _669 = { _115,
                    _51 };
    assign _676 = _669 + _675;
    assign _677 = { _522,
                    _676 };
    assign _678 = _677 < _46;
    assign _706 = _678 ? _441 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _692 = g_cnt[5:0];
    assign _693 = _692 == _53;
    assign _688 = g_cnt[15:6];
    assign _690 = _688 == _329;
    assign _55 = cfg_crc_resid;
    assign _686 = ~ _55;
    assign _57 = cfg_len_en;
    assign _687 = _57 & _686;
    assign _691 = _687 & _690;
    assign _694 = _691 & _693;
    assign _696 = _694 ? _441 : g_len_cap;
    assign _697 = _327 ? _696 : g_len_cap;
    assign _698 = _312 ? _697 : g_len_cap;
    assign _699 = _428 ? g_len_cap : _698;
    assign _700 = _303 ? _699 : g_len_cap;
    assign _702 = g_len_cap ? _437 : _700;
    assign _704 = _106 ? _437 : _702;
    assign _58 = _704;
    always @(posedge _91) begin
        if (_89)
            g_len_cap <= _437;
        else
            g_len_cap <= _58;
    end
    assign _707 = g_len_cap ? _706 : g_len_known;
    assign _709 = _106 ? _437 : _707;
    assign _59 = _709;
    always @(posedge _91) begin
        if (_89)
            g_len_known <= _437;
        else
            g_len_known <= _59;
    end
    assign _325 = g_len_known ? _324 : _46;
    assign _737 = g_cnt + _864;
    assign _313 = _303 & _312;
    assign _327 = _313 & g_data_left;
    assign _738 = _327 ? _737 : _735;
    assign _312 = ~ _311;
    assign _739 = _312 ? _738 : _735;
    assign _712 = _428 ? _711 : _419;
    assign _710 = _358 ? _572 : g_last;
    assign _711 = _350 ? _710 : g_last;
    assign _713 = _303 ? _712 : _711;
    assign _715 = _106 ? _441 : _713;
    assign _60 = _715;
    always @(posedge _91) begin
        if (_89)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _424 = ~ g_last;
    assign _421 = _67 == _926;
    assign _425 = _421 ? _424 : gnd;
    assign _717 = _87 == _926;
    assign _718 = _717 ? _136 : g_prev;
    assign _719 = _303 ? _718 : g_prev;
    assign _721 = _106 ? _441 : _719;
    assign _61 = _721;
    always @(posedge _91) begin
        if (_89)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _418 = _136 == g_prev;
    assign _722 = _232 ? _136 : _414;
    assign _723 = _303 ? _414 : _722;
    assign _62 = _723;
    always @(posedge _91) begin
        if (_89)
            _414 <= _437;
        else
            _414 <= _62;
    end
    assign _410 = ~ _232;
    assign _725 = _232 ? _441 : _408;
    assign _727 = _303 ? _437 : _725;
    assign _729 = _106 ? _437 : _727;
    assign _63 = _729;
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
    assign _403 = _87 == _926;
    assign _419 = _403 ? _418 : _415;
    assign _426 = _419 == _425;
    assign _427 = ~ _426;
    assign _428 = _311 & _427;
    assign _740 = _428 ? _735 : _739;
    assign _731 = g_cnt + _864;
    assign _732 = g_data_left ? _731 : g_cnt;
    assign _733 = _311 ? g_cnt : _732;
    assign _734 = _358 ? _733 : g_cnt;
    assign _735 = _350 ? _734 : g_cnt;
    assign _741 = _303 ? _740 : _735;
    assign _743 = _106 ? _459 : _741;
    assign _64 = _743;
    always @(posedge _91) begin
        if (_89)
            g_cnt <= _459;
        else
            g_cnt <= _64;
    end
    assign g_data_left = g_cnt < _325;
    assign _571 = g_data_left ? _570 : _482;
    assign _572 = _311 ? _425 : _571;
    assign _749 = _572 == g_last;
    assign _747 = g_run == _370;
    assign _748 = ~ _747;
    assign _750 = _748 & _749;
    assign _754 = _750 ? _753 : _429;
    assign _745 = _67 == _933;
    assign _759 = _745 ? _758 : _754;
    assign _760 = _358 ? _759 : g_run;
    assign _761 = _350 ? _760 : g_run;
    assign _779 = _303 ? _778 : _761;
    assign _781 = _106 ? _370 : _779;
    assign _65 = _781;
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
    assign _857 = _358 ? _855 : _908;
    assign _851 = _145 & _143;
    assign _853 = _851 ? _933 : g_mode;
    assign _855 = _338 ? _933 : _853;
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
    assign _858 = _350 ? _857 : _855;
    assign _860 = _394 ? _115 : _858;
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
    assign _847 = ~ g_hoff;
    assign _844 = _145 & _143;
    assign _845 = _844 & _147;
    assign _846 = _845 ? _187 : g_hoff;
    assign _254 = _238 < g_ph;
    assign _255 = ~ _254;
    assign _195 = g_ph - _864;
    assign _830 = g_ph + _864;
    assign _831 = _258 ? _830 : g_ph;
    assign _832 = _252 ? _195 : _831;
    assign _834 = _150 ? _459 : _832;
    assign _836 = _834 + _864;
    assign _812 = 17'b00000000000000000;
    assign _813 = _809 == _812;
    assign _805 = { gnd,
                    _85 };
    always @(posedge _91) begin
        if (_89)
            _808 <= _812;
        else
            _808 <= _805;
    end
    assign _800 = 17'b00000000000000001;
    assign _799 = { gnd,
                    _85 };
    assign _801 = _799 - _800;
    always @(posedge _91) begin
        if (_89)
            _804 <= _812;
        else
            _804 <= _801;
    end
    assign _73 = cfg_div_frac;
    assign _817 = { gnd,
                    _73 };
    assign _819 = _818[7:0];
    assign _820 = _815 ? _819 : _790;
    assign _821 = _787 ? _820 : _790;
    assign _823 = _106 ? _522 : _821;
    assign _74 = _823;
    always @(posedge _91) begin
        if (_89)
            _790 <= _522;
        else
            _790 <= _74;
    end
    assign _816 = { gnd,
                    _790 };
    assign _818 = _816 + _817;
    assign _824 = _818[8:8];
    assign _825 = _815 ? _824 : g_extra;
    assign _826 = _787 ? _825 : g_extra;
    assign _828 = _106 ? _437 : _826;
    assign _75 = _828;
    always @(posedge _91) begin
        if (_89)
            g_extra <= _437;
        else
            g_extra <= _75;
    end
    assign _809 = g_extra ? _808 : _804;
    assign _795 = { gnd,
                    g_ph };
    assign _810 = _795 == _809;
    assign _257 = _232 & _256;
    assign _258 = _257 & g_hoff;
    assign _793 = ~ _258;
    assign _792 = ~ _252;
    assign _794 = _792 & _793;
    assign _811 = _794 & _810;
    assign _814 = _150 ? _813 : _811;
    assign _791 = ~ _97;
    assign _815 = _791 & _814;
    assign _838 = _815 ? _459 : _836;
    assign _786 = ~ _97;
    assign _77 = pkt_ready;
    assign _79 = pkt_tx;
    assign _337 = _145 & _79;
    assign _338 = _337 & _77;
    assign _783 = _145 & _143;
    assign _782 = _119 | _121;
    assign _784 = _782 | _783;
    assign _785 = _784 | _338;
    assign _787 = _785 & _786;
    assign _839 = _787 ? _838 : g_ph;
    assign _841 = _106 ? _459 : _839;
    assign _80 = _841;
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
                    _926 };
    assign _241 = _240[18:18];
    assign _242 = ~ _241;
    assign _244 = { _242,
                    _243 };
    assign _249 = _244 < _248;
    assign _842 = _249 | _256;
    assign _843 = _232 & _842;
    assign _848 = _843 ? _847 : _846;
    assign _850 = _106 ? _437 : _848;
    assign _83 = _850;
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
    assign _121 = g_mode == _908;
    assign _152 = _119 | _121;
    assign _151 = _143 & _147;
    assign _153 = _151 & _152;
    assign _232 = _153 & _231;
    assign _250 = _232 & _249;
    assign _252 = _250 & _251;
    assign _278 = _252 ? _277 : _276;
    assign _87 = cfg_code;
    assign _147 = _87 == _933;
    assign _148 = ~ _147;
    assign _145 = g_mode == _926;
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
    assign _912 = _303 ? _911 : _860;
    assign _914 = _104 ? _115 : _912;
    assign _101 = crc_cmd;
    assign _921 = _101 ? _920 : _914;
    assign _928 = _106 ? _927 : _921;
    assign _930 = _108 ? _115 : _928;
    assign _102 = _930;
    always @(posedge _91) begin
        if (_89)
            g_mode <= _115;
        else
            g_mode <= _102;
    end
    assign _119 = g_mode == _933;
    assign _381 = _119 & _380;
    assign _382 = _381 & _23;
    assign _384 = _382 & _383;
    assign _388 = _384 & _387;
    assign _389 = _388 & _302;
    assign _394 = _389 & _393;
    assign _948 = _394 ? _441 : _946;
    assign _104 = end_;
    assign _950 = _104 ? _441 : _948;
    assign _106 = go;
    assign _952 = _106 ? _441 : _950;
    assign _108 = reset;
    assign _954 = _108 ? _441 : _952;
    assign _109 = _954;
    always @(posedge _91) begin
        if (_89)
            _391 <= vdd;
        else
            _391 <= _109;
    end
    assign out = _391;
    assign pop = _545;
    assign push = _537;
    assign push_data = g_byte;
    assign done_ = _121;
    assign crc_ok = _502;
    assign sync_hit = _450;
    assign error = _438;
    assign err_kind = _397;
    assign active = _379;
    assign lost = _378;

endmodule
