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
    host_lane0_readback,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_len_en,
    host_tx_push,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    ram_rec_rdata,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_rx_group,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_data_pin,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_lane1_dir,
    host_rx_to_tx,
    host_lane0_lsb_first,
    host_lane0_skip,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    pins_hn,
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_clk_pin_en,
    host_lane0_dir,
    host_pkt0_en,
    host_spec_locs_we,
    host_rec_we,
    host_keep_chg,
    pins_in,
    clear,
    clock,
    host_recover_loc,
    host_fetch_ahead,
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
    input host_lane0_readback;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input host_lane0_len_en;
    input host_tx_push;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [127:0] ram_rec_rdata;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input [4:0] host_rx_group;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [2:0] host_lane1_data_pin;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_lane1_dir;
    input host_rx_to_tx;
    input host_lane0_lsb_first;
    input [5:0] host_lane0_skip;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_clk_pin_en;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_spec_locs_we;
    input host_rec_we;
    input host_keep_chg;
    input [7:0] pins_in;
    input clear;
    input clock;
    input [5:0] host_recover_loc;
    input host_fetch_ahead;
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

    wire [11:0] _1550;
    wire _1547;
    wire _1548;
    wire [11:0] _1549;
    wire _1551;
    wire [11:0] _1552;
    wire [11:0] _1553;
    wire [11:0] _1539;
    wire [11:0] _1391;
    wire [11:0] _1388;
    wire [12:0] _1385;
    wire [9:0] _1382;
    wire [12:0] _1383;
    wire [12:0] _1384;
    wire [2:0] _1378;
    reg [2:0] _1358;
    wire [2:0] _1;
    reg [2:0] _1379;
    wire [12:0] _1380;
    wire [12:0] _1365;
    wire [12:0] _1364;
    wire [15:0] _1359;
    wire _1363;
    wire [12:0] _1366;
    wire [12:0] _2;
    reg [12:0] _1375;
    wire _1381;
    wire [12:0] _1386;
    wire [12:0] _1372;
    wire _1387;
    wire [11:0] _1390;
    wire _1370;
    wire [15:0] _1367;
    wire _1368;
    wire _3;
    reg _1371;
    wire [11:0] _1392;
    wire [11:0] _4;
    reg [11:0] _1540;
    wire [11:0] _1395;
    reg [1:0] _1361;
    reg [15:0] _1362;
    wire [15:0] _1393;
    wire _1394;
    wire [11:0] _1397;
    wire [11:0] _5;
    reg [11:0] _1537;
    wire _1541;
    wire _1542;
    wire [11:0] _1543;
    wire [11:0] _1534;
    wire _1544;
    wire [11:0] _1545;
    wire [7:0] _1532;
    wire _1533;
    wire [11:0] _1546;
    wire [7:0] _1530;
    wire [7:0] _1529;
    wire [1:0] _1524;
    wire [1:0] _1523;
    wire _1512;
    wire _1504;
    wire _1513;
    wire _6;
    reg _1522;
    wire [1:0] _1525;
    wire [6:0] _1519;
    wire [8:0] _1526;
    wire [7:0] _1517;
    wire [8:0] _1518;
    wire [8:0] _1527;
    wire _1528;
    wire [7:0] _1531;
    wire [31:0] _1554;
    wire [31:0] _8;
    wire [31:0] _1555;
    wire _1568;
    wire _1566;
    wire _1561;
    wire _1559;
    wire _1558;
    wire _1560;
    wire _1562;
    wire f_host_cov_we;
    wire _1570;
    wire _1569;
    wire _1571;
    wire [7:0] _12;
    reg [7:0] _1575;
    wire [7:0] _14;
    wire [7:0] _1572;
    wire [7:0] _1576;
    wire [127:0] _17;
    wire [7:0] _2322;
    wire [3:0] _2320;
    wire [3:0] _2319;
    wire _2321;
    wire [7:0] _2323;
    wire [7:0] _2317;
    wire [3:0] _2315;
    wire [3:0] _2314;
    wire _2316;
    wire [7:0] _2318;
    wire [7:0] _2312;
    wire [3:0] _2310;
    wire [3:0] _2309;
    wire _2311;
    wire [7:0] _2313;
    wire [7:0] _2307;
    wire [3:0] _2305;
    wire [3:0] _2304;
    wire _2306;
    wire [7:0] _2308;
    wire [7:0] _2302;
    wire [3:0] _2300;
    wire [3:0] _2299;
    wire _2301;
    wire [7:0] _2303;
    wire [7:0] _2297;
    wire [3:0] _2295;
    wire [3:0] _2294;
    wire _2296;
    wire [7:0] _2298;
    wire [7:0] _2292;
    wire [3:0] _2290;
    wire [3:0] _2289;
    wire _2291;
    wire [7:0] _2293;
    wire [7:0] _2287;
    wire [3:0] _2285;
    wire [3:0] _2284;
    wire _2286;
    wire [7:0] _2288;
    wire [7:0] _2282;
    wire [3:0] _2280;
    wire [3:0] _2279;
    wire _2281;
    wire [7:0] _2283;
    wire [7:0] _2277;
    wire [3:0] _2275;
    wire [3:0] _2274;
    wire _2276;
    wire [7:0] _2278;
    wire [7:0] _2272;
    wire [3:0] _2270;
    wire [3:0] _2269;
    wire _2271;
    wire [7:0] _2273;
    wire [7:0] _2267;
    wire [3:0] _2265;
    wire [3:0] _2264;
    wire _2266;
    wire [7:0] _2268;
    wire [7:0] _2262;
    wire [3:0] _2260;
    wire [3:0] _2259;
    wire _2261;
    wire [7:0] _2263;
    wire [7:0] _2257;
    wire [3:0] _2255;
    wire [3:0] _2254;
    wire _2256;
    wire [7:0] _2258;
    wire [7:0] _2252;
    wire [3:0] _2250;
    wire [3:0] _2249;
    wire _2251;
    wire [7:0] _2253;
    wire [7:0] _19;
    wire [7:0] _1594;
    wire [7:0] _20;
    reg [7:0] _1593;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1932;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2232;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2247;
    wire [7:0] _2246;
    wire [3:0] _2244;
    wire [3:0] _2243;
    wire _2245;
    wire [7:0] _2248;
    wire [127:0] _2324;
    wire [127:0] _2325;
    wire _2326;
    wire _2380;
    wire _2391;
    wire _2327;
    wire _2392;
    wire _2407;
    wire [1:0] _2426;
    wire [1:0] _2425;
    wire [1:0] _2427;
    wire [2:0] f_beat;
    wire [1:0] _2429;
    wire [7:0] _2430;
    wire [7:0] _2423;
    wire [7:0] _29;
    wire [1:0] _2416;
    wire [7:0] _2417;
    wire [7:0] _2415;
    wire [7:0] _2418;
    wire [7:0] _2419;
    wire [7:0] _2424;
    wire [7:0] _2431;
    wire [23:0] _2435;
    wire [7:0] _2462;
    wire [7:0] _35;
    reg [7:0] _2441;
    wire [2:0] _2517;
    wire [2:0] _2518;
    wire [2:0] _2487;
    wire [2:0] _2486;
    wire [2:0] _2488;
    wire [2:0] _2489;
    wire [2:0] _2519;
    wire [2:0] _2521;
    wire [2:0] _2523;
    wire [2:0] _38;
    reg [2:0] _2485;
    wire [7:0] _2586;
    wire [2:0] _2579;
    wire [2:0] _2549;
    wire [2:0] _2550;
    wire [2:0] _2580;
    wire [2:0] _2582;
    wire [2:0] _2584;
    wire [2:0] _39;
    reg [2:0] _2546;
    wire [7:0] _2585;
    wire [15:0] _2587;
    wire [7:0] _2615;
    wire [7:0] _2616;
    wire _2612;
    wire _2613;
    wire _2604;
    wire _2601;
    wire _2602;
    wire _2598;
    wire _2595;
    wire _2596;
    wire _2597;
    wire _2599;
    wire _2603;
    wire _2605;
    wire _2594;
    wire _2606;
    wire _2607;
    wire _2614;
    wire [7:0] _2617;
    wire [7:0] _2619;
    wire [7:0] _41;
    reg [7:0] _2610;
    wire [7:0] _2655;
    wire _2651;
    wire _2652;
    wire _2643;
    wire _2640;
    wire _2641;
    wire _2637;
    wire _2634;
    wire _2635;
    wire _2636;
    wire _2638;
    wire _2642;
    wire _2644;
    wire _2593;
    wire _2632;
    wire _2633;
    wire _2645;
    wire _2646;
    wire _2653;
    wire [7:0] _2656;
    wire [7:0] _2658;
    wire [7:0] _42;
    reg [7:0] _2649;
    wire [7:0] _2725;
    wire _2721;
    wire _2722;
    wire _2715;
    wire _2716;
    wire _2723;
    wire [7:0] _2726;
    wire [7:0] _2728;
    wire [7:0] _43;
    reg [7:0] _2719;
    wire [7:0] _2740;
    wire _2736;
    wire _2737;
    wire _2738;
    wire [7:0] _2741;
    wire [7:0] _2743;
    wire [7:0] _44;
    reg [7:0] _2734;
    wire [7:0] _2756;
    wire _2752;
    wire _2753;
    wire _2754;
    wire [7:0] _2757;
    wire _46;
    wire [7:0] _2759;
    wire [7:0] _47;
    reg [7:0] _2750;
    wire [39:0] _2760;
    wire _2814;
    wire _2776;
    wire _2810;
    wire _2815;
    wire _2817;
    wire _49;
    reg _2813;
    wire [1:0] _2821;
    wire [2:0] _2882;
    wire [2:0] _2884;
    wire [2:0] _54;
    reg [2:0] _2881;
    wire _2877;
    wire [2:0] _2867;
    wire [2:0] _2863;
    wire [2:0] _2864;
    wire [2:0] _2868;
    wire [2:0] _2859;
    wire [2:0] _2858;
    wire [2:0] _2860;
    wire [2:0] _2857;
    wire [2:0] _2861;
    wire [2:0] _2869;
    wire _2852;
    wire _2848;
    wire _2849;
    wire _2850;
    wire _2851;
    wire _2853;
    wire _2854;
    wire _2843;
    wire _2844;
    wire _2845;
    wire _2835;
    wire _2836;
    wire [1:0] _57;
    wire _2833;
    wire _2834;
    wire _2837;
    wire _2846;
    wire _58;
    reg _1516;
    wire _2829;
    wire _2828;
    wire _2830;
    wire _2826;
    wire _60;
    wire _62;
    wire _2825;
    wire _2827;
    wire _2831;
    wire _2823;
    wire _2822;
    wire _2824;
    wire _2832;
    wire _2847;
    wire _2855;
    wire [2:0] _2870;
    wire _2872;
    wire _2873;
    wire _2878;
    wire _2886;
    wire _64;
    wire _2888;
    wire _65;
    reg _2876;
    wire [7:0] _67;
    reg [7:0] _1511;
    wire [7:0] _1508;
    wire _2745;
    wire _2746;
    wire _2889;
    wire _2890;
    wire _68;
    reg _1503;
    wire _70;
    wire _1500;
    wire _2744;
    wire _2747;
    wire _2897;
    wire _2899;
    wire _71;
    reg _2895;
    wire _2731;
    wire _2904;
    wire _2906;
    wire _73;
    reg _2902;
    wire _2907;
    wire f_pkt_drop1;
    wire _75;
    wire _2909;
    wire f_pkt_drop0;
    wire _76;
    wire _2916;
    wire _2914;
    wire _2713;
    wire _2706;
    wire _2714;
    wire _2630;
    wire _2626;
    wire _2631;
    wire _2911;
    wire _77;
    wire _2912;
    wire _2913;
    wire _2915;
    wire _2917;
    wire _2922;
    wire _2924;
    wire _78;
    reg _2920;
    wire _2929;
    wire _2928;
    wire _2930;
    wire _2931;
    wire _2936;
    wire _82;
    wire _2938;
    wire _2940;
    wire _83;
    reg _2934;
    wire _2969;
    wire _2971;
    wire _2967;
    wire _2973;
    wire _2974;
    wire _2975;
    wire _2942;
    wire _2976;
    wire _2978;
    wire _84;
    reg _2927;
    wire _2993;
    wire [4:0] _86;
    wire [5:0] _2986;
    wire _2987;
    wire _2988;
    wire _88;
    wire _2989;
    wire [4:0] _2981;
    wire [4:0] _2979;
    wire [4:0] _90;
    wire _2980;
    wire [4:0] _2982;
    wire [5:0] _2983;
    wire _2984;
    wire _2985;
    wire _2990;
    wire _2994;
    wire _2995;
    wire _2996;
    wire [31:0] _93;
    wire [31:0] _2999;
    wire _2997;
    wire _2998;
    wire [31:0] _3000;
    wire _3547;
    wire _3548;
    wire [47:0] _3545;
    reg [47:0] _3549;
    wire _3541;
    wire _3542;
    reg [47:0] _3543;
    wire _3535;
    wire _3536;
    reg [47:0] _3537;
    wire _3529;
    wire _3530;
    reg [47:0] _3531;
    wire _3523;
    wire _3524;
    reg [47:0] _3525;
    wire _3517;
    wire _3518;
    reg [47:0] _3519;
    wire _3511;
    wire _3512;
    reg [47:0] _3513;
    wire [2:0] _3007;
    wire [2:0] _3008;
    wire [2:0] _96;
    reg [2:0] _3005;
    wire _3505;
    wire _3506;
    wire [2:0] _3475;
    wire [28:0] _3016;
    wire [28:0] _3015;
    wire [28:0] _3018;
    wire [28:0] _3019;
    wire [2:0] _3012;
    wire _3014;
    wire [28:0] _3020;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3473;
    wire [2:0] _3038;
    wire _3034;
    wire _3035;
    wire _3032;
    wire _3036;
    wire [2:0] _3039;
    wire _3029;
    wire _3030;
    wire _3027;
    wire _3026;
    wire _3028;
    wire _3031;
    wire [2:0] _3041;
    wire _3022;
    wire [2:0] _3042;
    wire [2:0] _98;
    reg [2:0] _3025;
    wire _3464;
    wire [2:0] _3466;
    wire [2:0] _3059;
    wire _3055;
    wire _3056;
    wire _3053;
    wire _3057;
    wire [2:0] _3060;
    wire _3050;
    wire _3051;
    wire _3048;
    wire _3047;
    wire _3049;
    wire _3052;
    wire [2:0] _3062;
    wire _3043;
    wire [2:0] _3063;
    wire [2:0] _99;
    reg [2:0] _3046;
    wire _3461;
    wire [2:0] _3463;
    wire [2:0] _3467;
    wire [2:0] _3080;
    wire _3076;
    wire _3077;
    wire _3074;
    wire _3078;
    wire [2:0] _3081;
    wire _3071;
    wire _3072;
    wire _3069;
    wire _3068;
    wire _3070;
    wire _3073;
    wire [2:0] _3083;
    wire _3064;
    wire [2:0] _3084;
    wire [2:0] _100;
    reg [2:0] _3067;
    wire _3457;
    wire [2:0] _3459;
    wire [2:0] _3101;
    wire _3097;
    wire _3098;
    wire _3095;
    wire _3099;
    wire [2:0] _3102;
    wire _3092;
    wire _3093;
    wire _3090;
    wire _3089;
    wire _3091;
    wire _3094;
    wire [2:0] _3104;
    wire _3085;
    wire [2:0] _3105;
    wire [2:0] _101;
    reg [2:0] _3088;
    wire _3454;
    wire [2:0] _3456;
    wire [2:0] _3460;
    wire [2:0] _3468;
    wire [2:0] _3122;
    wire _3118;
    wire _3119;
    wire _3116;
    wire _3120;
    wire [2:0] _3123;
    wire _3113;
    wire _3114;
    wire _3111;
    wire _3110;
    wire _3112;
    wire _3115;
    wire [2:0] _3125;
    wire _3106;
    wire [2:0] _3126;
    wire [2:0] _102;
    reg [2:0] _3109;
    wire _3449;
    wire [2:0] _3451;
    wire [2:0] _3143;
    wire _3139;
    wire _3140;
    wire _3137;
    wire _3141;
    wire [2:0] _3144;
    wire _3134;
    wire _3135;
    wire _3132;
    wire _3131;
    wire _3133;
    wire _3136;
    wire [2:0] _3146;
    wire _3127;
    wire [2:0] _3147;
    wire [2:0] _103;
    reg [2:0] _3130;
    wire _3446;
    wire [2:0] _3448;
    wire [2:0] _3452;
    wire [2:0] _3164;
    wire _3160;
    wire _3161;
    wire _3158;
    wire _3162;
    wire [2:0] _3165;
    wire _3155;
    wire _3156;
    wire _3153;
    wire _3152;
    wire _3154;
    wire _3157;
    wire [2:0] _3167;
    wire _3148;
    wire [2:0] _3168;
    wire [2:0] _104;
    reg [2:0] _3151;
    wire _3442;
    wire [2:0] _3444;
    wire [2:0] _3185;
    wire _3181;
    wire _3182;
    wire _3179;
    wire _3183;
    wire [2:0] _3186;
    wire _3176;
    wire _3177;
    wire _3174;
    wire _3173;
    wire _3175;
    wire _3178;
    wire [2:0] _3188;
    wire _3169;
    wire [2:0] _3189;
    wire [2:0] _105;
    reg [2:0] _3172;
    wire _3439;
    wire [2:0] _3441;
    wire [2:0] _3445;
    wire [2:0] _3453;
    wire [2:0] _3469;
    wire _3434;
    wire _3433;
    wire _3435;
    wire _3431;
    wire _3430;
    wire _3432;
    wire _3436;
    wire _3427;
    wire _3426;
    wire _3428;
    wire _3424;
    wire _3423;
    wire _3425;
    wire _3429;
    wire _3437;
    wire [2:0] _3470;
    wire [2:0] _3207;
    wire _3203;
    wire _3204;
    wire _3201;
    wire _3205;
    wire [2:0] _3208;
    wire _3198;
    wire _3199;
    wire _3197;
    wire _3200;
    wire [2:0] _3210;
    wire _3191;
    wire [2:0] _3196;
    wire _3190;
    wire [2:0] _3211;
    wire [2:0] _106;
    reg [2:0] _3194;
    wire _3412;
    wire _3411;
    wire _3413;
    wire [2:0] _3415;
    wire [2:0] _3229;
    wire _3225;
    wire _3226;
    wire _3223;
    wire _3227;
    wire [2:0] _3230;
    wire _3220;
    wire _3221;
    wire _3219;
    wire _3222;
    wire [2:0] _3232;
    wire _3213;
    wire [2:0] _3218;
    wire _3212;
    wire [2:0] _3233;
    wire [2:0] _107;
    reg [2:0] _3216;
    wire _3407;
    wire _3406;
    wire _3408;
    wire [2:0] _3410;
    wire _3416;
    wire [2:0] _3417;
    wire [2:0] _3251;
    wire _3247;
    wire _3248;
    wire _3245;
    wire _3249;
    wire [2:0] _3252;
    wire _3242;
    wire _3243;
    wire _3241;
    wire _3244;
    wire [2:0] _3254;
    wire _3235;
    wire [2:0] _3240;
    wire _3234;
    wire [2:0] _3255;
    wire [2:0] _108;
    reg [2:0] _3238;
    wire _3400;
    wire _3399;
    wire _3401;
    wire [2:0] _3403;
    wire [2:0] _3273;
    wire _3269;
    wire _3270;
    wire _3267;
    wire _3271;
    wire [2:0] _3274;
    wire _3264;
    wire _3265;
    wire _3263;
    wire _3266;
    wire [2:0] _3276;
    wire _3257;
    wire [2:0] _3262;
    wire _3256;
    wire [2:0] _3277;
    wire [2:0] _109;
    reg [2:0] _3260;
    wire _3395;
    wire _3394;
    wire _3396;
    wire [2:0] _3398;
    wire _3404;
    wire [2:0] _3405;
    wire _3418;
    wire [2:0] _3419;
    wire [2:0] _3295;
    wire _3291;
    wire _3292;
    wire _3289;
    wire _3293;
    wire [2:0] _3296;
    wire _3286;
    wire _3287;
    wire _3285;
    wire _3288;
    wire [2:0] _3298;
    wire _3279;
    wire [2:0] _3284;
    wire _3278;
    wire [2:0] _3299;
    wire [2:0] _110;
    reg [2:0] _3282;
    wire _3386;
    wire _3385;
    wire _3387;
    wire [2:0] _3389;
    wire [2:0] _3317;
    wire _3313;
    wire _3314;
    wire _3311;
    wire _3315;
    wire [2:0] _3318;
    wire _3308;
    wire _3309;
    wire _3307;
    wire _3310;
    wire [2:0] _3320;
    wire _3301;
    wire [2:0] _3306;
    wire _3300;
    wire [2:0] _3321;
    wire [2:0] _111;
    reg [2:0] _3304;
    wire _3381;
    wire _3380;
    wire _3382;
    wire [2:0] _3384;
    wire _3390;
    wire [2:0] _3391;
    wire [2:0] _3339;
    wire _3335;
    wire _3336;
    wire _3333;
    wire _3337;
    wire [2:0] _3340;
    wire _3330;
    wire _3331;
    wire _3329;
    wire _3332;
    wire [2:0] _3342;
    wire _3323;
    wire [2:0] _3328;
    wire _3322;
    wire [2:0] _3343;
    wire [2:0] _112;
    reg [2:0] _3326;
    wire _3374;
    wire _3373;
    wire _3375;
    wire [2:0] _3377;
    wire [2:0] _3361;
    wire _3357;
    wire _3358;
    wire _3355;
    wire _3359;
    wire [2:0] _3362;
    wire _3352;
    wire _3353;
    wire _3351;
    wire _3354;
    wire [2:0] _3364;
    wire _3345;
    wire [2:0] _3350;
    wire _3344;
    wire [2:0] _3365;
    wire [2:0] _113;
    reg [2:0] _3348;
    wire _3369;
    wire _3368;
    wire _3370;
    wire [2:0] _3372;
    wire _3378;
    wire [2:0] _3379;
    wire _3392;
    wire [2:0] _3393;
    wire _3420;
    wire [2:0] _3421;
    wire [2:0] _3422;
    wire [2:0] _3471;
    wire [2:0] _3366;
    wire _3472;
    wire [28:0] _3474;
    wire [31:0] _3476;
    wire [47:0] _3480;
    reg [47:0] _3483;
    wire [47:0] _114;
    reg [47:0] _3507;
    wire [2:0] _3500;
    wire [3:0] _3490;
    wire [3:0] _3488;
    wire [3:0] _3491;
    wire _2730;
    wire _3001;
    wire _3002;
    wire _3486;
    wire [3:0] _3492;
    reg [3:0] _3495;
    wire [3:0] _115;
    wire _2992;
    wire _3484;
    wire _117;
    wire _3485;
    wire [2:0] _3501;
    wire [2:0] _118;
    reg [2:0] _3498;
    reg [47:0] _3550;
    wire [4:0] _3762;
    wire _3763;
    wire _3764;
    reg [7:0] _3765;
    wire [4:0] _3756;
    wire _3757;
    wire _3758;
    reg [7:0] _3759;
    wire [4:0] _3750;
    wire _3751;
    wire _3752;
    reg [7:0] _3753;
    wire [4:0] _3744;
    wire _3745;
    wire _3746;
    reg [7:0] _3747;
    wire [4:0] _3738;
    wire _3739;
    wire _3740;
    reg [7:0] _3741;
    wire [4:0] _3732;
    wire _3733;
    wire _3734;
    reg [7:0] _3735;
    wire [4:0] _3726;
    wire _3727;
    wire _3728;
    reg [7:0] _3729;
    wire [4:0] _3720;
    wire _3721;
    wire _3722;
    reg [7:0] _3723;
    wire [4:0] _3714;
    wire _3715;
    wire _3716;
    reg [7:0] _3717;
    wire [4:0] _3708;
    wire _3709;
    wire _3710;
    reg [7:0] _3711;
    wire [4:0] _3702;
    wire _3703;
    wire _3704;
    reg [7:0] _3705;
    wire [4:0] _3696;
    wire _3697;
    wire _3698;
    reg [7:0] _3699;
    wire [4:0] _3690;
    wire _3691;
    wire _3692;
    reg [7:0] _3693;
    wire [4:0] _3684;
    wire _3685;
    wire _3686;
    reg [7:0] _3687;
    wire [4:0] _3678;
    wire _3679;
    wire _3680;
    reg [7:0] _3681;
    wire [4:0] _3672;
    wire _3673;
    wire _3674;
    reg [7:0] _3675;
    wire [4:0] _3666;
    wire _3667;
    wire _3668;
    reg [7:0] _3669;
    wire [4:0] _3660;
    wire _3661;
    wire _3662;
    reg [7:0] _3663;
    wire [4:0] _3654;
    wire _3655;
    wire _3656;
    reg [7:0] _3657;
    wire [4:0] _3648;
    wire _3649;
    wire _3650;
    reg [7:0] _3651;
    wire [4:0] _3642;
    wire _3643;
    wire _3644;
    reg [7:0] _3645;
    wire [4:0] _3636;
    wire _3637;
    wire _3638;
    reg [7:0] _3639;
    wire [4:0] _3630;
    wire _3631;
    wire _3632;
    reg [7:0] _3633;
    wire [4:0] _3624;
    wire _3625;
    wire _3626;
    reg [7:0] _3627;
    wire [4:0] _3618;
    wire _3619;
    wire _3620;
    reg [7:0] _3621;
    wire [4:0] _3612;
    wire _3613;
    wire _3614;
    reg [7:0] _3615;
    wire [4:0] _3606;
    wire _3607;
    wire _3608;
    reg [7:0] _3609;
    wire [4:0] _3600;
    wire _3601;
    wire _3602;
    reg [7:0] _3603;
    wire [4:0] _3594;
    wire _3595;
    wire _3596;
    reg [7:0] _3597;
    wire [4:0] _3588;
    wire _3589;
    wire _3590;
    reg [7:0] _3591;
    wire _3583;
    wire _3584;
    reg [7:0] _3585;
    wire [4:0] _3563;
    wire [4:0] _3564;
    wire [4:0] _3558;
    wire [4:0] _3559;
    wire [4:0] _3565;
    reg [4:0] _3568;
    wire [4:0] _121;
    wire _3577;
    wire _3578;
    reg [7:0] _3579;
    wire [4:0] _3572;
    wire [4:0] _3573;
    wire [4:0] _122;
    reg [4:0] _3562;
    reg [7:0] _3766;
    wire [31:0] _3767;
    wire [31:0] _3768;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3770;
    wire [1:0] _3477;
    wire [1:0] _3479;
    reg [1:0] _3771;
    reg _3774;
    reg [1:0] _3777;
    reg _3780;
    wire _3781;
    wire _3782;
    wire _3783;
    wire [7:0] _3934;
    wire [7:0] _3935;
    wire [7:0] _3808;
    wire [7:0] _3807;
    wire [7:0] _3809;
    wire [7:0] _3805;
    wire [7:0] _3804;
    wire [7:0] _3803;
    wire [7:0] _3802;
    reg [7:0] _3806;
    wire [7:0] _3810;
    wire [7:0] _3811;
    wire [7:0] _3800;
    wire [7:0] _3801;
    wire [7:0] _3812;
    wire [7:0] _3852;
    wire [7:0] _3853;
    wire [7:0] _3855;
    wire [7:0] _3857;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3936;
    wire [7:0] _139;
    wire [7:0] _6321;
    wire _3931;
    wire _3930;
    wire _3928;
    wire _3929;
    wire _3927;
    wire _3926;
    wire _3925;
    wire [2:0] _3924;
    reg _3932;
    wire _3922;
    wire _3921;
    wire _3919;
    wire _3920;
    wire _3918;
    wire _3917;
    wire _3916;
    wire [2:0] _3915;
    reg _3923;
    wire _3913;
    wire _3912;
    wire _3910;
    wire _3911;
    wire _3909;
    wire _3908;
    wire _3907;
    wire [2:0] _3906;
    reg _3914;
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
    wire [3:0] _6312;
    wire [7:0] _6314;
    wire [5:0] _6308;
    wire [7:0] _6310;
    wire [6:0] _6304;
    wire [7:0] _6306;
    wire _6303;
    wire [7:0] _6307;
    wire _6302;
    wire [7:0] _6311;
    wire _6301;
    wire [7:0] _6315;
    wire [7:0] _6316;
    wire [3:0] _3847;
    wire [7:0] _3849;
    wire [5:0] _3843;
    wire [7:0] _3845;
    wire [6:0] _3839;
    wire [7:0] _3841;
    wire [7:0] _3836;
    wire [7:0] _3835;
    reg [7:0] _3838;
    wire _3828;
    wire [7:0] _3842;
    wire _3827;
    wire [7:0] _3846;
    wire _3826;
    wire [7:0] _3850;
    wire _3813;
    wire f_a_tx_en;
    wire [7:0] _3851;
    wire [7:0] _6299;
    wire [7:0] _6294;
    wire [7:0] _6293;
    wire [7:0] _6295;
    wire [7:0] _6291;
    wire [7:0] _6290;
    wire [7:0] _6289;
    wire [7:0] _6288;
    reg [7:0] _6292;
    wire [7:0] _6296;
    wire [7:0] _6297;
    wire [7:0] _3797;
    wire [7:0] _3796;
    wire [7:0] _3798;
    wire [7:0] _3794;
    wire [7:0] _3793;
    wire [7:0] _3792;
    wire [7:0] _3791;
    reg [7:0] _3795;
    wire [7:0] f_a_mask;
    wire [7:0] _6286;
    wire [7:0] _6287;
    wire [7:0] _6298;
    wire [7:0] _6300;
    wire [7:0] _6317;
    wire _3785;
    wire f_drive;
    wire _3787;
    wire [7:0] _6318;
    wire [6:0] _2840;
    wire _2841;
    wire [6:0] _2838;
    wire _2839;
    wire _2842;
    wire [31:0] _141;
    wire [31:0] _6279;
    wire [31:0] _4048;
    wire [30:0] _4046;
    wire [31:0] _4047;
    wire [31:0] _4049;
    wire [30:0] _4043;
    wire [31:0] _4044;
    wire [30:0] _4036;
    wire [31:0] _4037;
    wire [31:0] _4039;
    wire [30:0] _4033;
    wire [31:0] _4034;
    wire [30:0] _4026;
    wire [31:0] _4027;
    wire [31:0] _4029;
    wire [30:0] _4023;
    wire [31:0] _4024;
    wire [30:0] _4016;
    wire [31:0] _4017;
    wire [31:0] _4019;
    wire [30:0] _4013;
    wire [31:0] _4014;
    wire [30:0] _4006;
    wire [31:0] _4007;
    wire [31:0] _4009;
    wire [30:0] _4003;
    wire [31:0] _4004;
    wire [30:0] _3996;
    wire [31:0] _3997;
    wire [31:0] _3999;
    wire [30:0] _3993;
    wire [31:0] _3994;
    wire [30:0] _3986;
    wire [31:0] _3987;
    wire [31:0] _3989;
    wire [30:0] _3983;
    wire [31:0] _3984;
    wire [30:0] _3976;
    wire [31:0] _3977;
    wire [31:0] _3979;
    wire [30:0] _3973;
    wire [31:0] _3974;
    wire [7:0] _3967;
    wire [7:0] _3966;
    wire [7:0] _3965;
    wire [7:0] _3964;
    wire [7:0] _3963;
    wire [7:0] _3962;
    wire [7:0] _3961;
    wire [7:0] _3960;
    wire [7:0] _3959;
    wire [7:0] _3958;
    wire [7:0] _3957;
    wire [7:0] _3956;
    wire [7:0] _3955;
    wire [7:0] _3954;
    wire [7:0] _3953;
    wire [7:0] _3952;
    wire [12:0] _3949;
    wire [12:0] _3950;
    wire [3:0] _3951;
    reg [7:0] _3968;
    wire [23:0] _3948;
    wire [31:0] _3969;
    wire _3946;
    wire _3947;
    wire [31:0] _4051;
    wire [31:0] _3944;
    wire [31:0] _4052;
    wire [31:0] _142;
    reg [31:0] _3942;
    wire [31:0] _3970;
    wire _3971;
    wire [31:0] _3980;
    wire _3981;
    wire [31:0] _3990;
    wire _3991;
    wire [31:0] _4000;
    wire _4001;
    wire [31:0] _4010;
    wire _4011;
    wire [31:0] _4020;
    wire _4021;
    wire [31:0] _4030;
    wire _4031;
    wire [31:0] _4040;
    wire _4041;
    wire [31:0] _4050;
    wire [31:0] _6280;
    wire f_sw_match;
    wire _6282;
    wire _6284;
    wire _6273;
    wire _6274;
    wire _6276;
    wire _6278;
    wire [12:0] _4056;
    wire [12:0] _4054;
    wire [12:0] _4057;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6269;
    wire _145;
    wire _6263;
    wire _6264;
    wire _6265;
    wire _6266;
    wire _6271;
    wire _3938;
    wire [1:0] _6255;
    wire [1:0] _6251;
    wire [1:0] _2968;
    wire _6242;
    wire [1:0] _6244;
    wire _6241;
    wire [1:0] _6246;
    wire _6240;
    wire [1:0] _6248;
    wire [1:0] _6249;
    wire [7:0] _1494;
    wire _1496;
    wire _1487;
    wire [15:0] _1482;
    wire _1483;
    wire _1484;
    wire _1481;
    wire _1485;
    wire _1488;
    wire [3:0] _1478;
    wire _1480;
    wire _1489;
    wire _1476;
    wire _1472;
    wire _1473;
    wire _1470;
    wire _1474;
    wire _1477;
    wire _1468;
    wire [15:0] _1463;
    wire _1464;
    wire _1461;
    wire _1465;
    wire _1459;
    wire _1466;
    wire _1469;
    wire [1:0] _1458;
    reg _1490;
    wire _1457;
    wire _1491;
    wire [15:0] _1442;
    wire _1444;
    wire [16:0] _1437;
    wire [15:0] _1433;
    wire [16:0] _1434;
    wire [16:0] _1435;
    reg [16:0] _1438;
    wire _1439;
    wire _1440;
    wire [15:0] _1429;
    wire _1431;
    wire [13:0] _1421;
    wire [16:0] _1422;
    wire [15:0] _1419;
    wire [16:0] _1420;
    wire [16:0] _1423;
    reg [16:0] _1426;
    wire [16:0] _1418;
    wire _1427;
    wire _1428;
    wire _1432;
    wire _1441;
    wire [1:0] _1360;
    reg [15:0] _1415;
    wire _1417;
    wire _1445;
    wire [7:0] _1409;
    wire _1411;
    wire _1412;
    wire _1408;
    wire _1413;
    wire [7:0] _1402;
    wire [7:0] _1400;
    wire [7:0] _1401;
    wire [7:0] _1403;
    wire _1405;
    wire _1406;
    wire _1414;
    wire _1446;
    wire _1456;
    wire _1492;
    wire _1493;
    wire _1497;
    wire f_fire3;
    wire [7:0] _985;
    wire _987;
    wire _973;
    wire _969;
    wire _970;
    wire _967;
    wire _971;
    wire _974;
    wire [3:0] _964;
    wire _966;
    wire _975;
    wire _959;
    wire _955;
    wire _956;
    wire _953;
    wire _957;
    wire _960;
    wire _951;
    wire [15:0] _946;
    wire _947;
    wire _941;
    wire _948;
    wire _939;
    wire _949;
    wire _952;
    wire [1:0] _938;
    reg _976;
    wire _937;
    wire _977;
    wire [15:0] _843;
    wire _845;
    wire [15:0] _834;
    wire [16:0] _835;
    wire [16:0] _836;
    reg [16:0] _839;
    wire _840;
    wire _841;
    wire [15:0] _830;
    wire _832;
    wire [16:0] _823;
    wire [15:0] _583;
    wire [16:0] _584;
    wire [16:0] _824;
    reg [16:0] _827;
    wire [16:0] _536;
    wire _828;
    wire _829;
    wire _833;
    wire _842;
    wire [1:0] _522;
    reg [15:0] _532;
    wire _534;
    wire _846;
    wire [7:0] _516;
    wire _518;
    wire _519;
    wire _502;
    wire _520;
    wire [7:0] _495;
    wire [7:0] _493;
    wire [7:0] _494;
    wire [7:0] _496;
    wire _498;
    wire [127:0] _473;
    wire _6230;
    wire [127:0] _6231;
    wire [2:0] _6222;
    wire [2:0] _6224;
    wire [2:0] _6218;
    wire _6213;
    wire [2:0] _6215;
    wire [7:0] _2959;
    wire _2961;
    wire _2962;
    wire _2957;
    wire _2958;
    wire f_unexp_now;
    wire _4061;
    wire _4062;
    wire _4064;
    wire _4065;
    wire _4060;
    wire _4058;
    wire _4066;
    wire _146;
    reg _2954;
    wire _2955;
    wire [15:0] _6207;
    wire [15:0] _6203;
    wire [15:0] _6204;
    wire _6200;
    wire _6201;
    wire _6202;
    wire [15:0] _6205;
    wire _6197;
    wire _2670;
    wire _2671;
    wire _2668;
    wire _2672;
    wire _1889;
    wire [5:0] _1887;
    wire [5:0] _4115;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _4107;
    wire [5:0] _4106;
    wire [5:0] _4108;
    wire _4104;
    wire _4103;
    wire _4105;
    wire [5:0] _4109;
    wire [5:0] _4100;
    wire [5:0] _4099;
    wire [5:0] _4101;
    wire _4097;
    wire _4096;
    wire _4098;
    wire [5:0] _4102;
    wire _1450;
    wire _1449;
    wire _1451;
    wire _1452;
    wire _1453;
    wire [3:0] _1447;
    reg _1454;
    wire _1455;
    wire _4094;
    wire _4092;
    wire _4090;
    wire _851;
    wire _850;
    wire _852;
    wire _856;
    wire _857;
    wire [3:0] _848;
    reg _929;
    wire _930;
    wire _4089;
    wire _4091;
    wire _4093;
    wire _4095;
    wire [5:0] _4110;
    wire _4111;
    wire _4112;
    wire _4088;
    wire _4113;
    wire _4083;
    wire _4084;
    wire _4085;
    wire _4078;
    wire _4079;
    wire _4080;
    wire _4073;
    wire _4074;
    wire _4075;
    wire [5:0] _149;
    wire [5:0] _4082;
    wire [5:0] _4077;
    wire [5:0] _4072;
    wire [7:0] _1303;
    wire _1305;
    wire _1296;
    wire _1292;
    wire _1293;
    wire _1290;
    wire _1294;
    wire _1297;
    wire [3:0] _1287;
    wire _1289;
    wire _1298;
    wire _1285;
    wire _1281;
    wire _1282;
    wire _1279;
    wire _1283;
    wire _1286;
    wire _1277;
    wire [15:0] _1272;
    wire _1273;
    wire _1267;
    wire _1274;
    wire _1265;
    wire _1275;
    wire _1278;
    wire [1:0] _1264;
    reg _1299;
    wire _1263;
    wire _1300;
    wire _1256;
    wire _1255;
    wire _1257;
    wire _1258;
    wire _1259;
    wire [3:0] _1253;
    reg _1260;
    wire _1261;
    wire [15:0] _1248;
    wire _1250;
    wire [15:0] _1239;
    wire [16:0] _1240;
    wire [16:0] _1241;
    reg [16:0] _1244;
    wire _1245;
    wire _1246;
    wire [15:0] _1235;
    wire _1237;
    wire [16:0] _1228;
    wire [15:0] _1186;
    wire [16:0] _1187;
    wire [16:0] _1229;
    reg [16:0] _1232;
    wire [16:0] _1184;
    wire _1233;
    wire _1234;
    wire _1238;
    wire _1247;
    wire [1:0] _1180;
    reg [15:0] _1181;
    wire _1183;
    wire _1251;
    wire [7:0] _1174;
    wire _1176;
    wire _1177;
    wire _1173;
    wire _1178;
    wire [7:0] _1167;
    wire [7:0] _1165;
    wire [7:0] _1166;
    wire [7:0] _1168;
    wire _1170;
    wire _1171;
    wire _1179;
    wire _1252;
    wire _1262;
    wire _1301;
    wire _1302;
    wire _1306;
    wire f_fire2;
    wire [1:0] _1310;
    wire _1019;
    wire f_valid3;
    wire [7:0] _1009;
    wire f_valid2;
    wire [7:0] _1003;
    wire [7:0] _997;
    wire [7:0] _991;
    wire [7:0] _992;
    wire [7:0] _998;
    wire [7:0] _1004;
    wire [7:0] f_relevant;
    wire [7:0] _1011;
    wire _1013;
    wire _1014;
    wire f_amb_now;
    wire _1016;
    wire _1020;
    wire [7:0] _983;
    wire [7:0] _4120;
    wire [7:0] _4121;
    wire _4117;
    wire [7:0] _4119;
    wire _4116;
    wire [7:0] _4122;
    wire [7:0] _4124;
    wire [7:0] _150;
    reg [7:0] _982;
    wire [7:0] f_multi_eff;
    wire [7:0] _1160;
    wire _1162;
    wire _1153;
    wire _1149;
    wire _1150;
    wire _1147;
    wire _1151;
    wire _1154;
    wire [15:0] _962;
    wire _4129;
    wire _4128;
    wire _4130;
    wire _4127;
    wire _4131;
    wire _4126;
    wire _4132;
    wire [14:0] _4125;
    wire [15:0] _4133;
    wire [15:0] _151;
    reg [15:0] _963;
    wire [3:0] _1144;
    wire _1146;
    wire _1155;
    wire _1142;
    wire _1138;
    wire _1139;
    wire _1136;
    wire _1140;
    wire _1143;
    wire _1134;
    wire [15:0] _1129;
    wire _1130;
    wire _1124;
    wire _1131;
    wire _1122;
    wire _1132;
    wire _1135;
    wire [1:0] _1121;
    reg _1156;
    wire [1:0] _153;
    wire [1:0] _4134;
    wire [1:0] _154;
    reg [1:0] _934;
    wire _936;
    wire _1120;
    wire _1157;
    wire _4138;
    wire _4136;
    wire _4139;
    wire _4141;
    wire _4143;
    wire _155;
    reg _928;
    wire [7:0] _4641;
    wire _4642;
    wire [7:0] _4607;
    wire [7:0] _4608;
    wire [15:0] _4609;
    wire [15:0] _4603;
    wire [14:0] _4601;
    wire [15:0] _4602;
    wire [15:0] _4604;
    wire [14:0] _4598;
    wire [15:0] _4599;
    wire [14:0] _4591;
    wire [15:0] _4592;
    wire [15:0] _4594;
    wire [14:0] _4588;
    wire [15:0] _4589;
    wire [14:0] _4581;
    wire [15:0] _4582;
    wire [15:0] _4584;
    wire [14:0] _4578;
    wire [15:0] _4579;
    wire [14:0] _4571;
    wire [15:0] _4572;
    wire [15:0] _4574;
    wire [14:0] _4568;
    wire [15:0] _4569;
    wire [14:0] _4561;
    wire [15:0] _4562;
    wire [15:0] _4564;
    wire [14:0] _4558;
    wire [15:0] _4559;
    wire [14:0] _4551;
    wire [15:0] _4552;
    wire [15:0] _4554;
    wire [14:0] _4548;
    wire [15:0] _4549;
    wire [14:0] _4541;
    wire [15:0] _4542;
    wire [15:0] _4544;
    wire [14:0] _4538;
    wire [15:0] _4539;
    wire [14:0] _4531;
    wire [15:0] _4532;
    wire [15:0] _4534;
    wire [14:0] _4528;
    wire [15:0] _4529;
    wire [15:0] _4524;
    wire [15:0] _4525;
    wire _4526;
    wire [15:0] _4535;
    wire _4536;
    wire [15:0] _4545;
    wire _4546;
    wire [15:0] _4555;
    wire _4556;
    wire [15:0] _4565;
    wire _4566;
    wire [15:0] _4575;
    wire _4576;
    wire [15:0] _4585;
    wire _4586;
    wire [15:0] _4595;
    wire _4596;
    wire [15:0] _4605;
    wire [7:0] _4519;
    wire [6:0] _4516;
    wire [7:0] _4518;
    wire [7:0] _4520;
    wire [6:0] _4513;
    wire [7:0] _4515;
    wire [6:0] _4506;
    wire [7:0] _4508;
    wire [7:0] _4510;
    wire [6:0] _4503;
    wire [7:0] _4505;
    wire [6:0] _4496;
    wire [7:0] _4498;
    wire [7:0] _4500;
    wire [6:0] _4493;
    wire [7:0] _4495;
    wire [6:0] _4486;
    wire [7:0] _4488;
    wire [7:0] _4490;
    wire [6:0] _4483;
    wire [7:0] _4485;
    wire [6:0] _4476;
    wire [7:0] _4478;
    wire [7:0] _4480;
    wire [6:0] _4473;
    wire [7:0] _4475;
    wire [6:0] _4466;
    wire [7:0] _4468;
    wire [7:0] _4470;
    wire [6:0] _4463;
    wire [7:0] _4465;
    wire [6:0] _4456;
    wire [7:0] _4458;
    wire [7:0] _4460;
    wire [6:0] _4453;
    wire [7:0] _4455;
    wire [6:0] _4446;
    wire [7:0] _4448;
    wire [7:0] _4450;
    wire [6:0] _4443;
    wire [7:0] _4445;
    reg [7:0] _4439;
    wire _4165;
    wire [7:0] _4440;
    wire [7:0] _4164;
    wire [7:0] _4441;
    wire _4442;
    wire [7:0] _4451;
    wire _4452;
    wire [7:0] _4461;
    wire _4462;
    wire [7:0] _4471;
    wire _4472;
    wire [7:0] _4481;
    wire _4482;
    wire [7:0] _4491;
    wire _4492;
    wire [7:0] _4501;
    wire _4502;
    wire [7:0] _4511;
    wire _4512;
    wire [7:0] _4521;
    wire [15:0] _4522;
    wire _4158;
    wire [15:0] _4161;
    wire _4613;
    wire [15:0] _4615;
    wire [15:0] _4611;
    wire [15:0] _4616;
    wire [15:0] _156;
    reg [15:0] _2434;
    wire _4632;
    wire _4628;
    wire _4626;
    wire _4627;
    wire _4629;
    wire _4624;
    wire _4630;
    wire _4634;
    wire _4636;
    wire _157;
    reg _4156;
    wire [15:0] _4162;
    reg [15:0] _4610;
    wire _4640;
    wire _4638;
    wire _4643;
    wire _4149;
    reg _4152;
    wire _4148;
    wire _4153;
    wire _4644;
    wire [1:0] _4144;
    wire _4146;
    wire _4147;
    wire _4646;
    wire _158;
    reg _924;
    wire [15:0] _4653;
    wire [15:0] _4654;
    wire _4656;
    wire _4647;
    wire _4657;
    wire _4659;
    wire _4660;
    wire _4661;
    wire _4662;
    wire _4664;
    wire _4666;
    wire _159;
    reg _921;
    wire [2:0] _161;
    wire [1:0] _915;
    wire _917;
    wire _918;
    wire _925;
    wire [15:0] _163;
    wire [15:0] _165;
    wire [15:0] _4704;
    wire [15:0] _4705;
    wire [15:0] _4706;
    wire _4708;
    wire _4679;
    wire _4680;
    wire _4682;
    wire _4683;
    wire _4684;
    wire _4685;
    wire _4687;
    wire _166;
    reg g_crc_bad;
    wire _4681;
    wire _4698;
    wire [5:0] _4696;
    wire _4697;
    wire _4699;
    wire _4700;
    wire _4701;
    wire _4702;
    wire _4703;
    wire _4691;
    wire _4689;
    wire _4688;
    wire _4690;
    wire _4692;
    wire _167;
    reg g_resid_chk;
    wire _4709;
    wire _4711;
    wire _4713;
    wire _168;
    reg _914;
    wire _4717;
    wire _4715;
    wire _4718;
    wire _4720;
    wire _4722;
    wire _169;
    reg _906;
    wire [15:0] _4729;
    wire [15:0] _4730;
    wire _4732;
    wire _4723;
    wire _4733;
    wire _4735;
    wire _4736;
    wire _4737;
    wire _4738;
    wire _4740;
    wire _4742;
    wire _170;
    reg _903;
    wire [15:0] _172;
    wire [15:0] _174;
    wire [15:0] _4780;
    wire [15:0] _4781;
    wire [15:0] _4782;
    wire _4784;
    wire _4755;
    wire _4756;
    wire _4758;
    wire _4759;
    wire _4760;
    wire _4761;
    wire _4763;
    wire _175;
    reg g_crc_bad_0;
    wire _4757;
    wire _4774;
    wire _4773;
    wire _4775;
    wire _4776;
    wire _4777;
    wire _4778;
    wire _4779;
    wire _4767;
    wire _4765;
    wire _4764;
    wire _4766;
    wire _4768;
    wire _176;
    reg g_resid_chk_0;
    wire _4785;
    wire _4787;
    wire _4789;
    wire _177;
    reg _900;
    wire [7:0] _179;
    wire [6:0] _891;
    wire [6:0] _890;
    wire _892;
    wire _888;
    wire _886;
    wire _884;
    wire _882;
    wire _880;
    wire _878;
    wire _876;
    wire _875;
    wire _877;
    wire _879;
    wire _881;
    wire _883;
    wire _885;
    wire _887;
    wire f_flag6;
    wire [5:0] _873;
    wire [5:0] _4827;
    wire [5:0] _4825;
    wire [5:0] _4828;
    wire [5:0] _4821;
    wire [5:0] _4822;
    wire _4817;
    wire _4811;
    wire _4812;
    wire _4800;
    wire _4799;
    wire _4801;
    wire _4794;
    wire _4795;
    wire _4802;
    wire _4791;
    wire _4790;
    wire _4792;
    wire _4793;
    wire _4804;
    wire _180;
    reg _4798;
    wire _4813;
    wire _4810;
    wire _4814;
    wire _4807;
    wire _4808;
    wire _4619;
    wire _4617;
    wire _4618;
    wire _4620;
    reg _4623;
    wire _4805;
    wire _4806;
    wire _4809;
    wire _4815;
    wire _181;
    wire _4818;
    wire _4816;
    wire _4819;
    wire [5:0] _4830;
    reg [5:0] _4833;
    wire [5:0] f_rx_rc;
    wire _3552;
    wire _3569;
    wire _184;
    wire _3570;
    wire _3555;
    wire _3553;
    wire _4840;
    wire _4836;
    wire _4834;
    wire _4835;
    wire _4837;
    wire _4841;
    wire f_rx_push;
    wire _3554;
    wire _3556;
    wire _4823;
    wire [5:0] _4829;
    wire [5:0] _4842;
    reg [5:0] _4845;
    wire [5:0] f_rx_used;
    wire _874;
    wire _870;
    wire [6:0] _4865;
    wire [7:0] _4866;
    wire [3:0] _4861;
    wire [7:0] _4862;
    wire [5:0] _4858;
    wire [7:0] _4859;
    wire [6:0] _4855;
    wire [7:0] _4856;
    wire [1:0] _3832;
    wire _3830;
    wire [1:0] _3833;
    reg [7:0] _4864;
    wire [7:0] _4867;
    wire _4853;
    wire _4852;
    wire _4851;
    wire _4850;
    wire _4849;
    wire _4848;
    wire _4847;
    wire _4846;
    wire [7:0] _4854;
    wire [7:0] _4436;
    reg [7:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _187;
    reg [7:0] f_tx_sr;
    wire _866;
    wire [7:0] _189;
    wire [7:0] _4882;
    wire [7:0] _191;
    wire _193;
    wire [7:0] _4883;
    wire [7:0] _4880;
    wire [1:0] _4876;
    wire [1:0] _4875;
    wire [1:0] _4877;
    wire [1:0] _4873;
    wire [1:0] _4872;
    wire [1:0] _4871;
    wire [1:0] _4870;
    reg [1:0] _4874;
    wire [1:0] _4878;
    reg [7:0] _4884;
    wire [7:0] _4885;
    wire [7:0] _194;
    reg [7:0] _860;
    wire _862;
    wire f_tx_head_mark;
    wire _4892;
    wire _4894;
    wire _4889;
    wire _4887;
    wire _4890;
    wire _4891;
    wire _4895;
    wire _195;
    reg f_tx_last;
    wire _1113;
    wire _1112;
    wire _1114;
    wire _1115;
    wire _1116;
    wire [3:0] _1110;
    reg _1117;
    wire _1118;
    wire [15:0] _1105;
    wire _1107;
    wire [15:0] _1096;
    wire [16:0] _1097;
    wire [16:0] _1098;
    reg [16:0] _1101;
    wire _1102;
    wire _1103;
    wire [15:0] _1092;
    wire _1094;
    wire [16:0] _1085;
    wire [15:0] _1043;
    wire [16:0] _1044;
    wire [16:0] _1086;
    reg [16:0] _1089;
    wire [16:0] _1041;
    wire _1090;
    wire _1091;
    wire _1095;
    wire _1104;
    wire [15:0] _4918;
    wire [15:0] _4912;
    wire _4908;
    wire _4909;
    wire _4910;
    wire [15:0] _4913;
    wire _4905;
    wire _4906;
    wire [15:0] _4919;
    wire [15:0] _4921;
    wire [15:0] _196;
    reg [15:0] _531;
    wire _1346;
    wire [2:0] _1348;
    wire _1343;
    wire [2:0] _1345;
    wire _1349;
    wire [2:0] _1350;
    wire _1338;
    wire [2:0] _1340;
    wire _1335;
    wire [2:0] _1337;
    wire _1341;
    wire [2:0] _1342;
    wire _1351;
    wire [2:0] _1352;
    wire _1328;
    wire [2:0] _1330;
    wire _1325;
    wire [2:0] _1327;
    wire _1331;
    wire [2:0] _1332;
    wire _1320;
    wire [2:0] _1322;
    wire [111:0] _1315;
    wire [7:0] _1316;
    wire _1317;
    wire [2:0] _1319;
    wire _1323;
    wire [2:0] _1324;
    wire _1333;
    wire [2:0] _1334;
    wire _1353;
    wire [2:0] _1354;
    reg [2:0] f_adjage3;
    wire _1219;
    wire [2:0] _1221;
    wire _1216;
    wire [2:0] _1218;
    wire _1222;
    wire [2:0] _1223;
    wire _1211;
    wire [2:0] _1213;
    wire _1208;
    wire [2:0] _1210;
    wire _1214;
    wire [2:0] _1215;
    wire _1224;
    wire [2:0] _1225;
    wire _1201;
    wire [2:0] _1203;
    wire _1198;
    wire [2:0] _1200;
    wire _1204;
    wire [2:0] _1205;
    wire _1193;
    wire [2:0] _1195;
    wire [111:0] _1185;
    wire [7:0] _1189;
    wire _1190;
    wire [2:0] _1192;
    wire _1196;
    wire [2:0] _1197;
    wire _1206;
    wire [2:0] _1207;
    wire _1226;
    wire [2:0] _1227;
    reg [2:0] f_adjage2;
    wire _1076;
    wire [2:0] _1078;
    wire _1073;
    wire [2:0] _1075;
    wire _1079;
    wire [2:0] _1080;
    wire _1068;
    wire [2:0] _1070;
    wire _1065;
    wire [2:0] _1067;
    wire _1071;
    wire [2:0] _1072;
    wire _1081;
    wire [2:0] _1082;
    wire _1058;
    wire [2:0] _1060;
    wire _1055;
    wire [2:0] _1057;
    wire _1061;
    wire [2:0] _1062;
    wire _1050;
    wire [2:0] _1052;
    wire [111:0] _1042;
    wire [7:0] _1046;
    wire _1047;
    wire [2:0] _1049;
    wire _1053;
    wire [2:0] _1054;
    wire _1063;
    wire [2:0] _1064;
    wire _1083;
    wire [2:0] _1084;
    reg [2:0] f_adjage1;
    wire [2:0] _813;
    wire [2:0] _810;
    wire _4923;
    wire [2:0] _4925;
    wire _4922;
    wire [2:0] _4926;
    wire [2:0] _197;
    reg [2:0] f_tage0;
    wire _805;
    wire _806;
    wire _800;
    wire _807;
    wire _808;
    wire [2:0] _811;
    wire _797;
    wire _798;
    wire _796;
    wire _799;
    wire [2:0] _814;
    wire _793;
    wire _794;
    wire [2:0] _815;
    wire _791;
    wire [2:0] _816;
    wire [2:0] _787;
    wire [2:0] _784;
    wire _4928;
    wire [2:0] _4930;
    wire _4927;
    wire [2:0] _4931;
    wire [2:0] _198;
    reg [2:0] f_tage1;
    wire _779;
    wire _780;
    wire _774;
    wire _781;
    wire _782;
    wire [2:0] _785;
    wire _771;
    wire _772;
    wire _770;
    wire _773;
    wire [2:0] _788;
    wire _767;
    wire _768;
    wire [2:0] _789;
    wire _765;
    wire [2:0] _790;
    wire _817;
    wire [2:0] _818;
    wire [2:0] _759;
    wire [2:0] _756;
    wire _4933;
    wire [2:0] _4935;
    wire _4932;
    wire [2:0] _4936;
    wire [2:0] _199;
    reg [2:0] f_tage2;
    wire _751;
    wire _752;
    wire _746;
    wire _753;
    wire _754;
    wire [2:0] _757;
    wire _743;
    wire _744;
    wire _742;
    wire _745;
    wire [2:0] _760;
    wire _739;
    wire _740;
    wire [2:0] _761;
    wire _737;
    wire [2:0] _762;
    wire [2:0] _733;
    wire [2:0] _730;
    wire _4938;
    wire [2:0] _4940;
    wire _4937;
    wire [2:0] _4941;
    wire [2:0] _200;
    reg [2:0] f_tage3;
    wire _725;
    wire _726;
    wire _720;
    wire _727;
    wire _728;
    wire [2:0] _731;
    wire _717;
    wire _718;
    wire _716;
    wire _719;
    wire [2:0] _734;
    wire _713;
    wire _714;
    wire [2:0] _735;
    wire _711;
    wire [2:0] _736;
    wire _763;
    wire [2:0] _764;
    wire _819;
    wire [2:0] _820;
    wire [2:0] _703;
    wire [2:0] _700;
    wire _4943;
    wire [2:0] _4945;
    wire _4942;
    wire [2:0] _4946;
    wire [2:0] _201;
    reg [2:0] f_tage4;
    wire _695;
    wire _696;
    wire _690;
    wire _697;
    wire _698;
    wire [2:0] _701;
    wire _687;
    wire _688;
    wire _686;
    wire _689;
    wire [2:0] _704;
    wire _683;
    wire _684;
    wire [2:0] _705;
    wire _681;
    wire [2:0] _706;
    wire [2:0] _677;
    wire [2:0] _674;
    wire _4948;
    wire [2:0] _4950;
    wire _4947;
    wire [2:0] _4951;
    wire [2:0] _202;
    reg [2:0] f_tage5;
    wire _669;
    wire _670;
    wire _664;
    wire _671;
    wire _672;
    wire [2:0] _675;
    wire _661;
    wire _662;
    wire _660;
    wire _663;
    wire [2:0] _678;
    wire _657;
    wire _658;
    wire [2:0] _679;
    wire _655;
    wire [2:0] _680;
    wire _707;
    wire [2:0] _708;
    wire [2:0] _649;
    wire [2:0] _646;
    wire _4953;
    wire [2:0] _4955;
    wire _4952;
    wire [2:0] _4956;
    wire [2:0] _203;
    reg [2:0] f_tage6;
    wire _641;
    wire _642;
    wire _636;
    wire _643;
    wire _644;
    wire [2:0] _647;
    wire _633;
    wire _634;
    wire _632;
    wire _635;
    wire [2:0] _650;
    wire _629;
    wire _630;
    wire [2:0] _651;
    wire _627;
    wire [2:0] _652;
    wire [2:0] _623;
    wire [2:0] _620;
    wire _4958;
    wire [2:0] _4960;
    wire _4957;
    wire [2:0] _4961;
    wire [2:0] _204;
    reg [2:0] f_tage7;
    wire _601;
    wire _602;
    wire _596;
    wire _603;
    wire _618;
    wire [2:0] _621;
    wire _593;
    wire _594;
    wire _592;
    wire _595;
    wire [2:0] _624;
    wire _589;
    wire _590;
    wire [2:0] _625;
    wire [63:0] _4968;
    wire [63:0] _4967;
    wire [63:0] _4969;
    wire [63:0] _4966;
    wire [127:0] _4970;
    wire _4964;
    wire [127:0] _4965;
    wire [127:0] _4971;
    wire _4962;
    wire [127:0] _4972;
    wire [127:0] _205;
    reg [127:0] _483;
    wire _574;
    wire _575;
    wire [127:0] _576;
    wire [127:0] _580;
    wire [1:0] _4973;
    wire _4975;
    wire _4976;
    wire [127:0] _4977;
    wire [127:0] _206;
    reg [127:0] f_shadow1;
    wire _4980;
    wire [127:0] _4981;
    wire [127:0] _4982;
    wire _4978;
    wire [127:0] _4983;
    wire [127:0] _207;
    reg [127:0] _480;
    wire _566;
    wire _567;
    wire [127:0] _568;
    wire [127:0] _572;
    wire [1:0] _4984;
    wire _4986;
    wire _4987;
    wire [127:0] _4988;
    wire [127:0] _208;
    reg [127:0] f_shadow2;
    wire _4991;
    wire [127:0] _4992;
    wire [127:0] _4993;
    wire _4989;
    wire [127:0] _4994;
    wire [127:0] _209;
    reg [127:0] _477;
    wire _558;
    wire _559;
    wire [127:0] _560;
    wire [127:0] _564;
    wire [1:0] _4995;
    wire _4997;
    wire _4998;
    wire [127:0] _4999;
    wire [127:0] _210;
    reg [127:0] f_shadow3;
    wire [127:0] _555;
    wire _546;
    wire _547;
    wire [127:0] _548;
    wire [127:0] _556;
    wire [511:0] _581;
    wire [111:0] _582;
    wire [7:0] _586;
    wire _587;
    wire [2:0] _626;
    wire _653;
    wire [2:0] _654;
    wire _709;
    wire [2:0] _710;
    wire _821;
    wire [2:0] _822;
    reg [2:0] f_adjage0;
    reg [2:0] _4915;
    wire [2:0] _4917;
    wire [15:0] _6153;
    wire [15:0] _6150;
    wire _6146;
    wire _6147;
    wire [8:0] _615;
    wire _616;
    wire [5:0] _613;
    wire [5:0] _612;
    wire _614;
    wire [8:0] _607;
    wire [8:0] _5000;
    wire [8:0] _5001;
    wire [8:0] _5003;
    wire [8:0] _211;
    reg [8:0] _608;
    wire [2:0] _609;
    wire _611;
    wire [1:0] _605;
    reg f_tick;
    wire _6148;
    wire [15:0] _6151;
    wire [2:0] _5009;
    wire [2:0] _5010;
    wire [2:0] _5012;
    wire [2:0] _5013;
    wire [2:0] _212;
    reg [2:0] f_pf_got;
    wire [1:0] _6138;
    wire _6140;
    wire _6127;
    wire _2404;
    wire _2405;
    wire _2399;
    wire _2396;
    wire _2397;
    wire _2393;
    wire _2394;
    wire _6123;
    wire _6121;
    wire _2347;
    wire _2342;
    wire _6103;
    wire _6104;
    wire _6105;
    wire [1:0] _6108;
    wire _6096;
    wire _6097;
    wire _6098;
    wire _6099;
    wire [1:0] _6101;
    wire [2:0] _6082;
    wire [2:0] _6079;
    wire _6075;
    wire _6073;
    wire _6074;
    wire _6076;
    wire [2:0] _6080;
    wire _6071;
    wire [2:0] _6083;
    wire _6084;
    wire [2:0] _6065;
    wire _6061;
    wire _6059;
    wire _6060;
    wire _6062;
    wire [2:0] _6066;
    wire _6057;
    wire [2:0] _6068;
    wire _6069;
    wire _6085;
    wire _6086;
    wire _6087;
    wire _6053;
    wire _6051;
    wire _6054;
    wire [15:0] _6046;
    wire _6047;
    wire _6044;
    wire _6048;
    wire _6042;
    wire _6043;
    wire _6049;
    wire _6055;
    wire _6088;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _6038;
    wire _6032;
    wire [1:0] _6034;
    wire [1:0] _6036;
    wire [1:0] _6039;
    wire _5044;
    wire _5045;
    wire _213;
    reg _5016;
    wire _5057;
    wire _5055;
    wire _5056;
    reg _5058;
    wire _5059;
    wire _5060;
    wire _5052;
    wire _5049;
    wire _5046;
    wire _5047;
    wire _5050;
    wire _5051;
    wire _5053;
    wire _5061;
    wire _5063;
    wire _5065;
    wire _5067;
    wire _5069;
    wire _214;
    reg f_lane0_out;
    wire _2480;
    wire _2481;
    wire _2474;
    wire _2475;
    wire _2471;
    wire _216;
    wire _2468;
    wire _2469;
    wire _2470;
    wire _2472;
    wire _2476;
    wire _2477;
    wire _2482;
    wire [1:0] _6041;
    wire _2093;
    wire _2090;
    wire [13:0] _2081;
    wire [15:0] _2082;
    wire [14:0] _2078;
    wire [15:0] _2079;
    wire [15:0] _2083;
    wire [14:0] _2075;
    wire [15:0] _2076;
    wire _2073;
    wire [15:0] _2084;
    reg [15:0] _2087;
    wire _2088;
    wire _2072;
    wire _2089;
    wire _2064;
    wire [17:0] _2041;
    wire [18:0] _2037;
    wire [18:0] _2035;
    reg [18:0] _2038;
    wire _2039;
    wire _2040;
    wire [18:0] _2042;
    wire [17:0] _2033;
    wire _2031;
    wire _2032;
    wire [18:0] _2034;
    wire _2043;
    wire [17:0] _2028;
    wire _2023;
    wire _2022;
    wire _2024;
    wire [16:0] _2018;
    wire _2011;
    wire [1:0] _2012;
    wire [3:0] _2013;
    wire [7:0] _2014;
    wire [15:0] _2015;
    wire [16:0] _2016;
    wire [16:0] _2009;
    wire [16:0] _2017;
    wire _2002;
    wire _6028;
    wire _6025;
    wire _6026;
    wire _6027;
    wire _2067;
    wire _2068;
    wire [15:0] _2008;
    wire [15:0] _6011;
    wire [15:0] _6012;
    wire [15:0] _6013;
    wire [15:0] _6015;
    wire [15:0] _6017;
    wire _5101;
    wire [16:0] _5093;
    reg [16:0] _5096;
    wire [16:0] _5088;
    wire [16:0] _5087;
    wire [16:0] _5089;
    reg [16:0] _5092;
    wire [7:0] _218;
    wire [8:0] _5105;
    wire [7:0] _5107;
    wire [7:0] _5108;
    wire [7:0] _5109;
    wire [7:0] _5111;
    wire [7:0] _219;
    reg [7:0] _5078;
    wire [8:0] _5104;
    wire [8:0] _5106;
    wire _5112;
    wire _5113;
    wire _5114;
    wire _5116;
    wire _220;
    reg g_extra;
    wire [16:0] _5097;
    wire [16:0] _5083;
    wire _5098;
    wire _5081;
    wire _5080;
    wire _5082;
    wire _5099;
    wire _5102;
    wire _5079;
    wire _5103;
    wire [15:0] _6019;
    wire _5074;
    wire _6008;
    wire _6001;
    wire _2787;
    wire _2780;
    wire [2:0] _222;
    wire [2:0] _5990;
    wire [2:0] _5991;
    wire [2:0] _5986;
    wire _5982;
    wire _5980;
    wire _5981;
    wire _5983;
    wire [2:0] _5987;
    wire _5978;
    wire [2:0] _5992;
    wire [2:0] _5993;
    wire [2:0] _5972;
    wire [2:0] _5973;
    wire [2:0] _5968;
    wire _5964;
    wire _5962;
    wire _5963;
    wire _5965;
    wire [2:0] _5969;
    wire _5960;
    wire [2:0] _5974;
    wire [7:0] _5132;
    wire [7:0] _5133;
    wire [7:0] _223;
    reg [7:0] g_lim;
    wire [15:0] _2137;
    wire [15:0] _225;
    wire [14:0] _4727;
    wire [15:0] _4728;
    wire [15:0] _5134;
    wire [15:0] _5135;
    wire [15:0] _5136;
    wire [15:0] _5138;
    wire [15:0] _226;
    reg [15:0] g_sr;
    wire [3:0] _5124;
    wire [3:0] _228;
    wire _5125;
    wire [3:0] _5126;
    wire [7:0] _5128;
    wire [7:0] _5122;
    wire [7:0] _5129;
    wire [15:0] _5130;
    wire _5131;
    wire _5159;
    wire [5:0] _5145;
    wire _5146;
    wire [9:0] _5141;
    wire _5143;
    wire _5139;
    wire _230;
    wire _5140;
    wire _5144;
    wire _5147;
    wire _5149;
    wire _5150;
    wire _5151;
    wire _5152;
    wire _5153;
    wire _5155;
    wire _5157;
    wire _231;
    reg g_len_cap;
    wire _5160;
    wire _5162;
    wire _232;
    reg g_len_known;
    wire [15:0] _2138;
    wire [15:0] _5952;
    wire [15:0] _5953;
    wire [15:0] _5954;
    wire _5927;
    wire _5040;
    wire _5039;
    wire _5038;
    wire _5037;
    wire _5036;
    wire _5035;
    wire _5034;
    wire _5030;
    wire _5029;
    wire _5028;
    wire _5027;
    wire _5026;
    wire _5025;
    wire _5024;
    wire _5171;
    wire _5173;
    wire _5175;
    wire _233;
    reg _2346;
    wire [7:0] _5179;
    wire [7:0] _234;
    reg [7:0] _5178;
    wire [7:0] _235;
    wire _5017;
    wire _5018;
    wire [7:0] _5019;
    wire _236;
    wire _2785;
    wire [5:0] _5828;
    wire [5:0] _5826;
    wire [5:0] _5829;
    wire _2592;
    wire _4238;
    wire _4235;
    wire _238;
    wire _4236;
    wire _5822;
    wire _2623;
    wire _2624;
    wire _1863;
    wire [2:0] _1857;
    wire _1852;
    wire g_tx_bit;
    wire _1853;
    wire _1854;
    wire _1855;
    wire [2:0] _1858;
    wire _1860;
    wire _1861;
    wire _1826;
    wire _1862;
    wire _1864;
    reg _1867;
    wire _1819;
    wire [5:0] _1810;
    wire _1811;
    wire _1812;
    wire [9:0] _1806;
    wire _1808;
    wire _1809;
    wire _1813;
    wire _5810;
    wire _5811;
    wire _5812;
    wire [1:0] _5815;
    wire _5803;
    wire _5804;
    wire _5805;
    wire _5806;
    wire [1:0] _5808;
    wire [2:0] _5789;
    wire [2:0] _5786;
    wire _5782;
    wire _5780;
    wire _5781;
    wire _5783;
    wire [2:0] _5787;
    wire _5778;
    wire [2:0] _5790;
    wire _5791;
    wire [2:0] _5772;
    wire _5768;
    wire _5766;
    wire _5767;
    wire _5769;
    wire [2:0] _5773;
    wire _5764;
    wire [2:0] _5775;
    wire _5776;
    wire _5792;
    wire _5793;
    wire _5794;
    wire _5760;
    wire _5758;
    wire _5761;
    wire [15:0] _5753;
    wire _5754;
    wire _5751;
    wire _5755;
    wire _5749;
    wire _5750;
    wire _5756;
    wire _5762;
    wire _5795;
    wire [1:0] _5797;
    wire [1:0] _5799;
    wire [1:0] _5745;
    wire _5739;
    wire [1:0] _5741;
    wire [1:0] _5743;
    wire [1:0] _5746;
    wire _5210;
    wire _5211;
    wire _239;
    reg _5182;
    wire _5223;
    wire _5221;
    wire _5222;
    reg _5224;
    wire _5225;
    wire _5226;
    wire _5218;
    wire _5215;
    wire _5212;
    wire _5213;
    wire _5216;
    wire _5217;
    wire _5219;
    wire _5227;
    wire _5229;
    wire _5231;
    wire _5233;
    wire _5235;
    wire _240;
    reg f_lane1_out;
    wire _2541;
    wire _2542;
    wire _1758;
    wire _1755;
    wire [13:0] _1746;
    wire [15:0] _1747;
    wire [14:0] _1743;
    wire [15:0] _1744;
    wire [15:0] _1748;
    wire [14:0] _1740;
    wire [15:0] _1741;
    wire _1738;
    wire [15:0] _1749;
    reg [15:0] _1752;
    wire _1753;
    wire _1737;
    wire _1754;
    wire _1729;
    wire [17:0] _1706;
    wire [18:0] _1700;
    reg [18:0] _1703;
    wire _1704;
    wire _1705;
    wire [18:0] _1707;
    wire [17:0] _1698;
    wire _1696;
    wire _1697;
    wire [18:0] _1699;
    wire _1708;
    wire [17:0] _1693;
    wire _1688;
    wire _1687;
    wire _1689;
    wire [16:0] _1683;
    wire _1676;
    wire [1:0] _1677;
    wire [3:0] _1678;
    wire [7:0] _1679;
    wire [15:0] _1680;
    wire [16:0] _1681;
    wire [16:0] _1674;
    wire [16:0] _1682;
    wire _1667;
    wire _5735;
    wire _5732;
    wire _5733;
    wire _5734;
    wire _1732;
    wire _1733;
    wire [15:0] _1673;
    wire [15:0] _5718;
    wire [15:0] _5719;
    wire [15:0] _5720;
    wire [15:0] _5722;
    wire [15:0] _5724;
    wire _5267;
    wire [16:0] _5259;
    reg [16:0] _5262;
    wire [16:0] _5253;
    wire [16:0] _5255;
    reg [16:0] _5258;
    wire [7:0] _242;
    wire [8:0] _5271;
    wire [7:0] _5273;
    wire [7:0] _5274;
    wire [7:0] _5275;
    wire [7:0] _5277;
    wire [7:0] _243;
    reg [7:0] _5244;
    wire [8:0] _5270;
    wire [8:0] _5272;
    wire _5278;
    wire _5279;
    wire _5280;
    wire _5282;
    wire _244;
    reg g_extra_0;
    wire [16:0] _5263;
    wire [16:0] _5249;
    wire _5264;
    wire _5247;
    wire _5246;
    wire _5248;
    wire _5265;
    wire _5268;
    wire _5245;
    wire _5269;
    wire [15:0] _5726;
    wire _5240;
    wire _5715;
    wire _5708;
    wire _2803;
    wire _2796;
    wire [2:0] _246;
    wire [2:0] _5697;
    wire [2:0] _5698;
    wire [2:0] _5693;
    wire _5689;
    wire _5687;
    wire _5688;
    wire _5690;
    wire [2:0] _5694;
    wire _5685;
    wire [2:0] _5699;
    wire [2:0] _5700;
    wire [2:0] _5679;
    wire [2:0] _5680;
    wire [2:0] _5675;
    wire _5671;
    wire _5669;
    wire _5670;
    wire _5672;
    wire [2:0] _5676;
    wire _5667;
    wire [2:0] _5681;
    wire [7:0] _5298;
    wire [7:0] _5299;
    wire [7:0] _247;
    reg [7:0] g_lim_0;
    wire [15:0] _1802;
    wire [15:0] _249;
    wire [14:0] _4651;
    wire [15:0] _4652;
    wire [15:0] _5300;
    wire [15:0] _5301;
    wire [15:0] _5302;
    wire [15:0] _5304;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [3:0] _5290;
    wire [3:0] _252;
    wire _5291;
    wire [3:0] _5292;
    wire [7:0] _5294;
    wire [5:0] _254;
    wire [7:0] _5288;
    wire [7:0] _5295;
    wire [15:0] _5296;
    wire _5297;
    wire _5325;
    wire [5:0] _5311;
    wire _5312;
    wire [9:0] _5307;
    wire _5309;
    wire _5305;
    wire _256;
    wire _5306;
    wire _5310;
    wire _5313;
    wire _5315;
    wire _5316;
    wire _5317;
    wire _5318;
    wire _5319;
    wire _5321;
    wire _5323;
    wire _257;
    reg g_len_cap_0;
    wire _5326;
    wire _5328;
    wire _258;
    reg g_len_known_0;
    wire [15:0] _1803;
    wire [15:0] _5659;
    wire [15:0] _5660;
    wire [15:0] _5661;
    wire _5634;
    wire _5206;
    wire _5205;
    wire _5204;
    wire _5203;
    wire _5202;
    wire _5201;
    wire _5200;
    wire _5196;
    wire _5195;
    wire _5194;
    wire _5193;
    wire _5192;
    wire _5191;
    wire _5190;
    wire [7:0] _2460;
    wire [7:0] _2459;
    wire [7:0] _2458;
    wire [7:0] _2457;
    wire [7:0] _2456;
    wire [7:0] _2455;
    wire [7:0] _2454;
    wire [7:0] _2453;
    wire [7:0] _2452;
    wire [7:0] _2451;
    wire [7:0] _2450;
    wire [7:0] _2449;
    wire [7:0] _2448;
    wire [7:0] _2447;
    wire [7:0] _2446;
    wire [127:0] _260;
    wire [7:0] _2445;
    reg [11:0] _2242;
    wire [11:0] _2411;
    wire [11:0] _5329;
    wire [11:0] _5330;
    wire [11:0] _261;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2412;
    wire [11:0] _2408;
    wire [11:0] _5331;
    wire [11:0] _5332;
    wire [11:0] _262;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2409;
    wire _1589;
    wire [11:0] _264;
    wire [12:0] _1577;
    wire _1583;
    wire _1584;
    wire _5336;
    wire _5337;
    wire _265;
    reg _2438;
    wire _5343;
    wire _5344;
    wire _267;
    wire _5338;
    wire _268;
    reg _5335;
    wire _5340;
    wire _2384;
    wire _2385;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2386;
    wire f_pkt_gh;
    wire _5341;
    wire _5345;
    wire _5347;
    wire _5349;
    wire _5351;
    wire _269;
    reg _2389;
    wire _5352;
    wire _270;
    wire _1585;
    wire _1586;
    wire _1587;
    wire _272;
    wire _1588;
    wire _1590;
    wire [11:0] _5353;
    wire [11:0] _273;
    reg [11:0] _2241;
    wire [11:0] _2410;
    wire [11:0] _2413;
    wire [11:0] _2414;
    wire [3:0] _5354;
    wire [3:0] _274;
    reg [3:0] _2444;
    reg [7:0] _2461;
    wire _2376;
    wire _2377;
    wire _1925;
    wire _1926;
    wire [12:0] _1920;
    wire [11:0] _276;
    wire [12:0] _1919;
    wire [12:0] f_pkt_addr1;
    wire _1922;
    wire _1923;
    wire [11:0] _278;
    wire [11:0] _5367;
    wire [11:0] _5368;
    wire [11:0] _5365;
    wire _5363;
    wire [11:0] _5366;
    wire _1911;
    wire f_pkt_wr1;
    wire _5356;
    wire _5358;
    wire _5360;
    wire _279;
    reg f_pkt_wv1;
    wire _1874;
    wire _1913;
    wire _1869;
    wire f_pkt_push1;
    wire _1914;
    wire f_pkt_acc1;
    wire [11:0] _5369;
    wire [11:0] _5371;
    wire [11:0] _280;
    reg [11:0] _1917;
    wire _1918;
    wire _1924;
    wire _1927;
    wire _2373;
    wire _2368;
    wire _2363;
    wire _5379;
    wire _5381;
    wire _281;
    reg _2361;
    wire _2357;
    wire _2358;
    wire _2362;
    wire _2364;
    wire _2369;
    wire _2374;
    wire f_pkt_tx_req1;
    wire _2378;
    wire _5405;
    wire [6:0] _1579;
    wire _5385;
    wire [6:0] _283;
    wire _5383;
    wire _5386;
    wire [6:0] _5388;
    wire [6:0] _5389;
    wire [6:0] _284;
    reg [6:0] _1580;
    wire [12:0] _1582;
    wire _2225;
    wire _2226;
    wire [12:0] _2220;
    wire [11:0] _286;
    wire [12:0] _2219;
    wire [12:0] f_pkt_addr0;
    wire _2222;
    wire _2223;
    wire [11:0] _288;
    wire [11:0] _5395;
    wire [11:0] _5392;
    wire _5390;
    wire [11:0] _5393;
    wire [11:0] _5396;
    wire [11:0] _5398;
    wire [11:0] _289;
    reg [11:0] _2217;
    wire _2218;
    wire _2224;
    wire _2227;
    wire [1:0] _5401;
    wire [1:0] _5403;
    wire [1:0] _290;
    reg [1:0] _1909;
    wire _2211;
    wire _1905;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2209;
    wire _2213;
    wire _2204;
    wire f_pkt_push0;
    wire _2214;
    wire f_pkt_acc0;
    wire _5407;
    wire _5409;
    wire _291;
    reg f_pkt_wv0;
    wire _2350;
    wire _2351;
    wire _2354;
    wire _2355;
    wire _2356;
    wire f_pkt_g1;
    wire _5410;
    wire _5412;
    wire _5414;
    wire _292;
    reg _2372;
    wire [7:0] _5418;
    wire [7:0] _293;
    reg [7:0] _5417;
    wire [7:0] _294;
    wire _4430;
    wire _4431;
    reg [8:0] _4432;
    wire _4424;
    wire _4425;
    reg [8:0] _4426;
    wire _4418;
    wire _4419;
    reg [8:0] _4420;
    wire _4412;
    wire _4413;
    reg [8:0] _4414;
    wire _4406;
    wire _4407;
    reg [8:0] _4408;
    wire _4400;
    wire _4401;
    reg [8:0] _4402;
    wire _4394;
    wire _4395;
    reg [8:0] _4396;
    wire _4388;
    wire _4389;
    reg [8:0] _4390;
    wire _4382;
    wire _4383;
    reg [8:0] _4384;
    wire _4376;
    wire _4377;
    reg [8:0] _4378;
    wire _4370;
    wire _4371;
    reg [8:0] _4372;
    wire _4364;
    wire _4365;
    reg [8:0] _4366;
    wire _4358;
    wire _4359;
    reg [8:0] _4360;
    wire _4352;
    wire _4353;
    reg [8:0] _4354;
    wire _4346;
    wire _4347;
    reg [8:0] _4348;
    wire _4340;
    wire _4341;
    reg [8:0] _4342;
    wire _4334;
    wire _4335;
    reg [8:0] _4336;
    wire _4328;
    wire _4329;
    reg [8:0] _4330;
    wire _4322;
    wire _4323;
    reg [8:0] _4324;
    wire _4316;
    wire _4317;
    reg [8:0] _4318;
    wire _4310;
    wire _4311;
    reg [8:0] _4312;
    wire _4304;
    wire _4305;
    reg [8:0] _4306;
    wire _4298;
    wire _4299;
    reg [8:0] _4300;
    wire _4292;
    wire _4293;
    reg [8:0] _4294;
    wire _4286;
    wire _4287;
    reg [8:0] _4288;
    wire _4280;
    wire _4281;
    reg [8:0] _4282;
    wire _4274;
    wire _4275;
    reg [8:0] _4276;
    wire _4268;
    wire _4269;
    reg [8:0] _4270;
    wire _4262;
    wire _4263;
    reg [8:0] _4264;
    wire _4256;
    wire _4257;
    reg [8:0] _4258;
    wire _4250;
    wire _4251;
    reg [8:0] _4252;
    wire [4:0] _5420;
    wire [4:0] _5421;
    wire [4:0] _295;
    reg [4:0] _4242;
    wire _4244;
    wire _4245;
    wire _5428;
    wire [7:0] _5429;
    wire [7:0] _5427;
    wire [7:0] _5430;
    wire [7:0] _296;
    reg [7:0] _5426;
    wire [7:0] _5531;
    wire [7:0] _5438;
    wire [7:0] _5436;
    wire [7:0] _5439;
    wire [7:0] _5440;
    wire [7:0] _297;
    reg [7:0] _5435;
    wire _4218;
    wire [7:0] _4220;
    wire _4216;
    wire [7:0] _4217;
    wire [7:0] _4221;
    wire [1:0] _4211;
    wire [7:0] _4213;
    wire [1:0] _4209;
    wire [7:0] _4210;
    wire [7:0] _4214;
    wire [2:0] _4204;
    wire [7:0] _4206;
    wire [2:0] _4202;
    wire [7:0] _4203;
    wire [7:0] _4207;
    wire [3:0] _4197;
    wire [7:0] _4199;
    wire [3:0] _4195;
    wire [7:0] _4196;
    wire [7:0] _4200;
    wire [4:0] _4190;
    wire [7:0] _4192;
    wire [4:0] _4188;
    wire [7:0] _4189;
    wire [7:0] _4193;
    wire [5:0] _4183;
    wire [7:0] _4185;
    wire [5:0] _4181;
    wire [7:0] _4182;
    wire [7:0] _4186;
    wire [6:0] _4176;
    wire [7:0] _4178;
    wire [6:0] _4174;
    wire [7:0] _4175;
    wire [7:0] _4179;
    wire _5444;
    wire _5446;
    wire _5442;
    wire _5448;
    wire _5449;
    wire _298;
    reg f_rx_msb;
    wire [7:0] _4172;
    wire [3:0] _4167;
    wire [2:0] _4168;
    reg [7:0] _4222;
    wire [3:0] _5493;
    wire [3:0] _5492;
    wire [7:0] _5494;
    wire [1:0] _5490;
    wire [5:0] _5489;
    wire [7:0] _5491;
    wire _5487;
    wire [6:0] _5486;
    wire [7:0] _5488;
    reg [7:0] _5495;
    wire [3:0] _5483;
    wire [3:0] _5482;
    wire [7:0] _5484;
    wire [5:0] _5480;
    wire [1:0] _5479;
    wire [7:0] _5481;
    wire [6:0] _5477;
    reg [7:0] _5474;
    wire [3:0] _5467;
    wire [7:0] _5468;
    wire [5:0] _5463;
    wire [7:0] _5464;
    wire [6:0] _5459;
    wire [7:0] _5460;
    wire _5457;
    wire [7:0] _5461;
    wire _5456;
    wire [7:0] _5465;
    wire _5455;
    wire [7:0] _5469;
    wire [7:0] _5475;
    wire _5476;
    wire [7:0] _5478;
    reg [7:0] _5485;
    reg [7:0] _5496;
    wire [7:0] _5497;
    wire [7:0] _299;
    reg [7:0] f_rx_sr;
    wire [7:0] _4223;
    reg [7:0] f_eng_d;
    wire _5437;
    wire _5526;
    wire _5431;
    wire _5432;
    wire _5524;
    wire [3:0] _5513;
    wire [1:0] _5453;
    wire [4:0] _301;
    wire [2:0] _5450;
    wire _5451;
    wire [1:0] _5454;
    reg [4:0] _5510;
    wire [4:0] _5505;
    wire [4:0] _5511;
    wire _5512;
    wire [3:0] _5515;
    wire _5501;
    wire [3:0] _5503;
    wire _5499;
    wire [3:0] _5516;
    wire _5498;
    wire [3:0] _5517;
    wire [3:0] _5518;
    wire [3:0] _302;
    reg [3:0] f_rx_n;
    wire _2699;
    wire _2700;
    wire [2:0] _2690;
    wire [2:0] _2689;
    wire [2:0] _2688;
    wire [2:0] _2687;
    reg [2:0] f_w_rx_pin;
    wire _2692;
    wire _2686;
    wire f_partial;
    wire _2694;
    wire _2701;
    wire [1:0] _2679;
    wire [1:0] _2678;
    wire [1:0] _2677;
    wire [1:0] _2676;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2684;
    wire _2685;
    wire _2702;
    reg f_eng_push;
    wire _2711;
    wire _2708;
    wire _2709;
    wire _2707;
    wire _2710;
    wire _2712;
    wire _5527;
    wire _304;
    reg _5521;
    wire _305;
    wire _5522;
    wire _306;
    wire _5529;
    wire _307;
    reg f_eng_wait;
    wire [7:0] _5530;
    wire [7:0] _5532;
    wire [7:0] _5533;
    wire [7:0] _308;
    wire [7:0] _309;
    wire [8:0] _4231;
    wire [7:0] _311;
    wire _313;
    wire [8:0] _4230;
    wire [8:0] _4232;
    reg [8:0] _4246;
    wire [4:0] _5539;
    wire _5536;
    wire _2805;
    wire _2806;
    wire _2807;
    wire _2808;
    wire _2789;
    wire _2790;
    wire _2791;
    wire _2792;
    wire _2809;
    wire _2774;
    wire [1:0] _2768;
    wire [1:0] _2766;
    wire [1:0] _2769;
    wire [1:0] _2764;
    wire [1:0] _2763;
    wire [1:0] _2762;
    wire [1:0] _2761;
    reg [1:0] _2765;
    wire [1:0] f_a_tx_op;
    wire _2772;
    wire _2775;
    wire _5534;
    wire _5535;
    wire _314;
    wire _5537;
    wire [4:0] _5540;
    wire [4:0] _315;
    reg [4:0] _4229;
    reg [8:0] _4433;
    wire [7:0] _4434;
    wire _5183;
    wire _5184;
    wire [7:0] _5185;
    wire _316;
    wire _2801;
    wire _2799;
    wire _2800;
    wire _2802;
    wire [7:0] _5187;
    wire [6:0] _5547;
    wire [7:0] _5548;
    wire [6:0] _5545;
    wire [7:0] _5546;
    wire [7:0] _5549;
    wire [7:0] _5550;
    wire [7:0] _5551;
    wire [7:0] _5552;
    wire [7:0] _5553;
    wire [7:0] _5541;
    wire [7:0] _5542;
    wire [7:0] _5543;
    wire [7:0] _5544;
    wire [7:0] _5554;
    wire [7:0] _317;
    reg [7:0] g_byte;
    wire [7:0] _5188;
    wire _5189;
    wire [7:0] _5197;
    wire _319;
    wire [7:0] _5198;
    wire _5199;
    wire [2:0] _5562;
    wire [2:0] _5563;
    wire [2:0] _5564;
    wire [2:0] _5565;
    wire [2:0] _5566;
    wire [2:0] _5556;
    wire [2:0] _5557;
    wire [2:0] _5558;
    wire [2:0] _5559;
    wire [2:0] _5560;
    wire [2:0] _5567;
    wire [2:0] _5569;
    wire [2:0] _320;
    reg [2:0] g_bitpos;
    reg _5207;
    wire _322;
    wire [31:0] _324;
    wire [30:0] _5622;
    wire [31:0] _5624;
    wire _5615;
    wire _5616;
    wire [31:0] _5618;
    wire [30:0] _5612;
    wire [31:0] _5614;
    wire [31:0] _5619;
    wire [5:0] _326;
    wire [5:0] _5608;
    wire _5609;
    wire _5610;
    wire [9:0] _5603;
    wire _5605;
    wire _5606;
    wire _328;
    wire _5602;
    wire _5607;
    wire _5611;
    wire [31:0] _5620;
    wire [31:0] _5621;
    wire [5:0] _330;
    wire [5:0] _5579;
    wire [5:0] _5580;
    wire [5:0] _5581;
    wire [5:0] _5582;
    wire [5:0] _5573;
    wire [5:0] _5574;
    wire [5:0] _5575;
    wire [5:0] _5576;
    wire [5:0] _5577;
    wire [5:0] _5583;
    wire [5:0] _5584;
    wire [5:0] _5586;
    wire [5:0] _331;
    reg [5:0] g_left;
    wire _1848;
    wire _1849;
    wire _4671;
    wire _4670;
    wire _4672;
    wire _4673;
    wire [31:0] _5625;
    wire _1790;
    wire [31:0] _5626;
    wire [31:0] _5627;
    wire [31:0] _333;
    wire _5593;
    wire _5594;
    wire [31:0] _5596;
    wire [30:0] _5590;
    wire [31:0] _5592;
    wire [31:0] _5597;
    wire [30:0] _5587;
    wire [31:0] _5589;
    wire [31:0] _5598;
    wire [31:0] _5599;
    wire [31:0] _5600;
    wire [31:0] _5601;
    wire [31:0] _5628;
    wire [31:0] _5629;
    wire [31:0] _5631;
    wire [31:0] _334;
    reg [31:0] g_crc;
    wire _4677;
    wire _4678;
    wire _5208;
    wire _5209;
    wire _5632;
    wire _5633;
    wire _5635;
    wire _5637;
    wire _335;
    reg g_last;
    wire _2573;
    wire _2570;
    wire _2574;
    wire _5639;
    wire _5640;
    wire _5641;
    wire _5643;
    wire _336;
    reg g_prev;
    wire _2567;
    wire _5644;
    wire _5645;
    wire _337;
    reg _2563;
    wire _2559;
    wire _5647;
    wire _5649;
    wire _5651;
    wire _338;
    reg _2557;
    wire _2553;
    wire _2554;
    wire _2558;
    wire _2560;
    wire _2564;
    wire _2552;
    wire _2568;
    wire _2575;
    wire _2576;
    wire _2577;
    wire [15:0] _5662;
    wire [15:0] _5653;
    wire [15:0] _5654;
    wire [15:0] _5655;
    wire [15:0] _5656;
    wire [15:0] _5657;
    wire [15:0] _5663;
    wire [15:0] _5665;
    wire [15:0] _339;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1843;
    wire _1850;
    wire [2:0] _5682;
    wire [2:0] _5683;
    wire [2:0] _5701;
    wire [2:0] _5703;
    wire [2:0] _340;
    reg [2:0] g_run;
    wire _1788;
    wire [1:0] _342;
    wire _1783;
    wire _1784;
    wire _1789;
    wire _2793;
    wire _2794;
    wire _2797;
    wire _1777;
    wire _1778;
    reg _1774;
    wire _1775;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire _1761;
    wire _1760;
    wire [2:0] _344;
    reg _1768;
    reg _1771;
    wire _1776;
    wire _346;
    wire _1779;
    wire _1838;
    wire _1735;
    wire _1736;
    wire _1835;
    wire _1834;
    wire _1836;
    wire _1839;
    wire _1840;
    wire _1841;
    wire _1832;
    wire _1831;
    wire _1833;
    wire _1842;
    wire _2798;
    wire _2804;
    wire _5704;
    wire _5705;
    wire _5706;
    wire _5710;
    wire _5362;
    wire _5712;
    wire _5375;
    wire _5373;
    wire _5376;
    wire _5377;
    wire _5714;
    wire _347;
    reg _2367;
    wire _5716;
    wire _348;
    wire _1827;
    wire _350;
    wire _1828;
    wire _1829;
    wire _1830;
    wire _5237;
    wire _5236;
    wire _5238;
    wire _5239;
    wire _5241;
    wire [15:0] _5727;
    wire [15:0] _5729;
    wire [15:0] _351;
    reg [15:0] g_ph;
    wire _1731;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire _1654;
    reg _1662;
    reg _1665;
    wire _1666;
    wire _1685;
    wire _1686;
    wire _1734;
    wire [17:0] _1725;
    wire _1723;
    wire _1724;
    wire [18:0] _1726;
    wire [17:0] _1721;
    wire [14:0] _1712;
    wire [15:0] _1713;
    reg [15:0] _1716;
    wire [18:0] _1718;
    wire _1719;
    wire _1720;
    wire [18:0] _1722;
    wire _1727;
    wire _5730;
    wire _5731;
    wire _5736;
    wire _5738;
    wire _352;
    reg g_hoff;
    wire _1668;
    wire [16:0] _1684;
    wire [18:0] _1690;
    wire _1691;
    wire _1692;
    wire [18:0] _1694;
    wire [17:0] _1646;
    wire [18:0] _1639;
    wire [15:0] _354;
    wire [14:0] _1632;
    wire [15:0] _1633;
    wire [18:0] _1634;
    wire [16:0] _1635;
    wire [18:0] _1637;
    wire [18:0] _1640;
    reg [18:0] _1643;
    wire _1644;
    wire _1645;
    wire [18:0] _1647;
    wire _1695;
    wire _1709;
    wire _911;
    wire _1628;
    wire _1627;
    wire _1629;
    wire _1710;
    wire _1728;
    wire _1730;
    wire _1756;
    wire _1623;
    wire _1624;
    wire _1621;
    wire _1625;
    wire _1618;
    reg _1615;
    wire _1608;
    wire _1607;
    wire _1606;
    wire _1605;
    wire _1604;
    wire _1603;
    wire _1602;
    wire _1601;
    wire [2:0] _356;
    reg _1609;
    reg _1612;
    wire _1616;
    wire _1617;
    wire _1619;
    wire _1626;
    wire _1759;
    wire _1780;
    wire [1:0] _358;
    wire _2535;
    wire _2536;
    wire _360;
    wire _2532;
    wire _362;
    wire _364;
    wire _2529;
    wire _2530;
    wire _2531;
    wire _2533;
    wire _2537;
    wire _2538;
    wire _2543;
    wire [1:0] _5748;
    wire [1:0] _5800;
    wire _1825;
    wire [1:0] _5802;
    wire _5571;
    wire [1:0] _5809;
    wire _2528;
    wire [1:0] _5816;
    wire _2525;
    wire _2526;
    wire [1:0] _5818;
    wire [1:0] _365;
    reg [1:0] g_mode;
    wire _1599;
    wire _1600;
    wire _1781;
    wire _1791;
    wire _1805;
    wire _1814;
    wire g_rx_push;
    reg g_push_r;
    wire _1868;
    wire _2625;
    wire _5422;
    wire _5423;
    wire _5820;
    wire _5823;
    wire _366;
    reg _2622;
    wire _2628;
    wire _2627;
    wire _2629;
    wire _2588;
    wire _2589;
    wire _2198;
    wire [2:0] _2192;
    wire _2187;
    wire g_tx_bit_0;
    wire _2188;
    wire _2189;
    wire _2190;
    wire [2:0] _2193;
    wire _2195;
    wire _2196;
    wire _2161;
    wire _2197;
    wire _2199;
    reg _2202;
    wire _2154;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2203;
    wire _2590;
    wire _4838;
    wire _368;
    wire _4839;
    wire _369;
    wire _4237;
    wire _4239;
    wire _5824;
    wire [5:0] _5830;
    reg [5:0] _5833;
    wire [5:0] _370;
    wire f_tx_empty;
    wire _2783;
    wire _2784;
    wire _2786;
    wire [7:0] _5021;
    wire [6:0] _5840;
    wire [7:0] _5841;
    wire [6:0] _5838;
    wire [7:0] _5839;
    wire [7:0] _5842;
    wire [7:0] _5843;
    wire [7:0] _5844;
    wire [7:0] _5845;
    wire [7:0] _5846;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _5837;
    wire [7:0] _5847;
    wire [7:0] _371;
    reg [7:0] g_byte_0;
    wire [7:0] _5022;
    wire _5023;
    wire [7:0] _5031;
    wire _373;
    wire [7:0] _5032;
    wire _5033;
    wire [2:0] _5855;
    wire [5:0] _375;
    wire [5:0] _2145;
    wire _2146;
    wire _2147;
    wire [9:0] _2141;
    wire _2143;
    wire _2144;
    wire _2148;
    wire _2149;
    wire [2:0] _5856;
    wire [2:0] _5857;
    wire [2:0] _5858;
    wire [2:0] _5859;
    wire [2:0] _5849;
    wire [2:0] _5850;
    wire [2:0] _5851;
    wire [2:0] _5852;
    wire [2:0] _5853;
    wire [2:0] _5860;
    wire [2:0] _5862;
    wire [2:0] _376;
    reg [2:0] g_bitpos_0;
    reg _5041;
    wire _378;
    wire [31:0] _380;
    wire [30:0] _5915;
    wire [31:0] _5917;
    wire _5908;
    wire _5909;
    wire [31:0] _5911;
    wire [30:0] _5905;
    wire [31:0] _5907;
    wire [31:0] _5912;
    wire [5:0] _382;
    wire [5:0] _5901;
    wire _5902;
    wire _5903;
    wire [9:0] _5896;
    wire _5898;
    wire _5899;
    wire _384;
    wire _5895;
    wire _5900;
    wire _5904;
    wire [31:0] _5913;
    wire _2126;
    wire _2140;
    wire [31:0] _5914;
    wire [5:0] _386;
    wire [5:0] _5872;
    wire [5:0] _5873;
    wire [5:0] _5874;
    wire [5:0] _5875;
    wire [5:0] _5866;
    wire [5:0] _5867;
    wire [5:0] _5868;
    wire [5:0] _5869;
    wire [5:0] _5870;
    wire [5:0] _5876;
    wire [5:0] _5877;
    wire [5:0] _5879;
    wire [5:0] _387;
    reg [5:0] g_left_0;
    wire _2183;
    wire _2184;
    wire _4747;
    wire _4746;
    wire _4748;
    wire _4749;
    wire [31:0] _5918;
    wire _2125;
    wire [31:0] _5919;
    wire [31:0] _5920;
    wire [31:0] _389;
    wire _5886;
    wire _5887;
    wire [31:0] _5889;
    wire [30:0] _5883;
    wire [31:0] _5885;
    wire [31:0] _5890;
    wire [30:0] _5880;
    wire [31:0] _5882;
    wire [31:0] _5891;
    wire [31:0] _5892;
    wire [31:0] _5893;
    wire [31:0] _5894;
    wire [31:0] _5921;
    wire [31:0] _5922;
    wire [31:0] _5924;
    wire [31:0] _390;
    reg [31:0] g_crc_0;
    wire _4753;
    wire _4754;
    wire _5042;
    wire _5043;
    wire _5925;
    wire _5926;
    wire _5928;
    wire _5930;
    wire _391;
    reg g_last_0;
    wire _2512;
    wire _2509;
    wire _2513;
    wire _5932;
    wire _5933;
    wire _5934;
    wire _5936;
    wire _392;
    reg g_prev_0;
    wire _2506;
    wire _5937;
    wire _5938;
    wire _393;
    reg _2502;
    wire _2498;
    wire _5940;
    wire _5942;
    wire _5944;
    wire _394;
    reg _2496;
    wire _2492;
    wire _2493;
    wire _2497;
    wire _2499;
    wire _2503;
    wire _2491;
    wire _2507;
    wire _2514;
    wire _2515;
    wire _2516;
    wire [15:0] _5955;
    wire [15:0] _5946;
    wire [15:0] _5947;
    wire [15:0] _5948;
    wire [15:0] _5949;
    wire [15:0] _5950;
    wire [15:0] _5956;
    wire [15:0] _5958;
    wire [15:0] _395;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2178;
    wire _2185;
    wire [2:0] _5975;
    wire [2:0] _5976;
    wire [2:0] _5994;
    wire [2:0] _5996;
    wire [2:0] _396;
    reg [2:0] g_run_0;
    wire _2123;
    wire [1:0] _398;
    wire _2118;
    wire _2119;
    wire _2124;
    wire _2777;
    wire _2778;
    wire _2781;
    wire _2112;
    wire _2113;
    reg _2109;
    wire _2110;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire _2096;
    wire _2095;
    wire [2:0] _400;
    reg _2103;
    reg _2106;
    wire _2111;
    wire _402;
    wire _2114;
    wire _2173;
    wire _2070;
    wire _2071;
    wire _2170;
    wire _2169;
    wire _2171;
    wire _2174;
    wire _2175;
    wire _2176;
    wire _2167;
    wire _2166;
    wire _2168;
    wire _2177;
    wire _2782;
    wire _2788;
    wire _5997;
    wire _5998;
    wire _5999;
    wire _6003;
    wire _6005;
    wire _6007;
    wire _403;
    reg _2341;
    wire _6009;
    wire _404;
    wire _2162;
    wire _2163;
    wire _2164;
    wire _2165;
    wire _5071;
    wire _5070;
    wire _5072;
    wire _5073;
    wire _5075;
    wire [15:0] _6020;
    wire [15:0] _6022;
    wire [15:0] _405;
    reg [15:0] g_ph_0;
    wire _2066;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    wire _1992;
    wire _1991;
    wire _1990;
    wire [7:0] _407;
    reg [7:0] _1653;
    wire _1989;
    reg _1997;
    reg _2000;
    wire _2001;
    wire _2020;
    wire _2021;
    wire _2069;
    wire [17:0] _2060;
    wire _2058;
    wire _2059;
    wire [18:0] _2061;
    wire [17:0] _2056;
    wire [14:0] _2047;
    wire [15:0] _2048;
    reg [15:0] _2051;
    wire gnd;
    wire [18:0] _2053;
    wire _2054;
    wire _2055;
    wire [18:0] _2057;
    wire _2062;
    wire _6023;
    wire _6024;
    wire _6029;
    wire _6031;
    wire _408;
    reg g_hoff_0;
    wire _2003;
    wire [16:0] _2019;
    wire [18:0] _2025;
    wire _2026;
    wire _2027;
    wire [18:0] _2029;
    wire [17:0] _1984;
    wire [18:0] _1977;
    wire [15:0] _410;
    wire [14:0] _1970;
    wire [15:0] _1971;
    wire [18:0] _1972;
    wire [16:0] _1973;
    wire [18:0] _1975;
    wire [18:0] _1978;
    reg [18:0] _1981;
    wire _1982;
    wire _1983;
    wire [18:0] _1985;
    wire _2030;
    wire _2044;
    wire _897;
    wire _1966;
    wire _1965;
    wire _1967;
    wire _2045;
    wire _2063;
    wire _2065;
    wire _2091;
    wire [1:0] _412;
    wire _1961;
    wire _1962;
    wire _1963;
    wire _1956;
    reg _1953;
    wire _1946;
    wire _1945;
    wire _1944;
    wire _1943;
    wire _1942;
    wire _1941;
    wire _1940;
    wire _1939;
    wire [2:0] _414;
    reg _1947;
    reg _1950;
    wire _1954;
    wire _1955;
    wire _1957;
    wire _1964;
    wire _2094;
    wire _416;
    wire _2115;
    wire _1937;
    wire _1938;
    wire _2116;
    wire [1:0] _6093;
    wire _2160;
    wire [1:0] _6095;
    wire _5864;
    wire [1:0] _6102;
    wire _2467;
    wire [1:0] _6109;
    wire _2464;
    wire _2465;
    wire [1:0] _6111;
    wire [1:0] _417;
    reg [1:0] g_mode_0;
    wire _1959;
    wire _2337;
    wire _5170;
    wire _6117;
    wire _5166;
    wire [2:0] _3824;
    wire [2:0] _3823;
    wire [2:0] _3822;
    wire [2:0] _3821;
    reg [2:0] f_w_tx_pin;
    wire _3817;
    wire _3816;
    wire _3815;
    wire _3814;
    reg _3818;
    wire _6112;
    wire _6113;
    wire [2:0] _6115;
    wire [2:0] _418;
    wire _5164;
    wire _5167;
    wire _5168;
    wire _6119;
    wire _419;
    reg _2335;
    wire _421;
    wire _2331;
    wire _423;
    wire _2332;
    wire _2336;
    wire _2338;
    wire _2343;
    wire _2348;
    wire f_pkt_tx_req0;
    wire _2352;
    wire f_pkt_g0;
    wire _6120;
    wire _6122;
    wire _6124;
    wire _425;
    wire f_spec_we;
    wire _6126;
    wire _426;
    reg _1877;
    wire _2329;
    wire _1902;
    wire _428;
    wire _1901;
    wire f_store_we;
    wire [2:0] _6130;
    wire [2:0] _6131;
    wire [2:0] _6133;
    wire [2:0] _6134;
    wire [2:0] _429;
    reg [2:0] f_pf_n;
    wire _1896;
    wire _1897;
    wire _1892;
    wire _1898;
    wire f_fetch_rd;
    wire _1900;
    wire _1904;
    wire _2328;
    wire _2330;
    wire _2395;
    wire _2398;
    wire _2400;
    wire _2401;
    wire _2402;
    wire _2403;
    wire _2406;
    wire _6128;
    wire _6136;
    wire _6137;
    wire _430;
    reg f_pf_infl;
    wire _6141;
    wire [127:0] _6142;
    wire [127:0] _431;
    reg [127:0] f_shadow0;
    wire [63:0] _2767;
    wire [2:0] _4902;
    wire [2:0] _4901;
    wire [2:0] _4903;
    wire [2:0] _4899;
    wire [2:0] _4898;
    wire [2:0] _4897;
    wire [2:0] _4896;
    reg [2:0] _4900;
    wire [2:0] f_a_rst;
    wire _6143;
    wire _6144;
    wire [15:0] _6154;
    wire [15:0] _6156;
    wire [15:0] _432;
    reg [15:0] _528;
    wire [1:0] _1037;
    reg [15:0] _1038;
    wire _1040;
    wire _1108;
    wire [1:0] _511;
    wire [3:0] _512;
    wire [7:0] _513;
    wire [111:0] _1005;
    wire [7:0] f_chgmask3;
    wire [111:0] _999;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6162;
    wire [7:0] _6163;
    wire [7:0] _6164;
    wire [7:0] f_watch;
    wire [7:0] _6159;
    wire [7:0] _6160;
    wire [7:0] _6165;
    wire _434;
    wire _6157;
    wire [7:0] _6166;
    reg [7:0] _6169;
    wire [7:0] f_kept;
    wire [7:0] _514;
    reg [7:0] _508;
    wire [7:0] f_chg_now;
    wire _6171;
    wire [7:0] _6173;
    wire _6170;
    wire [7:0] _6174;
    wire [7:0] _6176;
    wire [7:0] _436;
    reg [7:0] f_changed;
    wire [7:0] _510;
    wire [7:0] f_changed_all;
    wire [7:0] _1031;
    wire _1033;
    wire _1034;
    wire [7:0] f_chgmask1;
    wire _1030;
    wire _1035;
    wire [7:0] _1024;
    wire [7:0] _1022;
    wire [7:0] _438;
    reg [7:0] _489;
    reg [7:0] _492;
    wire [7:0] _1023;
    wire [7:0] _1025;
    wire _1027;
    wire [111:0] _993;
    wire f_valid1;
    wire _1028;
    wire _1036;
    wire _1109;
    wire _1119;
    wire _1158;
    wire _1159;
    wire _1163;
    wire f_fire1;
    wire [1:0] _1312;
    wire [1:0] f_winner;
    reg [5:0] _6186;
    wire _6187;
    wire _6188;
    wire [5:0] _6189;
    wire vdd;
    wire _440;
    wire _442;
    wire [5:0] _444;
    wire [5:0] _6180;
    wire [5:0] _445;
    reg [5:0] _6179;
    wire [1:0] f_policy;
    wire _6183;
    wire [5:0] _6184;
    wire [5:0] _6185;
    wire [5:0] _6190;
    wire _6181;
    wire [5:0] _6191;
    wire [5:0] _6192;
    wire [5:0] _446;
    reg [5:0] _1507;
    wire [5:0] _4068;
    wire _4069;
    wire _4070;
    wire _4071;
    wire _4076;
    wire _4081;
    wire _4086;
    wire _4067;
    wire _4087;
    wire _4114;
    wire _6194;
    wire _5005;
    wire _5006;
    wire _5004;
    wire _5007;
    wire _6196;
    wire _447;
    reg f_pf_on;
    wire _449;
    wire _1879;
    wire _1880;
    wire _1881;
    wire _1885;
    wire _1890;
    wire _2673;
    wire _2663;
    wire _2664;
    wire f_entry_now;
    wire f_act_en;
    wire _6198;
    wire [15:0] _6208;
    wire [15:0] _6210;
    wire [15:0] _450;
    reg [15:0] f_clk0;
    wire [1:0] _2948;
    reg [15:0] _2949;
    wire [15:0] _2947;
    wire _2950;
    wire [63:0] _604;
    wire _2945;
    wire _2943;
    wire _2944;
    wire _2946;
    wire _2951;
    wire _2956;
    wire _2964;
    wire f_viol_now;
    wire [2:0] _6216;
    wire [2:0] _6219;
    wire _6212;
    wire [2:0] _6220;
    wire _6211;
    wire [2:0] _6225;
    wire [2:0] _6227;
    wire [2:0] _451;
    reg [2:0] f_beat_r;
    wire _543;
    wire f_in_fetch;
    wire _544;
    wire [127:0] _6232;
    wire _6228;
    wire [127:0] _6233;
    wire [127:0] _452;
    reg [127:0] _474;
    wire [511:0] f_rec;
    wire [111:0] _485;
    wire f_valid0;
    wire _499;
    wire _521;
    wire _847;
    wire _931;
    wire _978;
    wire f_in_eval;
    wire _979;
    wire _988;
    wire f_fire0;
    wire _1398;
    wire _1399;
    wire _1499;
    wire [1:0] _6252;
    wire _6237;
    wire [1:0] _6239;
    wire _6235;
    wire [1:0] _6253;
    wire _6234;
    wire [1:0] _6256;
    wire _454;
    wire [1:0] _6258;
    wire [1:0] _6260;
    wire [1:0] _455;
    reg [1:0] _469;
    wire _1557;
    wire _457;
    wire _3937;
    wire _3939;
    wire _6262;
    wire _6272;
    wire _458;
    reg f_sweeping;
    wire _6285;
    wire _459;
    reg f_image_valid;
    wire _461;
    wire _2891;
    wire _2892;
    wire [7:0] _6320;
    wire [7:0] _462;
    reg [7:0] f_pout;
    wire _3862;
    wire [23:0] _464;
    wire [2:0] _3858;
    reg _3869;
    wire [7:0] _3933;
    wire [7:0] _6322;
    assign _1550 = _93[11:0];
    assign _1547 = _1540 < _1537;
    assign _1548 = _1522 & _1547;
    assign _1549 = _1548 ? _1537 : _1540;
    assign _1551 = _1549 < _1550;
    assign _1552 = _1551 ? _1550 : _1549;
    assign _1553 = _1533 ? _1549 : _1552;
    assign _1539 = 12'b000000000000;
    assign _1391 = 12'b111111111111;
    assign _1388 = _1386[11:0];
    assign _1385 = 13'b0000000000000;
    assign _1382 = 10'b0000000000;
    assign _1383 = { _1382,
                     _1379 };
    assign _1384 = _1375 - _1383;
    assign _1378 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1358 <= f_adjage0;
        1:
            _1358 <= f_adjage1;
        2:
            _1358 <= f_adjage2;
        default:
            _1358 <= f_adjage3;
        endcase
    end
    assign _1 = _1358;
    always @(posedge _442) begin
        if (_440)
            _1379 <= _1378;
        else
            _1379 <= _1;
    end
    assign _1380 = { _1382,
                     _1379 };
    assign _1365 = 13'b1111111111111;
    assign _1364 = _1362[12:0];
    assign _1359 = 16'b0001111111111111;
    assign _1363 = _1359 < _1362;
    assign _1366 = _1363 ? _1365 : _1364;
    assign _2 = _1366;
    always @(posedge _442) begin
        if (_440)
            _1375 <= _1385;
        else
            _1375 <= _2;
    end
    assign _1381 = _1375 < _1380;
    assign _1386 = _1381 ? _1385 : _1384;
    assign _1372 = 13'b0111111111111;
    assign _1387 = _1372 < _1386;
    assign _1390 = _1387 ? _1391 : _1388;
    assign _1370 = 1'b0;
    assign _1367 = 16'b1111111111111111;
    assign _1368 = _1362 == _1367;
    assign _3 = _1368;
    always @(posedge _442) begin
        if (_440)
            _1371 <= _1370;
        else
            _1371 <= _3;
    end
    assign _1392 = _1371 ? _1391 : _1390;
    assign _4 = _1392;
    always @(posedge _442) begin
        if (_440)
            _1540 <= _1539;
        else
            _1540 <= _4;
    end
    assign _1395 = _1362[11:0];
    always @* begin
        case (f_winner)
        0:
            _1361 <= _522;
        1:
            _1361 <= _1037;
        2:
            _1361 <= _1180;
        default:
            _1361 <= _1360;
        endcase
    end
    always @* begin
        case (_1361)
        0:
            _1362 <= f_clk0;
        1:
            _1362 <= _528;
        2:
            _1362 <= _531;
        default:
            _1362 <= _531;
        endcase
    end
    assign _1393 = 16'b0000111111111111;
    assign _1394 = _1393 < _1362;
    assign _1397 = _1394 ? _1391 : _1395;
    assign _5 = _1397;
    always @(posedge _442) begin
        if (_440)
            _1537 <= _1539;
        else
            _1537 <= _5;
    end
    assign _1541 = _1537 < _1540;
    assign _1542 = _1522 & _1541;
    assign _1543 = _1542 ? _1537 : _1540;
    assign _1534 = _93[23:12];
    assign _1544 = _1534 < _1543;
    assign _1545 = _1544 ? _1534 : _1543;
    assign _1532 = 8'b00000000;
    assign _1533 = _1517 == _1532;
    assign _1546 = _1533 ? _1543 : _1545;
    assign _1530 = 8'b11111111;
    assign _1529 = _1527[7:0];
    assign _1524 = 2'b10;
    assign _1523 = 2'b01;
    assign _1512 = _1508 == _1511;
    assign _1504 = _1500 & _1503;
    assign _1513 = _1504 & _1512;
    assign _6 = _1513;
    always @(posedge _442) begin
        if (_440)
            _1522 <= _1370;
        else
            _1522 <= _6;
    end
    assign _1525 = _1522 ? _1524 : _1523;
    assign _1519 = 7'b0000000;
    assign _1526 = { _1519,
                     _1525 };
    assign _1517 = _93[31:24];
    assign _1518 = { gnd,
                     _1517 };
    assign _1527 = _1518 + _1526;
    assign _1528 = _1527[8:8];
    assign _1531 = _1528 ? _1530 : _1529;
    assign _1554 = { _1531,
                     _1546,
                     _1553 };
    assign _8 = host_cov_wdata;
    assign _1555 = _1516 ? _1554 : _8;
    assign _1568 = _1516 | f_host_cov_we;
    assign _1566 = ~ f_sweeping;
    assign _1561 = ~ _1503;
    assign _1559 = ~ _1516;
    assign _1558 = _62 & _1557;
    assign _1560 = _1558 & _1559;
    assign _1562 = _1560 & _1561;
    assign f_host_cov_we = _1562 & _1566;
    assign _1570 = ~ f_host_cov_we;
    assign _1569 = ~ _1516;
    assign _1571 = _1569 & _1570;
    assign _12 = _1511;
    always @(posedge _442) begin
        if (_440)
            _1575 <= _1532;
        else
            _1575 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1572 = _1503 ? _1511 : _14;
    assign _1576 = _1516 ? _1575 : _1572;
    assign _17 = host_rec_wdata;
    assign _2322 = _260[7:0];
    assign _2320 = 4'b0000;
    assign _2319 = _2242[3:0];
    assign _2321 = _2319 == _2320;
    assign _2323 = _2321 ? _2247 : _2322;
    assign _2317 = _260[15:8];
    assign _2315 = 4'b0001;
    assign _2314 = _2242[3:0];
    assign _2316 = _2314 == _2315;
    assign _2318 = _2316 ? _2247 : _2317;
    assign _2312 = _260[23:16];
    assign _2310 = 4'b0010;
    assign _2309 = _2242[3:0];
    assign _2311 = _2309 == _2310;
    assign _2313 = _2311 ? _2247 : _2312;
    assign _2307 = _260[31:24];
    assign _2305 = 4'b0011;
    assign _2304 = _2242[3:0];
    assign _2306 = _2304 == _2305;
    assign _2308 = _2306 ? _2247 : _2307;
    assign _2302 = _260[39:32];
    assign _2300 = 4'b0100;
    assign _2299 = _2242[3:0];
    assign _2301 = _2299 == _2300;
    assign _2303 = _2301 ? _2247 : _2302;
    assign _2297 = _260[47:40];
    assign _2295 = 4'b0101;
    assign _2294 = _2242[3:0];
    assign _2296 = _2294 == _2295;
    assign _2298 = _2296 ? _2247 : _2297;
    assign _2292 = _260[55:48];
    assign _2290 = 4'b0110;
    assign _2289 = _2242[3:0];
    assign _2291 = _2289 == _2290;
    assign _2293 = _2291 ? _2247 : _2292;
    assign _2287 = _260[63:56];
    assign _2285 = 4'b0111;
    assign _2284 = _2242[3:0];
    assign _2286 = _2284 == _2285;
    assign _2288 = _2286 ? _2247 : _2287;
    assign _2282 = _260[71:64];
    assign _2280 = 4'b1000;
    assign _2279 = _2242[3:0];
    assign _2281 = _2279 == _2280;
    assign _2283 = _2281 ? _2247 : _2282;
    assign _2277 = _260[79:72];
    assign _2275 = 4'b1001;
    assign _2274 = _2242[3:0];
    assign _2276 = _2274 == _2275;
    assign _2278 = _2276 ? _2247 : _2277;
    assign _2272 = _260[87:80];
    assign _2270 = 4'b1010;
    assign _2269 = _2242[3:0];
    assign _2271 = _2269 == _2270;
    assign _2273 = _2271 ? _2247 : _2272;
    assign _2267 = _260[95:88];
    assign _2265 = 4'b1011;
    assign _2264 = _2242[3:0];
    assign _2266 = _2264 == _2265;
    assign _2268 = _2266 ? _2247 : _2267;
    assign _2262 = _260[103:96];
    assign _2260 = 4'b1100;
    assign _2259 = _2242[3:0];
    assign _2261 = _2259 == _2260;
    assign _2263 = _2261 ? _2247 : _2262;
    assign _2257 = _260[111:104];
    assign _2255 = 4'b1101;
    assign _2254 = _2242[3:0];
    assign _2256 = _2254 == _2255;
    assign _2258 = _2256 ? _2247 : _2257;
    assign _2252 = _260[119:112];
    assign _2250 = 4'b1110;
    assign _2249 = _2242[3:0];
    assign _2251 = _2249 == _2250;
    assign _2253 = _2251 ? _2247 : _2252;
    assign _19 = host_pkt_wdata;
    assign _1594 = _1590 ? _19 : _1593;
    assign _20 = _1594;
    always @(posedge _442) begin
        if (_440)
            _1593 <= _1532;
        else
            _1593 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1932 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1932;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wd1 <= _1532;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2232 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2232;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wd0 <= _1532;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1909)
        0:
            _2247 <= f_pkt_wd0;
        1:
            _2247 <= f_pkt_wd1;
        2:
            _2247 <= _1593;
        default:
            _2247 <= _1593;
        endcase
    end
    assign _2246 = _260[127:120];
    assign _2244 = 4'b1111;
    assign _2243 = _2242[3:0];
    assign _2245 = _2243 == _2244;
    assign _2248 = _2245 ? _2247 : _2246;
    assign _2324 = { _2248,
                     _2253,
                     _2258,
                     _2263,
                     _2268,
                     _2273,
                     _2278,
                     _2283,
                     _2288,
                     _2293,
                     _2298,
                     _2303,
                     _2308,
                     _2313,
                     _2318,
                     _2323 };
    assign _2325 = f_store_we ? _17 : _2324;
    assign _2326 = f_store_we | f_rmw_go;
    assign _2380 = f_pkt_g0 | f_pkt_g1;
    assign _2391 = _2380 | f_pkt_gh;
    assign _2327 = f_fetch_rd | f_sweeping;
    assign _2392 = _2327 | _2391;
    assign _2407 = _2392 | _2406;
    assign _2426 = f_pf_n[1:0];
    assign _2425 = f_beat_r[1:0];
    assign _2427 = _1890 ? _2426 : _2425;
    assign f_beat = { gnd,
                      _2427 };
    assign _2429 = f_beat[1:0];
    assign _2430 = { _1507,
                     _2429 };
    assign _2423 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2416 = f_pf_n[1:0];
    assign _2417 = { f_pf_loc,
                     _2416 };
    assign _2415 = _2414[11:4];
    assign _2418 = _2406 ? _2417 : _2415;
    assign _2419 = f_store_we ? _29 : _2418;
    assign _2424 = f_sweeping ? _2423 : _2419;
    assign _2431 = f_fetch_rd ? _2430 : _2424;
    assign _2435 = { _1917,
                     _2217 };
    assign _2462 = _2438 ? _2461 : _2441;
    assign _35 = _2462;
    always @(posedge _442) begin
        if (_440)
            _2441 <= _1532;
        else
            _2441 <= _35;
    end
    assign _2517 = 3'b001;
    assign _2518 = _2516 ? _2517 : _2489;
    assign _2487 = 3'b100;
    assign _2486 = 3'b010;
    assign _2488 = f_lane0_out ? _2487 : _2486;
    assign _2489 = _2482 ? _2488 : _2485;
    assign _2519 = _2116 ? _2518 : _2489;
    assign _2521 = _2467 ? _1378 : _2519;
    assign _2523 = _2465 ? _1378 : _2521;
    assign _38 = _2523;
    always @(posedge _442) begin
        if (_440)
            _2485 <= _1378;
        else
            _2485 <= _38;
    end
    assign _2586 = { _897,
                     _900,
                     _903,
                     _906,
                     gnd,
                     _2485 };
    assign _2579 = _2577 ? _2517 : _2550;
    assign _2549 = f_lane1_out ? _2487 : _2486;
    assign _2550 = _2543 ? _2549 : _2546;
    assign _2580 = _1781 ? _2579 : _2550;
    assign _2582 = _2528 ? _1378 : _2580;
    assign _2584 = _2526 ? _1378 : _2582;
    assign _39 = _2584;
    always @(posedge _442) begin
        if (_440)
            _2546 <= _1378;
        else
            _2546 <= _39;
    end
    assign _2585 = { _911,
                     _914,
                     _921,
                     _928,
                     gnd,
                     _2546 };
    assign _2587 = { _2585,
                     _2586 };
    assign _2615 = 8'b00000001;
    assign _2616 = _2610 + _2615;
    assign _2612 = _2610 == _1530;
    assign _2613 = ~ _2612;
    assign _2604 = ~ g_rx_push_0;
    assign _2601 = _2193 == _1378;
    assign _2602 = ~ _2601;
    assign _2598 = _1937 | _897;
    assign _2595 = ~ _2160;
    assign _2596 = _2465 & _2595;
    assign _2597 = _2596 & _421;
    assign _2599 = _2597 & _2598;
    assign _2603 = _2599 & _2602;
    assign _2605 = _2603 & _2604;
    assign _2594 = _2590 & _2593;
    assign _2606 = _2594 | _2605;
    assign _2607 = _2606 | _76;
    assign _2614 = _2607 & _2613;
    assign _2617 = _2614 ? _2616 : _2610;
    assign _2619 = _46 ? _1532 : _2617;
    assign _41 = _2619;
    always @(posedge _442) begin
        if (_440)
            _2610 <= _1532;
        else
            _2610 <= _41;
    end
    assign _2655 = _2649 + _2615;
    assign _2651 = _2649 == _1530;
    assign _2652 = ~ _2651;
    assign _2643 = ~ g_rx_push;
    assign _2640 = _1858 == _1378;
    assign _2641 = ~ _2640;
    assign _2637 = _1599 | _911;
    assign _2634 = ~ _1825;
    assign _2635 = _2526 & _2634;
    assign _2636 = _2635 & _364;
    assign _2638 = _2636 & _2637;
    assign _2642 = _2638 & _2641;
    assign _2644 = _2642 & _2643;
    assign _2593 = _368 ? _2592 : _874;
    assign _2632 = _2629 & _2593;
    assign _2633 = _2631 | _2632;
    assign _2645 = _2633 | _2644;
    assign _2646 = _2645 | _75;
    assign _2653 = _2646 & _2652;
    assign _2656 = _2653 ? _2655 : _2649;
    assign _2658 = _46 ? _1532 : _2656;
    assign _42 = _2658;
    always @(posedge _442) begin
        if (_440)
            _2649 <= _1532;
        else
            _2649 <= _42;
    end
    assign _2725 = _2719 + _2615;
    assign _2721 = _2719 == _1530;
    assign _2722 = ~ _2721;
    assign _2715 = _2712 & _874;
    assign _2716 = _2714 | _2715;
    assign _2723 = _2716 & _2722;
    assign _2726 = _2723 ? _2725 : _2719;
    assign _2728 = _46 ? _1532 : _2726;
    assign _43 = _2728;
    always @(posedge _442) begin
        if (_440)
            _2719 <= _1532;
        else
            _2719 <= _43;
    end
    assign _2740 = _2734 + _2615;
    assign _2736 = _2734 == _1530;
    assign _2737 = ~ _2736;
    assign _2738 = _2731 & _2737;
    assign _2741 = _2738 ? _2740 : _2734;
    assign _2743 = _46 ? _1532 : _2741;
    assign _44 = _2743;
    always @(posedge _442) begin
        if (_440)
            _2734 <= _1532;
        else
            _2734 <= _44;
    end
    assign _2756 = _2750 + _2615;
    assign _2752 = _2750 == _1530;
    assign _2753 = ~ _2752;
    assign _2754 = _2747 & _2753;
    assign _2757 = _2754 ? _2756 : _2750;
    assign _46 = host_drop_clear;
    assign _2759 = _46 ? _1532 : _2757;
    assign _47 = _2759;
    always @(posedge _442) begin
        if (_440)
            _2750 <= _1532;
        else
            _2750 <= _47;
    end
    assign _2760 = { _2750,
                     _2734,
                     _2719,
                     _2649,
                     _2610 };
    assign _2814 = 1'b1;
    assign _2776 = f_act_en & _2775;
    assign _2810 = _2776 & _2809;
    assign _2815 = _2810 ? _2814 : _2813;
    assign _2817 = _64 ? _1370 : _2815;
    assign _49 = _2817;
    always @(posedge _442) begin
        if (_440)
            _2813 <= _1370;
        else
            _2813 <= _49;
    end
    assign _2821 = { _2363,
                     _2337 };
    assign _2882 = _2878 ? _2870 : _2881;
    assign _2884 = _64 ? _1378 : _2882;
    assign _54 = _2884;
    always @(posedge _442) begin
        if (_440)
            _2881 <= _1378;
        else
            _2881 <= _54;
    end
    assign _2877 = ~ _2876;
    assign _2867 = _2824 ? _2517 : _2486;
    assign _2863 = 3'b011;
    assign _2864 = _2837 ? _2863 : _2487;
    assign _2868 = _2832 ? _2867 : _2864;
    assign _2859 = 3'b101;
    assign _2858 = 3'b110;
    assign _2860 = _2851 ? _2859 : _2858;
    assign _2857 = 3'b111;
    assign _2861 = _2853 ? _2860 : _2857;
    assign _2869 = _2847 ? _2868 : _2861;
    assign _2852 = _238 & _368;
    assign _2848 = _428 | _62;
    assign _2849 = _2848 | _60;
    assign _2850 = _2849 | _272;
    assign _2851 = f_sweeping & _2850;
    assign _2853 = _2851 | _2852;
    assign _2854 = _2853 | _1586;
    assign _2843 = f_image_valid & _2842;
    assign _2844 = ~ _2843;
    assign _2845 = _461 & _2844;
    assign _2835 = _57[1:1];
    assign _2836 = _2835 & _2363;
    assign _57 = host_lane_we;
    assign _2833 = _57[0:0];
    assign _2834 = _2833 & _2337;
    assign _2837 = _2834 | _2836;
    assign _2846 = _2837 | _2845;
    assign _58 = _1503;
    always @(posedge _442) begin
        if (_440)
            _1516 <= _1370;
        else
            _1516 <= _58;
    end
    assign _2829 = _1503 | _1516;
    assign _2828 = _62 & _1557;
    assign _2830 = _2828 & _2829;
    assign _2826 = ~ _1557;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2825 = _62 | _60;
    assign _2827 = _2825 & _2826;
    assign _2831 = _2827 | _2830;
    assign _2823 = ~ _1557;
    assign _2822 = _428 | _425;
    assign _2824 = _2822 & _2823;
    assign _2832 = _2824 | _2831;
    assign _2847 = _2832 | _2846;
    assign _2855 = _2847 | _2854;
    assign _2870 = _2855 ? _2869 : _1378;
    assign _2872 = _2870 == _1378;
    assign _2873 = ~ _2872;
    assign _2878 = _2873 & _2877;
    assign _2886 = _2878 ? _2814 : _2876;
    assign _64 = host_err_clear;
    assign _2888 = _64 ? _1370 : _2886;
    assign _65 = _2888;
    always @(posedge _442) begin
        if (_440)
            _2876 <= _1370;
        else
            _2876 <= _65;
    end
    assign _67 = _1508;
    always @(posedge _442) begin
        if (_440)
            _1511 <= _1532;
        else
            _1511 <= _67;
    end
    assign _1508 = { _1507,
                     f_winner };
    assign _2745 = _1508 == _1511;
    assign _2746 = ~ _2745;
    assign _2889 = ~ _1503;
    assign _2890 = _1500 & _2889;
    assign _68 = _2890;
    always @(posedge _442) begin
        if (_440)
            _1503 <= _1370;
        else
            _1503 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1500 = _1499 & _70;
    assign _2744 = _1500 & _1503;
    assign _2747 = _2744 & _2746;
    assign _2897 = _2747 ? _2814 : _2895;
    assign _2899 = _2892 ? _1370 : _2897;
    assign _71 = _2899;
    always @(posedge _442) begin
        if (_440)
            _2895 <= _1370;
        else
            _2895 <= _71;
    end
    assign _2731 = _305 & _2730;
    assign _2904 = _2731 ? _2814 : _2902;
    assign _2906 = _2892 ? _1370 : _2904;
    assign _73 = _2906;
    always @(posedge _442) begin
        if (_440)
            _2902 <= _1370;
        else
            _2902 <= _73;
    end
    assign _2907 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2907;
    assign _75 = f_pkt_drop1;
    assign _2909 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2909;
    assign _76 = f_pkt_drop0;
    assign _2916 = _76 | _75;
    assign _2914 = _369 & _2592;
    assign _2713 = ~ _2712;
    assign _2706 = f_eng_wait & f_eng_push;
    assign _2714 = _2706 & _2713;
    assign _2630 = ~ _2629;
    assign _2626 = _2622 & _2625;
    assign _2631 = _2626 & _2630;
    assign _2911 = _2631 | _2714;
    assign _77 = _2911;
    assign _2912 = f_rx_push & _874;
    assign _2913 = _2912 | _77;
    assign _2915 = _2913 | _2914;
    assign _2917 = _2915 | _2916;
    assign _2922 = _2917 ? _2814 : _2920;
    assign _2924 = _2892 ? _1370 : _2922;
    assign _78 = _2924;
    always @(posedge _442) begin
        if (_440)
            _2920 <= _1370;
        else
            _2920 <= _78;
    end
    assign _2929 = _2767[61:61];
    assign _2928 = _604[61:61];
    assign _2930 = _1890 ? _2929 : _2928;
    assign _2931 = f_entry_now & _2930;
    assign _2936 = _2931 ? _2814 : _2934;
    assign _82 = host_irq_ack;
    assign _2938 = _82 ? _1370 : _2936;
    assign _2940 = _2892 ? _1370 : _2938;
    assign _83 = _2940;
    always @(posedge _442) begin
        if (_440)
            _2934 <= _1370;
        else
            _2934 <= _83;
    end
    assign _2969 = f_policy == _2968;
    assign _2971 = _2969 ? _2814 : _2927;
    assign _2967 = f_policy == _3770;
    assign _2973 = _2967 ? _2814 : _2971;
    assign _2974 = f_viol_now ? _2973 : _2927;
    assign _2975 = _1499 ? _2927 : _2974;
    assign _2942 = _469 == _1524;
    assign _2976 = _2942 ? _2975 : _2927;
    assign _2978 = _2892 ? _1370 : _2976;
    assign _84 = _2978;
    always @(posedge _442) begin
        if (_440)
            _2927 <= _1370;
        else
            _2927 <= _84;
    end
    assign _2993 = ~ _2992;
    assign _86 = host_tx_wm;
    assign _2986 = { gnd,
                     _86 };
    assign _2987 = _2986 < _370;
    assign _2988 = ~ _2987;
    assign _88 = host_tx_wm_en;
    assign _2989 = _88 & _2988;
    assign _2981 = 5'b00001;
    assign _2979 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2980 = _90 == _2979;
    assign _2982 = _2980 ? _2981 : _90;
    assign _2983 = { gnd,
                     _2982 };
    assign _2984 = f_rx_rc < _2983;
    assign _2985 = ~ _2984;
    assign _2990 = _2985 | _2989;
    assign _2994 = _2990 | _2993;
    assign _2995 = _2994 | _2927;
    assign _2996 = _2995 | _2934;
    assign _93 = ram_cov_rdata;
    assign _2999 = 32'b00000000000000000000000000000000;
    assign _2997 = ~ f_sweeping;
    assign _2998 = _1557 & _2997;
    assign _3000 = _2998 ? _93 : _2999;
    assign _3547 = _3005 == _2857;
    assign _3548 = _3002 & _3547;
    assign _3545 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _442) begin
        if (_440)
            _3549 <= _3545;
        else
            if (_3548)
                _3549 <= _114;
    end
    assign _3541 = _3005 == _2858;
    assign _3542 = _3002 & _3541;
    always @(posedge _442) begin
        if (_440)
            _3543 <= _3545;
        else
            if (_3542)
                _3543 <= _114;
    end
    assign _3535 = _3005 == _2859;
    assign _3536 = _3002 & _3535;
    always @(posedge _442) begin
        if (_440)
            _3537 <= _3545;
        else
            if (_3536)
                _3537 <= _114;
    end
    assign _3529 = _3005 == _2487;
    assign _3530 = _3002 & _3529;
    always @(posedge _442) begin
        if (_440)
            _3531 <= _3545;
        else
            if (_3530)
                _3531 <= _114;
    end
    assign _3523 = _3005 == _2863;
    assign _3524 = _3002 & _3523;
    always @(posedge _442) begin
        if (_440)
            _3525 <= _3545;
        else
            if (_3524)
                _3525 <= _114;
    end
    assign _3517 = _3005 == _2486;
    assign _3518 = _3002 & _3517;
    always @(posedge _442) begin
        if (_440)
            _3519 <= _3545;
        else
            if (_3518)
                _3519 <= _114;
    end
    assign _3511 = _3005 == _2517;
    assign _3512 = _3002 & _3511;
    always @(posedge _442) begin
        if (_440)
            _3513 <= _3545;
        else
            if (_3512)
                _3513 <= _114;
    end
    assign _3007 = _3005 + _2517;
    assign _3008 = _3002 ? _3007 : _3005;
    assign _96 = _3008;
    always @(posedge _442) begin
        if (_440)
            _3005 <= _1378;
        else
            _3005 <= _96;
    end
    assign _3505 = _3005 == _1378;
    assign _3506 = _3002 & _3505;
    assign _3475 = _3366 - _3471;
    assign _3016 = 29'b11111111111111111111111111111;
    assign _3015 = 29'b00000000000000000000000000000;
    assign _3018 = 29'b00000000000000000000000000001;
    assign _3019 = ts_hi_m1 + _3018;
    assign _3012 = ts_reg[2:0];
    assign _3014 = _3012 == _2857;
    assign _3020 = _3014 ? _3019 : ts_hi_m1;
    assign _97 = _3020;
    always @(posedge _442) begin
        if (_440)
            ts_hi_m1 <= _3016;
        else
            ts_hi_m1 <= _97;
    end
    assign _3473 = ts_reg[31:3];
    assign _3038 = _3025 + _2517;
    assign _3034 = _3025 == _2857;
    assign _3035 = ~ _3034;
    assign _3032 = _982[0:0];
    assign _3036 = _3032 & _3035;
    assign _3039 = _3036 ? _3038 : _3025;
    assign _3029 = _982[0:0];
    assign _3030 = ~ _3029;
    assign _3027 = f_changed[0:0];
    assign _3026 = f_chg_now[0:0];
    assign _3028 = _3026 & _3027;
    assign _3031 = _3028 & _3030;
    assign _3041 = _3031 ? _2517 : _3039;
    assign _3022 = _469 == _1523;
    assign _3042 = _3022 ? _3041 : _3025;
    assign _98 = _3042;
    always @(posedge _442) begin
        if (_440)
            _3025 <= _1378;
        else
            _3025 <= _98;
    end
    assign _3464 = _982[0:0];
    assign _3466 = _3464 ? _3025 : _1378;
    assign _3059 = _3046 + _2517;
    assign _3055 = _3046 == _2857;
    assign _3056 = ~ _3055;
    assign _3053 = _982[1:1];
    assign _3057 = _3053 & _3056;
    assign _3060 = _3057 ? _3059 : _3046;
    assign _3050 = _982[1:1];
    assign _3051 = ~ _3050;
    assign _3048 = f_changed[1:1];
    assign _3047 = f_chg_now[1:1];
    assign _3049 = _3047 & _3048;
    assign _3052 = _3049 & _3051;
    assign _3062 = _3052 ? _2517 : _3060;
    assign _3043 = _469 == _1523;
    assign _3063 = _3043 ? _3062 : _3046;
    assign _99 = _3063;
    always @(posedge _442) begin
        if (_440)
            _3046 <= _1378;
        else
            _3046 <= _99;
    end
    assign _3461 = _982[1:1];
    assign _3463 = _3461 ? _3046 : _1378;
    assign _3467 = _3423 ? _3466 : _3463;
    assign _3080 = _3067 + _2517;
    assign _3076 = _3067 == _2857;
    assign _3077 = ~ _3076;
    assign _3074 = _982[2:2];
    assign _3078 = _3074 & _3077;
    assign _3081 = _3078 ? _3080 : _3067;
    assign _3071 = _982[2:2];
    assign _3072 = ~ _3071;
    assign _3069 = f_changed[2:2];
    assign _3068 = f_chg_now[2:2];
    assign _3070 = _3068 & _3069;
    assign _3073 = _3070 & _3072;
    assign _3083 = _3073 ? _2517 : _3081;
    assign _3064 = _469 == _1523;
    assign _3084 = _3064 ? _3083 : _3067;
    assign _100 = _3084;
    always @(posedge _442) begin
        if (_440)
            _3067 <= _1378;
        else
            _3067 <= _100;
    end
    assign _3457 = _982[2:2];
    assign _3459 = _3457 ? _3067 : _1378;
    assign _3101 = _3088 + _2517;
    assign _3097 = _3088 == _2857;
    assign _3098 = ~ _3097;
    assign _3095 = _982[3:3];
    assign _3099 = _3095 & _3098;
    assign _3102 = _3099 ? _3101 : _3088;
    assign _3092 = _982[3:3];
    assign _3093 = ~ _3092;
    assign _3090 = f_changed[3:3];
    assign _3089 = f_chg_now[3:3];
    assign _3091 = _3089 & _3090;
    assign _3094 = _3091 & _3093;
    assign _3104 = _3094 ? _2517 : _3102;
    assign _3085 = _469 == _1523;
    assign _3105 = _3085 ? _3104 : _3088;
    assign _101 = _3105;
    always @(posedge _442) begin
        if (_440)
            _3088 <= _1378;
        else
            _3088 <= _101;
    end
    assign _3454 = _982[3:3];
    assign _3456 = _3454 ? _3088 : _1378;
    assign _3460 = _3426 ? _3459 : _3456;
    assign _3468 = _3425 ? _3467 : _3460;
    assign _3122 = _3109 + _2517;
    assign _3118 = _3109 == _2857;
    assign _3119 = ~ _3118;
    assign _3116 = _982[4:4];
    assign _3120 = _3116 & _3119;
    assign _3123 = _3120 ? _3122 : _3109;
    assign _3113 = _982[4:4];
    assign _3114 = ~ _3113;
    assign _3111 = f_changed[4:4];
    assign _3110 = f_chg_now[4:4];
    assign _3112 = _3110 & _3111;
    assign _3115 = _3112 & _3114;
    assign _3125 = _3115 ? _2517 : _3123;
    assign _3106 = _469 == _1523;
    assign _3126 = _3106 ? _3125 : _3109;
    assign _102 = _3126;
    always @(posedge _442) begin
        if (_440)
            _3109 <= _1378;
        else
            _3109 <= _102;
    end
    assign _3449 = _982[4:4];
    assign _3451 = _3449 ? _3109 : _1378;
    assign _3143 = _3130 + _2517;
    assign _3139 = _3130 == _2857;
    assign _3140 = ~ _3139;
    assign _3137 = _982[5:5];
    assign _3141 = _3137 & _3140;
    assign _3144 = _3141 ? _3143 : _3130;
    assign _3134 = _982[5:5];
    assign _3135 = ~ _3134;
    assign _3132 = f_changed[5:5];
    assign _3131 = f_chg_now[5:5];
    assign _3133 = _3131 & _3132;
    assign _3136 = _3133 & _3135;
    assign _3146 = _3136 ? _2517 : _3144;
    assign _3127 = _469 == _1523;
    assign _3147 = _3127 ? _3146 : _3130;
    assign _103 = _3147;
    always @(posedge _442) begin
        if (_440)
            _3130 <= _1378;
        else
            _3130 <= _103;
    end
    assign _3446 = _982[5:5];
    assign _3448 = _3446 ? _3130 : _1378;
    assign _3452 = _3430 ? _3451 : _3448;
    assign _3164 = _3151 + _2517;
    assign _3160 = _3151 == _2857;
    assign _3161 = ~ _3160;
    assign _3158 = _982[6:6];
    assign _3162 = _3158 & _3161;
    assign _3165 = _3162 ? _3164 : _3151;
    assign _3155 = _982[6:6];
    assign _3156 = ~ _3155;
    assign _3153 = f_changed[6:6];
    assign _3152 = f_chg_now[6:6];
    assign _3154 = _3152 & _3153;
    assign _3157 = _3154 & _3156;
    assign _3167 = _3157 ? _2517 : _3165;
    assign _3148 = _469 == _1523;
    assign _3168 = _3148 ? _3167 : _3151;
    assign _104 = _3168;
    always @(posedge _442) begin
        if (_440)
            _3151 <= _1378;
        else
            _3151 <= _104;
    end
    assign _3442 = _982[6:6];
    assign _3444 = _3442 ? _3151 : _1378;
    assign _3185 = _3172 + _2517;
    assign _3181 = _3172 == _2857;
    assign _3182 = ~ _3181;
    assign _3179 = _982[7:7];
    assign _3183 = _3179 & _3182;
    assign _3186 = _3183 ? _3185 : _3172;
    assign _3176 = _982[7:7];
    assign _3177 = ~ _3176;
    assign _3174 = f_changed[7:7];
    assign _3173 = f_chg_now[7:7];
    assign _3175 = _3173 & _3174;
    assign _3178 = _3175 & _3177;
    assign _3188 = _3178 ? _2517 : _3186;
    assign _3169 = _469 == _1523;
    assign _3189 = _3169 ? _3188 : _3172;
    assign _105 = _3189;
    always @(posedge _442) begin
        if (_440)
            _3172 <= _1378;
        else
            _3172 <= _105;
    end
    assign _3439 = _982[7:7];
    assign _3441 = _3439 ? _3172 : _1378;
    assign _3445 = _3433 ? _3444 : _3441;
    assign _3453 = _3432 ? _3452 : _3445;
    assign _3469 = _3429 ? _3468 : _3453;
    assign _3434 = _1011[7:7];
    assign _3433 = _1011[6:6];
    assign _3435 = _3433 | _3434;
    assign _3431 = _1011[5:5];
    assign _3430 = _1011[4:4];
    assign _3432 = _3430 | _3431;
    assign _3436 = _3432 | _3435;
    assign _3427 = _1011[3:3];
    assign _3426 = _1011[2:2];
    assign _3428 = _3426 | _3427;
    assign _3424 = _1011[1:1];
    assign _3423 = _1011[0:0];
    assign _3425 = _3423 | _3424;
    assign _3429 = _3425 | _3428;
    assign _3437 = _3429 | _3436;
    assign _3470 = _3437 ? _3469 : _1378;
    assign _3207 = _3194 + _2517;
    assign _3203 = _3194 == _2857;
    assign _3204 = ~ _3203;
    assign _3201 = f_changed[0:0];
    assign _3205 = _3201 & _3204;
    assign _3208 = _3205 ? _3207 : _3194;
    assign _3198 = f_changed[0:0];
    assign _3199 = ~ _3198;
    assign _3197 = f_chg_now[0:0];
    assign _3200 = _3197 & _3199;
    assign _3210 = _3200 ? _2517 : _3208;
    assign _3191 = _469 == _1524;
    assign _3196 = _3191 ? _1378 : _3194;
    assign _3190 = _469 == _1523;
    assign _3211 = _3190 ? _3210 : _3196;
    assign _106 = _3211;
    always @(posedge _442) begin
        if (_440)
            _3194 <= _1378;
        else
            _3194 <= _106;
    end
    assign _3412 = f_watch[0:0];
    assign _3411 = f_changed[0:0];
    assign _3413 = _3411 & _3412;
    assign _3415 = _3413 ? _3194 : _1378;
    assign _3229 = _3216 + _2517;
    assign _3225 = _3216 == _2857;
    assign _3226 = ~ _3225;
    assign _3223 = f_changed[1:1];
    assign _3227 = _3223 & _3226;
    assign _3230 = _3227 ? _3229 : _3216;
    assign _3220 = f_changed[1:1];
    assign _3221 = ~ _3220;
    assign _3219 = f_chg_now[1:1];
    assign _3222 = _3219 & _3221;
    assign _3232 = _3222 ? _2517 : _3230;
    assign _3213 = _469 == _1524;
    assign _3218 = _3213 ? _1378 : _3216;
    assign _3212 = _469 == _1523;
    assign _3233 = _3212 ? _3232 : _3218;
    assign _107 = _3233;
    always @(posedge _442) begin
        if (_440)
            _3216 <= _1378;
        else
            _3216 <= _107;
    end
    assign _3407 = f_watch[1:1];
    assign _3406 = f_changed[1:1];
    assign _3408 = _3406 & _3407;
    assign _3410 = _3408 ? _3216 : _1378;
    assign _3416 = _3410 < _3415;
    assign _3417 = _3416 ? _3415 : _3410;
    assign _3251 = _3238 + _2517;
    assign _3247 = _3238 == _2857;
    assign _3248 = ~ _3247;
    assign _3245 = f_changed[2:2];
    assign _3249 = _3245 & _3248;
    assign _3252 = _3249 ? _3251 : _3238;
    assign _3242 = f_changed[2:2];
    assign _3243 = ~ _3242;
    assign _3241 = f_chg_now[2:2];
    assign _3244 = _3241 & _3243;
    assign _3254 = _3244 ? _2517 : _3252;
    assign _3235 = _469 == _1524;
    assign _3240 = _3235 ? _1378 : _3238;
    assign _3234 = _469 == _1523;
    assign _3255 = _3234 ? _3254 : _3240;
    assign _108 = _3255;
    always @(posedge _442) begin
        if (_440)
            _3238 <= _1378;
        else
            _3238 <= _108;
    end
    assign _3400 = f_watch[2:2];
    assign _3399 = f_changed[2:2];
    assign _3401 = _3399 & _3400;
    assign _3403 = _3401 ? _3238 : _1378;
    assign _3273 = _3260 + _2517;
    assign _3269 = _3260 == _2857;
    assign _3270 = ~ _3269;
    assign _3267 = f_changed[3:3];
    assign _3271 = _3267 & _3270;
    assign _3274 = _3271 ? _3273 : _3260;
    assign _3264 = f_changed[3:3];
    assign _3265 = ~ _3264;
    assign _3263 = f_chg_now[3:3];
    assign _3266 = _3263 & _3265;
    assign _3276 = _3266 ? _2517 : _3274;
    assign _3257 = _469 == _1524;
    assign _3262 = _3257 ? _1378 : _3260;
    assign _3256 = _469 == _1523;
    assign _3277 = _3256 ? _3276 : _3262;
    assign _109 = _3277;
    always @(posedge _442) begin
        if (_440)
            _3260 <= _1378;
        else
            _3260 <= _109;
    end
    assign _3395 = f_watch[3:3];
    assign _3394 = f_changed[3:3];
    assign _3396 = _3394 & _3395;
    assign _3398 = _3396 ? _3260 : _1378;
    assign _3404 = _3398 < _3403;
    assign _3405 = _3404 ? _3403 : _3398;
    assign _3418 = _3405 < _3417;
    assign _3419 = _3418 ? _3417 : _3405;
    assign _3295 = _3282 + _2517;
    assign _3291 = _3282 == _2857;
    assign _3292 = ~ _3291;
    assign _3289 = f_changed[4:4];
    assign _3293 = _3289 & _3292;
    assign _3296 = _3293 ? _3295 : _3282;
    assign _3286 = f_changed[4:4];
    assign _3287 = ~ _3286;
    assign _3285 = f_chg_now[4:4];
    assign _3288 = _3285 & _3287;
    assign _3298 = _3288 ? _2517 : _3296;
    assign _3279 = _469 == _1524;
    assign _3284 = _3279 ? _1378 : _3282;
    assign _3278 = _469 == _1523;
    assign _3299 = _3278 ? _3298 : _3284;
    assign _110 = _3299;
    always @(posedge _442) begin
        if (_440)
            _3282 <= _1378;
        else
            _3282 <= _110;
    end
    assign _3386 = f_watch[4:4];
    assign _3385 = f_changed[4:4];
    assign _3387 = _3385 & _3386;
    assign _3389 = _3387 ? _3282 : _1378;
    assign _3317 = _3304 + _2517;
    assign _3313 = _3304 == _2857;
    assign _3314 = ~ _3313;
    assign _3311 = f_changed[5:5];
    assign _3315 = _3311 & _3314;
    assign _3318 = _3315 ? _3317 : _3304;
    assign _3308 = f_changed[5:5];
    assign _3309 = ~ _3308;
    assign _3307 = f_chg_now[5:5];
    assign _3310 = _3307 & _3309;
    assign _3320 = _3310 ? _2517 : _3318;
    assign _3301 = _469 == _1524;
    assign _3306 = _3301 ? _1378 : _3304;
    assign _3300 = _469 == _1523;
    assign _3321 = _3300 ? _3320 : _3306;
    assign _111 = _3321;
    always @(posedge _442) begin
        if (_440)
            _3304 <= _1378;
        else
            _3304 <= _111;
    end
    assign _3381 = f_watch[5:5];
    assign _3380 = f_changed[5:5];
    assign _3382 = _3380 & _3381;
    assign _3384 = _3382 ? _3304 : _1378;
    assign _3390 = _3384 < _3389;
    assign _3391 = _3390 ? _3389 : _3384;
    assign _3339 = _3326 + _2517;
    assign _3335 = _3326 == _2857;
    assign _3336 = ~ _3335;
    assign _3333 = f_changed[6:6];
    assign _3337 = _3333 & _3336;
    assign _3340 = _3337 ? _3339 : _3326;
    assign _3330 = f_changed[6:6];
    assign _3331 = ~ _3330;
    assign _3329 = f_chg_now[6:6];
    assign _3332 = _3329 & _3331;
    assign _3342 = _3332 ? _2517 : _3340;
    assign _3323 = _469 == _1524;
    assign _3328 = _3323 ? _1378 : _3326;
    assign _3322 = _469 == _1523;
    assign _3343 = _3322 ? _3342 : _3328;
    assign _112 = _3343;
    always @(posedge _442) begin
        if (_440)
            _3326 <= _1378;
        else
            _3326 <= _112;
    end
    assign _3374 = f_watch[6:6];
    assign _3373 = f_changed[6:6];
    assign _3375 = _3373 & _3374;
    assign _3377 = _3375 ? _3326 : _1378;
    assign _3361 = _3348 + _2517;
    assign _3357 = _3348 == _2857;
    assign _3358 = ~ _3357;
    assign _3355 = f_changed[7:7];
    assign _3359 = _3355 & _3358;
    assign _3362 = _3359 ? _3361 : _3348;
    assign _3352 = f_changed[7:7];
    assign _3353 = ~ _3352;
    assign _3351 = f_chg_now[7:7];
    assign _3354 = _3351 & _3353;
    assign _3364 = _3354 ? _2517 : _3362;
    assign _3345 = _469 == _1524;
    assign _3350 = _3345 ? _1378 : _3348;
    assign _3344 = _469 == _1523;
    assign _3365 = _3344 ? _3364 : _3350;
    assign _113 = _3365;
    always @(posedge _442) begin
        if (_440)
            _3348 <= _1378;
        else
            _3348 <= _113;
    end
    assign _3369 = f_watch[7:7];
    assign _3368 = f_changed[7:7];
    assign _3370 = _3368 & _3369;
    assign _3372 = _3370 ? _3348 : _1378;
    assign _3378 = _3372 < _3377;
    assign _3379 = _3378 ? _3377 : _3372;
    assign _3392 = _3379 < _3391;
    assign _3393 = _3392 ? _3391 : _3379;
    assign _3420 = _3393 < _3419;
    assign _3421 = _3420 ? _3419 : _3393;
    assign _3422 = f_unexp_now ? _3421 : _1378;
    assign _3471 = f_amb_now ? _3470 : _3422;
    assign _3366 = ts_reg[2:0];
    assign _3472 = _3366 < _3471;
    assign _3474 = _3472 ? ts_hi_m1 : _3473;
    assign _3476 = { _3474,
                     _3475 };
    assign _3480 = { _3476,
                     _1507,
                     _3479,
                     _492 };
    always @(posedge _442) begin
        if (_440)
            _3483 <= _3545;
        else
            _3483 <= _3480;
    end
    assign _114 = _3483;
    always @(posedge _442) begin
        if (_440)
            _3507 <= _3545;
        else
            if (_3506)
                _3507 <= _114;
    end
    assign _3500 = _3498 + _2517;
    assign _3490 = _115 + _2315;
    assign _3488 = _115 - _2315;
    assign _3491 = _3002 ? _3490 : _3488;
    assign _2730 = _115 == _2280;
    assign _3001 = ~ _2730;
    assign _3002 = _305 & _3001;
    assign _3486 = _3002 ^ _3485;
    assign _3492 = _3486 ? _3491 : _115;
    always @(posedge _442) begin
        if (_440)
            _3495 <= _2320;
        else
            _3495 <= _3492;
    end
    assign _115 = _3495;
    assign _2992 = _115 == _2320;
    assign _3484 = ~ _2992;
    assign _117 = host_vlog_pop;
    assign _3485 = _117 & _3484;
    assign _3501 = _3485 ? _3500 : _3498;
    assign _118 = _3501;
    always @(posedge _442) begin
        if (_440)
            _3498 <= _1378;
        else
            _3498 <= _118;
    end
    always @* begin
        case (_3498)
        0:
            _3550 <= _3507;
        1:
            _3550 <= _3513;
        2:
            _3550 <= _3519;
        3:
            _3550 <= _3525;
        4:
            _3550 <= _3531;
        5:
            _3550 <= _3537;
        6:
            _3550 <= _3543;
        default:
            _3550 <= _3549;
        endcase
    end
    assign _3762 = 5'b11111;
    assign _3763 = _121 == _3762;
    assign _3764 = _3556 & _3763;
    always @(posedge _442) begin
        if (_440)
            _3765 <= _1532;
        else
            if (_3764)
                _3765 <= _308;
    end
    assign _3756 = 5'b11110;
    assign _3757 = _121 == _3756;
    assign _3758 = _3556 & _3757;
    always @(posedge _442) begin
        if (_440)
            _3759 <= _1532;
        else
            if (_3758)
                _3759 <= _308;
    end
    assign _3750 = 5'b11101;
    assign _3751 = _121 == _3750;
    assign _3752 = _3556 & _3751;
    always @(posedge _442) begin
        if (_440)
            _3753 <= _1532;
        else
            if (_3752)
                _3753 <= _308;
    end
    assign _3744 = 5'b11100;
    assign _3745 = _121 == _3744;
    assign _3746 = _3556 & _3745;
    always @(posedge _442) begin
        if (_440)
            _3747 <= _1532;
        else
            if (_3746)
                _3747 <= _308;
    end
    assign _3738 = 5'b11011;
    assign _3739 = _121 == _3738;
    assign _3740 = _3556 & _3739;
    always @(posedge _442) begin
        if (_440)
            _3741 <= _1532;
        else
            if (_3740)
                _3741 <= _308;
    end
    assign _3732 = 5'b11010;
    assign _3733 = _121 == _3732;
    assign _3734 = _3556 & _3733;
    always @(posedge _442) begin
        if (_440)
            _3735 <= _1532;
        else
            if (_3734)
                _3735 <= _308;
    end
    assign _3726 = 5'b11001;
    assign _3727 = _121 == _3726;
    assign _3728 = _3556 & _3727;
    always @(posedge _442) begin
        if (_440)
            _3729 <= _1532;
        else
            if (_3728)
                _3729 <= _308;
    end
    assign _3720 = 5'b11000;
    assign _3721 = _121 == _3720;
    assign _3722 = _3556 & _3721;
    always @(posedge _442) begin
        if (_440)
            _3723 <= _1532;
        else
            if (_3722)
                _3723 <= _308;
    end
    assign _3714 = 5'b10111;
    assign _3715 = _121 == _3714;
    assign _3716 = _3556 & _3715;
    always @(posedge _442) begin
        if (_440)
            _3717 <= _1532;
        else
            if (_3716)
                _3717 <= _308;
    end
    assign _3708 = 5'b10110;
    assign _3709 = _121 == _3708;
    assign _3710 = _3556 & _3709;
    always @(posedge _442) begin
        if (_440)
            _3711 <= _1532;
        else
            if (_3710)
                _3711 <= _308;
    end
    assign _3702 = 5'b10101;
    assign _3703 = _121 == _3702;
    assign _3704 = _3556 & _3703;
    always @(posedge _442) begin
        if (_440)
            _3705 <= _1532;
        else
            if (_3704)
                _3705 <= _308;
    end
    assign _3696 = 5'b10100;
    assign _3697 = _121 == _3696;
    assign _3698 = _3556 & _3697;
    always @(posedge _442) begin
        if (_440)
            _3699 <= _1532;
        else
            if (_3698)
                _3699 <= _308;
    end
    assign _3690 = 5'b10011;
    assign _3691 = _121 == _3690;
    assign _3692 = _3556 & _3691;
    always @(posedge _442) begin
        if (_440)
            _3693 <= _1532;
        else
            if (_3692)
                _3693 <= _308;
    end
    assign _3684 = 5'b10010;
    assign _3685 = _121 == _3684;
    assign _3686 = _3556 & _3685;
    always @(posedge _442) begin
        if (_440)
            _3687 <= _1532;
        else
            if (_3686)
                _3687 <= _308;
    end
    assign _3678 = 5'b10001;
    assign _3679 = _121 == _3678;
    assign _3680 = _3556 & _3679;
    always @(posedge _442) begin
        if (_440)
            _3681 <= _1532;
        else
            if (_3680)
                _3681 <= _308;
    end
    assign _3672 = 5'b10000;
    assign _3673 = _121 == _3672;
    assign _3674 = _3556 & _3673;
    always @(posedge _442) begin
        if (_440)
            _3675 <= _1532;
        else
            if (_3674)
                _3675 <= _308;
    end
    assign _3666 = 5'b01111;
    assign _3667 = _121 == _3666;
    assign _3668 = _3556 & _3667;
    always @(posedge _442) begin
        if (_440)
            _3669 <= _1532;
        else
            if (_3668)
                _3669 <= _308;
    end
    assign _3660 = 5'b01110;
    assign _3661 = _121 == _3660;
    assign _3662 = _3556 & _3661;
    always @(posedge _442) begin
        if (_440)
            _3663 <= _1532;
        else
            if (_3662)
                _3663 <= _308;
    end
    assign _3654 = 5'b01101;
    assign _3655 = _121 == _3654;
    assign _3656 = _3556 & _3655;
    always @(posedge _442) begin
        if (_440)
            _3657 <= _1532;
        else
            if (_3656)
                _3657 <= _308;
    end
    assign _3648 = 5'b01100;
    assign _3649 = _121 == _3648;
    assign _3650 = _3556 & _3649;
    always @(posedge _442) begin
        if (_440)
            _3651 <= _1532;
        else
            if (_3650)
                _3651 <= _308;
    end
    assign _3642 = 5'b01011;
    assign _3643 = _121 == _3642;
    assign _3644 = _3556 & _3643;
    always @(posedge _442) begin
        if (_440)
            _3645 <= _1532;
        else
            if (_3644)
                _3645 <= _308;
    end
    assign _3636 = 5'b01010;
    assign _3637 = _121 == _3636;
    assign _3638 = _3556 & _3637;
    always @(posedge _442) begin
        if (_440)
            _3639 <= _1532;
        else
            if (_3638)
                _3639 <= _308;
    end
    assign _3630 = 5'b01001;
    assign _3631 = _121 == _3630;
    assign _3632 = _3556 & _3631;
    always @(posedge _442) begin
        if (_440)
            _3633 <= _1532;
        else
            if (_3632)
                _3633 <= _308;
    end
    assign _3624 = 5'b01000;
    assign _3625 = _121 == _3624;
    assign _3626 = _3556 & _3625;
    always @(posedge _442) begin
        if (_440)
            _3627 <= _1532;
        else
            if (_3626)
                _3627 <= _308;
    end
    assign _3618 = 5'b00111;
    assign _3619 = _121 == _3618;
    assign _3620 = _3556 & _3619;
    always @(posedge _442) begin
        if (_440)
            _3621 <= _1532;
        else
            if (_3620)
                _3621 <= _308;
    end
    assign _3612 = 5'b00110;
    assign _3613 = _121 == _3612;
    assign _3614 = _3556 & _3613;
    always @(posedge _442) begin
        if (_440)
            _3615 <= _1532;
        else
            if (_3614)
                _3615 <= _308;
    end
    assign _3606 = 5'b00101;
    assign _3607 = _121 == _3606;
    assign _3608 = _3556 & _3607;
    always @(posedge _442) begin
        if (_440)
            _3609 <= _1532;
        else
            if (_3608)
                _3609 <= _308;
    end
    assign _3600 = 5'b00100;
    assign _3601 = _121 == _3600;
    assign _3602 = _3556 & _3601;
    always @(posedge _442) begin
        if (_440)
            _3603 <= _1532;
        else
            if (_3602)
                _3603 <= _308;
    end
    assign _3594 = 5'b00011;
    assign _3595 = _121 == _3594;
    assign _3596 = _3556 & _3595;
    always @(posedge _442) begin
        if (_440)
            _3597 <= _1532;
        else
            if (_3596)
                _3597 <= _308;
    end
    assign _3588 = 5'b00010;
    assign _3589 = _121 == _3588;
    assign _3590 = _3556 & _3589;
    always @(posedge _442) begin
        if (_440)
            _3591 <= _1532;
        else
            if (_3590)
                _3591 <= _308;
    end
    assign _3583 = _121 == _2981;
    assign _3584 = _3556 & _3583;
    always @(posedge _442) begin
        if (_440)
            _3585 <= _1532;
        else
            if (_3584)
                _3585 <= _308;
    end
    assign _3563 = f_rx_rc[4:0];
    assign _3564 = _3562 + _3563;
    assign _3558 = _121 + _2981;
    assign _3559 = _3556 ? _3558 : _121;
    assign _3565 = _306 ? _3564 : _3559;
    always @(posedge _442) begin
        if (_440)
            _3568 <= _2979;
        else
            _3568 <= _3565;
    end
    assign _121 = _3568;
    assign _3577 = _121 == _2979;
    assign _3578 = _3556 & _3577;
    always @(posedge _442) begin
        if (_440)
            _3579 <= _1532;
        else
            if (_3578)
                _3579 <= _308;
    end
    assign _3572 = _3562 + _2981;
    assign _3573 = _3570 ? _3572 : _3562;
    assign _122 = _3573;
    always @(posedge _442) begin
        if (_440)
            _3562 <= _2979;
        else
            _3562 <= _122;
    end
    always @* begin
        case (_3562)
        0:
            _3766 <= _3579;
        1:
            _3766 <= _3585;
        2:
            _3766 <= _3591;
        3:
            _3766 <= _3597;
        4:
            _3766 <= _3603;
        5:
            _3766 <= _3609;
        6:
            _3766 <= _3615;
        7:
            _3766 <= _3621;
        8:
            _3766 <= _3627;
        9:
            _3766 <= _3633;
        10:
            _3766 <= _3639;
        11:
            _3766 <= _3645;
        12:
            _3766 <= _3651;
        13:
            _3766 <= _3657;
        14:
            _3766 <= _3663;
        15:
            _3766 <= _3669;
        16:
            _3766 <= _3675;
        17:
            _3766 <= _3681;
        18:
            _3766 <= _3687;
        19:
            _3766 <= _3693;
        20:
            _3766 <= _3699;
        21:
            _3766 <= _3705;
        22:
            _3766 <= _3711;
        23:
            _3766 <= _3717;
        24:
            _3766 <= _3723;
        25:
            _3766 <= _3729;
        26:
            _3766 <= _3735;
        27:
            _3766 <= _3741;
        28:
            _3766 <= _3747;
        29:
            _3766 <= _3753;
        30:
            _3766 <= _3759;
        default:
            _3766 <= _3765;
        endcase
    end
    assign _3767 = 32'b00000000000000000000000000000001;
    assign _3768 = ts_reg + _3767;
    assign _126 = _3768;
    always @(posedge _442) begin
        if (_440)
            ts_reg <= _2999;
        else
            ts_reg <= _126;
    end
    assign _3770 = 2'b00;
    assign _3477 = { _2956,
                     f_unexp_now };
    assign _3479 = f_amb_now ? _3770 : _3477;
    always @(posedge _442) begin
        if (_440)
            _3771 <= _3770;
        else
            _3771 <= _3479;
    end
    always @(posedge _442) begin
        if (_440)
            _3774 <= _1370;
        else
            _3774 <= f_viol_now;
    end
    always @(posedge _442) begin
        if (_440)
            _3777 <= _3770;
        else
            _3777 <= f_winner;
    end
    always @(posedge _442) begin
        if (_440)
            _3780 <= _1370;
        else
            _3780 <= _1499;
    end
    assign _3781 = _604[60:60];
    assign _3782 = f_in_eval & _3781;
    assign _3783 = ~ _1557;
    assign _3934 = _139 & _3933;
    assign _3935 = ~ _3934;
    assign _3808 = _2767[23:16];
    assign _3807 = _604[23:16];
    assign _3809 = _1890 ? _3808 : _3807;
    assign _3805 = _1005[86:79];
    assign _3804 = _999[86:79];
    assign _3803 = _993[86:79];
    assign _3802 = _485[86:79];
    always @* begin
        case (f_winner)
        0:
            _3806 <= _3802;
        1:
            _3806 <= _3803;
        2:
            _3806 <= _3804;
        default:
            _3806 <= _3805;
        endcase
    end
    assign _3810 = f_entry_now ? _3809 : _3806;
    assign _3811 = _3810 & f_a_mask;
    assign _3800 = ~ f_a_mask;
    assign _3801 = f_poe & _3800;
    assign _3812 = _3801 | _3811;
    assign _3852 = _3812 | _3851;
    assign _3853 = _3787 ? _3852 : f_poe;
    assign _3855 = _454 ? _1532 : _3853;
    assign _3857 = _2892 ? _1532 : _3855;
    assign _136 = _3857;
    always @(posedge _442) begin
        if (_440)
            f_poe <= _1532;
        else
            f_poe <= _136;
    end
    assign _3936 = f_poe & _3935;
    assign _139 = host_open_drain;
    assign _6321 = ~ _139;
    assign _3931 = f_lane1_out & _3925;
    assign _3930 = ~ f_lane1_out;
    assign _3928 = ~ f_lane0_out;
    assign _3929 = _3928 & _3925;
    assign _3927 = f_lane0_out & _3925;
    assign _3926 = ~ f_lane0_out;
    assign _3925 = f_pout[0:0];
    assign _3924 = _464[2:0];
    always @* begin
        case (_3924)
        0:
            _3932 <= _3925;
        1:
            _3932 <= f_lane0_out;
        2:
            _3932 <= _3926;
        3:
            _3932 <= _3927;
        4:
            _3932 <= _3929;
        5:
            _3932 <= f_lane1_out;
        6:
            _3932 <= _3930;
        default:
            _3932 <= _3931;
        endcase
    end
    assign _3922 = f_lane1_out & _3916;
    assign _3921 = ~ f_lane1_out;
    assign _3919 = ~ f_lane0_out;
    assign _3920 = _3919 & _3916;
    assign _3918 = f_lane0_out & _3916;
    assign _3917 = ~ f_lane0_out;
    assign _3916 = f_pout[1:1];
    assign _3915 = _464[5:3];
    always @* begin
        case (_3915)
        0:
            _3923 <= _3916;
        1:
            _3923 <= f_lane0_out;
        2:
            _3923 <= _3917;
        3:
            _3923 <= _3918;
        4:
            _3923 <= _3920;
        5:
            _3923 <= f_lane1_out;
        6:
            _3923 <= _3921;
        default:
            _3923 <= _3922;
        endcase
    end
    assign _3913 = f_lane1_out & _3907;
    assign _3912 = ~ f_lane1_out;
    assign _3910 = ~ f_lane0_out;
    assign _3911 = _3910 & _3907;
    assign _3909 = f_lane0_out & _3907;
    assign _3908 = ~ f_lane0_out;
    assign _3907 = f_pout[2:2];
    assign _3906 = _464[8:6];
    always @* begin
        case (_3906)
        0:
            _3914 <= _3907;
        1:
            _3914 <= f_lane0_out;
        2:
            _3914 <= _3908;
        3:
            _3914 <= _3909;
        4:
            _3914 <= _3911;
        5:
            _3914 <= f_lane1_out;
        6:
            _3914 <= _3912;
        default:
            _3914 <= _3913;
        endcase
    end
    assign _3904 = f_lane1_out & _3898;
    assign _3903 = ~ f_lane1_out;
    assign _3901 = ~ f_lane0_out;
    assign _3902 = _3901 & _3898;
    assign _3900 = f_lane0_out & _3898;
    assign _3899 = ~ f_lane0_out;
    assign _3898 = f_pout[3:3];
    assign _3897 = _464[11:9];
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
    assign _3889 = f_pout[4:4];
    assign _3888 = _464[14:12];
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
    assign _3880 = f_pout[5:5];
    assign _3879 = _464[17:15];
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
    assign _3871 = f_pout[6:6];
    assign _3870 = _464[20:18];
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
    assign _6312 = _6311[3:0];
    assign _6314 = { _6312,
                     _2320 };
    assign _6308 = _6307[5:0];
    assign _6310 = { _6308,
                     _3770 };
    assign _6304 = f_tx_sr[6:0];
    assign _6306 = { _6304,
                     _1370 };
    assign _6303 = f_w_tx_pin[0:0];
    assign _6307 = _6303 ? _6306 : f_tx_sr;
    assign _6302 = f_w_tx_pin[1:1];
    assign _6311 = _6302 ? _6310 : _6307;
    assign _6301 = f_w_tx_pin[2:2];
    assign _6315 = _6301 ? _6314 : _6311;
    assign _6316 = _6315 & _3851;
    assign _3847 = _3846[3:0];
    assign _3849 = { _3847,
                     _2320 };
    assign _3843 = _3842[5:0];
    assign _3845 = { _3843,
                     _3770 };
    assign _3839 = _3838[6:0];
    assign _3841 = { _3839,
                     _1370 };
    assign _3836 = 8'b00001111;
    assign _3835 = 8'b00000011;
    always @* begin
        case (_3833)
        0:
            _3838 <= _2615;
        1:
            _3838 <= _3835;
        2:
            _3838 <= _3836;
        default:
            _3838 <= _1530;
        endcase
    end
    assign _3828 = f_w_tx_pin[0:0];
    assign _3842 = _3828 ? _3841 : _3838;
    assign _3827 = f_w_tx_pin[1:1];
    assign _3846 = _3827 ? _3845 : _3842;
    assign _3826 = f_w_tx_pin[2:2];
    assign _3850 = _3826 ? _3849 : _3846;
    assign _3813 = ~ f_entry_now;
    assign f_a_tx_en = _3813 & _3818;
    assign _3851 = f_a_tx_en ? _3850 : _1532;
    assign _6299 = ~ _3851;
    assign _6294 = _2767[15:8];
    assign _6293 = _604[15:8];
    assign _6295 = _1890 ? _6294 : _6293;
    assign _6291 = _1005[78:71];
    assign _6290 = _999[78:71];
    assign _6289 = _993[78:71];
    assign _6288 = _485[78:71];
    always @* begin
        case (f_winner)
        0:
            _6292 <= _6288;
        1:
            _6292 <= _6289;
        2:
            _6292 <= _6290;
        default:
            _6292 <= _6291;
        endcase
    end
    assign _6296 = f_entry_now ? _6295 : _6292;
    assign _6297 = _6296 & f_a_mask;
    assign _3797 = _2767[7:0];
    assign _3796 = _604[7:0];
    assign _3798 = _1890 ? _3797 : _3796;
    assign _3794 = _1005[70:63];
    assign _3793 = _999[70:63];
    assign _3792 = _993[70:63];
    assign _3791 = _485[70:63];
    always @* begin
        case (f_winner)
        0:
            _3795 <= _3791;
        1:
            _3795 <= _3792;
        2:
            _3795 <= _3793;
        default:
            _3795 <= _3794;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3798 : _3795;
    assign _6286 = ~ f_a_mask;
    assign _6287 = f_pout & _6286;
    assign _6298 = _6287 | _6297;
    assign _6300 = _6298 & _6299;
    assign _6317 = _6300 | _6316;
    assign _3785 = _934 == _3770;
    assign f_drive = _3785 | _936;
    assign _3787 = f_act_en & f_drive;
    assign _6318 = _3787 ? _6317 : f_pout;
    assign _2840 = { gnd,
                     _444 };
    assign _2841 = _2840 < _1580;
    assign _2838 = { gnd,
                     _149 };
    assign _2839 = _2838 < _1580;
    assign _2842 = _2839 & _2841;
    assign _141 = host_crc_expect;
    assign _6279 = 32'b11111111111111111111111111111111;
    assign _4048 = 32'b11101101101110001000001100100000;
    assign _4046 = _4040[31:1];
    assign _4047 = { _1370,
                     _4046 };
    assign _4049 = _4047 ^ _4048;
    assign _4043 = _4040[31:1];
    assign _4044 = { _1370,
                     _4043 };
    assign _4036 = _4030[31:1];
    assign _4037 = { _1370,
                     _4036 };
    assign _4039 = _4037 ^ _4048;
    assign _4033 = _4030[31:1];
    assign _4034 = { _1370,
                     _4033 };
    assign _4026 = _4020[31:1];
    assign _4027 = { _1370,
                     _4026 };
    assign _4029 = _4027 ^ _4048;
    assign _4023 = _4020[31:1];
    assign _4024 = { _1370,
                     _4023 };
    assign _4016 = _4010[31:1];
    assign _4017 = { _1370,
                     _4016 };
    assign _4019 = _4017 ^ _4048;
    assign _4013 = _4010[31:1];
    assign _4014 = { _1370,
                     _4013 };
    assign _4006 = _4000[31:1];
    assign _4007 = { _1370,
                     _4006 };
    assign _4009 = _4007 ^ _4048;
    assign _4003 = _4000[31:1];
    assign _4004 = { _1370,
                     _4003 };
    assign _3996 = _3990[31:1];
    assign _3997 = { _1370,
                     _3996 };
    assign _3999 = _3997 ^ _4048;
    assign _3993 = _3990[31:1];
    assign _3994 = { _1370,
                     _3993 };
    assign _3986 = _3980[31:1];
    assign _3987 = { _1370,
                     _3986 };
    assign _3989 = _3987 ^ _4048;
    assign _3983 = _3980[31:1];
    assign _3984 = { _1370,
                     _3983 };
    assign _3976 = _3970[31:1];
    assign _3977 = { _1370,
                     _3976 };
    assign _3979 = _3977 ^ _4048;
    assign _3973 = _3970[31:1];
    assign _3974 = { _1370,
                     _3973 };
    assign _3967 = _260[127:120];
    assign _3966 = _260[119:112];
    assign _3965 = _260[111:104];
    assign _3964 = _260[103:96];
    assign _3963 = _260[95:88];
    assign _3962 = _260[87:80];
    assign _3961 = _260[79:72];
    assign _3960 = _260[71:64];
    assign _3959 = _260[63:56];
    assign _3958 = _260[55:48];
    assign _3957 = _260[47:40];
    assign _3956 = _260[39:32];
    assign _3955 = _260[31:24];
    assign _3954 = _260[23:16];
    assign _3953 = _260[15:8];
    assign _3952 = _260[7:0];
    assign _3949 = 13'b0000000000001;
    assign _3950 = f_sw_cnt - _3949;
    assign _3951 = _3950[3:0];
    always @* begin
        case (_3951)
        0:
            _3968 <= _3952;
        1:
            _3968 <= _3953;
        2:
            _3968 <= _3954;
        3:
            _3968 <= _3955;
        4:
            _3968 <= _3956;
        5:
            _3968 <= _3957;
        6:
            _3968 <= _3958;
        7:
            _3968 <= _3959;
        8:
            _3968 <= _3960;
        9:
            _3968 <= _3961;
        10:
            _3968 <= _3962;
        11:
            _3968 <= _3963;
        12:
            _3968 <= _3964;
        13:
            _3968 <= _3965;
        14:
            _3968 <= _3966;
        default:
            _3968 <= _3967;
        endcase
    end
    assign _3948 = 24'b000000000000000000000000;
    assign _3969 = { _3948,
                     _3968 };
    assign _3946 = f_sw_cnt == _1385;
    assign _3947 = ~ _3946;
    assign _4051 = _3947 ? _4050 : _3944;
    assign _3944 = _3939 ? _6279 : _3942;
    assign _4052 = f_sweeping ? _4051 : _3944;
    assign _142 = _4052;
    always @(posedge _442) begin
        if (_440)
            _3942 <= _6279;
        else
            _3942 <= _142;
    end
    assign _3970 = _3942 ^ _3969;
    assign _3971 = _3970[0:0];
    assign _3980 = _3971 ? _3979 : _3974;
    assign _3981 = _3980[0:0];
    assign _3990 = _3981 ? _3989 : _3984;
    assign _3991 = _3990[0:0];
    assign _4000 = _3991 ? _3999 : _3994;
    assign _4001 = _4000[0:0];
    assign _4010 = _4001 ? _4009 : _4004;
    assign _4011 = _4010[0:0];
    assign _4020 = _4011 ? _4019 : _4014;
    assign _4021 = _4020[0:0];
    assign _4030 = _4021 ? _4029 : _4024;
    assign _4031 = _4030[0:0];
    assign _4040 = _4031 ? _4039 : _4034;
    assign _4041 = _4040[0:0];
    assign _4050 = _4041 ? _4049 : _4044;
    assign _6280 = _4050 ^ _6279;
    assign f_sw_match = _6280 == _141;
    assign _6282 = f_sw_last ? f_sw_match : _6278;
    assign _6284 = _6266 ? _1370 : _6282;
    assign _6273 = f_store_we | _145;
    assign _6274 = _6273 | f_spec_we;
    assign _6276 = _6274 ? _1370 : f_image_valid;
    assign _6278 = _3939 ? _1370 : _6276;
    assign _4056 = f_sw_cnt + _3949;
    assign _4054 = _3939 ? _1385 : f_sw_cnt;
    assign _4057 = f_sweeping ? _4056 : _4054;
    assign _143 = _4057;
    always @(posedge _442) begin
        if (_440)
            f_sw_cnt <= _1385;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1582;
    assign _6269 = f_sw_last ? _1370 : _6262;
    assign _145 = host_crc_expect_we;
    assign _6263 = _461 | _428;
    assign _6264 = _6263 | _145;
    assign _6265 = _6264 | f_spec_we;
    assign _6266 = f_sweeping & _6265;
    assign _6271 = _6266 ? _1370 : _6269;
    assign _3938 = ~ f_sweeping;
    assign _6255 = f_entry_now ? _1524 : _469;
    assign _6251 = _6188 ? _1523 : _469;
    assign _2968 = 2'b11;
    assign _6242 = f_policy == _2968;
    assign _6244 = _6242 ? _3770 : _469;
    assign _6241 = f_policy == _1524;
    assign _6246 = _6241 ? _1523 : _6244;
    assign _6240 = f_policy == _3770;
    assign _6248 = _6240 ? _3770 : _6246;
    assign _6249 = f_viol_now ? _6248 : _469;
    assign _1494 = f_chgmask3 & f_multi_eff;
    assign _1496 = _1494 == _1532;
    assign _1487 = _1442 == _1367;
    assign _1482 = 16'b0000000000000000;
    assign _1483 = _1442 == _1482;
    assign _1484 = _1483 & _1464;
    assign _1481 = _1418 == _1438;
    assign _1485 = _1481 | _1484;
    assign _1488 = _1417 ? _1487 : _1485;
    assign _1478 = _963[3:0];
    assign _1480 = _1478 == _2320;
    assign _1489 = _1480 | _1488;
    assign _1476 = _1442 == _1367;
    assign _1472 = _1442 == _1482;
    assign _1473 = _1472 & _1464;
    assign _1470 = _1418 == _1438;
    assign _1474 = _1470 | _1473;
    assign _1477 = _1417 ? _1476 : _1474;
    assign _1468 = _1429 == _1367;
    assign _1463 = { _1385,
                     f_adjage3 };
    assign _1464 = _1415 < _1463;
    assign _1461 = _1429 == _1482;
    assign _1465 = _1461 & _1464;
    assign _1459 = _1418 == _1426;
    assign _1466 = _1459 | _1465;
    assign _1469 = _1417 ? _1468 : _1466;
    assign _1458 = _1005[104:103];
    always @* begin
        case (_1458)
        0:
            _1490 <= vdd;
        1:
            _1490 <= _1469;
        2:
            _1490 <= _1477;
        default:
            _1490 <= _1489;
        endcase
    end
    assign _1457 = ~ _936;
    assign _1491 = _1457 | _1490;
    assign _1442 = _1005[57:42];
    assign _1444 = _1442 == _1367;
    assign _1437 = 17'b00000000000000000;
    assign _1433 = _1315[57:42];
    assign _1434 = { gnd,
                     _1433 };
    assign _1435 = _1434 + _1422;
    always @(posedge _442) begin
        if (_440)
            _1438 <= _1437;
        else
            _1438 <= _1435;
    end
    assign _1439 = _1438 < _1418;
    assign _1440 = ~ _1439;
    assign _1429 = _1005[41:26];
    assign _1431 = _1429 == _1482;
    assign _1421 = 14'b00000000000000;
    assign _1422 = { _1421,
                     _1354 };
    assign _1419 = _1315[41:26];
    assign _1420 = { gnd,
                     _1419 };
    assign _1423 = _1420 + _1422;
    always @(posedge _442) begin
        if (_440)
            _1426 <= _1437;
        else
            _1426 <= _1423;
    end
    assign _1418 = { gnd,
                     _1415 };
    assign _1427 = _1418 < _1426;
    assign _1428 = ~ _1427;
    assign _1432 = _1428 | _1431;
    assign _1441 = _1432 & _1440;
    assign _1360 = _1005[25:24];
    always @* begin
        case (_1360)
        0:
            _1415 <= f_clk0;
        1:
            _1415 <= _528;
        2:
            _1415 <= _531;
        default:
            _1415 <= _531;
        endcase
    end
    assign _1417 = _1415 == _1367;
    assign _1445 = _1417 ? _1444 : _1441;
    assign _1409 = f_changed_all & f_chgmask3;
    assign _1411 = _1409 == _1532;
    assign _1412 = ~ _1411;
    assign _1408 = f_chgmask3 == _1532;
    assign _1413 = _1408 | _1412;
    assign _1402 = _1005[7:0];
    assign _1400 = _1005[15:8];
    assign _1401 = _492 ^ _1400;
    assign _1403 = _1401 & _1402;
    assign _1405 = _1403 == _1532;
    assign _1406 = f_valid3 & _1405;
    assign _1414 = _1406 & _1413;
    assign _1446 = _1414 & _1445;
    assign _1456 = _1446 & _1455;
    assign _1492 = _1456 & _1491;
    assign _1493 = f_in_eval & _1492;
    assign _1497 = _1493 & _1496;
    assign f_fire3 = _1497 & _1020;
    assign _985 = f_chgmask0 & f_multi_eff;
    assign _987 = _985 == _1532;
    assign _973 = _843 == _1367;
    assign _969 = _843 == _1482;
    assign _970 = _969 & _947;
    assign _967 = _536 == _839;
    assign _971 = _967 | _970;
    assign _974 = _534 ? _973 : _971;
    assign _964 = _963[3:0];
    assign _966 = _964 == _2320;
    assign _975 = _966 | _974;
    assign _959 = _843 == _1367;
    assign _955 = _843 == _1482;
    assign _956 = _955 & _947;
    assign _953 = _536 == _839;
    assign _957 = _953 | _956;
    assign _960 = _534 ? _959 : _957;
    assign _951 = _830 == _1367;
    assign _946 = { _1385,
                    f_adjage0 };
    assign _947 = _532 < _946;
    assign _941 = _830 == _1482;
    assign _948 = _941 & _947;
    assign _939 = _536 == _827;
    assign _949 = _939 | _948;
    assign _952 = _534 ? _951 : _949;
    assign _938 = _485[104:103];
    always @* begin
        case (_938)
        0:
            _976 <= vdd;
        1:
            _976 <= _952;
        2:
            _976 <= _960;
        default:
            _976 <= _975;
        endcase
    end
    assign _937 = ~ _936;
    assign _977 = _937 | _976;
    assign _843 = _485[57:42];
    assign _845 = _843 == _1367;
    assign _834 = _582[57:42];
    assign _835 = { gnd,
                    _834 };
    assign _836 = _835 + _823;
    always @(posedge _442) begin
        if (_440)
            _839 <= _1437;
        else
            _839 <= _836;
    end
    assign _840 = _839 < _536;
    assign _841 = ~ _840;
    assign _830 = _485[41:26];
    assign _832 = _830 == _1482;
    assign _823 = { _1421,
                    _822 };
    assign _583 = _582[41:26];
    assign _584 = { gnd,
                    _583 };
    assign _824 = _584 + _823;
    always @(posedge _442) begin
        if (_440)
            _827 <= _1437;
        else
            _827 <= _824;
    end
    assign _536 = { gnd,
                    _532 };
    assign _828 = _536 < _827;
    assign _829 = ~ _828;
    assign _833 = _829 | _832;
    assign _842 = _833 & _841;
    assign _522 = _485[25:24];
    always @* begin
        case (_522)
        0:
            _532 <= f_clk0;
        1:
            _532 <= _528;
        2:
            _532 <= _531;
        default:
            _532 <= _531;
        endcase
    end
    assign _534 = _532 == _1367;
    assign _846 = _534 ? _845 : _842;
    assign _516 = f_changed_all & f_chgmask0;
    assign _518 = _516 == _1532;
    assign _519 = ~ _518;
    assign _502 = f_chgmask0 == _1532;
    assign _520 = _502 | _519;
    assign _495 = _485[7:0];
    assign _493 = _485[15:8];
    assign _494 = _492 ^ _493;
    assign _496 = _494 & _495;
    assign _498 = _496 == _1532;
    assign _473 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6230 = f_beat_r == _2487;
    assign _6231 = _6230 ? _260 : _474;
    assign _6222 = f_beat_r + _2517;
    assign _6224 = _1890 ? _1378 : _6222;
    assign _6218 = _6188 ? _1378 : f_beat_r;
    assign _6213 = f_policy == _1524;
    assign _6215 = _6213 ? _1378 : f_beat_r;
    assign _2959 = f_changed_all & f_watch;
    assign _2961 = _2959 == _1532;
    assign _2962 = ~ _2961;
    assign _2957 = ~ _1499;
    assign _2958 = f_in_eval & _2957;
    assign f_unexp_now = _2958 & _2962;
    assign _4061 = ~ f_amb_now;
    assign _4062 = _2956 & _4061;
    assign _4064 = _4062 ? _2814 : _4060;
    assign _4065 = _1499 ? _4060 : _4064;
    assign _4060 = f_act_en ? _1370 : _2954;
    assign _4058 = _469 == _1524;
    assign _4066 = _4058 ? _4065 : _4060;
    assign _146 = _4066;
    always @(posedge _442) begin
        if (_440)
            _2954 <= _1370;
        else
            _2954 <= _146;
    end
    assign _2955 = ~ _2954;
    assign _6207 = { _1385,
                     _4917 };
    assign _6203 = 16'b0000000000000001;
    assign _6204 = f_clk0 + _6203;
    assign _6200 = f_clk0 == _1367;
    assign _6201 = ~ _6200;
    assign _6202 = f_tick & _6201;
    assign _6205 = _6202 ? _6204 : f_clk0;
    assign _6197 = f_a_rst[0:0];
    assign _2670 = f_pf_got == _2863;
    assign _2671 = _2670 & f_pf_infl;
    assign _2668 = f_pf_got[2:2];
    assign _2672 = _2668 | _2671;
    assign _1889 = f_pf_loc == _1507;
    assign _1887 = 6'b000000;
    assign _4115 = _4114 ? _4110 : f_pf_loc;
    assign _147 = _4115;
    always @(posedge _442) begin
        if (_440)
            f_pf_loc <= _1887;
        else
            f_pf_loc <= _147;
    end
    assign _4107 = _4089 ? _4068 : _4072;
    assign _4106 = _4092 ? _4077 : _4082;
    assign _4108 = _4103 ? _4107 : _4106;
    assign _4104 = _4092 | _4094;
    assign _4103 = _4089 | _4090;
    assign _4105 = _4103 | _4104;
    assign _4109 = _4105 ? _4108 : _4082;
    assign _4100 = _4071 ? _4068 : _4072;
    assign _4099 = _4080 ? _4077 : _4082;
    assign _4101 = _4096 ? _4100 : _4099;
    assign _4097 = _4080 | _4085;
    assign _4096 = _4071 | _4075;
    assign _4098 = _4096 | _4097;
    assign _4102 = _4098 ? _4101 : _4082;
    assign _1450 = _1005[62:62];
    assign _1449 = _1447 == _2320;
    assign _1451 = _1449 & _1450;
    assign _1452 = _1451 & f_tx_last;
    assign _1453 = ~ _1452;
    assign _1447 = _1005[61:58];
    always @* begin
        case (_1447)
        0:
            _1454 <= _1453;
        1:
            _1454 <= _862;
        2:
            _1454 <= _866;
        3:
            _1454 <= _870;
        4:
            _1454 <= f_tx_empty;
        5:
            _1454 <= _874;
        6:
            _1454 <= f_flag6;
        7:
            _1454 <= _892;
        8:
            _1454 <= _897;
        9:
            _1454 <= _900;
        10:
            _1454 <= _903;
        11:
            _1454 <= _906;
        12:
            _1454 <= _911;
        13:
            _1454 <= _914;
        14:
            _1454 <= _925;
        default:
            _1454 <= _928;
        endcase
    end
    assign _1455 = _1454 ^ _1450;
    assign _4094 = _4085 & _1455;
    assign _4092 = _4080 & _1261;
    assign _4090 = _4075 & _1118;
    assign _851 = _485[62:62];
    assign _850 = _848 == _2320;
    assign _852 = _850 & _851;
    assign _856 = _852 & f_tx_last;
    assign _857 = ~ _856;
    assign _848 = _485[61:58];
    always @* begin
        case (_848)
        0:
            _929 <= _857;
        1:
            _929 <= _862;
        2:
            _929 <= _866;
        3:
            _929 <= _870;
        4:
            _929 <= f_tx_empty;
        5:
            _929 <= _874;
        6:
            _929 <= f_flag6;
        7:
            _929 <= _892;
        8:
            _929 <= _897;
        9:
            _929 <= _900;
        10:
            _929 <= _903;
        11:
            _929 <= _906;
        12:
            _929 <= _911;
        13:
            _929 <= _914;
        14:
            _929 <= _925;
        default:
            _929 <= _928;
        endcase
    end
    assign _930 = _929 ^ _851;
    assign _4089 = _4071 & _930;
    assign _4091 = _4089 | _4090;
    assign _4093 = _4091 | _4092;
    assign _4095 = _4093 | _4094;
    assign _4110 = _4095 ? _4109 : _4102;
    assign _4111 = _4110 == f_pf_loc;
    assign _4112 = ~ _4111;
    assign _4088 = ~ f_pf_on;
    assign _4113 = _4088 | _4112;
    assign _4083 = _4082 == _1507;
    assign _4084 = ~ _4083;
    assign _4085 = f_valid3 & _4084;
    assign _4078 = _4077 == _1507;
    assign _4079 = ~ _4078;
    assign _4080 = f_valid2 & _4079;
    assign _4073 = _4072 == _1507;
    assign _4074 = ~ _4073;
    assign _4075 = f_valid1 & _4074;
    assign _149 = host_start_loc;
    assign _4082 = _1005[110:105];
    assign _4077 = _999[110:105];
    assign _4072 = _993[110:105];
    assign _1303 = f_chgmask2 & f_multi_eff;
    assign _1305 = _1303 == _1532;
    assign _1296 = _1248 == _1367;
    assign _1292 = _1248 == _1482;
    assign _1293 = _1292 & _1273;
    assign _1290 = _1184 == _1244;
    assign _1294 = _1290 | _1293;
    assign _1297 = _1183 ? _1296 : _1294;
    assign _1287 = _963[3:0];
    assign _1289 = _1287 == _2320;
    assign _1298 = _1289 | _1297;
    assign _1285 = _1248 == _1367;
    assign _1281 = _1248 == _1482;
    assign _1282 = _1281 & _1273;
    assign _1279 = _1184 == _1244;
    assign _1283 = _1279 | _1282;
    assign _1286 = _1183 ? _1285 : _1283;
    assign _1277 = _1235 == _1367;
    assign _1272 = { _1385,
                     f_adjage2 };
    assign _1273 = _1181 < _1272;
    assign _1267 = _1235 == _1482;
    assign _1274 = _1267 & _1273;
    assign _1265 = _1184 == _1232;
    assign _1275 = _1265 | _1274;
    assign _1278 = _1183 ? _1277 : _1275;
    assign _1264 = _999[104:103];
    always @* begin
        case (_1264)
        0:
            _1299 <= vdd;
        1:
            _1299 <= _1278;
        2:
            _1299 <= _1286;
        default:
            _1299 <= _1298;
        endcase
    end
    assign _1263 = ~ _936;
    assign _1300 = _1263 | _1299;
    assign _1256 = _999[62:62];
    assign _1255 = _1253 == _2320;
    assign _1257 = _1255 & _1256;
    assign _1258 = _1257 & f_tx_last;
    assign _1259 = ~ _1258;
    assign _1253 = _999[61:58];
    always @* begin
        case (_1253)
        0:
            _1260 <= _1259;
        1:
            _1260 <= _862;
        2:
            _1260 <= _866;
        3:
            _1260 <= _870;
        4:
            _1260 <= f_tx_empty;
        5:
            _1260 <= _874;
        6:
            _1260 <= f_flag6;
        7:
            _1260 <= _892;
        8:
            _1260 <= _897;
        9:
            _1260 <= _900;
        10:
            _1260 <= _903;
        11:
            _1260 <= _906;
        12:
            _1260 <= _911;
        13:
            _1260 <= _914;
        14:
            _1260 <= _925;
        default:
            _1260 <= _928;
        endcase
    end
    assign _1261 = _1260 ^ _1256;
    assign _1248 = _999[57:42];
    assign _1250 = _1248 == _1367;
    assign _1239 = _1185[57:42];
    assign _1240 = { gnd,
                     _1239 };
    assign _1241 = _1240 + _1228;
    always @(posedge _442) begin
        if (_440)
            _1244 <= _1437;
        else
            _1244 <= _1241;
    end
    assign _1245 = _1244 < _1184;
    assign _1246 = ~ _1245;
    assign _1235 = _999[41:26];
    assign _1237 = _1235 == _1482;
    assign _1228 = { _1421,
                     _1227 };
    assign _1186 = _1185[41:26];
    assign _1187 = { gnd,
                     _1186 };
    assign _1229 = _1187 + _1228;
    always @(posedge _442) begin
        if (_440)
            _1232 <= _1437;
        else
            _1232 <= _1229;
    end
    assign _1184 = { gnd,
                     _1181 };
    assign _1233 = _1184 < _1232;
    assign _1234 = ~ _1233;
    assign _1238 = _1234 | _1237;
    assign _1247 = _1238 & _1246;
    assign _1180 = _999[25:24];
    always @* begin
        case (_1180)
        0:
            _1181 <= f_clk0;
        1:
            _1181 <= _528;
        2:
            _1181 <= _531;
        default:
            _1181 <= _531;
        endcase
    end
    assign _1183 = _1181 == _1367;
    assign _1251 = _1183 ? _1250 : _1247;
    assign _1174 = f_changed_all & f_chgmask2;
    assign _1176 = _1174 == _1532;
    assign _1177 = ~ _1176;
    assign _1173 = f_chgmask2 == _1532;
    assign _1178 = _1173 | _1177;
    assign _1167 = _999[7:0];
    assign _1165 = _999[15:8];
    assign _1166 = _492 ^ _1165;
    assign _1168 = _1166 & _1167;
    assign _1170 = _1168 == _1532;
    assign _1171 = f_valid2 & _1170;
    assign _1179 = _1171 & _1178;
    assign _1252 = _1179 & _1251;
    assign _1262 = _1252 & _1261;
    assign _1301 = _1262 & _1300;
    assign _1302 = f_in_eval & _1301;
    assign _1306 = _1302 & _1305;
    assign f_fire2 = _1306 & _1020;
    assign _1310 = f_fire2 ? _1524 : _2968;
    assign _1019 = f_policy == _1523;
    assign f_valid3 = _1005[111:111];
    assign _1009 = f_valid3 ? f_chgmask3 : _1532;
    assign f_valid2 = _999[111:111];
    assign _1003 = f_valid2 ? f_chgmask2 : _1532;
    assign _997 = f_valid1 ? f_chgmask1 : _1532;
    assign _991 = f_valid0 ? f_chgmask0 : _1532;
    assign _992 = f_watch | _991;
    assign _998 = _992 | _997;
    assign _1004 = _998 | _1003;
    assign f_relevant = _1004 | _1009;
    assign _1011 = f_multi_eff & f_relevant;
    assign _1013 = _1011 == _1532;
    assign _1014 = ~ _1013;
    assign f_amb_now = f_in_eval & _1014;
    assign _1016 = ~ f_amb_now;
    assign _1020 = _1016 | _1019;
    assign _983 = f_changed & f_chg_now;
    assign _4120 = f_changed & f_chg_now;
    assign _4121 = _982 | _4120;
    assign _4117 = _469 == _1524;
    assign _4119 = _4117 ? _1532 : _982;
    assign _4116 = _469 == _1523;
    assign _4122 = _4116 ? _4121 : _4119;
    assign _4124 = _2892 ? _1532 : _4122;
    assign _150 = _4124;
    always @(posedge _442) begin
        if (_440)
            _982 <= _1532;
        else
            _982 <= _150;
    end
    assign f_multi_eff = _982 | _983;
    assign _1160 = f_chgmask1 & f_multi_eff;
    assign _1162 = _1160 == _1532;
    assign _1153 = _1105 == _1367;
    assign _1149 = _1105 == _1482;
    assign _1150 = _1149 & _1130;
    assign _1147 = _1041 == _1101;
    assign _1151 = _1147 | _1150;
    assign _1154 = _1040 ? _1153 : _1151;
    assign _962 = 16'b1010110011100001;
    assign _4129 = _963[10:10];
    assign _4128 = _963[12:12];
    assign _4130 = _4128 ^ _4129;
    assign _4127 = _963[13:13];
    assign _4131 = _4127 ^ _4130;
    assign _4126 = _963[15:15];
    assign _4132 = _4126 ^ _4131;
    assign _4125 = _963[14:0];
    assign _4133 = { _4125,
                     _4132 };
    assign _151 = _4133;
    always @(posedge _442) begin
        if (_440)
            _963 <= _962;
        else
            _963 <= _151;
    end
    assign _1144 = _963[3:0];
    assign _1146 = _1144 == _2320;
    assign _1155 = _1146 | _1154;
    assign _1142 = _1105 == _1367;
    assign _1138 = _1105 == _1482;
    assign _1139 = _1138 & _1130;
    assign _1136 = _1041 == _1101;
    assign _1140 = _1136 | _1139;
    assign _1143 = _1040 ? _1142 : _1140;
    assign _1134 = _1092 == _1367;
    assign _1129 = { _1385,
                     f_adjage1 };
    assign _1130 = _1038 < _1129;
    assign _1124 = _1092 == _1482;
    assign _1131 = _1124 & _1130;
    assign _1122 = _1041 == _1089;
    assign _1132 = _1122 | _1131;
    assign _1135 = _1040 ? _1134 : _1132;
    assign _1121 = _993[104:103];
    always @* begin
        case (_1121)
        0:
            _1156 <= vdd;
        1:
            _1156 <= _1135;
        2:
            _1156 <= _1143;
        default:
            _1156 <= _1155;
        endcase
    end
    assign _153 = host_role;
    assign _4134 = _2892 ? _153 : _934;
    assign _154 = _4134;
    always @(posedge _442) begin
        if (_440)
            _934 <= _3770;
        else
            _934 <= _154;
    end
    assign _936 = _934 == _1524;
    assign _1120 = ~ _936;
    assign _1157 = _1120 | _1156;
    assign _4138 = _2577 ? _2814 : _4136;
    assign _4136 = _2543 ? _2814 : _928;
    assign _4139 = _1781 ? _4138 : _4136;
    assign _4141 = _2528 ? _1370 : _4139;
    assign _4143 = _2526 ? _1370 : _4141;
    assign _155 = _4143;
    always @(posedge _442) begin
        if (_440)
            _928 <= _1370;
        else
            _928 <= _155;
    end
    assign _4641 = _4162[7:0];
    assign _4642 = _4641 == _4440;
    assign _4607 = _4162[7:0];
    assign _4608 = _4607 + _4440;
    assign _4609 = { _1532,
                     _4608 };
    assign _4603 = 16'b1010000000000001;
    assign _4601 = _4595[15:1];
    assign _4602 = { _1370,
                     _4601 };
    assign _4604 = _4602 ^ _4603;
    assign _4598 = _4595[15:1];
    assign _4599 = { _1370,
                     _4598 };
    assign _4591 = _4585[15:1];
    assign _4592 = { _1370,
                     _4591 };
    assign _4594 = _4592 ^ _4603;
    assign _4588 = _4585[15:1];
    assign _4589 = { _1370,
                     _4588 };
    assign _4581 = _4575[15:1];
    assign _4582 = { _1370,
                     _4581 };
    assign _4584 = _4582 ^ _4603;
    assign _4578 = _4575[15:1];
    assign _4579 = { _1370,
                     _4578 };
    assign _4571 = _4565[15:1];
    assign _4572 = { _1370,
                     _4571 };
    assign _4574 = _4572 ^ _4603;
    assign _4568 = _4565[15:1];
    assign _4569 = { _1370,
                     _4568 };
    assign _4561 = _4555[15:1];
    assign _4562 = { _1370,
                     _4561 };
    assign _4564 = _4562 ^ _4603;
    assign _4558 = _4555[15:1];
    assign _4559 = { _1370,
                     _4558 };
    assign _4551 = _4545[15:1];
    assign _4552 = { _1370,
                     _4551 };
    assign _4554 = _4552 ^ _4603;
    assign _4548 = _4545[15:1];
    assign _4549 = { _1370,
                     _4548 };
    assign _4541 = _4535[15:1];
    assign _4542 = { _1370,
                     _4541 };
    assign _4544 = _4542 ^ _4603;
    assign _4538 = _4535[15:1];
    assign _4539 = { _1370,
                     _4538 };
    assign _4531 = _4525[15:1];
    assign _4532 = { _1370,
                     _4531 };
    assign _4534 = _4532 ^ _4603;
    assign _4528 = _4525[15:1];
    assign _4529 = { _1370,
                     _4528 };
    assign _4524 = { _1532,
                     _4440 };
    assign _4525 = _4162 ^ _4524;
    assign _4526 = _4525[0:0];
    assign _4535 = _4526 ? _4534 : _4529;
    assign _4536 = _4535[0:0];
    assign _4545 = _4536 ? _4544 : _4539;
    assign _4546 = _4545[0:0];
    assign _4555 = _4546 ? _4554 : _4549;
    assign _4556 = _4555[0:0];
    assign _4565 = _4556 ? _4564 : _4559;
    assign _4566 = _4565[0:0];
    assign _4575 = _4566 ? _4574 : _4569;
    assign _4576 = _4575[0:0];
    assign _4585 = _4576 ? _4584 : _4579;
    assign _4586 = _4585[0:0];
    assign _4595 = _4586 ? _4594 : _4589;
    assign _4596 = _4595[0:0];
    assign _4605 = _4596 ? _4604 : _4599;
    assign _4519 = 8'b00000111;
    assign _4516 = _4511[6:0];
    assign _4518 = { _4516,
                     _1370 };
    assign _4520 = _4518 ^ _4519;
    assign _4513 = _4511[6:0];
    assign _4515 = { _4513,
                     _1370 };
    assign _4506 = _4501[6:0];
    assign _4508 = { _4506,
                     _1370 };
    assign _4510 = _4508 ^ _4519;
    assign _4503 = _4501[6:0];
    assign _4505 = { _4503,
                     _1370 };
    assign _4496 = _4491[6:0];
    assign _4498 = { _4496,
                     _1370 };
    assign _4500 = _4498 ^ _4519;
    assign _4493 = _4491[6:0];
    assign _4495 = { _4493,
                     _1370 };
    assign _4486 = _4481[6:0];
    assign _4488 = { _4486,
                     _1370 };
    assign _4490 = _4488 ^ _4519;
    assign _4483 = _4481[6:0];
    assign _4485 = { _4483,
                     _1370 };
    assign _4476 = _4471[6:0];
    assign _4478 = { _4476,
                     _1370 };
    assign _4480 = _4478 ^ _4519;
    assign _4473 = _4471[6:0];
    assign _4475 = { _4473,
                     _1370 };
    assign _4466 = _4461[6:0];
    assign _4468 = { _4466,
                     _1370 };
    assign _4470 = _4468 ^ _4519;
    assign _4463 = _4461[6:0];
    assign _4465 = { _4463,
                     _1370 };
    assign _4456 = _4451[6:0];
    assign _4458 = { _4456,
                     _1370 };
    assign _4460 = _4458 ^ _4519;
    assign _4453 = _4451[6:0];
    assign _4455 = { _4453,
                     _1370 };
    assign _4446 = _4441[6:0];
    assign _4448 = { _4446,
                     _1370 };
    assign _4450 = _4448 ^ _4519;
    assign _4443 = _4441[6:0];
    assign _4445 = { _4443,
                     _1370 };
    always @(posedge _442) begin
        if (_440)
            _4439 <= _1532;
        else
            _4439 <= _4436;
    end
    assign _4165 = _161[2:2];
    assign _4440 = _4165 ? _4439 : f_eng_d;
    assign _4164 = _4162[7:0];
    assign _4441 = _4164 ^ _4440;
    assign _4442 = _4441[7:7];
    assign _4451 = _4442 ? _4450 : _4445;
    assign _4452 = _4451[7:7];
    assign _4461 = _4452 ? _4460 : _4455;
    assign _4462 = _4461[7:7];
    assign _4471 = _4462 ? _4470 : _4465;
    assign _4472 = _4471[7:7];
    assign _4481 = _4472 ? _4480 : _4475;
    assign _4482 = _4481[7:7];
    assign _4491 = _4482 ? _4490 : _4485;
    assign _4492 = _4491[7:7];
    assign _4501 = _4492 ? _4500 : _4495;
    assign _4502 = _4501[7:7];
    assign _4511 = _4502 ? _4510 : _4505;
    assign _4512 = _4511[7:7];
    assign _4521 = _4512 ? _4520 : _4515;
    assign _4522 = { _1532,
                     _4521 };
    assign _4158 = _4144 == _1524;
    assign _4161 = _4158 ? _1367 : _1482;
    assign _4613 = _4144 == _3770;
    assign _4615 = _4613 ? _1482 : _4161;
    assign _4611 = _4153 ? _4610 : _2434;
    assign _4616 = _4147 ? _4615 : _4611;
    assign _156 = _4616;
    always @(posedge _442) begin
        if (_440)
            _2434 <= _1482;
        else
            _2434 <= _156;
    end
    assign _4632 = _4153 ? _1370 : _4156;
    assign _4628 = f_w_rx_pin[2:2];
    assign _4626 = f_w_rx_op == _3770;
    assign _4627 = _1499 & _4626;
    assign _4629 = _4627 & _4628;
    assign _4624 = _4623 | _306;
    assign _4630 = _4624 | _4629;
    assign _4634 = _4630 ? _2814 : _4632;
    assign _4636 = _4147 ? _1370 : _4634;
    assign _157 = _4636;
    always @(posedge _442) begin
        if (_440)
            _4156 <= _1370;
        else
            _4156 <= _157;
    end
    assign _4162 = _4156 ? _4161 : _2434;
    always @* begin
        case (_4144)
        0:
            _4610 <= _4162;
        1:
            _4610 <= _4522;
        2:
            _4610 <= _4605;
        default:
            _4610 <= _4609;
        endcase
    end
    assign _4640 = _4610 == _1482;
    assign _4638 = _4144 == _2968;
    assign _4643 = _4638 ? _4642 : _4640;
    assign _4149 = f_act_en & _2775;
    always @(posedge _442) begin
        if (_440)
            _4152 <= _1370;
        else
            _4152 <= _4149;
    end
    assign _4148 = _161[2:2];
    assign _4153 = _4148 ? _4152 : f_eng_push;
    assign _4644 = _4153 ? _4643 : _924;
    assign _4144 = _161[1:0];
    assign _4146 = _4144 == _3770;
    assign _4147 = _2892 | _4146;
    assign _4646 = _4147 ? _1370 : _4644;
    assign _158 = _4646;
    always @(posedge _442) begin
        if (_440)
            _924 <= _1370;
        else
            _924 <= _158;
    end
    assign _4653 = _4652 ^ _165;
    assign _4654 = _4653 & _163;
    assign _4656 = _4654 == _1482;
    assign _4647 = ~ _328;
    assign _4657 = _4647 & _4656;
    assign _4659 = _4657 ? _2814 : _921;
    assign _4660 = _1790 ? _4659 : _921;
    assign _4661 = _2577 ? _921 : _4660;
    assign _4662 = _1781 ? _4661 : _921;
    assign _4664 = _2528 ? _1370 : _4662;
    assign _4666 = _2526 ? _1370 : _4664;
    assign _159 = _4666;
    always @(posedge _442) begin
        if (_440)
            _921 <= _1370;
        else
            _921 <= _159;
    end
    assign _161 = host_crc_cfg;
    assign _915 = _161[1:0];
    assign _917 = _915 == _3770;
    assign _918 = ~ _917;
    assign _925 = _918 ? _924 : _921;
    assign _163 = host_lane1_sync_mask;
    assign _165 = host_lane1_sync;
    assign _4704 = g_crc[31:16];
    assign _4705 = _4704 ^ _165;
    assign _4706 = _4705 & _163;
    assign _4708 = _4706 == _1482;
    assign _4679 = _2568 == _4678;
    assign _4680 = ~ _4679;
    assign _4682 = _4673 ? _4681 : g_crc_bad;
    assign _4683 = _1790 ? _4682 : g_crc_bad;
    assign _4684 = _2577 ? g_crc_bad : _4683;
    assign _4685 = _1781 ? _4684 : g_crc_bad;
    assign _4687 = _2528 ? _1370 : _4685;
    assign _166 = _4687;
    always @(posedge _442) begin
        if (_440)
            g_crc_bad <= _1370;
        else
            g_crc_bad <= _166;
    end
    assign _4681 = g_crc_bad | _4680;
    assign _4698 = ~ _4681;
    assign _4696 = 6'b000001;
    assign _4697 = g_left == _4696;
    assign _4699 = _4697 ? _4698 : _914;
    assign _4700 = _4673 ? _4699 : _914;
    assign _4701 = _1790 ? _4700 : _914;
    assign _4702 = _2577 ? _914 : _4701;
    assign _4703 = _1781 ? _4702 : _914;
    assign _4691 = ~ _2526;
    assign _4689 = ~ _2528;
    assign _4688 = g_rx_push & _328;
    assign _4690 = _4688 & _4689;
    assign _4692 = _4690 & _4691;
    assign _167 = _4692;
    always @(posedge _442) begin
        if (_440)
            g_resid_chk <= _1370;
        else
            g_resid_chk <= _167;
    end
    assign _4709 = g_resid_chk ? _4708 : _4703;
    assign _4711 = _2528 ? _1370 : _4709;
    assign _4713 = _2526 ? _1370 : _4711;
    assign _168 = _4713;
    always @(posedge _442) begin
        if (_440)
            _914 <= _1370;
        else
            _914 <= _168;
    end
    assign _4717 = _2516 ? _2814 : _4715;
    assign _4715 = _2482 ? _2814 : _906;
    assign _4718 = _2116 ? _4717 : _4715;
    assign _4720 = _2467 ? _1370 : _4718;
    assign _4722 = _2465 ? _1370 : _4720;
    assign _169 = _4722;
    always @(posedge _442) begin
        if (_440)
            _906 <= _1370;
        else
            _906 <= _169;
    end
    assign _4729 = _4728 ^ _174;
    assign _4730 = _4729 & _172;
    assign _4732 = _4730 == _1482;
    assign _4723 = ~ _384;
    assign _4733 = _4723 & _4732;
    assign _4735 = _4733 ? _2814 : _903;
    assign _4736 = _2125 ? _4735 : _903;
    assign _4737 = _2516 ? _903 : _4736;
    assign _4738 = _2116 ? _4737 : _903;
    assign _4740 = _2467 ? _1370 : _4738;
    assign _4742 = _2465 ? _1370 : _4740;
    assign _170 = _4742;
    always @(posedge _442) begin
        if (_440)
            _903 <= _1370;
        else
            _903 <= _170;
    end
    assign _172 = host_lane0_sync_mask;
    assign _174 = host_lane0_sync;
    assign _4780 = g_crc_0[31:16];
    assign _4781 = _4780 ^ _174;
    assign _4782 = _4781 & _172;
    assign _4784 = _4782 == _1482;
    assign _4755 = _2507 == _4754;
    assign _4756 = ~ _4755;
    assign _4758 = _4749 ? _4757 : g_crc_bad_0;
    assign _4759 = _2125 ? _4758 : g_crc_bad_0;
    assign _4760 = _2516 ? g_crc_bad_0 : _4759;
    assign _4761 = _2116 ? _4760 : g_crc_bad_0;
    assign _4763 = _2467 ? _1370 : _4761;
    assign _175 = _4763;
    always @(posedge _442) begin
        if (_440)
            g_crc_bad_0 <= _1370;
        else
            g_crc_bad_0 <= _175;
    end
    assign _4757 = g_crc_bad_0 | _4756;
    assign _4774 = ~ _4757;
    assign _4773 = g_left_0 == _4696;
    assign _4775 = _4773 ? _4774 : _900;
    assign _4776 = _4749 ? _4775 : _900;
    assign _4777 = _2125 ? _4776 : _900;
    assign _4778 = _2516 ? _900 : _4777;
    assign _4779 = _2116 ? _4778 : _900;
    assign _4767 = ~ _2465;
    assign _4765 = ~ _2467;
    assign _4764 = g_rx_push_0 & _384;
    assign _4766 = _4764 & _4765;
    assign _4768 = _4766 & _4767;
    assign _176 = _4768;
    always @(posedge _442) begin
        if (_440)
            g_resid_chk_0 <= _1370;
        else
            g_resid_chk_0 <= _176;
    end
    assign _4785 = g_resid_chk_0 ? _4784 : _4779;
    assign _4787 = _2467 ? _1370 : _4785;
    assign _4789 = _2465 ? _1370 : _4787;
    assign _177 = _4789;
    always @(posedge _442) begin
        if (_440)
            _900 <= _1370;
        else
            _900 <= _177;
    end
    assign _179 = host_match_addr;
    assign _891 = _179[6:0];
    assign _890 = f_rx_sr[7:1];
    assign _892 = _890 == _891;
    assign _888 = f_rx_sr[7:7];
    assign _886 = f_rx_sr[6:6];
    assign _884 = f_rx_sr[5:5];
    assign _882 = f_rx_sr[4:4];
    assign _880 = f_rx_sr[3:3];
    assign _878 = f_rx_sr[2:2];
    assign _876 = f_rx_sr[1:1];
    assign _875 = f_rx_sr[0:0];
    assign _877 = _875 ^ _876;
    assign _879 = _877 ^ _878;
    assign _881 = _879 ^ _880;
    assign _883 = _881 ^ _882;
    assign _885 = _883 ^ _884;
    assign _887 = _885 ^ _886;
    assign f_flag6 = _887 ^ _888;
    assign _873 = 6'b100000;
    assign _4827 = f_rx_used + _4696;
    assign _4825 = f_rx_used - _4696;
    assign _4828 = _3556 ? _4827 : _4825;
    assign _4821 = f_rx_rc - _4696;
    assign _4822 = _3570 ? _4821 : f_rx_rc;
    assign _4817 = ~ _306;
    assign _4811 = ~ f_eng_push;
    assign _4812 = _4623 & _4811;
    assign _4800 = _4623 & f_eng_push;
    assign _4799 = _4798 | _4623;
    assign _4801 = _2712 ? _4800 : _4799;
    assign _4794 = ~ _2712;
    assign _4795 = _4794 & _4623;
    assign _4802 = f_eng_wait ? _4801 : _4795;
    assign _4791 = ~ f_eng_push;
    assign _4790 = ~ f_eng_wait;
    assign _4792 = _4790 & _4791;
    assign _4793 = _306 | _4792;
    assign _4804 = _4793 ? _1370 : _4802;
    assign _180 = _4804;
    always @(posedge _442) begin
        if (_440)
            _4798 <= _1370;
        else
            _4798 <= _180;
    end
    assign _4813 = _4798 | _4812;
    assign _4810 = f_eng_wait & _2712;
    assign _4814 = _4810 & _4813;
    assign _4807 = ~ f_eng_push;
    assign _4808 = _4807 | _2712;
    assign _4619 = f_w_rx_pin[1:1];
    assign _4617 = ~ f_entry_now;
    assign _4618 = _2685 & _4617;
    assign _4620 = _4618 & _4619;
    always @(posedge _442) begin
        if (_440)
            _4623 <= _1370;
        else
            _4623 <= _4620;
    end
    assign _4805 = ~ f_eng_wait;
    assign _4806 = _4805 & _4623;
    assign _4809 = _4806 & _4808;
    assign _4815 = _4809 | _4814;
    assign _181 = _4815;
    assign _4818 = _181 & _4817;
    assign _4816 = ~ _304;
    assign _4819 = _4816 | _4818;
    assign _4830 = _4819 ? _4829 : _4822;
    always @(posedge _442) begin
        if (_440)
            _4833 <= _1887;
        else
            _4833 <= _4830;
    end
    assign f_rx_rc = _4833;
    assign _3552 = f_rx_rc == _1887;
    assign _3569 = ~ _3552;
    assign _184 = host_rx_pop;
    assign _3570 = _184 & _3569;
    assign _3555 = ~ _306;
    assign _3553 = ~ _874;
    assign _4840 = ~ _4839;
    assign _4836 = f_eng_wait | f_eng_push;
    assign _4834 = _2622 | _2625;
    assign _4835 = _2590 | _4834;
    assign _4837 = _4835 | _4836;
    assign _4841 = _4837 & _4840;
    assign f_rx_push = _4841;
    assign _3554 = f_rx_push & _3553;
    assign _3556 = _3554 & _3555;
    assign _4823 = _3556 ^ _3570;
    assign _4829 = _4823 ? _4828 : f_rx_used;
    assign _4842 = _306 ? _4822 : _4829;
    always @(posedge _442) begin
        if (_440)
            _4845 <= _1887;
        else
            _4845 <= _4842;
    end
    assign f_rx_used = _4845;
    assign _874 = f_rx_used == _873;
    assign _870 = f_rx_sr[0:0];
    assign _4865 = f_tx_sr[7:1];
    assign _4866 = { vdd,
                     _4865 };
    assign _4861 = f_tx_sr[7:4];
    assign _4862 = { _2244,
                     _4861 };
    assign _4858 = f_tx_sr[7:2];
    assign _4859 = { _2968,
                     _4858 };
    assign _4855 = f_tx_sr[7:1];
    assign _4856 = { vdd,
                     _4855 };
    assign _3832 = f_w_rx_pin[1:0];
    assign _3830 = f_w_rx_op == _3770;
    assign _3833 = _3830 ? _3832 : _3770;
    always @* begin
        case (_3833)
        0:
            _4864 <= _4856;
        1:
            _4864 <= _4859;
        2:
            _4864 <= _4862;
        default:
            _4864 <= _1530;
        endcase
    end
    assign _4867 = f_entry_now ? _4866 : _4864;
    assign _4853 = _4436[7:7];
    assign _4852 = _4436[6:6];
    assign _4851 = _4436[5:5];
    assign _4850 = _4436[4:4];
    assign _4849 = _4436[3:3];
    assign _4848 = _4436[2:2];
    assign _4847 = _4436[1:1];
    assign _4846 = _4436[0:0];
    assign _4854 = { _4846,
                     _4847,
                     _4848,
                     _4849,
                     _4850,
                     _4851,
                     _4852,
                     _4853 };
    assign _4436 = f_tx_empty ? _1530 : _4434;
    always @* begin
        case (f_a_tx_op)
        0:
            _4868 <= f_tx_sr;
        1:
            _4868 <= _4436;
        2:
            _4868 <= _4854;
        default:
            _4868 <= _4867;
        endcase
    end
    assign _4869 = f_act_en ? _4868 : f_tx_sr;
    assign _187 = _4869;
    always @(posedge _442) begin
        if (_440)
            f_tx_sr <= _1532;
        else
            f_tx_sr <= _187;
    end
    assign _866 = f_tx_sr[0:0];
    assign _189 = host_cnt_b;
    assign _4882 = _860 + _2615;
    assign _191 = host_cnt_a;
    assign _193 = host_cnt_updown;
    assign _4883 = _193 ? _4882 : _191;
    assign _4880 = _860 - _2615;
    assign _4876 = _2767[30:29];
    assign _4875 = _604[30:29];
    assign _4877 = _1890 ? _4876 : _4875;
    assign _4873 = _1005[99:98];
    assign _4872 = _999[99:98];
    assign _4871 = _993[99:98];
    assign _4870 = _485[99:98];
    always @* begin
        case (f_winner)
        0:
            _4874 <= _4870;
        1:
            _4874 <= _4871;
        2:
            _4874 <= _4872;
        default:
            _4874 <= _4873;
        endcase
    end
    assign _4878 = f_entry_now ? _4877 : _4874;
    always @* begin
        case (_4878)
        0:
            _4884 <= _860;
        1:
            _4884 <= _4880;
        2:
            _4884 <= _4883;
        default:
            _4884 <= _189;
        endcase
    end
    assign _4885 = f_act_en ? _4884 : _860;
    assign _194 = _4885;
    always @(posedge _442) begin
        if (_440)
            _860 <= _1532;
        else
            _860 <= _194;
    end
    assign _862 = _860 == _1532;
    assign f_tx_head_mark = _4433[8:8];
    assign _4892 = ~ f_tx_empty;
    assign _4894 = _4892 & f_tx_head_mark;
    assign _4889 = f_a_tx_op == _1524;
    assign _4887 = f_a_tx_op == _1523;
    assign _4890 = _4887 | _4889;
    assign _4891 = f_act_en & _4890;
    assign _4895 = _4891 ? _4894 : f_tx_last;
    assign _195 = _4895;
    always @(posedge _442) begin
        if (_440)
            f_tx_last <= _1370;
        else
            f_tx_last <= _195;
    end
    assign _1113 = _993[62:62];
    assign _1112 = _1110 == _2320;
    assign _1114 = _1112 & _1113;
    assign _1115 = _1114 & f_tx_last;
    assign _1116 = ~ _1115;
    assign _1110 = _993[61:58];
    always @* begin
        case (_1110)
        0:
            _1117 <= _1116;
        1:
            _1117 <= _862;
        2:
            _1117 <= _866;
        3:
            _1117 <= _870;
        4:
            _1117 <= f_tx_empty;
        5:
            _1117 <= _874;
        6:
            _1117 <= f_flag6;
        7:
            _1117 <= _892;
        8:
            _1117 <= _897;
        9:
            _1117 <= _900;
        10:
            _1117 <= _903;
        11:
            _1117 <= _906;
        12:
            _1117 <= _911;
        13:
            _1117 <= _914;
        14:
            _1117 <= _925;
        default:
            _1117 <= _928;
        endcase
    end
    assign _1118 = _1117 ^ _1113;
    assign _1105 = _993[57:42];
    assign _1107 = _1105 == _1367;
    assign _1096 = _1042[57:42];
    assign _1097 = { gnd,
                     _1096 };
    assign _1098 = _1097 + _1085;
    always @(posedge _442) begin
        if (_440)
            _1101 <= _1437;
        else
            _1101 <= _1098;
    end
    assign _1102 = _1101 < _1041;
    assign _1103 = ~ _1102;
    assign _1092 = _993[41:26];
    assign _1094 = _1092 == _1482;
    assign _1085 = { _1421,
                     _1084 };
    assign _1043 = _1042[41:26];
    assign _1044 = { gnd,
                     _1043 };
    assign _1086 = _1044 + _1085;
    always @(posedge _442) begin
        if (_440)
            _1089 <= _1437;
        else
            _1089 <= _1086;
    end
    assign _1041 = { gnd,
                     _1038 };
    assign _1090 = _1041 < _1089;
    assign _1091 = ~ _1090;
    assign _1095 = _1091 | _1094;
    assign _1104 = _1095 & _1103;
    assign _4918 = { _1385,
                     _4917 };
    assign _4912 = _531 + _6203;
    assign _4908 = _531 == _1367;
    assign _4909 = ~ _4908;
    assign _4910 = f_tick & _4909;
    assign _4913 = _4910 ? _4912 : _531;
    assign _4905 = f_a_rst[2:2];
    assign _4906 = f_act_en & _4905;
    assign _4919 = _4906 ? _4918 : _4913;
    assign _4921 = _2892 ? _1482 : _4919;
    assign _196 = _4921;
    always @(posedge _442) begin
        if (_440)
            _531 <= _1482;
        else
            _531 <= _196;
    end
    assign _1346 = _1316[0:0];
    assign _1348 = _1346 ? _815 : _1378;
    assign _1343 = _1316[1:1];
    assign _1345 = _1343 ? _789 : _1378;
    assign _1349 = _1345 < _1348;
    assign _1350 = _1349 ? _1348 : _1345;
    assign _1338 = _1316[2:2];
    assign _1340 = _1338 ? _761 : _1378;
    assign _1335 = _1316[3:3];
    assign _1337 = _1335 ? _735 : _1378;
    assign _1341 = _1337 < _1340;
    assign _1342 = _1341 ? _1340 : _1337;
    assign _1351 = _1342 < _1350;
    assign _1352 = _1351 ? _1350 : _1342;
    assign _1328 = _1316[4:4];
    assign _1330 = _1328 ? _705 : _1378;
    assign _1325 = _1316[5:5];
    assign _1327 = _1325 ? _679 : _1378;
    assign _1331 = _1327 < _1330;
    assign _1332 = _1331 ? _1330 : _1327;
    assign _1320 = _1316[6:6];
    assign _1322 = _1320 ? _651 : _1378;
    assign _1315 = _581[511:400];
    assign _1316 = _1315[23:16];
    assign _1317 = _1316[7:7];
    assign _1319 = _1317 ? _625 : _1378;
    assign _1323 = _1319 < _1322;
    assign _1324 = _1323 ? _1322 : _1319;
    assign _1333 = _1324 < _1332;
    assign _1334 = _1333 ? _1332 : _1324;
    assign _1353 = _1334 < _1352;
    assign _1354 = _1353 ? _1352 : _1334;
    always @(posedge _442) begin
        if (_440)
            f_adjage3 <= _1378;
        else
            f_adjage3 <= _1354;
    end
    assign _1219 = _1189[0:0];
    assign _1221 = _1219 ? _815 : _1378;
    assign _1216 = _1189[1:1];
    assign _1218 = _1216 ? _789 : _1378;
    assign _1222 = _1218 < _1221;
    assign _1223 = _1222 ? _1221 : _1218;
    assign _1211 = _1189[2:2];
    assign _1213 = _1211 ? _761 : _1378;
    assign _1208 = _1189[3:3];
    assign _1210 = _1208 ? _735 : _1378;
    assign _1214 = _1210 < _1213;
    assign _1215 = _1214 ? _1213 : _1210;
    assign _1224 = _1215 < _1223;
    assign _1225 = _1224 ? _1223 : _1215;
    assign _1201 = _1189[4:4];
    assign _1203 = _1201 ? _705 : _1378;
    assign _1198 = _1189[5:5];
    assign _1200 = _1198 ? _679 : _1378;
    assign _1204 = _1200 < _1203;
    assign _1205 = _1204 ? _1203 : _1200;
    assign _1193 = _1189[6:6];
    assign _1195 = _1193 ? _651 : _1378;
    assign _1185 = _581[399:288];
    assign _1189 = _1185[23:16];
    assign _1190 = _1189[7:7];
    assign _1192 = _1190 ? _625 : _1378;
    assign _1196 = _1192 < _1195;
    assign _1197 = _1196 ? _1195 : _1192;
    assign _1206 = _1197 < _1205;
    assign _1207 = _1206 ? _1205 : _1197;
    assign _1226 = _1207 < _1225;
    assign _1227 = _1226 ? _1225 : _1207;
    always @(posedge _442) begin
        if (_440)
            f_adjage2 <= _1378;
        else
            f_adjage2 <= _1227;
    end
    assign _1076 = _1046[0:0];
    assign _1078 = _1076 ? _815 : _1378;
    assign _1073 = _1046[1:1];
    assign _1075 = _1073 ? _789 : _1378;
    assign _1079 = _1075 < _1078;
    assign _1080 = _1079 ? _1078 : _1075;
    assign _1068 = _1046[2:2];
    assign _1070 = _1068 ? _761 : _1378;
    assign _1065 = _1046[3:3];
    assign _1067 = _1065 ? _735 : _1378;
    assign _1071 = _1067 < _1070;
    assign _1072 = _1071 ? _1070 : _1067;
    assign _1081 = _1072 < _1080;
    assign _1082 = _1081 ? _1080 : _1072;
    assign _1058 = _1046[4:4];
    assign _1060 = _1058 ? _705 : _1378;
    assign _1055 = _1046[5:5];
    assign _1057 = _1055 ? _679 : _1378;
    assign _1061 = _1057 < _1060;
    assign _1062 = _1061 ? _1060 : _1057;
    assign _1050 = _1046[6:6];
    assign _1052 = _1050 ? _651 : _1378;
    assign _1042 = _581[287:176];
    assign _1046 = _1042[23:16];
    assign _1047 = _1046[7:7];
    assign _1049 = _1047 ? _625 : _1378;
    assign _1053 = _1049 < _1052;
    assign _1054 = _1053 ? _1052 : _1049;
    assign _1063 = _1054 < _1062;
    assign _1064 = _1063 ? _1062 : _1054;
    assign _1083 = _1064 < _1082;
    assign _1084 = _1083 ? _1082 : _1064;
    always @(posedge _442) begin
        if (_440)
            f_adjage1 <= _1378;
        else
            f_adjage1 <= _1084;
    end
    assign _813 = { _3770,
                    f_tick };
    assign _810 = f_tage0 + _2517;
    assign _4923 = _469 == _1524;
    assign _4925 = _4923 ? _1378 : f_tage0;
    assign _4922 = _469 == _1523;
    assign _4926 = _4922 ? _814 : _4925;
    assign _197 = _4926;
    always @(posedge _442) begin
        if (_440)
            f_tage0 <= _1378;
        else
            f_tage0 <= _197;
    end
    assign _805 = f_tage0 == _2857;
    assign _806 = ~ _805;
    assign _800 = f_changed[0:0];
    assign _807 = _800 & _806;
    assign _808 = _807 & f_tick;
    assign _811 = _808 ? _810 : f_tage0;
    assign _797 = f_changed[0:0];
    assign _798 = ~ _797;
    assign _796 = f_chg_now[0:0];
    assign _799 = _796 & _798;
    assign _814 = _799 ? _813 : _811;
    assign _793 = f_changed_all[0:0];
    assign _794 = f_in_fetch & _793;
    assign _815 = _794 ? _814 : _1378;
    assign _791 = _586[0:0];
    assign _816 = _791 ? _815 : _1378;
    assign _787 = { _3770,
                    f_tick };
    assign _784 = f_tage1 + _2517;
    assign _4928 = _469 == _1524;
    assign _4930 = _4928 ? _1378 : f_tage1;
    assign _4927 = _469 == _1523;
    assign _4931 = _4927 ? _788 : _4930;
    assign _198 = _4931;
    always @(posedge _442) begin
        if (_440)
            f_tage1 <= _1378;
        else
            f_tage1 <= _198;
    end
    assign _779 = f_tage1 == _2857;
    assign _780 = ~ _779;
    assign _774 = f_changed[1:1];
    assign _781 = _774 & _780;
    assign _782 = _781 & f_tick;
    assign _785 = _782 ? _784 : f_tage1;
    assign _771 = f_changed[1:1];
    assign _772 = ~ _771;
    assign _770 = f_chg_now[1:1];
    assign _773 = _770 & _772;
    assign _788 = _773 ? _787 : _785;
    assign _767 = f_changed_all[1:1];
    assign _768 = f_in_fetch & _767;
    assign _789 = _768 ? _788 : _1378;
    assign _765 = _586[1:1];
    assign _790 = _765 ? _789 : _1378;
    assign _817 = _790 < _816;
    assign _818 = _817 ? _816 : _790;
    assign _759 = { _3770,
                    f_tick };
    assign _756 = f_tage2 + _2517;
    assign _4933 = _469 == _1524;
    assign _4935 = _4933 ? _1378 : f_tage2;
    assign _4932 = _469 == _1523;
    assign _4936 = _4932 ? _760 : _4935;
    assign _199 = _4936;
    always @(posedge _442) begin
        if (_440)
            f_tage2 <= _1378;
        else
            f_tage2 <= _199;
    end
    assign _751 = f_tage2 == _2857;
    assign _752 = ~ _751;
    assign _746 = f_changed[2:2];
    assign _753 = _746 & _752;
    assign _754 = _753 & f_tick;
    assign _757 = _754 ? _756 : f_tage2;
    assign _743 = f_changed[2:2];
    assign _744 = ~ _743;
    assign _742 = f_chg_now[2:2];
    assign _745 = _742 & _744;
    assign _760 = _745 ? _759 : _757;
    assign _739 = f_changed_all[2:2];
    assign _740 = f_in_fetch & _739;
    assign _761 = _740 ? _760 : _1378;
    assign _737 = _586[2:2];
    assign _762 = _737 ? _761 : _1378;
    assign _733 = { _3770,
                    f_tick };
    assign _730 = f_tage3 + _2517;
    assign _4938 = _469 == _1524;
    assign _4940 = _4938 ? _1378 : f_tage3;
    assign _4937 = _469 == _1523;
    assign _4941 = _4937 ? _734 : _4940;
    assign _200 = _4941;
    always @(posedge _442) begin
        if (_440)
            f_tage3 <= _1378;
        else
            f_tage3 <= _200;
    end
    assign _725 = f_tage3 == _2857;
    assign _726 = ~ _725;
    assign _720 = f_changed[3:3];
    assign _727 = _720 & _726;
    assign _728 = _727 & f_tick;
    assign _731 = _728 ? _730 : f_tage3;
    assign _717 = f_changed[3:3];
    assign _718 = ~ _717;
    assign _716 = f_chg_now[3:3];
    assign _719 = _716 & _718;
    assign _734 = _719 ? _733 : _731;
    assign _713 = f_changed_all[3:3];
    assign _714 = f_in_fetch & _713;
    assign _735 = _714 ? _734 : _1378;
    assign _711 = _586[3:3];
    assign _736 = _711 ? _735 : _1378;
    assign _763 = _736 < _762;
    assign _764 = _763 ? _762 : _736;
    assign _819 = _764 < _818;
    assign _820 = _819 ? _818 : _764;
    assign _703 = { _3770,
                    f_tick };
    assign _700 = f_tage4 + _2517;
    assign _4943 = _469 == _1524;
    assign _4945 = _4943 ? _1378 : f_tage4;
    assign _4942 = _469 == _1523;
    assign _4946 = _4942 ? _704 : _4945;
    assign _201 = _4946;
    always @(posedge _442) begin
        if (_440)
            f_tage4 <= _1378;
        else
            f_tage4 <= _201;
    end
    assign _695 = f_tage4 == _2857;
    assign _696 = ~ _695;
    assign _690 = f_changed[4:4];
    assign _697 = _690 & _696;
    assign _698 = _697 & f_tick;
    assign _701 = _698 ? _700 : f_tage4;
    assign _687 = f_changed[4:4];
    assign _688 = ~ _687;
    assign _686 = f_chg_now[4:4];
    assign _689 = _686 & _688;
    assign _704 = _689 ? _703 : _701;
    assign _683 = f_changed_all[4:4];
    assign _684 = f_in_fetch & _683;
    assign _705 = _684 ? _704 : _1378;
    assign _681 = _586[4:4];
    assign _706 = _681 ? _705 : _1378;
    assign _677 = { _3770,
                    f_tick };
    assign _674 = f_tage5 + _2517;
    assign _4948 = _469 == _1524;
    assign _4950 = _4948 ? _1378 : f_tage5;
    assign _4947 = _469 == _1523;
    assign _4951 = _4947 ? _678 : _4950;
    assign _202 = _4951;
    always @(posedge _442) begin
        if (_440)
            f_tage5 <= _1378;
        else
            f_tage5 <= _202;
    end
    assign _669 = f_tage5 == _2857;
    assign _670 = ~ _669;
    assign _664 = f_changed[5:5];
    assign _671 = _664 & _670;
    assign _672 = _671 & f_tick;
    assign _675 = _672 ? _674 : f_tage5;
    assign _661 = f_changed[5:5];
    assign _662 = ~ _661;
    assign _660 = f_chg_now[5:5];
    assign _663 = _660 & _662;
    assign _678 = _663 ? _677 : _675;
    assign _657 = f_changed_all[5:5];
    assign _658 = f_in_fetch & _657;
    assign _679 = _658 ? _678 : _1378;
    assign _655 = _586[5:5];
    assign _680 = _655 ? _679 : _1378;
    assign _707 = _680 < _706;
    assign _708 = _707 ? _706 : _680;
    assign _649 = { _3770,
                    f_tick };
    assign _646 = f_tage6 + _2517;
    assign _4953 = _469 == _1524;
    assign _4955 = _4953 ? _1378 : f_tage6;
    assign _4952 = _469 == _1523;
    assign _4956 = _4952 ? _650 : _4955;
    assign _203 = _4956;
    always @(posedge _442) begin
        if (_440)
            f_tage6 <= _1378;
        else
            f_tage6 <= _203;
    end
    assign _641 = f_tage6 == _2857;
    assign _642 = ~ _641;
    assign _636 = f_changed[6:6];
    assign _643 = _636 & _642;
    assign _644 = _643 & f_tick;
    assign _647 = _644 ? _646 : f_tage6;
    assign _633 = f_changed[6:6];
    assign _634 = ~ _633;
    assign _632 = f_chg_now[6:6];
    assign _635 = _632 & _634;
    assign _650 = _635 ? _649 : _647;
    assign _629 = f_changed_all[6:6];
    assign _630 = f_in_fetch & _629;
    assign _651 = _630 ? _650 : _1378;
    assign _627 = _586[6:6];
    assign _652 = _627 ? _651 : _1378;
    assign _623 = { _3770,
                    f_tick };
    assign _620 = f_tage7 + _2517;
    assign _4958 = _469 == _1524;
    assign _4960 = _4958 ? _1378 : f_tage7;
    assign _4957 = _469 == _1523;
    assign _4961 = _4957 ? _624 : _4960;
    assign _204 = _4961;
    always @(posedge _442) begin
        if (_440)
            f_tage7 <= _1378;
        else
            f_tage7 <= _204;
    end
    assign _601 = f_tage7 == _2857;
    assign _602 = ~ _601;
    assign _596 = f_changed[7:7];
    assign _603 = _596 & _602;
    assign _618 = _603 & f_tick;
    assign _621 = _618 ? _620 : f_tage7;
    assign _593 = f_changed[7:7];
    assign _594 = ~ _593;
    assign _592 = f_chg_now[7:7];
    assign _595 = _592 & _594;
    assign _624 = _595 ? _623 : _621;
    assign _589 = f_changed_all[7:7];
    assign _590 = f_in_fetch & _589;
    assign _625 = _590 ? _624 : _1378;
    assign _4968 = f_shadow0[63:0];
    assign _4967 = _483[63:0];
    assign _4969 = _2673 ? _4968 : _4967;
    assign _4966 = f_shadow0[127:64];
    assign _4970 = { _4966,
                     _4969 };
    assign _4964 = f_beat_r == _2517;
    assign _4965 = _4964 ? _260 : _483;
    assign _4971 = _544 ? _4970 : _4965;
    assign _4962 = _469 == _1523;
    assign _4972 = _4962 ? _4971 : _483;
    assign _205 = _4972;
    always @(posedge _442) begin
        if (_440)
            _483 <= _473;
        else
            _483 <= _205;
    end
    assign _574 = f_beat_r == _2517;
    assign _575 = f_in_fetch & _574;
    assign _576 = _575 ? _260 : _483;
    assign _580 = _544 ? f_shadow0 : _576;
    assign _4973 = f_pf_got[1:0];
    assign _4975 = _4973 == _1523;
    assign _4976 = f_pf_infl & _4975;
    assign _4977 = _4976 ? _260 : f_shadow1;
    assign _206 = _4977;
    always @(posedge _442) begin
        if (_440)
            f_shadow1 <= _473;
        else
            f_shadow1 <= _206;
    end
    assign _4980 = f_beat_r == _2486;
    assign _4981 = _4980 ? _260 : _480;
    assign _4982 = _544 ? f_shadow1 : _4981;
    assign _4978 = _469 == _1523;
    assign _4983 = _4978 ? _4982 : _480;
    assign _207 = _4983;
    always @(posedge _442) begin
        if (_440)
            _480 <= _473;
        else
            _480 <= _207;
    end
    assign _566 = f_beat_r == _2486;
    assign _567 = f_in_fetch & _566;
    assign _568 = _567 ? _260 : _480;
    assign _572 = _544 ? f_shadow1 : _568;
    assign _4984 = f_pf_got[1:0];
    assign _4986 = _4984 == _1524;
    assign _4987 = f_pf_infl & _4986;
    assign _4988 = _4987 ? _260 : f_shadow2;
    assign _208 = _4988;
    always @(posedge _442) begin
        if (_440)
            f_shadow2 <= _473;
        else
            f_shadow2 <= _208;
    end
    assign _4991 = f_beat_r == _2863;
    assign _4992 = _4991 ? _260 : _477;
    assign _4993 = _544 ? f_shadow2 : _4992;
    assign _4989 = _469 == _1523;
    assign _4994 = _4989 ? _4993 : _477;
    assign _209 = _4994;
    always @(posedge _442) begin
        if (_440)
            _477 <= _473;
        else
            _477 <= _209;
    end
    assign _558 = f_beat_r == _2863;
    assign _559 = f_in_fetch & _558;
    assign _560 = _559 ? _260 : _477;
    assign _564 = _544 ? f_shadow2 : _560;
    assign _4995 = f_pf_got[1:0];
    assign _4997 = _4995 == _2968;
    assign _4998 = f_pf_infl & _4997;
    assign _4999 = _4998 ? _260 : f_shadow3;
    assign _210 = _4999;
    always @(posedge _442) begin
        if (_440)
            f_shadow3 <= _473;
        else
            f_shadow3 <= _210;
    end
    assign _555 = f_pf_infl ? _260 : f_shadow3;
    assign _546 = f_beat_r == _2487;
    assign _547 = f_in_fetch & _546;
    assign _548 = _547 ? _260 : _474;
    assign _556 = _544 ? _555 : _548;
    assign _581 = { _556,
                    _564,
                    _572,
                    _580 };
    assign _582 = _581[175:64];
    assign _586 = _582[23:16];
    assign _587 = _586[7:7];
    assign _626 = _587 ? _625 : _1378;
    assign _653 = _626 < _652;
    assign _654 = _653 ? _652 : _626;
    assign _709 = _654 < _708;
    assign _710 = _709 ? _708 : _654;
    assign _821 = _710 < _820;
    assign _822 = _821 ? _820 : _710;
    always @(posedge _442) begin
        if (_440)
            f_adjage0 <= _1378;
        else
            f_adjage0 <= _822;
    end
    always @* begin
        case (f_winner)
        0:
            _4915 <= f_adjage0;
        1:
            _4915 <= f_adjage1;
        2:
            _4915 <= f_adjage2;
        default:
            _4915 <= f_adjage3;
        endcase
    end
    assign _4917 = f_entry_now ? _1378 : _4915;
    assign _6153 = { _1385,
                     _4917 };
    assign _6150 = _528 + _6203;
    assign _6146 = _528 == _1367;
    assign _6147 = ~ _6146;
    assign _615 = 9'b111111111;
    assign _616 = _608 == _615;
    assign _613 = 6'b111111;
    assign _612 = _608[5:0];
    assign _614 = _612 == _613;
    assign _607 = 9'b000000000;
    assign _5000 = 9'b000000001;
    assign _5001 = _608 + _5000;
    assign _5003 = _2892 ? _607 : _5001;
    assign _211 = _5003;
    always @(posedge _442) begin
        if (_440)
            _608 <= _607;
        else
            _608 <= _211;
    end
    assign _609 = _608[2:0];
    assign _611 = _609 == _2857;
    assign _605 = _604[63:62];
    always @* begin
        case (_605)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _611;
        2:
            f_tick <= _614;
        default:
            f_tick <= _616;
        endcase
    end
    assign _6148 = f_tick & _6147;
    assign _6151 = _6148 ? _6150 : _528;
    assign _5009 = f_pf_got + _2517;
    assign _5010 = f_pf_infl ? _5009 : f_pf_got;
    assign _5012 = _4114 ? _1378 : _5010;
    assign _5013 = _5007 ? _1378 : _5012;
    assign _212 = _5013;
    always @(posedge _442) begin
        if (_440)
            f_pf_got <= _1378;
        else
            f_pf_got <= _212;
    end
    assign _6138 = f_pf_got[1:0];
    assign _6140 = _6138 == _3770;
    assign _6127 = _1890 & f_fetch_rd;
    assign _2404 = f_pf_n[2:2];
    assign _2405 = ~ _2404;
    assign _2399 = ~ _2389;
    assign _2396 = f_pkt_tx_req1 | _2377;
    assign _2397 = ~ _2396;
    assign _2393 = f_pkt_tx_req0 | _2351;
    assign _2394 = ~ _2393;
    assign _6123 = f_pkt_gh & _5335;
    assign _6121 = f_pkt_g1 & _2377;
    assign _2347 = ~ _2346;
    assign _2342 = ~ _2341;
    assign _6103 = ~ _416;
    assign _6104 = _421 & _6103;
    assign _6105 = _6104 | _2163;
    assign _6108 = _6105 ? _1523 : _1524;
    assign _6096 = ~ _2185;
    assign _6097 = _2177 & _6096;
    assign _6098 = _897 | _6097;
    assign _6099 = _6098 | _6088;
    assign _6101 = _6099 ? _1524 : _6095;
    assign _6082 = g_run_0 + _2517;
    assign _6079 = g_run_0 + _2517;
    assign _6075 = vdd == g_last_0;
    assign _6073 = g_run_0 == _1378;
    assign _6074 = ~ _6073;
    assign _6076 = _6074 & _6075;
    assign _6080 = _6076 ? _6079 : _2517;
    assign _6071 = _398 == _1524;
    assign _6083 = _6071 ? _6082 : _6080;
    assign _6084 = _6083 == _222;
    assign _6065 = g_run_0 + _2517;
    assign _6061 = gnd == g_last_0;
    assign _6059 = g_run_0 == _1378;
    assign _6060 = ~ _6059;
    assign _6062 = _6060 & _6061;
    assign _6066 = _6062 ? _6065 : _2517;
    assign _6057 = _398 == _1524;
    assign _6068 = _6057 ? _1378 : _6066;
    assign _6069 = _6068 == _222;
    assign _6085 = _2507 ? _6084 : _6069;
    assign _6086 = _2119 & _6085;
    assign _6087 = ~ _6086;
    assign _6053 = g_left_0 == _4696;
    assign _6051 = g_left_0 == _1887;
    assign _6054 = _4749 ? _6053 : _6051;
    assign _6046 = g_cnt_0 + _6203;
    assign _6047 = _6046 == _2138;
    assign _6044 = g_cnt_0 == _2138;
    assign _6048 = _2140 ? _6047 : _6044;
    assign _6042 = ~ _2516;
    assign _6043 = _2116 & _6042;
    assign _6049 = _6043 & _6048;
    assign _6055 = _6049 & _6054;
    assign _6088 = _6055 & _6087;
    assign _6090 = _6088 ? _2968 : _6041;
    assign _6092 = _2516 ? _3770 : _6090;
    assign _6038 = _2185 ? _6036 : _2968;
    assign _6032 = _1959 & _1957;
    assign _6034 = _6032 ? _1524 : g_mode_0;
    assign _6036 = _2165 ? _1524 : _6034;
    assign _6039 = _2177 ? _6038 : _6036;
    assign _5044 = _2185 ? _5043 : _5016;
    assign _5045 = _2177 ? _5044 : _5016;
    assign _213 = _5045;
    always @(posedge _442) begin
        if (_440)
            _5016 <= _1370;
        else
            _5016 <= _213;
    end
    assign _5057 = ~ _5043;
    assign _5055 = ~ f_lane0_out;
    assign _5056 = _5043 ? f_lane0_out : _5055;
    always @* begin
        case (_412)
        0:
            _5058 <= _5043;
        1:
            _5058 <= _5056;
        2:
            _5058 <= _5057;
        default:
            _5058 <= _5043;
        endcase
    end
    assign _5059 = _2185 ? _5058 : _2814;
    assign _5060 = _2177 ? _5059 : f_lane0_out;
    assign _5052 = ~ _2176;
    assign _5049 = _412 == _1524;
    assign _5046 = ~ _421;
    assign _5047 = _1937 & _5046;
    assign _5050 = _5047 & _5049;
    assign _5051 = _5050 & _2115;
    assign _5053 = _5051 & _5052;
    assign _5061 = _5053 ? _5016 : _5060;
    assign _5063 = _2482 ? _2814 : _5061;
    assign _5065 = _2160 ? _2814 : _5063;
    assign _5067 = _2467 ? _2814 : _5065;
    assign _5069 = _2465 ? _2814 : _5067;
    assign _214 = _5069;
    always @(posedge _442) begin
        if (_440)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _2480 = _1950 == f_lane0_out;
    assign _2481 = ~ _2480;
    assign _2474 = _412 == _1524;
    assign _2475 = ~ _2474;
    assign _2471 = ~ _416;
    assign _216 = host_lane0_readback;
    assign _2468 = ~ _421;
    assign _2469 = _1937 & _2468;
    assign _2470 = _2469 & _216;
    assign _2472 = _2470 & _2471;
    assign _2476 = _2472 & _2475;
    assign _2477 = _2476 & _2115;
    assign _2482 = _2477 & _2481;
    assign _6041 = _2482 ? _3770 : _6039;
    assign _2093 = _2087 == _1482;
    assign _2090 = _2008 == _2087;
    assign _2081 = _410[15:2];
    assign _2082 = { _3770,
                     _2081 };
    assign _2078 = _410[15:1];
    assign _2079 = { _1370,
                     _2078 };
    assign _2083 = _2079 + _2082;
    assign _2075 = _410[15:1];
    assign _2076 = { _1370,
                     _2075 };
    assign _2073 = _421 & _1961;
    assign _2084 = _2073 ? _2083 : _2076;
    always @(posedge _442) begin
        if (_440)
            _2087 <= _1482;
        else
            _2087 <= _2084;
    end
    assign _2088 = g_ph_0 == _2087;
    assign _2072 = ~ _2071;
    assign _2089 = _2072 & _2088;
    assign _2064 = ~ g_hoff_0;
    assign _2041 = _2038[17:0];
    assign _2037 = 19'b0000000000000000000;
    assign _2035 = _1975 + _1977;
    always @(posedge _442) begin
        if (_440)
            _2038 <= _2037;
        else
            _2038 <= _2035;
    end
    assign _2039 = _2038[18:18];
    assign _2040 = ~ _2039;
    assign _2042 = { _2040,
                     _2041 };
    assign _2033 = _2025[17:0];
    assign _2031 = _2025[18:18];
    assign _2032 = ~ _2031;
    assign _2034 = { _2032,
                     _2033 };
    assign _2043 = _2034 < _2042;
    assign _2028 = _2025[17:0];
    assign _2023 = ~ _2003;
    assign _2022 = ~ _2021;
    assign _2024 = _2022 & _2023;
    assign _2018 = { gnd,
                     g_ph_0 };
    assign _2011 = g_ph_0 == _1482;
    assign _2012 = { _2011,
                     _2011 };
    assign _2013 = { _2012,
                     _2012 };
    assign _2014 = { _2013,
                     _2013 };
    assign _2015 = { _2014,
                     _2014 };
    assign _2016 = { _2015,
                     _2011 };
    assign _2009 = { gnd,
                     _2008 };
    assign _2017 = _2009 | _2016;
    assign _2002 = ~ _2001;
    assign _6028 = ~ g_hoff_0;
    assign _6025 = _1959 & _1957;
    assign _6026 = _6025 & _1961;
    assign _6027 = _6026 ? _2001 : g_hoff_0;
    assign _2067 = _2051 < g_ph_0;
    assign _2068 = ~ _2067;
    assign _2008 = g_ph_0 - _6203;
    assign _6011 = g_ph_0 + _6203;
    assign _6012 = _2071 ? _6011 : g_ph_0;
    assign _6013 = _2065 ? _2008 : _6012;
    assign _6015 = _1964 ? _1482 : _6013;
    assign _6017 = _6015 + _6203;
    assign _5101 = _5097 == _1437;
    assign _5093 = { gnd,
                     _410 };
    always @(posedge _442) begin
        if (_440)
            _5096 <= _1437;
        else
            _5096 <= _5093;
    end
    assign _5088 = 17'b00000000000000001;
    assign _5087 = { gnd,
                     _410 };
    assign _5089 = _5087 - _5088;
    always @(posedge _442) begin
        if (_440)
            _5092 <= _1437;
        else
            _5092 <= _5089;
    end
    assign _218 = host_lane0_div_frac;
    assign _5105 = { gnd,
                     _218 };
    assign _5107 = _5106[7:0];
    assign _5108 = _5103 ? _5107 : _5078;
    assign _5109 = _5075 ? _5108 : _5078;
    assign _5111 = _2467 ? _1532 : _5109;
    assign _219 = _5111;
    always @(posedge _442) begin
        if (_440)
            _5078 <= _1532;
        else
            _5078 <= _219;
    end
    assign _5104 = { gnd,
                     _5078 };
    assign _5106 = _5104 + _5105;
    assign _5112 = _5106[8:8];
    assign _5113 = _5103 ? _5112 : g_extra;
    assign _5114 = _5075 ? _5113 : g_extra;
    assign _5116 = _2467 ? _1370 : _5114;
    assign _220 = _5116;
    always @(posedge _442) begin
        if (_440)
            g_extra <= _1370;
        else
            g_extra <= _220;
    end
    assign _5097 = g_extra ? _5096 : _5092;
    assign _5083 = { gnd,
                     g_ph_0 };
    assign _5098 = _5083 == _5097;
    assign _5081 = ~ _2071;
    assign _5080 = ~ _2065;
    assign _5082 = _5080 & _5081;
    assign _5099 = _5082 & _5098;
    assign _5102 = _1964 ? _5101 : _5099;
    assign _5079 = ~ _416;
    assign _5103 = _5079 & _5102;
    assign _6019 = _5103 ? _1482 : _6017;
    assign _5074 = ~ _416;
    assign _6008 = ~ _2227;
    assign _6001 = _2346 ? _2814 : _2341;
    assign _2787 = ~ _2786;
    assign _2780 = g_bitpos_0 == _1378;
    assign _222 = host_lane0_stuff_len;
    assign _5990 = g_run_0 + _2517;
    assign _5991 = _2507 ? _5990 : _1378;
    assign _5986 = g_run_0 + _2517;
    assign _5982 = _2507 == g_last_0;
    assign _5980 = g_run_0 == _1378;
    assign _5981 = ~ _5980;
    assign _5983 = _5981 & _5982;
    assign _5987 = _5983 ? _5986 : _2517;
    assign _5978 = _398 == _1524;
    assign _5992 = _5978 ? _5991 : _5987;
    assign _5993 = _2516 ? _5976 : _5992;
    assign _5972 = g_run_0 + _2517;
    assign _5973 = _5043 ? _5972 : _1378;
    assign _5968 = g_run_0 + _2517;
    assign _5964 = _5043 == g_last_0;
    assign _5962 = g_run_0 == _1378;
    assign _5963 = ~ _5962;
    assign _5965 = _5963 & _5964;
    assign _5969 = _5965 ? _5968 : _2517;
    assign _5960 = _398 == _1524;
    assign _5974 = _5960 ? _5973 : _5969;
    assign _5132 = _5131 ? _5129 : g_lim;
    assign _5133 = g_len_cap ? _5132 : g_lim;
    assign _223 = _5133;
    always @(posedge _442) begin
        if (_440)
            g_lim <= _1532;
        else
            g_lim <= _223;
    end
    assign _2137 = { _1532,
                     g_lim };
    assign _225 = host_lane0_frame_bits;
    assign _4727 = g_sr[14:0];
    assign _4728 = { _4727,
                     _2507 };
    assign _5134 = _2125 ? _4728 : g_sr;
    assign _5135 = _2516 ? g_sr : _5134;
    assign _5136 = _2116 ? _5135 : g_sr;
    assign _5138 = _2467 ? _1482 : _5136;
    assign _226 = _5138;
    always @(posedge _442) begin
        if (_440)
            g_sr <= _1482;
        else
            g_sr <= _226;
    end
    assign _5124 = g_sr[3:0];
    assign _228 = host_lane0_len_max;
    assign _5125 = _228 < _5124;
    assign _5126 = _5125 ? _228 : _5124;
    assign _5128 = { _1370,
                     _5126,
                     _1378 };
    assign _5122 = { _3770,
                     _375 };
    assign _5129 = _5122 + _5128;
    assign _5130 = { _1532,
                     _5129 };
    assign _5131 = _5130 < _225;
    assign _5159 = _5131 ? _2814 : g_len_known;
    assign _5145 = g_cnt_0[5:0];
    assign _5146 = _5145 == _382;
    assign _5141 = g_cnt_0[15:6];
    assign _5143 = _5141 == _1382;
    assign _5139 = ~ _384;
    assign _230 = host_lane0_len_en;
    assign _5140 = _230 & _5139;
    assign _5144 = _5140 & _5143;
    assign _5147 = _5144 & _5146;
    assign _5149 = _5147 ? _2814 : g_len_cap;
    assign _5150 = _2140 ? _5149 : g_len_cap;
    assign _5151 = _2125 ? _5150 : g_len_cap;
    assign _5152 = _2516 ? g_len_cap : _5151;
    assign _5153 = _2116 ? _5152 : g_len_cap;
    assign _5155 = g_len_cap ? _1370 : _5153;
    assign _5157 = _2467 ? _1370 : _5155;
    assign _231 = _5157;
    always @(posedge _442) begin
        if (_440)
            g_len_cap <= _1370;
        else
            g_len_cap <= _231;
    end
    assign _5160 = g_len_cap ? _5159 : g_len_known;
    assign _5162 = _2467 ? _1370 : _5160;
    assign _232 = _5162;
    always @(posedge _442) begin
        if (_440)
            g_len_known <= _1370;
        else
            g_len_known <= _232;
    end
    assign _2138 = g_len_known ? _2137 : _225;
    assign _5952 = g_cnt_0 + _6203;
    assign _5953 = _2140 ? _5952 : _5950;
    assign _5954 = _2125 ? _5953 : _5950;
    assign _5927 = _2516 ? _5926 : _2507;
    assign _5040 = _5032[7:7];
    assign _5039 = _5032[6:6];
    assign _5038 = _5032[5:5];
    assign _5037 = _5032[4:4];
    assign _5036 = _5032[3:3];
    assign _5035 = _5032[2:2];
    assign _5034 = _5032[1:1];
    assign _5030 = _5022[7:7];
    assign _5029 = _5022[6:6];
    assign _5028 = _5022[5:5];
    assign _5027 = _5022[4:4];
    assign _5026 = _5022[3:3];
    assign _5025 = _5022[2:2];
    assign _5024 = _5022[1:1];
    assign _5171 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5173 = _5170 ? _1370 : _5171;
    assign _5175 = _5168 ? _1370 : _5173;
    assign _233 = _5175;
    always @(posedge _442) begin
        if (_440)
            _2346 <= _1370;
        else
            _2346 <= _233;
    end
    assign _5179 = _2346 ? _2461 : _5178;
    assign _234 = _5179;
    always @(posedge _442) begin
        if (_440)
            _5178 <= _1532;
        else
            _5178 <= _234;
    end
    assign _235 = _5178;
    assign _5017 = ~ _421;
    assign _5018 = _423 & _5017;
    assign _5019 = _5018 ? _235 : _4434;
    assign _236 = _2341;
    assign _2785 = ~ _236;
    assign _5828 = _370 + _4696;
    assign _5826 = _370 - _4696;
    assign _5829 = _4239 ? _5828 : _5826;
    assign _2592 = _370 == _873;
    assign _4238 = ~ _2592;
    assign _4235 = ~ _368;
    assign _238 = host_tx_push;
    assign _4236 = _238 & _4235;
    assign _5822 = _5428 ? _2622 : _1370;
    assign _2623 = _350 & _364;
    assign _2624 = ~ _2623;
    assign _1863 = ~ g_rx_push;
    assign _1857 = g_bitpos + _2517;
    assign _1852 = ~ _1789;
    assign g_tx_bit = _1842 & _1850;
    assign _1853 = g_tx_bit & _1852;
    assign _1854 = _1853 & g_data_left;
    assign _1855 = _1814 | _1854;
    assign _1858 = _1855 ? _1857 : g_bitpos;
    assign _1860 = _1858 == _1378;
    assign _1861 = ~ _1860;
    assign _1826 = _1825 & _364;
    assign _1862 = _1826 & _1861;
    assign _1864 = _1862 & _1863;
    always @(posedge _442) begin
        if (_440)
            _1867 <= _1370;
        else
            _1867 <= _1864;
    end
    assign _1819 = g_bitpos == _2857;
    assign _1810 = g_cnt[5:0];
    assign _1811 = _1810 < _254;
    assign _1812 = ~ _1811;
    assign _1806 = g_cnt[15:6];
    assign _1808 = _1806 == _1382;
    assign _1809 = ~ _1808;
    assign _1813 = _1809 | _1812;
    assign _5810 = ~ _360;
    assign _5811 = _364 & _5810;
    assign _5812 = _5811 | _1828;
    assign _5815 = _5812 ? _1523 : _1524;
    assign _5803 = ~ _1850;
    assign _5804 = _1842 & _5803;
    assign _5805 = _911 | _5804;
    assign _5806 = _5805 | _5795;
    assign _5808 = _5806 ? _1524 : _5802;
    assign _5789 = g_run + _2517;
    assign _5786 = g_run + _2517;
    assign _5782 = vdd == g_last;
    assign _5780 = g_run == _1378;
    assign _5781 = ~ _5780;
    assign _5783 = _5781 & _5782;
    assign _5787 = _5783 ? _5786 : _2517;
    assign _5778 = _342 == _1524;
    assign _5790 = _5778 ? _5789 : _5787;
    assign _5791 = _5790 == _246;
    assign _5772 = g_run + _2517;
    assign _5768 = gnd == g_last;
    assign _5766 = g_run == _1378;
    assign _5767 = ~ _5766;
    assign _5769 = _5767 & _5768;
    assign _5773 = _5769 ? _5772 : _2517;
    assign _5764 = _342 == _1524;
    assign _5775 = _5764 ? _1378 : _5773;
    assign _5776 = _5775 == _246;
    assign _5792 = _2568 ? _5791 : _5776;
    assign _5793 = _1784 & _5792;
    assign _5794 = ~ _5793;
    assign _5760 = g_left == _4696;
    assign _5758 = g_left == _1887;
    assign _5761 = _4673 ? _5760 : _5758;
    assign _5753 = g_cnt + _6203;
    assign _5754 = _5753 == _1803;
    assign _5751 = g_cnt == _1803;
    assign _5755 = _1805 ? _5754 : _5751;
    assign _5749 = ~ _2577;
    assign _5750 = _1781 & _5749;
    assign _5756 = _5750 & _5755;
    assign _5762 = _5756 & _5761;
    assign _5795 = _5762 & _5794;
    assign _5797 = _5795 ? _2968 : _5748;
    assign _5799 = _2577 ? _3770 : _5797;
    assign _5745 = _1850 ? _5743 : _2968;
    assign _5739 = _1621 & _1619;
    assign _5741 = _5739 ? _1524 : g_mode;
    assign _5743 = _1830 ? _1524 : _5741;
    assign _5746 = _1842 ? _5745 : _5743;
    assign _5210 = _1850 ? _5209 : _5182;
    assign _5211 = _1842 ? _5210 : _5182;
    assign _239 = _5211;
    always @(posedge _442) begin
        if (_440)
            _5182 <= _1370;
        else
            _5182 <= _239;
    end
    assign _5223 = ~ _5209;
    assign _5221 = ~ f_lane1_out;
    assign _5222 = _5209 ? f_lane1_out : _5221;
    always @* begin
        case (_358)
        0:
            _5224 <= _5209;
        1:
            _5224 <= _5222;
        2:
            _5224 <= _5223;
        default:
            _5224 <= _5209;
        endcase
    end
    assign _5225 = _1850 ? _5224 : _2814;
    assign _5226 = _1842 ? _5225 : f_lane1_out;
    assign _5218 = ~ _1841;
    assign _5215 = _358 == _1524;
    assign _5212 = ~ _364;
    assign _5213 = _1599 & _5212;
    assign _5216 = _5213 & _5215;
    assign _5217 = _5216 & _1780;
    assign _5219 = _5217 & _5218;
    assign _5227 = _5219 ? _5182 : _5226;
    assign _5229 = _2543 ? _2814 : _5227;
    assign _5231 = _1825 ? _2814 : _5229;
    assign _5233 = _2528 ? _2814 : _5231;
    assign _5235 = _2526 ? _2814 : _5233;
    assign _240 = _5235;
    always @(posedge _442) begin
        if (_440)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _240;
    end
    assign _2541 = _1612 == f_lane1_out;
    assign _2542 = ~ _2541;
    assign _1758 = _1752 == _1482;
    assign _1755 = _1673 == _1752;
    assign _1746 = _354[15:2];
    assign _1747 = { _3770,
                     _1746 };
    assign _1743 = _354[15:1];
    assign _1744 = { _1370,
                     _1743 };
    assign _1748 = _1744 + _1747;
    assign _1740 = _354[15:1];
    assign _1741 = { _1370,
                     _1740 };
    assign _1738 = _364 & _1623;
    assign _1749 = _1738 ? _1748 : _1741;
    always @(posedge _442) begin
        if (_440)
            _1752 <= _1482;
        else
            _1752 <= _1749;
    end
    assign _1753 = g_ph == _1752;
    assign _1737 = ~ _1736;
    assign _1754 = _1737 & _1753;
    assign _1729 = ~ g_hoff;
    assign _1706 = _1703[17:0];
    assign _1700 = _1637 + _1639;
    always @(posedge _442) begin
        if (_440)
            _1703 <= _2037;
        else
            _1703 <= _1700;
    end
    assign _1704 = _1703[18:18];
    assign _1705 = ~ _1704;
    assign _1707 = { _1705,
                     _1706 };
    assign _1698 = _1690[17:0];
    assign _1696 = _1690[18:18];
    assign _1697 = ~ _1696;
    assign _1699 = { _1697,
                     _1698 };
    assign _1708 = _1699 < _1707;
    assign _1693 = _1690[17:0];
    assign _1688 = ~ _1668;
    assign _1687 = ~ _1686;
    assign _1689 = _1687 & _1688;
    assign _1683 = { gnd,
                     g_ph };
    assign _1676 = g_ph == _1482;
    assign _1677 = { _1676,
                     _1676 };
    assign _1678 = { _1677,
                     _1677 };
    assign _1679 = { _1678,
                     _1678 };
    assign _1680 = { _1679,
                     _1679 };
    assign _1681 = { _1680,
                     _1676 };
    assign _1674 = { gnd,
                     _1673 };
    assign _1682 = _1674 | _1681;
    assign _1667 = ~ _1666;
    assign _5735 = ~ g_hoff;
    assign _5732 = _1621 & _1619;
    assign _5733 = _5732 & _1623;
    assign _5734 = _5733 ? _1666 : g_hoff;
    assign _1732 = _1716 < g_ph;
    assign _1733 = ~ _1732;
    assign _1673 = g_ph - _6203;
    assign _5718 = g_ph + _6203;
    assign _5719 = _1736 ? _5718 : g_ph;
    assign _5720 = _1730 ? _1673 : _5719;
    assign _5722 = _1626 ? _1482 : _5720;
    assign _5724 = _5722 + _6203;
    assign _5267 = _5263 == _1437;
    assign _5259 = { gnd,
                     _354 };
    always @(posedge _442) begin
        if (_440)
            _5262 <= _1437;
        else
            _5262 <= _5259;
    end
    assign _5253 = { gnd,
                     _354 };
    assign _5255 = _5253 - _5088;
    always @(posedge _442) begin
        if (_440)
            _5258 <= _1437;
        else
            _5258 <= _5255;
    end
    assign _242 = host_lane1_div_frac;
    assign _5271 = { gnd,
                     _242 };
    assign _5273 = _5272[7:0];
    assign _5274 = _5269 ? _5273 : _5244;
    assign _5275 = _5241 ? _5274 : _5244;
    assign _5277 = _2528 ? _1532 : _5275;
    assign _243 = _5277;
    always @(posedge _442) begin
        if (_440)
            _5244 <= _1532;
        else
            _5244 <= _243;
    end
    assign _5270 = { gnd,
                     _5244 };
    assign _5272 = _5270 + _5271;
    assign _5278 = _5272[8:8];
    assign _5279 = _5269 ? _5278 : g_extra_0;
    assign _5280 = _5241 ? _5279 : g_extra_0;
    assign _5282 = _2528 ? _1370 : _5280;
    assign _244 = _5282;
    always @(posedge _442) begin
        if (_440)
            g_extra_0 <= _1370;
        else
            g_extra_0 <= _244;
    end
    assign _5263 = g_extra_0 ? _5262 : _5258;
    assign _5249 = { gnd,
                     g_ph };
    assign _5264 = _5249 == _5263;
    assign _5247 = ~ _1736;
    assign _5246 = ~ _1730;
    assign _5248 = _5246 & _5247;
    assign _5265 = _5248 & _5264;
    assign _5268 = _1626 ? _5267 : _5265;
    assign _5245 = ~ _360;
    assign _5269 = _5245 & _5268;
    assign _5726 = _5269 ? _1482 : _5724;
    assign _5240 = ~ _360;
    assign _5715 = ~ _1927;
    assign _5708 = _2372 ? _2814 : _2367;
    assign _2803 = ~ _2802;
    assign _2796 = g_bitpos == _1378;
    assign _246 = host_lane1_stuff_len;
    assign _5697 = g_run + _2517;
    assign _5698 = _2568 ? _5697 : _1378;
    assign _5693 = g_run + _2517;
    assign _5689 = _2568 == g_last;
    assign _5687 = g_run == _1378;
    assign _5688 = ~ _5687;
    assign _5690 = _5688 & _5689;
    assign _5694 = _5690 ? _5693 : _2517;
    assign _5685 = _342 == _1524;
    assign _5699 = _5685 ? _5698 : _5694;
    assign _5700 = _2577 ? _5683 : _5699;
    assign _5679 = g_run + _2517;
    assign _5680 = _5209 ? _5679 : _1378;
    assign _5675 = g_run + _2517;
    assign _5671 = _5209 == g_last;
    assign _5669 = g_run == _1378;
    assign _5670 = ~ _5669;
    assign _5672 = _5670 & _5671;
    assign _5676 = _5672 ? _5675 : _2517;
    assign _5667 = _342 == _1524;
    assign _5681 = _5667 ? _5680 : _5676;
    assign _5298 = _5297 ? _5295 : g_lim_0;
    assign _5299 = g_len_cap_0 ? _5298 : g_lim_0;
    assign _247 = _5299;
    always @(posedge _442) begin
        if (_440)
            g_lim_0 <= _1532;
        else
            g_lim_0 <= _247;
    end
    assign _1802 = { _1532,
                     g_lim_0 };
    assign _249 = host_lane1_frame_bits;
    assign _4651 = g_sr_0[14:0];
    assign _4652 = { _4651,
                     _2568 };
    assign _5300 = _1790 ? _4652 : g_sr_0;
    assign _5301 = _2577 ? g_sr_0 : _5300;
    assign _5302 = _1781 ? _5301 : g_sr_0;
    assign _5304 = _2528 ? _1482 : _5302;
    assign _250 = _5304;
    always @(posedge _442) begin
        if (_440)
            g_sr_0 <= _1482;
        else
            g_sr_0 <= _250;
    end
    assign _5290 = g_sr_0[3:0];
    assign _252 = host_lane1_len_max;
    assign _5291 = _252 < _5290;
    assign _5292 = _5291 ? _252 : _5290;
    assign _5294 = { _1370,
                     _5292,
                     _1378 };
    assign _254 = host_lane1_skip;
    assign _5288 = { _3770,
                     _254 };
    assign _5295 = _5288 + _5294;
    assign _5296 = { _1532,
                     _5295 };
    assign _5297 = _5296 < _249;
    assign _5325 = _5297 ? _2814 : g_len_known_0;
    assign _5311 = g_cnt[5:0];
    assign _5312 = _5311 == _326;
    assign _5307 = g_cnt[15:6];
    assign _5309 = _5307 == _1382;
    assign _5305 = ~ _328;
    assign _256 = host_lane1_len_en;
    assign _5306 = _256 & _5305;
    assign _5310 = _5306 & _5309;
    assign _5313 = _5310 & _5312;
    assign _5315 = _5313 ? _2814 : g_len_cap_0;
    assign _5316 = _1805 ? _5315 : g_len_cap_0;
    assign _5317 = _1790 ? _5316 : g_len_cap_0;
    assign _5318 = _2577 ? g_len_cap_0 : _5317;
    assign _5319 = _1781 ? _5318 : g_len_cap_0;
    assign _5321 = g_len_cap_0 ? _1370 : _5319;
    assign _5323 = _2528 ? _1370 : _5321;
    assign _257 = _5323;
    always @(posedge _442) begin
        if (_440)
            g_len_cap_0 <= _1370;
        else
            g_len_cap_0 <= _257;
    end
    assign _5326 = g_len_cap_0 ? _5325 : g_len_known_0;
    assign _5328 = _2528 ? _1370 : _5326;
    assign _258 = _5328;
    always @(posedge _442) begin
        if (_440)
            g_len_known_0 <= _1370;
        else
            g_len_known_0 <= _258;
    end
    assign _1803 = g_len_known_0 ? _1802 : _249;
    assign _5659 = g_cnt + _6203;
    assign _5660 = _1805 ? _5659 : _5657;
    assign _5661 = _1790 ? _5660 : _5657;
    assign _5634 = _2577 ? _5633 : _2568;
    assign _5206 = _5198[7:7];
    assign _5205 = _5198[6:6];
    assign _5204 = _5198[5:5];
    assign _5203 = _5198[4:4];
    assign _5202 = _5198[3:3];
    assign _5201 = _5198[2:2];
    assign _5200 = _5198[1:1];
    assign _5196 = _5188[7:7];
    assign _5195 = _5188[6:6];
    assign _5194 = _5188[5:5];
    assign _5193 = _5188[4:4];
    assign _5192 = _5188[3:3];
    assign _5191 = _5188[2:2];
    assign _5190 = _5188[1:1];
    assign _2460 = _260[127:120];
    assign _2459 = _260[119:112];
    assign _2458 = _260[111:104];
    assign _2457 = _260[103:96];
    assign _2456 = _260[95:88];
    assign _2455 = _260[87:80];
    assign _2454 = _260[79:72];
    assign _2453 = _260[71:64];
    assign _2452 = _260[63:56];
    assign _2451 = _260[55:48];
    assign _2450 = _260[47:40];
    assign _2449 = _260[39:32];
    assign _2448 = _260[31:24];
    assign _2447 = _260[23:16];
    assign _2446 = _260[15:8];
    assign _260 = ram_rec_rdata;
    assign _2445 = _260[7:0];
    always @* begin
        case (_1909)
        0:
            _2242 <= f_pkt_wa0;
        1:
            _2242 <= f_pkt_wa1;
        2:
            _2242 <= _2241;
        default:
            _2242 <= _2241;
        endcase
    end
    assign _2411 = f_pkt_addr0[11:0];
    assign _5329 = f_pkt_addr0[11:0];
    assign _5330 = f_pkt_acc0 ? _5329 : f_pkt_wa0;
    assign _261 = _5330;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wa0 <= _1539;
        else
            f_pkt_wa0 <= _261;
    end
    assign _2412 = f_pkt_tx_req0 ? _2411 : f_pkt_wa0;
    assign _2408 = f_pkt_addr1[11:0];
    assign _5331 = f_pkt_addr1[11:0];
    assign _5332 = f_pkt_acc1 ? _5331 : f_pkt_wa1;
    assign _262 = _5332;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wa1 <= _1539;
        else
            f_pkt_wa1 <= _262;
    end
    assign _2409 = f_pkt_tx_req1 ? _2408 : f_pkt_wa1;
    assign _1589 = ~ f_sweeping;
    assign _264 = host_pkt_addr;
    assign _1577 = { gnd,
                     _264 };
    assign _1583 = _1577 < _1582;
    assign _1584 = _267 & _1583;
    assign _5336 = ~ _5335;
    assign _5337 = f_pkt_gh & _5336;
    assign _265 = _5337;
    always @(posedge _442) begin
        if (_440)
            _2438 <= _1370;
        else
            _2438 <= _265;
    end
    assign _5343 = _1909 == _1524;
    assign _5344 = f_rmw_go & _5343;
    assign _267 = host_pkt_we;
    assign _5338 = _1590 ? _267 : _5335;
    assign _268 = _5338;
    always @(posedge _442) begin
        if (_440)
            _5335 <= _1370;
        else
            _5335 <= _268;
    end
    assign _5340 = ~ _5335;
    assign _2384 = f_pkt_tx_req1 | _2377;
    assign _2385 = ~ _2384;
    assign _2381 = f_pkt_tx_req0 | _2351;
    assign _2382 = ~ _2381;
    assign _2383 = _2330 & _2382;
    assign _2386 = _2383 & _2385;
    assign f_pkt_gh = _2386 & _2389;
    assign _5341 = f_pkt_gh & _5340;
    assign _5345 = _5341 | _5344;
    assign _5347 = _5345 ? _1370 : _2389;
    assign _5349 = _1590 ? _2814 : _5347;
    assign _5351 = f_spec_we ? _1370 : _5349;
    assign _269 = _5351;
    always @(posedge _442) begin
        if (_440)
            _2389 <= _1370;
        else
            _2389 <= _269;
    end
    assign _5352 = _2389 | _2438;
    assign _270 = _5352;
    assign _1585 = _270 | _1584;
    assign _1586 = _272 & _1585;
    assign _1587 = ~ _1586;
    assign _272 = host_pkt_req;
    assign _1588 = _272 & _1587;
    assign _1590 = _1588 & _1589;
    assign _5353 = _1590 ? _264 : _2241;
    assign _273 = _5353;
    always @(posedge _442) begin
        if (_440)
            _2241 <= _1539;
        else
            _2241 <= _273;
    end
    assign _2410 = f_pkt_g1 ? _2409 : _2241;
    assign _2413 = f_pkt_g0 ? _2412 : _2410;
    assign _2414 = f_rmw_go ? _2242 : _2413;
    assign _5354 = _2414[3:0];
    assign _274 = _5354;
    always @(posedge _442) begin
        if (_440)
            _2444 <= _2320;
        else
            _2444 <= _274;
    end
    always @* begin
        case (_2444)
        0:
            _2461 <= _2445;
        1:
            _2461 <= _2446;
        2:
            _2461 <= _2447;
        3:
            _2461 <= _2448;
        4:
            _2461 <= _2449;
        5:
            _2461 <= _2450;
        6:
            _2461 <= _2451;
        7:
            _2461 <= _2452;
        8:
            _2461 <= _2453;
        9:
            _2461 <= _2454;
        10:
            _2461 <= _2455;
        11:
            _2461 <= _2456;
        12:
            _2461 <= _2457;
        13:
            _2461 <= _2458;
        14:
            _2461 <= _2459;
        default:
            _2461 <= _2460;
        endcase
    end
    assign _2376 = _350 & _364;
    assign _2377 = _2376 & f_pkt_wv1;
    assign _1925 = f_pkt_addr1 < _1582;
    assign _1926 = ~ _1925;
    assign _1920 = { gnd,
                     _1917 };
    assign _276 = host_pkt1_start;
    assign _1919 = { gnd,
                     _276 };
    assign f_pkt_addr1 = _1919 + _1920;
    assign _1922 = f_pkt_addr1[12:12];
    assign _1923 = ~ _1922;
    assign _278 = host_pkt1_len;
    assign _5367 = 12'b000000000001;
    assign _5368 = _1917 + _5367;
    assign _5365 = _1917 + _5367;
    assign _5363 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5366 = _5363 ? _5365 : _1917;
    assign _1911 = _1909 == _1523;
    assign f_pkt_wr1 = f_rmw_go & _1911;
    assign _5356 = f_pkt_wr1 ? _1370 : f_pkt_wv1;
    assign _5358 = f_pkt_acc1 ? _2814 : _5356;
    assign _5360 = f_spec_we ? _1370 : _5358;
    assign _279 = _5360;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wv1 <= _1370;
        else
            f_pkt_wv1 <= _279;
    end
    assign _1874 = ~ f_pkt_wv1;
    assign _1913 = _1874 | f_pkt_wr1;
    assign _1869 = _350 & _364;
    assign f_pkt_push1 = _1868 & _1869;
    assign _1914 = f_pkt_push1 & _1913;
    assign f_pkt_acc1 = _1914 & _1927;
    assign _5369 = f_pkt_acc1 ? _5368 : _5366;
    assign _5371 = _5362 ? _1539 : _5369;
    assign _280 = _5371;
    always @(posedge _442) begin
        if (_440)
            _1917 <= _1539;
        else
            _1917 <= _280;
    end
    assign _1918 = _1917 < _278;
    assign _1924 = _1918 & _1923;
    assign _1927 = _1924 & _1926;
    assign _2373 = ~ _2372;
    assign _2368 = ~ _2367;
    assign _2363 = _1621 | _1599;
    assign _5379 = _5362 ? _2814 : _2361;
    assign _5381 = _5377 ? _1370 : _5379;
    assign _281 = _5381;
    always @(posedge _442) begin
        if (_440)
            _2361 <= _1370;
        else
            _2361 <= _281;
    end
    assign _2357 = ~ _364;
    assign _2358 = _350 & _2357;
    assign _2362 = _2358 & _2361;
    assign _2364 = _2362 & _2363;
    assign _2369 = _2364 & _2368;
    assign _2374 = _2369 & _2373;
    assign f_pkt_tx_req1 = _2374 & _1927;
    assign _2378 = f_pkt_tx_req1 | _2377;
    assign _5405 = f_pkt_wr0 ? _1370 : f_pkt_wv0;
    assign _1579 = 7'b1000000;
    assign _5385 = _1579 < _283;
    assign _283 = host_spec_locs;
    assign _5383 = _283 == _1519;
    assign _5386 = _5383 | _5385;
    assign _5388 = _5386 ? _1579 : _283;
    assign _5389 = f_spec_we ? _5388 : _1580;
    assign _284 = _5389;
    always @(posedge _442) begin
        if (_440)
            _1580 <= _1579;
        else
            _1580 <= _284;
    end
    assign _1582 = { _1580,
                     _1887 };
    assign _2225 = f_pkt_addr0 < _1582;
    assign _2226 = ~ _2225;
    assign _2220 = { gnd,
                     _2217 };
    assign _286 = host_pkt0_start;
    assign _2219 = { gnd,
                     _286 };
    assign f_pkt_addr0 = _2219 + _2220;
    assign _2222 = f_pkt_addr0[12:12];
    assign _2223 = ~ _2222;
    assign _288 = host_pkt0_len;
    assign _5395 = _2217 + _5367;
    assign _5392 = _2217 + _5367;
    assign _5390 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5393 = _5390 ? _5392 : _2217;
    assign _5396 = f_pkt_acc0 ? _5395 : _5393;
    assign _5398 = _5170 ? _1539 : _5396;
    assign _289 = _5398;
    always @(posedge _442) begin
        if (_440)
            _2217 <= _1539;
        else
            _2217 <= _289;
    end
    assign _2218 = _2217 < _288;
    assign _2224 = _2218 & _2223;
    assign _2227 = _2224 & _2226;
    assign _5401 = f_pkt_g1 ? _1523 : _1524;
    assign _5403 = f_pkt_g0 ? _3770 : _5401;
    assign _290 = _5403;
    always @(posedge _442) begin
        if (_440)
            _1909 <= _3770;
        else
            _1909 <= _290;
    end
    assign _2211 = _1909 == _3770;
    assign _1905 = ~ _1904;
    assign f_rmw_go = _1877 & _1905;
    assign f_pkt_wr0 = f_rmw_go & _2211;
    assign _2209 = ~ f_pkt_wv0;
    assign _2213 = _2209 | f_pkt_wr0;
    assign _2204 = _423 & _421;
    assign f_pkt_push0 = _2203 & _2204;
    assign _2214 = f_pkt_push0 & _2213;
    assign f_pkt_acc0 = _2214 & _2227;
    assign _5407 = f_pkt_acc0 ? _2814 : _5405;
    assign _5409 = f_spec_we ? _1370 : _5407;
    assign _291 = _5409;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wv0 <= _1370;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2350 = _423 & _421;
    assign _2351 = _2350 & f_pkt_wv0;
    assign _2354 = f_pkt_tx_req0 | _2351;
    assign _2355 = ~ _2354;
    assign _2356 = _2330 & _2355;
    assign f_pkt_g1 = _2356 & _2378;
    assign _5410 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5412 = _5362 ? _1370 : _5410;
    assign _5414 = _5377 ? _1370 : _5412;
    assign _292 = _5414;
    always @(posedge _442) begin
        if (_440)
            _2372 <= _1370;
        else
            _2372 <= _292;
    end
    assign _5418 = _2372 ? _2461 : _5417;
    assign _293 = _5418;
    always @(posedge _442) begin
        if (_440)
            _5417 <= _1532;
        else
            _5417 <= _293;
    end
    assign _294 = _5417;
    assign _4430 = _4242 == _3762;
    assign _4431 = _4239 & _4430;
    always @(posedge _442) begin
        if (_440)
            _4432 <= _607;
        else
            if (_4431)
                _4432 <= _4232;
    end
    assign _4424 = _4242 == _3756;
    assign _4425 = _4239 & _4424;
    always @(posedge _442) begin
        if (_440)
            _4426 <= _607;
        else
            if (_4425)
                _4426 <= _4232;
    end
    assign _4418 = _4242 == _3750;
    assign _4419 = _4239 & _4418;
    always @(posedge _442) begin
        if (_440)
            _4420 <= _607;
        else
            if (_4419)
                _4420 <= _4232;
    end
    assign _4412 = _4242 == _3744;
    assign _4413 = _4239 & _4412;
    always @(posedge _442) begin
        if (_440)
            _4414 <= _607;
        else
            if (_4413)
                _4414 <= _4232;
    end
    assign _4406 = _4242 == _3738;
    assign _4407 = _4239 & _4406;
    always @(posedge _442) begin
        if (_440)
            _4408 <= _607;
        else
            if (_4407)
                _4408 <= _4232;
    end
    assign _4400 = _4242 == _3732;
    assign _4401 = _4239 & _4400;
    always @(posedge _442) begin
        if (_440)
            _4402 <= _607;
        else
            if (_4401)
                _4402 <= _4232;
    end
    assign _4394 = _4242 == _3726;
    assign _4395 = _4239 & _4394;
    always @(posedge _442) begin
        if (_440)
            _4396 <= _607;
        else
            if (_4395)
                _4396 <= _4232;
    end
    assign _4388 = _4242 == _3720;
    assign _4389 = _4239 & _4388;
    always @(posedge _442) begin
        if (_440)
            _4390 <= _607;
        else
            if (_4389)
                _4390 <= _4232;
    end
    assign _4382 = _4242 == _3714;
    assign _4383 = _4239 & _4382;
    always @(posedge _442) begin
        if (_440)
            _4384 <= _607;
        else
            if (_4383)
                _4384 <= _4232;
    end
    assign _4376 = _4242 == _3708;
    assign _4377 = _4239 & _4376;
    always @(posedge _442) begin
        if (_440)
            _4378 <= _607;
        else
            if (_4377)
                _4378 <= _4232;
    end
    assign _4370 = _4242 == _3702;
    assign _4371 = _4239 & _4370;
    always @(posedge _442) begin
        if (_440)
            _4372 <= _607;
        else
            if (_4371)
                _4372 <= _4232;
    end
    assign _4364 = _4242 == _3696;
    assign _4365 = _4239 & _4364;
    always @(posedge _442) begin
        if (_440)
            _4366 <= _607;
        else
            if (_4365)
                _4366 <= _4232;
    end
    assign _4358 = _4242 == _3690;
    assign _4359 = _4239 & _4358;
    always @(posedge _442) begin
        if (_440)
            _4360 <= _607;
        else
            if (_4359)
                _4360 <= _4232;
    end
    assign _4352 = _4242 == _3684;
    assign _4353 = _4239 & _4352;
    always @(posedge _442) begin
        if (_440)
            _4354 <= _607;
        else
            if (_4353)
                _4354 <= _4232;
    end
    assign _4346 = _4242 == _3678;
    assign _4347 = _4239 & _4346;
    always @(posedge _442) begin
        if (_440)
            _4348 <= _607;
        else
            if (_4347)
                _4348 <= _4232;
    end
    assign _4340 = _4242 == _3672;
    assign _4341 = _4239 & _4340;
    always @(posedge _442) begin
        if (_440)
            _4342 <= _607;
        else
            if (_4341)
                _4342 <= _4232;
    end
    assign _4334 = _4242 == _3666;
    assign _4335 = _4239 & _4334;
    always @(posedge _442) begin
        if (_440)
            _4336 <= _607;
        else
            if (_4335)
                _4336 <= _4232;
    end
    assign _4328 = _4242 == _3660;
    assign _4329 = _4239 & _4328;
    always @(posedge _442) begin
        if (_440)
            _4330 <= _607;
        else
            if (_4329)
                _4330 <= _4232;
    end
    assign _4322 = _4242 == _3654;
    assign _4323 = _4239 & _4322;
    always @(posedge _442) begin
        if (_440)
            _4324 <= _607;
        else
            if (_4323)
                _4324 <= _4232;
    end
    assign _4316 = _4242 == _3648;
    assign _4317 = _4239 & _4316;
    always @(posedge _442) begin
        if (_440)
            _4318 <= _607;
        else
            if (_4317)
                _4318 <= _4232;
    end
    assign _4310 = _4242 == _3642;
    assign _4311 = _4239 & _4310;
    always @(posedge _442) begin
        if (_440)
            _4312 <= _607;
        else
            if (_4311)
                _4312 <= _4232;
    end
    assign _4304 = _4242 == _3636;
    assign _4305 = _4239 & _4304;
    always @(posedge _442) begin
        if (_440)
            _4306 <= _607;
        else
            if (_4305)
                _4306 <= _4232;
    end
    assign _4298 = _4242 == _3630;
    assign _4299 = _4239 & _4298;
    always @(posedge _442) begin
        if (_440)
            _4300 <= _607;
        else
            if (_4299)
                _4300 <= _4232;
    end
    assign _4292 = _4242 == _3624;
    assign _4293 = _4239 & _4292;
    always @(posedge _442) begin
        if (_440)
            _4294 <= _607;
        else
            if (_4293)
                _4294 <= _4232;
    end
    assign _4286 = _4242 == _3618;
    assign _4287 = _4239 & _4286;
    always @(posedge _442) begin
        if (_440)
            _4288 <= _607;
        else
            if (_4287)
                _4288 <= _4232;
    end
    assign _4280 = _4242 == _3612;
    assign _4281 = _4239 & _4280;
    always @(posedge _442) begin
        if (_440)
            _4282 <= _607;
        else
            if (_4281)
                _4282 <= _4232;
    end
    assign _4274 = _4242 == _3606;
    assign _4275 = _4239 & _4274;
    always @(posedge _442) begin
        if (_440)
            _4276 <= _607;
        else
            if (_4275)
                _4276 <= _4232;
    end
    assign _4268 = _4242 == _3600;
    assign _4269 = _4239 & _4268;
    always @(posedge _442) begin
        if (_440)
            _4270 <= _607;
        else
            if (_4269)
                _4270 <= _4232;
    end
    assign _4262 = _4242 == _3594;
    assign _4263 = _4239 & _4262;
    always @(posedge _442) begin
        if (_440)
            _4264 <= _607;
        else
            if (_4263)
                _4264 <= _4232;
    end
    assign _4256 = _4242 == _3588;
    assign _4257 = _4239 & _4256;
    always @(posedge _442) begin
        if (_440)
            _4258 <= _607;
        else
            if (_4257)
                _4258 <= _4232;
    end
    assign _4250 = _4242 == _2981;
    assign _4251 = _4239 & _4250;
    always @(posedge _442) begin
        if (_440)
            _4252 <= _607;
        else
            if (_4251)
                _4252 <= _4232;
    end
    assign _5420 = _4242 + _2981;
    assign _5421 = _4239 ? _5420 : _4242;
    assign _295 = _5421;
    always @(posedge _442) begin
        if (_440)
            _4242 <= _2979;
        else
            _4242 <= _295;
    end
    assign _4244 = _4242 == _2979;
    assign _4245 = _4239 & _4244;
    assign _5428 = _2622 & _2625;
    assign _5429 = _5428 ? g_byte : _5426;
    assign _5427 = _5423 ? g_byte : _5426;
    assign _5430 = _2629 ? _5429 : _5427;
    assign _296 = _5430;
    always @(posedge _442) begin
        if (_440)
            _5426 <= _1532;
        else
            _5426 <= _296;
    end
    assign _5531 = _2622 ? _5426 : g_byte;
    assign _5438 = _5437 ? f_eng_d : _5435;
    assign _5436 = _5432 ? f_eng_d : _5435;
    assign _5439 = _2712 ? _5438 : _5436;
    assign _5440 = _306 ? _5435 : _5439;
    assign _297 = _5440;
    always @(posedge _442) begin
        if (_440)
            _5435 <= _1532;
        else
            _5435 <= _297;
    end
    assign _4218 = f_rx_sr[0:0];
    assign _4220 = { _4218,
                     _1519 };
    assign _4216 = f_rx_sr[7:7];
    assign _4217 = { _1519,
                     _4216 };
    assign _4221 = f_rx_msb ? _4220 : _4217;
    assign _4211 = f_rx_sr[1:0];
    assign _4213 = { _4211,
                     _1887 };
    assign _4209 = f_rx_sr[7:6];
    assign _4210 = { _1887,
                     _4209 };
    assign _4214 = f_rx_msb ? _4213 : _4210;
    assign _4204 = f_rx_sr[2:0];
    assign _4206 = { _4204,
                     _2979 };
    assign _4202 = f_rx_sr[7:5];
    assign _4203 = { _2979,
                     _4202 };
    assign _4207 = f_rx_msb ? _4206 : _4203;
    assign _4197 = f_rx_sr[3:0];
    assign _4199 = { _4197,
                     _2320 };
    assign _4195 = f_rx_sr[7:4];
    assign _4196 = { _2320,
                     _4195 };
    assign _4200 = f_rx_msb ? _4199 : _4196;
    assign _4190 = f_rx_sr[4:0];
    assign _4192 = { _4190,
                     _1378 };
    assign _4188 = f_rx_sr[7:3];
    assign _4189 = { _1378,
                     _4188 };
    assign _4193 = f_rx_msb ? _4192 : _4189;
    assign _4183 = f_rx_sr[5:0];
    assign _4185 = { _4183,
                     _3770 };
    assign _4181 = f_rx_sr[7:2];
    assign _4182 = { _3770,
                     _4181 };
    assign _4186 = f_rx_msb ? _4185 : _4182;
    assign _4176 = f_rx_sr[6:0];
    assign _4178 = { _4176,
                     _1370 };
    assign _4174 = f_rx_sr[7:1];
    assign _4175 = { _1370,
                     _4174 };
    assign _4179 = f_rx_msb ? _4178 : _4175;
    assign _5444 = f_a_rx_op == _1524;
    assign _5446 = _5444 ? _2814 : f_rx_msb;
    assign _5442 = f_a_rx_op == _1523;
    assign _5448 = _5442 ? _1370 : _5446;
    assign _5449 = f_act_en ? _5448 : f_rx_msb;
    assign _298 = _5449;
    always @(posedge _442) begin
        if (_440)
            f_rx_msb <= _1370;
        else
            f_rx_msb <= _298;
    end
    assign _4172 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4167 = _2280 - f_rx_n;
    assign _4168 = _4167[2:0];
    always @* begin
        case (_4168)
        0:
            _4222 <= _4172;
        1:
            _4222 <= _4179;
        2:
            _4222 <= _4186;
        3:
            _4222 <= _4193;
        4:
            _4222 <= _4200;
        5:
            _4222 <= _4207;
        6:
            _4222 <= _4214;
        default:
            _4222 <= _4221;
        endcase
    end
    assign _5493 = _5475[3:0];
    assign _5492 = f_rx_sr[3:0];
    assign _5494 = { _5492,
                     _5493 };
    assign _5490 = _5475[1:0];
    assign _5489 = f_rx_sr[5:0];
    assign _5491 = { _5489,
                     _5490 };
    assign _5487 = _5475[0:0];
    assign _5486 = f_rx_sr[6:0];
    assign _5488 = { _5486,
                     _5487 };
    always @* begin
        case (_5454)
        0:
            _5495 <= _5488;
        1:
            _5495 <= _5491;
        2:
            _5495 <= _5494;
        default:
            _5495 <= _5475;
        endcase
    end
    assign _5483 = f_rx_sr[7:4];
    assign _5482 = _5475[3:0];
    assign _5484 = { _5482,
                     _5483 };
    assign _5480 = f_rx_sr[7:2];
    assign _5479 = _5475[1:0];
    assign _5481 = { _5479,
                     _5480 };
    assign _5477 = f_rx_sr[7:1];
    always @* begin
        case (_5454)
        0:
            _5474 <= _2615;
        1:
            _5474 <= _3835;
        2:
            _5474 <= _3836;
        default:
            _5474 <= _1530;
        endcase
    end
    assign _5467 = _5465[7:4];
    assign _5468 = { _2320,
                     _5467 };
    assign _5463 = _5461[7:2];
    assign _5464 = { _3770,
                     _5463 };
    assign _5459 = _492[7:1];
    assign _5460 = { _1370,
                     _5459 };
    assign _5457 = f_w_rx_pin[0:0];
    assign _5461 = _5457 ? _5460 : _492;
    assign _5456 = f_w_rx_pin[1:1];
    assign _5465 = _5456 ? _5464 : _5461;
    assign _5455 = f_w_rx_pin[2:2];
    assign _5469 = _5455 ? _5468 : _5465;
    assign _5475 = _5469 & _5474;
    assign _5476 = _5475[0:0];
    assign _5478 = { _5476,
                     _5477 };
    always @* begin
        case (_5454)
        0:
            _5485 <= _5478;
        1:
            _5485 <= _5481;
        2:
            _5485 <= _5484;
        default:
            _5485 <= _5475;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5496 <= f_rx_sr;
        1:
            _5496 <= _5485;
        2:
            _5496 <= _5495;
        default:
            _5496 <= f_rx_sr;
        endcase
    end
    assign _5497 = f_act_en ? _5496 : f_rx_sr;
    assign _299 = _5497;
    always @(posedge _442) begin
        if (_440)
            f_rx_sr <= _1532;
        else
            f_rx_sr <= _299;
    end
    assign _4223 = f_partial ? _4222 : f_rx_sr;
    always @(posedge _442) begin
        if (_440)
            f_eng_d <= _1532;
        else
            f_eng_d <= _4223;
    end
    assign _5437 = f_eng_wait & f_eng_push;
    assign _5526 = _5437 ? f_eng_wait : _1370;
    assign _5431 = ~ f_eng_wait;
    assign _5432 = _5431 & f_eng_push;
    assign _5524 = _5432 ? _2814 : f_eng_wait;
    assign _5513 = _5511[3:0];
    assign _5453 = _301[4:3];
    assign _301 = host_rx_group;
    assign _5450 = _301[2:0];
    assign _5451 = f_w_rx_pin == _5450;
    assign _5454 = _5451 ? _5453 : _3770;
    always @* begin
        case (_5454)
        0:
            _5510 <= _2981;
        1:
            _5510 <= _3588;
        2:
            _5510 <= _3600;
        default:
            _5510 <= _3624;
        endcase
    end
    assign _5505 = { gnd,
                     f_rx_n };
    assign _5511 = _5505 + _5510;
    assign _5512 = _3624 < _5511;
    assign _5515 = _5512 ? _2280 : _5513;
    assign _5501 = f_a_rx_op == _2968;
    assign _5503 = _5501 ? _2320 : f_rx_n;
    assign _5499 = f_a_rx_op == _1524;
    assign _5516 = _5499 ? _5515 : _5503;
    assign _5498 = f_a_rx_op == _1523;
    assign _5517 = _5498 ? _5515 : _5516;
    assign _5518 = f_act_en ? _5517 : f_rx_n;
    assign _302 = _5518;
    always @(posedge _442) begin
        if (_440)
            f_rx_n <= _2320;
        else
            f_rx_n <= _302;
    end
    assign _2699 = f_rx_n == _2320;
    assign _2700 = ~ _2699;
    assign _2690 = _1005[102:100];
    assign _2689 = _999[102:100];
    assign _2688 = _993[102:100];
    assign _2687 = _485[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2687;
        1:
            f_w_rx_pin <= _2688;
        2:
            f_w_rx_pin <= _2689;
        default:
            f_w_rx_pin <= _2690;
        endcase
    end
    assign _2692 = f_w_rx_pin[0:0];
    assign _2686 = ~ f_entry_now;
    assign f_partial = _2686 & _2692;
    assign _2694 = ~ f_partial;
    assign _2701 = _2694 | _2700;
    assign _2679 = _1005[97:96];
    assign _2678 = _999[97:96];
    assign _2677 = _993[97:96];
    assign _2676 = _485[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2676;
        1:
            f_w_rx_op <= _2677;
        2:
            f_w_rx_op <= _2678;
        default:
            f_w_rx_op <= _2679;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3770 : f_w_rx_op;
    assign _2684 = f_a_rx_op == _2968;
    assign _2685 = f_act_en & _2684;
    assign _2702 = _2685 & _2701;
    always @(posedge _442) begin
        if (_440)
            f_eng_push <= _1370;
        else
            f_eng_push <= _2702;
    end
    assign _2711 = f_eng_wait | f_eng_push;
    assign _2708 = _2622 | _2625;
    assign _2709 = ~ _2708;
    assign _2707 = ~ _2590;
    assign _2710 = _2707 & _2709;
    assign _2712 = _2710 & _2711;
    assign _5527 = _2712 ? _5526 : _5524;
    assign _304 = host_rx_commit;
    always @(posedge _442) begin
        if (_440)
            _5521 <= _1370;
        else
            _5521 <= f_viol_now;
    end
    assign _305 = _5521;
    assign _5522 = _305 & _304;
    assign _306 = _5522;
    assign _5529 = _306 ? _1370 : _5527;
    assign _307 = _5529;
    always @(posedge _442) begin
        if (_440)
            f_eng_wait <= _1370;
        else
            f_eng_wait <= _307;
    end
    assign _5530 = f_eng_wait ? _5435 : f_eng_d;
    assign _5532 = _2629 ? _5531 : _5530;
    assign _5533 = _2590 ? g_byte_0 : _5532;
    assign _308 = _5533;
    assign _309 = _308;
    assign _4231 = { gnd,
                     _309 };
    assign _311 = host_tx_data;
    assign _313 = host_tx_mark;
    assign _4230 = { _313,
                     _311 };
    assign _4232 = _369 ? _4231 : _4230;
    always @(posedge _442) begin
        if (_440)
            _4246 <= _607;
        else
            if (_4245)
                _4246 <= _4232;
    end
    assign _5539 = _4229 + _2981;
    assign _5536 = ~ f_tx_empty;
    assign _2805 = ~ _364;
    assign _2806 = _350 & _2805;
    assign _2807 = ~ _2806;
    assign _2808 = _2804 & _2807;
    assign _2789 = ~ _421;
    assign _2790 = _423 & _2789;
    assign _2791 = ~ _2790;
    assign _2792 = _2788 & _2791;
    assign _2809 = _2792 | _2808;
    assign _2774 = f_a_tx_op == _1524;
    assign _2768 = _2767[28:27];
    assign _2766 = _604[28:27];
    assign _2769 = _1890 ? _2768 : _2766;
    assign _2764 = _1005[95:94];
    assign _2763 = _999[95:94];
    assign _2762 = _993[95:94];
    assign _2761 = _485[95:94];
    always @* begin
        case (f_winner)
        0:
            _2765 <= _2761;
        1:
            _2765 <= _2762;
        2:
            _2765 <= _2763;
        default:
            _2765 <= _2764;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2769 : _2765;
    assign _2772 = f_a_tx_op == _1523;
    assign _2775 = _2772 | _2774;
    assign _5534 = f_act_en & _2775;
    assign _5535 = _5534 | _2809;
    assign _314 = _5535;
    assign _5537 = _314 & _5536;
    assign _5540 = _5537 ? _5539 : _4229;
    assign _315 = _5540;
    always @(posedge _442) begin
        if (_440)
            _4229 <= _2979;
        else
            _4229 <= _315;
    end
    always @* begin
        case (_4229)
        0:
            _4433 <= _4246;
        1:
            _4433 <= _4252;
        2:
            _4433 <= _4258;
        3:
            _4433 <= _4264;
        4:
            _4433 <= _4270;
        5:
            _4433 <= _4276;
        6:
            _4433 <= _4282;
        7:
            _4433 <= _4288;
        8:
            _4433 <= _4294;
        9:
            _4433 <= _4300;
        10:
            _4433 <= _4306;
        11:
            _4433 <= _4312;
        12:
            _4433 <= _4318;
        13:
            _4433 <= _4324;
        14:
            _4433 <= _4330;
        15:
            _4433 <= _4336;
        16:
            _4433 <= _4342;
        17:
            _4433 <= _4348;
        18:
            _4433 <= _4354;
        19:
            _4433 <= _4360;
        20:
            _4433 <= _4366;
        21:
            _4433 <= _4372;
        22:
            _4433 <= _4378;
        23:
            _4433 <= _4384;
        24:
            _4433 <= _4390;
        25:
            _4433 <= _4396;
        26:
            _4433 <= _4402;
        27:
            _4433 <= _4408;
        28:
            _4433 <= _4414;
        29:
            _4433 <= _4420;
        30:
            _4433 <= _4426;
        default:
            _4433 <= _4432;
        endcase
    end
    assign _4434 = _4433[7:0];
    assign _5183 = ~ _364;
    assign _5184 = _350 & _5183;
    assign _5185 = _5184 ? _294 : _4434;
    assign _316 = _2367;
    assign _2801 = ~ _316;
    assign _2799 = ~ _364;
    assign _2800 = _350 & _2799;
    assign _2802 = _2800 ? _2801 : f_tx_empty;
    assign _5187 = _2802 ? _1530 : _5185;
    assign _5547 = g_byte[7:1];
    assign _5548 = { _2568,
                     _5547 };
    assign _5545 = g_byte[6:0];
    assign _5546 = { _5545,
                     _2568 };
    assign _5549 = _319 ? _5548 : _5546;
    assign _5550 = _1814 ? _5549 : _5544;
    assign _5551 = _1805 ? _5550 : _5544;
    assign _5552 = _1790 ? _5551 : _5544;
    assign _5553 = _2577 ? _5544 : _5552;
    assign _5541 = g_data_left ? _5188 : g_byte;
    assign _5542 = _1789 ? g_byte : _5541;
    assign _5543 = _1850 ? _5542 : g_byte;
    assign _5544 = _1842 ? _5543 : g_byte;
    assign _5554 = _1781 ? _5553 : _5544;
    assign _317 = _5554;
    always @(posedge _442) begin
        if (_440)
            g_byte <= _1532;
        else
            g_byte <= _317;
    end
    assign _5188 = _2797 ? _5187 : g_byte;
    assign _5189 = _5188[0:0];
    assign _5197 = { _5189,
                     _5190,
                     _5191,
                     _5192,
                     _5193,
                     _5194,
                     _5195,
                     _5196 };
    assign _319 = host_lane1_lsb_first;
    assign _5198 = _319 ? _5188 : _5197;
    assign _5199 = _5198[0:0];
    assign _5562 = g_bitpos + _2517;
    assign _5563 = _1814 ? _5562 : _5560;
    assign _5564 = _1805 ? _5563 : _5560;
    assign _5565 = _1790 ? _5564 : _5560;
    assign _5566 = _2577 ? _5560 : _5565;
    assign _5556 = g_bitpos + _2517;
    assign _5557 = g_data_left ? _5556 : g_bitpos;
    assign _5558 = _1789 ? g_bitpos : _5557;
    assign _5559 = _1850 ? _5558 : g_bitpos;
    assign _5560 = _1842 ? _5559 : g_bitpos;
    assign _5567 = _1781 ? _5566 : _5560;
    assign _5569 = _2528 ? _1378 : _5567;
    assign _320 = _5569;
    always @(posedge _442) begin
        if (_440)
            g_bitpos <= _1378;
        else
            g_bitpos <= _320;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5207 <= _5199;
        1:
            _5207 <= _5200;
        2:
            _5207 <= _5201;
        3:
            _5207 <= _5202;
        4:
            _5207 <= _5203;
        5:
            _5207 <= _5204;
        6:
            _5207 <= _5205;
        default:
            _5207 <= _5206;
        endcase
    end
    assign _322 = host_lane1_crc_inv;
    assign _324 = host_lane1_init;
    assign _5622 = g_crc[30:0];
    assign _5624 = { _5622,
                     _1370 };
    assign _5615 = g_crc[31:31];
    assign _5616 = _2568 ^ _5615;
    assign _5618 = _5616 ? _333 : _2999;
    assign _5612 = g_crc[30:0];
    assign _5614 = { _5612,
                     _1370 };
    assign _5619 = _5614 ^ _5618;
    assign _326 = host_lane1_len_pos;
    assign _5608 = g_cnt[5:0];
    assign _5609 = _5608 < _326;
    assign _5610 = ~ _5609;
    assign _5603 = g_cnt[15:6];
    assign _5605 = _5603 == _1382;
    assign _5606 = ~ _5605;
    assign _328 = host_lane1_crc_resid;
    assign _5602 = ~ _328;
    assign _5607 = _5602 | _5606;
    assign _5611 = _5607 | _5610;
    assign _5620 = _5611 ? _5619 : _5601;
    assign _5621 = _1805 ? _5620 : _5601;
    assign _330 = host_lane1_crc_width;
    assign _5579 = g_left - _4696;
    assign _5580 = _4673 ? _5579 : _5577;
    assign _5581 = _1790 ? _5580 : _5577;
    assign _5582 = _2577 ? _5577 : _5581;
    assign _5573 = g_left - _4696;
    assign _5574 = g_data_left ? g_left : _5573;
    assign _5575 = _1789 ? g_left : _5574;
    assign _5576 = _1850 ? _5575 : g_left;
    assign _5577 = _1842 ? _5576 : g_left;
    assign _5583 = _1781 ? _5582 : _5577;
    assign _5584 = _5571 ? _330 : _5583;
    assign _5586 = _2528 ? _1887 : _5584;
    assign _331 = _5586;
    always @(posedge _442) begin
        if (_440)
            g_left <= _1887;
        else
            g_left <= _331;
    end
    assign _1848 = g_left == _1887;
    assign _1849 = ~ _1848;
    assign _4671 = ~ g_data_left;
    assign _4670 = _1781 & _1790;
    assign _4672 = _4670 & _4671;
    assign _4673 = _4672 & _1849;
    assign _5625 = _4673 ? _5624 : _5621;
    assign _1790 = ~ _1789;
    assign _5626 = _1790 ? _5625 : _5601;
    assign _5627 = _2577 ? _5601 : _5626;
    assign _333 = host_lane1_poly;
    assign _5593 = g_crc[31:31];
    assign _5594 = _5209 ^ _5593;
    assign _5596 = _5594 ? _333 : _2999;
    assign _5590 = g_crc[30:0];
    assign _5592 = { _5590,
                     _1370 };
    assign _5597 = _5592 ^ _5596;
    assign _5587 = g_crc[30:0];
    assign _5589 = { _5587,
                     _1370 };
    assign _5598 = g_data_left ? _5597 : _5589;
    assign _5599 = _1789 ? g_crc : _5598;
    assign _5600 = _1850 ? _5599 : g_crc;
    assign _5601 = _1842 ? _5600 : g_crc;
    assign _5628 = _1781 ? _5627 : _5601;
    assign _5629 = _2528 ? _324 : _5628;
    assign _5631 = _2526 ? _2999 : _5629;
    assign _334 = _5631;
    always @(posedge _442) begin
        if (_440)
            g_crc <= _2999;
        else
            g_crc <= _334;
    end
    assign _4677 = g_crc[31:31];
    assign _4678 = _4677 ^ _322;
    assign _5208 = g_data_left ? _5207 : _4678;
    assign _5209 = _1789 ? _2574 : _5208;
    assign _5632 = _1850 ? _5209 : g_last;
    assign _5633 = _1842 ? _5632 : g_last;
    assign _5635 = _1781 ? _5634 : _5633;
    assign _5637 = _2528 ? _2814 : _5635;
    assign _335 = _5637;
    always @(posedge _442) begin
        if (_440)
            g_last <= vdd;
        else
            g_last <= _335;
    end
    assign _2573 = ~ g_last;
    assign _2570 = _342 == _1523;
    assign _2574 = _2570 ? _2573 : gnd;
    assign _5639 = _358 == _1523;
    assign _5640 = _5639 ? _1612 : g_prev;
    assign _5641 = _1781 ? _5640 : g_prev;
    assign _5643 = _2528 ? _2814 : _5641;
    assign _336 = _5643;
    always @(posedge _442) begin
        if (_440)
            g_prev <= vdd;
        else
            g_prev <= _336;
    end
    assign _2567 = _1612 == g_prev;
    assign _5644 = _1710 ? _1612 : _2563;
    assign _5645 = _1781 ? _2563 : _5644;
    assign _337 = _5645;
    always @(posedge _442) begin
        if (_440)
            _2563 <= _1370;
        else
            _2563 <= _337;
    end
    assign _2559 = ~ _1710;
    assign _5647 = _1710 ? _2814 : _2557;
    assign _5649 = _1781 ? _1370 : _5647;
    assign _5651 = _2528 ? _1370 : _5649;
    assign _338 = _5651;
    always @(posedge _442) begin
        if (_440)
            _2557 <= _1370;
        else
            _2557 <= _338;
    end
    assign _2553 = ~ _360;
    assign _2554 = _1623 & _2553;
    assign _2558 = _2554 & _2557;
    assign _2560 = _2558 & _2559;
    assign _2564 = _2560 ? _2563 : _1612;
    assign _2552 = _358 == _1523;
    assign _2568 = _2552 ? _2567 : _2564;
    assign _2575 = _2568 == _2574;
    assign _2576 = ~ _2575;
    assign _2577 = _1789 & _2576;
    assign _5662 = _2577 ? _5657 : _5661;
    assign _5653 = g_cnt + _6203;
    assign _5654 = g_data_left ? _5653 : g_cnt;
    assign _5655 = _1789 ? g_cnt : _5654;
    assign _5656 = _1850 ? _5655 : g_cnt;
    assign _5657 = _1842 ? _5656 : g_cnt;
    assign _5663 = _1781 ? _5662 : _5657;
    assign _5665 = _2528 ? _1482 : _5663;
    assign _339 = _5665;
    always @(posedge _442) begin
        if (_440)
            g_cnt <= _1482;
        else
            g_cnt <= _339;
    end
    assign g_data_left = g_cnt < _1803;
    assign _1843 = _1789 | g_data_left;
    assign _1850 = _1843 | _1849;
    assign _5682 = _1850 ? _5681 : g_run;
    assign _5683 = _1842 ? _5682 : g_run;
    assign _5701 = _1781 ? _5700 : _5683;
    assign _5703 = _2528 ? _1378 : _5701;
    assign _340 = _5703;
    always @(posedge _442) begin
        if (_440)
            g_run <= _1378;
        else
            g_run <= _340;
    end
    assign _1788 = g_run == _246;
    assign _342 = host_lane1_stuff;
    assign _1783 = _342 == _3770;
    assign _1784 = ~ _1783;
    assign _1789 = _1784 & _1788;
    assign _2793 = ~ _1789;
    assign _2794 = _2793 & g_data_left;
    assign _2797 = _2794 & _2796;
    assign _1777 = ~ _1771;
    assign _1778 = _1774 & _1777;
    always @(posedge _442) begin
        if (_440)
            _1774 <= _1370;
        else
            _1774 <= _1771;
    end
    assign _1775 = ~ _1774;
    assign _1767 = _489[7:7];
    assign _1766 = _489[6:6];
    assign _1765 = _489[5:5];
    assign _1764 = _489[4:4];
    assign _1763 = _489[3:3];
    assign _1762 = _489[2:2];
    assign _1761 = _489[1:1];
    assign _1760 = _489[0:0];
    assign _344 = host_lane1_clk_pin;
    always @* begin
        case (_344)
        0:
            _1768 <= _1760;
        1:
            _1768 <= _1761;
        2:
            _1768 <= _1762;
        3:
            _1768 <= _1763;
        4:
            _1768 <= _1764;
        5:
            _1768 <= _1765;
        6:
            _1768 <= _1766;
        default:
            _1768 <= _1767;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1771 <= _1370;
        else
            _1771 <= _1768;
    end
    assign _1776 = _1771 & _1775;
    assign _346 = host_lane1_clk_edge;
    assign _1779 = _346 ? _1778 : _1776;
    assign _1838 = g_ph == _1482;
    assign _1735 = _1710 & _1734;
    assign _1736 = _1735 & g_hoff;
    assign _1835 = ~ _1736;
    assign _1834 = ~ _1730;
    assign _1836 = _1834 & _1835;
    assign _1839 = _1836 & _1838;
    assign _1840 = _1626 ? vdd : _1839;
    assign _1841 = _360 ? _1779 : _1840;
    assign _1832 = ~ _364;
    assign _1831 = _1599 | _1830;
    assign _1833 = _1831 & _1832;
    assign _1842 = _1833 & _1841;
    assign _2798 = _1842 & _2797;
    assign _2804 = _2798 & _2803;
    assign _5704 = ~ _364;
    assign _5705 = _350 & _5704;
    assign _5706 = _5705 & _2804;
    assign _5710 = _5706 ? _1370 : _5708;
    assign _5362 = _418 == _2859;
    assign _5712 = _5362 ? _1370 : _5710;
    assign _5375 = _418 == _2487;
    assign _5373 = _418 == _2858;
    assign _5376 = _5373 | _5375;
    assign _5377 = _5376 | _454;
    assign _5714 = _5377 ? _1370 : _5712;
    assign _347 = _5714;
    always @(posedge _442) begin
        if (_440)
            _2367 <= _1370;
        else
            _2367 <= _347;
    end
    assign _5716 = _2367 | _5715;
    assign _348 = _5716;
    assign _1827 = ~ _364;
    assign _350 = host_pkt1_en;
    assign _1828 = _350 & _1827;
    assign _1829 = _1621 & _1828;
    assign _1830 = _1829 & _348;
    assign _5237 = _1621 & _1619;
    assign _5236 = _1599 | _911;
    assign _5238 = _5236 | _5237;
    assign _5239 = _5238 | _1830;
    assign _5241 = _5239 & _5240;
    assign _5727 = _5241 ? _5726 : g_ph;
    assign _5729 = _2528 ? _1482 : _5727;
    assign _351 = _5729;
    always @(posedge _442) begin
        if (_440)
            g_ph <= _1482;
        else
            g_ph <= _351;
    end
    assign _1731 = g_ph < _1716;
    assign _1661 = _1653[7:7];
    assign _1660 = _1653[6:6];
    assign _1659 = _1653[5:5];
    assign _1658 = _1653[4:4];
    assign _1657 = _1653[3:3];
    assign _1656 = _1653[2:2];
    assign _1655 = _1653[1:1];
    assign _1654 = _1653[0:0];
    always @* begin
        case (_356)
        0:
            _1662 <= _1654;
        1:
            _1662 <= _1655;
        2:
            _1662 <= _1656;
        3:
            _1662 <= _1657;
        4:
            _1662 <= _1658;
        5:
            _1662 <= _1659;
        6:
            _1662 <= _1660;
        default:
            _1662 <= _1661;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1665 <= _1370;
        else
            _1665 <= _1662;
    end
    assign _1666 = _1665 == _1612;
    assign _1685 = ~ g_hoff;
    assign _1686 = _1685 & _1666;
    assign _1734 = _1686 ? _1733 : _1731;
    assign _1725 = _1690[17:0];
    assign _1723 = _1690[18:18];
    assign _1724 = ~ _1723;
    assign _1726 = { _1724,
                     _1725 };
    assign _1721 = _1718[17:0];
    assign _1712 = _354[15:1];
    assign _1713 = { _1370,
                     _1712 };
    always @(posedge _442) begin
        if (_440)
            _1716 <= _1482;
        else
            _1716 <= _1713;
    end
    assign _1718 = { gnd,
                     _1716,
                     _1523 };
    assign _1719 = _1718[18:18];
    assign _1720 = ~ _1719;
    assign _1722 = { _1720,
                     _1721 };
    assign _1727 = _1722 < _1726;
    assign _5730 = _1727 | _1734;
    assign _5731 = _1710 & _5730;
    assign _5736 = _5731 ? _5735 : _5734;
    assign _5738 = _2528 ? _1370 : _5736;
    assign _352 = _5738;
    always @(posedge _442) begin
        if (_440)
            g_hoff <= _1370;
        else
            g_hoff <= _352;
    end
    assign _1668 = g_hoff & _1667;
    assign _1684 = _1668 ? _1683 : _1682;
    assign _1690 = { _1684,
                     _1689,
                     vdd };
    assign _1691 = _1690[18:18];
    assign _1692 = ~ _1691;
    assign _1694 = { _1692,
                     _1693 };
    assign _1646 = _1643[17:0];
    assign _1639 = { _1378,
                     _354 };
    assign _354 = host_lane1_div_int;
    assign _1632 = _354[15:1];
    assign _1633 = { _1370,
                     _1632 };
    assign _1634 = { _1378,
                     _1633 };
    assign _1635 = _1634[16:0];
    assign _1637 = { _1635,
                     _3770 };
    assign _1640 = _1637 - _1639;
    always @(posedge _442) begin
        if (_440)
            _1643 <= _2037;
        else
            _1643 <= _1640;
    end
    assign _1644 = _1643[18:18];
    assign _1645 = ~ _1644;
    assign _1647 = { _1645,
                     _1646 };
    assign _1695 = _1647 < _1694;
    assign _1709 = _1695 & _1708;
    assign _911 = g_mode == _2968;
    assign _1628 = _1599 | _911;
    assign _1627 = _1619 & _1623;
    assign _1629 = _1627 & _1628;
    assign _1710 = _1629 & _1709;
    assign _1728 = _1710 & _1727;
    assign _1730 = _1728 & _1729;
    assign _1756 = _1730 ? _1755 : _1754;
    assign _1623 = _358 == _1524;
    assign _1624 = ~ _1623;
    assign _1621 = g_mode == _1523;
    assign _1625 = _1621 | _1624;
    assign _1618 = ~ _360;
    always @(posedge _442) begin
        if (_440)
            _1615 <= _1370;
        else
            _1615 <= _1612;
    end
    assign _1608 = _489[7:7];
    assign _1607 = _489[6:6];
    assign _1606 = _489[5:5];
    assign _1605 = _489[4:4];
    assign _1604 = _489[3:3];
    assign _1603 = _489[2:2];
    assign _1602 = _489[1:1];
    assign _1601 = _489[0:0];
    assign _356 = host_lane1_data_pin;
    always @* begin
        case (_356)
        0:
            _1609 <= _1601;
        1:
            _1609 <= _1602;
        2:
            _1609 <= _1603;
        3:
            _1609 <= _1604;
        4:
            _1609 <= _1605;
        5:
            _1609 <= _1606;
        6:
            _1609 <= _1607;
        default:
            _1609 <= _1608;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1612 <= _1370;
        else
            _1612 <= _1609;
    end
    assign _1616 = _1612 ^ _1615;
    assign _1617 = _364 & _1616;
    assign _1619 = _1617 & _1618;
    assign _1626 = _1619 & _1625;
    assign _1759 = _1626 ? _1758 : _1756;
    assign _1780 = _360 ? _1779 : _1759;
    assign _358 = host_lane1_code;
    assign _2535 = _358 == _1524;
    assign _2536 = ~ _2535;
    assign _360 = host_lane1_clk_pin_en;
    assign _2532 = ~ _360;
    assign _362 = host_lane1_readback;
    assign _364 = host_lane1_dir;
    assign _2529 = ~ _364;
    assign _2530 = _1599 & _2529;
    assign _2531 = _2530 & _362;
    assign _2533 = _2531 & _2532;
    assign _2537 = _2533 & _2536;
    assign _2538 = _2537 & _1780;
    assign _2543 = _2538 & _2542;
    assign _5748 = _2543 ? _3770 : _5746;
    assign _5800 = _1781 ? _5799 : _5748;
    assign _1825 = _418 == _2858;
    assign _5802 = _1825 ? _3770 : _5800;
    assign _5571 = _418 == _2857;
    assign _5809 = _5571 ? _5808 : _5802;
    assign _2528 = _418 == _2859;
    assign _5816 = _2528 ? _5815 : _5809;
    assign _2525 = _418 == _2487;
    assign _2526 = _2525 | _454;
    assign _5818 = _2526 ? _3770 : _5816;
    assign _365 = _5818;
    always @(posedge _442) begin
        if (_440)
            g_mode <= _3770;
        else
            g_mode <= _365;
    end
    assign _1599 = g_mode == _1524;
    assign _1600 = _1599 & _364;
    assign _1781 = _1600 & _1780;
    assign _1791 = _1781 & _1790;
    assign _1805 = _1791 & g_data_left;
    assign _1814 = _1805 & _1813;
    assign g_rx_push = _1814 & _1819;
    always @(posedge _442) begin
        if (_440)
            g_push_r <= _1370;
        else
            g_push_r <= g_rx_push;
    end
    assign _1868 = g_push_r | _1867;
    assign _2625 = _1868 & _2624;
    assign _5422 = ~ _2622;
    assign _5423 = _5422 & _2625;
    assign _5820 = _5423 ? _2814 : _2622;
    assign _5823 = _2629 ? _5822 : _5820;
    assign _366 = _5823;
    always @(posedge _442) begin
        if (_440)
            _2622 <= _1370;
        else
            _2622 <= _366;
    end
    assign _2628 = _2622 | _2625;
    assign _2627 = ~ _2590;
    assign _2629 = _2627 & _2628;
    assign _2588 = _423 & _421;
    assign _2589 = ~ _2588;
    assign _2198 = ~ g_rx_push_0;
    assign _2192 = g_bitpos_0 + _2517;
    assign _2187 = ~ _2124;
    assign g_tx_bit_0 = _2177 & _2185;
    assign _2188 = g_tx_bit_0 & _2187;
    assign _2189 = _2188 & g_data_left_0;
    assign _2190 = _2149 | _2189;
    assign _2193 = _2190 ? _2192 : g_bitpos_0;
    assign _2195 = _2193 == _1378;
    assign _2196 = ~ _2195;
    assign _2161 = _2160 & _421;
    assign _2197 = _2161 & _2196;
    assign _2199 = _2197 & _2198;
    always @(posedge _442) begin
        if (_440)
            _2202 <= _1370;
        else
            _2202 <= _2199;
    end
    assign _2154 = g_bitpos_0 == _2857;
    assign g_rx_push_0 = _2149 & _2154;
    always @(posedge _442) begin
        if (_440)
            g_push_r_0 <= _1370;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2203 = g_push_r_0 | _2202;
    assign _2590 = _2203 & _2589;
    assign _4838 = _2590 | _2629;
    assign _368 = host_rx_to_tx;
    assign _4839 = _368 & _4838;
    assign _369 = _4839;
    assign _4237 = _369 | _4236;
    assign _4239 = _4237 & _4238;
    assign _5824 = _4239 ^ _5537;
    assign _5830 = _5824 ? _5829 : _370;
    always @(posedge _442) begin
        if (_440)
            _5833 <= _1887;
        else
            _5833 <= _5830;
    end
    assign _370 = _5833;
    assign f_tx_empty = _370 == _1887;
    assign _2783 = ~ _421;
    assign _2784 = _423 & _2783;
    assign _2786 = _2784 ? _2785 : f_tx_empty;
    assign _5021 = _2786 ? _1530 : _5019;
    assign _5840 = g_byte_0[7:1];
    assign _5841 = { _2507,
                     _5840 };
    assign _5838 = g_byte_0[6:0];
    assign _5839 = { _5838,
                     _2507 };
    assign _5842 = _373 ? _5841 : _5839;
    assign _5843 = _2149 ? _5842 : _5837;
    assign _5844 = _2140 ? _5843 : _5837;
    assign _5845 = _2125 ? _5844 : _5837;
    assign _5846 = _2516 ? _5837 : _5845;
    assign _5834 = g_data_left_0 ? _5022 : g_byte_0;
    assign _5835 = _2124 ? g_byte_0 : _5834;
    assign _5836 = _2185 ? _5835 : g_byte_0;
    assign _5837 = _2177 ? _5836 : g_byte_0;
    assign _5847 = _2116 ? _5846 : _5837;
    assign _371 = _5847;
    always @(posedge _442) begin
        if (_440)
            g_byte_0 <= _1532;
        else
            g_byte_0 <= _371;
    end
    assign _5022 = _2781 ? _5021 : g_byte_0;
    assign _5023 = _5022[0:0];
    assign _5031 = { _5023,
                     _5024,
                     _5025,
                     _5026,
                     _5027,
                     _5028,
                     _5029,
                     _5030 };
    assign _373 = host_lane0_lsb_first;
    assign _5032 = _373 ? _5022 : _5031;
    assign _5033 = _5032[0:0];
    assign _5855 = g_bitpos_0 + _2517;
    assign _375 = host_lane0_skip;
    assign _2145 = g_cnt_0[5:0];
    assign _2146 = _2145 < _375;
    assign _2147 = ~ _2146;
    assign _2141 = g_cnt_0[15:6];
    assign _2143 = _2141 == _1382;
    assign _2144 = ~ _2143;
    assign _2148 = _2144 | _2147;
    assign _2149 = _2140 & _2148;
    assign _5856 = _2149 ? _5855 : _5853;
    assign _5857 = _2140 ? _5856 : _5853;
    assign _5858 = _2125 ? _5857 : _5853;
    assign _5859 = _2516 ? _5853 : _5858;
    assign _5849 = g_bitpos_0 + _2517;
    assign _5850 = g_data_left_0 ? _5849 : g_bitpos_0;
    assign _5851 = _2124 ? g_bitpos_0 : _5850;
    assign _5852 = _2185 ? _5851 : g_bitpos_0;
    assign _5853 = _2177 ? _5852 : g_bitpos_0;
    assign _5860 = _2116 ? _5859 : _5853;
    assign _5862 = _2467 ? _1378 : _5860;
    assign _376 = _5862;
    always @(posedge _442) begin
        if (_440)
            g_bitpos_0 <= _1378;
        else
            g_bitpos_0 <= _376;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5041 <= _5033;
        1:
            _5041 <= _5034;
        2:
            _5041 <= _5035;
        3:
            _5041 <= _5036;
        4:
            _5041 <= _5037;
        5:
            _5041 <= _5038;
        6:
            _5041 <= _5039;
        default:
            _5041 <= _5040;
        endcase
    end
    assign _378 = host_lane0_crc_inv;
    assign _380 = host_lane0_init;
    assign _5915 = g_crc_0[30:0];
    assign _5917 = { _5915,
                     _1370 };
    assign _5908 = g_crc_0[31:31];
    assign _5909 = _2507 ^ _5908;
    assign _5911 = _5909 ? _389 : _2999;
    assign _5905 = g_crc_0[30:0];
    assign _5907 = { _5905,
                     _1370 };
    assign _5912 = _5907 ^ _5911;
    assign _382 = host_lane0_len_pos;
    assign _5901 = g_cnt_0[5:0];
    assign _5902 = _5901 < _382;
    assign _5903 = ~ _5902;
    assign _5896 = g_cnt_0[15:6];
    assign _5898 = _5896 == _1382;
    assign _5899 = ~ _5898;
    assign _384 = host_lane0_crc_resid;
    assign _5895 = ~ _384;
    assign _5900 = _5895 | _5899;
    assign _5904 = _5900 | _5903;
    assign _5913 = _5904 ? _5912 : _5894;
    assign _2126 = _2116 & _2125;
    assign _2140 = _2126 & g_data_left_0;
    assign _5914 = _2140 ? _5913 : _5894;
    assign _386 = host_lane0_crc_width;
    assign _5872 = g_left_0 - _4696;
    assign _5873 = _4749 ? _5872 : _5870;
    assign _5874 = _2125 ? _5873 : _5870;
    assign _5875 = _2516 ? _5870 : _5874;
    assign _5866 = g_left_0 - _4696;
    assign _5867 = g_data_left_0 ? g_left_0 : _5866;
    assign _5868 = _2124 ? g_left_0 : _5867;
    assign _5869 = _2185 ? _5868 : g_left_0;
    assign _5870 = _2177 ? _5869 : g_left_0;
    assign _5876 = _2116 ? _5875 : _5870;
    assign _5877 = _5864 ? _386 : _5876;
    assign _5879 = _2467 ? _1887 : _5877;
    assign _387 = _5879;
    always @(posedge _442) begin
        if (_440)
            g_left_0 <= _1887;
        else
            g_left_0 <= _387;
    end
    assign _2183 = g_left_0 == _1887;
    assign _2184 = ~ _2183;
    assign _4747 = ~ g_data_left_0;
    assign _4746 = _2116 & _2125;
    assign _4748 = _4746 & _4747;
    assign _4749 = _4748 & _2184;
    assign _5918 = _4749 ? _5917 : _5914;
    assign _2125 = ~ _2124;
    assign _5919 = _2125 ? _5918 : _5894;
    assign _5920 = _2516 ? _5894 : _5919;
    assign _389 = host_lane0_poly;
    assign _5886 = g_crc_0[31:31];
    assign _5887 = _5043 ^ _5886;
    assign _5889 = _5887 ? _389 : _2999;
    assign _5883 = g_crc_0[30:0];
    assign _5885 = { _5883,
                     _1370 };
    assign _5890 = _5885 ^ _5889;
    assign _5880 = g_crc_0[30:0];
    assign _5882 = { _5880,
                     _1370 };
    assign _5891 = g_data_left_0 ? _5890 : _5882;
    assign _5892 = _2124 ? g_crc_0 : _5891;
    assign _5893 = _2185 ? _5892 : g_crc_0;
    assign _5894 = _2177 ? _5893 : g_crc_0;
    assign _5921 = _2116 ? _5920 : _5894;
    assign _5922 = _2467 ? _380 : _5921;
    assign _5924 = _2465 ? _2999 : _5922;
    assign _390 = _5924;
    always @(posedge _442) begin
        if (_440)
            g_crc_0 <= _2999;
        else
            g_crc_0 <= _390;
    end
    assign _4753 = g_crc_0[31:31];
    assign _4754 = _4753 ^ _378;
    assign _5042 = g_data_left_0 ? _5041 : _4754;
    assign _5043 = _2124 ? _2513 : _5042;
    assign _5925 = _2185 ? _5043 : g_last_0;
    assign _5926 = _2177 ? _5925 : g_last_0;
    assign _5928 = _2116 ? _5927 : _5926;
    assign _5930 = _2467 ? _2814 : _5928;
    assign _391 = _5930;
    always @(posedge _442) begin
        if (_440)
            g_last_0 <= vdd;
        else
            g_last_0 <= _391;
    end
    assign _2512 = ~ g_last_0;
    assign _2509 = _398 == _1523;
    assign _2513 = _2509 ? _2512 : gnd;
    assign _5932 = _412 == _1523;
    assign _5933 = _5932 ? _1950 : g_prev_0;
    assign _5934 = _2116 ? _5933 : g_prev_0;
    assign _5936 = _2467 ? _2814 : _5934;
    assign _392 = _5936;
    always @(posedge _442) begin
        if (_440)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _392;
    end
    assign _2506 = _1950 == g_prev_0;
    assign _5937 = _2045 ? _1950 : _2502;
    assign _5938 = _2116 ? _2502 : _5937;
    assign _393 = _5938;
    always @(posedge _442) begin
        if (_440)
            _2502 <= _1370;
        else
            _2502 <= _393;
    end
    assign _2498 = ~ _2045;
    assign _5940 = _2045 ? _2814 : _2496;
    assign _5942 = _2116 ? _1370 : _5940;
    assign _5944 = _2467 ? _1370 : _5942;
    assign _394 = _5944;
    always @(posedge _442) begin
        if (_440)
            _2496 <= _1370;
        else
            _2496 <= _394;
    end
    assign _2492 = ~ _416;
    assign _2493 = _1961 & _2492;
    assign _2497 = _2493 & _2496;
    assign _2499 = _2497 & _2498;
    assign _2503 = _2499 ? _2502 : _1950;
    assign _2491 = _412 == _1523;
    assign _2507 = _2491 ? _2506 : _2503;
    assign _2514 = _2507 == _2513;
    assign _2515 = ~ _2514;
    assign _2516 = _2124 & _2515;
    assign _5955 = _2516 ? _5950 : _5954;
    assign _5946 = g_cnt_0 + _6203;
    assign _5947 = g_data_left_0 ? _5946 : g_cnt_0;
    assign _5948 = _2124 ? g_cnt_0 : _5947;
    assign _5949 = _2185 ? _5948 : g_cnt_0;
    assign _5950 = _2177 ? _5949 : g_cnt_0;
    assign _5956 = _2116 ? _5955 : _5950;
    assign _5958 = _2467 ? _1482 : _5956;
    assign _395 = _5958;
    always @(posedge _442) begin
        if (_440)
            g_cnt_0 <= _1482;
        else
            g_cnt_0 <= _395;
    end
    assign g_data_left_0 = g_cnt_0 < _2138;
    assign _2178 = _2124 | g_data_left_0;
    assign _2185 = _2178 | _2184;
    assign _5975 = _2185 ? _5974 : g_run_0;
    assign _5976 = _2177 ? _5975 : g_run_0;
    assign _5994 = _2116 ? _5993 : _5976;
    assign _5996 = _2467 ? _1378 : _5994;
    assign _396 = _5996;
    always @(posedge _442) begin
        if (_440)
            g_run_0 <= _1378;
        else
            g_run_0 <= _396;
    end
    assign _2123 = g_run_0 == _222;
    assign _398 = host_lane0_stuff;
    assign _2118 = _398 == _3770;
    assign _2119 = ~ _2118;
    assign _2124 = _2119 & _2123;
    assign _2777 = ~ _2124;
    assign _2778 = _2777 & g_data_left_0;
    assign _2781 = _2778 & _2780;
    assign _2112 = ~ _2106;
    assign _2113 = _2109 & _2112;
    always @(posedge _442) begin
        if (_440)
            _2109 <= _1370;
        else
            _2109 <= _2106;
    end
    assign _2110 = ~ _2109;
    assign _2102 = _489[7:7];
    assign _2101 = _489[6:6];
    assign _2100 = _489[5:5];
    assign _2099 = _489[4:4];
    assign _2098 = _489[3:3];
    assign _2097 = _489[2:2];
    assign _2096 = _489[1:1];
    assign _2095 = _489[0:0];
    assign _400 = host_lane0_clk_pin;
    always @* begin
        case (_400)
        0:
            _2103 <= _2095;
        1:
            _2103 <= _2096;
        2:
            _2103 <= _2097;
        3:
            _2103 <= _2098;
        4:
            _2103 <= _2099;
        5:
            _2103 <= _2100;
        6:
            _2103 <= _2101;
        default:
            _2103 <= _2102;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _2106 <= _1370;
        else
            _2106 <= _2103;
    end
    assign _2111 = _2106 & _2110;
    assign _402 = host_lane0_clk_edge;
    assign _2114 = _402 ? _2113 : _2111;
    assign _2173 = g_ph_0 == _1482;
    assign _2070 = _2045 & _2069;
    assign _2071 = _2070 & g_hoff_0;
    assign _2170 = ~ _2071;
    assign _2169 = ~ _2065;
    assign _2171 = _2169 & _2170;
    assign _2174 = _2171 & _2173;
    assign _2175 = _1964 ? vdd : _2174;
    assign _2176 = _416 ? _2114 : _2175;
    assign _2167 = ~ _421;
    assign _2166 = _1937 | _2165;
    assign _2168 = _2166 & _2167;
    assign _2177 = _2168 & _2176;
    assign _2782 = _2177 & _2781;
    assign _2788 = _2782 & _2787;
    assign _5997 = ~ _421;
    assign _5998 = _423 & _5997;
    assign _5999 = _5998 & _2788;
    assign _6003 = _5999 ? _1370 : _6001;
    assign _6005 = _5170 ? _1370 : _6003;
    assign _6007 = _5168 ? _1370 : _6005;
    assign _403 = _6007;
    always @(posedge _442) begin
        if (_440)
            _2341 <= _1370;
        else
            _2341 <= _403;
    end
    assign _6009 = _2341 | _6008;
    assign _404 = _6009;
    assign _2162 = ~ _421;
    assign _2163 = _423 & _2162;
    assign _2164 = _1959 & _2163;
    assign _2165 = _2164 & _404;
    assign _5071 = _1959 & _1957;
    assign _5070 = _1937 | _897;
    assign _5072 = _5070 | _5071;
    assign _5073 = _5072 | _2165;
    assign _5075 = _5073 & _5074;
    assign _6020 = _5075 ? _6019 : g_ph_0;
    assign _6022 = _2467 ? _1482 : _6020;
    assign _405 = _6022;
    always @(posedge _442) begin
        if (_440)
            g_ph_0 <= _1482;
        else
            g_ph_0 <= _405;
    end
    assign _2066 = g_ph_0 < _2051;
    assign _1996 = _1653[7:7];
    assign _1995 = _1653[6:6];
    assign _1994 = _1653[5:5];
    assign _1993 = _1653[4:4];
    assign _1992 = _1653[3:3];
    assign _1991 = _1653[2:2];
    assign _1990 = _1653[1:1];
    assign _407 = pins_hn;
    always @(posedge _442) begin
        if (_440)
            _1653 <= _1532;
        else
            _1653 <= _407;
    end
    assign _1989 = _1653[0:0];
    always @* begin
        case (_414)
        0:
            _1997 <= _1989;
        1:
            _1997 <= _1990;
        2:
            _1997 <= _1991;
        3:
            _1997 <= _1992;
        4:
            _1997 <= _1993;
        5:
            _1997 <= _1994;
        6:
            _1997 <= _1995;
        default:
            _1997 <= _1996;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _2000 <= _1370;
        else
            _2000 <= _1997;
    end
    assign _2001 = _2000 == _1950;
    assign _2020 = ~ g_hoff_0;
    assign _2021 = _2020 & _2001;
    assign _2069 = _2021 ? _2068 : _2066;
    assign _2060 = _2025[17:0];
    assign _2058 = _2025[18:18];
    assign _2059 = ~ _2058;
    assign _2061 = { _2059,
                     _2060 };
    assign _2056 = _2053[17:0];
    assign _2047 = _410[15:1];
    assign _2048 = { _1370,
                     _2047 };
    always @(posedge _442) begin
        if (_440)
            _2051 <= _1482;
        else
            _2051 <= _2048;
    end
    assign gnd = 1'b0;
    assign _2053 = { gnd,
                     _2051,
                     _1523 };
    assign _2054 = _2053[18:18];
    assign _2055 = ~ _2054;
    assign _2057 = { _2055,
                     _2056 };
    assign _2062 = _2057 < _2061;
    assign _6023 = _2062 | _2069;
    assign _6024 = _2045 & _6023;
    assign _6029 = _6024 ? _6028 : _6027;
    assign _6031 = _2467 ? _1370 : _6029;
    assign _408 = _6031;
    always @(posedge _442) begin
        if (_440)
            g_hoff_0 <= _1370;
        else
            g_hoff_0 <= _408;
    end
    assign _2003 = g_hoff_0 & _2002;
    assign _2019 = _2003 ? _2018 : _2017;
    assign _2025 = { _2019,
                     _2024,
                     vdd };
    assign _2026 = _2025[18:18];
    assign _2027 = ~ _2026;
    assign _2029 = { _2027,
                     _2028 };
    assign _1984 = _1981[17:0];
    assign _1977 = { _1378,
                     _410 };
    assign _410 = host_lane0_div_int;
    assign _1970 = _410[15:1];
    assign _1971 = { _1370,
                     _1970 };
    assign _1972 = { _1378,
                     _1971 };
    assign _1973 = _1972[16:0];
    assign _1975 = { _1973,
                     _3770 };
    assign _1978 = _1975 - _1977;
    always @(posedge _442) begin
        if (_440)
            _1981 <= _2037;
        else
            _1981 <= _1978;
    end
    assign _1982 = _1981[18:18];
    assign _1983 = ~ _1982;
    assign _1985 = { _1983,
                     _1984 };
    assign _2030 = _1985 < _2029;
    assign _2044 = _2030 & _2043;
    assign _897 = g_mode_0 == _2968;
    assign _1966 = _1937 | _897;
    assign _1965 = _1957 & _1961;
    assign _1967 = _1965 & _1966;
    assign _2045 = _1967 & _2044;
    assign _2063 = _2045 & _2062;
    assign _2065 = _2063 & _2064;
    assign _2091 = _2065 ? _2090 : _2089;
    assign _412 = host_lane0_code;
    assign _1961 = _412 == _1524;
    assign _1962 = ~ _1961;
    assign _1963 = _1959 | _1962;
    assign _1956 = ~ _416;
    always @(posedge _442) begin
        if (_440)
            _1953 <= _1370;
        else
            _1953 <= _1950;
    end
    assign _1946 = _489[7:7];
    assign _1945 = _489[6:6];
    assign _1944 = _489[5:5];
    assign _1943 = _489[4:4];
    assign _1942 = _489[3:3];
    assign _1941 = _489[2:2];
    assign _1940 = _489[1:1];
    assign _1939 = _489[0:0];
    assign _414 = host_lane0_data_pin;
    always @* begin
        case (_414)
        0:
            _1947 <= _1939;
        1:
            _1947 <= _1940;
        2:
            _1947 <= _1941;
        3:
            _1947 <= _1942;
        4:
            _1947 <= _1943;
        5:
            _1947 <= _1944;
        6:
            _1947 <= _1945;
        default:
            _1947 <= _1946;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1950 <= _1370;
        else
            _1950 <= _1947;
    end
    assign _1954 = _1950 ^ _1953;
    assign _1955 = _421 & _1954;
    assign _1957 = _1955 & _1956;
    assign _1964 = _1957 & _1963;
    assign _2094 = _1964 ? _2093 : _2091;
    assign _416 = host_lane0_clk_pin_en;
    assign _2115 = _416 ? _2114 : _2094;
    assign _1937 = g_mode_0 == _1524;
    assign _1938 = _1937 & _421;
    assign _2116 = _1938 & _2115;
    assign _6093 = _2116 ? _6092 : _6041;
    assign _2160 = _418 == _2486;
    assign _6095 = _2160 ? _3770 : _6093;
    assign _5864 = _418 == _2863;
    assign _6102 = _5864 ? _6101 : _6095;
    assign _2467 = _418 == _2517;
    assign _6109 = _2467 ? _6108 : _6102;
    assign _2464 = _418 == _2487;
    assign _2465 = _2464 | _454;
    assign _6111 = _2465 ? _3770 : _6109;
    assign _417 = _6111;
    always @(posedge _442) begin
        if (_440)
            g_mode_0 <= _3770;
        else
            g_mode_0 <= _417;
    end
    assign _1959 = g_mode_0 == _1523;
    assign _2337 = _1959 | _1937;
    assign _5170 = _418 == _2517;
    assign _6117 = _5170 ? _2814 : _2335;
    assign _5166 = _418 == _2487;
    assign _3824 = _1005[90:88];
    assign _3823 = _999[90:88];
    assign _3822 = _993[90:88];
    assign _3821 = _485[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3821;
        1:
            f_w_tx_pin <= _3822;
        2:
            f_w_tx_pin <= _3823;
        default:
            f_w_tx_pin <= _3824;
        endcase
    end
    assign _3817 = _1005[87:87];
    assign _3816 = _999[87:87];
    assign _3815 = _993[87:87];
    assign _3814 = _485[87:87];
    always @* begin
        case (f_winner)
        0:
            _3818 <= _3814;
        1:
            _3818 <= _3815;
        2:
            _3818 <= _3816;
        default:
            _3818 <= _3817;
        endcase
    end
    assign _6112 = ~ _3818;
    assign _6113 = _1499 & _6112;
    assign _6115 = _6113 ? f_w_tx_pin : _1378;
    assign _418 = _6115;
    assign _5164 = _418 == _2486;
    assign _5167 = _5164 | _5166;
    assign _5168 = _5167 | _454;
    assign _6119 = _5168 ? _1370 : _6117;
    assign _419 = _6119;
    always @(posedge _442) begin
        if (_440)
            _2335 <= _1370;
        else
            _2335 <= _419;
    end
    assign _421 = host_lane0_dir;
    assign _2331 = ~ _421;
    assign _423 = host_pkt0_en;
    assign _2332 = _423 & _2331;
    assign _2336 = _2332 & _2335;
    assign _2338 = _2336 & _2337;
    assign _2343 = _2338 & _2342;
    assign _2348 = _2343 & _2347;
    assign f_pkt_tx_req0 = _2348 & _2227;
    assign _2352 = f_pkt_tx_req0 | _2351;
    assign f_pkt_g0 = _2330 & _2352;
    assign _6120 = f_pkt_g0 & _2351;
    assign _6122 = _6120 | _6121;
    assign _6124 = _6122 | _6123;
    assign _425 = host_spec_locs_we;
    assign f_spec_we = _425 & _1557;
    assign _6126 = f_spec_we ? _1370 : _6124;
    assign _426 = _6126;
    always @(posedge _442) begin
        if (_440)
            _1877 <= _1370;
        else
            _1877 <= _426;
    end
    assign _2329 = ~ _1877;
    assign _1902 = ~ f_sweeping;
    assign _428 = host_rec_we;
    assign _1901 = _428 & _1557;
    assign f_store_we = _1901 & _1902;
    assign _6130 = f_pf_n + _2517;
    assign _6131 = _6128 ? _6130 : f_pf_n;
    assign _6133 = _4114 ? _1378 : _6131;
    assign _6134 = _5007 ? _1378 : _6133;
    assign _429 = _6134;
    always @(posedge _442) begin
        if (_440)
            f_pf_n <= _1378;
        else
            f_pf_n <= _429;
    end
    assign _1896 = f_pf_n[2:2];
    assign _1897 = ~ _1896;
    assign _1892 = f_beat_r < _2487;
    assign _1898 = _1890 ? _1897 : _1892;
    assign f_fetch_rd = f_in_fetch & _1898;
    assign _1900 = f_fetch_rd | f_sweeping;
    assign _1904 = _1900 | f_store_we;
    assign _2328 = ~ _1904;
    assign _2330 = _2328 & _2329;
    assign _2395 = _2330 & _2394;
    assign _2398 = _2395 & _2397;
    assign _2400 = _2398 & _2399;
    assign _2401 = _2400 & f_in_eval;
    assign _2402 = _2401 & _449;
    assign _2403 = _2402 & f_pf_on;
    assign _2406 = _2403 & _2405;
    assign _6128 = _2406 | _6127;
    assign _6136 = _4114 ? _1370 : _6128;
    assign _6137 = _5007 ? _1370 : _6136;
    assign _430 = _6137;
    always @(posedge _442) begin
        if (_440)
            f_pf_infl <= _1370;
        else
            f_pf_infl <= _430;
    end
    assign _6141 = f_pf_infl & _6140;
    assign _6142 = _6141 ? _260 : f_shadow0;
    assign _431 = _6142;
    always @(posedge _442) begin
        if (_440)
            f_shadow0 <= _473;
        else
            f_shadow0 <= _431;
    end
    assign _2767 = f_shadow0[63:0];
    assign _4902 = _2767[26:24];
    assign _4901 = _604[26:24];
    assign _4903 = _1890 ? _4902 : _4901;
    assign _4899 = _1005[93:91];
    assign _4898 = _999[93:91];
    assign _4897 = _993[93:91];
    assign _4896 = _485[93:91];
    always @* begin
        case (f_winner)
        0:
            _4900 <= _4896;
        1:
            _4900 <= _4897;
        2:
            _4900 <= _4898;
        default:
            _4900 <= _4899;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4903 : _4900;
    assign _6143 = f_a_rst[1:1];
    assign _6144 = f_act_en & _6143;
    assign _6154 = _6144 ? _6153 : _6151;
    assign _6156 = _2892 ? _1482 : _6154;
    assign _432 = _6156;
    always @(posedge _442) begin
        if (_440)
            _528 <= _1482;
        else
            _528 <= _432;
    end
    assign _1037 = _993[25:24];
    always @* begin
        case (_1037)
        0:
            _1038 <= f_clk0;
        1:
            _1038 <= _528;
        2:
            _1038 <= _531;
        default:
            _1038 <= _531;
        endcase
    end
    assign _1040 = _1038 == _1367;
    assign _1108 = _1040 ? _1107 : _1104;
    assign _511 = { f_in_eval,
                    f_in_eval };
    assign _512 = { _511,
                    _511 };
    assign _513 = { _512,
                    _512 };
    assign _1005 = f_rec[511:400];
    assign f_chgmask3 = _1005[23:16];
    assign _999 = f_rec[399:288];
    assign f_chgmask2 = _999[23:16];
    assign f_chgmask0 = _485[23:16];
    always @* begin
        case (f_winner)
        0:
            _6162 <= f_chgmask0;
        1:
            _6162 <= f_chgmask1;
        2:
            _6162 <= f_chgmask2;
        default:
            _6162 <= f_chgmask3;
        endcase
    end
    assign _6163 = _1499 ? _6162 : _1532;
    assign _6164 = ~ _6163;
    assign f_watch = _604[57:50];
    assign _6159 = ~ f_watch;
    assign _6160 = f_changed_all & _6159;
    assign _6165 = _6160 & _6164;
    assign _434 = host_keep_chg;
    assign _6157 = f_in_eval & _434;
    assign _6166 = _6157 ? _6165 : _1532;
    always @(posedge _442) begin
        if (_440)
            _6169 <= _1532;
        else
            _6169 <= _6166;
    end
    assign f_kept = _6169;
    assign _514 = f_kept & _513;
    always @(posedge _442) begin
        if (_440)
            _508 <= _1532;
        else
            _508 <= _492;
    end
    assign f_chg_now = _492 ^ _508;
    assign _6171 = _469 == _1524;
    assign _6173 = _6171 ? _1532 : f_changed;
    assign _6170 = _469 == _1523;
    assign _6174 = _6170 ? f_changed_all : _6173;
    assign _6176 = _2892 ? _1532 : _6174;
    assign _436 = _6176;
    always @(posedge _442) begin
        if (_440)
            f_changed <= _1532;
        else
            f_changed <= _436;
    end
    assign _510 = f_changed | f_chg_now;
    assign f_changed_all = _510 | _514;
    assign _1031 = f_changed_all & f_chgmask1;
    assign _1033 = _1031 == _1532;
    assign _1034 = ~ _1033;
    assign f_chgmask1 = _993[23:16];
    assign _1030 = f_chgmask1 == _1532;
    assign _1035 = _1030 | _1034;
    assign _1024 = _993[7:0];
    assign _1022 = _993[15:8];
    assign _438 = pins_in;
    always @(posedge _442) begin
        if (_440)
            _489 <= _1532;
        else
            _489 <= _438;
    end
    always @(posedge _442) begin
        if (_440)
            _492 <= _1532;
        else
            _492 <= _489;
    end
    assign _1023 = _492 ^ _1022;
    assign _1025 = _1023 & _1024;
    assign _1027 = _1025 == _1532;
    assign _993 = f_rec[287:176];
    assign f_valid1 = _993[111:111];
    assign _1028 = f_valid1 & _1027;
    assign _1036 = _1028 & _1035;
    assign _1109 = _1036 & _1108;
    assign _1119 = _1109 & _1118;
    assign _1158 = _1119 & _1157;
    assign _1159 = f_in_eval & _1158;
    assign _1163 = _1159 & _1162;
    assign f_fire1 = _1163 & _1020;
    assign _1312 = f_fire1 ? _1523 : _1310;
    assign f_winner = f_fire0 ? _3770 : _1312;
    always @* begin
        case (f_winner)
        0:
            _6186 <= _4068;
        1:
            _6186 <= _4072;
        2:
            _6186 <= _4077;
        default:
            _6186 <= _4082;
        endcase
    end
    assign _6187 = _6186 == _1507;
    assign _6188 = ~ _6187;
    assign _6189 = _6188 ? _6186 : _1507;
    assign vdd = 1'b1;
    assign _440 = clear;
    assign _442 = clock;
    assign _444 = host_recover_loc;
    assign _6180 = _2892 ? _444 : _6179;
    assign _445 = _6180;
    always @(posedge _442) begin
        if (_440)
            _6179 <= _1887;
        else
            _6179 <= _445;
    end
    assign f_policy = _604[59:58];
    assign _6183 = f_policy == _1524;
    assign _6184 = _6183 ? _6179 : _1507;
    assign _6185 = f_viol_now ? _6184 : _1507;
    assign _6190 = _1499 ? _6189 : _6185;
    assign _6181 = _469 == _1524;
    assign _6191 = _6181 ? _6190 : _1507;
    assign _6192 = _2892 ? _149 : _6191;
    assign _446 = _6192;
    always @(posedge _442) begin
        if (_440)
            _1507 <= _1887;
        else
            _1507 <= _446;
    end
    assign _4068 = _485[110:105];
    assign _4069 = _4068 == _1507;
    assign _4070 = ~ _4069;
    assign _4071 = f_valid0 & _4070;
    assign _4076 = _4071 | _4075;
    assign _4081 = _4076 | _4080;
    assign _4086 = _4081 | _4085;
    assign _4067 = f_in_eval & _449;
    assign _4087 = _4067 & _4086;
    assign _4114 = _4087 & _4113;
    assign _6194 = _4114 ? _2814 : f_pf_on;
    assign _5005 = ~ _1890;
    assign _5006 = f_in_fetch & _5005;
    assign _5004 = _2892 | _2673;
    assign _5007 = _5004 | _5006;
    assign _6196 = _5007 ? _1370 : _6194;
    assign _447 = _6196;
    always @(posedge _442) begin
        if (_440)
            f_pf_on <= _1370;
        else
            f_pf_on <= _447;
    end
    assign _449 = host_fetch_ahead;
    assign _1879 = f_beat_r == _1378;
    assign _1880 = f_in_fetch & _1879;
    assign _1881 = _1880 & _449;
    assign _1885 = _1881 & f_pf_on;
    assign _1890 = _1885 & _1889;
    assign _2673 = _1890 & _2672;
    assign _2663 = f_beat_r == _2487;
    assign _2664 = f_in_fetch & _2663;
    assign f_entry_now = _2664 | _2673;
    assign f_act_en = f_entry_now | _1499;
    assign _6198 = f_act_en & _6197;
    assign _6208 = _6198 ? _6207 : _6205;
    assign _6210 = _2892 ? _1482 : _6208;
    assign _450 = _6210;
    always @(posedge _442) begin
        if (_440)
            f_clk0 <= _1482;
        else
            f_clk0 <= _450;
    end
    assign _2948 = _604[33:32];
    always @* begin
        case (_2948)
        0:
            _2949 <= f_clk0;
        1:
            _2949 <= _528;
        2:
            _2949 <= _531;
        default:
            _2949 <= _531;
        endcase
    end
    assign _2947 = _604[49:34];
    assign _2950 = _2947 < _2949;
    assign _604 = f_rec[63:0];
    assign _2945 = _604[31:31];
    assign _2943 = ~ _1499;
    assign _2944 = f_in_eval & _2943;
    assign _2946 = _2944 & _2945;
    assign _2951 = _2946 & _2950;
    assign _2956 = _2951 & _2955;
    assign _2964 = _2956 | f_unexp_now;
    assign f_viol_now = _2964 | f_amb_now;
    assign _6216 = f_viol_now ? _6215 : f_beat_r;
    assign _6219 = _1499 ? _6218 : _6216;
    assign _6212 = _469 == _1524;
    assign _6220 = _6212 ? _6219 : f_beat_r;
    assign _6211 = _469 == _1523;
    assign _6225 = _6211 ? _6224 : _6220;
    assign _6227 = _2892 ? _1378 : _6225;
    assign _451 = _6227;
    always @(posedge _442) begin
        if (_440)
            f_beat_r <= _1378;
        else
            f_beat_r <= _451;
    end
    assign _543 = f_beat_r == _1378;
    assign f_in_fetch = _469 == _1523;
    assign _544 = f_in_fetch & _543;
    assign _6232 = _544 ? _555 : _6231;
    assign _6228 = _469 == _1523;
    assign _6233 = _6228 ? _6232 : _474;
    assign _452 = _6233;
    always @(posedge _442) begin
        if (_440)
            _474 <= _473;
        else
            _474 <= _452;
    end
    assign f_rec = { _474,
                     _477,
                     _480,
                     _483 };
    assign _485 = f_rec[175:64];
    assign f_valid0 = _485[111:111];
    assign _499 = f_valid0 & _498;
    assign _521 = _499 & _520;
    assign _847 = _521 & _846;
    assign _931 = _847 & _930;
    assign _978 = _931 & _977;
    assign f_in_eval = _469 == _1524;
    assign _979 = f_in_eval & _978;
    assign _988 = _979 & _987;
    assign f_fire0 = _988 & _1020;
    assign _1398 = f_fire0 | f_fire1;
    assign _1399 = _1398 | f_fire2;
    assign _1499 = _1399 | f_fire3;
    assign _6252 = _1499 ? _6251 : _6249;
    assign _6237 = _469 == _2968;
    assign _6239 = _6237 ? _3770 : _469;
    assign _6235 = _469 == _1524;
    assign _6253 = _6235 ? _6252 : _6239;
    assign _6234 = _469 == _1523;
    assign _6256 = _6234 ? _6255 : _6253;
    assign _454 = host_stop;
    assign _6258 = _454 ? _3770 : _6256;
    assign _6260 = _2892 ? _1523 : _6258;
    assign _455 = _6260;
    always @(posedge _442) begin
        if (_440)
            _469 <= _3770;
        else
            _469 <= _455;
    end
    assign _1557 = _469 == _3770;
    assign _457 = host_verify;
    assign _3937 = _457 & _1557;
    assign _3939 = _3937 & _3938;
    assign _6262 = _3939 ? _2814 : f_sweeping;
    assign _6272 = f_sweeping ? _6271 : _6262;
    assign _458 = _6272;
    always @(posedge _442) begin
        if (_440)
            f_sweeping <= _1370;
        else
            f_sweeping <= _458;
    end
    assign _6285 = f_sweeping ? _6284 : _6278;
    assign _459 = _6285;
    always @(posedge _442) begin
        if (_440)
            f_image_valid <= _1370;
        else
            f_image_valid <= _459;
    end
    assign _461 = host_start;
    assign _2891 = _461 & f_image_valid;
    assign _2892 = _2891 & _2842;
    assign _6320 = _2892 ? _1532 : _6318;
    assign _462 = _6320;
    always @(posedge _442) begin
        if (_440)
            f_pout <= _1532;
        else
            f_pout <= _462;
    end
    assign _3862 = f_pout[7:7];
    assign _464 = host_pin_src;
    assign _3858 = _464[23:21];
    always @* begin
        case (_3858)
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
    assign _3933 = { _3869,
                     _3878,
                     _3887,
                     _3896,
                     _3905,
                     _3914,
                     _3923,
                     _3932 };
    assign _6322 = _3933 & _6321;
    assign pins_out = _6322;
    assign pins_oe = _3936;
    assign st_running = _3783;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1507;
    assign st_accepting = _3782;
    assign st_taken = _3780;
    assign st_taken_edge = _3777;
    assign st_viol = _3774;
    assign st_viol_kind = _3771;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2592;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3766;
    assign st_rx_empty = _3552;
    assign st_vlog_data = _3550;
    assign st_vlog_empty = _2992;
    assign st_cov_rdata = _3000;
    assign st_irq = _2996;
    assign st_halted_viol = _2927;
    assign st_rx_overflow = _2920;
    assign st_vlog_overflow = _2902;
    assign st_cov_overrun = _2895;
    assign st_host_err = _2876;
    assign st_host_err_cause = _2881;
    assign st_lane_active = _2821;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2813;
    assign st_drops = _2760;
    assign st_lane_status = _2587;
    assign st_pkt_busy = _270;
    assign st_pkt_rdata = _2441;
    assign st_pkt_cnt = _2435;
    assign st_cnt = _860;
    assign st_crc = _2434;
    assign st_spec_locs = _1580;
    assign ram_rec_addr = _2431;
    assign ram_rec_re = _2407;
    assign ram_rec_we = _2326;
    assign ram_rec_wdata = _2325;
    assign ram_cov_addr = _1576;
    assign ram_cov_re = _1571;
    assign ram_cov_we = _1568;
    assign ram_cov_wdata = _1555;

endmodule
