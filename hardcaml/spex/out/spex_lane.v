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

    wire _373;
    wire [2:0] _366;
    wire _367;
    wire _368;
    wire _122;
    wire _111;
    wire _112;
    wire _113;
    wire _123;
    wire _369;
    wire _374;
    wire _375;
    wire [2:0] _425;
    wire [2:0] _426;
    wire [2:0] _395;
    wire [2:0] _394;
    wire [2:0] _396;
    wire [2:0] _397;
    wire [2:0] _427;
    wire [2:0] _429;
    wire [2:0] _431;
    wire [2:0] _3;
    reg [2:0] _393;
    wire _433;
    wire _437;
    wire _438;
    wire _436;
    wire _439;
    wire _441;
    wire _443;
    wire _5;
    reg _434;
    wire [15:0] _455;
    wire [15:0] _453;
    wire [15:0] _454;
    wire _456;
    wire _447;
    wire _457;
    wire _459;
    wire _460;
    wire _461;
    wire _462;
    wire _464;
    wire _466;
    wire _7;
    reg _446;
    wire [15:0] _10;
    wire [15:0] _12;
    wire [15:0] _507;
    wire [15:0] _508;
    wire [15:0] _509;
    wire _511;
    wire _479;
    wire _480;
    wire _482;
    wire _483;
    wire _484;
    wire _485;
    wire _487;
    wire _13;
    reg g_crc_bad;
    wire _481;
    wire _501;
    wire [5:0] _499;
    wire _500;
    wire _502;
    wire _503;
    wire _504;
    wire _505;
    wire _506;
    wire _491;
    wire _489;
    wire _488;
    wire _490;
    wire _492;
    wire _14;
    reg g_resid_chk;
    wire _512;
    wire _514;
    wire _516;
    wire _15;
    reg _498;
    wire _528;
    wire [2:0] _364;
    wire _356;
    wire g_tx_bit;
    wire _357;
    wire _358;
    wire _359;
    wire [2:0] _365;
    wire _525;
    wire _526;
    wire _523;
    wire _527;
    wire _529;
    reg _532;
    wire [2:0] _370;
    wire _371;
    wire g_rx_push;
    reg g_push_r;
    wire _533;
    wire _540;
    wire _539;
    wire _541;
    wire _569;
    wire _570;
    wire _21;
    reg _544;
    wire _938;
    wire _936;
    wire _937;
    reg _939;
    wire _940;
    wire _941;
    wire _933;
    wire [1:0] _929;
    wire _930;
    wire _927;
    wire _928;
    wire _931;
    wire _932;
    wire _934;
    wire _942;
    wire _388;
    wire _389;
    wire _382;
    wire _383;
    wire _379;
    wire _23;
    wire _376;
    wire [1:0] _115;
    wire [1:0] _922;
    wire _918;
    wire _919;
    wire _920;
    wire [1:0] _923;
    wire _911;
    wire _912;
    wire _913;
    wire _914;
    wire [1:0] _916;
    wire [1:0] _904;
    wire [2:0] _897;
    wire [2:0] _894;
    wire _890;
    wire _888;
    wire _889;
    wire _891;
    wire [2:0] _895;
    wire _886;
    wire [2:0] _898;
    wire _899;
    wire [2:0] _880;
    wire _876;
    wire _874;
    wire _875;
    wire _877;
    wire [2:0] _881;
    wire _872;
    wire [2:0] _883;
    wire _884;
    wire _900;
    wire _901;
    wire _902;
    wire _868;
    wire [5:0] _865;
    wire _866;
    wire _869;
    wire [15:0] _860;
    wire [15:0] _861;
    wire _862;
    wire _859;
    wire _863;
    wire _857;
    wire _858;
    wire _864;
    wire _870;
    wire _903;
    wire [1:0] _905;
    wire [1:0] _907;
    wire [2:0] _25;
    wire [2:0] _771;
    wire [2:0] _772;
    wire [2:0] _767;
    wire _763;
    wire _761;
    wire _762;
    wire _764;
    wire [2:0] _768;
    wire _759;
    wire [2:0] _773;
    wire [2:0] _774;
    wire [2:0] _753;
    wire [2:0] _754;
    wire [2:0] _749;
    wire _565;
    wire _564;
    wire _563;
    wire _562;
    wire _561;
    wire _560;
    wire _559;
    wire _555;
    wire _554;
    wire _553;
    wire _552;
    wire _551;
    wire _550;
    wire _549;
    wire [7:0] _545;
    wire [7:0] _27;
    wire _29;
    wire [7:0] _546;
    wire [7:0] _518;
    wire [6:0] _577;
    wire [7:0] _578;
    wire [6:0] _575;
    wire [7:0] _576;
    wire [7:0] _579;
    wire [7:0] _580;
    wire [7:0] _581;
    wire [7:0] _582;
    wire [7:0] _583;
    wire [7:0] _571;
    wire [7:0] _572;
    wire [7:0] _573;
    wire [7:0] _574;
    wire [7:0] _584;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _537;
    wire _534;
    wire _535;
    wire _538;
    wire [7:0] _547;
    wire _548;
    wire [7:0] _556;
    wire _32;
    wire [7:0] _557;
    wire _558;
    wire [2:0] _592;
    wire [5:0] _328;
    wire _329;
    wire _330;
    wire [9:0] _325;
    wire [9:0] _324;
    wire _326;
    wire _327;
    wire _331;
    wire _332;
    wire [2:0] _593;
    wire [2:0] _594;
    wire [2:0] _595;
    wire [2:0] _596;
    wire [2:0] _586;
    wire [2:0] _587;
    wire [2:0] _588;
    wire [2:0] _589;
    wire [2:0] _590;
    wire [2:0] _597;
    wire [2:0] _599;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _566;
    wire _35;
    wire [31:0] _475;
    wire [31:0] _37;
    wire [30:0] _650;
    wire [31:0] _652;
    wire _643;
    wire _644;
    wire [31:0] _646;
    wire [30:0] _640;
    wire [31:0] _642;
    wire [31:0] _647;
    wire [5:0] _636;
    wire _637;
    wire _638;
    wire [9:0] _631;
    wire _633;
    wire _634;
    wire _630;
    wire _635;
    wire _639;
    wire [31:0] _648;
    wire [31:0] _649;
    wire [5:0] _39;
    wire [5:0] _607;
    wire [5:0] _608;
    wire [5:0] _609;
    wire [5:0] _610;
    wire [5:0] _601;
    wire [5:0] _602;
    wire [5:0] _603;
    wire [5:0] _604;
    wire [5:0] _605;
    wire [5:0] _611;
    wire [5:0] _612;
    wire [5:0] _614;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _352;
    wire _353;
    wire _471;
    wire _470;
    wire _472;
    wire _473;
    wire [31:0] _653;
    wire [31:0] _654;
    wire [31:0] _655;
    wire [31:0] _42;
    wire _621;
    wire _622;
    wire [31:0] _624;
    wire [30:0] _618;
    wire [31:0] _620;
    wire [31:0] _625;
    wire [30:0] _615;
    wire [31:0] _617;
    wire [31:0] _626;
    wire [31:0] _627;
    wire [31:0] _628;
    wire [31:0] _629;
    wire [31:0] _656;
    wire [31:0] _657;
    wire [31:0] _659;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _477;
    wire _478;
    wire [7:0] _675;
    wire [7:0] _676;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _320;
    wire [15:0] _46;
    wire [14:0] _451;
    wire [15:0] _452;
    wire [15:0] _677;
    wire [15:0] _678;
    wire [15:0] _679;
    wire [15:0] _681;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _667;
    wire [3:0] _49;
    wire _668;
    wire [3:0] _669;
    wire [7:0] _671;
    wire [5:0] _51;
    wire [7:0] _665;
    wire [7:0] _672;
    wire [15:0] _673;
    wire _674;
    wire _702;
    wire [5:0] _53;
    wire [5:0] _688;
    wire _689;
    wire [9:0] _684;
    wire _686;
    wire _55;
    wire _682;
    wire _57;
    wire _683;
    wire _687;
    wire _690;
    wire _692;
    wire _693;
    wire _694;
    wire _695;
    wire _696;
    wire _698;
    wire _700;
    wire _58;
    reg g_len_cap;
    wire _703;
    wire _705;
    wire _59;
    reg g_len_known;
    wire [15:0] _321;
    wire [15:0] _733;
    wire _309;
    wire _323;
    wire [15:0] _734;
    wire _308;
    wire [15:0] _735;
    wire _708;
    wire _706;
    wire _707;
    wire _709;
    wire _711;
    wire _60;
    reg g_last;
    wire _420;
    wire _417;
    wire _421;
    wire _713;
    wire _714;
    wire _715;
    wire _717;
    wire _61;
    reg g_prev;
    wire _414;
    wire _718;
    wire _719;
    wire _62;
    reg _410;
    wire _406;
    wire _721;
    wire _723;
    wire _725;
    wire _63;
    reg _404;
    wire _400;
    wire _401;
    wire _405;
    wire _407;
    wire _411;
    wire _399;
    wire _415;
    wire _422;
    wire _423;
    wire _424;
    wire [15:0] _736;
    wire [15:0] _727;
    wire [15:0] _728;
    wire [15:0] _729;
    wire [15:0] _730;
    wire [15:0] _731;
    wire [15:0] _737;
    wire [15:0] _739;
    wire [15:0] _64;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _567;
    wire _568;
    wire _745;
    wire _743;
    wire _744;
    wire _746;
    wire [2:0] _750;
    wire _741;
    wire [2:0] _755;
    wire [2:0] _756;
    wire [2:0] _757;
    wire [2:0] _775;
    wire [2:0] _777;
    wire [2:0] _65;
    reg [2:0] g_run;
    wire _306;
    wire [1:0] _67;
    wire _301;
    wire _302;
    wire _307;
    wire _347;
    wire _354;
    wire [1:0] _853;
    wire _847;
    wire [1:0] _849;
    wire [1:0] _851;
    wire _342;
    wire _339;
    wire _338;
    wire _340;
    wire _343;
    wire _344;
    wire _345;
    wire _336;
    wire _335;
    wire _337;
    wire _346;
    wire [1:0] _854;
    wire [1:0] _856;
    wire _295;
    wire _296;
    reg _292;
    wire _293;
    wire _285;
    wire _284;
    wire _283;
    wire _282;
    wire _281;
    wire _280;
    wire _279;
    wire _278;
    wire [2:0] _69;
    reg _286;
    reg _289;
    wire _294;
    wire _71;
    wire _297;
    wire _276;
    wire _273;
    wire [13:0] _264;
    wire [15:0] _265;
    wire [14:0] _261;
    wire [15:0] _262;
    wire [15:0] _266;
    wire [14:0] _258;
    wire [15:0] _259;
    wire _256;
    wire [15:0] _267;
    reg [15:0] _270;
    wire _271;
    wire _255;
    wire _272;
    wire _247;
    wire [17:0] _224;
    wire [18:0] _220;
    wire [18:0] _218;
    reg [18:0] _221;
    wire _222;
    wire _223;
    wire [18:0] _225;
    wire [17:0] _216;
    wire _214;
    wire _215;
    wire [18:0] _217;
    wire _226;
    wire [17:0] _211;
    wire _206;
    wire _205;
    wire _207;
    wire [16:0] _201;
    wire _194;
    wire [1:0] _195;
    wire [3:0] _196;
    wire [7:0] _197;
    wire [15:0] _198;
    wire [16:0] _199;
    wire [16:0] _192;
    wire [16:0] _200;
    wire _184;
    wire _843;
    wire _840;
    wire _841;
    wire _842;
    wire _250;
    wire _251;
    wire [15:0] _191;
    wire [15:0] _826;
    wire [15:0] _827;
    wire [15:0] _828;
    wire [15:0] _830;
    wire [15:0] _832;
    wire [16:0] _808;
    wire _809;
    wire [16:0] _801;
    reg [16:0] _804;
    wire [16:0] _796;
    wire [16:0] _795;
    wire [16:0] _797;
    reg [16:0] _800;
    wire [7:0] _73;
    wire [8:0] _813;
    wire [7:0] _815;
    wire [7:0] _816;
    wire [7:0] _817;
    wire [7:0] _819;
    wire [7:0] _74;
    reg [7:0] _786;
    wire [8:0] _812;
    wire [8:0] _814;
    wire _820;
    wire _821;
    wire _822;
    wire _824;
    wire _75;
    reg g_extra;
    wire [16:0] _805;
    wire [16:0] _791;
    wire _806;
    wire _253;
    wire _254;
    wire _789;
    wire _788;
    wire _790;
    wire _807;
    wire _810;
    wire _787;
    wire _811;
    wire [15:0] _834;
    wire _782;
    wire _77;
    wire _79;
    wire _333;
    wire _334;
    wire _779;
    wire _778;
    wire _780;
    wire _781;
    wire _783;
    wire [15:0] _835;
    wire [15:0] _837;
    wire [15:0] _80;
    reg [15:0] g_ph;
    wire _249;
    wire _178;
    wire _177;
    wire _176;
    wire _175;
    wire _174;
    wire _173;
    wire _172;
    wire [7:0] _82;
    wire _171;
    reg _179;
    reg _182;
    wire _183;
    wire _203;
    wire _204;
    wire _252;
    wire [17:0] _243;
    wire _241;
    wire _242;
    wire [18:0] _244;
    wire [17:0] _239;
    wire [14:0] _230;
    wire [15:0] _231;
    reg [15:0] _234;
    wire gnd;
    wire [18:0] _236;
    wire _237;
    wire _238;
    wire [18:0] _240;
    wire _245;
    wire _838;
    wire _839;
    wire _844;
    wire _846;
    wire _83;
    reg g_hoff;
    wire _185;
    wire [16:0] _202;
    wire [18:0] _208;
    wire _209;
    wire _210;
    wire [18:0] _212;
    wire [17:0] _166;
    wire [18:0] _159;
    wire [15:0] _85;
    wire [14:0] _155;
    wire [18:0] _157;
    wire [18:0] _160;
    reg [18:0] _163;
    wire _164;
    wire _165;
    wire [18:0] _167;
    wire _213;
    wire _227;
    wire _121;
    wire _152;
    wire _151;
    wire _153;
    wire _228;
    wire _246;
    wire _248;
    wire _274;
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
    wire _277;
    wire _97;
    wire _298;
    wire _99;
    wire _124;
    wire _299;
    wire [1:0] _908;
    wire [1:0] _910;
    wire _101;
    wire [1:0] _917;
    wire [1:0] _924;
    wire [1:0] _926;
    wire [1:0] _102;
    reg [1:0] g_mode;
    wire _119;
    wire _377;
    wire _378;
    wire _380;
    wire _384;
    wire _385;
    wire _390;
    wire _944;
    wire _104;
    wire _946;
    wire _106;
    wire _948;
    wire _108;
    wire _950;
    wire _109;
    reg _387;
    assign _373 = ~ g_rx_push;
    assign _366 = 3'b000;
    assign _367 = _365 == _366;
    assign _368 = ~ _367;
    assign _122 = _119 | _121;
    assign _111 = ~ _104;
    assign _112 = _108 & _111;
    assign _113 = _112 & _99;
    assign _123 = _113 & _122;
    assign _369 = _123 & _368;
    assign _374 = _369 & _373;
    assign _375 = _145 | _119;
    assign _425 = 3'b001;
    assign _426 = _424 ? _425 : _397;
    assign _395 = 3'b100;
    assign _394 = 3'b010;
    assign _396 = _387 ? _395 : _394;
    assign _397 = _390 ? _396 : _393;
    assign _427 = _299 ? _426 : _397;
    assign _429 = _106 ? _366 : _427;
    assign _431 = _108 ? _366 : _429;
    assign _3 = _431;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _393 <= _366;
        else
            _393 <= _3;
    end
    assign _433 = 1'b0;
    assign _437 = 1'b1;
    assign _438 = _424 ? _437 : _436;
    assign _436 = _390 ? _437 : _434;
    assign _439 = _299 ? _438 : _436;
    assign _441 = _106 ? _433 : _439;
    assign _443 = _108 ? _433 : _441;
    assign _5 = _443;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _434 <= _433;
        else
            _434 <= _5;
    end
    assign _455 = 16'b0000000000000000;
    assign _453 = _452 ^ _12;
    assign _454 = _453 & _10;
    assign _456 = _454 == _455;
    assign _447 = ~ _55;
    assign _457 = _447 & _456;
    assign _459 = _457 ? _437 : _446;
    assign _460 = _308 ? _459 : _446;
    assign _461 = _424 ? _446 : _460;
    assign _462 = _299 ? _461 : _446;
    assign _464 = _106 ? _433 : _462;
    assign _466 = _108 ? _433 : _464;
    assign _7 = _466;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _446 <= _433;
        else
            _446 <= _7;
    end
    assign _10 = cfg_sync_mask;
    assign _12 = cfg_sync;
    assign _507 = g_crc[31:16];
    assign _508 = _507 ^ _12;
    assign _509 = _508 & _10;
    assign _511 = _509 == _455;
    assign _479 = _415 == _478;
    assign _480 = ~ _479;
    assign _482 = _473 ? _481 : g_crc_bad;
    assign _483 = _308 ? _482 : g_crc_bad;
    assign _484 = _424 ? g_crc_bad : _483;
    assign _485 = _299 ? _484 : g_crc_bad;
    assign _487 = _106 ? _433 : _485;
    assign _13 = _487;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_crc_bad <= _433;
        else
            g_crc_bad <= _13;
    end
    assign _481 = g_crc_bad | _480;
    assign _501 = ~ _481;
    assign _499 = 6'b000001;
    assign _500 = g_left == _499;
    assign _502 = _500 ? _501 : _498;
    assign _503 = _473 ? _502 : _498;
    assign _504 = _308 ? _503 : _498;
    assign _505 = _424 ? _498 : _504;
    assign _506 = _299 ? _505 : _498;
    assign _491 = ~ _108;
    assign _489 = ~ _106;
    assign _488 = g_rx_push & _55;
    assign _490 = _488 & _489;
    assign _492 = _490 & _491;
    assign _14 = _492;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_resid_chk <= _433;
        else
            g_resid_chk <= _14;
    end
    assign _512 = g_resid_chk ? _511 : _506;
    assign _514 = _106 ? _433 : _512;
    assign _516 = _108 ? _433 : _514;
    assign _15 = _516;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _498 <= _433;
        else
            _498 <= _15;
    end
    assign _528 = ~ g_rx_push;
    assign _364 = g_bitpos + _425;
    assign _356 = ~ _307;
    assign g_tx_bit = _346 & _354;
    assign _357 = g_tx_bit & _356;
    assign _358 = _357 & g_data_left;
    assign _359 = _332 | _358;
    assign _365 = _359 ? _364 : g_bitpos;
    assign _525 = _365 == _366;
    assign _526 = ~ _525;
    assign _523 = _104 & _99;
    assign _527 = _523 & _526;
    assign _529 = _527 & _528;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _532 <= _433;
        else
            _532 <= _529;
    end
    assign _370 = 3'b111;
    assign _371 = g_bitpos == _370;
    assign g_rx_push = _332 & _371;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_push_r <= _433;
        else
            g_push_r <= g_rx_push;
    end
    assign _533 = g_push_r | _532;
    assign _540 = ~ _29;
    assign _539 = _346 & _538;
    assign _541 = _539 & _540;
    assign _569 = _354 ? _568 : _544;
    assign _570 = _346 ? _569 : _544;
    assign _21 = _570;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _544 <= _433;
        else
            _544 <= _21;
    end
    assign _938 = ~ _568;
    assign _936 = ~ _387;
    assign _937 = _568 ? _387 : _936;
    always @* begin
        case (_87)
        0:
            _939 = _568;
        1:
            _939 = _937;
        2:
            _939 = _938;
        default:
            _939 = _568;
        endcase
    end
    assign _940 = _354 ? _939 : _437;
    assign _941 = _346 ? _940 : _387;
    assign _933 = ~ _345;
    assign _929 = 2'b10;
    assign _930 = _87 == _929;
    assign _927 = ~ _99;
    assign _928 = _119 & _927;
    assign _931 = _928 & _930;
    assign _932 = _931 & _298;
    assign _934 = _932 & _933;
    assign _942 = _934 ? _544 : _941;
    assign _388 = _136 == _387;
    assign _389 = ~ _388;
    assign _382 = _87 == _929;
    assign _383 = ~ _382;
    assign _379 = ~ _97;
    assign _23 = cfg_readback;
    assign _376 = ~ _99;
    assign _115 = 2'b00;
    assign _922 = 2'b01;
    assign _918 = ~ _97;
    assign _919 = _99 & _918;
    assign _920 = _919 | _79;
    assign _923 = _920 ? _922 : _929;
    assign _911 = ~ _354;
    assign _912 = _346 & _911;
    assign _913 = _121 | _912;
    assign _914 = _913 | _903;
    assign _916 = _914 ? _929 : _910;
    assign _904 = 2'b11;
    assign _897 = g_run + _425;
    assign _894 = g_run + _425;
    assign _890 = vdd == g_last;
    assign _888 = g_run == _366;
    assign _889 = ~ _888;
    assign _891 = _889 & _890;
    assign _895 = _891 ? _894 : _425;
    assign _886 = _67 == _929;
    assign _898 = _886 ? _897 : _895;
    assign _899 = _898 == _25;
    assign _880 = g_run + _425;
    assign _876 = gnd == g_last;
    assign _874 = g_run == _366;
    assign _875 = ~ _874;
    assign _877 = _875 & _876;
    assign _881 = _877 ? _880 : _425;
    assign _872 = _67 == _929;
    assign _883 = _872 ? _366 : _881;
    assign _884 = _883 == _25;
    assign _900 = _415 ? _899 : _884;
    assign _901 = _302 & _900;
    assign _902 = ~ _901;
    assign _868 = g_left == _499;
    assign _865 = 6'b000000;
    assign _866 = g_left == _865;
    assign _869 = _473 ? _868 : _866;
    assign _860 = 16'b0000000000000001;
    assign _861 = g_cnt + _860;
    assign _862 = _861 == _321;
    assign _859 = g_cnt == _321;
    assign _863 = _323 ? _862 : _859;
    assign _857 = ~ _424;
    assign _858 = _299 & _857;
    assign _864 = _858 & _863;
    assign _870 = _864 & _869;
    assign _903 = _870 & _902;
    assign _905 = _903 ? _904 : _856;
    assign _907 = _424 ? _115 : _905;
    assign _25 = cfg_stuff_len;
    assign _771 = g_run + _425;
    assign _772 = _415 ? _771 : _366;
    assign _767 = g_run + _425;
    assign _763 = _415 == g_last;
    assign _761 = g_run == _366;
    assign _762 = ~ _761;
    assign _764 = _762 & _763;
    assign _768 = _764 ? _767 : _425;
    assign _759 = _67 == _929;
    assign _773 = _759 ? _772 : _768;
    assign _774 = _424 ? _757 : _773;
    assign _753 = g_run + _425;
    assign _754 = _568 ? _753 : _366;
    assign _749 = g_run + _425;
    assign _565 = _557[7:7];
    assign _564 = _557[6:6];
    assign _563 = _557[5:5];
    assign _562 = _557[4:4];
    assign _561 = _557[3:3];
    assign _560 = _557[2:2];
    assign _559 = _557[1:1];
    assign _555 = _547[7:7];
    assign _554 = _547[6:6];
    assign _553 = _547[5:5];
    assign _552 = _547[4:4];
    assign _551 = _547[3:3];
    assign _550 = _547[2:2];
    assign _549 = _547[1:1];
    assign _545 = 8'b11111111;
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _546 = _29 ? _545 : _27;
    assign _518 = 8'b00000000;
    assign _577 = g_byte[7:1];
    assign _578 = { _415,
                    _577 };
    assign _575 = g_byte[6:0];
    assign _576 = { _575,
                    _415 };
    assign _579 = _32 ? _578 : _576;
    assign _580 = _332 ? _579 : _574;
    assign _581 = _323 ? _580 : _574;
    assign _582 = _308 ? _581 : _574;
    assign _583 = _424 ? _574 : _582;
    assign _571 = g_data_left ? _547 : g_byte;
    assign _572 = _307 ? g_byte : _571;
    assign _573 = _354 ? _572 : g_byte;
    assign _574 = _346 ? _573 : g_byte;
    assign _584 = _299 ? _583 : _574;
    assign _30 = _584;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_byte <= _518;
        else
            g_byte <= _30;
    end
    assign _537 = g_bitpos == _366;
    assign _534 = ~ _307;
    assign _535 = _534 & g_data_left;
    assign _538 = _535 & _537;
    assign _547 = _538 ? _546 : g_byte;
    assign _548 = _547[0:0];
    assign _556 = { _548,
                    _549,
                    _550,
                    _551,
                    _552,
                    _553,
                    _554,
                    _555 };
    assign _32 = cfg_lsb_first;
    assign _557 = _32 ? _547 : _556;
    assign _558 = _557[0:0];
    assign _592 = g_bitpos + _425;
    assign _328 = g_cnt[5:0];
    assign _329 = _328 < _51;
    assign _330 = ~ _329;
    assign _325 = 10'b0000000000;
    assign _324 = g_cnt[15:6];
    assign _326 = _324 == _325;
    assign _327 = ~ _326;
    assign _331 = _327 | _330;
    assign _332 = _323 & _331;
    assign _593 = _332 ? _592 : _590;
    assign _594 = _323 ? _593 : _590;
    assign _595 = _308 ? _594 : _590;
    assign _596 = _424 ? _590 : _595;
    assign _586 = g_bitpos + _425;
    assign _587 = g_data_left ? _586 : g_bitpos;
    assign _588 = _307 ? g_bitpos : _587;
    assign _589 = _354 ? _588 : g_bitpos;
    assign _590 = _346 ? _589 : g_bitpos;
    assign _597 = _299 ? _596 : _590;
    assign _599 = _106 ? _366 : _597;
    assign _33 = _599;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_bitpos <= _366;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _566 = _558;
        1:
            _566 = _559;
        2:
            _566 = _560;
        3:
            _566 = _561;
        4:
            _566 = _562;
        5:
            _566 = _563;
        6:
            _566 = _564;
        default:
            _566 = _565;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _475 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _650 = g_crc[30:0];
    assign _652 = { _650,
                    _433 };
    assign _643 = g_crc[31:31];
    assign _644 = _415 ^ _643;
    assign _646 = _644 ? _42 : _475;
    assign _640 = g_crc[30:0];
    assign _642 = { _640,
                    _433 };
    assign _647 = _642 ^ _646;
    assign _636 = g_cnt[5:0];
    assign _637 = _636 < _53;
    assign _638 = ~ _637;
    assign _631 = g_cnt[15:6];
    assign _633 = _631 == _325;
    assign _634 = ~ _633;
    assign _630 = ~ _55;
    assign _635 = _630 | _634;
    assign _639 = _635 | _638;
    assign _648 = _639 ? _647 : _629;
    assign _649 = _323 ? _648 : _629;
    assign _39 = cfg_crc_width;
    assign _607 = g_left - _499;
    assign _608 = _473 ? _607 : _605;
    assign _609 = _308 ? _608 : _605;
    assign _610 = _424 ? _605 : _609;
    assign _601 = g_left - _499;
    assign _602 = g_data_left ? g_left : _601;
    assign _603 = _307 ? g_left : _602;
    assign _604 = _354 ? _603 : g_left;
    assign _605 = _346 ? _604 : g_left;
    assign _611 = _299 ? _610 : _605;
    assign _612 = _101 ? _39 : _611;
    assign _614 = _106 ? _865 : _612;
    assign _40 = _614;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_left <= _865;
        else
            g_left <= _40;
    end
    assign _352 = g_left == _865;
    assign _353 = ~ _352;
    assign _471 = ~ g_data_left;
    assign _470 = _299 & _308;
    assign _472 = _470 & _471;
    assign _473 = _472 & _353;
    assign _653 = _473 ? _652 : _649;
    assign _654 = _308 ? _653 : _629;
    assign _655 = _424 ? _629 : _654;
    assign _42 = cfg_poly;
    assign _621 = g_crc[31:31];
    assign _622 = _568 ^ _621;
    assign _624 = _622 ? _42 : _475;
    assign _618 = g_crc[30:0];
    assign _620 = { _618,
                    _433 };
    assign _625 = _620 ^ _624;
    assign _615 = g_crc[30:0];
    assign _617 = { _615,
                    _433 };
    assign _626 = g_data_left ? _625 : _617;
    assign _627 = _307 ? g_crc : _626;
    assign _628 = _354 ? _627 : g_crc;
    assign _629 = _346 ? _628 : g_crc;
    assign _656 = _299 ? _655 : _629;
    assign _657 = _106 ? _37 : _656;
    assign _659 = _108 ? _475 : _657;
    assign _43 = _659;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_crc <= _475;
        else
            g_crc <= _43;
    end
    assign _477 = g_crc[31:31];
    assign _478 = _477 ^ _35;
    assign _675 = _674 ? _672 : g_lim;
    assign _676 = g_len_cap ? _675 : g_lim;
    assign _44 = _676;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_lim <= _518;
        else
            g_lim <= _44;
    end
    assign _320 = { _518,
                    g_lim };
    assign _46 = cfg_frame_bits;
    assign _451 = g_sr[14:0];
    assign _452 = { _451,
                    _415 };
    assign _677 = _308 ? _452 : g_sr;
    assign _678 = _424 ? g_sr : _677;
    assign _679 = _299 ? _678 : g_sr;
    assign _681 = _106 ? _455 : _679;
    assign _47 = _681;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_sr <= _455;
        else
            g_sr <= _47;
    end
    assign _667 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _668 = _49 < _667;
    assign _669 = _668 ? _49 : _667;
    assign _671 = { _433,
                    _669,
                    _366 };
    assign _51 = cfg_skip;
    assign _665 = { _115,
                    _51 };
    assign _672 = _665 + _671;
    assign _673 = { _518,
                    _672 };
    assign _674 = _673 < _46;
    assign _702 = _674 ? _437 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _688 = g_cnt[5:0];
    assign _689 = _688 == _53;
    assign _684 = g_cnt[15:6];
    assign _686 = _684 == _325;
    assign _55 = cfg_crc_resid;
    assign _682 = ~ _55;
    assign _57 = cfg_len_en;
    assign _683 = _57 & _682;
    assign _687 = _683 & _686;
    assign _690 = _687 & _689;
    assign _692 = _690 ? _437 : g_len_cap;
    assign _693 = _323 ? _692 : g_len_cap;
    assign _694 = _308 ? _693 : g_len_cap;
    assign _695 = _424 ? g_len_cap : _694;
    assign _696 = _299 ? _695 : g_len_cap;
    assign _698 = g_len_cap ? _433 : _696;
    assign _700 = _106 ? _433 : _698;
    assign _58 = _700;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_len_cap <= _433;
        else
            g_len_cap <= _58;
    end
    assign _703 = g_len_cap ? _702 : g_len_known;
    assign _705 = _106 ? _433 : _703;
    assign _59 = _705;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_len_known <= _433;
        else
            g_len_known <= _59;
    end
    assign _321 = g_len_known ? _320 : _46;
    assign _733 = g_cnt + _860;
    assign _309 = _299 & _308;
    assign _323 = _309 & g_data_left;
    assign _734 = _323 ? _733 : _731;
    assign _308 = ~ _307;
    assign _735 = _308 ? _734 : _731;
    assign _708 = _424 ? _707 : _415;
    assign _706 = _354 ? _568 : g_last;
    assign _707 = _346 ? _706 : g_last;
    assign _709 = _299 ? _708 : _707;
    assign _711 = _106 ? _437 : _709;
    assign _60 = _711;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _420 = ~ g_last;
    assign _417 = _67 == _922;
    assign _421 = _417 ? _420 : gnd;
    assign _713 = _87 == _922;
    assign _714 = _713 ? _136 : g_prev;
    assign _715 = _299 ? _714 : g_prev;
    assign _717 = _106 ? _437 : _715;
    assign _61 = _717;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _414 = _136 == g_prev;
    assign _718 = _228 ? _136 : _410;
    assign _719 = _299 ? _410 : _718;
    assign _62 = _719;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _410 <= _433;
        else
            _410 <= _62;
    end
    assign _406 = ~ _228;
    assign _721 = _228 ? _437 : _404;
    assign _723 = _299 ? _433 : _721;
    assign _725 = _106 ? _433 : _723;
    assign _63 = _725;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _404 <= _433;
        else
            _404 <= _63;
    end
    assign _400 = ~ _97;
    assign _401 = _147 & _400;
    assign _405 = _401 & _404;
    assign _407 = _405 & _406;
    assign _411 = _407 ? _410 : _136;
    assign _399 = _87 == _922;
    assign _415 = _399 ? _414 : _411;
    assign _422 = _415 == _421;
    assign _423 = ~ _422;
    assign _424 = _307 & _423;
    assign _736 = _424 ? _731 : _735;
    assign _727 = g_cnt + _860;
    assign _728 = g_data_left ? _727 : g_cnt;
    assign _729 = _307 ? g_cnt : _728;
    assign _730 = _354 ? _729 : g_cnt;
    assign _731 = _346 ? _730 : g_cnt;
    assign _737 = _299 ? _736 : _731;
    assign _739 = _106 ? _455 : _737;
    assign _64 = _739;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_cnt <= _455;
        else
            g_cnt <= _64;
    end
    assign g_data_left = g_cnt < _321;
    assign _567 = g_data_left ? _566 : _478;
    assign _568 = _307 ? _421 : _567;
    assign _745 = _568 == g_last;
    assign _743 = g_run == _366;
    assign _744 = ~ _743;
    assign _746 = _744 & _745;
    assign _750 = _746 ? _749 : _425;
    assign _741 = _67 == _929;
    assign _755 = _741 ? _754 : _750;
    assign _756 = _354 ? _755 : g_run;
    assign _757 = _346 ? _756 : g_run;
    assign _775 = _299 ? _774 : _757;
    assign _777 = _106 ? _366 : _775;
    assign _65 = _777;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_run <= _366;
        else
            g_run <= _65;
    end
    assign _306 = g_run == _25;
    assign _67 = cfg_stuff;
    assign _301 = _67 == _115;
    assign _302 = ~ _301;
    assign _307 = _302 & _306;
    assign _347 = _307 | g_data_left;
    assign _354 = _347 | _353;
    assign _853 = _354 ? _851 : _904;
    assign _847 = _145 & _143;
    assign _849 = _847 ? _929 : g_mode;
    assign _851 = _334 ? _929 : _849;
    assign _342 = g_ph == _455;
    assign _339 = ~ _254;
    assign _338 = ~ _248;
    assign _340 = _338 & _339;
    assign _343 = _340 & _342;
    assign _344 = _150 ? vdd : _343;
    assign _345 = _97 ? _297 : _344;
    assign _336 = ~ _99;
    assign _335 = _119 | _334;
    assign _337 = _335 & _336;
    assign _346 = _337 & _345;
    assign _854 = _346 ? _853 : _851;
    assign _856 = _390 ? _115 : _854;
    assign _295 = ~ _289;
    assign _296 = _292 & _295;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _292 <= _433;
        else
            _292 <= _289;
    end
    assign _293 = ~ _292;
    assign _285 = _93[7:7];
    assign _284 = _93[6:6];
    assign _283 = _93[5:5];
    assign _282 = _93[4:4];
    assign _281 = _93[3:3];
    assign _280 = _93[2:2];
    assign _279 = _93[1:1];
    assign _278 = _93[0:0];
    assign _69 = cfg_clk_pin;
    always @* begin
        case (_69)
        0:
            _286 = _278;
        1:
            _286 = _279;
        2:
            _286 = _280;
        3:
            _286 = _281;
        4:
            _286 = _282;
        5:
            _286 = _283;
        6:
            _286 = _284;
        default:
            _286 = _285;
        endcase
    end
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _289 <= _433;
        else
            _289 <= _286;
    end
    assign _294 = _289 & _293;
    assign _71 = cfg_clk_edge;
    assign _297 = _71 ? _296 : _294;
    assign _276 = _270 == _455;
    assign _273 = _191 == _270;
    assign _264 = _85[15:2];
    assign _265 = { _115,
                    _264 };
    assign _261 = _85[15:1];
    assign _262 = { _433,
                    _261 };
    assign _266 = _262 + _265;
    assign _258 = _85[15:1];
    assign _259 = { _433,
                    _258 };
    assign _256 = _99 & _147;
    assign _267 = _256 ? _266 : _259;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _270 <= _455;
        else
            _270 <= _267;
    end
    assign _271 = g_ph == _270;
    assign _255 = ~ _254;
    assign _272 = _255 & _271;
    assign _247 = ~ g_hoff;
    assign _224 = _221[17:0];
    assign _220 = 19'b0000000000000000000;
    assign _218 = _157 + _159;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _221 <= _220;
        else
            _221 <= _218;
    end
    assign _222 = _221[18:18];
    assign _223 = ~ _222;
    assign _225 = { _223,
                    _224 };
    assign _216 = _208[17:0];
    assign _214 = _208[18:18];
    assign _215 = ~ _214;
    assign _217 = { _215,
                    _216 };
    assign _226 = _217 < _225;
    assign _211 = _208[17:0];
    assign _206 = ~ _185;
    assign _205 = ~ _204;
    assign _207 = _205 & _206;
    assign _201 = { gnd,
                    g_ph };
    assign _194 = g_ph == _455;
    assign _195 = { _194,
                    _194 };
    assign _196 = { _195,
                    _195 };
    assign _197 = { _196,
                    _196 };
    assign _198 = { _197,
                    _197 };
    assign _199 = { _198,
                    _194 };
    assign _192 = { gnd,
                    _191 };
    assign _200 = _192 | _199;
    assign _184 = ~ _183;
    assign _843 = ~ g_hoff;
    assign _840 = _145 & _143;
    assign _841 = _840 & _147;
    assign _842 = _841 ? _183 : g_hoff;
    assign _250 = _234 < g_ph;
    assign _251 = ~ _250;
    assign _191 = g_ph - _860;
    assign _826 = g_ph + _860;
    assign _827 = _254 ? _826 : g_ph;
    assign _828 = _248 ? _191 : _827;
    assign _830 = _150 ? _455 : _828;
    assign _832 = _830 + _860;
    assign _808 = 17'b00000000000000000;
    assign _809 = _805 == _808;
    assign _801 = { gnd,
                    _85 };
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _804 <= _808;
        else
            _804 <= _801;
    end
    assign _796 = 17'b00000000000000001;
    assign _795 = { gnd,
                    _85 };
    assign _797 = _795 - _796;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _800 <= _808;
        else
            _800 <= _797;
    end
    assign _73 = cfg_div_frac;
    assign _813 = { gnd,
                    _73 };
    assign _815 = _814[7:0];
    assign _816 = _811 ? _815 : _786;
    assign _817 = _783 ? _816 : _786;
    assign _819 = _106 ? _518 : _817;
    assign _74 = _819;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _786 <= _518;
        else
            _786 <= _74;
    end
    assign _812 = { gnd,
                    _786 };
    assign _814 = _812 + _813;
    assign _820 = _814[8:8];
    assign _821 = _811 ? _820 : g_extra;
    assign _822 = _783 ? _821 : g_extra;
    assign _824 = _106 ? _433 : _822;
    assign _75 = _824;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_extra <= _433;
        else
            g_extra <= _75;
    end
    assign _805 = g_extra ? _804 : _800;
    assign _791 = { gnd,
                    g_ph };
    assign _806 = _791 == _805;
    assign _253 = _228 & _252;
    assign _254 = _253 & g_hoff;
    assign _789 = ~ _254;
    assign _788 = ~ _248;
    assign _790 = _788 & _789;
    assign _807 = _790 & _806;
    assign _810 = _150 ? _809 : _807;
    assign _787 = ~ _97;
    assign _811 = _787 & _810;
    assign _834 = _811 ? _455 : _832;
    assign _782 = ~ _97;
    assign _77 = pkt_ready;
    assign _79 = pkt_tx;
    assign _333 = _145 & _79;
    assign _334 = _333 & _77;
    assign _779 = _145 & _143;
    assign _778 = _119 | _121;
    assign _780 = _778 | _779;
    assign _781 = _780 | _334;
    assign _783 = _781 & _782;
    assign _835 = _783 ? _834 : g_ph;
    assign _837 = _106 ? _455 : _835;
    assign _80 = _837;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_ph <= _455;
        else
            g_ph <= _80;
    end
    assign _249 = g_ph < _234;
    assign _178 = _82[7:7];
    assign _177 = _82[6:6];
    assign _176 = _82[5:5];
    assign _175 = _82[4:4];
    assign _174 = _82[3:3];
    assign _173 = _82[2:2];
    assign _172 = _82[1:1];
    assign _82 = hsync;
    assign _171 = _82[0:0];
    always @* begin
        case (_95)
        0:
            _179 = _171;
        1:
            _179 = _172;
        2:
            _179 = _173;
        3:
            _179 = _174;
        4:
            _179 = _175;
        5:
            _179 = _176;
        6:
            _179 = _177;
        default:
            _179 = _178;
        endcase
    end
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _182 <= _433;
        else
            _182 <= _179;
    end
    assign _183 = _182 == _136;
    assign _203 = ~ g_hoff;
    assign _204 = _203 & _183;
    assign _252 = _204 ? _251 : _249;
    assign _243 = _208[17:0];
    assign _241 = _208[18:18];
    assign _242 = ~ _241;
    assign _244 = { _242,
                    _243 };
    assign _239 = _236[17:0];
    assign _230 = _85[15:1];
    assign _231 = { _433,
                    _230 };
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _234 <= _455;
        else
            _234 <= _231;
    end
    assign gnd = 1'b0;
    assign _236 = { gnd,
                    _234,
                    _922 };
    assign _237 = _236[18:18];
    assign _238 = ~ _237;
    assign _240 = { _238,
                    _239 };
    assign _245 = _240 < _244;
    assign _838 = _245 | _252;
    assign _839 = _228 & _838;
    assign _844 = _839 ? _843 : _842;
    assign _846 = _106 ? _433 : _844;
    assign _83 = _846;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_hoff <= _433;
        else
            g_hoff <= _83;
    end
    assign _185 = g_hoff & _184;
    assign _202 = _185 ? _201 : _200;
    assign _208 = { _202,
                    _207,
                    vdd };
    assign _209 = _208[18:18];
    assign _210 = ~ _209;
    assign _212 = { _210,
                    _211 };
    assign _166 = _163[17:0];
    assign _159 = { _366,
                    _85 };
    assign _85 = cfg_div_int;
    assign _155 = _85[15:1];
    assign _157 = { _115,
                    _155,
                    _115 };
    assign _160 = _157 - _159;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _163 <= _220;
        else
            _163 <= _160;
    end
    assign _164 = _163[18:18];
    assign _165 = ~ _164;
    assign _167 = { _165,
                    _166 };
    assign _213 = _167 < _212;
    assign _227 = _213 & _226;
    assign _121 = g_mode == _904;
    assign _152 = _119 | _121;
    assign _151 = _143 & _147;
    assign _153 = _151 & _152;
    assign _228 = _153 & _227;
    assign _246 = _228 & _245;
    assign _248 = _246 & _247;
    assign _274 = _248 ? _273 : _272;
    assign _87 = cfg_code;
    assign _147 = _87 == _929;
    assign _148 = ~ _147;
    assign _145 = g_mode == _922;
    assign _149 = _145 | _148;
    assign _142 = ~ _97;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _139 <= _433;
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
            _133 = _125;
        1:
            _133 = _126;
        2:
            _133 = _127;
        3:
            _133 = _128;
        4:
            _133 = _129;
        5:
            _133 = _130;
        6:
            _133 = _131;
        default:
            _133 = _132;
        endcase
    end
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _136 <= _433;
        else
            _136 <= _133;
    end
    assign _140 = _136 ^ _139;
    assign _141 = _99 & _140;
    assign _143 = _141 & _142;
    assign _150 = _143 & _149;
    assign _277 = _150 ? _276 : _274;
    assign _97 = cfg_clk_pin_en;
    assign _298 = _97 ? _297 : _277;
    assign _99 = cfg_dir;
    assign _124 = _119 & _99;
    assign _299 = _124 & _298;
    assign _908 = _299 ? _907 : _856;
    assign _910 = _104 ? _115 : _908;
    assign _101 = crc_cmd;
    assign _917 = _101 ? _916 : _910;
    assign _924 = _106 ? _923 : _917;
    assign _926 = _108 ? _115 : _924;
    assign _102 = _926;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            g_mode <= _115;
        else
            g_mode <= _102;
    end
    assign _119 = g_mode == _929;
    assign _377 = _119 & _376;
    assign _378 = _377 & _23;
    assign _380 = _378 & _379;
    assign _384 = _380 & _383;
    assign _385 = _384 & _298;
    assign _390 = _385 & _389;
    assign _944 = _390 ? _437 : _942;
    assign _104 = end_;
    assign _946 = _104 ? _437 : _944;
    assign _106 = go;
    assign _948 = _106 ? _437 : _946;
    assign _108 = reset;
    assign _950 = _108 ? _437 : _948;
    assign _109 = _950;
    always @(posedge _91 or posedge _89) begin
        if (_89)
            _387 <= vdd;
        else
            _387 <= _109;
    end
    assign out = _387;
    assign pop = _541;
    assign push = _533;
    assign push_data = g_byte;
    assign done_ = _121;
    assign crc_ok = _498;
    assign sync_hit = _446;
    assign error = _434;
    assign err_kind = _393;
    assign active = _375;
    assign lost = _374;

endmodule
