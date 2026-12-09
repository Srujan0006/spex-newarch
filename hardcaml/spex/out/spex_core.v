module spex_core (
    host_cov_wdata,
    host_cov_addr,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_cov_we,
    host_err_clear,
    host_cover_en,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    ram_cov_rdata,
    host_vlog_pop,
    host_open_drain,
    host_crc_expect,
    host_crc_expect_we,
    host_start_loc,
    host_recover_loc,
    host_role,
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
    host_tx_push,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_en,
    host_rx_group,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_readback,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt_addr,
    host_pkt_we,
    host_pkt1_start,
    host_pkt1_len,
    host_pkt_req,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_spec_locs_we,
    host_rec_we,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_dir,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_pkt0_en,
    pins_hn,
    host_lane0_div_int,
    host_lane0_data_pin,
    host_lane0_code,
    host_lane0_clk_pin_en,
    host_lane0_readback,
    host_lane0_dir,
    host_rx_to_tx,
    ram_rec_rdata,
    clear,
    clock,
    pins_in,
    host_stop,
    host_verify,
    host_start,
    host_pin_src,
    pins_out,
    pins_oe,
    st_running,
    st_in_entry,
    st_cur_loc,
    st_accepting,
    st_taken,
    st_taken_edge,
    st_viol,
    st_viol_kind,
    st_timestamp,
    st_tx_full,
    st_tx_empty,
    st_rx_data,
    st_rx_empty,
    st_vlog_data,
    st_vlog_empty,
    st_cov_rdata,
    st_irq,
    st_halted_viol,
    st_rx_overflow,
    st_vlog_overflow,
    st_cov_overrun,
    st_host_err,
    st_host_err_cause,
    st_lane_active,
    st_image_valid,
    st_verify_busy,
    st_tx_collision,
    st_drops,
    st_lane_status,
    st_pkt_busy,
    st_pkt_rdata,
    st_pkt_cnt,
    st_cnt,
    st_crc,
    st_spec_locs,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_cov_we;
    input host_err_clear;
    input host_cover_en;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input [31:0] ram_cov_rdata;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [1:0] host_role;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input host_tx_push;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input host_lane0_len_en;
    input [4:0] host_rx_group;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_readback;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input host_pkt_req;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_spec_locs_we;
    input host_rec_we;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_dir;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input host_pkt0_en;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [2:0] host_lane0_data_pin;
    input [1:0] host_lane0_code;
    input host_lane0_clk_pin_en;
    input host_lane0_readback;
    input host_lane0_dir;
    input host_rx_to_tx;
    input [127:0] ram_rec_rdata;
    input clear;
    input clock;
    input [7:0] pins_in;
    input host_stop;
    input host_verify;
    input host_start;
    input [23:0] host_pin_src;
    output [7:0] pins_out;
    output [7:0] pins_oe;
    output st_running;
    output st_in_entry;
    output [5:0] st_cur_loc;
    output st_accepting;
    output st_taken;
    output [1:0] st_taken_edge;
    output st_viol;
    output [1:0] st_viol_kind;
    output [31:0] st_timestamp;
    output st_tx_full;
    output st_tx_empty;
    output [7:0] st_rx_data;
    output st_rx_empty;
    output [47:0] st_vlog_data;
    output st_vlog_empty;
    output [31:0] st_cov_rdata;
    output st_irq;
    output st_halted_viol;
    output st_rx_overflow;
    output st_vlog_overflow;
    output st_cov_overrun;
    output st_host_err;
    output [2:0] st_host_err_cause;
    output [1:0] st_lane_active;
    output st_image_valid;
    output st_verify_busy;
    output st_tx_collision;
    output [39:0] st_drops;
    output [15:0] st_lane_status;
    output st_pkt_busy;
    output [7:0] st_pkt_rdata;
    output [23:0] st_pkt_cnt;
    output [7:0] st_cnt;
    output [15:0] st_crc;
    output [6:0] st_spec_locs;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1508;
    wire _1505;
    wire _1506;
    wire [11:0] _1507;
    wire _1509;
    wire [11:0] _1510;
    wire [11:0] _1511;
    wire [11:0] _1497;
    wire [11:0] _1349;
    wire [11:0] _1346;
    wire [12:0] _1343;
    wire [9:0] _1340;
    wire [12:0] _1341;
    wire [12:0] _1342;
    wire [2:0] _1336;
    reg [2:0] _1316;
    wire [2:0] _1;
    reg [2:0] _1337;
    wire [12:0] _1338;
    wire [12:0] _1323;
    wire [12:0] _1322;
    wire [15:0] _1317;
    wire _1321;
    wire [12:0] _1324;
    wire [12:0] _2;
    reg [12:0] _1333;
    wire _1339;
    wire [12:0] _1344;
    wire [12:0] _1330;
    wire _1345;
    wire [11:0] _1348;
    wire _1328;
    wire [15:0] _1325;
    wire _1326;
    wire _3;
    reg _1329;
    wire [11:0] _1350;
    wire [11:0] _4;
    reg [11:0] _1498;
    wire [11:0] _1353;
    reg [1:0] _1319;
    reg [15:0] _1320;
    wire [15:0] _1351;
    wire _1352;
    wire [11:0] _1355;
    wire [11:0] _5;
    reg [11:0] _1495;
    wire _1499;
    wire _1500;
    wire [11:0] _1501;
    wire [11:0] _1492;
    wire _1502;
    wire [11:0] _1503;
    wire [7:0] _1490;
    wire _1491;
    wire [11:0] _1504;
    wire [7:0] _1488;
    wire [7:0] _1487;
    wire [1:0] _1482;
    wire [1:0] _1481;
    wire _1470;
    wire _1462;
    wire _1471;
    wire _6;
    reg _1480;
    wire [1:0] _1483;
    wire [6:0] _1477;
    wire [8:0] _1484;
    wire [7:0] _1475;
    wire [8:0] _1476;
    wire [8:0] _1485;
    wire _1486;
    wire [7:0] _1489;
    wire [31:0] _1512;
    wire [31:0] _8;
    wire [31:0] _1513;
    wire _1526;
    wire _1524;
    wire _1519;
    wire _1517;
    wire _1516;
    wire _1518;
    wire _1520;
    wire f_host_cov_we;
    wire _1528;
    wire _1527;
    wire _1529;
    wire [7:0] _12;
    reg [7:0] _1533;
    wire [7:0] _14;
    wire [7:0] _1530;
    wire [7:0] _1534;
    wire [127:0] _17;
    wire [7:0] _2261;
    wire [3:0] _2259;
    wire [3:0] _2258;
    wire _2260;
    wire [7:0] _2262;
    wire [7:0] _2256;
    wire [3:0] _2254;
    wire [3:0] _2253;
    wire _2255;
    wire [7:0] _2257;
    wire [7:0] _2251;
    wire [3:0] _2249;
    wire [3:0] _2248;
    wire _2250;
    wire [7:0] _2252;
    wire [7:0] _2246;
    wire [3:0] _2244;
    wire [3:0] _2243;
    wire _2245;
    wire [7:0] _2247;
    wire [7:0] _2241;
    wire [3:0] _2239;
    wire [3:0] _2238;
    wire _2240;
    wire [7:0] _2242;
    wire [7:0] _2236;
    wire [3:0] _2234;
    wire [3:0] _2233;
    wire _2235;
    wire [7:0] _2237;
    wire [7:0] _2231;
    wire [3:0] _2229;
    wire [3:0] _2228;
    wire _2230;
    wire [7:0] _2232;
    wire [7:0] _2226;
    wire [3:0] _2224;
    wire [3:0] _2223;
    wire _2225;
    wire [7:0] _2227;
    wire [7:0] _2221;
    wire [3:0] _2219;
    wire [3:0] _2218;
    wire _2220;
    wire [7:0] _2222;
    wire [7:0] _2216;
    wire [3:0] _2214;
    wire [3:0] _2213;
    wire _2215;
    wire [7:0] _2217;
    wire [7:0] _2211;
    wire [3:0] _2209;
    wire [3:0] _2208;
    wire _2210;
    wire [7:0] _2212;
    wire [7:0] _2206;
    wire [3:0] _2204;
    wire [3:0] _2203;
    wire _2205;
    wire [7:0] _2207;
    wire [7:0] _2201;
    wire [3:0] _2199;
    wire [3:0] _2198;
    wire _2200;
    wire [7:0] _2202;
    wire [7:0] _2196;
    wire [3:0] _2194;
    wire [3:0] _2193;
    wire _2195;
    wire [7:0] _2197;
    wire [7:0] _2191;
    wire [3:0] _2189;
    wire [3:0] _2188;
    wire _2190;
    wire [7:0] _2192;
    wire [7:0] _19;
    wire [7:0] _1552;
    wire [7:0] _20;
    reg [7:0] _1551;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1871;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2171;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2186;
    wire [7:0] _2185;
    wire [3:0] _2183;
    wire [3:0] _2182;
    wire _2184;
    wire [7:0] _2187;
    wire [127:0] _2263;
    wire [127:0] _2264;
    wire _2265;
    wire _2319;
    wire _2330;
    wire _2266;
    wire _2331;
    wire [1:0] _2346;
    wire [7:0] _2347;
    wire [7:0] _2344;
    wire [7:0] _29;
    wire [7:0] _2339;
    wire [7:0] _2340;
    wire [7:0] _2345;
    wire [7:0] _2348;
    wire [23:0] _2352;
    wire [7:0] _2379;
    wire [7:0] _35;
    reg [7:0] _2358;
    wire [2:0] _2434;
    wire [2:0] _2435;
    wire [2:0] _2404;
    wire [2:0] _2403;
    wire [2:0] _2405;
    wire [2:0] _2406;
    wire [2:0] _2436;
    wire [2:0] _2438;
    wire [2:0] _2440;
    wire [2:0] _38;
    reg [2:0] _2402;
    wire [7:0] _2503;
    wire [2:0] _2496;
    wire [2:0] _2466;
    wire [2:0] _2467;
    wire [2:0] _2497;
    wire [2:0] _2499;
    wire [2:0] _2501;
    wire [2:0] _39;
    reg [2:0] _2463;
    wire [7:0] _2502;
    wire [15:0] _2504;
    wire [7:0] _2532;
    wire [7:0] _2533;
    wire _2529;
    wire _2530;
    wire _2521;
    wire _2518;
    wire _2519;
    wire _2515;
    wire _2512;
    wire _2513;
    wire _2514;
    wire _2516;
    wire _2520;
    wire _2522;
    wire _2511;
    wire _2523;
    wire _2524;
    wire _2531;
    wire [7:0] _2534;
    wire [7:0] _2536;
    wire [7:0] _41;
    reg [7:0] _2527;
    wire [7:0] _2572;
    wire _2568;
    wire _2569;
    wire _2560;
    wire _2557;
    wire _2558;
    wire _2554;
    wire _2551;
    wire _2552;
    wire _2553;
    wire _2555;
    wire _2559;
    wire _2561;
    wire _2510;
    wire _2549;
    wire _2550;
    wire _2562;
    wire _2563;
    wire _2570;
    wire [7:0] _2573;
    wire [7:0] _2575;
    wire [7:0] _42;
    reg [7:0] _2566;
    wire [7:0] _2632;
    wire _2628;
    wire _2629;
    wire _2622;
    wire _2623;
    wire _2630;
    wire [7:0] _2633;
    wire [7:0] _2635;
    wire [7:0] _43;
    reg [7:0] _2626;
    wire [7:0] _2647;
    wire _2643;
    wire _2644;
    wire _2645;
    wire [7:0] _2648;
    wire [7:0] _2650;
    wire [7:0] _44;
    reg [7:0] _2641;
    wire [7:0] _2663;
    wire _2659;
    wire _2660;
    wire _2661;
    wire [7:0] _2664;
    wire _46;
    wire [7:0] _2666;
    wire [7:0] _47;
    reg [7:0] _2657;
    wire [39:0] _2667;
    wire _2718;
    wire _2680;
    wire _2714;
    wire _2719;
    wire _2721;
    wire _49;
    reg _2717;
    wire [1:0] _2725;
    wire [2:0] _2786;
    wire [2:0] _2788;
    wire [2:0] _54;
    reg [2:0] _2785;
    wire _2781;
    wire [2:0] _2771;
    wire [2:0] _2767;
    wire [2:0] _2768;
    wire [2:0] _2772;
    wire [2:0] _2763;
    wire [2:0] _2762;
    wire [2:0] _2764;
    wire [2:0] _2761;
    wire [2:0] _2765;
    wire [2:0] _2773;
    wire _2756;
    wire _2752;
    wire _2753;
    wire _2754;
    wire _2755;
    wire _2757;
    wire _2758;
    wire _2747;
    wire _2748;
    wire _2749;
    wire _2739;
    wire _2740;
    wire [1:0] _57;
    wire _2737;
    wire _2738;
    wire _2741;
    wire _2750;
    wire _58;
    reg _1474;
    wire _2733;
    wire _2732;
    wire _2734;
    wire _2730;
    wire _60;
    wire _62;
    wire _2729;
    wire _2731;
    wire _2735;
    wire _2727;
    wire _2726;
    wire _2728;
    wire _2736;
    wire _2751;
    wire _2759;
    wire [2:0] _2774;
    wire _2776;
    wire _2777;
    wire _2782;
    wire _2790;
    wire _64;
    wire _2792;
    wire _65;
    reg _2780;
    wire [7:0] _67;
    reg [7:0] _1469;
    wire [7:0] _1466;
    wire _2652;
    wire _2653;
    wire _2793;
    wire _2794;
    wire _68;
    reg _1461;
    wire _70;
    wire _1458;
    wire _2651;
    wire _2654;
    wire _2801;
    wire _2803;
    wire _71;
    reg _2799;
    wire _2638;
    wire _2808;
    wire _2810;
    wire _73;
    reg _2806;
    wire _2811;
    wire f_pkt_drop1;
    wire _75;
    wire _2813;
    wire f_pkt_drop0;
    wire _76;
    wire _2820;
    wire _2818;
    wire _2620;
    wire _2613;
    wire _2621;
    wire _2547;
    wire _2543;
    wire _2548;
    wire _2815;
    wire _77;
    wire _2816;
    wire _2817;
    wire _2819;
    wire _2821;
    wire _2826;
    wire _2828;
    wire _78;
    reg _2824;
    wire _2832;
    wire _2833;
    wire _2838;
    wire _82;
    wire _2840;
    wire _2842;
    wire _83;
    reg _2836;
    wire _2871;
    wire _2873;
    wire _2869;
    wire _2875;
    wire _2876;
    wire _2877;
    wire _2844;
    wire _2878;
    wire _2880;
    wire _84;
    reg _2831;
    wire _2895;
    wire [4:0] _86;
    wire [5:0] _2888;
    wire _2889;
    wire _2890;
    wire _88;
    wire _2891;
    wire [4:0] _2883;
    wire [4:0] _2881;
    wire [4:0] _90;
    wire _2882;
    wire [4:0] _2884;
    wire [5:0] _2885;
    wire _2886;
    wire _2887;
    wire _2892;
    wire _2896;
    wire _2897;
    wire _2898;
    wire [31:0] _93;
    wire [31:0] _2901;
    wire _2899;
    wire _2900;
    wire [31:0] _2902;
    wire _3449;
    wire _3450;
    wire [47:0] _3447;
    reg [47:0] _3451;
    wire _3443;
    wire _3444;
    reg [47:0] _3445;
    wire _3437;
    wire _3438;
    reg [47:0] _3439;
    wire _3431;
    wire _3432;
    reg [47:0] _3433;
    wire _3425;
    wire _3426;
    reg [47:0] _3427;
    wire _3419;
    wire _3420;
    reg [47:0] _3421;
    wire _3413;
    wire _3414;
    reg [47:0] _3415;
    wire [2:0] _2909;
    wire [2:0] _2910;
    wire [2:0] _96;
    reg [2:0] _2907;
    wire _3407;
    wire _3408;
    wire [2:0] _3377;
    wire [28:0] _2918;
    wire [28:0] _2917;
    wire [28:0] _2920;
    wire [28:0] _2921;
    wire [2:0] _2914;
    wire _2916;
    wire [28:0] _2922;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3375;
    wire [2:0] _2940;
    wire _2936;
    wire _2937;
    wire _2934;
    wire _2938;
    wire [2:0] _2941;
    wire _2931;
    wire _2932;
    wire _2929;
    wire _2928;
    wire _2930;
    wire _2933;
    wire [2:0] _2943;
    wire _2924;
    wire [2:0] _2944;
    wire [2:0] _98;
    reg [2:0] _2927;
    wire _3366;
    wire [2:0] _3368;
    wire [2:0] _2961;
    wire _2957;
    wire _2958;
    wire _2955;
    wire _2959;
    wire [2:0] _2962;
    wire _2952;
    wire _2953;
    wire _2950;
    wire _2949;
    wire _2951;
    wire _2954;
    wire [2:0] _2964;
    wire _2945;
    wire [2:0] _2965;
    wire [2:0] _99;
    reg [2:0] _2948;
    wire _3363;
    wire [2:0] _3365;
    wire [2:0] _3369;
    wire [2:0] _2982;
    wire _2978;
    wire _2979;
    wire _2976;
    wire _2980;
    wire [2:0] _2983;
    wire _2973;
    wire _2974;
    wire _2971;
    wire _2970;
    wire _2972;
    wire _2975;
    wire [2:0] _2985;
    wire _2966;
    wire [2:0] _2986;
    wire [2:0] _100;
    reg [2:0] _2969;
    wire _3359;
    wire [2:0] _3361;
    wire [2:0] _3003;
    wire _2999;
    wire _3000;
    wire _2997;
    wire _3001;
    wire [2:0] _3004;
    wire _2994;
    wire _2995;
    wire _2992;
    wire _2991;
    wire _2993;
    wire _2996;
    wire [2:0] _3006;
    wire _2987;
    wire [2:0] _3007;
    wire [2:0] _101;
    reg [2:0] _2990;
    wire _3356;
    wire [2:0] _3358;
    wire [2:0] _3362;
    wire [2:0] _3370;
    wire [2:0] _3024;
    wire _3020;
    wire _3021;
    wire _3018;
    wire _3022;
    wire [2:0] _3025;
    wire _3015;
    wire _3016;
    wire _3013;
    wire _3012;
    wire _3014;
    wire _3017;
    wire [2:0] _3027;
    wire _3008;
    wire [2:0] _3028;
    wire [2:0] _102;
    reg [2:0] _3011;
    wire _3351;
    wire [2:0] _3353;
    wire [2:0] _3045;
    wire _3041;
    wire _3042;
    wire _3039;
    wire _3043;
    wire [2:0] _3046;
    wire _3036;
    wire _3037;
    wire _3034;
    wire _3033;
    wire _3035;
    wire _3038;
    wire [2:0] _3048;
    wire _3029;
    wire [2:0] _3049;
    wire [2:0] _103;
    reg [2:0] _3032;
    wire _3348;
    wire [2:0] _3350;
    wire [2:0] _3354;
    wire [2:0] _3066;
    wire _3062;
    wire _3063;
    wire _3060;
    wire _3064;
    wire [2:0] _3067;
    wire _3057;
    wire _3058;
    wire _3055;
    wire _3054;
    wire _3056;
    wire _3059;
    wire [2:0] _3069;
    wire _3050;
    wire [2:0] _3070;
    wire [2:0] _104;
    reg [2:0] _3053;
    wire _3344;
    wire [2:0] _3346;
    wire [2:0] _3087;
    wire _3083;
    wire _3084;
    wire _3081;
    wire _3085;
    wire [2:0] _3088;
    wire _3078;
    wire _3079;
    wire _3076;
    wire _3075;
    wire _3077;
    wire _3080;
    wire [2:0] _3090;
    wire _3071;
    wire [2:0] _3091;
    wire [2:0] _105;
    reg [2:0] _3074;
    wire _3341;
    wire [2:0] _3343;
    wire [2:0] _3347;
    wire [2:0] _3355;
    wire [2:0] _3371;
    wire _3336;
    wire _3335;
    wire _3337;
    wire _3333;
    wire _3332;
    wire _3334;
    wire _3338;
    wire _3329;
    wire _3328;
    wire _3330;
    wire _3326;
    wire _3325;
    wire _3327;
    wire _3331;
    wire _3339;
    wire [2:0] _3372;
    wire [2:0] _3109;
    wire _3105;
    wire _3106;
    wire _3103;
    wire _3107;
    wire [2:0] _3110;
    wire _3100;
    wire _3101;
    wire _3099;
    wire _3102;
    wire [2:0] _3112;
    wire _3093;
    wire [2:0] _3098;
    wire _3092;
    wire [2:0] _3113;
    wire [2:0] _106;
    reg [2:0] _3096;
    wire _3314;
    wire _3313;
    wire _3315;
    wire [2:0] _3317;
    wire [2:0] _3131;
    wire _3127;
    wire _3128;
    wire _3125;
    wire _3129;
    wire [2:0] _3132;
    wire _3122;
    wire _3123;
    wire _3121;
    wire _3124;
    wire [2:0] _3134;
    wire _3115;
    wire [2:0] _3120;
    wire _3114;
    wire [2:0] _3135;
    wire [2:0] _107;
    reg [2:0] _3118;
    wire _3309;
    wire _3308;
    wire _3310;
    wire [2:0] _3312;
    wire _3318;
    wire [2:0] _3319;
    wire [2:0] _3153;
    wire _3149;
    wire _3150;
    wire _3147;
    wire _3151;
    wire [2:0] _3154;
    wire _3144;
    wire _3145;
    wire _3143;
    wire _3146;
    wire [2:0] _3156;
    wire _3137;
    wire [2:0] _3142;
    wire _3136;
    wire [2:0] _3157;
    wire [2:0] _108;
    reg [2:0] _3140;
    wire _3302;
    wire _3301;
    wire _3303;
    wire [2:0] _3305;
    wire [2:0] _3175;
    wire _3171;
    wire _3172;
    wire _3169;
    wire _3173;
    wire [2:0] _3176;
    wire _3166;
    wire _3167;
    wire _3165;
    wire _3168;
    wire [2:0] _3178;
    wire _3159;
    wire [2:0] _3164;
    wire _3158;
    wire [2:0] _3179;
    wire [2:0] _109;
    reg [2:0] _3162;
    wire _3297;
    wire _3296;
    wire _3298;
    wire [2:0] _3300;
    wire _3306;
    wire [2:0] _3307;
    wire _3320;
    wire [2:0] _3321;
    wire [2:0] _3197;
    wire _3193;
    wire _3194;
    wire _3191;
    wire _3195;
    wire [2:0] _3198;
    wire _3188;
    wire _3189;
    wire _3187;
    wire _3190;
    wire [2:0] _3200;
    wire _3181;
    wire [2:0] _3186;
    wire _3180;
    wire [2:0] _3201;
    wire [2:0] _110;
    reg [2:0] _3184;
    wire _3288;
    wire _3287;
    wire _3289;
    wire [2:0] _3291;
    wire [2:0] _3219;
    wire _3215;
    wire _3216;
    wire _3213;
    wire _3217;
    wire [2:0] _3220;
    wire _3210;
    wire _3211;
    wire _3209;
    wire _3212;
    wire [2:0] _3222;
    wire _3203;
    wire [2:0] _3208;
    wire _3202;
    wire [2:0] _3223;
    wire [2:0] _111;
    reg [2:0] _3206;
    wire _3283;
    wire _3282;
    wire _3284;
    wire [2:0] _3286;
    wire _3292;
    wire [2:0] _3293;
    wire [2:0] _3241;
    wire _3237;
    wire _3238;
    wire _3235;
    wire _3239;
    wire [2:0] _3242;
    wire _3232;
    wire _3233;
    wire _3231;
    wire _3234;
    wire [2:0] _3244;
    wire _3225;
    wire [2:0] _3230;
    wire _3224;
    wire [2:0] _3245;
    wire [2:0] _112;
    reg [2:0] _3228;
    wire _3276;
    wire _3275;
    wire _3277;
    wire [2:0] _3279;
    wire [2:0] _3263;
    wire _3259;
    wire _3260;
    wire _3257;
    wire _3261;
    wire [2:0] _3264;
    wire _3254;
    wire _3255;
    wire _3253;
    wire _3256;
    wire [2:0] _3266;
    wire _3247;
    wire [2:0] _3252;
    wire _3246;
    wire [2:0] _3267;
    wire [2:0] _113;
    reg [2:0] _3250;
    wire _3271;
    wire _3270;
    wire _3272;
    wire [2:0] _3274;
    wire _3280;
    wire [2:0] _3281;
    wire _3294;
    wire [2:0] _3295;
    wire _3322;
    wire [2:0] _3323;
    wire [2:0] _3324;
    wire [2:0] _3373;
    wire [2:0] _3268;
    wire _3374;
    wire [28:0] _3376;
    wire [31:0] _3378;
    wire [47:0] _3382;
    reg [47:0] _3385;
    wire [47:0] _114;
    reg [47:0] _3409;
    wire [2:0] _3402;
    wire [3:0] _3392;
    wire [3:0] _3390;
    wire [3:0] _3393;
    wire _2637;
    wire _2903;
    wire _2904;
    wire _3388;
    wire [3:0] _3394;
    reg [3:0] _3397;
    wire [3:0] _115;
    wire _2894;
    wire _3386;
    wire _117;
    wire _3387;
    wire [2:0] _3403;
    wire [2:0] _118;
    reg [2:0] _3400;
    reg [47:0] _3452;
    wire [4:0] _3664;
    wire _3665;
    wire _3666;
    reg [7:0] _3667;
    wire [4:0] _3658;
    wire _3659;
    wire _3660;
    reg [7:0] _3661;
    wire [4:0] _3652;
    wire _3653;
    wire _3654;
    reg [7:0] _3655;
    wire [4:0] _3646;
    wire _3647;
    wire _3648;
    reg [7:0] _3649;
    wire [4:0] _3640;
    wire _3641;
    wire _3642;
    reg [7:0] _3643;
    wire [4:0] _3634;
    wire _3635;
    wire _3636;
    reg [7:0] _3637;
    wire [4:0] _3628;
    wire _3629;
    wire _3630;
    reg [7:0] _3631;
    wire [4:0] _3622;
    wire _3623;
    wire _3624;
    reg [7:0] _3625;
    wire [4:0] _3616;
    wire _3617;
    wire _3618;
    reg [7:0] _3619;
    wire [4:0] _3610;
    wire _3611;
    wire _3612;
    reg [7:0] _3613;
    wire [4:0] _3604;
    wire _3605;
    wire _3606;
    reg [7:0] _3607;
    wire [4:0] _3598;
    wire _3599;
    wire _3600;
    reg [7:0] _3601;
    wire [4:0] _3592;
    wire _3593;
    wire _3594;
    reg [7:0] _3595;
    wire [4:0] _3586;
    wire _3587;
    wire _3588;
    reg [7:0] _3589;
    wire [4:0] _3580;
    wire _3581;
    wire _3582;
    reg [7:0] _3583;
    wire [4:0] _3574;
    wire _3575;
    wire _3576;
    reg [7:0] _3577;
    wire [4:0] _3568;
    wire _3569;
    wire _3570;
    reg [7:0] _3571;
    wire [4:0] _3562;
    wire _3563;
    wire _3564;
    reg [7:0] _3565;
    wire [4:0] _3556;
    wire _3557;
    wire _3558;
    reg [7:0] _3559;
    wire [4:0] _3550;
    wire _3551;
    wire _3552;
    reg [7:0] _3553;
    wire [4:0] _3544;
    wire _3545;
    wire _3546;
    reg [7:0] _3547;
    wire [4:0] _3538;
    wire _3539;
    wire _3540;
    reg [7:0] _3541;
    wire [4:0] _3532;
    wire _3533;
    wire _3534;
    reg [7:0] _3535;
    wire [4:0] _3526;
    wire _3527;
    wire _3528;
    reg [7:0] _3529;
    wire [4:0] _3520;
    wire _3521;
    wire _3522;
    reg [7:0] _3523;
    wire [4:0] _3514;
    wire _3515;
    wire _3516;
    reg [7:0] _3517;
    wire [4:0] _3508;
    wire _3509;
    wire _3510;
    reg [7:0] _3511;
    wire [4:0] _3502;
    wire _3503;
    wire _3504;
    reg [7:0] _3505;
    wire [4:0] _3496;
    wire _3497;
    wire _3498;
    reg [7:0] _3499;
    wire [4:0] _3490;
    wire _3491;
    wire _3492;
    reg [7:0] _3493;
    wire _3485;
    wire _3486;
    reg [7:0] _3487;
    wire [4:0] _3465;
    wire [4:0] _3466;
    wire [4:0] _3460;
    wire [4:0] _3461;
    wire [4:0] _3467;
    reg [4:0] _3470;
    wire [4:0] _121;
    wire _3479;
    wire _3480;
    reg [7:0] _3481;
    wire [4:0] _3474;
    wire [4:0] _3475;
    wire [4:0] _122;
    reg [4:0] _3464;
    reg [7:0] _3668;
    wire [31:0] _3669;
    wire [31:0] _3670;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3672;
    wire [1:0] _3379;
    wire [1:0] _3381;
    reg [1:0] _3673;
    reg _3676;
    reg [1:0] _3679;
    reg _3682;
    wire _3683;
    wire _3684;
    wire _3685;
    wire [7:0] _3832;
    wire [7:0] _3833;
    wire [7:0] _3707;
    wire [7:0] _3705;
    wire [7:0] _3704;
    wire [7:0] _3703;
    wire [7:0] _3702;
    reg [7:0] _3706;
    wire [7:0] _3708;
    wire [7:0] _3709;
    wire [7:0] _3700;
    wire [7:0] _3701;
    wire [7:0] _3710;
    wire [7:0] _3750;
    wire [7:0] _3751;
    wire [7:0] _3753;
    wire [7:0] _3755;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3834;
    wire [7:0] _139;
    wire [7:0] _6099;
    wire _3829;
    wire _3828;
    wire _3826;
    wire _3827;
    wire _3825;
    wire _3824;
    wire _3823;
    wire [2:0] _3822;
    reg _3830;
    wire _3820;
    wire _3819;
    wire _3817;
    wire _3818;
    wire _3816;
    wire _3815;
    wire _3814;
    wire [2:0] _3813;
    reg _3821;
    wire _3811;
    wire _3810;
    wire _3808;
    wire _3809;
    wire _3807;
    wire _3806;
    wire _3805;
    wire [2:0] _3804;
    reg _3812;
    wire _3802;
    wire _3801;
    wire _3799;
    wire _3800;
    wire _3798;
    wire _3797;
    wire _3796;
    wire [2:0] _3795;
    reg _3803;
    wire _3793;
    wire _3792;
    wire _3790;
    wire _3791;
    wire _3789;
    wire _3788;
    wire _3787;
    wire [2:0] _3786;
    reg _3794;
    wire _3784;
    wire _3783;
    wire _3781;
    wire _3782;
    wire _3780;
    wire _3779;
    wire _3778;
    wire [2:0] _3777;
    reg _3785;
    wire _3775;
    wire _3774;
    wire _3772;
    wire _3773;
    wire _3771;
    wire _3770;
    wire _3769;
    wire [2:0] _3768;
    reg _3776;
    wire _3766;
    wire _3765;
    wire _3763;
    wire _3764;
    wire _3762;
    wire _3761;
    wire [3:0] _6090;
    wire [7:0] _6092;
    wire [5:0] _6086;
    wire [7:0] _6088;
    wire [6:0] _6082;
    wire [7:0] _6084;
    wire _6081;
    wire [7:0] _6085;
    wire _6080;
    wire [7:0] _6089;
    wire _6079;
    wire [7:0] _6093;
    wire [7:0] _6094;
    wire [3:0] _3745;
    wire [7:0] _3747;
    wire [5:0] _3741;
    wire [7:0] _3743;
    wire [6:0] _3737;
    wire [7:0] _3739;
    wire [7:0] _3734;
    wire [7:0] _3733;
    reg [7:0] _3736;
    wire _3726;
    wire [7:0] _3740;
    wire _3725;
    wire [7:0] _3744;
    wire _3724;
    wire [7:0] _3748;
    wire _3711;
    wire f_a_tx_en;
    wire [7:0] _3749;
    wire [7:0] _6077;
    wire [7:0] _6073;
    wire [7:0] _6071;
    wire [7:0] _6070;
    wire [7:0] _6069;
    wire [7:0] _6068;
    reg [7:0] _6072;
    wire [7:0] _6074;
    wire [7:0] _6075;
    wire [7:0] _3698;
    wire [7:0] _3696;
    wire [7:0] _3695;
    wire [7:0] _3694;
    wire [7:0] _3693;
    reg [7:0] _3697;
    wire [7:0] f_a_mask;
    wire [7:0] _6066;
    wire [7:0] _6067;
    wire [7:0] _6076;
    wire [7:0] _6078;
    wire [7:0] _6095;
    wire _3687;
    wire f_drive;
    wire _3689;
    wire [7:0] _6096;
    wire [6:0] _2744;
    wire _2745;
    wire [6:0] _2742;
    wire _2743;
    wire _2746;
    wire [31:0] _141;
    wire [31:0] _6059;
    wire [31:0] _3946;
    wire [30:0] _3944;
    wire [31:0] _3945;
    wire [31:0] _3947;
    wire [30:0] _3941;
    wire [31:0] _3942;
    wire [30:0] _3934;
    wire [31:0] _3935;
    wire [31:0] _3937;
    wire [30:0] _3931;
    wire [31:0] _3932;
    wire [30:0] _3924;
    wire [31:0] _3925;
    wire [31:0] _3927;
    wire [30:0] _3921;
    wire [31:0] _3922;
    wire [30:0] _3914;
    wire [31:0] _3915;
    wire [31:0] _3917;
    wire [30:0] _3911;
    wire [31:0] _3912;
    wire [30:0] _3904;
    wire [31:0] _3905;
    wire [31:0] _3907;
    wire [30:0] _3901;
    wire [31:0] _3902;
    wire [30:0] _3894;
    wire [31:0] _3895;
    wire [31:0] _3897;
    wire [30:0] _3891;
    wire [31:0] _3892;
    wire [30:0] _3884;
    wire [31:0] _3885;
    wire [31:0] _3887;
    wire [30:0] _3881;
    wire [31:0] _3882;
    wire [30:0] _3874;
    wire [31:0] _3875;
    wire [31:0] _3877;
    wire [30:0] _3871;
    wire [31:0] _3872;
    wire [7:0] _3865;
    wire [7:0] _3864;
    wire [7:0] _3863;
    wire [7:0] _3862;
    wire [7:0] _3861;
    wire [7:0] _3860;
    wire [7:0] _3859;
    wire [7:0] _3858;
    wire [7:0] _3857;
    wire [7:0] _3856;
    wire [7:0] _3855;
    wire [7:0] _3854;
    wire [7:0] _3853;
    wire [7:0] _3852;
    wire [7:0] _3851;
    wire [7:0] _3850;
    wire [12:0] _3847;
    wire [12:0] _3848;
    wire [3:0] _3849;
    reg [7:0] _3866;
    wire [23:0] _3846;
    wire [31:0] _3867;
    wire _3844;
    wire _3845;
    wire [31:0] _3949;
    wire [31:0] _3842;
    wire [31:0] _3950;
    wire [31:0] _142;
    reg [31:0] _3840;
    wire [31:0] _3868;
    wire _3869;
    wire [31:0] _3878;
    wire _3879;
    wire [31:0] _3888;
    wire _3889;
    wire [31:0] _3898;
    wire _3899;
    wire [31:0] _3908;
    wire _3909;
    wire [31:0] _3918;
    wire _3919;
    wire [31:0] _3928;
    wire _3929;
    wire [31:0] _3938;
    wire _3939;
    wire [31:0] _3948;
    wire [31:0] _6060;
    wire f_sw_match;
    wire _6062;
    wire _6064;
    wire _6053;
    wire _6054;
    wire _6056;
    wire _6058;
    wire [12:0] _3954;
    wire [12:0] _3952;
    wire [12:0] _3955;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6049;
    wire _145;
    wire _6043;
    wire _6044;
    wire _6045;
    wire _6046;
    wire _6051;
    wire _3836;
    wire [1:0] _6035;
    wire [1:0] _6031;
    wire [1:0] _2870;
    wire _6022;
    wire [1:0] _6024;
    wire _6021;
    wire [1:0] _6026;
    wire _6020;
    wire [1:0] _6028;
    wire [1:0] _6029;
    wire [7:0] _1452;
    wire _1454;
    wire _1445;
    wire [15:0] _1440;
    wire _1441;
    wire _1442;
    wire _1439;
    wire _1443;
    wire _1446;
    wire [3:0] _1436;
    wire _1438;
    wire _1447;
    wire _1434;
    wire _1430;
    wire _1431;
    wire _1428;
    wire _1432;
    wire _1435;
    wire _1426;
    wire [15:0] _1421;
    wire _1422;
    wire _1419;
    wire _1423;
    wire _1417;
    wire _1424;
    wire _1427;
    wire [1:0] _1416;
    reg _1448;
    wire _1415;
    wire _1449;
    wire _1408;
    wire _1407;
    wire _1409;
    wire _1410;
    wire _1411;
    wire [3:0] _1405;
    reg _1412;
    wire _1413;
    wire [15:0] _1400;
    wire _1402;
    wire [16:0] _1395;
    wire [15:0] _1391;
    wire [16:0] _1392;
    wire [16:0] _1393;
    reg [16:0] _1396;
    wire _1397;
    wire _1398;
    wire [15:0] _1387;
    wire _1389;
    wire [13:0] _1379;
    wire [16:0] _1380;
    wire [15:0] _1377;
    wire [16:0] _1378;
    wire [16:0] _1381;
    reg [16:0] _1384;
    wire [16:0] _1376;
    wire _1385;
    wire _1386;
    wire _1390;
    wire _1399;
    wire [1:0] _1318;
    reg [15:0] _1373;
    wire _1375;
    wire _1403;
    wire [7:0] _1367;
    wire _1369;
    wire _1370;
    wire _1366;
    wire _1371;
    wire [7:0] _1360;
    wire [7:0] _1358;
    wire [7:0] _1359;
    wire [7:0] _1361;
    wire _1363;
    wire _1364;
    wire _1372;
    wire _1404;
    wire _1414;
    wire _1450;
    wire _1451;
    wire _1455;
    wire f_fire3;
    wire [7:0] _943;
    wire _945;
    wire _931;
    wire _927;
    wire _928;
    wire _925;
    wire _929;
    wire _932;
    wire [3:0] _922;
    wire _924;
    wire _933;
    wire _917;
    wire _913;
    wire _914;
    wire _911;
    wire _915;
    wire _918;
    wire _909;
    wire [15:0] _904;
    wire _905;
    wire _899;
    wire _906;
    wire _897;
    wire _907;
    wire _910;
    wire [1:0] _896;
    reg _934;
    wire _895;
    wire _935;
    wire _809;
    wire _808;
    wire _810;
    wire _814;
    wire _815;
    wire [3:0] _806;
    reg _887;
    wire _888;
    wire [15:0] _801;
    wire _803;
    wire [15:0] _792;
    wire [16:0] _793;
    wire [16:0] _794;
    reg [16:0] _797;
    wire _798;
    wire _799;
    wire [15:0] _788;
    wire _790;
    wire [16:0] _781;
    wire [15:0] _541;
    wire [16:0] _542;
    wire [16:0] _782;
    reg [16:0] _785;
    wire [16:0] _517;
    wire _786;
    wire _787;
    wire _791;
    wire _800;
    wire [1:0] _503;
    reg [15:0] _513;
    wire _515;
    wire _804;
    wire [7:0] _497;
    wire _499;
    wire _500;
    wire _488;
    wire _501;
    wire [7:0] _481;
    wire [7:0] _479;
    wire [7:0] _480;
    wire [7:0] _482;
    wire _484;
    wire [127:0] _459;
    wire [2:0] _6005;
    wire [5:0] _1464;
    wire [5:0] _147;
    wire [5:0] _3972;
    wire [5:0] _149;
    wire [5:0] _3959;
    wire [5:0] _150;
    reg [5:0] _3958;
    wire _3962;
    wire [5:0] _3963;
    wire [5:0] _3964;
    wire [5:0] _3973;
    wire _3960;
    wire [5:0] _3974;
    wire [5:0] _3975;
    wire [5:0] _151;
    reg [5:0] _1465;
    wire [5:0] _3968;
    wire [5:0] _3967;
    wire [5:0] _3966;
    wire [5:0] _3965;
    reg [5:0] _3969;
    wire _3970;
    wire _3971;
    wire [2:0] _6001;
    wire _5996;
    wire [2:0] _5998;
    wire [7:0] _2861;
    wire _2863;
    wire _2864;
    wire _2859;
    wire _2860;
    wire f_unexp_now;
    wire _3979;
    wire _3980;
    wire _3982;
    wire _3983;
    wire _3978;
    wire _3976;
    wire _3984;
    wire _152;
    reg _2856;
    wire _2857;
    wire [15:0] _5990;
    wire [15:0] _5986;
    wire [15:0] _5987;
    wire _5983;
    wire _5984;
    wire _5985;
    wire [15:0] _5988;
    wire [2:0] _5881;
    wire [2:0] _5879;
    wire [2:0] _5878;
    wire [2:0] _5877;
    wire [2:0] _5876;
    wire [7:0] _1261;
    wire _1263;
    wire _1254;
    wire _1250;
    wire _1251;
    wire _1248;
    wire _1252;
    wire _1255;
    wire [3:0] _1245;
    wire _1247;
    wire _1256;
    wire _1243;
    wire _1239;
    wire _1240;
    wire _1237;
    wire _1241;
    wire _1244;
    wire _1235;
    wire [15:0] _1230;
    wire _1231;
    wire _1225;
    wire _1232;
    wire _1223;
    wire _1233;
    wire _1236;
    wire [1:0] _1222;
    reg _1257;
    wire _1221;
    wire _1258;
    wire _1214;
    wire _1213;
    wire _1215;
    wire _1216;
    wire _1217;
    wire [3:0] _1211;
    reg _1218;
    wire _1219;
    wire [15:0] _1206;
    wire _1208;
    wire [15:0] _1197;
    wire [16:0] _1198;
    wire [16:0] _1199;
    reg [16:0] _1202;
    wire _1203;
    wire _1204;
    wire [15:0] _1193;
    wire _1195;
    wire [16:0] _1186;
    wire [15:0] _1144;
    wire [16:0] _1145;
    wire [16:0] _1187;
    reg [16:0] _1190;
    wire [16:0] _1142;
    wire _1191;
    wire _1192;
    wire _1196;
    wire _1205;
    wire [1:0] _1138;
    reg [15:0] _1139;
    wire _1141;
    wire _1209;
    wire [7:0] _1132;
    wire _1134;
    wire _1135;
    wire _1131;
    wire _1136;
    wire [7:0] _1125;
    wire [7:0] _1123;
    wire [7:0] _1124;
    wire [7:0] _1126;
    wire _1128;
    wire _1129;
    wire _1137;
    wire _1210;
    wire _1220;
    wire _1259;
    wire _1260;
    wire _1264;
    wire f_fire2;
    wire [1:0] _1268;
    wire [1:0] f_policy;
    wire _977;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _967;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _961;
    wire [7:0] _955;
    wire [7:0] f_chgmask0;
    wire [7:0] _949;
    wire [7:0] f_watch;
    wire [7:0] _950;
    wire [7:0] _956;
    wire [7:0] _962;
    wire [7:0] f_relevant;
    wire [7:0] _969;
    wire _971;
    wire _972;
    wire f_amb_now;
    wire _974;
    wire _978;
    wire [7:0] _941;
    wire [7:0] _3989;
    wire [7:0] _3990;
    wire _3986;
    wire [7:0] _3988;
    wire _3985;
    wire [7:0] _3991;
    wire [7:0] _3993;
    wire [7:0] _153;
    reg [7:0] _940;
    wire [7:0] f_multi_eff;
    wire [7:0] _1118;
    wire _1120;
    wire _1111;
    wire _1107;
    wire _1108;
    wire _1105;
    wire _1109;
    wire _1112;
    wire [15:0] _920;
    wire _3998;
    wire _3997;
    wire _3999;
    wire _3996;
    wire _4000;
    wire _3995;
    wire _4001;
    wire [14:0] _3994;
    wire [15:0] _4002;
    wire [15:0] _154;
    reg [15:0] _921;
    wire [3:0] _1102;
    wire _1104;
    wire _1113;
    wire _1100;
    wire _1096;
    wire _1097;
    wire _1094;
    wire _1098;
    wire _1101;
    wire _1092;
    wire [15:0] _1087;
    wire _1088;
    wire _1082;
    wire _1089;
    wire _1080;
    wire _1090;
    wire _1093;
    wire [1:0] _1079;
    reg _1114;
    wire [1:0] _156;
    wire [1:0] _4003;
    wire [1:0] _157;
    reg [1:0] _892;
    wire _894;
    wire _1078;
    wire _1115;
    wire _4007;
    wire _4005;
    wire _4008;
    wire _4010;
    wire _4012;
    wire _158;
    reg _886;
    wire [7:0] _4510;
    wire _4511;
    wire [7:0] _4476;
    wire [7:0] _4477;
    wire [15:0] _4478;
    wire [15:0] _4472;
    wire [14:0] _4470;
    wire [15:0] _4471;
    wire [15:0] _4473;
    wire [14:0] _4467;
    wire [15:0] _4468;
    wire [14:0] _4460;
    wire [15:0] _4461;
    wire [15:0] _4463;
    wire [14:0] _4457;
    wire [15:0] _4458;
    wire [14:0] _4450;
    wire [15:0] _4451;
    wire [15:0] _4453;
    wire [14:0] _4447;
    wire [15:0] _4448;
    wire [14:0] _4440;
    wire [15:0] _4441;
    wire [15:0] _4443;
    wire [14:0] _4437;
    wire [15:0] _4438;
    wire [14:0] _4430;
    wire [15:0] _4431;
    wire [15:0] _4433;
    wire [14:0] _4427;
    wire [15:0] _4428;
    wire [14:0] _4420;
    wire [15:0] _4421;
    wire [15:0] _4423;
    wire [14:0] _4417;
    wire [15:0] _4418;
    wire [14:0] _4410;
    wire [15:0] _4411;
    wire [15:0] _4413;
    wire [14:0] _4407;
    wire [15:0] _4408;
    wire [14:0] _4400;
    wire [15:0] _4401;
    wire [15:0] _4403;
    wire [14:0] _4397;
    wire [15:0] _4398;
    wire [15:0] _4393;
    wire [15:0] _4394;
    wire _4395;
    wire [15:0] _4404;
    wire _4405;
    wire [15:0] _4414;
    wire _4415;
    wire [15:0] _4424;
    wire _4425;
    wire [15:0] _4434;
    wire _4435;
    wire [15:0] _4444;
    wire _4445;
    wire [15:0] _4454;
    wire _4455;
    wire [15:0] _4464;
    wire _4465;
    wire [15:0] _4474;
    wire [7:0] _4388;
    wire [6:0] _4385;
    wire [7:0] _4387;
    wire [7:0] _4389;
    wire [6:0] _4382;
    wire [7:0] _4384;
    wire [6:0] _4375;
    wire [7:0] _4377;
    wire [7:0] _4379;
    wire [6:0] _4372;
    wire [7:0] _4374;
    wire [6:0] _4365;
    wire [7:0] _4367;
    wire [7:0] _4369;
    wire [6:0] _4362;
    wire [7:0] _4364;
    wire [6:0] _4355;
    wire [7:0] _4357;
    wire [7:0] _4359;
    wire [6:0] _4352;
    wire [7:0] _4354;
    wire [6:0] _4345;
    wire [7:0] _4347;
    wire [7:0] _4349;
    wire [6:0] _4342;
    wire [7:0] _4344;
    wire [6:0] _4335;
    wire [7:0] _4337;
    wire [7:0] _4339;
    wire [6:0] _4332;
    wire [7:0] _4334;
    wire [6:0] _4325;
    wire [7:0] _4327;
    wire [7:0] _4329;
    wire [6:0] _4322;
    wire [7:0] _4324;
    wire [6:0] _4315;
    wire [7:0] _4317;
    wire [7:0] _4319;
    wire [6:0] _4312;
    wire [7:0] _4314;
    reg [7:0] _4308;
    wire _4034;
    wire [7:0] _4309;
    wire [7:0] _4033;
    wire [7:0] _4310;
    wire _4311;
    wire [7:0] _4320;
    wire _4321;
    wire [7:0] _4330;
    wire _4331;
    wire [7:0] _4340;
    wire _4341;
    wire [7:0] _4350;
    wire _4351;
    wire [7:0] _4360;
    wire _4361;
    wire [7:0] _4370;
    wire _4371;
    wire [7:0] _4380;
    wire _4381;
    wire [7:0] _4390;
    wire [15:0] _4391;
    wire _4027;
    wire [15:0] _4030;
    wire _4482;
    wire [15:0] _4484;
    wire [15:0] _4480;
    wire [15:0] _4485;
    wire [15:0] _159;
    reg [15:0] _2351;
    wire _4501;
    wire _4497;
    wire _4495;
    wire _4496;
    wire _4498;
    wire _4493;
    wire _4499;
    wire _4503;
    wire _4505;
    wire _160;
    reg _4025;
    wire [15:0] _4031;
    reg [15:0] _4479;
    wire _4509;
    wire _4507;
    wire _4512;
    wire _4018;
    reg _4021;
    wire _4017;
    wire _4022;
    wire _4513;
    wire [1:0] _4013;
    wire _4015;
    wire _4016;
    wire _4515;
    wire _161;
    reg _882;
    wire [15:0] _4522;
    wire [15:0] _4523;
    wire _4525;
    wire _4516;
    wire _4526;
    wire _4528;
    wire _4529;
    wire _4530;
    wire _4531;
    wire _4533;
    wire _4535;
    wire _162;
    reg _879;
    wire [2:0] _164;
    wire [1:0] _873;
    wire _875;
    wire _876;
    wire _883;
    wire [15:0] _166;
    wire [15:0] _168;
    wire [15:0] _4573;
    wire [15:0] _4574;
    wire [15:0] _4575;
    wire _4577;
    wire _4548;
    wire _4549;
    wire _4551;
    wire _4552;
    wire _4553;
    wire _4554;
    wire _4556;
    wire _169;
    reg g_crc_bad;
    wire _4550;
    wire _4567;
    wire [5:0] _4565;
    wire _4566;
    wire _4568;
    wire _4569;
    wire _4570;
    wire _4571;
    wire _4572;
    wire _4560;
    wire _4558;
    wire _4557;
    wire _4559;
    wire _4561;
    wire _170;
    reg g_resid_chk;
    wire _4578;
    wire _4580;
    wire _4582;
    wire _171;
    reg _872;
    wire _4586;
    wire _4584;
    wire _4587;
    wire _4589;
    wire _4591;
    wire _172;
    reg _864;
    wire [15:0] _4598;
    wire [15:0] _4599;
    wire _4601;
    wire _4592;
    wire _4602;
    wire _4604;
    wire _4605;
    wire _4606;
    wire _4607;
    wire _4609;
    wire _4611;
    wire _173;
    reg _861;
    wire [15:0] _175;
    wire [15:0] _177;
    wire [15:0] _4649;
    wire [15:0] _4650;
    wire [15:0] _4651;
    wire _4653;
    wire _4624;
    wire _4625;
    wire _4627;
    wire _4628;
    wire _4629;
    wire _4630;
    wire _4632;
    wire _178;
    reg g_crc_bad_0;
    wire _4626;
    wire _4643;
    wire _4642;
    wire _4644;
    wire _4645;
    wire _4646;
    wire _4647;
    wire _4648;
    wire _4636;
    wire _4634;
    wire _4633;
    wire _4635;
    wire _4637;
    wire _179;
    reg g_resid_chk_0;
    wire _4654;
    wire _4656;
    wire _4658;
    wire _180;
    reg _858;
    wire [7:0] _182;
    wire [6:0] _849;
    wire [6:0] _848;
    wire _850;
    wire _846;
    wire _844;
    wire _842;
    wire _840;
    wire _838;
    wire _836;
    wire _834;
    wire _833;
    wire _835;
    wire _837;
    wire _839;
    wire _841;
    wire _843;
    wire _845;
    wire f_flag6;
    wire [5:0] _831;
    wire [5:0] _4696;
    wire [5:0] _4694;
    wire [5:0] _4697;
    wire [5:0] _4690;
    wire [5:0] _4691;
    wire _4686;
    wire _4680;
    wire _4681;
    wire _4669;
    wire _4668;
    wire _4670;
    wire _4663;
    wire _4664;
    wire _4671;
    wire _4660;
    wire _4659;
    wire _4661;
    wire _4662;
    wire _4673;
    wire _183;
    reg _4667;
    wire _4682;
    wire _4679;
    wire _4683;
    wire _4676;
    wire _4677;
    wire _4488;
    wire _4486;
    wire _4487;
    wire _4489;
    reg _4492;
    wire _4674;
    wire _4675;
    wire _4678;
    wire _4684;
    wire _184;
    wire _4687;
    wire _4685;
    wire _4688;
    wire [5:0] _4699;
    reg [5:0] _4702;
    wire [5:0] f_rx_rc;
    wire _3454;
    wire _3471;
    wire _187;
    wire _3472;
    wire _3457;
    wire _3455;
    wire _4709;
    wire _4705;
    wire _4703;
    wire _4704;
    wire _4706;
    wire _4710;
    wire f_rx_push;
    wire _3456;
    wire _3458;
    wire _4692;
    wire [5:0] _4698;
    wire [5:0] _4711;
    reg [5:0] _4714;
    wire [5:0] f_rx_used;
    wire _832;
    wire _828;
    wire [6:0] _4734;
    wire [7:0] _4735;
    wire [3:0] _4730;
    wire [7:0] _4731;
    wire [5:0] _4727;
    wire [7:0] _4728;
    wire [6:0] _4724;
    wire [7:0] _4725;
    wire [1:0] _3730;
    wire _3728;
    wire [1:0] _3731;
    reg [7:0] _4733;
    wire [7:0] _4736;
    wire _4722;
    wire _4721;
    wire _4720;
    wire _4719;
    wire _4718;
    wire _4717;
    wire _4716;
    wire _4715;
    wire [7:0] _4723;
    wire [7:0] _4305;
    reg [7:0] _4737;
    wire [7:0] _4738;
    wire [7:0] _190;
    reg [7:0] f_tx_sr;
    wire _824;
    wire [7:0] _192;
    wire [7:0] _4749;
    wire [7:0] _194;
    wire _196;
    wire [7:0] _4750;
    wire [7:0] _4747;
    wire [1:0] _4744;
    wire [1:0] _4742;
    wire [1:0] _4741;
    wire [1:0] _4740;
    wire [1:0] _4739;
    reg [1:0] _4743;
    wire [1:0] _4745;
    reg [7:0] _4751;
    wire [7:0] _4752;
    wire [7:0] _197;
    reg [7:0] _818;
    wire _820;
    wire f_tx_head_mark;
    wire [5:0] _5860;
    wire [5:0] _5858;
    wire [5:0] _5861;
    wire _2509;
    wire _4107;
    wire _4104;
    wire _199;
    wire _4105;
    wire _2505;
    wire _2506;
    wire _2137;
    wire [2:0] _2131;
    wire _2126;
    wire g_tx_bit;
    wire _2127;
    wire _2128;
    wire _2129;
    wire [2:0] _2132;
    wire _2134;
    wire _2135;
    wire _2100;
    wire _2136;
    wire _2138;
    reg _2141;
    wire _2093;
    wire [5:0] _2084;
    wire _2085;
    wire _2086;
    wire [9:0] _2080;
    wire _2082;
    wire _2083;
    wire _2087;
    wire _5847;
    wire _5848;
    wire _5849;
    wire [1:0] _5852;
    wire _5840;
    wire _5841;
    wire _5842;
    wire _5843;
    wire [1:0] _5845;
    wire [2:0] _5826;
    wire [2:0] _5823;
    wire _5819;
    wire _5817;
    wire _5818;
    wire _5820;
    wire [2:0] _5824;
    wire _5815;
    wire [2:0] _5827;
    wire _5828;
    wire [2:0] _5809;
    wire _5805;
    wire _5803;
    wire _5804;
    wire _5806;
    wire [2:0] _5810;
    wire _5801;
    wire [2:0] _5812;
    wire _5813;
    wire _5829;
    wire _5830;
    wire _5831;
    wire _5797;
    wire _5795;
    wire _5798;
    wire [15:0] _5790;
    wire _5791;
    wire _5788;
    wire _5792;
    wire _5786;
    wire _5787;
    wire _5793;
    wire _5799;
    wire _5832;
    wire [1:0] _5834;
    wire [1:0] _5836;
    wire [1:0] _5782;
    wire _5776;
    wire [1:0] _5778;
    wire [1:0] _5780;
    wire [1:0] _5783;
    wire _4783;
    wire _4784;
    wire _200;
    reg _4755;
    wire _4796;
    wire _4794;
    wire _4795;
    reg _4797;
    wire _4798;
    wire _4799;
    wire _4791;
    wire _4788;
    wire _4785;
    wire _4786;
    wire _4789;
    wire _4790;
    wire _4792;
    wire _4800;
    wire _4802;
    wire _4804;
    wire _4806;
    wire _4808;
    wire _201;
    reg f_lane0_out;
    wire _2397;
    wire _2398;
    wire _2032;
    wire _2029;
    wire [13:0] _2020;
    wire [15:0] _2021;
    wire [14:0] _2017;
    wire [15:0] _2018;
    wire [15:0] _2022;
    wire [14:0] _2014;
    wire [15:0] _2015;
    wire _2012;
    wire [15:0] _2023;
    reg [15:0] _2026;
    wire _2027;
    wire _2011;
    wire _2028;
    wire _2003;
    wire [17:0] _1980;
    wire [18:0] _1976;
    wire [18:0] _1974;
    reg [18:0] _1977;
    wire _1978;
    wire _1979;
    wire [18:0] _1981;
    wire [17:0] _1972;
    wire _1970;
    wire _1971;
    wire [18:0] _1973;
    wire _1982;
    wire [17:0] _1967;
    wire _1962;
    wire _1961;
    wire _1963;
    wire [16:0] _1957;
    wire _1950;
    wire [1:0] _1951;
    wire [3:0] _1952;
    wire [7:0] _1953;
    wire [15:0] _1954;
    wire [16:0] _1955;
    wire [16:0] _1948;
    wire [16:0] _1956;
    wire _1941;
    wire _5768;
    wire _5765;
    wire _5766;
    wire _5767;
    wire _2006;
    wire _2007;
    wire [15:0] _1947;
    wire [15:0] _5751;
    wire [15:0] _5752;
    wire [15:0] _5753;
    wire [15:0] _5755;
    wire [15:0] _5757;
    wire _4840;
    wire [16:0] _4832;
    reg [16:0] _4835;
    wire [16:0] _4827;
    wire [16:0] _4826;
    wire [16:0] _4828;
    reg [16:0] _4831;
    wire [7:0] _203;
    wire [8:0] _4844;
    wire [7:0] _4846;
    wire [7:0] _4847;
    wire [7:0] _4848;
    wire [7:0] _4850;
    wire [7:0] _204;
    reg [7:0] _4817;
    wire [8:0] _4843;
    wire [8:0] _4845;
    wire _4851;
    wire _4852;
    wire _4853;
    wire _4855;
    wire _205;
    reg g_extra;
    wire [16:0] _4836;
    wire [16:0] _4822;
    wire _4837;
    wire _4820;
    wire _4819;
    wire _4821;
    wire _4838;
    wire _4841;
    wire _4818;
    wire _4842;
    wire [15:0] _5759;
    wire _4813;
    wire _5748;
    wire _5741;
    wire _2691;
    wire _2684;
    wire [2:0] _207;
    wire [2:0] _5730;
    wire [2:0] _5731;
    wire [2:0] _5726;
    wire _5722;
    wire _5720;
    wire _5721;
    wire _5723;
    wire [2:0] _5727;
    wire _5718;
    wire [2:0] _5732;
    wire [2:0] _5733;
    wire [2:0] _5712;
    wire [2:0] _5713;
    wire [2:0] _5708;
    wire _5704;
    wire _5702;
    wire _5703;
    wire _5705;
    wire [2:0] _5709;
    wire _5700;
    wire [2:0] _5714;
    wire [7:0] _4871;
    wire [7:0] _4872;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2076;
    wire [15:0] _210;
    wire [14:0] _4596;
    wire [15:0] _4597;
    wire [15:0] _4873;
    wire [15:0] _4874;
    wire [15:0] _4875;
    wire [15:0] _4877;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4863;
    wire [3:0] _213;
    wire _4864;
    wire [3:0] _4865;
    wire [7:0] _4867;
    wire [5:0] _215;
    wire [7:0] _4861;
    wire [7:0] _4868;
    wire [15:0] _4869;
    wire _4870;
    wire _4898;
    wire [5:0] _4884;
    wire _4885;
    wire [9:0] _4880;
    wire _4882;
    wire _4878;
    wire _217;
    wire _4879;
    wire _4883;
    wire _4886;
    wire _4888;
    wire _4889;
    wire _4890;
    wire _4891;
    wire _4892;
    wire _4894;
    wire _4896;
    wire _218;
    reg g_len_cap;
    wire _4899;
    wire _4901;
    wire _219;
    reg g_len_known;
    wire [15:0] _2077;
    wire [15:0] _5692;
    wire [15:0] _5693;
    wire [15:0] _5694;
    wire _5667;
    wire _4779;
    wire _4778;
    wire _4777;
    wire _4776;
    wire _4775;
    wire _4774;
    wire _4773;
    wire _4769;
    wire _4768;
    wire _4767;
    wire _4766;
    wire _4765;
    wire _4764;
    wire _4763;
    wire [7:0] _4905;
    wire [7:0] _220;
    reg [7:0] _4904;
    wire [7:0] _221;
    wire _4299;
    wire _4300;
    wire [8:0] _4297;
    reg [8:0] _4301;
    wire _4293;
    wire _4294;
    reg [8:0] _4295;
    wire _4287;
    wire _4288;
    reg [8:0] _4289;
    wire _4281;
    wire _4282;
    reg [8:0] _4283;
    wire _4275;
    wire _4276;
    reg [8:0] _4277;
    wire _4269;
    wire _4270;
    reg [8:0] _4271;
    wire _4263;
    wire _4264;
    reg [8:0] _4265;
    wire _4257;
    wire _4258;
    reg [8:0] _4259;
    wire _4251;
    wire _4252;
    reg [8:0] _4253;
    wire _4245;
    wire _4246;
    reg [8:0] _4247;
    wire _4239;
    wire _4240;
    reg [8:0] _4241;
    wire _4233;
    wire _4234;
    reg [8:0] _4235;
    wire _4227;
    wire _4228;
    reg [8:0] _4229;
    wire _4221;
    wire _4222;
    reg [8:0] _4223;
    wire _4215;
    wire _4216;
    reg [8:0] _4217;
    wire _4209;
    wire _4210;
    reg [8:0] _4211;
    wire _4203;
    wire _4204;
    reg [8:0] _4205;
    wire _4197;
    wire _4198;
    reg [8:0] _4199;
    wire _4191;
    wire _4192;
    reg [8:0] _4193;
    wire _4185;
    wire _4186;
    reg [8:0] _4187;
    wire _4179;
    wire _4180;
    reg [8:0] _4181;
    wire _4173;
    wire _4174;
    reg [8:0] _4175;
    wire _4167;
    wire _4168;
    reg [8:0] _4169;
    wire _4161;
    wire _4162;
    reg [8:0] _4163;
    wire _4155;
    wire _4156;
    reg [8:0] _4157;
    wire _4149;
    wire _4150;
    reg [8:0] _4151;
    wire _4143;
    wire _4144;
    reg [8:0] _4145;
    wire _4137;
    wire _4138;
    reg [8:0] _4139;
    wire _4131;
    wire _4132;
    reg [8:0] _4133;
    wire _4125;
    wire _4126;
    reg [8:0] _4127;
    wire _4119;
    wire _4120;
    reg [8:0] _4121;
    wire [4:0] _4907;
    wire [4:0] _4908;
    wire [4:0] _222;
    reg [4:0] _4111;
    wire _4113;
    wire _4114;
    wire [7:0] _4916;
    wire [7:0] _4914;
    wire [7:0] _4917;
    wire [7:0] _223;
    reg [7:0] _4913;
    wire [7:0] _5023;
    wire [7:0] _4925;
    wire [7:0] _4923;
    wire [7:0] _4926;
    wire [7:0] _4927;
    wire [7:0] _224;
    reg [7:0] _4922;
    wire _4087;
    wire [7:0] _4089;
    wire _4085;
    wire [7:0] _4086;
    wire [7:0] _4090;
    wire [1:0] _4080;
    wire [7:0] _4082;
    wire [1:0] _4078;
    wire [7:0] _4079;
    wire [7:0] _4083;
    wire [2:0] _4073;
    wire [7:0] _4075;
    wire [2:0] _4071;
    wire [7:0] _4072;
    wire [7:0] _4076;
    wire [3:0] _4066;
    wire [7:0] _4068;
    wire [3:0] _4064;
    wire [7:0] _4065;
    wire [7:0] _4069;
    wire [4:0] _4059;
    wire [7:0] _4061;
    wire [4:0] _4057;
    wire [7:0] _4058;
    wire [7:0] _4062;
    wire [5:0] _4052;
    wire [7:0] _4054;
    wire [5:0] _4050;
    wire [7:0] _4051;
    wire [7:0] _4055;
    wire [6:0] _4045;
    wire [7:0] _4047;
    wire [6:0] _4043;
    wire [7:0] _4044;
    wire [7:0] _4048;
    wire _4931;
    wire _4933;
    wire _4929;
    wire _4935;
    wire _4936;
    wire _225;
    reg f_rx_msb;
    wire [7:0] _4041;
    wire [3:0] _4036;
    wire [2:0] _4037;
    reg [7:0] _4091;
    wire [3:0] _4980;
    wire [3:0] _4979;
    wire [7:0] _4981;
    wire [1:0] _4977;
    wire [5:0] _4976;
    wire [7:0] _4978;
    wire _4974;
    wire [6:0] _4973;
    wire [7:0] _4975;
    reg [7:0] _4982;
    wire [3:0] _4970;
    wire [3:0] _4969;
    wire [7:0] _4971;
    wire [5:0] _4967;
    wire [1:0] _4966;
    wire [7:0] _4968;
    wire [6:0] _4964;
    reg [7:0] _4961;
    wire [3:0] _4954;
    wire [7:0] _4955;
    wire [5:0] _4950;
    wire [7:0] _4951;
    wire [6:0] _4946;
    wire [7:0] _4947;
    wire _4944;
    wire [7:0] _4948;
    wire _4943;
    wire [7:0] _4952;
    wire _4942;
    wire [7:0] _4956;
    wire [7:0] _4962;
    wire _4963;
    wire [7:0] _4965;
    reg [7:0] _4972;
    reg [7:0] _4983;
    wire [7:0] _4984;
    wire [7:0] _226;
    reg [7:0] f_rx_sr;
    wire [7:0] _4092;
    reg [7:0] f_eng_d;
    wire _4924;
    wire _5013;
    wire _4918;
    wire _4919;
    wire _5011;
    wire [3:0] _5000;
    wire [1:0] _4940;
    wire [4:0] _228;
    wire [2:0] _4937;
    wire _4938;
    wire [1:0] _4941;
    reg [4:0] _4997;
    wire [4:0] _4992;
    wire [4:0] _4998;
    wire _4999;
    wire [3:0] _5002;
    wire _4988;
    wire [3:0] _4990;
    wire _4986;
    wire [3:0] _5003;
    wire _4985;
    wire [3:0] _5004;
    wire [3:0] _5005;
    wire [3:0] _229;
    reg [3:0] f_rx_n;
    wire _2606;
    wire _2607;
    wire [2:0] _2597;
    wire [2:0] _2596;
    wire [2:0] _2595;
    wire [2:0] _2594;
    reg [2:0] f_w_rx_pin;
    wire _2599;
    wire _2593;
    wire f_partial;
    wire _2601;
    wire _2608;
    wire [1:0] _2586;
    wire [1:0] _2585;
    wire [1:0] _2584;
    wire [1:0] _2583;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2591;
    wire _2592;
    wire _2609;
    reg f_eng_push;
    wire _2618;
    wire _2615;
    wire _2616;
    wire _2614;
    wire _2617;
    wire _2619;
    wire _5014;
    wire _231;
    reg _5008;
    wire _232;
    wire _5009;
    wire _233;
    wire _5016;
    wire _234;
    reg f_eng_wait;
    wire [7:0] _5022;
    wire _4915;
    wire _5020;
    wire _2540;
    wire _2541;
    wire _2542;
    wire _4909;
    wire _4910;
    wire _5018;
    wire _5021;
    wire _235;
    reg _2539;
    wire _2545;
    wire _2544;
    wire _2546;
    wire [7:0] _5024;
    wire [7:0] _5025;
    wire [7:0] _236;
    wire [7:0] _237;
    wire [8:0] _4100;
    wire [7:0] _239;
    wire _241;
    wire [8:0] _4099;
    wire [8:0] _4101;
    reg [8:0] _4115;
    wire [4:0] _5572;
    wire _5569;
    wire _2709;
    wire _2710;
    wire _2711;
    wire _2707;
    wire _1790;
    wire _5558;
    wire _5559;
    wire _5560;
    wire [1:0] _5563;
    wire _5551;
    wire _5552;
    wire _5553;
    wire _5554;
    wire [1:0] _5556;
    wire [2:0] _5537;
    wire [2:0] _5534;
    wire _5530;
    wire _5528;
    wire _5529;
    wire _5531;
    wire [2:0] _5535;
    wire _5526;
    wire [2:0] _5538;
    wire _5539;
    wire [2:0] _5520;
    wire _5516;
    wire _5514;
    wire _5515;
    wire _5517;
    wire [2:0] _5521;
    wire _5512;
    wire [2:0] _5523;
    wire _5524;
    wire _5540;
    wire _5541;
    wire _5542;
    wire _5508;
    wire _5506;
    wire _5509;
    wire [15:0] _5501;
    wire _5502;
    wire _5499;
    wire _5503;
    wire _5497;
    wire _5498;
    wire _5504;
    wire _5510;
    wire _5543;
    wire [1:0] _5545;
    wire [1:0] _5547;
    wire [1:0] _5493;
    wire _5487;
    wire [1:0] _5489;
    wire [1:0] _5491;
    wire [1:0] _5494;
    wire _5056;
    wire _5057;
    wire _242;
    reg _5028;
    wire _5069;
    wire _5067;
    wire _5068;
    reg _5070;
    wire _5071;
    wire _5072;
    wire _1796;
    wire _1793;
    wire _1792;
    wire _1794;
    wire _1797;
    wire _1798;
    wire _1799;
    wire _5064;
    wire _5061;
    wire _5058;
    wire _5059;
    wire _5062;
    wire _5063;
    wire _5065;
    wire _5073;
    wire _5075;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _243;
    reg f_lane1_out;
    wire _2458;
    wire _2459;
    wire _2452;
    wire _2453;
    wire _2449;
    wire _245;
    wire _2446;
    wire _2447;
    wire _2448;
    wire _2450;
    wire _2454;
    wire _2455;
    wire _2460;
    wire [1:0] _5496;
    wire _1735;
    wire _1736;
    reg _1732;
    wire _1733;
    wire _1725;
    wire _1724;
    wire _1723;
    wire _1722;
    wire _1721;
    wire _1720;
    wire _1719;
    wire _1718;
    wire [2:0] _247;
    reg _1726;
    reg _1729;
    wire _1734;
    wire _249;
    wire _1737;
    wire _1716;
    wire _1713;
    wire [13:0] _1704;
    wire [15:0] _1705;
    wire [14:0] _1701;
    wire [15:0] _1702;
    wire [15:0] _1706;
    wire [14:0] _1698;
    wire [15:0] _1699;
    wire _1696;
    wire [15:0] _1707;
    reg [15:0] _1710;
    wire _1711;
    wire _1695;
    wire _1712;
    wire _1687;
    wire [17:0] _1664;
    wire [18:0] _1658;
    reg [18:0] _1661;
    wire _1662;
    wire _1663;
    wire [18:0] _1665;
    wire [17:0] _1656;
    wire _1654;
    wire _1655;
    wire [18:0] _1657;
    wire _1666;
    wire [17:0] _1651;
    wire _1646;
    wire _1645;
    wire _1647;
    wire [16:0] _1641;
    wire _1634;
    wire [1:0] _1635;
    wire [3:0] _1636;
    wire [7:0] _1637;
    wire [15:0] _1638;
    wire [16:0] _1639;
    wire [16:0] _1632;
    wire [16:0] _1640;
    wire _1625;
    wire _5483;
    wire _5480;
    wire _5481;
    wire _5482;
    wire _1690;
    wire _1691;
    wire [15:0] _1631;
    wire [15:0] _5466;
    wire [15:0] _5467;
    wire [15:0] _5468;
    wire [15:0] _5470;
    wire [15:0] _5472;
    wire _5113;
    wire [16:0] _5105;
    reg [16:0] _5108;
    wire [16:0] _5099;
    wire [16:0] _5101;
    reg [16:0] _5104;
    wire [7:0] _251;
    wire [8:0] _5117;
    wire [7:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _5121;
    wire [7:0] _5123;
    wire [7:0] _252;
    reg [7:0] _5090;
    wire [8:0] _5116;
    wire [8:0] _5118;
    wire _5124;
    wire _5125;
    wire _5126;
    wire _5128;
    wire _253;
    reg g_extra_0;
    wire [16:0] _5109;
    wire [16:0] _5095;
    wire _5110;
    wire _1693;
    wire _1694;
    wire _5093;
    wire _5092;
    wire _5094;
    wire _5111;
    wire _5114;
    wire _5091;
    wire _5115;
    wire [15:0] _5474;
    wire _5086;
    wire _5463;
    wire _2317;
    wire _2293;
    wire _2294;
    wire _5443;
    wire _5390;
    wire _1850;
    wire f_pkt_wr1;
    wire _1832;
    wire _1852;
    wire _1827;
    wire _1821;
    wire [2:0] _1815;
    wire _1810;
    wire g_tx_bit_0;
    wire _1811;
    wire _1812;
    wire _1813;
    wire [2:0] _1816;
    wire _1818;
    wire _1819;
    wire _1784;
    wire _1820;
    wire _1822;
    reg _1825;
    wire _1777;
    wire [5:0] _1768;
    wire _1769;
    wire _1770;
    wire [9:0] _1764;
    wire _1766;
    wire _1767;
    wire _1771;
    wire [2:0] _255;
    wire [2:0] _5382;
    wire [2:0] _5383;
    wire [2:0] _5378;
    wire _5374;
    wire _5372;
    wire _5373;
    wire _5375;
    wire [2:0] _5379;
    wire _5370;
    wire [2:0] _5384;
    wire [2:0] _5385;
    wire [2:0] _5364;
    wire [2:0] _5365;
    wire [2:0] _5360;
    wire _5356;
    wire _5354;
    wire _5355;
    wire _5357;
    wire [2:0] _5361;
    wire _5352;
    wire [2:0] _5366;
    wire [7:0] _5144;
    wire [7:0] _5145;
    wire [7:0] _256;
    reg [7:0] g_lim_0;
    wire [15:0] _1760;
    wire [15:0] _258;
    wire [14:0] _4520;
    wire [15:0] _4521;
    wire [15:0] _5146;
    wire [15:0] _5147;
    wire [15:0] _5148;
    wire [15:0] _5150;
    wire [15:0] _259;
    reg [15:0] g_sr_0;
    wire [3:0] _5136;
    wire [3:0] _261;
    wire _5137;
    wire [3:0] _5138;
    wire [7:0] _5140;
    wire [5:0] _263;
    wire [7:0] _5134;
    wire [7:0] _5141;
    wire [15:0] _5142;
    wire _5143;
    wire _5171;
    wire [5:0] _5157;
    wire _5158;
    wire [9:0] _5153;
    wire _5155;
    wire _5151;
    wire _265;
    wire _5152;
    wire _5156;
    wire _5159;
    wire _5161;
    wire _5162;
    wire _5163;
    wire _5164;
    wire _5165;
    wire _5167;
    wire _5169;
    wire _266;
    reg g_len_cap_0;
    wire _5172;
    wire _5174;
    wire _267;
    reg g_len_known_0;
    wire [15:0] _1761;
    wire [15:0] _5344;
    wire [15:0] _5345;
    wire [15:0] _5346;
    wire _5319;
    wire _5052;
    wire _5051;
    wire _5050;
    wire _5049;
    wire _5048;
    wire _5047;
    wire _5046;
    wire _5042;
    wire _5041;
    wire _5040;
    wire _5039;
    wire _5038;
    wire _5037;
    wire _5036;
    wire [7:0] _2377;
    wire [7:0] _2376;
    wire [7:0] _2375;
    wire [7:0] _2374;
    wire [7:0] _2373;
    wire [7:0] _2372;
    wire [7:0] _2371;
    wire [7:0] _2370;
    wire [7:0] _2369;
    wire [7:0] _2368;
    wire [7:0] _2367;
    wire [7:0] _2366;
    wire [7:0] _2365;
    wire [7:0] _2364;
    wire [7:0] _2363;
    wire [7:0] _2362;
    reg [11:0] _2181;
    wire [11:0] _2335;
    wire [11:0] _5175;
    wire [11:0] _5176;
    wire [11:0] _268;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2336;
    wire [11:0] _2332;
    wire [11:0] _5177;
    wire [11:0] _5178;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2333;
    wire _1547;
    wire [11:0] _271;
    wire [12:0] _1535;
    wire _1541;
    wire _1542;
    wire _5182;
    wire _5183;
    wire _272;
    reg _2355;
    wire _5210;
    wire _5211;
    wire _274;
    wire _5184;
    wire _275;
    reg _5181;
    wire _5207;
    wire _1864;
    wire _1865;
    wire [12:0] _1859;
    wire [11:0] _277;
    wire [12:0] _1858;
    wire [12:0] f_pkt_addr1;
    wire _1861;
    wire _1862;
    wire [11:0] _279;
    wire [11:0] _5191;
    wire [11:0] _5192;
    wire [11:0] _5189;
    wire _5187;
    wire [11:0] _5190;
    wire [11:0] _5193;
    wire [11:0] _5195;
    wire [11:0] _280;
    reg [11:0] _1856;
    wire _1857;
    wire _1863;
    wire _1866;
    wire _2312;
    wire _2307;
    wire _2302;
    wire _5203;
    wire _5205;
    wire _281;
    reg _2300;
    wire _2296;
    wire _2297;
    wire _2301;
    wire _2303;
    wire _2308;
    wire _2313;
    wire f_pkt_tx_req1;
    wire _2323;
    wire _2324;
    wire _2320;
    wire _2321;
    wire _2322;
    wire _2325;
    wire f_pkt_gh;
    wire _5208;
    wire _5212;
    wire _5214;
    wire _5216;
    wire _5218;
    wire _282;
    reg _2328;
    wire _5219;
    wire _283;
    wire _1543;
    wire _1544;
    wire _1545;
    wire _285;
    wire _1546;
    wire _1548;
    wire [11:0] _5220;
    wire [11:0] _286;
    reg [11:0] _2180;
    wire [11:0] _2334;
    wire [11:0] _2337;
    wire [11:0] _2338;
    wire [3:0] _5221;
    wire [3:0] _287;
    reg [3:0] _2361;
    reg [7:0] _2378;
    wire [7:0] _5225;
    wire [7:0] _288;
    reg [7:0] _5224;
    wire [7:0] _289;
    wire _5029;
    wire _5030;
    wire [7:0] _5031;
    wire _290;
    wire _2705;
    wire _2703;
    wire _2704;
    wire _2706;
    wire [7:0] _5033;
    wire [6:0] _5232;
    wire [7:0] _5233;
    wire [6:0] _5230;
    wire [7:0] _5231;
    wire [7:0] _5234;
    wire [7:0] _5235;
    wire [7:0] _5236;
    wire [7:0] _5237;
    wire [7:0] _5238;
    wire [7:0] _5226;
    wire [7:0] _5227;
    wire [7:0] _5228;
    wire [7:0] _5229;
    wire [7:0] _5239;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire _2700;
    wire _2697;
    wire _2698;
    wire _2701;
    wire [7:0] _5034;
    wire _5035;
    wire [7:0] _5043;
    wire _293;
    wire [7:0] _5044;
    wire _5045;
    wire [2:0] _5247;
    wire [2:0] _5248;
    wire [2:0] _5249;
    wire [2:0] _5250;
    wire [2:0] _5251;
    wire [2:0] _5241;
    wire [2:0] _5242;
    wire [2:0] _5243;
    wire [2:0] _5244;
    wire [2:0] _5245;
    wire [2:0] _5252;
    wire [2:0] _5254;
    wire [2:0] _294;
    reg [2:0] g_bitpos;
    reg _5053;
    wire _296;
    wire [31:0] _298;
    wire [30:0] _5307;
    wire [31:0] _5309;
    wire _5300;
    wire _5301;
    wire [31:0] _5303;
    wire [30:0] _5297;
    wire [31:0] _5299;
    wire [31:0] _5304;
    wire [5:0] _300;
    wire [5:0] _5293;
    wire _5294;
    wire _5295;
    wire [9:0] _5288;
    wire _5290;
    wire _5291;
    wire _302;
    wire _5287;
    wire _5292;
    wire _5296;
    wire [31:0] _5305;
    wire [31:0] _5306;
    wire [5:0] _304;
    wire [5:0] _5264;
    wire [5:0] _5265;
    wire [5:0] _5266;
    wire [5:0] _5267;
    wire [5:0] _5258;
    wire [5:0] _5259;
    wire [5:0] _5260;
    wire [5:0] _5261;
    wire [5:0] _5262;
    wire [5:0] _5268;
    wire [5:0] _5269;
    wire [5:0] _5271;
    wire [5:0] _305;
    reg [5:0] g_left;
    wire _1806;
    wire _1807;
    wire _4540;
    wire _4539;
    wire _4541;
    wire _4542;
    wire [31:0] _5310;
    wire [31:0] _5311;
    wire [31:0] _5312;
    wire [31:0] _307;
    wire _5278;
    wire _5279;
    wire [31:0] _5281;
    wire [30:0] _5275;
    wire [31:0] _5277;
    wire [31:0] _5282;
    wire [30:0] _5272;
    wire [31:0] _5274;
    wire [31:0] _5283;
    wire [31:0] _5284;
    wire [31:0] _5285;
    wire [31:0] _5286;
    wire [31:0] _5313;
    wire [31:0] _5314;
    wire [31:0] _5316;
    wire [31:0] _308;
    reg [31:0] g_crc;
    wire _4546;
    wire _4547;
    wire _5054;
    wire _5055;
    wire _5317;
    wire _5318;
    wire _5320;
    wire _5322;
    wire _309;
    reg g_last;
    wire _2490;
    wire _2487;
    wire _2491;
    wire _5324;
    wire _5325;
    wire _5326;
    wire _5328;
    wire _310;
    reg g_prev;
    wire _2484;
    wire _5329;
    wire _5330;
    wire _311;
    reg _2480;
    wire _2476;
    wire _5332;
    wire _5334;
    wire _5336;
    wire _312;
    reg _2474;
    wire _2470;
    wire _2471;
    wire _2475;
    wire _2477;
    wire _2481;
    wire _2469;
    wire _2485;
    wire _2492;
    wire _2493;
    wire _2494;
    wire [15:0] _5347;
    wire [15:0] _5338;
    wire [15:0] _5339;
    wire [15:0] _5340;
    wire [15:0] _5341;
    wire [15:0] _5342;
    wire [15:0] _5348;
    wire [15:0] _5350;
    wire [15:0] _313;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1801;
    wire _1808;
    wire [2:0] _5367;
    wire [2:0] _5368;
    wire [2:0] _5386;
    wire [2:0] _5388;
    wire [2:0] _314;
    reg [2:0] g_run;
    wire _1746;
    wire [1:0] _316;
    wire _1741;
    wire _1742;
    wire _1747;
    wire _1748;
    wire _1749;
    wire _1763;
    wire _1772;
    wire g_rx_push;
    reg _1781;
    wire _1826;
    wire f_pkt_push1;
    wire _1853;
    wire f_pkt_acc1;
    wire _5392;
    wire _5394;
    wire _317;
    reg f_pkt_wv1;
    wire _2315;
    wire _2316;
    wire _5441;
    wire _2289;
    wire _2290;
    wire [6:0] _1537;
    wire _5398;
    wire [6:0] _319;
    wire _5396;
    wire _5399;
    wire [6:0] _5401;
    wire [6:0] _5402;
    wire [6:0] _320;
    reg [6:0] _1538;
    wire [12:0] _1540;
    wire _2164;
    wire _2165;
    wire [12:0] _2159;
    wire [11:0] _322;
    wire [12:0] _2158;
    wire [12:0] f_pkt_addr0;
    wire _2161;
    wire _2162;
    wire [11:0] _324;
    wire [11:0] _5421;
    wire [11:0] _5418;
    wire _5416;
    wire [11:0] _5419;
    wire [1:0] _5405;
    wire [1:0] _5407;
    wire [1:0] _325;
    reg [1:0] _1848;
    wire _2150;
    wire _1844;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5409;
    wire _5411;
    wire _5413;
    wire _326;
    reg f_pkt_wv0;
    wire _2148;
    wire _2152;
    wire _2143;
    wire f_pkt_push0;
    wire _2153;
    wire f_pkt_acc0;
    wire [11:0] _5422;
    wire [11:0] _5424;
    wire [11:0] _327;
    reg [11:0] _2156;
    wire _2157;
    wire _2163;
    wire _2166;
    wire _5431;
    wire _5433;
    wire _5435;
    wire _328;
    reg _2285;
    wire _2286;
    wire _2281;
    wire _2276;
    wire _5437;
    wire _5439;
    wire _329;
    reg _2274;
    wire _2270;
    wire _2271;
    wire _2275;
    wire _2277;
    wire _2282;
    wire _2287;
    wire f_pkt_tx_req0;
    wire _2291;
    wire f_pkt_g0;
    wire _5440;
    wire _5442;
    wire _5444;
    wire _331;
    wire f_spec_we;
    wire _5446;
    wire _332;
    reg _1835;
    wire _2268;
    wire _1841;
    wire _334;
    wire _1840;
    wire f_store_we;
    wire _1837;
    wire f_fetch_rd;
    wire _1839;
    wire _1843;
    wire _2267;
    wire _2269;
    wire _2295;
    wire f_pkt_g1;
    wire _5447;
    wire _5449;
    wire _5451;
    wire _335;
    reg _2311;
    wire _5456;
    wire _5452;
    wire _5453;
    wire _5454;
    wire _5458;
    wire _5186;
    wire _5460;
    wire _5199;
    wire _5197;
    wire _5200;
    wire _5201;
    wire _5462;
    wire _336;
    reg _2306;
    wire _5464;
    wire _337;
    wire _1785;
    wire _339;
    wire _1786;
    wire _1787;
    wire _1788;
    wire _5083;
    wire _5082;
    wire _5084;
    wire _5085;
    wire _5087;
    wire [15:0] _5475;
    wire [15:0] _5477;
    wire [15:0] _340;
    reg [15:0] g_ph;
    wire _1689;
    wire _1619;
    wire _1618;
    wire _1617;
    wire _1616;
    wire _1615;
    wire _1614;
    wire _1613;
    wire _1612;
    reg _1620;
    reg _1623;
    wire _1624;
    wire _1643;
    wire _1644;
    wire _1692;
    wire [17:0] _1683;
    wire _1681;
    wire _1682;
    wire [18:0] _1684;
    wire [17:0] _1679;
    wire [14:0] _1670;
    wire [15:0] _1671;
    reg [15:0] _1674;
    wire [18:0] _1676;
    wire _1677;
    wire _1678;
    wire [18:0] _1680;
    wire _1685;
    wire _5478;
    wire _5479;
    wire _5484;
    wire _5486;
    wire _341;
    reg g_hoff;
    wire _1626;
    wire [16:0] _1642;
    wire [18:0] _1648;
    wire _1649;
    wire _1650;
    wire [18:0] _1652;
    wire [17:0] _1604;
    wire [18:0] _1597;
    wire [15:0] _343;
    wire [14:0] _1590;
    wire [15:0] _1591;
    wire [18:0] _1592;
    wire [16:0] _1593;
    wire [18:0] _1595;
    wire [18:0] _1598;
    reg [18:0] _1601;
    wire _1602;
    wire _1603;
    wire [18:0] _1605;
    wire _1653;
    wire _1667;
    wire _869;
    wire _1586;
    wire _1585;
    wire _1587;
    wire _1668;
    wire _1686;
    wire _1688;
    wire _1714;
    wire [1:0] _345;
    wire _1581;
    wire _1582;
    wire _1579;
    wire _1583;
    wire _1576;
    reg _1573;
    wire _1566;
    wire _1565;
    wire _1564;
    wire _1563;
    wire _1562;
    wire _1561;
    wire _1560;
    wire _1559;
    wire [2:0] _347;
    reg _1567;
    reg _1570;
    wire _1574;
    wire _1575;
    wire _1577;
    wire _1584;
    wire _1717;
    wire _349;
    wire _1738;
    wire _351;
    wire _1558;
    wire _1739;
    wire [1:0] _5548;
    wire _1783;
    wire [1:0] _5550;
    wire _5256;
    wire [1:0] _5557;
    wire _2445;
    wire [1:0] _5564;
    wire _2442;
    wire _2443;
    wire [1:0] _5566;
    wire [1:0] _352;
    reg [1:0] g_mode;
    wire _1557;
    wire _1789;
    wire _1791;
    wire _1800;
    wire _2702;
    wire _2708;
    wire _2712;
    wire _2693;
    wire _2694;
    wire _2695;
    wire _2696;
    wire _2713;
    wire _2678;
    wire _2676;
    wire _2679;
    wire _5567;
    wire _5568;
    wire _353;
    wire _5570;
    wire [4:0] _5573;
    wire [4:0] _354;
    reg [4:0] _4098;
    reg [8:0] _4302;
    wire [7:0] _4303;
    wire _4756;
    wire _4757;
    wire [7:0] _4758;
    wire _355;
    wire _2689;
    wire _2687;
    wire _2688;
    wire _2690;
    wire [7:0] _4760;
    wire [6:0] _5580;
    wire [7:0] _5581;
    wire [6:0] _5578;
    wire [7:0] _5579;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _5584;
    wire [7:0] _5585;
    wire [7:0] _5586;
    wire [7:0] _5574;
    wire [7:0] _5575;
    wire [7:0] _5576;
    wire [7:0] _5577;
    wire [7:0] _5587;
    wire [7:0] _356;
    reg [7:0] g_byte_0;
    wire [7:0] _4761;
    wire _4762;
    wire [7:0] _4770;
    wire _358;
    wire [7:0] _4771;
    wire _4772;
    wire [2:0] _5595;
    wire [2:0] _5596;
    wire [2:0] _5597;
    wire [2:0] _5598;
    wire [2:0] _5599;
    wire [2:0] _5589;
    wire [2:0] _5590;
    wire [2:0] _5591;
    wire [2:0] _5592;
    wire [2:0] _5593;
    wire [2:0] _5600;
    wire [2:0] _5602;
    wire [2:0] _359;
    reg [2:0] g_bitpos_0;
    reg _4780;
    wire _361;
    wire [31:0] _363;
    wire [30:0] _5655;
    wire [31:0] _5657;
    wire _5648;
    wire _5649;
    wire [31:0] _5651;
    wire [30:0] _5645;
    wire [31:0] _5647;
    wire [31:0] _5652;
    wire [5:0] _365;
    wire [5:0] _5641;
    wire _5642;
    wire _5643;
    wire [9:0] _5636;
    wire _5638;
    wire _5639;
    wire _367;
    wire _5635;
    wire _5640;
    wire _5644;
    wire [31:0] _5653;
    wire [31:0] _5654;
    wire [5:0] _369;
    wire [5:0] _5612;
    wire [5:0] _5613;
    wire [5:0] _5614;
    wire [5:0] _5615;
    wire [5:0] _5606;
    wire [5:0] _5607;
    wire [5:0] _5608;
    wire [5:0] _5609;
    wire [5:0] _5610;
    wire [5:0] _5616;
    wire [5:0] _5617;
    wire [5:0] _5619;
    wire [5:0] _370;
    reg [5:0] g_left_0;
    wire _2122;
    wire _2123;
    wire _4616;
    wire _4615;
    wire _4617;
    wire _4618;
    wire [31:0] _5658;
    wire _2064;
    wire [31:0] _5659;
    wire [31:0] _5660;
    wire [31:0] _372;
    wire _5626;
    wire _5627;
    wire [31:0] _5629;
    wire [30:0] _5623;
    wire [31:0] _5625;
    wire [31:0] _5630;
    wire [30:0] _5620;
    wire [31:0] _5622;
    wire [31:0] _5631;
    wire [31:0] _5632;
    wire [31:0] _5633;
    wire [31:0] _5634;
    wire [31:0] _5661;
    wire [31:0] _5662;
    wire [31:0] _5664;
    wire [31:0] _373;
    reg [31:0] g_crc_0;
    wire _4622;
    wire _4623;
    wire _4781;
    wire _4782;
    wire _5665;
    wire _5666;
    wire _5668;
    wire _5670;
    wire _374;
    reg g_last_0;
    wire _2429;
    wire _2426;
    wire _2430;
    wire _5672;
    wire _5673;
    wire _5674;
    wire _5676;
    wire _375;
    reg g_prev_0;
    wire _2423;
    wire _5677;
    wire _5678;
    wire _376;
    reg _2419;
    wire _2415;
    wire _5680;
    wire _5682;
    wire _5684;
    wire _377;
    reg _2413;
    wire _2409;
    wire _2410;
    wire _2414;
    wire _2416;
    wire _2420;
    wire _2408;
    wire _2424;
    wire _2431;
    wire _2432;
    wire _2433;
    wire [15:0] _5695;
    wire [15:0] _5686;
    wire [15:0] _5687;
    wire [15:0] _5688;
    wire [15:0] _5689;
    wire [15:0] _5690;
    wire [15:0] _5696;
    wire [15:0] _5698;
    wire [15:0] _378;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2117;
    wire _2124;
    wire [2:0] _5715;
    wire [2:0] _5716;
    wire [2:0] _5734;
    wire [2:0] _5736;
    wire [2:0] _379;
    reg [2:0] g_run_0;
    wire _2062;
    wire [1:0] _381;
    wire _2057;
    wire _2058;
    wire _2063;
    wire _2681;
    wire _2682;
    wire _2685;
    wire _2051;
    wire _2052;
    reg _2048;
    wire _2049;
    wire _2041;
    wire _2040;
    wire _2039;
    wire _2038;
    wire _2037;
    wire _2036;
    wire _2035;
    wire _2034;
    wire [2:0] _383;
    reg _2042;
    reg _2045;
    wire _2050;
    wire _385;
    wire _2053;
    wire _2112;
    wire _2009;
    wire _2010;
    wire _2109;
    wire _2108;
    wire _2110;
    wire _2113;
    wire _2114;
    wire _2115;
    wire _2106;
    wire _2105;
    wire _2107;
    wire _2116;
    wire _2686;
    wire _2692;
    wire _5737;
    wire _5738;
    wire _5739;
    wire _5743;
    wire _5415;
    wire _5745;
    wire _5428;
    wire _5426;
    wire _5429;
    wire _5430;
    wire _5747;
    wire _386;
    reg _2280;
    wire _5749;
    wire _387;
    wire _2101;
    wire _389;
    wire _2102;
    wire _2103;
    wire _2104;
    wire _4810;
    wire _4809;
    wire _4811;
    wire _4812;
    wire _4814;
    wire [15:0] _5760;
    wire [15:0] _5762;
    wire [15:0] _390;
    reg [15:0] g_ph_0;
    wire _2005;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _1931;
    wire _1930;
    wire _1929;
    wire [7:0] _392;
    reg [7:0] _1611;
    wire _1928;
    reg _1936;
    reg _1939;
    wire _1940;
    wire _1959;
    wire _1960;
    wire _2008;
    wire [17:0] _1999;
    wire _1997;
    wire _1998;
    wire [18:0] _2000;
    wire [17:0] _1995;
    wire [14:0] _1986;
    wire [15:0] _1987;
    reg [15:0] _1990;
    wire [18:0] _1992;
    wire _1993;
    wire _1994;
    wire [18:0] _1996;
    wire _2001;
    wire _5763;
    wire _5764;
    wire _5769;
    wire _5771;
    wire _393;
    reg g_hoff_0;
    wire _1942;
    wire [16:0] _1958;
    wire [18:0] _1964;
    wire _1965;
    wire _1966;
    wire [18:0] _1968;
    wire [17:0] _1923;
    wire [18:0] _1916;
    wire [15:0] _395;
    wire [14:0] _1909;
    wire [15:0] _1910;
    wire [18:0] _1911;
    wire [16:0] _1912;
    wire [18:0] _1914;
    wire [18:0] _1917;
    reg [18:0] _1920;
    wire _1921;
    wire _1922;
    wire [18:0] _1924;
    wire _1969;
    wire _1983;
    wire _855;
    wire _1905;
    wire _1904;
    wire _1906;
    wire _1984;
    wire _2002;
    wire _2004;
    wire _2030;
    wire _1900;
    wire _1901;
    wire _1898;
    wire _1902;
    wire _1895;
    reg _1892;
    wire _1885;
    wire _1884;
    wire _1883;
    wire _1882;
    wire _1881;
    wire _1880;
    wire _1879;
    wire _1878;
    wire [2:0] _397;
    reg _1886;
    reg _1889;
    wire _1893;
    wire _1894;
    wire _1896;
    wire _1903;
    wire _2033;
    wire _2054;
    wire [1:0] _399;
    wire _2391;
    wire _2392;
    wire _401;
    wire _2388;
    wire _403;
    wire _405;
    wire _2385;
    wire _2386;
    wire _2387;
    wire _2389;
    wire _2393;
    wire _2394;
    wire _2399;
    wire [1:0] _5785;
    wire [1:0] _5837;
    wire _2099;
    wire [1:0] _5839;
    wire _5604;
    wire [1:0] _5846;
    wire _2384;
    wire [1:0] _5853;
    wire [2:0] _3722;
    wire [2:0] _3721;
    wire [2:0] _3720;
    wire [2:0] _3719;
    reg [2:0] f_w_tx_pin;
    wire _3715;
    wire _3714;
    wire _3713;
    wire _3712;
    reg _3716;
    wire _5772;
    wire _5773;
    wire [2:0] _5775;
    wire [2:0] _406;
    wire _2381;
    wire _2382;
    wire [1:0] _5855;
    wire [1:0] _407;
    reg [1:0] g_mode_0;
    wire _1876;
    wire _1877;
    wire _2055;
    wire _2065;
    wire _2079;
    wire _2088;
    wire g_rx_push_0;
    reg _2097;
    wire _2142;
    wire _2507;
    wire _4707;
    wire _409;
    wire _4708;
    wire _410;
    wire _4106;
    wire _4108;
    wire _5856;
    wire [5:0] _5862;
    reg [5:0] _5865;
    wire [5:0] _411;
    wire f_tx_empty;
    wire _5872;
    wire _5874;
    wire _5869;
    wire [1:0] _2673;
    wire [111:0] _963;
    wire [1:0] _2671;
    wire [111:0] _957;
    wire [1:0] _2670;
    wire [1:0] _2669;
    wire [1:0] _2668;
    reg [1:0] _2672;
    wire [1:0] f_a_tx_op;
    wire _5867;
    wire _5870;
    wire _5871;
    wire _5875;
    wire _412;
    reg f_tx_last;
    wire _1071;
    wire _1070;
    wire _1072;
    wire _1073;
    wire _1074;
    wire [3:0] _1068;
    reg _1075;
    wire _1076;
    wire [15:0] _1063;
    wire _1065;
    wire [15:0] _1054;
    wire [16:0] _1055;
    wire [16:0] _1056;
    reg [16:0] _1059;
    wire _1060;
    wire _1061;
    wire [15:0] _1050;
    wire _1052;
    wire [16:0] _1043;
    wire [15:0] _1001;
    wire [16:0] _1002;
    wire [16:0] _1044;
    reg [16:0] _1047;
    wire gnd;
    wire [16:0] _999;
    wire _1048;
    wire _1049;
    wire _1053;
    wire _1062;
    wire [15:0] _5896;
    wire [15:0] _5890;
    wire _5886;
    wire _5887;
    wire _5888;
    wire [15:0] _5891;
    wire _5883;
    wire _5884;
    wire [15:0] _5897;
    wire [15:0] _5899;
    wire [15:0] _413;
    reg [15:0] _512;
    wire _1304;
    wire [2:0] _1306;
    wire _1301;
    wire [2:0] _1303;
    wire _1307;
    wire [2:0] _1308;
    wire _1296;
    wire [2:0] _1298;
    wire _1293;
    wire [2:0] _1295;
    wire _1299;
    wire [2:0] _1300;
    wire _1309;
    wire [2:0] _1310;
    wire _1286;
    wire [2:0] _1288;
    wire _1283;
    wire [2:0] _1285;
    wire _1289;
    wire [2:0] _1290;
    wire _1278;
    wire [2:0] _1280;
    wire [111:0] _1273;
    wire [7:0] _1274;
    wire _1275;
    wire [2:0] _1277;
    wire _1281;
    wire [2:0] _1282;
    wire _1291;
    wire [2:0] _1292;
    wire _1311;
    wire [2:0] _1312;
    reg [2:0] f_adjage3;
    wire _1177;
    wire [2:0] _1179;
    wire _1174;
    wire [2:0] _1176;
    wire _1180;
    wire [2:0] _1181;
    wire _1169;
    wire [2:0] _1171;
    wire _1166;
    wire [2:0] _1168;
    wire _1172;
    wire [2:0] _1173;
    wire _1182;
    wire [2:0] _1183;
    wire _1159;
    wire [2:0] _1161;
    wire _1156;
    wire [2:0] _1158;
    wire _1162;
    wire [2:0] _1163;
    wire _1151;
    wire [2:0] _1153;
    wire [111:0] _1143;
    wire [7:0] _1147;
    wire _1148;
    wire [2:0] _1150;
    wire _1154;
    wire [2:0] _1155;
    wire _1164;
    wire [2:0] _1165;
    wire _1184;
    wire [2:0] _1185;
    reg [2:0] f_adjage2;
    wire _1034;
    wire [2:0] _1036;
    wire _1031;
    wire [2:0] _1033;
    wire _1037;
    wire [2:0] _1038;
    wire _1026;
    wire [2:0] _1028;
    wire _1023;
    wire [2:0] _1025;
    wire _1029;
    wire [2:0] _1030;
    wire _1039;
    wire [2:0] _1040;
    wire _1016;
    wire [2:0] _1018;
    wire _1013;
    wire [2:0] _1015;
    wire _1019;
    wire [2:0] _1020;
    wire _1008;
    wire [2:0] _1010;
    wire [111:0] _1000;
    wire [7:0] _1004;
    wire _1005;
    wire [2:0] _1007;
    wire _1011;
    wire [2:0] _1012;
    wire _1021;
    wire [2:0] _1022;
    wire _1041;
    wire [2:0] _1042;
    reg [2:0] f_adjage1;
    wire [2:0] _771;
    wire [2:0] _768;
    wire _5901;
    wire [2:0] _5903;
    wire _5900;
    wire [2:0] _5904;
    wire [2:0] _414;
    reg [2:0] f_tage0;
    wire _763;
    wire _764;
    wire _758;
    wire _765;
    wire _766;
    wire [2:0] _769;
    wire _755;
    wire _756;
    wire _754;
    wire _757;
    wire [2:0] _772;
    wire _751;
    wire _752;
    wire [2:0] _773;
    wire _749;
    wire [2:0] _774;
    wire [2:0] _745;
    wire [2:0] _742;
    wire _5906;
    wire [2:0] _5908;
    wire _5905;
    wire [2:0] _5909;
    wire [2:0] _415;
    reg [2:0] f_tage1;
    wire _737;
    wire _738;
    wire _732;
    wire _739;
    wire _740;
    wire [2:0] _743;
    wire _729;
    wire _730;
    wire _728;
    wire _731;
    wire [2:0] _746;
    wire _725;
    wire _726;
    wire [2:0] _747;
    wire _723;
    wire [2:0] _748;
    wire _775;
    wire [2:0] _776;
    wire [2:0] _717;
    wire [2:0] _714;
    wire _5911;
    wire [2:0] _5913;
    wire _5910;
    wire [2:0] _5914;
    wire [2:0] _416;
    reg [2:0] f_tage2;
    wire _709;
    wire _710;
    wire _704;
    wire _711;
    wire _712;
    wire [2:0] _715;
    wire _701;
    wire _702;
    wire _700;
    wire _703;
    wire [2:0] _718;
    wire _697;
    wire _698;
    wire [2:0] _719;
    wire _695;
    wire [2:0] _720;
    wire [2:0] _691;
    wire [2:0] _688;
    wire _5916;
    wire [2:0] _5918;
    wire _5915;
    wire [2:0] _5919;
    wire [2:0] _417;
    reg [2:0] f_tage3;
    wire _683;
    wire _684;
    wire _678;
    wire _685;
    wire _686;
    wire [2:0] _689;
    wire _675;
    wire _676;
    wire _674;
    wire _677;
    wire [2:0] _692;
    wire _671;
    wire _672;
    wire [2:0] _693;
    wire _669;
    wire [2:0] _694;
    wire _721;
    wire [2:0] _722;
    wire _777;
    wire [2:0] _778;
    wire [2:0] _661;
    wire [2:0] _658;
    wire _5921;
    wire [2:0] _5923;
    wire _5920;
    wire [2:0] _5924;
    wire [2:0] _418;
    reg [2:0] f_tage4;
    wire _653;
    wire _654;
    wire _648;
    wire _655;
    wire _656;
    wire [2:0] _659;
    wire _645;
    wire _646;
    wire _644;
    wire _647;
    wire [2:0] _662;
    wire _641;
    wire _642;
    wire [2:0] _663;
    wire _639;
    wire [2:0] _664;
    wire [2:0] _635;
    wire [2:0] _632;
    wire _5926;
    wire [2:0] _5928;
    wire _5925;
    wire [2:0] _5929;
    wire [2:0] _419;
    reg [2:0] f_tage5;
    wire _627;
    wire _628;
    wire _622;
    wire _629;
    wire _630;
    wire [2:0] _633;
    wire _619;
    wire _620;
    wire _618;
    wire _621;
    wire [2:0] _636;
    wire _615;
    wire _616;
    wire [2:0] _637;
    wire _613;
    wire [2:0] _638;
    wire _665;
    wire [2:0] _666;
    wire [2:0] _607;
    wire [2:0] _604;
    wire _5931;
    wire [2:0] _5933;
    wire _5930;
    wire [2:0] _5934;
    wire [2:0] _420;
    reg [2:0] f_tage6;
    wire _599;
    wire _600;
    wire _594;
    wire _601;
    wire _602;
    wire [2:0] _605;
    wire _591;
    wire _592;
    wire _590;
    wire _593;
    wire [2:0] _608;
    wire _587;
    wire _588;
    wire [2:0] _609;
    wire _585;
    wire [2:0] _610;
    wire [2:0] _581;
    wire [2:0] _578;
    wire _5936;
    wire [2:0] _5938;
    wire _5935;
    wire [2:0] _5939;
    wire [2:0] _421;
    reg [2:0] f_tage7;
    wire _559;
    wire _560;
    wire _554;
    wire _561;
    wire _576;
    wire [2:0] _579;
    wire _551;
    wire _552;
    wire _550;
    wire _553;
    wire [2:0] _582;
    wire _547;
    wire _548;
    wire [2:0] _583;
    wire _5942;
    wire [127:0] _5943;
    wire _5940;
    wire [127:0] _5944;
    wire [127:0] _422;
    reg [127:0] _469;
    wire _536;
    wire _537;
    wire [127:0] _538;
    wire _5947;
    wire [127:0] _5948;
    wire _5945;
    wire [127:0] _5949;
    wire [127:0] _423;
    reg [127:0] _466;
    wire _532;
    wire _533;
    wire [127:0] _534;
    wire _5952;
    wire [127:0] _5953;
    wire _5950;
    wire [127:0] _5954;
    wire [127:0] _424;
    reg [127:0] _463;
    wire _528;
    wire _529;
    wire [127:0] _530;
    wire [127:0] _426;
    wire _524;
    wire _525;
    wire [127:0] _526;
    wire [511:0] _539;
    wire [111:0] _540;
    wire [7:0] _544;
    wire _545;
    wire [2:0] _584;
    wire _611;
    wire [2:0] _612;
    wire _667;
    wire [2:0] _668;
    wire _779;
    wire [2:0] _780;
    reg [2:0] f_adjage0;
    reg [2:0] _5893;
    wire [2:0] _5895;
    wire [15:0] _5969;
    wire [15:0] _5966;
    wire _5962;
    wire _5963;
    wire [8:0] _573;
    wire _574;
    wire [5:0] _571;
    wire [5:0] _570;
    wire _572;
    wire [8:0] _5955;
    wire [8:0] _5956;
    wire [8:0] _5958;
    wire [8:0] _427;
    reg [8:0] _566;
    wire [2:0] _567;
    wire _569;
    wire [1:0] _563;
    reg f_tick;
    wire _5964;
    wire [15:0] _5967;
    wire _5959;
    wire _5960;
    wire [15:0] _5970;
    wire [15:0] _5972;
    wire [15:0] _428;
    reg [15:0] _509;
    wire [1:0] _995;
    reg [15:0] _996;
    wire _998;
    wire _1066;
    reg [7:0] _494;
    wire [7:0] f_chg_now;
    wire _5974;
    wire [7:0] _5976;
    wire _5973;
    wire [7:0] _5977;
    wire [7:0] _5979;
    wire [7:0] _429;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _989;
    wire _991;
    wire _992;
    wire [7:0] f_chgmask1;
    wire _988;
    wire _993;
    wire [7:0] _982;
    wire [7:0] _980;
    wire vdd;
    wire _431;
    wire _433;
    wire [7:0] _435;
    reg [7:0] _475;
    reg [7:0] _478;
    wire [7:0] _981;
    wire [7:0] _983;
    wire _985;
    wire [111:0] _951;
    wire f_valid1;
    wire _986;
    wire _994;
    wire _1067;
    wire _1077;
    wire _1116;
    wire _1117;
    wire _1121;
    wire f_fire1;
    wire [1:0] _1270;
    wire [1:0] f_winner;
    reg [2:0] _5880;
    wire [2:0] f_a_rst;
    wire _5980;
    wire _2580;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5981;
    wire [15:0] _5991;
    wire [15:0] _5993;
    wire [15:0] _436;
    reg [15:0] f_clk0;
    wire [1:0] _2850;
    reg [15:0] _2851;
    wire [15:0] _2849;
    wire _2852;
    wire [63:0] _562;
    wire _2847;
    wire _2845;
    wire _2846;
    wire _2848;
    wire _2853;
    wire _2858;
    wire _2866;
    wire f_viol_now;
    wire [2:0] _5999;
    wire [2:0] _6002;
    wire _5995;
    wire [2:0] _6003;
    wire _5994;
    wire [2:0] _6006;
    wire [2:0] _6008;
    wire [2:0] _437;
    reg [2:0] f_beat;
    wire _6011;
    wire [127:0] _6012;
    wire _6009;
    wire [127:0] _6013;
    wire [127:0] _438;
    reg [127:0] _460;
    wire [511:0] _470;
    wire [111:0] _471;
    wire f_valid0;
    wire _485;
    wire _502;
    wire _805;
    wire _889;
    wire _936;
    wire f_in_eval;
    wire _937;
    wire _946;
    wire f_fire0;
    wire _1356;
    wire _1357;
    wire _1457;
    wire [1:0] _6032;
    wire _6017;
    wire [1:0] _6019;
    wire _6015;
    wire [1:0] _6033;
    wire _6014;
    wire [1:0] _6036;
    wire _440;
    wire [1:0] _6038;
    wire [1:0] _6040;
    wire [1:0] _441;
    reg [1:0] _455;
    wire _1515;
    wire _443;
    wire _3835;
    wire _3837;
    wire _6042;
    wire _6052;
    wire _444;
    reg f_sweeping;
    wire _6065;
    wire _445;
    reg f_image_valid;
    wire _447;
    wire _2795;
    wire _2796;
    wire [7:0] _6098;
    wire [7:0] _448;
    reg [7:0] f_pout;
    wire _3760;
    wire [23:0] _450;
    wire [2:0] _3756;
    reg _3767;
    wire [7:0] _3831;
    wire [7:0] _6100;
    assign _1508 = _93[11:0];
    assign _1505 = _1498 < _1495;
    assign _1506 = _1480 & _1505;
    assign _1507 = _1506 ? _1495 : _1498;
    assign _1509 = _1507 < _1508;
    assign _1510 = _1509 ? _1508 : _1507;
    assign _1511 = _1491 ? _1507 : _1510;
    assign _1497 = 12'b000000000000;
    assign _1349 = 12'b111111111111;
    assign _1346 = _1344[11:0];
    assign _1343 = 13'b0000000000000;
    assign _1340 = 10'b0000000000;
    assign _1341 = { _1340,
                     _1337 };
    assign _1342 = _1333 - _1341;
    assign _1336 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1316 <= f_adjage0;
        1:
            _1316 <= f_adjage1;
        2:
            _1316 <= f_adjage2;
        default:
            _1316 <= f_adjage3;
        endcase
    end
    assign _1 = _1316;
    always @(posedge _433) begin
        if (_431)
            _1337 <= _1336;
        else
            _1337 <= _1;
    end
    assign _1338 = { _1340,
                     _1337 };
    assign _1323 = 13'b1111111111111;
    assign _1322 = _1320[12:0];
    assign _1317 = 16'b0001111111111111;
    assign _1321 = _1317 < _1320;
    assign _1324 = _1321 ? _1323 : _1322;
    assign _2 = _1324;
    always @(posedge _433) begin
        if (_431)
            _1333 <= _1343;
        else
            _1333 <= _2;
    end
    assign _1339 = _1333 < _1338;
    assign _1344 = _1339 ? _1343 : _1342;
    assign _1330 = 13'b0111111111111;
    assign _1345 = _1330 < _1344;
    assign _1348 = _1345 ? _1349 : _1346;
    assign _1328 = 1'b0;
    assign _1325 = 16'b1111111111111111;
    assign _1326 = _1320 == _1325;
    assign _3 = _1326;
    always @(posedge _433) begin
        if (_431)
            _1329 <= _1328;
        else
            _1329 <= _3;
    end
    assign _1350 = _1329 ? _1349 : _1348;
    assign _4 = _1350;
    always @(posedge _433) begin
        if (_431)
            _1498 <= _1497;
        else
            _1498 <= _4;
    end
    assign _1353 = _1320[11:0];
    always @* begin
        case (f_winner)
        0:
            _1319 <= _503;
        1:
            _1319 <= _995;
        2:
            _1319 <= _1138;
        default:
            _1319 <= _1318;
        endcase
    end
    always @* begin
        case (_1319)
        0:
            _1320 <= f_clk0;
        1:
            _1320 <= _509;
        2:
            _1320 <= _512;
        default:
            _1320 <= _512;
        endcase
    end
    assign _1351 = 16'b0000111111111111;
    assign _1352 = _1351 < _1320;
    assign _1355 = _1352 ? _1349 : _1353;
    assign _5 = _1355;
    always @(posedge _433) begin
        if (_431)
            _1495 <= _1497;
        else
            _1495 <= _5;
    end
    assign _1499 = _1495 < _1498;
    assign _1500 = _1480 & _1499;
    assign _1501 = _1500 ? _1495 : _1498;
    assign _1492 = _93[23:12];
    assign _1502 = _1492 < _1501;
    assign _1503 = _1502 ? _1492 : _1501;
    assign _1490 = 8'b00000000;
    assign _1491 = _1475 == _1490;
    assign _1504 = _1491 ? _1501 : _1503;
    assign _1488 = 8'b11111111;
    assign _1487 = _1485[7:0];
    assign _1482 = 2'b10;
    assign _1481 = 2'b01;
    assign _1470 = _1466 == _1469;
    assign _1462 = _1458 & _1461;
    assign _1471 = _1462 & _1470;
    assign _6 = _1471;
    always @(posedge _433) begin
        if (_431)
            _1480 <= _1328;
        else
            _1480 <= _6;
    end
    assign _1483 = _1480 ? _1482 : _1481;
    assign _1477 = 7'b0000000;
    assign _1484 = { _1477,
                     _1483 };
    assign _1475 = _93[31:24];
    assign _1476 = { gnd,
                     _1475 };
    assign _1485 = _1476 + _1484;
    assign _1486 = _1485[8:8];
    assign _1489 = _1486 ? _1488 : _1487;
    assign _1512 = { _1489,
                     _1504,
                     _1511 };
    assign _8 = host_cov_wdata;
    assign _1513 = _1474 ? _1512 : _8;
    assign _1526 = _1474 | f_host_cov_we;
    assign _1524 = ~ f_sweeping;
    assign _1519 = ~ _1461;
    assign _1517 = ~ _1474;
    assign _1516 = _62 & _1515;
    assign _1518 = _1516 & _1517;
    assign _1520 = _1518 & _1519;
    assign f_host_cov_we = _1520 & _1524;
    assign _1528 = ~ f_host_cov_we;
    assign _1527 = ~ _1474;
    assign _1529 = _1527 & _1528;
    assign _12 = _1469;
    always @(posedge _433) begin
        if (_431)
            _1533 <= _1490;
        else
            _1533 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1530 = _1461 ? _1469 : _14;
    assign _1534 = _1474 ? _1533 : _1530;
    assign _17 = host_rec_wdata;
    assign _2261 = _426[7:0];
    assign _2259 = 4'b0000;
    assign _2258 = _2181[3:0];
    assign _2260 = _2258 == _2259;
    assign _2262 = _2260 ? _2186 : _2261;
    assign _2256 = _426[15:8];
    assign _2254 = 4'b0001;
    assign _2253 = _2181[3:0];
    assign _2255 = _2253 == _2254;
    assign _2257 = _2255 ? _2186 : _2256;
    assign _2251 = _426[23:16];
    assign _2249 = 4'b0010;
    assign _2248 = _2181[3:0];
    assign _2250 = _2248 == _2249;
    assign _2252 = _2250 ? _2186 : _2251;
    assign _2246 = _426[31:24];
    assign _2244 = 4'b0011;
    assign _2243 = _2181[3:0];
    assign _2245 = _2243 == _2244;
    assign _2247 = _2245 ? _2186 : _2246;
    assign _2241 = _426[39:32];
    assign _2239 = 4'b0100;
    assign _2238 = _2181[3:0];
    assign _2240 = _2238 == _2239;
    assign _2242 = _2240 ? _2186 : _2241;
    assign _2236 = _426[47:40];
    assign _2234 = 4'b0101;
    assign _2233 = _2181[3:0];
    assign _2235 = _2233 == _2234;
    assign _2237 = _2235 ? _2186 : _2236;
    assign _2231 = _426[55:48];
    assign _2229 = 4'b0110;
    assign _2228 = _2181[3:0];
    assign _2230 = _2228 == _2229;
    assign _2232 = _2230 ? _2186 : _2231;
    assign _2226 = _426[63:56];
    assign _2224 = 4'b0111;
    assign _2223 = _2181[3:0];
    assign _2225 = _2223 == _2224;
    assign _2227 = _2225 ? _2186 : _2226;
    assign _2221 = _426[71:64];
    assign _2219 = 4'b1000;
    assign _2218 = _2181[3:0];
    assign _2220 = _2218 == _2219;
    assign _2222 = _2220 ? _2186 : _2221;
    assign _2216 = _426[79:72];
    assign _2214 = 4'b1001;
    assign _2213 = _2181[3:0];
    assign _2215 = _2213 == _2214;
    assign _2217 = _2215 ? _2186 : _2216;
    assign _2211 = _426[87:80];
    assign _2209 = 4'b1010;
    assign _2208 = _2181[3:0];
    assign _2210 = _2208 == _2209;
    assign _2212 = _2210 ? _2186 : _2211;
    assign _2206 = _426[95:88];
    assign _2204 = 4'b1011;
    assign _2203 = _2181[3:0];
    assign _2205 = _2203 == _2204;
    assign _2207 = _2205 ? _2186 : _2206;
    assign _2201 = _426[103:96];
    assign _2199 = 4'b1100;
    assign _2198 = _2181[3:0];
    assign _2200 = _2198 == _2199;
    assign _2202 = _2200 ? _2186 : _2201;
    assign _2196 = _426[111:104];
    assign _2194 = 4'b1101;
    assign _2193 = _2181[3:0];
    assign _2195 = _2193 == _2194;
    assign _2197 = _2195 ? _2186 : _2196;
    assign _2191 = _426[119:112];
    assign _2189 = 4'b1110;
    assign _2188 = _2181[3:0];
    assign _2190 = _2188 == _2189;
    assign _2192 = _2190 ? _2186 : _2191;
    assign _19 = host_pkt_wdata;
    assign _1552 = _1548 ? _19 : _1551;
    assign _20 = _1552;
    always @(posedge _433) begin
        if (_431)
            _1551 <= _1490;
        else
            _1551 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1871 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1871;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wd1 <= _1490;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2171 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2171;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wd0 <= _1490;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1848)
        0:
            _2186 <= f_pkt_wd0;
        1:
            _2186 <= f_pkt_wd1;
        2:
            _2186 <= _1551;
        default:
            _2186 <= _1551;
        endcase
    end
    assign _2185 = _426[127:120];
    assign _2183 = 4'b1111;
    assign _2182 = _2181[3:0];
    assign _2184 = _2182 == _2183;
    assign _2187 = _2184 ? _2186 : _2185;
    assign _2263 = { _2187,
                     _2192,
                     _2197,
                     _2202,
                     _2207,
                     _2212,
                     _2217,
                     _2222,
                     _2227,
                     _2232,
                     _2237,
                     _2242,
                     _2247,
                     _2252,
                     _2257,
                     _2262 };
    assign _2264 = f_store_we ? _17 : _2263;
    assign _2265 = f_store_we | f_rmw_go;
    assign _2319 = f_pkt_g0 | f_pkt_g1;
    assign _2330 = _2319 | f_pkt_gh;
    assign _2266 = f_fetch_rd | f_sweeping;
    assign _2331 = _2266 | _2330;
    assign _2346 = f_beat[1:0];
    assign _2347 = { _1465,
                     _2346 };
    assign _2344 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2339 = _2338[11:4];
    assign _2340 = f_store_we ? _29 : _2339;
    assign _2345 = f_sweeping ? _2344 : _2340;
    assign _2348 = f_fetch_rd ? _2347 : _2345;
    assign _2352 = { _1856,
                     _2156 };
    assign _2379 = _2355 ? _2378 : _2358;
    assign _35 = _2379;
    always @(posedge _433) begin
        if (_431)
            _2358 <= _1490;
        else
            _2358 <= _35;
    end
    assign _2434 = 3'b001;
    assign _2435 = _2433 ? _2434 : _2406;
    assign _2404 = 3'b100;
    assign _2403 = 3'b010;
    assign _2405 = f_lane0_out ? _2404 : _2403;
    assign _2406 = _2399 ? _2405 : _2402;
    assign _2436 = _2055 ? _2435 : _2406;
    assign _2438 = _2384 ? _1336 : _2436;
    assign _2440 = _2382 ? _1336 : _2438;
    assign _38 = _2440;
    always @(posedge _433) begin
        if (_431)
            _2402 <= _1336;
        else
            _2402 <= _38;
    end
    assign _2503 = { _855,
                     _858,
                     _861,
                     _864,
                     gnd,
                     _2402 };
    assign _2496 = _2494 ? _2434 : _2467;
    assign _2466 = f_lane1_out ? _2404 : _2403;
    assign _2467 = _2460 ? _2466 : _2463;
    assign _2497 = _1739 ? _2496 : _2467;
    assign _2499 = _2445 ? _1336 : _2497;
    assign _2501 = _2443 ? _1336 : _2499;
    assign _39 = _2501;
    always @(posedge _433) begin
        if (_431)
            _2463 <= _1336;
        else
            _2463 <= _39;
    end
    assign _2502 = { _869,
                     _872,
                     _879,
                     _886,
                     gnd,
                     _2463 };
    assign _2504 = { _2502,
                     _2503 };
    assign _2532 = 8'b00000001;
    assign _2533 = _2527 + _2532;
    assign _2529 = _2527 == _1488;
    assign _2530 = ~ _2529;
    assign _2521 = ~ g_rx_push_0;
    assign _2518 = _2132 == _1336;
    assign _2519 = ~ _2518;
    assign _2515 = _1876 | _855;
    assign _2512 = ~ _2099;
    assign _2513 = _2382 & _2512;
    assign _2514 = _2513 & _405;
    assign _2516 = _2514 & _2515;
    assign _2520 = _2516 & _2519;
    assign _2522 = _2520 & _2521;
    assign _2511 = _2507 & _2510;
    assign _2523 = _2511 | _2522;
    assign _2524 = _2523 | _76;
    assign _2531 = _2524 & _2530;
    assign _2534 = _2531 ? _2533 : _2527;
    assign _2536 = _46 ? _1490 : _2534;
    assign _41 = _2536;
    always @(posedge _433) begin
        if (_431)
            _2527 <= _1490;
        else
            _2527 <= _41;
    end
    assign _2572 = _2566 + _2532;
    assign _2568 = _2566 == _1488;
    assign _2569 = ~ _2568;
    assign _2560 = ~ g_rx_push;
    assign _2557 = _1816 == _1336;
    assign _2558 = ~ _2557;
    assign _2554 = _1557 | _869;
    assign _2551 = ~ _1783;
    assign _2552 = _2443 & _2551;
    assign _2553 = _2552 & _351;
    assign _2555 = _2553 & _2554;
    assign _2559 = _2555 & _2558;
    assign _2561 = _2559 & _2560;
    assign _2510 = _409 ? _2509 : _832;
    assign _2549 = _2546 & _2510;
    assign _2550 = _2548 | _2549;
    assign _2562 = _2550 | _2561;
    assign _2563 = _2562 | _75;
    assign _2570 = _2563 & _2569;
    assign _2573 = _2570 ? _2572 : _2566;
    assign _2575 = _46 ? _1490 : _2573;
    assign _42 = _2575;
    always @(posedge _433) begin
        if (_431)
            _2566 <= _1490;
        else
            _2566 <= _42;
    end
    assign _2632 = _2626 + _2532;
    assign _2628 = _2626 == _1488;
    assign _2629 = ~ _2628;
    assign _2622 = _2619 & _832;
    assign _2623 = _2621 | _2622;
    assign _2630 = _2623 & _2629;
    assign _2633 = _2630 ? _2632 : _2626;
    assign _2635 = _46 ? _1490 : _2633;
    assign _43 = _2635;
    always @(posedge _433) begin
        if (_431)
            _2626 <= _1490;
        else
            _2626 <= _43;
    end
    assign _2647 = _2641 + _2532;
    assign _2643 = _2641 == _1488;
    assign _2644 = ~ _2643;
    assign _2645 = _2638 & _2644;
    assign _2648 = _2645 ? _2647 : _2641;
    assign _2650 = _46 ? _1490 : _2648;
    assign _44 = _2650;
    always @(posedge _433) begin
        if (_431)
            _2641 <= _1490;
        else
            _2641 <= _44;
    end
    assign _2663 = _2657 + _2532;
    assign _2659 = _2657 == _1488;
    assign _2660 = ~ _2659;
    assign _2661 = _2654 & _2660;
    assign _2664 = _2661 ? _2663 : _2657;
    assign _46 = host_drop_clear;
    assign _2666 = _46 ? _1490 : _2664;
    assign _47 = _2666;
    always @(posedge _433) begin
        if (_431)
            _2657 <= _1490;
        else
            _2657 <= _47;
    end
    assign _2667 = { _2657,
                     _2641,
                     _2626,
                     _2566,
                     _2527 };
    assign _2718 = 1'b1;
    assign _2680 = f_act_en & _2679;
    assign _2714 = _2680 & _2713;
    assign _2719 = _2714 ? _2718 : _2717;
    assign _2721 = _64 ? _1328 : _2719;
    assign _49 = _2721;
    always @(posedge _433) begin
        if (_431)
            _2717 <= _1328;
        else
            _2717 <= _49;
    end
    assign _2725 = { _2302,
                     _2276 };
    assign _2786 = _2782 ? _2774 : _2785;
    assign _2788 = _64 ? _1336 : _2786;
    assign _54 = _2788;
    always @(posedge _433) begin
        if (_431)
            _2785 <= _1336;
        else
            _2785 <= _54;
    end
    assign _2781 = ~ _2780;
    assign _2771 = _2728 ? _2434 : _2403;
    assign _2767 = 3'b011;
    assign _2768 = _2741 ? _2767 : _2404;
    assign _2772 = _2736 ? _2771 : _2768;
    assign _2763 = 3'b101;
    assign _2762 = 3'b110;
    assign _2764 = _2755 ? _2763 : _2762;
    assign _2761 = 3'b111;
    assign _2765 = _2757 ? _2764 : _2761;
    assign _2773 = _2751 ? _2772 : _2765;
    assign _2756 = _199 & _409;
    assign _2752 = _334 | _62;
    assign _2753 = _2752 | _60;
    assign _2754 = _2753 | _285;
    assign _2755 = f_sweeping & _2754;
    assign _2757 = _2755 | _2756;
    assign _2758 = _2757 | _1544;
    assign _2747 = f_image_valid & _2746;
    assign _2748 = ~ _2747;
    assign _2749 = _447 & _2748;
    assign _2739 = _57[1:1];
    assign _2740 = _2739 & _2302;
    assign _57 = host_lane_we;
    assign _2737 = _57[0:0];
    assign _2738 = _2737 & _2276;
    assign _2741 = _2738 | _2740;
    assign _2750 = _2741 | _2749;
    assign _58 = _1461;
    always @(posedge _433) begin
        if (_431)
            _1474 <= _1328;
        else
            _1474 <= _58;
    end
    assign _2733 = _1461 | _1474;
    assign _2732 = _62 & _1515;
    assign _2734 = _2732 & _2733;
    assign _2730 = ~ _1515;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2729 = _62 | _60;
    assign _2731 = _2729 & _2730;
    assign _2735 = _2731 | _2734;
    assign _2727 = ~ _1515;
    assign _2726 = _334 | _331;
    assign _2728 = _2726 & _2727;
    assign _2736 = _2728 | _2735;
    assign _2751 = _2736 | _2750;
    assign _2759 = _2751 | _2758;
    assign _2774 = _2759 ? _2773 : _1336;
    assign _2776 = _2774 == _1336;
    assign _2777 = ~ _2776;
    assign _2782 = _2777 & _2781;
    assign _2790 = _2782 ? _2718 : _2780;
    assign _64 = host_err_clear;
    assign _2792 = _64 ? _1328 : _2790;
    assign _65 = _2792;
    always @(posedge _433) begin
        if (_431)
            _2780 <= _1328;
        else
            _2780 <= _65;
    end
    assign _67 = _1466;
    always @(posedge _433) begin
        if (_431)
            _1469 <= _1490;
        else
            _1469 <= _67;
    end
    assign _1466 = { _1465,
                     f_winner };
    assign _2652 = _1466 == _1469;
    assign _2653 = ~ _2652;
    assign _2793 = ~ _1461;
    assign _2794 = _1458 & _2793;
    assign _68 = _2794;
    always @(posedge _433) begin
        if (_431)
            _1461 <= _1328;
        else
            _1461 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1458 = _1457 & _70;
    assign _2651 = _1458 & _1461;
    assign _2654 = _2651 & _2653;
    assign _2801 = _2654 ? _2718 : _2799;
    assign _2803 = _2796 ? _1328 : _2801;
    assign _71 = _2803;
    always @(posedge _433) begin
        if (_431)
            _2799 <= _1328;
        else
            _2799 <= _71;
    end
    assign _2638 = _232 & _2637;
    assign _2808 = _2638 ? _2718 : _2806;
    assign _2810 = _2796 ? _1328 : _2808;
    assign _73 = _2810;
    always @(posedge _433) begin
        if (_431)
            _2806 <= _1328;
        else
            _2806 <= _73;
    end
    assign _2811 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2811;
    assign _75 = f_pkt_drop1;
    assign _2813 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2813;
    assign _76 = f_pkt_drop0;
    assign _2820 = _76 | _75;
    assign _2818 = _410 & _2509;
    assign _2620 = ~ _2619;
    assign _2613 = f_eng_wait & f_eng_push;
    assign _2621 = _2613 & _2620;
    assign _2547 = ~ _2546;
    assign _2543 = _2539 & _2542;
    assign _2548 = _2543 & _2547;
    assign _2815 = _2548 | _2621;
    assign _77 = _2815;
    assign _2816 = f_rx_push & _832;
    assign _2817 = _2816 | _77;
    assign _2819 = _2817 | _2818;
    assign _2821 = _2819 | _2820;
    assign _2826 = _2821 ? _2718 : _2824;
    assign _2828 = _2796 ? _1328 : _2826;
    assign _78 = _2828;
    always @(posedge _433) begin
        if (_431)
            _2824 <= _1328;
        else
            _2824 <= _78;
    end
    assign _2832 = _562[61:61];
    assign _2833 = f_entry_now & _2832;
    assign _2838 = _2833 ? _2718 : _2836;
    assign _82 = host_irq_ack;
    assign _2840 = _82 ? _1328 : _2838;
    assign _2842 = _2796 ? _1328 : _2840;
    assign _83 = _2842;
    always @(posedge _433) begin
        if (_431)
            _2836 <= _1328;
        else
            _2836 <= _83;
    end
    assign _2871 = f_policy == _2870;
    assign _2873 = _2871 ? _2718 : _2831;
    assign _2869 = f_policy == _3672;
    assign _2875 = _2869 ? _2718 : _2873;
    assign _2876 = f_viol_now ? _2875 : _2831;
    assign _2877 = _1457 ? _2831 : _2876;
    assign _2844 = _455 == _1482;
    assign _2878 = _2844 ? _2877 : _2831;
    assign _2880 = _2796 ? _1328 : _2878;
    assign _84 = _2880;
    always @(posedge _433) begin
        if (_431)
            _2831 <= _1328;
        else
            _2831 <= _84;
    end
    assign _2895 = ~ _2894;
    assign _86 = host_tx_wm;
    assign _2888 = { gnd,
                     _86 };
    assign _2889 = _2888 < _411;
    assign _2890 = ~ _2889;
    assign _88 = host_tx_wm_en;
    assign _2891 = _88 & _2890;
    assign _2883 = 5'b00001;
    assign _2881 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2882 = _90 == _2881;
    assign _2884 = _2882 ? _2883 : _90;
    assign _2885 = { gnd,
                     _2884 };
    assign _2886 = f_rx_rc < _2885;
    assign _2887 = ~ _2886;
    assign _2892 = _2887 | _2891;
    assign _2896 = _2892 | _2895;
    assign _2897 = _2896 | _2831;
    assign _2898 = _2897 | _2836;
    assign _93 = ram_cov_rdata;
    assign _2901 = 32'b00000000000000000000000000000000;
    assign _2899 = ~ f_sweeping;
    assign _2900 = _1515 & _2899;
    assign _2902 = _2900 ? _93 : _2901;
    assign _3449 = _2907 == _2761;
    assign _3450 = _2904 & _3449;
    assign _3447 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _433) begin
        if (_431)
            _3451 <= _3447;
        else
            if (_3450)
                _3451 <= _114;
    end
    assign _3443 = _2907 == _2762;
    assign _3444 = _2904 & _3443;
    always @(posedge _433) begin
        if (_431)
            _3445 <= _3447;
        else
            if (_3444)
                _3445 <= _114;
    end
    assign _3437 = _2907 == _2763;
    assign _3438 = _2904 & _3437;
    always @(posedge _433) begin
        if (_431)
            _3439 <= _3447;
        else
            if (_3438)
                _3439 <= _114;
    end
    assign _3431 = _2907 == _2404;
    assign _3432 = _2904 & _3431;
    always @(posedge _433) begin
        if (_431)
            _3433 <= _3447;
        else
            if (_3432)
                _3433 <= _114;
    end
    assign _3425 = _2907 == _2767;
    assign _3426 = _2904 & _3425;
    always @(posedge _433) begin
        if (_431)
            _3427 <= _3447;
        else
            if (_3426)
                _3427 <= _114;
    end
    assign _3419 = _2907 == _2403;
    assign _3420 = _2904 & _3419;
    always @(posedge _433) begin
        if (_431)
            _3421 <= _3447;
        else
            if (_3420)
                _3421 <= _114;
    end
    assign _3413 = _2907 == _2434;
    assign _3414 = _2904 & _3413;
    always @(posedge _433) begin
        if (_431)
            _3415 <= _3447;
        else
            if (_3414)
                _3415 <= _114;
    end
    assign _2909 = _2907 + _2434;
    assign _2910 = _2904 ? _2909 : _2907;
    assign _96 = _2910;
    always @(posedge _433) begin
        if (_431)
            _2907 <= _1336;
        else
            _2907 <= _96;
    end
    assign _3407 = _2907 == _1336;
    assign _3408 = _2904 & _3407;
    assign _3377 = _3268 - _3373;
    assign _2918 = 29'b11111111111111111111111111111;
    assign _2917 = 29'b00000000000000000000000000000;
    assign _2920 = 29'b00000000000000000000000000001;
    assign _2921 = ts_hi_m1 + _2920;
    assign _2914 = ts_reg[2:0];
    assign _2916 = _2914 == _2761;
    assign _2922 = _2916 ? _2921 : ts_hi_m1;
    assign _97 = _2922;
    always @(posedge _433) begin
        if (_431)
            ts_hi_m1 <= _2918;
        else
            ts_hi_m1 <= _97;
    end
    assign _3375 = ts_reg[31:3];
    assign _2940 = _2927 + _2434;
    assign _2936 = _2927 == _2761;
    assign _2937 = ~ _2936;
    assign _2934 = _940[0:0];
    assign _2938 = _2934 & _2937;
    assign _2941 = _2938 ? _2940 : _2927;
    assign _2931 = _940[0:0];
    assign _2932 = ~ _2931;
    assign _2929 = f_changed[0:0];
    assign _2928 = f_chg_now[0:0];
    assign _2930 = _2928 & _2929;
    assign _2933 = _2930 & _2932;
    assign _2943 = _2933 ? _2434 : _2941;
    assign _2924 = _455 == _1481;
    assign _2944 = _2924 ? _2943 : _2927;
    assign _98 = _2944;
    always @(posedge _433) begin
        if (_431)
            _2927 <= _1336;
        else
            _2927 <= _98;
    end
    assign _3366 = _940[0:0];
    assign _3368 = _3366 ? _2927 : _1336;
    assign _2961 = _2948 + _2434;
    assign _2957 = _2948 == _2761;
    assign _2958 = ~ _2957;
    assign _2955 = _940[1:1];
    assign _2959 = _2955 & _2958;
    assign _2962 = _2959 ? _2961 : _2948;
    assign _2952 = _940[1:1];
    assign _2953 = ~ _2952;
    assign _2950 = f_changed[1:1];
    assign _2949 = f_chg_now[1:1];
    assign _2951 = _2949 & _2950;
    assign _2954 = _2951 & _2953;
    assign _2964 = _2954 ? _2434 : _2962;
    assign _2945 = _455 == _1481;
    assign _2965 = _2945 ? _2964 : _2948;
    assign _99 = _2965;
    always @(posedge _433) begin
        if (_431)
            _2948 <= _1336;
        else
            _2948 <= _99;
    end
    assign _3363 = _940[1:1];
    assign _3365 = _3363 ? _2948 : _1336;
    assign _3369 = _3325 ? _3368 : _3365;
    assign _2982 = _2969 + _2434;
    assign _2978 = _2969 == _2761;
    assign _2979 = ~ _2978;
    assign _2976 = _940[2:2];
    assign _2980 = _2976 & _2979;
    assign _2983 = _2980 ? _2982 : _2969;
    assign _2973 = _940[2:2];
    assign _2974 = ~ _2973;
    assign _2971 = f_changed[2:2];
    assign _2970 = f_chg_now[2:2];
    assign _2972 = _2970 & _2971;
    assign _2975 = _2972 & _2974;
    assign _2985 = _2975 ? _2434 : _2983;
    assign _2966 = _455 == _1481;
    assign _2986 = _2966 ? _2985 : _2969;
    assign _100 = _2986;
    always @(posedge _433) begin
        if (_431)
            _2969 <= _1336;
        else
            _2969 <= _100;
    end
    assign _3359 = _940[2:2];
    assign _3361 = _3359 ? _2969 : _1336;
    assign _3003 = _2990 + _2434;
    assign _2999 = _2990 == _2761;
    assign _3000 = ~ _2999;
    assign _2997 = _940[3:3];
    assign _3001 = _2997 & _3000;
    assign _3004 = _3001 ? _3003 : _2990;
    assign _2994 = _940[3:3];
    assign _2995 = ~ _2994;
    assign _2992 = f_changed[3:3];
    assign _2991 = f_chg_now[3:3];
    assign _2993 = _2991 & _2992;
    assign _2996 = _2993 & _2995;
    assign _3006 = _2996 ? _2434 : _3004;
    assign _2987 = _455 == _1481;
    assign _3007 = _2987 ? _3006 : _2990;
    assign _101 = _3007;
    always @(posedge _433) begin
        if (_431)
            _2990 <= _1336;
        else
            _2990 <= _101;
    end
    assign _3356 = _940[3:3];
    assign _3358 = _3356 ? _2990 : _1336;
    assign _3362 = _3328 ? _3361 : _3358;
    assign _3370 = _3327 ? _3369 : _3362;
    assign _3024 = _3011 + _2434;
    assign _3020 = _3011 == _2761;
    assign _3021 = ~ _3020;
    assign _3018 = _940[4:4];
    assign _3022 = _3018 & _3021;
    assign _3025 = _3022 ? _3024 : _3011;
    assign _3015 = _940[4:4];
    assign _3016 = ~ _3015;
    assign _3013 = f_changed[4:4];
    assign _3012 = f_chg_now[4:4];
    assign _3014 = _3012 & _3013;
    assign _3017 = _3014 & _3016;
    assign _3027 = _3017 ? _2434 : _3025;
    assign _3008 = _455 == _1481;
    assign _3028 = _3008 ? _3027 : _3011;
    assign _102 = _3028;
    always @(posedge _433) begin
        if (_431)
            _3011 <= _1336;
        else
            _3011 <= _102;
    end
    assign _3351 = _940[4:4];
    assign _3353 = _3351 ? _3011 : _1336;
    assign _3045 = _3032 + _2434;
    assign _3041 = _3032 == _2761;
    assign _3042 = ~ _3041;
    assign _3039 = _940[5:5];
    assign _3043 = _3039 & _3042;
    assign _3046 = _3043 ? _3045 : _3032;
    assign _3036 = _940[5:5];
    assign _3037 = ~ _3036;
    assign _3034 = f_changed[5:5];
    assign _3033 = f_chg_now[5:5];
    assign _3035 = _3033 & _3034;
    assign _3038 = _3035 & _3037;
    assign _3048 = _3038 ? _2434 : _3046;
    assign _3029 = _455 == _1481;
    assign _3049 = _3029 ? _3048 : _3032;
    assign _103 = _3049;
    always @(posedge _433) begin
        if (_431)
            _3032 <= _1336;
        else
            _3032 <= _103;
    end
    assign _3348 = _940[5:5];
    assign _3350 = _3348 ? _3032 : _1336;
    assign _3354 = _3332 ? _3353 : _3350;
    assign _3066 = _3053 + _2434;
    assign _3062 = _3053 == _2761;
    assign _3063 = ~ _3062;
    assign _3060 = _940[6:6];
    assign _3064 = _3060 & _3063;
    assign _3067 = _3064 ? _3066 : _3053;
    assign _3057 = _940[6:6];
    assign _3058 = ~ _3057;
    assign _3055 = f_changed[6:6];
    assign _3054 = f_chg_now[6:6];
    assign _3056 = _3054 & _3055;
    assign _3059 = _3056 & _3058;
    assign _3069 = _3059 ? _2434 : _3067;
    assign _3050 = _455 == _1481;
    assign _3070 = _3050 ? _3069 : _3053;
    assign _104 = _3070;
    always @(posedge _433) begin
        if (_431)
            _3053 <= _1336;
        else
            _3053 <= _104;
    end
    assign _3344 = _940[6:6];
    assign _3346 = _3344 ? _3053 : _1336;
    assign _3087 = _3074 + _2434;
    assign _3083 = _3074 == _2761;
    assign _3084 = ~ _3083;
    assign _3081 = _940[7:7];
    assign _3085 = _3081 & _3084;
    assign _3088 = _3085 ? _3087 : _3074;
    assign _3078 = _940[7:7];
    assign _3079 = ~ _3078;
    assign _3076 = f_changed[7:7];
    assign _3075 = f_chg_now[7:7];
    assign _3077 = _3075 & _3076;
    assign _3080 = _3077 & _3079;
    assign _3090 = _3080 ? _2434 : _3088;
    assign _3071 = _455 == _1481;
    assign _3091 = _3071 ? _3090 : _3074;
    assign _105 = _3091;
    always @(posedge _433) begin
        if (_431)
            _3074 <= _1336;
        else
            _3074 <= _105;
    end
    assign _3341 = _940[7:7];
    assign _3343 = _3341 ? _3074 : _1336;
    assign _3347 = _3335 ? _3346 : _3343;
    assign _3355 = _3334 ? _3354 : _3347;
    assign _3371 = _3331 ? _3370 : _3355;
    assign _3336 = _969[7:7];
    assign _3335 = _969[6:6];
    assign _3337 = _3335 | _3336;
    assign _3333 = _969[5:5];
    assign _3332 = _969[4:4];
    assign _3334 = _3332 | _3333;
    assign _3338 = _3334 | _3337;
    assign _3329 = _969[3:3];
    assign _3328 = _969[2:2];
    assign _3330 = _3328 | _3329;
    assign _3326 = _969[1:1];
    assign _3325 = _969[0:0];
    assign _3327 = _3325 | _3326;
    assign _3331 = _3327 | _3330;
    assign _3339 = _3331 | _3338;
    assign _3372 = _3339 ? _3371 : _1336;
    assign _3109 = _3096 + _2434;
    assign _3105 = _3096 == _2761;
    assign _3106 = ~ _3105;
    assign _3103 = f_changed[0:0];
    assign _3107 = _3103 & _3106;
    assign _3110 = _3107 ? _3109 : _3096;
    assign _3100 = f_changed[0:0];
    assign _3101 = ~ _3100;
    assign _3099 = f_chg_now[0:0];
    assign _3102 = _3099 & _3101;
    assign _3112 = _3102 ? _2434 : _3110;
    assign _3093 = _455 == _1482;
    assign _3098 = _3093 ? _1336 : _3096;
    assign _3092 = _455 == _1481;
    assign _3113 = _3092 ? _3112 : _3098;
    assign _106 = _3113;
    always @(posedge _433) begin
        if (_431)
            _3096 <= _1336;
        else
            _3096 <= _106;
    end
    assign _3314 = f_watch[0:0];
    assign _3313 = f_changed[0:0];
    assign _3315 = _3313 & _3314;
    assign _3317 = _3315 ? _3096 : _1336;
    assign _3131 = _3118 + _2434;
    assign _3127 = _3118 == _2761;
    assign _3128 = ~ _3127;
    assign _3125 = f_changed[1:1];
    assign _3129 = _3125 & _3128;
    assign _3132 = _3129 ? _3131 : _3118;
    assign _3122 = f_changed[1:1];
    assign _3123 = ~ _3122;
    assign _3121 = f_chg_now[1:1];
    assign _3124 = _3121 & _3123;
    assign _3134 = _3124 ? _2434 : _3132;
    assign _3115 = _455 == _1482;
    assign _3120 = _3115 ? _1336 : _3118;
    assign _3114 = _455 == _1481;
    assign _3135 = _3114 ? _3134 : _3120;
    assign _107 = _3135;
    always @(posedge _433) begin
        if (_431)
            _3118 <= _1336;
        else
            _3118 <= _107;
    end
    assign _3309 = f_watch[1:1];
    assign _3308 = f_changed[1:1];
    assign _3310 = _3308 & _3309;
    assign _3312 = _3310 ? _3118 : _1336;
    assign _3318 = _3312 < _3317;
    assign _3319 = _3318 ? _3317 : _3312;
    assign _3153 = _3140 + _2434;
    assign _3149 = _3140 == _2761;
    assign _3150 = ~ _3149;
    assign _3147 = f_changed[2:2];
    assign _3151 = _3147 & _3150;
    assign _3154 = _3151 ? _3153 : _3140;
    assign _3144 = f_changed[2:2];
    assign _3145 = ~ _3144;
    assign _3143 = f_chg_now[2:2];
    assign _3146 = _3143 & _3145;
    assign _3156 = _3146 ? _2434 : _3154;
    assign _3137 = _455 == _1482;
    assign _3142 = _3137 ? _1336 : _3140;
    assign _3136 = _455 == _1481;
    assign _3157 = _3136 ? _3156 : _3142;
    assign _108 = _3157;
    always @(posedge _433) begin
        if (_431)
            _3140 <= _1336;
        else
            _3140 <= _108;
    end
    assign _3302 = f_watch[2:2];
    assign _3301 = f_changed[2:2];
    assign _3303 = _3301 & _3302;
    assign _3305 = _3303 ? _3140 : _1336;
    assign _3175 = _3162 + _2434;
    assign _3171 = _3162 == _2761;
    assign _3172 = ~ _3171;
    assign _3169 = f_changed[3:3];
    assign _3173 = _3169 & _3172;
    assign _3176 = _3173 ? _3175 : _3162;
    assign _3166 = f_changed[3:3];
    assign _3167 = ~ _3166;
    assign _3165 = f_chg_now[3:3];
    assign _3168 = _3165 & _3167;
    assign _3178 = _3168 ? _2434 : _3176;
    assign _3159 = _455 == _1482;
    assign _3164 = _3159 ? _1336 : _3162;
    assign _3158 = _455 == _1481;
    assign _3179 = _3158 ? _3178 : _3164;
    assign _109 = _3179;
    always @(posedge _433) begin
        if (_431)
            _3162 <= _1336;
        else
            _3162 <= _109;
    end
    assign _3297 = f_watch[3:3];
    assign _3296 = f_changed[3:3];
    assign _3298 = _3296 & _3297;
    assign _3300 = _3298 ? _3162 : _1336;
    assign _3306 = _3300 < _3305;
    assign _3307 = _3306 ? _3305 : _3300;
    assign _3320 = _3307 < _3319;
    assign _3321 = _3320 ? _3319 : _3307;
    assign _3197 = _3184 + _2434;
    assign _3193 = _3184 == _2761;
    assign _3194 = ~ _3193;
    assign _3191 = f_changed[4:4];
    assign _3195 = _3191 & _3194;
    assign _3198 = _3195 ? _3197 : _3184;
    assign _3188 = f_changed[4:4];
    assign _3189 = ~ _3188;
    assign _3187 = f_chg_now[4:4];
    assign _3190 = _3187 & _3189;
    assign _3200 = _3190 ? _2434 : _3198;
    assign _3181 = _455 == _1482;
    assign _3186 = _3181 ? _1336 : _3184;
    assign _3180 = _455 == _1481;
    assign _3201 = _3180 ? _3200 : _3186;
    assign _110 = _3201;
    always @(posedge _433) begin
        if (_431)
            _3184 <= _1336;
        else
            _3184 <= _110;
    end
    assign _3288 = f_watch[4:4];
    assign _3287 = f_changed[4:4];
    assign _3289 = _3287 & _3288;
    assign _3291 = _3289 ? _3184 : _1336;
    assign _3219 = _3206 + _2434;
    assign _3215 = _3206 == _2761;
    assign _3216 = ~ _3215;
    assign _3213 = f_changed[5:5];
    assign _3217 = _3213 & _3216;
    assign _3220 = _3217 ? _3219 : _3206;
    assign _3210 = f_changed[5:5];
    assign _3211 = ~ _3210;
    assign _3209 = f_chg_now[5:5];
    assign _3212 = _3209 & _3211;
    assign _3222 = _3212 ? _2434 : _3220;
    assign _3203 = _455 == _1482;
    assign _3208 = _3203 ? _1336 : _3206;
    assign _3202 = _455 == _1481;
    assign _3223 = _3202 ? _3222 : _3208;
    assign _111 = _3223;
    always @(posedge _433) begin
        if (_431)
            _3206 <= _1336;
        else
            _3206 <= _111;
    end
    assign _3283 = f_watch[5:5];
    assign _3282 = f_changed[5:5];
    assign _3284 = _3282 & _3283;
    assign _3286 = _3284 ? _3206 : _1336;
    assign _3292 = _3286 < _3291;
    assign _3293 = _3292 ? _3291 : _3286;
    assign _3241 = _3228 + _2434;
    assign _3237 = _3228 == _2761;
    assign _3238 = ~ _3237;
    assign _3235 = f_changed[6:6];
    assign _3239 = _3235 & _3238;
    assign _3242 = _3239 ? _3241 : _3228;
    assign _3232 = f_changed[6:6];
    assign _3233 = ~ _3232;
    assign _3231 = f_chg_now[6:6];
    assign _3234 = _3231 & _3233;
    assign _3244 = _3234 ? _2434 : _3242;
    assign _3225 = _455 == _1482;
    assign _3230 = _3225 ? _1336 : _3228;
    assign _3224 = _455 == _1481;
    assign _3245 = _3224 ? _3244 : _3230;
    assign _112 = _3245;
    always @(posedge _433) begin
        if (_431)
            _3228 <= _1336;
        else
            _3228 <= _112;
    end
    assign _3276 = f_watch[6:6];
    assign _3275 = f_changed[6:6];
    assign _3277 = _3275 & _3276;
    assign _3279 = _3277 ? _3228 : _1336;
    assign _3263 = _3250 + _2434;
    assign _3259 = _3250 == _2761;
    assign _3260 = ~ _3259;
    assign _3257 = f_changed[7:7];
    assign _3261 = _3257 & _3260;
    assign _3264 = _3261 ? _3263 : _3250;
    assign _3254 = f_changed[7:7];
    assign _3255 = ~ _3254;
    assign _3253 = f_chg_now[7:7];
    assign _3256 = _3253 & _3255;
    assign _3266 = _3256 ? _2434 : _3264;
    assign _3247 = _455 == _1482;
    assign _3252 = _3247 ? _1336 : _3250;
    assign _3246 = _455 == _1481;
    assign _3267 = _3246 ? _3266 : _3252;
    assign _113 = _3267;
    always @(posedge _433) begin
        if (_431)
            _3250 <= _1336;
        else
            _3250 <= _113;
    end
    assign _3271 = f_watch[7:7];
    assign _3270 = f_changed[7:7];
    assign _3272 = _3270 & _3271;
    assign _3274 = _3272 ? _3250 : _1336;
    assign _3280 = _3274 < _3279;
    assign _3281 = _3280 ? _3279 : _3274;
    assign _3294 = _3281 < _3293;
    assign _3295 = _3294 ? _3293 : _3281;
    assign _3322 = _3295 < _3321;
    assign _3323 = _3322 ? _3321 : _3295;
    assign _3324 = f_unexp_now ? _3323 : _1336;
    assign _3373 = f_amb_now ? _3372 : _3324;
    assign _3268 = ts_reg[2:0];
    assign _3374 = _3268 < _3373;
    assign _3376 = _3374 ? ts_hi_m1 : _3375;
    assign _3378 = { _3376,
                     _3377 };
    assign _3382 = { _3378,
                     _1465,
                     _3381,
                     _478 };
    always @(posedge _433) begin
        if (_431)
            _3385 <= _3447;
        else
            _3385 <= _3382;
    end
    assign _114 = _3385;
    always @(posedge _433) begin
        if (_431)
            _3409 <= _3447;
        else
            if (_3408)
                _3409 <= _114;
    end
    assign _3402 = _3400 + _2434;
    assign _3392 = _115 + _2254;
    assign _3390 = _115 - _2254;
    assign _3393 = _2904 ? _3392 : _3390;
    assign _2637 = _115 == _2219;
    assign _2903 = ~ _2637;
    assign _2904 = _232 & _2903;
    assign _3388 = _2904 ^ _3387;
    assign _3394 = _3388 ? _3393 : _115;
    always @(posedge _433) begin
        if (_431)
            _3397 <= _2259;
        else
            _3397 <= _3394;
    end
    assign _115 = _3397;
    assign _2894 = _115 == _2259;
    assign _3386 = ~ _2894;
    assign _117 = host_vlog_pop;
    assign _3387 = _117 & _3386;
    assign _3403 = _3387 ? _3402 : _3400;
    assign _118 = _3403;
    always @(posedge _433) begin
        if (_431)
            _3400 <= _1336;
        else
            _3400 <= _118;
    end
    always @* begin
        case (_3400)
        0:
            _3452 <= _3409;
        1:
            _3452 <= _3415;
        2:
            _3452 <= _3421;
        3:
            _3452 <= _3427;
        4:
            _3452 <= _3433;
        5:
            _3452 <= _3439;
        6:
            _3452 <= _3445;
        default:
            _3452 <= _3451;
        endcase
    end
    assign _3664 = 5'b11111;
    assign _3665 = _121 == _3664;
    assign _3666 = _3458 & _3665;
    always @(posedge _433) begin
        if (_431)
            _3667 <= _1490;
        else
            if (_3666)
                _3667 <= _236;
    end
    assign _3658 = 5'b11110;
    assign _3659 = _121 == _3658;
    assign _3660 = _3458 & _3659;
    always @(posedge _433) begin
        if (_431)
            _3661 <= _1490;
        else
            if (_3660)
                _3661 <= _236;
    end
    assign _3652 = 5'b11101;
    assign _3653 = _121 == _3652;
    assign _3654 = _3458 & _3653;
    always @(posedge _433) begin
        if (_431)
            _3655 <= _1490;
        else
            if (_3654)
                _3655 <= _236;
    end
    assign _3646 = 5'b11100;
    assign _3647 = _121 == _3646;
    assign _3648 = _3458 & _3647;
    always @(posedge _433) begin
        if (_431)
            _3649 <= _1490;
        else
            if (_3648)
                _3649 <= _236;
    end
    assign _3640 = 5'b11011;
    assign _3641 = _121 == _3640;
    assign _3642 = _3458 & _3641;
    always @(posedge _433) begin
        if (_431)
            _3643 <= _1490;
        else
            if (_3642)
                _3643 <= _236;
    end
    assign _3634 = 5'b11010;
    assign _3635 = _121 == _3634;
    assign _3636 = _3458 & _3635;
    always @(posedge _433) begin
        if (_431)
            _3637 <= _1490;
        else
            if (_3636)
                _3637 <= _236;
    end
    assign _3628 = 5'b11001;
    assign _3629 = _121 == _3628;
    assign _3630 = _3458 & _3629;
    always @(posedge _433) begin
        if (_431)
            _3631 <= _1490;
        else
            if (_3630)
                _3631 <= _236;
    end
    assign _3622 = 5'b11000;
    assign _3623 = _121 == _3622;
    assign _3624 = _3458 & _3623;
    always @(posedge _433) begin
        if (_431)
            _3625 <= _1490;
        else
            if (_3624)
                _3625 <= _236;
    end
    assign _3616 = 5'b10111;
    assign _3617 = _121 == _3616;
    assign _3618 = _3458 & _3617;
    always @(posedge _433) begin
        if (_431)
            _3619 <= _1490;
        else
            if (_3618)
                _3619 <= _236;
    end
    assign _3610 = 5'b10110;
    assign _3611 = _121 == _3610;
    assign _3612 = _3458 & _3611;
    always @(posedge _433) begin
        if (_431)
            _3613 <= _1490;
        else
            if (_3612)
                _3613 <= _236;
    end
    assign _3604 = 5'b10101;
    assign _3605 = _121 == _3604;
    assign _3606 = _3458 & _3605;
    always @(posedge _433) begin
        if (_431)
            _3607 <= _1490;
        else
            if (_3606)
                _3607 <= _236;
    end
    assign _3598 = 5'b10100;
    assign _3599 = _121 == _3598;
    assign _3600 = _3458 & _3599;
    always @(posedge _433) begin
        if (_431)
            _3601 <= _1490;
        else
            if (_3600)
                _3601 <= _236;
    end
    assign _3592 = 5'b10011;
    assign _3593 = _121 == _3592;
    assign _3594 = _3458 & _3593;
    always @(posedge _433) begin
        if (_431)
            _3595 <= _1490;
        else
            if (_3594)
                _3595 <= _236;
    end
    assign _3586 = 5'b10010;
    assign _3587 = _121 == _3586;
    assign _3588 = _3458 & _3587;
    always @(posedge _433) begin
        if (_431)
            _3589 <= _1490;
        else
            if (_3588)
                _3589 <= _236;
    end
    assign _3580 = 5'b10001;
    assign _3581 = _121 == _3580;
    assign _3582 = _3458 & _3581;
    always @(posedge _433) begin
        if (_431)
            _3583 <= _1490;
        else
            if (_3582)
                _3583 <= _236;
    end
    assign _3574 = 5'b10000;
    assign _3575 = _121 == _3574;
    assign _3576 = _3458 & _3575;
    always @(posedge _433) begin
        if (_431)
            _3577 <= _1490;
        else
            if (_3576)
                _3577 <= _236;
    end
    assign _3568 = 5'b01111;
    assign _3569 = _121 == _3568;
    assign _3570 = _3458 & _3569;
    always @(posedge _433) begin
        if (_431)
            _3571 <= _1490;
        else
            if (_3570)
                _3571 <= _236;
    end
    assign _3562 = 5'b01110;
    assign _3563 = _121 == _3562;
    assign _3564 = _3458 & _3563;
    always @(posedge _433) begin
        if (_431)
            _3565 <= _1490;
        else
            if (_3564)
                _3565 <= _236;
    end
    assign _3556 = 5'b01101;
    assign _3557 = _121 == _3556;
    assign _3558 = _3458 & _3557;
    always @(posedge _433) begin
        if (_431)
            _3559 <= _1490;
        else
            if (_3558)
                _3559 <= _236;
    end
    assign _3550 = 5'b01100;
    assign _3551 = _121 == _3550;
    assign _3552 = _3458 & _3551;
    always @(posedge _433) begin
        if (_431)
            _3553 <= _1490;
        else
            if (_3552)
                _3553 <= _236;
    end
    assign _3544 = 5'b01011;
    assign _3545 = _121 == _3544;
    assign _3546 = _3458 & _3545;
    always @(posedge _433) begin
        if (_431)
            _3547 <= _1490;
        else
            if (_3546)
                _3547 <= _236;
    end
    assign _3538 = 5'b01010;
    assign _3539 = _121 == _3538;
    assign _3540 = _3458 & _3539;
    always @(posedge _433) begin
        if (_431)
            _3541 <= _1490;
        else
            if (_3540)
                _3541 <= _236;
    end
    assign _3532 = 5'b01001;
    assign _3533 = _121 == _3532;
    assign _3534 = _3458 & _3533;
    always @(posedge _433) begin
        if (_431)
            _3535 <= _1490;
        else
            if (_3534)
                _3535 <= _236;
    end
    assign _3526 = 5'b01000;
    assign _3527 = _121 == _3526;
    assign _3528 = _3458 & _3527;
    always @(posedge _433) begin
        if (_431)
            _3529 <= _1490;
        else
            if (_3528)
                _3529 <= _236;
    end
    assign _3520 = 5'b00111;
    assign _3521 = _121 == _3520;
    assign _3522 = _3458 & _3521;
    always @(posedge _433) begin
        if (_431)
            _3523 <= _1490;
        else
            if (_3522)
                _3523 <= _236;
    end
    assign _3514 = 5'b00110;
    assign _3515 = _121 == _3514;
    assign _3516 = _3458 & _3515;
    always @(posedge _433) begin
        if (_431)
            _3517 <= _1490;
        else
            if (_3516)
                _3517 <= _236;
    end
    assign _3508 = 5'b00101;
    assign _3509 = _121 == _3508;
    assign _3510 = _3458 & _3509;
    always @(posedge _433) begin
        if (_431)
            _3511 <= _1490;
        else
            if (_3510)
                _3511 <= _236;
    end
    assign _3502 = 5'b00100;
    assign _3503 = _121 == _3502;
    assign _3504 = _3458 & _3503;
    always @(posedge _433) begin
        if (_431)
            _3505 <= _1490;
        else
            if (_3504)
                _3505 <= _236;
    end
    assign _3496 = 5'b00011;
    assign _3497 = _121 == _3496;
    assign _3498 = _3458 & _3497;
    always @(posedge _433) begin
        if (_431)
            _3499 <= _1490;
        else
            if (_3498)
                _3499 <= _236;
    end
    assign _3490 = 5'b00010;
    assign _3491 = _121 == _3490;
    assign _3492 = _3458 & _3491;
    always @(posedge _433) begin
        if (_431)
            _3493 <= _1490;
        else
            if (_3492)
                _3493 <= _236;
    end
    assign _3485 = _121 == _2883;
    assign _3486 = _3458 & _3485;
    always @(posedge _433) begin
        if (_431)
            _3487 <= _1490;
        else
            if (_3486)
                _3487 <= _236;
    end
    assign _3465 = f_rx_rc[4:0];
    assign _3466 = _3464 + _3465;
    assign _3460 = _121 + _2883;
    assign _3461 = _3458 ? _3460 : _121;
    assign _3467 = _233 ? _3466 : _3461;
    always @(posedge _433) begin
        if (_431)
            _3470 <= _2881;
        else
            _3470 <= _3467;
    end
    assign _121 = _3470;
    assign _3479 = _121 == _2881;
    assign _3480 = _3458 & _3479;
    always @(posedge _433) begin
        if (_431)
            _3481 <= _1490;
        else
            if (_3480)
                _3481 <= _236;
    end
    assign _3474 = _3464 + _2883;
    assign _3475 = _3472 ? _3474 : _3464;
    assign _122 = _3475;
    always @(posedge _433) begin
        if (_431)
            _3464 <= _2881;
        else
            _3464 <= _122;
    end
    always @* begin
        case (_3464)
        0:
            _3668 <= _3481;
        1:
            _3668 <= _3487;
        2:
            _3668 <= _3493;
        3:
            _3668 <= _3499;
        4:
            _3668 <= _3505;
        5:
            _3668 <= _3511;
        6:
            _3668 <= _3517;
        7:
            _3668 <= _3523;
        8:
            _3668 <= _3529;
        9:
            _3668 <= _3535;
        10:
            _3668 <= _3541;
        11:
            _3668 <= _3547;
        12:
            _3668 <= _3553;
        13:
            _3668 <= _3559;
        14:
            _3668 <= _3565;
        15:
            _3668 <= _3571;
        16:
            _3668 <= _3577;
        17:
            _3668 <= _3583;
        18:
            _3668 <= _3589;
        19:
            _3668 <= _3595;
        20:
            _3668 <= _3601;
        21:
            _3668 <= _3607;
        22:
            _3668 <= _3613;
        23:
            _3668 <= _3619;
        24:
            _3668 <= _3625;
        25:
            _3668 <= _3631;
        26:
            _3668 <= _3637;
        27:
            _3668 <= _3643;
        28:
            _3668 <= _3649;
        29:
            _3668 <= _3655;
        30:
            _3668 <= _3661;
        default:
            _3668 <= _3667;
        endcase
    end
    assign _3669 = 32'b00000000000000000000000000000001;
    assign _3670 = ts_reg + _3669;
    assign _126 = _3670;
    always @(posedge _433) begin
        if (_431)
            ts_reg <= _2901;
        else
            ts_reg <= _126;
    end
    assign _3672 = 2'b00;
    assign _3379 = { _2858,
                     f_unexp_now };
    assign _3381 = f_amb_now ? _3672 : _3379;
    always @(posedge _433) begin
        if (_431)
            _3673 <= _3672;
        else
            _3673 <= _3381;
    end
    always @(posedge _433) begin
        if (_431)
            _3676 <= _1328;
        else
            _3676 <= f_viol_now;
    end
    always @(posedge _433) begin
        if (_431)
            _3679 <= _3672;
        else
            _3679 <= f_winner;
    end
    always @(posedge _433) begin
        if (_431)
            _3682 <= _1328;
        else
            _3682 <= _1457;
    end
    assign _3683 = _562[60:60];
    assign _3684 = f_in_eval & _3683;
    assign _3685 = ~ _1515;
    assign _3832 = _139 & _3831;
    assign _3833 = ~ _3832;
    assign _3707 = _562[23:16];
    assign _3705 = _963[86:79];
    assign _3704 = _957[86:79];
    assign _3703 = _951[86:79];
    assign _3702 = _471[86:79];
    always @* begin
        case (f_winner)
        0:
            _3706 <= _3702;
        1:
            _3706 <= _3703;
        2:
            _3706 <= _3704;
        default:
            _3706 <= _3705;
        endcase
    end
    assign _3708 = f_entry_now ? _3707 : _3706;
    assign _3709 = _3708 & f_a_mask;
    assign _3700 = ~ f_a_mask;
    assign _3701 = f_poe & _3700;
    assign _3710 = _3701 | _3709;
    assign _3750 = _3710 | _3749;
    assign _3751 = _3689 ? _3750 : f_poe;
    assign _3753 = _440 ? _1490 : _3751;
    assign _3755 = _2796 ? _1490 : _3753;
    assign _136 = _3755;
    always @(posedge _433) begin
        if (_431)
            f_poe <= _1490;
        else
            f_poe <= _136;
    end
    assign _3834 = f_poe & _3833;
    assign _139 = host_open_drain;
    assign _6099 = ~ _139;
    assign _3829 = f_lane1_out & _3823;
    assign _3828 = ~ f_lane1_out;
    assign _3826 = ~ f_lane0_out;
    assign _3827 = _3826 & _3823;
    assign _3825 = f_lane0_out & _3823;
    assign _3824 = ~ f_lane0_out;
    assign _3823 = f_pout[0:0];
    assign _3822 = _450[2:0];
    always @* begin
        case (_3822)
        0:
            _3830 <= _3823;
        1:
            _3830 <= f_lane0_out;
        2:
            _3830 <= _3824;
        3:
            _3830 <= _3825;
        4:
            _3830 <= _3827;
        5:
            _3830 <= f_lane1_out;
        6:
            _3830 <= _3828;
        default:
            _3830 <= _3829;
        endcase
    end
    assign _3820 = f_lane1_out & _3814;
    assign _3819 = ~ f_lane1_out;
    assign _3817 = ~ f_lane0_out;
    assign _3818 = _3817 & _3814;
    assign _3816 = f_lane0_out & _3814;
    assign _3815 = ~ f_lane0_out;
    assign _3814 = f_pout[1:1];
    assign _3813 = _450[5:3];
    always @* begin
        case (_3813)
        0:
            _3821 <= _3814;
        1:
            _3821 <= f_lane0_out;
        2:
            _3821 <= _3815;
        3:
            _3821 <= _3816;
        4:
            _3821 <= _3818;
        5:
            _3821 <= f_lane1_out;
        6:
            _3821 <= _3819;
        default:
            _3821 <= _3820;
        endcase
    end
    assign _3811 = f_lane1_out & _3805;
    assign _3810 = ~ f_lane1_out;
    assign _3808 = ~ f_lane0_out;
    assign _3809 = _3808 & _3805;
    assign _3807 = f_lane0_out & _3805;
    assign _3806 = ~ f_lane0_out;
    assign _3805 = f_pout[2:2];
    assign _3804 = _450[8:6];
    always @* begin
        case (_3804)
        0:
            _3812 <= _3805;
        1:
            _3812 <= f_lane0_out;
        2:
            _3812 <= _3806;
        3:
            _3812 <= _3807;
        4:
            _3812 <= _3809;
        5:
            _3812 <= f_lane1_out;
        6:
            _3812 <= _3810;
        default:
            _3812 <= _3811;
        endcase
    end
    assign _3802 = f_lane1_out & _3796;
    assign _3801 = ~ f_lane1_out;
    assign _3799 = ~ f_lane0_out;
    assign _3800 = _3799 & _3796;
    assign _3798 = f_lane0_out & _3796;
    assign _3797 = ~ f_lane0_out;
    assign _3796 = f_pout[3:3];
    assign _3795 = _450[11:9];
    always @* begin
        case (_3795)
        0:
            _3803 <= _3796;
        1:
            _3803 <= f_lane0_out;
        2:
            _3803 <= _3797;
        3:
            _3803 <= _3798;
        4:
            _3803 <= _3800;
        5:
            _3803 <= f_lane1_out;
        6:
            _3803 <= _3801;
        default:
            _3803 <= _3802;
        endcase
    end
    assign _3793 = f_lane1_out & _3787;
    assign _3792 = ~ f_lane1_out;
    assign _3790 = ~ f_lane0_out;
    assign _3791 = _3790 & _3787;
    assign _3789 = f_lane0_out & _3787;
    assign _3788 = ~ f_lane0_out;
    assign _3787 = f_pout[4:4];
    assign _3786 = _450[14:12];
    always @* begin
        case (_3786)
        0:
            _3794 <= _3787;
        1:
            _3794 <= f_lane0_out;
        2:
            _3794 <= _3788;
        3:
            _3794 <= _3789;
        4:
            _3794 <= _3791;
        5:
            _3794 <= f_lane1_out;
        6:
            _3794 <= _3792;
        default:
            _3794 <= _3793;
        endcase
    end
    assign _3784 = f_lane1_out & _3778;
    assign _3783 = ~ f_lane1_out;
    assign _3781 = ~ f_lane0_out;
    assign _3782 = _3781 & _3778;
    assign _3780 = f_lane0_out & _3778;
    assign _3779 = ~ f_lane0_out;
    assign _3778 = f_pout[5:5];
    assign _3777 = _450[17:15];
    always @* begin
        case (_3777)
        0:
            _3785 <= _3778;
        1:
            _3785 <= f_lane0_out;
        2:
            _3785 <= _3779;
        3:
            _3785 <= _3780;
        4:
            _3785 <= _3782;
        5:
            _3785 <= f_lane1_out;
        6:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign _3775 = f_lane1_out & _3769;
    assign _3774 = ~ f_lane1_out;
    assign _3772 = ~ f_lane0_out;
    assign _3773 = _3772 & _3769;
    assign _3771 = f_lane0_out & _3769;
    assign _3770 = ~ f_lane0_out;
    assign _3769 = f_pout[6:6];
    assign _3768 = _450[20:18];
    always @* begin
        case (_3768)
        0:
            _3776 <= _3769;
        1:
            _3776 <= f_lane0_out;
        2:
            _3776 <= _3770;
        3:
            _3776 <= _3771;
        4:
            _3776 <= _3773;
        5:
            _3776 <= f_lane1_out;
        6:
            _3776 <= _3774;
        default:
            _3776 <= _3775;
        endcase
    end
    assign _3766 = f_lane1_out & _3760;
    assign _3765 = ~ f_lane1_out;
    assign _3763 = ~ f_lane0_out;
    assign _3764 = _3763 & _3760;
    assign _3762 = f_lane0_out & _3760;
    assign _3761 = ~ f_lane0_out;
    assign _6090 = _6089[3:0];
    assign _6092 = { _6090,
                     _2259 };
    assign _6086 = _6085[5:0];
    assign _6088 = { _6086,
                     _3672 };
    assign _6082 = f_tx_sr[6:0];
    assign _6084 = { _6082,
                     _1328 };
    assign _6081 = f_w_tx_pin[0:0];
    assign _6085 = _6081 ? _6084 : f_tx_sr;
    assign _6080 = f_w_tx_pin[1:1];
    assign _6089 = _6080 ? _6088 : _6085;
    assign _6079 = f_w_tx_pin[2:2];
    assign _6093 = _6079 ? _6092 : _6089;
    assign _6094 = _6093 & _3749;
    assign _3745 = _3744[3:0];
    assign _3747 = { _3745,
                     _2259 };
    assign _3741 = _3740[5:0];
    assign _3743 = { _3741,
                     _3672 };
    assign _3737 = _3736[6:0];
    assign _3739 = { _3737,
                     _1328 };
    assign _3734 = 8'b00001111;
    assign _3733 = 8'b00000011;
    always @* begin
        case (_3731)
        0:
            _3736 <= _2532;
        1:
            _3736 <= _3733;
        2:
            _3736 <= _3734;
        default:
            _3736 <= _1488;
        endcase
    end
    assign _3726 = f_w_tx_pin[0:0];
    assign _3740 = _3726 ? _3739 : _3736;
    assign _3725 = f_w_tx_pin[1:1];
    assign _3744 = _3725 ? _3743 : _3740;
    assign _3724 = f_w_tx_pin[2:2];
    assign _3748 = _3724 ? _3747 : _3744;
    assign _3711 = ~ f_entry_now;
    assign f_a_tx_en = _3711 & _3716;
    assign _3749 = f_a_tx_en ? _3748 : _1490;
    assign _6077 = ~ _3749;
    assign _6073 = _562[15:8];
    assign _6071 = _963[78:71];
    assign _6070 = _957[78:71];
    assign _6069 = _951[78:71];
    assign _6068 = _471[78:71];
    always @* begin
        case (f_winner)
        0:
            _6072 <= _6068;
        1:
            _6072 <= _6069;
        2:
            _6072 <= _6070;
        default:
            _6072 <= _6071;
        endcase
    end
    assign _6074 = f_entry_now ? _6073 : _6072;
    assign _6075 = _6074 & f_a_mask;
    assign _3698 = _562[7:0];
    assign _3696 = _963[70:63];
    assign _3695 = _957[70:63];
    assign _3694 = _951[70:63];
    assign _3693 = _471[70:63];
    always @* begin
        case (f_winner)
        0:
            _3697 <= _3693;
        1:
            _3697 <= _3694;
        2:
            _3697 <= _3695;
        default:
            _3697 <= _3696;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3698 : _3697;
    assign _6066 = ~ f_a_mask;
    assign _6067 = f_pout & _6066;
    assign _6076 = _6067 | _6075;
    assign _6078 = _6076 & _6077;
    assign _6095 = _6078 | _6094;
    assign _3687 = _892 == _3672;
    assign f_drive = _3687 | _894;
    assign _3689 = f_act_en & f_drive;
    assign _6096 = _3689 ? _6095 : f_pout;
    assign _2744 = { gnd,
                     _149 };
    assign _2745 = _2744 < _1538;
    assign _2742 = { gnd,
                     _147 };
    assign _2743 = _2742 < _1538;
    assign _2746 = _2743 & _2745;
    assign _141 = host_crc_expect;
    assign _6059 = 32'b11111111111111111111111111111111;
    assign _3946 = 32'b11101101101110001000001100100000;
    assign _3944 = _3938[31:1];
    assign _3945 = { _1328,
                     _3944 };
    assign _3947 = _3945 ^ _3946;
    assign _3941 = _3938[31:1];
    assign _3942 = { _1328,
                     _3941 };
    assign _3934 = _3928[31:1];
    assign _3935 = { _1328,
                     _3934 };
    assign _3937 = _3935 ^ _3946;
    assign _3931 = _3928[31:1];
    assign _3932 = { _1328,
                     _3931 };
    assign _3924 = _3918[31:1];
    assign _3925 = { _1328,
                     _3924 };
    assign _3927 = _3925 ^ _3946;
    assign _3921 = _3918[31:1];
    assign _3922 = { _1328,
                     _3921 };
    assign _3914 = _3908[31:1];
    assign _3915 = { _1328,
                     _3914 };
    assign _3917 = _3915 ^ _3946;
    assign _3911 = _3908[31:1];
    assign _3912 = { _1328,
                     _3911 };
    assign _3904 = _3898[31:1];
    assign _3905 = { _1328,
                     _3904 };
    assign _3907 = _3905 ^ _3946;
    assign _3901 = _3898[31:1];
    assign _3902 = { _1328,
                     _3901 };
    assign _3894 = _3888[31:1];
    assign _3895 = { _1328,
                     _3894 };
    assign _3897 = _3895 ^ _3946;
    assign _3891 = _3888[31:1];
    assign _3892 = { _1328,
                     _3891 };
    assign _3884 = _3878[31:1];
    assign _3885 = { _1328,
                     _3884 };
    assign _3887 = _3885 ^ _3946;
    assign _3881 = _3878[31:1];
    assign _3882 = { _1328,
                     _3881 };
    assign _3874 = _3868[31:1];
    assign _3875 = { _1328,
                     _3874 };
    assign _3877 = _3875 ^ _3946;
    assign _3871 = _3868[31:1];
    assign _3872 = { _1328,
                     _3871 };
    assign _3865 = _426[127:120];
    assign _3864 = _426[119:112];
    assign _3863 = _426[111:104];
    assign _3862 = _426[103:96];
    assign _3861 = _426[95:88];
    assign _3860 = _426[87:80];
    assign _3859 = _426[79:72];
    assign _3858 = _426[71:64];
    assign _3857 = _426[63:56];
    assign _3856 = _426[55:48];
    assign _3855 = _426[47:40];
    assign _3854 = _426[39:32];
    assign _3853 = _426[31:24];
    assign _3852 = _426[23:16];
    assign _3851 = _426[15:8];
    assign _3850 = _426[7:0];
    assign _3847 = 13'b0000000000001;
    assign _3848 = f_sw_cnt - _3847;
    assign _3849 = _3848[3:0];
    always @* begin
        case (_3849)
        0:
            _3866 <= _3850;
        1:
            _3866 <= _3851;
        2:
            _3866 <= _3852;
        3:
            _3866 <= _3853;
        4:
            _3866 <= _3854;
        5:
            _3866 <= _3855;
        6:
            _3866 <= _3856;
        7:
            _3866 <= _3857;
        8:
            _3866 <= _3858;
        9:
            _3866 <= _3859;
        10:
            _3866 <= _3860;
        11:
            _3866 <= _3861;
        12:
            _3866 <= _3862;
        13:
            _3866 <= _3863;
        14:
            _3866 <= _3864;
        default:
            _3866 <= _3865;
        endcase
    end
    assign _3846 = 24'b000000000000000000000000;
    assign _3867 = { _3846,
                     _3866 };
    assign _3844 = f_sw_cnt == _1343;
    assign _3845 = ~ _3844;
    assign _3949 = _3845 ? _3948 : _3842;
    assign _3842 = _3837 ? _6059 : _3840;
    assign _3950 = f_sweeping ? _3949 : _3842;
    assign _142 = _3950;
    always @(posedge _433) begin
        if (_431)
            _3840 <= _6059;
        else
            _3840 <= _142;
    end
    assign _3868 = _3840 ^ _3867;
    assign _3869 = _3868[0:0];
    assign _3878 = _3869 ? _3877 : _3872;
    assign _3879 = _3878[0:0];
    assign _3888 = _3879 ? _3887 : _3882;
    assign _3889 = _3888[0:0];
    assign _3898 = _3889 ? _3897 : _3892;
    assign _3899 = _3898[0:0];
    assign _3908 = _3899 ? _3907 : _3902;
    assign _3909 = _3908[0:0];
    assign _3918 = _3909 ? _3917 : _3912;
    assign _3919 = _3918[0:0];
    assign _3928 = _3919 ? _3927 : _3922;
    assign _3929 = _3928[0:0];
    assign _3938 = _3929 ? _3937 : _3932;
    assign _3939 = _3938[0:0];
    assign _3948 = _3939 ? _3947 : _3942;
    assign _6060 = _3948 ^ _6059;
    assign f_sw_match = _6060 == _141;
    assign _6062 = f_sw_last ? f_sw_match : _6058;
    assign _6064 = _6046 ? _1328 : _6062;
    assign _6053 = f_store_we | _145;
    assign _6054 = _6053 | f_spec_we;
    assign _6056 = _6054 ? _1328 : f_image_valid;
    assign _6058 = _3837 ? _1328 : _6056;
    assign _3954 = f_sw_cnt + _3847;
    assign _3952 = _3837 ? _1343 : f_sw_cnt;
    assign _3955 = f_sweeping ? _3954 : _3952;
    assign _143 = _3955;
    always @(posedge _433) begin
        if (_431)
            f_sw_cnt <= _1343;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1540;
    assign _6049 = f_sw_last ? _1328 : _6042;
    assign _145 = host_crc_expect_we;
    assign _6043 = _447 | _334;
    assign _6044 = _6043 | _145;
    assign _6045 = _6044 | f_spec_we;
    assign _6046 = f_sweeping & _6045;
    assign _6051 = _6046 ? _1328 : _6049;
    assign _3836 = ~ f_sweeping;
    assign _6035 = f_entry_now ? _1482 : _455;
    assign _6031 = _3971 ? _1481 : _455;
    assign _2870 = 2'b11;
    assign _6022 = f_policy == _2870;
    assign _6024 = _6022 ? _3672 : _455;
    assign _6021 = f_policy == _1482;
    assign _6026 = _6021 ? _1481 : _6024;
    assign _6020 = f_policy == _3672;
    assign _6028 = _6020 ? _3672 : _6026;
    assign _6029 = f_viol_now ? _6028 : _455;
    assign _1452 = f_chgmask3 & f_multi_eff;
    assign _1454 = _1452 == _1490;
    assign _1445 = _1400 == _1325;
    assign _1440 = 16'b0000000000000000;
    assign _1441 = _1400 == _1440;
    assign _1442 = _1441 & _1422;
    assign _1439 = _1376 == _1396;
    assign _1443 = _1439 | _1442;
    assign _1446 = _1375 ? _1445 : _1443;
    assign _1436 = _921[3:0];
    assign _1438 = _1436 == _2259;
    assign _1447 = _1438 | _1446;
    assign _1434 = _1400 == _1325;
    assign _1430 = _1400 == _1440;
    assign _1431 = _1430 & _1422;
    assign _1428 = _1376 == _1396;
    assign _1432 = _1428 | _1431;
    assign _1435 = _1375 ? _1434 : _1432;
    assign _1426 = _1387 == _1325;
    assign _1421 = { _1343,
                     f_adjage3 };
    assign _1422 = _1373 < _1421;
    assign _1419 = _1387 == _1440;
    assign _1423 = _1419 & _1422;
    assign _1417 = _1376 == _1384;
    assign _1424 = _1417 | _1423;
    assign _1427 = _1375 ? _1426 : _1424;
    assign _1416 = _963[104:103];
    always @* begin
        case (_1416)
        0:
            _1448 <= vdd;
        1:
            _1448 <= _1427;
        2:
            _1448 <= _1435;
        default:
            _1448 <= _1447;
        endcase
    end
    assign _1415 = ~ _894;
    assign _1449 = _1415 | _1448;
    assign _1408 = _963[62:62];
    assign _1407 = _1405 == _2259;
    assign _1409 = _1407 & _1408;
    assign _1410 = _1409 & f_tx_last;
    assign _1411 = ~ _1410;
    assign _1405 = _963[61:58];
    always @* begin
        case (_1405)
        0:
            _1412 <= _1411;
        1:
            _1412 <= _820;
        2:
            _1412 <= _824;
        3:
            _1412 <= _828;
        4:
            _1412 <= f_tx_empty;
        5:
            _1412 <= _832;
        6:
            _1412 <= f_flag6;
        7:
            _1412 <= _850;
        8:
            _1412 <= _855;
        9:
            _1412 <= _858;
        10:
            _1412 <= _861;
        11:
            _1412 <= _864;
        12:
            _1412 <= _869;
        13:
            _1412 <= _872;
        14:
            _1412 <= _883;
        default:
            _1412 <= _886;
        endcase
    end
    assign _1413 = _1412 ^ _1408;
    assign _1400 = _963[57:42];
    assign _1402 = _1400 == _1325;
    assign _1395 = 17'b00000000000000000;
    assign _1391 = _1273[57:42];
    assign _1392 = { gnd,
                     _1391 };
    assign _1393 = _1392 + _1380;
    always @(posedge _433) begin
        if (_431)
            _1396 <= _1395;
        else
            _1396 <= _1393;
    end
    assign _1397 = _1396 < _1376;
    assign _1398 = ~ _1397;
    assign _1387 = _963[41:26];
    assign _1389 = _1387 == _1440;
    assign _1379 = 14'b00000000000000;
    assign _1380 = { _1379,
                     _1312 };
    assign _1377 = _1273[41:26];
    assign _1378 = { gnd,
                     _1377 };
    assign _1381 = _1378 + _1380;
    always @(posedge _433) begin
        if (_431)
            _1384 <= _1395;
        else
            _1384 <= _1381;
    end
    assign _1376 = { gnd,
                     _1373 };
    assign _1385 = _1376 < _1384;
    assign _1386 = ~ _1385;
    assign _1390 = _1386 | _1389;
    assign _1399 = _1390 & _1398;
    assign _1318 = _963[25:24];
    always @* begin
        case (_1318)
        0:
            _1373 <= f_clk0;
        1:
            _1373 <= _509;
        2:
            _1373 <= _512;
        default:
            _1373 <= _512;
        endcase
    end
    assign _1375 = _1373 == _1325;
    assign _1403 = _1375 ? _1402 : _1399;
    assign _1367 = f_changed_all & f_chgmask3;
    assign _1369 = _1367 == _1490;
    assign _1370 = ~ _1369;
    assign _1366 = f_chgmask3 == _1490;
    assign _1371 = _1366 | _1370;
    assign _1360 = _963[7:0];
    assign _1358 = _963[15:8];
    assign _1359 = _478 ^ _1358;
    assign _1361 = _1359 & _1360;
    assign _1363 = _1361 == _1490;
    assign _1364 = f_valid3 & _1363;
    assign _1372 = _1364 & _1371;
    assign _1404 = _1372 & _1403;
    assign _1414 = _1404 & _1413;
    assign _1450 = _1414 & _1449;
    assign _1451 = f_in_eval & _1450;
    assign _1455 = _1451 & _1454;
    assign f_fire3 = _1455 & _978;
    assign _943 = f_chgmask0 & f_multi_eff;
    assign _945 = _943 == _1490;
    assign _931 = _801 == _1325;
    assign _927 = _801 == _1440;
    assign _928 = _927 & _905;
    assign _925 = _517 == _797;
    assign _929 = _925 | _928;
    assign _932 = _515 ? _931 : _929;
    assign _922 = _921[3:0];
    assign _924 = _922 == _2259;
    assign _933 = _924 | _932;
    assign _917 = _801 == _1325;
    assign _913 = _801 == _1440;
    assign _914 = _913 & _905;
    assign _911 = _517 == _797;
    assign _915 = _911 | _914;
    assign _918 = _515 ? _917 : _915;
    assign _909 = _788 == _1325;
    assign _904 = { _1343,
                    f_adjage0 };
    assign _905 = _513 < _904;
    assign _899 = _788 == _1440;
    assign _906 = _899 & _905;
    assign _897 = _517 == _785;
    assign _907 = _897 | _906;
    assign _910 = _515 ? _909 : _907;
    assign _896 = _471[104:103];
    always @* begin
        case (_896)
        0:
            _934 <= vdd;
        1:
            _934 <= _910;
        2:
            _934 <= _918;
        default:
            _934 <= _933;
        endcase
    end
    assign _895 = ~ _894;
    assign _935 = _895 | _934;
    assign _809 = _471[62:62];
    assign _808 = _806 == _2259;
    assign _810 = _808 & _809;
    assign _814 = _810 & f_tx_last;
    assign _815 = ~ _814;
    assign _806 = _471[61:58];
    always @* begin
        case (_806)
        0:
            _887 <= _815;
        1:
            _887 <= _820;
        2:
            _887 <= _824;
        3:
            _887 <= _828;
        4:
            _887 <= f_tx_empty;
        5:
            _887 <= _832;
        6:
            _887 <= f_flag6;
        7:
            _887 <= _850;
        8:
            _887 <= _855;
        9:
            _887 <= _858;
        10:
            _887 <= _861;
        11:
            _887 <= _864;
        12:
            _887 <= _869;
        13:
            _887 <= _872;
        14:
            _887 <= _883;
        default:
            _887 <= _886;
        endcase
    end
    assign _888 = _887 ^ _809;
    assign _801 = _471[57:42];
    assign _803 = _801 == _1325;
    assign _792 = _540[57:42];
    assign _793 = { gnd,
                    _792 };
    assign _794 = _793 + _781;
    always @(posedge _433) begin
        if (_431)
            _797 <= _1395;
        else
            _797 <= _794;
    end
    assign _798 = _797 < _517;
    assign _799 = ~ _798;
    assign _788 = _471[41:26];
    assign _790 = _788 == _1440;
    assign _781 = { _1379,
                    _780 };
    assign _541 = _540[41:26];
    assign _542 = { gnd,
                    _541 };
    assign _782 = _542 + _781;
    always @(posedge _433) begin
        if (_431)
            _785 <= _1395;
        else
            _785 <= _782;
    end
    assign _517 = { gnd,
                    _513 };
    assign _786 = _517 < _785;
    assign _787 = ~ _786;
    assign _791 = _787 | _790;
    assign _800 = _791 & _799;
    assign _503 = _471[25:24];
    always @* begin
        case (_503)
        0:
            _513 <= f_clk0;
        1:
            _513 <= _509;
        2:
            _513 <= _512;
        default:
            _513 <= _512;
        endcase
    end
    assign _515 = _513 == _1325;
    assign _804 = _515 ? _803 : _800;
    assign _497 = f_changed_all & f_chgmask0;
    assign _499 = _497 == _1490;
    assign _500 = ~ _499;
    assign _488 = f_chgmask0 == _1490;
    assign _501 = _488 | _500;
    assign _481 = _471[7:0];
    assign _479 = _471[15:8];
    assign _480 = _478 ^ _479;
    assign _482 = _480 & _481;
    assign _484 = _482 == _1490;
    assign _459 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6005 = f_beat + _2434;
    assign _1464 = 6'b000000;
    assign _147 = host_start_loc;
    assign _3972 = _3971 ? _3969 : _1465;
    assign _149 = host_recover_loc;
    assign _3959 = _2796 ? _149 : _3958;
    assign _150 = _3959;
    always @(posedge _433) begin
        if (_431)
            _3958 <= _1464;
        else
            _3958 <= _150;
    end
    assign _3962 = f_policy == _1482;
    assign _3963 = _3962 ? _3958 : _1465;
    assign _3964 = f_viol_now ? _3963 : _1465;
    assign _3973 = _1457 ? _3972 : _3964;
    assign _3960 = _455 == _1482;
    assign _3974 = _3960 ? _3973 : _1465;
    assign _3975 = _2796 ? _147 : _3974;
    assign _151 = _3975;
    always @(posedge _433) begin
        if (_431)
            _1465 <= _1464;
        else
            _1465 <= _151;
    end
    assign _3968 = _963[110:105];
    assign _3967 = _957[110:105];
    assign _3966 = _951[110:105];
    assign _3965 = _471[110:105];
    always @* begin
        case (f_winner)
        0:
            _3969 <= _3965;
        1:
            _3969 <= _3966;
        2:
            _3969 <= _3967;
        default:
            _3969 <= _3968;
        endcase
    end
    assign _3970 = _3969 == _1465;
    assign _3971 = ~ _3970;
    assign _6001 = _3971 ? _1336 : f_beat;
    assign _5996 = f_policy == _1482;
    assign _5998 = _5996 ? _1336 : f_beat;
    assign _2861 = f_changed_all & f_watch;
    assign _2863 = _2861 == _1490;
    assign _2864 = ~ _2863;
    assign _2859 = ~ _1457;
    assign _2860 = f_in_eval & _2859;
    assign f_unexp_now = _2860 & _2864;
    assign _3979 = ~ f_amb_now;
    assign _3980 = _2858 & _3979;
    assign _3982 = _3980 ? _2718 : _3978;
    assign _3983 = _1457 ? _3978 : _3982;
    assign _3978 = f_act_en ? _1328 : _2856;
    assign _3976 = _455 == _1482;
    assign _3984 = _3976 ? _3983 : _3978;
    assign _152 = _3984;
    always @(posedge _433) begin
        if (_431)
            _2856 <= _1328;
        else
            _2856 <= _152;
    end
    assign _2857 = ~ _2856;
    assign _5990 = { _1343,
                     _5895 };
    assign _5986 = 16'b0000000000000001;
    assign _5987 = f_clk0 + _5986;
    assign _5983 = f_clk0 == _1325;
    assign _5984 = ~ _5983;
    assign _5985 = f_tick & _5984;
    assign _5988 = _5985 ? _5987 : f_clk0;
    assign _5881 = _562[26:24];
    assign _5879 = _963[93:91];
    assign _5878 = _957[93:91];
    assign _5877 = _951[93:91];
    assign _5876 = _471[93:91];
    assign _1261 = f_chgmask2 & f_multi_eff;
    assign _1263 = _1261 == _1490;
    assign _1254 = _1206 == _1325;
    assign _1250 = _1206 == _1440;
    assign _1251 = _1250 & _1231;
    assign _1248 = _1142 == _1202;
    assign _1252 = _1248 | _1251;
    assign _1255 = _1141 ? _1254 : _1252;
    assign _1245 = _921[3:0];
    assign _1247 = _1245 == _2259;
    assign _1256 = _1247 | _1255;
    assign _1243 = _1206 == _1325;
    assign _1239 = _1206 == _1440;
    assign _1240 = _1239 & _1231;
    assign _1237 = _1142 == _1202;
    assign _1241 = _1237 | _1240;
    assign _1244 = _1141 ? _1243 : _1241;
    assign _1235 = _1193 == _1325;
    assign _1230 = { _1343,
                     f_adjage2 };
    assign _1231 = _1139 < _1230;
    assign _1225 = _1193 == _1440;
    assign _1232 = _1225 & _1231;
    assign _1223 = _1142 == _1190;
    assign _1233 = _1223 | _1232;
    assign _1236 = _1141 ? _1235 : _1233;
    assign _1222 = _957[104:103];
    always @* begin
        case (_1222)
        0:
            _1257 <= vdd;
        1:
            _1257 <= _1236;
        2:
            _1257 <= _1244;
        default:
            _1257 <= _1256;
        endcase
    end
    assign _1221 = ~ _894;
    assign _1258 = _1221 | _1257;
    assign _1214 = _957[62:62];
    assign _1213 = _1211 == _2259;
    assign _1215 = _1213 & _1214;
    assign _1216 = _1215 & f_tx_last;
    assign _1217 = ~ _1216;
    assign _1211 = _957[61:58];
    always @* begin
        case (_1211)
        0:
            _1218 <= _1217;
        1:
            _1218 <= _820;
        2:
            _1218 <= _824;
        3:
            _1218 <= _828;
        4:
            _1218 <= f_tx_empty;
        5:
            _1218 <= _832;
        6:
            _1218 <= f_flag6;
        7:
            _1218 <= _850;
        8:
            _1218 <= _855;
        9:
            _1218 <= _858;
        10:
            _1218 <= _861;
        11:
            _1218 <= _864;
        12:
            _1218 <= _869;
        13:
            _1218 <= _872;
        14:
            _1218 <= _883;
        default:
            _1218 <= _886;
        endcase
    end
    assign _1219 = _1218 ^ _1214;
    assign _1206 = _957[57:42];
    assign _1208 = _1206 == _1325;
    assign _1197 = _1143[57:42];
    assign _1198 = { gnd,
                     _1197 };
    assign _1199 = _1198 + _1186;
    always @(posedge _433) begin
        if (_431)
            _1202 <= _1395;
        else
            _1202 <= _1199;
    end
    assign _1203 = _1202 < _1142;
    assign _1204 = ~ _1203;
    assign _1193 = _957[41:26];
    assign _1195 = _1193 == _1440;
    assign _1186 = { _1379,
                     _1185 };
    assign _1144 = _1143[41:26];
    assign _1145 = { gnd,
                     _1144 };
    assign _1187 = _1145 + _1186;
    always @(posedge _433) begin
        if (_431)
            _1190 <= _1395;
        else
            _1190 <= _1187;
    end
    assign _1142 = { gnd,
                     _1139 };
    assign _1191 = _1142 < _1190;
    assign _1192 = ~ _1191;
    assign _1196 = _1192 | _1195;
    assign _1205 = _1196 & _1204;
    assign _1138 = _957[25:24];
    always @* begin
        case (_1138)
        0:
            _1139 <= f_clk0;
        1:
            _1139 <= _509;
        2:
            _1139 <= _512;
        default:
            _1139 <= _512;
        endcase
    end
    assign _1141 = _1139 == _1325;
    assign _1209 = _1141 ? _1208 : _1205;
    assign _1132 = f_changed_all & f_chgmask2;
    assign _1134 = _1132 == _1490;
    assign _1135 = ~ _1134;
    assign _1131 = f_chgmask2 == _1490;
    assign _1136 = _1131 | _1135;
    assign _1125 = _957[7:0];
    assign _1123 = _957[15:8];
    assign _1124 = _478 ^ _1123;
    assign _1126 = _1124 & _1125;
    assign _1128 = _1126 == _1490;
    assign _1129 = f_valid2 & _1128;
    assign _1137 = _1129 & _1136;
    assign _1210 = _1137 & _1209;
    assign _1220 = _1210 & _1219;
    assign _1259 = _1220 & _1258;
    assign _1260 = f_in_eval & _1259;
    assign _1264 = _1260 & _1263;
    assign f_fire2 = _1264 & _978;
    assign _1268 = f_fire2 ? _1482 : _2870;
    assign f_policy = _562[59:58];
    assign _977 = f_policy == _1481;
    assign f_chgmask3 = _963[23:16];
    assign f_valid3 = _963[111:111];
    assign _967 = f_valid3 ? f_chgmask3 : _1490;
    assign f_chgmask2 = _957[23:16];
    assign f_valid2 = _957[111:111];
    assign _961 = f_valid2 ? f_chgmask2 : _1490;
    assign _955 = f_valid1 ? f_chgmask1 : _1490;
    assign f_chgmask0 = _471[23:16];
    assign _949 = f_valid0 ? f_chgmask0 : _1490;
    assign f_watch = _562[57:50];
    assign _950 = f_watch | _949;
    assign _956 = _950 | _955;
    assign _962 = _956 | _961;
    assign f_relevant = _962 | _967;
    assign _969 = f_multi_eff & f_relevant;
    assign _971 = _969 == _1490;
    assign _972 = ~ _971;
    assign f_amb_now = f_in_eval & _972;
    assign _974 = ~ f_amb_now;
    assign _978 = _974 | _977;
    assign _941 = f_changed & f_chg_now;
    assign _3989 = f_changed & f_chg_now;
    assign _3990 = _940 | _3989;
    assign _3986 = _455 == _1482;
    assign _3988 = _3986 ? _1490 : _940;
    assign _3985 = _455 == _1481;
    assign _3991 = _3985 ? _3990 : _3988;
    assign _3993 = _2796 ? _1490 : _3991;
    assign _153 = _3993;
    always @(posedge _433) begin
        if (_431)
            _940 <= _1490;
        else
            _940 <= _153;
    end
    assign f_multi_eff = _940 | _941;
    assign _1118 = f_chgmask1 & f_multi_eff;
    assign _1120 = _1118 == _1490;
    assign _1111 = _1063 == _1325;
    assign _1107 = _1063 == _1440;
    assign _1108 = _1107 & _1088;
    assign _1105 = _999 == _1059;
    assign _1109 = _1105 | _1108;
    assign _1112 = _998 ? _1111 : _1109;
    assign _920 = 16'b1010110011100001;
    assign _3998 = _921[10:10];
    assign _3997 = _921[12:12];
    assign _3999 = _3997 ^ _3998;
    assign _3996 = _921[13:13];
    assign _4000 = _3996 ^ _3999;
    assign _3995 = _921[15:15];
    assign _4001 = _3995 ^ _4000;
    assign _3994 = _921[14:0];
    assign _4002 = { _3994,
                     _4001 };
    assign _154 = _4002;
    always @(posedge _433) begin
        if (_431)
            _921 <= _920;
        else
            _921 <= _154;
    end
    assign _1102 = _921[3:0];
    assign _1104 = _1102 == _2259;
    assign _1113 = _1104 | _1112;
    assign _1100 = _1063 == _1325;
    assign _1096 = _1063 == _1440;
    assign _1097 = _1096 & _1088;
    assign _1094 = _999 == _1059;
    assign _1098 = _1094 | _1097;
    assign _1101 = _998 ? _1100 : _1098;
    assign _1092 = _1050 == _1325;
    assign _1087 = { _1343,
                     f_adjage1 };
    assign _1088 = _996 < _1087;
    assign _1082 = _1050 == _1440;
    assign _1089 = _1082 & _1088;
    assign _1080 = _999 == _1047;
    assign _1090 = _1080 | _1089;
    assign _1093 = _998 ? _1092 : _1090;
    assign _1079 = _951[104:103];
    always @* begin
        case (_1079)
        0:
            _1114 <= vdd;
        1:
            _1114 <= _1093;
        2:
            _1114 <= _1101;
        default:
            _1114 <= _1113;
        endcase
    end
    assign _156 = host_role;
    assign _4003 = _2796 ? _156 : _892;
    assign _157 = _4003;
    always @(posedge _433) begin
        if (_431)
            _892 <= _3672;
        else
            _892 <= _157;
    end
    assign _894 = _892 == _1482;
    assign _1078 = ~ _894;
    assign _1115 = _1078 | _1114;
    assign _4007 = _2494 ? _2718 : _4005;
    assign _4005 = _2460 ? _2718 : _886;
    assign _4008 = _1739 ? _4007 : _4005;
    assign _4010 = _2445 ? _1328 : _4008;
    assign _4012 = _2443 ? _1328 : _4010;
    assign _158 = _4012;
    always @(posedge _433) begin
        if (_431)
            _886 <= _1328;
        else
            _886 <= _158;
    end
    assign _4510 = _4031[7:0];
    assign _4511 = _4510 == _4309;
    assign _4476 = _4031[7:0];
    assign _4477 = _4476 + _4309;
    assign _4478 = { _1490,
                     _4477 };
    assign _4472 = 16'b1010000000000001;
    assign _4470 = _4464[15:1];
    assign _4471 = { _1328,
                     _4470 };
    assign _4473 = _4471 ^ _4472;
    assign _4467 = _4464[15:1];
    assign _4468 = { _1328,
                     _4467 };
    assign _4460 = _4454[15:1];
    assign _4461 = { _1328,
                     _4460 };
    assign _4463 = _4461 ^ _4472;
    assign _4457 = _4454[15:1];
    assign _4458 = { _1328,
                     _4457 };
    assign _4450 = _4444[15:1];
    assign _4451 = { _1328,
                     _4450 };
    assign _4453 = _4451 ^ _4472;
    assign _4447 = _4444[15:1];
    assign _4448 = { _1328,
                     _4447 };
    assign _4440 = _4434[15:1];
    assign _4441 = { _1328,
                     _4440 };
    assign _4443 = _4441 ^ _4472;
    assign _4437 = _4434[15:1];
    assign _4438 = { _1328,
                     _4437 };
    assign _4430 = _4424[15:1];
    assign _4431 = { _1328,
                     _4430 };
    assign _4433 = _4431 ^ _4472;
    assign _4427 = _4424[15:1];
    assign _4428 = { _1328,
                     _4427 };
    assign _4420 = _4414[15:1];
    assign _4421 = { _1328,
                     _4420 };
    assign _4423 = _4421 ^ _4472;
    assign _4417 = _4414[15:1];
    assign _4418 = { _1328,
                     _4417 };
    assign _4410 = _4404[15:1];
    assign _4411 = { _1328,
                     _4410 };
    assign _4413 = _4411 ^ _4472;
    assign _4407 = _4404[15:1];
    assign _4408 = { _1328,
                     _4407 };
    assign _4400 = _4394[15:1];
    assign _4401 = { _1328,
                     _4400 };
    assign _4403 = _4401 ^ _4472;
    assign _4397 = _4394[15:1];
    assign _4398 = { _1328,
                     _4397 };
    assign _4393 = { _1490,
                     _4309 };
    assign _4394 = _4031 ^ _4393;
    assign _4395 = _4394[0:0];
    assign _4404 = _4395 ? _4403 : _4398;
    assign _4405 = _4404[0:0];
    assign _4414 = _4405 ? _4413 : _4408;
    assign _4415 = _4414[0:0];
    assign _4424 = _4415 ? _4423 : _4418;
    assign _4425 = _4424[0:0];
    assign _4434 = _4425 ? _4433 : _4428;
    assign _4435 = _4434[0:0];
    assign _4444 = _4435 ? _4443 : _4438;
    assign _4445 = _4444[0:0];
    assign _4454 = _4445 ? _4453 : _4448;
    assign _4455 = _4454[0:0];
    assign _4464 = _4455 ? _4463 : _4458;
    assign _4465 = _4464[0:0];
    assign _4474 = _4465 ? _4473 : _4468;
    assign _4388 = 8'b00000111;
    assign _4385 = _4380[6:0];
    assign _4387 = { _4385,
                     _1328 };
    assign _4389 = _4387 ^ _4388;
    assign _4382 = _4380[6:0];
    assign _4384 = { _4382,
                     _1328 };
    assign _4375 = _4370[6:0];
    assign _4377 = { _4375,
                     _1328 };
    assign _4379 = _4377 ^ _4388;
    assign _4372 = _4370[6:0];
    assign _4374 = { _4372,
                     _1328 };
    assign _4365 = _4360[6:0];
    assign _4367 = { _4365,
                     _1328 };
    assign _4369 = _4367 ^ _4388;
    assign _4362 = _4360[6:0];
    assign _4364 = { _4362,
                     _1328 };
    assign _4355 = _4350[6:0];
    assign _4357 = { _4355,
                     _1328 };
    assign _4359 = _4357 ^ _4388;
    assign _4352 = _4350[6:0];
    assign _4354 = { _4352,
                     _1328 };
    assign _4345 = _4340[6:0];
    assign _4347 = { _4345,
                     _1328 };
    assign _4349 = _4347 ^ _4388;
    assign _4342 = _4340[6:0];
    assign _4344 = { _4342,
                     _1328 };
    assign _4335 = _4330[6:0];
    assign _4337 = { _4335,
                     _1328 };
    assign _4339 = _4337 ^ _4388;
    assign _4332 = _4330[6:0];
    assign _4334 = { _4332,
                     _1328 };
    assign _4325 = _4320[6:0];
    assign _4327 = { _4325,
                     _1328 };
    assign _4329 = _4327 ^ _4388;
    assign _4322 = _4320[6:0];
    assign _4324 = { _4322,
                     _1328 };
    assign _4315 = _4310[6:0];
    assign _4317 = { _4315,
                     _1328 };
    assign _4319 = _4317 ^ _4388;
    assign _4312 = _4310[6:0];
    assign _4314 = { _4312,
                     _1328 };
    always @(posedge _433) begin
        if (_431)
            _4308 <= _1490;
        else
            _4308 <= _4305;
    end
    assign _4034 = _164[2:2];
    assign _4309 = _4034 ? _4308 : f_eng_d;
    assign _4033 = _4031[7:0];
    assign _4310 = _4033 ^ _4309;
    assign _4311 = _4310[7:7];
    assign _4320 = _4311 ? _4319 : _4314;
    assign _4321 = _4320[7:7];
    assign _4330 = _4321 ? _4329 : _4324;
    assign _4331 = _4330[7:7];
    assign _4340 = _4331 ? _4339 : _4334;
    assign _4341 = _4340[7:7];
    assign _4350 = _4341 ? _4349 : _4344;
    assign _4351 = _4350[7:7];
    assign _4360 = _4351 ? _4359 : _4354;
    assign _4361 = _4360[7:7];
    assign _4370 = _4361 ? _4369 : _4364;
    assign _4371 = _4370[7:7];
    assign _4380 = _4371 ? _4379 : _4374;
    assign _4381 = _4380[7:7];
    assign _4390 = _4381 ? _4389 : _4384;
    assign _4391 = { _1490,
                     _4390 };
    assign _4027 = _4013 == _1482;
    assign _4030 = _4027 ? _1325 : _1440;
    assign _4482 = _4013 == _3672;
    assign _4484 = _4482 ? _1440 : _4030;
    assign _4480 = _4022 ? _4479 : _2351;
    assign _4485 = _4016 ? _4484 : _4480;
    assign _159 = _4485;
    always @(posedge _433) begin
        if (_431)
            _2351 <= _1440;
        else
            _2351 <= _159;
    end
    assign _4501 = _4022 ? _1328 : _4025;
    assign _4497 = f_w_rx_pin[2:2];
    assign _4495 = f_w_rx_op == _3672;
    assign _4496 = _1457 & _4495;
    assign _4498 = _4496 & _4497;
    assign _4493 = _4492 | _233;
    assign _4499 = _4493 | _4498;
    assign _4503 = _4499 ? _2718 : _4501;
    assign _4505 = _4016 ? _1328 : _4503;
    assign _160 = _4505;
    always @(posedge _433) begin
        if (_431)
            _4025 <= _1328;
        else
            _4025 <= _160;
    end
    assign _4031 = _4025 ? _4030 : _2351;
    always @* begin
        case (_4013)
        0:
            _4479 <= _4031;
        1:
            _4479 <= _4391;
        2:
            _4479 <= _4474;
        default:
            _4479 <= _4478;
        endcase
    end
    assign _4509 = _4479 == _1440;
    assign _4507 = _4013 == _2870;
    assign _4512 = _4507 ? _4511 : _4509;
    assign _4018 = f_act_en & _2679;
    always @(posedge _433) begin
        if (_431)
            _4021 <= _1328;
        else
            _4021 <= _4018;
    end
    assign _4017 = _164[2:2];
    assign _4022 = _4017 ? _4021 : f_eng_push;
    assign _4513 = _4022 ? _4512 : _882;
    assign _4013 = _164[1:0];
    assign _4015 = _4013 == _3672;
    assign _4016 = _2796 | _4015;
    assign _4515 = _4016 ? _1328 : _4513;
    assign _161 = _4515;
    always @(posedge _433) begin
        if (_431)
            _882 <= _1328;
        else
            _882 <= _161;
    end
    assign _4522 = _4521 ^ _168;
    assign _4523 = _4522 & _166;
    assign _4525 = _4523 == _1440;
    assign _4516 = ~ _302;
    assign _4526 = _4516 & _4525;
    assign _4528 = _4526 ? _2718 : _879;
    assign _4529 = _1748 ? _4528 : _879;
    assign _4530 = _2494 ? _879 : _4529;
    assign _4531 = _1739 ? _4530 : _879;
    assign _4533 = _2445 ? _1328 : _4531;
    assign _4535 = _2443 ? _1328 : _4533;
    assign _162 = _4535;
    always @(posedge _433) begin
        if (_431)
            _879 <= _1328;
        else
            _879 <= _162;
    end
    assign _164 = host_crc_cfg;
    assign _873 = _164[1:0];
    assign _875 = _873 == _3672;
    assign _876 = ~ _875;
    assign _883 = _876 ? _882 : _879;
    assign _166 = host_lane1_sync_mask;
    assign _168 = host_lane1_sync;
    assign _4573 = g_crc[31:16];
    assign _4574 = _4573 ^ _168;
    assign _4575 = _4574 & _166;
    assign _4577 = _4575 == _1440;
    assign _4548 = _2485 == _4547;
    assign _4549 = ~ _4548;
    assign _4551 = _4542 ? _4550 : g_crc_bad;
    assign _4552 = _1748 ? _4551 : g_crc_bad;
    assign _4553 = _2494 ? g_crc_bad : _4552;
    assign _4554 = _1739 ? _4553 : g_crc_bad;
    assign _4556 = _2445 ? _1328 : _4554;
    assign _169 = _4556;
    always @(posedge _433) begin
        if (_431)
            g_crc_bad <= _1328;
        else
            g_crc_bad <= _169;
    end
    assign _4550 = g_crc_bad | _4549;
    assign _4567 = ~ _4550;
    assign _4565 = 6'b000001;
    assign _4566 = g_left == _4565;
    assign _4568 = _4566 ? _4567 : _872;
    assign _4569 = _4542 ? _4568 : _872;
    assign _4570 = _1748 ? _4569 : _872;
    assign _4571 = _2494 ? _872 : _4570;
    assign _4572 = _1739 ? _4571 : _872;
    assign _4560 = ~ _2443;
    assign _4558 = ~ _2445;
    assign _4557 = g_rx_push & _302;
    assign _4559 = _4557 & _4558;
    assign _4561 = _4559 & _4560;
    assign _170 = _4561;
    always @(posedge _433) begin
        if (_431)
            g_resid_chk <= _1328;
        else
            g_resid_chk <= _170;
    end
    assign _4578 = g_resid_chk ? _4577 : _4572;
    assign _4580 = _2445 ? _1328 : _4578;
    assign _4582 = _2443 ? _1328 : _4580;
    assign _171 = _4582;
    always @(posedge _433) begin
        if (_431)
            _872 <= _1328;
        else
            _872 <= _171;
    end
    assign _4586 = _2433 ? _2718 : _4584;
    assign _4584 = _2399 ? _2718 : _864;
    assign _4587 = _2055 ? _4586 : _4584;
    assign _4589 = _2384 ? _1328 : _4587;
    assign _4591 = _2382 ? _1328 : _4589;
    assign _172 = _4591;
    always @(posedge _433) begin
        if (_431)
            _864 <= _1328;
        else
            _864 <= _172;
    end
    assign _4598 = _4597 ^ _177;
    assign _4599 = _4598 & _175;
    assign _4601 = _4599 == _1440;
    assign _4592 = ~ _367;
    assign _4602 = _4592 & _4601;
    assign _4604 = _4602 ? _2718 : _861;
    assign _4605 = _2064 ? _4604 : _861;
    assign _4606 = _2433 ? _861 : _4605;
    assign _4607 = _2055 ? _4606 : _861;
    assign _4609 = _2384 ? _1328 : _4607;
    assign _4611 = _2382 ? _1328 : _4609;
    assign _173 = _4611;
    always @(posedge _433) begin
        if (_431)
            _861 <= _1328;
        else
            _861 <= _173;
    end
    assign _175 = host_lane0_sync_mask;
    assign _177 = host_lane0_sync;
    assign _4649 = g_crc_0[31:16];
    assign _4650 = _4649 ^ _177;
    assign _4651 = _4650 & _175;
    assign _4653 = _4651 == _1440;
    assign _4624 = _2424 == _4623;
    assign _4625 = ~ _4624;
    assign _4627 = _4618 ? _4626 : g_crc_bad_0;
    assign _4628 = _2064 ? _4627 : g_crc_bad_0;
    assign _4629 = _2433 ? g_crc_bad_0 : _4628;
    assign _4630 = _2055 ? _4629 : g_crc_bad_0;
    assign _4632 = _2384 ? _1328 : _4630;
    assign _178 = _4632;
    always @(posedge _433) begin
        if (_431)
            g_crc_bad_0 <= _1328;
        else
            g_crc_bad_0 <= _178;
    end
    assign _4626 = g_crc_bad_0 | _4625;
    assign _4643 = ~ _4626;
    assign _4642 = g_left_0 == _4565;
    assign _4644 = _4642 ? _4643 : _858;
    assign _4645 = _4618 ? _4644 : _858;
    assign _4646 = _2064 ? _4645 : _858;
    assign _4647 = _2433 ? _858 : _4646;
    assign _4648 = _2055 ? _4647 : _858;
    assign _4636 = ~ _2382;
    assign _4634 = ~ _2384;
    assign _4633 = g_rx_push_0 & _367;
    assign _4635 = _4633 & _4634;
    assign _4637 = _4635 & _4636;
    assign _179 = _4637;
    always @(posedge _433) begin
        if (_431)
            g_resid_chk_0 <= _1328;
        else
            g_resid_chk_0 <= _179;
    end
    assign _4654 = g_resid_chk_0 ? _4653 : _4648;
    assign _4656 = _2384 ? _1328 : _4654;
    assign _4658 = _2382 ? _1328 : _4656;
    assign _180 = _4658;
    always @(posedge _433) begin
        if (_431)
            _858 <= _1328;
        else
            _858 <= _180;
    end
    assign _182 = host_match_addr;
    assign _849 = _182[6:0];
    assign _848 = f_rx_sr[7:1];
    assign _850 = _848 == _849;
    assign _846 = f_rx_sr[7:7];
    assign _844 = f_rx_sr[6:6];
    assign _842 = f_rx_sr[5:5];
    assign _840 = f_rx_sr[4:4];
    assign _838 = f_rx_sr[3:3];
    assign _836 = f_rx_sr[2:2];
    assign _834 = f_rx_sr[1:1];
    assign _833 = f_rx_sr[0:0];
    assign _835 = _833 ^ _834;
    assign _837 = _835 ^ _836;
    assign _839 = _837 ^ _838;
    assign _841 = _839 ^ _840;
    assign _843 = _841 ^ _842;
    assign _845 = _843 ^ _844;
    assign f_flag6 = _845 ^ _846;
    assign _831 = 6'b100000;
    assign _4696 = f_rx_used + _4565;
    assign _4694 = f_rx_used - _4565;
    assign _4697 = _3458 ? _4696 : _4694;
    assign _4690 = f_rx_rc - _4565;
    assign _4691 = _3472 ? _4690 : f_rx_rc;
    assign _4686 = ~ _233;
    assign _4680 = ~ f_eng_push;
    assign _4681 = _4492 & _4680;
    assign _4669 = _4492 & f_eng_push;
    assign _4668 = _4667 | _4492;
    assign _4670 = _2619 ? _4669 : _4668;
    assign _4663 = ~ _2619;
    assign _4664 = _4663 & _4492;
    assign _4671 = f_eng_wait ? _4670 : _4664;
    assign _4660 = ~ f_eng_push;
    assign _4659 = ~ f_eng_wait;
    assign _4661 = _4659 & _4660;
    assign _4662 = _233 | _4661;
    assign _4673 = _4662 ? _1328 : _4671;
    assign _183 = _4673;
    always @(posedge _433) begin
        if (_431)
            _4667 <= _1328;
        else
            _4667 <= _183;
    end
    assign _4682 = _4667 | _4681;
    assign _4679 = f_eng_wait & _2619;
    assign _4683 = _4679 & _4682;
    assign _4676 = ~ f_eng_push;
    assign _4677 = _4676 | _2619;
    assign _4488 = f_w_rx_pin[1:1];
    assign _4486 = ~ f_entry_now;
    assign _4487 = _2592 & _4486;
    assign _4489 = _4487 & _4488;
    always @(posedge _433) begin
        if (_431)
            _4492 <= _1328;
        else
            _4492 <= _4489;
    end
    assign _4674 = ~ f_eng_wait;
    assign _4675 = _4674 & _4492;
    assign _4678 = _4675 & _4677;
    assign _4684 = _4678 | _4683;
    assign _184 = _4684;
    assign _4687 = _184 & _4686;
    assign _4685 = ~ _231;
    assign _4688 = _4685 | _4687;
    assign _4699 = _4688 ? _4698 : _4691;
    always @(posedge _433) begin
        if (_431)
            _4702 <= _1464;
        else
            _4702 <= _4699;
    end
    assign f_rx_rc = _4702;
    assign _3454 = f_rx_rc == _1464;
    assign _3471 = ~ _3454;
    assign _187 = host_rx_pop;
    assign _3472 = _187 & _3471;
    assign _3457 = ~ _233;
    assign _3455 = ~ _832;
    assign _4709 = ~ _4708;
    assign _4705 = f_eng_wait | f_eng_push;
    assign _4703 = _2539 | _2542;
    assign _4704 = _2507 | _4703;
    assign _4706 = _4704 | _4705;
    assign _4710 = _4706 & _4709;
    assign f_rx_push = _4710;
    assign _3456 = f_rx_push & _3455;
    assign _3458 = _3456 & _3457;
    assign _4692 = _3458 ^ _3472;
    assign _4698 = _4692 ? _4697 : f_rx_used;
    assign _4711 = _233 ? _4691 : _4698;
    always @(posedge _433) begin
        if (_431)
            _4714 <= _1464;
        else
            _4714 <= _4711;
    end
    assign f_rx_used = _4714;
    assign _832 = f_rx_used == _831;
    assign _828 = f_rx_sr[0:0];
    assign _4734 = f_tx_sr[7:1];
    assign _4735 = { vdd,
                     _4734 };
    assign _4730 = f_tx_sr[7:4];
    assign _4731 = { _2183,
                     _4730 };
    assign _4727 = f_tx_sr[7:2];
    assign _4728 = { _2870,
                     _4727 };
    assign _4724 = f_tx_sr[7:1];
    assign _4725 = { vdd,
                     _4724 };
    assign _3730 = f_w_rx_pin[1:0];
    assign _3728 = f_w_rx_op == _3672;
    assign _3731 = _3728 ? _3730 : _3672;
    always @* begin
        case (_3731)
        0:
            _4733 <= _4725;
        1:
            _4733 <= _4728;
        2:
            _4733 <= _4731;
        default:
            _4733 <= _1488;
        endcase
    end
    assign _4736 = f_entry_now ? _4735 : _4733;
    assign _4722 = _4305[7:7];
    assign _4721 = _4305[6:6];
    assign _4720 = _4305[5:5];
    assign _4719 = _4305[4:4];
    assign _4718 = _4305[3:3];
    assign _4717 = _4305[2:2];
    assign _4716 = _4305[1:1];
    assign _4715 = _4305[0:0];
    assign _4723 = { _4715,
                     _4716,
                     _4717,
                     _4718,
                     _4719,
                     _4720,
                     _4721,
                     _4722 };
    assign _4305 = f_tx_empty ? _1488 : _4303;
    always @* begin
        case (f_a_tx_op)
        0:
            _4737 <= f_tx_sr;
        1:
            _4737 <= _4305;
        2:
            _4737 <= _4723;
        default:
            _4737 <= _4736;
        endcase
    end
    assign _4738 = f_act_en ? _4737 : f_tx_sr;
    assign _190 = _4738;
    always @(posedge _433) begin
        if (_431)
            f_tx_sr <= _1490;
        else
            f_tx_sr <= _190;
    end
    assign _824 = f_tx_sr[0:0];
    assign _192 = host_cnt_b;
    assign _4749 = _818 + _2532;
    assign _194 = host_cnt_a;
    assign _196 = host_cnt_updown;
    assign _4750 = _196 ? _4749 : _194;
    assign _4747 = _818 - _2532;
    assign _4744 = _562[30:29];
    assign _4742 = _963[99:98];
    assign _4741 = _957[99:98];
    assign _4740 = _951[99:98];
    assign _4739 = _471[99:98];
    always @* begin
        case (f_winner)
        0:
            _4743 <= _4739;
        1:
            _4743 <= _4740;
        2:
            _4743 <= _4741;
        default:
            _4743 <= _4742;
        endcase
    end
    assign _4745 = f_entry_now ? _4744 : _4743;
    always @* begin
        case (_4745)
        0:
            _4751 <= _818;
        1:
            _4751 <= _4747;
        2:
            _4751 <= _4750;
        default:
            _4751 <= _192;
        endcase
    end
    assign _4752 = f_act_en ? _4751 : _818;
    assign _197 = _4752;
    always @(posedge _433) begin
        if (_431)
            _818 <= _1490;
        else
            _818 <= _197;
    end
    assign _820 = _818 == _1490;
    assign f_tx_head_mark = _4302[8:8];
    assign _5860 = _411 + _4565;
    assign _5858 = _411 - _4565;
    assign _5861 = _4108 ? _5860 : _5858;
    assign _2509 = _411 == _831;
    assign _4107 = ~ _2509;
    assign _4104 = ~ _409;
    assign _199 = host_tx_push;
    assign _4105 = _199 & _4104;
    assign _2505 = _389 & _405;
    assign _2506 = ~ _2505;
    assign _2137 = ~ g_rx_push_0;
    assign _2131 = g_bitpos_0 + _2434;
    assign _2126 = ~ _2063;
    assign g_tx_bit = _2116 & _2124;
    assign _2127 = g_tx_bit & _2126;
    assign _2128 = _2127 & g_data_left_0;
    assign _2129 = _2088 | _2128;
    assign _2132 = _2129 ? _2131 : g_bitpos_0;
    assign _2134 = _2132 == _1336;
    assign _2135 = ~ _2134;
    assign _2100 = _2099 & _405;
    assign _2136 = _2100 & _2135;
    assign _2138 = _2136 & _2137;
    always @(posedge _433) begin
        if (_431)
            _2141 <= _1328;
        else
            _2141 <= _2138;
    end
    assign _2093 = g_bitpos_0 == _2761;
    assign _2084 = g_cnt_0[5:0];
    assign _2085 = _2084 < _215;
    assign _2086 = ~ _2085;
    assign _2080 = g_cnt_0[15:6];
    assign _2082 = _2080 == _1340;
    assign _2083 = ~ _2082;
    assign _2087 = _2083 | _2086;
    assign _5847 = ~ _401;
    assign _5848 = _405 & _5847;
    assign _5849 = _5848 | _2102;
    assign _5852 = _5849 ? _1481 : _1482;
    assign _5840 = ~ _2124;
    assign _5841 = _2116 & _5840;
    assign _5842 = _855 | _5841;
    assign _5843 = _5842 | _5832;
    assign _5845 = _5843 ? _1482 : _5839;
    assign _5826 = g_run_0 + _2434;
    assign _5823 = g_run_0 + _2434;
    assign _5819 = vdd == g_last_0;
    assign _5817 = g_run_0 == _1336;
    assign _5818 = ~ _5817;
    assign _5820 = _5818 & _5819;
    assign _5824 = _5820 ? _5823 : _2434;
    assign _5815 = _381 == _1482;
    assign _5827 = _5815 ? _5826 : _5824;
    assign _5828 = _5827 == _207;
    assign _5809 = g_run_0 + _2434;
    assign _5805 = gnd == g_last_0;
    assign _5803 = g_run_0 == _1336;
    assign _5804 = ~ _5803;
    assign _5806 = _5804 & _5805;
    assign _5810 = _5806 ? _5809 : _2434;
    assign _5801 = _381 == _1482;
    assign _5812 = _5801 ? _1336 : _5810;
    assign _5813 = _5812 == _207;
    assign _5829 = _2424 ? _5828 : _5813;
    assign _5830 = _2058 & _5829;
    assign _5831 = ~ _5830;
    assign _5797 = g_left_0 == _4565;
    assign _5795 = g_left_0 == _1464;
    assign _5798 = _4618 ? _5797 : _5795;
    assign _5790 = g_cnt_0 + _5986;
    assign _5791 = _5790 == _2077;
    assign _5788 = g_cnt_0 == _2077;
    assign _5792 = _2079 ? _5791 : _5788;
    assign _5786 = ~ _2433;
    assign _5787 = _2055 & _5786;
    assign _5793 = _5787 & _5792;
    assign _5799 = _5793 & _5798;
    assign _5832 = _5799 & _5831;
    assign _5834 = _5832 ? _2870 : _5785;
    assign _5836 = _2433 ? _3672 : _5834;
    assign _5782 = _2124 ? _5780 : _2870;
    assign _5776 = _1898 & _1896;
    assign _5778 = _5776 ? _1482 : g_mode_0;
    assign _5780 = _2104 ? _1482 : _5778;
    assign _5783 = _2116 ? _5782 : _5780;
    assign _4783 = _2124 ? _4782 : _4755;
    assign _4784 = _2116 ? _4783 : _4755;
    assign _200 = _4784;
    always @(posedge _433) begin
        if (_431)
            _4755 <= _1328;
        else
            _4755 <= _200;
    end
    assign _4796 = ~ _4782;
    assign _4794 = ~ f_lane0_out;
    assign _4795 = _4782 ? f_lane0_out : _4794;
    always @* begin
        case (_399)
        0:
            _4797 <= _4782;
        1:
            _4797 <= _4795;
        2:
            _4797 <= _4796;
        default:
            _4797 <= _4782;
        endcase
    end
    assign _4798 = _2124 ? _4797 : _2718;
    assign _4799 = _2116 ? _4798 : f_lane0_out;
    assign _4791 = ~ _2115;
    assign _4788 = _399 == _1482;
    assign _4785 = ~ _405;
    assign _4786 = _1876 & _4785;
    assign _4789 = _4786 & _4788;
    assign _4790 = _4789 & _2054;
    assign _4792 = _4790 & _4791;
    assign _4800 = _4792 ? _4755 : _4799;
    assign _4802 = _2399 ? _2718 : _4800;
    assign _4804 = _2099 ? _2718 : _4802;
    assign _4806 = _2384 ? _2718 : _4804;
    assign _4808 = _2382 ? _2718 : _4806;
    assign _201 = _4808;
    always @(posedge _433) begin
        if (_431)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _2397 = _1889 == f_lane0_out;
    assign _2398 = ~ _2397;
    assign _2032 = _2026 == _1440;
    assign _2029 = _1947 == _2026;
    assign _2020 = _395[15:2];
    assign _2021 = { _3672,
                     _2020 };
    assign _2017 = _395[15:1];
    assign _2018 = { _1328,
                     _2017 };
    assign _2022 = _2018 + _2021;
    assign _2014 = _395[15:1];
    assign _2015 = { _1328,
                     _2014 };
    assign _2012 = _405 & _1900;
    assign _2023 = _2012 ? _2022 : _2015;
    always @(posedge _433) begin
        if (_431)
            _2026 <= _1440;
        else
            _2026 <= _2023;
    end
    assign _2027 = g_ph_0 == _2026;
    assign _2011 = ~ _2010;
    assign _2028 = _2011 & _2027;
    assign _2003 = ~ g_hoff_0;
    assign _1980 = _1977[17:0];
    assign _1976 = 19'b0000000000000000000;
    assign _1974 = _1914 + _1916;
    always @(posedge _433) begin
        if (_431)
            _1977 <= _1976;
        else
            _1977 <= _1974;
    end
    assign _1978 = _1977[18:18];
    assign _1979 = ~ _1978;
    assign _1981 = { _1979,
                     _1980 };
    assign _1972 = _1964[17:0];
    assign _1970 = _1964[18:18];
    assign _1971 = ~ _1970;
    assign _1973 = { _1971,
                     _1972 };
    assign _1982 = _1973 < _1981;
    assign _1967 = _1964[17:0];
    assign _1962 = ~ _1942;
    assign _1961 = ~ _1960;
    assign _1963 = _1961 & _1962;
    assign _1957 = { gnd,
                     g_ph_0 };
    assign _1950 = g_ph_0 == _1440;
    assign _1951 = { _1950,
                     _1950 };
    assign _1952 = { _1951,
                     _1951 };
    assign _1953 = { _1952,
                     _1952 };
    assign _1954 = { _1953,
                     _1953 };
    assign _1955 = { _1954,
                     _1950 };
    assign _1948 = { gnd,
                     _1947 };
    assign _1956 = _1948 | _1955;
    assign _1941 = ~ _1940;
    assign _5768 = ~ g_hoff_0;
    assign _5765 = _1898 & _1896;
    assign _5766 = _5765 & _1900;
    assign _5767 = _5766 ? _1940 : g_hoff_0;
    assign _2006 = _1990 < g_ph_0;
    assign _2007 = ~ _2006;
    assign _1947 = g_ph_0 - _5986;
    assign _5751 = g_ph_0 + _5986;
    assign _5752 = _2010 ? _5751 : g_ph_0;
    assign _5753 = _2004 ? _1947 : _5752;
    assign _5755 = _1903 ? _1440 : _5753;
    assign _5757 = _5755 + _5986;
    assign _4840 = _4836 == _1395;
    assign _4832 = { gnd,
                     _395 };
    always @(posedge _433) begin
        if (_431)
            _4835 <= _1395;
        else
            _4835 <= _4832;
    end
    assign _4827 = 17'b00000000000000001;
    assign _4826 = { gnd,
                     _395 };
    assign _4828 = _4826 - _4827;
    always @(posedge _433) begin
        if (_431)
            _4831 <= _1395;
        else
            _4831 <= _4828;
    end
    assign _203 = host_lane0_div_frac;
    assign _4844 = { gnd,
                     _203 };
    assign _4846 = _4845[7:0];
    assign _4847 = _4842 ? _4846 : _4817;
    assign _4848 = _4814 ? _4847 : _4817;
    assign _4850 = _2384 ? _1490 : _4848;
    assign _204 = _4850;
    always @(posedge _433) begin
        if (_431)
            _4817 <= _1490;
        else
            _4817 <= _204;
    end
    assign _4843 = { gnd,
                     _4817 };
    assign _4845 = _4843 + _4844;
    assign _4851 = _4845[8:8];
    assign _4852 = _4842 ? _4851 : g_extra;
    assign _4853 = _4814 ? _4852 : g_extra;
    assign _4855 = _2384 ? _1328 : _4853;
    assign _205 = _4855;
    always @(posedge _433) begin
        if (_431)
            g_extra <= _1328;
        else
            g_extra <= _205;
    end
    assign _4836 = g_extra ? _4835 : _4831;
    assign _4822 = { gnd,
                     g_ph_0 };
    assign _4837 = _4822 == _4836;
    assign _4820 = ~ _2010;
    assign _4819 = ~ _2004;
    assign _4821 = _4819 & _4820;
    assign _4838 = _4821 & _4837;
    assign _4841 = _1903 ? _4840 : _4838;
    assign _4818 = ~ _401;
    assign _4842 = _4818 & _4841;
    assign _5759 = _4842 ? _1440 : _5757;
    assign _4813 = ~ _401;
    assign _5748 = ~ _2166;
    assign _5741 = _2285 ? _2718 : _2280;
    assign _2691 = ~ _2690;
    assign _2684 = g_bitpos_0 == _1336;
    assign _207 = host_lane0_stuff_len;
    assign _5730 = g_run_0 + _2434;
    assign _5731 = _2424 ? _5730 : _1336;
    assign _5726 = g_run_0 + _2434;
    assign _5722 = _2424 == g_last_0;
    assign _5720 = g_run_0 == _1336;
    assign _5721 = ~ _5720;
    assign _5723 = _5721 & _5722;
    assign _5727 = _5723 ? _5726 : _2434;
    assign _5718 = _381 == _1482;
    assign _5732 = _5718 ? _5731 : _5727;
    assign _5733 = _2433 ? _5716 : _5732;
    assign _5712 = g_run_0 + _2434;
    assign _5713 = _4782 ? _5712 : _1336;
    assign _5708 = g_run_0 + _2434;
    assign _5704 = _4782 == g_last_0;
    assign _5702 = g_run_0 == _1336;
    assign _5703 = ~ _5702;
    assign _5705 = _5703 & _5704;
    assign _5709 = _5705 ? _5708 : _2434;
    assign _5700 = _381 == _1482;
    assign _5714 = _5700 ? _5713 : _5709;
    assign _4871 = _4870 ? _4868 : g_lim;
    assign _4872 = g_len_cap ? _4871 : g_lim;
    assign _208 = _4872;
    always @(posedge _433) begin
        if (_431)
            g_lim <= _1490;
        else
            g_lim <= _208;
    end
    assign _2076 = { _1490,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _4596 = g_sr[14:0];
    assign _4597 = { _4596,
                     _2424 };
    assign _4873 = _2064 ? _4597 : g_sr;
    assign _4874 = _2433 ? g_sr : _4873;
    assign _4875 = _2055 ? _4874 : g_sr;
    assign _4877 = _2384 ? _1440 : _4875;
    assign _211 = _4877;
    always @(posedge _433) begin
        if (_431)
            g_sr <= _1440;
        else
            g_sr <= _211;
    end
    assign _4863 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4864 = _213 < _4863;
    assign _4865 = _4864 ? _213 : _4863;
    assign _4867 = { _1328,
                     _4865,
                     _1336 };
    assign _215 = host_lane0_skip;
    assign _4861 = { _3672,
                     _215 };
    assign _4868 = _4861 + _4867;
    assign _4869 = { _1490,
                     _4868 };
    assign _4870 = _4869 < _210;
    assign _4898 = _4870 ? _2718 : g_len_known;
    assign _4884 = g_cnt_0[5:0];
    assign _4885 = _4884 == _365;
    assign _4880 = g_cnt_0[15:6];
    assign _4882 = _4880 == _1340;
    assign _4878 = ~ _367;
    assign _217 = host_lane0_len_en;
    assign _4879 = _217 & _4878;
    assign _4883 = _4879 & _4882;
    assign _4886 = _4883 & _4885;
    assign _4888 = _4886 ? _2718 : g_len_cap;
    assign _4889 = _2079 ? _4888 : g_len_cap;
    assign _4890 = _2064 ? _4889 : g_len_cap;
    assign _4891 = _2433 ? g_len_cap : _4890;
    assign _4892 = _2055 ? _4891 : g_len_cap;
    assign _4894 = g_len_cap ? _1328 : _4892;
    assign _4896 = _2384 ? _1328 : _4894;
    assign _218 = _4896;
    always @(posedge _433) begin
        if (_431)
            g_len_cap <= _1328;
        else
            g_len_cap <= _218;
    end
    assign _4899 = g_len_cap ? _4898 : g_len_known;
    assign _4901 = _2384 ? _1328 : _4899;
    assign _219 = _4901;
    always @(posedge _433) begin
        if (_431)
            g_len_known <= _1328;
        else
            g_len_known <= _219;
    end
    assign _2077 = g_len_known ? _2076 : _210;
    assign _5692 = g_cnt_0 + _5986;
    assign _5693 = _2079 ? _5692 : _5690;
    assign _5694 = _2064 ? _5693 : _5690;
    assign _5667 = _2433 ? _5666 : _2424;
    assign _4779 = _4771[7:7];
    assign _4778 = _4771[6:6];
    assign _4777 = _4771[5:5];
    assign _4776 = _4771[4:4];
    assign _4775 = _4771[3:3];
    assign _4774 = _4771[2:2];
    assign _4773 = _4771[1:1];
    assign _4769 = _4761[7:7];
    assign _4768 = _4761[6:6];
    assign _4767 = _4761[5:5];
    assign _4766 = _4761[4:4];
    assign _4765 = _4761[3:3];
    assign _4764 = _4761[2:2];
    assign _4763 = _4761[1:1];
    assign _4905 = _2285 ? _2378 : _4904;
    assign _220 = _4905;
    always @(posedge _433) begin
        if (_431)
            _4904 <= _1490;
        else
            _4904 <= _220;
    end
    assign _221 = _4904;
    assign _4299 = _4111 == _3664;
    assign _4300 = _4108 & _4299;
    assign _4297 = 9'b000000000;
    always @(posedge _433) begin
        if (_431)
            _4301 <= _4297;
        else
            if (_4300)
                _4301 <= _4101;
    end
    assign _4293 = _4111 == _3658;
    assign _4294 = _4108 & _4293;
    always @(posedge _433) begin
        if (_431)
            _4295 <= _4297;
        else
            if (_4294)
                _4295 <= _4101;
    end
    assign _4287 = _4111 == _3652;
    assign _4288 = _4108 & _4287;
    always @(posedge _433) begin
        if (_431)
            _4289 <= _4297;
        else
            if (_4288)
                _4289 <= _4101;
    end
    assign _4281 = _4111 == _3646;
    assign _4282 = _4108 & _4281;
    always @(posedge _433) begin
        if (_431)
            _4283 <= _4297;
        else
            if (_4282)
                _4283 <= _4101;
    end
    assign _4275 = _4111 == _3640;
    assign _4276 = _4108 & _4275;
    always @(posedge _433) begin
        if (_431)
            _4277 <= _4297;
        else
            if (_4276)
                _4277 <= _4101;
    end
    assign _4269 = _4111 == _3634;
    assign _4270 = _4108 & _4269;
    always @(posedge _433) begin
        if (_431)
            _4271 <= _4297;
        else
            if (_4270)
                _4271 <= _4101;
    end
    assign _4263 = _4111 == _3628;
    assign _4264 = _4108 & _4263;
    always @(posedge _433) begin
        if (_431)
            _4265 <= _4297;
        else
            if (_4264)
                _4265 <= _4101;
    end
    assign _4257 = _4111 == _3622;
    assign _4258 = _4108 & _4257;
    always @(posedge _433) begin
        if (_431)
            _4259 <= _4297;
        else
            if (_4258)
                _4259 <= _4101;
    end
    assign _4251 = _4111 == _3616;
    assign _4252 = _4108 & _4251;
    always @(posedge _433) begin
        if (_431)
            _4253 <= _4297;
        else
            if (_4252)
                _4253 <= _4101;
    end
    assign _4245 = _4111 == _3610;
    assign _4246 = _4108 & _4245;
    always @(posedge _433) begin
        if (_431)
            _4247 <= _4297;
        else
            if (_4246)
                _4247 <= _4101;
    end
    assign _4239 = _4111 == _3604;
    assign _4240 = _4108 & _4239;
    always @(posedge _433) begin
        if (_431)
            _4241 <= _4297;
        else
            if (_4240)
                _4241 <= _4101;
    end
    assign _4233 = _4111 == _3598;
    assign _4234 = _4108 & _4233;
    always @(posedge _433) begin
        if (_431)
            _4235 <= _4297;
        else
            if (_4234)
                _4235 <= _4101;
    end
    assign _4227 = _4111 == _3592;
    assign _4228 = _4108 & _4227;
    always @(posedge _433) begin
        if (_431)
            _4229 <= _4297;
        else
            if (_4228)
                _4229 <= _4101;
    end
    assign _4221 = _4111 == _3586;
    assign _4222 = _4108 & _4221;
    always @(posedge _433) begin
        if (_431)
            _4223 <= _4297;
        else
            if (_4222)
                _4223 <= _4101;
    end
    assign _4215 = _4111 == _3580;
    assign _4216 = _4108 & _4215;
    always @(posedge _433) begin
        if (_431)
            _4217 <= _4297;
        else
            if (_4216)
                _4217 <= _4101;
    end
    assign _4209 = _4111 == _3574;
    assign _4210 = _4108 & _4209;
    always @(posedge _433) begin
        if (_431)
            _4211 <= _4297;
        else
            if (_4210)
                _4211 <= _4101;
    end
    assign _4203 = _4111 == _3568;
    assign _4204 = _4108 & _4203;
    always @(posedge _433) begin
        if (_431)
            _4205 <= _4297;
        else
            if (_4204)
                _4205 <= _4101;
    end
    assign _4197 = _4111 == _3562;
    assign _4198 = _4108 & _4197;
    always @(posedge _433) begin
        if (_431)
            _4199 <= _4297;
        else
            if (_4198)
                _4199 <= _4101;
    end
    assign _4191 = _4111 == _3556;
    assign _4192 = _4108 & _4191;
    always @(posedge _433) begin
        if (_431)
            _4193 <= _4297;
        else
            if (_4192)
                _4193 <= _4101;
    end
    assign _4185 = _4111 == _3550;
    assign _4186 = _4108 & _4185;
    always @(posedge _433) begin
        if (_431)
            _4187 <= _4297;
        else
            if (_4186)
                _4187 <= _4101;
    end
    assign _4179 = _4111 == _3544;
    assign _4180 = _4108 & _4179;
    always @(posedge _433) begin
        if (_431)
            _4181 <= _4297;
        else
            if (_4180)
                _4181 <= _4101;
    end
    assign _4173 = _4111 == _3538;
    assign _4174 = _4108 & _4173;
    always @(posedge _433) begin
        if (_431)
            _4175 <= _4297;
        else
            if (_4174)
                _4175 <= _4101;
    end
    assign _4167 = _4111 == _3532;
    assign _4168 = _4108 & _4167;
    always @(posedge _433) begin
        if (_431)
            _4169 <= _4297;
        else
            if (_4168)
                _4169 <= _4101;
    end
    assign _4161 = _4111 == _3526;
    assign _4162 = _4108 & _4161;
    always @(posedge _433) begin
        if (_431)
            _4163 <= _4297;
        else
            if (_4162)
                _4163 <= _4101;
    end
    assign _4155 = _4111 == _3520;
    assign _4156 = _4108 & _4155;
    always @(posedge _433) begin
        if (_431)
            _4157 <= _4297;
        else
            if (_4156)
                _4157 <= _4101;
    end
    assign _4149 = _4111 == _3514;
    assign _4150 = _4108 & _4149;
    always @(posedge _433) begin
        if (_431)
            _4151 <= _4297;
        else
            if (_4150)
                _4151 <= _4101;
    end
    assign _4143 = _4111 == _3508;
    assign _4144 = _4108 & _4143;
    always @(posedge _433) begin
        if (_431)
            _4145 <= _4297;
        else
            if (_4144)
                _4145 <= _4101;
    end
    assign _4137 = _4111 == _3502;
    assign _4138 = _4108 & _4137;
    always @(posedge _433) begin
        if (_431)
            _4139 <= _4297;
        else
            if (_4138)
                _4139 <= _4101;
    end
    assign _4131 = _4111 == _3496;
    assign _4132 = _4108 & _4131;
    always @(posedge _433) begin
        if (_431)
            _4133 <= _4297;
        else
            if (_4132)
                _4133 <= _4101;
    end
    assign _4125 = _4111 == _3490;
    assign _4126 = _4108 & _4125;
    always @(posedge _433) begin
        if (_431)
            _4127 <= _4297;
        else
            if (_4126)
                _4127 <= _4101;
    end
    assign _4119 = _4111 == _2883;
    assign _4120 = _4108 & _4119;
    always @(posedge _433) begin
        if (_431)
            _4121 <= _4297;
        else
            if (_4120)
                _4121 <= _4101;
    end
    assign _4907 = _4111 + _2883;
    assign _4908 = _4108 ? _4907 : _4111;
    assign _222 = _4908;
    always @(posedge _433) begin
        if (_431)
            _4111 <= _2881;
        else
            _4111 <= _222;
    end
    assign _4113 = _4111 == _2881;
    assign _4114 = _4108 & _4113;
    assign _4916 = _4915 ? g_byte : _4913;
    assign _4914 = _4910 ? g_byte : _4913;
    assign _4917 = _2546 ? _4916 : _4914;
    assign _223 = _4917;
    always @(posedge _433) begin
        if (_431)
            _4913 <= _1490;
        else
            _4913 <= _223;
    end
    assign _5023 = _2539 ? _4913 : g_byte;
    assign _4925 = _4924 ? f_eng_d : _4922;
    assign _4923 = _4919 ? f_eng_d : _4922;
    assign _4926 = _2619 ? _4925 : _4923;
    assign _4927 = _233 ? _4922 : _4926;
    assign _224 = _4927;
    always @(posedge _433) begin
        if (_431)
            _4922 <= _1490;
        else
            _4922 <= _224;
    end
    assign _4087 = f_rx_sr[0:0];
    assign _4089 = { _4087,
                     _1477 };
    assign _4085 = f_rx_sr[7:7];
    assign _4086 = { _1477,
                     _4085 };
    assign _4090 = f_rx_msb ? _4089 : _4086;
    assign _4080 = f_rx_sr[1:0];
    assign _4082 = { _4080,
                     _1464 };
    assign _4078 = f_rx_sr[7:6];
    assign _4079 = { _1464,
                     _4078 };
    assign _4083 = f_rx_msb ? _4082 : _4079;
    assign _4073 = f_rx_sr[2:0];
    assign _4075 = { _4073,
                     _2881 };
    assign _4071 = f_rx_sr[7:5];
    assign _4072 = { _2881,
                     _4071 };
    assign _4076 = f_rx_msb ? _4075 : _4072;
    assign _4066 = f_rx_sr[3:0];
    assign _4068 = { _4066,
                     _2259 };
    assign _4064 = f_rx_sr[7:4];
    assign _4065 = { _2259,
                     _4064 };
    assign _4069 = f_rx_msb ? _4068 : _4065;
    assign _4059 = f_rx_sr[4:0];
    assign _4061 = { _4059,
                     _1336 };
    assign _4057 = f_rx_sr[7:3];
    assign _4058 = { _1336,
                     _4057 };
    assign _4062 = f_rx_msb ? _4061 : _4058;
    assign _4052 = f_rx_sr[5:0];
    assign _4054 = { _4052,
                     _3672 };
    assign _4050 = f_rx_sr[7:2];
    assign _4051 = { _3672,
                     _4050 };
    assign _4055 = f_rx_msb ? _4054 : _4051;
    assign _4045 = f_rx_sr[6:0];
    assign _4047 = { _4045,
                     _1328 };
    assign _4043 = f_rx_sr[7:1];
    assign _4044 = { _1328,
                     _4043 };
    assign _4048 = f_rx_msb ? _4047 : _4044;
    assign _4931 = f_a_rx_op == _1482;
    assign _4933 = _4931 ? _2718 : f_rx_msb;
    assign _4929 = f_a_rx_op == _1481;
    assign _4935 = _4929 ? _1328 : _4933;
    assign _4936 = f_act_en ? _4935 : f_rx_msb;
    assign _225 = _4936;
    always @(posedge _433) begin
        if (_431)
            f_rx_msb <= _1328;
        else
            f_rx_msb <= _225;
    end
    assign _4041 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4036 = _2219 - f_rx_n;
    assign _4037 = _4036[2:0];
    always @* begin
        case (_4037)
        0:
            _4091 <= _4041;
        1:
            _4091 <= _4048;
        2:
            _4091 <= _4055;
        3:
            _4091 <= _4062;
        4:
            _4091 <= _4069;
        5:
            _4091 <= _4076;
        6:
            _4091 <= _4083;
        default:
            _4091 <= _4090;
        endcase
    end
    assign _4980 = _4962[3:0];
    assign _4979 = f_rx_sr[3:0];
    assign _4981 = { _4979,
                     _4980 };
    assign _4977 = _4962[1:0];
    assign _4976 = f_rx_sr[5:0];
    assign _4978 = { _4976,
                     _4977 };
    assign _4974 = _4962[0:0];
    assign _4973 = f_rx_sr[6:0];
    assign _4975 = { _4973,
                     _4974 };
    always @* begin
        case (_4941)
        0:
            _4982 <= _4975;
        1:
            _4982 <= _4978;
        2:
            _4982 <= _4981;
        default:
            _4982 <= _4962;
        endcase
    end
    assign _4970 = f_rx_sr[7:4];
    assign _4969 = _4962[3:0];
    assign _4971 = { _4969,
                     _4970 };
    assign _4967 = f_rx_sr[7:2];
    assign _4966 = _4962[1:0];
    assign _4968 = { _4966,
                     _4967 };
    assign _4964 = f_rx_sr[7:1];
    always @* begin
        case (_4941)
        0:
            _4961 <= _2532;
        1:
            _4961 <= _3733;
        2:
            _4961 <= _3734;
        default:
            _4961 <= _1488;
        endcase
    end
    assign _4954 = _4952[7:4];
    assign _4955 = { _2259,
                     _4954 };
    assign _4950 = _4948[7:2];
    assign _4951 = { _3672,
                     _4950 };
    assign _4946 = _478[7:1];
    assign _4947 = { _1328,
                     _4946 };
    assign _4944 = f_w_rx_pin[0:0];
    assign _4948 = _4944 ? _4947 : _478;
    assign _4943 = f_w_rx_pin[1:1];
    assign _4952 = _4943 ? _4951 : _4948;
    assign _4942 = f_w_rx_pin[2:2];
    assign _4956 = _4942 ? _4955 : _4952;
    assign _4962 = _4956 & _4961;
    assign _4963 = _4962[0:0];
    assign _4965 = { _4963,
                     _4964 };
    always @* begin
        case (_4941)
        0:
            _4972 <= _4965;
        1:
            _4972 <= _4968;
        2:
            _4972 <= _4971;
        default:
            _4972 <= _4962;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _4983 <= f_rx_sr;
        1:
            _4983 <= _4972;
        2:
            _4983 <= _4982;
        default:
            _4983 <= f_rx_sr;
        endcase
    end
    assign _4984 = f_act_en ? _4983 : f_rx_sr;
    assign _226 = _4984;
    always @(posedge _433) begin
        if (_431)
            f_rx_sr <= _1490;
        else
            f_rx_sr <= _226;
    end
    assign _4092 = f_partial ? _4091 : f_rx_sr;
    always @(posedge _433) begin
        if (_431)
            f_eng_d <= _1490;
        else
            f_eng_d <= _4092;
    end
    assign _4924 = f_eng_wait & f_eng_push;
    assign _5013 = _4924 ? f_eng_wait : _1328;
    assign _4918 = ~ f_eng_wait;
    assign _4919 = _4918 & f_eng_push;
    assign _5011 = _4919 ? _2718 : f_eng_wait;
    assign _5000 = _4998[3:0];
    assign _4940 = _228[4:3];
    assign _228 = host_rx_group;
    assign _4937 = _228[2:0];
    assign _4938 = f_w_rx_pin == _4937;
    assign _4941 = _4938 ? _4940 : _3672;
    always @* begin
        case (_4941)
        0:
            _4997 <= _2883;
        1:
            _4997 <= _3490;
        2:
            _4997 <= _3502;
        default:
            _4997 <= _3526;
        endcase
    end
    assign _4992 = { gnd,
                     f_rx_n };
    assign _4998 = _4992 + _4997;
    assign _4999 = _3526 < _4998;
    assign _5002 = _4999 ? _2219 : _5000;
    assign _4988 = f_a_rx_op == _2870;
    assign _4990 = _4988 ? _2259 : f_rx_n;
    assign _4986 = f_a_rx_op == _1482;
    assign _5003 = _4986 ? _5002 : _4990;
    assign _4985 = f_a_rx_op == _1481;
    assign _5004 = _4985 ? _5002 : _5003;
    assign _5005 = f_act_en ? _5004 : f_rx_n;
    assign _229 = _5005;
    always @(posedge _433) begin
        if (_431)
            f_rx_n <= _2259;
        else
            f_rx_n <= _229;
    end
    assign _2606 = f_rx_n == _2259;
    assign _2607 = ~ _2606;
    assign _2597 = _963[102:100];
    assign _2596 = _957[102:100];
    assign _2595 = _951[102:100];
    assign _2594 = _471[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2594;
        1:
            f_w_rx_pin <= _2595;
        2:
            f_w_rx_pin <= _2596;
        default:
            f_w_rx_pin <= _2597;
        endcase
    end
    assign _2599 = f_w_rx_pin[0:0];
    assign _2593 = ~ f_entry_now;
    assign f_partial = _2593 & _2599;
    assign _2601 = ~ f_partial;
    assign _2608 = _2601 | _2607;
    assign _2586 = _963[97:96];
    assign _2585 = _957[97:96];
    assign _2584 = _951[97:96];
    assign _2583 = _471[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2583;
        1:
            f_w_rx_op <= _2584;
        2:
            f_w_rx_op <= _2585;
        default:
            f_w_rx_op <= _2586;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3672 : f_w_rx_op;
    assign _2591 = f_a_rx_op == _2870;
    assign _2592 = f_act_en & _2591;
    assign _2609 = _2592 & _2608;
    always @(posedge _433) begin
        if (_431)
            f_eng_push <= _1328;
        else
            f_eng_push <= _2609;
    end
    assign _2618 = f_eng_wait | f_eng_push;
    assign _2615 = _2539 | _2542;
    assign _2616 = ~ _2615;
    assign _2614 = ~ _2507;
    assign _2617 = _2614 & _2616;
    assign _2619 = _2617 & _2618;
    assign _5014 = _2619 ? _5013 : _5011;
    assign _231 = host_rx_commit;
    always @(posedge _433) begin
        if (_431)
            _5008 <= _1328;
        else
            _5008 <= f_viol_now;
    end
    assign _232 = _5008;
    assign _5009 = _232 & _231;
    assign _233 = _5009;
    assign _5016 = _233 ? _1328 : _5014;
    assign _234 = _5016;
    always @(posedge _433) begin
        if (_431)
            f_eng_wait <= _1328;
        else
            f_eng_wait <= _234;
    end
    assign _5022 = f_eng_wait ? _4922 : f_eng_d;
    assign _4915 = _2539 & _2542;
    assign _5020 = _4915 ? _2539 : _1328;
    assign _2540 = _339 & _351;
    assign _2541 = ~ _2540;
    assign _2542 = _1826 & _2541;
    assign _4909 = ~ _2539;
    assign _4910 = _4909 & _2542;
    assign _5018 = _4910 ? _2718 : _2539;
    assign _5021 = _2546 ? _5020 : _5018;
    assign _235 = _5021;
    always @(posedge _433) begin
        if (_431)
            _2539 <= _1328;
        else
            _2539 <= _235;
    end
    assign _2545 = _2539 | _2542;
    assign _2544 = ~ _2507;
    assign _2546 = _2544 & _2545;
    assign _5024 = _2546 ? _5023 : _5022;
    assign _5025 = _2507 ? g_byte_0 : _5024;
    assign _236 = _5025;
    assign _237 = _236;
    assign _4100 = { gnd,
                     _237 };
    assign _239 = host_tx_data;
    assign _241 = host_tx_mark;
    assign _4099 = { _241,
                     _239 };
    assign _4101 = _410 ? _4100 : _4099;
    always @(posedge _433) begin
        if (_431)
            _4115 <= _4297;
        else
            if (_4114)
                _4115 <= _4101;
    end
    assign _5572 = _4098 + _2883;
    assign _5569 = ~ f_tx_empty;
    assign _2709 = ~ _351;
    assign _2710 = _339 & _2709;
    assign _2711 = ~ _2710;
    assign _2707 = ~ _2706;
    assign _1790 = ~ _351;
    assign _5558 = ~ _349;
    assign _5559 = _351 & _5558;
    assign _5560 = _5559 | _1786;
    assign _5563 = _5560 ? _1481 : _1482;
    assign _5551 = ~ _1808;
    assign _5552 = _1800 & _5551;
    assign _5553 = _869 | _5552;
    assign _5554 = _5553 | _5543;
    assign _5556 = _5554 ? _1482 : _5550;
    assign _5537 = g_run + _2434;
    assign _5534 = g_run + _2434;
    assign _5530 = vdd == g_last;
    assign _5528 = g_run == _1336;
    assign _5529 = ~ _5528;
    assign _5531 = _5529 & _5530;
    assign _5535 = _5531 ? _5534 : _2434;
    assign _5526 = _316 == _1482;
    assign _5538 = _5526 ? _5537 : _5535;
    assign _5539 = _5538 == _255;
    assign _5520 = g_run + _2434;
    assign _5516 = gnd == g_last;
    assign _5514 = g_run == _1336;
    assign _5515 = ~ _5514;
    assign _5517 = _5515 & _5516;
    assign _5521 = _5517 ? _5520 : _2434;
    assign _5512 = _316 == _1482;
    assign _5523 = _5512 ? _1336 : _5521;
    assign _5524 = _5523 == _255;
    assign _5540 = _2485 ? _5539 : _5524;
    assign _5541 = _1742 & _5540;
    assign _5542 = ~ _5541;
    assign _5508 = g_left == _4565;
    assign _5506 = g_left == _1464;
    assign _5509 = _4542 ? _5508 : _5506;
    assign _5501 = g_cnt + _5986;
    assign _5502 = _5501 == _1761;
    assign _5499 = g_cnt == _1761;
    assign _5503 = _1763 ? _5502 : _5499;
    assign _5497 = ~ _2494;
    assign _5498 = _1739 & _5497;
    assign _5504 = _5498 & _5503;
    assign _5510 = _5504 & _5509;
    assign _5543 = _5510 & _5542;
    assign _5545 = _5543 ? _2870 : _5496;
    assign _5547 = _2494 ? _3672 : _5545;
    assign _5493 = _1808 ? _5491 : _2870;
    assign _5487 = _1579 & _1577;
    assign _5489 = _5487 ? _1482 : g_mode;
    assign _5491 = _1788 ? _1482 : _5489;
    assign _5494 = _1800 ? _5493 : _5491;
    assign _5056 = _1808 ? _5055 : _5028;
    assign _5057 = _1800 ? _5056 : _5028;
    assign _242 = _5057;
    always @(posedge _433) begin
        if (_431)
            _5028 <= _1328;
        else
            _5028 <= _242;
    end
    assign _5069 = ~ _5055;
    assign _5067 = ~ f_lane1_out;
    assign _5068 = _5055 ? f_lane1_out : _5067;
    always @* begin
        case (_345)
        0:
            _5070 <= _5055;
        1:
            _5070 <= _5068;
        2:
            _5070 <= _5069;
        default:
            _5070 <= _5055;
        endcase
    end
    assign _5071 = _1808 ? _5070 : _2718;
    assign _5072 = _1800 ? _5071 : f_lane1_out;
    assign _1796 = g_ph == _1440;
    assign _1793 = ~ _1694;
    assign _1792 = ~ _1688;
    assign _1794 = _1792 & _1793;
    assign _1797 = _1794 & _1796;
    assign _1798 = _1584 ? vdd : _1797;
    assign _1799 = _349 ? _1737 : _1798;
    assign _5064 = ~ _1799;
    assign _5061 = _345 == _1482;
    assign _5058 = ~ _351;
    assign _5059 = _1557 & _5058;
    assign _5062 = _5059 & _5061;
    assign _5063 = _5062 & _1738;
    assign _5065 = _5063 & _5064;
    assign _5073 = _5065 ? _5028 : _5072;
    assign _5075 = _2460 ? _2718 : _5073;
    assign _5077 = _1783 ? _2718 : _5075;
    assign _5079 = _2445 ? _2718 : _5077;
    assign _5081 = _2443 ? _2718 : _5079;
    assign _243 = _5081;
    always @(posedge _433) begin
        if (_431)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _243;
    end
    assign _2458 = _1570 == f_lane1_out;
    assign _2459 = ~ _2458;
    assign _2452 = _345 == _1482;
    assign _2453 = ~ _2452;
    assign _2449 = ~ _349;
    assign _245 = host_lane1_readback;
    assign _2446 = ~ _351;
    assign _2447 = _1557 & _2446;
    assign _2448 = _2447 & _245;
    assign _2450 = _2448 & _2449;
    assign _2454 = _2450 & _2453;
    assign _2455 = _2454 & _1738;
    assign _2460 = _2455 & _2459;
    assign _5496 = _2460 ? _3672 : _5494;
    assign _1735 = ~ _1729;
    assign _1736 = _1732 & _1735;
    always @(posedge _433) begin
        if (_431)
            _1732 <= _1328;
        else
            _1732 <= _1729;
    end
    assign _1733 = ~ _1732;
    assign _1725 = _475[7:7];
    assign _1724 = _475[6:6];
    assign _1723 = _475[5:5];
    assign _1722 = _475[4:4];
    assign _1721 = _475[3:3];
    assign _1720 = _475[2:2];
    assign _1719 = _475[1:1];
    assign _1718 = _475[0:0];
    assign _247 = host_lane1_clk_pin;
    always @* begin
        case (_247)
        0:
            _1726 <= _1718;
        1:
            _1726 <= _1719;
        2:
            _1726 <= _1720;
        3:
            _1726 <= _1721;
        4:
            _1726 <= _1722;
        5:
            _1726 <= _1723;
        6:
            _1726 <= _1724;
        default:
            _1726 <= _1725;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _1729 <= _1328;
        else
            _1729 <= _1726;
    end
    assign _1734 = _1729 & _1733;
    assign _249 = host_lane1_clk_edge;
    assign _1737 = _249 ? _1736 : _1734;
    assign _1716 = _1710 == _1440;
    assign _1713 = _1631 == _1710;
    assign _1704 = _343[15:2];
    assign _1705 = { _3672,
                     _1704 };
    assign _1701 = _343[15:1];
    assign _1702 = { _1328,
                     _1701 };
    assign _1706 = _1702 + _1705;
    assign _1698 = _343[15:1];
    assign _1699 = { _1328,
                     _1698 };
    assign _1696 = _351 & _1581;
    assign _1707 = _1696 ? _1706 : _1699;
    always @(posedge _433) begin
        if (_431)
            _1710 <= _1440;
        else
            _1710 <= _1707;
    end
    assign _1711 = g_ph == _1710;
    assign _1695 = ~ _1694;
    assign _1712 = _1695 & _1711;
    assign _1687 = ~ g_hoff;
    assign _1664 = _1661[17:0];
    assign _1658 = _1595 + _1597;
    always @(posedge _433) begin
        if (_431)
            _1661 <= _1976;
        else
            _1661 <= _1658;
    end
    assign _1662 = _1661[18:18];
    assign _1663 = ~ _1662;
    assign _1665 = { _1663,
                     _1664 };
    assign _1656 = _1648[17:0];
    assign _1654 = _1648[18:18];
    assign _1655 = ~ _1654;
    assign _1657 = { _1655,
                     _1656 };
    assign _1666 = _1657 < _1665;
    assign _1651 = _1648[17:0];
    assign _1646 = ~ _1626;
    assign _1645 = ~ _1644;
    assign _1647 = _1645 & _1646;
    assign _1641 = { gnd,
                     g_ph };
    assign _1634 = g_ph == _1440;
    assign _1635 = { _1634,
                     _1634 };
    assign _1636 = { _1635,
                     _1635 };
    assign _1637 = { _1636,
                     _1636 };
    assign _1638 = { _1637,
                     _1637 };
    assign _1639 = { _1638,
                     _1634 };
    assign _1632 = { gnd,
                     _1631 };
    assign _1640 = _1632 | _1639;
    assign _1625 = ~ _1624;
    assign _5483 = ~ g_hoff;
    assign _5480 = _1579 & _1577;
    assign _5481 = _5480 & _1581;
    assign _5482 = _5481 ? _1624 : g_hoff;
    assign _1690 = _1674 < g_ph;
    assign _1691 = ~ _1690;
    assign _1631 = g_ph - _5986;
    assign _5466 = g_ph + _5986;
    assign _5467 = _1694 ? _5466 : g_ph;
    assign _5468 = _1688 ? _1631 : _5467;
    assign _5470 = _1584 ? _1440 : _5468;
    assign _5472 = _5470 + _5986;
    assign _5113 = _5109 == _1395;
    assign _5105 = { gnd,
                     _343 };
    always @(posedge _433) begin
        if (_431)
            _5108 <= _1395;
        else
            _5108 <= _5105;
    end
    assign _5099 = { gnd,
                     _343 };
    assign _5101 = _5099 - _4827;
    always @(posedge _433) begin
        if (_431)
            _5104 <= _1395;
        else
            _5104 <= _5101;
    end
    assign _251 = host_lane1_div_frac;
    assign _5117 = { gnd,
                     _251 };
    assign _5119 = _5118[7:0];
    assign _5120 = _5115 ? _5119 : _5090;
    assign _5121 = _5087 ? _5120 : _5090;
    assign _5123 = _2445 ? _1490 : _5121;
    assign _252 = _5123;
    always @(posedge _433) begin
        if (_431)
            _5090 <= _1490;
        else
            _5090 <= _252;
    end
    assign _5116 = { gnd,
                     _5090 };
    assign _5118 = _5116 + _5117;
    assign _5124 = _5118[8:8];
    assign _5125 = _5115 ? _5124 : g_extra_0;
    assign _5126 = _5087 ? _5125 : g_extra_0;
    assign _5128 = _2445 ? _1328 : _5126;
    assign _253 = _5128;
    always @(posedge _433) begin
        if (_431)
            g_extra_0 <= _1328;
        else
            g_extra_0 <= _253;
    end
    assign _5109 = g_extra_0 ? _5108 : _5104;
    assign _5095 = { gnd,
                     g_ph };
    assign _5110 = _5095 == _5109;
    assign _1693 = _1668 & _1692;
    assign _1694 = _1693 & g_hoff;
    assign _5093 = ~ _1694;
    assign _5092 = ~ _1688;
    assign _5094 = _5092 & _5093;
    assign _5111 = _5094 & _5110;
    assign _5114 = _1584 ? _5113 : _5111;
    assign _5091 = ~ _349;
    assign _5115 = _5091 & _5114;
    assign _5474 = _5115 ? _1440 : _5472;
    assign _5086 = ~ _349;
    assign _5463 = ~ _1866;
    assign _2317 = f_pkt_tx_req1 | _2316;
    assign _2293 = f_pkt_tx_req0 | _2290;
    assign _2294 = ~ _2293;
    assign _5443 = f_pkt_gh & _5181;
    assign _5390 = f_pkt_wr1 ? _1328 : f_pkt_wv1;
    assign _1850 = _1848 == _1481;
    assign f_pkt_wr1 = f_rmw_go & _1850;
    assign _1832 = ~ f_pkt_wv1;
    assign _1852 = _1832 | f_pkt_wr1;
    assign _1827 = _339 & _351;
    assign _1821 = ~ g_rx_push;
    assign _1815 = g_bitpos + _2434;
    assign _1810 = ~ _1747;
    assign g_tx_bit_0 = _1800 & _1808;
    assign _1811 = g_tx_bit_0 & _1810;
    assign _1812 = _1811 & g_data_left;
    assign _1813 = _1772 | _1812;
    assign _1816 = _1813 ? _1815 : g_bitpos;
    assign _1818 = _1816 == _1336;
    assign _1819 = ~ _1818;
    assign _1784 = _1783 & _351;
    assign _1820 = _1784 & _1819;
    assign _1822 = _1820 & _1821;
    always @(posedge _433) begin
        if (_431)
            _1825 <= _1328;
        else
            _1825 <= _1822;
    end
    assign _1777 = g_bitpos == _2761;
    assign _1768 = g_cnt[5:0];
    assign _1769 = _1768 < _263;
    assign _1770 = ~ _1769;
    assign _1764 = g_cnt[15:6];
    assign _1766 = _1764 == _1340;
    assign _1767 = ~ _1766;
    assign _1771 = _1767 | _1770;
    assign _255 = host_lane1_stuff_len;
    assign _5382 = g_run + _2434;
    assign _5383 = _2485 ? _5382 : _1336;
    assign _5378 = g_run + _2434;
    assign _5374 = _2485 == g_last;
    assign _5372 = g_run == _1336;
    assign _5373 = ~ _5372;
    assign _5375 = _5373 & _5374;
    assign _5379 = _5375 ? _5378 : _2434;
    assign _5370 = _316 == _1482;
    assign _5384 = _5370 ? _5383 : _5379;
    assign _5385 = _2494 ? _5368 : _5384;
    assign _5364 = g_run + _2434;
    assign _5365 = _5055 ? _5364 : _1336;
    assign _5360 = g_run + _2434;
    assign _5356 = _5055 == g_last;
    assign _5354 = g_run == _1336;
    assign _5355 = ~ _5354;
    assign _5357 = _5355 & _5356;
    assign _5361 = _5357 ? _5360 : _2434;
    assign _5352 = _316 == _1482;
    assign _5366 = _5352 ? _5365 : _5361;
    assign _5144 = _5143 ? _5141 : g_lim_0;
    assign _5145 = g_len_cap_0 ? _5144 : g_lim_0;
    assign _256 = _5145;
    always @(posedge _433) begin
        if (_431)
            g_lim_0 <= _1490;
        else
            g_lim_0 <= _256;
    end
    assign _1760 = { _1490,
                     g_lim_0 };
    assign _258 = host_lane1_frame_bits;
    assign _4520 = g_sr_0[14:0];
    assign _4521 = { _4520,
                     _2485 };
    assign _5146 = _1748 ? _4521 : g_sr_0;
    assign _5147 = _2494 ? g_sr_0 : _5146;
    assign _5148 = _1739 ? _5147 : g_sr_0;
    assign _5150 = _2445 ? _1440 : _5148;
    assign _259 = _5150;
    always @(posedge _433) begin
        if (_431)
            g_sr_0 <= _1440;
        else
            g_sr_0 <= _259;
    end
    assign _5136 = g_sr_0[3:0];
    assign _261 = host_lane1_len_max;
    assign _5137 = _261 < _5136;
    assign _5138 = _5137 ? _261 : _5136;
    assign _5140 = { _1328,
                     _5138,
                     _1336 };
    assign _263 = host_lane1_skip;
    assign _5134 = { _3672,
                     _263 };
    assign _5141 = _5134 + _5140;
    assign _5142 = { _1490,
                     _5141 };
    assign _5143 = _5142 < _258;
    assign _5171 = _5143 ? _2718 : g_len_known_0;
    assign _5157 = g_cnt[5:0];
    assign _5158 = _5157 == _300;
    assign _5153 = g_cnt[15:6];
    assign _5155 = _5153 == _1340;
    assign _5151 = ~ _302;
    assign _265 = host_lane1_len_en;
    assign _5152 = _265 & _5151;
    assign _5156 = _5152 & _5155;
    assign _5159 = _5156 & _5158;
    assign _5161 = _5159 ? _2718 : g_len_cap_0;
    assign _5162 = _1763 ? _5161 : g_len_cap_0;
    assign _5163 = _1748 ? _5162 : g_len_cap_0;
    assign _5164 = _2494 ? g_len_cap_0 : _5163;
    assign _5165 = _1739 ? _5164 : g_len_cap_0;
    assign _5167 = g_len_cap_0 ? _1328 : _5165;
    assign _5169 = _2445 ? _1328 : _5167;
    assign _266 = _5169;
    always @(posedge _433) begin
        if (_431)
            g_len_cap_0 <= _1328;
        else
            g_len_cap_0 <= _266;
    end
    assign _5172 = g_len_cap_0 ? _5171 : g_len_known_0;
    assign _5174 = _2445 ? _1328 : _5172;
    assign _267 = _5174;
    always @(posedge _433) begin
        if (_431)
            g_len_known_0 <= _1328;
        else
            g_len_known_0 <= _267;
    end
    assign _1761 = g_len_known_0 ? _1760 : _258;
    assign _5344 = g_cnt + _5986;
    assign _5345 = _1763 ? _5344 : _5342;
    assign _5346 = _1748 ? _5345 : _5342;
    assign _5319 = _2494 ? _5318 : _2485;
    assign _5052 = _5044[7:7];
    assign _5051 = _5044[6:6];
    assign _5050 = _5044[5:5];
    assign _5049 = _5044[4:4];
    assign _5048 = _5044[3:3];
    assign _5047 = _5044[2:2];
    assign _5046 = _5044[1:1];
    assign _5042 = _5034[7:7];
    assign _5041 = _5034[6:6];
    assign _5040 = _5034[5:5];
    assign _5039 = _5034[4:4];
    assign _5038 = _5034[3:3];
    assign _5037 = _5034[2:2];
    assign _5036 = _5034[1:1];
    assign _2377 = _426[127:120];
    assign _2376 = _426[119:112];
    assign _2375 = _426[111:104];
    assign _2374 = _426[103:96];
    assign _2373 = _426[95:88];
    assign _2372 = _426[87:80];
    assign _2371 = _426[79:72];
    assign _2370 = _426[71:64];
    assign _2369 = _426[63:56];
    assign _2368 = _426[55:48];
    assign _2367 = _426[47:40];
    assign _2366 = _426[39:32];
    assign _2365 = _426[31:24];
    assign _2364 = _426[23:16];
    assign _2363 = _426[15:8];
    assign _2362 = _426[7:0];
    always @* begin
        case (_1848)
        0:
            _2181 <= f_pkt_wa0;
        1:
            _2181 <= f_pkt_wa1;
        2:
            _2181 <= _2180;
        default:
            _2181 <= _2180;
        endcase
    end
    assign _2335 = f_pkt_addr0[11:0];
    assign _5175 = f_pkt_addr0[11:0];
    assign _5176 = f_pkt_acc0 ? _5175 : f_pkt_wa0;
    assign _268 = _5176;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wa0 <= _1497;
        else
            f_pkt_wa0 <= _268;
    end
    assign _2336 = f_pkt_tx_req0 ? _2335 : f_pkt_wa0;
    assign _2332 = f_pkt_addr1[11:0];
    assign _5177 = f_pkt_addr1[11:0];
    assign _5178 = f_pkt_acc1 ? _5177 : f_pkt_wa1;
    assign _269 = _5178;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wa1 <= _1497;
        else
            f_pkt_wa1 <= _269;
    end
    assign _2333 = f_pkt_tx_req1 ? _2332 : f_pkt_wa1;
    assign _1547 = ~ f_sweeping;
    assign _271 = host_pkt_addr;
    assign _1535 = { gnd,
                     _271 };
    assign _1541 = _1535 < _1540;
    assign _1542 = _274 & _1541;
    assign _5182 = ~ _5181;
    assign _5183 = f_pkt_gh & _5182;
    assign _272 = _5183;
    always @(posedge _433) begin
        if (_431)
            _2355 <= _1328;
        else
            _2355 <= _272;
    end
    assign _5210 = _1848 == _1482;
    assign _5211 = f_rmw_go & _5210;
    assign _274 = host_pkt_we;
    assign _5184 = _1548 ? _274 : _5181;
    assign _275 = _5184;
    always @(posedge _433) begin
        if (_431)
            _5181 <= _1328;
        else
            _5181 <= _275;
    end
    assign _5207 = ~ _5181;
    assign _1864 = f_pkt_addr1 < _1540;
    assign _1865 = ~ _1864;
    assign _1859 = { gnd,
                     _1856 };
    assign _277 = host_pkt1_start;
    assign _1858 = { gnd,
                     _277 };
    assign f_pkt_addr1 = _1858 + _1859;
    assign _1861 = f_pkt_addr1[12:12];
    assign _1862 = ~ _1861;
    assign _279 = host_pkt1_len;
    assign _5191 = 12'b000000000001;
    assign _5192 = _1856 + _5191;
    assign _5189 = _1856 + _5191;
    assign _5187 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5190 = _5187 ? _5189 : _1856;
    assign _5193 = f_pkt_acc1 ? _5192 : _5190;
    assign _5195 = _5186 ? _1497 : _5193;
    assign _280 = _5195;
    always @(posedge _433) begin
        if (_431)
            _1856 <= _1497;
        else
            _1856 <= _280;
    end
    assign _1857 = _1856 < _279;
    assign _1863 = _1857 & _1862;
    assign _1866 = _1863 & _1865;
    assign _2312 = ~ _2311;
    assign _2307 = ~ _2306;
    assign _2302 = _1579 | _1557;
    assign _5203 = _5186 ? _2718 : _2300;
    assign _5205 = _5201 ? _1328 : _5203;
    assign _281 = _5205;
    always @(posedge _433) begin
        if (_431)
            _2300 <= _1328;
        else
            _2300 <= _281;
    end
    assign _2296 = ~ _351;
    assign _2297 = _339 & _2296;
    assign _2301 = _2297 & _2300;
    assign _2303 = _2301 & _2302;
    assign _2308 = _2303 & _2307;
    assign _2313 = _2308 & _2312;
    assign f_pkt_tx_req1 = _2313 & _1866;
    assign _2323 = f_pkt_tx_req1 | _2316;
    assign _2324 = ~ _2323;
    assign _2320 = f_pkt_tx_req0 | _2290;
    assign _2321 = ~ _2320;
    assign _2322 = _2269 & _2321;
    assign _2325 = _2322 & _2324;
    assign f_pkt_gh = _2325 & _2328;
    assign _5208 = f_pkt_gh & _5207;
    assign _5212 = _5208 | _5211;
    assign _5214 = _5212 ? _1328 : _2328;
    assign _5216 = _1548 ? _2718 : _5214;
    assign _5218 = f_spec_we ? _1328 : _5216;
    assign _282 = _5218;
    always @(posedge _433) begin
        if (_431)
            _2328 <= _1328;
        else
            _2328 <= _282;
    end
    assign _5219 = _2328 | _2355;
    assign _283 = _5219;
    assign _1543 = _283 | _1542;
    assign _1544 = _285 & _1543;
    assign _1545 = ~ _1544;
    assign _285 = host_pkt_req;
    assign _1546 = _285 & _1545;
    assign _1548 = _1546 & _1547;
    assign _5220 = _1548 ? _271 : _2180;
    assign _286 = _5220;
    always @(posedge _433) begin
        if (_431)
            _2180 <= _1497;
        else
            _2180 <= _286;
    end
    assign _2334 = f_pkt_g1 ? _2333 : _2180;
    assign _2337 = f_pkt_g0 ? _2336 : _2334;
    assign _2338 = f_rmw_go ? _2181 : _2337;
    assign _5221 = _2338[3:0];
    assign _287 = _5221;
    always @(posedge _433) begin
        if (_431)
            _2361 <= _2259;
        else
            _2361 <= _287;
    end
    always @* begin
        case (_2361)
        0:
            _2378 <= _2362;
        1:
            _2378 <= _2363;
        2:
            _2378 <= _2364;
        3:
            _2378 <= _2365;
        4:
            _2378 <= _2366;
        5:
            _2378 <= _2367;
        6:
            _2378 <= _2368;
        7:
            _2378 <= _2369;
        8:
            _2378 <= _2370;
        9:
            _2378 <= _2371;
        10:
            _2378 <= _2372;
        11:
            _2378 <= _2373;
        12:
            _2378 <= _2374;
        13:
            _2378 <= _2375;
        14:
            _2378 <= _2376;
        default:
            _2378 <= _2377;
        endcase
    end
    assign _5225 = _2311 ? _2378 : _5224;
    assign _288 = _5225;
    always @(posedge _433) begin
        if (_431)
            _5224 <= _1490;
        else
            _5224 <= _288;
    end
    assign _289 = _5224;
    assign _5029 = ~ _351;
    assign _5030 = _339 & _5029;
    assign _5031 = _5030 ? _289 : _4303;
    assign _290 = _2306;
    assign _2705 = ~ _290;
    assign _2703 = ~ _351;
    assign _2704 = _339 & _2703;
    assign _2706 = _2704 ? _2705 : f_tx_empty;
    assign _5033 = _2706 ? _1488 : _5031;
    assign _5232 = g_byte[7:1];
    assign _5233 = { _2485,
                     _5232 };
    assign _5230 = g_byte[6:0];
    assign _5231 = { _5230,
                     _2485 };
    assign _5234 = _293 ? _5233 : _5231;
    assign _5235 = _1772 ? _5234 : _5229;
    assign _5236 = _1763 ? _5235 : _5229;
    assign _5237 = _1748 ? _5236 : _5229;
    assign _5238 = _2494 ? _5229 : _5237;
    assign _5226 = g_data_left ? _5034 : g_byte;
    assign _5227 = _1747 ? g_byte : _5226;
    assign _5228 = _1808 ? _5227 : g_byte;
    assign _5229 = _1800 ? _5228 : g_byte;
    assign _5239 = _1739 ? _5238 : _5229;
    assign _291 = _5239;
    always @(posedge _433) begin
        if (_431)
            g_byte <= _1490;
        else
            g_byte <= _291;
    end
    assign _2700 = g_bitpos == _1336;
    assign _2697 = ~ _1747;
    assign _2698 = _2697 & g_data_left;
    assign _2701 = _2698 & _2700;
    assign _5034 = _2701 ? _5033 : g_byte;
    assign _5035 = _5034[0:0];
    assign _5043 = { _5035,
                     _5036,
                     _5037,
                     _5038,
                     _5039,
                     _5040,
                     _5041,
                     _5042 };
    assign _293 = host_lane1_lsb_first;
    assign _5044 = _293 ? _5034 : _5043;
    assign _5045 = _5044[0:0];
    assign _5247 = g_bitpos + _2434;
    assign _5248 = _1772 ? _5247 : _5245;
    assign _5249 = _1763 ? _5248 : _5245;
    assign _5250 = _1748 ? _5249 : _5245;
    assign _5251 = _2494 ? _5245 : _5250;
    assign _5241 = g_bitpos + _2434;
    assign _5242 = g_data_left ? _5241 : g_bitpos;
    assign _5243 = _1747 ? g_bitpos : _5242;
    assign _5244 = _1808 ? _5243 : g_bitpos;
    assign _5245 = _1800 ? _5244 : g_bitpos;
    assign _5252 = _1739 ? _5251 : _5245;
    assign _5254 = _2445 ? _1336 : _5252;
    assign _294 = _5254;
    always @(posedge _433) begin
        if (_431)
            g_bitpos <= _1336;
        else
            g_bitpos <= _294;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5053 <= _5045;
        1:
            _5053 <= _5046;
        2:
            _5053 <= _5047;
        3:
            _5053 <= _5048;
        4:
            _5053 <= _5049;
        5:
            _5053 <= _5050;
        6:
            _5053 <= _5051;
        default:
            _5053 <= _5052;
        endcase
    end
    assign _296 = host_lane1_crc_inv;
    assign _298 = host_lane1_init;
    assign _5307 = g_crc[30:0];
    assign _5309 = { _5307,
                     _1328 };
    assign _5300 = g_crc[31:31];
    assign _5301 = _2485 ^ _5300;
    assign _5303 = _5301 ? _307 : _2901;
    assign _5297 = g_crc[30:0];
    assign _5299 = { _5297,
                     _1328 };
    assign _5304 = _5299 ^ _5303;
    assign _300 = host_lane1_len_pos;
    assign _5293 = g_cnt[5:0];
    assign _5294 = _5293 < _300;
    assign _5295 = ~ _5294;
    assign _5288 = g_cnt[15:6];
    assign _5290 = _5288 == _1340;
    assign _5291 = ~ _5290;
    assign _302 = host_lane1_crc_resid;
    assign _5287 = ~ _302;
    assign _5292 = _5287 | _5291;
    assign _5296 = _5292 | _5295;
    assign _5305 = _5296 ? _5304 : _5286;
    assign _5306 = _1763 ? _5305 : _5286;
    assign _304 = host_lane1_crc_width;
    assign _5264 = g_left - _4565;
    assign _5265 = _4542 ? _5264 : _5262;
    assign _5266 = _1748 ? _5265 : _5262;
    assign _5267 = _2494 ? _5262 : _5266;
    assign _5258 = g_left - _4565;
    assign _5259 = g_data_left ? g_left : _5258;
    assign _5260 = _1747 ? g_left : _5259;
    assign _5261 = _1808 ? _5260 : g_left;
    assign _5262 = _1800 ? _5261 : g_left;
    assign _5268 = _1739 ? _5267 : _5262;
    assign _5269 = _5256 ? _304 : _5268;
    assign _5271 = _2445 ? _1464 : _5269;
    assign _305 = _5271;
    always @(posedge _433) begin
        if (_431)
            g_left <= _1464;
        else
            g_left <= _305;
    end
    assign _1806 = g_left == _1464;
    assign _1807 = ~ _1806;
    assign _4540 = ~ g_data_left;
    assign _4539 = _1739 & _1748;
    assign _4541 = _4539 & _4540;
    assign _4542 = _4541 & _1807;
    assign _5310 = _4542 ? _5309 : _5306;
    assign _5311 = _1748 ? _5310 : _5286;
    assign _5312 = _2494 ? _5286 : _5311;
    assign _307 = host_lane1_poly;
    assign _5278 = g_crc[31:31];
    assign _5279 = _5055 ^ _5278;
    assign _5281 = _5279 ? _307 : _2901;
    assign _5275 = g_crc[30:0];
    assign _5277 = { _5275,
                     _1328 };
    assign _5282 = _5277 ^ _5281;
    assign _5272 = g_crc[30:0];
    assign _5274 = { _5272,
                     _1328 };
    assign _5283 = g_data_left ? _5282 : _5274;
    assign _5284 = _1747 ? g_crc : _5283;
    assign _5285 = _1808 ? _5284 : g_crc;
    assign _5286 = _1800 ? _5285 : g_crc;
    assign _5313 = _1739 ? _5312 : _5286;
    assign _5314 = _2445 ? _298 : _5313;
    assign _5316 = _2443 ? _2901 : _5314;
    assign _308 = _5316;
    always @(posedge _433) begin
        if (_431)
            g_crc <= _2901;
        else
            g_crc <= _308;
    end
    assign _4546 = g_crc[31:31];
    assign _4547 = _4546 ^ _296;
    assign _5054 = g_data_left ? _5053 : _4547;
    assign _5055 = _1747 ? _2491 : _5054;
    assign _5317 = _1808 ? _5055 : g_last;
    assign _5318 = _1800 ? _5317 : g_last;
    assign _5320 = _1739 ? _5319 : _5318;
    assign _5322 = _2445 ? _2718 : _5320;
    assign _309 = _5322;
    always @(posedge _433) begin
        if (_431)
            g_last <= vdd;
        else
            g_last <= _309;
    end
    assign _2490 = ~ g_last;
    assign _2487 = _316 == _1481;
    assign _2491 = _2487 ? _2490 : gnd;
    assign _5324 = _345 == _1481;
    assign _5325 = _5324 ? _1570 : g_prev;
    assign _5326 = _1739 ? _5325 : g_prev;
    assign _5328 = _2445 ? _2718 : _5326;
    assign _310 = _5328;
    always @(posedge _433) begin
        if (_431)
            g_prev <= vdd;
        else
            g_prev <= _310;
    end
    assign _2484 = _1570 == g_prev;
    assign _5329 = _1668 ? _1570 : _2480;
    assign _5330 = _1739 ? _2480 : _5329;
    assign _311 = _5330;
    always @(posedge _433) begin
        if (_431)
            _2480 <= _1328;
        else
            _2480 <= _311;
    end
    assign _2476 = ~ _1668;
    assign _5332 = _1668 ? _2718 : _2474;
    assign _5334 = _1739 ? _1328 : _5332;
    assign _5336 = _2445 ? _1328 : _5334;
    assign _312 = _5336;
    always @(posedge _433) begin
        if (_431)
            _2474 <= _1328;
        else
            _2474 <= _312;
    end
    assign _2470 = ~ _349;
    assign _2471 = _1581 & _2470;
    assign _2475 = _2471 & _2474;
    assign _2477 = _2475 & _2476;
    assign _2481 = _2477 ? _2480 : _1570;
    assign _2469 = _345 == _1481;
    assign _2485 = _2469 ? _2484 : _2481;
    assign _2492 = _2485 == _2491;
    assign _2493 = ~ _2492;
    assign _2494 = _1747 & _2493;
    assign _5347 = _2494 ? _5342 : _5346;
    assign _5338 = g_cnt + _5986;
    assign _5339 = g_data_left ? _5338 : g_cnt;
    assign _5340 = _1747 ? g_cnt : _5339;
    assign _5341 = _1808 ? _5340 : g_cnt;
    assign _5342 = _1800 ? _5341 : g_cnt;
    assign _5348 = _1739 ? _5347 : _5342;
    assign _5350 = _2445 ? _1440 : _5348;
    assign _313 = _5350;
    always @(posedge _433) begin
        if (_431)
            g_cnt <= _1440;
        else
            g_cnt <= _313;
    end
    assign g_data_left = g_cnt < _1761;
    assign _1801 = _1747 | g_data_left;
    assign _1808 = _1801 | _1807;
    assign _5367 = _1808 ? _5366 : g_run;
    assign _5368 = _1800 ? _5367 : g_run;
    assign _5386 = _1739 ? _5385 : _5368;
    assign _5388 = _2445 ? _1336 : _5386;
    assign _314 = _5388;
    always @(posedge _433) begin
        if (_431)
            g_run <= _1336;
        else
            g_run <= _314;
    end
    assign _1746 = g_run == _255;
    assign _316 = host_lane1_stuff;
    assign _1741 = _316 == _3672;
    assign _1742 = ~ _1741;
    assign _1747 = _1742 & _1746;
    assign _1748 = ~ _1747;
    assign _1749 = _1739 & _1748;
    assign _1763 = _1749 & g_data_left;
    assign _1772 = _1763 & _1771;
    assign g_rx_push = _1772 & _1777;
    always @(posedge _433) begin
        if (_431)
            _1781 <= _1328;
        else
            _1781 <= g_rx_push;
    end
    assign _1826 = _1781 | _1825;
    assign f_pkt_push1 = _1826 & _1827;
    assign _1853 = f_pkt_push1 & _1852;
    assign f_pkt_acc1 = _1853 & _1866;
    assign _5392 = f_pkt_acc1 ? _2718 : _5390;
    assign _5394 = f_spec_we ? _1328 : _5392;
    assign _317 = _5394;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wv1 <= _1328;
        else
            f_pkt_wv1 <= _317;
    end
    assign _2315 = _339 & _351;
    assign _2316 = _2315 & f_pkt_wv1;
    assign _5441 = f_pkt_g1 & _2316;
    assign _2289 = _389 & _405;
    assign _2290 = _2289 & f_pkt_wv0;
    assign _1537 = 7'b1000000;
    assign _5398 = _1537 < _319;
    assign _319 = host_spec_locs;
    assign _5396 = _319 == _1477;
    assign _5399 = _5396 | _5398;
    assign _5401 = _5399 ? _1537 : _319;
    assign _5402 = f_spec_we ? _5401 : _1538;
    assign _320 = _5402;
    always @(posedge _433) begin
        if (_431)
            _1538 <= _1537;
        else
            _1538 <= _320;
    end
    assign _1540 = { _1538,
                     _1464 };
    assign _2164 = f_pkt_addr0 < _1540;
    assign _2165 = ~ _2164;
    assign _2159 = { gnd,
                     _2156 };
    assign _322 = host_pkt0_start;
    assign _2158 = { gnd,
                     _322 };
    assign f_pkt_addr0 = _2158 + _2159;
    assign _2161 = f_pkt_addr0[12:12];
    assign _2162 = ~ _2161;
    assign _324 = host_pkt0_len;
    assign _5421 = _2156 + _5191;
    assign _5418 = _2156 + _5191;
    assign _5416 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5419 = _5416 ? _5418 : _2156;
    assign _5405 = f_pkt_g1 ? _1481 : _1482;
    assign _5407 = f_pkt_g0 ? _3672 : _5405;
    assign _325 = _5407;
    always @(posedge _433) begin
        if (_431)
            _1848 <= _3672;
        else
            _1848 <= _325;
    end
    assign _2150 = _1848 == _3672;
    assign _1844 = ~ _1843;
    assign f_rmw_go = _1835 & _1844;
    assign f_pkt_wr0 = f_rmw_go & _2150;
    assign _5409 = f_pkt_wr0 ? _1328 : f_pkt_wv0;
    assign _5411 = f_pkt_acc0 ? _2718 : _5409;
    assign _5413 = f_spec_we ? _1328 : _5411;
    assign _326 = _5413;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wv0 <= _1328;
        else
            f_pkt_wv0 <= _326;
    end
    assign _2148 = ~ f_pkt_wv0;
    assign _2152 = _2148 | f_pkt_wr0;
    assign _2143 = _389 & _405;
    assign f_pkt_push0 = _2142 & _2143;
    assign _2153 = f_pkt_push0 & _2152;
    assign f_pkt_acc0 = _2153 & _2166;
    assign _5422 = f_pkt_acc0 ? _5421 : _5419;
    assign _5424 = _5415 ? _1497 : _5422;
    assign _327 = _5424;
    always @(posedge _433) begin
        if (_431)
            _2156 <= _1497;
        else
            _2156 <= _327;
    end
    assign _2157 = _2156 < _324;
    assign _2163 = _2157 & _2162;
    assign _2166 = _2163 & _2165;
    assign _5431 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5433 = _5415 ? _1328 : _5431;
    assign _5435 = _5430 ? _1328 : _5433;
    assign _328 = _5435;
    always @(posedge _433) begin
        if (_431)
            _2285 <= _1328;
        else
            _2285 <= _328;
    end
    assign _2286 = ~ _2285;
    assign _2281 = ~ _2280;
    assign _2276 = _1898 | _1876;
    assign _5437 = _5415 ? _2718 : _2274;
    assign _5439 = _5430 ? _1328 : _5437;
    assign _329 = _5439;
    always @(posedge _433) begin
        if (_431)
            _2274 <= _1328;
        else
            _2274 <= _329;
    end
    assign _2270 = ~ _405;
    assign _2271 = _389 & _2270;
    assign _2275 = _2271 & _2274;
    assign _2277 = _2275 & _2276;
    assign _2282 = _2277 & _2281;
    assign _2287 = _2282 & _2286;
    assign f_pkt_tx_req0 = _2287 & _2166;
    assign _2291 = f_pkt_tx_req0 | _2290;
    assign f_pkt_g0 = _2269 & _2291;
    assign _5440 = f_pkt_g0 & _2290;
    assign _5442 = _5440 | _5441;
    assign _5444 = _5442 | _5443;
    assign _331 = host_spec_locs_we;
    assign f_spec_we = _331 & _1515;
    assign _5446 = f_spec_we ? _1328 : _5444;
    assign _332 = _5446;
    always @(posedge _433) begin
        if (_431)
            _1835 <= _1328;
        else
            _1835 <= _332;
    end
    assign _2268 = ~ _1835;
    assign _1841 = ~ f_sweeping;
    assign _334 = host_rec_we;
    assign _1840 = _334 & _1515;
    assign f_store_we = _1840 & _1841;
    assign _1837 = f_beat < _2404;
    assign f_fetch_rd = f_in_fetch & _1837;
    assign _1839 = f_fetch_rd | f_sweeping;
    assign _1843 = _1839 | f_store_we;
    assign _2267 = ~ _1843;
    assign _2269 = _2267 & _2268;
    assign _2295 = _2269 & _2294;
    assign f_pkt_g1 = _2295 & _2317;
    assign _5447 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5449 = _5186 ? _1328 : _5447;
    assign _5451 = _5201 ? _1328 : _5449;
    assign _335 = _5451;
    always @(posedge _433) begin
        if (_431)
            _2311 <= _1328;
        else
            _2311 <= _335;
    end
    assign _5456 = _2311 ? _2718 : _2306;
    assign _5452 = ~ _351;
    assign _5453 = _339 & _5452;
    assign _5454 = _5453 & _2708;
    assign _5458 = _5454 ? _1328 : _5456;
    assign _5186 = _406 == _2763;
    assign _5460 = _5186 ? _1328 : _5458;
    assign _5199 = _406 == _2404;
    assign _5197 = _406 == _2762;
    assign _5200 = _5197 | _5199;
    assign _5201 = _5200 | _440;
    assign _5462 = _5201 ? _1328 : _5460;
    assign _336 = _5462;
    always @(posedge _433) begin
        if (_431)
            _2306 <= _1328;
        else
            _2306 <= _336;
    end
    assign _5464 = _2306 | _5463;
    assign _337 = _5464;
    assign _1785 = ~ _351;
    assign _339 = host_pkt1_en;
    assign _1786 = _339 & _1785;
    assign _1787 = _1579 & _1786;
    assign _1788 = _1787 & _337;
    assign _5083 = _1579 & _1577;
    assign _5082 = _1557 | _869;
    assign _5084 = _5082 | _5083;
    assign _5085 = _5084 | _1788;
    assign _5087 = _5085 & _5086;
    assign _5475 = _5087 ? _5474 : g_ph;
    assign _5477 = _2445 ? _1440 : _5475;
    assign _340 = _5477;
    always @(posedge _433) begin
        if (_431)
            g_ph <= _1440;
        else
            g_ph <= _340;
    end
    assign _1689 = g_ph < _1674;
    assign _1619 = _1611[7:7];
    assign _1618 = _1611[6:6];
    assign _1617 = _1611[5:5];
    assign _1616 = _1611[4:4];
    assign _1615 = _1611[3:3];
    assign _1614 = _1611[2:2];
    assign _1613 = _1611[1:1];
    assign _1612 = _1611[0:0];
    always @* begin
        case (_347)
        0:
            _1620 <= _1612;
        1:
            _1620 <= _1613;
        2:
            _1620 <= _1614;
        3:
            _1620 <= _1615;
        4:
            _1620 <= _1616;
        5:
            _1620 <= _1617;
        6:
            _1620 <= _1618;
        default:
            _1620 <= _1619;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _1623 <= _1328;
        else
            _1623 <= _1620;
    end
    assign _1624 = _1623 == _1570;
    assign _1643 = ~ g_hoff;
    assign _1644 = _1643 & _1624;
    assign _1692 = _1644 ? _1691 : _1689;
    assign _1683 = _1648[17:0];
    assign _1681 = _1648[18:18];
    assign _1682 = ~ _1681;
    assign _1684 = { _1682,
                     _1683 };
    assign _1679 = _1676[17:0];
    assign _1670 = _343[15:1];
    assign _1671 = { _1328,
                     _1670 };
    always @(posedge _433) begin
        if (_431)
            _1674 <= _1440;
        else
            _1674 <= _1671;
    end
    assign _1676 = { gnd,
                     _1674,
                     _1481 };
    assign _1677 = _1676[18:18];
    assign _1678 = ~ _1677;
    assign _1680 = { _1678,
                     _1679 };
    assign _1685 = _1680 < _1684;
    assign _5478 = _1685 | _1692;
    assign _5479 = _1668 & _5478;
    assign _5484 = _5479 ? _5483 : _5482;
    assign _5486 = _2445 ? _1328 : _5484;
    assign _341 = _5486;
    always @(posedge _433) begin
        if (_431)
            g_hoff <= _1328;
        else
            g_hoff <= _341;
    end
    assign _1626 = g_hoff & _1625;
    assign _1642 = _1626 ? _1641 : _1640;
    assign _1648 = { _1642,
                     _1647,
                     vdd };
    assign _1649 = _1648[18:18];
    assign _1650 = ~ _1649;
    assign _1652 = { _1650,
                     _1651 };
    assign _1604 = _1601[17:0];
    assign _1597 = { _1336,
                     _343 };
    assign _343 = host_lane1_div_int;
    assign _1590 = _343[15:1];
    assign _1591 = { _1328,
                     _1590 };
    assign _1592 = { _1336,
                     _1591 };
    assign _1593 = _1592[16:0];
    assign _1595 = { _1593,
                     _3672 };
    assign _1598 = _1595 - _1597;
    always @(posedge _433) begin
        if (_431)
            _1601 <= _1976;
        else
            _1601 <= _1598;
    end
    assign _1602 = _1601[18:18];
    assign _1603 = ~ _1602;
    assign _1605 = { _1603,
                     _1604 };
    assign _1653 = _1605 < _1652;
    assign _1667 = _1653 & _1666;
    assign _869 = g_mode == _2870;
    assign _1586 = _1557 | _869;
    assign _1585 = _1577 & _1581;
    assign _1587 = _1585 & _1586;
    assign _1668 = _1587 & _1667;
    assign _1686 = _1668 & _1685;
    assign _1688 = _1686 & _1687;
    assign _1714 = _1688 ? _1713 : _1712;
    assign _345 = host_lane1_code;
    assign _1581 = _345 == _1482;
    assign _1582 = ~ _1581;
    assign _1579 = g_mode == _1481;
    assign _1583 = _1579 | _1582;
    assign _1576 = ~ _349;
    always @(posedge _433) begin
        if (_431)
            _1573 <= _1328;
        else
            _1573 <= _1570;
    end
    assign _1566 = _475[7:7];
    assign _1565 = _475[6:6];
    assign _1564 = _475[5:5];
    assign _1563 = _475[4:4];
    assign _1562 = _475[3:3];
    assign _1561 = _475[2:2];
    assign _1560 = _475[1:1];
    assign _1559 = _475[0:0];
    assign _347 = host_lane1_data_pin;
    always @* begin
        case (_347)
        0:
            _1567 <= _1559;
        1:
            _1567 <= _1560;
        2:
            _1567 <= _1561;
        3:
            _1567 <= _1562;
        4:
            _1567 <= _1563;
        5:
            _1567 <= _1564;
        6:
            _1567 <= _1565;
        default:
            _1567 <= _1566;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _1570 <= _1328;
        else
            _1570 <= _1567;
    end
    assign _1574 = _1570 ^ _1573;
    assign _1575 = _351 & _1574;
    assign _1577 = _1575 & _1576;
    assign _1584 = _1577 & _1583;
    assign _1717 = _1584 ? _1716 : _1714;
    assign _349 = host_lane1_clk_pin_en;
    assign _1738 = _349 ? _1737 : _1717;
    assign _351 = host_lane1_dir;
    assign _1558 = _1557 & _351;
    assign _1739 = _1558 & _1738;
    assign _5548 = _1739 ? _5547 : _5496;
    assign _1783 = _406 == _2762;
    assign _5550 = _1783 ? _3672 : _5548;
    assign _5256 = _406 == _2761;
    assign _5557 = _5256 ? _5556 : _5550;
    assign _2445 = _406 == _2763;
    assign _5564 = _2445 ? _5563 : _5557;
    assign _2442 = _406 == _2404;
    assign _2443 = _2442 | _440;
    assign _5566 = _2443 ? _3672 : _5564;
    assign _352 = _5566;
    always @(posedge _433) begin
        if (_431)
            g_mode <= _3672;
        else
            g_mode <= _352;
    end
    assign _1557 = g_mode == _1482;
    assign _1789 = _1557 | _1788;
    assign _1791 = _1789 & _1790;
    assign _1800 = _1791 & _1799;
    assign _2702 = _1800 & _2701;
    assign _2708 = _2702 & _2707;
    assign _2712 = _2708 & _2711;
    assign _2693 = ~ _405;
    assign _2694 = _389 & _2693;
    assign _2695 = ~ _2694;
    assign _2696 = _2692 & _2695;
    assign _2713 = _2696 | _2712;
    assign _2678 = f_a_tx_op == _1482;
    assign _2676 = f_a_tx_op == _1481;
    assign _2679 = _2676 | _2678;
    assign _5567 = f_act_en & _2679;
    assign _5568 = _5567 | _2713;
    assign _353 = _5568;
    assign _5570 = _353 & _5569;
    assign _5573 = _5570 ? _5572 : _4098;
    assign _354 = _5573;
    always @(posedge _433) begin
        if (_431)
            _4098 <= _2881;
        else
            _4098 <= _354;
    end
    always @* begin
        case (_4098)
        0:
            _4302 <= _4115;
        1:
            _4302 <= _4121;
        2:
            _4302 <= _4127;
        3:
            _4302 <= _4133;
        4:
            _4302 <= _4139;
        5:
            _4302 <= _4145;
        6:
            _4302 <= _4151;
        7:
            _4302 <= _4157;
        8:
            _4302 <= _4163;
        9:
            _4302 <= _4169;
        10:
            _4302 <= _4175;
        11:
            _4302 <= _4181;
        12:
            _4302 <= _4187;
        13:
            _4302 <= _4193;
        14:
            _4302 <= _4199;
        15:
            _4302 <= _4205;
        16:
            _4302 <= _4211;
        17:
            _4302 <= _4217;
        18:
            _4302 <= _4223;
        19:
            _4302 <= _4229;
        20:
            _4302 <= _4235;
        21:
            _4302 <= _4241;
        22:
            _4302 <= _4247;
        23:
            _4302 <= _4253;
        24:
            _4302 <= _4259;
        25:
            _4302 <= _4265;
        26:
            _4302 <= _4271;
        27:
            _4302 <= _4277;
        28:
            _4302 <= _4283;
        29:
            _4302 <= _4289;
        30:
            _4302 <= _4295;
        default:
            _4302 <= _4301;
        endcase
    end
    assign _4303 = _4302[7:0];
    assign _4756 = ~ _405;
    assign _4757 = _389 & _4756;
    assign _4758 = _4757 ? _221 : _4303;
    assign _355 = _2280;
    assign _2689 = ~ _355;
    assign _2687 = ~ _405;
    assign _2688 = _389 & _2687;
    assign _2690 = _2688 ? _2689 : f_tx_empty;
    assign _4760 = _2690 ? _1488 : _4758;
    assign _5580 = g_byte_0[7:1];
    assign _5581 = { _2424,
                     _5580 };
    assign _5578 = g_byte_0[6:0];
    assign _5579 = { _5578,
                     _2424 };
    assign _5582 = _358 ? _5581 : _5579;
    assign _5583 = _2088 ? _5582 : _5577;
    assign _5584 = _2079 ? _5583 : _5577;
    assign _5585 = _2064 ? _5584 : _5577;
    assign _5586 = _2433 ? _5577 : _5585;
    assign _5574 = g_data_left_0 ? _4761 : g_byte_0;
    assign _5575 = _2063 ? g_byte_0 : _5574;
    assign _5576 = _2124 ? _5575 : g_byte_0;
    assign _5577 = _2116 ? _5576 : g_byte_0;
    assign _5587 = _2055 ? _5586 : _5577;
    assign _356 = _5587;
    always @(posedge _433) begin
        if (_431)
            g_byte_0 <= _1490;
        else
            g_byte_0 <= _356;
    end
    assign _4761 = _2685 ? _4760 : g_byte_0;
    assign _4762 = _4761[0:0];
    assign _4770 = { _4762,
                     _4763,
                     _4764,
                     _4765,
                     _4766,
                     _4767,
                     _4768,
                     _4769 };
    assign _358 = host_lane0_lsb_first;
    assign _4771 = _358 ? _4761 : _4770;
    assign _4772 = _4771[0:0];
    assign _5595 = g_bitpos_0 + _2434;
    assign _5596 = _2088 ? _5595 : _5593;
    assign _5597 = _2079 ? _5596 : _5593;
    assign _5598 = _2064 ? _5597 : _5593;
    assign _5599 = _2433 ? _5593 : _5598;
    assign _5589 = g_bitpos_0 + _2434;
    assign _5590 = g_data_left_0 ? _5589 : g_bitpos_0;
    assign _5591 = _2063 ? g_bitpos_0 : _5590;
    assign _5592 = _2124 ? _5591 : g_bitpos_0;
    assign _5593 = _2116 ? _5592 : g_bitpos_0;
    assign _5600 = _2055 ? _5599 : _5593;
    assign _5602 = _2384 ? _1336 : _5600;
    assign _359 = _5602;
    always @(posedge _433) begin
        if (_431)
            g_bitpos_0 <= _1336;
        else
            g_bitpos_0 <= _359;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4780 <= _4772;
        1:
            _4780 <= _4773;
        2:
            _4780 <= _4774;
        3:
            _4780 <= _4775;
        4:
            _4780 <= _4776;
        5:
            _4780 <= _4777;
        6:
            _4780 <= _4778;
        default:
            _4780 <= _4779;
        endcase
    end
    assign _361 = host_lane0_crc_inv;
    assign _363 = host_lane0_init;
    assign _5655 = g_crc_0[30:0];
    assign _5657 = { _5655,
                     _1328 };
    assign _5648 = g_crc_0[31:31];
    assign _5649 = _2424 ^ _5648;
    assign _5651 = _5649 ? _372 : _2901;
    assign _5645 = g_crc_0[30:0];
    assign _5647 = { _5645,
                     _1328 };
    assign _5652 = _5647 ^ _5651;
    assign _365 = host_lane0_len_pos;
    assign _5641 = g_cnt_0[5:0];
    assign _5642 = _5641 < _365;
    assign _5643 = ~ _5642;
    assign _5636 = g_cnt_0[15:6];
    assign _5638 = _5636 == _1340;
    assign _5639 = ~ _5638;
    assign _367 = host_lane0_crc_resid;
    assign _5635 = ~ _367;
    assign _5640 = _5635 | _5639;
    assign _5644 = _5640 | _5643;
    assign _5653 = _5644 ? _5652 : _5634;
    assign _5654 = _2079 ? _5653 : _5634;
    assign _369 = host_lane0_crc_width;
    assign _5612 = g_left_0 - _4565;
    assign _5613 = _4618 ? _5612 : _5610;
    assign _5614 = _2064 ? _5613 : _5610;
    assign _5615 = _2433 ? _5610 : _5614;
    assign _5606 = g_left_0 - _4565;
    assign _5607 = g_data_left_0 ? g_left_0 : _5606;
    assign _5608 = _2063 ? g_left_0 : _5607;
    assign _5609 = _2124 ? _5608 : g_left_0;
    assign _5610 = _2116 ? _5609 : g_left_0;
    assign _5616 = _2055 ? _5615 : _5610;
    assign _5617 = _5604 ? _369 : _5616;
    assign _5619 = _2384 ? _1464 : _5617;
    assign _370 = _5619;
    always @(posedge _433) begin
        if (_431)
            g_left_0 <= _1464;
        else
            g_left_0 <= _370;
    end
    assign _2122 = g_left_0 == _1464;
    assign _2123 = ~ _2122;
    assign _4616 = ~ g_data_left_0;
    assign _4615 = _2055 & _2064;
    assign _4617 = _4615 & _4616;
    assign _4618 = _4617 & _2123;
    assign _5658 = _4618 ? _5657 : _5654;
    assign _2064 = ~ _2063;
    assign _5659 = _2064 ? _5658 : _5634;
    assign _5660 = _2433 ? _5634 : _5659;
    assign _372 = host_lane0_poly;
    assign _5626 = g_crc_0[31:31];
    assign _5627 = _4782 ^ _5626;
    assign _5629 = _5627 ? _372 : _2901;
    assign _5623 = g_crc_0[30:0];
    assign _5625 = { _5623,
                     _1328 };
    assign _5630 = _5625 ^ _5629;
    assign _5620 = g_crc_0[30:0];
    assign _5622 = { _5620,
                     _1328 };
    assign _5631 = g_data_left_0 ? _5630 : _5622;
    assign _5632 = _2063 ? g_crc_0 : _5631;
    assign _5633 = _2124 ? _5632 : g_crc_0;
    assign _5634 = _2116 ? _5633 : g_crc_0;
    assign _5661 = _2055 ? _5660 : _5634;
    assign _5662 = _2384 ? _363 : _5661;
    assign _5664 = _2382 ? _2901 : _5662;
    assign _373 = _5664;
    always @(posedge _433) begin
        if (_431)
            g_crc_0 <= _2901;
        else
            g_crc_0 <= _373;
    end
    assign _4622 = g_crc_0[31:31];
    assign _4623 = _4622 ^ _361;
    assign _4781 = g_data_left_0 ? _4780 : _4623;
    assign _4782 = _2063 ? _2430 : _4781;
    assign _5665 = _2124 ? _4782 : g_last_0;
    assign _5666 = _2116 ? _5665 : g_last_0;
    assign _5668 = _2055 ? _5667 : _5666;
    assign _5670 = _2384 ? _2718 : _5668;
    assign _374 = _5670;
    always @(posedge _433) begin
        if (_431)
            g_last_0 <= vdd;
        else
            g_last_0 <= _374;
    end
    assign _2429 = ~ g_last_0;
    assign _2426 = _381 == _1481;
    assign _2430 = _2426 ? _2429 : gnd;
    assign _5672 = _399 == _1481;
    assign _5673 = _5672 ? _1889 : g_prev_0;
    assign _5674 = _2055 ? _5673 : g_prev_0;
    assign _5676 = _2384 ? _2718 : _5674;
    assign _375 = _5676;
    always @(posedge _433) begin
        if (_431)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _375;
    end
    assign _2423 = _1889 == g_prev_0;
    assign _5677 = _1984 ? _1889 : _2419;
    assign _5678 = _2055 ? _2419 : _5677;
    assign _376 = _5678;
    always @(posedge _433) begin
        if (_431)
            _2419 <= _1328;
        else
            _2419 <= _376;
    end
    assign _2415 = ~ _1984;
    assign _5680 = _1984 ? _2718 : _2413;
    assign _5682 = _2055 ? _1328 : _5680;
    assign _5684 = _2384 ? _1328 : _5682;
    assign _377 = _5684;
    always @(posedge _433) begin
        if (_431)
            _2413 <= _1328;
        else
            _2413 <= _377;
    end
    assign _2409 = ~ _401;
    assign _2410 = _1900 & _2409;
    assign _2414 = _2410 & _2413;
    assign _2416 = _2414 & _2415;
    assign _2420 = _2416 ? _2419 : _1889;
    assign _2408 = _399 == _1481;
    assign _2424 = _2408 ? _2423 : _2420;
    assign _2431 = _2424 == _2430;
    assign _2432 = ~ _2431;
    assign _2433 = _2063 & _2432;
    assign _5695 = _2433 ? _5690 : _5694;
    assign _5686 = g_cnt_0 + _5986;
    assign _5687 = g_data_left_0 ? _5686 : g_cnt_0;
    assign _5688 = _2063 ? g_cnt_0 : _5687;
    assign _5689 = _2124 ? _5688 : g_cnt_0;
    assign _5690 = _2116 ? _5689 : g_cnt_0;
    assign _5696 = _2055 ? _5695 : _5690;
    assign _5698 = _2384 ? _1440 : _5696;
    assign _378 = _5698;
    always @(posedge _433) begin
        if (_431)
            g_cnt_0 <= _1440;
        else
            g_cnt_0 <= _378;
    end
    assign g_data_left_0 = g_cnt_0 < _2077;
    assign _2117 = _2063 | g_data_left_0;
    assign _2124 = _2117 | _2123;
    assign _5715 = _2124 ? _5714 : g_run_0;
    assign _5716 = _2116 ? _5715 : g_run_0;
    assign _5734 = _2055 ? _5733 : _5716;
    assign _5736 = _2384 ? _1336 : _5734;
    assign _379 = _5736;
    always @(posedge _433) begin
        if (_431)
            g_run_0 <= _1336;
        else
            g_run_0 <= _379;
    end
    assign _2062 = g_run_0 == _207;
    assign _381 = host_lane0_stuff;
    assign _2057 = _381 == _3672;
    assign _2058 = ~ _2057;
    assign _2063 = _2058 & _2062;
    assign _2681 = ~ _2063;
    assign _2682 = _2681 & g_data_left_0;
    assign _2685 = _2682 & _2684;
    assign _2051 = ~ _2045;
    assign _2052 = _2048 & _2051;
    always @(posedge _433) begin
        if (_431)
            _2048 <= _1328;
        else
            _2048 <= _2045;
    end
    assign _2049 = ~ _2048;
    assign _2041 = _475[7:7];
    assign _2040 = _475[6:6];
    assign _2039 = _475[5:5];
    assign _2038 = _475[4:4];
    assign _2037 = _475[3:3];
    assign _2036 = _475[2:2];
    assign _2035 = _475[1:1];
    assign _2034 = _475[0:0];
    assign _383 = host_lane0_clk_pin;
    always @* begin
        case (_383)
        0:
            _2042 <= _2034;
        1:
            _2042 <= _2035;
        2:
            _2042 <= _2036;
        3:
            _2042 <= _2037;
        4:
            _2042 <= _2038;
        5:
            _2042 <= _2039;
        6:
            _2042 <= _2040;
        default:
            _2042 <= _2041;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _2045 <= _1328;
        else
            _2045 <= _2042;
    end
    assign _2050 = _2045 & _2049;
    assign _385 = host_lane0_clk_edge;
    assign _2053 = _385 ? _2052 : _2050;
    assign _2112 = g_ph_0 == _1440;
    assign _2009 = _1984 & _2008;
    assign _2010 = _2009 & g_hoff_0;
    assign _2109 = ~ _2010;
    assign _2108 = ~ _2004;
    assign _2110 = _2108 & _2109;
    assign _2113 = _2110 & _2112;
    assign _2114 = _1903 ? vdd : _2113;
    assign _2115 = _401 ? _2053 : _2114;
    assign _2106 = ~ _405;
    assign _2105 = _1876 | _2104;
    assign _2107 = _2105 & _2106;
    assign _2116 = _2107 & _2115;
    assign _2686 = _2116 & _2685;
    assign _2692 = _2686 & _2691;
    assign _5737 = ~ _405;
    assign _5738 = _389 & _5737;
    assign _5739 = _5738 & _2692;
    assign _5743 = _5739 ? _1328 : _5741;
    assign _5415 = _406 == _2434;
    assign _5745 = _5415 ? _1328 : _5743;
    assign _5428 = _406 == _2404;
    assign _5426 = _406 == _2403;
    assign _5429 = _5426 | _5428;
    assign _5430 = _5429 | _440;
    assign _5747 = _5430 ? _1328 : _5745;
    assign _386 = _5747;
    always @(posedge _433) begin
        if (_431)
            _2280 <= _1328;
        else
            _2280 <= _386;
    end
    assign _5749 = _2280 | _5748;
    assign _387 = _5749;
    assign _2101 = ~ _405;
    assign _389 = host_pkt0_en;
    assign _2102 = _389 & _2101;
    assign _2103 = _1898 & _2102;
    assign _2104 = _2103 & _387;
    assign _4810 = _1898 & _1896;
    assign _4809 = _1876 | _855;
    assign _4811 = _4809 | _4810;
    assign _4812 = _4811 | _2104;
    assign _4814 = _4812 & _4813;
    assign _5760 = _4814 ? _5759 : g_ph_0;
    assign _5762 = _2384 ? _1440 : _5760;
    assign _390 = _5762;
    always @(posedge _433) begin
        if (_431)
            g_ph_0 <= _1440;
        else
            g_ph_0 <= _390;
    end
    assign _2005 = g_ph_0 < _1990;
    assign _1935 = _1611[7:7];
    assign _1934 = _1611[6:6];
    assign _1933 = _1611[5:5];
    assign _1932 = _1611[4:4];
    assign _1931 = _1611[3:3];
    assign _1930 = _1611[2:2];
    assign _1929 = _1611[1:1];
    assign _392 = pins_hn;
    always @(posedge _433) begin
        if (_431)
            _1611 <= _1490;
        else
            _1611 <= _392;
    end
    assign _1928 = _1611[0:0];
    always @* begin
        case (_397)
        0:
            _1936 <= _1928;
        1:
            _1936 <= _1929;
        2:
            _1936 <= _1930;
        3:
            _1936 <= _1931;
        4:
            _1936 <= _1932;
        5:
            _1936 <= _1933;
        6:
            _1936 <= _1934;
        default:
            _1936 <= _1935;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _1939 <= _1328;
        else
            _1939 <= _1936;
    end
    assign _1940 = _1939 == _1889;
    assign _1959 = ~ g_hoff_0;
    assign _1960 = _1959 & _1940;
    assign _2008 = _1960 ? _2007 : _2005;
    assign _1999 = _1964[17:0];
    assign _1997 = _1964[18:18];
    assign _1998 = ~ _1997;
    assign _2000 = { _1998,
                     _1999 };
    assign _1995 = _1992[17:0];
    assign _1986 = _395[15:1];
    assign _1987 = { _1328,
                     _1986 };
    always @(posedge _433) begin
        if (_431)
            _1990 <= _1440;
        else
            _1990 <= _1987;
    end
    assign _1992 = { gnd,
                     _1990,
                     _1481 };
    assign _1993 = _1992[18:18];
    assign _1994 = ~ _1993;
    assign _1996 = { _1994,
                     _1995 };
    assign _2001 = _1996 < _2000;
    assign _5763 = _2001 | _2008;
    assign _5764 = _1984 & _5763;
    assign _5769 = _5764 ? _5768 : _5767;
    assign _5771 = _2384 ? _1328 : _5769;
    assign _393 = _5771;
    always @(posedge _433) begin
        if (_431)
            g_hoff_0 <= _1328;
        else
            g_hoff_0 <= _393;
    end
    assign _1942 = g_hoff_0 & _1941;
    assign _1958 = _1942 ? _1957 : _1956;
    assign _1964 = { _1958,
                     _1963,
                     vdd };
    assign _1965 = _1964[18:18];
    assign _1966 = ~ _1965;
    assign _1968 = { _1966,
                     _1967 };
    assign _1923 = _1920[17:0];
    assign _1916 = { _1336,
                     _395 };
    assign _395 = host_lane0_div_int;
    assign _1909 = _395[15:1];
    assign _1910 = { _1328,
                     _1909 };
    assign _1911 = { _1336,
                     _1910 };
    assign _1912 = _1911[16:0];
    assign _1914 = { _1912,
                     _3672 };
    assign _1917 = _1914 - _1916;
    always @(posedge _433) begin
        if (_431)
            _1920 <= _1976;
        else
            _1920 <= _1917;
    end
    assign _1921 = _1920[18:18];
    assign _1922 = ~ _1921;
    assign _1924 = { _1922,
                     _1923 };
    assign _1969 = _1924 < _1968;
    assign _1983 = _1969 & _1982;
    assign _855 = g_mode_0 == _2870;
    assign _1905 = _1876 | _855;
    assign _1904 = _1896 & _1900;
    assign _1906 = _1904 & _1905;
    assign _1984 = _1906 & _1983;
    assign _2002 = _1984 & _2001;
    assign _2004 = _2002 & _2003;
    assign _2030 = _2004 ? _2029 : _2028;
    assign _1900 = _399 == _1482;
    assign _1901 = ~ _1900;
    assign _1898 = g_mode_0 == _1481;
    assign _1902 = _1898 | _1901;
    assign _1895 = ~ _401;
    always @(posedge _433) begin
        if (_431)
            _1892 <= _1328;
        else
            _1892 <= _1889;
    end
    assign _1885 = _475[7:7];
    assign _1884 = _475[6:6];
    assign _1883 = _475[5:5];
    assign _1882 = _475[4:4];
    assign _1881 = _475[3:3];
    assign _1880 = _475[2:2];
    assign _1879 = _475[1:1];
    assign _1878 = _475[0:0];
    assign _397 = host_lane0_data_pin;
    always @* begin
        case (_397)
        0:
            _1886 <= _1878;
        1:
            _1886 <= _1879;
        2:
            _1886 <= _1880;
        3:
            _1886 <= _1881;
        4:
            _1886 <= _1882;
        5:
            _1886 <= _1883;
        6:
            _1886 <= _1884;
        default:
            _1886 <= _1885;
        endcase
    end
    always @(posedge _433) begin
        if (_431)
            _1889 <= _1328;
        else
            _1889 <= _1886;
    end
    assign _1893 = _1889 ^ _1892;
    assign _1894 = _405 & _1893;
    assign _1896 = _1894 & _1895;
    assign _1903 = _1896 & _1902;
    assign _2033 = _1903 ? _2032 : _2030;
    assign _2054 = _401 ? _2053 : _2033;
    assign _399 = host_lane0_code;
    assign _2391 = _399 == _1482;
    assign _2392 = ~ _2391;
    assign _401 = host_lane0_clk_pin_en;
    assign _2388 = ~ _401;
    assign _403 = host_lane0_readback;
    assign _405 = host_lane0_dir;
    assign _2385 = ~ _405;
    assign _2386 = _1876 & _2385;
    assign _2387 = _2386 & _403;
    assign _2389 = _2387 & _2388;
    assign _2393 = _2389 & _2392;
    assign _2394 = _2393 & _2054;
    assign _2399 = _2394 & _2398;
    assign _5785 = _2399 ? _3672 : _5783;
    assign _5837 = _2055 ? _5836 : _5785;
    assign _2099 = _406 == _2403;
    assign _5839 = _2099 ? _3672 : _5837;
    assign _5604 = _406 == _2767;
    assign _5846 = _5604 ? _5845 : _5839;
    assign _2384 = _406 == _2434;
    assign _5853 = _2384 ? _5852 : _5846;
    assign _3722 = _963[90:88];
    assign _3721 = _957[90:88];
    assign _3720 = _951[90:88];
    assign _3719 = _471[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3719;
        1:
            f_w_tx_pin <= _3720;
        2:
            f_w_tx_pin <= _3721;
        default:
            f_w_tx_pin <= _3722;
        endcase
    end
    assign _3715 = _963[87:87];
    assign _3714 = _957[87:87];
    assign _3713 = _951[87:87];
    assign _3712 = _471[87:87];
    always @* begin
        case (f_winner)
        0:
            _3716 <= _3712;
        1:
            _3716 <= _3713;
        2:
            _3716 <= _3714;
        default:
            _3716 <= _3715;
        endcase
    end
    assign _5772 = ~ _3716;
    assign _5773 = _1457 & _5772;
    assign _5775 = _5773 ? f_w_tx_pin : _1336;
    assign _406 = _5775;
    assign _2381 = _406 == _2404;
    assign _2382 = _2381 | _440;
    assign _5855 = _2382 ? _3672 : _5853;
    assign _407 = _5855;
    always @(posedge _433) begin
        if (_431)
            g_mode_0 <= _3672;
        else
            g_mode_0 <= _407;
    end
    assign _1876 = g_mode_0 == _1482;
    assign _1877 = _1876 & _405;
    assign _2055 = _1877 & _2054;
    assign _2065 = _2055 & _2064;
    assign _2079 = _2065 & g_data_left_0;
    assign _2088 = _2079 & _2087;
    assign g_rx_push_0 = _2088 & _2093;
    always @(posedge _433) begin
        if (_431)
            _2097 <= _1328;
        else
            _2097 <= g_rx_push_0;
    end
    assign _2142 = _2097 | _2141;
    assign _2507 = _2142 & _2506;
    assign _4707 = _2507 | _2546;
    assign _409 = host_rx_to_tx;
    assign _4708 = _409 & _4707;
    assign _410 = _4708;
    assign _4106 = _410 | _4105;
    assign _4108 = _4106 & _4107;
    assign _5856 = _4108 ^ _5570;
    assign _5862 = _5856 ? _5861 : _411;
    always @(posedge _433) begin
        if (_431)
            _5865 <= _1464;
        else
            _5865 <= _5862;
    end
    assign _411 = _5865;
    assign f_tx_empty = _411 == _1464;
    assign _5872 = ~ f_tx_empty;
    assign _5874 = _5872 & f_tx_head_mark;
    assign _5869 = f_a_tx_op == _1482;
    assign _2673 = _562[28:27];
    assign _963 = _470[511:400];
    assign _2671 = _963[95:94];
    assign _957 = _470[399:288];
    assign _2670 = _957[95:94];
    assign _2669 = _951[95:94];
    assign _2668 = _471[95:94];
    always @* begin
        case (f_winner)
        0:
            _2672 <= _2668;
        1:
            _2672 <= _2669;
        2:
            _2672 <= _2670;
        default:
            _2672 <= _2671;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2673 : _2672;
    assign _5867 = f_a_tx_op == _1481;
    assign _5870 = _5867 | _5869;
    assign _5871 = f_act_en & _5870;
    assign _5875 = _5871 ? _5874 : f_tx_last;
    assign _412 = _5875;
    always @(posedge _433) begin
        if (_431)
            f_tx_last <= _1328;
        else
            f_tx_last <= _412;
    end
    assign _1071 = _951[62:62];
    assign _1070 = _1068 == _2259;
    assign _1072 = _1070 & _1071;
    assign _1073 = _1072 & f_tx_last;
    assign _1074 = ~ _1073;
    assign _1068 = _951[61:58];
    always @* begin
        case (_1068)
        0:
            _1075 <= _1074;
        1:
            _1075 <= _820;
        2:
            _1075 <= _824;
        3:
            _1075 <= _828;
        4:
            _1075 <= f_tx_empty;
        5:
            _1075 <= _832;
        6:
            _1075 <= f_flag6;
        7:
            _1075 <= _850;
        8:
            _1075 <= _855;
        9:
            _1075 <= _858;
        10:
            _1075 <= _861;
        11:
            _1075 <= _864;
        12:
            _1075 <= _869;
        13:
            _1075 <= _872;
        14:
            _1075 <= _883;
        default:
            _1075 <= _886;
        endcase
    end
    assign _1076 = _1075 ^ _1071;
    assign _1063 = _951[57:42];
    assign _1065 = _1063 == _1325;
    assign _1054 = _1000[57:42];
    assign _1055 = { gnd,
                     _1054 };
    assign _1056 = _1055 + _1043;
    always @(posedge _433) begin
        if (_431)
            _1059 <= _1395;
        else
            _1059 <= _1056;
    end
    assign _1060 = _1059 < _999;
    assign _1061 = ~ _1060;
    assign _1050 = _951[41:26];
    assign _1052 = _1050 == _1440;
    assign _1043 = { _1379,
                     _1042 };
    assign _1001 = _1000[41:26];
    assign _1002 = { gnd,
                     _1001 };
    assign _1044 = _1002 + _1043;
    always @(posedge _433) begin
        if (_431)
            _1047 <= _1395;
        else
            _1047 <= _1044;
    end
    assign gnd = 1'b0;
    assign _999 = { gnd,
                    _996 };
    assign _1048 = _999 < _1047;
    assign _1049 = ~ _1048;
    assign _1053 = _1049 | _1052;
    assign _1062 = _1053 & _1061;
    assign _5896 = { _1343,
                     _5895 };
    assign _5890 = _512 + _5986;
    assign _5886 = _512 == _1325;
    assign _5887 = ~ _5886;
    assign _5888 = f_tick & _5887;
    assign _5891 = _5888 ? _5890 : _512;
    assign _5883 = f_a_rst[2:2];
    assign _5884 = f_act_en & _5883;
    assign _5897 = _5884 ? _5896 : _5891;
    assign _5899 = _2796 ? _1440 : _5897;
    assign _413 = _5899;
    always @(posedge _433) begin
        if (_431)
            _512 <= _1440;
        else
            _512 <= _413;
    end
    assign _1304 = _1274[0:0];
    assign _1306 = _1304 ? _773 : _1336;
    assign _1301 = _1274[1:1];
    assign _1303 = _1301 ? _747 : _1336;
    assign _1307 = _1303 < _1306;
    assign _1308 = _1307 ? _1306 : _1303;
    assign _1296 = _1274[2:2];
    assign _1298 = _1296 ? _719 : _1336;
    assign _1293 = _1274[3:3];
    assign _1295 = _1293 ? _693 : _1336;
    assign _1299 = _1295 < _1298;
    assign _1300 = _1299 ? _1298 : _1295;
    assign _1309 = _1300 < _1308;
    assign _1310 = _1309 ? _1308 : _1300;
    assign _1286 = _1274[4:4];
    assign _1288 = _1286 ? _663 : _1336;
    assign _1283 = _1274[5:5];
    assign _1285 = _1283 ? _637 : _1336;
    assign _1289 = _1285 < _1288;
    assign _1290 = _1289 ? _1288 : _1285;
    assign _1278 = _1274[6:6];
    assign _1280 = _1278 ? _609 : _1336;
    assign _1273 = _539[511:400];
    assign _1274 = _1273[23:16];
    assign _1275 = _1274[7:7];
    assign _1277 = _1275 ? _583 : _1336;
    assign _1281 = _1277 < _1280;
    assign _1282 = _1281 ? _1280 : _1277;
    assign _1291 = _1282 < _1290;
    assign _1292 = _1291 ? _1290 : _1282;
    assign _1311 = _1292 < _1310;
    assign _1312 = _1311 ? _1310 : _1292;
    always @(posedge _433) begin
        if (_431)
            f_adjage3 <= _1336;
        else
            f_adjage3 <= _1312;
    end
    assign _1177 = _1147[0:0];
    assign _1179 = _1177 ? _773 : _1336;
    assign _1174 = _1147[1:1];
    assign _1176 = _1174 ? _747 : _1336;
    assign _1180 = _1176 < _1179;
    assign _1181 = _1180 ? _1179 : _1176;
    assign _1169 = _1147[2:2];
    assign _1171 = _1169 ? _719 : _1336;
    assign _1166 = _1147[3:3];
    assign _1168 = _1166 ? _693 : _1336;
    assign _1172 = _1168 < _1171;
    assign _1173 = _1172 ? _1171 : _1168;
    assign _1182 = _1173 < _1181;
    assign _1183 = _1182 ? _1181 : _1173;
    assign _1159 = _1147[4:4];
    assign _1161 = _1159 ? _663 : _1336;
    assign _1156 = _1147[5:5];
    assign _1158 = _1156 ? _637 : _1336;
    assign _1162 = _1158 < _1161;
    assign _1163 = _1162 ? _1161 : _1158;
    assign _1151 = _1147[6:6];
    assign _1153 = _1151 ? _609 : _1336;
    assign _1143 = _539[399:288];
    assign _1147 = _1143[23:16];
    assign _1148 = _1147[7:7];
    assign _1150 = _1148 ? _583 : _1336;
    assign _1154 = _1150 < _1153;
    assign _1155 = _1154 ? _1153 : _1150;
    assign _1164 = _1155 < _1163;
    assign _1165 = _1164 ? _1163 : _1155;
    assign _1184 = _1165 < _1183;
    assign _1185 = _1184 ? _1183 : _1165;
    always @(posedge _433) begin
        if (_431)
            f_adjage2 <= _1336;
        else
            f_adjage2 <= _1185;
    end
    assign _1034 = _1004[0:0];
    assign _1036 = _1034 ? _773 : _1336;
    assign _1031 = _1004[1:1];
    assign _1033 = _1031 ? _747 : _1336;
    assign _1037 = _1033 < _1036;
    assign _1038 = _1037 ? _1036 : _1033;
    assign _1026 = _1004[2:2];
    assign _1028 = _1026 ? _719 : _1336;
    assign _1023 = _1004[3:3];
    assign _1025 = _1023 ? _693 : _1336;
    assign _1029 = _1025 < _1028;
    assign _1030 = _1029 ? _1028 : _1025;
    assign _1039 = _1030 < _1038;
    assign _1040 = _1039 ? _1038 : _1030;
    assign _1016 = _1004[4:4];
    assign _1018 = _1016 ? _663 : _1336;
    assign _1013 = _1004[5:5];
    assign _1015 = _1013 ? _637 : _1336;
    assign _1019 = _1015 < _1018;
    assign _1020 = _1019 ? _1018 : _1015;
    assign _1008 = _1004[6:6];
    assign _1010 = _1008 ? _609 : _1336;
    assign _1000 = _539[287:176];
    assign _1004 = _1000[23:16];
    assign _1005 = _1004[7:7];
    assign _1007 = _1005 ? _583 : _1336;
    assign _1011 = _1007 < _1010;
    assign _1012 = _1011 ? _1010 : _1007;
    assign _1021 = _1012 < _1020;
    assign _1022 = _1021 ? _1020 : _1012;
    assign _1041 = _1022 < _1040;
    assign _1042 = _1041 ? _1040 : _1022;
    always @(posedge _433) begin
        if (_431)
            f_adjage1 <= _1336;
        else
            f_adjage1 <= _1042;
    end
    assign _771 = { _3672,
                    f_tick };
    assign _768 = f_tage0 + _2434;
    assign _5901 = _455 == _1482;
    assign _5903 = _5901 ? _1336 : f_tage0;
    assign _5900 = _455 == _1481;
    assign _5904 = _5900 ? _772 : _5903;
    assign _414 = _5904;
    always @(posedge _433) begin
        if (_431)
            f_tage0 <= _1336;
        else
            f_tage0 <= _414;
    end
    assign _763 = f_tage0 == _2761;
    assign _764 = ~ _763;
    assign _758 = f_changed[0:0];
    assign _765 = _758 & _764;
    assign _766 = _765 & f_tick;
    assign _769 = _766 ? _768 : f_tage0;
    assign _755 = f_changed[0:0];
    assign _756 = ~ _755;
    assign _754 = f_chg_now[0:0];
    assign _757 = _754 & _756;
    assign _772 = _757 ? _771 : _769;
    assign _751 = f_changed_all[0:0];
    assign _752 = f_in_fetch & _751;
    assign _773 = _752 ? _772 : _1336;
    assign _749 = _544[0:0];
    assign _774 = _749 ? _773 : _1336;
    assign _745 = { _3672,
                    f_tick };
    assign _742 = f_tage1 + _2434;
    assign _5906 = _455 == _1482;
    assign _5908 = _5906 ? _1336 : f_tage1;
    assign _5905 = _455 == _1481;
    assign _5909 = _5905 ? _746 : _5908;
    assign _415 = _5909;
    always @(posedge _433) begin
        if (_431)
            f_tage1 <= _1336;
        else
            f_tage1 <= _415;
    end
    assign _737 = f_tage1 == _2761;
    assign _738 = ~ _737;
    assign _732 = f_changed[1:1];
    assign _739 = _732 & _738;
    assign _740 = _739 & f_tick;
    assign _743 = _740 ? _742 : f_tage1;
    assign _729 = f_changed[1:1];
    assign _730 = ~ _729;
    assign _728 = f_chg_now[1:1];
    assign _731 = _728 & _730;
    assign _746 = _731 ? _745 : _743;
    assign _725 = f_changed_all[1:1];
    assign _726 = f_in_fetch & _725;
    assign _747 = _726 ? _746 : _1336;
    assign _723 = _544[1:1];
    assign _748 = _723 ? _747 : _1336;
    assign _775 = _748 < _774;
    assign _776 = _775 ? _774 : _748;
    assign _717 = { _3672,
                    f_tick };
    assign _714 = f_tage2 + _2434;
    assign _5911 = _455 == _1482;
    assign _5913 = _5911 ? _1336 : f_tage2;
    assign _5910 = _455 == _1481;
    assign _5914 = _5910 ? _718 : _5913;
    assign _416 = _5914;
    always @(posedge _433) begin
        if (_431)
            f_tage2 <= _1336;
        else
            f_tage2 <= _416;
    end
    assign _709 = f_tage2 == _2761;
    assign _710 = ~ _709;
    assign _704 = f_changed[2:2];
    assign _711 = _704 & _710;
    assign _712 = _711 & f_tick;
    assign _715 = _712 ? _714 : f_tage2;
    assign _701 = f_changed[2:2];
    assign _702 = ~ _701;
    assign _700 = f_chg_now[2:2];
    assign _703 = _700 & _702;
    assign _718 = _703 ? _717 : _715;
    assign _697 = f_changed_all[2:2];
    assign _698 = f_in_fetch & _697;
    assign _719 = _698 ? _718 : _1336;
    assign _695 = _544[2:2];
    assign _720 = _695 ? _719 : _1336;
    assign _691 = { _3672,
                    f_tick };
    assign _688 = f_tage3 + _2434;
    assign _5916 = _455 == _1482;
    assign _5918 = _5916 ? _1336 : f_tage3;
    assign _5915 = _455 == _1481;
    assign _5919 = _5915 ? _692 : _5918;
    assign _417 = _5919;
    always @(posedge _433) begin
        if (_431)
            f_tage3 <= _1336;
        else
            f_tage3 <= _417;
    end
    assign _683 = f_tage3 == _2761;
    assign _684 = ~ _683;
    assign _678 = f_changed[3:3];
    assign _685 = _678 & _684;
    assign _686 = _685 & f_tick;
    assign _689 = _686 ? _688 : f_tage3;
    assign _675 = f_changed[3:3];
    assign _676 = ~ _675;
    assign _674 = f_chg_now[3:3];
    assign _677 = _674 & _676;
    assign _692 = _677 ? _691 : _689;
    assign _671 = f_changed_all[3:3];
    assign _672 = f_in_fetch & _671;
    assign _693 = _672 ? _692 : _1336;
    assign _669 = _544[3:3];
    assign _694 = _669 ? _693 : _1336;
    assign _721 = _694 < _720;
    assign _722 = _721 ? _720 : _694;
    assign _777 = _722 < _776;
    assign _778 = _777 ? _776 : _722;
    assign _661 = { _3672,
                    f_tick };
    assign _658 = f_tage4 + _2434;
    assign _5921 = _455 == _1482;
    assign _5923 = _5921 ? _1336 : f_tage4;
    assign _5920 = _455 == _1481;
    assign _5924 = _5920 ? _662 : _5923;
    assign _418 = _5924;
    always @(posedge _433) begin
        if (_431)
            f_tage4 <= _1336;
        else
            f_tage4 <= _418;
    end
    assign _653 = f_tage4 == _2761;
    assign _654 = ~ _653;
    assign _648 = f_changed[4:4];
    assign _655 = _648 & _654;
    assign _656 = _655 & f_tick;
    assign _659 = _656 ? _658 : f_tage4;
    assign _645 = f_changed[4:4];
    assign _646 = ~ _645;
    assign _644 = f_chg_now[4:4];
    assign _647 = _644 & _646;
    assign _662 = _647 ? _661 : _659;
    assign _641 = f_changed_all[4:4];
    assign _642 = f_in_fetch & _641;
    assign _663 = _642 ? _662 : _1336;
    assign _639 = _544[4:4];
    assign _664 = _639 ? _663 : _1336;
    assign _635 = { _3672,
                    f_tick };
    assign _632 = f_tage5 + _2434;
    assign _5926 = _455 == _1482;
    assign _5928 = _5926 ? _1336 : f_tage5;
    assign _5925 = _455 == _1481;
    assign _5929 = _5925 ? _636 : _5928;
    assign _419 = _5929;
    always @(posedge _433) begin
        if (_431)
            f_tage5 <= _1336;
        else
            f_tage5 <= _419;
    end
    assign _627 = f_tage5 == _2761;
    assign _628 = ~ _627;
    assign _622 = f_changed[5:5];
    assign _629 = _622 & _628;
    assign _630 = _629 & f_tick;
    assign _633 = _630 ? _632 : f_tage5;
    assign _619 = f_changed[5:5];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[5:5];
    assign _621 = _618 & _620;
    assign _636 = _621 ? _635 : _633;
    assign _615 = f_changed_all[5:5];
    assign _616 = f_in_fetch & _615;
    assign _637 = _616 ? _636 : _1336;
    assign _613 = _544[5:5];
    assign _638 = _613 ? _637 : _1336;
    assign _665 = _638 < _664;
    assign _666 = _665 ? _664 : _638;
    assign _607 = { _3672,
                    f_tick };
    assign _604 = f_tage6 + _2434;
    assign _5931 = _455 == _1482;
    assign _5933 = _5931 ? _1336 : f_tage6;
    assign _5930 = _455 == _1481;
    assign _5934 = _5930 ? _608 : _5933;
    assign _420 = _5934;
    always @(posedge _433) begin
        if (_431)
            f_tage6 <= _1336;
        else
            f_tage6 <= _420;
    end
    assign _599 = f_tage6 == _2761;
    assign _600 = ~ _599;
    assign _594 = f_changed[6:6];
    assign _601 = _594 & _600;
    assign _602 = _601 & f_tick;
    assign _605 = _602 ? _604 : f_tage6;
    assign _591 = f_changed[6:6];
    assign _592 = ~ _591;
    assign _590 = f_chg_now[6:6];
    assign _593 = _590 & _592;
    assign _608 = _593 ? _607 : _605;
    assign _587 = f_changed_all[6:6];
    assign _588 = f_in_fetch & _587;
    assign _609 = _588 ? _608 : _1336;
    assign _585 = _544[6:6];
    assign _610 = _585 ? _609 : _1336;
    assign _581 = { _3672,
                    f_tick };
    assign _578 = f_tage7 + _2434;
    assign _5936 = _455 == _1482;
    assign _5938 = _5936 ? _1336 : f_tage7;
    assign _5935 = _455 == _1481;
    assign _5939 = _5935 ? _582 : _5938;
    assign _421 = _5939;
    always @(posedge _433) begin
        if (_431)
            f_tage7 <= _1336;
        else
            f_tage7 <= _421;
    end
    assign _559 = f_tage7 == _2761;
    assign _560 = ~ _559;
    assign _554 = f_changed[7:7];
    assign _561 = _554 & _560;
    assign _576 = _561 & f_tick;
    assign _579 = _576 ? _578 : f_tage7;
    assign _551 = f_changed[7:7];
    assign _552 = ~ _551;
    assign _550 = f_chg_now[7:7];
    assign _553 = _550 & _552;
    assign _582 = _553 ? _581 : _579;
    assign _547 = f_changed_all[7:7];
    assign _548 = f_in_fetch & _547;
    assign _583 = _548 ? _582 : _1336;
    assign _5942 = f_beat == _2434;
    assign _5943 = _5942 ? _426 : _469;
    assign _5940 = _455 == _1481;
    assign _5944 = _5940 ? _5943 : _469;
    assign _422 = _5944;
    always @(posedge _433) begin
        if (_431)
            _469 <= _459;
        else
            _469 <= _422;
    end
    assign _536 = f_beat == _2434;
    assign _537 = f_in_fetch & _536;
    assign _538 = _537 ? _426 : _469;
    assign _5947 = f_beat == _2403;
    assign _5948 = _5947 ? _426 : _466;
    assign _5945 = _455 == _1481;
    assign _5949 = _5945 ? _5948 : _466;
    assign _423 = _5949;
    always @(posedge _433) begin
        if (_431)
            _466 <= _459;
        else
            _466 <= _423;
    end
    assign _532 = f_beat == _2403;
    assign _533 = f_in_fetch & _532;
    assign _534 = _533 ? _426 : _466;
    assign _5952 = f_beat == _2767;
    assign _5953 = _5952 ? _426 : _463;
    assign _5950 = _455 == _1481;
    assign _5954 = _5950 ? _5953 : _463;
    assign _424 = _5954;
    always @(posedge _433) begin
        if (_431)
            _463 <= _459;
        else
            _463 <= _424;
    end
    assign _528 = f_beat == _2767;
    assign _529 = f_in_fetch & _528;
    assign _530 = _529 ? _426 : _463;
    assign _426 = ram_rec_rdata;
    assign _524 = f_beat == _2404;
    assign _525 = f_in_fetch & _524;
    assign _526 = _525 ? _426 : _460;
    assign _539 = { _526,
                    _530,
                    _534,
                    _538 };
    assign _540 = _539[175:64];
    assign _544 = _540[23:16];
    assign _545 = _544[7:7];
    assign _584 = _545 ? _583 : _1336;
    assign _611 = _584 < _610;
    assign _612 = _611 ? _610 : _584;
    assign _667 = _612 < _666;
    assign _668 = _667 ? _666 : _612;
    assign _779 = _668 < _778;
    assign _780 = _779 ? _778 : _668;
    always @(posedge _433) begin
        if (_431)
            f_adjage0 <= _1336;
        else
            f_adjage0 <= _780;
    end
    always @* begin
        case (f_winner)
        0:
            _5893 <= f_adjage0;
        1:
            _5893 <= f_adjage1;
        2:
            _5893 <= f_adjage2;
        default:
            _5893 <= f_adjage3;
        endcase
    end
    assign _5895 = f_entry_now ? _1336 : _5893;
    assign _5969 = { _1343,
                     _5895 };
    assign _5966 = _509 + _5986;
    assign _5962 = _509 == _1325;
    assign _5963 = ~ _5962;
    assign _573 = 9'b111111111;
    assign _574 = _566 == _573;
    assign _571 = 6'b111111;
    assign _570 = _566[5:0];
    assign _572 = _570 == _571;
    assign _5955 = 9'b000000001;
    assign _5956 = _566 + _5955;
    assign _5958 = _2796 ? _4297 : _5956;
    assign _427 = _5958;
    always @(posedge _433) begin
        if (_431)
            _566 <= _4297;
        else
            _566 <= _427;
    end
    assign _567 = _566[2:0];
    assign _569 = _567 == _2761;
    assign _563 = _562[63:62];
    always @* begin
        case (_563)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _569;
        2:
            f_tick <= _572;
        default:
            f_tick <= _574;
        endcase
    end
    assign _5964 = f_tick & _5963;
    assign _5967 = _5964 ? _5966 : _509;
    assign _5959 = f_a_rst[1:1];
    assign _5960 = f_act_en & _5959;
    assign _5970 = _5960 ? _5969 : _5967;
    assign _5972 = _2796 ? _1440 : _5970;
    assign _428 = _5972;
    always @(posedge _433) begin
        if (_431)
            _509 <= _1440;
        else
            _509 <= _428;
    end
    assign _995 = _951[25:24];
    always @* begin
        case (_995)
        0:
            _996 <= f_clk0;
        1:
            _996 <= _509;
        2:
            _996 <= _512;
        default:
            _996 <= _512;
        endcase
    end
    assign _998 = _996 == _1325;
    assign _1066 = _998 ? _1065 : _1062;
    always @(posedge _433) begin
        if (_431)
            _494 <= _1490;
        else
            _494 <= _478;
    end
    assign f_chg_now = _478 ^ _494;
    assign _5974 = _455 == _1482;
    assign _5976 = _5974 ? _1490 : f_changed;
    assign _5973 = _455 == _1481;
    assign _5977 = _5973 ? f_changed_all : _5976;
    assign _5979 = _2796 ? _1490 : _5977;
    assign _429 = _5979;
    always @(posedge _433) begin
        if (_431)
            f_changed <= _1490;
        else
            f_changed <= _429;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _989 = f_changed_all & f_chgmask1;
    assign _991 = _989 == _1490;
    assign _992 = ~ _991;
    assign f_chgmask1 = _951[23:16];
    assign _988 = f_chgmask1 == _1490;
    assign _993 = _988 | _992;
    assign _982 = _951[7:0];
    assign _980 = _951[15:8];
    assign vdd = 1'b1;
    assign _431 = clear;
    assign _433 = clock;
    assign _435 = pins_in;
    always @(posedge _433) begin
        if (_431)
            _475 <= _1490;
        else
            _475 <= _435;
    end
    always @(posedge _433) begin
        if (_431)
            _478 <= _1490;
        else
            _478 <= _475;
    end
    assign _981 = _478 ^ _980;
    assign _983 = _981 & _982;
    assign _985 = _983 == _1490;
    assign _951 = _470[287:176];
    assign f_valid1 = _951[111:111];
    assign _986 = f_valid1 & _985;
    assign _994 = _986 & _993;
    assign _1067 = _994 & _1066;
    assign _1077 = _1067 & _1076;
    assign _1116 = _1077 & _1115;
    assign _1117 = f_in_eval & _1116;
    assign _1121 = _1117 & _1120;
    assign f_fire1 = _1121 & _978;
    assign _1270 = f_fire1 ? _1481 : _1268;
    assign f_winner = f_fire0 ? _3672 : _1270;
    always @* begin
        case (f_winner)
        0:
            _5880 <= _5876;
        1:
            _5880 <= _5877;
        2:
            _5880 <= _5878;
        default:
            _5880 <= _5879;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5881 : _5880;
    assign _5980 = f_a_rst[0:0];
    assign _2580 = f_beat == _2404;
    assign f_in_fetch = _455 == _1481;
    assign f_entry_now = f_in_fetch & _2580;
    assign f_act_en = f_entry_now | _1457;
    assign _5981 = f_act_en & _5980;
    assign _5991 = _5981 ? _5990 : _5988;
    assign _5993 = _2796 ? _1440 : _5991;
    assign _436 = _5993;
    always @(posedge _433) begin
        if (_431)
            f_clk0 <= _1440;
        else
            f_clk0 <= _436;
    end
    assign _2850 = _562[33:32];
    always @* begin
        case (_2850)
        0:
            _2851 <= f_clk0;
        1:
            _2851 <= _509;
        2:
            _2851 <= _512;
        default:
            _2851 <= _512;
        endcase
    end
    assign _2849 = _562[49:34];
    assign _2852 = _2849 < _2851;
    assign _562 = _470[63:0];
    assign _2847 = _562[31:31];
    assign _2845 = ~ _1457;
    assign _2846 = f_in_eval & _2845;
    assign _2848 = _2846 & _2847;
    assign _2853 = _2848 & _2852;
    assign _2858 = _2853 & _2857;
    assign _2866 = _2858 | f_unexp_now;
    assign f_viol_now = _2866 | f_amb_now;
    assign _5999 = f_viol_now ? _5998 : f_beat;
    assign _6002 = _1457 ? _6001 : _5999;
    assign _5995 = _455 == _1482;
    assign _6003 = _5995 ? _6002 : f_beat;
    assign _5994 = _455 == _1481;
    assign _6006 = _5994 ? _6005 : _6003;
    assign _6008 = _2796 ? _1336 : _6006;
    assign _437 = _6008;
    always @(posedge _433) begin
        if (_431)
            f_beat <= _1336;
        else
            f_beat <= _437;
    end
    assign _6011 = f_beat == _2404;
    assign _6012 = _6011 ? _426 : _460;
    assign _6009 = _455 == _1481;
    assign _6013 = _6009 ? _6012 : _460;
    assign _438 = _6013;
    always @(posedge _433) begin
        if (_431)
            _460 <= _459;
        else
            _460 <= _438;
    end
    assign _470 = { _460,
                    _463,
                    _466,
                    _469 };
    assign _471 = _470[175:64];
    assign f_valid0 = _471[111:111];
    assign _485 = f_valid0 & _484;
    assign _502 = _485 & _501;
    assign _805 = _502 & _804;
    assign _889 = _805 & _888;
    assign _936 = _889 & _935;
    assign f_in_eval = _455 == _1482;
    assign _937 = f_in_eval & _936;
    assign _946 = _937 & _945;
    assign f_fire0 = _946 & _978;
    assign _1356 = f_fire0 | f_fire1;
    assign _1357 = _1356 | f_fire2;
    assign _1457 = _1357 | f_fire3;
    assign _6032 = _1457 ? _6031 : _6029;
    assign _6017 = _455 == _2870;
    assign _6019 = _6017 ? _3672 : _455;
    assign _6015 = _455 == _1482;
    assign _6033 = _6015 ? _6032 : _6019;
    assign _6014 = _455 == _1481;
    assign _6036 = _6014 ? _6035 : _6033;
    assign _440 = host_stop;
    assign _6038 = _440 ? _3672 : _6036;
    assign _6040 = _2796 ? _1481 : _6038;
    assign _441 = _6040;
    always @(posedge _433) begin
        if (_431)
            _455 <= _3672;
        else
            _455 <= _441;
    end
    assign _1515 = _455 == _3672;
    assign _443 = host_verify;
    assign _3835 = _443 & _1515;
    assign _3837 = _3835 & _3836;
    assign _6042 = _3837 ? _2718 : f_sweeping;
    assign _6052 = f_sweeping ? _6051 : _6042;
    assign _444 = _6052;
    always @(posedge _433) begin
        if (_431)
            f_sweeping <= _1328;
        else
            f_sweeping <= _444;
    end
    assign _6065 = f_sweeping ? _6064 : _6058;
    assign _445 = _6065;
    always @(posedge _433) begin
        if (_431)
            f_image_valid <= _1328;
        else
            f_image_valid <= _445;
    end
    assign _447 = host_start;
    assign _2795 = _447 & f_image_valid;
    assign _2796 = _2795 & _2746;
    assign _6098 = _2796 ? _1490 : _6096;
    assign _448 = _6098;
    always @(posedge _433) begin
        if (_431)
            f_pout <= _1490;
        else
            f_pout <= _448;
    end
    assign _3760 = f_pout[7:7];
    assign _450 = host_pin_src;
    assign _3756 = _450[23:21];
    always @* begin
        case (_3756)
        0:
            _3767 <= _3760;
        1:
            _3767 <= f_lane0_out;
        2:
            _3767 <= _3761;
        3:
            _3767 <= _3762;
        4:
            _3767 <= _3764;
        5:
            _3767 <= f_lane1_out;
        6:
            _3767 <= _3765;
        default:
            _3767 <= _3766;
        endcase
    end
    assign _3831 = { _3767,
                     _3776,
                     _3785,
                     _3794,
                     _3803,
                     _3812,
                     _3821,
                     _3830 };
    assign _6100 = _3831 & _6099;
    assign pins_out = _6100;
    assign pins_oe = _3834;
    assign st_running = _3685;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1465;
    assign st_accepting = _3684;
    assign st_taken = _3682;
    assign st_taken_edge = _3679;
    assign st_viol = _3676;
    assign st_viol_kind = _3673;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2509;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3668;
    assign st_rx_empty = _3454;
    assign st_vlog_data = _3452;
    assign st_vlog_empty = _2894;
    assign st_cov_rdata = _2902;
    assign st_irq = _2898;
    assign st_halted_viol = _2831;
    assign st_rx_overflow = _2824;
    assign st_vlog_overflow = _2806;
    assign st_cov_overrun = _2799;
    assign st_host_err = _2780;
    assign st_host_err_cause = _2785;
    assign st_lane_active = _2725;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2717;
    assign st_drops = _2667;
    assign st_lane_status = _2504;
    assign st_pkt_busy = _283;
    assign st_pkt_rdata = _2358;
    assign st_pkt_cnt = _2352;
    assign st_cnt = _818;
    assign st_crc = _2351;
    assign st_spec_locs = _1538;
    assign ram_rec_addr = _2348;
    assign ram_rec_re = _2331;
    assign ram_rec_we = _2265;
    assign ram_rec_wdata = _2264;
    assign ram_cov_addr = _1534;
    assign ram_cov_re = _1529;
    assign ram_cov_we = _1526;
    assign ram_cov_wdata = _1513;

endmodule
