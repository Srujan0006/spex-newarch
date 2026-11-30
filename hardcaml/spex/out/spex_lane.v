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

    wire _277;
    wire [2:0] _270;
    wire _271;
    wire _272;
    wire _113;
    wire _102;
    wire _103;
    wire _104;
    wire _114;
    wire _273;
    wire _278;
    wire _279;
    wire [2:0] _318;
    wire [2:0] _319;
    wire [2:0] _299;
    wire [2:0] _298;
    wire [2:0] _300;
    wire [2:0] _301;
    wire [2:0] _320;
    wire [2:0] _322;
    wire [2:0] _324;
    wire [2:0] _3;
    reg [2:0] _297;
    wire _326;
    wire _330;
    wire _331;
    wire _329;
    wire _332;
    wire _334;
    wire _336;
    wire _5;
    reg _327;
    wire [15:0] _348;
    wire [15:0] _346;
    wire [15:0] _347;
    wire _349;
    wire _340;
    wire _350;
    wire _352;
    wire _353;
    wire _354;
    wire _355;
    wire _357;
    wire _359;
    wire _7;
    reg _339;
    wire [15:0] _10;
    wire [15:0] _12;
    wire [15:0] _400;
    wire [15:0] _401;
    wire [15:0] _402;
    wire _404;
    wire _372;
    wire _373;
    wire _375;
    wire _376;
    wire _377;
    wire _378;
    wire _380;
    wire _13;
    reg g_crc_bad;
    wire _374;
    wire _394;
    wire [5:0] _392;
    wire _393;
    wire _395;
    wire _396;
    wire _397;
    wire _398;
    wire _399;
    wire _384;
    wire _382;
    wire _381;
    wire _383;
    wire _385;
    wire _14;
    reg g_resid_chk;
    wire _405;
    wire _407;
    wire _409;
    wire _15;
    reg _391;
    wire [7:0] _418;
    wire _424;
    wire [2:0] _268;
    wire _260;
    wire g_tx_bit;
    wire _261;
    wire _262;
    wire _263;
    wire [2:0] _269;
    wire _421;
    wire _422;
    wire _419;
    wire _423;
    wire _425;
    reg _428;
    wire [2:0] _274;
    wire _275;
    wire _276;
    wire _429;
    wire _436;
    wire _435;
    wire _437;
    wire _465;
    wire _466;
    wire _21;
    reg _440;
    wire _806;
    wire _804;
    wire _805;
    reg _807;
    wire _808;
    wire _809;
    wire _801;
    wire [1:0] _797;
    wire _798;
    wire _795;
    wire _796;
    wire _799;
    wire _800;
    wire _802;
    wire _810;
    wire _292;
    wire _293;
    wire _286;
    wire _287;
    wire _283;
    wire _23;
    wire _280;
    wire [1:0] _106;
    wire [1:0] _790;
    wire _787;
    wire _788;
    wire [1:0] _791;
    wire _780;
    wire _781;
    wire _782;
    wire _783;
    wire [1:0] _785;
    wire [1:0] _773;
    wire [2:0] _766;
    wire [2:0] _763;
    wire _759;
    wire _757;
    wire _758;
    wire _760;
    wire [2:0] _764;
    wire _755;
    wire [2:0] _767;
    wire _768;
    wire [2:0] _749;
    wire _745;
    wire _743;
    wire _744;
    wire _746;
    wire [2:0] _750;
    wire _741;
    wire [2:0] _752;
    wire _753;
    wire _769;
    wire _770;
    wire _771;
    wire _737;
    wire [5:0] _734;
    wire _735;
    wire _738;
    wire [15:0] _729;
    wire [15:0] _730;
    wire _731;
    wire _728;
    wire _732;
    wire _726;
    wire _727;
    wire _733;
    wire _739;
    wire _772;
    wire [1:0] _774;
    wire [1:0] _776;
    wire [2:0] _25;
    wire [2:0] _654;
    wire [2:0] _655;
    wire [2:0] _650;
    wire _646;
    wire _644;
    wire _645;
    wire _647;
    wire [2:0] _651;
    wire _642;
    wire [2:0] _656;
    wire [2:0] _657;
    wire [2:0] _636;
    wire [2:0] _637;
    wire [2:0] _632;
    wire _461;
    wire _460;
    wire _459;
    wire _458;
    wire _457;
    wire _456;
    wire _455;
    wire _451;
    wire _450;
    wire _449;
    wire _448;
    wire _447;
    wire _446;
    wire _445;
    wire [7:0] _441;
    wire [7:0] _27;
    wire _29;
    wire [7:0] _442;
    wire [7:0] _411;
    wire [6:0] _415;
    wire [7:0] _416;
    wire [6:0] _413;
    wire [7:0] _414;
    wire [7:0] _417;
    wire [7:0] _471;
    wire [7:0] _472;
    wire [7:0] _473;
    wire [7:0] _474;
    wire [7:0] _467;
    wire [7:0] _468;
    wire [7:0] _469;
    wire [7:0] _470;
    wire [7:0] _475;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _433;
    wire _430;
    wire _431;
    wire _434;
    wire [7:0] _443;
    wire _444;
    wire [7:0] _452;
    wire _32;
    wire [7:0] _453;
    wire _454;
    wire [2:0] _483;
    wire [5:0] _236;
    wire _237;
    wire _238;
    wire [9:0] _233;
    wire [9:0] _232;
    wire _234;
    wire _235;
    wire _239;
    wire _240;
    wire [2:0] _484;
    wire [2:0] _485;
    wire [2:0] _486;
    wire [2:0] _487;
    wire [2:0] _477;
    wire [2:0] _478;
    wire [2:0] _479;
    wire [2:0] _480;
    wire [2:0] _481;
    wire [2:0] _488;
    wire [2:0] _490;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _462;
    wire _35;
    wire [31:0] _368;
    wire [31:0] _37;
    wire [30:0] _541;
    wire [31:0] _543;
    wire _534;
    wire _535;
    wire [31:0] _537;
    wire [30:0] _531;
    wire [31:0] _533;
    wire [31:0] _538;
    wire [5:0] _527;
    wire _528;
    wire _529;
    wire [9:0] _522;
    wire _524;
    wire _525;
    wire _521;
    wire _526;
    wire _530;
    wire [31:0] _539;
    wire [31:0] _540;
    wire [5:0] _39;
    wire [5:0] _498;
    wire [5:0] _499;
    wire [5:0] _500;
    wire [5:0] _501;
    wire [5:0] _492;
    wire [5:0] _493;
    wire [5:0] _494;
    wire [5:0] _495;
    wire [5:0] _496;
    wire [5:0] _502;
    wire [5:0] _503;
    wire [5:0] _505;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _256;
    wire _257;
    wire _364;
    wire _363;
    wire _365;
    wire _366;
    wire [31:0] _544;
    wire [31:0] _545;
    wire [31:0] _546;
    wire [31:0] _42;
    wire _512;
    wire _513;
    wire [31:0] _515;
    wire [30:0] _509;
    wire [31:0] _511;
    wire [31:0] _516;
    wire [30:0] _506;
    wire [31:0] _508;
    wire [31:0] _517;
    wire [31:0] _518;
    wire [31:0] _519;
    wire [31:0] _520;
    wire [31:0] _547;
    wire [31:0] _548;
    wire [31:0] _550;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _370;
    wire _371;
    wire [7:0] _566;
    wire [7:0] _567;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _228;
    wire [15:0] _46;
    wire [14:0] _344;
    wire [15:0] _345;
    wire [15:0] _568;
    wire [15:0] _569;
    wire [15:0] _570;
    wire [15:0] _572;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _558;
    wire [3:0] _49;
    wire _559;
    wire [3:0] _560;
    wire [7:0] _562;
    wire [5:0] _51;
    wire [7:0] _556;
    wire [7:0] _563;
    wire [15:0] _564;
    wire _565;
    wire _593;
    wire [5:0] _53;
    wire [5:0] _579;
    wire _580;
    wire [9:0] _575;
    wire _577;
    wire _55;
    wire _573;
    wire _57;
    wire _574;
    wire _578;
    wire _581;
    wire _583;
    wire _584;
    wire _585;
    wire _586;
    wire _587;
    wire _589;
    wire _591;
    wire _58;
    reg g_len_cap;
    wire _594;
    wire _596;
    wire _59;
    reg g_len_known;
    wire [15:0] _229;
    wire [15:0] _616;
    wire _217;
    wire _231;
    wire [15:0] _617;
    wire _216;
    wire [15:0] _618;
    wire _599;
    wire _597;
    wire _598;
    wire _600;
    wire _602;
    wire _60;
    reg g_last;
    wire _313;
    wire _309;
    wire _314;
    wire _604;
    wire _605;
    wire _606;
    wire _608;
    wire _61;
    reg g_prev;
    wire _306;
    wire _303;
    wire _307;
    wire _315;
    wire _316;
    wire _317;
    wire [15:0] _619;
    wire [15:0] _610;
    wire [15:0] _611;
    wire [15:0] _612;
    wire [15:0] _613;
    wire [15:0] _614;
    wire [15:0] _620;
    wire [15:0] _622;
    wire [15:0] _62;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _463;
    wire _464;
    wire _628;
    wire _626;
    wire _627;
    wire _629;
    wire [2:0] _633;
    wire _624;
    wire [2:0] _638;
    wire [2:0] _639;
    wire [2:0] _640;
    wire [2:0] _658;
    wire [2:0] _660;
    wire [2:0] _63;
    reg [2:0] g_run;
    wire _214;
    wire [1:0] _65;
    wire _209;
    wire _210;
    wire _215;
    wire _251;
    wire _258;
    wire [1:0] _722;
    wire _718;
    wire [1:0] _720;
    wire _246;
    wire _244;
    wire _247;
    wire _248;
    wire _249;
    wire _241;
    wire _242;
    wire _250;
    wire [1:0] _723;
    wire [1:0] _725;
    wire _203;
    wire _204;
    reg _200;
    wire _201;
    wire _193;
    wire _192;
    wire _191;
    wire _190;
    wire _189;
    wire _188;
    wire _187;
    wire _186;
    wire [2:0] _67;
    reg _194;
    reg _197;
    wire _202;
    wire _69;
    wire _205;
    wire _184;
    wire _181;
    wire _174;
    wire _172;
    wire [13:0] _163;
    wire [15:0] _164;
    wire [14:0] _160;
    wire [15:0] _161;
    wire [15:0] _165;
    wire [14:0] _157;
    wire [15:0] _158;
    wire _155;
    wire [15:0] _166;
    reg [15:0] _169;
    wire _170;
    wire [13:0] _147;
    wire [15:0] _148;
    reg [15:0] _151;
    wire _706;
    wire _707;
    wire [15:0] _708;
    wire [15:0] _710;
    wire [15:0] _712;
    wire [16:0] _689;
    wire _690;
    wire [14:0] _176;
    wire [15:0] _177;
    reg [15:0] _180;
    wire [16:0] _686;
    wire _687;
    wire [16:0] _680;
    reg [16:0] _683;
    wire [16:0] _675;
    wire [15:0] _71;
    wire [16:0] _674;
    wire [16:0] _676;
    reg [16:0] _679;
    wire [7:0] _73;
    wire [8:0] _694;
    wire [7:0] _696;
    wire [7:0] _697;
    wire [7:0] _698;
    wire [7:0] _700;
    wire [7:0] _74;
    reg [7:0] _668;
    wire [8:0] _693;
    wire [8:0] _695;
    wire _701;
    wire _702;
    wire _703;
    wire _705;
    wire _75;
    reg _673;
    wire [16:0] _684;
    wire gnd;
    wire [16:0] _670;
    wire _685;
    wire _688;
    wire _691;
    wire _669;
    wire _692;
    wire [15:0] _714;
    wire _664;
    wire _662;
    wire _112;
    wire _661;
    wire _663;
    wire _665;
    wire [15:0] _715;
    wire [15:0] _717;
    wire [15:0] _76;
    reg [15:0] _145;
    wire _152;
    wire _153;
    wire _142;
    wire _154;
    wire _171;
    wire _173;
    wire _182;
    wire [1:0] _78;
    wire _138;
    wire _139;
    wire _136;
    wire _140;
    wire _133;
    reg _130;
    wire vdd;
    wire _80;
    wire _82;
    wire _123;
    wire _122;
    wire _121;
    wire _120;
    wire _119;
    wire _118;
    wire _117;
    wire [7:0] _84;
    wire _116;
    wire [2:0] _86;
    reg _124;
    reg _127;
    wire _131;
    wire _132;
    wire _134;
    wire _141;
    wire _185;
    wire _88;
    wire _206;
    wire _90;
    wire _115;
    wire _207;
    wire [1:0] _777;
    wire [1:0] _779;
    wire _92;
    wire [1:0] _786;
    wire [1:0] _792;
    wire [1:0] _794;
    wire [1:0] _93;
    reg [1:0] g_mode;
    wire _110;
    wire _281;
    wire _282;
    wire _284;
    wire _288;
    wire _289;
    wire _294;
    wire _812;
    wire _95;
    wire _814;
    wire _97;
    wire _816;
    wire _99;
    wire _818;
    wire _100;
    reg _291;
    assign _277 = ~ _276;
    assign _270 = 3'b000;
    assign _271 = _269 == _270;
    assign _272 = ~ _271;
    assign _113 = _110 | _112;
    assign _102 = ~ _95;
    assign _103 = _99 & _102;
    assign _104 = _103 & _90;
    assign _114 = _104 & _113;
    assign _273 = _114 & _272;
    assign _278 = _273 & _277;
    assign _279 = _136 | _110;
    assign _318 = 3'b001;
    assign _319 = _317 ? _318 : _301;
    assign _299 = 3'b100;
    assign _298 = 3'b010;
    assign _300 = _291 ? _299 : _298;
    assign _301 = _294 ? _300 : _297;
    assign _320 = _207 ? _319 : _301;
    assign _322 = _97 ? _270 : _320;
    assign _324 = _99 ? _270 : _322;
    assign _3 = _324;
    always @(posedge _82) begin
        if (_80)
            _297 <= _270;
        else
            _297 <= _3;
    end
    assign _326 = 1'b0;
    assign _330 = 1'b1;
    assign _331 = _317 ? _330 : _329;
    assign _329 = _294 ? _330 : _327;
    assign _332 = _207 ? _331 : _329;
    assign _334 = _97 ? _326 : _332;
    assign _336 = _99 ? _326 : _334;
    assign _5 = _336;
    always @(posedge _82) begin
        if (_80)
            _327 <= _326;
        else
            _327 <= _5;
    end
    assign _348 = 16'b0000000000000000;
    assign _346 = _345 ^ _12;
    assign _347 = _346 & _10;
    assign _349 = _347 == _348;
    assign _340 = ~ _55;
    assign _350 = _340 & _349;
    assign _352 = _350 ? _330 : _339;
    assign _353 = _216 ? _352 : _339;
    assign _354 = _317 ? _339 : _353;
    assign _355 = _207 ? _354 : _339;
    assign _357 = _97 ? _326 : _355;
    assign _359 = _99 ? _326 : _357;
    assign _7 = _359;
    always @(posedge _82) begin
        if (_80)
            _339 <= _326;
        else
            _339 <= _7;
    end
    assign _10 = cfg_sync_mask;
    assign _12 = cfg_sync;
    assign _400 = g_crc[31:16];
    assign _401 = _400 ^ _12;
    assign _402 = _401 & _10;
    assign _404 = _402 == _348;
    assign _372 = _307 == _371;
    assign _373 = ~ _372;
    assign _375 = _366 ? _374 : g_crc_bad;
    assign _376 = _216 ? _375 : g_crc_bad;
    assign _377 = _317 ? g_crc_bad : _376;
    assign _378 = _207 ? _377 : g_crc_bad;
    assign _380 = _97 ? _326 : _378;
    assign _13 = _380;
    always @(posedge _82) begin
        if (_80)
            g_crc_bad <= _326;
        else
            g_crc_bad <= _13;
    end
    assign _374 = g_crc_bad | _373;
    assign _394 = ~ _374;
    assign _392 = 6'b000001;
    assign _393 = g_left == _392;
    assign _395 = _393 ? _394 : _391;
    assign _396 = _366 ? _395 : _391;
    assign _397 = _216 ? _396 : _391;
    assign _398 = _317 ? _391 : _397;
    assign _399 = _207 ? _398 : _391;
    assign _384 = ~ _99;
    assign _382 = ~ _97;
    assign _381 = _276 & _55;
    assign _383 = _381 & _382;
    assign _385 = _383 & _384;
    assign _14 = _385;
    always @(posedge _82) begin
        if (_80)
            g_resid_chk <= _326;
        else
            g_resid_chk <= _14;
    end
    assign _405 = g_resid_chk ? _404 : _399;
    assign _407 = _97 ? _326 : _405;
    assign _409 = _99 ? _326 : _407;
    assign _15 = _409;
    always @(posedge _82) begin
        if (_80)
            _391 <= _326;
        else
            _391 <= _15;
    end
    assign _418 = _276 ? _417 : g_byte;
    assign _424 = ~ _276;
    assign _268 = g_bitpos + _318;
    assign _260 = ~ _215;
    assign g_tx_bit = _250 & _258;
    assign _261 = g_tx_bit & _260;
    assign _262 = _261 & g_data_left;
    assign _263 = _240 | _262;
    assign _269 = _263 ? _268 : g_bitpos;
    assign _421 = _269 == _270;
    assign _422 = ~ _421;
    assign _419 = _95 & _90;
    assign _423 = _419 & _422;
    assign _425 = _423 & _424;
    always @(posedge _82) begin
        if (_80)
            _428 <= _326;
        else
            _428 <= _425;
    end
    assign _274 = 3'b111;
    assign _275 = g_bitpos == _274;
    assign _276 = _240 & _275;
    assign _429 = _276 | _428;
    assign _436 = ~ _29;
    assign _435 = _250 & _434;
    assign _437 = _435 & _436;
    assign _465 = _258 ? _464 : _440;
    assign _466 = _250 ? _465 : _440;
    assign _21 = _466;
    always @(posedge _82) begin
        if (_80)
            _440 <= _326;
        else
            _440 <= _21;
    end
    assign _806 = ~ _464;
    assign _804 = ~ _291;
    assign _805 = _464 ? _291 : _804;
    always @* begin
        case (_78)
        0:
            _807 <= _464;
        1:
            _807 <= _805;
        2:
            _807 <= _806;
        default:
            _807 <= _464;
        endcase
    end
    assign _808 = _258 ? _807 : _330;
    assign _809 = _250 ? _808 : _291;
    assign _801 = ~ _249;
    assign _797 = 2'b10;
    assign _798 = _78 == _797;
    assign _795 = ~ _90;
    assign _796 = _110 & _795;
    assign _799 = _796 & _798;
    assign _800 = _799 & _206;
    assign _802 = _800 & _801;
    assign _810 = _802 ? _440 : _809;
    assign _292 = _127 == _291;
    assign _293 = ~ _292;
    assign _286 = _78 == _797;
    assign _287 = ~ _286;
    assign _283 = ~ _88;
    assign _23 = cfg_readback;
    assign _280 = ~ _90;
    assign _106 = 2'b00;
    assign _790 = 2'b01;
    assign _787 = ~ _88;
    assign _788 = _90 & _787;
    assign _791 = _788 ? _790 : _797;
    assign _780 = ~ _258;
    assign _781 = _250 & _780;
    assign _782 = _112 | _781;
    assign _783 = _782 | _772;
    assign _785 = _783 ? _797 : _779;
    assign _773 = 2'b11;
    assign _766 = g_run + _318;
    assign _763 = g_run + _318;
    assign _759 = vdd == g_last;
    assign _757 = g_run == _270;
    assign _758 = ~ _757;
    assign _760 = _758 & _759;
    assign _764 = _760 ? _763 : _318;
    assign _755 = _65 == _797;
    assign _767 = _755 ? _766 : _764;
    assign _768 = _767 == _25;
    assign _749 = g_run + _318;
    assign _745 = gnd == g_last;
    assign _743 = g_run == _270;
    assign _744 = ~ _743;
    assign _746 = _744 & _745;
    assign _750 = _746 ? _749 : _318;
    assign _741 = _65 == _797;
    assign _752 = _741 ? _270 : _750;
    assign _753 = _752 == _25;
    assign _769 = _307 ? _768 : _753;
    assign _770 = _210 & _769;
    assign _771 = ~ _770;
    assign _737 = g_left == _392;
    assign _734 = 6'b000000;
    assign _735 = g_left == _734;
    assign _738 = _366 ? _737 : _735;
    assign _729 = 16'b0000000000000001;
    assign _730 = g_cnt + _729;
    assign _731 = _730 == _229;
    assign _728 = g_cnt == _229;
    assign _732 = _231 ? _731 : _728;
    assign _726 = ~ _317;
    assign _727 = _207 & _726;
    assign _733 = _727 & _732;
    assign _739 = _733 & _738;
    assign _772 = _739 & _771;
    assign _774 = _772 ? _773 : _725;
    assign _776 = _317 ? _106 : _774;
    assign _25 = cfg_stuff_len;
    assign _654 = g_run + _318;
    assign _655 = _307 ? _654 : _270;
    assign _650 = g_run + _318;
    assign _646 = _307 == g_last;
    assign _644 = g_run == _270;
    assign _645 = ~ _644;
    assign _647 = _645 & _646;
    assign _651 = _647 ? _650 : _318;
    assign _642 = _65 == _797;
    assign _656 = _642 ? _655 : _651;
    assign _657 = _317 ? _640 : _656;
    assign _636 = g_run + _318;
    assign _637 = _464 ? _636 : _270;
    assign _632 = g_run + _318;
    assign _461 = _453[7:7];
    assign _460 = _453[6:6];
    assign _459 = _453[5:5];
    assign _458 = _453[4:4];
    assign _457 = _453[3:3];
    assign _456 = _453[2:2];
    assign _455 = _453[1:1];
    assign _451 = _443[7:7];
    assign _450 = _443[6:6];
    assign _449 = _443[5:5];
    assign _448 = _443[4:4];
    assign _447 = _443[3:3];
    assign _446 = _443[2:2];
    assign _445 = _443[1:1];
    assign _441 = 8'b11111111;
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _442 = _29 ? _441 : _27;
    assign _411 = 8'b00000000;
    assign _415 = g_byte[7:1];
    assign _416 = { _307,
                    _415 };
    assign _413 = g_byte[6:0];
    assign _414 = { _413,
                    _307 };
    assign _417 = _32 ? _416 : _414;
    assign _471 = _240 ? _417 : _470;
    assign _472 = _231 ? _471 : _470;
    assign _473 = _216 ? _472 : _470;
    assign _474 = _317 ? _470 : _473;
    assign _467 = g_data_left ? _443 : g_byte;
    assign _468 = _215 ? g_byte : _467;
    assign _469 = _258 ? _468 : g_byte;
    assign _470 = _250 ? _469 : g_byte;
    assign _475 = _207 ? _474 : _470;
    assign _30 = _475;
    always @(posedge _82) begin
        if (_80)
            g_byte <= _411;
        else
            g_byte <= _30;
    end
    assign _433 = g_bitpos == _270;
    assign _430 = ~ _215;
    assign _431 = _430 & g_data_left;
    assign _434 = _431 & _433;
    assign _443 = _434 ? _442 : g_byte;
    assign _444 = _443[0:0];
    assign _452 = { _444,
                    _445,
                    _446,
                    _447,
                    _448,
                    _449,
                    _450,
                    _451 };
    assign _32 = cfg_lsb_first;
    assign _453 = _32 ? _443 : _452;
    assign _454 = _453[0:0];
    assign _483 = g_bitpos + _318;
    assign _236 = g_cnt[5:0];
    assign _237 = _236 < _51;
    assign _238 = ~ _237;
    assign _233 = 10'b0000000000;
    assign _232 = g_cnt[15:6];
    assign _234 = _232 == _233;
    assign _235 = ~ _234;
    assign _239 = _235 | _238;
    assign _240 = _231 & _239;
    assign _484 = _240 ? _483 : _481;
    assign _485 = _231 ? _484 : _481;
    assign _486 = _216 ? _485 : _481;
    assign _487 = _317 ? _481 : _486;
    assign _477 = g_bitpos + _318;
    assign _478 = g_data_left ? _477 : g_bitpos;
    assign _479 = _215 ? g_bitpos : _478;
    assign _480 = _258 ? _479 : g_bitpos;
    assign _481 = _250 ? _480 : g_bitpos;
    assign _488 = _207 ? _487 : _481;
    assign _490 = _97 ? _270 : _488;
    assign _33 = _490;
    always @(posedge _82) begin
        if (_80)
            g_bitpos <= _270;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _462 <= _454;
        1:
            _462 <= _455;
        2:
            _462 <= _456;
        3:
            _462 <= _457;
        4:
            _462 <= _458;
        5:
            _462 <= _459;
        6:
            _462 <= _460;
        default:
            _462 <= _461;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _368 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _541 = g_crc[30:0];
    assign _543 = { _541,
                    _326 };
    assign _534 = g_crc[31:31];
    assign _535 = _307 ^ _534;
    assign _537 = _535 ? _42 : _368;
    assign _531 = g_crc[30:0];
    assign _533 = { _531,
                    _326 };
    assign _538 = _533 ^ _537;
    assign _527 = g_cnt[5:0];
    assign _528 = _527 < _53;
    assign _529 = ~ _528;
    assign _522 = g_cnt[15:6];
    assign _524 = _522 == _233;
    assign _525 = ~ _524;
    assign _521 = ~ _55;
    assign _526 = _521 | _525;
    assign _530 = _526 | _529;
    assign _539 = _530 ? _538 : _520;
    assign _540 = _231 ? _539 : _520;
    assign _39 = cfg_crc_width;
    assign _498 = g_left - _392;
    assign _499 = _366 ? _498 : _496;
    assign _500 = _216 ? _499 : _496;
    assign _501 = _317 ? _496 : _500;
    assign _492 = g_left - _392;
    assign _493 = g_data_left ? g_left : _492;
    assign _494 = _215 ? g_left : _493;
    assign _495 = _258 ? _494 : g_left;
    assign _496 = _250 ? _495 : g_left;
    assign _502 = _207 ? _501 : _496;
    assign _503 = _92 ? _39 : _502;
    assign _505 = _97 ? _734 : _503;
    assign _40 = _505;
    always @(posedge _82) begin
        if (_80)
            g_left <= _734;
        else
            g_left <= _40;
    end
    assign _256 = g_left == _734;
    assign _257 = ~ _256;
    assign _364 = ~ g_data_left;
    assign _363 = _207 & _216;
    assign _365 = _363 & _364;
    assign _366 = _365 & _257;
    assign _544 = _366 ? _543 : _540;
    assign _545 = _216 ? _544 : _520;
    assign _546 = _317 ? _520 : _545;
    assign _42 = cfg_poly;
    assign _512 = g_crc[31:31];
    assign _513 = _464 ^ _512;
    assign _515 = _513 ? _42 : _368;
    assign _509 = g_crc[30:0];
    assign _511 = { _509,
                    _326 };
    assign _516 = _511 ^ _515;
    assign _506 = g_crc[30:0];
    assign _508 = { _506,
                    _326 };
    assign _517 = g_data_left ? _516 : _508;
    assign _518 = _215 ? g_crc : _517;
    assign _519 = _258 ? _518 : g_crc;
    assign _520 = _250 ? _519 : g_crc;
    assign _547 = _207 ? _546 : _520;
    assign _548 = _97 ? _37 : _547;
    assign _550 = _99 ? _368 : _548;
    assign _43 = _550;
    always @(posedge _82) begin
        if (_80)
            g_crc <= _368;
        else
            g_crc <= _43;
    end
    assign _370 = g_crc[31:31];
    assign _371 = _370 ^ _35;
    assign _566 = _565 ? _563 : g_lim;
    assign _567 = g_len_cap ? _566 : g_lim;
    assign _44 = _567;
    always @(posedge _82) begin
        if (_80)
            g_lim <= _411;
        else
            g_lim <= _44;
    end
    assign _228 = { _411,
                    g_lim };
    assign _46 = cfg_frame_bits;
    assign _344 = g_sr[14:0];
    assign _345 = { _344,
                    _307 };
    assign _568 = _216 ? _345 : g_sr;
    assign _569 = _317 ? g_sr : _568;
    assign _570 = _207 ? _569 : g_sr;
    assign _572 = _97 ? _348 : _570;
    assign _47 = _572;
    always @(posedge _82) begin
        if (_80)
            g_sr <= _348;
        else
            g_sr <= _47;
    end
    assign _558 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _559 = _49 < _558;
    assign _560 = _559 ? _49 : _558;
    assign _562 = { _326,
                    _560,
                    _270 };
    assign _51 = cfg_skip;
    assign _556 = { _106,
                    _51 };
    assign _563 = _556 + _562;
    assign _564 = { _411,
                    _563 };
    assign _565 = _564 < _46;
    assign _593 = _565 ? _330 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _579 = g_cnt[5:0];
    assign _580 = _579 == _53;
    assign _575 = g_cnt[15:6];
    assign _577 = _575 == _233;
    assign _55 = cfg_crc_resid;
    assign _573 = ~ _55;
    assign _57 = cfg_len_en;
    assign _574 = _57 & _573;
    assign _578 = _574 & _577;
    assign _581 = _578 & _580;
    assign _583 = _581 ? _330 : g_len_cap;
    assign _584 = _231 ? _583 : g_len_cap;
    assign _585 = _216 ? _584 : g_len_cap;
    assign _586 = _317 ? g_len_cap : _585;
    assign _587 = _207 ? _586 : g_len_cap;
    assign _589 = g_len_cap ? _326 : _587;
    assign _591 = _97 ? _326 : _589;
    assign _58 = _591;
    always @(posedge _82) begin
        if (_80)
            g_len_cap <= _326;
        else
            g_len_cap <= _58;
    end
    assign _594 = g_len_cap ? _593 : g_len_known;
    assign _596 = _97 ? _326 : _594;
    assign _59 = _596;
    always @(posedge _82) begin
        if (_80)
            g_len_known <= _326;
        else
            g_len_known <= _59;
    end
    assign _229 = g_len_known ? _228 : _46;
    assign _616 = g_cnt + _729;
    assign _217 = _207 & _216;
    assign _231 = _217 & g_data_left;
    assign _617 = _231 ? _616 : _614;
    assign _216 = ~ _215;
    assign _618 = _216 ? _617 : _614;
    assign _599 = _317 ? _598 : _307;
    assign _597 = _258 ? _464 : g_last;
    assign _598 = _250 ? _597 : g_last;
    assign _600 = _207 ? _599 : _598;
    assign _602 = _97 ? _330 : _600;
    assign _60 = _602;
    always @(posedge _82) begin
        if (_80)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _313 = ~ g_last;
    assign _309 = _65 == _790;
    assign _314 = _309 ? _313 : gnd;
    assign _604 = _78 == _790;
    assign _605 = _604 ? _127 : g_prev;
    assign _606 = _207 ? _605 : g_prev;
    assign _608 = _97 ? _330 : _606;
    assign _61 = _608;
    always @(posedge _82) begin
        if (_80)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _306 = _127 == g_prev;
    assign _303 = _78 == _790;
    assign _307 = _303 ? _306 : _127;
    assign _315 = _307 == _314;
    assign _316 = ~ _315;
    assign _317 = _215 & _316;
    assign _619 = _317 ? _614 : _618;
    assign _610 = g_cnt + _729;
    assign _611 = g_data_left ? _610 : g_cnt;
    assign _612 = _215 ? g_cnt : _611;
    assign _613 = _258 ? _612 : g_cnt;
    assign _614 = _250 ? _613 : g_cnt;
    assign _620 = _207 ? _619 : _614;
    assign _622 = _97 ? _348 : _620;
    assign _62 = _622;
    always @(posedge _82) begin
        if (_80)
            g_cnt <= _348;
        else
            g_cnt <= _62;
    end
    assign g_data_left = g_cnt < _229;
    assign _463 = g_data_left ? _462 : _371;
    assign _464 = _215 ? _314 : _463;
    assign _628 = _464 == g_last;
    assign _626 = g_run == _270;
    assign _627 = ~ _626;
    assign _629 = _627 & _628;
    assign _633 = _629 ? _632 : _318;
    assign _624 = _65 == _797;
    assign _638 = _624 ? _637 : _633;
    assign _639 = _258 ? _638 : g_run;
    assign _640 = _250 ? _639 : g_run;
    assign _658 = _207 ? _657 : _640;
    assign _660 = _97 ? _270 : _658;
    assign _63 = _660;
    always @(posedge _82) begin
        if (_80)
            g_run <= _270;
        else
            g_run <= _63;
    end
    assign _214 = g_run == _25;
    assign _65 = cfg_stuff;
    assign _209 = _65 == _106;
    assign _210 = ~ _209;
    assign _215 = _210 & _214;
    assign _251 = _215 | g_data_left;
    assign _258 = _251 | _257;
    assign _722 = _258 ? _720 : _773;
    assign _718 = _136 & _134;
    assign _720 = _718 ? _797 : g_mode;
    assign _246 = _180 == _348;
    assign _244 = _145 == _348;
    assign _247 = _173 ? _246 : _244;
    assign _248 = _141 ? vdd : _247;
    assign _249 = _88 ? _205 : _248;
    assign _241 = ~ _90;
    assign _242 = _110 & _241;
    assign _250 = _242 & _249;
    assign _723 = _250 ? _722 : _720;
    assign _725 = _294 ? _106 : _723;
    assign _203 = ~ _197;
    assign _204 = _200 & _203;
    always @(posedge _82) begin
        if (_80)
            _200 <= _326;
        else
            _200 <= _197;
    end
    assign _201 = ~ _200;
    assign _193 = _84[7:7];
    assign _192 = _84[6:6];
    assign _191 = _84[5:5];
    assign _190 = _84[4:4];
    assign _189 = _84[3:3];
    assign _188 = _84[2:2];
    assign _187 = _84[1:1];
    assign _186 = _84[0:0];
    assign _67 = cfg_clk_pin;
    always @* begin
        case (_67)
        0:
            _194 <= _186;
        1:
            _194 <= _187;
        2:
            _194 <= _188;
        3:
            _194 <= _189;
        4:
            _194 <= _190;
        5:
            _194 <= _191;
        6:
            _194 <= _192;
        default:
            _194 <= _193;
        endcase
    end
    always @(posedge _82) begin
        if (_80)
            _197 <= _326;
        else
            _197 <= _194;
    end
    assign _202 = _197 & _201;
    assign _69 = cfg_clk_edge;
    assign _205 = _69 ? _204 : _202;
    assign _184 = _169 == _348;
    assign _181 = _180 == _169;
    assign _174 = _145 == _169;
    assign _172 = ~ _136;
    assign _163 = _71[15:2];
    assign _164 = { _106,
                    _163 };
    assign _160 = _71[15:1];
    assign _161 = { _326,
                    _160 };
    assign _165 = _161 + _164;
    assign _157 = _71[15:1];
    assign _158 = { _326,
                    _157 };
    assign _155 = _90 & _138;
    assign _166 = _155 ? _165 : _158;
    always @(posedge _82) begin
        if (_80)
            _169 <= _348;
        else
            _169 <= _166;
    end
    assign _170 = _145 < _169;
    assign _147 = _71[15:2];
    assign _148 = { _106,
                    _147 };
    always @(posedge _82) begin
        if (_80)
            _151 <= _348;
        else
            _151 <= _148;
    end
    assign _706 = ~ _136;
    assign _707 = _171 & _706;
    assign _708 = _707 ? _180 : _145;
    assign _710 = _141 ? _348 : _708;
    assign _712 = _710 + _729;
    assign _689 = 17'b00000000000000000;
    assign _690 = _684 == _689;
    assign _176 = _71[15:1];
    assign _177 = { _326,
                    _176 };
    always @(posedge _82) begin
        if (_80)
            _180 <= _348;
        else
            _180 <= _177;
    end
    assign _686 = { gnd,
                    _180 };
    assign _687 = _686 == _684;
    assign _680 = { gnd,
                    _71 };
    always @(posedge _82) begin
        if (_80)
            _683 <= _689;
        else
            _683 <= _680;
    end
    assign _675 = 17'b00000000000000001;
    assign _71 = cfg_div_int;
    assign _674 = { gnd,
                    _71 };
    assign _676 = _674 - _675;
    always @(posedge _82) begin
        if (_80)
            _679 <= _689;
        else
            _679 <= _676;
    end
    assign _73 = cfg_div_frac;
    assign _694 = { gnd,
                    _73 };
    assign _696 = _695[7:0];
    assign _697 = _692 ? _696 : _668;
    assign _698 = _665 ? _697 : _668;
    assign _700 = _97 ? _411 : _698;
    assign _74 = _700;
    always @(posedge _82) begin
        if (_80)
            _668 <= _411;
        else
            _668 <= _74;
    end
    assign _693 = { gnd,
                    _668 };
    assign _695 = _693 + _694;
    assign _701 = _695[8:8];
    assign _702 = _692 ? _701 : _673;
    assign _703 = _665 ? _702 : _673;
    assign _705 = _97 ? _326 : _703;
    assign _75 = _705;
    always @(posedge _82) begin
        if (_80)
            _673 <= _326;
        else
            _673 <= _75;
    end
    assign _684 = _673 ? _683 : _679;
    assign gnd = 1'b0;
    assign _670 = { gnd,
                    _145 };
    assign _685 = _670 == _684;
    assign _688 = _173 ? _687 : _685;
    assign _691 = _141 ? _690 : _688;
    assign _669 = ~ _88;
    assign _692 = _669 & _691;
    assign _714 = _692 ? _348 : _712;
    assign _664 = ~ _88;
    assign _662 = _136 & _134;
    assign _112 = g_mode == _773;
    assign _661 = _110 | _112;
    assign _663 = _661 | _662;
    assign _665 = _663 & _664;
    assign _715 = _665 ? _714 : _145;
    assign _717 = _97 ? _348 : _715;
    assign _76 = _717;
    always @(posedge _82) begin
        if (_80)
            _145 <= _348;
        else
            _145 <= _76;
    end
    assign _152 = _145 < _151;
    assign _153 = ~ _152;
    assign _142 = _134 & _138;
    assign _154 = _142 & _153;
    assign _171 = _154 & _170;
    assign _173 = _171 & _172;
    assign _182 = _173 ? _181 : _174;
    assign _78 = cfg_code;
    assign _138 = _78 == _797;
    assign _139 = ~ _138;
    assign _136 = g_mode == _790;
    assign _140 = _136 | _139;
    assign _133 = ~ _88;
    always @(posedge _82) begin
        if (_80)
            _130 <= _326;
        else
            _130 <= _127;
    end
    assign vdd = 1'b1;
    assign _80 = clear;
    assign _82 = clock;
    assign _123 = _84[7:7];
    assign _122 = _84[6:6];
    assign _121 = _84[5:5];
    assign _120 = _84[4:4];
    assign _119 = _84[3:3];
    assign _118 = _84[2:2];
    assign _117 = _84[1:1];
    assign _84 = sync1;
    assign _116 = _84[0:0];
    assign _86 = cfg_data_pin;
    always @* begin
        case (_86)
        0:
            _124 <= _116;
        1:
            _124 <= _117;
        2:
            _124 <= _118;
        3:
            _124 <= _119;
        4:
            _124 <= _120;
        5:
            _124 <= _121;
        6:
            _124 <= _122;
        default:
            _124 <= _123;
        endcase
    end
    always @(posedge _82) begin
        if (_80)
            _127 <= _326;
        else
            _127 <= _124;
    end
    assign _131 = _127 ^ _130;
    assign _132 = _90 & _131;
    assign _134 = _132 & _133;
    assign _141 = _134 & _140;
    assign _185 = _141 ? _184 : _182;
    assign _88 = cfg_clk_pin_en;
    assign _206 = _88 ? _205 : _185;
    assign _90 = cfg_dir;
    assign _115 = _110 & _90;
    assign _207 = _115 & _206;
    assign _777 = _207 ? _776 : _725;
    assign _779 = _95 ? _106 : _777;
    assign _92 = crc_cmd;
    assign _786 = _92 ? _785 : _779;
    assign _792 = _97 ? _791 : _786;
    assign _794 = _99 ? _106 : _792;
    assign _93 = _794;
    always @(posedge _82) begin
        if (_80)
            g_mode <= _106;
        else
            g_mode <= _93;
    end
    assign _110 = g_mode == _797;
    assign _281 = _110 & _280;
    assign _282 = _281 & _23;
    assign _284 = _282 & _283;
    assign _288 = _284 & _287;
    assign _289 = _288 & _206;
    assign _294 = _289 & _293;
    assign _812 = _294 ? _330 : _810;
    assign _95 = end_;
    assign _814 = _95 ? _330 : _812;
    assign _97 = go;
    assign _816 = _97 ? _330 : _814;
    assign _99 = reset;
    assign _818 = _99 ? _330 : _816;
    assign _100 = _818;
    always @(posedge _82) begin
        if (_80)
            _291 <= vdd;
        else
            _291 <= _100;
    end
    assign out = _291;
    assign pop = _437;
    assign push = _429;
    assign push_data = _418;
    assign done_ = _112;
    assign crc_ok = _391;
    assign sync_hit = _339;
    assign error = _327;
    assign err_kind = _297;
    assign active = _279;
    assign lost = _278;

endmodule
