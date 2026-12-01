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
    cfg_div_int,
    cfg_div_frac,
    pkt_ready,
    pkt_tx,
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
    input [15:0] cfg_div_int;
    input [7:0] cfg_div_frac;
    input pkt_ready;
    input pkt_tx;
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

    wire _284;
    wire [2:0] _277;
    wire _278;
    wire _279;
    wire _117;
    wire _106;
    wire _107;
    wire _108;
    wire _118;
    wire _280;
    wire _285;
    wire _286;
    wire [2:0] _325;
    wire [2:0] _326;
    wire [2:0] _306;
    wire [2:0] _305;
    wire [2:0] _307;
    wire [2:0] _308;
    wire [2:0] _327;
    wire [2:0] _329;
    wire [2:0] _331;
    wire [2:0] _3;
    reg [2:0] _304;
    wire _333;
    wire _337;
    wire _338;
    wire _336;
    wire _339;
    wire _341;
    wire _343;
    wire _5;
    reg _334;
    wire [15:0] _355;
    wire [15:0] _353;
    wire [15:0] _354;
    wire _356;
    wire _347;
    wire _357;
    wire _359;
    wire _360;
    wire _361;
    wire _362;
    wire _364;
    wire _366;
    wire _7;
    reg _346;
    wire [15:0] _10;
    wire [15:0] _12;
    wire [15:0] _407;
    wire [15:0] _408;
    wire [15:0] _409;
    wire _411;
    wire _379;
    wire _380;
    wire _382;
    wire _383;
    wire _384;
    wire _385;
    wire _387;
    wire _13;
    reg g_crc_bad;
    wire _381;
    wire _401;
    wire [5:0] _399;
    wire _400;
    wire _402;
    wire _403;
    wire _404;
    wire _405;
    wire _406;
    wire _391;
    wire _389;
    wire _388;
    wire _390;
    wire _392;
    wire _14;
    reg g_resid_chk;
    wire _412;
    wire _414;
    wire _416;
    wire _15;
    reg _398;
    wire [7:0] _425;
    wire _431;
    wire [2:0] _275;
    wire _267;
    wire g_tx_bit;
    wire _268;
    wire _269;
    wire _270;
    wire [2:0] _276;
    wire _428;
    wire _429;
    wire _426;
    wire _430;
    wire _432;
    reg _435;
    wire [2:0] _281;
    wire _282;
    wire _283;
    wire _436;
    wire _443;
    wire _442;
    wire _444;
    wire _472;
    wire _473;
    wire _21;
    reg _447;
    wire _817;
    wire _815;
    wire _816;
    reg _818;
    wire _819;
    wire _820;
    wire _812;
    wire [1:0] _808;
    wire _809;
    wire _806;
    wire _807;
    wire _810;
    wire _811;
    wire _813;
    wire _821;
    wire _299;
    wire _300;
    wire _293;
    wire _294;
    wire _290;
    wire _23;
    wire _287;
    wire [1:0] _110;
    wire [1:0] _801;
    wire _797;
    wire _798;
    wire _799;
    wire [1:0] _802;
    wire _790;
    wire _791;
    wire _792;
    wire _793;
    wire [1:0] _795;
    wire [1:0] _783;
    wire [2:0] _776;
    wire [2:0] _773;
    wire _769;
    wire _767;
    wire _768;
    wire _770;
    wire [2:0] _774;
    wire _765;
    wire [2:0] _777;
    wire _778;
    wire [2:0] _759;
    wire _755;
    wire _753;
    wire _754;
    wire _756;
    wire [2:0] _760;
    wire _751;
    wire [2:0] _762;
    wire _763;
    wire _779;
    wire _780;
    wire _781;
    wire _747;
    wire [5:0] _744;
    wire _745;
    wire _748;
    wire [15:0] _739;
    wire [15:0] _740;
    wire _741;
    wire _738;
    wire _742;
    wire _736;
    wire _737;
    wire _743;
    wire _749;
    wire _782;
    wire [1:0] _784;
    wire [1:0] _786;
    wire [2:0] _25;
    wire [2:0] _661;
    wire [2:0] _662;
    wire [2:0] _657;
    wire _653;
    wire _651;
    wire _652;
    wire _654;
    wire [2:0] _658;
    wire _649;
    wire [2:0] _663;
    wire [2:0] _664;
    wire [2:0] _643;
    wire [2:0] _644;
    wire [2:0] _639;
    wire _468;
    wire _467;
    wire _466;
    wire _465;
    wire _464;
    wire _463;
    wire _462;
    wire _458;
    wire _457;
    wire _456;
    wire _455;
    wire _454;
    wire _453;
    wire _452;
    wire [7:0] _448;
    wire [7:0] _27;
    wire _29;
    wire [7:0] _449;
    wire [7:0] _418;
    wire [6:0] _422;
    wire [7:0] _423;
    wire [6:0] _420;
    wire [7:0] _421;
    wire [7:0] _424;
    wire [7:0] _478;
    wire [7:0] _479;
    wire [7:0] _480;
    wire [7:0] _481;
    wire [7:0] _474;
    wire [7:0] _475;
    wire [7:0] _476;
    wire [7:0] _477;
    wire [7:0] _482;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _440;
    wire _437;
    wire _438;
    wire _441;
    wire [7:0] _450;
    wire _451;
    wire [7:0] _459;
    wire _32;
    wire [7:0] _460;
    wire _461;
    wire [2:0] _490;
    wire [5:0] _240;
    wire _241;
    wire _242;
    wire [9:0] _237;
    wire [9:0] _236;
    wire _238;
    wire _239;
    wire _243;
    wire _244;
    wire [2:0] _491;
    wire [2:0] _492;
    wire [2:0] _493;
    wire [2:0] _494;
    wire [2:0] _484;
    wire [2:0] _485;
    wire [2:0] _486;
    wire [2:0] _487;
    wire [2:0] _488;
    wire [2:0] _495;
    wire [2:0] _497;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _469;
    wire _35;
    wire [31:0] _375;
    wire [31:0] _37;
    wire [30:0] _548;
    wire [31:0] _550;
    wire _541;
    wire _542;
    wire [31:0] _544;
    wire [30:0] _538;
    wire [31:0] _540;
    wire [31:0] _545;
    wire [5:0] _534;
    wire _535;
    wire _536;
    wire [9:0] _529;
    wire _531;
    wire _532;
    wire _528;
    wire _533;
    wire _537;
    wire [31:0] _546;
    wire [31:0] _547;
    wire [5:0] _39;
    wire [5:0] _505;
    wire [5:0] _506;
    wire [5:0] _507;
    wire [5:0] _508;
    wire [5:0] _499;
    wire [5:0] _500;
    wire [5:0] _501;
    wire [5:0] _502;
    wire [5:0] _503;
    wire [5:0] _509;
    wire [5:0] _510;
    wire [5:0] _512;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _263;
    wire _264;
    wire _371;
    wire _370;
    wire _372;
    wire _373;
    wire [31:0] _551;
    wire [31:0] _552;
    wire [31:0] _553;
    wire [31:0] _42;
    wire _519;
    wire _520;
    wire [31:0] _522;
    wire [30:0] _516;
    wire [31:0] _518;
    wire [31:0] _523;
    wire [30:0] _513;
    wire [31:0] _515;
    wire [31:0] _524;
    wire [31:0] _525;
    wire [31:0] _526;
    wire [31:0] _527;
    wire [31:0] _554;
    wire [31:0] _555;
    wire [31:0] _557;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _377;
    wire _378;
    wire [7:0] _573;
    wire [7:0] _574;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _232;
    wire [15:0] _46;
    wire [14:0] _351;
    wire [15:0] _352;
    wire [15:0] _575;
    wire [15:0] _576;
    wire [15:0] _577;
    wire [15:0] _579;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _565;
    wire [3:0] _49;
    wire _566;
    wire [3:0] _567;
    wire [7:0] _569;
    wire [5:0] _51;
    wire [7:0] _563;
    wire [7:0] _570;
    wire [15:0] _571;
    wire _572;
    wire _600;
    wire [5:0] _53;
    wire [5:0] _586;
    wire _587;
    wire [9:0] _582;
    wire _584;
    wire _55;
    wire _580;
    wire _57;
    wire _581;
    wire _585;
    wire _588;
    wire _590;
    wire _591;
    wire _592;
    wire _593;
    wire _594;
    wire _596;
    wire _598;
    wire _58;
    reg g_len_cap;
    wire _601;
    wire _603;
    wire _59;
    reg g_len_known;
    wire [15:0] _233;
    wire [15:0] _623;
    wire _221;
    wire _235;
    wire [15:0] _624;
    wire _220;
    wire [15:0] _625;
    wire _606;
    wire _604;
    wire _605;
    wire _607;
    wire _609;
    wire _60;
    reg g_last;
    wire _320;
    wire _316;
    wire _321;
    wire _611;
    wire _612;
    wire _613;
    wire _615;
    wire _61;
    reg g_prev;
    wire _313;
    wire _310;
    wire _314;
    wire _322;
    wire _323;
    wire _324;
    wire [15:0] _626;
    wire [15:0] _617;
    wire [15:0] _618;
    wire [15:0] _619;
    wire [15:0] _620;
    wire [15:0] _621;
    wire [15:0] _627;
    wire [15:0] _629;
    wire [15:0] _62;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _470;
    wire _471;
    wire _635;
    wire _633;
    wire _634;
    wire _636;
    wire [2:0] _640;
    wire _631;
    wire [2:0] _645;
    wire [2:0] _646;
    wire [2:0] _647;
    wire [2:0] _665;
    wire [2:0] _667;
    wire [2:0] _63;
    reg [2:0] g_run;
    wire _218;
    wire [1:0] _65;
    wire _213;
    wire _214;
    wire _219;
    wire _258;
    wire _265;
    wire [1:0] _732;
    wire _726;
    wire [1:0] _728;
    wire [1:0] _730;
    wire _253;
    wire _251;
    wire _254;
    wire _255;
    wire _256;
    wire _248;
    wire _247;
    wire _249;
    wire _257;
    wire [1:0] _733;
    wire [1:0] _735;
    wire _207;
    wire _208;
    reg _204;
    wire _205;
    wire _197;
    wire _196;
    wire _195;
    wire _194;
    wire _193;
    wire _192;
    wire _191;
    wire _190;
    wire [2:0] _67;
    reg _198;
    reg _201;
    wire _206;
    wire _69;
    wire _209;
    wire _188;
    wire _185;
    wire _178;
    wire _176;
    wire [13:0] _167;
    wire [15:0] _168;
    wire [14:0] _164;
    wire [15:0] _165;
    wire [15:0] _169;
    wire [14:0] _161;
    wire [15:0] _162;
    wire _159;
    wire [15:0] _170;
    reg [15:0] _173;
    wire _174;
    wire [13:0] _151;
    wire [15:0] _152;
    reg [15:0] _155;
    wire _714;
    wire _715;
    wire [15:0] _716;
    wire [15:0] _718;
    wire [15:0] _720;
    wire [16:0] _697;
    wire _698;
    wire [14:0] _180;
    wire [15:0] _181;
    reg [15:0] _184;
    wire [16:0] _694;
    wire _695;
    wire [16:0] _688;
    reg [16:0] _691;
    wire [16:0] _683;
    wire [15:0] _71;
    wire [16:0] _682;
    wire [16:0] _684;
    reg [16:0] _687;
    wire [7:0] _73;
    wire [8:0] _702;
    wire [7:0] _704;
    wire [7:0] _705;
    wire [7:0] _706;
    wire [7:0] _708;
    wire [7:0] _74;
    reg [7:0] _676;
    wire [8:0] _701;
    wire [8:0] _703;
    wire _709;
    wire _710;
    wire _711;
    wire _713;
    wire _75;
    reg _681;
    wire [16:0] _692;
    wire gnd;
    wire [16:0] _678;
    wire _693;
    wire _696;
    wire _699;
    wire _677;
    wire _700;
    wire [15:0] _722;
    wire _672;
    wire _77;
    wire _79;
    wire _245;
    wire _246;
    wire _669;
    wire _116;
    wire _668;
    wire _670;
    wire _671;
    wire _673;
    wire [15:0] _723;
    wire [15:0] _725;
    wire [15:0] _80;
    reg [15:0] _149;
    wire _156;
    wire _157;
    wire _146;
    wire _158;
    wire _175;
    wire _177;
    wire _186;
    wire [1:0] _82;
    wire _142;
    wire _143;
    wire _140;
    wire _144;
    wire _137;
    reg _134;
    wire vdd;
    wire _84;
    wire _86;
    wire _127;
    wire _126;
    wire _125;
    wire _124;
    wire _123;
    wire _122;
    wire _121;
    wire [7:0] _88;
    wire _120;
    wire [2:0] _90;
    reg _128;
    reg _131;
    wire _135;
    wire _136;
    wire _138;
    wire _145;
    wire _189;
    wire _92;
    wire _210;
    wire _94;
    wire _119;
    wire _211;
    wire [1:0] _787;
    wire [1:0] _789;
    wire _96;
    wire [1:0] _796;
    wire [1:0] _803;
    wire [1:0] _805;
    wire [1:0] _97;
    reg [1:0] g_mode;
    wire _114;
    wire _288;
    wire _289;
    wire _291;
    wire _295;
    wire _296;
    wire _301;
    wire _823;
    wire _99;
    wire _825;
    wire _101;
    wire _827;
    wire _103;
    wire _829;
    wire _104;
    reg _298;
    assign _284 = ~ _283;
    assign _277 = 3'b000;
    assign _278 = _276 == _277;
    assign _279 = ~ _278;
    assign _117 = _114 | _116;
    assign _106 = ~ _99;
    assign _107 = _103 & _106;
    assign _108 = _107 & _94;
    assign _118 = _108 & _117;
    assign _280 = _118 & _279;
    assign _285 = _280 & _284;
    assign _286 = _140 | _114;
    assign _325 = 3'b001;
    assign _326 = _324 ? _325 : _308;
    assign _306 = 3'b100;
    assign _305 = 3'b010;
    assign _307 = _298 ? _306 : _305;
    assign _308 = _301 ? _307 : _304;
    assign _327 = _211 ? _326 : _308;
    assign _329 = _101 ? _277 : _327;
    assign _331 = _103 ? _277 : _329;
    assign _3 = _331;
    always @(posedge _86) begin
        if (_84)
            _304 <= _277;
        else
            _304 <= _3;
    end
    assign _333 = 1'b0;
    assign _337 = 1'b1;
    assign _338 = _324 ? _337 : _336;
    assign _336 = _301 ? _337 : _334;
    assign _339 = _211 ? _338 : _336;
    assign _341 = _101 ? _333 : _339;
    assign _343 = _103 ? _333 : _341;
    assign _5 = _343;
    always @(posedge _86) begin
        if (_84)
            _334 <= _333;
        else
            _334 <= _5;
    end
    assign _355 = 16'b0000000000000000;
    assign _353 = _352 ^ _12;
    assign _354 = _353 & _10;
    assign _356 = _354 == _355;
    assign _347 = ~ _55;
    assign _357 = _347 & _356;
    assign _359 = _357 ? _337 : _346;
    assign _360 = _220 ? _359 : _346;
    assign _361 = _324 ? _346 : _360;
    assign _362 = _211 ? _361 : _346;
    assign _364 = _101 ? _333 : _362;
    assign _366 = _103 ? _333 : _364;
    assign _7 = _366;
    always @(posedge _86) begin
        if (_84)
            _346 <= _333;
        else
            _346 <= _7;
    end
    assign _10 = cfg_sync_mask;
    assign _12 = cfg_sync;
    assign _407 = g_crc[31:16];
    assign _408 = _407 ^ _12;
    assign _409 = _408 & _10;
    assign _411 = _409 == _355;
    assign _379 = _314 == _378;
    assign _380 = ~ _379;
    assign _382 = _373 ? _381 : g_crc_bad;
    assign _383 = _220 ? _382 : g_crc_bad;
    assign _384 = _324 ? g_crc_bad : _383;
    assign _385 = _211 ? _384 : g_crc_bad;
    assign _387 = _101 ? _333 : _385;
    assign _13 = _387;
    always @(posedge _86) begin
        if (_84)
            g_crc_bad <= _333;
        else
            g_crc_bad <= _13;
    end
    assign _381 = g_crc_bad | _380;
    assign _401 = ~ _381;
    assign _399 = 6'b000001;
    assign _400 = g_left == _399;
    assign _402 = _400 ? _401 : _398;
    assign _403 = _373 ? _402 : _398;
    assign _404 = _220 ? _403 : _398;
    assign _405 = _324 ? _398 : _404;
    assign _406 = _211 ? _405 : _398;
    assign _391 = ~ _103;
    assign _389 = ~ _101;
    assign _388 = _283 & _55;
    assign _390 = _388 & _389;
    assign _392 = _390 & _391;
    assign _14 = _392;
    always @(posedge _86) begin
        if (_84)
            g_resid_chk <= _333;
        else
            g_resid_chk <= _14;
    end
    assign _412 = g_resid_chk ? _411 : _406;
    assign _414 = _101 ? _333 : _412;
    assign _416 = _103 ? _333 : _414;
    assign _15 = _416;
    always @(posedge _86) begin
        if (_84)
            _398 <= _333;
        else
            _398 <= _15;
    end
    assign _425 = _283 ? _424 : g_byte;
    assign _431 = ~ _283;
    assign _275 = g_bitpos + _325;
    assign _267 = ~ _219;
    assign g_tx_bit = _257 & _265;
    assign _268 = g_tx_bit & _267;
    assign _269 = _268 & g_data_left;
    assign _270 = _244 | _269;
    assign _276 = _270 ? _275 : g_bitpos;
    assign _428 = _276 == _277;
    assign _429 = ~ _428;
    assign _426 = _99 & _94;
    assign _430 = _426 & _429;
    assign _432 = _430 & _431;
    always @(posedge _86) begin
        if (_84)
            _435 <= _333;
        else
            _435 <= _432;
    end
    assign _281 = 3'b111;
    assign _282 = g_bitpos == _281;
    assign _283 = _244 & _282;
    assign _436 = _283 | _435;
    assign _443 = ~ _29;
    assign _442 = _257 & _441;
    assign _444 = _442 & _443;
    assign _472 = _265 ? _471 : _447;
    assign _473 = _257 ? _472 : _447;
    assign _21 = _473;
    always @(posedge _86) begin
        if (_84)
            _447 <= _333;
        else
            _447 <= _21;
    end
    assign _817 = ~ _471;
    assign _815 = ~ _298;
    assign _816 = _471 ? _298 : _815;
    always @* begin
        case (_82)
        0:
            _818 <= _471;
        1:
            _818 <= _816;
        2:
            _818 <= _817;
        default:
            _818 <= _471;
        endcase
    end
    assign _819 = _265 ? _818 : _337;
    assign _820 = _257 ? _819 : _298;
    assign _812 = ~ _256;
    assign _808 = 2'b10;
    assign _809 = _82 == _808;
    assign _806 = ~ _94;
    assign _807 = _114 & _806;
    assign _810 = _807 & _809;
    assign _811 = _810 & _210;
    assign _813 = _811 & _812;
    assign _821 = _813 ? _447 : _820;
    assign _299 = _131 == _298;
    assign _300 = ~ _299;
    assign _293 = _82 == _808;
    assign _294 = ~ _293;
    assign _290 = ~ _92;
    assign _23 = cfg_readback;
    assign _287 = ~ _94;
    assign _110 = 2'b00;
    assign _801 = 2'b01;
    assign _797 = ~ _92;
    assign _798 = _94 & _797;
    assign _799 = _798 | _79;
    assign _802 = _799 ? _801 : _808;
    assign _790 = ~ _265;
    assign _791 = _257 & _790;
    assign _792 = _116 | _791;
    assign _793 = _792 | _782;
    assign _795 = _793 ? _808 : _789;
    assign _783 = 2'b11;
    assign _776 = g_run + _325;
    assign _773 = g_run + _325;
    assign _769 = vdd == g_last;
    assign _767 = g_run == _277;
    assign _768 = ~ _767;
    assign _770 = _768 & _769;
    assign _774 = _770 ? _773 : _325;
    assign _765 = _65 == _808;
    assign _777 = _765 ? _776 : _774;
    assign _778 = _777 == _25;
    assign _759 = g_run + _325;
    assign _755 = gnd == g_last;
    assign _753 = g_run == _277;
    assign _754 = ~ _753;
    assign _756 = _754 & _755;
    assign _760 = _756 ? _759 : _325;
    assign _751 = _65 == _808;
    assign _762 = _751 ? _277 : _760;
    assign _763 = _762 == _25;
    assign _779 = _314 ? _778 : _763;
    assign _780 = _214 & _779;
    assign _781 = ~ _780;
    assign _747 = g_left == _399;
    assign _744 = 6'b000000;
    assign _745 = g_left == _744;
    assign _748 = _373 ? _747 : _745;
    assign _739 = 16'b0000000000000001;
    assign _740 = g_cnt + _739;
    assign _741 = _740 == _233;
    assign _738 = g_cnt == _233;
    assign _742 = _235 ? _741 : _738;
    assign _736 = ~ _324;
    assign _737 = _211 & _736;
    assign _743 = _737 & _742;
    assign _749 = _743 & _748;
    assign _782 = _749 & _781;
    assign _784 = _782 ? _783 : _735;
    assign _786 = _324 ? _110 : _784;
    assign _25 = cfg_stuff_len;
    assign _661 = g_run + _325;
    assign _662 = _314 ? _661 : _277;
    assign _657 = g_run + _325;
    assign _653 = _314 == g_last;
    assign _651 = g_run == _277;
    assign _652 = ~ _651;
    assign _654 = _652 & _653;
    assign _658 = _654 ? _657 : _325;
    assign _649 = _65 == _808;
    assign _663 = _649 ? _662 : _658;
    assign _664 = _324 ? _647 : _663;
    assign _643 = g_run + _325;
    assign _644 = _471 ? _643 : _277;
    assign _639 = g_run + _325;
    assign _468 = _460[7:7];
    assign _467 = _460[6:6];
    assign _466 = _460[5:5];
    assign _465 = _460[4:4];
    assign _464 = _460[3:3];
    assign _463 = _460[2:2];
    assign _462 = _460[1:1];
    assign _458 = _450[7:7];
    assign _457 = _450[6:6];
    assign _456 = _450[5:5];
    assign _455 = _450[4:4];
    assign _454 = _450[3:3];
    assign _453 = _450[2:2];
    assign _452 = _450[1:1];
    assign _448 = 8'b11111111;
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _449 = _29 ? _448 : _27;
    assign _418 = 8'b00000000;
    assign _422 = g_byte[7:1];
    assign _423 = { _314,
                    _422 };
    assign _420 = g_byte[6:0];
    assign _421 = { _420,
                    _314 };
    assign _424 = _32 ? _423 : _421;
    assign _478 = _244 ? _424 : _477;
    assign _479 = _235 ? _478 : _477;
    assign _480 = _220 ? _479 : _477;
    assign _481 = _324 ? _477 : _480;
    assign _474 = g_data_left ? _450 : g_byte;
    assign _475 = _219 ? g_byte : _474;
    assign _476 = _265 ? _475 : g_byte;
    assign _477 = _257 ? _476 : g_byte;
    assign _482 = _211 ? _481 : _477;
    assign _30 = _482;
    always @(posedge _86) begin
        if (_84)
            g_byte <= _418;
        else
            g_byte <= _30;
    end
    assign _440 = g_bitpos == _277;
    assign _437 = ~ _219;
    assign _438 = _437 & g_data_left;
    assign _441 = _438 & _440;
    assign _450 = _441 ? _449 : g_byte;
    assign _451 = _450[0:0];
    assign _459 = { _451,
                    _452,
                    _453,
                    _454,
                    _455,
                    _456,
                    _457,
                    _458 };
    assign _32 = cfg_lsb_first;
    assign _460 = _32 ? _450 : _459;
    assign _461 = _460[0:0];
    assign _490 = g_bitpos + _325;
    assign _240 = g_cnt[5:0];
    assign _241 = _240 < _51;
    assign _242 = ~ _241;
    assign _237 = 10'b0000000000;
    assign _236 = g_cnt[15:6];
    assign _238 = _236 == _237;
    assign _239 = ~ _238;
    assign _243 = _239 | _242;
    assign _244 = _235 & _243;
    assign _491 = _244 ? _490 : _488;
    assign _492 = _235 ? _491 : _488;
    assign _493 = _220 ? _492 : _488;
    assign _494 = _324 ? _488 : _493;
    assign _484 = g_bitpos + _325;
    assign _485 = g_data_left ? _484 : g_bitpos;
    assign _486 = _219 ? g_bitpos : _485;
    assign _487 = _265 ? _486 : g_bitpos;
    assign _488 = _257 ? _487 : g_bitpos;
    assign _495 = _211 ? _494 : _488;
    assign _497 = _101 ? _277 : _495;
    assign _33 = _497;
    always @(posedge _86) begin
        if (_84)
            g_bitpos <= _277;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _469 <= _461;
        1:
            _469 <= _462;
        2:
            _469 <= _463;
        3:
            _469 <= _464;
        4:
            _469 <= _465;
        5:
            _469 <= _466;
        6:
            _469 <= _467;
        default:
            _469 <= _468;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _375 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _548 = g_crc[30:0];
    assign _550 = { _548,
                    _333 };
    assign _541 = g_crc[31:31];
    assign _542 = _314 ^ _541;
    assign _544 = _542 ? _42 : _375;
    assign _538 = g_crc[30:0];
    assign _540 = { _538,
                    _333 };
    assign _545 = _540 ^ _544;
    assign _534 = g_cnt[5:0];
    assign _535 = _534 < _53;
    assign _536 = ~ _535;
    assign _529 = g_cnt[15:6];
    assign _531 = _529 == _237;
    assign _532 = ~ _531;
    assign _528 = ~ _55;
    assign _533 = _528 | _532;
    assign _537 = _533 | _536;
    assign _546 = _537 ? _545 : _527;
    assign _547 = _235 ? _546 : _527;
    assign _39 = cfg_crc_width;
    assign _505 = g_left - _399;
    assign _506 = _373 ? _505 : _503;
    assign _507 = _220 ? _506 : _503;
    assign _508 = _324 ? _503 : _507;
    assign _499 = g_left - _399;
    assign _500 = g_data_left ? g_left : _499;
    assign _501 = _219 ? g_left : _500;
    assign _502 = _265 ? _501 : g_left;
    assign _503 = _257 ? _502 : g_left;
    assign _509 = _211 ? _508 : _503;
    assign _510 = _96 ? _39 : _509;
    assign _512 = _101 ? _744 : _510;
    assign _40 = _512;
    always @(posedge _86) begin
        if (_84)
            g_left <= _744;
        else
            g_left <= _40;
    end
    assign _263 = g_left == _744;
    assign _264 = ~ _263;
    assign _371 = ~ g_data_left;
    assign _370 = _211 & _220;
    assign _372 = _370 & _371;
    assign _373 = _372 & _264;
    assign _551 = _373 ? _550 : _547;
    assign _552 = _220 ? _551 : _527;
    assign _553 = _324 ? _527 : _552;
    assign _42 = cfg_poly;
    assign _519 = g_crc[31:31];
    assign _520 = _471 ^ _519;
    assign _522 = _520 ? _42 : _375;
    assign _516 = g_crc[30:0];
    assign _518 = { _516,
                    _333 };
    assign _523 = _518 ^ _522;
    assign _513 = g_crc[30:0];
    assign _515 = { _513,
                    _333 };
    assign _524 = g_data_left ? _523 : _515;
    assign _525 = _219 ? g_crc : _524;
    assign _526 = _265 ? _525 : g_crc;
    assign _527 = _257 ? _526 : g_crc;
    assign _554 = _211 ? _553 : _527;
    assign _555 = _101 ? _37 : _554;
    assign _557 = _103 ? _375 : _555;
    assign _43 = _557;
    always @(posedge _86) begin
        if (_84)
            g_crc <= _375;
        else
            g_crc <= _43;
    end
    assign _377 = g_crc[31:31];
    assign _378 = _377 ^ _35;
    assign _573 = _572 ? _570 : g_lim;
    assign _574 = g_len_cap ? _573 : g_lim;
    assign _44 = _574;
    always @(posedge _86) begin
        if (_84)
            g_lim <= _418;
        else
            g_lim <= _44;
    end
    assign _232 = { _418,
                    g_lim };
    assign _46 = cfg_frame_bits;
    assign _351 = g_sr[14:0];
    assign _352 = { _351,
                    _314 };
    assign _575 = _220 ? _352 : g_sr;
    assign _576 = _324 ? g_sr : _575;
    assign _577 = _211 ? _576 : g_sr;
    assign _579 = _101 ? _355 : _577;
    assign _47 = _579;
    always @(posedge _86) begin
        if (_84)
            g_sr <= _355;
        else
            g_sr <= _47;
    end
    assign _565 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _566 = _49 < _565;
    assign _567 = _566 ? _49 : _565;
    assign _569 = { _333,
                    _567,
                    _277 };
    assign _51 = cfg_skip;
    assign _563 = { _110,
                    _51 };
    assign _570 = _563 + _569;
    assign _571 = { _418,
                    _570 };
    assign _572 = _571 < _46;
    assign _600 = _572 ? _337 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _586 = g_cnt[5:0];
    assign _587 = _586 == _53;
    assign _582 = g_cnt[15:6];
    assign _584 = _582 == _237;
    assign _55 = cfg_crc_resid;
    assign _580 = ~ _55;
    assign _57 = cfg_len_en;
    assign _581 = _57 & _580;
    assign _585 = _581 & _584;
    assign _588 = _585 & _587;
    assign _590 = _588 ? _337 : g_len_cap;
    assign _591 = _235 ? _590 : g_len_cap;
    assign _592 = _220 ? _591 : g_len_cap;
    assign _593 = _324 ? g_len_cap : _592;
    assign _594 = _211 ? _593 : g_len_cap;
    assign _596 = g_len_cap ? _333 : _594;
    assign _598 = _101 ? _333 : _596;
    assign _58 = _598;
    always @(posedge _86) begin
        if (_84)
            g_len_cap <= _333;
        else
            g_len_cap <= _58;
    end
    assign _601 = g_len_cap ? _600 : g_len_known;
    assign _603 = _101 ? _333 : _601;
    assign _59 = _603;
    always @(posedge _86) begin
        if (_84)
            g_len_known <= _333;
        else
            g_len_known <= _59;
    end
    assign _233 = g_len_known ? _232 : _46;
    assign _623 = g_cnt + _739;
    assign _221 = _211 & _220;
    assign _235 = _221 & g_data_left;
    assign _624 = _235 ? _623 : _621;
    assign _220 = ~ _219;
    assign _625 = _220 ? _624 : _621;
    assign _606 = _324 ? _605 : _314;
    assign _604 = _265 ? _471 : g_last;
    assign _605 = _257 ? _604 : g_last;
    assign _607 = _211 ? _606 : _605;
    assign _609 = _101 ? _337 : _607;
    assign _60 = _609;
    always @(posedge _86) begin
        if (_84)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _320 = ~ g_last;
    assign _316 = _65 == _801;
    assign _321 = _316 ? _320 : gnd;
    assign _611 = _82 == _801;
    assign _612 = _611 ? _131 : g_prev;
    assign _613 = _211 ? _612 : g_prev;
    assign _615 = _101 ? _337 : _613;
    assign _61 = _615;
    always @(posedge _86) begin
        if (_84)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _313 = _131 == g_prev;
    assign _310 = _82 == _801;
    assign _314 = _310 ? _313 : _131;
    assign _322 = _314 == _321;
    assign _323 = ~ _322;
    assign _324 = _219 & _323;
    assign _626 = _324 ? _621 : _625;
    assign _617 = g_cnt + _739;
    assign _618 = g_data_left ? _617 : g_cnt;
    assign _619 = _219 ? g_cnt : _618;
    assign _620 = _265 ? _619 : g_cnt;
    assign _621 = _257 ? _620 : g_cnt;
    assign _627 = _211 ? _626 : _621;
    assign _629 = _101 ? _355 : _627;
    assign _62 = _629;
    always @(posedge _86) begin
        if (_84)
            g_cnt <= _355;
        else
            g_cnt <= _62;
    end
    assign g_data_left = g_cnt < _233;
    assign _470 = g_data_left ? _469 : _378;
    assign _471 = _219 ? _321 : _470;
    assign _635 = _471 == g_last;
    assign _633 = g_run == _277;
    assign _634 = ~ _633;
    assign _636 = _634 & _635;
    assign _640 = _636 ? _639 : _325;
    assign _631 = _65 == _808;
    assign _645 = _631 ? _644 : _640;
    assign _646 = _265 ? _645 : g_run;
    assign _647 = _257 ? _646 : g_run;
    assign _665 = _211 ? _664 : _647;
    assign _667 = _101 ? _277 : _665;
    assign _63 = _667;
    always @(posedge _86) begin
        if (_84)
            g_run <= _277;
        else
            g_run <= _63;
    end
    assign _218 = g_run == _25;
    assign _65 = cfg_stuff;
    assign _213 = _65 == _110;
    assign _214 = ~ _213;
    assign _219 = _214 & _218;
    assign _258 = _219 | g_data_left;
    assign _265 = _258 | _264;
    assign _732 = _265 ? _730 : _783;
    assign _726 = _140 & _138;
    assign _728 = _726 ? _808 : g_mode;
    assign _730 = _246 ? _808 : _728;
    assign _253 = _184 == _355;
    assign _251 = _149 == _355;
    assign _254 = _177 ? _253 : _251;
    assign _255 = _145 ? vdd : _254;
    assign _256 = _92 ? _209 : _255;
    assign _248 = ~ _94;
    assign _247 = _114 | _246;
    assign _249 = _247 & _248;
    assign _257 = _249 & _256;
    assign _733 = _257 ? _732 : _730;
    assign _735 = _301 ? _110 : _733;
    assign _207 = ~ _201;
    assign _208 = _204 & _207;
    always @(posedge _86) begin
        if (_84)
            _204 <= _333;
        else
            _204 <= _201;
    end
    assign _205 = ~ _204;
    assign _197 = _88[7:7];
    assign _196 = _88[6:6];
    assign _195 = _88[5:5];
    assign _194 = _88[4:4];
    assign _193 = _88[3:3];
    assign _192 = _88[2:2];
    assign _191 = _88[1:1];
    assign _190 = _88[0:0];
    assign _67 = cfg_clk_pin;
    always @* begin
        case (_67)
        0:
            _198 <= _190;
        1:
            _198 <= _191;
        2:
            _198 <= _192;
        3:
            _198 <= _193;
        4:
            _198 <= _194;
        5:
            _198 <= _195;
        6:
            _198 <= _196;
        default:
            _198 <= _197;
        endcase
    end
    always @(posedge _86) begin
        if (_84)
            _201 <= _333;
        else
            _201 <= _198;
    end
    assign _206 = _201 & _205;
    assign _69 = cfg_clk_edge;
    assign _209 = _69 ? _208 : _206;
    assign _188 = _173 == _355;
    assign _185 = _184 == _173;
    assign _178 = _149 == _173;
    assign _176 = ~ _140;
    assign _167 = _71[15:2];
    assign _168 = { _110,
                    _167 };
    assign _164 = _71[15:1];
    assign _165 = { _333,
                    _164 };
    assign _169 = _165 + _168;
    assign _161 = _71[15:1];
    assign _162 = { _333,
                    _161 };
    assign _159 = _94 & _142;
    assign _170 = _159 ? _169 : _162;
    always @(posedge _86) begin
        if (_84)
            _173 <= _355;
        else
            _173 <= _170;
    end
    assign _174 = _149 < _173;
    assign _151 = _71[15:2];
    assign _152 = { _110,
                    _151 };
    always @(posedge _86) begin
        if (_84)
            _155 <= _355;
        else
            _155 <= _152;
    end
    assign _714 = ~ _140;
    assign _715 = _175 & _714;
    assign _716 = _715 ? _184 : _149;
    assign _718 = _145 ? _355 : _716;
    assign _720 = _718 + _739;
    assign _697 = 17'b00000000000000000;
    assign _698 = _692 == _697;
    assign _180 = _71[15:1];
    assign _181 = { _333,
                    _180 };
    always @(posedge _86) begin
        if (_84)
            _184 <= _355;
        else
            _184 <= _181;
    end
    assign _694 = { gnd,
                    _184 };
    assign _695 = _694 == _692;
    assign _688 = { gnd,
                    _71 };
    always @(posedge _86) begin
        if (_84)
            _691 <= _697;
        else
            _691 <= _688;
    end
    assign _683 = 17'b00000000000000001;
    assign _71 = cfg_div_int;
    assign _682 = { gnd,
                    _71 };
    assign _684 = _682 - _683;
    always @(posedge _86) begin
        if (_84)
            _687 <= _697;
        else
            _687 <= _684;
    end
    assign _73 = cfg_div_frac;
    assign _702 = { gnd,
                    _73 };
    assign _704 = _703[7:0];
    assign _705 = _700 ? _704 : _676;
    assign _706 = _673 ? _705 : _676;
    assign _708 = _101 ? _418 : _706;
    assign _74 = _708;
    always @(posedge _86) begin
        if (_84)
            _676 <= _418;
        else
            _676 <= _74;
    end
    assign _701 = { gnd,
                    _676 };
    assign _703 = _701 + _702;
    assign _709 = _703[8:8];
    assign _710 = _700 ? _709 : _681;
    assign _711 = _673 ? _710 : _681;
    assign _713 = _101 ? _333 : _711;
    assign _75 = _713;
    always @(posedge _86) begin
        if (_84)
            _681 <= _333;
        else
            _681 <= _75;
    end
    assign _692 = _681 ? _691 : _687;
    assign gnd = 1'b0;
    assign _678 = { gnd,
                    _149 };
    assign _693 = _678 == _692;
    assign _696 = _177 ? _695 : _693;
    assign _699 = _145 ? _698 : _696;
    assign _677 = ~ _92;
    assign _700 = _677 & _699;
    assign _722 = _700 ? _355 : _720;
    assign _672 = ~ _92;
    assign _77 = pkt_ready;
    assign _79 = pkt_tx;
    assign _245 = _140 & _79;
    assign _246 = _245 & _77;
    assign _669 = _140 & _138;
    assign _116 = g_mode == _783;
    assign _668 = _114 | _116;
    assign _670 = _668 | _669;
    assign _671 = _670 | _246;
    assign _673 = _671 & _672;
    assign _723 = _673 ? _722 : _149;
    assign _725 = _101 ? _355 : _723;
    assign _80 = _725;
    always @(posedge _86) begin
        if (_84)
            _149 <= _355;
        else
            _149 <= _80;
    end
    assign _156 = _149 < _155;
    assign _157 = ~ _156;
    assign _146 = _138 & _142;
    assign _158 = _146 & _157;
    assign _175 = _158 & _174;
    assign _177 = _175 & _176;
    assign _186 = _177 ? _185 : _178;
    assign _82 = cfg_code;
    assign _142 = _82 == _808;
    assign _143 = ~ _142;
    assign _140 = g_mode == _801;
    assign _144 = _140 | _143;
    assign _137 = ~ _92;
    always @(posedge _86) begin
        if (_84)
            _134 <= _333;
        else
            _134 <= _131;
    end
    assign vdd = 1'b1;
    assign _84 = clear;
    assign _86 = clock;
    assign _127 = _88[7:7];
    assign _126 = _88[6:6];
    assign _125 = _88[5:5];
    assign _124 = _88[4:4];
    assign _123 = _88[3:3];
    assign _122 = _88[2:2];
    assign _121 = _88[1:1];
    assign _88 = sync1;
    assign _120 = _88[0:0];
    assign _90 = cfg_data_pin;
    always @* begin
        case (_90)
        0:
            _128 <= _120;
        1:
            _128 <= _121;
        2:
            _128 <= _122;
        3:
            _128 <= _123;
        4:
            _128 <= _124;
        5:
            _128 <= _125;
        6:
            _128 <= _126;
        default:
            _128 <= _127;
        endcase
    end
    always @(posedge _86) begin
        if (_84)
            _131 <= _333;
        else
            _131 <= _128;
    end
    assign _135 = _131 ^ _134;
    assign _136 = _94 & _135;
    assign _138 = _136 & _137;
    assign _145 = _138 & _144;
    assign _189 = _145 ? _188 : _186;
    assign _92 = cfg_clk_pin_en;
    assign _210 = _92 ? _209 : _189;
    assign _94 = cfg_dir;
    assign _119 = _114 & _94;
    assign _211 = _119 & _210;
    assign _787 = _211 ? _786 : _735;
    assign _789 = _99 ? _110 : _787;
    assign _96 = crc_cmd;
    assign _796 = _96 ? _795 : _789;
    assign _803 = _101 ? _802 : _796;
    assign _805 = _103 ? _110 : _803;
    assign _97 = _805;
    always @(posedge _86) begin
        if (_84)
            g_mode <= _110;
        else
            g_mode <= _97;
    end
    assign _114 = g_mode == _808;
    assign _288 = _114 & _287;
    assign _289 = _288 & _23;
    assign _291 = _289 & _290;
    assign _295 = _291 & _294;
    assign _296 = _295 & _210;
    assign _301 = _296 & _300;
    assign _823 = _301 ? _337 : _821;
    assign _99 = end_;
    assign _825 = _99 ? _337 : _823;
    assign _101 = go;
    assign _827 = _101 ? _337 : _825;
    assign _103 = reset;
    assign _829 = _103 ? _337 : _827;
    assign _104 = _829;
    always @(posedge _86) begin
        if (_84)
            _298 <= vdd;
        else
            _298 <= _104;
    end
    assign out = _298;
    assign pop = _444;
    assign push = _436;
    assign push_data = _425;
    assign done_ = _116;
    assign crc_ok = _398;
    assign sync_hit = _346;
    assign error = _334;
    assign err_kind = _304;
    assign active = _286;
    assign lost = _285;

endmodule
