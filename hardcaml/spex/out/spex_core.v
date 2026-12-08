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
    wire [7:0] _3907;
    wire [7:0] _3908;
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
    wire [7:0] _3825;
    wire [7:0] _3826;
    wire [7:0] _3828;
    wire [7:0] _3830;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3909;
    wire [7:0] _139;
    wire [7:0] _6659;
    wire _3904;
    wire _3903;
    wire _3901;
    wire _3902;
    wire _3900;
    wire _3899;
    wire _3898;
    wire [2:0] _3897;
    reg _3905;
    wire _3895;
    wire _3894;
    wire _3892;
    wire _3893;
    wire _3891;
    wire _3890;
    wire _3889;
    wire [2:0] _3888;
    reg _3896;
    wire _3886;
    wire _3885;
    wire _3883;
    wire _3884;
    wire _3882;
    wire _3881;
    wire _3880;
    wire [2:0] _3879;
    reg _3887;
    wire _3877;
    wire _3876;
    wire _3874;
    wire _3875;
    wire _3873;
    wire _3872;
    wire _3871;
    wire [2:0] _3870;
    reg _3878;
    wire _3868;
    wire _3867;
    wire _3865;
    wire _3866;
    wire _3864;
    wire _3863;
    wire _3862;
    wire [2:0] _3861;
    reg _3869;
    wire _3859;
    wire _3858;
    wire _3856;
    wire _3857;
    wire _3855;
    wire _3854;
    wire _3853;
    wire [2:0] _3852;
    reg _3860;
    wire _3850;
    wire _3849;
    wire _3847;
    wire _3848;
    wire _3846;
    wire _3845;
    wire _3844;
    wire [2:0] _3843;
    reg _3851;
    wire _3841;
    wire _3840;
    wire _3838;
    wire _3839;
    wire _3837;
    wire _3836;
    wire [3:0] _6649;
    wire [7:0] _6651;
    wire [5:0] _6645;
    wire [7:0] _6647;
    wire [6:0] _6641;
    wire [7:0] _6643;
    wire _6640;
    wire [7:0] _6644;
    wire _6639;
    wire [7:0] _6648;
    wire _6638;
    wire [7:0] _6652;
    wire [3:0] _6634;
    wire [7:0] _6636;
    wire [5:0] _6630;
    wire [7:0] _6632;
    wire [6:0] _6626;
    wire [7:0] _6628;
    wire _6625;
    wire [7:0] _6629;
    wire _6624;
    wire [7:0] _6633;
    wire _6623;
    wire [7:0] _6637;
    wire [3:0] _6619;
    wire [7:0] _6621;
    wire [5:0] _6615;
    wire [7:0] _6617;
    wire [6:0] _6611;
    wire [7:0] _6613;
    wire _6610;
    wire [7:0] _6614;
    wire _6609;
    wire [7:0] _6618;
    wire _6608;
    wire [7:0] _6622;
    wire [3:0] _6604;
    wire [7:0] _6606;
    wire [5:0] _6600;
    wire [7:0] _6602;
    wire [6:0] _6596;
    wire [7:0] _6598;
    wire _6595;
    wire [7:0] _6599;
    wire _6594;
    wire [7:0] _6603;
    wire _6593;
    wire [7:0] _6607;
    reg [7:0] _6653;
    wire [7:0] _6654;
    wire [3:0] _3819;
    wire [7:0] _3821;
    wire [5:0] _3815;
    wire [7:0] _3817;
    wire [6:0] _3811;
    wire [7:0] _3813;
    wire [7:0] _3808;
    wire [7:0] _3807;
    wire [1:0] _3804;
    wire _3802;
    wire [1:0] _3805;
    reg [7:0] _3810;
    wire _3800;
    wire [7:0] _3814;
    wire _3799;
    wire [7:0] _3818;
    wire _3798;
    wire [7:0] _3822;
    wire [3:0] _3793;
    wire [7:0] _3795;
    wire [5:0] _3789;
    wire [7:0] _3791;
    wire [6:0] _3785;
    wire [7:0] _3787;
    wire [1:0] _3778;
    wire _3776;
    wire [1:0] _3779;
    reg [7:0] _3784;
    wire _3774;
    wire [7:0] _3788;
    wire _3773;
    wire [7:0] _3792;
    wire _3772;
    wire [7:0] _3796;
    wire [3:0] _3767;
    wire [7:0] _3769;
    wire [5:0] _3763;
    wire [7:0] _3765;
    wire [6:0] _3759;
    wire [7:0] _3761;
    wire [1:0] _3752;
    wire _3750;
    wire [1:0] _3753;
    reg [7:0] _3758;
    wire _3748;
    wire [7:0] _3762;
    wire _3747;
    wire [7:0] _3766;
    wire _3746;
    wire [7:0] _3770;
    wire [3:0] _3741;
    wire [7:0] _3743;
    wire [5:0] _3737;
    wire [7:0] _3739;
    wire [6:0] _3733;
    wire [7:0] _3735;
    wire [1:0] _3726;
    wire _3724;
    wire [1:0] _3727;
    reg [7:0] _3732;
    wire _3722;
    wire [7:0] _3736;
    wire _3721;
    wire [7:0] _3740;
    wire _3720;
    wire [7:0] _3744;
    reg [7:0] _3823;
    wire _3711;
    wire f_a_tx_en;
    wire [7:0] _3824;
    wire [7:0] _6591;
    wire [7:0] _6587;
    wire [7:0] _6585;
    wire [7:0] _6584;
    wire [7:0] _6583;
    wire [7:0] _6582;
    reg [7:0] _6586;
    wire [7:0] _6588;
    wire [7:0] _6589;
    wire [7:0] _3698;
    wire [7:0] _3696;
    wire [7:0] _3695;
    wire [7:0] _3694;
    wire [7:0] _3693;
    reg [7:0] _3697;
    wire [7:0] f_a_mask;
    wire [7:0] _6580;
    wire [7:0] _6581;
    wire [7:0] _6590;
    wire [7:0] _6592;
    wire [7:0] _6655;
    wire _3687;
    wire f_drive;
    wire _3689;
    wire [7:0] _6656;
    wire [6:0] _2744;
    wire _2745;
    wire [6:0] _2742;
    wire _2743;
    wire _2746;
    wire [31:0] _141;
    wire [31:0] _6573;
    wire [31:0] _4021;
    wire [30:0] _4019;
    wire [31:0] _4020;
    wire [31:0] _4022;
    wire [30:0] _4016;
    wire [31:0] _4017;
    wire [30:0] _4009;
    wire [31:0] _4010;
    wire [31:0] _4012;
    wire [30:0] _4006;
    wire [31:0] _4007;
    wire [30:0] _3999;
    wire [31:0] _4000;
    wire [31:0] _4002;
    wire [30:0] _3996;
    wire [31:0] _3997;
    wire [30:0] _3989;
    wire [31:0] _3990;
    wire [31:0] _3992;
    wire [30:0] _3986;
    wire [31:0] _3987;
    wire [30:0] _3979;
    wire [31:0] _3980;
    wire [31:0] _3982;
    wire [30:0] _3976;
    wire [31:0] _3977;
    wire [30:0] _3969;
    wire [31:0] _3970;
    wire [31:0] _3972;
    wire [30:0] _3966;
    wire [31:0] _3967;
    wire [30:0] _3959;
    wire [31:0] _3960;
    wire [31:0] _3962;
    wire [30:0] _3956;
    wire [31:0] _3957;
    wire [30:0] _3949;
    wire [31:0] _3950;
    wire [31:0] _3952;
    wire [30:0] _3946;
    wire [31:0] _3947;
    wire [7:0] _3940;
    wire [7:0] _3939;
    wire [7:0] _3938;
    wire [7:0] _3937;
    wire [7:0] _3936;
    wire [7:0] _3935;
    wire [7:0] _3934;
    wire [7:0] _3933;
    wire [7:0] _3932;
    wire [7:0] _3931;
    wire [7:0] _3930;
    wire [7:0] _3929;
    wire [7:0] _3928;
    wire [7:0] _3927;
    wire [7:0] _3926;
    wire [7:0] _3925;
    wire [12:0] _3922;
    wire [12:0] _3923;
    wire [3:0] _3924;
    reg [7:0] _3941;
    wire [23:0] _3921;
    wire [31:0] _3942;
    wire _3919;
    wire _3920;
    wire [31:0] _4024;
    wire [31:0] _3917;
    wire [31:0] _4025;
    wire [31:0] _142;
    reg [31:0] _3915;
    wire [31:0] _3943;
    wire _3944;
    wire [31:0] _3953;
    wire _3954;
    wire [31:0] _3963;
    wire _3964;
    wire [31:0] _3973;
    wire _3974;
    wire [31:0] _3983;
    wire _3984;
    wire [31:0] _3993;
    wire _3994;
    wire [31:0] _4003;
    wire _4004;
    wire [31:0] _4013;
    wire _4014;
    wire [31:0] _4023;
    wire [31:0] _6574;
    wire f_sw_match;
    wire _6576;
    wire _6578;
    wire _6567;
    wire _6568;
    wire _6570;
    wire _6572;
    wire [12:0] _4029;
    wire [12:0] _4027;
    wire [12:0] _4030;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6563;
    wire _145;
    wire _6557;
    wire _6558;
    wire _6559;
    wire _6560;
    wire _6565;
    wire _3911;
    wire [1:0] _6549;
    wire [1:0] _6545;
    wire [1:0] _2870;
    wire _6536;
    wire [1:0] _6538;
    wire _6535;
    wire [1:0] _6540;
    wire _6534;
    wire [1:0] _6542;
    wire [1:0] _6543;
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
    wire [2:0] _6519;
    wire [5:0] _1464;
    wire [5:0] _147;
    wire [5:0] _4047;
    wire [5:0] _149;
    wire [5:0] _4034;
    wire [5:0] _150;
    reg [5:0] _4033;
    wire _4037;
    wire [5:0] _4038;
    wire [5:0] _4039;
    wire [5:0] _4048;
    wire _4035;
    wire [5:0] _4049;
    wire [5:0] _4050;
    wire [5:0] _151;
    reg [5:0] _1465;
    wire [5:0] _4043;
    wire [5:0] _4042;
    wire [5:0] _4041;
    wire [5:0] _4040;
    reg [5:0] _4044;
    wire _4045;
    wire _4046;
    wire [2:0] _6515;
    wire _6510;
    wire [2:0] _6512;
    wire [7:0] _2861;
    wire _2863;
    wire _2864;
    wire _2859;
    wire _2860;
    wire f_unexp_now;
    wire _4054;
    wire _4055;
    wire _4057;
    wire _4058;
    wire _4053;
    wire _4051;
    wire _4059;
    wire _152;
    reg _2856;
    wire _2857;
    wire [15:0] _6504;
    wire [15:0] _6500;
    wire [15:0] _6501;
    wire _6497;
    wire _6498;
    wire _6499;
    wire [15:0] _6502;
    wire [2:0] _6395;
    wire [2:0] _6393;
    wire [2:0] _6392;
    wire [2:0] _6391;
    wire [2:0] _6390;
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
    wire [7:0] _4064;
    wire [7:0] _4065;
    wire _4061;
    wire [7:0] _4063;
    wire _4060;
    wire [7:0] _4066;
    wire [7:0] _4068;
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
    wire _4073;
    wire _4072;
    wire _4074;
    wire _4071;
    wire _4075;
    wire _4070;
    wire _4076;
    wire [14:0] _4069;
    wire [15:0] _4077;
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
    wire [1:0] _4078;
    wire [1:0] _157;
    reg [1:0] _892;
    wire _894;
    wire _1078;
    wire _1115;
    wire _4082;
    wire _4080;
    wire _4083;
    wire _4085;
    wire _4087;
    wire _158;
    reg _886;
    wire [7:0] _4585;
    wire _4586;
    wire [7:0] _4551;
    wire [7:0] _4552;
    wire [15:0] _4553;
    wire [15:0] _4547;
    wire [14:0] _4545;
    wire [15:0] _4546;
    wire [15:0] _4548;
    wire [14:0] _4542;
    wire [15:0] _4543;
    wire [14:0] _4535;
    wire [15:0] _4536;
    wire [15:0] _4538;
    wire [14:0] _4532;
    wire [15:0] _4533;
    wire [14:0] _4525;
    wire [15:0] _4526;
    wire [15:0] _4528;
    wire [14:0] _4522;
    wire [15:0] _4523;
    wire [14:0] _4515;
    wire [15:0] _4516;
    wire [15:0] _4518;
    wire [14:0] _4512;
    wire [15:0] _4513;
    wire [14:0] _4505;
    wire [15:0] _4506;
    wire [15:0] _4508;
    wire [14:0] _4502;
    wire [15:0] _4503;
    wire [14:0] _4495;
    wire [15:0] _4496;
    wire [15:0] _4498;
    wire [14:0] _4492;
    wire [15:0] _4493;
    wire [14:0] _4485;
    wire [15:0] _4486;
    wire [15:0] _4488;
    wire [14:0] _4482;
    wire [15:0] _4483;
    wire [14:0] _4475;
    wire [15:0] _4476;
    wire [15:0] _4478;
    wire [14:0] _4472;
    wire [15:0] _4473;
    wire [15:0] _4468;
    wire [15:0] _4469;
    wire _4470;
    wire [15:0] _4479;
    wire _4480;
    wire [15:0] _4489;
    wire _4490;
    wire [15:0] _4499;
    wire _4500;
    wire [15:0] _4509;
    wire _4510;
    wire [15:0] _4519;
    wire _4520;
    wire [15:0] _4529;
    wire _4530;
    wire [15:0] _4539;
    wire _4540;
    wire [15:0] _4549;
    wire [7:0] _4463;
    wire [6:0] _4460;
    wire [7:0] _4462;
    wire [7:0] _4464;
    wire [6:0] _4457;
    wire [7:0] _4459;
    wire [6:0] _4450;
    wire [7:0] _4452;
    wire [7:0] _4454;
    wire [6:0] _4447;
    wire [7:0] _4449;
    wire [6:0] _4440;
    wire [7:0] _4442;
    wire [7:0] _4444;
    wire [6:0] _4437;
    wire [7:0] _4439;
    wire [6:0] _4430;
    wire [7:0] _4432;
    wire [7:0] _4434;
    wire [6:0] _4427;
    wire [7:0] _4429;
    wire [6:0] _4420;
    wire [7:0] _4422;
    wire [7:0] _4424;
    wire [6:0] _4417;
    wire [7:0] _4419;
    wire [6:0] _4410;
    wire [7:0] _4412;
    wire [7:0] _4414;
    wire [6:0] _4407;
    wire [7:0] _4409;
    wire [6:0] _4400;
    wire [7:0] _4402;
    wire [7:0] _4404;
    wire [6:0] _4397;
    wire [7:0] _4399;
    wire [6:0] _4390;
    wire [7:0] _4392;
    wire [7:0] _4394;
    wire [6:0] _4387;
    wire [7:0] _4389;
    reg [7:0] _4383;
    wire _4109;
    wire [7:0] _4384;
    wire [7:0] _4108;
    wire [7:0] _4385;
    wire _4386;
    wire [7:0] _4395;
    wire _4396;
    wire [7:0] _4405;
    wire _4406;
    wire [7:0] _4415;
    wire _4416;
    wire [7:0] _4425;
    wire _4426;
    wire [7:0] _4435;
    wire _4436;
    wire [7:0] _4445;
    wire _4446;
    wire [7:0] _4455;
    wire _4456;
    wire [7:0] _4465;
    wire [15:0] _4466;
    wire _4102;
    wire [15:0] _4105;
    wire _4557;
    wire [15:0] _4559;
    wire [15:0] _4555;
    wire [15:0] _4560;
    wire [15:0] _159;
    reg [15:0] _2351;
    wire _4576;
    wire _4572;
    wire _4570;
    wire _4571;
    wire _4573;
    wire _4568;
    wire _4574;
    wire _4578;
    wire _4580;
    wire _160;
    reg _4100;
    wire [15:0] _4106;
    reg [15:0] _4554;
    wire _4584;
    wire _4582;
    wire _4587;
    wire _4093;
    reg _4096;
    wire _4092;
    wire _4097;
    wire _4588;
    wire [1:0] _4088;
    wire _4090;
    wire _4091;
    wire _4590;
    wire _161;
    reg _882;
    wire [15:0] _4597;
    wire [15:0] _4598;
    wire _4600;
    wire _4591;
    wire _4601;
    wire _4603;
    wire _4604;
    wire _4605;
    wire _4606;
    wire _4608;
    wire _4610;
    wire _162;
    reg _879;
    wire [2:0] _164;
    wire [1:0] _873;
    wire _875;
    wire _876;
    wire _883;
    wire [15:0] _166;
    wire [15:0] _168;
    wire [15:0] _4648;
    wire [15:0] _4649;
    wire [15:0] _4650;
    wire _4652;
    wire _4623;
    wire _4624;
    wire _4626;
    wire _4627;
    wire _4628;
    wire _4629;
    wire _4631;
    wire _169;
    reg g_crc_bad;
    wire _4625;
    wire _4642;
    wire [5:0] _4640;
    wire _4641;
    wire _4643;
    wire _4644;
    wire _4645;
    wire _4646;
    wire _4647;
    wire _4635;
    wire _4633;
    wire _4632;
    wire _4634;
    wire _4636;
    wire _170;
    reg g_resid_chk;
    wire _4653;
    wire _4655;
    wire _4657;
    wire _171;
    reg _872;
    wire _4661;
    wire _4659;
    wire _4662;
    wire _4664;
    wire _4666;
    wire _172;
    reg _864;
    wire [15:0] _4673;
    wire [15:0] _4674;
    wire _4676;
    wire _4667;
    wire _4677;
    wire _4679;
    wire _4680;
    wire _4681;
    wire _4682;
    wire _4684;
    wire _4686;
    wire _173;
    reg _861;
    wire [15:0] _175;
    wire [15:0] _177;
    wire [15:0] _4724;
    wire [15:0] _4725;
    wire [15:0] _4726;
    wire _4728;
    wire _4699;
    wire _4700;
    wire _4702;
    wire _4703;
    wire _4704;
    wire _4705;
    wire _4707;
    wire _178;
    reg g_crc_bad_0;
    wire _4701;
    wire _4718;
    wire _4717;
    wire _4719;
    wire _4720;
    wire _4721;
    wire _4722;
    wire _4723;
    wire _4711;
    wire _4709;
    wire _4708;
    wire _4710;
    wire _4712;
    wire _179;
    reg g_resid_chk_0;
    wire _4729;
    wire _4731;
    wire _4733;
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
    wire [5:0] _4771;
    wire [5:0] _4769;
    wire [5:0] _4772;
    wire [5:0] _4765;
    wire [5:0] _4766;
    wire _4761;
    wire _4755;
    wire _4756;
    wire _4744;
    wire _4743;
    wire _4745;
    wire _4738;
    wire _4739;
    wire _4746;
    wire _4735;
    wire _4734;
    wire _4736;
    wire _4737;
    wire _4748;
    wire _183;
    reg _4742;
    wire _4757;
    wire _4754;
    wire _4758;
    wire _4751;
    wire _4752;
    wire _4563;
    wire _4561;
    wire _4562;
    wire _4564;
    reg _4567;
    wire _4749;
    wire _4750;
    wire _4753;
    wire _4759;
    wire _184;
    wire _4762;
    wire _4760;
    wire _4763;
    wire [5:0] _4774;
    reg [5:0] _4777;
    wire [5:0] f_rx_rc;
    wire _3454;
    wire _3471;
    wire _187;
    wire _3472;
    wire _3457;
    wire _3455;
    wire _4784;
    wire _4780;
    wire _4778;
    wire _4779;
    wire _4781;
    wire _4785;
    wire f_rx_push;
    wire _3456;
    wire _3458;
    wire _4767;
    wire [5:0] _4773;
    wire [5:0] _4786;
    reg [5:0] _4789;
    wire [5:0] f_rx_used;
    wire _832;
    wire _828;
    wire [6:0] _4860;
    wire [7:0] _4861;
    wire [3:0] _4855;
    wire [7:0] _4856;
    wire [5:0] _4852;
    wire [7:0] _4853;
    wire [6:0] _4849;
    wire [7:0] _4850;
    wire [1:0] _4847;
    wire _4845;
    wire [1:0] _4848;
    reg [7:0] _4858;
    wire [3:0] _4840;
    wire [7:0] _4841;
    wire [5:0] _4837;
    wire [7:0] _4838;
    wire [6:0] _4834;
    wire [7:0] _4835;
    wire [1:0] _4832;
    wire _4830;
    wire [1:0] _4833;
    reg [7:0] _4843;
    wire [3:0] _4825;
    wire [7:0] _4826;
    wire [5:0] _4822;
    wire [7:0] _4823;
    wire [6:0] _4819;
    wire [7:0] _4820;
    wire [1:0] _4817;
    wire _4815;
    wire [1:0] _4818;
    reg [7:0] _4828;
    wire [3:0] _4810;
    wire [7:0] _4811;
    wire [5:0] _4807;
    wire [7:0] _4808;
    wire [6:0] _4804;
    wire [7:0] _4805;
    wire [1:0] _4802;
    wire _4800;
    wire [1:0] _4803;
    reg [7:0] _4813;
    reg [7:0] _4859;
    wire [7:0] _4862;
    wire _4797;
    wire _4796;
    wire _4795;
    wire _4794;
    wire _4793;
    wire _4792;
    wire _4791;
    wire _4790;
    wire [7:0] _4798;
    wire [7:0] _4380;
    reg [7:0] _4863;
    wire [7:0] _4864;
    wire [7:0] _190;
    reg [7:0] f_tx_sr;
    wire _824;
    wire [7:0] _192;
    wire [7:0] _4875;
    wire [7:0] _194;
    wire _196;
    wire [7:0] _4876;
    wire [7:0] _4873;
    wire [1:0] _4870;
    wire [1:0] _4868;
    wire [1:0] _4867;
    wire [1:0] _4866;
    wire [1:0] _4865;
    reg [1:0] _4869;
    wire [1:0] _4871;
    reg [7:0] _4877;
    wire [7:0] _4878;
    wire [7:0] _197;
    reg [7:0] _818;
    wire _820;
    wire f_tx_head_mark;
    wire [5:0] _6374;
    wire [5:0] _6372;
    wire [5:0] _6375;
    wire _2509;
    wire _4182;
    wire _4179;
    wire _199;
    wire _4180;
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
    wire _6361;
    wire _6362;
    wire _6363;
    wire [1:0] _6366;
    wire _6354;
    wire _6355;
    wire _6356;
    wire _6357;
    wire [1:0] _6359;
    wire [2:0] _6340;
    wire [2:0] _6337;
    wire _6333;
    wire _6331;
    wire _6332;
    wire _6334;
    wire [2:0] _6338;
    wire _6329;
    wire [2:0] _6341;
    wire _6342;
    wire [2:0] _6323;
    wire _6319;
    wire _6317;
    wire _6318;
    wire _6320;
    wire [2:0] _6324;
    wire _6315;
    wire [2:0] _6326;
    wire _6327;
    wire _6343;
    wire _6344;
    wire _6345;
    wire _6311;
    wire _6309;
    wire _6312;
    wire [15:0] _6304;
    wire _6305;
    wire _6302;
    wire _6306;
    wire _6300;
    wire _6301;
    wire _6307;
    wire _6313;
    wire _6346;
    wire [1:0] _6348;
    wire [1:0] _6350;
    wire [1:0] _6296;
    wire _6290;
    wire [1:0] _6292;
    wire [1:0] _6294;
    wire [1:0] _6297;
    wire _4909;
    wire _4910;
    wire _200;
    reg _4881;
    wire _4922;
    wire _4920;
    wire _4921;
    reg _4923;
    wire _4924;
    wire _4925;
    wire _4917;
    wire _4914;
    wire _4911;
    wire _4912;
    wire _4915;
    wire _4916;
    wire _4918;
    wire _4926;
    wire _4928;
    wire _4930;
    wire _4932;
    wire _4934;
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
    wire _6281;
    wire _6278;
    wire _6279;
    wire _6280;
    wire _2006;
    wire _2007;
    wire [15:0] _1947;
    wire [15:0] _6264;
    wire [15:0] _6265;
    wire [15:0] _6266;
    wire [15:0] _6268;
    wire [15:0] _6270;
    wire _4966;
    wire [16:0] _4958;
    reg [16:0] _4961;
    wire [16:0] _4953;
    wire [16:0] _4952;
    wire [16:0] _4954;
    reg [16:0] _4957;
    wire [7:0] _203;
    wire [8:0] _4970;
    wire [7:0] _4972;
    wire [7:0] _4973;
    wire [7:0] _4974;
    wire [7:0] _4976;
    wire [7:0] _204;
    reg [7:0] _4943;
    wire [8:0] _4969;
    wire [8:0] _4971;
    wire _4977;
    wire _4978;
    wire _4979;
    wire _4981;
    wire _205;
    reg g_extra;
    wire [16:0] _4962;
    wire [16:0] _4948;
    wire _4963;
    wire _4946;
    wire _4945;
    wire _4947;
    wire _4964;
    wire _4967;
    wire _4944;
    wire _4968;
    wire [15:0] _6272;
    wire _4939;
    wire _6261;
    wire _6254;
    wire _2691;
    wire _2684;
    wire [2:0] _207;
    wire [2:0] _6243;
    wire [2:0] _6244;
    wire [2:0] _6239;
    wire _6235;
    wire _6233;
    wire _6234;
    wire _6236;
    wire [2:0] _6240;
    wire _6231;
    wire [2:0] _6245;
    wire [2:0] _6246;
    wire [2:0] _6225;
    wire [2:0] _6226;
    wire [2:0] _6221;
    wire _6217;
    wire _6215;
    wire _6216;
    wire _6218;
    wire [2:0] _6222;
    wire _6213;
    wire [2:0] _6227;
    wire [7:0] _4997;
    wire [7:0] _4998;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2076;
    wire [15:0] _210;
    wire [14:0] _4671;
    wire [15:0] _4672;
    wire [15:0] _4999;
    wire [15:0] _5000;
    wire [15:0] _5001;
    wire [15:0] _5003;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4989;
    wire [3:0] _213;
    wire _4990;
    wire [3:0] _4991;
    wire [7:0] _4993;
    wire [5:0] _215;
    wire [7:0] _4987;
    wire [7:0] _4994;
    wire [15:0] _4995;
    wire _4996;
    wire _5024;
    wire [5:0] _5010;
    wire _5011;
    wire [9:0] _5006;
    wire _5008;
    wire _5004;
    wire _217;
    wire _5005;
    wire _5009;
    wire _5012;
    wire _5014;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5018;
    wire _5020;
    wire _5022;
    wire _218;
    reg g_len_cap;
    wire _5025;
    wire _5027;
    wire _219;
    reg g_len_known;
    wire [15:0] _2077;
    wire [15:0] _6205;
    wire [15:0] _6206;
    wire [15:0] _6207;
    wire _6180;
    wire _4905;
    wire _4904;
    wire _4903;
    wire _4902;
    wire _4901;
    wire _4900;
    wire _4899;
    wire _4895;
    wire _4894;
    wire _4893;
    wire _4892;
    wire _4891;
    wire _4890;
    wire _4889;
    wire [7:0] _5031;
    wire [7:0] _220;
    reg [7:0] _5030;
    wire [7:0] _221;
    wire _4374;
    wire _4375;
    wire [8:0] _4372;
    reg [8:0] _4376;
    wire _4368;
    wire _4369;
    reg [8:0] _4370;
    wire _4362;
    wire _4363;
    reg [8:0] _4364;
    wire _4356;
    wire _4357;
    reg [8:0] _4358;
    wire _4350;
    wire _4351;
    reg [8:0] _4352;
    wire _4344;
    wire _4345;
    reg [8:0] _4346;
    wire _4338;
    wire _4339;
    reg [8:0] _4340;
    wire _4332;
    wire _4333;
    reg [8:0] _4334;
    wire _4326;
    wire _4327;
    reg [8:0] _4328;
    wire _4320;
    wire _4321;
    reg [8:0] _4322;
    wire _4314;
    wire _4315;
    reg [8:0] _4316;
    wire _4308;
    wire _4309;
    reg [8:0] _4310;
    wire _4302;
    wire _4303;
    reg [8:0] _4304;
    wire _4296;
    wire _4297;
    reg [8:0] _4298;
    wire _4290;
    wire _4291;
    reg [8:0] _4292;
    wire _4284;
    wire _4285;
    reg [8:0] _4286;
    wire _4278;
    wire _4279;
    reg [8:0] _4280;
    wire _4272;
    wire _4273;
    reg [8:0] _4274;
    wire _4266;
    wire _4267;
    reg [8:0] _4268;
    wire _4260;
    wire _4261;
    reg [8:0] _4262;
    wire _4254;
    wire _4255;
    reg [8:0] _4256;
    wire _4248;
    wire _4249;
    reg [8:0] _4250;
    wire _4242;
    wire _4243;
    reg [8:0] _4244;
    wire _4236;
    wire _4237;
    reg [8:0] _4238;
    wire _4230;
    wire _4231;
    reg [8:0] _4232;
    wire _4224;
    wire _4225;
    reg [8:0] _4226;
    wire _4218;
    wire _4219;
    reg [8:0] _4220;
    wire _4212;
    wire _4213;
    reg [8:0] _4214;
    wire _4206;
    wire _4207;
    reg [8:0] _4208;
    wire _4200;
    wire _4201;
    reg [8:0] _4202;
    wire _4194;
    wire _4195;
    reg [8:0] _4196;
    wire [4:0] _5033;
    wire [4:0] _5034;
    wire [4:0] _222;
    reg [4:0] _4186;
    wire _4188;
    wire _4189;
    wire [7:0] _5042;
    wire [7:0] _5040;
    wire [7:0] _5043;
    wire [7:0] _223;
    reg [7:0] _5039;
    wire [7:0] _5536;
    wire [7:0] _5051;
    wire [7:0] _5049;
    wire [7:0] _5052;
    wire [7:0] _5053;
    wire [7:0] _224;
    reg [7:0] _5048;
    wire _4162;
    wire [7:0] _4164;
    wire _4160;
    wire [7:0] _4161;
    wire [7:0] _4165;
    wire [1:0] _4155;
    wire [7:0] _4157;
    wire [1:0] _4153;
    wire [7:0] _4154;
    wire [7:0] _4158;
    wire [2:0] _4148;
    wire [7:0] _4150;
    wire [2:0] _4146;
    wire [7:0] _4147;
    wire [7:0] _4151;
    wire [3:0] _4141;
    wire [7:0] _4143;
    wire [3:0] _4139;
    wire [7:0] _4140;
    wire [7:0] _4144;
    wire [4:0] _4134;
    wire [7:0] _4136;
    wire [4:0] _4132;
    wire [7:0] _4133;
    wire [7:0] _4137;
    wire [5:0] _4127;
    wire [7:0] _4129;
    wire [5:0] _4125;
    wire [7:0] _4126;
    wire [7:0] _4130;
    wire [6:0] _4120;
    wire [7:0] _4122;
    wire [6:0] _4118;
    wire [7:0] _4119;
    wire [7:0] _4123;
    wire _5057;
    wire _5059;
    wire _5055;
    wire _5061;
    wire _5062;
    wire _225;
    reg f_rx_msb;
    wire [7:0] _4116;
    wire [3:0] _4111;
    wire [2:0] _4112;
    reg [7:0] _4166;
    wire [3:0] _5374;
    wire [3:0] _5373;
    wire [7:0] _5375;
    wire [1:0] _5371;
    wire [5:0] _5370;
    wire [7:0] _5372;
    wire [1:0] _5360;
    wire _5358;
    wire [1:0] _5361;
    reg [7:0] _5366;
    wire [3:0] _5355;
    wire [7:0] _5356;
    wire [5:0] _5351;
    wire [7:0] _5352;
    wire [6:0] _5347;
    wire [7:0] _5348;
    wire _5345;
    wire [7:0] _5349;
    wire _5344;
    wire [7:0] _5353;
    wire _5343;
    wire [7:0] _5357;
    wire [7:0] _5367;
    wire _5368;
    wire [6:0] _5342;
    wire [7:0] _5369;
    wire [1:0] _5340;
    wire _5338;
    wire [1:0] _5341;
    reg [7:0] _5376;
    wire [3:0] _5335;
    wire [3:0] _5334;
    wire [7:0] _5336;
    wire [1:0] _5332;
    wire [5:0] _5331;
    wire [7:0] _5333;
    wire [1:0] _5321;
    wire _5319;
    wire [1:0] _5322;
    reg [7:0] _5327;
    wire [3:0] _5316;
    wire [7:0] _5317;
    wire [5:0] _5312;
    wire [7:0] _5313;
    wire [6:0] _5308;
    wire [7:0] _5309;
    wire _5306;
    wire [7:0] _5310;
    wire _5305;
    wire [7:0] _5314;
    wire _5304;
    wire [7:0] _5318;
    wire [7:0] _5328;
    wire _5329;
    wire [6:0] _5303;
    wire [7:0] _5330;
    wire [1:0] _5301;
    wire _5299;
    wire [1:0] _5302;
    reg [7:0] _5337;
    wire [3:0] _5296;
    wire [3:0] _5295;
    wire [7:0] _5297;
    wire [1:0] _5293;
    wire [5:0] _5292;
    wire [7:0] _5294;
    wire [1:0] _5282;
    wire _5280;
    wire [1:0] _5283;
    reg [7:0] _5288;
    wire [3:0] _5277;
    wire [7:0] _5278;
    wire [5:0] _5273;
    wire [7:0] _5274;
    wire [6:0] _5269;
    wire [7:0] _5270;
    wire _5267;
    wire [7:0] _5271;
    wire _5266;
    wire [7:0] _5275;
    wire _5265;
    wire [7:0] _5279;
    wire [7:0] _5289;
    wire _5290;
    wire [6:0] _5264;
    wire [7:0] _5291;
    wire [1:0] _5262;
    wire _5260;
    wire [1:0] _5263;
    reg [7:0] _5298;
    wire [3:0] _5257;
    wire [3:0] _5256;
    wire [7:0] _5258;
    wire [1:0] _5254;
    wire [5:0] _5253;
    wire [7:0] _5255;
    wire [1:0] _5243;
    wire _5241;
    wire [1:0] _5244;
    reg [7:0] _5249;
    wire [3:0] _5238;
    wire [7:0] _5239;
    wire [5:0] _5234;
    wire [7:0] _5235;
    wire [6:0] _5230;
    wire [7:0] _5231;
    wire _5228;
    wire [7:0] _5232;
    wire _5227;
    wire [7:0] _5236;
    wire _5226;
    wire [7:0] _5240;
    wire [7:0] _5250;
    wire _5251;
    wire [6:0] _5225;
    wire [7:0] _5252;
    wire [1:0] _5223;
    wire _5221;
    wire [1:0] _5224;
    reg [7:0] _5259;
    reg [7:0] _5377;
    wire [3:0] _5217;
    wire [3:0] _5216;
    wire [7:0] _5218;
    wire [5:0] _5214;
    wire [1:0] _5213;
    wire [7:0] _5215;
    wire [6:0] _5211;
    wire [1:0] _5202;
    wire _5200;
    wire [1:0] _5203;
    reg [7:0] _5208;
    wire [3:0] _5197;
    wire [7:0] _5198;
    wire [5:0] _5193;
    wire [7:0] _5194;
    wire [6:0] _5189;
    wire [7:0] _5190;
    wire _5187;
    wire [7:0] _5191;
    wire _5186;
    wire [7:0] _5195;
    wire _5185;
    wire [7:0] _5199;
    wire [7:0] _5209;
    wire _5210;
    wire [7:0] _5212;
    wire [1:0] _5183;
    wire _5181;
    wire [1:0] _5184;
    reg [7:0] _5219;
    wire [3:0] _5178;
    wire [3:0] _5177;
    wire [7:0] _5179;
    wire [5:0] _5175;
    wire [1:0] _5174;
    wire [7:0] _5176;
    wire [6:0] _5172;
    wire [1:0] _5163;
    wire _5161;
    wire [1:0] _5164;
    reg [7:0] _5169;
    wire [3:0] _5158;
    wire [7:0] _5159;
    wire [5:0] _5154;
    wire [7:0] _5155;
    wire [6:0] _5150;
    wire [7:0] _5151;
    wire _5148;
    wire [7:0] _5152;
    wire _5147;
    wire [7:0] _5156;
    wire _5146;
    wire [7:0] _5160;
    wire [7:0] _5170;
    wire _5171;
    wire [7:0] _5173;
    wire [1:0] _5144;
    wire _5142;
    wire [1:0] _5145;
    reg [7:0] _5180;
    wire [3:0] _5139;
    wire [3:0] _5138;
    wire [7:0] _5140;
    wire [5:0] _5136;
    wire [1:0] _5135;
    wire [7:0] _5137;
    wire [6:0] _5133;
    wire [1:0] _5124;
    wire _5122;
    wire [1:0] _5125;
    reg [7:0] _5130;
    wire [3:0] _5119;
    wire [7:0] _5120;
    wire [5:0] _5115;
    wire [7:0] _5116;
    wire [6:0] _5111;
    wire [7:0] _5112;
    wire _5109;
    wire [7:0] _5113;
    wire _5108;
    wire [7:0] _5117;
    wire _5107;
    wire [7:0] _5121;
    wire [7:0] _5131;
    wire _5132;
    wire [7:0] _5134;
    wire [1:0] _5105;
    wire _5103;
    wire [1:0] _5106;
    reg [7:0] _5141;
    wire [3:0] _5100;
    wire [3:0] _5099;
    wire [7:0] _5101;
    wire [5:0] _5097;
    wire [1:0] _5096;
    wire [7:0] _5098;
    wire [6:0] _5094;
    wire [1:0] _5085;
    wire _5083;
    wire [1:0] _5086;
    reg [7:0] _5091;
    wire [3:0] _5080;
    wire [7:0] _5081;
    wire [5:0] _5076;
    wire [7:0] _5077;
    wire [6:0] _5072;
    wire [7:0] _5073;
    wire _5070;
    wire [7:0] _5074;
    wire _5069;
    wire [7:0] _5078;
    wire _5068;
    wire [7:0] _5082;
    wire [7:0] _5092;
    wire _5093;
    wire [7:0] _5095;
    wire [1:0] _5066;
    wire _5064;
    wire [1:0] _5067;
    reg [7:0] _5102;
    reg [7:0] _5220;
    reg [7:0] _5378;
    wire [7:0] _5379;
    wire [7:0] _226;
    reg [7:0] f_rx_sr;
    wire [7:0] _4167;
    reg [7:0] f_eng_d;
    wire _5050;
    wire _5526;
    wire _5044;
    wire _5045;
    wire _5524;
    wire [3:0] _5513;
    wire [1:0] _5504;
    wire _5502;
    wire [1:0] _5505;
    reg [4:0] _5510;
    wire [4:0] _5501;
    wire [4:0] _5511;
    wire _5512;
    wire [3:0] _5515;
    wire [3:0] _5497;
    wire [1:0] _5488;
    wire _5486;
    wire [1:0] _5489;
    reg [4:0] _5494;
    wire [4:0] _5485;
    wire [4:0] _5495;
    wire _5496;
    wire [3:0] _5499;
    wire [3:0] _5481;
    wire [1:0] _5472;
    wire _5470;
    wire [1:0] _5473;
    reg [4:0] _5478;
    wire [4:0] _5469;
    wire [4:0] _5479;
    wire _5480;
    wire [3:0] _5483;
    wire [3:0] _5465;
    wire [1:0] _5456;
    wire _5454;
    wire [1:0] _5457;
    reg [4:0] _5462;
    wire [4:0] _5453;
    wire [4:0] _5463;
    wire _5464;
    wire [3:0] _5467;
    reg [3:0] _5516;
    wire [3:0] _5447;
    wire [1:0] _5438;
    wire _5436;
    wire [1:0] _5439;
    reg [4:0] _5444;
    wire [4:0] _5435;
    wire [4:0] _5445;
    wire _5446;
    wire [3:0] _5449;
    wire [3:0] _5431;
    wire [1:0] _5422;
    wire _5420;
    wire [1:0] _5423;
    reg [4:0] _5428;
    wire [4:0] _5419;
    wire [4:0] _5429;
    wire _5430;
    wire [3:0] _5433;
    wire [3:0] _5415;
    wire [1:0] _5406;
    wire _5404;
    wire [1:0] _5407;
    reg [4:0] _5412;
    wire [4:0] _5403;
    wire [4:0] _5413;
    wire _5414;
    wire [3:0] _5417;
    wire [3:0] _5399;
    wire [1:0] _5390;
    wire [4:0] _228;
    wire [2:0] _5063;
    wire _5388;
    wire [1:0] _5391;
    reg [4:0] _5396;
    wire [4:0] _5387;
    wire [4:0] _5397;
    wire _5398;
    wire [3:0] _5401;
    reg [3:0] _5450;
    wire _5383;
    wire [3:0] _5385;
    wire _5381;
    wire [3:0] _5451;
    wire _5380;
    wire [3:0] _5517;
    wire [3:0] _5518;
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
    wire _5527;
    wire _231;
    reg _5521;
    wire _232;
    wire _5522;
    wire _233;
    wire _5529;
    wire _234;
    reg f_eng_wait;
    wire [7:0] _5535;
    wire _5041;
    wire _5533;
    wire _2540;
    wire _2541;
    wire _2542;
    wire _5035;
    wire _5036;
    wire _5531;
    wire _5534;
    wire _235;
    reg _2539;
    wire _2545;
    wire _2544;
    wire _2546;
    wire [7:0] _5537;
    wire [7:0] _5538;
    wire [7:0] _236;
    wire [7:0] _237;
    wire [8:0] _4175;
    wire [7:0] _239;
    wire _241;
    wire [8:0] _4174;
    wire [8:0] _4176;
    reg [8:0] _4190;
    wire [4:0] _6085;
    wire _6082;
    wire _2709;
    wire _2710;
    wire _2711;
    wire _2707;
    wire _1790;
    wire _6071;
    wire _6072;
    wire _6073;
    wire [1:0] _6076;
    wire _6064;
    wire _6065;
    wire _6066;
    wire _6067;
    wire [1:0] _6069;
    wire [2:0] _6050;
    wire [2:0] _6047;
    wire _6043;
    wire _6041;
    wire _6042;
    wire _6044;
    wire [2:0] _6048;
    wire _6039;
    wire [2:0] _6051;
    wire _6052;
    wire [2:0] _6033;
    wire _6029;
    wire _6027;
    wire _6028;
    wire _6030;
    wire [2:0] _6034;
    wire _6025;
    wire [2:0] _6036;
    wire _6037;
    wire _6053;
    wire _6054;
    wire _6055;
    wire _6021;
    wire _6019;
    wire _6022;
    wire [15:0] _6014;
    wire _6015;
    wire _6012;
    wire _6016;
    wire _6010;
    wire _6011;
    wire _6017;
    wire _6023;
    wire _6056;
    wire [1:0] _6058;
    wire [1:0] _6060;
    wire [1:0] _6006;
    wire _6000;
    wire [1:0] _6002;
    wire [1:0] _6004;
    wire [1:0] _6007;
    wire _5569;
    wire _5570;
    wire _242;
    reg _5541;
    wire _5582;
    wire _5580;
    wire _5581;
    reg _5583;
    wire _5584;
    wire _5585;
    wire _1796;
    wire _1793;
    wire _1792;
    wire _1794;
    wire _1797;
    wire _1798;
    wire _1799;
    wire _5577;
    wire _5574;
    wire _5571;
    wire _5572;
    wire _5575;
    wire _5576;
    wire _5578;
    wire _5586;
    wire _5588;
    wire _5590;
    wire _5592;
    wire _5594;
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
    wire [1:0] _6009;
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
    wire _5996;
    wire _5993;
    wire _5994;
    wire _5995;
    wire _1690;
    wire _1691;
    wire [15:0] _1631;
    wire [15:0] _5979;
    wire [15:0] _5980;
    wire [15:0] _5981;
    wire [15:0] _5983;
    wire [15:0] _5985;
    wire _5626;
    wire [16:0] _5618;
    reg [16:0] _5621;
    wire [16:0] _5612;
    wire [16:0] _5614;
    reg [16:0] _5617;
    wire [7:0] _251;
    wire [8:0] _5630;
    wire [7:0] _5632;
    wire [7:0] _5633;
    wire [7:0] _5634;
    wire [7:0] _5636;
    wire [7:0] _252;
    reg [7:0] _5603;
    wire [8:0] _5629;
    wire [8:0] _5631;
    wire _5637;
    wire _5638;
    wire _5639;
    wire _5641;
    wire _253;
    reg g_extra_0;
    wire [16:0] _5622;
    wire [16:0] _5608;
    wire _5623;
    wire _1693;
    wire _1694;
    wire _5606;
    wire _5605;
    wire _5607;
    wire _5624;
    wire _5627;
    wire _5604;
    wire _5628;
    wire [15:0] _5987;
    wire _5599;
    wire _5976;
    wire _2317;
    wire _2293;
    wire _2294;
    wire _5956;
    wire _5903;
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
    wire [2:0] _5895;
    wire [2:0] _5896;
    wire [2:0] _5891;
    wire _5887;
    wire _5885;
    wire _5886;
    wire _5888;
    wire [2:0] _5892;
    wire _5883;
    wire [2:0] _5897;
    wire [2:0] _5898;
    wire [2:0] _5877;
    wire [2:0] _5878;
    wire [2:0] _5873;
    wire _5869;
    wire _5867;
    wire _5868;
    wire _5870;
    wire [2:0] _5874;
    wire _5865;
    wire [2:0] _5879;
    wire [7:0] _5657;
    wire [7:0] _5658;
    wire [7:0] _256;
    reg [7:0] g_lim_0;
    wire [15:0] _1760;
    wire [15:0] _258;
    wire [14:0] _4595;
    wire [15:0] _4596;
    wire [15:0] _5659;
    wire [15:0] _5660;
    wire [15:0] _5661;
    wire [15:0] _5663;
    wire [15:0] _259;
    reg [15:0] g_sr_0;
    wire [3:0] _5649;
    wire [3:0] _261;
    wire _5650;
    wire [3:0] _5651;
    wire [7:0] _5653;
    wire [5:0] _263;
    wire [7:0] _5647;
    wire [7:0] _5654;
    wire [15:0] _5655;
    wire _5656;
    wire _5684;
    wire [5:0] _5670;
    wire _5671;
    wire [9:0] _5666;
    wire _5668;
    wire _5664;
    wire _265;
    wire _5665;
    wire _5669;
    wire _5672;
    wire _5674;
    wire _5675;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5680;
    wire _5682;
    wire _266;
    reg g_len_cap_0;
    wire _5685;
    wire _5687;
    wire _267;
    reg g_len_known_0;
    wire [15:0] _1761;
    wire [15:0] _5857;
    wire [15:0] _5858;
    wire [15:0] _5859;
    wire _5832;
    wire _5565;
    wire _5564;
    wire _5563;
    wire _5562;
    wire _5561;
    wire _5560;
    wire _5559;
    wire _5555;
    wire _5554;
    wire _5553;
    wire _5552;
    wire _5551;
    wire _5550;
    wire _5549;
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
    wire [11:0] _5688;
    wire [11:0] _5689;
    wire [11:0] _268;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2336;
    wire [11:0] _2332;
    wire [11:0] _5690;
    wire [11:0] _5691;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2333;
    wire _1547;
    wire [11:0] _271;
    wire [12:0] _1535;
    wire _1541;
    wire _1542;
    wire _5695;
    wire _5696;
    wire _272;
    reg _2355;
    wire _5723;
    wire _5724;
    wire _274;
    wire _5697;
    wire _275;
    reg _5694;
    wire _5720;
    wire _1864;
    wire _1865;
    wire [12:0] _1859;
    wire [11:0] _277;
    wire [12:0] _1858;
    wire [12:0] f_pkt_addr1;
    wire _1861;
    wire _1862;
    wire [11:0] _279;
    wire [11:0] _5704;
    wire [11:0] _5705;
    wire [11:0] _5702;
    wire _5700;
    wire [11:0] _5703;
    wire [11:0] _5706;
    wire [11:0] _5708;
    wire [11:0] _280;
    reg [11:0] _1856;
    wire _1857;
    wire _1863;
    wire _1866;
    wire _2312;
    wire _2307;
    wire _2302;
    wire _5716;
    wire _5718;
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
    wire _5721;
    wire _5725;
    wire _5727;
    wire _5729;
    wire _5731;
    wire _282;
    reg _2328;
    wire _5732;
    wire _283;
    wire _1543;
    wire _1544;
    wire _1545;
    wire _285;
    wire _1546;
    wire _1548;
    wire [11:0] _5733;
    wire [11:0] _286;
    reg [11:0] _2180;
    wire [11:0] _2334;
    wire [11:0] _2337;
    wire [11:0] _2338;
    wire [3:0] _5734;
    wire [3:0] _287;
    reg [3:0] _2361;
    reg [7:0] _2378;
    wire [7:0] _5738;
    wire [7:0] _288;
    reg [7:0] _5737;
    wire [7:0] _289;
    wire _5542;
    wire _5543;
    wire [7:0] _5544;
    wire _290;
    wire _2705;
    wire _2703;
    wire _2704;
    wire _2706;
    wire [7:0] _5546;
    wire [6:0] _5745;
    wire [7:0] _5746;
    wire [6:0] _5743;
    wire [7:0] _5744;
    wire [7:0] _5747;
    wire [7:0] _5748;
    wire [7:0] _5749;
    wire [7:0] _5750;
    wire [7:0] _5751;
    wire [7:0] _5739;
    wire [7:0] _5740;
    wire [7:0] _5741;
    wire [7:0] _5742;
    wire [7:0] _5752;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire _2700;
    wire _2697;
    wire _2698;
    wire _2701;
    wire [7:0] _5547;
    wire _5548;
    wire [7:0] _5556;
    wire _293;
    wire [7:0] _5557;
    wire _5558;
    wire [2:0] _5760;
    wire [2:0] _5761;
    wire [2:0] _5762;
    wire [2:0] _5763;
    wire [2:0] _5764;
    wire [2:0] _5754;
    wire [2:0] _5755;
    wire [2:0] _5756;
    wire [2:0] _5757;
    wire [2:0] _5758;
    wire [2:0] _5765;
    wire [2:0] _5767;
    wire [2:0] _294;
    reg [2:0] g_bitpos;
    reg _5566;
    wire _296;
    wire [31:0] _298;
    wire [30:0] _5820;
    wire [31:0] _5822;
    wire _5813;
    wire _5814;
    wire [31:0] _5816;
    wire [30:0] _5810;
    wire [31:0] _5812;
    wire [31:0] _5817;
    wire [5:0] _300;
    wire [5:0] _5806;
    wire _5807;
    wire _5808;
    wire [9:0] _5801;
    wire _5803;
    wire _5804;
    wire _302;
    wire _5800;
    wire _5805;
    wire _5809;
    wire [31:0] _5818;
    wire [31:0] _5819;
    wire [5:0] _304;
    wire [5:0] _5777;
    wire [5:0] _5778;
    wire [5:0] _5779;
    wire [5:0] _5780;
    wire [5:0] _5771;
    wire [5:0] _5772;
    wire [5:0] _5773;
    wire [5:0] _5774;
    wire [5:0] _5775;
    wire [5:0] _5781;
    wire [5:0] _5782;
    wire [5:0] _5784;
    wire [5:0] _305;
    reg [5:0] g_left;
    wire _1806;
    wire _1807;
    wire _4615;
    wire _4614;
    wire _4616;
    wire _4617;
    wire [31:0] _5823;
    wire [31:0] _5824;
    wire [31:0] _5825;
    wire [31:0] _307;
    wire _5791;
    wire _5792;
    wire [31:0] _5794;
    wire [30:0] _5788;
    wire [31:0] _5790;
    wire [31:0] _5795;
    wire [30:0] _5785;
    wire [31:0] _5787;
    wire [31:0] _5796;
    wire [31:0] _5797;
    wire [31:0] _5798;
    wire [31:0] _5799;
    wire [31:0] _5826;
    wire [31:0] _5827;
    wire [31:0] _5829;
    wire [31:0] _308;
    reg [31:0] g_crc;
    wire _4621;
    wire _4622;
    wire _5567;
    wire _5568;
    wire _5830;
    wire _5831;
    wire _5833;
    wire _5835;
    wire _309;
    reg g_last;
    wire _2490;
    wire _2487;
    wire _2491;
    wire _5837;
    wire _5838;
    wire _5839;
    wire _5841;
    wire _310;
    reg g_prev;
    wire _2484;
    wire _5842;
    wire _5843;
    wire _311;
    reg _2480;
    wire _2476;
    wire _5845;
    wire _5847;
    wire _5849;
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
    wire [15:0] _5860;
    wire [15:0] _5851;
    wire [15:0] _5852;
    wire [15:0] _5853;
    wire [15:0] _5854;
    wire [15:0] _5855;
    wire [15:0] _5861;
    wire [15:0] _5863;
    wire [15:0] _313;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1801;
    wire _1808;
    wire [2:0] _5880;
    wire [2:0] _5881;
    wire [2:0] _5899;
    wire [2:0] _5901;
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
    wire _5905;
    wire _5907;
    wire _317;
    reg f_pkt_wv1;
    wire _2315;
    wire _2316;
    wire _5954;
    wire _2289;
    wire _2290;
    wire [6:0] _1537;
    wire _5911;
    wire [6:0] _319;
    wire _5909;
    wire _5912;
    wire [6:0] _5914;
    wire [6:0] _5915;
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
    wire [11:0] _5934;
    wire [11:0] _5931;
    wire _5929;
    wire [11:0] _5932;
    wire [1:0] _5918;
    wire [1:0] _5920;
    wire [1:0] _325;
    reg [1:0] _1848;
    wire _2150;
    wire _1844;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5922;
    wire _5924;
    wire _5926;
    wire _326;
    reg f_pkt_wv0;
    wire _2148;
    wire _2152;
    wire _2143;
    wire f_pkt_push0;
    wire _2153;
    wire f_pkt_acc0;
    wire [11:0] _5935;
    wire [11:0] _5937;
    wire [11:0] _327;
    reg [11:0] _2156;
    wire _2157;
    wire _2163;
    wire _2166;
    wire _5944;
    wire _5946;
    wire _5948;
    wire _328;
    reg _2285;
    wire _2286;
    wire _2281;
    wire _2276;
    wire _5950;
    wire _5952;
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
    wire _5953;
    wire _5955;
    wire _5957;
    wire _331;
    wire f_spec_we;
    wire _5959;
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
    wire _5960;
    wire _5962;
    wire _5964;
    wire _335;
    reg _2311;
    wire _5969;
    wire _5965;
    wire _5966;
    wire _5967;
    wire _5971;
    wire _5699;
    wire _5973;
    wire _5712;
    wire _5710;
    wire _5713;
    wire _5714;
    wire _5975;
    wire _336;
    reg _2306;
    wire _5977;
    wire _337;
    wire _1785;
    wire _339;
    wire _1786;
    wire _1787;
    wire _1788;
    wire _5596;
    wire _5595;
    wire _5597;
    wire _5598;
    wire _5600;
    wire [15:0] _5988;
    wire [15:0] _5990;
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
    wire _5991;
    wire _5992;
    wire _5997;
    wire _5999;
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
    wire [1:0] _6061;
    wire _1783;
    wire [1:0] _6063;
    wire _5769;
    wire [1:0] _6070;
    wire _2445;
    wire [1:0] _6077;
    wire _2442;
    wire _2443;
    wire [1:0] _6079;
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
    wire _6080;
    wire _6081;
    wire _353;
    wire _6083;
    wire [4:0] _6086;
    wire [4:0] _354;
    reg [4:0] _4173;
    reg [8:0] _4377;
    wire [7:0] _4378;
    wire _4882;
    wire _4883;
    wire [7:0] _4884;
    wire _355;
    wire _2689;
    wire _2687;
    wire _2688;
    wire _2690;
    wire [7:0] _4886;
    wire [6:0] _6093;
    wire [7:0] _6094;
    wire [6:0] _6091;
    wire [7:0] _6092;
    wire [7:0] _6095;
    wire [7:0] _6096;
    wire [7:0] _6097;
    wire [7:0] _6098;
    wire [7:0] _6099;
    wire [7:0] _6087;
    wire [7:0] _6088;
    wire [7:0] _6089;
    wire [7:0] _6090;
    wire [7:0] _6100;
    wire [7:0] _356;
    reg [7:0] g_byte_0;
    wire [7:0] _4887;
    wire _4888;
    wire [7:0] _4896;
    wire _358;
    wire [7:0] _4897;
    wire _4898;
    wire [2:0] _6108;
    wire [2:0] _6109;
    wire [2:0] _6110;
    wire [2:0] _6111;
    wire [2:0] _6112;
    wire [2:0] _6102;
    wire [2:0] _6103;
    wire [2:0] _6104;
    wire [2:0] _6105;
    wire [2:0] _6106;
    wire [2:0] _6113;
    wire [2:0] _6115;
    wire [2:0] _359;
    reg [2:0] g_bitpos_0;
    reg _4906;
    wire _361;
    wire [31:0] _363;
    wire [30:0] _6168;
    wire [31:0] _6170;
    wire _6161;
    wire _6162;
    wire [31:0] _6164;
    wire [30:0] _6158;
    wire [31:0] _6160;
    wire [31:0] _6165;
    wire [5:0] _365;
    wire [5:0] _6154;
    wire _6155;
    wire _6156;
    wire [9:0] _6149;
    wire _6151;
    wire _6152;
    wire _367;
    wire _6148;
    wire _6153;
    wire _6157;
    wire [31:0] _6166;
    wire [31:0] _6167;
    wire [5:0] _369;
    wire [5:0] _6125;
    wire [5:0] _6126;
    wire [5:0] _6127;
    wire [5:0] _6128;
    wire [5:0] _6119;
    wire [5:0] _6120;
    wire [5:0] _6121;
    wire [5:0] _6122;
    wire [5:0] _6123;
    wire [5:0] _6129;
    wire [5:0] _6130;
    wire [5:0] _6132;
    wire [5:0] _370;
    reg [5:0] g_left_0;
    wire _2122;
    wire _2123;
    wire _4691;
    wire _4690;
    wire _4692;
    wire _4693;
    wire [31:0] _6171;
    wire _2064;
    wire [31:0] _6172;
    wire [31:0] _6173;
    wire [31:0] _372;
    wire _6139;
    wire _6140;
    wire [31:0] _6142;
    wire [30:0] _6136;
    wire [31:0] _6138;
    wire [31:0] _6143;
    wire [30:0] _6133;
    wire [31:0] _6135;
    wire [31:0] _6144;
    wire [31:0] _6145;
    wire [31:0] _6146;
    wire [31:0] _6147;
    wire [31:0] _6174;
    wire [31:0] _6175;
    wire [31:0] _6177;
    wire [31:0] _373;
    reg [31:0] g_crc_0;
    wire _4697;
    wire _4698;
    wire _4907;
    wire _4908;
    wire _6178;
    wire _6179;
    wire _6181;
    wire _6183;
    wire _374;
    reg g_last_0;
    wire _2429;
    wire _2426;
    wire _2430;
    wire _6185;
    wire _6186;
    wire _6187;
    wire _6189;
    wire _375;
    reg g_prev_0;
    wire _2423;
    wire _6190;
    wire _6191;
    wire _376;
    reg _2419;
    wire _2415;
    wire _6193;
    wire _6195;
    wire _6197;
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
    wire [15:0] _6208;
    wire [15:0] _6199;
    wire [15:0] _6200;
    wire [15:0] _6201;
    wire [15:0] _6202;
    wire [15:0] _6203;
    wire [15:0] _6209;
    wire [15:0] _6211;
    wire [15:0] _378;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2117;
    wire _2124;
    wire [2:0] _6228;
    wire [2:0] _6229;
    wire [2:0] _6247;
    wire [2:0] _6249;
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
    wire _6250;
    wire _6251;
    wire _6252;
    wire _6256;
    wire _5928;
    wire _6258;
    wire _5941;
    wire _5939;
    wire _5942;
    wire _5943;
    wire _6260;
    wire _386;
    reg _2280;
    wire _6262;
    wire _387;
    wire _2101;
    wire _389;
    wire _2102;
    wire _2103;
    wire _2104;
    wire _4936;
    wire _4935;
    wire _4937;
    wire _4938;
    wire _4940;
    wire [15:0] _6273;
    wire [15:0] _6275;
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
    wire _6276;
    wire _6277;
    wire _6282;
    wire _6284;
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
    wire [1:0] _6299;
    wire [1:0] _6351;
    wire _2099;
    wire [1:0] _6353;
    wire _6117;
    wire [1:0] _6360;
    wire _2384;
    wire [1:0] _6367;
    wire [2:0] _3797;
    wire [2:0] _3771;
    wire [2:0] _3745;
    wire [2:0] _3719;
    reg [2:0] f_w_tx_pin;
    wire _3715;
    wire _3714;
    wire _3713;
    wire _3712;
    reg _3716;
    wire _6285;
    wire _6286;
    wire [2:0] _6289;
    wire [2:0] _406;
    wire _2381;
    wire _2382;
    wire [1:0] _6369;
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
    wire _4782;
    wire _409;
    wire _4783;
    wire _410;
    wire _4181;
    wire _4183;
    wire _6370;
    wire [5:0] _6376;
    reg [5:0] _6379;
    wire [5:0] _411;
    wire f_tx_empty;
    wire _6386;
    wire _6388;
    wire _6383;
    wire [1:0] _2673;
    wire [111:0] _963;
    wire [1:0] _2671;
    wire [111:0] _957;
    wire [1:0] _2670;
    wire [1:0] _2669;
    wire [1:0] _2668;
    reg [1:0] _2672;
    wire [1:0] f_a_tx_op;
    wire _6381;
    wire _6384;
    wire _6385;
    wire _6389;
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
    wire [15:0] _6410;
    wire [15:0] _6404;
    wire _6400;
    wire _6401;
    wire _6402;
    wire [15:0] _6405;
    wire _6397;
    wire _6398;
    wire [15:0] _6411;
    wire [15:0] _6413;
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
    wire _6415;
    wire [2:0] _6417;
    wire _6414;
    wire [2:0] _6418;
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
    wire _6420;
    wire [2:0] _6422;
    wire _6419;
    wire [2:0] _6423;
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
    wire _6425;
    wire [2:0] _6427;
    wire _6424;
    wire [2:0] _6428;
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
    wire _6430;
    wire [2:0] _6432;
    wire _6429;
    wire [2:0] _6433;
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
    wire _6435;
    wire [2:0] _6437;
    wire _6434;
    wire [2:0] _6438;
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
    wire _6440;
    wire [2:0] _6442;
    wire _6439;
    wire [2:0] _6443;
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
    wire _6445;
    wire [2:0] _6447;
    wire _6444;
    wire [2:0] _6448;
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
    wire _6450;
    wire [2:0] _6452;
    wire _6449;
    wire [2:0] _6453;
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
    wire _6456;
    wire [127:0] _6457;
    wire _6454;
    wire [127:0] _6458;
    wire [127:0] _422;
    reg [127:0] _469;
    wire _536;
    wire _537;
    wire [127:0] _538;
    wire _6461;
    wire [127:0] _6462;
    wire _6459;
    wire [127:0] _6463;
    wire [127:0] _423;
    reg [127:0] _466;
    wire _532;
    wire _533;
    wire [127:0] _534;
    wire _6466;
    wire [127:0] _6467;
    wire _6464;
    wire [127:0] _6468;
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
    reg [2:0] _6407;
    wire [2:0] _6409;
    wire [15:0] _6483;
    wire [15:0] _6480;
    wire _6476;
    wire _6477;
    wire [8:0] _573;
    wire _574;
    wire [5:0] _571;
    wire [5:0] _570;
    wire _572;
    wire [8:0] _6469;
    wire [8:0] _6470;
    wire [8:0] _6472;
    wire [8:0] _427;
    reg [8:0] _566;
    wire [2:0] _567;
    wire _569;
    wire [1:0] _563;
    reg f_tick;
    wire _6478;
    wire [15:0] _6481;
    wire _6473;
    wire _6474;
    wire [15:0] _6484;
    wire [15:0] _6486;
    wire [15:0] _428;
    reg [15:0] _509;
    wire [1:0] _995;
    reg [15:0] _996;
    wire _998;
    wire _1066;
    reg [7:0] _494;
    wire [7:0] f_chg_now;
    wire _6488;
    wire [7:0] _6490;
    wire _6487;
    wire [7:0] _6491;
    wire [7:0] _6493;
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
    reg [2:0] _6394;
    wire [2:0] f_a_rst;
    wire _6494;
    wire _2580;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6495;
    wire [15:0] _6505;
    wire [15:0] _6507;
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
    wire [2:0] _6513;
    wire [2:0] _6516;
    wire _6509;
    wire [2:0] _6517;
    wire _6508;
    wire [2:0] _6520;
    wire [2:0] _6522;
    wire [2:0] _437;
    reg [2:0] f_beat;
    wire _6525;
    wire [127:0] _6526;
    wire _6523;
    wire [127:0] _6527;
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
    wire [1:0] _6546;
    wire _6531;
    wire [1:0] _6533;
    wire _6529;
    wire [1:0] _6547;
    wire _6528;
    wire [1:0] _6550;
    wire _440;
    wire [1:0] _6552;
    wire [1:0] _6554;
    wire [1:0] _441;
    reg [1:0] _455;
    wire _1515;
    wire _443;
    wire _3910;
    wire _3912;
    wire _6556;
    wire _6566;
    wire _444;
    reg f_sweeping;
    wire _6579;
    wire _445;
    reg f_image_valid;
    wire _447;
    wire _2795;
    wire _2796;
    wire [7:0] _6658;
    wire [7:0] _448;
    reg [7:0] f_pout;
    wire _3835;
    wire [23:0] _450;
    wire [2:0] _3831;
    reg _3842;
    wire [7:0] _3906;
    wire [7:0] _6660;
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
    assign _3907 = _139 & _3906;
    assign _3908 = ~ _3907;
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
    assign _3825 = _3710 | _3824;
    assign _3826 = _3689 ? _3825 : f_poe;
    assign _3828 = _440 ? _1490 : _3826;
    assign _3830 = _2796 ? _1490 : _3828;
    assign _136 = _3830;
    always @(posedge _433) begin
        if (_431)
            f_poe <= _1490;
        else
            f_poe <= _136;
    end
    assign _3909 = f_poe & _3908;
    assign _139 = host_open_drain;
    assign _6659 = ~ _139;
    assign _3904 = f_lane1_out & _3898;
    assign _3903 = ~ f_lane1_out;
    assign _3901 = ~ f_lane0_out;
    assign _3902 = _3901 & _3898;
    assign _3900 = f_lane0_out & _3898;
    assign _3899 = ~ f_lane0_out;
    assign _3898 = f_pout[0:0];
    assign _3897 = _450[2:0];
    always @* begin
        case (_3897)
        0:
            _3905 <= _3898;
        1:
            _3905 <= f_lane0_out;
        2:
            _3905 <= _3899;
        3:
            _3905 <= _3900;
        4:
            _3905 <= _3902;
        5:
            _3905 <= f_lane1_out;
        6:
            _3905 <= _3903;
        default:
            _3905 <= _3904;
        endcase
    end
    assign _3895 = f_lane1_out & _3889;
    assign _3894 = ~ f_lane1_out;
    assign _3892 = ~ f_lane0_out;
    assign _3893 = _3892 & _3889;
    assign _3891 = f_lane0_out & _3889;
    assign _3890 = ~ f_lane0_out;
    assign _3889 = f_pout[1:1];
    assign _3888 = _450[5:3];
    always @* begin
        case (_3888)
        0:
            _3896 <= _3889;
        1:
            _3896 <= f_lane0_out;
        2:
            _3896 <= _3890;
        3:
            _3896 <= _3891;
        4:
            _3896 <= _3893;
        5:
            _3896 <= f_lane1_out;
        6:
            _3896 <= _3894;
        default:
            _3896 <= _3895;
        endcase
    end
    assign _3886 = f_lane1_out & _3880;
    assign _3885 = ~ f_lane1_out;
    assign _3883 = ~ f_lane0_out;
    assign _3884 = _3883 & _3880;
    assign _3882 = f_lane0_out & _3880;
    assign _3881 = ~ f_lane0_out;
    assign _3880 = f_pout[2:2];
    assign _3879 = _450[8:6];
    always @* begin
        case (_3879)
        0:
            _3887 <= _3880;
        1:
            _3887 <= f_lane0_out;
        2:
            _3887 <= _3881;
        3:
            _3887 <= _3882;
        4:
            _3887 <= _3884;
        5:
            _3887 <= f_lane1_out;
        6:
            _3887 <= _3885;
        default:
            _3887 <= _3886;
        endcase
    end
    assign _3877 = f_lane1_out & _3871;
    assign _3876 = ~ f_lane1_out;
    assign _3874 = ~ f_lane0_out;
    assign _3875 = _3874 & _3871;
    assign _3873 = f_lane0_out & _3871;
    assign _3872 = ~ f_lane0_out;
    assign _3871 = f_pout[3:3];
    assign _3870 = _450[11:9];
    always @* begin
        case (_3870)
        0:
            _3878 <= _3871;
        1:
            _3878 <= f_lane0_out;
        2:
            _3878 <= _3872;
        3:
            _3878 <= _3873;
        4:
            _3878 <= _3875;
        5:
            _3878 <= f_lane1_out;
        6:
            _3878 <= _3876;
        default:
            _3878 <= _3877;
        endcase
    end
    assign _3868 = f_lane1_out & _3862;
    assign _3867 = ~ f_lane1_out;
    assign _3865 = ~ f_lane0_out;
    assign _3866 = _3865 & _3862;
    assign _3864 = f_lane0_out & _3862;
    assign _3863 = ~ f_lane0_out;
    assign _3862 = f_pout[4:4];
    assign _3861 = _450[14:12];
    always @* begin
        case (_3861)
        0:
            _3869 <= _3862;
        1:
            _3869 <= f_lane0_out;
        2:
            _3869 <= _3863;
        3:
            _3869 <= _3864;
        4:
            _3869 <= _3866;
        5:
            _3869 <= f_lane1_out;
        6:
            _3869 <= _3867;
        default:
            _3869 <= _3868;
        endcase
    end
    assign _3859 = f_lane1_out & _3853;
    assign _3858 = ~ f_lane1_out;
    assign _3856 = ~ f_lane0_out;
    assign _3857 = _3856 & _3853;
    assign _3855 = f_lane0_out & _3853;
    assign _3854 = ~ f_lane0_out;
    assign _3853 = f_pout[5:5];
    assign _3852 = _450[17:15];
    always @* begin
        case (_3852)
        0:
            _3860 <= _3853;
        1:
            _3860 <= f_lane0_out;
        2:
            _3860 <= _3854;
        3:
            _3860 <= _3855;
        4:
            _3860 <= _3857;
        5:
            _3860 <= f_lane1_out;
        6:
            _3860 <= _3858;
        default:
            _3860 <= _3859;
        endcase
    end
    assign _3850 = f_lane1_out & _3844;
    assign _3849 = ~ f_lane1_out;
    assign _3847 = ~ f_lane0_out;
    assign _3848 = _3847 & _3844;
    assign _3846 = f_lane0_out & _3844;
    assign _3845 = ~ f_lane0_out;
    assign _3844 = f_pout[6:6];
    assign _3843 = _450[20:18];
    always @* begin
        case (_3843)
        0:
            _3851 <= _3844;
        1:
            _3851 <= f_lane0_out;
        2:
            _3851 <= _3845;
        3:
            _3851 <= _3846;
        4:
            _3851 <= _3848;
        5:
            _3851 <= f_lane1_out;
        6:
            _3851 <= _3849;
        default:
            _3851 <= _3850;
        endcase
    end
    assign _3841 = f_lane1_out & _3835;
    assign _3840 = ~ f_lane1_out;
    assign _3838 = ~ f_lane0_out;
    assign _3839 = _3838 & _3835;
    assign _3837 = f_lane0_out & _3835;
    assign _3836 = ~ f_lane0_out;
    assign _6649 = _6648[3:0];
    assign _6651 = { _6649,
                     _2259 };
    assign _6645 = _6644[5:0];
    assign _6647 = { _6645,
                     _3672 };
    assign _6641 = f_tx_sr[6:0];
    assign _6643 = { _6641,
                     _1328 };
    assign _6640 = _3797[0:0];
    assign _6644 = _6640 ? _6643 : f_tx_sr;
    assign _6639 = _3797[1:1];
    assign _6648 = _6639 ? _6647 : _6644;
    assign _6638 = _3797[2:2];
    assign _6652 = _6638 ? _6651 : _6648;
    assign _6634 = _6633[3:0];
    assign _6636 = { _6634,
                     _2259 };
    assign _6630 = _6629[5:0];
    assign _6632 = { _6630,
                     _3672 };
    assign _6626 = f_tx_sr[6:0];
    assign _6628 = { _6626,
                     _1328 };
    assign _6625 = _3771[0:0];
    assign _6629 = _6625 ? _6628 : f_tx_sr;
    assign _6624 = _3771[1:1];
    assign _6633 = _6624 ? _6632 : _6629;
    assign _6623 = _3771[2:2];
    assign _6637 = _6623 ? _6636 : _6633;
    assign _6619 = _6618[3:0];
    assign _6621 = { _6619,
                     _2259 };
    assign _6615 = _6614[5:0];
    assign _6617 = { _6615,
                     _3672 };
    assign _6611 = f_tx_sr[6:0];
    assign _6613 = { _6611,
                     _1328 };
    assign _6610 = _3745[0:0];
    assign _6614 = _6610 ? _6613 : f_tx_sr;
    assign _6609 = _3745[1:1];
    assign _6618 = _6609 ? _6617 : _6614;
    assign _6608 = _3745[2:2];
    assign _6622 = _6608 ? _6621 : _6618;
    assign _6604 = _6603[3:0];
    assign _6606 = { _6604,
                     _2259 };
    assign _6600 = _6599[5:0];
    assign _6602 = { _6600,
                     _3672 };
    assign _6596 = f_tx_sr[6:0];
    assign _6598 = { _6596,
                     _1328 };
    assign _6595 = _3719[0:0];
    assign _6599 = _6595 ? _6598 : f_tx_sr;
    assign _6594 = _3719[1:1];
    assign _6603 = _6594 ? _6602 : _6599;
    assign _6593 = _3719[2:2];
    assign _6607 = _6593 ? _6606 : _6603;
    always @* begin
        case (f_winner)
        0:
            _6653 <= _6607;
        1:
            _6653 <= _6622;
        2:
            _6653 <= _6637;
        default:
            _6653 <= _6652;
        endcase
    end
    assign _6654 = _6653 & _3824;
    assign _3819 = _3818[3:0];
    assign _3821 = { _3819,
                     _2259 };
    assign _3815 = _3814[5:0];
    assign _3817 = { _3815,
                     _3672 };
    assign _3811 = _3810[6:0];
    assign _3813 = { _3811,
                     _1328 };
    assign _3808 = 8'b00001111;
    assign _3807 = 8'b00000011;
    assign _3804 = _2597[1:0];
    assign _3802 = _2586 == _3672;
    assign _3805 = _3802 ? _3804 : _3672;
    always @* begin
        case (_3805)
        0:
            _3810 <= _2532;
        1:
            _3810 <= _3807;
        2:
            _3810 <= _3808;
        default:
            _3810 <= _1488;
        endcase
    end
    assign _3800 = _3797[0:0];
    assign _3814 = _3800 ? _3813 : _3810;
    assign _3799 = _3797[1:1];
    assign _3818 = _3799 ? _3817 : _3814;
    assign _3798 = _3797[2:2];
    assign _3822 = _3798 ? _3821 : _3818;
    assign _3793 = _3792[3:0];
    assign _3795 = { _3793,
                     _2259 };
    assign _3789 = _3788[5:0];
    assign _3791 = { _3789,
                     _3672 };
    assign _3785 = _3784[6:0];
    assign _3787 = { _3785,
                     _1328 };
    assign _3778 = _2596[1:0];
    assign _3776 = _2585 == _3672;
    assign _3779 = _3776 ? _3778 : _3672;
    always @* begin
        case (_3779)
        0:
            _3784 <= _2532;
        1:
            _3784 <= _3807;
        2:
            _3784 <= _3808;
        default:
            _3784 <= _1488;
        endcase
    end
    assign _3774 = _3771[0:0];
    assign _3788 = _3774 ? _3787 : _3784;
    assign _3773 = _3771[1:1];
    assign _3792 = _3773 ? _3791 : _3788;
    assign _3772 = _3771[2:2];
    assign _3796 = _3772 ? _3795 : _3792;
    assign _3767 = _3766[3:0];
    assign _3769 = { _3767,
                     _2259 };
    assign _3763 = _3762[5:0];
    assign _3765 = { _3763,
                     _3672 };
    assign _3759 = _3758[6:0];
    assign _3761 = { _3759,
                     _1328 };
    assign _3752 = _2595[1:0];
    assign _3750 = _2584 == _3672;
    assign _3753 = _3750 ? _3752 : _3672;
    always @* begin
        case (_3753)
        0:
            _3758 <= _2532;
        1:
            _3758 <= _3807;
        2:
            _3758 <= _3808;
        default:
            _3758 <= _1488;
        endcase
    end
    assign _3748 = _3745[0:0];
    assign _3762 = _3748 ? _3761 : _3758;
    assign _3747 = _3745[1:1];
    assign _3766 = _3747 ? _3765 : _3762;
    assign _3746 = _3745[2:2];
    assign _3770 = _3746 ? _3769 : _3766;
    assign _3741 = _3740[3:0];
    assign _3743 = { _3741,
                     _2259 };
    assign _3737 = _3736[5:0];
    assign _3739 = { _3737,
                     _3672 };
    assign _3733 = _3732[6:0];
    assign _3735 = { _3733,
                     _1328 };
    assign _3726 = _2594[1:0];
    assign _3724 = _2583 == _3672;
    assign _3727 = _3724 ? _3726 : _3672;
    always @* begin
        case (_3727)
        0:
            _3732 <= _2532;
        1:
            _3732 <= _3807;
        2:
            _3732 <= _3808;
        default:
            _3732 <= _1488;
        endcase
    end
    assign _3722 = _3719[0:0];
    assign _3736 = _3722 ? _3735 : _3732;
    assign _3721 = _3719[1:1];
    assign _3740 = _3721 ? _3739 : _3736;
    assign _3720 = _3719[2:2];
    assign _3744 = _3720 ? _3743 : _3740;
    always @* begin
        case (f_winner)
        0:
            _3823 <= _3744;
        1:
            _3823 <= _3770;
        2:
            _3823 <= _3796;
        default:
            _3823 <= _3822;
        endcase
    end
    assign _3711 = ~ f_entry_now;
    assign f_a_tx_en = _3711 & _3716;
    assign _3824 = f_a_tx_en ? _3823 : _1490;
    assign _6591 = ~ _3824;
    assign _6587 = _562[15:8];
    assign _6585 = _963[78:71];
    assign _6584 = _957[78:71];
    assign _6583 = _951[78:71];
    assign _6582 = _471[78:71];
    always @* begin
        case (f_winner)
        0:
            _6586 <= _6582;
        1:
            _6586 <= _6583;
        2:
            _6586 <= _6584;
        default:
            _6586 <= _6585;
        endcase
    end
    assign _6588 = f_entry_now ? _6587 : _6586;
    assign _6589 = _6588 & f_a_mask;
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
    assign _6580 = ~ f_a_mask;
    assign _6581 = f_pout & _6580;
    assign _6590 = _6581 | _6589;
    assign _6592 = _6590 & _6591;
    assign _6655 = _6592 | _6654;
    assign _3687 = _892 == _3672;
    assign f_drive = _3687 | _894;
    assign _3689 = f_act_en & f_drive;
    assign _6656 = _3689 ? _6655 : f_pout;
    assign _2744 = { gnd,
                     _149 };
    assign _2745 = _2744 < _1538;
    assign _2742 = { gnd,
                     _147 };
    assign _2743 = _2742 < _1538;
    assign _2746 = _2743 & _2745;
    assign _141 = host_crc_expect;
    assign _6573 = 32'b11111111111111111111111111111111;
    assign _4021 = 32'b11101101101110001000001100100000;
    assign _4019 = _4013[31:1];
    assign _4020 = { _1328,
                     _4019 };
    assign _4022 = _4020 ^ _4021;
    assign _4016 = _4013[31:1];
    assign _4017 = { _1328,
                     _4016 };
    assign _4009 = _4003[31:1];
    assign _4010 = { _1328,
                     _4009 };
    assign _4012 = _4010 ^ _4021;
    assign _4006 = _4003[31:1];
    assign _4007 = { _1328,
                     _4006 };
    assign _3999 = _3993[31:1];
    assign _4000 = { _1328,
                     _3999 };
    assign _4002 = _4000 ^ _4021;
    assign _3996 = _3993[31:1];
    assign _3997 = { _1328,
                     _3996 };
    assign _3989 = _3983[31:1];
    assign _3990 = { _1328,
                     _3989 };
    assign _3992 = _3990 ^ _4021;
    assign _3986 = _3983[31:1];
    assign _3987 = { _1328,
                     _3986 };
    assign _3979 = _3973[31:1];
    assign _3980 = { _1328,
                     _3979 };
    assign _3982 = _3980 ^ _4021;
    assign _3976 = _3973[31:1];
    assign _3977 = { _1328,
                     _3976 };
    assign _3969 = _3963[31:1];
    assign _3970 = { _1328,
                     _3969 };
    assign _3972 = _3970 ^ _4021;
    assign _3966 = _3963[31:1];
    assign _3967 = { _1328,
                     _3966 };
    assign _3959 = _3953[31:1];
    assign _3960 = { _1328,
                     _3959 };
    assign _3962 = _3960 ^ _4021;
    assign _3956 = _3953[31:1];
    assign _3957 = { _1328,
                     _3956 };
    assign _3949 = _3943[31:1];
    assign _3950 = { _1328,
                     _3949 };
    assign _3952 = _3950 ^ _4021;
    assign _3946 = _3943[31:1];
    assign _3947 = { _1328,
                     _3946 };
    assign _3940 = _426[127:120];
    assign _3939 = _426[119:112];
    assign _3938 = _426[111:104];
    assign _3937 = _426[103:96];
    assign _3936 = _426[95:88];
    assign _3935 = _426[87:80];
    assign _3934 = _426[79:72];
    assign _3933 = _426[71:64];
    assign _3932 = _426[63:56];
    assign _3931 = _426[55:48];
    assign _3930 = _426[47:40];
    assign _3929 = _426[39:32];
    assign _3928 = _426[31:24];
    assign _3927 = _426[23:16];
    assign _3926 = _426[15:8];
    assign _3925 = _426[7:0];
    assign _3922 = 13'b0000000000001;
    assign _3923 = f_sw_cnt - _3922;
    assign _3924 = _3923[3:0];
    always @* begin
        case (_3924)
        0:
            _3941 <= _3925;
        1:
            _3941 <= _3926;
        2:
            _3941 <= _3927;
        3:
            _3941 <= _3928;
        4:
            _3941 <= _3929;
        5:
            _3941 <= _3930;
        6:
            _3941 <= _3931;
        7:
            _3941 <= _3932;
        8:
            _3941 <= _3933;
        9:
            _3941 <= _3934;
        10:
            _3941 <= _3935;
        11:
            _3941 <= _3936;
        12:
            _3941 <= _3937;
        13:
            _3941 <= _3938;
        14:
            _3941 <= _3939;
        default:
            _3941 <= _3940;
        endcase
    end
    assign _3921 = 24'b000000000000000000000000;
    assign _3942 = { _3921,
                     _3941 };
    assign _3919 = f_sw_cnt == _1343;
    assign _3920 = ~ _3919;
    assign _4024 = _3920 ? _4023 : _3917;
    assign _3917 = _3912 ? _6573 : _3915;
    assign _4025 = f_sweeping ? _4024 : _3917;
    assign _142 = _4025;
    always @(posedge _433) begin
        if (_431)
            _3915 <= _6573;
        else
            _3915 <= _142;
    end
    assign _3943 = _3915 ^ _3942;
    assign _3944 = _3943[0:0];
    assign _3953 = _3944 ? _3952 : _3947;
    assign _3954 = _3953[0:0];
    assign _3963 = _3954 ? _3962 : _3957;
    assign _3964 = _3963[0:0];
    assign _3973 = _3964 ? _3972 : _3967;
    assign _3974 = _3973[0:0];
    assign _3983 = _3974 ? _3982 : _3977;
    assign _3984 = _3983[0:0];
    assign _3993 = _3984 ? _3992 : _3987;
    assign _3994 = _3993[0:0];
    assign _4003 = _3994 ? _4002 : _3997;
    assign _4004 = _4003[0:0];
    assign _4013 = _4004 ? _4012 : _4007;
    assign _4014 = _4013[0:0];
    assign _4023 = _4014 ? _4022 : _4017;
    assign _6574 = _4023 ^ _6573;
    assign f_sw_match = _6574 == _141;
    assign _6576 = f_sw_last ? f_sw_match : _6572;
    assign _6578 = _6560 ? _1328 : _6576;
    assign _6567 = f_store_we | _145;
    assign _6568 = _6567 | f_spec_we;
    assign _6570 = _6568 ? _1328 : f_image_valid;
    assign _6572 = _3912 ? _1328 : _6570;
    assign _4029 = f_sw_cnt + _3922;
    assign _4027 = _3912 ? _1343 : f_sw_cnt;
    assign _4030 = f_sweeping ? _4029 : _4027;
    assign _143 = _4030;
    always @(posedge _433) begin
        if (_431)
            f_sw_cnt <= _1343;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1540;
    assign _6563 = f_sw_last ? _1328 : _6556;
    assign _145 = host_crc_expect_we;
    assign _6557 = _447 | _334;
    assign _6558 = _6557 | _145;
    assign _6559 = _6558 | f_spec_we;
    assign _6560 = f_sweeping & _6559;
    assign _6565 = _6560 ? _1328 : _6563;
    assign _3911 = ~ f_sweeping;
    assign _6549 = f_entry_now ? _1482 : _455;
    assign _6545 = _4046 ? _1481 : _455;
    assign _2870 = 2'b11;
    assign _6536 = f_policy == _2870;
    assign _6538 = _6536 ? _3672 : _455;
    assign _6535 = f_policy == _1482;
    assign _6540 = _6535 ? _1481 : _6538;
    assign _6534 = f_policy == _3672;
    assign _6542 = _6534 ? _3672 : _6540;
    assign _6543 = f_viol_now ? _6542 : _455;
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
    assign _6519 = f_beat + _2434;
    assign _1464 = 6'b000000;
    assign _147 = host_start_loc;
    assign _4047 = _4046 ? _4044 : _1465;
    assign _149 = host_recover_loc;
    assign _4034 = _2796 ? _149 : _4033;
    assign _150 = _4034;
    always @(posedge _433) begin
        if (_431)
            _4033 <= _1464;
        else
            _4033 <= _150;
    end
    assign _4037 = f_policy == _1482;
    assign _4038 = _4037 ? _4033 : _1465;
    assign _4039 = f_viol_now ? _4038 : _1465;
    assign _4048 = _1457 ? _4047 : _4039;
    assign _4035 = _455 == _1482;
    assign _4049 = _4035 ? _4048 : _1465;
    assign _4050 = _2796 ? _147 : _4049;
    assign _151 = _4050;
    always @(posedge _433) begin
        if (_431)
            _1465 <= _1464;
        else
            _1465 <= _151;
    end
    assign _4043 = _963[110:105];
    assign _4042 = _957[110:105];
    assign _4041 = _951[110:105];
    assign _4040 = _471[110:105];
    always @* begin
        case (f_winner)
        0:
            _4044 <= _4040;
        1:
            _4044 <= _4041;
        2:
            _4044 <= _4042;
        default:
            _4044 <= _4043;
        endcase
    end
    assign _4045 = _4044 == _1465;
    assign _4046 = ~ _4045;
    assign _6515 = _4046 ? _1336 : f_beat;
    assign _6510 = f_policy == _1482;
    assign _6512 = _6510 ? _1336 : f_beat;
    assign _2861 = f_changed_all & f_watch;
    assign _2863 = _2861 == _1490;
    assign _2864 = ~ _2863;
    assign _2859 = ~ _1457;
    assign _2860 = f_in_eval & _2859;
    assign f_unexp_now = _2860 & _2864;
    assign _4054 = ~ f_amb_now;
    assign _4055 = _2858 & _4054;
    assign _4057 = _4055 ? _2718 : _4053;
    assign _4058 = _1457 ? _4053 : _4057;
    assign _4053 = f_act_en ? _1328 : _2856;
    assign _4051 = _455 == _1482;
    assign _4059 = _4051 ? _4058 : _4053;
    assign _152 = _4059;
    always @(posedge _433) begin
        if (_431)
            _2856 <= _1328;
        else
            _2856 <= _152;
    end
    assign _2857 = ~ _2856;
    assign _6504 = { _1343,
                     _6409 };
    assign _6500 = 16'b0000000000000001;
    assign _6501 = f_clk0 + _6500;
    assign _6497 = f_clk0 == _1325;
    assign _6498 = ~ _6497;
    assign _6499 = f_tick & _6498;
    assign _6502 = _6499 ? _6501 : f_clk0;
    assign _6395 = _562[26:24];
    assign _6393 = _963[93:91];
    assign _6392 = _957[93:91];
    assign _6391 = _951[93:91];
    assign _6390 = _471[93:91];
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
    assign _4064 = f_changed & f_chg_now;
    assign _4065 = _940 | _4064;
    assign _4061 = _455 == _1482;
    assign _4063 = _4061 ? _1490 : _940;
    assign _4060 = _455 == _1481;
    assign _4066 = _4060 ? _4065 : _4063;
    assign _4068 = _2796 ? _1490 : _4066;
    assign _153 = _4068;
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
    assign _4073 = _921[10:10];
    assign _4072 = _921[12:12];
    assign _4074 = _4072 ^ _4073;
    assign _4071 = _921[13:13];
    assign _4075 = _4071 ^ _4074;
    assign _4070 = _921[15:15];
    assign _4076 = _4070 ^ _4075;
    assign _4069 = _921[14:0];
    assign _4077 = { _4069,
                     _4076 };
    assign _154 = _4077;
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
    assign _4078 = _2796 ? _156 : _892;
    assign _157 = _4078;
    always @(posedge _433) begin
        if (_431)
            _892 <= _3672;
        else
            _892 <= _157;
    end
    assign _894 = _892 == _1482;
    assign _1078 = ~ _894;
    assign _1115 = _1078 | _1114;
    assign _4082 = _2494 ? _2718 : _4080;
    assign _4080 = _2460 ? _2718 : _886;
    assign _4083 = _1739 ? _4082 : _4080;
    assign _4085 = _2445 ? _1328 : _4083;
    assign _4087 = _2443 ? _1328 : _4085;
    assign _158 = _4087;
    always @(posedge _433) begin
        if (_431)
            _886 <= _1328;
        else
            _886 <= _158;
    end
    assign _4585 = _4106[7:0];
    assign _4586 = _4585 == _4384;
    assign _4551 = _4106[7:0];
    assign _4552 = _4551 + _4384;
    assign _4553 = { _1490,
                     _4552 };
    assign _4547 = 16'b1010000000000001;
    assign _4545 = _4539[15:1];
    assign _4546 = { _1328,
                     _4545 };
    assign _4548 = _4546 ^ _4547;
    assign _4542 = _4539[15:1];
    assign _4543 = { _1328,
                     _4542 };
    assign _4535 = _4529[15:1];
    assign _4536 = { _1328,
                     _4535 };
    assign _4538 = _4536 ^ _4547;
    assign _4532 = _4529[15:1];
    assign _4533 = { _1328,
                     _4532 };
    assign _4525 = _4519[15:1];
    assign _4526 = { _1328,
                     _4525 };
    assign _4528 = _4526 ^ _4547;
    assign _4522 = _4519[15:1];
    assign _4523 = { _1328,
                     _4522 };
    assign _4515 = _4509[15:1];
    assign _4516 = { _1328,
                     _4515 };
    assign _4518 = _4516 ^ _4547;
    assign _4512 = _4509[15:1];
    assign _4513 = { _1328,
                     _4512 };
    assign _4505 = _4499[15:1];
    assign _4506 = { _1328,
                     _4505 };
    assign _4508 = _4506 ^ _4547;
    assign _4502 = _4499[15:1];
    assign _4503 = { _1328,
                     _4502 };
    assign _4495 = _4489[15:1];
    assign _4496 = { _1328,
                     _4495 };
    assign _4498 = _4496 ^ _4547;
    assign _4492 = _4489[15:1];
    assign _4493 = { _1328,
                     _4492 };
    assign _4485 = _4479[15:1];
    assign _4486 = { _1328,
                     _4485 };
    assign _4488 = _4486 ^ _4547;
    assign _4482 = _4479[15:1];
    assign _4483 = { _1328,
                     _4482 };
    assign _4475 = _4469[15:1];
    assign _4476 = { _1328,
                     _4475 };
    assign _4478 = _4476 ^ _4547;
    assign _4472 = _4469[15:1];
    assign _4473 = { _1328,
                     _4472 };
    assign _4468 = { _1490,
                     _4384 };
    assign _4469 = _4106 ^ _4468;
    assign _4470 = _4469[0:0];
    assign _4479 = _4470 ? _4478 : _4473;
    assign _4480 = _4479[0:0];
    assign _4489 = _4480 ? _4488 : _4483;
    assign _4490 = _4489[0:0];
    assign _4499 = _4490 ? _4498 : _4493;
    assign _4500 = _4499[0:0];
    assign _4509 = _4500 ? _4508 : _4503;
    assign _4510 = _4509[0:0];
    assign _4519 = _4510 ? _4518 : _4513;
    assign _4520 = _4519[0:0];
    assign _4529 = _4520 ? _4528 : _4523;
    assign _4530 = _4529[0:0];
    assign _4539 = _4530 ? _4538 : _4533;
    assign _4540 = _4539[0:0];
    assign _4549 = _4540 ? _4548 : _4543;
    assign _4463 = 8'b00000111;
    assign _4460 = _4455[6:0];
    assign _4462 = { _4460,
                     _1328 };
    assign _4464 = _4462 ^ _4463;
    assign _4457 = _4455[6:0];
    assign _4459 = { _4457,
                     _1328 };
    assign _4450 = _4445[6:0];
    assign _4452 = { _4450,
                     _1328 };
    assign _4454 = _4452 ^ _4463;
    assign _4447 = _4445[6:0];
    assign _4449 = { _4447,
                     _1328 };
    assign _4440 = _4435[6:0];
    assign _4442 = { _4440,
                     _1328 };
    assign _4444 = _4442 ^ _4463;
    assign _4437 = _4435[6:0];
    assign _4439 = { _4437,
                     _1328 };
    assign _4430 = _4425[6:0];
    assign _4432 = { _4430,
                     _1328 };
    assign _4434 = _4432 ^ _4463;
    assign _4427 = _4425[6:0];
    assign _4429 = { _4427,
                     _1328 };
    assign _4420 = _4415[6:0];
    assign _4422 = { _4420,
                     _1328 };
    assign _4424 = _4422 ^ _4463;
    assign _4417 = _4415[6:0];
    assign _4419 = { _4417,
                     _1328 };
    assign _4410 = _4405[6:0];
    assign _4412 = { _4410,
                     _1328 };
    assign _4414 = _4412 ^ _4463;
    assign _4407 = _4405[6:0];
    assign _4409 = { _4407,
                     _1328 };
    assign _4400 = _4395[6:0];
    assign _4402 = { _4400,
                     _1328 };
    assign _4404 = _4402 ^ _4463;
    assign _4397 = _4395[6:0];
    assign _4399 = { _4397,
                     _1328 };
    assign _4390 = _4385[6:0];
    assign _4392 = { _4390,
                     _1328 };
    assign _4394 = _4392 ^ _4463;
    assign _4387 = _4385[6:0];
    assign _4389 = { _4387,
                     _1328 };
    always @(posedge _433) begin
        if (_431)
            _4383 <= _1490;
        else
            _4383 <= _4380;
    end
    assign _4109 = _164[2:2];
    assign _4384 = _4109 ? _4383 : f_eng_d;
    assign _4108 = _4106[7:0];
    assign _4385 = _4108 ^ _4384;
    assign _4386 = _4385[7:7];
    assign _4395 = _4386 ? _4394 : _4389;
    assign _4396 = _4395[7:7];
    assign _4405 = _4396 ? _4404 : _4399;
    assign _4406 = _4405[7:7];
    assign _4415 = _4406 ? _4414 : _4409;
    assign _4416 = _4415[7:7];
    assign _4425 = _4416 ? _4424 : _4419;
    assign _4426 = _4425[7:7];
    assign _4435 = _4426 ? _4434 : _4429;
    assign _4436 = _4435[7:7];
    assign _4445 = _4436 ? _4444 : _4439;
    assign _4446 = _4445[7:7];
    assign _4455 = _4446 ? _4454 : _4449;
    assign _4456 = _4455[7:7];
    assign _4465 = _4456 ? _4464 : _4459;
    assign _4466 = { _1490,
                     _4465 };
    assign _4102 = _4088 == _1482;
    assign _4105 = _4102 ? _1325 : _1440;
    assign _4557 = _4088 == _3672;
    assign _4559 = _4557 ? _1440 : _4105;
    assign _4555 = _4097 ? _4554 : _2351;
    assign _4560 = _4091 ? _4559 : _4555;
    assign _159 = _4560;
    always @(posedge _433) begin
        if (_431)
            _2351 <= _1440;
        else
            _2351 <= _159;
    end
    assign _4576 = _4097 ? _1328 : _4100;
    assign _4572 = f_w_rx_pin[2:2];
    assign _4570 = f_w_rx_op == _3672;
    assign _4571 = _1457 & _4570;
    assign _4573 = _4571 & _4572;
    assign _4568 = _4567 | _233;
    assign _4574 = _4568 | _4573;
    assign _4578 = _4574 ? _2718 : _4576;
    assign _4580 = _4091 ? _1328 : _4578;
    assign _160 = _4580;
    always @(posedge _433) begin
        if (_431)
            _4100 <= _1328;
        else
            _4100 <= _160;
    end
    assign _4106 = _4100 ? _4105 : _2351;
    always @* begin
        case (_4088)
        0:
            _4554 <= _4106;
        1:
            _4554 <= _4466;
        2:
            _4554 <= _4549;
        default:
            _4554 <= _4553;
        endcase
    end
    assign _4584 = _4554 == _1440;
    assign _4582 = _4088 == _2870;
    assign _4587 = _4582 ? _4586 : _4584;
    assign _4093 = f_act_en & _2679;
    always @(posedge _433) begin
        if (_431)
            _4096 <= _1328;
        else
            _4096 <= _4093;
    end
    assign _4092 = _164[2:2];
    assign _4097 = _4092 ? _4096 : f_eng_push;
    assign _4588 = _4097 ? _4587 : _882;
    assign _4088 = _164[1:0];
    assign _4090 = _4088 == _3672;
    assign _4091 = _2796 | _4090;
    assign _4590 = _4091 ? _1328 : _4588;
    assign _161 = _4590;
    always @(posedge _433) begin
        if (_431)
            _882 <= _1328;
        else
            _882 <= _161;
    end
    assign _4597 = _4596 ^ _168;
    assign _4598 = _4597 & _166;
    assign _4600 = _4598 == _1440;
    assign _4591 = ~ _302;
    assign _4601 = _4591 & _4600;
    assign _4603 = _4601 ? _2718 : _879;
    assign _4604 = _1748 ? _4603 : _879;
    assign _4605 = _2494 ? _879 : _4604;
    assign _4606 = _1739 ? _4605 : _879;
    assign _4608 = _2445 ? _1328 : _4606;
    assign _4610 = _2443 ? _1328 : _4608;
    assign _162 = _4610;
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
    assign _4648 = g_crc[31:16];
    assign _4649 = _4648 ^ _168;
    assign _4650 = _4649 & _166;
    assign _4652 = _4650 == _1440;
    assign _4623 = _2485 == _4622;
    assign _4624 = ~ _4623;
    assign _4626 = _4617 ? _4625 : g_crc_bad;
    assign _4627 = _1748 ? _4626 : g_crc_bad;
    assign _4628 = _2494 ? g_crc_bad : _4627;
    assign _4629 = _1739 ? _4628 : g_crc_bad;
    assign _4631 = _2445 ? _1328 : _4629;
    assign _169 = _4631;
    always @(posedge _433) begin
        if (_431)
            g_crc_bad <= _1328;
        else
            g_crc_bad <= _169;
    end
    assign _4625 = g_crc_bad | _4624;
    assign _4642 = ~ _4625;
    assign _4640 = 6'b000001;
    assign _4641 = g_left == _4640;
    assign _4643 = _4641 ? _4642 : _872;
    assign _4644 = _4617 ? _4643 : _872;
    assign _4645 = _1748 ? _4644 : _872;
    assign _4646 = _2494 ? _872 : _4645;
    assign _4647 = _1739 ? _4646 : _872;
    assign _4635 = ~ _2443;
    assign _4633 = ~ _2445;
    assign _4632 = g_rx_push & _302;
    assign _4634 = _4632 & _4633;
    assign _4636 = _4634 & _4635;
    assign _170 = _4636;
    always @(posedge _433) begin
        if (_431)
            g_resid_chk <= _1328;
        else
            g_resid_chk <= _170;
    end
    assign _4653 = g_resid_chk ? _4652 : _4647;
    assign _4655 = _2445 ? _1328 : _4653;
    assign _4657 = _2443 ? _1328 : _4655;
    assign _171 = _4657;
    always @(posedge _433) begin
        if (_431)
            _872 <= _1328;
        else
            _872 <= _171;
    end
    assign _4661 = _2433 ? _2718 : _4659;
    assign _4659 = _2399 ? _2718 : _864;
    assign _4662 = _2055 ? _4661 : _4659;
    assign _4664 = _2384 ? _1328 : _4662;
    assign _4666 = _2382 ? _1328 : _4664;
    assign _172 = _4666;
    always @(posedge _433) begin
        if (_431)
            _864 <= _1328;
        else
            _864 <= _172;
    end
    assign _4673 = _4672 ^ _177;
    assign _4674 = _4673 & _175;
    assign _4676 = _4674 == _1440;
    assign _4667 = ~ _367;
    assign _4677 = _4667 & _4676;
    assign _4679 = _4677 ? _2718 : _861;
    assign _4680 = _2064 ? _4679 : _861;
    assign _4681 = _2433 ? _861 : _4680;
    assign _4682 = _2055 ? _4681 : _861;
    assign _4684 = _2384 ? _1328 : _4682;
    assign _4686 = _2382 ? _1328 : _4684;
    assign _173 = _4686;
    always @(posedge _433) begin
        if (_431)
            _861 <= _1328;
        else
            _861 <= _173;
    end
    assign _175 = host_lane0_sync_mask;
    assign _177 = host_lane0_sync;
    assign _4724 = g_crc_0[31:16];
    assign _4725 = _4724 ^ _177;
    assign _4726 = _4725 & _175;
    assign _4728 = _4726 == _1440;
    assign _4699 = _2424 == _4698;
    assign _4700 = ~ _4699;
    assign _4702 = _4693 ? _4701 : g_crc_bad_0;
    assign _4703 = _2064 ? _4702 : g_crc_bad_0;
    assign _4704 = _2433 ? g_crc_bad_0 : _4703;
    assign _4705 = _2055 ? _4704 : g_crc_bad_0;
    assign _4707 = _2384 ? _1328 : _4705;
    assign _178 = _4707;
    always @(posedge _433) begin
        if (_431)
            g_crc_bad_0 <= _1328;
        else
            g_crc_bad_0 <= _178;
    end
    assign _4701 = g_crc_bad_0 | _4700;
    assign _4718 = ~ _4701;
    assign _4717 = g_left_0 == _4640;
    assign _4719 = _4717 ? _4718 : _858;
    assign _4720 = _4693 ? _4719 : _858;
    assign _4721 = _2064 ? _4720 : _858;
    assign _4722 = _2433 ? _858 : _4721;
    assign _4723 = _2055 ? _4722 : _858;
    assign _4711 = ~ _2382;
    assign _4709 = ~ _2384;
    assign _4708 = g_rx_push_0 & _367;
    assign _4710 = _4708 & _4709;
    assign _4712 = _4710 & _4711;
    assign _179 = _4712;
    always @(posedge _433) begin
        if (_431)
            g_resid_chk_0 <= _1328;
        else
            g_resid_chk_0 <= _179;
    end
    assign _4729 = g_resid_chk_0 ? _4728 : _4723;
    assign _4731 = _2384 ? _1328 : _4729;
    assign _4733 = _2382 ? _1328 : _4731;
    assign _180 = _4733;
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
    assign _4771 = f_rx_used + _4640;
    assign _4769 = f_rx_used - _4640;
    assign _4772 = _3458 ? _4771 : _4769;
    assign _4765 = f_rx_rc - _4640;
    assign _4766 = _3472 ? _4765 : f_rx_rc;
    assign _4761 = ~ _233;
    assign _4755 = ~ f_eng_push;
    assign _4756 = _4567 & _4755;
    assign _4744 = _4567 & f_eng_push;
    assign _4743 = _4742 | _4567;
    assign _4745 = _2619 ? _4744 : _4743;
    assign _4738 = ~ _2619;
    assign _4739 = _4738 & _4567;
    assign _4746 = f_eng_wait ? _4745 : _4739;
    assign _4735 = ~ f_eng_push;
    assign _4734 = ~ f_eng_wait;
    assign _4736 = _4734 & _4735;
    assign _4737 = _233 | _4736;
    assign _4748 = _4737 ? _1328 : _4746;
    assign _183 = _4748;
    always @(posedge _433) begin
        if (_431)
            _4742 <= _1328;
        else
            _4742 <= _183;
    end
    assign _4757 = _4742 | _4756;
    assign _4754 = f_eng_wait & _2619;
    assign _4758 = _4754 & _4757;
    assign _4751 = ~ f_eng_push;
    assign _4752 = _4751 | _2619;
    assign _4563 = f_w_rx_pin[1:1];
    assign _4561 = ~ f_entry_now;
    assign _4562 = _2592 & _4561;
    assign _4564 = _4562 & _4563;
    always @(posedge _433) begin
        if (_431)
            _4567 <= _1328;
        else
            _4567 <= _4564;
    end
    assign _4749 = ~ f_eng_wait;
    assign _4750 = _4749 & _4567;
    assign _4753 = _4750 & _4752;
    assign _4759 = _4753 | _4758;
    assign _184 = _4759;
    assign _4762 = _184 & _4761;
    assign _4760 = ~ _231;
    assign _4763 = _4760 | _4762;
    assign _4774 = _4763 ? _4773 : _4766;
    always @(posedge _433) begin
        if (_431)
            _4777 <= _1464;
        else
            _4777 <= _4774;
    end
    assign f_rx_rc = _4777;
    assign _3454 = f_rx_rc == _1464;
    assign _3471 = ~ _3454;
    assign _187 = host_rx_pop;
    assign _3472 = _187 & _3471;
    assign _3457 = ~ _233;
    assign _3455 = ~ _832;
    assign _4784 = ~ _4783;
    assign _4780 = f_eng_wait | f_eng_push;
    assign _4778 = _2539 | _2542;
    assign _4779 = _2507 | _4778;
    assign _4781 = _4779 | _4780;
    assign _4785 = _4781 & _4784;
    assign f_rx_push = _4785;
    assign _3456 = f_rx_push & _3455;
    assign _3458 = _3456 & _3457;
    assign _4767 = _3458 ^ _3472;
    assign _4773 = _4767 ? _4772 : f_rx_used;
    assign _4786 = _233 ? _4766 : _4773;
    always @(posedge _433) begin
        if (_431)
            _4789 <= _1464;
        else
            _4789 <= _4786;
    end
    assign f_rx_used = _4789;
    assign _832 = f_rx_used == _831;
    assign _828 = f_rx_sr[0:0];
    assign _4860 = f_tx_sr[7:1];
    assign _4861 = { vdd,
                     _4860 };
    assign _4855 = f_tx_sr[7:4];
    assign _4856 = { _2183,
                     _4855 };
    assign _4852 = f_tx_sr[7:2];
    assign _4853 = { _2870,
                     _4852 };
    assign _4849 = f_tx_sr[7:1];
    assign _4850 = { vdd,
                     _4849 };
    assign _4847 = _2597[1:0];
    assign _4845 = _2586 == _3672;
    assign _4848 = _4845 ? _4847 : _3672;
    always @* begin
        case (_4848)
        0:
            _4858 <= _4850;
        1:
            _4858 <= _4853;
        2:
            _4858 <= _4856;
        default:
            _4858 <= _1488;
        endcase
    end
    assign _4840 = f_tx_sr[7:4];
    assign _4841 = { _2183,
                     _4840 };
    assign _4837 = f_tx_sr[7:2];
    assign _4838 = { _2870,
                     _4837 };
    assign _4834 = f_tx_sr[7:1];
    assign _4835 = { vdd,
                     _4834 };
    assign _4832 = _2596[1:0];
    assign _4830 = _2585 == _3672;
    assign _4833 = _4830 ? _4832 : _3672;
    always @* begin
        case (_4833)
        0:
            _4843 <= _4835;
        1:
            _4843 <= _4838;
        2:
            _4843 <= _4841;
        default:
            _4843 <= _1488;
        endcase
    end
    assign _4825 = f_tx_sr[7:4];
    assign _4826 = { _2183,
                     _4825 };
    assign _4822 = f_tx_sr[7:2];
    assign _4823 = { _2870,
                     _4822 };
    assign _4819 = f_tx_sr[7:1];
    assign _4820 = { vdd,
                     _4819 };
    assign _4817 = _2595[1:0];
    assign _4815 = _2584 == _3672;
    assign _4818 = _4815 ? _4817 : _3672;
    always @* begin
        case (_4818)
        0:
            _4828 <= _4820;
        1:
            _4828 <= _4823;
        2:
            _4828 <= _4826;
        default:
            _4828 <= _1488;
        endcase
    end
    assign _4810 = f_tx_sr[7:4];
    assign _4811 = { _2183,
                     _4810 };
    assign _4807 = f_tx_sr[7:2];
    assign _4808 = { _2870,
                     _4807 };
    assign _4804 = f_tx_sr[7:1];
    assign _4805 = { vdd,
                     _4804 };
    assign _4802 = _2594[1:0];
    assign _4800 = _2583 == _3672;
    assign _4803 = _4800 ? _4802 : _3672;
    always @* begin
        case (_4803)
        0:
            _4813 <= _4805;
        1:
            _4813 <= _4808;
        2:
            _4813 <= _4811;
        default:
            _4813 <= _1488;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _4859 <= _4813;
        1:
            _4859 <= _4828;
        2:
            _4859 <= _4843;
        default:
            _4859 <= _4858;
        endcase
    end
    assign _4862 = f_entry_now ? _4861 : _4859;
    assign _4797 = _4380[7:7];
    assign _4796 = _4380[6:6];
    assign _4795 = _4380[5:5];
    assign _4794 = _4380[4:4];
    assign _4793 = _4380[3:3];
    assign _4792 = _4380[2:2];
    assign _4791 = _4380[1:1];
    assign _4790 = _4380[0:0];
    assign _4798 = { _4790,
                     _4791,
                     _4792,
                     _4793,
                     _4794,
                     _4795,
                     _4796,
                     _4797 };
    assign _4380 = f_tx_empty ? _1488 : _4378;
    always @* begin
        case (f_a_tx_op)
        0:
            _4863 <= f_tx_sr;
        1:
            _4863 <= _4380;
        2:
            _4863 <= _4798;
        default:
            _4863 <= _4862;
        endcase
    end
    assign _4864 = f_act_en ? _4863 : f_tx_sr;
    assign _190 = _4864;
    always @(posedge _433) begin
        if (_431)
            f_tx_sr <= _1490;
        else
            f_tx_sr <= _190;
    end
    assign _824 = f_tx_sr[0:0];
    assign _192 = host_cnt_b;
    assign _4875 = _818 + _2532;
    assign _194 = host_cnt_a;
    assign _196 = host_cnt_updown;
    assign _4876 = _196 ? _4875 : _194;
    assign _4873 = _818 - _2532;
    assign _4870 = _562[30:29];
    assign _4868 = _963[99:98];
    assign _4867 = _957[99:98];
    assign _4866 = _951[99:98];
    assign _4865 = _471[99:98];
    always @* begin
        case (f_winner)
        0:
            _4869 <= _4865;
        1:
            _4869 <= _4866;
        2:
            _4869 <= _4867;
        default:
            _4869 <= _4868;
        endcase
    end
    assign _4871 = f_entry_now ? _4870 : _4869;
    always @* begin
        case (_4871)
        0:
            _4877 <= _818;
        1:
            _4877 <= _4873;
        2:
            _4877 <= _4876;
        default:
            _4877 <= _192;
        endcase
    end
    assign _4878 = f_act_en ? _4877 : _818;
    assign _197 = _4878;
    always @(posedge _433) begin
        if (_431)
            _818 <= _1490;
        else
            _818 <= _197;
    end
    assign _820 = _818 == _1490;
    assign f_tx_head_mark = _4377[8:8];
    assign _6374 = _411 + _4640;
    assign _6372 = _411 - _4640;
    assign _6375 = _4183 ? _6374 : _6372;
    assign _2509 = _411 == _831;
    assign _4182 = ~ _2509;
    assign _4179 = ~ _409;
    assign _199 = host_tx_push;
    assign _4180 = _199 & _4179;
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
    assign _6361 = ~ _401;
    assign _6362 = _405 & _6361;
    assign _6363 = _6362 | _2102;
    assign _6366 = _6363 ? _1481 : _1482;
    assign _6354 = ~ _2124;
    assign _6355 = _2116 & _6354;
    assign _6356 = _855 | _6355;
    assign _6357 = _6356 | _6346;
    assign _6359 = _6357 ? _1482 : _6353;
    assign _6340 = g_run_0 + _2434;
    assign _6337 = g_run_0 + _2434;
    assign _6333 = vdd == g_last_0;
    assign _6331 = g_run_0 == _1336;
    assign _6332 = ~ _6331;
    assign _6334 = _6332 & _6333;
    assign _6338 = _6334 ? _6337 : _2434;
    assign _6329 = _381 == _1482;
    assign _6341 = _6329 ? _6340 : _6338;
    assign _6342 = _6341 == _207;
    assign _6323 = g_run_0 + _2434;
    assign _6319 = gnd == g_last_0;
    assign _6317 = g_run_0 == _1336;
    assign _6318 = ~ _6317;
    assign _6320 = _6318 & _6319;
    assign _6324 = _6320 ? _6323 : _2434;
    assign _6315 = _381 == _1482;
    assign _6326 = _6315 ? _1336 : _6324;
    assign _6327 = _6326 == _207;
    assign _6343 = _2424 ? _6342 : _6327;
    assign _6344 = _2058 & _6343;
    assign _6345 = ~ _6344;
    assign _6311 = g_left_0 == _4640;
    assign _6309 = g_left_0 == _1464;
    assign _6312 = _4693 ? _6311 : _6309;
    assign _6304 = g_cnt_0 + _6500;
    assign _6305 = _6304 == _2077;
    assign _6302 = g_cnt_0 == _2077;
    assign _6306 = _2079 ? _6305 : _6302;
    assign _6300 = ~ _2433;
    assign _6301 = _2055 & _6300;
    assign _6307 = _6301 & _6306;
    assign _6313 = _6307 & _6312;
    assign _6346 = _6313 & _6345;
    assign _6348 = _6346 ? _2870 : _6299;
    assign _6350 = _2433 ? _3672 : _6348;
    assign _6296 = _2124 ? _6294 : _2870;
    assign _6290 = _1898 & _1896;
    assign _6292 = _6290 ? _1482 : g_mode_0;
    assign _6294 = _2104 ? _1482 : _6292;
    assign _6297 = _2116 ? _6296 : _6294;
    assign _4909 = _2124 ? _4908 : _4881;
    assign _4910 = _2116 ? _4909 : _4881;
    assign _200 = _4910;
    always @(posedge _433) begin
        if (_431)
            _4881 <= _1328;
        else
            _4881 <= _200;
    end
    assign _4922 = ~ _4908;
    assign _4920 = ~ f_lane0_out;
    assign _4921 = _4908 ? f_lane0_out : _4920;
    always @* begin
        case (_399)
        0:
            _4923 <= _4908;
        1:
            _4923 <= _4921;
        2:
            _4923 <= _4922;
        default:
            _4923 <= _4908;
        endcase
    end
    assign _4924 = _2124 ? _4923 : _2718;
    assign _4925 = _2116 ? _4924 : f_lane0_out;
    assign _4917 = ~ _2115;
    assign _4914 = _399 == _1482;
    assign _4911 = ~ _405;
    assign _4912 = _1876 & _4911;
    assign _4915 = _4912 & _4914;
    assign _4916 = _4915 & _2054;
    assign _4918 = _4916 & _4917;
    assign _4926 = _4918 ? _4881 : _4925;
    assign _4928 = _2399 ? _2718 : _4926;
    assign _4930 = _2099 ? _2718 : _4928;
    assign _4932 = _2384 ? _2718 : _4930;
    assign _4934 = _2382 ? _2718 : _4932;
    assign _201 = _4934;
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
    assign _6281 = ~ g_hoff_0;
    assign _6278 = _1898 & _1896;
    assign _6279 = _6278 & _1900;
    assign _6280 = _6279 ? _1940 : g_hoff_0;
    assign _2006 = _1990 < g_ph_0;
    assign _2007 = ~ _2006;
    assign _1947 = g_ph_0 - _6500;
    assign _6264 = g_ph_0 + _6500;
    assign _6265 = _2010 ? _6264 : g_ph_0;
    assign _6266 = _2004 ? _1947 : _6265;
    assign _6268 = _1903 ? _1440 : _6266;
    assign _6270 = _6268 + _6500;
    assign _4966 = _4962 == _1395;
    assign _4958 = { gnd,
                     _395 };
    always @(posedge _433) begin
        if (_431)
            _4961 <= _1395;
        else
            _4961 <= _4958;
    end
    assign _4953 = 17'b00000000000000001;
    assign _4952 = { gnd,
                     _395 };
    assign _4954 = _4952 - _4953;
    always @(posedge _433) begin
        if (_431)
            _4957 <= _1395;
        else
            _4957 <= _4954;
    end
    assign _203 = host_lane0_div_frac;
    assign _4970 = { gnd,
                     _203 };
    assign _4972 = _4971[7:0];
    assign _4973 = _4968 ? _4972 : _4943;
    assign _4974 = _4940 ? _4973 : _4943;
    assign _4976 = _2384 ? _1490 : _4974;
    assign _204 = _4976;
    always @(posedge _433) begin
        if (_431)
            _4943 <= _1490;
        else
            _4943 <= _204;
    end
    assign _4969 = { gnd,
                     _4943 };
    assign _4971 = _4969 + _4970;
    assign _4977 = _4971[8:8];
    assign _4978 = _4968 ? _4977 : g_extra;
    assign _4979 = _4940 ? _4978 : g_extra;
    assign _4981 = _2384 ? _1328 : _4979;
    assign _205 = _4981;
    always @(posedge _433) begin
        if (_431)
            g_extra <= _1328;
        else
            g_extra <= _205;
    end
    assign _4962 = g_extra ? _4961 : _4957;
    assign _4948 = { gnd,
                     g_ph_0 };
    assign _4963 = _4948 == _4962;
    assign _4946 = ~ _2010;
    assign _4945 = ~ _2004;
    assign _4947 = _4945 & _4946;
    assign _4964 = _4947 & _4963;
    assign _4967 = _1903 ? _4966 : _4964;
    assign _4944 = ~ _401;
    assign _4968 = _4944 & _4967;
    assign _6272 = _4968 ? _1440 : _6270;
    assign _4939 = ~ _401;
    assign _6261 = ~ _2166;
    assign _6254 = _2285 ? _2718 : _2280;
    assign _2691 = ~ _2690;
    assign _2684 = g_bitpos_0 == _1336;
    assign _207 = host_lane0_stuff_len;
    assign _6243 = g_run_0 + _2434;
    assign _6244 = _2424 ? _6243 : _1336;
    assign _6239 = g_run_0 + _2434;
    assign _6235 = _2424 == g_last_0;
    assign _6233 = g_run_0 == _1336;
    assign _6234 = ~ _6233;
    assign _6236 = _6234 & _6235;
    assign _6240 = _6236 ? _6239 : _2434;
    assign _6231 = _381 == _1482;
    assign _6245 = _6231 ? _6244 : _6240;
    assign _6246 = _2433 ? _6229 : _6245;
    assign _6225 = g_run_0 + _2434;
    assign _6226 = _4908 ? _6225 : _1336;
    assign _6221 = g_run_0 + _2434;
    assign _6217 = _4908 == g_last_0;
    assign _6215 = g_run_0 == _1336;
    assign _6216 = ~ _6215;
    assign _6218 = _6216 & _6217;
    assign _6222 = _6218 ? _6221 : _2434;
    assign _6213 = _381 == _1482;
    assign _6227 = _6213 ? _6226 : _6222;
    assign _4997 = _4996 ? _4994 : g_lim;
    assign _4998 = g_len_cap ? _4997 : g_lim;
    assign _208 = _4998;
    always @(posedge _433) begin
        if (_431)
            g_lim <= _1490;
        else
            g_lim <= _208;
    end
    assign _2076 = { _1490,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _4671 = g_sr[14:0];
    assign _4672 = { _4671,
                     _2424 };
    assign _4999 = _2064 ? _4672 : g_sr;
    assign _5000 = _2433 ? g_sr : _4999;
    assign _5001 = _2055 ? _5000 : g_sr;
    assign _5003 = _2384 ? _1440 : _5001;
    assign _211 = _5003;
    always @(posedge _433) begin
        if (_431)
            g_sr <= _1440;
        else
            g_sr <= _211;
    end
    assign _4989 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4990 = _213 < _4989;
    assign _4991 = _4990 ? _213 : _4989;
    assign _4993 = { _1328,
                     _4991,
                     _1336 };
    assign _215 = host_lane0_skip;
    assign _4987 = { _3672,
                     _215 };
    assign _4994 = _4987 + _4993;
    assign _4995 = { _1490,
                     _4994 };
    assign _4996 = _4995 < _210;
    assign _5024 = _4996 ? _2718 : g_len_known;
    assign _5010 = g_cnt_0[5:0];
    assign _5011 = _5010 == _365;
    assign _5006 = g_cnt_0[15:6];
    assign _5008 = _5006 == _1340;
    assign _5004 = ~ _367;
    assign _217 = host_lane0_len_en;
    assign _5005 = _217 & _5004;
    assign _5009 = _5005 & _5008;
    assign _5012 = _5009 & _5011;
    assign _5014 = _5012 ? _2718 : g_len_cap;
    assign _5015 = _2079 ? _5014 : g_len_cap;
    assign _5016 = _2064 ? _5015 : g_len_cap;
    assign _5017 = _2433 ? g_len_cap : _5016;
    assign _5018 = _2055 ? _5017 : g_len_cap;
    assign _5020 = g_len_cap ? _1328 : _5018;
    assign _5022 = _2384 ? _1328 : _5020;
    assign _218 = _5022;
    always @(posedge _433) begin
        if (_431)
            g_len_cap <= _1328;
        else
            g_len_cap <= _218;
    end
    assign _5025 = g_len_cap ? _5024 : g_len_known;
    assign _5027 = _2384 ? _1328 : _5025;
    assign _219 = _5027;
    always @(posedge _433) begin
        if (_431)
            g_len_known <= _1328;
        else
            g_len_known <= _219;
    end
    assign _2077 = g_len_known ? _2076 : _210;
    assign _6205 = g_cnt_0 + _6500;
    assign _6206 = _2079 ? _6205 : _6203;
    assign _6207 = _2064 ? _6206 : _6203;
    assign _6180 = _2433 ? _6179 : _2424;
    assign _4905 = _4897[7:7];
    assign _4904 = _4897[6:6];
    assign _4903 = _4897[5:5];
    assign _4902 = _4897[4:4];
    assign _4901 = _4897[3:3];
    assign _4900 = _4897[2:2];
    assign _4899 = _4897[1:1];
    assign _4895 = _4887[7:7];
    assign _4894 = _4887[6:6];
    assign _4893 = _4887[5:5];
    assign _4892 = _4887[4:4];
    assign _4891 = _4887[3:3];
    assign _4890 = _4887[2:2];
    assign _4889 = _4887[1:1];
    assign _5031 = _2285 ? _2378 : _5030;
    assign _220 = _5031;
    always @(posedge _433) begin
        if (_431)
            _5030 <= _1490;
        else
            _5030 <= _220;
    end
    assign _221 = _5030;
    assign _4374 = _4186 == _3664;
    assign _4375 = _4183 & _4374;
    assign _4372 = 9'b000000000;
    always @(posedge _433) begin
        if (_431)
            _4376 <= _4372;
        else
            if (_4375)
                _4376 <= _4176;
    end
    assign _4368 = _4186 == _3658;
    assign _4369 = _4183 & _4368;
    always @(posedge _433) begin
        if (_431)
            _4370 <= _4372;
        else
            if (_4369)
                _4370 <= _4176;
    end
    assign _4362 = _4186 == _3652;
    assign _4363 = _4183 & _4362;
    always @(posedge _433) begin
        if (_431)
            _4364 <= _4372;
        else
            if (_4363)
                _4364 <= _4176;
    end
    assign _4356 = _4186 == _3646;
    assign _4357 = _4183 & _4356;
    always @(posedge _433) begin
        if (_431)
            _4358 <= _4372;
        else
            if (_4357)
                _4358 <= _4176;
    end
    assign _4350 = _4186 == _3640;
    assign _4351 = _4183 & _4350;
    always @(posedge _433) begin
        if (_431)
            _4352 <= _4372;
        else
            if (_4351)
                _4352 <= _4176;
    end
    assign _4344 = _4186 == _3634;
    assign _4345 = _4183 & _4344;
    always @(posedge _433) begin
        if (_431)
            _4346 <= _4372;
        else
            if (_4345)
                _4346 <= _4176;
    end
    assign _4338 = _4186 == _3628;
    assign _4339 = _4183 & _4338;
    always @(posedge _433) begin
        if (_431)
            _4340 <= _4372;
        else
            if (_4339)
                _4340 <= _4176;
    end
    assign _4332 = _4186 == _3622;
    assign _4333 = _4183 & _4332;
    always @(posedge _433) begin
        if (_431)
            _4334 <= _4372;
        else
            if (_4333)
                _4334 <= _4176;
    end
    assign _4326 = _4186 == _3616;
    assign _4327 = _4183 & _4326;
    always @(posedge _433) begin
        if (_431)
            _4328 <= _4372;
        else
            if (_4327)
                _4328 <= _4176;
    end
    assign _4320 = _4186 == _3610;
    assign _4321 = _4183 & _4320;
    always @(posedge _433) begin
        if (_431)
            _4322 <= _4372;
        else
            if (_4321)
                _4322 <= _4176;
    end
    assign _4314 = _4186 == _3604;
    assign _4315 = _4183 & _4314;
    always @(posedge _433) begin
        if (_431)
            _4316 <= _4372;
        else
            if (_4315)
                _4316 <= _4176;
    end
    assign _4308 = _4186 == _3598;
    assign _4309 = _4183 & _4308;
    always @(posedge _433) begin
        if (_431)
            _4310 <= _4372;
        else
            if (_4309)
                _4310 <= _4176;
    end
    assign _4302 = _4186 == _3592;
    assign _4303 = _4183 & _4302;
    always @(posedge _433) begin
        if (_431)
            _4304 <= _4372;
        else
            if (_4303)
                _4304 <= _4176;
    end
    assign _4296 = _4186 == _3586;
    assign _4297 = _4183 & _4296;
    always @(posedge _433) begin
        if (_431)
            _4298 <= _4372;
        else
            if (_4297)
                _4298 <= _4176;
    end
    assign _4290 = _4186 == _3580;
    assign _4291 = _4183 & _4290;
    always @(posedge _433) begin
        if (_431)
            _4292 <= _4372;
        else
            if (_4291)
                _4292 <= _4176;
    end
    assign _4284 = _4186 == _3574;
    assign _4285 = _4183 & _4284;
    always @(posedge _433) begin
        if (_431)
            _4286 <= _4372;
        else
            if (_4285)
                _4286 <= _4176;
    end
    assign _4278 = _4186 == _3568;
    assign _4279 = _4183 & _4278;
    always @(posedge _433) begin
        if (_431)
            _4280 <= _4372;
        else
            if (_4279)
                _4280 <= _4176;
    end
    assign _4272 = _4186 == _3562;
    assign _4273 = _4183 & _4272;
    always @(posedge _433) begin
        if (_431)
            _4274 <= _4372;
        else
            if (_4273)
                _4274 <= _4176;
    end
    assign _4266 = _4186 == _3556;
    assign _4267 = _4183 & _4266;
    always @(posedge _433) begin
        if (_431)
            _4268 <= _4372;
        else
            if (_4267)
                _4268 <= _4176;
    end
    assign _4260 = _4186 == _3550;
    assign _4261 = _4183 & _4260;
    always @(posedge _433) begin
        if (_431)
            _4262 <= _4372;
        else
            if (_4261)
                _4262 <= _4176;
    end
    assign _4254 = _4186 == _3544;
    assign _4255 = _4183 & _4254;
    always @(posedge _433) begin
        if (_431)
            _4256 <= _4372;
        else
            if (_4255)
                _4256 <= _4176;
    end
    assign _4248 = _4186 == _3538;
    assign _4249 = _4183 & _4248;
    always @(posedge _433) begin
        if (_431)
            _4250 <= _4372;
        else
            if (_4249)
                _4250 <= _4176;
    end
    assign _4242 = _4186 == _3532;
    assign _4243 = _4183 & _4242;
    always @(posedge _433) begin
        if (_431)
            _4244 <= _4372;
        else
            if (_4243)
                _4244 <= _4176;
    end
    assign _4236 = _4186 == _3526;
    assign _4237 = _4183 & _4236;
    always @(posedge _433) begin
        if (_431)
            _4238 <= _4372;
        else
            if (_4237)
                _4238 <= _4176;
    end
    assign _4230 = _4186 == _3520;
    assign _4231 = _4183 & _4230;
    always @(posedge _433) begin
        if (_431)
            _4232 <= _4372;
        else
            if (_4231)
                _4232 <= _4176;
    end
    assign _4224 = _4186 == _3514;
    assign _4225 = _4183 & _4224;
    always @(posedge _433) begin
        if (_431)
            _4226 <= _4372;
        else
            if (_4225)
                _4226 <= _4176;
    end
    assign _4218 = _4186 == _3508;
    assign _4219 = _4183 & _4218;
    always @(posedge _433) begin
        if (_431)
            _4220 <= _4372;
        else
            if (_4219)
                _4220 <= _4176;
    end
    assign _4212 = _4186 == _3502;
    assign _4213 = _4183 & _4212;
    always @(posedge _433) begin
        if (_431)
            _4214 <= _4372;
        else
            if (_4213)
                _4214 <= _4176;
    end
    assign _4206 = _4186 == _3496;
    assign _4207 = _4183 & _4206;
    always @(posedge _433) begin
        if (_431)
            _4208 <= _4372;
        else
            if (_4207)
                _4208 <= _4176;
    end
    assign _4200 = _4186 == _3490;
    assign _4201 = _4183 & _4200;
    always @(posedge _433) begin
        if (_431)
            _4202 <= _4372;
        else
            if (_4201)
                _4202 <= _4176;
    end
    assign _4194 = _4186 == _2883;
    assign _4195 = _4183 & _4194;
    always @(posedge _433) begin
        if (_431)
            _4196 <= _4372;
        else
            if (_4195)
                _4196 <= _4176;
    end
    assign _5033 = _4186 + _2883;
    assign _5034 = _4183 ? _5033 : _4186;
    assign _222 = _5034;
    always @(posedge _433) begin
        if (_431)
            _4186 <= _2881;
        else
            _4186 <= _222;
    end
    assign _4188 = _4186 == _2881;
    assign _4189 = _4183 & _4188;
    assign _5042 = _5041 ? g_byte : _5039;
    assign _5040 = _5036 ? g_byte : _5039;
    assign _5043 = _2546 ? _5042 : _5040;
    assign _223 = _5043;
    always @(posedge _433) begin
        if (_431)
            _5039 <= _1490;
        else
            _5039 <= _223;
    end
    assign _5536 = _2539 ? _5039 : g_byte;
    assign _5051 = _5050 ? f_eng_d : _5048;
    assign _5049 = _5045 ? f_eng_d : _5048;
    assign _5052 = _2619 ? _5051 : _5049;
    assign _5053 = _233 ? _5048 : _5052;
    assign _224 = _5053;
    always @(posedge _433) begin
        if (_431)
            _5048 <= _1490;
        else
            _5048 <= _224;
    end
    assign _4162 = f_rx_sr[0:0];
    assign _4164 = { _4162,
                     _1477 };
    assign _4160 = f_rx_sr[7:7];
    assign _4161 = { _1477,
                     _4160 };
    assign _4165 = f_rx_msb ? _4164 : _4161;
    assign _4155 = f_rx_sr[1:0];
    assign _4157 = { _4155,
                     _1464 };
    assign _4153 = f_rx_sr[7:6];
    assign _4154 = { _1464,
                     _4153 };
    assign _4158 = f_rx_msb ? _4157 : _4154;
    assign _4148 = f_rx_sr[2:0];
    assign _4150 = { _4148,
                     _2881 };
    assign _4146 = f_rx_sr[7:5];
    assign _4147 = { _2881,
                     _4146 };
    assign _4151 = f_rx_msb ? _4150 : _4147;
    assign _4141 = f_rx_sr[3:0];
    assign _4143 = { _4141,
                     _2259 };
    assign _4139 = f_rx_sr[7:4];
    assign _4140 = { _2259,
                     _4139 };
    assign _4144 = f_rx_msb ? _4143 : _4140;
    assign _4134 = f_rx_sr[4:0];
    assign _4136 = { _4134,
                     _1336 };
    assign _4132 = f_rx_sr[7:3];
    assign _4133 = { _1336,
                     _4132 };
    assign _4137 = f_rx_msb ? _4136 : _4133;
    assign _4127 = f_rx_sr[5:0];
    assign _4129 = { _4127,
                     _3672 };
    assign _4125 = f_rx_sr[7:2];
    assign _4126 = { _3672,
                     _4125 };
    assign _4130 = f_rx_msb ? _4129 : _4126;
    assign _4120 = f_rx_sr[6:0];
    assign _4122 = { _4120,
                     _1328 };
    assign _4118 = f_rx_sr[7:1];
    assign _4119 = { _1328,
                     _4118 };
    assign _4123 = f_rx_msb ? _4122 : _4119;
    assign _5057 = f_a_rx_op == _1482;
    assign _5059 = _5057 ? _2718 : f_rx_msb;
    assign _5055 = f_a_rx_op == _1481;
    assign _5061 = _5055 ? _1328 : _5059;
    assign _5062 = f_act_en ? _5061 : f_rx_msb;
    assign _225 = _5062;
    always @(posedge _433) begin
        if (_431)
            f_rx_msb <= _1328;
        else
            f_rx_msb <= _225;
    end
    assign _4116 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4111 = _2219 - f_rx_n;
    assign _4112 = _4111[2:0];
    always @* begin
        case (_4112)
        0:
            _4166 <= _4116;
        1:
            _4166 <= _4123;
        2:
            _4166 <= _4130;
        3:
            _4166 <= _4137;
        4:
            _4166 <= _4144;
        5:
            _4166 <= _4151;
        6:
            _4166 <= _4158;
        default:
            _4166 <= _4165;
        endcase
    end
    assign _5374 = _5367[3:0];
    assign _5373 = f_rx_sr[3:0];
    assign _5375 = { _5373,
                     _5374 };
    assign _5371 = _5367[1:0];
    assign _5370 = f_rx_sr[5:0];
    assign _5372 = { _5370,
                     _5371 };
    assign _5360 = _228[4:3];
    assign _5358 = _2597 == _5063;
    assign _5361 = _5358 ? _5360 : _3672;
    always @* begin
        case (_5361)
        0:
            _5366 <= _2532;
        1:
            _5366 <= _3807;
        2:
            _5366 <= _3808;
        default:
            _5366 <= _1488;
        endcase
    end
    assign _5355 = _5353[7:4];
    assign _5356 = { _2259,
                     _5355 };
    assign _5351 = _5349[7:2];
    assign _5352 = { _3672,
                     _5351 };
    assign _5347 = _478[7:1];
    assign _5348 = { _1328,
                     _5347 };
    assign _5345 = _2597[0:0];
    assign _5349 = _5345 ? _5348 : _478;
    assign _5344 = _2597[1:1];
    assign _5353 = _5344 ? _5352 : _5349;
    assign _5343 = _2597[2:2];
    assign _5357 = _5343 ? _5356 : _5353;
    assign _5367 = _5357 & _5366;
    assign _5368 = _5367[0:0];
    assign _5342 = f_rx_sr[6:0];
    assign _5369 = { _5342,
                     _5368 };
    assign _5340 = _228[4:3];
    assign _5338 = _2597 == _5063;
    assign _5341 = _5338 ? _5340 : _3672;
    always @* begin
        case (_5341)
        0:
            _5376 <= _5369;
        1:
            _5376 <= _5372;
        2:
            _5376 <= _5375;
        default:
            _5376 <= _5367;
        endcase
    end
    assign _5335 = _5328[3:0];
    assign _5334 = f_rx_sr[3:0];
    assign _5336 = { _5334,
                     _5335 };
    assign _5332 = _5328[1:0];
    assign _5331 = f_rx_sr[5:0];
    assign _5333 = { _5331,
                     _5332 };
    assign _5321 = _228[4:3];
    assign _5319 = _2596 == _5063;
    assign _5322 = _5319 ? _5321 : _3672;
    always @* begin
        case (_5322)
        0:
            _5327 <= _2532;
        1:
            _5327 <= _3807;
        2:
            _5327 <= _3808;
        default:
            _5327 <= _1488;
        endcase
    end
    assign _5316 = _5314[7:4];
    assign _5317 = { _2259,
                     _5316 };
    assign _5312 = _5310[7:2];
    assign _5313 = { _3672,
                     _5312 };
    assign _5308 = _478[7:1];
    assign _5309 = { _1328,
                     _5308 };
    assign _5306 = _2596[0:0];
    assign _5310 = _5306 ? _5309 : _478;
    assign _5305 = _2596[1:1];
    assign _5314 = _5305 ? _5313 : _5310;
    assign _5304 = _2596[2:2];
    assign _5318 = _5304 ? _5317 : _5314;
    assign _5328 = _5318 & _5327;
    assign _5329 = _5328[0:0];
    assign _5303 = f_rx_sr[6:0];
    assign _5330 = { _5303,
                     _5329 };
    assign _5301 = _228[4:3];
    assign _5299 = _2596 == _5063;
    assign _5302 = _5299 ? _5301 : _3672;
    always @* begin
        case (_5302)
        0:
            _5337 <= _5330;
        1:
            _5337 <= _5333;
        2:
            _5337 <= _5336;
        default:
            _5337 <= _5328;
        endcase
    end
    assign _5296 = _5289[3:0];
    assign _5295 = f_rx_sr[3:0];
    assign _5297 = { _5295,
                     _5296 };
    assign _5293 = _5289[1:0];
    assign _5292 = f_rx_sr[5:0];
    assign _5294 = { _5292,
                     _5293 };
    assign _5282 = _228[4:3];
    assign _5280 = _2595 == _5063;
    assign _5283 = _5280 ? _5282 : _3672;
    always @* begin
        case (_5283)
        0:
            _5288 <= _2532;
        1:
            _5288 <= _3807;
        2:
            _5288 <= _3808;
        default:
            _5288 <= _1488;
        endcase
    end
    assign _5277 = _5275[7:4];
    assign _5278 = { _2259,
                     _5277 };
    assign _5273 = _5271[7:2];
    assign _5274 = { _3672,
                     _5273 };
    assign _5269 = _478[7:1];
    assign _5270 = { _1328,
                     _5269 };
    assign _5267 = _2595[0:0];
    assign _5271 = _5267 ? _5270 : _478;
    assign _5266 = _2595[1:1];
    assign _5275 = _5266 ? _5274 : _5271;
    assign _5265 = _2595[2:2];
    assign _5279 = _5265 ? _5278 : _5275;
    assign _5289 = _5279 & _5288;
    assign _5290 = _5289[0:0];
    assign _5264 = f_rx_sr[6:0];
    assign _5291 = { _5264,
                     _5290 };
    assign _5262 = _228[4:3];
    assign _5260 = _2595 == _5063;
    assign _5263 = _5260 ? _5262 : _3672;
    always @* begin
        case (_5263)
        0:
            _5298 <= _5291;
        1:
            _5298 <= _5294;
        2:
            _5298 <= _5297;
        default:
            _5298 <= _5289;
        endcase
    end
    assign _5257 = _5250[3:0];
    assign _5256 = f_rx_sr[3:0];
    assign _5258 = { _5256,
                     _5257 };
    assign _5254 = _5250[1:0];
    assign _5253 = f_rx_sr[5:0];
    assign _5255 = { _5253,
                     _5254 };
    assign _5243 = _228[4:3];
    assign _5241 = _2594 == _5063;
    assign _5244 = _5241 ? _5243 : _3672;
    always @* begin
        case (_5244)
        0:
            _5249 <= _2532;
        1:
            _5249 <= _3807;
        2:
            _5249 <= _3808;
        default:
            _5249 <= _1488;
        endcase
    end
    assign _5238 = _5236[7:4];
    assign _5239 = { _2259,
                     _5238 };
    assign _5234 = _5232[7:2];
    assign _5235 = { _3672,
                     _5234 };
    assign _5230 = _478[7:1];
    assign _5231 = { _1328,
                     _5230 };
    assign _5228 = _2594[0:0];
    assign _5232 = _5228 ? _5231 : _478;
    assign _5227 = _2594[1:1];
    assign _5236 = _5227 ? _5235 : _5232;
    assign _5226 = _2594[2:2];
    assign _5240 = _5226 ? _5239 : _5236;
    assign _5250 = _5240 & _5249;
    assign _5251 = _5250[0:0];
    assign _5225 = f_rx_sr[6:0];
    assign _5252 = { _5225,
                     _5251 };
    assign _5223 = _228[4:3];
    assign _5221 = _2594 == _5063;
    assign _5224 = _5221 ? _5223 : _3672;
    always @* begin
        case (_5224)
        0:
            _5259 <= _5252;
        1:
            _5259 <= _5255;
        2:
            _5259 <= _5258;
        default:
            _5259 <= _5250;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5377 <= _5259;
        1:
            _5377 <= _5298;
        2:
            _5377 <= _5337;
        default:
            _5377 <= _5376;
        endcase
    end
    assign _5217 = f_rx_sr[7:4];
    assign _5216 = _5209[3:0];
    assign _5218 = { _5216,
                     _5217 };
    assign _5214 = f_rx_sr[7:2];
    assign _5213 = _5209[1:0];
    assign _5215 = { _5213,
                     _5214 };
    assign _5211 = f_rx_sr[7:1];
    assign _5202 = _228[4:3];
    assign _5200 = _2597 == _5063;
    assign _5203 = _5200 ? _5202 : _3672;
    always @* begin
        case (_5203)
        0:
            _5208 <= _2532;
        1:
            _5208 <= _3807;
        2:
            _5208 <= _3808;
        default:
            _5208 <= _1488;
        endcase
    end
    assign _5197 = _5195[7:4];
    assign _5198 = { _2259,
                     _5197 };
    assign _5193 = _5191[7:2];
    assign _5194 = { _3672,
                     _5193 };
    assign _5189 = _478[7:1];
    assign _5190 = { _1328,
                     _5189 };
    assign _5187 = _2597[0:0];
    assign _5191 = _5187 ? _5190 : _478;
    assign _5186 = _2597[1:1];
    assign _5195 = _5186 ? _5194 : _5191;
    assign _5185 = _2597[2:2];
    assign _5199 = _5185 ? _5198 : _5195;
    assign _5209 = _5199 & _5208;
    assign _5210 = _5209[0:0];
    assign _5212 = { _5210,
                     _5211 };
    assign _5183 = _228[4:3];
    assign _5181 = _2597 == _5063;
    assign _5184 = _5181 ? _5183 : _3672;
    always @* begin
        case (_5184)
        0:
            _5219 <= _5212;
        1:
            _5219 <= _5215;
        2:
            _5219 <= _5218;
        default:
            _5219 <= _5209;
        endcase
    end
    assign _5178 = f_rx_sr[7:4];
    assign _5177 = _5170[3:0];
    assign _5179 = { _5177,
                     _5178 };
    assign _5175 = f_rx_sr[7:2];
    assign _5174 = _5170[1:0];
    assign _5176 = { _5174,
                     _5175 };
    assign _5172 = f_rx_sr[7:1];
    assign _5163 = _228[4:3];
    assign _5161 = _2596 == _5063;
    assign _5164 = _5161 ? _5163 : _3672;
    always @* begin
        case (_5164)
        0:
            _5169 <= _2532;
        1:
            _5169 <= _3807;
        2:
            _5169 <= _3808;
        default:
            _5169 <= _1488;
        endcase
    end
    assign _5158 = _5156[7:4];
    assign _5159 = { _2259,
                     _5158 };
    assign _5154 = _5152[7:2];
    assign _5155 = { _3672,
                     _5154 };
    assign _5150 = _478[7:1];
    assign _5151 = { _1328,
                     _5150 };
    assign _5148 = _2596[0:0];
    assign _5152 = _5148 ? _5151 : _478;
    assign _5147 = _2596[1:1];
    assign _5156 = _5147 ? _5155 : _5152;
    assign _5146 = _2596[2:2];
    assign _5160 = _5146 ? _5159 : _5156;
    assign _5170 = _5160 & _5169;
    assign _5171 = _5170[0:0];
    assign _5173 = { _5171,
                     _5172 };
    assign _5144 = _228[4:3];
    assign _5142 = _2596 == _5063;
    assign _5145 = _5142 ? _5144 : _3672;
    always @* begin
        case (_5145)
        0:
            _5180 <= _5173;
        1:
            _5180 <= _5176;
        2:
            _5180 <= _5179;
        default:
            _5180 <= _5170;
        endcase
    end
    assign _5139 = f_rx_sr[7:4];
    assign _5138 = _5131[3:0];
    assign _5140 = { _5138,
                     _5139 };
    assign _5136 = f_rx_sr[7:2];
    assign _5135 = _5131[1:0];
    assign _5137 = { _5135,
                     _5136 };
    assign _5133 = f_rx_sr[7:1];
    assign _5124 = _228[4:3];
    assign _5122 = _2595 == _5063;
    assign _5125 = _5122 ? _5124 : _3672;
    always @* begin
        case (_5125)
        0:
            _5130 <= _2532;
        1:
            _5130 <= _3807;
        2:
            _5130 <= _3808;
        default:
            _5130 <= _1488;
        endcase
    end
    assign _5119 = _5117[7:4];
    assign _5120 = { _2259,
                     _5119 };
    assign _5115 = _5113[7:2];
    assign _5116 = { _3672,
                     _5115 };
    assign _5111 = _478[7:1];
    assign _5112 = { _1328,
                     _5111 };
    assign _5109 = _2595[0:0];
    assign _5113 = _5109 ? _5112 : _478;
    assign _5108 = _2595[1:1];
    assign _5117 = _5108 ? _5116 : _5113;
    assign _5107 = _2595[2:2];
    assign _5121 = _5107 ? _5120 : _5117;
    assign _5131 = _5121 & _5130;
    assign _5132 = _5131[0:0];
    assign _5134 = { _5132,
                     _5133 };
    assign _5105 = _228[4:3];
    assign _5103 = _2595 == _5063;
    assign _5106 = _5103 ? _5105 : _3672;
    always @* begin
        case (_5106)
        0:
            _5141 <= _5134;
        1:
            _5141 <= _5137;
        2:
            _5141 <= _5140;
        default:
            _5141 <= _5131;
        endcase
    end
    assign _5100 = f_rx_sr[7:4];
    assign _5099 = _5092[3:0];
    assign _5101 = { _5099,
                     _5100 };
    assign _5097 = f_rx_sr[7:2];
    assign _5096 = _5092[1:0];
    assign _5098 = { _5096,
                     _5097 };
    assign _5094 = f_rx_sr[7:1];
    assign _5085 = _228[4:3];
    assign _5083 = _2594 == _5063;
    assign _5086 = _5083 ? _5085 : _3672;
    always @* begin
        case (_5086)
        0:
            _5091 <= _2532;
        1:
            _5091 <= _3807;
        2:
            _5091 <= _3808;
        default:
            _5091 <= _1488;
        endcase
    end
    assign _5080 = _5078[7:4];
    assign _5081 = { _2259,
                     _5080 };
    assign _5076 = _5074[7:2];
    assign _5077 = { _3672,
                     _5076 };
    assign _5072 = _478[7:1];
    assign _5073 = { _1328,
                     _5072 };
    assign _5070 = _2594[0:0];
    assign _5074 = _5070 ? _5073 : _478;
    assign _5069 = _2594[1:1];
    assign _5078 = _5069 ? _5077 : _5074;
    assign _5068 = _2594[2:2];
    assign _5082 = _5068 ? _5081 : _5078;
    assign _5092 = _5082 & _5091;
    assign _5093 = _5092[0:0];
    assign _5095 = { _5093,
                     _5094 };
    assign _5066 = _228[4:3];
    assign _5064 = _2594 == _5063;
    assign _5067 = _5064 ? _5066 : _3672;
    always @* begin
        case (_5067)
        0:
            _5102 <= _5095;
        1:
            _5102 <= _5098;
        2:
            _5102 <= _5101;
        default:
            _5102 <= _5092;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5220 <= _5102;
        1:
            _5220 <= _5141;
        2:
            _5220 <= _5180;
        default:
            _5220 <= _5219;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5378 <= f_rx_sr;
        1:
            _5378 <= _5220;
        2:
            _5378 <= _5377;
        default:
            _5378 <= f_rx_sr;
        endcase
    end
    assign _5379 = f_act_en ? _5378 : f_rx_sr;
    assign _226 = _5379;
    always @(posedge _433) begin
        if (_431)
            f_rx_sr <= _1490;
        else
            f_rx_sr <= _226;
    end
    assign _4167 = f_partial ? _4166 : f_rx_sr;
    always @(posedge _433) begin
        if (_431)
            f_eng_d <= _1490;
        else
            f_eng_d <= _4167;
    end
    assign _5050 = f_eng_wait & f_eng_push;
    assign _5526 = _5050 ? f_eng_wait : _1328;
    assign _5044 = ~ f_eng_wait;
    assign _5045 = _5044 & f_eng_push;
    assign _5524 = _5045 ? _2718 : f_eng_wait;
    assign _5513 = _5511[3:0];
    assign _5504 = _228[4:3];
    assign _5502 = _2597 == _5063;
    assign _5505 = _5502 ? _5504 : _3672;
    always @* begin
        case (_5505)
        0:
            _5510 <= _2883;
        1:
            _5510 <= _3490;
        2:
            _5510 <= _3502;
        default:
            _5510 <= _3526;
        endcase
    end
    assign _5501 = { gnd,
                     f_rx_n };
    assign _5511 = _5501 + _5510;
    assign _5512 = _3526 < _5511;
    assign _5515 = _5512 ? _2219 : _5513;
    assign _5497 = _5495[3:0];
    assign _5488 = _228[4:3];
    assign _5486 = _2596 == _5063;
    assign _5489 = _5486 ? _5488 : _3672;
    always @* begin
        case (_5489)
        0:
            _5494 <= _2883;
        1:
            _5494 <= _3490;
        2:
            _5494 <= _3502;
        default:
            _5494 <= _3526;
        endcase
    end
    assign _5485 = { gnd,
                     f_rx_n };
    assign _5495 = _5485 + _5494;
    assign _5496 = _3526 < _5495;
    assign _5499 = _5496 ? _2219 : _5497;
    assign _5481 = _5479[3:0];
    assign _5472 = _228[4:3];
    assign _5470 = _2595 == _5063;
    assign _5473 = _5470 ? _5472 : _3672;
    always @* begin
        case (_5473)
        0:
            _5478 <= _2883;
        1:
            _5478 <= _3490;
        2:
            _5478 <= _3502;
        default:
            _5478 <= _3526;
        endcase
    end
    assign _5469 = { gnd,
                     f_rx_n };
    assign _5479 = _5469 + _5478;
    assign _5480 = _3526 < _5479;
    assign _5483 = _5480 ? _2219 : _5481;
    assign _5465 = _5463[3:0];
    assign _5456 = _228[4:3];
    assign _5454 = _2594 == _5063;
    assign _5457 = _5454 ? _5456 : _3672;
    always @* begin
        case (_5457)
        0:
            _5462 <= _2883;
        1:
            _5462 <= _3490;
        2:
            _5462 <= _3502;
        default:
            _5462 <= _3526;
        endcase
    end
    assign _5453 = { gnd,
                     f_rx_n };
    assign _5463 = _5453 + _5462;
    assign _5464 = _3526 < _5463;
    assign _5467 = _5464 ? _2219 : _5465;
    always @* begin
        case (f_winner)
        0:
            _5516 <= _5467;
        1:
            _5516 <= _5483;
        2:
            _5516 <= _5499;
        default:
            _5516 <= _5515;
        endcase
    end
    assign _5447 = _5445[3:0];
    assign _5438 = _228[4:3];
    assign _5436 = _2597 == _5063;
    assign _5439 = _5436 ? _5438 : _3672;
    always @* begin
        case (_5439)
        0:
            _5444 <= _2883;
        1:
            _5444 <= _3490;
        2:
            _5444 <= _3502;
        default:
            _5444 <= _3526;
        endcase
    end
    assign _5435 = { gnd,
                     f_rx_n };
    assign _5445 = _5435 + _5444;
    assign _5446 = _3526 < _5445;
    assign _5449 = _5446 ? _2219 : _5447;
    assign _5431 = _5429[3:0];
    assign _5422 = _228[4:3];
    assign _5420 = _2596 == _5063;
    assign _5423 = _5420 ? _5422 : _3672;
    always @* begin
        case (_5423)
        0:
            _5428 <= _2883;
        1:
            _5428 <= _3490;
        2:
            _5428 <= _3502;
        default:
            _5428 <= _3526;
        endcase
    end
    assign _5419 = { gnd,
                     f_rx_n };
    assign _5429 = _5419 + _5428;
    assign _5430 = _3526 < _5429;
    assign _5433 = _5430 ? _2219 : _5431;
    assign _5415 = _5413[3:0];
    assign _5406 = _228[4:3];
    assign _5404 = _2595 == _5063;
    assign _5407 = _5404 ? _5406 : _3672;
    always @* begin
        case (_5407)
        0:
            _5412 <= _2883;
        1:
            _5412 <= _3490;
        2:
            _5412 <= _3502;
        default:
            _5412 <= _3526;
        endcase
    end
    assign _5403 = { gnd,
                     f_rx_n };
    assign _5413 = _5403 + _5412;
    assign _5414 = _3526 < _5413;
    assign _5417 = _5414 ? _2219 : _5415;
    assign _5399 = _5397[3:0];
    assign _5390 = _228[4:3];
    assign _228 = host_rx_group;
    assign _5063 = _228[2:0];
    assign _5388 = _2594 == _5063;
    assign _5391 = _5388 ? _5390 : _3672;
    always @* begin
        case (_5391)
        0:
            _5396 <= _2883;
        1:
            _5396 <= _3490;
        2:
            _5396 <= _3502;
        default:
            _5396 <= _3526;
        endcase
    end
    assign _5387 = { gnd,
                     f_rx_n };
    assign _5397 = _5387 + _5396;
    assign _5398 = _3526 < _5397;
    assign _5401 = _5398 ? _2219 : _5399;
    always @* begin
        case (f_winner)
        0:
            _5450 <= _5401;
        1:
            _5450 <= _5417;
        2:
            _5450 <= _5433;
        default:
            _5450 <= _5449;
        endcase
    end
    assign _5383 = f_a_rx_op == _2870;
    assign _5385 = _5383 ? _2259 : f_rx_n;
    assign _5381 = f_a_rx_op == _1482;
    assign _5451 = _5381 ? _5450 : _5385;
    assign _5380 = f_a_rx_op == _1481;
    assign _5517 = _5380 ? _5516 : _5451;
    assign _5518 = f_act_en ? _5517 : f_rx_n;
    assign _229 = _5518;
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
    assign _5527 = _2619 ? _5526 : _5524;
    assign _231 = host_rx_commit;
    always @(posedge _433) begin
        if (_431)
            _5521 <= _1328;
        else
            _5521 <= f_viol_now;
    end
    assign _232 = _5521;
    assign _5522 = _232 & _231;
    assign _233 = _5522;
    assign _5529 = _233 ? _1328 : _5527;
    assign _234 = _5529;
    always @(posedge _433) begin
        if (_431)
            f_eng_wait <= _1328;
        else
            f_eng_wait <= _234;
    end
    assign _5535 = f_eng_wait ? _5048 : f_eng_d;
    assign _5041 = _2539 & _2542;
    assign _5533 = _5041 ? _2539 : _1328;
    assign _2540 = _339 & _351;
    assign _2541 = ~ _2540;
    assign _2542 = _1826 & _2541;
    assign _5035 = ~ _2539;
    assign _5036 = _5035 & _2542;
    assign _5531 = _5036 ? _2718 : _2539;
    assign _5534 = _2546 ? _5533 : _5531;
    assign _235 = _5534;
    always @(posedge _433) begin
        if (_431)
            _2539 <= _1328;
        else
            _2539 <= _235;
    end
    assign _2545 = _2539 | _2542;
    assign _2544 = ~ _2507;
    assign _2546 = _2544 & _2545;
    assign _5537 = _2546 ? _5536 : _5535;
    assign _5538 = _2507 ? g_byte_0 : _5537;
    assign _236 = _5538;
    assign _237 = _236;
    assign _4175 = { gnd,
                     _237 };
    assign _239 = host_tx_data;
    assign _241 = host_tx_mark;
    assign _4174 = { _241,
                     _239 };
    assign _4176 = _410 ? _4175 : _4174;
    always @(posedge _433) begin
        if (_431)
            _4190 <= _4372;
        else
            if (_4189)
                _4190 <= _4176;
    end
    assign _6085 = _4173 + _2883;
    assign _6082 = ~ f_tx_empty;
    assign _2709 = ~ _351;
    assign _2710 = _339 & _2709;
    assign _2711 = ~ _2710;
    assign _2707 = ~ _2706;
    assign _1790 = ~ _351;
    assign _6071 = ~ _349;
    assign _6072 = _351 & _6071;
    assign _6073 = _6072 | _1786;
    assign _6076 = _6073 ? _1481 : _1482;
    assign _6064 = ~ _1808;
    assign _6065 = _1800 & _6064;
    assign _6066 = _869 | _6065;
    assign _6067 = _6066 | _6056;
    assign _6069 = _6067 ? _1482 : _6063;
    assign _6050 = g_run + _2434;
    assign _6047 = g_run + _2434;
    assign _6043 = vdd == g_last;
    assign _6041 = g_run == _1336;
    assign _6042 = ~ _6041;
    assign _6044 = _6042 & _6043;
    assign _6048 = _6044 ? _6047 : _2434;
    assign _6039 = _316 == _1482;
    assign _6051 = _6039 ? _6050 : _6048;
    assign _6052 = _6051 == _255;
    assign _6033 = g_run + _2434;
    assign _6029 = gnd == g_last;
    assign _6027 = g_run == _1336;
    assign _6028 = ~ _6027;
    assign _6030 = _6028 & _6029;
    assign _6034 = _6030 ? _6033 : _2434;
    assign _6025 = _316 == _1482;
    assign _6036 = _6025 ? _1336 : _6034;
    assign _6037 = _6036 == _255;
    assign _6053 = _2485 ? _6052 : _6037;
    assign _6054 = _1742 & _6053;
    assign _6055 = ~ _6054;
    assign _6021 = g_left == _4640;
    assign _6019 = g_left == _1464;
    assign _6022 = _4617 ? _6021 : _6019;
    assign _6014 = g_cnt + _6500;
    assign _6015 = _6014 == _1761;
    assign _6012 = g_cnt == _1761;
    assign _6016 = _1763 ? _6015 : _6012;
    assign _6010 = ~ _2494;
    assign _6011 = _1739 & _6010;
    assign _6017 = _6011 & _6016;
    assign _6023 = _6017 & _6022;
    assign _6056 = _6023 & _6055;
    assign _6058 = _6056 ? _2870 : _6009;
    assign _6060 = _2494 ? _3672 : _6058;
    assign _6006 = _1808 ? _6004 : _2870;
    assign _6000 = _1579 & _1577;
    assign _6002 = _6000 ? _1482 : g_mode;
    assign _6004 = _1788 ? _1482 : _6002;
    assign _6007 = _1800 ? _6006 : _6004;
    assign _5569 = _1808 ? _5568 : _5541;
    assign _5570 = _1800 ? _5569 : _5541;
    assign _242 = _5570;
    always @(posedge _433) begin
        if (_431)
            _5541 <= _1328;
        else
            _5541 <= _242;
    end
    assign _5582 = ~ _5568;
    assign _5580 = ~ f_lane1_out;
    assign _5581 = _5568 ? f_lane1_out : _5580;
    always @* begin
        case (_345)
        0:
            _5583 <= _5568;
        1:
            _5583 <= _5581;
        2:
            _5583 <= _5582;
        default:
            _5583 <= _5568;
        endcase
    end
    assign _5584 = _1808 ? _5583 : _2718;
    assign _5585 = _1800 ? _5584 : f_lane1_out;
    assign _1796 = g_ph == _1440;
    assign _1793 = ~ _1694;
    assign _1792 = ~ _1688;
    assign _1794 = _1792 & _1793;
    assign _1797 = _1794 & _1796;
    assign _1798 = _1584 ? vdd : _1797;
    assign _1799 = _349 ? _1737 : _1798;
    assign _5577 = ~ _1799;
    assign _5574 = _345 == _1482;
    assign _5571 = ~ _351;
    assign _5572 = _1557 & _5571;
    assign _5575 = _5572 & _5574;
    assign _5576 = _5575 & _1738;
    assign _5578 = _5576 & _5577;
    assign _5586 = _5578 ? _5541 : _5585;
    assign _5588 = _2460 ? _2718 : _5586;
    assign _5590 = _1783 ? _2718 : _5588;
    assign _5592 = _2445 ? _2718 : _5590;
    assign _5594 = _2443 ? _2718 : _5592;
    assign _243 = _5594;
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
    assign _6009 = _2460 ? _3672 : _6007;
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
    assign _5996 = ~ g_hoff;
    assign _5993 = _1579 & _1577;
    assign _5994 = _5993 & _1581;
    assign _5995 = _5994 ? _1624 : g_hoff;
    assign _1690 = _1674 < g_ph;
    assign _1691 = ~ _1690;
    assign _1631 = g_ph - _6500;
    assign _5979 = g_ph + _6500;
    assign _5980 = _1694 ? _5979 : g_ph;
    assign _5981 = _1688 ? _1631 : _5980;
    assign _5983 = _1584 ? _1440 : _5981;
    assign _5985 = _5983 + _6500;
    assign _5626 = _5622 == _1395;
    assign _5618 = { gnd,
                     _343 };
    always @(posedge _433) begin
        if (_431)
            _5621 <= _1395;
        else
            _5621 <= _5618;
    end
    assign _5612 = { gnd,
                     _343 };
    assign _5614 = _5612 - _4953;
    always @(posedge _433) begin
        if (_431)
            _5617 <= _1395;
        else
            _5617 <= _5614;
    end
    assign _251 = host_lane1_div_frac;
    assign _5630 = { gnd,
                     _251 };
    assign _5632 = _5631[7:0];
    assign _5633 = _5628 ? _5632 : _5603;
    assign _5634 = _5600 ? _5633 : _5603;
    assign _5636 = _2445 ? _1490 : _5634;
    assign _252 = _5636;
    always @(posedge _433) begin
        if (_431)
            _5603 <= _1490;
        else
            _5603 <= _252;
    end
    assign _5629 = { gnd,
                     _5603 };
    assign _5631 = _5629 + _5630;
    assign _5637 = _5631[8:8];
    assign _5638 = _5628 ? _5637 : g_extra_0;
    assign _5639 = _5600 ? _5638 : g_extra_0;
    assign _5641 = _2445 ? _1328 : _5639;
    assign _253 = _5641;
    always @(posedge _433) begin
        if (_431)
            g_extra_0 <= _1328;
        else
            g_extra_0 <= _253;
    end
    assign _5622 = g_extra_0 ? _5621 : _5617;
    assign _5608 = { gnd,
                     g_ph };
    assign _5623 = _5608 == _5622;
    assign _1693 = _1668 & _1692;
    assign _1694 = _1693 & g_hoff;
    assign _5606 = ~ _1694;
    assign _5605 = ~ _1688;
    assign _5607 = _5605 & _5606;
    assign _5624 = _5607 & _5623;
    assign _5627 = _1584 ? _5626 : _5624;
    assign _5604 = ~ _349;
    assign _5628 = _5604 & _5627;
    assign _5987 = _5628 ? _1440 : _5985;
    assign _5599 = ~ _349;
    assign _5976 = ~ _1866;
    assign _2317 = f_pkt_tx_req1 | _2316;
    assign _2293 = f_pkt_tx_req0 | _2290;
    assign _2294 = ~ _2293;
    assign _5956 = f_pkt_gh & _5694;
    assign _5903 = f_pkt_wr1 ? _1328 : f_pkt_wv1;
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
    assign _5895 = g_run + _2434;
    assign _5896 = _2485 ? _5895 : _1336;
    assign _5891 = g_run + _2434;
    assign _5887 = _2485 == g_last;
    assign _5885 = g_run == _1336;
    assign _5886 = ~ _5885;
    assign _5888 = _5886 & _5887;
    assign _5892 = _5888 ? _5891 : _2434;
    assign _5883 = _316 == _1482;
    assign _5897 = _5883 ? _5896 : _5892;
    assign _5898 = _2494 ? _5881 : _5897;
    assign _5877 = g_run + _2434;
    assign _5878 = _5568 ? _5877 : _1336;
    assign _5873 = g_run + _2434;
    assign _5869 = _5568 == g_last;
    assign _5867 = g_run == _1336;
    assign _5868 = ~ _5867;
    assign _5870 = _5868 & _5869;
    assign _5874 = _5870 ? _5873 : _2434;
    assign _5865 = _316 == _1482;
    assign _5879 = _5865 ? _5878 : _5874;
    assign _5657 = _5656 ? _5654 : g_lim_0;
    assign _5658 = g_len_cap_0 ? _5657 : g_lim_0;
    assign _256 = _5658;
    always @(posedge _433) begin
        if (_431)
            g_lim_0 <= _1490;
        else
            g_lim_0 <= _256;
    end
    assign _1760 = { _1490,
                     g_lim_0 };
    assign _258 = host_lane1_frame_bits;
    assign _4595 = g_sr_0[14:0];
    assign _4596 = { _4595,
                     _2485 };
    assign _5659 = _1748 ? _4596 : g_sr_0;
    assign _5660 = _2494 ? g_sr_0 : _5659;
    assign _5661 = _1739 ? _5660 : g_sr_0;
    assign _5663 = _2445 ? _1440 : _5661;
    assign _259 = _5663;
    always @(posedge _433) begin
        if (_431)
            g_sr_0 <= _1440;
        else
            g_sr_0 <= _259;
    end
    assign _5649 = g_sr_0[3:0];
    assign _261 = host_lane1_len_max;
    assign _5650 = _261 < _5649;
    assign _5651 = _5650 ? _261 : _5649;
    assign _5653 = { _1328,
                     _5651,
                     _1336 };
    assign _263 = host_lane1_skip;
    assign _5647 = { _3672,
                     _263 };
    assign _5654 = _5647 + _5653;
    assign _5655 = { _1490,
                     _5654 };
    assign _5656 = _5655 < _258;
    assign _5684 = _5656 ? _2718 : g_len_known_0;
    assign _5670 = g_cnt[5:0];
    assign _5671 = _5670 == _300;
    assign _5666 = g_cnt[15:6];
    assign _5668 = _5666 == _1340;
    assign _5664 = ~ _302;
    assign _265 = host_lane1_len_en;
    assign _5665 = _265 & _5664;
    assign _5669 = _5665 & _5668;
    assign _5672 = _5669 & _5671;
    assign _5674 = _5672 ? _2718 : g_len_cap_0;
    assign _5675 = _1763 ? _5674 : g_len_cap_0;
    assign _5676 = _1748 ? _5675 : g_len_cap_0;
    assign _5677 = _2494 ? g_len_cap_0 : _5676;
    assign _5678 = _1739 ? _5677 : g_len_cap_0;
    assign _5680 = g_len_cap_0 ? _1328 : _5678;
    assign _5682 = _2445 ? _1328 : _5680;
    assign _266 = _5682;
    always @(posedge _433) begin
        if (_431)
            g_len_cap_0 <= _1328;
        else
            g_len_cap_0 <= _266;
    end
    assign _5685 = g_len_cap_0 ? _5684 : g_len_known_0;
    assign _5687 = _2445 ? _1328 : _5685;
    assign _267 = _5687;
    always @(posedge _433) begin
        if (_431)
            g_len_known_0 <= _1328;
        else
            g_len_known_0 <= _267;
    end
    assign _1761 = g_len_known_0 ? _1760 : _258;
    assign _5857 = g_cnt + _6500;
    assign _5858 = _1763 ? _5857 : _5855;
    assign _5859 = _1748 ? _5858 : _5855;
    assign _5832 = _2494 ? _5831 : _2485;
    assign _5565 = _5557[7:7];
    assign _5564 = _5557[6:6];
    assign _5563 = _5557[5:5];
    assign _5562 = _5557[4:4];
    assign _5561 = _5557[3:3];
    assign _5560 = _5557[2:2];
    assign _5559 = _5557[1:1];
    assign _5555 = _5547[7:7];
    assign _5554 = _5547[6:6];
    assign _5553 = _5547[5:5];
    assign _5552 = _5547[4:4];
    assign _5551 = _5547[3:3];
    assign _5550 = _5547[2:2];
    assign _5549 = _5547[1:1];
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
    assign _5688 = f_pkt_addr0[11:0];
    assign _5689 = f_pkt_acc0 ? _5688 : f_pkt_wa0;
    assign _268 = _5689;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wa0 <= _1497;
        else
            f_pkt_wa0 <= _268;
    end
    assign _2336 = f_pkt_tx_req0 ? _2335 : f_pkt_wa0;
    assign _2332 = f_pkt_addr1[11:0];
    assign _5690 = f_pkt_addr1[11:0];
    assign _5691 = f_pkt_acc1 ? _5690 : f_pkt_wa1;
    assign _269 = _5691;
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
    assign _5695 = ~ _5694;
    assign _5696 = f_pkt_gh & _5695;
    assign _272 = _5696;
    always @(posedge _433) begin
        if (_431)
            _2355 <= _1328;
        else
            _2355 <= _272;
    end
    assign _5723 = _1848 == _1482;
    assign _5724 = f_rmw_go & _5723;
    assign _274 = host_pkt_we;
    assign _5697 = _1548 ? _274 : _5694;
    assign _275 = _5697;
    always @(posedge _433) begin
        if (_431)
            _5694 <= _1328;
        else
            _5694 <= _275;
    end
    assign _5720 = ~ _5694;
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
    assign _5704 = 12'b000000000001;
    assign _5705 = _1856 + _5704;
    assign _5702 = _1856 + _5704;
    assign _5700 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5703 = _5700 ? _5702 : _1856;
    assign _5706 = f_pkt_acc1 ? _5705 : _5703;
    assign _5708 = _5699 ? _1497 : _5706;
    assign _280 = _5708;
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
    assign _5716 = _5699 ? _2718 : _2300;
    assign _5718 = _5714 ? _1328 : _5716;
    assign _281 = _5718;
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
    assign _5721 = f_pkt_gh & _5720;
    assign _5725 = _5721 | _5724;
    assign _5727 = _5725 ? _1328 : _2328;
    assign _5729 = _1548 ? _2718 : _5727;
    assign _5731 = f_spec_we ? _1328 : _5729;
    assign _282 = _5731;
    always @(posedge _433) begin
        if (_431)
            _2328 <= _1328;
        else
            _2328 <= _282;
    end
    assign _5732 = _2328 | _2355;
    assign _283 = _5732;
    assign _1543 = _283 | _1542;
    assign _1544 = _285 & _1543;
    assign _1545 = ~ _1544;
    assign _285 = host_pkt_req;
    assign _1546 = _285 & _1545;
    assign _1548 = _1546 & _1547;
    assign _5733 = _1548 ? _271 : _2180;
    assign _286 = _5733;
    always @(posedge _433) begin
        if (_431)
            _2180 <= _1497;
        else
            _2180 <= _286;
    end
    assign _2334 = f_pkt_g1 ? _2333 : _2180;
    assign _2337 = f_pkt_g0 ? _2336 : _2334;
    assign _2338 = f_rmw_go ? _2181 : _2337;
    assign _5734 = _2338[3:0];
    assign _287 = _5734;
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
    assign _5738 = _2311 ? _2378 : _5737;
    assign _288 = _5738;
    always @(posedge _433) begin
        if (_431)
            _5737 <= _1490;
        else
            _5737 <= _288;
    end
    assign _289 = _5737;
    assign _5542 = ~ _351;
    assign _5543 = _339 & _5542;
    assign _5544 = _5543 ? _289 : _4378;
    assign _290 = _2306;
    assign _2705 = ~ _290;
    assign _2703 = ~ _351;
    assign _2704 = _339 & _2703;
    assign _2706 = _2704 ? _2705 : f_tx_empty;
    assign _5546 = _2706 ? _1488 : _5544;
    assign _5745 = g_byte[7:1];
    assign _5746 = { _2485,
                     _5745 };
    assign _5743 = g_byte[6:0];
    assign _5744 = { _5743,
                     _2485 };
    assign _5747 = _293 ? _5746 : _5744;
    assign _5748 = _1772 ? _5747 : _5742;
    assign _5749 = _1763 ? _5748 : _5742;
    assign _5750 = _1748 ? _5749 : _5742;
    assign _5751 = _2494 ? _5742 : _5750;
    assign _5739 = g_data_left ? _5547 : g_byte;
    assign _5740 = _1747 ? g_byte : _5739;
    assign _5741 = _1808 ? _5740 : g_byte;
    assign _5742 = _1800 ? _5741 : g_byte;
    assign _5752 = _1739 ? _5751 : _5742;
    assign _291 = _5752;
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
    assign _5547 = _2701 ? _5546 : g_byte;
    assign _5548 = _5547[0:0];
    assign _5556 = { _5548,
                     _5549,
                     _5550,
                     _5551,
                     _5552,
                     _5553,
                     _5554,
                     _5555 };
    assign _293 = host_lane1_lsb_first;
    assign _5557 = _293 ? _5547 : _5556;
    assign _5558 = _5557[0:0];
    assign _5760 = g_bitpos + _2434;
    assign _5761 = _1772 ? _5760 : _5758;
    assign _5762 = _1763 ? _5761 : _5758;
    assign _5763 = _1748 ? _5762 : _5758;
    assign _5764 = _2494 ? _5758 : _5763;
    assign _5754 = g_bitpos + _2434;
    assign _5755 = g_data_left ? _5754 : g_bitpos;
    assign _5756 = _1747 ? g_bitpos : _5755;
    assign _5757 = _1808 ? _5756 : g_bitpos;
    assign _5758 = _1800 ? _5757 : g_bitpos;
    assign _5765 = _1739 ? _5764 : _5758;
    assign _5767 = _2445 ? _1336 : _5765;
    assign _294 = _5767;
    always @(posedge _433) begin
        if (_431)
            g_bitpos <= _1336;
        else
            g_bitpos <= _294;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5566 <= _5558;
        1:
            _5566 <= _5559;
        2:
            _5566 <= _5560;
        3:
            _5566 <= _5561;
        4:
            _5566 <= _5562;
        5:
            _5566 <= _5563;
        6:
            _5566 <= _5564;
        default:
            _5566 <= _5565;
        endcase
    end
    assign _296 = host_lane1_crc_inv;
    assign _298 = host_lane1_init;
    assign _5820 = g_crc[30:0];
    assign _5822 = { _5820,
                     _1328 };
    assign _5813 = g_crc[31:31];
    assign _5814 = _2485 ^ _5813;
    assign _5816 = _5814 ? _307 : _2901;
    assign _5810 = g_crc[30:0];
    assign _5812 = { _5810,
                     _1328 };
    assign _5817 = _5812 ^ _5816;
    assign _300 = host_lane1_len_pos;
    assign _5806 = g_cnt[5:0];
    assign _5807 = _5806 < _300;
    assign _5808 = ~ _5807;
    assign _5801 = g_cnt[15:6];
    assign _5803 = _5801 == _1340;
    assign _5804 = ~ _5803;
    assign _302 = host_lane1_crc_resid;
    assign _5800 = ~ _302;
    assign _5805 = _5800 | _5804;
    assign _5809 = _5805 | _5808;
    assign _5818 = _5809 ? _5817 : _5799;
    assign _5819 = _1763 ? _5818 : _5799;
    assign _304 = host_lane1_crc_width;
    assign _5777 = g_left - _4640;
    assign _5778 = _4617 ? _5777 : _5775;
    assign _5779 = _1748 ? _5778 : _5775;
    assign _5780 = _2494 ? _5775 : _5779;
    assign _5771 = g_left - _4640;
    assign _5772 = g_data_left ? g_left : _5771;
    assign _5773 = _1747 ? g_left : _5772;
    assign _5774 = _1808 ? _5773 : g_left;
    assign _5775 = _1800 ? _5774 : g_left;
    assign _5781 = _1739 ? _5780 : _5775;
    assign _5782 = _5769 ? _304 : _5781;
    assign _5784 = _2445 ? _1464 : _5782;
    assign _305 = _5784;
    always @(posedge _433) begin
        if (_431)
            g_left <= _1464;
        else
            g_left <= _305;
    end
    assign _1806 = g_left == _1464;
    assign _1807 = ~ _1806;
    assign _4615 = ~ g_data_left;
    assign _4614 = _1739 & _1748;
    assign _4616 = _4614 & _4615;
    assign _4617 = _4616 & _1807;
    assign _5823 = _4617 ? _5822 : _5819;
    assign _5824 = _1748 ? _5823 : _5799;
    assign _5825 = _2494 ? _5799 : _5824;
    assign _307 = host_lane1_poly;
    assign _5791 = g_crc[31:31];
    assign _5792 = _5568 ^ _5791;
    assign _5794 = _5792 ? _307 : _2901;
    assign _5788 = g_crc[30:0];
    assign _5790 = { _5788,
                     _1328 };
    assign _5795 = _5790 ^ _5794;
    assign _5785 = g_crc[30:0];
    assign _5787 = { _5785,
                     _1328 };
    assign _5796 = g_data_left ? _5795 : _5787;
    assign _5797 = _1747 ? g_crc : _5796;
    assign _5798 = _1808 ? _5797 : g_crc;
    assign _5799 = _1800 ? _5798 : g_crc;
    assign _5826 = _1739 ? _5825 : _5799;
    assign _5827 = _2445 ? _298 : _5826;
    assign _5829 = _2443 ? _2901 : _5827;
    assign _308 = _5829;
    always @(posedge _433) begin
        if (_431)
            g_crc <= _2901;
        else
            g_crc <= _308;
    end
    assign _4621 = g_crc[31:31];
    assign _4622 = _4621 ^ _296;
    assign _5567 = g_data_left ? _5566 : _4622;
    assign _5568 = _1747 ? _2491 : _5567;
    assign _5830 = _1808 ? _5568 : g_last;
    assign _5831 = _1800 ? _5830 : g_last;
    assign _5833 = _1739 ? _5832 : _5831;
    assign _5835 = _2445 ? _2718 : _5833;
    assign _309 = _5835;
    always @(posedge _433) begin
        if (_431)
            g_last <= vdd;
        else
            g_last <= _309;
    end
    assign _2490 = ~ g_last;
    assign _2487 = _316 == _1481;
    assign _2491 = _2487 ? _2490 : gnd;
    assign _5837 = _345 == _1481;
    assign _5838 = _5837 ? _1570 : g_prev;
    assign _5839 = _1739 ? _5838 : g_prev;
    assign _5841 = _2445 ? _2718 : _5839;
    assign _310 = _5841;
    always @(posedge _433) begin
        if (_431)
            g_prev <= vdd;
        else
            g_prev <= _310;
    end
    assign _2484 = _1570 == g_prev;
    assign _5842 = _1668 ? _1570 : _2480;
    assign _5843 = _1739 ? _2480 : _5842;
    assign _311 = _5843;
    always @(posedge _433) begin
        if (_431)
            _2480 <= _1328;
        else
            _2480 <= _311;
    end
    assign _2476 = ~ _1668;
    assign _5845 = _1668 ? _2718 : _2474;
    assign _5847 = _1739 ? _1328 : _5845;
    assign _5849 = _2445 ? _1328 : _5847;
    assign _312 = _5849;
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
    assign _5860 = _2494 ? _5855 : _5859;
    assign _5851 = g_cnt + _6500;
    assign _5852 = g_data_left ? _5851 : g_cnt;
    assign _5853 = _1747 ? g_cnt : _5852;
    assign _5854 = _1808 ? _5853 : g_cnt;
    assign _5855 = _1800 ? _5854 : g_cnt;
    assign _5861 = _1739 ? _5860 : _5855;
    assign _5863 = _2445 ? _1440 : _5861;
    assign _313 = _5863;
    always @(posedge _433) begin
        if (_431)
            g_cnt <= _1440;
        else
            g_cnt <= _313;
    end
    assign g_data_left = g_cnt < _1761;
    assign _1801 = _1747 | g_data_left;
    assign _1808 = _1801 | _1807;
    assign _5880 = _1808 ? _5879 : g_run;
    assign _5881 = _1800 ? _5880 : g_run;
    assign _5899 = _1739 ? _5898 : _5881;
    assign _5901 = _2445 ? _1336 : _5899;
    assign _314 = _5901;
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
    assign _5905 = f_pkt_acc1 ? _2718 : _5903;
    assign _5907 = f_spec_we ? _1328 : _5905;
    assign _317 = _5907;
    always @(posedge _433) begin
        if (_431)
            f_pkt_wv1 <= _1328;
        else
            f_pkt_wv1 <= _317;
    end
    assign _2315 = _339 & _351;
    assign _2316 = _2315 & f_pkt_wv1;
    assign _5954 = f_pkt_g1 & _2316;
    assign _2289 = _389 & _405;
    assign _2290 = _2289 & f_pkt_wv0;
    assign _1537 = 7'b1000000;
    assign _5911 = _1537 < _319;
    assign _319 = host_spec_locs;
    assign _5909 = _319 == _1477;
    assign _5912 = _5909 | _5911;
    assign _5914 = _5912 ? _1537 : _319;
    assign _5915 = f_spec_we ? _5914 : _1538;
    assign _320 = _5915;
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
    assign _5934 = _2156 + _5704;
    assign _5931 = _2156 + _5704;
    assign _5929 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5932 = _5929 ? _5931 : _2156;
    assign _5918 = f_pkt_g1 ? _1481 : _1482;
    assign _5920 = f_pkt_g0 ? _3672 : _5918;
    assign _325 = _5920;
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
    assign _5922 = f_pkt_wr0 ? _1328 : f_pkt_wv0;
    assign _5924 = f_pkt_acc0 ? _2718 : _5922;
    assign _5926 = f_spec_we ? _1328 : _5924;
    assign _326 = _5926;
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
    assign _5935 = f_pkt_acc0 ? _5934 : _5932;
    assign _5937 = _5928 ? _1497 : _5935;
    assign _327 = _5937;
    always @(posedge _433) begin
        if (_431)
            _2156 <= _1497;
        else
            _2156 <= _327;
    end
    assign _2157 = _2156 < _324;
    assign _2163 = _2157 & _2162;
    assign _2166 = _2163 & _2165;
    assign _5944 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5946 = _5928 ? _1328 : _5944;
    assign _5948 = _5943 ? _1328 : _5946;
    assign _328 = _5948;
    always @(posedge _433) begin
        if (_431)
            _2285 <= _1328;
        else
            _2285 <= _328;
    end
    assign _2286 = ~ _2285;
    assign _2281 = ~ _2280;
    assign _2276 = _1898 | _1876;
    assign _5950 = _5928 ? _2718 : _2274;
    assign _5952 = _5943 ? _1328 : _5950;
    assign _329 = _5952;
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
    assign _5953 = f_pkt_g0 & _2290;
    assign _5955 = _5953 | _5954;
    assign _5957 = _5955 | _5956;
    assign _331 = host_spec_locs_we;
    assign f_spec_we = _331 & _1515;
    assign _5959 = f_spec_we ? _1328 : _5957;
    assign _332 = _5959;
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
    assign _5960 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5962 = _5699 ? _1328 : _5960;
    assign _5964 = _5714 ? _1328 : _5962;
    assign _335 = _5964;
    always @(posedge _433) begin
        if (_431)
            _2311 <= _1328;
        else
            _2311 <= _335;
    end
    assign _5969 = _2311 ? _2718 : _2306;
    assign _5965 = ~ _351;
    assign _5966 = _339 & _5965;
    assign _5967 = _5966 & _2708;
    assign _5971 = _5967 ? _1328 : _5969;
    assign _5699 = _406 == _2763;
    assign _5973 = _5699 ? _1328 : _5971;
    assign _5712 = _406 == _2404;
    assign _5710 = _406 == _2762;
    assign _5713 = _5710 | _5712;
    assign _5714 = _5713 | _440;
    assign _5975 = _5714 ? _1328 : _5973;
    assign _336 = _5975;
    always @(posedge _433) begin
        if (_431)
            _2306 <= _1328;
        else
            _2306 <= _336;
    end
    assign _5977 = _2306 | _5976;
    assign _337 = _5977;
    assign _1785 = ~ _351;
    assign _339 = host_pkt1_en;
    assign _1786 = _339 & _1785;
    assign _1787 = _1579 & _1786;
    assign _1788 = _1787 & _337;
    assign _5596 = _1579 & _1577;
    assign _5595 = _1557 | _869;
    assign _5597 = _5595 | _5596;
    assign _5598 = _5597 | _1788;
    assign _5600 = _5598 & _5599;
    assign _5988 = _5600 ? _5987 : g_ph;
    assign _5990 = _2445 ? _1440 : _5988;
    assign _340 = _5990;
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
    assign _5991 = _1685 | _1692;
    assign _5992 = _1668 & _5991;
    assign _5997 = _5992 ? _5996 : _5995;
    assign _5999 = _2445 ? _1328 : _5997;
    assign _341 = _5999;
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
    assign _6061 = _1739 ? _6060 : _6009;
    assign _1783 = _406 == _2762;
    assign _6063 = _1783 ? _3672 : _6061;
    assign _5769 = _406 == _2761;
    assign _6070 = _5769 ? _6069 : _6063;
    assign _2445 = _406 == _2763;
    assign _6077 = _2445 ? _6076 : _6070;
    assign _2442 = _406 == _2404;
    assign _2443 = _2442 | _440;
    assign _6079 = _2443 ? _3672 : _6077;
    assign _352 = _6079;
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
    assign _6080 = f_act_en & _2679;
    assign _6081 = _6080 | _2713;
    assign _353 = _6081;
    assign _6083 = _353 & _6082;
    assign _6086 = _6083 ? _6085 : _4173;
    assign _354 = _6086;
    always @(posedge _433) begin
        if (_431)
            _4173 <= _2881;
        else
            _4173 <= _354;
    end
    always @* begin
        case (_4173)
        0:
            _4377 <= _4190;
        1:
            _4377 <= _4196;
        2:
            _4377 <= _4202;
        3:
            _4377 <= _4208;
        4:
            _4377 <= _4214;
        5:
            _4377 <= _4220;
        6:
            _4377 <= _4226;
        7:
            _4377 <= _4232;
        8:
            _4377 <= _4238;
        9:
            _4377 <= _4244;
        10:
            _4377 <= _4250;
        11:
            _4377 <= _4256;
        12:
            _4377 <= _4262;
        13:
            _4377 <= _4268;
        14:
            _4377 <= _4274;
        15:
            _4377 <= _4280;
        16:
            _4377 <= _4286;
        17:
            _4377 <= _4292;
        18:
            _4377 <= _4298;
        19:
            _4377 <= _4304;
        20:
            _4377 <= _4310;
        21:
            _4377 <= _4316;
        22:
            _4377 <= _4322;
        23:
            _4377 <= _4328;
        24:
            _4377 <= _4334;
        25:
            _4377 <= _4340;
        26:
            _4377 <= _4346;
        27:
            _4377 <= _4352;
        28:
            _4377 <= _4358;
        29:
            _4377 <= _4364;
        30:
            _4377 <= _4370;
        default:
            _4377 <= _4376;
        endcase
    end
    assign _4378 = _4377[7:0];
    assign _4882 = ~ _405;
    assign _4883 = _389 & _4882;
    assign _4884 = _4883 ? _221 : _4378;
    assign _355 = _2280;
    assign _2689 = ~ _355;
    assign _2687 = ~ _405;
    assign _2688 = _389 & _2687;
    assign _2690 = _2688 ? _2689 : f_tx_empty;
    assign _4886 = _2690 ? _1488 : _4884;
    assign _6093 = g_byte_0[7:1];
    assign _6094 = { _2424,
                     _6093 };
    assign _6091 = g_byte_0[6:0];
    assign _6092 = { _6091,
                     _2424 };
    assign _6095 = _358 ? _6094 : _6092;
    assign _6096 = _2088 ? _6095 : _6090;
    assign _6097 = _2079 ? _6096 : _6090;
    assign _6098 = _2064 ? _6097 : _6090;
    assign _6099 = _2433 ? _6090 : _6098;
    assign _6087 = g_data_left_0 ? _4887 : g_byte_0;
    assign _6088 = _2063 ? g_byte_0 : _6087;
    assign _6089 = _2124 ? _6088 : g_byte_0;
    assign _6090 = _2116 ? _6089 : g_byte_0;
    assign _6100 = _2055 ? _6099 : _6090;
    assign _356 = _6100;
    always @(posedge _433) begin
        if (_431)
            g_byte_0 <= _1490;
        else
            g_byte_0 <= _356;
    end
    assign _4887 = _2685 ? _4886 : g_byte_0;
    assign _4888 = _4887[0:0];
    assign _4896 = { _4888,
                     _4889,
                     _4890,
                     _4891,
                     _4892,
                     _4893,
                     _4894,
                     _4895 };
    assign _358 = host_lane0_lsb_first;
    assign _4897 = _358 ? _4887 : _4896;
    assign _4898 = _4897[0:0];
    assign _6108 = g_bitpos_0 + _2434;
    assign _6109 = _2088 ? _6108 : _6106;
    assign _6110 = _2079 ? _6109 : _6106;
    assign _6111 = _2064 ? _6110 : _6106;
    assign _6112 = _2433 ? _6106 : _6111;
    assign _6102 = g_bitpos_0 + _2434;
    assign _6103 = g_data_left_0 ? _6102 : g_bitpos_0;
    assign _6104 = _2063 ? g_bitpos_0 : _6103;
    assign _6105 = _2124 ? _6104 : g_bitpos_0;
    assign _6106 = _2116 ? _6105 : g_bitpos_0;
    assign _6113 = _2055 ? _6112 : _6106;
    assign _6115 = _2384 ? _1336 : _6113;
    assign _359 = _6115;
    always @(posedge _433) begin
        if (_431)
            g_bitpos_0 <= _1336;
        else
            g_bitpos_0 <= _359;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4906 <= _4898;
        1:
            _4906 <= _4899;
        2:
            _4906 <= _4900;
        3:
            _4906 <= _4901;
        4:
            _4906 <= _4902;
        5:
            _4906 <= _4903;
        6:
            _4906 <= _4904;
        default:
            _4906 <= _4905;
        endcase
    end
    assign _361 = host_lane0_crc_inv;
    assign _363 = host_lane0_init;
    assign _6168 = g_crc_0[30:0];
    assign _6170 = { _6168,
                     _1328 };
    assign _6161 = g_crc_0[31:31];
    assign _6162 = _2424 ^ _6161;
    assign _6164 = _6162 ? _372 : _2901;
    assign _6158 = g_crc_0[30:0];
    assign _6160 = { _6158,
                     _1328 };
    assign _6165 = _6160 ^ _6164;
    assign _365 = host_lane0_len_pos;
    assign _6154 = g_cnt_0[5:0];
    assign _6155 = _6154 < _365;
    assign _6156 = ~ _6155;
    assign _6149 = g_cnt_0[15:6];
    assign _6151 = _6149 == _1340;
    assign _6152 = ~ _6151;
    assign _367 = host_lane0_crc_resid;
    assign _6148 = ~ _367;
    assign _6153 = _6148 | _6152;
    assign _6157 = _6153 | _6156;
    assign _6166 = _6157 ? _6165 : _6147;
    assign _6167 = _2079 ? _6166 : _6147;
    assign _369 = host_lane0_crc_width;
    assign _6125 = g_left_0 - _4640;
    assign _6126 = _4693 ? _6125 : _6123;
    assign _6127 = _2064 ? _6126 : _6123;
    assign _6128 = _2433 ? _6123 : _6127;
    assign _6119 = g_left_0 - _4640;
    assign _6120 = g_data_left_0 ? g_left_0 : _6119;
    assign _6121 = _2063 ? g_left_0 : _6120;
    assign _6122 = _2124 ? _6121 : g_left_0;
    assign _6123 = _2116 ? _6122 : g_left_0;
    assign _6129 = _2055 ? _6128 : _6123;
    assign _6130 = _6117 ? _369 : _6129;
    assign _6132 = _2384 ? _1464 : _6130;
    assign _370 = _6132;
    always @(posedge _433) begin
        if (_431)
            g_left_0 <= _1464;
        else
            g_left_0 <= _370;
    end
    assign _2122 = g_left_0 == _1464;
    assign _2123 = ~ _2122;
    assign _4691 = ~ g_data_left_0;
    assign _4690 = _2055 & _2064;
    assign _4692 = _4690 & _4691;
    assign _4693 = _4692 & _2123;
    assign _6171 = _4693 ? _6170 : _6167;
    assign _2064 = ~ _2063;
    assign _6172 = _2064 ? _6171 : _6147;
    assign _6173 = _2433 ? _6147 : _6172;
    assign _372 = host_lane0_poly;
    assign _6139 = g_crc_0[31:31];
    assign _6140 = _4908 ^ _6139;
    assign _6142 = _6140 ? _372 : _2901;
    assign _6136 = g_crc_0[30:0];
    assign _6138 = { _6136,
                     _1328 };
    assign _6143 = _6138 ^ _6142;
    assign _6133 = g_crc_0[30:0];
    assign _6135 = { _6133,
                     _1328 };
    assign _6144 = g_data_left_0 ? _6143 : _6135;
    assign _6145 = _2063 ? g_crc_0 : _6144;
    assign _6146 = _2124 ? _6145 : g_crc_0;
    assign _6147 = _2116 ? _6146 : g_crc_0;
    assign _6174 = _2055 ? _6173 : _6147;
    assign _6175 = _2384 ? _363 : _6174;
    assign _6177 = _2382 ? _2901 : _6175;
    assign _373 = _6177;
    always @(posedge _433) begin
        if (_431)
            g_crc_0 <= _2901;
        else
            g_crc_0 <= _373;
    end
    assign _4697 = g_crc_0[31:31];
    assign _4698 = _4697 ^ _361;
    assign _4907 = g_data_left_0 ? _4906 : _4698;
    assign _4908 = _2063 ? _2430 : _4907;
    assign _6178 = _2124 ? _4908 : g_last_0;
    assign _6179 = _2116 ? _6178 : g_last_0;
    assign _6181 = _2055 ? _6180 : _6179;
    assign _6183 = _2384 ? _2718 : _6181;
    assign _374 = _6183;
    always @(posedge _433) begin
        if (_431)
            g_last_0 <= vdd;
        else
            g_last_0 <= _374;
    end
    assign _2429 = ~ g_last_0;
    assign _2426 = _381 == _1481;
    assign _2430 = _2426 ? _2429 : gnd;
    assign _6185 = _399 == _1481;
    assign _6186 = _6185 ? _1889 : g_prev_0;
    assign _6187 = _2055 ? _6186 : g_prev_0;
    assign _6189 = _2384 ? _2718 : _6187;
    assign _375 = _6189;
    always @(posedge _433) begin
        if (_431)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _375;
    end
    assign _2423 = _1889 == g_prev_0;
    assign _6190 = _1984 ? _1889 : _2419;
    assign _6191 = _2055 ? _2419 : _6190;
    assign _376 = _6191;
    always @(posedge _433) begin
        if (_431)
            _2419 <= _1328;
        else
            _2419 <= _376;
    end
    assign _2415 = ~ _1984;
    assign _6193 = _1984 ? _2718 : _2413;
    assign _6195 = _2055 ? _1328 : _6193;
    assign _6197 = _2384 ? _1328 : _6195;
    assign _377 = _6197;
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
    assign _6208 = _2433 ? _6203 : _6207;
    assign _6199 = g_cnt_0 + _6500;
    assign _6200 = g_data_left_0 ? _6199 : g_cnt_0;
    assign _6201 = _2063 ? g_cnt_0 : _6200;
    assign _6202 = _2124 ? _6201 : g_cnt_0;
    assign _6203 = _2116 ? _6202 : g_cnt_0;
    assign _6209 = _2055 ? _6208 : _6203;
    assign _6211 = _2384 ? _1440 : _6209;
    assign _378 = _6211;
    always @(posedge _433) begin
        if (_431)
            g_cnt_0 <= _1440;
        else
            g_cnt_0 <= _378;
    end
    assign g_data_left_0 = g_cnt_0 < _2077;
    assign _2117 = _2063 | g_data_left_0;
    assign _2124 = _2117 | _2123;
    assign _6228 = _2124 ? _6227 : g_run_0;
    assign _6229 = _2116 ? _6228 : g_run_0;
    assign _6247 = _2055 ? _6246 : _6229;
    assign _6249 = _2384 ? _1336 : _6247;
    assign _379 = _6249;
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
    assign _6250 = ~ _405;
    assign _6251 = _389 & _6250;
    assign _6252 = _6251 & _2692;
    assign _6256 = _6252 ? _1328 : _6254;
    assign _5928 = _406 == _2434;
    assign _6258 = _5928 ? _1328 : _6256;
    assign _5941 = _406 == _2404;
    assign _5939 = _406 == _2403;
    assign _5942 = _5939 | _5941;
    assign _5943 = _5942 | _440;
    assign _6260 = _5943 ? _1328 : _6258;
    assign _386 = _6260;
    always @(posedge _433) begin
        if (_431)
            _2280 <= _1328;
        else
            _2280 <= _386;
    end
    assign _6262 = _2280 | _6261;
    assign _387 = _6262;
    assign _2101 = ~ _405;
    assign _389 = host_pkt0_en;
    assign _2102 = _389 & _2101;
    assign _2103 = _1898 & _2102;
    assign _2104 = _2103 & _387;
    assign _4936 = _1898 & _1896;
    assign _4935 = _1876 | _855;
    assign _4937 = _4935 | _4936;
    assign _4938 = _4937 | _2104;
    assign _4940 = _4938 & _4939;
    assign _6273 = _4940 ? _6272 : g_ph_0;
    assign _6275 = _2384 ? _1440 : _6273;
    assign _390 = _6275;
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
    assign _6276 = _2001 | _2008;
    assign _6277 = _1984 & _6276;
    assign _6282 = _6277 ? _6281 : _6280;
    assign _6284 = _2384 ? _1328 : _6282;
    assign _393 = _6284;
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
    assign _6299 = _2399 ? _3672 : _6297;
    assign _6351 = _2055 ? _6350 : _6299;
    assign _2099 = _406 == _2403;
    assign _6353 = _2099 ? _3672 : _6351;
    assign _6117 = _406 == _2767;
    assign _6360 = _6117 ? _6359 : _6353;
    assign _2384 = _406 == _2434;
    assign _6367 = _2384 ? _6366 : _6360;
    assign _3797 = _963[90:88];
    assign _3771 = _957[90:88];
    assign _3745 = _951[90:88];
    assign _3719 = _471[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3719;
        1:
            f_w_tx_pin <= _3745;
        2:
            f_w_tx_pin <= _3771;
        default:
            f_w_tx_pin <= _3797;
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
    assign _6285 = ~ _3716;
    assign _6286 = _1457 & _6285;
    assign _6289 = _6286 ? f_w_tx_pin : _1336;
    assign _406 = _6289;
    assign _2381 = _406 == _2404;
    assign _2382 = _2381 | _440;
    assign _6369 = _2382 ? _3672 : _6367;
    assign _407 = _6369;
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
    assign _4782 = _2507 | _2546;
    assign _409 = host_rx_to_tx;
    assign _4783 = _409 & _4782;
    assign _410 = _4783;
    assign _4181 = _410 | _4180;
    assign _4183 = _4181 & _4182;
    assign _6370 = _4183 ^ _6083;
    assign _6376 = _6370 ? _6375 : _411;
    always @(posedge _433) begin
        if (_431)
            _6379 <= _1464;
        else
            _6379 <= _6376;
    end
    assign _411 = _6379;
    assign f_tx_empty = _411 == _1464;
    assign _6386 = ~ f_tx_empty;
    assign _6388 = _6386 & f_tx_head_mark;
    assign _6383 = f_a_tx_op == _1482;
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
    assign _6381 = f_a_tx_op == _1481;
    assign _6384 = _6381 | _6383;
    assign _6385 = f_act_en & _6384;
    assign _6389 = _6385 ? _6388 : f_tx_last;
    assign _412 = _6389;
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
    assign _6410 = { _1343,
                     _6409 };
    assign _6404 = _512 + _6500;
    assign _6400 = _512 == _1325;
    assign _6401 = ~ _6400;
    assign _6402 = f_tick & _6401;
    assign _6405 = _6402 ? _6404 : _512;
    assign _6397 = f_a_rst[2:2];
    assign _6398 = f_act_en & _6397;
    assign _6411 = _6398 ? _6410 : _6405;
    assign _6413 = _2796 ? _1440 : _6411;
    assign _413 = _6413;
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
    assign _6415 = _455 == _1482;
    assign _6417 = _6415 ? _1336 : f_tage0;
    assign _6414 = _455 == _1481;
    assign _6418 = _6414 ? _772 : _6417;
    assign _414 = _6418;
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
    assign _6420 = _455 == _1482;
    assign _6422 = _6420 ? _1336 : f_tage1;
    assign _6419 = _455 == _1481;
    assign _6423 = _6419 ? _746 : _6422;
    assign _415 = _6423;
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
    assign _6425 = _455 == _1482;
    assign _6427 = _6425 ? _1336 : f_tage2;
    assign _6424 = _455 == _1481;
    assign _6428 = _6424 ? _718 : _6427;
    assign _416 = _6428;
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
    assign _6430 = _455 == _1482;
    assign _6432 = _6430 ? _1336 : f_tage3;
    assign _6429 = _455 == _1481;
    assign _6433 = _6429 ? _692 : _6432;
    assign _417 = _6433;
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
    assign _6435 = _455 == _1482;
    assign _6437 = _6435 ? _1336 : f_tage4;
    assign _6434 = _455 == _1481;
    assign _6438 = _6434 ? _662 : _6437;
    assign _418 = _6438;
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
    assign _6440 = _455 == _1482;
    assign _6442 = _6440 ? _1336 : f_tage5;
    assign _6439 = _455 == _1481;
    assign _6443 = _6439 ? _636 : _6442;
    assign _419 = _6443;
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
    assign _6445 = _455 == _1482;
    assign _6447 = _6445 ? _1336 : f_tage6;
    assign _6444 = _455 == _1481;
    assign _6448 = _6444 ? _608 : _6447;
    assign _420 = _6448;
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
    assign _6450 = _455 == _1482;
    assign _6452 = _6450 ? _1336 : f_tage7;
    assign _6449 = _455 == _1481;
    assign _6453 = _6449 ? _582 : _6452;
    assign _421 = _6453;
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
    assign _6456 = f_beat == _2434;
    assign _6457 = _6456 ? _426 : _469;
    assign _6454 = _455 == _1481;
    assign _6458 = _6454 ? _6457 : _469;
    assign _422 = _6458;
    always @(posedge _433) begin
        if (_431)
            _469 <= _459;
        else
            _469 <= _422;
    end
    assign _536 = f_beat == _2434;
    assign _537 = f_in_fetch & _536;
    assign _538 = _537 ? _426 : _469;
    assign _6461 = f_beat == _2403;
    assign _6462 = _6461 ? _426 : _466;
    assign _6459 = _455 == _1481;
    assign _6463 = _6459 ? _6462 : _466;
    assign _423 = _6463;
    always @(posedge _433) begin
        if (_431)
            _466 <= _459;
        else
            _466 <= _423;
    end
    assign _532 = f_beat == _2403;
    assign _533 = f_in_fetch & _532;
    assign _534 = _533 ? _426 : _466;
    assign _6466 = f_beat == _2767;
    assign _6467 = _6466 ? _426 : _463;
    assign _6464 = _455 == _1481;
    assign _6468 = _6464 ? _6467 : _463;
    assign _424 = _6468;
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
            _6407 <= f_adjage0;
        1:
            _6407 <= f_adjage1;
        2:
            _6407 <= f_adjage2;
        default:
            _6407 <= f_adjage3;
        endcase
    end
    assign _6409 = f_entry_now ? _1336 : _6407;
    assign _6483 = { _1343,
                     _6409 };
    assign _6480 = _509 + _6500;
    assign _6476 = _509 == _1325;
    assign _6477 = ~ _6476;
    assign _573 = 9'b111111111;
    assign _574 = _566 == _573;
    assign _571 = 6'b111111;
    assign _570 = _566[5:0];
    assign _572 = _570 == _571;
    assign _6469 = 9'b000000001;
    assign _6470 = _566 + _6469;
    assign _6472 = _2796 ? _4372 : _6470;
    assign _427 = _6472;
    always @(posedge _433) begin
        if (_431)
            _566 <= _4372;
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
    assign _6478 = f_tick & _6477;
    assign _6481 = _6478 ? _6480 : _509;
    assign _6473 = f_a_rst[1:1];
    assign _6474 = f_act_en & _6473;
    assign _6484 = _6474 ? _6483 : _6481;
    assign _6486 = _2796 ? _1440 : _6484;
    assign _428 = _6486;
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
    assign _6488 = _455 == _1482;
    assign _6490 = _6488 ? _1490 : f_changed;
    assign _6487 = _455 == _1481;
    assign _6491 = _6487 ? f_changed_all : _6490;
    assign _6493 = _2796 ? _1490 : _6491;
    assign _429 = _6493;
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
            _6394 <= _6390;
        1:
            _6394 <= _6391;
        2:
            _6394 <= _6392;
        default:
            _6394 <= _6393;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6395 : _6394;
    assign _6494 = f_a_rst[0:0];
    assign _2580 = f_beat == _2404;
    assign f_in_fetch = _455 == _1481;
    assign f_entry_now = f_in_fetch & _2580;
    assign f_act_en = f_entry_now | _1457;
    assign _6495 = f_act_en & _6494;
    assign _6505 = _6495 ? _6504 : _6502;
    assign _6507 = _2796 ? _1440 : _6505;
    assign _436 = _6507;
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
    assign _6513 = f_viol_now ? _6512 : f_beat;
    assign _6516 = _1457 ? _6515 : _6513;
    assign _6509 = _455 == _1482;
    assign _6517 = _6509 ? _6516 : f_beat;
    assign _6508 = _455 == _1481;
    assign _6520 = _6508 ? _6519 : _6517;
    assign _6522 = _2796 ? _1336 : _6520;
    assign _437 = _6522;
    always @(posedge _433) begin
        if (_431)
            f_beat <= _1336;
        else
            f_beat <= _437;
    end
    assign _6525 = f_beat == _2404;
    assign _6526 = _6525 ? _426 : _460;
    assign _6523 = _455 == _1481;
    assign _6527 = _6523 ? _6526 : _460;
    assign _438 = _6527;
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
    assign _6546 = _1457 ? _6545 : _6543;
    assign _6531 = _455 == _2870;
    assign _6533 = _6531 ? _3672 : _455;
    assign _6529 = _455 == _1482;
    assign _6547 = _6529 ? _6546 : _6533;
    assign _6528 = _455 == _1481;
    assign _6550 = _6528 ? _6549 : _6547;
    assign _440 = host_stop;
    assign _6552 = _440 ? _3672 : _6550;
    assign _6554 = _2796 ? _1481 : _6552;
    assign _441 = _6554;
    always @(posedge _433) begin
        if (_431)
            _455 <= _3672;
        else
            _455 <= _441;
    end
    assign _1515 = _455 == _3672;
    assign _443 = host_verify;
    assign _3910 = _443 & _1515;
    assign _3912 = _3910 & _3911;
    assign _6556 = _3912 ? _2718 : f_sweeping;
    assign _6566 = f_sweeping ? _6565 : _6556;
    assign _444 = _6566;
    always @(posedge _433) begin
        if (_431)
            f_sweeping <= _1328;
        else
            f_sweeping <= _444;
    end
    assign _6579 = f_sweeping ? _6578 : _6572;
    assign _445 = _6579;
    always @(posedge _433) begin
        if (_431)
            f_image_valid <= _1328;
        else
            f_image_valid <= _445;
    end
    assign _447 = host_start;
    assign _2795 = _447 & f_image_valid;
    assign _2796 = _2795 & _2746;
    assign _6658 = _2796 ? _1490 : _6656;
    assign _448 = _6658;
    always @(posedge _433) begin
        if (_431)
            f_pout <= _1490;
        else
            f_pout <= _448;
    end
    assign _3835 = f_pout[7:7];
    assign _450 = host_pin_src;
    assign _3831 = _450[23:21];
    always @* begin
        case (_3831)
        0:
            _3842 <= _3835;
        1:
            _3842 <= f_lane0_out;
        2:
            _3842 <= _3836;
        3:
            _3842 <= _3837;
        4:
            _3842 <= _3839;
        5:
            _3842 <= f_lane1_out;
        6:
            _3842 <= _3840;
        default:
            _3842 <= _3841;
        endcase
    end
    assign _3906 = { _3842,
                     _3851,
                     _3860,
                     _3869,
                     _3878,
                     _3887,
                     _3896,
                     _3905 };
    assign _6660 = _3906 & _6659;
    assign pins_out = _6660;
    assign pins_oe = _3909;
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
