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
    hsync,
    cfg_div_frac,
    pkt_ready,
    pkt_tx,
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
    input [7:0] hsync;
    input [7:0] cfg_div_frac;
    input pkt_ready;
    input pkt_tx;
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

    wire _450;
    wire [2:0] _443;
    wire _444;
    wire _445;
    wire _122;
    wire _111;
    wire _112;
    wire _113;
    wire _123;
    wire _446;
    wire _451;
    wire _452;
    wire [2:0] _503;
    wire [2:0] _504;
    wire [2:0] _472;
    wire [2:0] _471;
    wire [2:0] _473;
    wire [2:0] _474;
    wire [2:0] _505;
    wire [2:0] _507;
    wire [2:0] _509;
    wire [2:0] _3;
    reg [2:0] _470;
    wire _511;
    wire _515;
    wire _516;
    wire _514;
    wire _517;
    wire _519;
    wire _521;
    wire _5;
    reg _512;
    wire [15:0] _533;
    wire [15:0] _531;
    wire [15:0] _532;
    wire _534;
    wire _525;
    wire _535;
    wire _537;
    wire _538;
    wire _539;
    wire _540;
    wire _542;
    wire _544;
    wire _7;
    reg _524;
    wire [15:0] _10;
    wire [15:0] _12;
    wire [15:0] _585;
    wire [15:0] _586;
    wire [15:0] _587;
    wire _589;
    wire _557;
    wire _558;
    wire _560;
    wire _561;
    wire _562;
    wire _563;
    wire _565;
    wire _13;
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
    wire _14;
    reg g_resid_chk;
    wire _590;
    wire _592;
    wire _594;
    wire _15;
    reg _576;
    wire [7:0] _603;
    wire _609;
    wire [2:0] _441;
    wire _433;
    wire g_tx_bit;
    wire _434;
    wire _435;
    wire _436;
    wire [2:0] _442;
    wire _606;
    wire _607;
    wire _604;
    wire _608;
    wire _610;
    reg _613;
    wire [2:0] _447;
    wire _448;
    wire _449;
    wire _614;
    wire _621;
    wire _620;
    wire _622;
    wire _650;
    wire _651;
    wire _21;
    reg _625;
    wire _1016;
    wire _1014;
    wire _1015;
    reg _1017;
    wire _1018;
    wire _1019;
    wire _1011;
    wire [1:0] _1007;
    wire _1008;
    wire _1005;
    wire _1006;
    wire _1009;
    wire _1010;
    wire _1012;
    wire _1020;
    wire _465;
    wire _466;
    wire _459;
    wire _460;
    wire _456;
    wire _23;
    wire _453;
    wire [1:0] _115;
    wire [1:0] _1000;
    wire _996;
    wire _997;
    wire _998;
    wire [1:0] _1001;
    wire _989;
    wire _990;
    wire _991;
    wire _992;
    wire [1:0] _994;
    wire [1:0] _982;
    wire [2:0] _975;
    wire [2:0] _972;
    wire _968;
    wire _966;
    wire _967;
    wire _969;
    wire [2:0] _973;
    wire _964;
    wire [2:0] _976;
    wire _977;
    wire [2:0] _958;
    wire _954;
    wire _952;
    wire _953;
    wire _955;
    wire [2:0] _959;
    wire _950;
    wire [2:0] _961;
    wire _962;
    wire _978;
    wire _979;
    wire _980;
    wire _946;
    wire [5:0] _943;
    wire _944;
    wire _947;
    wire [15:0] _938;
    wire [15:0] _939;
    wire _940;
    wire _937;
    wire _941;
    wire _935;
    wire _936;
    wire _942;
    wire _948;
    wire _981;
    wire [1:0] _983;
    wire [1:0] _985;
    wire [2:0] _25;
    wire [2:0] _847;
    wire [2:0] _848;
    wire [2:0] _843;
    wire _839;
    wire _837;
    wire _838;
    wire _840;
    wire [2:0] _844;
    wire _835;
    wire [2:0] _849;
    wire [2:0] _850;
    wire [2:0] _829;
    wire [2:0] _830;
    wire [2:0] _825;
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
    wire [7:0] _27;
    wire _29;
    wire [7:0] _627;
    wire [7:0] _596;
    wire [6:0] _600;
    wire [7:0] _601;
    wire [6:0] _598;
    wire [7:0] _599;
    wire [7:0] _602;
    wire [7:0] _656;
    wire [7:0] _657;
    wire [7:0] _658;
    wire [7:0] _659;
    wire [7:0] _652;
    wire [7:0] _653;
    wire [7:0] _654;
    wire [7:0] _655;
    wire [7:0] _660;
    wire [7:0] _30;
    reg [7:0] g_byte;
    wire _618;
    wire _615;
    wire _616;
    wire _619;
    wire [7:0] _628;
    wire _629;
    wire [7:0] _637;
    wire _32;
    wire [7:0] _638;
    wire _639;
    wire [2:0] _668;
    wire [5:0] _405;
    wire _406;
    wire _407;
    wire [9:0] _402;
    wire [9:0] _401;
    wire _403;
    wire _404;
    wire _408;
    wire _409;
    wire [2:0] _669;
    wire [2:0] _670;
    wire [2:0] _671;
    wire [2:0] _672;
    wire [2:0] _662;
    wire [2:0] _663;
    wire [2:0] _664;
    wire [2:0] _665;
    wire [2:0] _666;
    wire [2:0] _673;
    wire [2:0] _675;
    wire [2:0] _33;
    reg [2:0] g_bitpos;
    reg _647;
    wire _35;
    wire [31:0] _553;
    wire [31:0] _37;
    wire [30:0] _726;
    wire [31:0] _728;
    wire _719;
    wire _720;
    wire [31:0] _722;
    wire [30:0] _716;
    wire [31:0] _718;
    wire [31:0] _723;
    wire [5:0] _712;
    wire _713;
    wire _714;
    wire [9:0] _707;
    wire _709;
    wire _710;
    wire _706;
    wire _711;
    wire _715;
    wire [31:0] _724;
    wire [31:0] _725;
    wire [5:0] _39;
    wire [5:0] _683;
    wire [5:0] _684;
    wire [5:0] _685;
    wire [5:0] _686;
    wire [5:0] _677;
    wire [5:0] _678;
    wire [5:0] _679;
    wire [5:0] _680;
    wire [5:0] _681;
    wire [5:0] _687;
    wire [5:0] _688;
    wire [5:0] _690;
    wire [5:0] _40;
    reg [5:0] g_left;
    wire _429;
    wire _430;
    wire _549;
    wire _548;
    wire _550;
    wire _551;
    wire [31:0] _729;
    wire [31:0] _730;
    wire [31:0] _731;
    wire [31:0] _42;
    wire _697;
    wire _698;
    wire [31:0] _700;
    wire [30:0] _694;
    wire [31:0] _696;
    wire [31:0] _701;
    wire [30:0] _691;
    wire [31:0] _693;
    wire [31:0] _702;
    wire [31:0] _703;
    wire [31:0] _704;
    wire [31:0] _705;
    wire [31:0] _732;
    wire [31:0] _733;
    wire [31:0] _735;
    wire [31:0] _43;
    reg [31:0] g_crc;
    wire _555;
    wire _556;
    wire [7:0] _751;
    wire [7:0] _752;
    wire [7:0] _44;
    reg [7:0] g_lim;
    wire [15:0] _397;
    wire [15:0] _46;
    wire [14:0] _529;
    wire [15:0] _530;
    wire [15:0] _753;
    wire [15:0] _754;
    wire [15:0] _755;
    wire [15:0] _757;
    wire [15:0] _47;
    reg [15:0] g_sr;
    wire [3:0] _743;
    wire [3:0] _49;
    wire _744;
    wire [3:0] _745;
    wire [7:0] _747;
    wire [5:0] _51;
    wire [7:0] _741;
    wire [7:0] _748;
    wire [15:0] _749;
    wire _750;
    wire _778;
    wire [5:0] _53;
    wire [5:0] _764;
    wire _765;
    wire [9:0] _760;
    wire _762;
    wire _55;
    wire _758;
    wire _57;
    wire _759;
    wire _763;
    wire _766;
    wire _768;
    wire _769;
    wire _770;
    wire _771;
    wire _772;
    wire _774;
    wire _776;
    wire _58;
    reg g_len_cap;
    wire _779;
    wire _781;
    wire _59;
    reg g_len_known;
    wire [15:0] _398;
    wire [15:0] _809;
    wire _386;
    wire _400;
    wire [15:0] _810;
    wire _385;
    wire [15:0] _811;
    wire _784;
    wire _782;
    wire _783;
    wire _785;
    wire _787;
    wire _60;
    reg g_last;
    wire _498;
    wire _494;
    wire _499;
    wire _789;
    wire _790;
    wire _791;
    wire _793;
    wire _61;
    reg g_prev;
    wire _491;
    wire _794;
    wire _795;
    wire _62;
    reg _487;
    wire _483;
    wire _797;
    wire _799;
    wire _801;
    wire _63;
    reg _481;
    wire _477;
    wire _478;
    wire _482;
    wire _484;
    wire _488;
    wire _476;
    wire _492;
    wire _500;
    wire _501;
    wire _502;
    wire [15:0] _812;
    wire [15:0] _803;
    wire [15:0] _804;
    wire [15:0] _805;
    wire [15:0] _806;
    wire [15:0] _807;
    wire [15:0] _813;
    wire [15:0] _815;
    wire [15:0] _64;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _648;
    wire _649;
    wire _821;
    wire _819;
    wire _820;
    wire _822;
    wire [2:0] _826;
    wire _817;
    wire [2:0] _831;
    wire [2:0] _832;
    wire [2:0] _833;
    wire [2:0] _851;
    wire [2:0] _853;
    wire [2:0] _65;
    reg [2:0] g_run;
    wire _383;
    wire [1:0] _67;
    wire _378;
    wire _379;
    wire _384;
    wire _424;
    wire _431;
    wire [1:0] _931;
    wire _925;
    wire [1:0] _927;
    wire [1:0] _929;
    wire _419;
    wire _416;
    wire _415;
    wire _417;
    wire _420;
    wire _421;
    wire _422;
    wire _413;
    wire _412;
    wire _414;
    wire _423;
    wire [1:0] _932;
    wire [1:0] _934;
    wire _372;
    wire _373;
    reg _369;
    wire _370;
    wire _362;
    wire _361;
    wire _360;
    wire _359;
    wire _358;
    wire _357;
    wire _356;
    wire _355;
    wire [2:0] _69;
    reg _363;
    reg _366;
    wire _371;
    wire _71;
    wire _374;
    wire _353;
    wire [13:0] _341;
    wire [15:0] _342;
    wire [14:0] _338;
    wire [15:0] _339;
    wire [15:0] _343;
    wire [14:0] _335;
    wire [15:0] _336;
    wire _333;
    wire [15:0] _344;
    wire [15:0] _346;
    reg [15:0] _349;
    wire _350;
    wire [13:0] _324;
    wire [15:0] _325;
    wire [14:0] _321;
    wire [15:0] _322;
    wire [15:0] _326;
    wire [14:0] _318;
    wire [15:0] _319;
    wire _316;
    wire [15:0] _327;
    reg [15:0] _330;
    wire _331;
    wire _315;
    wire _332;
    wire _307;
    wire [19:0] _275;
    wire [19:0] _273;
    wire [19:0] _272;
    wire [19:0] _274;
    wire [19:0] _276;
    wire [17:0] _277;
    wire [19:0] _278;
    wire [15:0] _279;
    reg [15:0] _282;
    wire _283;
    wire _284;
    wire [3:0] _259;
    wire [19:0] _260;
    wire [14:0] _253;
    wire [15:0] _254;
    wire [19:0] _255;
    wire [17:0] _256;
    wire [19:0] _258;
    wire [19:0] _261;
    wire [19:0] _263;
    wire [17:0] _264;
    wire [19:0] _265;
    wire [15:0] _266;
    reg [15:0] _269;
    wire _270;
    wire _285;
    wire [19:0] _235;
    wire [19:0] _237;
    wire [19:0] _239;
    wire [17:0] _240;
    wire [19:0] _241;
    wire [15:0] _242;
    reg [15:0] _245;
    wire _246;
    wire _247;
    wire [19:0] _223;
    wire [14:0] _216;
    wire [15:0] _217;
    wire [19:0] _218;
    wire [17:0] _219;
    wire [19:0] _221;
    wire [19:0] _224;
    wire [19:0] _226;
    wire [17:0] _227;
    wire [19:0] _228;
    wire [15:0] _229;
    reg [15:0] _232;
    wire _233;
    wire _248;
    wire [19:0] _200;
    wire [19:0] _199;
    wire [19:0] _201;
    wire [19:0] _203;
    wire [17:0] _204;
    wire [19:0] _205;
    wire [15:0] _206;
    reg [15:0] _209;
    wire _210;
    wire _211;
    wire [19:0] _184;
    wire [14:0] _177;
    wire [15:0] _178;
    wire [19:0] _179;
    wire [17:0] _180;
    wire [19:0] _182;
    wire [19:0] _185;
    wire [19:0] _187;
    wire [17:0] _188;
    wire [19:0] _189;
    wire [15:0] _190;
    reg [15:0] _193;
    wire _197;
    wire _212;
    wire _172;
    wire _173;
    wire _249;
    wire _921;
    wire _165;
    wire _164;
    wire _163;
    wire _162;
    wire _161;
    wire _160;
    wire _159;
    wire [7:0] _73;
    wire _158;
    reg _166;
    reg _169;
    wire _170;
    wire _918;
    wire _919;
    wire _920;
    wire [15:0] _298;
    wire [14:0] _296;
    wire [15:0] _297;
    wire [15:0] _299;
    reg [15:0] _302;
    wire _303;
    wire _304;
    wire [15:0] _905;
    wire [15:0] _902;
    wire [15:0] _903;
    wire [15:0] _906;
    wire [15:0] _908;
    wire [15:0] _910;
    wire [16:0] _884;
    wire _885;
    wire [16:0] _877;
    reg [16:0] _880;
    wire [16:0] _872;
    wire [16:0] _871;
    wire [16:0] _873;
    reg [16:0] _876;
    wire [7:0] _75;
    wire [8:0] _889;
    wire [7:0] _891;
    wire [7:0] _892;
    wire [7:0] _893;
    wire [7:0] _895;
    wire [7:0] _76;
    reg [7:0] _862;
    wire [8:0] _888;
    wire [8:0] _890;
    wire _896;
    wire _897;
    wire _898;
    wire _900;
    wire _77;
    reg g_extra;
    wire [16:0] _881;
    wire gnd;
    wire [16:0] _867;
    wire _882;
    wire _310;
    wire _311;
    wire _309;
    wire _312;
    wire _313;
    wire _314;
    wire _865;
    wire _864;
    wire _866;
    wire _883;
    wire _886;
    wire _863;
    wire _887;
    wire [15:0] _912;
    wire _858;
    wire _79;
    wire _81;
    wire _410;
    wire _411;
    wire _855;
    wire _854;
    wire _856;
    wire _857;
    wire _859;
    wire [15:0] _913;
    wire [15:0] _915;
    wire [15:0] _82;
    reg [15:0] g_ph;
    wire [15:0] _84;
    wire [14:0] _289;
    wire [15:0] _290;
    reg [15:0] _293;
    wire _294;
    wire _305;
    wire _916;
    wire _917;
    wire _922;
    wire _924;
    wire _85;
    reg g_hoff;
    wire _157;
    wire _171;
    wire _286;
    wire _121;
    wire _152;
    wire _151;
    wire _153;
    wire _287;
    wire _306;
    wire _308;
    wire _351;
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
    wire _354;
    wire _97;
    wire _375;
    wire _99;
    wire _124;
    wire _376;
    wire [1:0] _986;
    wire [1:0] _988;
    wire _101;
    wire [1:0] _995;
    wire [1:0] _1002;
    wire [1:0] _1004;
    wire [1:0] _102;
    reg [1:0] g_mode;
    wire _119;
    wire _454;
    wire _455;
    wire _457;
    wire _461;
    wire _462;
    wire _467;
    wire _1022;
    wire _104;
    wire _1024;
    wire _106;
    wire _1026;
    wire _108;
    wire _1028;
    wire _109;
    reg _464;
    assign _450 = ~ _449;
    assign _443 = 3'b000;
    assign _444 = _442 == _443;
    assign _445 = ~ _444;
    assign _122 = _119 | _121;
    assign _111 = ~ _104;
    assign _112 = _108 & _111;
    assign _113 = _112 & _99;
    assign _123 = _113 & _122;
    assign _446 = _123 & _445;
    assign _451 = _446 & _450;
    assign _452 = _145 | _119;
    assign _503 = 3'b001;
    assign _504 = _502 ? _503 : _474;
    assign _472 = 3'b100;
    assign _471 = 3'b010;
    assign _473 = _464 ? _472 : _471;
    assign _474 = _467 ? _473 : _470;
    assign _505 = _376 ? _504 : _474;
    assign _507 = _106 ? _443 : _505;
    assign _509 = _108 ? _443 : _507;
    assign _3 = _509;
    always @(posedge _91) begin
        if (_89)
            _470 <= _443;
        else
            _470 <= _3;
    end
    assign _511 = 1'b0;
    assign _515 = 1'b1;
    assign _516 = _502 ? _515 : _514;
    assign _514 = _467 ? _515 : _512;
    assign _517 = _376 ? _516 : _514;
    assign _519 = _106 ? _511 : _517;
    assign _521 = _108 ? _511 : _519;
    assign _5 = _521;
    always @(posedge _91) begin
        if (_89)
            _512 <= _511;
        else
            _512 <= _5;
    end
    assign _533 = 16'b0000000000000000;
    assign _531 = _530 ^ _12;
    assign _532 = _531 & _10;
    assign _534 = _532 == _533;
    assign _525 = ~ _55;
    assign _535 = _525 & _534;
    assign _537 = _535 ? _515 : _524;
    assign _538 = _385 ? _537 : _524;
    assign _539 = _502 ? _524 : _538;
    assign _540 = _376 ? _539 : _524;
    assign _542 = _106 ? _511 : _540;
    assign _544 = _108 ? _511 : _542;
    assign _7 = _544;
    always @(posedge _91) begin
        if (_89)
            _524 <= _511;
        else
            _524 <= _7;
    end
    assign _10 = cfg_sync_mask;
    assign _12 = cfg_sync;
    assign _585 = g_crc[31:16];
    assign _586 = _585 ^ _12;
    assign _587 = _586 & _10;
    assign _589 = _587 == _533;
    assign _557 = _492 == _556;
    assign _558 = ~ _557;
    assign _560 = _551 ? _559 : g_crc_bad;
    assign _561 = _385 ? _560 : g_crc_bad;
    assign _562 = _502 ? g_crc_bad : _561;
    assign _563 = _376 ? _562 : g_crc_bad;
    assign _565 = _106 ? _511 : _563;
    assign _13 = _565;
    always @(posedge _91) begin
        if (_89)
            g_crc_bad <= _511;
        else
            g_crc_bad <= _13;
    end
    assign _559 = g_crc_bad | _558;
    assign _579 = ~ _559;
    assign _577 = 6'b000001;
    assign _578 = g_left == _577;
    assign _580 = _578 ? _579 : _576;
    assign _581 = _551 ? _580 : _576;
    assign _582 = _385 ? _581 : _576;
    assign _583 = _502 ? _576 : _582;
    assign _584 = _376 ? _583 : _576;
    assign _569 = ~ _108;
    assign _567 = ~ _106;
    assign _566 = _449 & _55;
    assign _568 = _566 & _567;
    assign _570 = _568 & _569;
    assign _14 = _570;
    always @(posedge _91) begin
        if (_89)
            g_resid_chk <= _511;
        else
            g_resid_chk <= _14;
    end
    assign _590 = g_resid_chk ? _589 : _584;
    assign _592 = _106 ? _511 : _590;
    assign _594 = _108 ? _511 : _592;
    assign _15 = _594;
    always @(posedge _91) begin
        if (_89)
            _576 <= _511;
        else
            _576 <= _15;
    end
    assign _603 = _449 ? _602 : g_byte;
    assign _609 = ~ _449;
    assign _441 = g_bitpos + _503;
    assign _433 = ~ _384;
    assign g_tx_bit = _423 & _431;
    assign _434 = g_tx_bit & _433;
    assign _435 = _434 & g_data_left;
    assign _436 = _409 | _435;
    assign _442 = _436 ? _441 : g_bitpos;
    assign _606 = _442 == _443;
    assign _607 = ~ _606;
    assign _604 = _104 & _99;
    assign _608 = _604 & _607;
    assign _610 = _608 & _609;
    always @(posedge _91) begin
        if (_89)
            _613 <= _511;
        else
            _613 <= _610;
    end
    assign _447 = 3'b111;
    assign _448 = g_bitpos == _447;
    assign _449 = _409 & _448;
    assign _614 = _449 | _613;
    assign _621 = ~ _29;
    assign _620 = _423 & _619;
    assign _622 = _620 & _621;
    assign _650 = _431 ? _649 : _625;
    assign _651 = _423 ? _650 : _625;
    assign _21 = _651;
    always @(posedge _91) begin
        if (_89)
            _625 <= _511;
        else
            _625 <= _21;
    end
    assign _1016 = ~ _649;
    assign _1014 = ~ _464;
    assign _1015 = _649 ? _464 : _1014;
    always @* begin
        case (_87)
        0:
            _1017 <= _649;
        1:
            _1017 <= _1015;
        2:
            _1017 <= _1016;
        default:
            _1017 <= _649;
        endcase
    end
    assign _1018 = _431 ? _1017 : _515;
    assign _1019 = _423 ? _1018 : _464;
    assign _1011 = ~ _422;
    assign _1007 = 2'b10;
    assign _1008 = _87 == _1007;
    assign _1005 = ~ _99;
    assign _1006 = _119 & _1005;
    assign _1009 = _1006 & _1008;
    assign _1010 = _1009 & _375;
    assign _1012 = _1010 & _1011;
    assign _1020 = _1012 ? _625 : _1019;
    assign _465 = _136 == _464;
    assign _466 = ~ _465;
    assign _459 = _87 == _1007;
    assign _460 = ~ _459;
    assign _456 = ~ _97;
    assign _23 = cfg_readback;
    assign _453 = ~ _99;
    assign _115 = 2'b00;
    assign _1000 = 2'b01;
    assign _996 = ~ _97;
    assign _997 = _99 & _996;
    assign _998 = _997 | _81;
    assign _1001 = _998 ? _1000 : _1007;
    assign _989 = ~ _431;
    assign _990 = _423 & _989;
    assign _991 = _121 | _990;
    assign _992 = _991 | _981;
    assign _994 = _992 ? _1007 : _988;
    assign _982 = 2'b11;
    assign _975 = g_run + _503;
    assign _972 = g_run + _503;
    assign _968 = vdd == g_last;
    assign _966 = g_run == _443;
    assign _967 = ~ _966;
    assign _969 = _967 & _968;
    assign _973 = _969 ? _972 : _503;
    assign _964 = _67 == _1007;
    assign _976 = _964 ? _975 : _973;
    assign _977 = _976 == _25;
    assign _958 = g_run + _503;
    assign _954 = gnd == g_last;
    assign _952 = g_run == _443;
    assign _953 = ~ _952;
    assign _955 = _953 & _954;
    assign _959 = _955 ? _958 : _503;
    assign _950 = _67 == _1007;
    assign _961 = _950 ? _443 : _959;
    assign _962 = _961 == _25;
    assign _978 = _492 ? _977 : _962;
    assign _979 = _379 & _978;
    assign _980 = ~ _979;
    assign _946 = g_left == _577;
    assign _943 = 6'b000000;
    assign _944 = g_left == _943;
    assign _947 = _551 ? _946 : _944;
    assign _938 = 16'b0000000000000001;
    assign _939 = g_cnt + _938;
    assign _940 = _939 == _398;
    assign _937 = g_cnt == _398;
    assign _941 = _400 ? _940 : _937;
    assign _935 = ~ _502;
    assign _936 = _376 & _935;
    assign _942 = _936 & _941;
    assign _948 = _942 & _947;
    assign _981 = _948 & _980;
    assign _983 = _981 ? _982 : _934;
    assign _985 = _502 ? _115 : _983;
    assign _25 = cfg_stuff_len;
    assign _847 = g_run + _503;
    assign _848 = _492 ? _847 : _443;
    assign _843 = g_run + _503;
    assign _839 = _492 == g_last;
    assign _837 = g_run == _443;
    assign _838 = ~ _837;
    assign _840 = _838 & _839;
    assign _844 = _840 ? _843 : _503;
    assign _835 = _67 == _1007;
    assign _849 = _835 ? _848 : _844;
    assign _850 = _502 ? _833 : _849;
    assign _829 = g_run + _503;
    assign _830 = _649 ? _829 : _443;
    assign _825 = g_run + _503;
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
    assign _27 = tx_head;
    assign _29 = tx_empty;
    assign _627 = _29 ? _626 : _27;
    assign _596 = 8'b00000000;
    assign _600 = g_byte[7:1];
    assign _601 = { _492,
                    _600 };
    assign _598 = g_byte[6:0];
    assign _599 = { _598,
                    _492 };
    assign _602 = _32 ? _601 : _599;
    assign _656 = _409 ? _602 : _655;
    assign _657 = _400 ? _656 : _655;
    assign _658 = _385 ? _657 : _655;
    assign _659 = _502 ? _655 : _658;
    assign _652 = g_data_left ? _628 : g_byte;
    assign _653 = _384 ? g_byte : _652;
    assign _654 = _431 ? _653 : g_byte;
    assign _655 = _423 ? _654 : g_byte;
    assign _660 = _376 ? _659 : _655;
    assign _30 = _660;
    always @(posedge _91) begin
        if (_89)
            g_byte <= _596;
        else
            g_byte <= _30;
    end
    assign _618 = g_bitpos == _443;
    assign _615 = ~ _384;
    assign _616 = _615 & g_data_left;
    assign _619 = _616 & _618;
    assign _628 = _619 ? _627 : g_byte;
    assign _629 = _628[0:0];
    assign _637 = { _629,
                    _630,
                    _631,
                    _632,
                    _633,
                    _634,
                    _635,
                    _636 };
    assign _32 = cfg_lsb_first;
    assign _638 = _32 ? _628 : _637;
    assign _639 = _638[0:0];
    assign _668 = g_bitpos + _503;
    assign _405 = g_cnt[5:0];
    assign _406 = _405 < _51;
    assign _407 = ~ _406;
    assign _402 = 10'b0000000000;
    assign _401 = g_cnt[15:6];
    assign _403 = _401 == _402;
    assign _404 = ~ _403;
    assign _408 = _404 | _407;
    assign _409 = _400 & _408;
    assign _669 = _409 ? _668 : _666;
    assign _670 = _400 ? _669 : _666;
    assign _671 = _385 ? _670 : _666;
    assign _672 = _502 ? _666 : _671;
    assign _662 = g_bitpos + _503;
    assign _663 = g_data_left ? _662 : g_bitpos;
    assign _664 = _384 ? g_bitpos : _663;
    assign _665 = _431 ? _664 : g_bitpos;
    assign _666 = _423 ? _665 : g_bitpos;
    assign _673 = _376 ? _672 : _666;
    assign _675 = _106 ? _443 : _673;
    assign _33 = _675;
    always @(posedge _91) begin
        if (_89)
            g_bitpos <= _443;
        else
            g_bitpos <= _33;
    end
    always @* begin
        case (g_bitpos)
        0:
            _647 <= _639;
        1:
            _647 <= _640;
        2:
            _647 <= _641;
        3:
            _647 <= _642;
        4:
            _647 <= _643;
        5:
            _647 <= _644;
        6:
            _647 <= _645;
        default:
            _647 <= _646;
        endcase
    end
    assign _35 = cfg_crc_inv;
    assign _553 = 32'b00000000000000000000000000000000;
    assign _37 = cfg_init;
    assign _726 = g_crc[30:0];
    assign _728 = { _726,
                    _511 };
    assign _719 = g_crc[31:31];
    assign _720 = _492 ^ _719;
    assign _722 = _720 ? _42 : _553;
    assign _716 = g_crc[30:0];
    assign _718 = { _716,
                    _511 };
    assign _723 = _718 ^ _722;
    assign _712 = g_cnt[5:0];
    assign _713 = _712 < _53;
    assign _714 = ~ _713;
    assign _707 = g_cnt[15:6];
    assign _709 = _707 == _402;
    assign _710 = ~ _709;
    assign _706 = ~ _55;
    assign _711 = _706 | _710;
    assign _715 = _711 | _714;
    assign _724 = _715 ? _723 : _705;
    assign _725 = _400 ? _724 : _705;
    assign _39 = cfg_crc_width;
    assign _683 = g_left - _577;
    assign _684 = _551 ? _683 : _681;
    assign _685 = _385 ? _684 : _681;
    assign _686 = _502 ? _681 : _685;
    assign _677 = g_left - _577;
    assign _678 = g_data_left ? g_left : _677;
    assign _679 = _384 ? g_left : _678;
    assign _680 = _431 ? _679 : g_left;
    assign _681 = _423 ? _680 : g_left;
    assign _687 = _376 ? _686 : _681;
    assign _688 = _101 ? _39 : _687;
    assign _690 = _106 ? _943 : _688;
    assign _40 = _690;
    always @(posedge _91) begin
        if (_89)
            g_left <= _943;
        else
            g_left <= _40;
    end
    assign _429 = g_left == _943;
    assign _430 = ~ _429;
    assign _549 = ~ g_data_left;
    assign _548 = _376 & _385;
    assign _550 = _548 & _549;
    assign _551 = _550 & _430;
    assign _729 = _551 ? _728 : _725;
    assign _730 = _385 ? _729 : _705;
    assign _731 = _502 ? _705 : _730;
    assign _42 = cfg_poly;
    assign _697 = g_crc[31:31];
    assign _698 = _649 ^ _697;
    assign _700 = _698 ? _42 : _553;
    assign _694 = g_crc[30:0];
    assign _696 = { _694,
                    _511 };
    assign _701 = _696 ^ _700;
    assign _691 = g_crc[30:0];
    assign _693 = { _691,
                    _511 };
    assign _702 = g_data_left ? _701 : _693;
    assign _703 = _384 ? g_crc : _702;
    assign _704 = _431 ? _703 : g_crc;
    assign _705 = _423 ? _704 : g_crc;
    assign _732 = _376 ? _731 : _705;
    assign _733 = _106 ? _37 : _732;
    assign _735 = _108 ? _553 : _733;
    assign _43 = _735;
    always @(posedge _91) begin
        if (_89)
            g_crc <= _553;
        else
            g_crc <= _43;
    end
    assign _555 = g_crc[31:31];
    assign _556 = _555 ^ _35;
    assign _751 = _750 ? _748 : g_lim;
    assign _752 = g_len_cap ? _751 : g_lim;
    assign _44 = _752;
    always @(posedge _91) begin
        if (_89)
            g_lim <= _596;
        else
            g_lim <= _44;
    end
    assign _397 = { _596,
                    g_lim };
    assign _46 = cfg_frame_bits;
    assign _529 = g_sr[14:0];
    assign _530 = { _529,
                    _492 };
    assign _753 = _385 ? _530 : g_sr;
    assign _754 = _502 ? g_sr : _753;
    assign _755 = _376 ? _754 : g_sr;
    assign _757 = _106 ? _533 : _755;
    assign _47 = _757;
    always @(posedge _91) begin
        if (_89)
            g_sr <= _533;
        else
            g_sr <= _47;
    end
    assign _743 = g_sr[3:0];
    assign _49 = cfg_len_max;
    assign _744 = _49 < _743;
    assign _745 = _744 ? _49 : _743;
    assign _747 = { _511,
                    _745,
                    _443 };
    assign _51 = cfg_skip;
    assign _741 = { _115,
                    _51 };
    assign _748 = _741 + _747;
    assign _749 = { _596,
                    _748 };
    assign _750 = _749 < _46;
    assign _778 = _750 ? _515 : g_len_known;
    assign _53 = cfg_len_pos;
    assign _764 = g_cnt[5:0];
    assign _765 = _764 == _53;
    assign _760 = g_cnt[15:6];
    assign _762 = _760 == _402;
    assign _55 = cfg_crc_resid;
    assign _758 = ~ _55;
    assign _57 = cfg_len_en;
    assign _759 = _57 & _758;
    assign _763 = _759 & _762;
    assign _766 = _763 & _765;
    assign _768 = _766 ? _515 : g_len_cap;
    assign _769 = _400 ? _768 : g_len_cap;
    assign _770 = _385 ? _769 : g_len_cap;
    assign _771 = _502 ? g_len_cap : _770;
    assign _772 = _376 ? _771 : g_len_cap;
    assign _774 = g_len_cap ? _511 : _772;
    assign _776 = _106 ? _511 : _774;
    assign _58 = _776;
    always @(posedge _91) begin
        if (_89)
            g_len_cap <= _511;
        else
            g_len_cap <= _58;
    end
    assign _779 = g_len_cap ? _778 : g_len_known;
    assign _781 = _106 ? _511 : _779;
    assign _59 = _781;
    always @(posedge _91) begin
        if (_89)
            g_len_known <= _511;
        else
            g_len_known <= _59;
    end
    assign _398 = g_len_known ? _397 : _46;
    assign _809 = g_cnt + _938;
    assign _386 = _376 & _385;
    assign _400 = _386 & g_data_left;
    assign _810 = _400 ? _809 : _807;
    assign _385 = ~ _384;
    assign _811 = _385 ? _810 : _807;
    assign _784 = _502 ? _783 : _492;
    assign _782 = _431 ? _649 : g_last;
    assign _783 = _423 ? _782 : g_last;
    assign _785 = _376 ? _784 : _783;
    assign _787 = _106 ? _515 : _785;
    assign _60 = _787;
    always @(posedge _91) begin
        if (_89)
            g_last <= vdd;
        else
            g_last <= _60;
    end
    assign _498 = ~ g_last;
    assign _494 = _67 == _1000;
    assign _499 = _494 ? _498 : gnd;
    assign _789 = _87 == _1000;
    assign _790 = _789 ? _136 : g_prev;
    assign _791 = _376 ? _790 : g_prev;
    assign _793 = _106 ? _515 : _791;
    assign _61 = _793;
    always @(posedge _91) begin
        if (_89)
            g_prev <= vdd;
        else
            g_prev <= _61;
    end
    assign _491 = _136 == g_prev;
    assign _794 = _287 ? _136 : _487;
    assign _795 = _376 ? _487 : _794;
    assign _62 = _795;
    always @(posedge _91) begin
        if (_89)
            _487 <= _511;
        else
            _487 <= _62;
    end
    assign _483 = ~ _287;
    assign _797 = _287 ? _515 : _481;
    assign _799 = _376 ? _511 : _797;
    assign _801 = _106 ? _511 : _799;
    assign _63 = _801;
    always @(posedge _91) begin
        if (_89)
            _481 <= _511;
        else
            _481 <= _63;
    end
    assign _477 = ~ _97;
    assign _478 = _147 & _477;
    assign _482 = _478 & _481;
    assign _484 = _482 & _483;
    assign _488 = _484 ? _487 : _136;
    assign _476 = _87 == _1000;
    assign _492 = _476 ? _491 : _488;
    assign _500 = _492 == _499;
    assign _501 = ~ _500;
    assign _502 = _384 & _501;
    assign _812 = _502 ? _807 : _811;
    assign _803 = g_cnt + _938;
    assign _804 = g_data_left ? _803 : g_cnt;
    assign _805 = _384 ? g_cnt : _804;
    assign _806 = _431 ? _805 : g_cnt;
    assign _807 = _423 ? _806 : g_cnt;
    assign _813 = _376 ? _812 : _807;
    assign _815 = _106 ? _533 : _813;
    assign _64 = _815;
    always @(posedge _91) begin
        if (_89)
            g_cnt <= _533;
        else
            g_cnt <= _64;
    end
    assign g_data_left = g_cnt < _398;
    assign _648 = g_data_left ? _647 : _556;
    assign _649 = _384 ? _499 : _648;
    assign _821 = _649 == g_last;
    assign _819 = g_run == _443;
    assign _820 = ~ _819;
    assign _822 = _820 & _821;
    assign _826 = _822 ? _825 : _503;
    assign _817 = _67 == _1007;
    assign _831 = _817 ? _830 : _826;
    assign _832 = _431 ? _831 : g_run;
    assign _833 = _423 ? _832 : g_run;
    assign _851 = _376 ? _850 : _833;
    assign _853 = _106 ? _443 : _851;
    assign _65 = _853;
    always @(posedge _91) begin
        if (_89)
            g_run <= _443;
        else
            g_run <= _65;
    end
    assign _383 = g_run == _25;
    assign _67 = cfg_stuff;
    assign _378 = _67 == _115;
    assign _379 = ~ _378;
    assign _384 = _379 & _383;
    assign _424 = _384 | g_data_left;
    assign _431 = _424 | _430;
    assign _931 = _431 ? _929 : _982;
    assign _925 = _145 & _143;
    assign _927 = _925 ? _1007 : g_mode;
    assign _929 = _411 ? _1007 : _927;
    assign _419 = g_ph == _533;
    assign _416 = ~ _314;
    assign _415 = ~ _308;
    assign _417 = _415 & _416;
    assign _420 = _417 & _419;
    assign _421 = _150 ? vdd : _420;
    assign _422 = _97 ? _374 : _421;
    assign _413 = ~ _99;
    assign _412 = _119 | _411;
    assign _414 = _412 & _413;
    assign _423 = _414 & _422;
    assign _932 = _423 ? _931 : _929;
    assign _934 = _467 ? _115 : _932;
    assign _372 = ~ _366;
    assign _373 = _369 & _372;
    always @(posedge _91) begin
        if (_89)
            _369 <= _511;
        else
            _369 <= _366;
    end
    assign _370 = ~ _369;
    assign _362 = _93[7:7];
    assign _361 = _93[6:6];
    assign _360 = _93[5:5];
    assign _359 = _93[4:4];
    assign _358 = _93[3:3];
    assign _357 = _93[2:2];
    assign _356 = _93[1:1];
    assign _355 = _93[0:0];
    assign _69 = cfg_clk_pin;
    always @* begin
        case (_69)
        0:
            _363 <= _355;
        1:
            _363 <= _356;
        2:
            _363 <= _357;
        3:
            _363 <= _358;
        4:
            _363 <= _359;
        5:
            _363 <= _360;
        6:
            _363 <= _361;
        default:
            _363 <= _362;
        endcase
    end
    always @(posedge _91) begin
        if (_89)
            _366 <= _511;
        else
            _366 <= _363;
    end
    assign _371 = _366 & _370;
    assign _71 = cfg_clk_edge;
    assign _374 = _71 ? _373 : _371;
    assign _353 = _330 == _533;
    assign _341 = _84[15:2];
    assign _342 = { _115,
                    _341 };
    assign _338 = _84[15:1];
    assign _339 = { _511,
                    _338 };
    assign _343 = _339 + _342;
    assign _335 = _84[15:1];
    assign _336 = { _511,
                    _335 };
    assign _333 = _99 & _147;
    assign _344 = _333 ? _343 : _336;
    assign _346 = _344 + _938;
    always @(posedge _91) begin
        if (_89)
            _349 <= _533;
        else
            _349 <= _346;
    end
    assign _350 = g_ph == _349;
    assign _324 = _84[15:2];
    assign _325 = { _115,
                    _324 };
    assign _321 = _84[15:1];
    assign _322 = { _511,
                    _321 };
    assign _326 = _322 + _325;
    assign _318 = _84[15:1];
    assign _319 = { _511,
                    _318 };
    assign _316 = _99 & _147;
    assign _327 = _316 ? _326 : _319;
    always @(posedge _91) begin
        if (_89)
            _330 <= _533;
        else
            _330 <= _327;
    end
    assign _331 = g_ph == _330;
    assign _315 = ~ _314;
    assign _332 = _315 & _331;
    assign _307 = ~ g_hoff;
    assign _275 = 20'b00000000000000000001;
    assign _273 = 20'b11111111111111111101;
    assign _272 = _258 + _260;
    assign _274 = _272 - _273;
    assign _276 = _274 - _275;
    assign _277 = _276[19:2];
    assign _278 = { _115,
                    _277 };
    assign _279 = _278[15:0];
    always @(posedge _91) begin
        if (_89)
            _282 <= _533;
        else
            _282 <= _279;
    end
    assign _283 = _282 < g_ph;
    assign _284 = ~ _283;
    assign _259 = 4'b0000;
    assign _260 = { _259,
                    _84 };
    assign _253 = _84[15:1];
    assign _254 = { _511,
                    _253 };
    assign _255 = { _259,
                    _254 };
    assign _256 = _255[17:0];
    assign _258 = { _256,
                    _115 };
    assign _261 = _258 - _260;
    assign _263 = _261 - _273;
    assign _264 = _263[19:2];
    assign _265 = { _115,
                    _264 };
    assign _266 = _265[15:0];
    always @(posedge _91) begin
        if (_89)
            _269 <= _533;
        else
            _269 <= _266;
    end
    assign _270 = _269 < g_ph;
    assign _285 = _270 & _284;
    assign _235 = _221 + _223;
    assign _237 = _235 - _275;
    assign _239 = _237 - _275;
    assign _240 = _239[19:2];
    assign _241 = { _115,
                    _240 };
    assign _242 = _241[15:0];
    always @(posedge _91) begin
        if (_89)
            _245 <= _533;
        else
            _245 <= _242;
    end
    assign _246 = _245 < g_ph;
    assign _247 = ~ _246;
    assign _223 = { _259,
                    _84 };
    assign _216 = _84[15:1];
    assign _217 = { _511,
                    _216 };
    assign _218 = { _259,
                    _217 };
    assign _219 = _218[17:0];
    assign _221 = { _219,
                    _115 };
    assign _224 = _221 - _223;
    assign _226 = _224 - _275;
    assign _227 = _226[19:2];
    assign _228 = { _115,
                    _227 };
    assign _229 = _228[15:0];
    always @(posedge _91) begin
        if (_89)
            _232 <= _533;
        else
            _232 <= _229;
    end
    assign _233 = _232 < g_ph;
    assign _248 = _233 & _247;
    assign _200 = 20'b11111111111111111111;
    assign _199 = _182 + _184;
    assign _201 = _199 - _200;
    assign _203 = _201 - _275;
    assign _204 = _203[19:2];
    assign _205 = { _115,
                    _204 };
    assign _206 = _205[15:0];
    always @(posedge _91) begin
        if (_89)
            _209 <= _533;
        else
            _209 <= _206;
    end
    assign _210 = _209 < g_ph;
    assign _211 = ~ _210;
    assign _184 = { _259,
                    _84 };
    assign _177 = _84[15:1];
    assign _178 = { _511,
                    _177 };
    assign _179 = { _259,
                    _178 };
    assign _180 = _179[17:0];
    assign _182 = { _180,
                    _115 };
    assign _185 = _182 - _184;
    assign _187 = _185 - _200;
    assign _188 = _187[19:2];
    assign _189 = { _115,
                    _188 };
    assign _190 = _189[15:0];
    always @(posedge _91) begin
        if (_89)
            _193 <= _533;
        else
            _193 <= _190;
    end
    assign _197 = _193 < g_ph;
    assign _212 = _197 & _211;
    assign _172 = ~ _170;
    assign _173 = g_hoff & _172;
    assign _249 = _173 ? _248 : _212;
    assign _921 = ~ g_hoff;
    assign _165 = _73[7:7];
    assign _164 = _73[6:6];
    assign _163 = _73[5:5];
    assign _162 = _73[4:4];
    assign _161 = _73[3:3];
    assign _160 = _73[2:2];
    assign _159 = _73[1:1];
    assign _73 = hsync;
    assign _158 = _73[0:0];
    always @* begin
        case (_95)
        0:
            _166 <= _158;
        1:
            _166 <= _159;
        2:
            _166 <= _160;
        3:
            _166 <= _161;
        4:
            _166 <= _162;
        5:
            _166 <= _163;
        6:
            _166 <= _164;
        default:
            _166 <= _165;
        endcase
    end
    always @(posedge _91) begin
        if (_89)
            _169 <= _511;
        else
            _169 <= _166;
    end
    assign _170 = _169 == _136;
    assign _918 = _145 & _143;
    assign _919 = _918 & _147;
    assign _920 = _919 ? _170 : g_hoff;
    assign _298 = 16'b0000000000000010;
    assign _296 = _84[15:1];
    assign _297 = { _511,
                    _296 };
    assign _299 = _297 + _298;
    always @(posedge _91) begin
        if (_89)
            _302 <= _533;
        else
            _302 <= _299;
    end
    assign _303 = g_ph < _302;
    assign _304 = ~ _303;
    assign _905 = g_ph - _938;
    assign _902 = g_ph + _938;
    assign _903 = _314 ? _902 : g_ph;
    assign _906 = _308 ? _905 : _903;
    assign _908 = _150 ? _533 : _906;
    assign _910 = _908 + _938;
    assign _884 = 17'b00000000000000000;
    assign _885 = _881 == _884;
    assign _877 = { gnd,
                    _84 };
    always @(posedge _91) begin
        if (_89)
            _880 <= _884;
        else
            _880 <= _877;
    end
    assign _872 = 17'b00000000000000001;
    assign _871 = { gnd,
                    _84 };
    assign _873 = _871 - _872;
    always @(posedge _91) begin
        if (_89)
            _876 <= _884;
        else
            _876 <= _873;
    end
    assign _75 = cfg_div_frac;
    assign _889 = { gnd,
                    _75 };
    assign _891 = _890[7:0];
    assign _892 = _887 ? _891 : _862;
    assign _893 = _859 ? _892 : _862;
    assign _895 = _106 ? _596 : _893;
    assign _76 = _895;
    always @(posedge _91) begin
        if (_89)
            _862 <= _596;
        else
            _862 <= _76;
    end
    assign _888 = { gnd,
                    _862 };
    assign _890 = _888 + _889;
    assign _896 = _890[8:8];
    assign _897 = _887 ? _896 : g_extra;
    assign _898 = _859 ? _897 : g_extra;
    assign _900 = _106 ? _511 : _898;
    assign _77 = _900;
    always @(posedge _91) begin
        if (_89)
            g_extra <= _511;
        else
            g_extra <= _77;
    end
    assign _881 = g_extra ? _880 : _876;
    assign gnd = 1'b0;
    assign _867 = { gnd,
                    g_ph };
    assign _882 = _867 == _881;
    assign _310 = _293 < g_ph;
    assign _311 = ~ _310;
    assign _309 = g_ph < _293;
    assign _312 = _171 ? _311 : _309;
    assign _313 = _287 & _312;
    assign _314 = _313 & g_hoff;
    assign _865 = ~ _314;
    assign _864 = ~ _308;
    assign _866 = _864 & _865;
    assign _883 = _866 & _882;
    assign _886 = _150 ? _885 : _883;
    assign _863 = ~ _97;
    assign _887 = _863 & _886;
    assign _912 = _887 ? _533 : _910;
    assign _858 = ~ _97;
    assign _79 = pkt_ready;
    assign _81 = pkt_tx;
    assign _410 = _145 & _81;
    assign _411 = _410 & _79;
    assign _855 = _145 & _143;
    assign _854 = _119 | _121;
    assign _856 = _854 | _855;
    assign _857 = _856 | _411;
    assign _859 = _857 & _858;
    assign _913 = _859 ? _912 : g_ph;
    assign _915 = _106 ? _533 : _913;
    assign _82 = _915;
    always @(posedge _91) begin
        if (_89)
            g_ph <= _533;
        else
            g_ph <= _82;
    end
    assign _84 = cfg_div_int;
    assign _289 = _84[15:1];
    assign _290 = { _511,
                    _289 };
    always @(posedge _91) begin
        if (_89)
            _293 <= _533;
        else
            _293 <= _290;
    end
    assign _294 = _293 < g_ph;
    assign _305 = _171 ? _304 : _294;
    assign _916 = _305 | _312;
    assign _917 = _287 & _916;
    assign _922 = _917 ? _921 : _920;
    assign _924 = _106 ? _511 : _922;
    assign _85 = _924;
    always @(posedge _91) begin
        if (_89)
            g_hoff <= _511;
        else
            g_hoff <= _85;
    end
    assign _157 = ~ g_hoff;
    assign _171 = _157 & _170;
    assign _286 = _171 ? _285 : _249;
    assign _121 = g_mode == _982;
    assign _152 = _119 | _121;
    assign _151 = _143 & _147;
    assign _153 = _151 & _152;
    assign _287 = _153 & _286;
    assign _306 = _287 & _305;
    assign _308 = _306 & _307;
    assign _351 = _308 ? _350 : _332;
    assign _87 = cfg_code;
    assign _147 = _87 == _1007;
    assign _148 = ~ _147;
    assign _145 = g_mode == _1000;
    assign _149 = _145 | _148;
    assign _142 = ~ _97;
    always @(posedge _91) begin
        if (_89)
            _139 <= _511;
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
            _136 <= _511;
        else
            _136 <= _133;
    end
    assign _140 = _136 ^ _139;
    assign _141 = _99 & _140;
    assign _143 = _141 & _142;
    assign _150 = _143 & _149;
    assign _354 = _150 ? _353 : _351;
    assign _97 = cfg_clk_pin_en;
    assign _375 = _97 ? _374 : _354;
    assign _99 = cfg_dir;
    assign _124 = _119 & _99;
    assign _376 = _124 & _375;
    assign _986 = _376 ? _985 : _934;
    assign _988 = _104 ? _115 : _986;
    assign _101 = crc_cmd;
    assign _995 = _101 ? _994 : _988;
    assign _1002 = _106 ? _1001 : _995;
    assign _1004 = _108 ? _115 : _1002;
    assign _102 = _1004;
    always @(posedge _91) begin
        if (_89)
            g_mode <= _115;
        else
            g_mode <= _102;
    end
    assign _119 = g_mode == _1007;
    assign _454 = _119 & _453;
    assign _455 = _454 & _23;
    assign _457 = _455 & _456;
    assign _461 = _457 & _460;
    assign _462 = _461 & _375;
    assign _467 = _462 & _466;
    assign _1022 = _467 ? _515 : _1020;
    assign _104 = end_;
    assign _1024 = _104 ? _515 : _1022;
    assign _106 = go;
    assign _1026 = _106 ? _515 : _1024;
    assign _108 = reset;
    assign _1028 = _108 ? _515 : _1026;
    assign _109 = _1028;
    always @(posedge _91) begin
        if (_89)
            _464 <= vdd;
        else
            _464 <= _109;
    end
    assign out = _464;
    assign pop = _622;
    assign push = _614;
    assign push_data = _603;
    assign done_ = _121;
    assign crc_ok = _576;
    assign sync_hit = _524;
    assign error = _512;
    assign err_kind = _470;
    assign active = _452;
    assign lost = _451;

endmodule
